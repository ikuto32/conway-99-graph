"""Extensions of the norm-14 (biplane) configuration that admit an automorphism of order 3.

sigma acts on the Fano plane by the multiplier x -> 2x (points), L_i -> L_{2i+6} (lines).
It fixes the point 0 and the line L_1 = {1,2,4}; all 21 flags lie in orbits of length 3, so
the labels y1/y2 can be chosen with sigma(y_i(p,L)) = y_i(sigma p, sigma L).  On F sigma has
b fixed points and (15-b)/3 three-cycles, b in {0,3,...,15}.

This is a RESTRICTED search: UNSAT for every b only says that no extension of the
configuration is invariant under such a sigma.

Usage: python -I biplane_c3.py WORKDIR SECONDS [b ...]
"""
import itertools
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from srg_sat import Cnf, SrgInstance, check_srg, solve  # noqa: E402
from biplane_extension import LINES, POINT, BLOCK, layout  # noqa: E402


class SymmetricInstance(SrgInstance):
    def __init__(self, cnf, n, k, lam, mu, perm):
        super().__init__(cnf, n, k, lam, mu)
        self.perm = perm

    def canon(self, u, v):
        best = None
        for _ in range(3):
            key = (u, v) if u < v else (v, u)
            if best is None or key < best:
                best = key
            u, v = self.perm[u], self.perm[v]
        return best

    def fix(self, u, v, value):
        key = self.canon(u, v)
        assert self.fixed.setdefault(key, value) == value, "fixed edges are not sigma-invariant"

    def edge(self, u, v):
        key = self.canon(u, v)
        if key in self.fixed:
            return self.fixed[key]
        if key not in self.var:
            self.var[key] = self.cnf.new()
        return self.var[key]


def sigma(T, F, b):
    perm = list(range(99))
    line_image = {}
    for li, line in enumerate(LINES):
        image = frozenset(2 * p % 7 for p in line)
        line_image[li] = LINES.index(image)
    for p in range(7):
        perm[POINT[p]] = POINT[2 * p % 7]
    for li in range(7):
        perm[BLOCK[li]] = BLOCK[line_image[li]]
    for (kind, p, li), t in T.items():
        perm[t] = T[(kind, 2 * p % 7, line_image[li])]
    moving = F[b:]
    for i in range(0, len(moving), 3):
        x, y, z = moving[i:i + 3]
        perm[x], perm[y], perm[z] = y, z, x
    assert sorted(perm) == list(range(99))
    assert all(perm[perm[perm[u]]] == u for u in range(99))
    return perm


def build(b, path):
    T, F = layout()
    tv = sorted(T.values())
    perm = sigma(T, F, b)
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
    orbit_rep = lambda u: u == min(u, perm[u], perm[perm[u]])
    for t in tv:
        if orbit_rep(t):
            inst.degree(t, tv, 9)
            inst.degree(t, F, 3)
    for f in F:
        if orbit_rep(f):
            inst.degree(f, tv, 14)
    for u, v in itertools.combinations(verts, 2):
        if inst.canon(u, v) == (u, v):
            inst.pair(u, v, verts)
    cnf.close()
    return cnf, inst


def main():
    work, seconds = Path(sys.argv[1]), int(sys.argv[2])
    values = [int(x) for x in sys.argv[3:]] or [0, 3, 6, 9, 12, 15]
    work.mkdir(parents=True, exist_ok=True)
    out = Path(__file__).resolve().parent / "biplane_c3_result.json"
    results = json.loads(out.read_text()) if out.exists() else {}
    for b in values:
        path = work / f"biplane_c3_b{b}.cnf"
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
                (work / f"biplane_c3_b{b}_model.json").write_text(json.dumps(A))
        print(report, flush=True)
        results[str(b)] = report
        out.write_text(json.dumps(results, indent=1))


if __name__ == "__main__":
    main()
