# A16 — Lee–Yang, Chowla in progressions, Bombieri's ambiguity

Literature round, 2026-12-08. Format follows `prompts/06-literature-round.md`.

Method:
- arXiv PDFs were fetched with curl and converted with pdftotext.
- Line numbers refer to the pdftotext output of the arXiv version named.
- arXiv searches used the export API. Web searches were run in standard and extended mode.
- Nobody outside this session has read this report.

Status marks:
- **read**: I opened the text and saw the statement myself.
- **read (cited)**: I saw the statement quoted or cited inside a source I opened, not in the primary source.
- **abstract only**: I read only the arXiv abstract.
- **memory, unverified**: I did not check it against a source in this round. It may not be cited.
- **our analysis**: an argument made here, with no source found. It is not a theorem.

---

## Headline (read this first)

1. **A new claim bears directly on our binary-Chowla hypotheses.** An AI-produced preprint claims the *ordinary* (unweighted) two-point Chowla conjecture. It covers fixed residue classes and fixed affine forms, with a (log X)^c saving.
   - Source: OpenAI, "Ordinary two-point correlations of multiplicative functions", 24 Sep 2026, 87 pp. It sits in the `openai/math` GitHub repository at `preprints/Ordinary-two-point-correlations-of-multiplicative-functions-September-24-2026/final.pdf`.
   - Status: **read** (abstract and §1, Theorems 1.1, 1.2 and Corollary 1.3). This is a fresh, unrefereed preprint carrying an AI-authorship statement. By AGENTS rule 11 it is **not "known"**.
   - Audit A6 called this preprint "inaccessible". It is publicly accessible.
   - Details are in Q1.
2. **Q2: still not in print.** None of the sources opened deduces root-number or Selmer-parity equidistribution in a t² − 1 family from Tao's theorem. (Those are the families with M_E = t² − 1; Tao's theorem is the log-averaged one, or the new ordinary claim.)
3. **Q3: no study found** of the zeros of Σ_{n≤x} z^{Ω(n)} or of Σ_p z^{Ω(p+h)}.
   - The closest method is Boyer–Goh / Boyer–Parry, who locate zeros by Sokal's theorem from competing asymptotic regimes.
   - Our analysis predicts the zero attractor of Σ_{n≤x} z^{Ω(n)}: the circle |z| = 2, plus accumulation at z = 0 and z = −1. Here z = −1 is where 1/Γ vanishes, i.e. where Liouville sits. This is a prediction to scout, not a result.
4. **Q4: δ is a fair model only for the scalar output.** Bombieri's asymptotic sieve under R(ν) for all ν < 1 (Elliott–Halberstam level) determines Σ a_n f(n) iff f weights even-Ω and odd-Ω equally (Ford's paraphrase, read). Hence 1 + δλ(n) is a fair model **only for the scalar output Σ a_p**, not for the whole ambiguity set.
   - The twin analogue 1 − λ(n)λ(n+2) satisfying the twin sieve axioms is *itself conditional*. It needs binary Chowla in progressions, uniformly in moduli up to x^{1−ε}. That is not claimed even by the new preprint.
5. **Q5: none found.** No theorem was found that proves a zero-free region in a fugacity variable for a number-theoretic partition function via Lee–Yang, Kotecký–Preiss or Asano methods.
   - The nearest things are:
     - Knauf's number-theoretic spin chain, where Lee–Yang is a stated *hope*, and polymer (cluster) expansions are used for a Farey chain.
     - A 2026 use of Lee–Yang *polynomials* (Alon–Cohen–Vinzant) for ζ at zeros of real-rooted trigonometric polynomials.

---

## Q1. Tao's theorem, progressions, rates, and the unaveraged case

### Tao, arXiv:1509.05422 (Forum Math. Pi 4 (2016) e8). **read**

**Theorem 1.2 (l. 120–135):**
- Let a₁, a₂ be natural numbers and b₁, b₂ integers with a₁b₂ − a₂b₁ ≠ 0.
- Let 1 ≤ ω(x) ≤ x go to infinity as x → ∞.
- Then Σ_{x/ω(x) < n ≤ x} λ(a₁n + b₁)λ(a₂n + b₂)/n = o(log ω(x)).

