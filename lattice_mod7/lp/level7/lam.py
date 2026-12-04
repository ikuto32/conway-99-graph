"""Theta series of Lambda = K_3' (even lattice of rank 44, det 7^a, level 7) in M_22(Gamma_0(7)).

Lambda = K + Z*(v0/3), v0 in K with v0 = (1,...,1) mod 3; Lambda* / Lambda = F_7^a.
Spanning set of M_22(Gamma_0(7)) (dimension 15): monomials
    theta_b(tau)^(2m) E4(tau)^i E4(7 tau)^j E6(tau)^k E6(7 tau)^l,   2m + 4i + 4j + 6k + 6l = 22,
theta_b = theta series of the binary form x^2 + x y + 2 y^2 (discriminant -7, 7-modular).
S-transform (Q = q^(1/7)):
    -(f|_22 S) = (-1)^(m+1) 7^(-(m+4j+6l)) theta_b(Q)^(2m) E4(Q^7)^i E4(Q)^j E6(Q^7)^k E6(Q)^l
and for f = theta_Lambda:  -(f|S) = 7^(-a/2) theta_{Lambda*},  theta_{Lambda*} = sum_l B[l] Q^l,
B[l] = #{y in Lambda* : y.y = 2l/7}.
"""
import sys, os, json, itertools
import flint
from gmpy2 import mpq

N = 140            # A[n], n <= N
L = 7 * N          # B[l], l <= L


def sigma(k, n):
    return sum(d ** k for d in range(1, n + 1) if n % d == 0)


def trunc(p, n):
    return flint.fmpz_poly(p.coeffs()[:n + 1])


def series():
    e4 = flint.fmpz_poly([1] + [240 * sigma(3, n) for n in range(1, L + 1)])
    e6 = flint.fmpz_poly([1] + [-504 * sigma(5, n) for n in range(1, L + 1)])
    th = [0] * (L + 1)
    R = int((2 * L) ** 0.5) + 3
    for x in range(-2 * R, 2 * R + 1):
        for y in range(-R, R + 1):
            v = x * x + x * y + 2 * y * y
            if v <= L:
                th[v] += 1
    th = flint.fmpz_poly(th)
    return e4, e6, th


def subst7(p):
    """p(q) -> p(q^7), truncated at L."""
    c = p.coeffs()
    out = [0] * (L + 1)
    for n, v in enumerate(c):
        if 7 * n <= L:
            out[7 * n] = v
    return flint.fmpz_poly(out)


def power(p, e):
    r = flint.fmpz_poly([1])
    for _ in range(e):
        r = trunc(r * p, L)
    return r


def build():
    e4, e6, th = series()
    e4_7, e6_7 = subst7(e4), subst7(e6)
    th2 = trunc(th * th, L)
    mons = []
    for m in range(0, 12):
        for i in range(0, 6):
            for j in range(0, 6):
                for k in range(0, 4):
                    for l in range(0, 4):
                        if 2 * m + 4 * i + 4 * j + 6 * k + 6 * l == 22:
                            mons.append((m, i, j, k, l))
    P = {}
    def pw(name, p, e):
        if (name, e) not in P:
            P[(name, e)] = power(p, e)
        return P[(name, e)]
    data = []
    for (m, i, j, k, l) in mons:
        # at infinity: th2(q)^m e4(q)^i e4(q^7)^j e6(q)^k e6(q^7)^l
        A = pw('t', th2, m)
        for nm, p, e in (('e4', e4, i), ('e47', e4_7, j), ('e6', e6, k), ('e67', e6_7, l)):
            A = trunc(A * pw(nm, p, e), L)
        # at 0 (variable Q): th2(Q)^m e4(Q^7)^i e4(Q)^j e6(Q^7)^k e6(Q)^l
        B = pw('t', th2, m)
        for nm, p, e in (('e47', e4_7, i), ('e4', e4, j), ('e67', e6_7, k), ('e6', e6, l)):
            B = trunc(B * pw(nm, p, e), L)
        ca = [int(x) for x in A.coeffs()] + [0] * (L + 1)
        cb = [int(x) for x in B.coeffs()] + [0] * (L + 1)
        scale = mpq((-1) ** (m + 1), 7 ** (m + 4 * j + 6 * l))
        data.append({'mon': (m, i, j, k, l), 'A': ca[:N + 1], 'B': cb[:L + 1], 'scale': scale})
    return data


def select(data, nco=60):
    """indices of a maximal independent subset (by the first nco coefficients at infinity)."""
    M = flint.fmpz_mat([[d['A'][n] for d in data] for n in range(nco)])
    R, den, rank = M.rref()
    piv, col = [], 0
    for r in range(rank):
        while int(R[r, col]) == 0:
            col += 1
        piv.append(col)
        col += 1
    return piv, rank


if __name__ == '__main__':
    data = build()
    piv, rank = select(data)
    print('monomials', len(data), 'rank', rank)
    print('selected', [data[p]['mon'] for p in piv])
    # sanity: b^22 (m=11): theta*(Q) = 7^11 * (-(f|S)) must be theta_b(Q)^22 with constant term 1
    d = [x for x in data if x['mon'] == (11, 0, 0, 0, 0)][0]
    print('b^22: A', d['A'][:4], ' 7^11*(-f|S)', [int(7 ** 11 * d['scale'] * v) for v in d['B'][:4]])
