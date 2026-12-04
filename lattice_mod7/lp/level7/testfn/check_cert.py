"""Standalone rigorous checker for the test-function certificates (rank 44, level 7).

    python check_cert.py CERT.json [--pi-digits P] [--quiet]

Only exact rational arithmetic is used (fractions.Fraction, or gmpy2.mpq when available -- same
semantics, faster).  No floating point enters any decision (floats are used for printing only).

STATEMENT THAT IS CHECKED
-------------------------
Lambda: even lattice of rank 44, det 7^a, Lambda*/Lambda = (Z/7)^a, norms of Lambda* in (2/7)Z.
q(x) = x.x/2,  A_n = #{x in Lambda: q(x) = n},  B_l = #{y in Lambda*: q(y) = l/7}.
For polynomials p_0..p_6 (the certificate; p_c depends only on c mod 7) put, with X = pi |x|^2,
    g_c(x) = p_c(pi |x|^2) e^(-pi |x|^2/7),      q_c = D_{22,1/7} p_c   (dualPoly, see lam()/dual_poly()),
    Kl(c,c') = sum_{k=1}^{6} cos(2 pi (kbar c + k c')/7),
    P_c(X)  = p_c(X) + (1/7) sum_{c'} Kl(c,c') q_{c'}(X/49),        Phi_c(r) = P_c(pi r) e^(-pi r/7),
    Q(Y)    = 7^21 sum_c q_c(Y),                                     Psi(rho) = Q(pi rho) e^(-7 pi rho).
Poisson summation + the six twisted formulas (T_k) give
    sum_{x in Lambda} Phi_{q(x) mod 7}(|x|^2) = 7^(-a/2) sum_{y in Lambda*} Psi(|y|^2),   i.e.
    sum_n A_n P_{n mod 7}(2 pi n) E^n = 7^(-a/2) sum_l B_l Q(2 pi l/7) E^(7 l),      E = e^(-2 pi/7).
The checker verifies
   (i)   P_{n mod 7}(2 pi n) < 0 for all integers n >= n0;
   (ii)  Q(2 pi l/7) > 0 for all integers l >= 1;
   (iii) P_0(0) + U7 max(P_0(14 pi),0) E^7 [+ U8 max(P_1(16 pi),0) E^8 if n0 = 9]
            <  7^(-a/2) [ Q(0) + sum_l lb_l Q(2 pi l/7) E^(7 l) ].
Together with A_0 = B_0 = 1, A_1 = ... = A_6 = 0, 0 <= A_7 <= U7, (0 <= A_8 <= U8,) A_n >= 0, B_l >= lb_l >= 0
this contradicts the identity: no such lattice exists.

PLAIN POISSON VARIANT: if "alpha" != 1/7 (then all p_c must be equal to one polynomial p) only Poisson summation is used:
    sum_n A_n p(2 pi n) e^(-2 pi alpha n) = 7^(-a/2) sum_l B_l Q(2 pi l/7) e^(-2 pi l/(7 alpha)),  Q = alpha^-22 D_{22,alpha} p,
and (i)-(iii) are checked with P_c = p and the factors E = e^(-2 pi alpha), E' = e^(-2 pi/(7 alpha)) in place of E, E^7.
(For alpha = 1/7 and equal p_c the general formulas reduce to this: sum_c' Kl(c,c') = 0.)

TWO-FUNCTION VARIANT: an optional entry "plain2" = {alpha: alpha2, p: p2} adds a second radial function
p2(pi r) e^(-pi alpha2 r), used only in the Poisson formula (P) (the two identities are simply added):
    Phi(n) = P_{n mod 7}(2 pi n) E^n + p2(2 pi n) E2^n,     Psi(l) = Q(2 pi l/7) E'^l + Q2(2 pi l/7) E2'^l,
    Q2 = alpha2^-22 D_{22,alpha2} p2,  E2 = e^(-2 pi alpha2),  E' = e^(-2 pi),  E2' = e^(-2 pi/(7 alpha2));
(i)-(iii) are then checked for Phi, Psi (point checks with enclosures of the powers of E, E2, E', E2'; on the rays
the two parts are shown to have the right sign separately).

HOW
---
* pi: enclosure [pi_lo, pi_hi] of width 10^-P from Machin's formula (alternating series, exact rationals).
* E = exp(-2 pi/7): alternating Taylor series at rational enclosures of 2 pi/7 (< 1).
* The Kloosterman values lie in Q(c1) with c_j = 2 cos(2 pi j/7); we use 1 + c1 + c2 + c3 = 0 and write every
  number as r0 + r1 c1 + r2 c2 with rational r's; c1, c2 are enclosed via the Taylor series of cos.
  For the 3-class certificates (p_1 = p_2 = p_4, p_3 = p_5 = p_6) the c1, c2 components vanish identically
  (this is asserted and reported as "rational = True"): then only pi and E are irrational.
* Sign on a ray [x1, oo): all Taylor coefficients at x1 have the right sign ("Taylor shift").
* Sign at a point X in [x, x + w] (x = 2 n pi_lo, w = 2 n (pi_hi - pi_lo)):  with P(x + t) = sum_j b_j t^j,
  P(X) <= b_0 + sum_{j>=1} max(b_j, 0) w^j   (and the analogous lower bound).
"""
import sys, json, time
from fractions import Fraction
try:
    from gmpy2 import mpq as F