The arXiv text says "as n → ∞", a typo for x → ∞.

**Special cases and remarks:**
- For a₁ = a₂ = 1, b₁ = 0, b₂ = h ≠ 0 this is the statement for every fixed shift h.
- **ω is any function tending to ∞.** ω(x) = x gives Σ_{n≤x} λ(n)λ(n+1)/n = o(log x) (1.4).
- Tao (l. 147–152): the k = 2 case of Chowla is "equivalent to the limiting case of Theorem 1.2 in which ω is fixed rather than going to infinity".
- Tao also says: "we do not know how to modify our argument to remove this averaging".
- Theorem 1.3 is the log-averaged two-point Elliott version, for 1-bounded non-pretentious g₁ and any g₂.
- Tao (l. 207–210) says the method "unfortunately do[es] not appear to have any bearing as yet on twin prime-type sums".

**Progressions.**
- *Our analysis:* restricting n ≡ r (mod q) is a special case of Theorem 1.2. Put n = qm + r. Then λ(qm + r)λ(qm + r + h) has a₁ = a₂ = q, b₁ = r, b₂ = r + h, and determinant qh ≠ 0.
  - Tao allows integer b_i, so negative residues are fine.
  - The weight 1/m against 1/n only changes constants and an o(log ω) error.
- So the log-averaged two-point Chowla in every fixed progression is a direct corollary of the published theorem. I did not find this stated as a separate corollary in Tao's paper.

### Tao–Teräväinen. **read**

- **arXiv:1708.02610:**
  - Gives the structure of log-averaged correlation sequences.
  - Proves log-averaged Chowla for all odd k.
- **arXiv:1809.02518:**
  - Corollary 1.13 (l. 425–435) gives the binary unweighted Elliott conjecture "at almost all scales": |E_{n≤X} g₁(n+h₁)g₂(n+h₂)| ≤ ε for X outside a set of logarithmic Banach density zero, when one g_j is non-pretentious.
  - **Remark 1.9 (l. 386–390):** Corollaries 1.8 and 1.13 extend to dilated correlations E_{n≤X} g₁(q₁n + h₁)⋯g_k(q_kn + h_k) by "the same trick related to Dirichlet character expansions as in [32, Appendix A]". This is the progression or affine form.
  - The status line at l. 140 says: "No further cases of the unweighted Chowla conjecture are currently known" (beyond k = 1). That was true as of 2019.

### Rates. Helfgott–Radziwiłł and Pilatte

**Helfgott–Radziwiłł, arXiv:2103.06853.** **read** (abstract; Corollaries 1.5 and 1.6, l. 435–460)
- Σ_{x/w ≤ n ≤ x} λ(n)λ(n+1)/n = O(log w / √(log log w)) for e < w ≤ x.
- They also give an almost-all-scales unweighted version with the same rate.
- They report that Tao's argument, made explicit, gives O(1/min(log log log w, log log log log x)^c) relative.

**Pilatte, arXiv:2310.19357v3 (25 Aug 2026).** **read** (abstract; Thm 1.1, l. 225–235)
- Σ_{n≤x} λ(n)λ(n+1)/n ≪ (log x)^{1−c} for an absolute c > 0, "best possible with current methods".
- The text states it **for shift 1 only**. Extension to general h or to progressions is not stated in what I read.
- Remark 2.8 is said to give an improved almost-all-scales unweighted bound; I did not read Remark 2.8 itself.
- Published in J. Amer. Math. Soc. (2026, doi:10.1090/jams/1084). **read (cited)** in Wang–Yi, arXiv:2610.16394, ref. [8].

**Hughes, arXiv:2609.28526 (Sep 2026).** **abstract only**
- An effective version of Tao's entropy-decrement proof, uniform in the forms and the window.
- The threshold is ω ≥ exp₄(C h ε⁻²), where exp₄ means four iterated exponentials.
- It allows translations |b| = ω^{o(1)}.

