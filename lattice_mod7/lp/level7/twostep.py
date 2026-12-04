"""Test-function LP using only identities provable by two Poisson steps (no Gauss sums).

Lambda even, rank 44, det 7^a, 7|y|^2 in 2Z on Lambda*.  phi_j(r) = L_j^{(21)}(2 pi r/7) exp(-pi r/7).
  (P)   sum_{x in Lam} g0(x) = 7^{-a/2} sum_{y in Lam*} g0^(y)
  (T1)  sum_{x in Lam} cos(2 pi q(x)/7) phi_j(x) = 0  (j even),  sum sin(2 pi q(x)/7) phi_j(x) = 0 (j odd)
  optional (T2): same with 14 instead of 7:  psi_j(r) = L_j(2 pi r/14) exp(-pi r/14), cos/sin(2 pi q/14)
  optional (D1): on Lam*: chi_j(r) = L_j(2 pi r) exp(-pi r): sum_{y} cos(pi |y|^2) chi_j = 0 (j even), sin (j odd)
Certificate: Phi_n <= 0 (n >= n0), Psi_l >= 0 (l >= 1),
   Phi_0 + sum_{7<=n<n0} U_n max(Phi_n,0) - Psi_0 - sum lb_l Psi_l < 0.
"""
import sys, os, json
import mpmath as mp
from gmpy2 import mpq
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '..', 'modular'))
sys.path.insert(0, os.path.join(HERE, '..'))
import hplp
import lam_lp

mp.mp.prec = 600


def toq(x):
    m, e = mp.frexp(x)
    num = int(mp.ldexp(m, 500))
    return mpq(num) * (mpq(2) ** (int(e) - 500))


def build(a, D, N, L, fam):
    """returns names of coefficients, Phi[n] rows (n=0..N), Psi[l] rows (l=0..L), extra B-side rows"""
    cols = []
    for j in range(D):
        cols.append(('g0', j))
    for j in range(D):
        cols.append(('t1', j))
    if 't2' in fam:
        for j in range(D):
            cols.append(('t2', j))
    if 'd1' in fam:
        for j in range(D):
            cols.append(('d1', j))
    pi = mp.pi
    Phi, Psi = [], []
    for n in range(N + 1):
        r = 2 * n
        row = []
        for kind, j in cols:
            if kind == 'g0':
                v = mp.laguerre(j, 21, 2 * pi * r / 7) * mp.exp(-pi * r / 7)
            elif kind == 't1':
                tr = mp.cos(2 * pi * n / 7) if j % 2 == 0 else mp.sin(2 * pi * n / 7)
                v = tr * mp.laguerre(j, 21, 2 * pi * r / 7) * mp.exp(-pi * r / 7)
            elif kind == 't2':
                tr = mp.cos(2 * pi * n / 14) if j % 2 == 0 else mp.sin(2 * pi * n / 14)
                v = tr * mp.laguerre(j, 21, 2 * pi * r / 14) * mp.exp(-pi * r / 14)
            else:
                v = mp.mpf(0)
            row.append(v)
        Phi.append(row)
    sc = mp.mpf(7) ** (22 - a // 2)
    for l in range(L + 1):
        row = []
        for kind, j in cols:
            if kind == 'g0':
                v = sc * (-1) ** j * mp.laguerre(j, 21, 4 * pi * l) * mp.exp(-2 * pi * l)
            elif kind == 'd1':
                # |y|^2 = 2l/7; identity sum_y trig(pi|y|^2) chi_j(|y|^2) = 0 ; may be ADDED to the dual side
                rr = mp.mpf(2 * l) / 7
                tr = mp.cos(pi * rr) if j % 2 == 0 else mp.sin(pi * rr)
                v = sc * tr * mp.laguerre(j, 21, 2 * pi * rr) * mp.exp(-pi * rr)
            else:
                v = mp.mpf(0)
            row.append(v)
        Psi.append(row)
    return cols, Phi, Psi


def run(a, D, N, L, fam, U, n0, log=None):
    lb = lam_lp.known_lb()
    cols, Phi, Psi = build(a, D, N, L, fam)
    dim = len(cols)
    extra = list(range(7, n0))            # slack variables t_n >= max(Phi_n, 0)
    nv = dim + len(extra)
    def pad(row, sl=None):
        r = [toq(v) for v in row] + [mpq(0)] * len(extra)
        if sl is not None:
            r[dim + sl[0]] = mpq(sl[1])
        return r
    ge, labels = [], []
    for n in range(n0, N + 1):
        ge.append(([-x for x in pad(Phi[n])], mpq(0))); labels.append('Phi[%d]<=0' % n)
    for l in range(1, L + 1):
        ge.append((pad(Psi[l]), mpq(0))); labels.append('Psi[%d]>=0' % l)
    for i, n in enumerate(extra):
        ge.append(([-x for x in pad(Phi[n], (i, -1))], mpq(0))); labels.append('t%d>=Phi' % n)
        ge.append((pad([mp.mpf(0)] * dim, (i, 1)), mpq(0))); labels.append('t%d>=0' % n)
    # value: Phi_0 + sum U_n t_n - Psi_0 - sum lb_l Psi_l <= -1
    val = [Phi[0][c] - Psi[0][c] - sum(lb.get(l, 0) * Psi[l][c] for l in range(1, L + 1)) for c in range(dim)]
    row = [-x for x in pad(val)]
    for i, n in enumerate(extra):
        row[dim + i] = mpq(-U[n])
    ge.append((row, mpq(1))); labels.append('value')
    # dummy variable with equality (hplp needs at least one equality)
    ge = [(r + [mpq(0)], h) for r, h in ge]
    eq = [([mpq(0)] * nv + [mpq(1)], mpq(0))]
    sx = hplp.Simplex(eq, ge, [], prec=1500, log=log)
    st = sx.phase1()
    out = {'a': a, 'D': D, 'N': N, 'L': L, 'fam': fam, 'n0': n0, 'status': st}
    if st != 'infeasible':
        ok, c, info = sx.exact_vertex()
        out['vertex_ok'] = bool(ok)
        out['coef'] = [str(x) for x in c][:nv]
        out['labels'] = labels
        out['cols'] = cols
    return out


if __name__ == '__main__':
    a = int(sys.argv[1]); D = int(sys.argv[2]); fam = sys.argv[3].split('+')
    n0 = int(sys.argv[4]) if len(sys.argv) > 4 else 8
    N = int(sys.argv[5]) if len(sys.argv) > 5 else 160
    L = int(sys.argv[6]) if len(sys.argv) > 6 else 30
    U = {7: int(os.environ.get('U7', 14058)), 8: int(os.environ.get('U8', 148995))}
    out = run(a, D, N, L, fam, U, n0)
    print('U7=%d U8=%d ' % (U[7], U[8]), end='')
    print('a=%d D=%d fam=%s n0=%d N=%d L=%d: test function %s' % (a, D, '+'.join(fam), n0, N, L,
          'EXISTS (truncated)' if out['status'] != 'infeasible' else 'none'), out.get('vertex_ok'), flush=True)
    json.dump(out, open(os.path.join(HERE, 'twostep_a%d_D%d_%s_n%d.json' % (a, D, '-'.join(fam), n0)), 'w'))
