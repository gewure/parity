# Candidate ideas through the arithmetic-geometry lens: F₁, the function-field dictionary, and topology

*8 Dec 2026. Written by a Claude (claude-opus-5-5) subagent from an idea-generation brief. The brief came from the session
agent, not from Reichardt directly. **No one has read this document.** Nothing here is proved unless it is marked so, and
nothing here bears on the twin prime conjecture over ℤ, except where it explains why a direction does not.
Status marks follow the map: **[exact]** is an elementary identity, checked numerically where stated; **[num]** is a finite
computation (DATA, no verdict, no claim about asymptotics); **[lit-abs]** means I read the arXiv abstract on
8 Dec 2026, through the export API; **[memory]** means unverified and not to be quoted; **[ours]** is analysis done here
that no one else has read.
Every number in this document comes from one of the three scripts reproduced in the appendix. They were run from the
session scratchpad. Before any number is quoted elsewhere, the scripts have to be moved into the repository (rule 6).*

Prerequisites read: `research/map/MAP.md` (§§0–9), `ROADMAP.md` §§2.20–2.30, `literature-rounds/2026-12-08/A11`.
I have not repeated the ideas the brief excludes: Pellet over ℤ as such, Buium p-derivations, Galois characters with sign λ,
root numbers and Selmer, digit polynomials and carries. Idea 2 uses p-derivations only to place one local fact.

---

## Ranking (by promise; "TP" = as a step to twin primes over ℤ)

| # | idea | what it could give | TP |
|---|---|---|---|
| 1 | Twin Chowla over F_q[T] from the **topology of the twin discriminant complement**, via homological stability; no Pellet | a theorem over F_p[T] (prime fields), and a test of whether char p needs an algebraic μ-formula at all | ★ (function fields only) |
| 2 | **Pellet over ℤ dissected** (Kapranov–Smirnov dictionary): an exact Jacobi-symbol identity for λ, with the requirements split into Leibniz, local non-residue and locally constant | a Lean theorem, and the precise local fact that ℤ's natural derivations get wrong | ★ (reduces to J1′) |
| 3 | **The F₁ / q → 1 limit is parity-blind** (Euler characteristic and rank-one local systems) | closes the q → 1 and motivic direction with a one-line theorem | ☆ (a no-go) |
| 4 | **Borger/AKS**: primality, but not μ, has a factoring-free algebraic formula; twins become one Frobenius congruence mod m² − 1 | a clarification (the obstruction is the sign, not primality) | ☆ |
| 5 | **The F₁ dichotomy**: monoid-based F₁ geometries see λ but not the shift; Λ-ring geometries see the shift but have trivial Frobenius on ℤ | a no-go that stops the Connes–Consani and Borger directions being re-proposed | ☆ |

All five fail checklist item 7 (none supplies a name of the core) for ℤ. Idea 1 is the only one that can produce a
theorem, and that theorem would be about F_q[T].

---

## Idea 1. Twin Chowla over F_q[T] from topology, with no Pellet: the twin discriminant complement

**(a) Object.** Fix n and h ∈ F_q^×. Let X_n = A^n ∖ (Δ ∪ (Δ − h)): the monic f of degree n with f and f + h both squarefree,
where Δ is the discriminant hypersurface. The roots of f and the roots of f + h give two unramified S_n-covers of X_n.
Let L = sgn ⊠ sgn be the rank-one local system they define. Over F_q, Frobenius at f acts on the roots of f by a
permutation whose sign is (−1)^{n − ω(f)}. So by the Grothendieck–Lefschetz trace formula
  C_n(q) := Σ_{deg f = n} μ(f)μ(f + h) = Σ_i (−1)^i Tr(Frob | H^i_c(X_n ⊗ F̄_q, L))      [exact, standard].
Two-point Chowla for fixed q and n → ∞ is a statement about the size of this twisted cohomology. Twin primes would need
the class functions "n-cycle in both factors", and so all the local systems ρ ⊠ σ of S_n × S_n.

