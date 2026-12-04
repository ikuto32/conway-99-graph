"""(V3a) Exact end-to-end identity test of the four-cusp functionals.

For explicit even lattices X of rank 44 and level 63 (sums of blocks, most of them containing E8,
which is not used in the spanning set) we compute
   * directly (products of block series): theta_X, theta_{X*}, theta_{X_7'}, theta_{X_9'};
   * the coordinates c of theta_X in the spanning set from its q-expansion at infinity only
     (172 coefficients; all NA+1 coefficients are then checked), and from c the predictions
        theta_{X*}   = sqrt(det X)            * beta(c)
        theta_{X_7'} = eps_7(X) sqrt|D_7(X)|  * gamma(c)
        theta_{X_9'} = eps_9(X) sqrt|D_3(X)|  * delta(c)
     where eps_7(X), eps_9(X) are the values CLAIMED by the Gauss-sum rule (eps = 1/g).
The two computations must agree coefficient by coefficient (exact rational arithmetic).
A wrong sign / scaling / index convention anywhere makes this fail (e.g. the constant term of the
predicted series would not be 1).
"""
import json, os, sys
from gmpy2 import mpq
import span, functionals as fn, blocks as bk

HERE = os.path.dirname(os.path.abspath(__file__))

TESTS = [
    # K-type: 3-part cyclic of order 9, 7-part of even rank a (non-split, since rank = 44 = 4 mod 8)
    ('K-type a=2', {'c1': 1, 'b1': 1, 'e8': 5}),
    ('K-type a=6', {'c2': 1, 'b1': 5, 'e8': 4}),
    ('K-type a=10', {'c3': 1, 'b1': 9, 'e8': 3}),
    ('K-type a=22', {'c3': 1, 'b1': 21}),
    ('K-type a=22', {'c1': 1, 'b1': 21}),
    # other discriminant forms
    ('7-part (Z/7)^2 only', {'e8': 5, 'b1': 2}),
    ('split 7-part, 3-part (Z/3)^2', {'a1': 2, 'b1': 4, 'e8': 4}),
    ('3-part (Z/3)^4', {'a1': 4, 'b1': 2, 'e8': 4}),
    ('mixed', {'a21': 2, 'b9': 2, 'c2': 2, 'e8': 4}),
    ('mixed', {'a3': 1, 'a7': 1, 'b3': 3, 'c1': 1, 'e8': 4}),
    ('mixed', {'a1': 2, 'b3': 1, 'b9': 1, 'c1': 1, 'c3': 1, 'e8': 4}),
]


def gauss_eps(S, mon):
    """claimed eps_7, eps_9 = inverse normalized Gauss sums of the 7- and 3-parts (from eps.json g7, g3)."""
    k7 = sum(S.eps[n]['g7'] * e for n, e in mon.items()) % 8
    k3 = sum(S.eps[n]['g3'] * e for n, e in mon.items()) % 8
    assert k7 % 4 == 0 and k3 % 4 == 0
    return (1 if k7 == 0 else -1), (1 if k3 == 0 else -1)


def main():
    F = fn.Functionals()
    S = span.Series(F.NA, F.JB, F.L7, F.L9)
    inbasis = {tuple(sorted(b['mon'].items())) for b in F.basis}
    allok = True
    for label, mon in TESTS:
        rank = sum(bk.RANK[n] * e for n, e in mon.items())
        assert rank == 44
        X = S.full(mon)
        e7, e9 = gauss_eps(S, mon)
        c = F.coords(X['A'])
        okB = all(X['sdet'] * fn.dot(F.MB[j], c) == X['B'][j] for j in range(F.JB + 1))
        ok7 = all(e7 * X['s7'] * fn.dot(F.M7[l], c) == X['C7'][l] for l in range(F.L7 + 1))
        ok9 = all(e9 * X['s3'] * fn.dot(F.M9[l], c) == X['C9'][l] for l in range(F.L9 + 1))
        # negative control: the opposite sign of eps_7 must fail
        neg7 = all(-e7 * X['s7'] * fn.dot(F.M7[l], c) == X['C7'][l] for l in range(F.L7 + 1))
        nz = sum(1 for v in c if v != 0)
        print('%-22s %-40s det = 3^%d 7^%d  eps_7=%+d eps_9=%+d  in spanning set: %s  nonzero coords: %d'
              % (label, mon, round(2 * _log(X['s3'], 3)), round(2 * _log(X['s7'], 7)), e7, e9,
                 tuple(sorted(mon.items())) in inbasis, nz))
        print('      theta_X* (%d coeffs): %s   theta_X_7\' (%d coeffs): %s   theta_X_9\' (%d coeffs): %s   [wrong eps_7 sign passes: %s]'
              % (F.JB + 1, okB, F.L7 + 1, ok7, F.L9 + 1, ok9, neg7))
        print('      first coefficients  A:', [(n, v) for n, v in enumerate(X['A']) if v][:4],
              ' 7\':', [(n, v) for n, v in enumerate(X['C7']) if v][:4])
        allok = allok and okB and ok7 and ok9 and not neg7
    print('ALL IDENTITIES HOLD' if allok else 'SOME IDENTITY FAILED')
    return allok


def _log(x, b):
    import math
    return math.log(x) / math.log(b)


if __name__ == '__main__':
    sys.exit(0 if main() else 1)
