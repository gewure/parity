adversarial reading by a fresh Claude agent of research/explore/pintz-maynard/note.md as of 2026-12-11

*Reader: a fresh Claude agent with no session context, prompt `prompts/02-adversarial-reading.md`. Read only the
note, its two scripts, and the sources listed below. This is a reading by an AI instance, not by a human
specialist.*

Sources consulted (downloaded and converted with `pdftotext`, then read in the relevant passages):
- J. Pintz, arXiv:1004.1065v1: §1 (Theorems 1, 1′, 1″, 2, 2′, 3, 4), §2 ((2.1), (2.2), Theorems 5–8, the list
  H₂…H₈), §3 (proof of Theorems 3 and 5, Lemmas 1–4, (3.14)–(3.23)).
- J. Maynard, arXiv:1311.4600: (1.3) (definition of level of distribution), Propositions 4.1, 4.2, 4.3, proof of
  Theorem 1.3/1.4, §8 ((8.1), (8.15)–(8.17)).
- Web and citation search, listed under item 5.

Scratch checks were written to `/tmp/claude-1000/s/969581083879/scratchpad/` (`indep.py`, `mayP.py`, `onedim.py`); they
are not part of the repository and are described below so they can be regenerated.

---

## 1. Statements against each other

- Abstract/title, Proposition and Theorem A agree. They are about the same object: primes p and the Liouville value
  λ(p + d), with d from a fixed finite set. The note does not slide from primes to some other object.
- The Proposition drops Pintz's hypothesis r ≠ 0. That is harmless: in every application 0 ∈ H, so r ≠ 0 is forced by
  r ∉ H. The deduction also works for r = 0 and 0 ∉ H (then d = −h_i ≠ 0).
- **Drift in the level convention (expository).** The Proposition says "0 < θ ≤ ½ an admissible level
  (Bombieri–Vinogradov: any θ < ½)". Pintz's ϑ (moduli q ≤ N^{ϑ−ε}) makes ϑ = ½ admissible. Maynard's θ (1.3)
  (moduli q ≤ x^θ) is known only for θ < ½. The note mixes the two. The condition M_k > 1/θ is open, so no
  conclusion changes, but "θ ≤ ½" should read "θ < ½" in Maynard's convention.
- Background bullet on Pintz's conditional results: it lists k = 2, 3, 4 (ϑ > 0.729, 0.616, 0.554). It **omits Pintz's
  own k = 5 case**: Theorem 5 states C₁(0.515) = 5, and Theorem 7 gives C₃(0.515) = 12. So Pintz already has
  "some 0 < |d| ≤ 12" under level ϑ > 0.515 for both the primes and λ. The note's Theorem A is exactly the removal of
  that conditional assumption. This is the most informative way to state what is new, and the note should say it.
  See also item 5.

## 2. The pointwise inequality and the deduction of A, A′, A″ (task item 1)

Re-derived:
- f(n) = Σ_i 1_P(n + h_i) − (1 + λ(n + r))/2.
  - No prime in n + H: f = −(1+λ)/2 ∈ {0, −1}.
  - Exactly one prime and λ(n + r) = +1: f = 0.
  - Exactly one prime and λ(n + r) = −1: f = 1, but this is case (ii).
  - At least two primes: case (i).
  - Hence ¬(i) ∧ ¬(ii) ⇒ f(n) ≤ 0, and Σ w f > 0 with w ≥ 0 gives some n ∈ [N, 2N) in case (i) or (ii). **Correct.**
- Admissibility of H = {0, 2, 6, 8, 12}:
  - mod 2: {0}.
  - mod 3: {0, 2}.
  - mod 5: {0, 2, 1, 3, 2}, which misses 4.
  - Primes p > 5 cannot be covered by 5 elements.
  - **Correct.** This is Maynard's tuple (his proof of Theorem 1.4).
- Theorem A:
  - Positive differences H − H = {2, 4, 6, 8, 10, 12}.
  - With r = 4, r − h_i = {4, 2, −2, −4, −8}; r ∉ H.
  - In case (i), p′ = p + d is prime, so λ(p + d) = −1. In case (ii), λ(p + (r − h_i)) = λ(n + r) = −1.
  - The primes p ≥ N are unbounded as N → ∞, so infinitely many distinct primes occur. Pigeonhole over the finite set
    {±2, ±4, 6, 8, −8, 10, 12} gives one d. **Correct.**
