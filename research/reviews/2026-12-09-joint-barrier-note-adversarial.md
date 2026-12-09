This is an adversarial reading by a fresh Claude agent (no session context) of `research/paper-joint-barrier/note.md` as of 2026-12-09, following `prompts/02-adversarial-reading.md`. The reader opened only the prompt and the note in this repository. Outside sources consulted: Ford, arXiv:math/0401215v1 (full text read, pp. 1–5); Ford–Maynard, arXiv:2407.14368 (searched for Bombieri, Möbius, parity, Liouville and Selberg; §6.3 read); Friedlander–Iwaniec, *Asymptotic sieve for primes*, arXiv:math/9811186 (pp. 1041–1046 read). This report is by an AI reader, not a human specialist.

# Verdict in one paragraph

I found **no fatal error**. I re-derived the theorem (i)–(iv) line by line and it holds, given the fundamental lemma (FL) as stated and the prime number theorem (PNT) for λ and μ. The statement of Ford's question matches Ford's paper verbatim: R(ν), (1.3) and (1.6) are as Ford writes them, and with A(x) = x and g(d) = 1/d Ford himself says the regularity conditions on A and g are "trivially satisfied". The sequence answers the k = 1 part of Ford's question, and it does so with R(ν) for all ν < 1 at once, which is stronger than Ford asked. Main findings, in order of importance:

