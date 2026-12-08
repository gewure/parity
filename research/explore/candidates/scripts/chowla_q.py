"""Twin Chowla sums over F_q[T] in low degree (pure Python). DATA, no verdict.
C_n(q) = sum_{f monic, deg n} mu(f) mu(f+1);  S_n(q) = #{f : f and f+1 squarefree}.
mu via Pellet: mu(f) = (-1)^n psi(disc f), disc f = +-Res(f, f'); the signs cancel in the product,
so C_n(q) = sum psi(Res(f,f')) psi(Res(f+1,f')). q odd prime, q > n. a_q of E: y^2 = x^3 + 16
(a model of Bary-Soroker--Stix's X^3 = Y(Y-1)), reported for comparison only."""
import sys, itertools
def res(f, g, p):
    # resultant of coefficient lists (low->high) mod p, Euclid
    f = f[:]; g = g[:]
    def trim(a):
        while a and a[-1] % p == 0: a.pop()
        return a
    f = trim([x % p for x in f]); g = trim([x % p for x in g])
    r = 1
    while True:
        if not g: return 0
        df, dg = len(f) - 1, len(g) - 1
        if dg == 0: return r * pow(g[0], df, p) % p
        # Res(f,g) = (-1)^{df dg} Res(g,f); Res(g, f) = lc(g)^{df - dr} Res(g, f mod g)
        h = f[:]; inv = pow(g[-1], p - 2, p)
        while len(h) - 1 >= dg and h:
            c = h[-1] * inv % p; s = len(h) - 1 - dg
            for i in range(dg + 1): h[s + i] = (h[s + i] - c * g[i]) % p
            h = trim(h)
        if not h: return 0
        dh = len(h) - 1
        r = r * (-1) ** (df * dg) * pow(g[-1], df - dh, p) % p
        f, g = g, h
def psi(x, p):
    x %= p
    if x == 0: return 0
    return 1 if pow(x, (p - 1) // 2, p) == 1 else -1
def run(n, q):
    C = S = 0
    for co in itertools.product(range(q), repeat=n):
        f = list(co) + [1]; d = [(i * f[i]) % q for i in range(1, n + 1)]
        f1 = f[:]; f1[0] = (f1[0] + 1) % q
        a, b = psi(res(f, d, q), q), psi(res(f1, d, q), q)
        C += a * b; S += (a != 0) and (b != 0)
    aq = q - sum(1 for x in range(q) for y in range(q) if (y * y - x ** 3 - 16) % q == 0)
    return C, S, aq
if __name__ == '__main__':
    n = int(sys.argv[1])
    for q in [int(x) for x in sys.argv[2].split(',')]:
        C, S, aq = run(n, q); print(n, q, C, S, aq, flush=True)