- Theorem A′:
  - If case (i) occurs for infinitely many n, then two primes lie in an interval of length 12, so
    lim inf (p_{n+1} − p_n) ≤ 12.
  - Otherwise case (ii) occurs infinitely often, and d ∈ {4, 2, −2, −4, −8}.
  - **Correct.** In absolute value this is the same set {2, 4, 8} as Pintz's Theorem 1′, now with 12 in place of 16.
- Theorem A″:
  - r = 14: r − h_i = {14, 12, 8, 6, 2}, all positive.
  - r = 13: r − h_i = {13, 11, 7, 5, 1}.
  - Case (i) gives positive even d ≤ 12.
  - **Correct.**
- `tuple_search.py 5 14` was run and reproduces (12, H, 4), (14, H, 14), (13, H, 13) and the A′ set with max|r − h| = 8.
  Minor code points (expository):
  - The first line inside `admissible` is redundant.
  - Only primes ≤ 13 are tested, which is valid only for k ≤ 13.
  - `r == 0 and 0 in H` is subsumed by `r in H`.
  - None of these affects k = 5.
- One possible addition: Pintz's Remark after Theorem 1′ (λ = +1 version) also carries over to A′ by replacing
  (1 + λ)/2 with (1 − λ)/2. It does not carry over to A, because case (i) produces λ = −1.

## 3. Applicability of Maynard's Proposition 4.1 and the λ term (task item 2)

**Proposition 4.1 at θ < ½.**
- Maynard's hypothesis is "primes have level of distribution θ" in the sense of (1.3). He notes that
  Bombieri–Vinogradov gives every θ < ½, and he himself uses θ = ½ − ε for Theorem 1.1.
- His S₁ and S₂ formulas are quoted correctly, including R = N^{θ/2−δ}, the W-trick, and the support of λ_d on
  (∏ d_i, W) = 1.
- Prop 4.1 is stated for a fixed **smooth** F supported on R_k. The polynomial ansatz truncated to the simplex is not
  smooth. Maynard bridges this in the proof of Prop 4.2 by approximating a Riemann-integrable F₀ with a smooth F₁.
  - The note's step 4 ("choosing F near-optimal") must go through the same approximation.
  - The λ-term bound must hold for that smooth F₁. It does, since it only uses |λ_d| ≪ sup|F|·(log R)^k.
  - This is a gap of exposition, not of substance.

**The λ term.** Re-derived:
- *Pairwise coprimality.* If p | d_i and p | e_j with i ≠ j, then p | h_i − h_j, so p ≤ 12 < D₀ and p | W. That
  contradicts (d_i, W) = 1. So the inner sum is empty unless W and the [d_i, e_i] are pairwise coprime, and CRT gives a
  single class modulo q = W ∏[d_i, e_i].
- *Size of the moduli.* ∏[d_i, e_i] ≤ ∏ d_i · ∏ e_i < R² = N^{θ−2δ}, and W = (log log N)^{1+o(1)}. So q < N^{θ−δ},
  which is inside the BV range N^{1/2}(log N)^{−B} for θ < ½. **Correct.**
- *gcd(n + r, q).*
  - For p | [d_i, e_i]: p | n + h_i, so n + r ≡ r − h_i (mod p). Since p > D₀ > |r − h_i| and r ≠ h_i,
    p ∤ n + r. So gcd(n + r, q) = gcd(ν₀ + r, W) =: g, which depends only on ν₀.
  - The note's sentence ("the primes dividing r − h_i are smaller than the primes dividing W … or divide W") means
    this, but is garbled. It should say: every prime factor of r − h_i is ≤ |r − h_i| ≤ D₀, so it divides W and
    hence divides no [d_i, e_i].
  - **g > 1 does occur.** For the note's own H and r = 4:
    - mod 3, (ν₀ + h_i, 3) = 1 forces ν₀ ≡ 2, so n + 4 ≡ 0 (mod 3);
    - mod 5, ν₀ ≡ 1 is forced, so n + 4 ≡ 0 (mod 5);
    - hence 15 | n + r for every n in the sum.
  - The bracketed "[To check]" therefore covers a case that occurs, not an edge case. It is resolved as the note
    suggests: write m = n + r = g m′. Then gcd(c/g, q/g) = 1, because a prime ℓ dividing both would give ℓg | gcd(c, q).
    By complete multiplicativity, λ(m) = λ(g) λ(m′), with m′ in a primitive class modulo q/g and m′ ≤ (2N + r)/g.
    Since g is fixed, the map q ↦ q/g is injective. **The gap closes.**
  - Pintz avoids the issue differently: his (2.2) takes the max over **all** a, not only (a, q) = 1.
