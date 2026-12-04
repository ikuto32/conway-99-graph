"""(V3b) End-to-end LP sanity test on an explicit lattice X of the same type as K.

X = c2 + B7^5 + E8^4  (rank 44, level 63, det 9*7^6: 3-part Z/9, 7-part non-split of rank a = 6,
min X = 2).  It is not in the spanning set (E8 is not used there).

 (a) theta_X (coordinates from the q-expansion at infinity only) satisfies EVERY constraint of the
     variants 'inf0', 'full', 'extra' (unpruned), with X's true data:
         sD = 3*7^3, s7 = -7^3, s9 = 3, min = 2, lower bounds B[j] >= B_X[j] (all j) and
         C9[7j] >= B_X[j]   (exact check; this tests every index convention of problem.py);
 (b) the LP solver finds the system feasible, and the vertex passes the exact check;
 (c) minimising  sum_j B[j]/max(B_X[j],1)  over the feasible set must give exactly theta_X
     (the lower bounds B[j] >= B_X[j] make theta_X the unique minimiser); the exact optimal vertex
     is compared with the coordinates of theta_X, and the optimum is certified by exact duals;
 (d) control: the same system with the wrong sign eps_7 = +1 (s7 = +7^3) is run through the
     solver; theta_X itself then violates C7[0] = 1, and we report what the LP says.
Usage: python sanity_lp.py [variant ...]   (default: inf0 full extra)
"""
import sys, time
from gmpy2 import mpq
import flint
import span, functionals as fn, problem as pb, hplp

MON = {'c2': 1, 'b1': 5, 'e8': 4}


def main(variants):
    F = fn.Functionals()
    S = span.Series(F.NA, F.JB, F.L7, F.L9)
    X = S.full(MON)
    cX = F.coords(X['A'])
    assert X['e7'] == -1 and X['e9'] == 1 and X['s3'] == 3
    lbB = {j: X['B'][j] for j in range(1, F.JB + 1)}
    lb9 = {7 * j: X['B'][j] for j in range(1, F.JB + 1) if 7 * j <= F.L9}
    T = pb.Target(X['sdet'], -X['s7'], 3, 1, lbB, lb9, 'X')
    print('X =', MON, ' sqrt(det) =', X['sdet'], ' A[1..3] =', X['A'][1:4])
    for variant in variants:
        # (a) exact check of the true theta series against the unpruned system
        P0 = pb.Problem(F, T, variant, prune=False)
        bad = 0
        for (row, rhs), spec in zip(P0.eq, P0.eq_specs):
            bad += fn.dot(row, cX) != rhs
        tight = 0
        for (row, rhs), spec in zip(P0.ge, P0.ge_specs):
            v = fn.dot(row, cX)
            if v < rhs:
                bad += 1
                if bad < 5:
                    print('   VIOLATED:', pb.spec_label(spec), float(v))
            tight += v == rhs
        print('[%s] (a) theta_X against %d equalities + %d inequalities (unpruned): %d violated, %d tight'
              % (variant, len(P0.eq), len(P0.ge), bad, tight))
        assert bad == 0
        # (b), (c): LP
        objterms = [(mpq(1, max(X['B'][j], 1)), 'B', j) for j in range(1, F.JB + 1)]
        P = pb.Problem(F, T, variant, prune=True, objectives=[('sumB', objterms)])
        t0 = time.time()
        sx = hplp.Simplex(P.eq, P.ge, P.obj, log=lambda *a: print('     ', *a, flush=True))
        st = sx.phase1()
        ok, c, info = sx.exact_vertex()
        print('[%s] (b) LP status: %s after %d pivots (%.0fs); exact vertex check: %s %s'
              % (variant, st, sx.npiv, time.time() - t0, ok, info))
        assert st == 'feasible' and ok
        res, val = sx.optimise(0, 'min')
        ok, c, info = sx.exact_vertex()
        okd, bound = sx.exact_dual(0, 'min')[:2]
        exact_val = sx.exact_value(0, c)
        same = all(mpq(int(ci.p), int(ci.q)) == x for ci, x in zip(c, cX))
        true_val = sum(mpq(X['B'][j], max(X['B'][j], 1)) for j in range(1, F.JB + 1))
        print('[%s] (c) min sum_j B[j]/max(B_X[j],1): %s, %d pivots (%.0fs); primal exact: %s, dual exact: %s, '
              'value == dual bound: %s, value == value at theta_X: %s, optimal vertex == theta_X: %s'
              % (variant, res, sx.npiv, time.time() - t0, ok, okd, exact_val == bound,
                 mpq(int(exact_val.p), int(exact_val.q)) == true_val, same))
        assert ok and okd and exact_val == bound and same
    # (d) wrong sign control
    variant = 'full'
    Tw = pb.Target(X['sdet'], +X['s7'], 3, 1, lbB, lb9, 'X-wrong-eps7')
    P = pb.Problem(F, Tw, variant, prune=True)
    sx = hplp.Simplex(P.eq, P.ge, P.obj, log=lambda *a: print('     ', *a, flush=True))
    st = sx.phase1()
    if st == 'infeasible':
        ok, lam, y, value = sx.exact_farkas()
        print('[full, wrong eps_7] (d) LP status: infeasible; exact Farkas certificate valid: %s' % ok)
    else:
        ok, c, info = sx.exact_vertex()
        print('[full, wrong eps_7] (d) LP status: feasible (exact check %s) -- wrong sign NOT detected by this system' % ok)


if __name__ == '__main__':
    main(sys.argv[1:] or ['inf0', 'full', 'extra'])