### Is the unaveraged binary Chowla open?

**The OpenAI preprint (24 Sep 2026).** **read** (abstract, §1 to l. 335; README of the repository)

*Theorem 1.1:*
- There is an absolute c > 0 such that, for fixed a₁, a₂ ≥ 1 and b₁, b₂ ≥ 0 with a₁b₂ − a₂b₁ ≠ 0,
  |Σ_{1≤n≤X} λ(a₁n + b₁)λ(a₂n + b₂)| ≤ C_{a₁,a₂,b₁,b₂} · X/(log X)^c for all real X ≥ 3.
- In the paper's words: "The implied constants need not be effective, and no uniformity for coefficients growing with X is asserted."
- Also: "The proof first obtains the same saving for λ(n)λ(n+h) in each fixed residue class modulo each fixed positive integer, including nonunit and zero classes."

*Theorem 1.2 and Corollary 1.3:*
- Binary corrected Elliott for ordinary averages, for 1-bounded multiplicative functions, when one factor is uniformly non-pretentious: inf_{|t|≤N} D(f, χn^{it}; N) → ∞ for every fixed χ.
- It covers fixed progressions (Prop. 18.4) and affine forms.

*Method:* the high-trace / non-backtracking-operator route of Helfgott–Radziwiłł and Pilatte, pushed to ordinary averages. This is from the table of contents and is not checked.

*Provenance:*
- The README says the manuscripts were "produced by an unnamed internal OpenAI model", are "best understood as a form of raw research data", and "Some of the unformalized results could have issues".
- `lean/docs/007.md` describes a Lean formalisation in prose (OrdinaryElliott.lean, OrdinaryTwoPointCorrelations.lean).
- I did **not** inspect the Lean files, their `sorry`/axiom status, or their statements.
- I did **not** find this family in `lean/formalization.yaml` by grep for "two-point" or the directory name.

*Already cited downstream as settled:*
- Wang–Yi, arXiv:2610.16394 (**read**, l. 56–57): "Recently, the two-point Chowla's conjecture is resolved by OpenAI [7]". They build an unweighted Ω(n), Ω(n+1) independence theorem on it, with error (log log log N)^{5/2}/√(log log N).
- Lü–Wang–Wu (audit A6) rest on it.

**Status for this repository:**
- Binary Chowla (unweighted, fixed shift, fixed progression) is **claimed proved in an unrefereed AI-produced preprint**.
- In the sense of rule 1 and rule 11 it is still **open**.
- It may not be called known or proved here until a refereed version, or a Lean proof whose statement we have checked, exists.
- *Our analysis:* even if correct, the preprint asserts no uniformity in the modulus. So it does **not** give the level-x^{1−ε} Type-I equivalence `hyp_chowla_typeI θ` (`Parity/Barrier.lean`). That would need Σ_{d≤x^θ} |Σ_{n≡0 (d)} λ(n)λ(n+2)|-type control; see Q4.

**Consequence for our files** (flag only; I edited nothing). The docstring of `hyp_chowla_typeI` (`Barrier.lean` l. 110–113) says binary Chowla is "not known in any form with a saving at a fixed shift". That is already inaccurate for the **logarithmic** form: Pilatte has (log x)^{1−c} at shift 1; Helfgott–Radziwiłł has a √(log log) saving. It is also contested for the ordinary form by the OpenAI claim. A suggested replacement:

> "uniform-in-modulus version open; fixed-modulus ordinary version claimed in an unrefereed AI preprint; logarithmic version with saving proved (Pilatte)"

---

## Q2. Root numbers and Selmer parity in t² − 1 families from Tao's theorem

