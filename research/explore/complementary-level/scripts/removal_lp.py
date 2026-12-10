"""Single-prime ansatz for complete prime removal at height 2 (explore/complementary-level/converse.md).

Maximise  int_S v(t) dt  over v >= 0 on S = (alpha, 1-gamma), subject to
          sum_i t_i v(t_i) <= 2  for every multiset {t_i} in S with sum t_i <= 1.
Discretised on a grid of step h; the knapsack constraints are added by cutting planes
(separation = unbounded knapsack by dynamic programming). Complete removal with 0 <= a_n <= 2
is possible in this ansatz iff the optimum is >= 1.
"""
import sys
import numpy as np
from scipy.optimize import linprog

def lp_value(gamma, alpha, N=1000, tol=1e-9, maxit=400):
    lo, hi = alpha, 1 - gamma
    if hi <= lo:
        return 0.0
    ks = [k for k in range(1, N) if lo * N < k < hi * N]   # grid points t = k/N inside S
    t = np.array(ks) / N
    m = len(ks)
    c = -(1.0 / N) * np.ones(m)          # maximise sum v_k * (1/N)
    A, b = [], []
    for it in range(maxit):
        res = linprog(c, A_ub=np.array(A) if A else None, b_ub=np.array(b) if b else None,
                      bounds=[(0, 2.0 / tk) for tk in t], method="highs")
        v = res.x
        w = t * v                          # w = t v
        # unbounded knapsack: capacity N (sum t <= 1), item k has weight ks[k], value w[k]
        best = np.zeros(N + 1); choice = -np.ones(N + 1, dtype=int)
        for cap in range(1, N + 1):
            best[cap] = best[cap - 1]; choice[cap] = -1
            for j, kk in enumerate(ks):
                if kk <= cap and best[cap - kk] + w[j] > best[cap] + 1e-15:
                    best[cap] = best[cap - kk] + w[j]; choice[cap] = j
        if best[N] <= 2 + tol:
            return -res.fun
        # reconstruct the violating multiset
        row = np.zeros(m); cap = N
        while cap > 0:
            j = choice[cap]
            if j < 0:
                cap -= 1; continue
            row[j] += t[j]; cap -= ks[j]
        A.append(row); b.append(2.0)
    return float("nan")

if __name__ == "__main__":
    N = int(sys.argv[1]) if len(sys.argv) > 1 else 200
    print("gamma alpha value")
    for gamma in [0.1, 0.2, 0.3, 0.4, 0.5]:
        for alpha in [0.05, 0.1, 0.2, 0.3, 0.4, 0.5, 0.6]:
            if alpha < 1 - gamma:
                print(f"{gamma:.2f} {alpha:.2f} {lp_value(gamma, alpha, N):.4f}")
