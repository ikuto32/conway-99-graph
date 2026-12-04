"""Split the full biplane-extension instance into 35 cubes and solve them in parallel.

With F sorted by its pairs of neighbours in the row T_0 (mode full2 of biplane_extension),
f_0, f_1, f_2 are the three edges of the cubic graph G_0 at the first vertex of T_0, which is
y1(0, L_0).  That vertex is not G_0-adjacent to index 1 (same flag) or index 5 (its mate),
so its three G_0-neighbours are a 3-subset of {2,3,4,6,7,8,9}: 35 cases covering everything.

Usage: python -I biplane_cubes.py WORKDIR SECONDS WORKERS
"""
import itertools
import json
import sys
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))


def run(args):
    cube, work, seconds = args
    from biplane_extension import build
    from srg_sat import check_srg, solve
    path = Path(work) / ("cube_%d_%d_%d.cnf" % cube)
    cnf, inst = build("full2", path, cube)
    report = dict(cube=list(cube), variables=cnf.nvars, clauses=cnf.nclauses)
    if cnf.trivially_unsat:
        report["status"] = "UNSAT (empty clause while encoding)"
    else:
        status, model, elapsed = solve(path, seconds)
        report.update(status=status, seconds=round(elapsed, 1))
        if status == "SAT":
            A = inst.decode(model)
            report["model_is_srg_99_14_1_2"] = check_srg(A, 14, 1, 2)
            (Path(work) / ("cube_%d_%d_%d_model.json" % cube)).write_text(json.dumps(A))
    path.unlink(missing_ok=True)
    return report


def main():
    work, seconds, workers = Path(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3])
    work.mkdir(parents=True, exist_ok=True)
    cubes = list(itertools.combinations([2, 3, 4, 6, 7, 8, 9], 3))
    out = HERE / "biplane_cubes_result.json"
    results = []
    with ProcessPoolExecutor(workers) as pool:
        for report in pool.map(run, [(c, str(work), seconds) for c in cubes]):
            results.append(report)
            print(report, flush=True)
            out.write_text(json.dumps(dict(time_limit=seconds, cubes=results), indent=1))
    summary = {}
    for r in results:
        summary[r["status"]] = summary.get(r["status"], 0) + 1
    print("summary", summary, flush=True)
    out.write_text(json.dumps(dict(time_limit=seconds, summary=summary, cubes=results), indent=1))


if __name__ == "__main__":
    main()
