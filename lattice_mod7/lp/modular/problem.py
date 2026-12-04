"""Constraint systems (exact) for the theta series of a lattice of "K-type".

Unknown: f = theta_K in M_22(Gamma_0(63)), coordinates c in Q^172 (theta basis).  Quantities:

    A[n]  = #{x in K    : x.x = 2n}       = alpha_n(c)
    B[j]  = #{y in K*   : y.y = 2j/63}    = sD * beta_j(c)       (j = 63*norm/2 = m'/2, m' = 63*norm)
    C7[l] = #{y in K_7' : y.y = 2l/7}     = s7 * gamma_l(c)
    C9[l] = #{y in K_9' : y.y = 2l/9}     = s9 * delta_l(c)

with sD = sqrt(det) = 3*7^(a/2), s7 = eps_7 sqrt|D_7| = -7^(a/2), s9 = eps_9 sqrt|D_3| = +3 for K.
A constraint is a "spec": (terms, rhs, type) with terms = [(coef, kind, index), ...], kind in
'A','B','7','9', meaning  sum coef*quantity  (== or >=)  rhs.

Variants
  'inf0' : only the cusps infinity and 0:
           A[0]=1, A[n]=0 (0<n<minA), A[n]>=0, B[0]=1, B[j]>=lbB[j] (0 if not known)
  'full' : + cusps of M7 and M9 (as specified in the task):
           C7[0]=1, C7[l]>=0, C7[7n]>=A[n] (K in K_7'), A[7l]>=C7[l] (7K_7' in K), B[9l]>=C7[l] (K_7' in K*)
           C9[0]=1, C9[l]>=lb9[l] (lb9[7j]=known: vectors 7Pz), C9[9n]>=A[n], A[9l]>=C9[l], B[7l]>=C9[l]
  'extra': + further valid linear inequalities (kept separate from the task's system):
           E1  B[63n] >= C7[7n] + C9[9n] - A[n]
               (K_7' and K_9' lie in K* and K_7' n K_9' = K since the indices 7^a and 9 are coprime;
                inclusion-exclusion for the vectors of norm 2n)
           E2  C9[7j] >= B[j]   (y -> 7y maps K* injectively into 7K* in K_9' = K + 7K*; norm x 49)
               C7[9j] >= B[j]   (9K* in K* n K/7 = K_7')
               A[63j] >= B[j]   (63K* in K)
           E3  A[9n] >= C9[9n]  (the vectors of even integral norm of K_9' = union_t (K + t y) lie in
                                 K_3' := K + <3y>, because q(ty) = 16 t^2/9 is in 2Z iff 3 | t; and
                                 3K_3' in K)
               C9[9l] >= C9[l]  (3K_9' in K_3' in K_9')
               B[9j] >= B[j]    (3K* in K*)
               C7[9l] >= B[9l]  (B[9l] counts the vectors of norm 2l/7 of K_21' := K* n K/21, and
                                 3K_21' in K_7')
           E3 (first line) uses that the 3-part of the discriminant group is cyclic of order 9.

With prune=True, rows "X >= 0" that are implied by a present row "X >= Y" (Y a single quantity, which
is itself bounded below by 0 through present rows) are omitted; this does not change the feasible set
(the relations X >= Y strictly increase the lattice or the norm, so there are no cycles).
"""
import sys, json, os
from gmpy2 import mpq
import functionals as fn

HERE = os.path.dirname(os.path.abspath(__file__))
LP_DIR = os.path.dirname(HERE)


def load_known():
    """{m' = 63*norm : lower bound for #{y in K*: 63 y.y = m'}} exactly as prescribed in the task."""
    sys.path.insert(0, LP_DIR)
    import dual_lp as d
    known = d.known_vectors_K(4)
    for q, c in json.load(open(os.path.join(LP_DIR, 'layer5.json')))['layer5'].items():
        known[int(q)] = known.get(int(q), 0) + c
    return known


class Target:
    """Data of the lattice whose theta series is sought."""

    def __init__(self, sD, s7, s9, minA, lbB=None, lb9=None, name=''):
        self.sD, self.s7, self.s9, self.minA = sD, s7, s9, minA
        self.lbB = lbB or {}      # j -> lower bound for B[j]
        self.lb9 = lb9 or {}      # l -> lower bound for C9[l]
        self.name = name


