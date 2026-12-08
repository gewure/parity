"""Check, for odd squarefree n <= N with omega(n) >= 1:
 (i)  Jacobi(n', n) = (-1)^{k(k-1)/2}, n' = arithmetic derivative, k = #{p | n : p = 3 mod 4};
 (ii) for the 'non-residue derivation' D (Leibniz, D(p) = least QNR mod p):
      Jacobi(D(n), n) = mu(n) * (-1)^{k(k-1)/2}.  DATA (exact identities; a check of the algebra)."""
def jac(a, n):
    a %= n; r = 1
    while a:
        while a % 2 == 0:
            a //= 2
            if n % 8 in (3, 5): r = -r
        a, n = n, a
        if a % 4 == 3 and n % 4 == 3: r = -r
        a %= n
    return r if n == 1 else 0
N = 200000
spf = list(range(N + 1))
for i in range(2, int(N ** .5) + 1):
    if spf[i] == i:
        for j in range(i * i, N + 1, i):
            if spf[j] == j: spf[j] = i
def fac(n):
    ps = []
    while n > 1:
        p = spf[n]; e = 0
        while n % p == 0: n //= p; e += 1
        ps.append((p, e))
    return ps
def lqnr(p):
    g = 2
    while pow(g, (p - 1) // 2, p) == 1: g += 1
    return g
bad1 = bad2 = tot = 0
for n in range(3, N + 1, 2):
    fs = fac(n)
    if any(e > 1 for _, e in fs): continue
    tot += 1
    k = sum(1 for p, _ in fs if p % 4 == 3)
    sgn = (-1) ** (k * (k - 1) // 2)
    nd = sum(n // p for p, _ in fs)
    D = sum((n // p) * lqnr(p) for p, _ in fs)
    if jac(nd, n) != sgn: bad1 += 1
    if jac(D, n) != (-1) ** len(fs) * sgn: bad2 += 1
print("odd squarefree n <=", N, ":", tot, " failures (i):", bad1, " failures (ii):", bad2)
