# Candidate ideas: indirect access to the sign λ at the edge (9 Dec 2026)

*Reasoning by Claude (claude-opus-5-5) in a subagent session, under a session directed by J. Reichardt. Nobody outside this
session has read this file. Nothing here is proved in the sense of AGENTS.md rule 1. The small facts marked "(paper,
Claude)" are proved on paper by the writer and read by nobody. Literature marked **(memory)** was not opened in this
session. The numbers come from the script in the appendix (seconds, in the session scratchpad). They are scouting DATA
with no verdict and are not evidence for anything asymptotic (R1).*

**The requirement** (MAP §5, ROADMAP §2.33–2.34): sign information λ(p+2) on the edge (density ≍ 1/log x among p+2), at
the fixed shift 2, with no second free variable. Checked against MAP §6 and ROADMAP §2.34 so that nothing listed there is
proposed again. Where an idea comes close to a listed one, the listed one is named.

**Bottom line, first.** No idea below survives in the sense that matters. E1 is the only one in which the gap-2 fake
fails, and it fails for a reason that sharpens ROADMAP §2.34.1. §2.34.1 closed divisor-sum detectors because the twins sit as
an atom on top of continuous mass. E1 gives an exact primality detector with a spectral gap: composites contribute at most
1/2 each, and on average a negligible amount, unconditionally. So the atom was not the obstruction. The obstruction is
the **first moment itself**: no estimate exists for it in the detector's own language, which is an exponential with a
moving modulus. E2 to E5 are dead, each for a reason stated in one line.

## Ranking

