"""Does the norm-14 configuration of NOTE_mod7_eigenlattice.md (Theorem 4) extend to an
srg(99,14,1,2)?

Vertices
  0..6    S+  = points p of the Fano plane
  7..13   S-  = blocks B_L = complement of the line L;  p ~ B_L  iff  p not on L
  14..83  T   = outside vertices with one neighbour in S+ and one in S-:
                z(p,L) for the 28 antiflags (the common neighbour of the adjacent pair p, B_L),
                y1(p,L), y2(p,L) for the 21 flags (the two common neighbours of p, B_L)
  84..98  F   = the 15 vertices with no neighbour in S+ ∪ S-

Facts imposed (all derived in the note from lambda = 1, mu = 2):
  * the S/T/F adjacencies above, F independent,
  * every T vertex has 9 neighbours in T and 3 in F; every F vertex has 14 neighbours in T.
Symmetry breaking (sound):
  * in N(p) the six y-vertices at p form a perfect matching with no edge inside a flag; after
    swapping y1/y2 inside flags it is  a1-b1, a2-c1, b2-c2  for the three lines a<b<c at p,
  * the vertices of F are sorted by their smallest T-neighbour.

Modes
  core : only S ∪ T (84 vertices); pairs inside T get upper bounds only.  UNSAT here would
         already exclude the configuration.
  full : all 99 vertices, exact conditions.  A model is an srg(99,14,1,2).

Usage: python -I biplane_extension.py MODE WORKDIR SECONDS
"""
import itertools
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from srg_sat import Cnf, SrgInstance, check_srg, solve  # noqa: E402

LINES = [frozenset(((i + d) % 7) for d in (0, 1, 3)) for i in range(7)]
POINT = list(range(7))
BLOCK = [7 + i for i in range(7)]


def layout():
    t_vertices = []                      # (kind, p, line index)
    for p in range(7):
        for li, line in enumerate(LINES):
            if p in line:
                t_vertices += [("y1", p, li), ("y2", p, li)]
            else:
                t_vertices.append(("z", p, li))
    assert len(t_vertices) == 70
    T = {desc: 14 + i for i, desc in enumerate(t_vertices)}
    F = list(range(84, 99))
    return T, F


def fixed_edges(T, F):
    fixed = {}

    def put(u, v, value):
        fixed[(min(u, v), max(u, v))] = value

    S = POINT + BLOCK
    for u, v in itertools.combinations(S, 2):
        put(u, v, u < 7 <= v and u not in LINES[v - 7])
    for (kind, p, li), t in T.items():
        for s in S:
            put(t, s, s == p or s == BLOCK[li])
    for f in F:
        for s in S:
            put(f, s, False)
    for f, g in itertools.combinations(F, 2):
        put(f, g, False)
    for p in range(7):
        a, b, c = [li for li, line in enumerate(LINES) if p in line]
        ys = [T[(kind, p, li)] for li in (a, b, c) for kind in ("y1", "y2")]
        matching = {(T[("y1", p, a)], T[("y1", p, b)]), (T[("y2", p, a)], T[("y1", p, c)]),
                    (T[("y2", p, b)], T[("y2", p, c)])}
        for u, v in itertools.combinations(ys, 2):
            put(u, v, (u, v) in matching or (v, u) in matching)
    return fixed


def lex_greater(cnf, a, b):
    """Bit vectors a > b strictly, most significant bit first (full definitions)."""
    eq = True
    for x, y in zip(a, b):
        cnf.add(cnf.neg(eq), x, cnf.neg(y))             # equal so far and x = 0  ->  y = 0
        same = cnf.new()                                # same <-> (x <-> y); x, y may be constants
        cnf.add(-same, cnf.neg(x), y)
        cnf.add(-same, x, cnf.neg(y))
        cnf.add(same, x, y)
        cnf.add(same, cnf.neg(x), cnf.neg(y))
        eq = cnf.land(eq, same)
    cnf.add(cnf.neg(eq))


def build(mode, path, cube=None):
    """mode 'full2' adds a complete symmetry breaking on F: every f has exactly two
    neighbours in the row T_0 (the first ten T vertices), distinct f give distinct pairs
    (the pairs are the edges of a simple cubic graph, see the note), so F can be sorted
    strictly by these pairs.  `cube` = (j1, j2, j3) then fixes the three edges at the first
    vertex of T_0: f_i ~ tv[0], tv[j_i] for i = 0, 1, 2."""
    T, F = layout()
    tv = sorted(T.values())
    cnf = Cnf(path)
    inst = SrgInstance(cnf, 99, 14, 1, 2, fixed_edges(T, F))
    if cube is not None:
        for f, j in zip(F, cube):
            for i, t in enumerate(tv[:10]):
                inst.fixed[(t, f)] = i in (0, j)
        for f in F[3:]:
            inst.fixed[(tv[0], f)] = False
    S = POINT + BLOCK
    if mode == "core":
        verts = S + tv
        for t in tv:
            inst.degree(t, tv, 9)
        for u, v in itertools.combinations(verts, 2):
            inst.pair(u, v, verts, exact=(u in S or v in S))
    else:
        verts = S + tv + F
        for t in tv:
            inst.degree(t, tv, 9)
            inst.degree(t, F, 3)
        for f in F:
            inst.degree(f, tv, 14)
        for u, v in itertools.combinations(verts, 2):
            inst.pair(u, v, verts)
        # F sorted by smallest T-neighbour: seen[i][j] <-> f_i has a neighbour among tv[:j+1]
        prev = None
        for f in F:
            seen, acc = [], False
            for t in tv:
                e = inst.edge(t, f)
                if acc is False or e is True:       # constants occur in cube mode
                    acc = e
                elif acc is True or e is False:
                    pass
                else:
                    s = cnf.new()
                    cnf.add(-acc, s)
                    cnf.add(-e, s)
                    cnf.add(-s, acc, e)
                    acc = s
                seen.append(acc)
            if prev is not None:
                for a, b in zip(prev, seen):
                    cnf.add(cnf.neg(b), a)          # later f cannot start earlier
            prev = seen
        if mode == "full2":
            for f, g in zip(F, F[1:]):
                row = lambda h: [inst.edge(t, h) for t in tv[:10]]
                if all(isinstance(x, bool) for x in row(f) + row(g)):
                    assert row(f) > row(g)
                else:
                    lex_greater(cnf, row(f), row(g))
    cnf.close()
    return cnf, inst


def main():
    mode, work, seconds = sys.argv[1], Path(sys.argv[2]), int(sys.argv[3])
    work.mkdir(parents=True, exist_ok=True)
    path = work / f"biplane_{mode}.cnf"
    cnf, inst = build(mode, path)
    report = dict(mode=mode, variables=cnf.nvars, clauses=cnf.nclauses,
                  edge_variables=len(inst.var), trivially_unsat=cnf.trivially_unsat,
                  time_limit=seconds)
    print(report, flush=True)
    if cnf.trivially_unsat:
        report["status"] = "UNSAT (empty clause while encoding)"
    else:
        status, model, elapsed = solve(path, seconds)
        report.update(status=status, seconds=round(elapsed, 1))
        if status == "SAT":
            A = inst.decode(model)
            if mode == "full":
                report["model_is_srg_99_14_1_2"] = check_srg(A, 14, 1, 2)
            (work / f"biplane_{mode}_model.json").write_text(json.dumps(A))
    print(report, flush=True)
    out = Path(__file__).resolve().parent / f"biplane_{mode}_result.json"
    out.write_text(json.dumps(report, indent=1))


if __name__ == "__main__":
    main()