except Exception:      # pragma: no cover
    F = Fraction

H = 22
ALPHA = F(1, 7)


def Q_(s):
    fr = Fraction(s)
    return F(fr.numerator, fr.denominator)


# ---------------------------------------------------------------------------------------------
# enclosures
# ---------------------------------------------------------------------------------------------
def arctan_inv(m, terms):
    """(lo, hi) for arctan(1/m), alternating series"""
    s = F(0)
    x = F(1, m)
    part = []
    for i in range(terms):
        s += (-1) ** i * x ** (2 * i + 1) / (2 * i + 1)
        part.append(s)
    a, b = part[-2], part[-1]
    return min(a, b), max(a, b)


def pi_enclosure(digits):
    terms5 = int(digits / 1.39) + 6          # (1/5)^(2i+1) < 10^-digits
    terms239 = int(digits / 4.75) + 6
    a_lo, a_hi = arctan_inv(5, terms5)
    b_lo, b_hi = arctan_inv(239, terms239)
    lo, hi = 16 * a_lo - 4 * b_hi, 16 * a_hi - 4 * b_lo
    # round outward to `digits` decimal places
    D = 10 ** digits
    lo_r = F(int(lo * D), D)
    hi_r = F(int(hi * D) + 1, D)
    assert lo_r <= lo and hi <= hi_r and lo_r < hi_r
    return lo_r, hi_r


def exp_neg(t_lo, t_hi, digits):
    """(lo, hi) for exp(-t), 0 < t_lo <= t <= t_hi < 1"""
    assert 0 < t_lo <= t_hi < 1

    def partial(t, n):          # sum_{i<=n} (-t)^i/i!
        s, term = F(0), F(1)
        for i in range(n + 1):
            s += term
            term = term * (-t) / (i + 1)
        return s
    n = 2
    term = t_hi ** (2 * n) / 24          # t^(2n)/(2n)!  (truncation error of both partial sums is below this)
    while term > F(1, 10 ** (digits + 2)):
        n += 1
        term = term * t_hi * t_hi / ((2 * n - 1) * (2 * n))
    lo = partial(t_hi, 2 * n + 1)        # odd last index: lower bound of exp(-t_hi)
    hi = partial(t_lo, 2 * n)            # even last index: upper bound of exp(-t_lo)
    assert 0 < lo < hi
    return lo, hi


def exp_neg_any(t_lo, t_hi, digits):
    """(lo, hi) for exp(-t), 0 < t_lo <= t <= t_hi:  exp(-t) = exp(-t/2^k)^(2^k) with t_hi/2^k < 1"""
    k = 0
    while t_hi / 2 ** k >= 1:
        k += 1
    lo, hi = exp_neg(t_lo / 2 ** k, t_hi / 2 ** k, digits + k)
    return lo ** (2 ** k), hi ** (2 ** k)


