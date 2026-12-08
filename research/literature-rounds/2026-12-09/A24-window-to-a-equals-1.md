# A24: The medium window and the limit a → 1. Where the window comes from, what it costs, and why twins are out of reach

Date: 2026-12-09. Reader: model (Claude), referee mode (`prompts/02`, `prompts/06`). No person has read this report.
It builds on A23 (`A23-K0-crack.md`) and does not repeat it. Nothing here is a verification. Both papers are
unrefereed, AI-assisted 2026 preprints, and their theorems are treated as **claims**.

Tags. **read (model) p. N**: I opened the pdftotext of the PDF and read the passage (PDF page numbers). **our
analysis**: an inference made here that no author states. **memory, unverified**: not checked in this round; not
citable. **search snippet**: seen only in a web search result; not opened.

| key | source | version | read this round |
|---|---|---|---|
| LWW | Lü–Wang–Wu, arXiv:2610.20242 | v2 (latest on 9 Dec, per A23) | pp. 3, 6–7, 9, 15–16, 22, 27, 30, 40, 43 (the passages located by search for R, J, L^{0.2}, L^{0.1}) |
| Li | Lichtman, arXiv:2611.28392 | v1 (latest on 9 Dec, per A23) | pp. 2–10, 15–16, 18–21, 23, 26–27, 30, 34–35 |
| MV | Murty–Vatwani, JNT 180 (2017) | – | **not reopened**; used only as recorded in A20 (read (model), pp. 643–647) |
| FI98 | Friedlander–Iwaniec, Ann. Math. 148 | – | **not reopened**; used only as recorded in A7 and A10 (read (model), pp. 1043–1046) |
| BH | Baker–Harman on P⁺(p − 1) ≥ p^{0.677} | – | **search snippet** only (arXiv:2510.04026 and others in the result list); not opened |

The PDFs are the A23 downloads in the session scratchpad. Nothing was copied into the repository, and nothing
was computed.

---

## Q1. Where the window constraints come from

Write L = log x. LWW use K disjoint intervals P_i = (exp(L^{a_i}), exp(2L^{a_i})] with 1/10 < a_1 < … < a_K < 1/5
(read (model) p. 7, (2.12)). Lichtman uses windows inside [exp(L^α), exp(L^β)] under the constraints

  0 < α < β < 1/2,  β < ζ < 1,  ȷ > 0,  β + ȷ < ϱ < 1 − β − ȷ  (read (model) p. 9, (3.1)).

He takes α = ε/8, β = ½ − ε/8, ȷ = ε/32, ϱ = ½ (p. 21, (7.6)).

### (b) The upper end Q. It is the moment (graph-expansion) step, nothing else

- **The step that forces it.** The minor-arc bound proves a bilinear estimate from a high moment of an operator
  A on lattice vectors marked with window primes. The chain is |⟨f, Af⟩| ≤ ‖f‖^{2−1/R}‖A^R f‖^{1/R} (Li p. 6;
  LWW (4.64)–(4.67) as cited by Li p. 27), with moment length R = ⌈L^ϱ/2⌉ (Li p. 27). LWW take R = ⌈L^{1/2}/2⌉
  and J = ⌊L^{0.01}⌋ (read (model) LWW pp. 18, 27, 40).