1. The second scale y₂ is not needed. A one-scale version works with the same proof. So "the two-scale compensation is the only new step" (Remark 3) names a step that is not essential.
2. Ford's question can be answered "entirely" (failure of (1.3) for every k ≥ 1 at a fixed ν) by averaging the note's sequence with Ford's Theorem 2 sequence. The note does not observe this.
3. The sequence fails, badly, the strengthened condition Ford himself proposes right after the question (Hooley's condition, Möbius cancellation in the progressions 0 mod d). Ford's own Theorem 1 sequences satisfy that condition. Remark 1 proposes a "refined question" and does not mention this.
4. Several small numerical slips and an unverifiable citation.

Details follow.

# 1. Statements against each other, and against Ford

- **Ford's setup, checked against the arXiv text.** Ford's R(ν) is "∀B > 0, Σ_{d≤x^ν} |r_d(x)| ≪_{ν,B} A(x)/log^B x", with r_d = A_d(x) − g(d)A(x), where A(x) is "an approximation to A₁(x)". Ford's (1.3) is S_k(x) := Σ a_nΛ_k(n) ∼ kHA(x)(log x)^{k−1}. Ford's (1.5) is P(x) = Σ a_nμ(n), and his (1.6) is P(x) ≪_B x(log x)^{−B}. The note's versions agree once A(x) = x, g(d) = 1/d and H = 1 are substituted.
  - Ford, p. 2: the conditions on A(x) and g required by Bombieri [2] and Friedlander–Iwaniec [5] "are all trivially satisfied if A(x) = x and g(d) = 1/d (here H = 1)".
  - So there are no hidden growth or regularity conditions to check. Ford's sequences are non-negative reals; the note's are too, by (i).
  - The sum over d in R(ν) runs over all d (not only squarefree d) in both Ford and the note.
- **The question as posed** (Ford, p. 3): "whether or not, for each ν < 1, there are sequences (a_n) satisfying R(ν) and also (1.6) … but failing (1.3). We cannot as yet answer this question entirely, but for all ν < 1, we can construct sequences satisfying R(ν) and (1.6), but failing (1.3) for all k ≥ 2. These sequences do satisfy (1.3) for k = 1." The note's §1 quotes this correctly, and its page reference p. 3 is correct.
- **What "entirely" means** (see Gap G1 below). The note reads the open part as "failure for k = 1". Ford's Theorem 1, which has no (1.6), produces failure "for every k ≥ 1". So "entirely" could also mean "failure of (1.3) for every k ≥ 1 simultaneously". The note's sequence cannot give that, because it satisfies R(ν) for all ν, so Bombieri's theorem forces (1.3) for every k ≥ 2. The note's wording "answers the k = 1 case" is accurate. It is not a complete answer to "entirely" in the second reading, but a one-line addition gives one (G1).
- **Headline against the theorem.** The title says "level of distribution 1 − ε". The theorem gives R(ν) for every ν < 1 with the sum over all d, which matches. "Do not force primes" matches a_p = 0 for p > X_{j₀}.
- **Remark 2, page reference.** Bombieri's theorem (1.3) is stated in [F] on p. 2 of the arXiv version, not p. 1. Ford states explicitly that the conditions hold for A = x and g = 1/d. So the hedge "regularity conditions … have not been checked" can be removed by citing that sentence of Ford, with the caveat that Bombieri [2] itself was not read.

# 2. Re-derivation

**Parameters (§2).**
- log y₁ = L/ℓ² and log y₂ = L^{2/3}. So y₂ < y₁ ⇔ L^{1/3} > (log L)².
- V(y) ≍ 1/log y, so V₂/V₁ ≈ L^{1/3}/ℓ² → ∞, and V₂ ≥ 2V₁ eventually.
- α = V₁/(V₂ − V₁) ≤ 1 ⇔ V₂ ≥ 2V₁. Correct.
- (ii) also needs y₁(j) < X_j, i.e. ℓ_j > 1. This is implied by "j₀ large" but not listed.
- Quantitative note (expository): L^{1/3}/(log L)² is 0.52 at L = 10⁶, 1.37 at 10⁸, 2.33 at 10⁹ and 4.06 at 10¹⁰ (my evaluation). So j₀ is of order 10⁹ to 10¹⁰ and X_{j₀} ≈ e^{10⁹}. This is harmless for an asymptotic statement, but the construction is purely asymptotic.

**(i).** The value of a_n is:
- 1 + λ(n) ∈ {0, 2} on R₁;
- 1 − αλ(n) ∈ [1 − α, 1 + α] on R₂∖R₁;
- 1 elsewhere.

So a_n ∈ [0, 2]. The identity (5.1), 1_{R₂∖R₁} = 1_{R₂} − 1_{R₁}, is correct.

**(ii).**
- p ∈ I_j gives p > X_j > y₁(j), so p ∈ R₁, λ(p) = −1 and a_p = 0. Correct.
- Prime powers contribute ≤ 2Σ_{p^k≤x, k≥2} log p ≪ √x. Correct.

**Lemma 1.** If d is y-rough, then n = dm is y-rough ⇔ m is y-rough. If d is not y-rough, no multiple of d is y-rough. And λ is completely multiplicative. Correct, also for real t.

**Lemma 2.**
- (a) FL with b_m = 1, Y = t, r_d = ⌊t/d⌋ − t/d and D = √t. Then s = log t/(2 log y), and the remainder is ≤ √t. Correct, provided s₁ ≥ s₀.
- (b) The y-rough non-squarefree n ≤ t number ≤ Σ_{p>y} t/p² ≪ t/(y log y). Correct.
- (c) Σ_{m≤t, d|m} λ(m) = λ(d)L(t/d), so r_d^± = (⌊t/d⌋ − t/d)/2 ± λ(d)L(t/d)/2. Correct.
  - For d ≤ √t we have t/d ≥ √t. So Σ|L(t/d)| ≪ t·exp(−c√(½ log t))·log t. Correct.
  - The main terms tV(y)/2 cancel in the difference, leaving O(tV e^{−s}) + O(remainders). Correct.
  - Implicitly t must exceed a constant for PNT to apply; s ≥ s₁ with y ≥ 2 forces this.

**(iii).**
- The split A_d(x) − x/d = (⌊x/d⌋ − x/d) + Σ(a_n − 1) is correct.
- The first bracket totals ≤ x^ν.
- Every n > X_{j₀} lies in exactly one I_j with j ≥ j₀. Correct.
- Small blocks: |a_n − 1| ≤ 1, giving ≤ x^{ν+ε}/d. Summed, ≪ x^{1−ε} log x, since ν + ε = (1+ν)/2 = 1 − ε. Correct.
- Large blocks, the formula for E_{j,d}: correct by Lemma 1 applied at t_j/d and X_j/d.
- **Constant slip (E1).** The bound "|E_{j,d}| ≤ 2·max|Φ_λ|" is false as written. The triangle inequality gives (1+α)·2M + α·2M = (2 + 4α)M ≤ 6M. This is harmless.
- **The case d large relative to the block.** d ≤ x^ν and X_j > x^{ν+ε}/2, so T ≥ X_j/d > x^ε/2. Hence d < X_j and T is large. This case is fine; it is exactly what the small/large split is for.
- The s lower bounds:
  - log T ≥ ε log x − log 2.
  - log y₁(j) = L_j/ℓ_j² ≤ log x/ℓ_j², because L_j < log x.
  - ℓ_j ≥ log((ν+ε) log x − log 2) = log log x + O_ν(1).
  - So s ≥ (ε − o(1))ℓ_j²/2 ≥ (ε/3)(log log x)² for large x. Correct.
  - For y₂: s ≥ (ε log x − 1)/(2(log x)^{2/3}) ≥ (ε/3)(log x)^{1/3}. Correct.
- e^{−(ε/3)(log log x)²} = (log x)^{−(ε/3) log log x}, which is ≪_B (log x)^{−B−1}. The PNT term is exp(−c√(ε log x − 1)). Correct.
- **Constant slip (E2).** "Σ_j X_j ≤ x" over X_j < x is false. The sum of powers of 2 below x can reach 2x − 1. The correct bound is < 2x. This is harmless.
- Final sum: Σ_d (x/d)(log x)^{−B−1} ≪ x(log x)^{−B}. Correct.

**(iv).**
- P(x) = M(x) + Σμ(n)(a_n − 1). Correct.
- μλ = μ². Correct.
- The block sum equals F_j(t_j) − F_j(X_j). Correct.
- s_1 ≥ ℓ²/2 and s_2 ≥ L^{1/3}/2 for t ∈ [X_j, 2X_j]. Correct.
- The main term (1+α)V₁ − αV₂ = V₁ − α(V₂ − V₁) = 0. Correct.
- αV₂ = V₁V₂/(V₂ − V₁) ≤ 2V₁. Correct.
- The error-term list is correct: the omitted term (1+α)t/y₁ is dominated by t/y₂.
- Blocks with X_j ≤ √x: trivial bound ≪ √x. Blocks with X_j > √x: ℓ_j ≥ log log x − log 2, so e^{−ℓ²/2} ≪_B (log x)^{−B}.
- Lemma 2 is applied only to blocks with X_j > √x and x large, so the condition s ≥ s₁ holds there. For the small blocks the trivial bound is used, as written. Correct.

**Remark 1.**
- The claim that a_n = 1 + λ(n) on x^δ-rough n ≤ x (with n > X_{j₀}) holds, because y₁(j) ≤ exp(log x/(log log x + O(1))²) < x^δ for large x.
- "(y₂, y₁] = (exp((log x)^{2/3}), x^{1/(log log x)²}]" is approximate, with X_j in place of x. It should be marked ≈.

# 3. Citations

- **(FL).** The form quoted (S = YV(y)(1 + O(e^{−s})) + O(Σ_{d≤D, d|P(y)}|r_d|) for D ≥ y^{s₀}, dimension 1, g = 1/d) is the standard fundamental lemma, and with g(d) = 1/d every dimension condition holds by Mertens. The two citations I could not check:
  - Ford's 2023 lecture notes, Theorem 3.6(b): not consulted.
  - "Friedlander–Iwaniec, *Opera de Cribro*, Lemma 6.3 / Cor. 6.10". From memory and unverified, "Lemma 6.3 … Cor. 6.10" may be the numbering of the fundamental lemma in **Iwaniec–Kowalski**, *Analytic Number Theory*, Ch. 6, rather than in *Opera de Cribro*. Please check the reference before it circulates.

  Small differences from the textbook statements are immaterial for g = 1/d: P(z) = Π_{p<z} rather than Π_{p≤y}, and a threshold of the form s ≥ 9κ + 1.
- **(PNT) for L and M.** Standard.
- **[F].** Checked as above.
- **Ford–Maynard §6.3.** Confirmed: it is a heuristic section that multiplies w_n by 1_{P⁻(n)≥z} with z = x^{1/(log log x)³} and uses the fundamental lemma for the Type I data. The note's description is fair.
- **Lean reference** (`Parity/TwoScale.lean`). Not available to a referee. The note should say which statements are formalised, presumably only Lemma 1, and that the theorem itself is not.

# 4. Findings, ranked

## Fatal

None found.

## Gaps

**G1. The "entirely" reading of Ford's question can be closed, and the note does not do it.** (Confidence: medium-high. It depends on the details of Ford's proof of Theorem 2.)
- Ford's §2 deduces Theorems 1 and 2 from (2.3)–(2.6) with signs σ_j. Taking σ_j = −1 for all j gives T_k(x) → 1 − θ_k/k < 1 for each k ≥ 2, together with R(ν) and (1.6).
- Let b be such a Theorem 2 sequence for a given ν, and a the note's sequence. Then c = (a + b)/2 satisfies:
  - 0 ≤ c ≤ 2;
  - R(ν) and (1.6), by linearity;
  - S₁/x → ½ (b satisfies (1.3) for k = 1, and a has S₁ ≪ √x);
  - for every k ≥ 2, T_k → (1 + ξ_k)/2 ≠ 1.
