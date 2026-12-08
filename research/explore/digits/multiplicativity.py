"""C-Q3' (ROADMAP 2.30): is nu_l(mn) independent of nu_l(m) nu_l(n) for random m, n? DATA with a pre-set budget.
Pre-registered: independence is NOT refuted if |E[nu(mn)nu(m)nu(n)] - E[nu(mn)]E[nu(m)nu(n)]| < 3/sqrt(N).
For contrast the same statistic for lambda (completely multiplicative): it is exactly 1 - 0.
"""
import random, sys, os, math
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import importlib.util
spec = importlib.util.spec_from_file_location("dm", os.path.join(os.path.dirname(os.path.abspath(__file__)), "digit_mobius.py"))
src = open(spec.origin).read().split("N = int(")[0]
ns = {"__file__": spec.origin}; exec(src, ns); nu = ns["nu"]
rng = random.Random(20261207)
N = 40000
for b, l, M in ((10, 3, 10 ** 6), (10, 7, 10 ** 6), (16, 5, 10 ** 6)):
    a = bb = c = 0.0
    for _ in range(N):
        m, n = rng.randint(10, M), rng.randint(10, M)
        x, y = nu(m * n, b, l), nu(m, b, l) * nu(n, b, l)
        a += x * y; bb += x; c += y
    stat = a / N - (bb / N) * (c / N)
    print(f"b={b} l={l}: E[nu(mn) nu(m)nu(n)] - E E = {stat:+.4f}; budget 3/sqrt(N) = {3 / math.sqrt(N):.4f}; "
          f"{'independence not refuted' if abs(stat) < 3 / math.sqrt(N) else 'DEPENDENCE'}")
