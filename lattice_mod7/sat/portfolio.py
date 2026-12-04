"""Run CaDiCaL with several option sets on one CNF, in parallel, and record the outcomes.

Usage: python -I portfolio.py CNF SECONDS LABEL "opts1" "opts2" ...
A satisfying assignment of biplane_full.cnf is decoded and checked as an srg(99,14,1,2).
"""
import json
import sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from srg_sat import solve  # noqa: E402


def main():
    cnf, seconds, label = Path(sys.argv[1]), int(sys.argv[2]), sys.argv[3]
    option_sets = sys.argv[4:]
    out = Path(__file__).resolve().parent / f"portfolio_{label}.json"

    def run(opts):
        status, model, elapsed = solve(cnf, seconds, extra=opts.split())
        if status == "SAT":
            (cnf.parent / f"model_{label}_{abs(hash(opts))}.txt").write_text(" ".join(map(str, model)))
        return dict(options=opts, status=status, seconds=round(elapsed, 1))

    with ThreadPoolExecutor(len(option_sets)) as pool:
        results = list(pool.map(run, option_sets))
    out.write_text(json.dumps(dict(cnf=cnf.name, time_limit=seconds, runs=results), indent=1))
    print(json.dumps(results, indent=1))


if __name__ == "__main__":
    main()