*Equivalent description* [ours]: modulo translation T ↦ T + c, a polynomial is determined up to finite ambiguity by its
critical values (the Lyashko–Looijenga map). X_n is the locus where neither 0 nor −h is a critical value. So X_n is a
Hurwitz-type space of genus-0 covers of P¹ with full monodromy (an n-cycle) at ∞ and n − 1 branch points in C ∖ {0, −h},
and L is the sign of the braid action on the two marked fibres over 0 and −h.

**(b) Missing ingredient.** Over F_q[T] the parity input would be *topological*: the smallness of the sign-twisted
cohomology. The model case is the single-variable identity Σ_{deg f = n} μ(f) = 0 for n ≥ 2, whose topological shadow is the
vanishing of the sign-twisted rational cohomology of the braid group [memory]. This is not Pellet and not the derivative
trick. Bary-Soroker's large-q results already break parity this way (the Galois group of f(f + h) is S_n × S_n, then
Chebotarev) [memory]. Homological stability would make that argument uniform in n for *fixed* q > q₀, with q₀ **independent
of p**. That would cover prime fields F_p[T], p > q₀. Sawin–Shusterman never reach prime fields (they need q > 685090·p²), and
Kowalski (Bourbaki 1193, Rem. 1.2(2), per A11) says new ideas are needed there.

**What it would tell the programme.** Map §3.6 and ROADMAP §2.21 say that the only parity-breaking step in characteristic p
is Pellet with the derivative trick. If idea 1 works, there are two such steps, and the second has an even clearer reason
for having no integer analogue: it needs **a moduli space of "integers of size x" whose monodromy acts on their prime
factors**, and Spec ℤ is not a family.

**(c) Checklist.**
1. *Does the fake survive?* Over F_q[T] there is no fake once Deligne's theorem applies: Selberg's 1 + μ(f) has an
   explicit nonzero trace. Over ℤ the idea has no object, so the question is empty. That is the verdict for ℤ.
2. The kind of information is §3.6's "third kind", reached through monodromy rather than an algebraic formula.
3. —
4. Edge: yes (individual f).
5. Single shift: yes. X_n is defined for one h.
6. The analogy is applied to the exact pair (f, f + h).
7. Over ℤ it supplies no name of the core.

**(d) Wall.**
- EVW and Landesman–Levy (arXiv:2503.03861 [lit-abs]: integral stability for the Hurwitz space of an *arbitrary
  finite rack*) fix the rack and let the number of branch points grow. Here the group S_n grows with the number of branch
  points, which is outside their setting. I know no stabilisation map X_n → X_{n+1} compatible with L. Multiplying by
  (T − R) does not keep f + h under control.
- The Betti numbers must grow at most like Bⁿ with q > B², and the unstable range must be controlled.
- For twin primes, rather than Chowla, every ρ ⊠ σ is needed.
- **Integer content: none.** This is the expected outcome and is stated now.

Partial results it could yield: Chowla over F_p[T] for p > p₀, or the stable twisted homology of X_n as a topological
theorem in its own right.

**(e) First tests.**
1. *Data, done here* [num; `chowla_q.py`; h = 1, q prime]:
   - C₂(q) = −q (q = 5, 7, 11, 13).
   - **C₃(q) = q(a_q(E)² − 2q) for q ≡ 1 mod 3, and 0 for q ≡ 2 mod 3**, with E: y² = x³ + 16, a model of
     Bary-Soroker–Stix's X³ = Y(Y − 1). The formula was fitted on q ≤ 43 and then confirmed on q = 61, 67, 73, 79. a_q² − 2q
     = α² + ᾱ² is the q-th coefficient of a weight-3 CM form for ℚ(√−3) [ours, an identification].
   - C₄(q) = −q² for q ∈ {5, 7, 11, 13, 19, 23, 29}; C₄(17) = −q² − 4q and C₄(41) = −q² + 460q. The two exceptions are the
     sampled q ≡ 1 mod 8, which suggests a second non-Tate (weight ≥ 4?) piece [num, two points, no claim].
   - Squarefree pair counts: S₂ = q(q − 2); S₃ = q³ − 2q² for q ≡ 1 mod 3, and q³ − 2q² + q for q ≡ 2 mod 3 (quasi-polynomial,
     q ≤ 79).

   So the twisted cohomology is not of Tate type already in degree 3, consistent with Bary-Soroker–Stix
   (arXiv:1711.05564 [lit-abs]: cubic twin *prime* polynomials are counted by the modular form of X³ = Y(Y − 1)).
