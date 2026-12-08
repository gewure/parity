"""Digit polynomial Moebius versus Liouville (ROADMAP 2.30, C-Q3). DATA, no verdict.

f_n = base-b digit polynomial of n (Lean: Parity.digitPoly). nu_l(n) = Moebius function of f_n in F_l[T] (made monic),
computed WITHOUT factoring by Pellet: mu(f) = (-1)^deg f * chi_l(disc f) for squarefree f, 0 otherwise.
Question: does nu_l(n) correlate with lambda(n) (or nu(n)nu(n+2) with lambda(n)lambda(n+2))? Expectation before the
run: no (correlations of size N^{-1/2}), because nu sees the factorisation of the digit polynomial, not of n.
Also reported: the derivative-sharing rate (no carry when adding 2) and how often nu(n) and nu(n+2) share f'.
"""
import sys, os, math
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..'))
from lib.spectrum import omega_table

def trim(a):
    while a and a[-1] == 0: a.pop()
    return a
def pmod(a, b, l):
    a = a[:]; inv = pow(b[-1], l - 2, l)
    while len(a) >= len(b) and a:
        c = a[-1] * inv % l; s = len(a) - len(b)
        for i, bi in enumerate(b): a[s + i] = (a[s + i] - c * bi) % l
        trim(a)
    return a
def resultant(f, g, l):
    """Res(f, g) over F_l by the Euclidean algorithm (coefficient lists, low degree first)."""
    f, g = trim([x % l for x in f]), trim([x % l for x in g])
    res = 1
    while True:
        if not g: return 0
        if len(g) == 1:
            return res * pow(g[0], len(f) - 1, l) % l
        df, dg = len(f) - 1, len(g) - 1
        r = pmod(f, g, l)
        if not r: return 0
        dr = len(r) - 1
        # Res(f,g) = (-1)^{df dg} lc(g)^{df-dr} Res(g, r)
        res = res * (-1) ** (df * dg) * pow(g[-1], df - dr, l) % l
        f, g = g, r
def nu(n, b, l):
    f = []
    while n: f.append(n % b); n //= b
    f = trim([x % l for x in f])
    if not f: return 0
    d = len(f) - 1
    if d == 0: return 1
    inv = pow(f[-1], l - 2, l); f = [x * inv % l for x in f]
    fp = trim([(i * f[i]) % l for i in range(1, d + 1)])
    r = resultant(f, fp, l)
    if r == 0: return 0
    disc = (-1) ** (d * (d - 1) // 2) * r % l
    chi = 1 if pow(disc, (l - 1) // 2, l) == 1 else -1
    return (-1) ** d * chi

N = int(float(sys.argv[1])) if len(sys.argv) > 1 else 10 ** 6
om = omega_table(N + 2)
lam = [0] + [(-1) ** om[n] for n in range(1, N + 3)]
for b, l in ((10, 3), (10, 7), (10, 11), (16, 5)):
    v = [0] + [nu(n, b, l) for n in range(1, N + 3)]
    c1 = sum(lam[n] * v[n] for n in range(1, N + 1)) / N
    c2 = sum(lam[n] * lam[n + 2] * v[n] * v[n + 2] for n in range(1, N + 1)) / N
    vv = sum(v[n] * v[n + 2] for n in range(1, N + 1)) / N
    nocarry = sum(1 for n in range(1, N + 1) if n % b + 2 < b) / N
    print(f"b = {b:2d}, l = {l:2d}: corr(lambda, nu) = {c1:+.5f}; corr(lambda lambda', nu nu') = {c2:+.5f}; "
          f"mean nu(n)nu(n+2) = {vv:+.4f}; no-carry rate = {nocarry:.3f}; N^-1/2 = {N ** -0.5:.5f}")