- So c fails (1.3) for every k ≥ 1, which answers Ford's question in its strongest reading for each fixed ν.
- This needs Theorem 2's proof to permit σ_j constant. Ford's Theorem 2 statement alone says only "fails for all k ≥ 2", which does not exclude that T_k oscillates around 1. Even then, averaging still gives failure for every k, as long as b fails (1.3) at each k ≥ 2. An average fails exactly when b fails, so the conclusion holds without the σ_j detail.
- Recommendation: add this as a corollary. It costs one paragraph and turns "answers the k = 1 case" into "answers the question". The author should re-derive the averaging step before adopting it.

**G2. Remark 3's novelty statement is about a non-essential feature.** (Confidence: high.)
- The second scale y₂ is not needed. For n ∈ I_j put a_n = 1 + λ(n)·(1_{R₁}(n) − β_j·1[n ∉ R₁]), with β_j = V₁/(6/π² − V₁).
- Each step of the proof goes through:
  - (i) β_j ≤ 1 once V₁ ≤ 3/π².
  - (ii) Unchanged.
  - (iii) λ·1[∉R₁] = λ − λ1_{R₁}. The extra term is λ(d)ΔL(T), bounded by PNT, since T ≥ x^ε/2.
  - (iv) The block sum is (1+β)ΔQ(·, y₁) − β·Δ#{squarefree}. The second count is (6/π²)t + O(√t), so the main term is t[(1+β)V₁ − β·6/π²] = 0. The errors are as before.
