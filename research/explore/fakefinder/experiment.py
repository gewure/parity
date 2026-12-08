"""Fake-finder experiments (ROADMAP 2.32). DATA. Pre-registered expectation (written before the run): with realistic
tolerances, adding (a) a Chowla constraint that excludes Polymath's fake and (b) linear one-variable facts about the
primes (prime totals and shifted-prime counts in progressions) still leaves min twin mass ~ 0: another fake is found
(Ford-Maynard: below full level the fakes form a function space). Twins counted only for n > D (small-twin artefacts
excluded). Reports, for the optimal fake w*, its correlation with Polymath's fake 1 - lambda(n)lambda(n+2)."""
import sys, os, math, time
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix, vstack
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from fakefinder import build

def run(x, D, kappa_scale=1.0, chowla=False, primes=False, W=2.0):
    om, lam, twin, A, keys = build(x, D)
    n = np.arange(1, x + 1)
    tw = twin[1:x + 1] * (n > D)
    ones = np.ones(x)
    lcm = np.array([d1 * d2 // math.gcd(d1, d2) for d1, d2, _ in keys], dtype=float)
    poly = 1 - lam[1:x + 1] * lam[3:x + 3]
    kap = kappa_scale * float(np.max(np.abs(A @ (poly - 1)) / np.sqrt(x / lcm)))
    eps = kap * np.sqrt(x / lcm)
    base = A @ ones
    rows = [A, -A]; rhs = [base + eps, -(base - eps)]
    def add_eq(vec, tol):
        v = csr_matrix(vec[None, :]); t = float(vec @ ones)
        rows.extend([v, -v]); rhs.extend([np.array([t + tol]), np.array([-(t - tol)])])
    if chowla:   # w has the true lambda(n)lambda(n+2) correlation, to within sqrt(x) -- excludes Polymath's fake
        add_eq(lam[1:x + 1] * lam[3:x + 3], math.sqrt(x))
    if primes:   # one-variable facts: weighted count of primes n, of primes n+2, and of shifted primes in classes mod q <= 10
        isp = np.array([1.0 if om[k] == 1 else 0.0 for k in range(1, x + 1)])
        isp2 = np.array([1.0 if om[k + 2] == 1 else 0.0 for k in range(1, x + 1)])
        add_eq(isp, math.sqrt(x)); add_eq(isp2, math.sqrt(x))
        for q in range(3, 11):
            for a in range(q):
                add_eq(isp * ((n + 2) % q == a), math.sqrt(x / q))
    res = linprog(tw, A_ub=vstack(rows), b_ub=np.concatenate(rhs), bounds=(0, W), method='highs', options={'time_limit': 600})
    T = tw.sum()
    corr = float(np.corrcoef(res.x - 1, poly - 1)[0, 1]) if res.status == 0 else float('nan')
    return res.status, res.fun / T if res.status == 0 else float('nan'), T, kap, corr

if __name__ == "__main__":
    x, D = int(sys.argv[1]), int(sys.argv[2])
    print(f"x={x} D={D}", flush=True)
    for label, kw in (("sieve data, kappa = kappa_fake", {}),
                      ("sieve data, kappa = kappa_fake/4", {"kappa_scale": 0.25}),
                      ("+ Chowla (excludes Polymath's fake)", {"chowla": True}),
                      ("+ Chowla + prime counts in classes", {"chowla": True, "primes": True}),
                      ("exact sieve data + Chowla + primes", {"kappa_scale": 0.0, "chowla": True, "primes": True})):
        t0 = time.time(); st, frac, T, kap, corr = run(x, D, **kw)
        print(f"  {label:42s}: status={st} min twin mass / true = {frac:.4f} (twins n>D: {T:.0f}); corr(w*, Polymath fake) = {corr:+.3f} [{time.time()-t0:.0f}s]", flush=True)
