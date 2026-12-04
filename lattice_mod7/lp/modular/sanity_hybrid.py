"""Validation of the linking equalities of the hybrid LP (hybrid.py) on explicit lattices.

Test lattices ("K-type": 3-part of the discriminant group cyclic of order 9, eps_7 = -1, eps_9 = +1):
       X = c_i + b1^k + E8^m,   i in {1,2,3},  k = 21 - 4m,  m = 0..5      (rank 44, det 9 * 7^(k+1))
X_3' (the even overlattice of index 3) is  (c_i)_3' + b1^k + E8^m,  and (c_i)_3' is an even binary
lattice of determinant 7, hence isometric to b1 (class number one).  So, independently of basis.pkl,
       theta_{X_3'} = theta_b^(k+1) E4^m,     theta_{(X_3')*} = theta_b(Q)^(k+1) E4(Q^7)^m   (Q = q^(1/7)),
which is the monomial ((k+1)/2, m, 0, 0, 0) of ../level7/lam.py.   a_X = k + 1.

Checks (all exact):
 (1) direct enumeration:  C9_X[9n] (theta series of X_9' = X + 7X*, computed blockwise by span.Series)
     equals the coefficient of q^n of theta_b^(k+1) E4^m           (n <= 49)        [claim (i), indexing]
     B_X[9l]  equals  7^(a_X/2) * scale * B_mon[l]                  (l <= 63)        [claim (ii), indexing]
 (2) code path of the LP:  c_X = coordinates of theta_X in the 172-basis (from its q-expansion only),
     d_X = coordinates of theta_b^(k+1) E4^m in the 15 selected monomials (from its q-expansion only);
     every equality and inequality of the unpruned hybrid systems 'H' and 'Hinf0' built by
     hybrid.build_specs / hybrid.spec_row for the target X (true sqrt(det), eps, minimum 1, lower bounds
     B[j] >= B_X[j]; without U7 and without constraint 3, which are specific to K) holds at (c_X, d_X).
 (3) controls: with d of a DIFFERENT test lattice, or with a wrong a (7^(a/2) off by 7), linking
     equalities must fail;  constraint 3 (A_Lam[n] = A[n], n <= 10) is evaluated on X for information
     (it is K-specific and fails for these X, whose overlattice has new short vectors).
 (4) [option --lp]  end-to-end LP on X = c2 + b1^5 + E8^4:  the hybrid system 'H' for the target X is
     feasible (exact vertex), and minimising sum_j B[j]/max(B_X[j],1) returns exactly (c_X, d_X).
"""
import sys, time
from gmpy2 import mpq
import flint
import span, functionals as fn, problem as pb, hplp, hybrid as hy


def lam_coords(Lm, A):
    """exact coordinates in the 15 selected monomials of the form with expansion A[0..N] (all checked)."""
    rows = [[Lm.data[p]['A'][n] for p in Lm.piv] for n in range(Lm.N + 1)]
    R, den, rk = flint.fmpz_mat(rows).transpose().rref()
    assert rk == 15
    sel, col = [], 0
    for r in range(rk):
        while int(R[r, col]) == 0:
            col += 1
        sel.append(col)
        col += 1
    sol = flint.fmpq_mat([[flint.fmpq(v) for v in rows[n]] for n in sel]).solve(flint.fmpq_mat([[flint.fmpq(int(A[n]))] for n in sel]))
    d = [mpq(int(sol[i, 0].p), int(sol[i, 0].q)) for i in range(15)]
    for n in range(Lm.N + 1):
        assert sum(x * v for x, v in zip(d, rows[n])) == A[n], 'not in the 15-dimensional span (n=%d)' % n
    return d


def target_X(F, X):
    lbB = {j: X['B'][j] for j in range(1, F.JB + 1)}
    lb9 = {7 * j: X['B'][j] for j in range(1, F.JB + 1) if 7 * j <= F.L9}
    return pb.Target(X['sdet'], -X['s7'], 3, 1, lbB, lb9, 'X')


def evaluate(F, T, Lm, system, point, **kw):
    specs = hy.build_specs(F, T, Lm, system, prune=False, u7=False, min_lam=1, **kw)
    cache = {}
    bad_eq = bad_ge = 0
    first = None
    for s in specs:
        v = fn.dot(hy.spec_row(F, T, Lm, s[0], cache), point)
        if (s[2] == 'eq' and v != s[1]) or (s[2] == 'ge' and v < s[1]):
            first = first or hy.spec_label(s)
            if s[2] == 'eq':
                bad_eq += 1
            else:
                bad_ge += 1
    return len(specs), bad_eq, bad_ge, first


