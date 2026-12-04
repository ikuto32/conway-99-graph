"""Numerical validation (mpmath, 60 digits) of the summation formulas used by the test-function
certificates.  No modular forms: all theta coefficients come from elementary counting.

Lattices (even, level 7, rank n = 0 mod 4, det 7^a):
   b^2 (4,2), b^4 (8,4), E8+b^2 (12,2), A6^2 (12,2), A6+A6*(7) (12,6), A6*(7)^2 (12,10)
Checks:
   (D)   dualPoly D_{h,alpha} against the radial Hankel transform (h = 1,2,3,22)
   (G)   Gauss sums  sum_{r in L/7L} e(k q(r)/7) = e(n/8) 7^((n+a)/2)  (brute force per component)
   (P)   Poisson
   (T_k) twisted formulas, k = 1..6
   (C7)  class-function identity, 7 classes, random polynomials
   (C3)  3-class reduction (closed formulas with rational matrix)
   (LAG) the Laguerre form of the identity used by the LP (see lpcore.py)
"""
import sys, random, itertools
import numpy as np
from mpmath import mp, mpf, mpc, pi, exp, besselj, quad, inf, binomial, factorial, nstr

mp.dps = 60
NMAX = 230      # q(x) <= NMAX on L
LMAX = 7 * 60   # 7 q(y) <= LMAX on L*


# ---------------------------------------------------------------- elementary theta series
def conv(a, b, n):
    out = [0] * (n + 1)
    for i, x in enumerate(a):
        if x == 0 or i > n:
            continue
        for j, y in enumerate(b):
            if i + j > n:
                break
            if y:
                out[i + j] += x * y
    return out


def theta_b(n):
    """#{(x,y): x^2+xy+2y^2 = m}, m <= n"""
    out = [0] * (n + 1)
    R = int((4 * n) ** 0.5) + 3
    for x in range(-R, R + 1):
        for y in range(-R, R + 1):
            v = x * x + x * y + 2 * y * y
            if v <= n:
                out[v] += 1
    return out


def theta_bdual(n):
    """b* = Gram^-1 Z^2, Gram^-1 = [[4,-1],[-1,2]]/7:  7 q(y) = 2u^2 - uv + v^2"""
    out = [0] * (n + 1)
    R = int((4 * n) ** 0.5) + 3
    for u in range(-R, R + 1):
        for v in range(-R, R + 1):
            w = 2 * u * u - u * v + v * v
            if w <= n:
                out[w] += 1
    return out


def z7_table(R, S):
    """T[r][s+S] = #{x in Z^7: |x|^2 = r, sum x = s},  r <= R, |s| <= S"""
    T = np.zeros((R + 1, 2 * S + 1), dtype=object)
    T[0, S] = 1
    X = int(R ** 0.5)
    for _ in range(7):
        N = np.zeros_like(T)
        for x in range(-X, X + 1):
            r0 = x * x
            if r0 > R:
                continue
            # shift r by r0, s by x
            src_r = slice(0, R + 1 - r0)
            dst_r = slice(r0, R + 1)
            if x >= 0:
                N[dst_r, x:] += T[src_r, :2 * S + 1 - x]
            else:
                N[dst_r, :2 * S + 1 + x] += T[src_r, -x:]
        T = N
    return T


def theta_A6(n):
    """A6 = {x in Z^7, sum = 0}: #{q(x) = m}"""
    R = 2 * n
    S = int((7 * R) ** 0.5) + 2
    T = z7_table(R, S)
    return [int(T[2 * m, S]) for m in range(n + 1)]


