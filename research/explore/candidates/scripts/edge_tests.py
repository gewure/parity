# Cheap scouting tests for creative-edge-sign.md (seconds). Not evidence for anything asymptotic.
import math, sys
from math import gcd
N = 10**6
spf = list(range(N+3))
for i in range(2, int((N+2)**0.5)+1):
    if spf[i] == i:
        for j in range(i*i, N+3, i):
            if spf[j] == j: spf[j] = i
def isprime(n): return n > 1 and spf[n] == n
def factor(n):
    f = {}
    while n > 1:
        q = spf[n]; f[q] = f.get(q, 0) + 1; n //= q
    return f
# T1: Fermat detector at the shift 2
twins = 0; fermat = 0; exc = []
Fsum = 0.0; twins5 = 0
for p in range(3, N+1):
    if not isprime(p): continue
    m = p + 2
    t = isprime(m); twins += t
    if pow(2, p+1, m) == 1:
        fermat += 1
        if not t: exc.append(m)
    if p <= 10**5:
        F = 1
        for q in factor(m): F *= gcd(m-1, q-1)   # Monier: # Fermat liars incl. primes
        Fsum += F/(p+1); twins5 += t
print("T1 p<=1e6: twins", twins, "fermat-count", fermat, "base-2 pseudoprime exceptions", exc)
print("T1 p<=1e5: twins", twins5, "sum F(p+2)/(p+1)", round(Fsum, 3), "difference", round(Fsum - twins5, 3))
# T2: Zagier set S_m = {(x,y,z) in Z_{>0}^3 : x^2+4yz=m}; parity vs primality, m = 1 mod 4 squarefree
bad = 0; tot = 0
for m in range(5, 20001, 4):
    f = factor(m)
    if any(e > 1 for e in f.values()): continue
    S = 0; x = 1
    while x*x < m:
        r = m - x*x
        if r % 4 == 0:
            k = r // 4
            S += sum(2 for d in range(1, int(k**0.5)+1) if k % d == 0) - (1 if int(k**0.5)**2 == k else 0)
        x += 1
    tot += 1
    if (S % 2 == 1) != isprime(m): bad += 1
print("T2 squarefree m=1 mod 4, m<=20000:", tot, "cases; |S_m| odd <=> m prime fails in", bad)
# T3: Pell classes: k <= K, square class of k^2-1; how many k share their class with another k' <= K
K = 10**5
cls = {}
for k in range(2, K+1):
    f = factor(k-1)
    for q, e in factor(k+1).items(): f[q] = f.get(q, 0) + e
    D = 1
    for q, e in f.items():
        if e % 2: D *= q
    cls.setdefault(D, []).append(k)
shared = sum(len(v) for v in cls.values() if len(v) > 1)
print("T3 k<=1e5:", K-1, "values of k; k in a Pell class with >=2 members <= K:", shared)