- **Two constraints act in opposite directions.**
  1. *Hölder loss.* The proof needs (DY)^{1/(2R)} = O(1), where log(DY) ≍ J·L^β is the size of the chosen and
     auxiliary window primes. So R must exceed J·L^β, which is the condition β + ȷ < ϱ (Li p. 27: "(DY)^{1/(2R)} =
     exp O_k(L^{β+ȷ−ϱ}) = O_k(1), since β + ȷ < ϱ").
  2. *Base-point equidistribution.* A path of length 2R carries the modulus S, the product of its distinct
     primes, with log S ≪ R(J+1)L^β (Li p. 30, (10.3)). The equidistribution of the base point modulo S needs
     S = x^{o(1)}, that is L^{ϱ+β+ȷ} = o(L), which is the condition ϱ < 1 − β − ȷ (Li p. 30). Li p. 9 says the same
     in words: "the upper bound on ϱ controls the congruence modulus".
  LWW record the same bookkeeping: log S ≪ L^{0.96} (p. 43) and log(Rd₀Y) = O(L^{0.21}) (p. 40).
- **Together** (our analysis): R ≳ log(window product) and R·log(window product) ≲ log x. Hence
  (log Q)² ≲ log x, i.e. **Q ≤ exp((log x)^{1/2−ε})**.
- **What does not force it.** It is not the Ramaré identity (an exact identity, Li p. 16, Lemma 6.1), not the
  large sieve or the major arcs (those need windows below z = exp(L^ζ) with ζ < 1, Li (6.2)), and not the Type II
  range, which is M, N ≥ x^δ (Li p. 19, Prop. 7.1) or ≥ x^{1/5} (LWW p. 15). No entropy decrement is used:
  LWW remove W by an L² variance argument over b disjoint copies (A23 Q2.5), and Lichtman uses a deterministic
  typical/exceptional split.
- **Is the ½ necessary?** Neither paper claims so, and I see no argument that it is (our analysis). It is a
  limitation of a moment method run with one path length R. It is not a theorem about the problem. Q2 shows it
  does not matter for twins: lifting it entirely would still leave the exceptional set at the twin scale.
- LWW's 1/5 is simply a non-optimal choice inside the same constraint; Lichtman's paper is the observation that
  β can go up to ½.

### (a) The lower end P

The lower end is needed only so that error terms that decay like exp(−c·log P) beat L^{−A}. These terms are:

- terms with p² | mn + 2 for a window prime p: O(XL·exp(−L^{1/20})) (LWW p. 16), and Σ_{p∈P₀} p^{−2} ≪ e^{−L^α}
  (Li p. 18, (6.13));
- the measure of "bad states" in the good-state projection: ≪ exp(−c_sep L^α) (Li p. 26, (9.17)); LWW have
  exp(−cL^{0.1}) (p. 22);
- linked-step and major-arc terms: ≪ p_min^{−1} (Li p. 34, (11.14));
- the collision-rank cutoff l₀ = C₀·2R log L/λ₁, with the requirement l₀ log L = o(R) (Li p. 34, (11.18)).

The last item needs λ₁ = log P ≫ (log L)^{2+}. *Our reading:* the real requirement is
log P ≥ (log log x)^{2+ε}, and α > 0 is a convenience. The lower end enters the exceptional density only through
log P, so it changes the answer by powers of log L, not by powers of L. It is irrelevant to exponents.

### (c) The number K (Lichtman's k) of forced factors

- On linked steps the minor-arc saving per step is (J+1)^{−k} with J = L^ȷ (Li p. 8: "(J+1)^{−k} ≪_E L^{−E},
  setting J = L^δ … and k = O(1/δ) large").
- k ≥ 1 already gives a saving of L^{−ȷ}. But the coefficients are divisor-bounded with losses L^{4C} (Li p. 27,
  (9.23)), and Type II has to deliver xL^{−A} for every A. So k ≥ (A + O(C))/ȷ is a large constant. A6 recorded
  K > 200(A+3) for LWW.
- "Typical" means at least 3k of the B ≈ (β−α)log L/log 2 intervals contain a prime factor (Li p. 10). The 3k
  instead of k comes from the spacing of active scales: ratio ≥ 8 > r_sep = 19/3 (p. 20).
- The patterns cost B^{3k} = L^{o(1)} (p. 21). **K is a constant and does not enter the exponent.**

---

## Q2. What is lost as the window shrinks or K → 0, i.e. as a → 1

**The exceptional density (read and checked).** Lichtman's exceptional set has density ≤ 2^{−B}O_k(1) =
L^{−(β−α)+o(1)} (Li p. 4). He proves it by a sieve argument (§4); for shifted primes the same needs a
fundamental-lemma upper bound on p + 2, which is not written (A23). The **Mertens form in the brief is right**:
the density of integers, or of shifted primes p + 2, with no prime factor in (P, Q] is

  ∏_{P<p≤Q}(1 − 1/p) ≍ log P / log Q   (valid for Q ≤ x^{o(1)}; up to a constant for Q = x^δ, δ small).

With P = exp(L^α) and Q = exp(L^β) this is L^{−(β−α)}. The "at least 3k hits" version adds a factor
(log L)^{O(k)}. Since β < ½:

  **δ_E ≥ L^{−1/2+o(1)}**  (and ≥ L^{−1/2}(log L)^{2+} if the lower end is pushed to log P ≈ (log L)^{2+}, our
  reading).

This matches Theorem 1.2's exponent: Σ_p μ(p+2) ≪ π(x)L^{−1/2+ε} (Li p. 2). Theorem 1.1 has 1 − ε because
*both* n and n+1 must be exceptional there (L^{−2(β−α)}, Li p. 4, (2.3)); for shifted primes only p + 2 counts.
LWW have no rate: they get x√(C_{K,ρ}/b) with b → ∞ after x → ∞ (A23). LWW p. 3 Remark 2 claims
(log log x)^{−A} is reachable (read (model); not proved there).

**The bridge requirement (§2.33).** Twins contribute −Σ_{twins} log p ≍ x/L to Σ Λ(n)μ(n+2), a share L^{−1}. If
the exceptional set is bounded trivially, its contribution δ_E·x must be o(x/L). So δ_E = o(L^{−1}).

*A sharpening that needs checking against MV's (1.4) (our analysis; MV not reopened).* MV's hypothesis is
equidistribution in progressions, summed over q ≤ x^{1/2}. In each progression the trivial bound on the
exceptional piece is ≍ δ_E·x/φ(q), and summing over q gives δ_E·x·log x. If MV's hypothesis is in the BV form
(error ≪ x(log x)^{−A}), the requirement is therefore δ_E ≪ L^{−1−A}, which is stronger than o(L^{−1}). The
o(L^{−1}) of §2.33 is the per-modulus form.

**The gap in exponents.**

| method | δ_E (exceptional relative density) | exponent |
|---|---|---|
| LWW as written | o(1), no rate | 0 |
| LWW Remark 2 (claimed) | (log log x)^{−A} | 0 |
| Lichtman (window top exp(L^{1/2−ε})) | L^{−1/2+ε} | ½ |
| any window if the ½ were removed, Q = exp(L^{1−ε}) | L^{−1+ε} | 1 − ε |
| power-scale window Q = x^δ | ≍ 1/(δL) | **1, with a constant** |
| bridge (per modulus) | o(L^{−1}) | > 1 in the sense of o(·) |
| bridge (BV-summed, if MV is in BV form) | L^{−1−A} | 1 + A |

**The decisive point (our analysis).** log P ≥ log 2 and log Q ≤ log x, so **no window method can have
δ_E = o(1/L)**.

- The exceptional set of any window (P, Q] always contains every twin (a = 1: p + 2 has no prime factor
  anywhere below p + 2).
- It also contains every p with p + 2 being Q-rough, of relative density ≍ log P/log Q ≥ c/L.
- A lower-bound sieve gives ≫ x/L² such p for Q = x^δ with small δ. This is a dimension-1 sieve with BV level
  ½ (memory, unverified; standard Jurkat–Richert/Halberstam–Richert territory; not citable until read).

So the exponent ½ → 1 is technical (the moment method). The step **1 → beyond 1 is not achievable by enlarging
any window**, because at exponent 1 the exceptional set is the twin scale itself.

---

## Q3. Power-scale windows Q = x^δ: enough for the bridge? Confirmed: no. What remains is FI's (B)

**Widening alone fails (our analysis, from Q2).** With Q = x^δ the exceptional set is
{p : p + 2 = s·q₁⋯q_r, s P-smooth, every q_i > x^δ, r < 1/δ}, of relative density ≍ 1/(δL). A trivial bound
on it costs ≍ x/L, the size of the twin contribution itself. The bridge needs the **sign** of this set:

  Σ_{p ∈ E} μ(p+2) = Σ_r (−1)^r μ(s)·#{…} = o(x/L) (per modulus, uniformly in progressions to x^{1/2}).

- **r ≥ 2 pieces.** Here p + 2 = mn with m, n ≥ x^δ (after the smooth part s). Telling r odd from r even on
  rough almost-primes is the parity problem in its original form. The tool for it is a Möbius-twisted bilinear
  bound Σ_m |Σ_{n~N} γ(n)μ(mn)a_{mn}| ≪ A(x)(log x)^{−c} for the sequence a_k = 1[k − 2 prime], with N in a
  power range around √x. **That is FI98's (B)**, with (B1) range Δ^{−1}√D < N < δ^{−1}√x (as recorded in A7/A10
  from FI p. 1043). This is confirmed as the right name for the residual requirement.
- **The r = 1 piece** (p + 2 = s·q, s small and smooth, q prime; s = 1 is the twins) has no bilinear structure
  at all. In FI's framework it is what the asymptotic sieve outputs *given* (B) plus the level (R) at
  D > x^{2/3+ε}, which A10 records as also open for shifted primes (FI p. 1045, p. 1046). In MV's framework it is
  part of EH_{μ₂} at level x^{1/2}. Neither is supplied by the window methods.
- **Why the LWW/Lichtman mechanism cannot be transplanted to power scale (our analysis).**
  - The moment method needs (log Q)² ≲ log x (Q1b), so a pivot a ~ x^δ is far outside it.
  - The pivot a is a divisor of p + 2. At power scale the C–S count Q_Y becomes bmn − ars = 2(a − b) with
    a, b ~ x^δ. This is a dispersion problem with moduli ~ x^{2δ}. Its sign input (μ on the prime-side Vaughan
    variable) does not touch the r = 1 piece, whose a is 1.
  - The pivot exists only when a ≠ 1. That is the structural fact, not the size of Q.

**Verdict on Q3.** Widening to x^δ converts the window methods' exceptional set into exactly the object of
FI's (B), plus FI's level (R3) or MV's EH_{μ₂}, for the r = 1 part. It does not reach the bridge. Murty–Vatwani
at level √x is not implied by any window-plus-trivial-bound scheme.

---

## Q4. "Twins up to a medium dilation": precise form, and whether the papers support cofactor-blindness

**Cofactor-blindness, checked in the text.**

- **LWW** (read (model) pp. 15–16):
  - They write mn + 2 = ah with a = p₁⋯p_K, one p_i ∈ P_i, and get μ(ah) = (−1)^K μ(h) for (a, h) = 1.
  - They drop (a, h) > 1 "by trivial estimate" with error O(XL exp(−L^{1/20})).
  - Then (4.6): "By the Cauchy–Schwarz inequality, together with the bound |μ(h)ρ^{ω(h)}| ≤ 1, we obtain
    |T_Y|² ≪ (X/Y)·Q_Y".
  - Q_Y (4.7) contains no function of h.
  - **So the Type II bound holds verbatim for any 1-bounded g(h) in place of μ(h)ρ^{ω(h)}.** The (a, h) > 1
    removal uses μ(ah) = 0. For a general g those terms must be dropped by the same trivial bound, which works
    since it needs p_i² | mn + 2 with p_i > exp(L^{1/10}).
  - The major arcs use only α_m = μ(m)R_Z(m) (A23 Q2.4). Confirmed.
- **Lichtman** (read (model) pp. 16, 19):
  - The Ramaré identity (6.5) puts the weight μ(q)ϕ⁻(q)/∏_i(ω_i(q)+1) on the cofactor q = v/a.
  - The proof of Prop. 7.1 bounds T by Σ_Y (Σ_q …)^{1/2} Q_Y^{1/2} (p. 19), again discarding the cofactor
    weight.
  - The statement of Prop. 7.1 is uniform over every passive factor ϕ⁻ with |ϕ⁻| ≤ 1 and ϕ⁻(pv) = ϕ⁻(v) for
    p ∈ P₀ (6.3).
  - *Our observation:* the choice ϕ⁻(v) = μ(v′)·1_{prime}(v′), where v′ is v with all P₀-primes removed, is
    admissible. It gives, already within the stated Prop. 7.1 (Chowla setting, shift +1, Vaughan on μ),
    cancellation for Σ α_m β_n (−1)^{ω_{P₀}(mn+1)}·1[(mn+1) stripped of P₀-primes is prime]·ϕ⁺(mn+1).
    This is a signed dilated-prime Type II. The shifted-prime analogue is not written.

**The inferred statement (our analysis; not stated in either paper; needs a specialist).** Fix K and admissible
windows P₁, …, P_K (LWW's, or Lichtman's with log P_i ∈ [L^α, L^{1/2−ε}]). Let A_K = {p₁⋯p_K : p_i ∈ P_i} and
c(a) = ∏ 1/V_i, so that Σ_{a∈A_K} c(a)/a = 1. Then

  Σ_{x<p≤2x} log p · Σ_{a ∈ A_K, a | p+2} c(a)·1_{prime}((p+2)/a) = (𝔖(2) + o(1))·x/log x,

where 𝔖(2) = 2∏_{p>2}(1 − 1/(p−1)²) is the twin constant (each 𝔖_a = 𝔖(2)(1 + O(1/p_min))), with error
O(xL^{−A}) for the LWW-type weight. Unweighted, this gives #{p ≤ x : p + 2 = a·q, a ∈ A_K, q prime} ≍ x/(log x)²:
the twin order, with Ω(p+2) = K + 1 and q ≥ x^{1−o(1)}.

- *Type II:* by the C–S above, independent of g.
- *Type I:* T₁, T₂ at moduli ≤ x^{2/5} (LWW) need primes h ~ x/a in the class h ≡ 2ā (mod q). This is BV with
  an a-uniformity of size x^{o(1)}, and the main term is computable. Not written anywhere.

**Is anything like it stated anywhere?**
- Not in LWW or Lichtman. A full-text search finds no "largest prime factor", "dilat" or cofactor-prime
  statement; "twin" occurs only in the introduction and the reference titles.
- The closest written claim is OAI-PD (A23): a PD(1) law for p − 1, at shift −1, which puts mass ≈ ε on
  P⁺(p−1) ≥ p^{1−ε}.
- The refereed record for P⁺(p + a) is far weaker: Baker–Harman 0.677, and a 2025 preprint 0.679 (arXiv:2510.04026;
  **search snippet only**, not read).
- **Crank flag (repeated from A23, now sharper).** If LWW §4 is right, its Type II gives P⁺(p+2) ≥ p^{1−o(1)}
  infinitely often, indeed for ≍ π(x)/log x primes. That jumps from 0.68 to 1 − o(1). It is not a contradiction:
  it is an FI-type "(B) ⇒ primes" for the sequence {n : n + 2 ∈ A_K·ℙ}, whose bilinear structure is exactly what
  the pivot uses. But it is the single most checkable consequence of the 2026 claims, and a specialist should be
  asked about it before anything rests on LWW. It stays `hyp_dilated_twins_medium` (open, our inference from a
  claimed preprint).

---

## Q5. Verdict: is a → 1 technical or structural? Structural

**The parity barrier reappears exactly at a = 1.**

- **Technical part.** The exponent ½ is technical: the moment method needs (log Q)² ≲ log x. Removing it would
  move the window toward x^{o(1)} or x^δ and the error from L^{−1/2} toward L^{−1}.
- **Structural part.** That is as far as any window can go. At exponent 1 the exceptional set is exactly the
  twin scale, and it contains the twins themselves (a = 1).
- The sign there can only come from a bilinear estimate with μ evaluated on a factorisation of p + 2 itself
  (FI's (B)), plus a level of distribution beyond ½ (FI's R3, or MV's EH_{μ₂}).
- The pivot that makes the 2026 methods work, a divisor a > 1 of p + 2 used as a second variable, does not
  exist for twins.

**Expository paragraph (for a paper; our analysis, built on model readings of unrefereed preprints).**

> The recent proofs that μ(p+2) has mean zero over primes do not detect the sign of p + 2 directly. They restrict to
> those p for which p + 2 has a few prime factors a in a medium range, use a as a second variable, and apply
> Cauchy–Schwarz over the cofactor (p+2)/a. This discards the cofactor entirely, and the cancellation is drawn
> from the Möbius function on the prime side. The integers p + 2 with no medium prime factor are bounded trivially.
> By Mertens their density is log P/log Q for a window (P, Q], which is (log x)^{−1/2} at best for the current
> moment method. Even if the window were allowed up to x^δ, this density would never fall below a constant over
> log x, because it always contains the twins (a = 1) and the integers p + 2 with only large prime factors, a set of
> the same order. Detecting twins means beating exactly this scale with sign. That requires a bilinear Möbius
> estimate on the factorisations of p + 2 itself (Friedlander–Iwaniec's condition (B)), together with a level of
> distribution beyond the square-root barrier, or equivalently Murty–Vatwani's equidistribution of Λ(n)μ(n+2) to
> level √x. Neither is reachable by enlarging the window: there is no second variable when a = 1. The limit a → 1
> is the parity barrier, not a loss in constants.

---

## Recommendations (I edited nothing)

1. **ROADMAP §2.33.**
   - Replace "the window top cannot exceed exp((log x)^{1/2}) (Lichtman)" by "(log Q)² ≲ log x, forced by the
     moment/Hölder step together with base-point equidistribution mod S (Li (3.1), p. 27, p. 30). This is a
     limitation of the method, not shown to be necessary."
   - Add: "**no window (P, Q] with Q ≤ x has δ_E = o(1/log x)**. Exponent ½ is technical; exponent 1 is a
     ceiling."
   - The phrase "a bulk method whose exceptional set has density o((log x)^{−1})" should be reworded. As defined
     by the factor structure of p + 2, such a set cannot exist; the requirement is *sign* on a set of density
     ≍ 1/log x.
2. **MV check.** Reopen MV (1.4) to settle whether the bridge needs δ_E = o(L^{−1}) per modulus or L^{−1−A}
   summed over q ≤ √x.
   - Also check the claim "at θ = ½ the second hypothesis is BV". EH_Λ(x^θ(log x)^C) at θ = ½ is x^{1/2}(log x)^C,
     slightly beyond BV's x^{1/2}(log x)^{−B} (as recorded in A20; our reading; possible ERRATA candidate for
     §2.33).
3. **`hyp_dilated_twins_medium`.** Use the statement in Q4, with 𝔖(2) as the predicted constant. Add as a testable
   consequence: P⁺(p+2) ≥ p^{1−o(1)} for ≫ π(x)/log x primes p, against the refereed 0.677. Specialist question:
   "does any known obstruction forbid LWW's Type II with g = 1_prime on the cofactor?"
4. **Do-not-claim candidates.**
   - "A wider window would give twins".
   - "Lichtman's ½ is a barrier". It is a method limit; the barrier is at exponent 1.
5. **LITERATURE.md.**
   - Lichtman: read (model) pp. 2–10, 15–16, 18–21, 23, 26–27, 30, 34–35.
   - LWW: add pp. 6–7, 9, 18, 22, 27, 30, 40, 43.
   - Baker–Harman 0.677: **search snippet only**.

## Not checked

- LWW §§4.2–4.7 and Lichtman §§9–11 beyond the parameter bookkeeping.
- Whether the moment constraint can be relaxed, for instance by multi-scale paths.
- The lower-bound sieve for rough p + 2 (memory).
- MV and FI98 (not reopened).
- The Type I side of the Q4 inference.
