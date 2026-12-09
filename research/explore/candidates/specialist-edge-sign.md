# Sign at the edge without a second variable: five ideas a specialist might try (9 Dec 2026)

*Idea-generation pass by Claude (claude-opus-5-5), a sub-agent with no session history, briefed to read
`research/map/MAP.md` §5, §6, §8 and ROADMAP §2.28, §2.32–§2.34 only. **Nobody else has read this. It is not a result.**
Labels: **[ours]** = an argument written in this file, read by nobody; **[repo]** = recorded in the ROADMAP/MAP sections
above (which carry their own labels); **[memory]** = from training, not opened, must not be quoted before a literature
round. There are no numbers in this file, so no script is needed (rule 6). Exponents written below are symbolic
bookkeeping, not quoted constants.*

**Verdict first.** None of the five supplies sign at the edge at the single shift 2. All five meet the same wall, and
each says exactly where: four reduce to FI's (B) or Murty–Vatwani (MV); one (spectral) is an exact basis change and
gains nothing. Two of them sharpen what is missing. (S1) gives the **smallest form of the missing estimate**: a
balanced bilinear Möbius estimate at the edge, plus a level just above 1/2 at the fixed residue −2. (S5) gives a
**budget statement**: even GRH for every GL(2) L-function fails by exactly the size of the spectral family. Two short
lemmas reached on the way, (L-index) and (L-fibre), close whole families of encodings and should be recorded so the
encodings are not tried again.

The requirement (ROADMAP §2.33, corrected): sign information, i.e. the parity of Ω, on a set of density ≍ 1/log x
among the shifted primes p + 2 (the edge), at h = 2, with a saving better than (log x)^{−1} against π(x), and uniform in
progressions to level √x, with no second free variable.

---

## Two lemmas that recur [ours]