**Search.**
- arXiv API: `abs:"root number" AND abs:Chowla` (3 hits), `abs:"root number" AND abs:logarithmic` (1 irrelevant hit), `abs:"root number" AND abs:Tao` (0), `abs:"elliptic surface" AND abs:Chowla` (1), `abs:Selmer AND abs:Chowla` (1 irrelevant).
- Web search, standard and extended: "root number … logarithmic … Tao two-point Chowla …".
- Sources opened:
  - Desjardins, arXiv:1610.07440 and arXiv:1810.12787 (v2, Apr 2021). **read**
  - Bettin–David–Delaunay, arXiv:1612.03095. **read**
  - Diao, arXiv:2608.10702 (Aug 2026). Abstract read, then grepped for Tao/Chowla.

**Findings.**
- **Desjardins 1810.12787**, Conj. 4.4 and Thm 4.5 (l. 1092–1104): integer-parameter families; "In our 1-variable case however Conjecture 4.4 is known to hold in the following case: … if f is linear." Tao's 2016 theorem is not mentioned. The text was revised in 2021.
- **Bettin–David–Delaunay** (l. 438–440): "Chowla's conjecture is known for polynomials of degree 1 only". Their results assume Chowla and the square-free sieve (Hel09 B1, B2). No log-averaged variant.
- **Diao 2608.10702**: works with isotrivial families and cites Browning–Sofos–Teräväinen (polynomial Chowla for almost all polynomials). No use of Tao's theorem found by grep.
- **Conclusion:** not found in print. A14's verdict "plausible but not in print" stands, with a widened search.

**Our analysis: what would follow, and from what.**
- Helfgott's equivalence (math/0408141, Props 7.15–7.16; read in A14) applies when M_E(t,1) = t² − 1 = (t−1)(t+1). Then W(E(t)) = g·h·λ(t−1)λ(t+1).
  - g is locally constant; h_p = 1 unless p² | B_E.
  - λ(t−1)λ(t+1) is the two-point correlation at shift 2.
- (a) With the log-weight 1/t, zero average in every progression follows from Tao's Thm 1.2 via the progression reduction above. This needs:
  - the square-free sieve for B_E (A1(B_E); known when the factors of B_E have degree ≤ 3 per Bettin–David–Delaunay l. 440, **read (cited)**);
  - Helfgott's Cesàro argument to be redone with logarithmic weights. This is routine-looking and not written anywhere I found.