def cos_enclosure(x_lo, x_hi, digits):
    """(lo, hi) for cos(x), 0 < x_lo <= x <= x_hi < pi (cos decreasing there; caller guarantees x_hi < 3.15)"""
    def taylor(x, m):           # sum_{i<m} (-1)^i x^(2i)/(2i)!  and the remainder bound x^(2m)/(2m)!
        s, term = F(0), F(1)
        for i in range(m):
            s += term
            term = -term * x * x / ((2 * i + 1) * (2 * i + 2))
        return s, abs(term)
    m = 4
    while taylor(x_hi, m)[1] > F(1, 10 ** (digits + 2)):
        m += 2
    s1, r1 = taylor(x_lo, m)
    s2, r2 = taylor(x_hi, m)
    hi, lo = s1 + r1, s2 - r2
    assert -1 <= lo < hi <= 1
    return lo, hi


# ---------------------------------------------------------------------------------------------
# polynomials (coefficient lists, low to high)
# ---------------------------------------------------------------------------------------------
def padd(a, b):
    n = max(len(a), len(b))
    return [(a[i] if i < len(a) else 0) + (b[i] if i < len(b) else 0) for i in range(n)]


def pscale(a, s):
    return [s * v for v in a]


def lam(kmax, h=H):
    """Lam_0 = 1, Lam_{k+1}(X) = (k + h - X) Lam_k(X) + X Lam_k'(X)"""
    L = [[F(1)]]
    for k in range(kmax):
        P = L[k]
        a = [(k + h) * c for c in P]
        b = [F(0)] + [-c for c in P]
        d = [F(0)] + [i * P[i] for i in range(1, len(P))]
        L.append(padd(padd(a, b), d))
    return L


def dual_poly(p, LAM, ALPHA=ALPHA):
    """D_{H,ALPHA} p = sum_k p_k ALPHA^-k Lam_k(Y/ALPHA)"""
    out = [F(0)]
    for k, pk in enumerate(p):
        if pk == 0:
            continue
        out = padd(out, [pk / ALPHA ** k * LAM[k][i] / ALPHA ** i for i in range(len(LAM[k]))])
    return out


def shift(co, c0):
    """coefficients of P(c0 + t)"""
    co = list(co)
    n = len(co)
    for i in range(n - 1):
        for j in range(n - 2, i - 1, -1):
            co[j] += c0 * co[j + 1]
    return co


def range_at(b, w):
    """(lo, hi) for sum_j b_j t^j, 0 <= t <= w"""
    lo = hi = b[0]
    wp = F(1)
    for bj in b[1:]:
        wp *= w
        if bj > 0:
            hi += bj * wp
        else:
            lo += bj * wp
    return lo, hi


class KNum:
    """interval evaluation of r0 + r1 c1 + r2 c2 from intervals of the r's and enclosures of c1, c2"""
    def __init__(self, c1, c2):
        self.c = (c1, c2)

    def ub(self, iv):           # iv = [(lo0,hi0),(lo1,hi1),(lo2,hi2)]
        s = iv[0][1]
        for j in (1, 2):
            lo, hi = iv[j]
            if lo == 0 and hi == 0:
                continue
            s += max(self.c[j - 1][0] * lo, self.c[j - 1][0] * hi, self.c[j - 1][1] * lo, self.c[j - 1][1] * hi)
        return s

    def lb(self, iv):
        s = iv[0][0]
        for j in (1, 2):
            lo, hi = iv[j]
            if lo == 0 and hi == 0:
                continue
            s += min(self.c[j - 1][0] * lo, self.c[j - 1][0] * hi, self.c[j - 1][1] * lo, self.c[j - 1][1] * hi)
        return s