2. *Literature* (one round). Read Bary-Soroker–Stix in full: their "twisted Lefschetz" set-up is exactly (a). Then
   Landesman–Levy §1, for whether a growing-degree, two-marked-fibre version is in reach, and Hast–Matei on cohomology of
   polynomial spaces in short intervals [memory]. Then decide whether "Chowla over F_p[T] via stability" is already done or
   blocked. arXiv API searches (8 Dec) for Chowla + homological stability, Möbius + homological stability, and twin prime +
   Hurwitz found **nothing**. That is weak evidence: the API search is crude.
3. *Lean*: none appropriate. This is étale cohomology.

---

## Idea 2. Pellet over ℤ dissected: Leibniz, local non-residue, locally constant

**(a) Statement** [exact; `jacobi_deriv.py` checked (i) and (ii) on all 81 053 odd squarefree n ≤ 2·10⁵, no failures].
Let n be odd and squarefree, and k(n) = #{p | n : p ≡ 3 mod 4}.
- (i) With the arithmetic derivative n′ = Σ_{p|n} n/p: the Jacobi symbol (n′/n) = (−1)^{k(k−1)/2}.
- (ii) Let D be any Leibniz map with prescribed local values D(p), that is, D(n) = Σ_{p|n} (n/p)·D(p). Then
  (D(n)/n) = Π_{p|n}(D(p)/p) · (−1)^{k(k−1)/2}. If every D(p) is a quadratic non-residue mod p, then
  **λ(n) = μ(n) = (−1)^{k(k−1)/2}·(D(n)/n): a Pellet formula over ℤ.**

*Proof sketch.* D(n) ≡ (n/p)·D(p) mod p, so (D(n)/p) = (D(p)/p)·Π_{q|n, q≠p}(q/p). Multiply over p and pair up (q/p)(p/q) by
quadratic reciprocity.

The function-field Pellet formula μ(f) = (−1)^{deg f}(f′/f) (Kowalski Prop. 5.4, per A11) has the same shape. Its local term
(P′/P) is Stickelberger's sign (−1)^{deg P − 1}, and its cross terms are reciprocity signs.

**(b) What it isolates.** Read in the Kapranov–Smirnov dictionary [memory: (m/n) as the F₁-resultant of m and n, through
Zolotarev], Pellet needs three properties of D:
- (L) Leibniz;
- (Q) local values that are **non-residues**;
- (A) for twins, D(n) is constant on large structured sets of n, so that the twin sum becomes a character sum to a fixed
  modulus. GRH would then finish it.

In F_q[T], d/dT has all three, and (Q) is automatic by Stickelberger. Over ℤ:
- (L) + additivity forces D = 0 (§2.22).
- The Leibniz maps that ℤ does have get **(Q) wrong**: p′ = 1, and Buium's δ_p(p) = 1 − p^{p−1} ≡ 1 mod p. Both are squares,
  so they return only the reciprocity sign (−1)^{k(k−1)/2}, never λ.
- The F₁ reason [ours]: in Kapranov–Smirnov, F_p "is" F_{1^{p−1}} = μ_{p−1}, on which the F₁-Frobenius ψ_p is trivial.
  So the local Galois sign, which in F_q[T] is that of a (deg P)-cycle, is +1 at every prime.