| # | idea | item 1 (gap-2 fake) | verdict | TP |
|---|---|---|---|---|
| E1 | Fermat detector at the shift: twins ⇔ (p+2) ∣ 2^{p+1} − 1, up to pseudoprimes | **fake fails** (unconditional identity) | alive only as an exact reformulation; the wall is the moving modulus | ★ |
| E2 | Pell/Chebyshev conservation: twin parity as a class function on hyperbolic classes of SL₂(ℤ) | fake survives (trace formula sees smooth functions of the trace only) | re-identification with §5 name 3 | ☆ |
| E3 | parity of a count: Zagier-type involutions, Zolotarev signs | fake survives (the phase z = −1 of a count; signs are Jacobi symbols) | dead | ☆ |
| E4 | transfer to ℤ[x] by base-b digits (Cohn's map): the shift 2 is carry-free | fake survives (the map goes one way only) | dead | ☆ |
| E5 | algorithmic information: "no twins ⇒ the primes are compressible" | not applicable: primes are computable | dead | ☆ |

---

## E1. The Fermat detector at the shift 2 (★; the only idea in which the fake fails)

**(a) The object.** For an odd m, let F(m) = #{a mod m : a^{m−1} ≡ 1 (mod m)}. By Monier's formula **(memory)**,
F(m) = Π_{q | m} gcd(m − 1, q − 1), and equivalently F(m) = #{Dirichlet characters χ mod m : χ^{m−1} = χ₀}. This
equivalence is the duality of finite abelian groups (paper, Claude). F(m) = m − 1 if and only if m is prime. For a
composite m, the Fermat liars form a proper subgroup, so F(m) ≤ (m − 1)/2, and on average F(m)/m is smaller than any
power of log (Erdős–Pomerance 1986 on false witnesses, **(memory)**). Two exact forms follow.

- (E1a) #twins(x) = #{p ≤ x : 2^{p+1} ≡ 1 (mod p+2)} − #{base-2 pseudoprimes of the form p + 2, p ≤ x}. The subtracted
  term is at most P₂(x) ≤ x·L(x)^{−1/2}, with L(x) = exp(log x · log log log x / log log x) (Pomerance 1981 **(memory)**).
  That bound is o(x/log^A x) for every A, so it is negligible at twin precision, unconditionally.
- (E1b) #twins(x) = Σ_{p≤x} F(p+2)/(p+1) − (contribution of composite p + 2). On average the composite contribution is
  negligible by the same literature (memory); it needs an exact check before anyone relies on it.

In Fourier form, 1[m ∣ 2^{m−1} − 1] = (1/m) Σ_{h mod m} e(h(2^{m−1} − 1)/m). The h = 0 term sums to
Σ_p 1/(p+2) ≍ log log x, which is negligible. **The entire twin count therefore sits in the non-zero frequencies.** This is
the reverse of the circle method: here the "minor arcs" carry the main term.

**(b) Item 1.** The one-variable fake for the edge is 1 + λ(p+2). It vanishes on twins and has the Type I data of 1. In
E1's language its Fermat count is Σ_p (1 + λ(p+2))·1[(p+2) ∣ 2^{p+1} − 1]. That count is supported on pseudoprimes, so it
is ≤ 2P₂(x) = o(x/log²x), while the truth gives #twins ≍ x/log²x. **The fake fails an unconditional identity.** It is the
only idea in this file where it does.

This is also a sharpening of ROADMAP §2.34.1. The σ(m) detector failed because composites accumulate continuously
near the prime value, so isolating the atom costs parity. F(m)/(m−1) has a gap: it equals 1 on primes and is ≤ 1/2 on
composites, and is negligible on average. So the first moment alone is the twin count, and no atom has to be isolated.

The honest reading is that the fake fails because the detector is exact. The rule that matters is the crank check's
(AGENTS.md): which estimate on {Re z ≤ 0} does E1 use? **None.** Item 1 is passed and P1 is not.

**(c) The wall.** Nothing is known about 2^{m−1} mod m along a sequence of m except through the factorization of m. All
known work on pseudoprimes (Pomerance, Erdős–Pomerance **(memory)**) bounds the composite m by factoring them (ord_q(2)
∣ m − 1 for each q ∣ m). It treats the prime m as the trivial main term and never estimates it. Estimating
Σ_p Σ_{h≠0} e(h·2^{p+1}/(p+2))/(p+2) needs an exponential sum with an exponential phase **and a modulus tied to the summation
variable**. Fixed-modulus sums Σ_p e(a·2^p/q) exist (Banks–Conflitti–Friedlander–Shparlinski, Bourgain **(memory)**); they
are a different object (rule 9: not to be conflated). Expanding over the factors of m reintroduces exactly the parity of
the large prime factors (§2.34, last paragraph). In the character form, a sum over χ mod p+2 of order dividing p + 1 is a
large-sieve family whose size is the twin indicator. The large sieve gives upper bounds only.

**(d) First test.**
- Computation, done (appendix, T1): for p ≤ 10⁶, #{p : 2^{p+1} ≡ 1 mod p+2} = 8237 against 8169 twins. The 68 exceptions are
  the base-2 pseudoprimes 645, 1105, 2701, … of the form p + 2. For p ≤ 10⁵, Σ F(p+2)/(p+1) = 1274.4 against 1224 twins (the
  difference is 50.4, DATA).
- Literature query, the one that decides E1: *is there any asymptotic or lower bound for #{n ≤ x : n ∣ 2^{n−1} − 1} in a
  sequence (n = p + 2, or even all n) that does not count primes by another route?* The expected answer is no, which would
  close E1 as "exact and inert". A yes would be the first non-sieve, non-Euler-product source of edge information known
  to this programme.
- Variant with no pseudoprimes: Baillie–PSW, Fermat combined with Lucas. It has no known counterexample, but the absence
  of exceptions is unproved, so it would add a hypothesis. E1a's unconditional pseudoprime bound is enough.

## E2. Pell/Chebyshev conservation and closed geodesics (☆; re-identification)

**(a) The object.** Write k = p + 1. The twin parity is λ(k² − 1), and λ(k² − 1) = λ(D) where D is the squarefree part of
k² − 1. So it is constant on the Pell orbit x² − D y² = 1. In particular λ(T_j(k)² − 1) = λ(k² − 1) for Chebyshev T_j, a
"conserved quantity" (paper, Claude: T_j(k)² − 1 = (k² − 1)U_{j−1}(k)²). Geometrically, 2k is the trace of a hyperbolic
class of SL₂(ℤ), and the twin parity is λ of that class's discriminant (t² − 4)/4. So Σ_k λ(k² − 1) is a sum over closed
geodesics of the modular surface, weighted by λ(disc).

**(b) Item 1.** The fake survives. The weight depends only on the trace t, and trace formulas admit only test functions
that are smooth in the length 2 arccosh(t/2). Those detect t only up to Type I in t. Genus characters would write
λ(D) = Σ_{d∣D} (−2)^{ω(d)} (paper, Claude) as a sum over factorizations D = D₁D₂. That is a Type II × Type II sum over the
quadric with no smooth variable: §5 names 1 and 3, the "exact bridge, no independent input" of M4.

**(c) The wall.** The conservation law is almost empty. T3 (appendix): among 99 999 values of k ≤ 10⁵, only 464 share their
square class with another k′ ≤ 10⁵. The Pell orbits are re-indexing, and the y = 1 terms dominate.

**(d) Test.** Done (T3). Closed unless someone finds a geometric invariant of a closed geodesic equal to (−1)^{Ω(disc)} that
is not genus theory. That is a literature query on linking numbers and Rademacher symbols mod 2. The Rademacher function
relates to Dedekind sums, which give Jacobi symbols **(memory)**, so it would land on E3.

## E3. Parity of a count: involutions and permutation signs (☆; dead)

**(a) The object.** Zagier's set S_m = {(x, y, z) ∈ ℤ³_{>0} : x² + 4yz = m}. For squarefree m ≡ 1 (mod 4),
|S_m| ≡ #{(x, y) > 0 : x² + 4y² = m} ≡ 2^{ω(m)−1}·[all primes of m are ≡ 1 mod 4] (mod 2) (paper, Claude: τ(k) is odd exactly
when k is a square). So |S_m| is odd exactly when m is prime. T2 (appendix): no exception among the 4048 cases with m ≤ 20 000. The
"sign" variant is Zolotarev: the sign of x ↦ ax on ℤ/m is the Jacobi symbol (a/m).

