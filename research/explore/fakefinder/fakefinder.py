"""The fake-finder (ROADMAP 2.31 L1): linear programming over weights w_n in [0, W] on n <= x.

min  tau(w) = sum_{n, n+2 both prime} w_n
s.t. pair sieve data:  | sum_{n<=x, d1|n, d2|n+2} (w_n - 1) | <= eps(d1, d2)   for d1, d2 <= D, gcd(d1, d2) | 2
     optional extra linear facts (e.g. Chowla: | sum_n (w_n - 1) lambda(n) lambda(n+2) | <= eps_C)
A result tau ~ 0 means the stated information is fooled by some fake; tau > 0 means it forces twins (at this x).
Tolerances: eps(d1,d2) = kappa * sqrt(x / lcm(d1,d2)); kappa_fake := the smallest kappa for which Polymath's fake
1 - lambda(n)lambda(n+2) is feasible (measured), so kappa = kappa_fake reproduces the barrier by construction.
DATA; exploratory. Uses scipy's HiGHS.
"""
import sys, os, math, time
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import coo_matrix
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..'))
from lib.spectrum import omega_table


def build(x, D):
    om = omega_table(x + 2)
    lam = np.array([0] + [1 - 2 * (om[n] & 1) for n in range(1, x + 3)], dtype=float)
    twin = np.array([0] + [1.0 if om[n] == 1 and om[n + 2] == 1 else 0.0 for n in range(1, x + 1)])
    divs = [[] for _ in range(x + 3)]
    for d in range(1, D + 1):
        for m in range(d, x + 3, d):
            divs[m].append(d)
    index, rows, cols = {}, [], []
    for n in range(1, x + 1):
        for d1 in divs[n]:
            for d2 in divs[n + 2]:
                if math.gcd(d1, d2) in (1, 2):
                    k = index.setdefault((d1, d2), len(index))
                    rows.append(k); cols.append(n - 1)
    r = len(index)
    keys = sorted(index, key=index.get)
    keys = [(d1, d2, 0) for d1, d2 in keys]
    A = coo_matrix((np.ones(len(rows)), (rows, cols)), shape=(r, x)).tocsr()
    return om, lam, twin, A, keys


def solve(x, D, kappa, extra_chowla=None, W=2.0):
    om, lam, twin, A, keys = build(x, D)
    ones = np.ones(x)
    base = A @ ones                                   # counts for w = 1
    lcm = np.array([d1 * d2 // math.gcd(d1, d2) for d1, d2, _ in keys], dtype=float)
    eps = kappa * np.sqrt(x / lcm)
    A_ub = [A, -A]; b_ub = [base + eps, -(base - eps)]
    if extra_chowla is not None:
        c = (lam[1:x + 1] * lam[3:x + 3])[None, :]
        tc = float(c @ ones)
        from scipy.sparse import csr_matrix, vstack
        A_ub += [csr_matrix(c), csr_matrix(-c)]; b_ub += [np.array([tc + extra_chowla]), np.array([-(tc - extra_chowla)])]
        from scipy.sparse import vstack as vs
        A_all = vs(A_ub)
    else:
        from scipy.sparse import vstack as vs
        A_all = vs(A_ub)
    b_all = np.concatenate(b_ub)
    t0 = time.time()
    res = linprog(twin[1:x + 1], A_ub=A_all, b_ub=b_all, bounds=(0, W), method='highs', options={'time_limit': 600})
    return res, twin[1:x + 1].sum(), time.time() - t0, lam, om


def kappa_fake(x, D):
    om, lam, twin, A, keys = build(x, D)
    fake = 1 - lam[1:x + 1] * lam[3:x + 3]
    dev = np.abs(A @ (fake - 1))
    lcm = np.array([d1 * d2 // math.gcd(d1, d2) for d1, d2, _ in keys], dtype=float)
    return float(np.max(dev / np.sqrt(x / lcm)))


if __name__ == "__main__":
    x = int(float(sys.argv[1])) if len(sys.argv) > 1 else 5000
    D = int(sys.argv[2]) if len(sys.argv) > 2 else 20
    kf = kappa_fake(x, D)
    print(f"x={x} D={D} kappa_fake={kf:.3f}")
    for kap in (0.0,):
        res, T, dt, lam, om = solve(x, D, kap)
        print(f"  kappa={kap:.3f}: status={res.status} min tau={res.fun:.3f} of {T:.0f} twins ({res.fun / T:.3f})  [{dt:.1f}s]", flush=True)