- So the "two-scale compensation" is one instance of the general device "Selberg's example on x^{o(1)}-rough numbers plus any Type-I-equidistributed λ-twisted compensator off R₁".
- Consequences:
  - Remark 3 should claim, if anything, the compensation idea, not the two scales.
  - Remark 1's "the parity defect hides in (y₂, y₁], a range of size x^{o(1)}" is an artifact of the construction. In the one-scale version the compensating bias, of size β ≍ (log log x)²/log x per integer, is spread over almost all integers (those with a prime factor ≤ y₁).
- Neither consequence affects the theorem.

**G3. Remark 1 does not mention that the sequence fails Ford's own strengthened condition.** (Confidence: medium-high; this is a heuristic size computation, not a full proof.)
- Ford (p. 3) proposes Hooley's condition Σ_{d≤x^α} |Σ_{n≤x, d|n} μ(n)a_n| ≪_B x(log x)^{−B}. He notes that his Theorem 1 sequences satisfy it for α < 1 − ν, and that the case α + ν > 1 is open.
- The note's sequence fails it for every fixed α > 0. Take d = p prime in (y₂, y₁]. Every multiple n = pm lies outside R₁, and n ∈ R₂ ⇔ m ∈ R₂ (m coprime to p). So the inner sum is ≈ −αV₂x/p + O(small), and αV₂ ≍ V₁ ≍ (log log x)²/log x.
- Summed over p ∈ (y₂, y₁] alone, this gives ≍ x(log log x)³/log x, already far above x(log x)^{−B}. Composite d in R₂∖R₁ up to x^α add more, about x(log log x)²(log x)^{−2/3}.
- The one-scale version fails it too, through small primes d ≤ y₁.
- So the note's example moves the parity bias from P(x) into the progressions 0 mod d for moduli with a small prime factor.
- The "refined question" of Remark 1 (cancellation on x^δ-rough integers) is a different strengthening. It should be placed next to Hooley's condition, which Ford already raised, and the note should say that its sequence fails Hooley's condition while Ford's Theorem 1 sequences satisfy it.
- This matters for honesty about the strength of the example. It is not an error in the theorem.

