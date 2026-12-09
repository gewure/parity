adversarial reading by a fresh Claude agent of research/paper-joint-barrier/main.tex at commit 2ce0680, window subsection

Reader: a fresh Claude agent (Opus), no session context. Instructions: `prompts/02-adversarial-reading.md`.
Scope: subsection "What is and is not settled": Theorem 1 (`thm:App`), Proposition 1 (`prop:Bp`), the paragraphs
after them, and Remark "A heuristic threshold". Earlier parts (Theorems A, A′, Proposition B, Lemmas 1–2, (FL))
were read only to check that the new statements use them correctly. Outside source consulted: Ford's 2023 sieve
notes, Theorem 3.6 (text pulled from the PDF). Tao's blog notes were not consulted. No computations were run.
This is an AI reading. It is not a human specialist's reading.

## 0. Source check: (FL) against Ford, Thm 3.6

Ford's Theorem 3.6(a): for integers 2 ≤ z ≤ D^{1/2} there are sieves λ^± with |λ^±_d| ≤ 1, supported on
squarefree d ≤ D with P⁺(d) ≤ z, and Σλ^±_d g(d) = (1 + O(exp(−s log s + s log₃ s + O(s)))) Π_{p≤z}(1−g(p)),
where s = max(100, log D/log z). Part (b) gives S(A,z) = XV(z)(1+O(same)) + Δ Σ_{d≤D, d|P(z)} |r_d| with |Δ| ≤ 1.
The paper's (FL), its E(s) = exp(−s log s + O(s log log 3s)), and the weight bound |λ^±_e| ≤ 1 that Prop B
Step 2 uses all agree with this. Ford's theorem needs z and D to be integers; the paper does not say so. This is
harmless, because you can round.

## 1. Theorem 1 (Theorem A′ at smaller levels): hypotheses checked one by one

I re-derived each step of the proof. The theorem is correct as stated. Here is where each hypothesis is used:

- **u non-decreasing.** Used in the Hooley step: u_j = u(X_j) ≤ u(x) gives y₂(j) ≥ (√x)^{1/(3u(x))} = x^{1/(6u(x))} > x^{1/(7u(x))}
  for X_j > √x. Also used to pass from u(x^{1/4}) to u(X_j) when X_j ≥ x^{1/4}. Needed and sufficient.
- **u(x^{1/4}) ≥ u(x)/2.** Used in (iii). For large blocks, X_j > x^{ν+ε}/2. Together with monotonicity this gives u_j ≥ u(x)/2.
  I re-derived the bound σ = log T/(2 log y₁) ≥ u_j(ε log x − log 2)/(2 log x) ≥ (ε/3)u_j, which holds once x is large. In (iv),
  X_j > √x ≥ x^{1/4} gives σ₁ ≥ u_j/2 ≥ u(x)/4. Needed: without it u could jump between X_j and x. Sufficient.
- **u log u / log log x → ∞.** This forces u → ∞. Then
  E(σ) ≤ exp(−(ε/6)u log u (1+o(1))), and this is ≪_B (log x)^{−B−1} for every B. ε is fixed by ν and B is
  arbitrary, so the ratio must really go to infinity: a bounded ratio would not do. The same holds in (iv) with σ₁ ≥ u(x)/4.
  Needed and sufficient.
- **u ≤ (log log x)².** Used for the t/y₂ term. With X_j > √x, log y₂ ≥ log x/(6(log log x)²), so t/y₂ is
  ≪ t(log x)^{−B}. It is also needed implicitly so that y₁, y₂ → ∞ (Mertens: V(y₂)/V(y₁) → 3, hence 0 < α_j ≤ 1 for large j),
  and so that y₁ < X_j (needed for (ii)). Sufficient. It is much stronger than necessary: u ≤ log x/(C log log x) would do.
  Because H at level x^{1/(7u)} gets weaker as u grows, nothing is lost by it.
- **Small/large block split and the case ν+ε < 1/2.** With ε = (1−ν)/2 we have ν+ε = (1+ν)/2 > 1/2 for every ν > 0.
  So the case "ν+ε < 1/2; otherwise enlarge ν" never occurs. The parenthetical is redundant but harmless: R(ν′) implies R(ν)
  for ν < ν′. Small blocks (2X_j ≤ x^{ν+ε}) are bounded trivially, and nothing changes there.