def target_K(a, known=None):
    known = load_known() if known is None else known
    assert a % 2 == 0
    h = 7 ** (a // 2)
    lbB, lb9 = {}, {}
    for m, cnt in known.items():
        assert m % 2 == 0
        lbB[m // 2] = cnt
        lb9[7 * (m // 2)] = cnt      # 7*Pz in K_9' has norm 49 m/63, l = 9*norm/2 = 7 m/2
    return Target(3 * h, -h, 3, 7, lbB, lb9, 'K(a=%d)' % a)


def build_specs(F, T, variant, prune=True, keep=None, extra=()):
    """list of specs (terms, rhs, type); type 'eq' or 'ge'.
    keep : set of quantities (kind, index) whose row 'X >= 0' is never pruned;
    extra: further specs (terms, rhs, type) appended to the system (e.g. A[7] <= 14058)."""
    NA, JB, L7, L9 = F.NA, F.JB, F.L7, F.L9
    eq, ge = [], []
    has_lower = set()         # quantities X with a row X >= Y

    def rel(big, small):      # big >= small (single quantities)
        ge.append(([(1, big[0], big[1]), (-1, small[0], small[1])], 0))
        has_lower.add(big)

    eq.append(([(1, 'A', 0)], 1))
    for n in range(1, T.minA):
        eq.append(([(1, 'A', n)], 0))
    eq.append(([(1, 'B', 0)], 1))
    lowA = lambda n: n >= T.minA          # A[n] is identically 0 below minA: skip relations with it
    if variant in ('full', 'extra'):
        eq.append(([(1, '7', 0)], 1))
        eq.append(([(1, '9', 0)], 1))
        for n in range(T.minA, L7 // 7 + 1):
            rel(('7', 7 * n), ('A', n))
        for l in range(1, NA // 7 + 1):
            if l <= L7:
                rel(('A', 7 * l), ('7', l))
        for l in range(1, JB // 9 + 1):
            if l <= L7:
                rel(('B', 9 * l), ('7', l))
        for n in range(T.minA, L9 // 9 + 1):
            rel(('9', 9 * n), ('A', n))
        for l in range(1, NA // 9 + 1):
            if l <= L9:
                rel(('A', 9 * l), ('9', l))
        for l in range(1, JB // 7 + 1):
            if l <= L9:
                rel(('B', 7 * l), ('9', l))
    if variant == 'extra':
        for n in range(1, JB // 63 + 1):
            if 7 * n <= L7 and 9 * n <= L9:
                terms = [(1, 'B', 63 * n), (-1, '7', 7 * n), (-1, '9', 9 * n)]
                if lowA(n):
                    terms.append((1, 'A', n))
                ge.append((terms, 0))
                has_lower.add(('B', 63 * n))      # rhs >= C9[9n] >= 0 because C7[7n] >= A[n]
        for j in range(1, JB + 1):
            if 7 * j <= L9:
                rel(('9', 7 * j), ('B', j))
            if 9 * j <= L7:
                rel(('7', 9 * j), ('B', j))
            if 63 * j <= NA:
                rel(('A', 63 * j), ('B', j))
            if 9 * j <= JB:
                rel(('B', 9 * j), ('B', j))
        for n in range(1, min(L9, NA) // 9 + 1):
            rel(('A', 9 * n), ('9', 9 * n))
        for l in range(1, L9 // 9 + 1):
            rel(('9', 9 * l), ('9', l))
        for l in range(1, JB // 9 + 1):
            # (7K_21' in K_3' would give C9[63l] >= B[9l], which is the E2 row C9[7j] >= B[j] at j = 9l)
            if 9 * l <= L7:
                rel(('7', 9 * l), ('B', 9 * l))
    # simple lower bounds
    simple = [(('A', n), 0) for n in range(T.minA, NA + 1)]
    simple += [(('B', j), T.lbB.get(j, 0)) for j in range(1, JB + 1)]
    if variant in ('full', 'extra'):
        simple += [(('7', l), 0) for l in range(1, L7 + 1)]
        simple += [(('9', l), T.lb9.get(l, 0)) for l in range(1, L9 + 1)]
    for X, lb in simple:
        if prune and lb == 0 and X in has_lower and not (keep and X in keep):
            continue
        ge.append(([(1, X[0], X[1])], lb))
    out = [(t, r, 'eq') for t, r in eq] + [(t, r, 'ge') for t, r in ge]
    return out + [(list(t), r, ty) for t, r, ty in extra]


def quantity_row(F, T, kind, idx):
    if kind == 'A':
        return F.MA[idx]
    if kind == 'B':
        s = mpq(T.sD)
        return [s * v for v in F.MB[idx]]
    if kind == '7':
        s = mpq(T.s7)
        return [s * v for v in F.M7[idx]]
    if kind == '9':
        s = mpq(T.s9)
        return [s * v for v in F.M9[idx]]
    raise ValueError(kind)


def spec_row(F, T, terms, cache=None):
    out = None
    for coef, kind, idx in terms:
        key = (kind, idx)
        if cache is not None and key in cache:
            r = cache[key]
        else:
            r = quantity_row(F, T, kind, idx)
            if cache is not None:
                cache[key] = r
        if out is None:
            out = [coef * v for v in r] if coef != 1 else list(r)
        else:
            out = [o + coef * v for o, v in zip(out, r)]
    return out


def spec_label(spec):
    terms, rhs, typ = spec
    name = {'A': 'A', 'B': 'B', '7': 'C7', '9': 'C9'}
    s = ''
    for coef, kind, idx in terms:
        s += ('+' if coef > 0 else '-') + ('' if abs(coef) == 1 else str(abs(coef))) + '%s[%d]' % (name[kind], idx)
    return s.lstrip('+') + ('=' if typ == 'eq' else '>=') + str(rhs)


class Problem:
    """Exact LP data: rows (lists of mpq), right hand sides, specs."""

    def __init__(self, F, T, variant, prune=True, objectives=(), keep=None, extra=()):
        self.F, self.T, self.variant = F, T, variant
        self.dim = F.dim
        self.specs = build_specs(F, T, variant, prune, keep, extra)
        cache = {}
        self.eq = [(spec_row(F, T, t, cache), mpq(r)) for t, r, ty in self.specs if ty == 'eq']
        self.ge = [(spec_row(F, T, t, cache), mpq(r)) for t, r, ty in self.specs if ty == 'ge']
        self.eq_specs = [s for s in self.specs if s[2] == 'eq']
        self.ge_specs = [s for s in self.specs if s[2] == 'ge']
        # objectives: list of (name, terms)
        self.obj = [(name, spec_row(F, T, terms, cache)) for name, terms in objectives]