**(L-index) Bilinear structure on the index is not bilinear structure on the values.** Let a_n be any target sequence,
e.g. a_k = Λ(k−1)Λ(k+1) or a_n = Λ(n)Λ(n+2). A factorisation n = m·k of the *index* yields Type II sums
Σ α_m β_k a_{mk}. Dispersion over m produces Σ_{k,k'} β_k β̄_{k'} Σ_m a_{mk} ā_{mk'}, i.e. **more** prime conditions
along one variable (four instead of two), never fewer. A factorisation helps only when the *values* factor along it (as
r² + h does in ℤ[√−h] for GMPP, or x² + y⁴ for FI). For twins the values are n and n + 2, and the shift destroys every
factorisation of n. So any "second variable" taken from the factorisation of p, of k = p + 1, or of a smooth part of either,
lives on the index side.

**(L-fibre) A parametrisation in which both prime conditions are functions of one integer is one-variable with weights.**
Suppose Φ : L → ℤ is defined on a lattice (or a set of ideals or quaternions) L, and the twin pair is (Φ(α), Φ(α) + 2).
Then every sum over α of a function of the pair equals Σ_n r_Φ(n) F(n, n+2), with r_Φ(n) = #Φ^{−1}(n). The gap-2 fake
1 − λ(n)λ(n+2) transports to α ↦ 1 − λ(Φα)λ(Φα + 2). It keeps the Type I data of the encoded problem as long as
λ(n)λ(n+2) does not correlate with r_Φ in progressions, which is a Chowla-type statement twisted by r_Φ and just as
plausible. The extra coordinates of α are fibre variables that λ cannot see.

---

## S1. Prime-side Type II carried across the shift: the balanced edge-restricted bilinear Möbius estimate (rank 1, ★★ as a target, ☆ as a route)

**(a) Object.** Fix δ > 0 and write ρ_δ(n) = 1[P⁻(n) > x^δ] (n is x^δ-rough). This is the edge: on shifted primes it has
density ≍ 1/(δ log x), and it contains the twins and the rough semiprimes. For bounded α, β, with β satisfying a
Siegel–Walfisz condition:

E(M, K): Σ_{m∼M} Σ_{k∼K, mk≤x} α_m β_k μ(mk + 2) ρ_δ(mk + 2) ≪ MK (log x)^{−1−ε}.

Decompose Λ(p) on the prime side (Vaughan or Heath-Brown) rather than the p + 2 side. Pieces with a smooth variable
longer than x^{1/2+η} need μ(n+2)ρ_δ(n+2) in progressions −2 mod d, d ≤ x^{1/2−η}. That is Bombieri–Vinogradov for μ,
twisted by a Type I sieve weight, plausibly routine [ours, unchecked]. Pieces with a smooth variable in
[x^{1/2−η}, x^{1/2+η}] need a level 1/2 + η at the fixed residue −2 for μ(n+2)ρ_δ(n+2). The rest are Type II pieces with
M ∈ [x^{1/2−η}, x^{1/2}]. **Claim [ours, standard bookkeeping, unchecked]:** the twin asymptotic follows from
(i) Type I level x^{1/2+η} at the fixed residue −2 for μ(·+2)ρ_δ(·+2) with well-factorable weights, and (ii) E(M, K) in
the balanced window M ∈ [x^{1/2−η}, x^{1/2}]. This is MV's mechanism (ROADMAP §2.33) with the Type II range made as narrow
as the Type I level allows, and with the edge cut-off ρ_δ written in, so that the saving requirement is explicit.

**(b) The fake.** Take α_m = λ(m), β_k = λ(k) (β is SW: PNT for λ in progressions). Then the left side of E is
Σ_n λ(n) μ(n+2) ρ_δ(n+2) τ_{M,K}(n), with τ_{M,K} a restricted divisor function: **binary Chowla at the edge, weighted by
τ_{M,K}.** Under the fake weight 1 − λ(n)λ(n+2), every squarefree pair in its support has λ(n)μ(n+2) = −1. So E, for
these α and β, is precisely the statement that kills the fake. The fake does not survive E. But E holds only if the barrier
is broken: nothing in S1 makes E easier than its own Chowla special case.

**(c) Missing estimate.** E in the balanced window, with saving (log x)^{−1−ε}. After Cauchy–Schwarz over m it asks for
Σ_m μ(km+2)μ(k'm+2)ρρ ≪ M(log x)^{−2−2ε} for most pairs k ≠ k' ∼ x^{1/2}, with M ∼ x^{1/2}. That is Chowla for two linear
forms whose coefficients are as large as the range of m, at the edge, with a saving beyond a log. **Equal to (B)**
(FI's (B) for a_n = μ(n+2)ρ_δ(n+2) is E), and **equivalent in strength to MV at θ = 1/2**. Ingredient (i) is also open:
"level beyond 1/2 for μ-convolutions in one progression" is in A10's open list (MAP §3.7).

**(d) Partial results.** Two targets are visible, neither twins.
- **Averaged over shifts.** Σ_{h≤H} |Σ_n λ(n)μ(n+h)ρ_δ(n+h)τ_{M,K}(n)| is in the reach of the MRT averaged-Chowla
  machinery for H → ∞ [memory]. The precision requirement (log x)^{−1−ε} decides it: MRT-type savings are (log H)^{−c}
  [memory], so even the averaged version at the edge needs a quantitative input that is not known. Worth one literature
  question: *does any averaged-Chowla result give a saving beyond (log x)^{−1} for H = x^θ?* If yes, that would be an
  "edge sign for almost all h" theorem. It is still in the exceptional-set wall (MAP §3.3), and is recorded only as a target.
- **The cancellation branch.** Drop ρ_δ and ask for o(1): this is K1 (§2.32), the 2026 preprints' territory.
**Why rank 1.** It is the sharpest statement of the gap: a balanced window, one sign function μ(·+2), the edge cut-off
written in, and the exact saving. A specialist reading it can say at once whether any known bilinear Kloosterman
technology (Deshouillers–Iwaniec with weights in two of three variables [memory]) touches it. The expected answer is no,
because no variable is smooth.

---

## S2. Chen's switching as a manufactured second variable, with BFI-type level at the fixed residue (rank 2, ★)

**(a) Object.** Chen's switching replaces the count #{p : p + 2 = q₁q₂, q_i in ranges} by the count of primes in the
switched sequence A₂ = {q₁q₂ − 2}. A₂ has bilinear structure on its index for free. Its Type I data are the distribution
of convolutions 1_P * 1_P in the progressions 2 mod d. For such convolutions, Bombieri–Friedlander–Iwaniec / Fouvry-type
dispersion gives level beyond x^{1/2} at a fixed residue with well-factorable weights [memory]. This gain in level is
why switching improves Chen's constants.

**(b) The fake.** Switching is a linear identity among counts. Bombieri's asymptotic sieve (MAP §3.1) shows that level
gains, even up to EH, leave a one-parameter ambiguity. On A₂ the fake is 1 − λ(q₁q₂)λ(q₁q₂ − 2) = 1 − λ(q₁q₂ − 2): it
gives full weight to Ω(q₁q₂ − 2) odd and none to Ω(q₁q₂ − 2) even, i.e. it misplaces the primes of A₂ in the same way.
By (L-index), the index structure q₁q₂ does not act on the value q₁q₂ − 2. **Survives.**

**(c) Missing estimate.** (B) for A₂. After decomposing the value side this becomes the quadric ab − q₁q₂ = −2 with all
four variables rough: route Q (§2.19), **equal to (B)**.

**(d) Partial results.** Constants only: better lower bounds for p + 2 ∈ P₂, and conceivably closing the gap between the
P₂ lower bound and the twin upper bound that blocks K0′ (A21 (i), F20). That gap is a large factor, recorded in A21.
Rank 2 because it is the one idea here with a known, if small, payoff.

---

## S3. The smooth middle: k = p + 1 as a well-factorable second variable (rank 3, dead)

**(a) Object.** Twins are k ∈ 6ℤ with k ± 1 prime. Restrict to y-smooth k with y = x^ε. Heuristically this keeps a
positive proportion of twins (a Dickman-type factor, not computed, [ours]). It also makes k well-factorable: k = ab with
a in any prescribed range [A, Ay]. That looks like a free second variable at no cost in density.

**(b) The fake.** 1 − λ(k−1)λ(k+1) = 1 − λ(k² − 1). Smoothness of k is a Type I-like condition on k: smooth numbers are
well distributed in progressions to high level [memory]. The fake survives unless λ(k²−1) correlates with smoothness of
k, which is binary Chowla restricted to smooth k. **Survives** (this is I4 of §2.18, "the fake does not depend on k", in
a sharper form).

**(c) Missing estimate.** By (L-index), the factorisation k = ab sits on the index. Dispersion produces four prime
conditions Λ(ab ± 1)Λ(ab′ ± 1) along a. The bilinear statement that would help is a Type II estimate for the twin
indicator itself, Σ α_a β_b Λ(ab−1)Λ(ab+1). That is **strictly stronger than twins**: α = β = 1 is the twin count.

**(d) Partial results.** None. Recorded so the "smooth middle" is not proposed again.

---

## S4. Encodings of p and p + 2 by norms: Gaussian, quaternionic, ternary (rank 4, dead)

**(a) Object.** In the Lipschitz quaternions, ε = j + k has N(ε) = 2. On the rank-3 sublattice
L_ε = {α : ⟨α, ε⟩ = 0} = {a + bi + c(j − k)}, N(α + ε) = N(α) + 2 identically, and N(α) = a² + b² + 2c² [ours,
elementary]. So twins are the α ∈ L_ε with N(α) and N(α + ε) both prime. Both members are norms of quaternions related
by a fixed translation, and there are three free variables for two prime conditions. That looks like it escapes the
(one free variable, two prime conditions) cell of A17. The binary version is p = N(a + bi), p + 2 = N(a + bi + ε). The
split version p(p+2) = k² − 1 is the split quadric of route Q. The cubic norm-difference varieties are C1 of §2.32.

**(b) The fake.** By (L-fibre), with Φ = N on L_ε and r_Φ(n) the number of representations by a² + b² + 2c² (a ternary
theta coefficient, of class-number size [memory]): the fake survives unless λ(n)λ(n+2) correlates with r_Φ(n) in
progressions. **Survives.** The Type II structure of the order does not help either. Write α = βγ. Then
N(α + ε) = N(β)N(γ) + 2 depends only on the norms, so after summing the angular variables one gets
Σ_{m,n} A_m B_n w(m, n) Λ(mn + 2), with w a representation weight: integer (B) with modular weights.

**(c) Missing estimate.** (B) for a_n = r_Φ(n)1[n + 2 prime]: **equal to (B)**, no easier, because the weights are
Type I-smooth. The general reason: the translation by ε is additive, the norm is multiplicative, and the only joint
structure is N(α + ε) − N(α) = linear form + constant. That is the norm-difference observation of C1, now in a
non-commutative algebra.

**(d) Partial results.** None for twins. (L-fibre) closes this family in general: every encoding in which both members
of the pair are images of one integer under a fixed map.

---

## S5. Spectral basis change: Petersson/Kuznetsov for Σ Λ(n−2)Λ(n), and the GRH budget (rank 5, dead, with a budget)

**(a) Object.** With a_n = Λ(n − 2), b_n = Λ(n) for n ≤ x, and a holomorphic family 𝓕 of level 1, weights up to K,
harmonic weights ω_f, Petersson gives

Σ_n a_n b_n = Σ_{f∈𝓕} ω_f A(f) \overline{B(f)} − (Kloosterman terms), A(f) = Σ a_n λ_f(n), B(f) = Σ b_n λ_f(n).

The Kloosterman terms are negligible once K² ≳ x^{1+ε} [memory, standard Bessel-transition heuristic]. B(f) is a prime
sum for L(s, f): under GRH for every L(s, f), B(f) ≪ x^{1/2}(log xK)². A(f) is a Pitt-type shifted-prime sum
(Pitt, JAMS 2013, for fixed f [memory]).

**(b) The fake.** The identity is exact linear algebra, valid for any (a, b). The pair fake decomposes as
1 − λ(n−2)λ(n) = ½[(1 − λ(n−2))(1 + λ(n)) + (1 + λ(n−2))(1 − λ(n))], so it is a sum of two products of one-variable
weights. One-variable information per form (GRH for L(s, f) and for its λ-twist, which is roughly 1/L(s, f) [ours]) makes
both the true and the fake cusp projections small for each f. The two are distinguished only by how the small terms add
up over 𝓕. **Survives** at the level of per-form information.

**(c) Missing estimate and the budget.** Cauchy–Schwarz over 𝓕 with the large sieve gives
|Σ_f ω_f A B̄| ≤ max_f|B(f)| · (Σ_f ω_f|A(f)|²)^{1/2} ≲ x^{1/2+o(1)} · (x log x)^{1/2} = x^{1+o(1)}, against the target
x(log x)^{−2}. **GRH's square-root saving is cancelled exactly by the family's ℓ² size, because the family needed has
about as many members as there are integers n ≤ x.** This is the quantitative reason why every successful spectral argument
(DFI, Merikoski, the A17 lineage) needs a smooth variable: Poisson in that variable shortens the family. The missing
estimate is cancellation in the correlation Σ_f ω_f A(f)B̄(f) over a family of conductor ≍ x, which by Parseval is the
twin asymptotic itself: **equal to the problem, not weaker than (B).**

**(d) Partial results.** None. The budget sentence is worth adding to MAP §3.2 ("zero statistics deliver the level, not
the parity") as its GL(2) analogue: even square-root cancellation for every form in the family does not break parity at a
fixed shift.

---

## Not ranked: multiple shifts sharing p

Linear combinations Σ_h c_h λ(p + h) over a bounded set of shifts sharing p are Pintz's disjunction. Positivity can never
prescribe the shift (§2.32, A22). The exact relations between shifts that respect Ω are dilations, e.g.
λ(3(p+2)) = −λ(p+2), which move the pair to (3p, 3p + 6) where 3p is not prime. That is the lossy transmission of
MAP §3.3(2). There is no new idea here beyond the record.

## What a specialist should be asked (one question each)

1. (S1) Is there *any* bilinear Kloosterman or dispersion technique for Σ α_m β_k f(mk + 2) with both variables rough
   and balanced at x^{1/2}, with f = μ·ρ_δ, at saving beyond a logarithm? If the honest answer is "no technique even
   conjecturally", then E is the cleanest single statement of the missing idea, and (i) (level 1/2 + η at residue −2
   for μ(·+2)) is a separate, possibly easier, open piece.
2. (S1(d)) Does any averaged-Chowla result over shifts h ≤ x^θ save more than (log x)^{−1}?
3. (S4) Is (L-fibre) folklore? It should be, in some form; a literature check before it is called ours (rule 12).
