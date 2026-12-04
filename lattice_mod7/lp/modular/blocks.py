"""Block lattices and their exact theta series.

Every lattice used in this directory is an orthogonal sum of the "blocks" defined here.
For a block B (even, level dividing 63) we need four lattices

    B                         (theta series in q,        exponent n = norm/2)
    B*                        (theta series in q^(1/63), exponent j = 63*norm/2)
    B_7' = B* ∩ B/7 = B + 9B* (theta series in q^(1/7),  exponent l = 7*norm/2)
    B_9' = B* ∩ B/9 = B + 7B* (theta series in q^(1/9),  exponent l = 9*norm/2)

(B + 9B* = B* ∩ B/7 because B*/B = D_3 + D_7 with 9 D_3 = 0 and 9 bijective on D_7; same for 7.)
All four operations are compatible with orthogonal sums, so the theta series of the corresponding
lattices of a sum of blocks are products of the block series.

Series are stored as python lists of ints, indexed by the exponent (n, j or l above).
"""
from fractions import Fraction
from math import gcd, isqrt
import flint

LEVEL = 63

# ----------------------------------------------------------------------------------------------
# binary blocks: Gram matrices [[a, b], [b, c]] (a, c even)
# ----------------------------------------------------------------------------------------------
def _scaled(g, s):
    return [[s * g[0][0], s * g[0][1]], [s * g[1][0], s * g[1][1]]]


A2 = [[2, 1], [1, 2]]      # det 3
B7 = [[2, 1], [1, 4]]      # det 7
BINARY = {
    'a1': A2, 'a3': _scaled(A2, 3), 'a7': _scaled(A2, 7), 'a21': _scaled(A2, 21),
    'b1': B7, 'b3': _scaled(B7, 3), 'b9': _scaled(B7, 9),
    'c1': [[2, 1], [1, 32]], 'c2': [[4, 1], [1, 16]], 'c3': [[8, 1], [1, 8]],   # discriminant -63
}
# quadratic character of the block (theta in M_1(Gamma_0(N), chi)): 3 -> chi_{-3}, 7 -> chi_{-7}
# (chi_{-63} agrees with chi_{-7} away from 3).  Trivial total character <=> even number of each.
CHARTYPE = {'a1': 3, 'a3': 3, 'a7': 3, 'a21': 3, 'b1': 7, 'b3': 7, 'b9': 7, 'c1': 7, 'c2': 7, 'c3': 7,
            'e8': 0}
RANK = {k: 2 for k in BINARY}
RANK['e8'] = 8
NAMES = list(BINARY) + ['e8']


def fmat(g):
    return [[Fraction(x) for x in row] for row in g]


def inv2(g):
    a, b, c = Fraction(g[0][0]), Fraction(g[0][1]), Fraction(g[1][1])
    d = a * c - b * b
    return [[c / d, -b / d], [-b / d, a / d]]


def det2(g):
    return Fraction(g[0][0]) * Fraction(g[1][1]) - Fraction(g[0][1]) ** 2


def sublattice_gram(g, m):
    """Gram matrix (rational) of B + m B* for the binary even lattice B with Gram g (level | 63)."""
    gi = inv2(g)
    # generators in coordinates of the basis of B: e1, e2, m*gi[:,0], m*gi[:,1]; scale by 63
    gens = [[LEVEL, 0], [0, LEVEL]]
    for col in range(2):
        v = [m * gi[0][col] * LEVEL, m * gi[1][col] * LEVEL]
        assert all(x.denominator == 1 for x in v)
        gens.append([int(v[0]), int(v[1])])
    H = flint.fmpz_mat(gens).hnf()          # row HNF; nonzero rows form a basis of the row lattice
    basis = [[int(H[i, 0]), int(H[i, 1])] for i in range(2)]
    assert all(int(H[i, j]) == 0 for i in range(2, 4) for j in range(2))
    gf = fmat(g)
    out = [[None, None], [None, None]]
    for i in range(2):
        for j in range(2):
            out[i][j] = sum(Fraction(basis[i][k], LEVEL) * gf[k][l] * Fraction(basis[j][l], LEVEL)
                            for k in range(2) for l in range(2))
    return out


