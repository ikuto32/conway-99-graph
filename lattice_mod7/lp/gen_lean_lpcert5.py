"""Generate lean/LPCert5a.lean: the data of the degree 23 LP certificate
(certificate5_frozen.json) as integer lists for the reflective checker of lean/LPCert1.lean.

  certCoeffs : the 24 rational coefficients a_k of p (as in the JSON file)
  certPN     : a_k * 10^60 (integers)
  certQL     : the numerator of q = dualPoly 22 (9/20) p in the variable z = (20/9) y:
               q(y) = (sum_j certQL_j z^j) / (10^60 * 9^23)
  nodesP     : widths (in units of 1/1600) of the Taylor shift nodes for -p >= 0 on [1099/25, oo)
  nodesQ     : widths (in units of 1/256, variable z) of the nodes for q >= 0 on [0, oo)

The nodes are recomputed here (same algorithm as cert_check.certify, on an integer grid).
Everything is re-verified in exact integer arithmetic before the Lean file is written, the value
of q is cross-checked against the "q" entry of the JSON file, and the value inequality of
lean/LPCert5.lean (theorem key5) is evaluated exactly as Lean evaluates it, with the constants

  3141592/10^6 < pi < 3141593/10^6,   exp(-40 pi/567) >= 8012124502/10^10

(the second one from the Taylor polynomial of exp of degree 9 at -40*3.141593/567 with the
remainder bound of Real.exp_bound).

Usage: python gen_lean_lpcert5.py   (writes ../lean/LPCert5a.lean)
"""
import json, math, os
from fractions import Fraction as F

HERE = os.path.dirname(os.path.abspath(__file__))
d = json.load(open(os.path.join(HERE, "certificate5_frozen.json")))
a = [F(s) for s in d["a"]]
DEG = len(a) - 1
assert DEG == 23 == d["deg"] and d["alpha"] == "9/20"
DEN = 10 ** 60
PN = [int(v * DEN) for v in a]
assert all(F(n, DEN) == v for n, v in zip(PN, a))


def addL(x, y):
    n = max(len(x), len(y))
    return [(x[i] if i < len(x) else 0) + (y[i] if i < len(y) else 0) for i in range(n)]


def derivL(l):
    return [i * l[i] for i in range(1, len(l))]


def lagL(k):
    L = [1]
    for i in range(k):
        L = addL(addL([(i + 22) * x for x in L], [0] + [-x for x in L]), [0] + derivL(L))
    return L


def shift(co, c0):
    co = list(co)
    n = len(co)
    for i in range(n - 1):
        for j in range(n - 2, i - 1, -1):
            co[j] += c0 * co[j + 1]
    return co


def lower(b, h):
    acc = 0
    for bj in reversed(b[1:]):
        acc = min(bj, 0) + h * acc
    return b[0] + h * acc


def scale(dd, l):
    n = len(l)
    return [l[j] * dd ** (n - 1 - j) for j in range(n)]


def certify(co, c, hmax):
    """widths of the nodes for co >= 0 on [c, oo) (integer grid)"""
    hs = []
    while True:
        b = shift(co, c)
        if all(x >= 0 for x in b):
            return hs
        assert b[0] > 0
        h = hmax
        while h >= 1 and lower(b, h) < 0:
            h //= 2
        assert h >= 1, "grid too coarse"
        hs.append(h)
        c += h


QL = [0]
for k, n in enumerate(PN):
    QL = addL(QL, [n * 20 ** k * 9 ** (DEG - k) * x for x in lagL(k)])
q = [F(s) for s in d["q"]]
assert all(F(QL[j]) * F(20, 9) ** j / (DEN * 9 ** DEG) == q[j] for j in range(DEG + 1)), "q mismatch"

DP, DQ = 1600, 256
SP = scale(DP, [-x for x in PN])
C0 = 1099 * DP // 25
assert F(C0, DP) == F(1099, 25)
nodesP = certify(SP, C0, DP * 64)
SQ = scale(DQ, QL)
nodesQ = certify(SQ, 0, DQ * 64)

# ---- the value inequality, exactly as in LPCert5.lean -------------------------------------------
TABLES = [
    [(28, 198)],
    [(40, 1386), (54, 8316), (58, 8316), (72, 1386)],
    [(36, 462), (54, 16632), (64, 99792), (72, 99792), (82, 623700), (90, 196812), (100, 200970),
     (118, 16632)],
    [(52, 20790), (58, 27720), (70, 266112), (72, 253638), (76, 1031184), (88, 1268190),
     (90, 3218292), (94, 6602904), (106, 3035340), (108, 10869012), (112, 14846832),
     (124, 2938320), (126, 6503112), (130, 6519744), (144, 1555092), (148, 1031184),
     (162, 182952), (166, 55440), (180, 4158)],
    [(64, 110880), (72, 1043658), (82, 5197500), (90, 14586264), (100, 58519692),
     (108, 75401172), (118, 263556216), (126, 201513312), (136, 522560808), (144, 261554832),
     (154, 395949708), (162, 129499524), (172, 148451688), (180, 28611198), (190, 32149656),
     (198, 2910600), (208, 3800412), (216, 110880), (226, 166320)],
]
merged = {}
for t in TABLES:
    for m, n in t:
        merged[m] = merged.get(m, 0) + n