- *Combinatorics and Cauchy–Schwarz.*
  - For squarefree q′ = ∏[d_i, e_i], the number of (d, e) is ≤ τ_{3k}(q′): each prime picks an index i and one of
    "d only / e only / both".
  - |Σ wλ(n + r)| ≤ λ_max² Σ_{q′ < R²} μ²(q′) τ_{3k}(q′) E(Wq′/g), with E(q) the BV discrepancy for λ, which here has
    main term 0.
  - The trivial bound E(q) ≪ N/q, Cauchy–Schwarz, and Σ τ_{3k}²(q)/q ≪ (log N)^C give ≪ (log N)^{2k+C} · N(log N)^{−A/2}.
  - S₁ ≍ N(φ(W)/W)^k (log R)^k / W, with W = (log log N)^{1+o(1)}. So the λ term is o(S₁). **Correct.**
  - Small inaccuracy: the note sums over "all q < N^{θ−δ}" rather than over q′ with modulus Wq′/g. As an upper bound
    this is harmless.
  - The note's "λ has mean 0 in every residue class" is not what is used. What is used is the BV statement below, and
    for primitive classes its "main term" (1/φ(q)) Σ_{(m,q)=1} λ(m) is absorbed into the estimate.
- *The theorem needed.* For every A > 0 there is B with
  Σ_{q ≤ x^{1/2}(log x)^{−B}} max_{y≤x} max_{(a,q)=1} |Σ_{n≤y, n≡a (q)} λ(n)| ≪_A x (log x)^{−A}.
  (Max over y is not even needed here; a fixed interval suffices.)
  - Reference as read: Pintz, Lemma 3 (relation (2.2) at ϑ = ½, with max over all a). Pintz states that its proof
    "runs completely analogously to Theorem 4 of Vaughan [Vau]", which is the μ version: R. C. Vaughan, *Mean value
    theorems in prime number theory*, J. London Math. Soc. (2) 10 (1975) 153–162.
  - The λ case also follows from the μ case through λ(n) = Σ_{d²|n} μ(n/d²), splitting d at a small power of x.
  - I did not read Vaughan's paper. The citation is therefore "known theorem (Vaughan for μ; Pintz Lemma 3 for λ, proof
    by analogy)". The note should cite it that way instead of "standard (via Vaughan's identity)".
  - Pintz's Lemma 4 is exactly the GPY-weight analogue of the note's step 3, proved the same way ((3.14)–(3.16)). This
    supports the claim that step 3 is routine.

## 4. Normalisation and the condition M_k > 1/θ (task item 3)

- Σ w f = S₂ − ½S₁ − ½Σ wλ(n + r). The sign is right, since (1 + λ)/2 is subtracted.
- With Maynard's formulas, S₂/S₁ = (log R/log N) Σ_m J^{(m)}/I = (θ/2 − δ) Σ_m J^{(m)}/I. So S₂ − ½S₁ > 0 iff
  (θ/2) Σ J/I > ½ in the limit, i.e. M_k > 1/θ.
- Comparison with Maynard Prop 4.2: there S = S₂ − ρS₁ > 0 for ρ < θM_k/2, giving ⌊ρ + 1⌋ primes; m + 1 primes needs
  M_k > 2m/θ. The present problem is ρ = ½, i.e. "m = ½", giving M_k > 1/θ. **The factor is right.**
- Comparison with Pintz (3.21): his S_P > ((1 + ε)/2) A is the same threshold ½.
- Independent check with Pintz's own weights: (3.22) at k = 6, ϑ = ½ reproduces his (3.23), and the maximal ratio
  2.0598 > 2 confirms the normalisation.
- At θ = ½ − ε, M₅ ≥ 2.0027 needs θ > 1/2.0027 = 0.49932. This is admissible. **Correct.**
- Maynard defines M_k as sup Σ_m J^{(m)}/I. For symmetric F this is kJ/I, which is what the script computes.

## 5. The certified M_k bounds (task item 4)

**What the script does.** `maynard_Mk.py`:
- builds the basis (1 − P₁)^b P₂^c with b + 2c ≤ deg, which is Maynard's §8 ansatz (he uses b + 2c ≤ 11 for k = 105);
- integrates monomials exactly with the Dirichlet formula ∫_{R_k} ∏ t_i^{a_i} = ∏ a_i!/(k + Σa_i)!, which is correct;
- computes J by integrating t_k from 0 to 1 − Σ_{i<k} t_i and squaring over R_{k−1}. This is Maynard's J_k^{(m)} with
  the support of F built in.

**Independent checks.**
- (a) **Reproduction of Maynard's published value.** I wrote a separate exact computation that integrates iteratively
  variable by variable with sympy (no Dirichlet formula) and takes J with respect to t₁ instead of t₅. Applied to
  Maynard's (8.16) polynomial P = (1−P₁)P₂ + (7/10)(1−P₁)² + (1/14)P₂ − (3/14)(1−P₁) at k = 5, it gives
  **exactly 1417255/708216 ≈ 2.001162**, Maynard's (8.17).
- (b) The same independent code with the deg-3 basis gives the generalised eigenvalue 2.002747193962. This agrees with
  the script's 2.00274719396 to all printed digits. Maynard's P lies in the deg-3 span, so 2.0027 ≥ 2.0012 is
  consistent.
- (c) All script runs were reproduced: k=5 deg 3: 2.00274719; k=5 deg 5: 2.00402717 (60 s); k=4 deg 5: 1.84394788;
  k=3 deg 6: 1.64603920; k=2 deg 6: 1.38593326. The k = 2 value agrees with the deg-4 independent run (1.385931) to the
  expected convergence.

**Validity of the certification.**
- For any rational vector a, kaᵀBa/aᵀAa with exact rational A and B is the exact value kJ(F)/I(F) for the corresponding
  F. That F is a polynomial truncated to R_k, which is Riemann-integrable and has I, J ≠ 0, so it lies in Maynard's S_k.
- So each printed number is a valid lower bound for M_k, up to the last-digit rounding of `sp.N(…, 12)`. Do not quote
  the 12th digit.
- The float eigen-solve only chooses a. Its conditioning does not affect validity.
- **The certification is valid.**
- Expository: M₅ > 2 is already published (Maynard Prop 4.3(1), 1417255/708216). Theorem A needs only M₅ > 2, so the
  repository's own bounds are not load-bearing. The note should say "M₅ ≥ 1417255/708216 > 2 [M, (8.17)], reproduced
  exactly by an independent script" and give its own 2.0027/2.0040 as a cross-check.

## 6. Did Pintz need k = 6 for the same reason? (task item 5, first half)

Yes, and the improvement genuinely comes from multidimensional weights.
- Pintz's weights (3.2) are a two-term combination ΛR(n; H, 0) + u(k+1)/log R · ΛR(n; H, 1), i.e. a one-variable
  F(P₁).
- The optimum over **all** one-variable F is 4k(k − 1)/j²_{k−2}, where j_{k−2} is the first zero of the Bessel
  function J_{k−2}. I recomputed this by a degree-12 one-variable Rayleigh–Ritz (`onedim.py`) and it agrees with the
  Bessel formula to 10 digits.

| k | one-variable optimum | Pintz's (3.22), max over u | threshold ϑ for Pintz's (3.22) | Pintz's stated ϑ |
|---|---|---|---|---|
| 2 | 1.38332 | 1.38310 | 0.7230 | 0.729 |
| 3 | 1.63466 | 1.63246 | 0.6126 | 0.616 |
| 4 | 1.81993 | 1.81292 | 0.5516 | 0.554 |
| 5 | 1.96529 | 1.95076 | 0.5126 | 0.515 |
| 6 | 2.08395 | 2.05982 | 0.4855 | (k = 6 at ϑ = ½) |

- k = 5 at ϑ = ½ needs a ratio above 2. **No one-variable (GPY-type) F achieves this** (sup 1.9653 < 2), while
  Maynard's multidimensional F does (≥ 2.0012). So with GPY weights k = 6 was forced, and the drop 16 → 12 is a genuine
  consequence of Maynard's weights.

**Finding (expository, but it affects a claim).** The "Conditional versions" bullet compares the note's thresholds
with Pintz's printed ones, e.g. "k = 2 needs θ > 0.7216 … Pintz needed 0.729". Pintz's printed values are
conservative: his own inequality (3.22) already gives 0.7230, 0.6126, 0.5516 and 0.5126. At k = 2 the true gain from
Maynard's weights is only 0.7230 → 0.7215, and over the best one-variable weights only 0.7229 → 0.7215. The comparison
as written overstates the improvement. It should compare with the optimum of (3.22), or with the one-variable optimum.
The note's thresholds 1/M_k (0.72154, 0.60752, 0.54231) are themselves correct; they are sufficient conditions, since
the M_k are lower bounds.

## 7. Literature and novelty (task item 5, second half)

What I searched:
- OpenAlex `cites:` list of the journal version (DOI 10.1016/j.indag.2015.09.008, W2165557725): 12 citing works, by
  title. These are:
  - Murty–Vatwani, *Twin primes and the parity problem*, JNT 2017 (conditional, EH plus a Möbius-twisted EH
    analogue);
  - Pintz, *Arbitrarily long APs in twin primes II*, 2012 (conditional);
  - the Hardy–Littlewood–Chowla papers of 2022 (on average; Siegel zero);
  - a Goldbach/EH chapter, 2021;
  - "Result on the Möbius function over shifted primes", arXiv:2206.12956;
  - several 2026 preprints and Zenodo items, including arXiv:2610.20242, *On the Hardy–Littlewood–Chowla conjecture*.
  None of these, by title and snippet, applies Maynard weights to Pintz's λ problem. I did not read the full texts.
- Web searches combining "Liouville", "shifted primes", "Pintz", "Maynard", "|d| ≤ 16", "λ(p+2)", "MathOverflow".
  These returned no statement of λ(p + d) = −1 i.o. with |d| ≤ 12 (or any |d| < 16) via Maynard's sieve.
- Maynard's paper (read) does not mention Liouville or Pintz's λ theorem.
- Not checked (no access or not found):
  - Polymath 8b text;
  - Banks–Freiberg–Maynard;
  - Granville–Kane–Koukoulopoulos–Lemke Oliver;
  - Pintz's post-2013 papers (e.g. "A note on bounded gaps between primes", arXiv:1306.1497; his surveys on Polignac
    numbers);
  - Teräväinen's thesis *Approximations to Landau's problems on prime numbers* (Turku), which returned HTTP 403. It is
    the most likely place for such a remark and **should be checked by hand**.
