"""Spanning set of M_22(Gamma_0(63)) by theta series of rank-44 sums of binary blocks, with the
exact expansions at the four cusps.

dim M_22(Gamma_0(63)) = (k-1)(g-1) + (k/2) * #cusps = 21*4 + 11*8 = 172
   (index 96, 8 cusps, genus 5, no elliptic points; Sturm bound k*index/12 = 176).

A "monomial" is a dict {block name: multiplicity}; the lattice is the orthogonal sum.  Trivial
character <=> even number of chi_{-3}-type blocks and even number of chi_{-7}-type blocks
(equivalently |D_3| and |D_7| ... the determinant is a square).

For a monomial L the stored data are
    A  : theta_L           coefficients of q^n,        n <= NA
    B  : theta_{L*}        coefficients of q^(j/63),   j <= JB
    C7 : theta_{L_7'}      coefficients of q^(l/7),    l <= L7
    C9 : theta_{L_9'}      coefficients of q^(l/9),    l <= L9
    sdet = sqrt(det L), s7 = sqrt|D_7(L)|, s3 = sqrt|D_3(L)|  (integers),
    e7, e9 = eps_7(L), eps_9(L) in {+1, -1}  (products of the numerically determined block values
             from eps.json; real because the character is trivial).

Transformation laws (weight 22, f|M = (c tau + d)^(-22) f(M tau)):
    theta_L | S  = -(1/sdet) theta_{L*},  theta_L | M7 = (e7/s7) theta_{L_7'},  theta_L | M9 = (e9/s3) theta_{L_9'}.

Running this file selects 172 linearly independent monomials (fixed seed) and writes basis.pkl.
"""
import os, sys, json, pickle, random, time
from math import isqrt
import flint
import blocks as bk

HERE = os.path.dirname(os.path.abspath(__file__))
DIM = 172
STURM = 176
# truncation orders of the four expansions
NA, JB, L7, L9 = 260, 567, 280, 441
PRIME = (1 << 61) - 1