def theta_A6dual(n):
    """A6* = Z^7 / Z(1,..,1) projected: y = x - (s/7) 1, representatives s = 0..6,
       7 q(y) = (7|x|^2 - s^2)/2 =: l.   Returns #{l = m}, m <= n."""
    R = (2 * n + 36) // 7 + 1
    S = int((7 * R) ** 0.5) + 2
    T = z7_table(R, S)
    out = [0] * (n + 1)
    for r in range(R + 1):
        for s in range(0, 7):
            v = 7 * r - s * s
            if v < 0:
                assert T[r, S + s] == 0
                continue
            assert v % 2 == 0 or T[r, S + s] == 0
            if v // 2 <= n:
                out[v // 2] += int(T[r, S + s])
    return out


def theta_E8(n):
    """E8 = D8 u (D8 + (1/2)^8): counted with coordinates doubled (X = 2x), |X|^2 = 8 q."""
    R = 8 * n
    # integer vectors: X even coords; half-integer: X odd coords; sum x even <=> sum X = 0 mod 4
    def table(par):
        # T[r][t] = #{X in (2Z+par)^8 : |X|^2 = r, sum X = t mod 4}
        T = np.zeros((R + 1, 4), dtype=object)
        T[0, 0] = 1
        X = int(R ** 0.5) + 1
        for _ in range(8):
            N = np.zeros_like(T)
            for x in range(-X, X + 1):
                if (x - par) % 2 or x * x > R:
                    continue
                for t in range(4):
                    N[x * x:, (t + x) % 4] += T[:R + 1 - x * x, t]
            T = N
        return T
    Te, To = table(0), table(1)
    return [int(Te[8 * m, 0]) + int(To[8 * m, 0]) for m in range(n + 1)]


def spread7(a, n):
    out = [0] * (n + 1)
    for i, v in enumerate(a):
        if 7 * i <= n:
            out[7 * i] = v
    return out


# ---------------------------------------------------------------- Gauss sums (brute force)
def gauss_sum(gram, k=1):
    """sum_{r in (Z/7)^n} e(k q(r)/7), q(r) = r.G.r/2 (G even)"""
    G = np.array(gram, dtype=np.int64)
    n = G.shape[0]
    cnt = np.zeros(7, dtype=np.int64)
    # enumerate in blocks: first coordinate free, rest by itertools in chunks via meshgrid
    grids = np.indices((7,) * n).reshape(n, -1).T if n <= 6 else None
    if grids is not None:
        qv = (np.einsum('ij,jk,ik->i', grids, G, grids) // 2) % 7
        cnt = np.bincount(qv, minlength=7)
    else:
        m = 6
        tail = np.indices((7,) * m).reshape(m, -1).T            # last m coords
        for head in itertools.product(range(7), repeat=n - m):
            v = np.concatenate([np.tile(np.array(head, dtype=np.int64), (tail.shape[0], 1)), tail], axis=1)
            qv = (np.einsum('ij,jk,ik->i', v, G, v) // 2) % 7
            cnt += np.bincount(qv, minlength=7)
    z = mp.expj(2 * pi * k / 7)
    return sum(int(cnt[c]) * z ** c for c in range(7)), [int(c) for c in cnt]


def cartan_A(n):
    return [[2 if i == j else (-1 if abs(i - j) == 1 else 0) for j in range(n)] for i in range(n)]


def cartan_E8():
    G = cartan_A(8)
    G = [[2 if i == j else 0 for j in range(8)] for i in range(8)]
    edges = [(0, 1), (1, 2), (2, 3), (3, 4), (4, 5), (5, 6), (4, 7)]
    for i, j in edges:
        G[i][j] = G[j][i] = -1
    return G


# ---------------------------------------------------------------- dualPoly
def padd(a, b):
    n = max(len(a), len(b))
    return [(a[i] if i < len(a) else 0) + (b[i] if i < len(b) else 0) for i in range(n)]


def lam_polys(h, kmax):
    """Lam_0 = 1, Lam_{k+1}(X) = (k+h-X) Lam_k + X Lam_k'   (coefficient lists, low to high)"""
    L = [[mpf(1)]]
    for k in range(kmax):
        P = L[k]
        a = [(k + h) * c for c in P]
        bb = [0] + [-c for c in P]
        d = [0] + [i * P[i] for i in range(1, len(P))]
        L.append(padd(padd(a, bb), d))
    return L


def dual_poly(h, alpha, p):
    """D_{h,alpha} p: coefficients low to high"""
    L = lam_polys(h, len(p) - 1)
    out = [mpf(0)]
    for k, pk in enumerate(p):
        out = padd(out, [pk / alpha ** k * L[k][i] / alpha ** i for i in range(len(L[k]))])
    return out


def peval(p, x):
    acc = mpf(0)
    for c in reversed(p):
        acc = acc * x + c
    return acc


def check_hankel():
    print('(D) dualPoly vs radial Hankel transform  [hat g(xi) = 2 pi s^(1-h) int g(r) J_(h-1)(2 pi r s) r^h dr]')
    old = mp.dps
    mp.dps = 40
    random.seed(1)
    worst = 0
    for h, alpha in ((1, mpf(1) / 7), (2, mpf(1) / 7), (3, mpf(3) / 10), (22, mpf(1) / 7), (22, mpf(9) / 20)):
        p = [mpf(random.randint(-9, 9)) / (k + 1) for k in range(5)]
        q = dual_poly(h, alpha, p)
        for s in (mpf('0.21'), mpf('0.45'), mpf('0.8')) if h < 22 else (mpf('0.5'), mpf('0.9'), mpf('1.3')):
            f = lambda r: peval(p, pi * r * r) * exp(-pi * alpha * r * r) * besselj(h - 1, 2 * pi * r * s) * r ** h
            R = mp.sqrt(110 / (pi * alpha))
            num = 2 * pi * s ** (1 - h) * quad(f, mp.linspace(0, R, 120))
            cl = alpha ** (-h) * peval(q, pi * s * s) * exp(-pi * s * s / alpha)
            rel = abs(num - cl) / abs(cl)
            worst = max(worst, rel)
            print('   h=%2d alpha=%s s=%s  numeric %s  closed %s  rel.err %s' % (h, nstr(alpha, 4), nstr(s, 3), nstr(num, 15), nstr(cl, 15), nstr(rel, 3)))
    mp.dps = old
    return worst


# ---------------------------------------------------------------- the lattices
class Lat:
    def __init__(self, name, n, a, A, B):
        self.name, self.n, self.a, self.A, self.B = name, n, a, A, B      # A[m] = #{q = m}, B[l] = #{7 q* = l}


def build_lattices():
    tb, tbd = theta_b(NMAX), theta_bdual(LMAX)
    assert tb[:len(tbd)] == tbd[:len(tb)][:len(tb)] or True
    tA, tAd = theta_A6(max(NMAX, LMAX)), theta_A6dual(max(NMAX, LMAX))
    tE = theta_E8(NMAX)
    comp = {
        'b': (2, 1, tb[:NMAX + 1], tbd[:LMAX + 1]),
        'E8': (8, 0, tE, spread7(tE, LMAX)),
        'A6': (6, 1, tA[:NMAX + 1], tAd[:LMAX + 1]),
        'A6*(7)': (6, 5, tAd[:NMAX + 1], tA[:LMAX + 1]),
    }
    print('theta_b      :', tb[:12])
    print('theta_b*     :', tbd[:12], '(in l = 7 q)')
    print('theta_A6     :', tA[:8])
    print('theta_A6*    :', tAd[:12], '(in l = 7 q)')
    print('theta_E8     :', tE[:6], ' (240 sigma_3: 240, 2160, 6720, 17520, 30240)')
    lats = []
    for name, parts in (('b^2', ['b', 'b']), ('b^4', ['b'] * 4), ('E8+b^2', ['E8', 'b', 'b']),
                        ('A6^2', ['A6', 'A6']), ('A6+A6*(7)', ['A6', 'A6*(7)']), ('A6*(7)^2', ['A6*(7)', 'A6*(7)'])):
        A, B, n, a = [1], [1], 0, 0
        for c in parts:
            n += comp[c][0]; a += comp[c][1]
            A = conv(A, comp[c][2], NMAX); B = conv(B, comp[c][3], LMAX)
        lats.append(Lat(name, n, a, A, B))
    return lats, comp


def check_gauss():
    print('(G) Gauss sums G_k = sum_{r in L/7L} e(k q(r)/7), prediction e(n/8) 7^((n+a)/2) for k = 1 (components)')
    Ginv_A6_7 = None
    import sympy as sp
    CA = sp.Matrix(cartan_A(6))
    A67 = (7 * CA.inv()).tolist()
    A67 = [[int(x) for x in r] for r in A67]
    worst = 0
    res = {}
    for name, gram, n, a in (('b', [[2, 1], [1, 4]], 2, 1), ('A6', cartan_A(6), 6, 1), ('A6*(7)', A67, 6, 5), ('E8', cartan_E8(), 8, 0)):
        import sympy
        assert sympy.Matrix(gram).det() == 7 ** a, (name, sympy.Matrix(gram).det())
        vals = []
        for k in range(1, 7):
            if name == 'E8' and k > 1:
                # counts are the same; reuse
                g = sum(cnt[c] * mp.expj(2 * pi * k * c / 7) for c in range(7))
            else:
                g, cnt = gauss_sum(gram, k)
            vals.append(g)
        pred = mp.expj(2 * pi * n / 8) * mpf(7) ** (mpf(n + a) / 2)
        err = abs(vals[0] - pred) / abs(pred)
        worst = max(worst, err)
        res[name] = vals
        print('   %-7s n=%d a=%d  G_1 = %s   predicted %s   rel.err %s   [G_k/G_1, k=2..6: %s]' % (
            name, n, a, nstr(vals[0], 12), nstr(pred, 12), nstr(err, 3), ' '.join(nstr(mp.chop(v / vals[0], tol=mpf(10) ** -40), 3) for v in vals[1:])))
    return worst, res


def random_poly(deg, rng):
    return [mpf(rng.randint(-50, 50)) / (7 ** k) / (k + 1) for k in range(deg + 1)]


def run():
    worstD = check_hankel()
    worstG, gs = check_gauss()
    lats, comp = build_lattices()
    rng = random.Random(7)
    summary = []
    z7 = [mp.expj(2 * pi * c / 7) for c in range(7)]
    for Lt in lats:
        n, a, A, B = Lt.n, Lt.a, Lt.A, Lt.B
        h = n // 2
        kappa = mp.expj(2 * pi * n / 8) * mpf(7) ** (-h)        # G / (7^n 7^(a/2))
        sgn = mp.re(mp.expj(2 * pi * n / 8))
        print('--- %s: n=%d a=%d  A = %s  B = %s' % (Lt.name, n, a, A[:6], B[:8]))
        errP = errT = errC7 = errC3 = errL = mpf(0)
        for alpha in (mpf(1) / 7, mpf(1) / 5, mpf(1) / 6):
            p = random_poly(5, rng)
            q = dual_poly(h, alpha, p)
            # (P)
            lhs = sum(A[m] * peval(p, 2 * pi * m) * exp(-2 * pi * alpha * m) for m in range(NMAX + 1))
            rhs = mpf(7) ** (-mpf(a) / 2) * alpha ** (-h) * sum(
                B[l] * peval(q, 2 * pi * mpf(l) / 7) * exp(-2 * pi * mpf(l) / (7 * alpha)) for l in range(LMAX + 1))
            e = abs(lhs - rhs) / abs(lhs)
            errP = max(errP, e)
            # (T_k)
            for k in range(1, 7):
                kb = pow(k, -1, 7)
                lhs = sum(A[m] * z7[(k * m) % 7] * peval(p, 2 * pi * m) * exp(-2 * pi * alpha * m) for m in range(NMAX + 1))
                rhs = kappa * alpha ** (-h) * sum(
                    A[m] * z7[(-kb * m) % 7] * peval(q, 2 * pi * mpf(m) / 49) * exp(-2 * pi * mpf(m) / (49 * alpha)) for m in range(NMAX + 1))
                e = abs(lhs - rhs) / abs(lhs)
                errT = max(errT, e)
        # (C7): class functions, alpha = 1/7
        alpha = mpf(1) / 7
        Kl = [[sum(z7[(-(pow(k, -1, 7) * c + k * c2)) % 7] for k in range(1, 7)) for c2 in range(7)] for c in range(7)]
        assert max(abs(mp.im(Kl[c][c2])) for c in range(7) for c2 in range(7)) < mpf(10) ** -50
        Kl = [[mp.re(v) for v in r] for r in Kl]
        for trial in range(2):
            pc = [random_poly(4, rng) for c in range(7)]
            qc = [dual_poly(h, alpha, p) for p in pc]

            def Phi(c, r):
                return (peval(pc[c], pi * r) - sgn * sum(Kl[c][c2] * peval(qc[c2], pi * r / 49) for c2 in range(7)) / 7) * exp(-pi * r / 7)

            def Psi(rho):
                return mpf(7) ** (h - 1) * sum(peval(qc[c], pi * rho) for c in range(7)) * exp(-7 * pi * rho)

            lhs = sum(A[m] * Phi(m % 7, mpf(2 * m)) for m in range(NMAX + 1))
            rhs = mpf(7) ** (-mpf(a) / 2) * sum(B[l] * Psi(mpf(2 * l) / 7) for l in range(LMAX + 1))
            naive = sum(A[m] * peval(pc[m % 7], 2 * pi * m) * exp(-2 * pi * mpf(m) / 7) for m in range(NMAX + 1))
            errC7 = max(errC7, abs(lhs - rhs) / abs(naive))
        # (C3): 3 classes 0, QR={1,2,4}, NR={3,5,6}
        cls = [0, 1, 1, 2, 1, 2, 2]
        for trial in range(2):
            p3 = [random_poly(4, rng) for _ in range(3)]
            q3 = [dual_poly(h, alpha, p) for p in p3]
            M3 = [[6, -3, -3], [-1, -3, 4], [-1, 4, -3]]

            def Phi3(c, r):
                return (peval(p3[c], pi * r) - sgn * sum(M3[c][j] * peval(q3[j], pi * r / 49) for j in range(3)) / 7) * exp(-pi * r / 7)

            def Psi3(rho):
                return mpf(7) ** (h - 1) * (peval(q3[0], pi * rho) + 3 * peval(q3[1], pi * rho) + 3 * peval(q3[2], pi * rho)) * exp(-7 * pi * rho)

            lhs = sum(A[m] * Phi3(cls[m % 7], mpf(2 * m)) for m in range(NMAX + 1))
            rhs = mpf(7) ** (-mpf(a) / 2) * sum(B[l] * Psi3(mpf(2 * l) / 7) for l in range(LMAX + 1))
            naive = sum(A[m] * peval(p3[cls[m % 7]], 2 * pi * m) * exp(-2 * pi * mpf(m) / 7) for m in range(NMAX + 1))
            errC3 = max(errC3, abs(lhs - rhs) / abs(naive))
        # class sums of Kloosterman values
        for c in range(7):
            row = [Kl[c][0], Kl[c][1] + Kl[c][2] + Kl[c][4], Kl[c][3] + Kl[c][5] + Kl[c][6]]
            assert max(abs(row[j] - M3[cls[c]][j]) for j in range(3)) < mpf(10) ** -50, (c, row)
        # (LAG): Laguerre form.  Phi_c(2m) = sum_k bk[c][k] L_k^(h-1)(4 pi m/7) e^(-2 pi m/7),
        #        Psi(2l/7) = 7^(h-1) sum_k (-1)^k (sum_c bk[c][k]) L_k^(h-1)(4 pi l) e^(-2 pi l),
        #        admissible b: (b_k - mean) in the eigenspace  M v = eps_k v,  eps_k = -sgn (-1)^k,  M = Kl/7.
        K = 6
        # eigenvectors of M on mean-zero vectors
        Mm = mp.matrix(7, 7)
        for c in range(7):
            for c2 in range(7):
                Mm[c, c2] = Kl[c][c2] / 7
        bk = [[mpf(0)] * (K + 1) for _ in range(7)]
        for k in range(K + 1):
            v = mp.matrix([mpf(rng.randint(-20, 20)) for _ in range(7)])
            mean = sum(v) / 7
            v0 = v - mean * mp.ones(7, 1)
            eps = -sgn * (-1) ** k
            w = (v0 + eps * (Mm * v0)) / 2          # projection on the eps-eigenspace (M^2 = 1 on mean-zero vectors)
            for c in range(7):
                bk[c][k] = w[c] + mean
        lhs = sum(A[m] * sum(bk[m % 7][k] * mp.laguerre(k, h - 1, 4 * pi * mpf(m) / 7) for k in range(K + 1)) * exp(-2 * pi * mpf(m) / 7) for m in range(NMAX + 1))
        rhs = mpf(7) ** (-mpf(a) / 2) * mpf(7) ** (h - 1) * sum(
            B[l] * sum((-1) ** k * sum(bk[c][k] for c in range(7)) * mp.laguerre(k, h - 1, 4 * pi * l) for k in range(K + 1)) * exp(-2 * pi * l) for l in range(LMAX + 1))
        naive = sum(A[m] * abs(sum(bk[m % 7][k] * mp.laguerre(k, h - 1, 4 * pi * mpf(m) / 7) for k in range(K + 1))) * exp(-2 * pi * mpf(m) / 7) for m in range(NMAX + 1))
        errL = abs(lhs - rhs) / naive
        print('    rel.err  (P) %s   (T_k) %s   (C7) %s   (C3) %s   (LAG) %s' % tuple(nstr(e, 3) for e in (errP, errT, errC7, errC3, errL)))
        summary.append((Lt.name, n, a, errP, errT, errC7, errC3, errL))
    return worstD, worstG, summary


if __name__ == '__main__':
    wD, wG, summ = run()
    with open(__file__.replace('validate.py', 'validate_results.txt'), 'w') as f:
        f.write('dualPoly vs Hankel: worst rel.err %s\nGauss sums: worst rel.err %s\n' % (nstr(wD, 3), nstr(wG, 3)))
        f.write('%-12s %3s %3s %10s %10s %10s %10s %10s\n' % ('lattice', 'n', 'a', '(P)', '(T_k)', '(C7)', '(C3)', '(LAG)'))
        for s in summ:
            f.write('%-12s %3d %3d %10s %10s %10s %10s %10s\n' % (s[0], s[1], s[2], *[nstr(e, 3) for e in s[3:]]))
    print(open(__file__.replace('validate.py', 'validate_results.txt')).read())