A computable D with (Q) is exactly a **common quadratic non-residue for all prime factors of n**, a certificate of λ(n).
For twins it must work for every p | n(n + 2) and be locally constant in n. **That is J1′ (§2.22–2.23) again.** T14 refuted
the block-constant form at accessible scale.

**(c) Checklist.**
1. *Does the fake survive?* The identity is exact for λ, so it distinguishes 1 + λ from 1, but only through D, which is the
   whole difficulty.
   The averaged variant, λ ≈ Σ_D w(D)χ_D with the weights spread out (a dual large sieve over quadratic characters), loses
   cleanly [ours]: under GRH every coefficient w(D) ∝ Σ_{n≤x} λ(n)χ_D(n) is O(x^{1/2+ε}). So 1 + λ and 1 have the same
   coefficients up to negligible terms, and the fake survives for any argument that uses |w(D)|.
2. One-variable (characters), plus a hypothetical certificate.
3. The left half-plane at z = −1, through D.
4. Edge: yes, it is pointwise.
5. A single shift only through (A).
7. If (A) held, it would supply core name 2 (λ along p + 2 becomes a character).

**(d) Wall.** J1′, with T14's refutation and the Siegel-zero equivalence (§2.23). The idea's value is diagnostic. It shows
that "no derivative on ℤ" is *two* failures, additivity and the local non-residue sign. Even a non-additive substitute
built from ℤ's own operations has the wrong local sign.

**(e) First test.** Lean, small and in reach. State and prove (ii) for odd squarefree n with `jacobiSym` and Mathlib's
`jacobiSym.quadratic_reciprocity`:
`theorem jacobi_leibniz (n : ℕ) (hn : Squarefree n) (hodd : Odd n) (D : ℕ → ℤ) : jacobiSym (Σ p ∈ n.primeFactors, (n/p) * D p) n = (∏ p ∈ n.primeFactors, jacobiSym (D p) p) * (-1)^(k*(k-1)/2)`,
with k defined as the count of prime factors ≡ 3 mod 4. The corollary, with every (D(p)/p) = −1, gives λ(n). Definitions to
check: ℕ division n/p (exact here), and `jacobiSym` at even or non-coprime arguments. The numerics are done. No literature
check yet; the identity is surely classical [memory] and no novelty is claimed.

---

## Idea 3. The F₁ (q → 1) limit is parity-blind

**(a) Statement** [exact, standard topology]. For a finite CW complex X and a local system L of rank r,
χ(X; L) = r·χ(X). Hence χ_c(X_n(ℂ); sgn ⊠ sgn) = χ_c(X_n(ℂ)): the Euler-characteristic ("q = 1") value of the twin Chowla sum
equals that of the squarefree-pair count S_n. The same holds for every μ- or λ-correlation over F_q[T] expressed through a
rank-one sign local system.

**(b) What it shows.** The natural F₁ limit of a sign statistic is the limit of the statistic with the sign deleted:
**at q = 1 the weight μ(f)μ(f + h) and the weight 1 coincide**. Selberg's fake survives there exactly. The data agree:
C₂ = −q and S₂ = q(q − 2) take the same value −1 at q = 1 [num]. In degree ≥ 3 the point counts are not polynomial
(idea 1(e)), so "evaluate at q = 1" is not even defined, and the Euler characteristic is the only meaningful F₁ limit.

**(c) Checklist item 1** decides it: the fake survives identically.

**(d) Wall.** It *is* the wall. This closes the motivic / q → 1 direction for parity. Kowalski (§3, per A11) already notes
that the large-q limit has no integer analogue. This adds that the small-q limit destroys the sign.

A side remark [lit-abs, Burrin–Issac arXiv:2101.08038]: the *qualitative* twin prime theorem over F_q[T] holds for every
q ≥ 3 by elementary explicit constructions (Hall, Pollack). Which families they use is [memory], probably binomial-type
families made irreducible by Kummer theory over the **constant field**. The integer analogue would be an explicit infinite
family of provable primes, and none is known. This is the same constant-field obstruction again.