**G4. (Minor.) The FL citation should be verified** (see §3). A referee cannot confirm that the cited "Lemma 6.3 / Cor. 6.10" lives in *Opera de Cribro*.

## Expository

- **E1.** (iii): "≤ 2·max" should be "≤ (2 + 4α_j)·max ≤ 6·max".
- **E2.** (iii): "Σ_j X_j ≤ x" should be "< 2x".
- **E3.** The choice of j₀ should also list ℓ_{j₀} > 1 (so that y₁ < X_j), and should say that s₁ in Lemma 2 is distinct from s_1 in (iv). The notation s₁/s_i clashes.
- **E4.** Remark 2: the page reference should be [F, p. 2]. Ford there states that the conditions of Bombieri and of Friedlander–Iwaniec are trivially satisfied for A = x and g = 1/d, which removes most of the hedge.
- **E5.** Remark 1: the identification of the interval (y₂, y₁] with x replacing X_j should be marked ≈. Also see G2.
- **E6.** Add a line saying the construction is purely asymptotic: j₀ ≈ 10⁹ (from my evaluation of L^{1/3}/(log L)² above).
- **E7.** The Lean pointer refers to a file a reader cannot see. State what is formalised (it appears to be Lemma 1 only) and that the main theorem is not.
- **E8.** §3's closing sentence: "(in the normalisation A(x) = x, g(d) = 1/d)" is not a restriction. Ford's question is existential, and Ford himself works in that normalisation for Theorems 1–2. It can be dropped or rephrased.

# 5. Is the answer already known, or trivial?

- **Not found in what I read.**
  - Ford 2005 leaves k = 1 open.
  - Friedlander–Iwaniec 1998 discuss only Selberg's 1 + λ against their bilinear condition (B), and do not consider (1.6).
  - Ford–Maynard 2024 do not cite Ford's question. Their only parity examples are Selberg's and modified Liouville functions under Type I/II hypotheses, and their framework does not include a P(x) condition.
  - A web search found no later answer.
  - This is not a literature check in the sense of the repository's rule 12. Bombieri's memoir, Opera de Cribro ch. 16 and Tao's 2016 blog notes on the asymptotic sieve were not read.
- **Not trivial in the obvious ways.**
  - Selberg's 1 + λ fails (1.6), since P(x) ∼ (6/π²)x.
  - Compensating with −μ(n) restores the primes: a_n = 1 + λ − μ equals 1 on squarefree n.
  - Localising to rough numbers, where almost everything is squarefree, and compensating off them is the real idea.
- **Elementary once seen.** Given G2, I expect a specialist to regard the k = 1 answer as a short observation (FL + PNT) rather than a deep result. That is consistent with the note's modest framing, provided Remark 3 is adjusted.

# 6. What I checked and what I did not

**Checked:**
- every identity and inequality in §§2–5, by re-derivation;
- the parameter constraints and their non-emptiness;
- the small/large block split, including the partial last block (t_j = x) and the case where d is large relative to the block;
- the match with Ford's text for R(ν), (1.3), (1.5), (1.6), the question and Theorem 2;
- the description of Ford–Maynard §6.3;
- the one-scale variant (G2), on paper;
- the averaging argument (G1), on paper;
- the failure of Hooley's condition (G3), at the level of main terms.

**Not checked:**
- the exact statement and numbering of FL in *Opera de Cribro* or in Ford's lecture notes;
- Bombieri's original hypotheses;
- the Lean file;
- whether Ford's proof of Theorem 2 allows σ_j ≡ −1 (it is not needed for G1, see above);
- any literature beyond the three papers named at the top.

No computation beyond one evaluation of L^{1/3}/(log L)² was run.