- (b) The Cesàro (strong zero average over Z) version would follow from the OpenAI Theorem 1.1 in fixed progressions, if that is correct.
- **Selmer parity:** by Dokchitser–Dokchitser p-parity (read in A14), (−1)^{rk_p Sel} = W. So the same statements hold for p^∞-Selmer parity.
- This does **not** touch F18: it is a statement about λ alone (the barrier's own hypothesis), not about primes.
- Over Q (x/y with two variables) one needs the homogeneous two-variable version λ(x² − y²) = λ(x−y)λ(x+y). For products of linear forms this is a Green–Tao(–Ziegler) case, already known (A14). So the "over Q" average for this family is already unconditional (A14, Helfgott §2.2).

---

## Q3. Zeros in the fugacity variable z

**Search.**
- arXiv API: "partition polynomials" zeros; "Lee-Yang" with prime, number theory, multiplicative or Riemann; "primon gas"; "Riemann gas" zeros; "Sathe-Selberg"; "Selberg-Delange" zeros; "zeros" "prime factors" polynomial.
- Web: "zeros of polynomial Σ z^{Ω(n)}"; "Lee-Yang zeros primon gas"; "Sathe-Selberg … zeros …".
- **No paper studying the complex zeros of Σ_{n≤x} z^{Ω(n)}, z^{ω(n)}, or Σ_{p≤x} z^{Ω(p+h)} was found.**

**Sources found.**
- "Primon gas" hits: Hartnoll–Yang 2502.02661, De Clerck–Hartnoll–Yang 2507.08788, Alkan 2612.01091, Dueñas–Svaiter 1401.8190. **abstract only (titles/abstracts)**; none is about fugacity zeros of truncated sums.
- **Charamaras–Richter, arXiv:2412.17583 (v3).** **read**, Thm A, l. 213–225:
  - E^{log}_{n≤N} a(Ω(n))b(Ω(n+1)) = E_{n≤N} a(Ω(n)) · E_{n≤N} b(Ω(n)) + O((log log log N)²/√(log log N)) for bounded a, b.
  - *Our analysis:* with a(k) = z^k, b(k) = w^k and |z|, |w| ≤ 1, this is the joint fugacity correlation, log-averaged, but only as an **absolute** o(1) statement.
  - The main term is ≍ (log N)^{Re z + Re w − 2}, which is below the error except at z = w = 1. So it gives no relative asymptotic for the joint law anywhere in the left half-plane, consistent with A2.
- **Koukoulopoulos–Soundararajan, arXiv:1909.13105.** **read**, abstract and §1:
  - The Landau–Selberg–Delange formula Σ_{n≤x} f(n) = c(f,v)/Γ(v) · x(log x)^{v−1} + O(x(log x)^{v−2}) when f(p) ≈ v. **read (cited)**: Selberg.
  - "f can get very small on average only if v = 0, −1, −2, …". This is the 1/Γ zero set, and for f = z^{Ω} it is v = z.
  - The range |z| < 2 for z^{Ω} (prime 2) is **memory, unverified** (Tenenbaum II.6).

**Boyer–Goh, arXiv:0711.1373.** **read**, l. 470–495, 576–700
- They study F_n(x) = Σ_k p_k(n)x^k, where p_k(n) is the number of partitions of n into k parts.
- Their tool is **Sokal's theorem** (their Thm 1). It says z₀ is a limit of zeros unless, near z₀, lim inf and lim sup of a_n log|g_n| are bounded by one harmonic function (or −∞).
- So zeros accumulate exactly where the normalised log-modulus fails to be harmonic. That happens on the curves where two asymptotic regimes ("dominant singularities") have equal modulus.
- For partitions, the regimes come from the circle method at different roots of unity. The curves are level sets of dilogarithm expressions (Li₂-curves C_{kℓ}), plus the unit circle at scale n.
- They note: "From the Yang-Lee theory of phase transitions … the limit of ln[F_n(x)]/n gives the complex free energy and its zeros indicate the presence of phase transitions."
- Proofs were announced, not published.

**Boyer–Parry, arXiv:2111.12226.** **read** (abstract, §1)
- They complete the framework for "partition polynomials" whose generating functions are Euler products, using a polynomial Meinardus theorem (Parry).
- The zero attractor comes from a Stokes phenomenon in the choice of heaviest singularity.

**Our analysis (prediction only; scout before use, rule 13).** For S_x(z) = Σ_{n≤x} z^{Ω(n)}, a polynomial of degree ⌊log₂ x⌋:
- For |z| < 2 the Selberg–Delange regime gives log|S_x| = log x + (Re z − 1) log log x + O(1), away from the zeros of c(z)/Γ(z).
- For |z| > 2 the sum is dominated by n = 2^k m with k near log₂ x. It is of size x^{log|z|/log 2} up to lower factors (memory, unverified; Nicolas-type estimates for π_k(x) at k ≫ log log x).
- At normalisation 1/log x the limit is max(1, log|z|/log 2). This is not harmonic exactly on **|z| = 2**, so by Sokal's theorem the zeros should accumulate on the whole circle |z| = 2.
- Inside the disc, the limit is harmonic. Zeros can accumulate only at zeros of the main-term coefficient: z = 0 and **z = −1**, where 1/Γ = 0. (c(z) has no zeros for |z| < 2 if G(z) = ∏(1 − z/p)⁻¹(1 − 1/p)^z, by memory.)
- The z = −1 cluster is the prime number theorem for λ in this language: Σλ(n) = o(x).
- Predicted picture: the circle of radius 2, a cluster at the origin and a cluster at −1. The rate at which zeros approach −1 measures the error term in Σλ(n). It is an RH-type quantity, not a parity-breaking one.
- The same heuristic for Σ_p z^{Ω(p+h)} would put a cluster at z = −1 iff Σ_p λ(p+h) = o(π(x)). That is open, a "prime Chowla" statement, and is the target of the Lü–Wang–Wu claim (A6).
- This is untested. It needs a script in `research/experiments/` with an error budget before it is quoted.

---

## Q4. Bombieri's asymptotic sieve: what is ambiguous at level 1

**Sources.**
- **Ford, "On Bombieri's asymptotic sieve", arXiv:math/0401215 (TAMS 357 (2005)).** **read**, §1:
  - Ford defines R(ν): Σ_{d≤x^ν} |r_d(x)| ≪ A(x)/log^B x for all B. Twin case: R(ν) for ν < 1/2 is Bombieri–Vinogradov; "it is conjectured that R(ν) holds for all ν < 1" (EH).
  - Selberg's example a_n = 1 + λ(n) with A(x) = x, g(d) = 1/d satisfies R(ν) for all ν < 1, and S₁(x) = O(√x).
  - Ford's paraphrase of Bombieri: "knowledge of R(ν) for all ν < 1 (and no other information about the sequence) implies an asymptotic formula for Σ_{n≤x} a_n f(n) if and only if f gives 'equal weight' to numbers with an even number of prime factors and an odd number of prime factors."
  - Λ_k (k ≥ 2) and convolutions Λ_{i₁} ∗ ⋯ ∗ Λ_{i_j} with Σi ≥ 2 "form a kind of basis for all such f". (1.3): S_k(x) ~ kHA(x)(log x)^{k−1}.
  - **Theorem 1:** for any *fixed* ν < 1 there are sequences satisfying R(ν) for which (1.3) fails for *every* k ≥ 1, even with a_n ∈ {0, 1, 2}.
  - **Theorem 2:** with also Σ a_n μ(n) ≪ x(log x)^{−B} (no global parity bias), still failing for every k ≥ 2.
- **Friedlander–Iwaniec, "Asymptotic sieve for primes", arXiv:math/9811186 (Annals 148 (1998)).** **read**, §1:
  - With (R) to D(x) = x^{1−ε} alone "one cannot capture the primes … which is the case treated by Bombieri [B]".
  - Selberg's a_n = ½(1 + λ(n)) satisfies (R) with D = x^{1−ε} but fails the bilinear hypothesis (B).
  - (R) together with (B) gives Σ a_p log p ~ HA(x).
- **Ford–Maynard, "On the theory of prime-producing sieves", arXiv:2407.14368 (the Ford–Maynard id asked for).** **read**, abstract; l. 95–135, 1185–1195:
  - The Type I/II framework with optimal constants C^±(γ, θ, ν).
  - "Selberg [28] showed that whenever ν = 0 [no Type II], there are examples … which satisfy (I) for arbitrary γ < 1 but with Σ_p a_p = 0 … (specifically, take a_n = 1 + λ(n) and b_n = 1)".
- **Tao, blog "Open question: the parity problem in sieve theory" (2007).** **read via a fetch tool's summary**, not verbatim in full:
  - With 1 ± λ weights, "any upper bound … obtained via sieve theory has to essentially be at least as large as 2|A|".
  - Lower bounds are trivial for sets of one parity.
- **Not accessible:**
  - Bombieri, "The asymptotic sieve" (Mem. Accad. Naz. XL 1/2 (1976) 243–269; reference read in Ford–Maynard l. 11857).
  - Bombieri, *Le grand crible* (Astérisque 18).
  - Friedlander–Iwaniec, *Opera de Cribro* ch. 16 and "Bombieri's sieve".
  - Not online; not reconstructed here.

**Precise answer.**
- **Ambiguity set.** Under R(ν) for all ν < 1 with g(d) = 1/d (level 1 in Ford's sense), the undetermined part of the functional f ↦ Σ a_n f(n) is the "parity-odd" part:
  - f is determined iff it gives equal weight to even and odd Ω (Bombieri, via Ford, read).
  - So the ambiguity set of *sequences* is not one-dimensional. Any perturbation a_n → a_n + λ(n)b_n with b "sieve-regular" (its own congruence sums cancel against λ) and a + λb ≥ 0 is invisible. Ford's constructions are of this kind. *(Our analysis, consistent with Ford §1.)*
- **What 1 + δλ(n) models.** Under level-1 data, the **scalar** Σ a_p/(HA(x)) is pinned only to an interval. With a_n ≥ 0 the extremes 0 and 2 are attained by 1 ± λ(n).
  - The extremes are read in Ford (the 0 side) and in Tao's blog (the factor 2).
  - That the full range is *exactly* [0, 2] under level-1 data is **memory, unverified** (Opera de Cribro).
  - So a_n = 1 + δλ(n), δ ∈ [−1, 1], is a fair **one-parameter model of the possible values of the prime count**. It is not a model of the full ambiguity of the sequence.
  - The project's "c = 1 − δ ∈ [−1, 1]" (ERRATA B7) matches this.
  - Tao's 254A Remark 51 is the "nothing else" statement, which A1 marked informal and restricted to functions of boundedly many prime factors; it was not reopened here.
- **At fixed ν < 1** (the realistic case, including EH-minus-ε applied as R(ν) at one fixed ν), Ford's Theorem 1 shows the ambiguity is larger: even S_k for k ≥ 2 is not determined. A one-parameter model is then *not* fair.
  - Ford's own phrasing is "R(ν) for all ν < 1" for Bombieri's theorem against "R(ν) for some fixed ν < 1" for his counterexamples.
  - The roadmap's "under EH" must say which of the two it means.
- **Twins, 1 + δλ(n)λ(n+2).** At twin primes λ(n)λ(n+2) = +1, so 1 − λ(n)λ(n+2) kills them and 1 + λ(n)λ(n+2) doubles them.
  - This is the gap-2 obstruction weight in `Barrier.lean` (Polymath8b, as cited there; not reopened here).
  - *Our analysis:* unlike Selberg's 1 + λ(n), this weight's congruence sums over d | n(n+2) are only known to agree with those of 1 to level x^θ if Σ_{n≡r (d)} λ(n)λ(n+2) = o(x/d) holds *uniformly* on average over d ≤ x^θ.
  - That is binary Chowla in progressions with uniformity in the modulus. It is open; the OpenAI claim explicitly asserts no uniformity in the coefficients.
  - So for twins even the *existence* of the parity-ambiguous sequence at level 1 is conditional. This matches `hyp_chowla_typeI` being a hypothesis in `parity_barrier_twins`, and the one-variable δ model for twins is a model conditional on that hypothesis.
- **Debouzy, arXiv:1907.06393** ("Twins almost prime under a Elliott–Halberstam's conjecture"). Found, **title only**; not read.

---

## Q5. Physics methods (Lee–Yang, cluster expansion, Asano) in multiplicative number theory

**Search.**
- arXiv API: "Lee-Yang" with prime, number theory, multiplicative or Riemann; "cluster expansion" with primes or multiplicative function; "number-theoretic spin chain".
- Web: "Lee-Yang … zero-free region … multiplicative function … Liouville Möbius"; "cluster expansion OR polymer model sieve … Kotecký–Preiss".

**Findings.**
- **No theorem found** that proves a zero-free region in a fugacity variable for a number-theoretic partition function (Σ z^{Ω(n)}-type, primon gas with chemical potential, or sieve weights) by Lee–Yang, Kotecký–Preiss, Dobrushin or Asano methods. The web searches returned only statistical-physics and algorithmic papers.
- **Contucci–Kleban–Knauf, arXiv:math-ph/9811020.** **read**, abstract and §2:
  - Knauf's number-theoretic spin chain (CMP 153 (1993), cited) has low-temperature partition function a quotient of zeta functions.
  - "The main motivation of its study lies … in the hope that its ferromagnetic character together with a version of the Lee-Yang theorem could shed a light on the location of the zeroes of the Riemann zeta function". The model "lacks the strict symmetries usually encountered in ferromagnets".
  - The paper uses a **polymer model technique** (Guerra–Knauf, J. Math. Phys. 39 (1998), cited) to estimate interactions in the Farey chain. That is a cluster expansion applied to a number-theoretic Gibbs measure, but in the temperature variable, for Farey/SL₂ structure, not for Ω-fugacity.
- **Gonçalves–Kerr–Klurman–Vedana, arXiv:2610.26705 (Oct 2026).** **abstract only**:
  - They use "Lee-Yang representations of Alon–Cohen–Vinzant" and Kurasov–Sarnak crystalline measures.
  - They prove that at most 2/3 of the zeros of a real-rooted trigonometric polynomial coincide with zeta zeros on the critical line.
  - A genuine Lee–Yang input to a theorem in analytic number theory, but the variable is the spectral parameter, not a fugacity.
- **Konstantopoulos–Patie–Sarkar, arXiv:2211.16680.** **abstract only**: rephrases the Lee–Yang property and RH via the van Dantzig problem. No new zero-free region.
- **Newman–Wu, arXiv:1708.08820.** **title only**. "Lee-Yang property and Gaussian *multiplicative* chaos" is a false friend: multiplicative chaos, not multiplicative functions.
- **Primon gas.** The fugacity dictionary is in ROADMAP §2.27 (Julia 1990, Spector 1990); **memory, unverified** here.
  - *Our analysis:* the analytic region in fugacity of Σ z^{Ω(n)} n^{−s} = ∏_p (1 − z p^{−s})⁻¹ is "zero-free" only in the trivial Euler-product sense. Its singularity at z = p^s comes from one prime (z = 2 at s = 1).
  - This is what fixes |z| < 2 in Selberg–Delange. No cluster expansion is needed or known to improve it.
- **Memory, unverified:**
  - de Bruijn–Newman: Newman 1976; Rodgers–Tao, Λ ≥ 0, arXiv:1801.05914. This is the canonical Lee–Yang to RH bridge, in the heat-flow variable, not fugacity.
  - Bost–Connes phase transition.

---

## Translations (standard names)

| our name | standard name / normalisation | source |
|---|---|---|
| fugacity z in Σ z^{Ω(n)} | Selberg–Delange / Sathe–Selberg parameter v = z (f(p) ≈ v) | Koukoulopoulos–Soundararajan §1 (read) |
| zero attractor | limit of zero sets in Hausdorff metric; Sokal's criterion | Boyer–Goh §3 (read) |
| "level 1" sieve information | R(ν) for all ν < 1 (Ford); (R) with D = x^{1−ε} (FI) | Ford, FI (read) |
| parity ambiguity δ / c | Selberg's example 1 ± λ; Bombieri's even/odd criterion | Ford §1 (read) |
| gap-2 obstruction | 1 − λ(n)λ(n+2) (Polymath8b, per `Barrier.lean`) | not reopened |

## What a referee would ask that we have not looked at

1. Read Bombieri 1976 and *Opera de Cribro* ch. 16 directly. Is [0, 2] the exact range of Σa_p/HA under R(ν ∀ν<1)? Does "equal weight" mean exactly the functional complement of λ?
2. Write out the logarithmic version of Helfgott's Prop 7.15 (weights 1/t) before Q2(a) is stated anywhere.
3. Get an independent reading of the OpenAI preprint (or its Lean statement) before any document leans on unweighted binary Chowla. Check whether its Prop 18.4 gives any uniformity in q.
4. Scout the Q3 prediction numerically: zeros of Σ_{n≤x} z^{Ω(n)} for x up to 10⁷; a circle of radius 2, clusters at 0 and −1. Set the error budget first, and do Nicolas's large-k estimate by two routes.
5. Mangerel / Kubilius-model bivariate laws, and Charamaras–Richter Conj. 1.4: are they the standard name for our joint law G_x(z, w)?

## Novelty claims touched

No novelty claim is made in this report.

The z-plane zero-attractor picture of Q3 was not found in any source opened. That is a search by a model, so it is not a novelty check (rule 12). Sources checked:
- Boyer–Goh
- Boyer–Parry
- Koukoulopoulos–Soundararajan
- Charamaras–Richter
- the arXiv API and web queries listed above