def main():
    F = fn.Functionals()
    S = span.Series(F.NA, F.JB, F.L7, F.L9)
    Lm = hy.LamData()
    print('lam.py: %d monomials, 15 selected: %s' % (len(Lm.data), Lm.mons))
    allok = True
    pts = {}
    for m in range(0, 6):
        k = 21 - 4 * m
        for ci in ('c1', 'c2', 'c3'):
            mon = {ci: 1, 'b1': k, 'e8': m}
            X = S.full(mon)
            assert X['rank'] == 44 and X['e7'] == -1 and X['e9'] == 1 and X['s3'] == 3 and X['s7'] == 7 ** ((k + 1) // 2)
            aX = k + 1
            dm = [x for x in Lm.data if x['mon'] == ((k + 1) // 2, m, 0, 0, 0)][0]
            # (1) direct
            ok1 = all(X['C9'][9 * n] == dm['A'][n] for n in range(hy.NLINK_A + 1))
            ok2 = all(mpq(X['B'][9 * l]) == mpq(7) ** (aX // 2) * dm['scale'] * dm['B'][l] for l in range(hy.NLINK_B + 1))
            # (2) LP code path
            cX = F.coords(X['A'])
            dX = lam_coords(Lm, dm['A'])
            T = target_X(F, X)
            res = {}
            for system in ('H', 'Hinf0'):
                res[system] = evaluate(F, T, Lm, system, cX + dX, c3=False)
            ok3 = all(r[1] == 0 and r[2] == 0 for r in res.values())
            # constraint 3 on X (information only)
            n3 = [n for n in range(1, hy.NC3 + 1) if dm['A'][n] != X['A'][n]]
            pts[(ci, m)] = (F, T, cX, dX, X)
            print('X = %s + b1^%d + E8^%d (a_X = %2d): (1) C9_X[9n] = [q^n] theta_b^%d E4^%d (n<=%d): %s;  B_X[9l] = S-row (l<=%d): %s;  '
                  '(2) hybrid H: %d rows, %d eq / %d ineq violated; Hinf0: %d rows, %d / %d violated;  [c3 on X differs at n = %s]'
                  % (ci, k, m, aX, k + 1, m, hy.NLINK_A, ok1, hy.NLINK_B, ok2, res['H'][0], res['H'][1], res['H'][2],
                     res['Hinf0'][0], res['Hinf0'][1], res['Hinf0'][2], n3[:3]), flush=True)
            allok = allok and ok1 and ok2 and ok3
    print('ALL LINKING CHECKS PASSED' if allok else 'SOME CHECK FAILED')
    # (3) controls
    F, T, cX, dX, X = pts[('c2', 4)]
    _, _, _, dY, _ = pts[('c1', 4)]          # same a_X, same overlattice theta: must still pass
    r = evaluate(F, T, Lm, 'H', cX + dY, c3=False)
    print('control: c2+b1^5+E8^4 with d of c1+b1^5+E8^4 (same overlattice theta series): %d eq / %d ineq violated (expected 0/0)' % (r[1], r[2]))
    _, _, _, dZ, _ = pts[('c2', 3)]
    r = evaluate(F, T, Lm, 'H', cX + dZ, c3=False)
    print('control: c2+b1^5+E8^4 with d of c2+b1^9+E8^3 (different lattice): %d eq / %d ineq violated, first: %s (expected > 0)' % (r[1], r[2], r[3]))
    Tw = pb.Target(X['sdet'], -7 * X['s7'], 3, 1, T.lbB, T.lb9, 'X-wrong-a')
    specs = [s for s in hy.build_specs(F, Tw, Lm, 'H', prune=False, u7=False, c3=False, min_lam=1)
             if s[2] == 'eq' and any(t[1] == 'LB' for t in s[0])]
    cache = {}
    bad = sum(fn.dot(hy.spec_row(F, Tw, Lm, s[0], cache), cX + dX) != s[1] for s in specs)
    print('control: wrong a (7^(a/2) multiplied by 7): %d of %d equalities involving B_Lam violated (expected > 0)' % (bad, len(specs)))
    r = evaluate(F, T, Lm, 'H', cX + dX, c3=True)
    print('information: constraint 3 (A_Lam[n] = A[n], n <= 10) on X: %d eq violated (K-specific, not expected to hold for X)' % r[1])
    if '--lp' in sys.argv:
        lp_test(F, Lm, pts[('c2', 4)])


def lp_test(F, Lm, pt):
    F, T, cX, dX, X = pt
    objterms = [(mpq(1, max(X['B'][j], 1)), 'B', j) for j in range(1, F.JB + 1)]
    t0 = time.time()
    P = hy.HProblem(F, T, Lm, 'H', prune=True, objectives=[('sumB', objterms)], u7=False, c3=False, min_lam=1)
    print('[LP] X = c2 + b1^5 + E8^4, system H: %d equalities, rank %d (consistent: %s), %d inequalities, 187 variables'
          % (len(P.all_eq_specs), P.eq_rank, P.eq_consistent, len(P.ge)), flush=True)
    sx = hplp.Simplex(P.eq, P.ge, P.obj, log=lambda *a: print('     ', *a, flush=True))
    st = sx.phase1()
    ok, c, info = sx.exact_vertex()
    print('[LP] status: %s after %d pivots (%.0fs); exact vertex check: %s %s' % (st, sx.npiv, time.time() - t0, ok, info), flush=True)
    assert st == 'feasible' and ok
    res, val = sx.optimise(0, 'min')
    ok, c, info = sx.exact_vertex()
    okd, bound = sx.exact_dual(0, 'min')[:2]
    v = sx.exact_value(0, c)
    same = all(mpq(int(ci.p), int(ci.q)) == x for ci, x in zip(c, cX + dX))
    true_val = sum(mpq(X['B'][j], max(X['B'][j], 1)) for j in range(1, F.JB + 1))
    print('[LP] min sum_j B[j]/max(B_X[j],1): %s, %d pivots (%.0fs); primal exact: %s, dual exact: %s, value == dual bound: %s, '
          'value == value at theta_X: %s, optimal vertex == (c_X, d_X): %s'
          % (res, sx.npiv, time.time() - t0, ok, okd, v == bound, mpq(int(v.p), int(v.q)) == true_val, same))


if __name__ == '__main__':
    main()
