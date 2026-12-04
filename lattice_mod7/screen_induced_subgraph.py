"""Mod-7 necessary conditions for an induced subgraph H of a target srg(99,14,1,2).

If H is induced in a target with adjacency A, then (see NOTE_mod7_eigenlattice.md)
    rank_F7(H - 3I + 3J) <= rank_F7(A - 3I + 3J) = a <= 42,
    rank_F7(H - 3I)      <= rank_F7(A - 3I)      = a + 1 <= 43.
A larger rank excludes H.  For comparison the two conditions already in the ledger
(C-TARGET-MODULAR-RANKS: rank_F3(H) <= 45, rank_F2(27I - 9H + J) <= 44) are printed too.

Usage: python -I screen_induced_subgraph.py FILE.json [FILE.json ...]
Each file holds a square 0/1 matrix, either bare or under the key "adjacency_full59".
"""
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from mod7_lattice_check import rank_mod  # noqa: E402


def load(path):
    data = json.loads(Path(path).read_text())
    H = data["adjacency_full59"] if isinstance(data, dict) else data
    n = len(H)
    assert all(len(row) == n for row in H)
    assert all(H[i][i] == 0 and H[i][j] == H[j][i] and H[i][j] in (0, 1)
               for i in range(n) for j in range(n))
    return H


def screen(H):
    n = len(H)
    shifted = lambda ci, ca, cj: [[ca * H[i][j] + (ci if i == j else 0) + cj for j in range(n)]
                                  for i in range(n)]
    out = {"n": n,
           "rank_F7(H-3I+3J)": rank_mod(shifted(-3, 1, 3), 7),
           "rank_F7(H-3I)": rank_mod(shifted(-3, 1, 0), 7),
           "rank_F3(H)": rank_mod(H, 3),
           "rank_F2(27I-9H+J)": rank_mod(shifted(27, -9, 1), 2)}
    out["excluded_by_mod7"] = out["rank_F7(H-3I+3J)"] > 42 or out["rank_F7(H-3I)"] > 43
    out["excluded_by_ledger_ranks"] = out["rank_F3(H)"] > 45 or out["rank_F2(27I-9H+J)"] > 44
    return out


if __name__ == "__main__":
    for path in sys.argv[1:]:
        print(Path(path).name, json.dumps(screen(load(path))))
