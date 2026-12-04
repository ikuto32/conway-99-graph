"""Exact linear functionals on M_22(Gamma_0(63)) in the coordinates c of the theta basis (basis.pkl).

For f = sum_i c_i theta_{L_i}:
    alpha_n(c) = sum_i c_i A_i[n]                       coefficient of q^n       of f
    beta_j(c)  = sum_i c_i B_i[j] / sdet_i              coefficient of q^(j/63)  of  -f|S
    gamma_l(c) = sum_i c_i e7_i C7_i[l] / s7_i          coefficient of q^(l/7)   of   f|M7
    delta_l(c) = sum_i c_i e9_i C9_i[l] / s3_i          coefficient of q^(l/9)   of   f|M9

If f = theta_X for an even lattice X of rank 44 and level | 63 with trivial character, then
    theta_X    = sum alpha_n q^n
    theta_{X*}   = sqrt(det X)                 * sum beta_j  q^(j/63)
    theta_{X_7'} = eps_7(X) sqrt|D_7(X)|       * sum gamma_l q^(l/7)      (eps_7(X) = +-1)
    theta_{X_9'} = eps_9(X) sqrt|D_3(X)|       * sum delta_l q^(l/9)
For the hypothetical K: sqrt(det) = 3*7^(a/2), eps_7 = -1, sqrt|D_7| = 7^(a/2), eps_9 = +1, sqrt|D_3| = 3.

Rows are lists of gmpy2.mpq of length 172.
"""
import os, pickle
import gmpy2
from gmpy2 import mpq
import flint

HERE = os.path.dirname(os.path.abspath(__file__))


class Functionals:
    def __init__(self, path=None):
        d = pickle.load(open(path or os.path.join(HERE, 'basis.pkl'), 'rb'))
        self.NA, self.JB, self.L7, self.L9 = d['NA'], d['JB'], d['L7'], d['L9']
        self.basis = d['basis']
        self.dim = len(self.basis)
        b = self.basis
        self.MA = [[mpq(x['A'][n]) for x in b] for n in range(self.NA + 1)]
        self.MB = [[mpq(x['B'][j], x['sdet']) for x in b] for j in range(self.JB + 1)]
        self.M7 = [[mpq(x['e7'] * x['C7'][l], x['s7']) for x in b] for l in range(self.L7 + 1)]
        self.M9 = [[mpq(x['e9'] * x['C9'][l], x['s3']) for x in b] for l in range(self.L9 + 1)]
        self._solver = None

    # ---- coordinates of a form given by its q-expansion --------------------------------------
    def coords(self, A):
        """exact coordinates c (list of mpq) of the form with expansion A[0..NA] at infinity;
        raises if A is not in the span (all NA+1 coefficients are checked)."""
        if self._solver is None:
            # choose 172 pivot positions n (first independent rows of MA)
            M = flint.fmpz_mat([[int(v) for v in row] for row in self.MA]).transpose()   # 172 x (NA+1)
            R, den, rank = M.rref()
            assert rank == self.dim
            piv, col = [], 0
            for i in range(rank):
                while int(R[i, col]) == 0:
                    col += 1
                piv.append(col)
                col += 1
            self.pivots = piv
            sq = flint.fmpq_mat([[flint.fmpq(int(v)) for v in self.MA[n]] for n in piv])
            self._solver = sq
        rhs = flint.fmpq_mat([[flint.fmpq(int(A[n]))] for n in self.pivots])
        sol = self._solver.solve(rhs)
        c = [mpq(int(sol[i, 0].p), int(sol[i, 0].q)) for i in range(self.dim)]
        for n in range(self.NA + 1):
            assert dot(self.MA[n], c) == A[n], 'series is not in the span (n=%d)' % n
        return c


def dot(row, c):
    s = mpq(0)
    for x, y in zip(row, c):
        if x and y:
            s += x * y
    return s


def lincomb(terms, dim):
    """sum of coef*row over (coef, row) pairs."""
    out = [mpq(0)] * dim
    for coef, row in terms:
        coef = mpq(coef)
        out = [o + coef * r for o, r in zip(out, row)]
    return out