**(e) Test.** None needed beyond writing the proof. It could be added to the map as one line in §6.

---

## Idea 4. Borger/AKS: the factoring-free formula exists for primality, not for the sign

**(a) Statement.**
- [lit: AKS, memory] For suitable r ≤ (log n)^{O(1)} and a ≤ A(n): n is prime ⇔ (X + a)^n ≡ X^n + a in (ℤ/n)[X]/(X^r − 1). In
  Borger's language [memory]: n is prime iff the Adams operation ψ_n on the cyclotomic Λ-ring ℤ[μ_r] (ζ ↦ ζ^n) lifts the n-th
  power map mod n. This is the "additive Frobenius" whose global absence §2.23 records, and it exists exactly at primes.
- [exact, ours] Twins: with N = n(n + 2) = m² − 1, the CRT idempotent for (n, n + 2) is e = (n + 1)(n + 2)/2 mod N. So
  "n and n + 2 both pass AKS" is **one congruence** (ζ + a)^{n+2} ≡ e(ζ + a)²(ζ^n + a) + (1 − e)(ζ^{n+2} + a) mod N·ℤ[ζ_r].
  This is a polynomial-time Clement theorem.

**(b) What it clarifies.** Conrad's "no formula for μ that does not factor" (A11) is about the **sign**. Primality itself
has a factoring-free algebraic formula over ℤ. So the integer gap is exactly where the parity barrier puts it, in μ/λ and
not in 1_P. Sawin–Shusterman need μ (Pellet), not 1_P.

**(c) Checklist item 1** [ours]. Expand any such indicator with Ramanujan sums: 1[N | A(N)] = N^{−1}Σ_{d|N} c_d(A(N)).
This is a divisor sum with Type I data to level x. Its Type I data agree with those of the primes, up to pseudoprimes,
which number at most x·L(x)^{−1/2} [memory: Pomerance]. Any extra information must come from the terms d > √x, which are the
parity window. Exponential sums such as Σ_N e(a·2^N/N), whose modulus is the variable, have no bilinear structure in
N = mn − 2. The fake survives.

**(d) Wall.** No analytic technique for sums whose modulus is the variable. **Dead as a route.** Kept for the clarification
in (b).

**(e) Test.** A literature line: Clement (1949) and the known uselessness of Wilson-type twin criteria [memory]. Nothing to
compute.

---

## Idea 5. The F₁ dichotomy: one kind of F₁ geometry sees λ, the other sees the shift

**(a) Statement** [ours; the inputs are memory].
- (i) F₁ geometries built on the multiplicative monoid (Deitmar's monoid schemes; Connes–Consani's arithmetic site, whose
  structure sheaf is the tropical semiring ℤ_max with Frobenius the scaling by ℝ_+^*) retain (ℕ^×, ·). λ is a monoid character
  there, perfectly visible, but n ↦ n + 2 is not a morphism, because the ring addition of ℤ has been replaced by max.
- (ii) Borger's Λ-ring F₁ keeps the addition, but on ℤ every Frobenius lift is ψ_p = id. I recall that the absolute product
  Spec ℤ ×_{F₁} Spec ℤ is Spec ℤ there, so there is no arithmetic surface and no diagonal to differentiate along.

So F₁ geometries split into "see λ, not the shift" and "see the shift, not λ": the parity barrier reappears as that split.

Further, in Connes–Consani the periodic orbit of p has length log p ∈ ℝ, and ℝ has no continuous ℤ/2-quotient. So the
Stickelberger sign (−1)^{deg P − 1} has no F₁ meaning. (The global factor (−1)^{deg f} is irrelevant for twins anyway,
because deg f = deg(f + 2).)

**(c) Checklist item 1.** In (i) the λ-fake is not even a fake: λ is part of the structure, and the shift is absent. In (ii)
the structure on ℤ is trivial.

**(d) Wall.** The construction itself. Unless a geometry keeps both the addition and a non-trivial Frobenius on ℤ, it cannot
encode (p, p + 2). By §2.23 no such geometry exists among ring endomorphisms of ℤ.