**(b) Item 1.** The fake survives. What is estimable about the count c(m) = |S_{p+2}| is its moments and its
distribution in progressions (Titchmarsh/Linnik-type, Type I **(memory)**). Its parity is e(c/2), the phase z = −1 of
Σ z^{ω}, and the phase family is the count table (T2, F1). Permutation signs on CRT-decomposable sets factor as Π_{q|m} s(q)
with s(q) a character value. Getting λ would need s ≡ −1, a universal non-residue: Pellet or a Siegel zero (§2.23, J1′).

**(c) Wall.** The general no-go: mod-2 counts and signs are multiplicative-local, and λ is not.

**(d) Test.** Done (T2). Nothing further.

## E4. Base-b digit transfer to ℤ[x] (☆; dead)

**(a) The object.** Cohn and Brillhart–Filaseta–Odlyzko **(memory)**: if p is prime with base-b digits a_i, then
f_p(x) = Σ a_i x^i is irreducible. If the last digit of p is ≤ b − 3, then f_{p+2} = f_p + 2 with no carry. So the pair
(p, p+2) maps to the polynomial pair (f, f + 2) in a ring where irreducibility is generic (bulk) and Chebotarev applies.

**(b) Item 1.** The fake survives. The map goes one way: prime ⇒ irreducible, and composite n also give irreducible f_n
with density → 1 (memory, not tested here). The polynomial side carries no information about the edge.

**(c) Wall.** Return to ℤ is evaluation at the single point x = b, which is Bunyakovsky at one point: the problem itself.
The general lesson is that a transfer into a structure where primes are generic loses the edge unless it has an inverse.

**(d) Test.** It is not worth one. If wanted: the fraction of composite n ≤ 10⁴ with an irreducible digit polynomial
(sympy, seconds).

## E5. Algorithmic information (☆; dead)

**(a) The object.** The incompressibility proof of infinitely many primes ("finitely many primes ⇒ every n has a description
of length O(log log n)") transposed to "no twins".

**(b), (c)** The primes are computable, so K(P ∩ [1, x]) = O(log x) regardless of twins. "No twins" adds no compressibility
that contradicts anything. Resource-bounded versions need unproved complexity separations, and logic.md L2 already
records that every formula for λ is a small-circuit correlator. Dead.

**(d)** None needed.

---

## What the five share (for MAP §6, if the author agrees)

Every idea is either
1. **aggregated**: moments, phases, trace formulas, transfers. The fake survives, because aggregation is linear in the
   weight and the edge is invisible to it. Or it is
2. **per-element exact**: E1's Fermat detector, E3's involution parity, Redheffer-type determinants. The fake fails, but
   the language contains no estimate, and its first moment is the twin count.

E1 shows that being exact without an atom is achievable, so §2.34.1's diagnosis can be sharpened: the obstruction is the
estimate of the first moment, not the isolation of an atom. A surviving idea would have to sit between (1) and (2): a
statistic that is not linear in the weight, yet is estimable. None was found.

## Appendix: script (run 9 Dec 2026 in the session scratchpad, 0.9 s)

`/tmp/claude-1000/s/969581083879/scratchpad/edge_tests.py`, reproduced verbatim so the numbers above can be regenerated:

```python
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
```

Output: T1 twins 8169, Fermat count 8237, 68 pseudoprime exceptions (645 … 786961); p ≤ 10⁵: twins 1224,
Σ F(p+2)/(p+1) = 1274.389, difference 50.389. T2 4048 cases, 0 failures. T3 464 of 99 999.
If this file is kept, the script should be moved to `research/explore/candidates/scripts/` by whoever is allowed to write
there. This session was restricted to this one file.
