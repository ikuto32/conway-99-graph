"""F_7 code LP: for each assumed minimum distance dp of Ker M (and of Im M), the even a for which the LP is feasible."""
import json, code_lp
res = {}
for dp in (8, 10, 14, 18, 22, 26):
    row = {}
    for a in range(10, 36, 2):
        o = code_lp.solve(7, a, max(dp, 8), dp, sub=True)
        assert o['certified']
        row[a] = o['status']
    res[dp] = row
    feas = [a for a in row if row[a] == 'feasible']
    print('dp = %2d: feasible a =' % dp, feas, flush=True)
json.dump(res, open('frontier7.json', 'w'))
