"""Extensions of the norm-14 (biplane) configuration that admit an automorphism of order 7.

tau acts on the Fano plane as the Singer cycle x -> x+1 (points), L_i -> L_{i+1} (lines).
It acts freely on S and on T (10 orbits of length 7); the labels y1/y2 can be chosen with
tau(y_i(p,L)) = y_i(p+1, L+1).  On F tau has b fixed points, b in {1, 8, 15}.

This is a RESTRICTED search.  Behbahani and Lam (Discrete Math. 311 (2011) 132-144) are
reported (I only saw later papers citing them, e.g. arXiv:2608.11211) to have excluded
automorphisms of order 7 of an srg(99,14,1,2) by computer, so UNSAT is the expected answer;
tau moreover has to preserve the configuration here, which makes this case much smaller.

Usage: python -I biplane_c7.py WORKDIR SECONDS [b ...]
"""
import itertools
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from srg_sat import Cnf, SrgInstance, check_srg, solve  # noqa: E402
from biplane_extension import LINES, POINT, BLOCK, layout  # noqa: E402

ORDER = 7


class SymmetricInstance(SrgInstance):
    def __init__(self, cnf, n, k, lam, mu, perm):
        super().__init__(cnf, n, k, lam, mu)
        self.perm = perm

    def canon(self, u, v):
        best = None
        for _ in range(ORDER):
            key = (u, v) if u < v else (v, u)
            if best is None or key < best:
                best = key
            u, v = self.perm[u], self.perm[v]
        return best

    def fix(self, u, v, value):
        key = self.canon(u, v)
        assert self.fixed.setdefault(key, value) == value, "fixed edges are not tau-invariant"

    def edge(self, u, v):
        key = self.canon(u, v)
        if key in self.fixed:
            return self.fixed[key]
        if key not in self.var:
            self.var[key] = self.cnf.new()
        return self.var[key]


def tau(T, F, b):
    perm = list(range(99))
    assert all(frozenset((p + 1) % 7 for p in LINES[i]) == LINES[(i + 1) % 7] for i in range(7))
    for p in range(7):
        perm[POINT[p]] = POINT[(p + 1) % 7]
        perm[BLOCK[p]] = BLOCK[(p + 1) % 7]
    for (kind, p, li), t in T.items():
        perm[t] = T[(kind, (p + 1) % 7, (li + 1) % 7)]
    moving = F[b:]
    for i in range(0, len(moving), 7):
        cyc = moving[i:i + 7]
        for x, y in zip(cyc, cyc[1:] + cyc[:1]):
            perm[x] = y
    assert sorted(perm) == list(range(99))
    return perm


def orbit_min(perm, u):
    best, w = u, perm[u]
    while w != u:
        best, w = min(best, w), perm[w]
    return best


def build(b, path):
    T, F = layout()
    tv = sorted(T.values())
    perm = tau(T, F, b)
    cnf = Cnf(path)
    inst = SymmetricInstance(cnf, 99, 14, 1, 2, perm)
    S = POINT + BLOCK
    for u, v in itertools.combinations(S, 2):
        inst.fix(u, v, u < 7 <= v and u not in LINES[v - 7])
    for (kind, p, li), t in T.items():
        for s in S:
            inst.fix(t, s, s == p or s == BLOCK[li])
    for f in F:
        for s in S:
            inst.fix(f, s, False)
    for f, g in itertools.combinations(F, 2):
        inst.fix(f, g, False)
    verts = S + tv + F
    for t in tv:
        if orbit_min(perm, t) == t:
            inst.degree(t, tv, 9)
            inst.degree(t, F, 3)
    for f in F:
        if orbit_min(perm, f) == f:
            inst.degree(f, tv, 14)
    for u, v in itertools.combinations(verts, 2):
        if inst.canon(u, v) == (u, v):
            inst.pair(u, v, verts)
    cnf.close()
    return cnf, inst


def main():
    work, seconds = Path(sys.argv[1]), int(sys.argv[2])
    values = [int(x) for x in sys.argv[3:]] or [1, 8, 15]
    work.mkdir(parents=True, exist_ok=True)
    out = Path(__file__).resolve().parent / "biplane_c7_result.json"
    results = json.loads(out.read_text()) if out.exists() else {}
    for b in values:
        path = work / f"biplane_c7_b{b}.cnf"
        cnf, inst = build(b, path)
        report = dict(fixed_points_in_F=b, variables=cnf.nvars, clauses=cnf.nclauses,
                      edge_variables=len(inst.var), time_limit=seconds)
        if cnf.trivially_unsat:
            report["status"] = "UNSAT (empty clause while encoding)"
        else:
            status, model, elapsed = solve(path, seconds)
            report.update(status=status, seconds=round(elapsed, 1))
            if status == "SAT":
                A = inst.decode(model)
                report["model_is_srg_99_14_1_2"] = check_srg(A, 14, 1, 2)
                (work / f"biplane_c7_b{b}_model.json").write_text(json.dumps(A))
        print(report, flush=True)
        results[str(b)] = report
        out.write_text(json.dumps(results, indent=1))


if __name__ == "__main__":
    main()
