"""CNF encoder for strongly regular graphs with a partly fixed adjacency.  Standard library only.

Variables: one per undetermined vertex pair.  For every constrained pair {u, v} the common
neighbours are counted with a sequential counter (both directions of every definition are
encoded, so each auxiliary variable is a function of the edge variables).

The CNF is streamed to disk; a model returned by the solver is checked independently by
`check_srg` before anything is reported as a graph.
"""
import itertools
import subprocess
import time
from pathlib import Path

CADICAL = Path.home() / ".elan/toolchains/leanprover--lean4---v4.36.0/bin/cadical.exe"


class Cnf:
    """Literals are non-zero ints; Python True/False are constants and are folded away."""

    HEADER = "p cnf %12d %12d\n"

    def __init__(self, path):
        self.path = Path(path)
        self.out = open(self.path, "w", newline="\n")
        self.out.write(self.HEADER % (0, 0))
        self.nvars = self.nclauses = 0
        self.and_cache = {}
        self.trivially_unsat = False

    def new(self):
        self.nvars += 1
        return self.nvars

    def add(self, *lits):
        clause = []
        for lit in lits:
            if lit is True:
                return
            if lit is not False:
                clause.append(lit)
        if not clause:
            self.trivially_unsat = True
        self.out.write(" ".join(map(str, clause)) + " 0\n")
        self.nclauses += 1

    @staticmethod
    def neg(lit):
        return (not lit) if isinstance(lit, bool) else -lit

    def land(self, a, b):
        if a is False or b is False:
            return False
        if a is True:
            return b
        if b is True:
            return a
        key = (a, b) if a < b else (b, a)
        if key not in self.and_cache:
            c = self.new()
            self.add(-c, a)
            self.add(-c, b)
            self.add(c, -a, -b)
            self.and_cache[key] = c
        return self.and_cache[key]

    def at_least(self, lits, kmax):
        """ge[j] <-> at least j of lits are true, for j = 0..kmax."""
        base = sum(1 for lit in lits if lit is True)
        xs = [lit for lit in lits if not isinstance(lit, bool)]
        prev = [True] + [False] * kmax
        for x in xs:
            cur = [True]
            for j in range(1, kmax + 1):
                pj, pj1 = prev[j], prev[j - 1]
                if pj is True:
                    cur.append(True)
                elif pj1 is False:
                    cur.append(pj)
                elif pj is False:
                    cur.append(x if pj1 is True else self.land(x, pj1))
                else:
                    s = self.new()
                    self.add(-pj, s)
                    self.add(-s, pj, x)
                    if pj1 is True:
                        self.add(-x, s)
                    else:
                        self.add(-x, -pj1, s)
                        self.add(-s, pj, pj1)
                    cur.append(s)
            prev = cur
        # shift by the number of constant-true inputs
        return [True if j <= base else prev[j - base] for j in range(kmax + 1)]

    def exactly(self, lits, k, condition=True):
        """condition -> (exactly k of lits)."""
        ge = self.at_least(lits, k + 1)
        self.add(self.neg(condition), ge[k])
        self.add(self.neg(condition), self.neg(ge[k + 1]))

    def at_most(self, lits, k, condition=True):
        ge = self.at_least(lits, k + 1)
        self.add(self.neg(condition), self.neg(ge[k + 1]))

    def close(self):
        self.out.seek(0)
        self.out.write(self.HEADER % (self.nvars, self.nclauses))
        self.out.close()


class SrgInstance:
    def __init__(self, cnf, n, k, lam, mu, fixed=None):
        self.cnf, self.n, self.k, self.lam, self.mu = cnf, n, k, lam, mu
        self.fixed = dict(fixed or {})          # (u, v) with u < v  ->  bool
        self.var = {}

    def edge(self, u, v):
        key = (u, v) if u < v else (v, u)
        if key in self.fixed:
            return self.fixed[key]
        if key not in self.var:
            self.var[key] = self.cnf.new()
        return self.var[key]

    def pair(self, u, v, within, exact=True):
        """Common-neighbour condition for {u, v}, counting common neighbours inside `within`."""
        cnf, e = self.cnf, self.edge(u, v)
        lits = [cnf.land(self.edge(u, w), self.edge(v, w)) for w in within if w != u and w != v]
        ge = cnf.at_least(lits, max(self.lam, self.mu) + 1)
        for cond, target in ((e, self.lam), (cnf.neg(e), self.mu)):
            if exact:
                cnf.add(cnf.neg(cond), ge[target])
            cnf.add(cnf.neg(cond), cnf.neg(ge[target + 1]))

    def degree(self, u, among, k):
        self.cnf.exactly([self.edge(u, w) for w in among if w != u], k)

    def encode_all(self, vertices=None):
        vertices = list(range(self.n)) if vertices is None else vertices
        for u in vertices:
            self.degree(u, vertices, self.k)
        for u, v in itertools.combinations(vertices, 2):
            self.pair(u, v, vertices)

    def decode(self, model):
        true = {abs(l) for l in model if l > 0}
        A = [[0] * self.n for _ in range(self.n)]
        for u, v in itertools.combinations(range(self.n), 2):
            e = self.edge(u, v)
            if e is True or (not isinstance(e, bool) and e in true):
                A[u][v] = A[v][u] = 1
        return A