def dimension_formula():
    """dim M_k(Gamma_0(N)) for N = 63, k = 22, from index / cusps / elliptic points."""
    N, k = 63, 22
    index = N
    for p in (3, 7):
        index = index * (p + 1) // p
    from math import gcd
    def phi(n):
        return sum(1 for i in range(1, n + 1) if gcd(i, n) == 1)
    cusps = sum(phi(gcd(d, N // d)) for d in range(1, N + 1) if N % d == 0)
    # elliptic points of Gamma_0(N): nu2 = #{x mod N: x^2 + 1 = 0}, nu3 = #{x mod N: x^2 + x + 1 = 0}
    nu2 = sum(1 for x in range(N) if (x * x + 1) % N == 0)
    nu3 = sum(1 for x in range(N) if (x * x + x + 1) % N == 0)
    assert nu2 == 0 and nu3 == 0
    g = 1 + index // 12 - nu2 // 4 - nu3 // 3 - cusps // 2
    dim = (k - 1) * (g - 1) + (k // 2) * cusps + (k // 4) * nu2 + (k // 3) * nu3
    return index, cusps, g, dim, k * index // 12


class Series:
    """Caches block series (as fmpz_poly) and their powers; multiplies them out for monomials."""

    def __init__(self, NA=NA, JB=JB, L7=L7, L9=L9):
        self.N = {'A': NA, 'B': JB, '7': L7, '9': L9}
        self.blocks = bk.make_blocks(NA, JB, L7, L9)
        self.eps = json.load(open(os.path.join(HERE, 'eps.json')))
        self.poly = {}
        for n, b in self.blocks.items():
            self.poly[n] = {'A': flint.fmpz_poly(b.thA), 'B': flint.fmpz_poly(b.thB),
                            '7': flint.fmpz_poly(b.th7), '9': flint.fmpz_poly(b.th9)}
        self.pw = {}

    def power(self, n, kind, e):
        key = (n, kind, e)
        if key not in self.pw:
            self.pw[key] = self.poly[n][kind].pow_trunc(e, self.N[kind] + 1)
        return self.pw[key]

    def series(self, mon, kind):
        """exact series (list of python ints, length N+1) of the given kind for a monomial."""
        N = self.N[kind]
        p = flint.fmpz_poly([1])
        for n, e in sorted(mon.items()):
            if e:
                p = p.mul_low(self.power(n, kind, e), N + 1)
        c = [int(x) for x in p.coeffs()]
        return c + [0] * (N + 1 - len(c))

    def invariants(self, mon):
        """(rank, sdet, s7, s3, e7, e9) or None if the character is non-trivial."""
        rank = sum(bk.RANK[n] * e for n, e in mon.items())
        det = d7 = d3 = 1
        k7 = k9 = 0
        for n, e in mon.items():
            b = self.blocks[n]
            det *= int(b.det) ** e
            d7 *= b.d7 ** e
            d3 *= b.d3 ** e
            k7 += self.eps[n]['eps7'] * e
            k9 += self.eps[n]['eps9'] * e
        sdet, s7, s3 = isqrt(det), isqrt(d7), isqrt(d3)
        if sdet * sdet != det:
            return None
        assert s7 * s7 == d7 and s3 * s3 == d3 and det == d3 * d7
        assert k7 % 4 == 0 and k9 % 4 == 0, (mon, k7, k9)      # eps real
        e7 = 1 if k7 % 8 == 0 else -1
        e9 = 1 if k9 % 8 == 0 else -1
        # consistency with S: eps_7 eps_9 = i^(-rank/2)
        assert (k7 + k9 + rank) % 8 == 0
        return rank, sdet, s7, s3, e7, e9

    def full(self, mon):
        inv = self.invariants(mon)
        rank, sdet, s7, s3, e7, e9 = inv
        return {'mon': dict(mon), 'rank': rank, 'sdet': sdet, 's7': s7, 's3': s3, 'e7': e7, 'e9': e9,
                'A': self.series(mon, 'A'), 'B': self.series(mon, 'B'),
                'C7': self.series(mon, '7'), 'C9': self.series(mon, '9')}


def random_monomial(rng, names, weight=22):
    while True:
        mon = {}
        # random composition with a random subset of the generators, to get sparse and dense monomials
        k = rng.randint(1, len(names))
        sub = rng.sample(names, k)
        for _ in range(weight):
            n = rng.choice(sub)
            mon[n] = mon.get(n, 0) + 1
        n3 = sum(e for n, e in mon.items() if bk.CHARTYPE[n] == 3)
        n7 = sum(e for n, e in mon.items() if bk.CHARTYPE[n] == 7)
        if n3 % 2 == 0 and n7 % 2 == 0:
            return mon


def independent_rows(rows, ncols):
    """indices of a greedy maximal independent subset of integer rows (mod PRIME), and the rank."""
    M = flint.nmod_mat(ncols, len(rows), [rows[j][i] % PRIME for i in range(ncols) for j in range(len(rows))], PRIME)
    R, rank = M.rref()
    piv = []
    col = 0
    for i in range(rank):
        while int(R[i, col]) == 0:
            col += 1
        piv.append(col)
        col += 1
    return piv, rank


def main():
    t0 = time.time()
    index, cusps, g, dim, sturm = dimension_formula()
    print('Gamma_0(63): index %d, cusps %d, genus %d, dim M_22 = %d, Sturm bound %d' % (index, cusps, g, dim, sturm))
    assert (index, cusps, g, dim, sturm) == (96, 8, 5, DIM, STURM)
    S = Series()
    rng = random.Random(20261204)
    names = list(bk.BINARY)            # binary blocks only (E8 is kept for independent tests)
    cands, seen = [], set()
    while len(cands) < 700:
        mon = random_monomial(rng, names)
        key = tuple(sorted(mon.items()))
        if key in seen:
            continue
        seen.add(key)
        cands.append(mon)
    rowsA = [S.series(m, 'A') for m in cands]
    print('candidates: %d  (%.1fs)' % (len(cands), time.time() - t0))
    # rank using only the coefficients up to the Sturm bound, and using all NA+1 coefficients
    piv, rank_sturm = independent_rows([r[:STURM + 1] for r in rowsA], STURM + 1)
    piv_all, rank_all = independent_rows(rowsA, NA + 1)
    print('rank of the %d candidate theta series: %d (coefficients n <= %d), %d (n <= %d)'
          % (len(cands), rank_sturm, STURM, rank_all, NA))
    assert rank_sturm == DIM == rank_all, 'theta series of binary blocks do not span'
    assert piv == piv_all
    basis = [S.full(cands[i]) for i in piv]
    # exact rank check over Q of the selected 172 series
    M = flint.fmpz_mat([b['A'][:STURM + 1] for b in basis])
    assert M.rank() == DIM
    print('selected %d monomials, exact rank over Q = %d (first: %s)' % (len(basis), M.rank(), basis[0]['mon']))
    used = {}
    for b in basis:
        for n in b['mon']:
            used[n] = used.get(n, 0) + 1
    print('blocks used (number of basis monomials containing them):', used)
    print('eps_7 = -1 for %d basis lattices, eps_9 = -1 for %d' % (sum(b['e7'] < 0 for b in basis), sum(b['e9'] < 0 for b in basis)))
    pickle.dump({'NA': NA, 'JB': JB, 'L7': L7, 'L9': L9, 'basis': basis},
                open(os.path.join(HERE, 'basis.pkl'), 'wb'))
    print('wrote basis.pkl  (%.1fs)' % (time.time() - t0))


if __name__ == '__main__':
    main()