- The search snippet for arXiv:2610.20242 (2026, unrefereed) says it claims a density-½ result for the signs of μ(p + 2).
  If correct, this supersedes Theorem A for d = 2 in a stronger form. The note's "LWW26 and others" bullet seems to
  refer to this kind of preprint, but it does not cite it by arXiv number. It should.

Assessment:
- I found no prior statement.
- The result is the obvious combination of Pintz 2010 §3 with Maynard 2013 Props 4.1–4.3. Pintz's own Theorem 7 already
  gives 12 under ϑ > 0.515, and Maynard's paper lowered the analogous EH bound for prime gaps from 16 to 12 in exactly
  the same way. An expert would very likely call it routine, and it may well have been remarked in a talk, survey or
  thesis that I could not search.
- **Novelty: unverified; plausible as an unrecorded remark; not a claim the note can make without the hand check
  above.**

## 8. Other remarks (what is not said)

- "Possible further gains: Polymath's ε-enlarged M_{4,ε} at θ = ½" (low confidence, not verified). If Polymath 8b had
  M_{4,ε} > 2 at a level as low as ½ for primes, it would presumably have lowered its EH bound for H₁ below 12, which it
  did not, as far as I recall. That recollection is unverified. Before investing in this, check Polymath 8b's table of
  M_{k,ε} and the constraint on ε (the ε-trick also needs more than BV-level information in some versions).