def kl_symbolic():
    """Kl[c][c'] as (r0, r1, r2):  value r0 + r1 c1 + r2 c2  (c3 = -1 - c1 - c2)"""
    def cosk(res):              # 2 cos(2 pi res/7) as triple
        res %= 7
        if res == 0:
            return (F(2), F(0), F(0))
        j = min(res, 7 - res)
        return {1: (F(0), F(1), F(0)), 2: (F(0), F(0), F(1)), 3: (F(-1), F(-1), F(-1))}[j]
    Kl = [[None] * 7 for _ in range(7)]
    for c in range(7):
        for c2 in range(7):
            t = [F(0)] * 3
            for k in range(1, 7):
                kb = pow(k, -1, 7)
                v = cosk(kb * c + k * c2)
                t = [t[i] + v[i] / 2 for i in range(3)]
            Kl[c][c2] = tuple(t)
    return Kl


def derived(p, h=H):
    """p: list of 7 coefficient lists (p_c, c = 0..6).  Returns (P, Qp):
       P[c] = [R0, R1, R2] with P_c = R0 + c1 R1 + c2 R2 = p_c + (1/7) sum_c' Kl(c,c') q_c'(X/49),
       Qp   = 7^(h-1) sum_c q_c,    q_c = D_{h,1/7} p_c.
    (The sign + in P_c is -e(h/4), correct for h = 2 mod 4, in particular for h = 22.)"""
    assert h % 4 == 2
    d = max(len(x) for x in p) - 1
    LAM = lam(d, h)
    q = [dual_poly(pc, LAM) for pc in p]
    Kl = kl_symbolic()
    # consistency of Kl with the statement: Kl(0,0) = 6, Kl(0,c) = Kl(c,0) = -1
    assert Kl[0][0] == (6, 0, 0) and all(Kl[0][c] == (-1, 0, 0) and Kl[c][0] == (-1, 0, 0) for c in range(1, 7))
    P = []
    for c in range(7):
        comp = [list(p[c]), [F(0)], [F(0)]]
        for c2_ in range(7):
            qs = [q[c2_][i] / F(49) ** i for i in range(len(q[c2_]))]       # q_{c'}(X/49)
            for j in range(3):
                if Kl[c][c2_][j] != 0:
                    comp[j] = padd(comp[j], pscale(qs, Kl[c][c2_][j] / 7))
        P.append(comp)
    Qp = [F(0)]
    for c in range(7):
        Qp = padd(Qp, q[c])
    Qp = pscale(Qp, F(7) ** (h - 1))
    return P, Qp


def plain(p0, alpha, h=H):
    """plain Poisson (P) with one radial function p(pi r) e^(-pi alpha r):  P_c = p,  Q = alpha^-h D_{h,alpha} p"""
    d = len(p0) - 1
    P = [[list(p0), [F(0)], [F(0)]] for c in range(7)]
    Qp = pscale(dual_poly(p0, lam(d, h), alpha), 1 / alpha ** h)
    return P, Qp