**(e) Test.** One reading to confirm the two memory claims: Borger arXiv:0906.3146 (the product over F₁; ψ_p on ℤ), and
Connes–Consani's arithmetic site paper (that the additive structure of ℤ is not part of the site). Stop after that reading.

---

## Directions considered and not developed (one line each)

- **The fibration method / Schinzel's hypothesis** (Harpaz–Wittenberg and others) [memory]: it *consumes* Schinzel and never
  produces it. The linear cases come from Green–Tao–Ziegler, which averages over a second variable.
- **Genus theory**: the 2-rank of Cl(ℚ(√−n)) is ω(n) − 1. For twins, the fields ℚ(√(m² − 1)) carry the explicit unit
  m + √(m² − 1), and the ambiguous class above n is forced principal. The Rédei cross-block product
  Π_{p|n, q|n+2}(q/p) = ((n + 2)/n) = (2/n) is computable [exact]. None of this reaches the parity of ω, which is §2.26 S-1
  again: "parity = size of the matrix".
- **Smith's 2^∞-class-group method**: grids of primes, so the bulk. Excluded by §3.4.
- **Arakelov "constants"**: H⁰(Spec ℤ̄, O) = {0, ±1} [memory]. A function-field shift by a constant corresponds to n ↦ n ± 1,
  and gap 2 is a non-constant shift. A precision for the map rather than an idea: Sawin–Shusterman also cover non-constant h.
  What they use is that **both** Pellet moduli, from g′ and from (a + h)/M, are fixed on the fibres g₀ + s^p (Lemma 3.2 per
  A11), not that the derivative is shift-invariant. §2.23's "a derivative invariant under a whole subring" is the right
  formulation. §3.6's "(f + 2)′ = f′" is the special case.

---

## Appendix: scripts (run 8 Dec 2026 in the session scratchpad; to be moved under `research/explore/candidates/scripts/`)

`/tmp/claude-1000/s/969581083879/scratchpad/ag/chowla_q.py`: C_n(q) and S_n(q) over F_q, q prime, h = 1, by Pellet with
resultants, pure Python. Usage: `python3 chowla_q.py n q1,q2,...`. Runtimes: n = 3, q ≤ 79 in about a minute; n = 4, q = 41
in a few minutes.

```python
import sys, itertools
def res(f, g, p):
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
```

Output (columns n, q, C_n(q), S_n(q), a_q(E)):
```
2 5 -5 15 | 2 7 -7 35 | 2 11 -11 99 | 2 13 -13 143
3 5 0 80 0 | 3 7 -91 245 -1 | 3 11 0 1100 0 | 3 13 -13 1859 5 | 3 17 0 4352 0 | 3 19 209 6137 -7
3 23 0 11132 0 | 3 29 0 22736 0 | 3 31 -1426 27962 -4 | 3 37 1739 47915 11 | 3 41 0 65600 0 | 3 43 -946 75938 8
3 61 -7381 219539 -1 | 3 67 -7303 291785 5 | 3 73 -7081 378359 -7 | 3 79 10349 480557 17
4 5 -25 395 | 4 7 -49 1757 | 4 11 -121 12089 | 4 13 -169 24323 | 4 17 -357 73899 | 4 19 -361 116945
4 23 -529 256013 | 4 29 -841 659315 | 4 41 17179 2689395
```

`/tmp/claude-1000/s/969581083879/scratchpad/ag/jacobi_deriv.py`: checks identities (i) and (ii) of idea 2 for odd
squarefree n ≤ 2·10⁵, with D(p) the least quadratic non-residue mod p. Output:
`odd squarefree n <= 200000 : 81053  failures (i): 0  failures (ii): 0`. The full source is in the scratchpad file; its
algorithm is a smallest-prime-factor sieve, the Leibniz sums Σ (n/p)·D(p), and a binary Jacobi symbol.
