"""High-precision dictionary simplex + exact (rational) certification.

Problem:  find c in R^dim with   E c = e   (equalities),   G c >= h   (inequalities),
and optionally minimise / maximise linear functionals over that set.

The simplex runs in multiprecision floating point (gmpy2 mpfr, default 2048 bits; the data have a
dynamic range of ~10^60 and double precision is useless here).  Floating point is only used to FIND
a basis.  Every reported status is then re-derived in exact rational arithmetic (python-flint):

  * feasible   : the vertex defined by the equalities and the final set N of tight inequalities is
                 solved exactly and ALL constraints are checked exactly            -> exact_vertex
  * infeasible : multipliers lambda (free, equalities), y >= 0 (inequalities in N) with
                 lambda^T E + y^T G_N = 0 and lambda^T e + y^T h_N > 0 are solved and checked
                 exactly (Farkas certificate)                                       -> exact_farkas
  * optimum    : primal vertex as above and exact dual multipliers
                 omega = lambda^T E + y^T G_N, y >= 0  (for a minimum)              -> exact_dual

Method: dictionary form  basic = const + sum coef * nonbasic.
(1) crash: the equalities are eliminated, then the free variables c are pivoted against inequality
    rows, giving a (generally infeasible) vertex;
(2) phase 1: one artificial variable x0 >= 0 relaxing all basic rows, minimise x0 (method='primal',
    used for all reported results), or alternatively the dual simplex with a random positive cost
    (method='dual', used as an independent cross-check);
(3) phase 2 for the objectives (primal simplex).
Entering rule: greatest improvement, estimated in double precision on a log scale (pricing='improve';
'dantzig' = scaled Dantzig), Bland's rule while stalling.  A tiny random relaxation of the right hand
sides (2^(-0.3*prec) relative to the natural unit of each row) removes degeneracy; it only influences
which basis is found, never what is certified.  Constraint rows are rescaled by exact powers of two.
"""
import time
import numpy as np
import gmpy2
from gmpy2 import mpfr, mpq
import flint


def _fq(v):
    v = mpq(v)
    return flint.fmpq(int(v.numerator), int(v.denominator))


def _log2abs(v):
    if v == 0:
        return -1e9
    return v.numerator.bit_length() - v.denominator.bit_length()