def check_srg(A, k, lam, mu):
    n = len(A)
    for u in range(n):
        if A[u][u] or sum(A[u]) != k:
            return False
        for v in range(u + 1, n):
            if A[u][v] != A[v][u]:
                return False
            common = sum(1 for w in range(n) if A[u][w] and A[v][w])
            if common != (lam if A[u][v] else mu):
                return False
    return True


def solve(cnf_path, seconds=None, extra=(), log=None):
    """Runs CaDiCaL.  Returns (status, model, elapsed) with status SAT / UNSAT / UNKNOWN."""
    # The CaDiCaL shipped with Lean has no time-limit option, so the limit is enforced here.
    cmd = [str(CADICAL), "-q"] + list(extra) + [str(cnf_path)]
    start = time.time()
    try:
        run = subprocess.run(cmd, capture_output=True, text=True, timeout=seconds)
        stdout, stderr = run.stdout, run.stderr
    except subprocess.TimeoutExpired as stop:
        decode = lambda b: b.decode(errors="replace") if isinstance(b, bytes) else (b or "")
        stdout, stderr = decode(stop.stdout), decode(stop.stderr)
    elapsed = time.time() - start
    if log:
        Path(log).write_text(stdout[-200000:] + stderr[-20000:])
    status, model = "UNKNOWN", []
    for line in stdout.splitlines():
        if line.startswith("s SATISFIABLE"):
            status = "SAT"
        elif line.startswith("s UNSATISFIABLE"):
            status = "UNSAT"
        elif line.startswith("v "):
            model.extend(int(t) for t in line[2:].split())
    if status == "UNKNOWN" and "error" in (stdout + stderr):
        status = "ERROR"                    # e.g. a malformed CNF: never report it as a timeout
    return status, model, elapsed


def selftest(workdir):
    """Known answers: existing parameter sets must be SAT with a verified model, and
    non-existent ones UNSAT."""
    cases = [((9, 4, 1, 2), "SAT"), ((10, 3, 0, 1), "SAT"), ((16, 6, 2, 2), "SAT"),
             ((15, 6, 1, 3), "SAT"), ((16, 5, 0, 2), "SAT"),
             # (21,10,4,5) does not exist either, but only for arithmetic reasons: CaDiCaL did
             # not decide it in 300 s, so it is not used as a control.
             ((16, 6, 1, 3), "UNSAT"),        # not a feasible parameter set (k(k-lam-1) != (v-k-1)mu)
             ((10, 3, 0, 2), "UNSAT"),
             ((10, 3, 0, 1, "triangle"), "UNSAT"),   # Petersen with a forced triangle
             ((9, 4, 1, 2, "triangle"), "SAT")]      # Paley(9) with a forced triangle
    results = []
    for (n, k, lam, mu, *flags), want in cases:
        path = Path(workdir) / f"selftest_{n}_{k}_{lam}_{mu}{'_t' if flags else ''}.cnf"
        cnf = Cnf(path)
        inst = SrgInstance(cnf, n, k, lam, mu)
        # symmetry breaking: vertex 0 is adjacent to exactly 1..k
        for v in range(1, n):
            inst.fixed[(0, v)] = v <= k
        if flags:
            inst.fixed[(1, 2)] = True
        inst.encode_all()
        cnf.close()
        status, model, elapsed = ("UNSAT", [], 0.0) if cnf.trivially_unsat else solve(path, 300)
        ok = status == want and (status != "SAT" or check_srg(inst.decode(model), k, lam, mu))
        results.append(dict(params=[n, k, lam, mu], expected=want, got=status, ok=ok,
                            seconds=round(elapsed, 2)))
        print(results[-1], flush=True)
    return results


if __name__ == "__main__":
    import sys
    work = Path(sys.argv[1])
    work.mkdir(parents=True, exist_ok=True)
    assert all(r["ok"] for r in selftest(work))