- **Hooley step.** For d ≤ D and a prime q | d: q ≤ D < y₂(j) ≤ y₁(j), so no multiple of d in a block with X_j > √x
  is y₂-rough, and a′_n = 1 there. The blocks below 2√x contribute O(√x/d). The Dirichlet-series/Rankin bound summed over
  d ≤ D = x^{o(1)} gives x e^{−c√log x}(log x)(log log x) + x^{3/4+o(1)}. This is fine because u → ∞.
- **Example "u as small as (log log x)/(log log log x)^{1−ϵ}".** I checked it: u log u/log log x ~ (log log log x)^ϵ → ∞, and the
  regularity condition holds (the ratio tends to 1). Correct. Note that ϵ here is a different letter from ε = (1−ν)/2 in the
  proof, and the two are easily confused.

No error found in Theorem 1.

## 2. The paragraph "This construction cannot go further"

**Finding W1 (gap; confidence high that the argument given does not prove the claim; medium that the claimed size is imprecise).**
The paper claims: "The Type I data of λ1_{y-rough} really have the size E(σ), as the example y > T^{1/2} shows: there
Φ_λ(T,y) is minus the number of primes in (y,T]."

- **The example is at the wrong σ.** In the example y > T^{1/2}, so σ = log T/(2 log y) < 1. The example shows that Φ_λ is
  not small when σ is bounded, and nothing more. It says nothing about the size of Φ_λ(T,y) at σ ≍ u → ∞, which is the only
  regime that matters. (Also, Φ_λ = 1 − #{primes in (y,T]}, so "minus the number of primes" is off by the term n = 1.)
- **What a proof would need.** A lower bound at large σ needs the asymptotic Φ_λ(T,y) ≈ (T/log y) f(log T/log y), where f is
  the Buchstab-type function attached to λ (κ = −1). It then needs f to be non-negligible at the points that matter, or on
  average over the moduli d ≤ x^ν that enter R(ν). That lower bound is not proved, and not cited.
- **The size is probably not E(σ).** Heuristically, f(v) decays like exp(−v log v), and v = log T/log y = 2σ. The true size
  would then be about exp(−2σ log σ), roughly E(σ)², not E(σ). The upper bound from (FL) loses a factor 2 in the exponent.
- **What survives.** The conclusion that "the Type I errors must beat every power of log x at σ ≍ u" survives at the level of
  orders of magnitude: exp(−c u log u) against (log x)^{−B} gives the same threshold u log u ≍ log log x for any c > 0.
- **The R(ν) failure is not shown either.** "Cannot go further" also asserts, implicitly, that the sequence with
  u log u ≍ log log x actually fails R(ν). That needs a lower bound on Σ_{d≤x^ν} |E_{j,d}|, which requires the f-lower bound
  above to hold on average over d. This is plausible but not shown.

**Recommendation.** Either:
- relabel the paragraph as heuristic and state the expected size as exp(−(2+o(1))σ log σ); or
- prove the lower bound on average over d, from the λ-Buchstab asymptotic.

## 3. Proposition 1 (Proposition B at slowly shrinking levels)

I re-derived the proof. The diagonal argument is sound in substance. Here is each step:

- **FL at level D = x^{1/u}, y = x^{1/U}, U = us, s = 2 log u.** FL needs y ≤ D^{1/2} (s ≥ 2) and s ≥ s₀. Both hold once u is
  large. It also needs y ≥ 2, i.e. U ≤ log x/log 2, and the proof should say so: U_a may always be shrunk, for example to
  U_a ≤ log log x. V(y) ≍ U/log x uniformly (Mertens), so the sieve error is ≪ xUe^{−s}/log x with absolute constants.
  Ue^{−s} = 2 log u/u. Checked.
- **Uniformity of R at level x^{1/u}.** D = x^{1/u} ≤ x^{1/2}, so R(1/2) covers every such level with one fixed implied
  constant. No uniformity in ν → 0 is needed, since R(ν) is monotone in ν. Correct.
- **Hooley error.** η is a fixed o(x/log x). The FL weights are supported on e ≤ D. The comparison sequence a ≡ 1 satisfies H
  at any level x^{o(1)} with error O(x e^{−c√log x}). This term is uniform. Correct.
- **Division by Θ(U) ≥ 1.** Fine.

**Finding P1 (gap, minor, easily repaired; confidence high).** The monotonisation "ε_U ← max_{U′≤U} ε_{U′}" is
taken over a continuum of real U′. Step 3 of Prop B gives ε_{U′}(x) → 0 for each fixed U′. Nothing gives this uniformly for
U′ in a compact interval: the cutoff 1/U′ moves continuously, and Step 1 is pointwise in g_r. The supremum need not tend to 0.

- **Repair.** Restrict U to integers (choose s ∈ [2 log u, 2 log u + 1] with us ∈ ℕ, or take U = ⌊us⌋). Then the max is over
  finitely many indices and tends to 0.
- **The diagonal step.** Once that is fixed, existence of U_a(x) → ∞ with ε_{U_a(x)}(x) → 0 is the standard diagonal:
  choose x_k with ε_k(x) ≤ 1/k for x ≥ x_k, and set U_a = k on [x_k, x_{k+1}). This is valid.
- **Define ε_U explicitly.** "Collects the o_U(1) terms" should become an explicit definition, for example
  ε_U(x) := |(log x/x)·Σ_{n≤x, x^{1/U}-rough} μ(n)(a_n−1) − (1−δ_x)Θ(U)|, together with the FL-error part.

**Finding P2 (expository/gap, minor; confidence high).** "(If u stays bounded, Proposition B applies directly.)" This does
not cover a u(x) that is unbounded but does not tend to infinity, for example one that oscillates. Proposition B is stated with
H for all large x, not along a subsequence.

- **Repair.** H(D,η) is monotone in D. So H(x^{1/u}) with u ≤ u_a implies H(x^{1/ũ}) for every ũ with u ≤ ũ ≤ u_a.
- Take ũ = u_a, which tends to infinity. Then the bounded case never needs separate treatment. Equivalently, the proposition
  is just "H(x^{1/u_a(x)}, o(x/log x)) implies S₁ ~ x".

## 4. The interpretive paragraph after Proposition 1

**Finding I1 (gap, an overstatement; confidence high).** The paper claims: "So Proposition 1 gives no sequence-independent
threshold, and R(ν) in its qualitative form cannot give one."

- **The first half is accurate:** Prop 1 by itself gives no such threshold.
- **The second half is not proved.** To show that qualitative R(ν) cannot give a sequence-independent threshold, one needs:
  for every u₀(x) → ∞, a sequence with 0 ≤ a ≤ 2, R(ν) for all ν, H(x^{1/u₀}, o(x/log x)), and S₁ not ~ x.
- **Theorem 1 cannot supply this when u₀ is small.** It provides such sequences only when there is an admissible u with
  7u ≤ u₀. Its hypotheses force u log u ≫ log log x, so it says nothing for u₀ = o(log log x/log log log x), for example
  u₀ = log log log x.
- **Section 2 of this report says the obstruction is not qualitative.** The obstruction to going lower is not that R is
  qualitative. It is that R(ν) requires (log x)^{−B} for every fixed B as x → ∞. This forces u log u ≫ log log x for this
  construction however the constants depend on ν.
- **So the question stays open.** A sequence-independent threshold u₀ with u₀ → ∞ slowly is consistent with everything
  proved in the paper. So is a negative answer.
- **Consequence for the framing sentence.** The sentence "show that the window between them is only well posed once the errors
  in R(ν) are quantified" (before Theorem 1) inherits this overstatement.

**Finding I2 (expository; confidence high).** "For the sequences of Theorem 1, u_a is necessarily smaller than 7u." What
follows from Prop 1 and Theorem 1 is weaker: no admissible u_a satisfies u_a(x) ≥ 7u(x) for all large x. In other words,
u_a(x) < 7u(x) for infinitely many x. The paper's sentence reads as a pointwise bound.

**Finding I3 (expository; confidence medium).** "u_a is governed by … the constants in R(ν) as ν → 1": this is unproved, and
it is also incomplete. The o(1) terms in Bombieri/Tao depend on the rate of convergence in R(ν) as a function of both ν and B,
not only on the limit ν → 1. For the sequences of Theorem 1, the implied constants blow up in B as well as in ν. The sentence
should be marked as a heuristic, or rephrased as "depends on the rates in R(ν)".

## 5. Remark "A heuristic threshold"

It is labelled [heuristic], so nothing here is fatal. But three points need fixing:

- **H1 (expository).** The "uniform version of R(ν)" is not defined. Whether Theorem 1's sequences satisfy it at all depends
  on the definition. For them, R(1−ε) with saving (log x)^{−B} needs ε u log u ≫ B log log x, so the constants degrade badly
  as ε → 0. The claim "Theorem 1 reaches this from below" therefore presupposes that Theorem 1's sequences satisfy the uniform
  hypothesis. That has not been checked. Also, Theorem 1 reaches u = log log x/(log log log x)^{1−ϵ}, a factor
  (log log log x)^{ϵ} above log log x/log log log x. "Reaches this" should read "reaches it up to a factor (log log log x)^ϵ".
- **H2 (expository; confidence low).** The mechanism "from above" is not stated in enough detail to check. A naive count does
  not obviously give the same threshold:
  - the comparison needs Ue^{−s} → 0, so s ≳ log U and U ≈ u log u;
  - if an effective Bombieri theorem cost a factor e^{O(U log U)} against a (log x)^{−B} Type I saving, the upper side would
    reach about U log U ≍ log log x, i.e. u ≍ log log x/(log log log x)²;
  - that is a log factor away from the lower side.

  So "the two sides plausibly meet" is at best a statement up to powers of log log log x. It should say so, or give the
  calculation.
- **H3 (expository).** The phrase "plausibly meet" combined with "the window is only well posed once errors are quantified"
  (Finding I1) suggests more than is shown.

## 6. Smaller items in the subsection

- **E1 (expository).** The table row for Theorem 1 lists only u log u/log log x → ∞. It omits monotonicity, regularity,
  u ≤ (log log x)², and the error x(log x)^{−B}, which the Theorem A′ row does state.
- **E2 (expository).** Numbering: in the PDF the new results appear as "Theorem 1" and "Proposition 1", next to the lettered
  Theorems A, A′ and Proposition B. Consider "Theorem A″" and "Proposition B′", or say in the text how the two schemes relate.
- **E3 (expository).** "The two results above give: u bounded forces primes". This is correct, because H(x^{1/u}) with u ≤ C
  implies H(x^{1/C}). It would help to say once that H(D,η) is monotone in D. Finding P2 needs the same fact.
- **E4.** I compared the PDF (main.pdf, same timestamp as main.tex) with the .tex in this subsection. They agree.

## 7. What I checked and what I did not

**Checked:**
- every step of the proof of Theorem 1, including σ-bounds, the uses of the hypotheses, the Hooley step, and the sum over d;
- the example u in Theorem 1;
- Proposition 1's FL application, the uniformity of R and η, the Ue^{−s} computation, and the diagonal construction;
- the logic of the interpretive paragraph and of the remark;
- (FL)/E(s) against Ford's Theorem 3.6 text.

**Not checked:**
- Tao's blog notes (Step 1 of Prop B, taken as given, as the brief said);
- earlier sections beyond what the new statements use;
- the asymptotic of the λ-twisted Buchstab function. My Finding W1 claim that the true size is ≈ exp(−2σ log σ) is a
  heuristic of mine and should be verified independently.

## Ranked summary

**Fatal:** none. Theorem 1 and Proposition 1 are correct as stated, Proposition 1 after the minor repairs P1/P2.

**Gap:**
1. **I1.** "R(ν) in its qualitative form cannot give [a sequence-independent threshold]", and the matching framing sentence,
   are not proved. Theorem 1 gives no counterexample for u₀ = o(log log x/log log log x), and the obstruction identified in the
   paper is not about qualitativeness.
2. **W1.** "This construction cannot go further / the Type I data really have size E(σ)" is justified by an example at σ < 1,
   which says nothing about σ ≍ u. The true size is plausibly E(σ)^{2+o(1)}. A lower bound, on average over d, is needed for the
   implicit claim that the sequence fails R(ν) below the threshold.
3. **P1.** The monotonisation in Prop 1 takes a max over a continuum of U. Restrict to integer U.
4. **P2.** The case "u stays bounded" does not cover a u that oscillates. Replace u by u_a, using that H(D,η) is monotone in D.

**Expository:**
5. **I2.** "u_a is necessarily smaller than 7u" should be "u_a < 7u infinitely often / not ≥ 7u eventually".
6. **H1/H2/H3.** The heuristic remark: "uniform version of R(ν)" is undefined, "reaches this from below" is off by
   (log log log x)^ϵ, the mechanism "from above" is unstated and a naive count is off by a log factor, and it is worded more
   strongly than the evidence.
7. **I3.** "Governed by the constants in R(ν) as ν → 1" should also mention dependence on B, and be marked heuristic.
8. **E1–E3,** plus: the redundant case ν+ε < 1/2; the hypothesis u ≤ (log log x)² is stronger than needed; ϵ vs ε; the
   off-by-one "minus the number of primes"; Ford's FL needs integer z, D.