class Simplex:
    def __init__(self, eq, ge, obj=(), prec=2048, log=None, crash_order=None, refresh=25, method='primal', pricing='improve'):
        """eq, ge: lists of (row, rhs) with rows = lists of mpq; obj: list of (name, row)."""
        self.eq, self.ge, self.obj = eq, ge, list(obj)
        self.dim = len(ge[0][0])
        self.neq, self.m, self.nobj = len(eq), len(ge), len(self.obj)
        self.prec = prec
        gmpy2.get_context().precision = prec
        self.tol = mpfr(2) ** (-(prec // 2))
        self.log = log or (lambda *a: None)
        self.refresh = refresh
        self.method = method                 # phase 1: 'primal' (artificial x0) or 'dual' (dual simplex)
        self.pbits = prec * 3 // 10          # size of the anti-degeneracy perturbation
        self.npiv = 0
        self._protect = None
        self.max_snap = 0.0
        self.vscale = {}                     # slack label -> power of two by which its row was rescaled
        self.fixed = []                      # inequality rows that were turned into equalities (fix_zero)
        self.pricing = pricing
        self.status = None
        self._flint = None
        self._build(crash_order)

    # ------------------------------------------------------------------------------------------
    def _build(self, crash_order):
        t0 = time.time()
        dim, neq, m, nobj = self.dim, self.neq, self.m, self.nobj
        rows = [r for r, _ in self.eq] + [r for r, _ in self.ge]
        rhs = [h for _, h in self.eq] + [h for _, h in self.ge]
        Lg = np.array([[_log2abs(v) for v in r] for r in rows], dtype=float)
        re_ = np.zeros(neq + m)
        ce_ = np.zeros(dim)
        for _ in range(4):
            re_ = np.max(Lg - ce_[None, :], axis=1)
            ce_ = np.max(Lg - re_[:, None], axis=0)
        re_ = np.round(re_).astype(int)
        ce_ = np.round(ce_).astype(int)
        two = mpfr(2)
        colf = [two ** int(-e) for e in ce_]
        T = np.empty((neq + m + nobj, dim + 1), dtype=object)
        for i, r in enumerate(rows):
            rf = two ** int(-re_[i])
            T[i, 0] = -mpfr(rhs[i]) * rf
            for k in range(dim):
                v = r[k]
                T[i, k + 1] = (mpfr(v) * rf * colf[k]) if v else mpfr(0)
        for o, (name, r) in enumerate(self.obj):
            T[neq + m + o, 0] = mpfr(0)
            for k in range(dim):
                T[neq + m + o, k + 1] = mpfr(r[k]) * colf[k]
        self.log('tableau %dx%d built (%.1fs)' % (T.shape[0], T.shape[1], time.time() - t0))
        # ---- crash ----------------------------------------------------------------------------
        nrows = T.shape[0]
        row_alive = np.ones(nrows, dtype=bool)
        col_free = np.ones(dim + 1, dtype=bool)
        col_free[0] = False
        col_dead = np.zeros(dim + 1, dtype=bool)
        col_label = [None] * (dim + 1)
        zero = mpfr(0)

        def best_col(i):
            idx = np.nonzero(col_free)[0]
            vals = [abs(T[i, k]) for k in idx]
            j = max(range(len(idx)), key=lambda t: vals[t])
            return idx[j], vals[j]

        for e in range(neq):
            k, v = best_col(e)
            assert v > self.tol, 'dependent equality'
            rowe = T[e, :] / T[e, k]
            colk = T[:, k].copy()
            nz = (colk != 0) & row_alive
            nz[e] = False
            T[nz, :] -= colk[nz, None] * rowe[None, :]
            row_alive[e] = False
            col_free[k] = False
            col_dead[k] = True
        if crash_order is None:
            crash_order = range(m)
        nfree = int(col_free.sum())
        for gi in crash_order:
            if nfree == 0:
                break
            i = neq + gi
            k, v = best_col(i)
            alive_cols = ~col_dead
            scale = max(abs(x) for x in T[i, alive_cols])
            if v <= self.tol * scale or v == 0:
                continue                       # row dependent on the rows already chosen
            p = T[i, k]
            newrow = -T[i, :] / p
            newrow[k] = 1 / p
            colk = T[:, k].copy()
            nz = (colk != 0) & row_alive
            nz[i] = False
            T[:, k] = zero
            T[nz, :] += colk[nz, None] * newrow[None, :]
            row_alive[i] = False
            col_free[k] = False
            col_label[k] = gi
            nfree -= 1
        assert nfree == 0, 'not enough independent inequality rows for a vertex'
        keep_rows = [i for i in range(neq, neq + m) if row_alive[i]] + list(range(neq + m, nrows))
        keep_cols = [0] + [k for k in range(1, dim + 1) if not col_dead[k]]
        self.T = T[np.ix_(keep_rows, keep_cols)].copy()
        self.row_label = [i - neq for i in keep_rows if i < neq + m] + [('obj', o) for o in range(nobj)]
        self.col_label = [None] + [col_label[k] for k in keep_cols[1:]]
        self.ncons = len(keep_rows) - nobj
        self.cons = np.zeros(len(keep_rows), dtype=bool)
        self.cons[:self.ncons] = True
        self.d = len(keep_cols) - 1
        self.log('crash done: %d basic rows, %d nonbasic (%.1fs)' % (self.ncons, self.d, time.time() - t0))
        self._refresh_scales()
        self.b0 = self.T[:, 0].copy()
        if self.method == 'primal':
            self._perturb()

    def _perturb(self):
        """Relax every basic constraint row by a tiny random amount (anti-degeneracy perturbation):
        slack_i >= -delta_i,  delta_i ~ 2^(-pbits) * (|b_i| + u_i),  where u_i is the unit of the
        initially equilibrated row i (max |coefficient| = 1 in the scaled c-coordinates), i.e.
        2^(-pbits) relative to the natural size of the constraint.  T[:,0] holds the perturbed
        values (used in the ratio tests), self.b0 the unperturbed ones (both are updated by pivots).
        The perturbation only influences which basis is found; all results are certified exactly
        for the UNPERTURBED problem afterwards."""
        import random
        rng = random.Random(12345)
        T = self.T
        self.b0 = T[:, 0].copy()
        ci = np.nonzero(self.cons)[0]
        eps = mpfr(2) ** (-self.pbits)
        one = mpfr(1)
        for i in ci:
            unit = self.vscale.get(self.row_label[i], one)
            T[i, 0] = T[i, 0] + eps * mpfr(1 + rng.random()) * (abs(T[i, 0]) + unit)

    # ------------------------------------------------------------------------------------------
    def _refresh_scales(self):
        A = np.abs(self.T[:, 1:])
        rs = A.max(axis=1)
        one = mpfr(1)
        rs = np.array([r if r > 0 else one for r in rs], dtype=object)
        ci = np.nonzero(self.cons)[0]
        # physically rescale the constraint rows by powers of two (exact; a positive multiple of a
        # slack is as good as the slack) so that the entries fit the double range used for pricing.
        # The row that is currently being minimised (x0 in phase 1) is left alone.
        two = mpfr(2)
        rows, fac = [], []
        for i in ci:
            if i == self._protect:
                continue
            e = int(gmpy2.ceil(gmpy2.log2(rs[i])))
            if e != 0:
                rows.append(i)
                fac.append(two ** (-e))
        if rows:
            for i, f in zip(rows, fac):
                lab = self.row_label[i]
                self.vscale[lab] = self.vscale.get(lab, one) * f
            fac = np.array(fac, dtype=object)
            self.T[rows, :] = self.T[rows, :] * fac[:, None]          # in place
            if hasattr(self, 'b0'):
                self.b0[rows] = self.b0[rows] * fac
            rs[rows] = rs[rows] * fac
            A[rows, :] = A[rows, :] * fac[:, None]
        self.rs = rs
        self.cs = (A[ci, :] / rs[ci, None]).max(axis=0)
        self.cs = np.array([c if c > 0 else one for c in self.cs], dtype=object)

    def _pivot(self, r, k):
        """row r (basic) <-> column k (nonbasic); k is a column index of T (>= 1)."""
        T = self.T
        p = T[r, k]
        newrow = -T[r, :] / p
        newrow[k] = 1 / p
        colk = T[:, k].copy()
        nz = colk != 0
        nz[r] = False
        T[:, k] = mpfr(0)
        T[nz, :] += colk[nz, None] * newrow[None, :]
        T[r, :] = newrow
        nb0 = -self.b0[r] / p
        self.b0[nz] += colk[nz] * nb0
        self.b0[r] = nb0
        self.row_label[r], self.col_label[k] = self.col_label[k], self.row_label[r]
        self.npiv += 1
        # local scale updates
        m_ = max(abs(x) for x in newrow[1:])
        self.rs[r] = m_ if m_ > 0 else mpfr(1)
        ci = np.nonzero(self.cons)[0]
        c_ = max(abs(T[i, k]) / self.rs[i] for i in ci)
        self.cs[k - 1] = c_ if c_ > 0 else mpfr(1)
        if self.npiv % self.refresh == 0:
            self._refresh_scales()

    def _label_key(self, lab):
        return -1 if lab == 'x0' else lab

    def _price(self, ci, cand, w):
        """Greatest-improvement pricing, evaluated approximately in double precision / log scale:
        for every candidate column j the step t_j = min_i b_i / (-T[i,j]) over the blocking rows,
        score = log2(-w_j) + log2(t_j).  Only a heuristic choice of the entering column; the actual
        ratio test of the chosen column is done in multiprecision."""
        T = self.T
        cols = [j + 1 for j in cand]
        Tf = T[np.ix_(ci, cols)].astype(float)
        b = T[ci, 0]
        lb = np.array([float(gmpy2.log2(x)) if x > 0 else -1e6 for x in b])
        with np.errstate(divide='ignore', invalid='ignore'):
            L = np.where(Tf < 0, lb[:, None] - np.log2(-Tf), np.inf)
        if self._protect is not None:
            pos = np.nonzero(ci == self._protect)[0]
            if len(pos):
                t = int(pos[0])
                for c, col in enumerate(cols):
                    a = T[self._protect, col]
                    L[t, c] = (lb[t] - float(gmpy2.log2(-a))) if a < 0 else np.inf
        step = L.min(axis=0)
        lw = np.array([float(gmpy2.log2(-w[j])) for j in cand])
        score = lw + step
        score[np.isnan(score)] = -np.inf
        return cand[int(np.argmax(score))]

    def _minimise(self, orow, sign, stop_row=None, maxit=200000):
        """minimise sign * (row orow) over the current feasible dictionary.
        Returns 'optimal', 'unbounded' or 'stop' (stop_row left the basis)."""
        ci = np.nonzero(self.cons)[0]
        last_val, stall, bland = None, 0, False
        t0 = time.time()
        it = 0
        self._protect = orow if self.cons[orow] else None
        while True:
            it += 1
            assert it < maxit
            T = self.T
            w = T[orow, 1:] * sign
            wmax = max(abs(x) for x in w)
            tolw = self.tol * wmax
            cand = [j for j in range(self.d) if w[j] < -tolw]
            if not cand:
                return 'optimal'
            val = T[orow, 0] * sign
            if last_val is not None and val >= last_val:
                stall += 1
            else:
                stall, bland = 0, False
            last_val = val
            if stall > 30:
                bland = True
            if bland:
                j = min(cand, key=lambda j: self._label_key(self.col_label[j + 1]))
            elif self.pricing == 'improve':
                j = self._price(ci, cand, w)
            else:
                j = min(cand, key=lambda j: w[j] / self.cs[j])
            k = j + 1
            T = self.T
            col = T[ci, k]
            b = T[ci, 0]
            rsc = self.rs[ci]
            best, best_i, ties = None, None, []
            for t in range(len(ci)):
                a = col[t]
                if a < 0 and -a > self.tol * rsc[t]:
                    bb = b[t]
                    if bb < 0:
                        bb = mpfr(0)
                    ratio = bb / (-a)
                    if best is None or ratio < best:
                        best = ratio
                    ties.append((ratio, t))
            if best is None:
                self.unbounded_col = k
                return 'unbounded'
            thr = best * (1 + self.tol) + (self.tol if best == 0 else 0)
            ties = [t for ratio, t in ties if ratio <= thr]
            if stop_row is not None and any(ci[t] == stop_row for t in ties):
                r = stop_row
            elif bland:
                r = ci[min(ties, key=lambda t: self._label_key(self.row_label[ci[t]]))]
            else:
                r = ci[max(ties, key=lambda t: -col[t] / rsc[t])]
            self._pivot(r, k)
            if self.npiv % 50 == 0:
                self.log('   pivot %d  objective %.12e  %s (%.0fs)' % (self.npiv, float(self.T[orow, 0] * sign), 'bland' if bland else '', time.time() - t0))
            if stop_row is not None and r == stop_row:
                return 'stop'

    # ------------------------------------------------------------------------------------------
    def phase1(self):
        """returns 'feasible' or 'infeasible'; afterwards self.nonbasic() is the tight set
        (feasible) resp. the support of a Farkas certificate (infeasible)."""
        if self.method == 'dual':
            return self._phase1_dual()
        return self._phase1_primal()

    def _phase1_dual(self):
        """Dual simplex with a random positive cost on the nonbasic slacks of the crash vertex
        (so the crash basis is dual feasible and, generically, dual nondegenerate).
        Leaving row: most negative b_i / rowscale_i.  Entering: min cost_j / T[r, j] over T[r, j] > 0.
        If a row with b_r < 0 has no positive entry, the system is infeasible:
        slack_r = b_r + sum_j T[r,j] slack_j < 0 whenever all slack_j >= 0."""
        import random
        rng = random.Random(777)
        t0 = time.time()
        cost = np.array([mpfr(0)] + [self.cs[j] * mpfr(1 + rng.random()) for j in range(self.d)], dtype=object)
        self.T = np.concatenate([self.T, cost[None, :]], axis=0)
        self.b0 = np.append(self.b0, mpfr(0))
        self.cons = np.append(self.cons, False)
        self.row_label.append('cost')
        self.rs = np.append(self.rs, mpfr(1))
        crow = self.T.shape[0] - 1
        ci = np.nonzero(self.cons)[0]
        zero = mpfr(0)
        while True:
            T = self.T
            b = T[ci, 0]
            worst, r = None, None
            ninf = 0
            for t, i in enumerate(ci):
                bi = b[t]
                if bi < 0:
                    v = bi / self.rs[i]
                    if v < -self.tol:
                        ninf += 1
                        if worst is None or v < worst:
                            worst, r = v, i
            if r is None:
                self.status = 'feasible'
                break
            row = T[r, 1:]
            crowv = T[crow, 1:]
            thr = self.tol * self.rs[r]
            best, bj = None, None
            for j in range(self.d):
                a = row[j]
                if a > thr:
                    cj = crowv[j]
                    if cj < 0:
                        cj = zero
                    ratio = cj / a
                    if best is None or ratio < best or (ratio == best and a > row[bj]):
                        best, bj = ratio, j
            if bj is None:
                self.status = 'infeasible'
                self.farkas_set = self.nonbasic() + [self.row_label[r]]
                self.log('dual phase 1: row with b = %.3e < 0 and no positive entry -> infeasible' % float(T[r, 0]))
                break
            self._pivot(r, bj + 1)
            if self.npiv % 50 == 0:
                self.log('   pivot %d  infeasible rows %d  worst %.3e  cost %.6e (%.0fs)'
                         % (self.npiv, ninf, float(worst), float(self.T[crow, 0]), time.time() - t0))
        # remove the cost row
        self.T = np.delete(self.T, crow, axis=0)
        self.b0 = np.delete(self.b0, crow)
        self.cons = np.delete(self.cons, crow)
        del self.row_label[crow]
        self.rs = np.delete(self.rs, crow)
        if self.status == 'feasible':
            self._refresh_scales()
            self._perturb()
        return self.status

    def _phase1_primal(self):
        T = self.T
        ci = np.nonzero(self.cons)[0]
        b = T[ci, 0]
        worst, wi = None, None
        for t, i in enumerate(ci):
            v = b[t] / self.rs[i]
            if worst is None or v < worst:
                worst, wi = v, i
        if worst >= 0:
            self.status = 'feasible'
            return self.status
        # add the x0 column: basic_i = ... + rs_i * x0 for all basic constraint rows
        newcol = np.array([self.rs[i] if self.cons[i] else mpfr(0) for i in range(T.shape[0])], dtype=object)
        self.T = T = np.concatenate([T, newcol[:, None]], axis=1)
        self.col_label.append('x0')
        self.d += 1
        self.cs = np.append(self.cs, mpfr(1))
        k = T.shape[1] - 1
        self._pivot(wi, k)
        x0row = wi
        x0_init = self.T[x0row, 0]
        self.log('phase 1 start: x0 = %.6e' % float(x0_init))
        res = self._minimise(x0row, 1, stop_row=x0row)
        T = self.T
        if res == 'stop':
            kk = self.col_label.index('x0')
            self._delete_col(kk)
            self.status = 'feasible'
            ci = np.nonzero(self.cons)[0]
            self.log('phase 1 feasible; min unperturbed basic slack / row scale = %.3e'
                     % float(min(self.b0[i] / self.rs[i] for i in ci)))
        else:
            assert res == 'optimal'
            v = self.b0[x0row]
            wmax = max(abs(x) for x in T[x0row, 1:])
            self.log('phase 1 optimum x0 = %.6e (perturbed %.6e, initial %.6e)' % (float(v), float(T[x0row, 0]), float(x0_init)))
            if v <= self.tol * x0_init * mpfr(2) ** 200:
                # degenerate: x0 = 0 basic; pivot it out
                j = max(range(1, T.shape[1]), key=lambda j: abs(T[x0row, j]))
                self._pivot(x0row, j)
                self._delete_col(self.col_label.index('x0'))
                self.status = 'feasible'
            else:
                self.status = 'infeasible'
                self.x0row = x0row
        return self.status

    def _delete_col(self, k):
        self.T = np.delete(self.T, k, axis=1)
        del self.col_label[k]
        self.cs = np.delete(self.cs, k - 1)
        self.d -= 1
        self._refresh_scales()

    def nonbasic(self):
        return [l for l in self.col_label[1:] if l != 'x0']

    # ---- changing the system inside a feasible dictionary -------------------------------------
    def snapshot(self):
        """copy of the complete simplex state (to return to it later with restore)."""
        return {'T': self.T.copy(), 'b0': self.b0.copy(), 'row_label': list(self.row_label),
                'col_label': list(self.col_label), 'cons': self.cons.copy(), 'rs': self.rs.copy(),
                'cs': self.cs.copy(), 'd': self.d, 'vscale': dict(self.vscale), 'fixed': list(self.fixed),
                'status': self.status}

    def restore(self, s):
        self.T, self.b0 = s['T'].copy(), s['b0'].copy()
        self.row_label, self.col_label = list(s['row_label']), list(s['col_label'])
        self.cons, self.rs, self.cs = s['cons'].copy(), s['rs'].copy(), s['cs'].copy()
        self.d, self.vscale, self.fixed, self.status = s['d'], dict(s['vscale']), list(s['fixed']), s['status']

    def fix_zero(self, g):
        """Turn the inequality row g (slack >= 0) into an equality (slack = 0), for a row whose slack is
        exactly 0 at the current vertex (to be checked exactly by the caller beforehand).  If the slack
        is basic it is first pivoted out (a degenerate pivot); then its column is deleted."""
        if g in self.col_label:
            k = self.col_label.index(g)
        else:
            r = self.row_label.index(g)
            k = max(range(1, self.T.shape[1]), key=lambda j: abs(self.T[r, j]) / self.cs[j - 1])
            assert self.T[r, k] != 0
            self._pivot(r, k)
            assert self.col_label[k] == g
        self._delete_col(k)
        self.fixed.append(g)
        self._reperturb()

    def _reperturb(self):
        """fresh anti-degeneracy perturbation on top of the unperturbed basic values b0
        (tiny negative b0, i.e. rounding noise at a degenerate vertex, are set to 0)."""
        import random
        rng = random.Random(1000 + len(self.fixed))
        eps = mpfr(2) ** (-self.pbits)
        one = mpfr(1)
        for i in np.nonzero(self.cons)[0]:
            unit = self.vscale.get(self.row_label[i], one)
            base = self.b0[i]
            if base < 0:
                self.max_snap = max(self.max_snap, float(-base / unit))
                base = mpfr(0)
                self.b0[i] = base
            self.T[i, 0] = base + eps * mpfr(1 + rng.random()) * (abs(base) + unit)

    def farkas_support(self):
        """the dim+1-neq inequality rows supporting the Farkas certificate after an infeasible phase 1"""
        return self.farkas_set if self.method == 'dual' else self.nonbasic()

    def optimise(self, o, sense):
        """minimise ('min') or maximise ('max') objective number o; returns (status, float value)."""
        assert self.status == 'feasible'
        orow = self.ncons + o
        res = self._minimise(orow, 1 if sense == 'min' else -1)
        return res, self.b0[orow]

    # ------------------------------------------------------------------------------------------
    # exact arithmetic
    # ------------------------------------------------------------------------------------------
    def _exact(self):
        if self._flint is None:
            E = [[_fq(v) for v in r] for r, _ in self.eq]
            e = [_fq(h) for _, h in self.eq]
            G = [[_fq(v) for v in r] for r, _ in self.ge]
            h = [_fq(x) for _, x in self.ge]
            self._flint = (E, e, G, h, flint.fmpq_mat(G))
        return self._flint

    def exact_vertex(self, N=None):
        """(ok, c, info): c = exact solution of E c = e, G_N c = h_N (list of fmpq); ok iff all
        constraints hold exactly."""
        E, e, G, h, Gm = self._exact()
        N = self.nonbasic() if N is None else N
        Fx = list(self.fixed)
        assert len(N) + len(Fx) + self.neq == self.dim
        M = flint.fmpq_mat(E + [G[i] for i in Fx] + [G[i] for i in N])
        rhs = flint.fmpq_mat([[x] for x in e + [h[i] for i in Fx] + [h[i] for i in N]])
        c = M.solve(rhs)
        s = Gm * c
        nviol, worst = 0, None
        for i in range(self.m):
            sl = s[i, 0] - h[i]
            if sl < 0:
                nviol += 1
                worst = i if worst is None else worst
        Ec = flint.fmpq_mat(E) * c
        assert all(Ec[i, 0] == e[i] for i in range(self.neq))
        return nviol == 0, [c[i, 0] for i in range(self.dim)], {'violations': nviol, 'first_violated': worst}

    def exact_farkas(self, N=None):
        """(ok, lam, y, value): lam^T E + y^T G_N = 0, sum y = 1, value = lam.e + y.h_N;
        ok iff y >= 0 and value > 0 (then the system is infeasible)."""
        E, e, G, h, Gm = self._exact()
        N = self.nonbasic() if N is None else N
        Fx = list(self.fixed)                  # fixed rows count as equalities (free multipliers)
        rows = E + [G[i] for i in Fx] + [G[i] for i in N]
        ee = e + [h[i] for i in Fx]
        ne = len(ee)
        nu = len(rows)
        assert nu == self.dim + 1
        # unknown v (nu): sum_r v_r rows[r][k] = 0 for all k; sum_{r >= ne} v_r = 1
        M = [[rows[r][k] for r in range(nu)] for k in range(self.dim)]
        M.append([flint.fmpq(0)] * ne + [flint.fmpq(1)] * len(N))
        rhs = [[flint.fmpq(0)]] * self.dim + [[flint.fmpq(1)]]
        v = flint.fmpq_mat(M).solve(flint.fmpq_mat(rhs))
        lam = [v[r, 0] for r in range(ne)]
        y = [v[ne + t, 0] for t in range(len(N))]
        value = sum((lam[r] * ee[r] for r in range(ne)), flint.fmpq(0))
        value += sum((y[t] * h[N[t]] for t in range(len(N))), flint.fmpq(0))
        ok = all(x >= 0 for x in y) and value > 0
        return ok, lam, y, value

    def exact_dual(self, o, sense, N=None):
        """(ok, bound, lam, y, N): exact multipliers omega = lam^T E + y^T G_N; for 'min': y >= 0 and
        bound = lam.e + y.h_N is a lower bound of omega.c on the feasible set (for 'max': y <= 0,
        upper bound)."""
        E, e, G, h, Gm = self._exact()
        N = self.nonbasic() if N is None else N
        Fx = list(self.fixed)
        rows = E + [G[i] for i in Fx] + [G[i] for i in N]
        ee = e + [h[i] for i in Fx]
        ne = len(ee)
        nu = len(rows)
        assert nu == self.dim
        omega = [_fq(v) for v in self.obj[o][1]]
        M = [[rows[r][k] for r in range(nu)] for k in range(self.dim)]
        v = flint.fmpq_mat(M).solve(flint.fmpq_mat([[x] for x in omega]))
        y = [v[ne + t, 0] for t in range(len(N))]
        bound = sum((v[r, 0] * ee[r] for r in range(ne)), flint.fmpq(0))
        bound += sum((y[t] * h[N[t]] for t in range(len(N))), flint.fmpq(0))
        ok = all(x >= 0 for x in y) if sense == 'min' else all(x <= 0 for x in y)
        return ok, bound, [v[r, 0] for r in range(ne)], y, N

    def exact_value(self, o, c):
        omega = [_fq(v) for v in self.obj[o][1]]
        return sum((a * b for a, b in zip(omega, c)), flint.fmpq(0))