- "Pintz's 16 has stood since 2010 in the refereed literature": the refereed version is 2015 (Indag. Math. 26). The
  arXiv version is 2010.
- The note is honest about its status at the top ("read by nobody yet"). After this reading it is "read by one AI
  instance", not by a specialist.

## What I checked and what I did not

**Checked:**
- the pointwise inequality;
- all deductions A, A′, A″, including admissibility and the d-sets;
- the hypotheses of Maynard's Prop 4.1 against the use;
- the λ-term estimate in full, including moduli sizes, CRT, gcd > 1 classes, the τ_{3k} count, Cauchy–Schwarz, and the
  comparison with S₁;
- the normalisation against both Maynard's Prop 4.2 and Pintz's (3.21)–(3.23);
- the scripts' integrals, by an independent exact method and by exact reproduction of Maynard's (8.17);
- the certification logic;
- the one-variable optimum versus Pintz's k = 6;
- Pintz's conditional thresholds.

**Not checked:**
- Vaughan's 1975 Theorem 4 itself (cited through Pintz's Lemma 3, which only sketches the λ case by analogy);
- Maynard's proof of Prop 4.1 internally (taken as a published theorem);
- the full texts of the citing works;
- Polymath 8b, Banks–Freiberg–Maynard, GKKL, Teräväinen's thesis and Pintz's later papers.