def binary_theta(gram, scale, nmax):
    """Exact theta series of the binary lattice with rational Gram matrix `gram`:
    list t with t[e] = #{x in Z^2 : scale * (x^T gram x)/2 = e}, 0 <= e <= nmax.
    `scale`*norm/2 must be an integer for all vectors (asserted)."""
    a, b, c = Fraction(gram[0][0]), Fraction(gram[0][1]), Fraction(gram[1][1])
    den = 1
    for x in (a, b, c):
        den = den * x.denominator // gcd(den, x.denominator)
    A, Bq, C = int(a * den), int(b * den), int(c * den)     # integer form A x^2 + 2 B x y + C y^2 = den*norm
    D = A * C - Bq * Bq
    assert A > 0 and D > 0
    # e = scale * norm / 2 = scale * F / (2 den)  with F = A x^2 + 2Bxy + C y^2
    Fmax = (2 * den * nmax) // scale
    t = [0] * (nmax + 1)
    # F = (D y^2 + (A x + B y)^2) / A  =>  y^2 <= A*Fmax/D
    ymax = isqrt(A * Fmax // D) + 1
    for y in range(-ymax, ymax + 1):
        rem = A * Fmax - D * y * y
        if rem < 0:
            continue
        r = isqrt(rem)
        # |A x + B y| <= r
        lo = -((r + Bq * y) // A) - 1
        hi = (r - Bq * y) // A + 1
        for x in range(lo, hi + 1):
            F = A * x * x + 2 * Bq * x * y + C * y * y
            if F > Fmax:
                continue
            num = scale * F
            assert num % (2 * den) == 0, (gram, scale, x, y)
            t[num // (2 * den)] += 1
    return t


def e4_series(step, nmax):
    """E_4(q) = theta_{E8} written in the variable q^(1/step): list of length nmax+1."""
    t = [0] * (nmax + 1)
    t[0] = 1
    m = 1
    while m * step <= nmax:
        s3 = sum(d ** 3 for d in range(1, m + 1) if m % d == 0)
        t[m * step] = 240 * s3
        m += 1
    return t


class Block:
    """All exact data of one block."""

    def __init__(self, name, NA, JB, L7, L9):
        self.name = name
        self.rank = RANK[name]
        if name == 'e8':
            self.det = Fraction(1)
            self.d3 = 1          # |D_3|
            self.d7 = 1          # |D_7|
            self.thA = e4_series(1, NA)
            self.thB = e4_series(63, JB)
            self.th7 = e4_series(7, L7)
            self.th9 = e4_series(9, L9)
            self.gram = None
            return
        g = BINARY[name]
        self.gram = g
        d = int(det2(g))
        self.det = Fraction(d)
        d3 = 1
        while d % 3 == 0:
            d //= 3
            d3 *= 3
        d7 = 1
        while d % 7 == 0:
            d //= 7
            d7 *= 7
        assert d == 1
        self.d3, self.d7 = d3, d7
        self.gram_dual = inv2(g)
        self.gram7 = sublattice_gram(g, 9)    # B_7' = B + 9 B*
        self.gram9 = sublattice_gram(g, 7)    # B_9' = B + 7 B*
        # index checks: [B_7' : B] = |D_7|, [B_9' : B] = |D_3|
        assert det2(self.gram7) * d7 * d7 == self.det
        assert det2(self.gram9) * d3 * d3 == self.det
        self.thA = binary_theta(g, 1, NA)
        self.thB = binary_theta(self.gram_dual, 63, JB)
        self.th7 = binary_theta(self.gram7, 7, L7)
        self.th9 = binary_theta(self.gram9, 9, L9)


def make_blocks(NA, JB, L7, L9, names=NAMES):
    return {n: Block(n, NA, JB, L7, L9) for n in names}


if __name__ == '__main__':
    bl = make_blocks(12, 63, 14, 18)
    for n, b in bl.items():
        print(n, 'det', b.det, '|D3|', b.d3, '|D7|', b.d7)
        print('   A :', b.thA)
        print('   B :', [(j, c) for j, c in enumerate(b.thB) if c][:8])
        print('   7\':', [(j, c) for j, c in enumerate(b.th7) if c][:8])
        print('   9\':', [(j, c) for j, c in enumerate(b.th9) if c][:8])