# ---------------------------------------------------------------------------------------------
def check(cert, pi_digits=40, quiet=False, pi_bounds=None, cos_digits=None):
    say = (lambda *a: None) if quiet else (lambda *a: print(*a, flush=True))
    t00 = time.time()
    assert cert['rank'] == 44 and cert['h'] == H
    alpha = Q_(cert['alpha'])
    assert alpha > 0
    a = cert['a']
    assert a % 2 == 0
    n0 = cert['n0']
    assert n0 in (8, 9)
    U7 = cert['U7']
    U8 = cert.get('U8')
    lbt = {int(k): int(v) for k, v in cert['lb'].items()}
    assert all(v >= 0 and k >= 1 for k, v in lbt.items())
    p = [[Q_(s) for s in cert['p'][str(c)]] for c in range(7)]
    d = max(len(x) for x in p) - 1
    # ---- constants
    if pi_bounds is None:
        pi_lo, pi_hi = pi_enclosure(pi_digits)
    else:
        pi_lo, pi_hi = Q_(pi_bounds[0]), Q_(pi_bounds[1])
        m_lo, m_hi = pi_enclosure(60)
        assert pi_lo <= m_lo and m_hi <= pi_hi, 'supplied pi bounds are not valid'
    cd = cos_digits or pi_digits
    # E = exp(-2 pi alpha) (factor per unit n on Lambda), E' = exp(-2 pi/(7 alpha)) (factor per unit l on Lambda*)
    E_lo, E_hi = exp_neg_any(2 * alpha * pi_lo, 2 * alpha * pi_hi, cd + 5)
    Ed_lo, Ed_hi = exp_neg_any(2 * pi_lo / (7 * alpha), 2 * pi_hi / (7 * alpha), cd + 5)
    c1 = tuple(2 * v for v in cos_enclosure(2 * pi_lo / 7, 2 * pi_hi / 7, cd))
    c2 = tuple(2 * v for v in cos_enclosure(4 * pi_lo / 7, 4 * pi_hi / 7, cd))
    KN = KNum(c1, c2)
    say('pi in [%s, %s]' % (pi_lo, pi_hi))
    say('E = exp(-2 pi alpha) in [%.15f, %.15f], width %.2e;  c1 in [%.12f, %.12f], c2 in [%.12f, %.12f]' % (
        float(E_lo), float(E_hi), float(E_hi - E_lo), float(c1[0]), float(c1[1]), float(c2[0]), float(c2[1])))
    # sanity of the cubic: c_j are roots of x^3 + x^2 - 2x - 1 (not used, just a consistency test of the enclosures)
    for cc in (c1, c2):
        f = lambda x: x ** 3 + x ** 2 - 2 * x - 1
        assert f(cc[0]) * f(cc[1]) <= 0
    # ---- derived polynomials
    if alpha == F(1, 7):
        P, Qp = derived(p)
    else:
        if not all(p[c] == p[0] for c in range(7)):
            say('FAIL: alpha != 1/7 is only allowed for the plain Poisson formula (all p_c equal)')
            return False
        P, Qp = plain(p[0], alpha)
    rational = all(all(v == 0 for v in P[c][j]) for c in range(7) for j in (1, 2))
    say('degree %d; certificate rational (no cos(2 pi j/7) needed): %s' % (d, rational))
    # optional cross-check with the polynomials stored in the certificate
    if 'Phi_poly' in cert:
        for c in range(7):
            for j in range(3):
                stored = [Q_(s) for s in cert['Phi_poly'][str(c)][j]]
                mine = P[c][j] + [F(0)] * (len(stored) - len(P[c][j]))
                stored = stored + [F(0)] * (len(mine) - len(stored))
                assert stored == mine, 'stored Phi polynomial differs'
        stored = [Q_(s) for s in cert['Psi_poly']]
        assert stored + [F(0)] * (len(Qp) - len(stored)) == Qp + [F(0)] * (len(stored) - len(Qp)), 'stored Psi polynomial differs'
        say('stored Phi/Psi polynomials agree with the recomputation from p_c')

    def comp_range(c, x, w):
        return [range_at(shift(P[c][j], x), w) if any(v != 0 for v in P[c][j]) else (F(0), F(0)) for j in range(3)]

    def P_ub(c, n):
        return KN.ub(comp_range(c, 2 * n * pi_lo, 2 * n * (pi_hi - pi_lo)))

    def P_scale(c, n):          # sum of |terms| in the monomial basis (for reporting only)
        x = 2 * n * pi_lo
        return sum(abs(v) * x ** i for i, v in enumerate(P[c][0]))

    def tail_P(n):
        """all Taylor coefficients of all P_c at 2 pi_lo n are <= 0 (and the leading one < 0)"""
        x = 2 * n * pi_lo
        for c in range(7):
            sh = [shift(P[c][j], x) if any(v != 0 for v in P[c][j]) else [F(0)] for j in range(3)]
            L = max(len(s) for s in sh)
            top = None
            for i in range(L):
                iv = [(sh[j][i], sh[j][i]) if i < len(sh[j]) else (F(0), F(0)) for j in range(3)]
                u = KN.ub(iv)
                if u > 0:
                    return False
                top = u
            if not top < 0:
                return False
        return True

    def tail_Q(l):
        sh = shift(Qp, 2 * l * pi_lo / 7)
        return all(v >= 0 for v in sh) and sh[-1] > 0

    def first_true(f, start, hint=None):
        if hint is not None and f(hint) and (hint <= start or not f(hint - 1)):
            return max(hint, start)
        hi = max(start, 1)
        while not f(hi):
            hi *= 2
            if hi > 10 ** 5:
                return None
        lo = start
        if f(lo):
            return lo
        while hi - lo > 1:          # f(lo) False, f(hi) True, f monotone
            mid = (lo + hi) // 2
            if f(mid):
                hi = mid
            else:
                lo = mid
        return hi

    # ---- optional second function ("plain2"): used only in the Poisson formula, at another rate alpha2
    #      Phi(n) = P_c(2 pi n) E^n + p2(2 pi n) E2^n,      Psi(l) = Q(2 pi l/7) E'^l + Q2(2 pi l/7) E2'^l,
    #      Q2 = alpha2^-22 D_{22,alpha2} p2,   E2 = e^(-2 pi alpha2),   E2' = e^(-2 pi/(7 alpha2))
    has2 = 'plain2' in cert
    if has2:
        if alpha != F(1, 7):
            say('FAIL: plain2 is only supported together with alpha = 1/7')
            return False
        alpha2 = Q_(cert['plain2']['alpha'])
        assert alpha2 > 0
        p2 = [Q_(x) for x in cert['plain2']['p']]
        Q2 = pscale(dual_poly(p2, lam(len(p2) - 1), alpha2), 1 / alpha2 ** H)
        E2_lo, E2_hi = exp_neg_any(2 * alpha2 * pi_lo, 2 * alpha2 * pi_hi, cd + 5)
        E2d_lo, E2d_hi = exp_neg_any(2 * pi_lo / (7 * alpha2), 2 * pi_hi / (7 * alpha2), cd + 5)
        say('second function: alpha2 = %s, degree %d' % (alpha2, len(p2) - 1))

    def up(u, lo, hi):          # upper bound of u' * e for u' <= u, 0 < lo <= e <= hi
        return u * hi if u > 0 else u * lo

    def dn(v, lo, hi):          # lower bound of v' * e for v' >= v
        return v * lo if v >= 0 else v * hi

    def Phi_ub(n):
        """upper bound of Phi(n) = P_{n mod 7}(2 pi n) E^n [+ p2(2 pi n) E2^n]"""
        t = up(P_ub(n % 7, n), E_lo ** n, E_hi ** n)
        if has2:
            lo, hi = range_at(shift(p2, 2 * n * pi_lo), 2 * n * (pi_hi - pi_lo))
            t += up(hi, E2_lo ** n, E2_hi ** n)
        return t

    def Psi_lb(l):
        """lower bound of Psi(l) = Q(2 pi l/7) E'^l [+ Q2(2 pi l/7) E2'^l]"""
        lo, hi = range_at(shift(Qp, 2 * l * pi_lo / 7), 2 * l * (pi_hi - pi_lo) / 7)
        t = dn(lo, Ed_lo ** l, Ed_hi ** l)
        if has2:
            lo, hi = range_at(shift(Q2, 2 * l * pi_lo / 7), 2 * l * (pi_hi - pi_lo) / 7)
            t += dn(lo, E2d_lo ** l, E2d_hi ** l)
        return t

    def tail_all(n):
        if not tail_P(n):
            return False
        if has2:
            sh = shift(p2, 2 * n * pi_lo)
            return all(v <= 0 for v in sh)
        return True

    def tail_Qall(l):
        if not tail_Q(l):
            return False
        if has2:
            sh = shift(Q2, 2 * l * pi_lo / 7)
            return all(v >= 0 for v in sh)
        return True

    # ---- (i)
    t0 = time.time()
    N1 = first_true(tail_all, n0, cert.get('N1'))
    if N1 is None or not tail_all(N1):
        say('FAIL (i): no N1 <= 10^5 with all Taylor coefficients of all P_c (and p2) nonpositive')
        return False
    worst = None
    for n in range(n0, N1):
        c = n % 7
        u = Phi_ub(n)
        if not u < 0:
            say('FAIL (i): Phi(%d) upper bound %.3e' % (n, float(u)))
            return False
        rel = float(-u / (P_scale(c, n) * E_hi ** n))
        if worst is None or rel < worst[1]:
            worst = (n, rel)
    say('(i)   Phi(n) < 0 for %d <= n < %d (point checks) and for all n >= %d (Taylor shift at 2 pi_lo %d): OK   [%.1fs]' % (n0, N1, N1, N1, time.time() - t0))
    if worst:
        say('      smallest |upper bound| / (sum of |monomial terms|): %.3e at n = %d' % (worst[1], worst[0]))
    # ---- (ii)
    t0 = time.time()
    L1 = first_true(tail_Qall, 1, cert.get('L1'))
    if L1 is None or not tail_Qall(L1):
        say('FAIL (ii): no L1 <= 10^5 with all Taylor coefficients of Q (and Q2) nonnegative')
        return False
    PsiLo = {}
    for l in sorted(set(range(1, L1)) | set(lbt)):
        lo = Psi_lb(l)
        if not lo > 0:
            say('FAIL (ii): Psi(%d) lower bound %.3e' % (l, float(lo)))
            return False
        PsiLo[l] = lo
    say('(ii)  Psi(l) > 0 for 1 <= l < %d (point checks) and for all l >= %d (Taylor shift): OK   [%.1fs]' % (L1, L1, time.time() - t0))
    # ---- (iii)
    phi0 = KN.ub([(P[0][j][0], P[0][j][0]) for j in range(3)]) + (p2[0] if has2 else 0)
    t7 = U7 * max(Phi_ub(7), F(0))
    lhs = phi0 + t7
    terms = {'Phi_0(0)': float(phi0), 'U7*Phi(7)': float(t7)}
    if n0 == 9:
        assert U8 is not None
        t8 = U8 * max(Phi_ub(8), F(0))
        lhs += t8
        terms['U8*Phi(8)'] = float(t8)
    psi0 = Qp[0] + (Q2[0] if has2 else 0)
    rhs = psi0
    for l, cnt in sorted(lbt.items()):
        rhs += cnt * PsiLo[l]
    rhs = rhs / F(7) ** (a // 2)
    terms['7^(-a/2) Psi(0)'] = float(psi0 / F(7) ** (a // 2))
    terms['RHS'] = float(rhs)
    ok = lhs < rhs
    say('(iii) LHS <= %.10g   <   %.10g <= RHS : %s     ratio RHS/LHS >= %.6f' % (float(lhs), float(rhs), 'OK' if ok else 'FAIL', float(rhs / lhs) if lhs > 0 else float('inf')))
    say('      terms: ' + ', '.join('%s = %.8g' % kv for kv in terms.items()))
    if not ok:
        return False
    say('CERTIFICATE VERIFIED: no even lattice of rank 44, level 7, det 7^%d with min >= 14, A_7 <= %d%s and the given B_l >= lb_l.   [%.1fs]' % (
        a, U7, (', A_8 <= %d' % U8) if n0 == 9 else '', time.time() - t00))
    return {'ok': True, 'N1': N1, 'L1': L1, 'ratio': float(rhs / lhs) if lhs > 0 else None, 'rational': rational,
            'worst_rel_slack': worst, 'lhs': float(lhs), 'rhs': float(rhs)}


if __name__ == '__main__':
    args = sys.argv[1:]
    cert = json.load(open(args[0]))
    pd = int(args[args.index('--pi-digits') + 1]) if '--pi-digits' in args else 40
    pb = None
    if '--pi20' in args:        # the Mathlib bounds Real.pi_gt_d20 / Real.pi_lt_d20
        pb = ('3.14159265358979323846', '3.14159265358979323847')
        pd = 20
    res = check(cert, pi_digits=pd, quiet='--quiet' in args, pi_bounds=pb)
    sys.exit(0 if res else 1)