## Ranked summary

**Fatal:** none found.

**Gaps** (statements are true, but the proof is incomplete as written):
1. §3 step 3, the classes with gcd > 1. These occur, not just possibly: for H = {0, 2, 6, 8, 12}, r = 4, every n in the
   sum has 15 | n + r. The fix is the one the note suggests (complete multiplicativity, g = gcd(ν₀ + r, W) fixed,
   primitive class mod q/g). Write it out, and correct the garbled sentence about the primes dividing r − h_i.
2. The BV theorem for λ is not cited. Cite Pintz Lemma 3 / Vaughan 1975 Thm 4 (μ), with the reduction from μ to λ, and
   state the precise form used (primitive classes, q ≤ x^{1/2}(log x)^{−B}).
3. Smooth versus truncated-polynomial F: step 4 must pass through Maynard's approximation argument from the proof of
   Prop 4.2, and the λ bound must be stated for the smooth approximant.

**Expository:**
1. State that Pintz's Theorems 5/7 already give |d| ≤ 12 under ϑ > 0.515 (k = 5). Theorem A is the unconditional
   version of this.
2. The conditional comparison "Pintz needed 0.729/0.616/0.554" overstates the gain. Pintz's own (3.22) gives
   0.7230/0.6126/0.5516/0.5126; compare with those or with the one-variable optimum 4k(k−1)/j²_{k−2}.
3. Cite Maynard's exact M₅ ≥ 1417255/708216 (reproduced exactly here) as the load-bearing bound. The repository's
   2.0027/2.0040 are cross-checks.
4. θ ≤ ½ versus θ < ½ (Pintz's versus Maynard's convention); 2010 (arXiv) versus 2015 (refereed).
5. Name the unrefereed 2026 preprints by arXiv number (e.g. 2610.20242).
6. Minor redundancies in `tuple_search.py`.

**Verdict on correctness:** Theorems A, A′ and A″ and the Proposition at θ < ½ appear **correct**, with the three gaps
above closable by routine writing. The numerics are right and independently reproduced, including Maynard's published
value to the last digit.

**Verdict on novelty:** no prior statement found in the sources searched. But the result is a direct combination of
Pintz §3 with Maynard Props 4.1–4.3, anticipated conditionally by Pintz's own Theorem 7 (12 under ϑ > 0.515). It is
plausibly known to experts as a remark. Novelty must not be claimed until Teräväinen's thesis, Polymath 8b, Pintz's
post-2013 papers and the 2026 preprints have been checked by hand.