assert merged == {int(k): v for k, v in d["table"].items()}, "tables differ from the JSON file"

PLO, PDEN = 3141592, 10 ** 6            # Real.pi_gt_d6, Real.pi_lt_d6
D3 = 567 * PDEN // 20                   # 28350000:  D3 * (20/9) * (pi m / 63) = PDEN * pi * m
RNUM, RDEN, NEXP, MMAX = 8012124502, 10 ** 10, 10, 226
t = F(40) * F(PLO + 1, PDEN) / 567
exp_lb = sum((-t) ** i / math.factorial(i) for i in range(NEXP)) \
    - t ** NEXP * F(NEXP + 1, math.factorial(NEXP) * NEXP)
assert t <= 1 and F(RNUM, RDEN) <= exp_lb
SQ3 = scale(D3, QL)
KZ = D3 ** DEG * DEN * 9 ** DEG
total = 0
for tab in TABLES:
    for m, n in tab:
        assert 0 <= m <= MMAX and m % 2 == 0
        B = lower(shift(SQ3, PLO * m), m)
        assert B >= 0
        j = m // 2
        total += n * B * RNUM ** j * RDEN ** (MMAX // 2 - j)
lhs, rhs = 20 ** 22 * total, 3 * 7 ** 14 * 9 ** 22 * KZ * RDEN ** (MMAX // 2)
assert rhs < lhs
print("value inequality: ratio = %.8f" % float(F(lhs, rhs)))


def lean_list(xs, indent="  ", width=98):
    lines, cur = [], indent + "["
    for i, x in enumerate(xs):
        tok = str(x) + ("," if i + 1 < len(xs) else "]")
        if len(cur) + len(tok) + 1 > width and cur.strip() != "[":
            lines.append(cur.rstrip())
            cur = indent + " " + tok
        else:
            cur += (" " if cur.strip() != "[" else "") + tok
    lines.append(cur)
    return "\n".join(lines)


out = f'''import LPCert1
import LPDefs5

/-!
# The degree 23 linear programming certificate: data
(generated by `lp/gen_lean_lpcert5.py`, do not edit)

The polynomial `certP = ∑ a_k X^k` of degree 23 of `lp/certificate5_frozen.json`, its dual
polynomial `dualPoly 22 (9/20) certP` (numerator `certQL` in the variable `z = (20/9) y`), and the
Taylor shift certificates of the sign conditions

* `checkP` : `certP ≤ 0` on `[1099/25, ∞)`   ({len(nodesP)} nodes of widths `nodesP / {DP}`),
* `checkQ` : `dualPoly 22 (9/20) certP ≥ 0` on `[0, ∞)`   ({len(nodesQ)} nodes of widths
  `nodesQ / {DQ}` in the variable `z`).

The facts about the integer lists are checked by kernel evaluation (`decide +kernel`).
-/

open Polynomial

namespace Conway99LP.C5

/-- The coefficients `a_0, ..., a_23` of the certificate polynomial. -/
def certCoeffs : List ℚ :=
{lean_list(d["a"])}

/-- The certificate polynomial `p = ∑ a_k X^k`. -/
noncomputable def certP : ℝ[X] := polyM certCoeffs 0

/-- `a_k * 10^60`. -/
def certPN : List ℤ :=
{lean_list(PN)}

theorem certCoeffs_eq : certCoeffs = certPN.map fun n : ℤ => (n : ℚ) / 10 ^ 60 := by
  decide +kernel

/-- The numerator of the dual polynomial: `q(y) = (∑_j certQL_j z^j) / (10^60 9^23)`,
`z = (20/9) y`. -/
def certQL : List ℤ :=
{lean_list(QL)}

theorem certQL_eq : dualZ certPN 0 = certQL := by
  decide +kernel

/-- The widths (in units of `1/{DP}`) of the nodes for `-p ≥ 0` on `[1099/25, ∞)`. -/
def nodesP : List ℤ :=
{lean_list(nodesP)}

theorem checkP : checkRay (scaleL {DP} (smulL (-1) certPN)) {C0} nodesP = true := by
  decide +kernel

/-- The widths (in units of `1/{DQ}`, variable `z = (20/9) y`) of the nodes for `q ≥ 0` on
`[0, ∞)`. -/
def nodesQ : List ℤ :=
{lean_list(nodesQ)}

theorem checkQ : checkRay (scaleL {DQ} certQL) 0 nodesQ = true := by
  decide +kernel

end Conway99LP.C5

#print axioms Conway99LP.C5.certCoeffs_eq
#print axioms Conway99LP.C5.certQL_eq
#print axioms Conway99LP.C5.checkP
#print axioms Conway99LP.C5.checkQ
'''
open(os.path.join(HERE, "..", "lean", "LPCert5a.lean"), "w", encoding="utf-8", newline="\n").write(out)
print("written LPCert5a.lean:", len(nodesP), "nodes for p,", len(nodesQ), "nodes for q")
