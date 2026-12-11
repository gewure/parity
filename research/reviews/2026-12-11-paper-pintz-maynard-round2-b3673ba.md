second adversarial reading by a fresh Claude agent of research/paper-pintz-maynard/main.tex, 2026-12-11

Revision read: `main.tex` as on disk on 2026-12-11 (273 lines), with `main.pdf` alongside. Per its brief, the reader
read only three things in the repository: `prompts/02-adversarial-reading.md`, the paper, and the round-1 report
`research/reviews/2026-12-11-paper-pintz-maynard-adversarial-de38314.md`.

Sources downloaded and read in the relevant parts:
- J. Pintz, "Patterns of primes in arithmetic progressions", arXiv:1509.01564**v2** (7 Sep 2015), TeX source and PDF.
  Read: Lemma 1 = (2.13), Lemma 2 = (3.1), and the proof (3.2)–(3.12).
- Polymath, arXiv:1407.4897 (TeX and PDF of the current arXiv version). Read: (16)–(18), Lemma 3.4, Theorems 3.5,
  3.6 and 3.8, Proposition 4.2 with (47)–(49) and its proof, Remark 4.3, the start of §4.5, §5.1 (72)–(85), and
  Corollary 6.4.

Maynard arXiv:1311.4600 was **not** re-read this round. Statements about its §5, Prop 4.1 and Lemmas 6.2/6.3 come from
the round-1 report and from the way Pintz and Polymath quote them.

This reading is by an AI instance. It is not a reading by a human specialist.

---

## 1. Theorem B, the roughness paragraph (lines 209–226)

### 1.1 What Pintz proves, and for which F

- **Lemma 1 (2.13).** S₁⁻ ≪_{k,H} (c₁ log N / log R)·S₁. It follows from Lemma 2 by summing over
  D₀ < p < N^{c₁}, since Σ log p/p = c₁ log N + O(1), and over i. That step is correct, and the paper's
  "O_F(c/(θ/2−δ))" is a faithful restatement.
- **Lemma 2 (3.1).** S*_{1,p} ≪_{F,H,k} (log p/(p log R))·S₁ for D₀ < p < N^{c₁}.
  - It is stated and proved for i = 1. Pintz says it is "clear" that this suffices, which is true for symmetric F.
  - It is stated for Maynard's F = F_k. Pintz's Remark says the dependence on F "is actually a dependence on k".
  - The paper's display therefore states an *extension* of Pintz's lemma, to all i and to the paper's F, not the
    lemma itself. The following sentence says so ("so it applies to the non-symmetric F"). That is honest, but it
    means the step is proved only if the paper's re-reading of Pintz's proof is right. That re-reading is checked
    next.

### 1.2 Re-derivation of (3.3)

Pintz's (3.3) is the one-dimensional identity

  T_p = Σ_{d,e} λ_d λ_e / ([d,e,p]/p) = Σ_{p∤u} μ²(u)/φ(u)·(y_u − y_{up})².

(The source misprints the condition p ∤ u as "p + r".)

Re-derived:
- Put h(q) = q for q ≠ p and h(p) = 1. Then [d,e,p]/p = h([d,e]), and φ_h = μ∗h vanishes at p.
- Diagonalising gives T_p = Σ_u φ_h(u)·(Σ_{u|d} λ_d/h(d))².
- With A(u) = Σ_{u|d} λ_d/d = μ(u)y_u/φ(u) (Maynard's inversion), one gets for p ∤ u:
  Σ_{u|d} λ_d/h(d) = A(u) + (p−1)A(up) = μ(u)(y_u − y_{up})/φ(u).

**Correct.**

The same computation with Maynard's k-variable λ, and h at position i only, gives exactly
A_h(a) = μ(a)·(y_a − y_{a·p@i})/φ(a), where a·p@i means p inserted at coordinate i. This is the k-dimensional kernel
of (3.10).

### 1.3 (3.10) is not an identity. The corrections, and what they cost

The brief asked whether (3.10) needs an O_F(1/p) correction. It needs two kinds of correction, and the source states
neither.

**(a) The O_F(1/p) correction.**
- In S_{1,p}, a pair (d, e) with p | [d_i, e_i] for some i ≠ 1 contributes nothing: p > D₀ cannot divide both
  n + h₁ and n + h_i.
- In (3.7)–(3.9), however, Pintz replaces the n-count by N/(pW·∏[·]) for *every* (d, e). His standing remark
  ("W, [d₁,e₁], …, [d_k,e_k] coprime") does not exclude p.
- Equivalently, the u-sum in (3.10) contains terms with p | u_i (i ≥ 2). In those terms y_{u₁p,…} = 0, so the term is
  y_u²/φ(u), which is not a small difference.
- Done correctly (restrict λ to p ∤ d_i for i ≠ 1, by inclusion–exclusion), each A_h(a) picks up corrections of size
  O(y_max/(p·φ(a))). So T_{p,1} equals the diagonal sum plus O_F(1/p) times the scale of S₁.

Cost: an extra O_F(S₁/p²) in S_{1,p}. Summed over p > D₀ this is O_F(S₁/(D₀ log D₀)) = o(S₁), because D₀ → ∞ with N.
F is fixed before N, so this is **harmless**. The constant is bounded independently of η, since ‖F‖²_∞·vol(supp F)/I(F)
= O_G(1) for F = Gφ.

**(b) The off-diagonal corrections.**
- "Using additionally the argument of Section 5 of [May]" hides the off-diagonal terms (the s_{ij} terms), which carry
  a relative error of O(1/D₀) in Maynard's Lemma 5.1.
- If they were bounded naively by y_max²/D₀ per prime, the sum over p would give Σ_{p<N^c} 1/(p·D₀)
  ≍ log log N / log log log N → ∞. That bound would **fail** with the paper's W = ∏_{p ≤ log log log N} p.
- The argument survives only because, by 1.2, the off-diagonal terms also factor as products of A_h(a)A_h(b), and
  each A_h carries the difference y_a − y_{a·p@i}. Their size is therefore
  O_F((diff_max² + y_max²/p)/D₀), with diff_max = max|y_a − y_{a·p@i}|. Summed over p, this gives
  O_F(c²/D₀ + 1/D₀²) = o(1).

This is true, but it is the one place where an unwary repair goes wrong. The paper should say it.

### 1.4 (3.11) as printed is wrong. The paper's Lipschitz reading is what makes it true

- (3.11) writes (y_u − y_{up})² = F(…)² − F(…)², which is a misprint for (F(t) − F(t + s e₁))² with s = log p/log R.
  It then claims ≪_F s.
- For a function that is merely piecewise smooth and **discontinuous across the slanted face** Σt = 1 (a polynomial
  restricted to ℛ_k with a non-vanishing boundary trace, as Maynard-type F_k may be), the pointwise bound is
  **false** for t within s of the face.
- In that case only an averaged bound holds: the bad strip has measure ≍ s. That averaged bound gives the single
  power s, which may be what Pintz meant.
- For the paper's F, smooth on [0,∞)^k with compact support in ℛ_k, the extension by 0 is globally Lipschitz in each
  coordinate. So |y_u − y_{u·p@i}| ≤ s‖∂_iF‖_∞ holds pointwise, and the kernel is in fact ≪ s², which is better than
  Pintz's s.

**Verdict on the claim "his proof uses of F only that it is fixed, supported in ℛ_k, and Lipschitz".** The claim is
correct in substance for the paper's F, but for a better reason than the source gives. Two qualifications:

- Pintz's (3.12) also uses Maynard's Prop 4.1 lower bound S₁ ≍ (N/W)(φ(W)/W)^k (log R)^k·I_k(F). That needs
  I_k(F) ≠ 0 and Maynard's other hypotheses: smoothness, and J^{(m)}(F) ≠ 0 for every m. For F = Gφ these hold,
  provided the smoothed G keeps every J^{(i)}(G) ≠ 0 (take G₀ symmetric).
- Pintz's own (3.10)–(3.11) are not correct as printed.

So the paper should not say that Pintz "shows" the displayed estimate for its F. It should say: "Pintz's argument,
with (3.10) corrected by the O(1/p) and off-diagonal terms and (3.11) read as (F(t) − F(t + s e_i))² ≤ s²‖∂_iF‖²_∞,
gives …", and give the ten lines of 1.2–1.3, for example in an appendix.

### 1.5 Position i = j and the dependence on η

At i = j, F = G(t_{−j})φ(t_j), with φ of height ≍ 1 on [0, η]. Then:
- the kernel ratio per prime is ≍ min(s²/η², 1);
- the loss S_1^-/S₁ at position j is ≪_G Σ_{p<N^c} (1/p)·min(s_p²/η², 1) ≍ (c/(θ/2−δ))²/η² for c ≲ η, using the
  squared Lipschitz bound;
- with Pintz's single-power form it is ≍ c/(η(θ/2−δ)).

Either way the admissible c is proportional to η. This matches the paper's "‖∂_jF‖_∞ ≍ η^{-1}" and its order of
choices.

**Classification: gap (G1′), minor.** High confidence that the estimate is true for the paper's F. High confidence
that the cited source does not literally prove it, and that the paper's one-sentence account of that source is
inaccurate as to what the source does.

## 2. The Polymath alternative (lines 228–231)

Checked against arXiv:1407.4897:
- (18) is ν = (Σ_j c_j ∏_i λ_{F_{j,i}}(n+h_i))². §5.1 constructs it as (85) from f₄ in (82), with the support
  condition (84): Σ_i S(f_{i,j}) < ϑ/2.
- The pointwise bound ν(n) ≤ J'·Σ_l c_l²·∏_i λ_{f_{i,l}}(n+h_i)² is Cauchy–Schwarz over l ≤ J'. Correct.
- Prop 4.2 (49) applies to each product, with a_i = 2 and m_i = 0, for arbitrary fixed smooth compactly supported
  F_j. **No symmetry and no support-size condition** are needed. The implied constant depends on the F_j and is
  uniform in ε, as used in §4.5.
- The resulting loss is O_{f}(ε)·B^{-k}x/W against the main term (α + o(1))B^{-k}x/W, with α = Ĩ(f₄) > 0.
- Remark 4.3 is not needed for Theorem B. It only converts the result into a count of n. Citing it is harmless.

This is a valid route, and it is cleaner than the Pintz route: the roughness input is then a genuine citation, not an
extension. It is **not** a proof as written, and adopting it would require restating several things:

1. **S₁ and S₂^{(i)} asymptotics.** Polymath's Theorems 3.6(i) and 3.5(i) replace Maynard's Prop 4.1 and Lemma 6.3,
   in Polymath's normalisation (log base x, B = φ(W)log x/W, functionals Ĩ and J̃_i of f₄). The criterion
   Σ_{i≠j} J_i/I > 1/θ is Theorem 3.8's 2m/ϑ with m = ½. Theorem 3.5 is per-coordinate, so non-symmetric f is fine.
2. **The λ-term for ν.** Polymath has nothing on λ. The argument is the same as Step 3: expand the divisor sums;
   the coefficients are bounded by ∏ sup|f|; the moduli are < x^{θ}; then BV for λ. It must still be written, or
   explicitly declared "as in Step 3", including the position-j residue.
3. **Lemma 2's converse inside Polymath's class.** The near-optimal F = Gφ has to be turned into f₄ of tensor form.
   §5.1's regularisations (rescale, shift, mollify, Stone–Weierstrass, (72)–(83)) are L²-continuity arguments that
   preserve each J_i separately, so they preserve Σ_{i≠j}J_i/I. Correct, but unsaid.
4. **(48) is itself sketched in the source.** "The proof of (48) is a minor modification … we omit the details."
   (49) for ε ≤ 1/(10k) rests on (48). So this route also leans on an elided step in its source, although on a
   refereed one that describes the modification.
5. **Notation clashes** with the paper: J (number of terms) against J^{(i)}; c_l against the constant c; f_{i,l}
   against f(n).

Classification: **gap (G5), minor.** The route is sound, but "Alternatively, the whole argument can be run with …"
does not by itself prove Theorem B. Either route needs about one more paragraph.

## 3. Order of choices θ, δ, G, η, F, c, N

The constraint is (θ/2 − δ)(1−η)·ratio(G₀^{smooth}) > ½. With Maynard's M₅ ≥ 2.0011621, the total multiplicative loss
must stay below 0.058 %, and the largest possible margin is 0.25·M₅ − ½ ≈ 2.9·10⁻⁴. With 2.004027 the figures are
0.20 % and 1.0·10⁻³. (Arithmetic re-done in this reading.)

The admissible sequence is:
1. θ < ½.
2. δ.
3. G₀ near-optimal on ℛ₄, then smoothed.
4. η.
5. G = G₀(·/(1−η)) and F = Gφ.
6. margin := (θ/2 − δ)Σ_{i≠j}J^{(i)}(F)/I(F) − ½ > 0.
7. c with (k−1)·C_F·c/(θ/2−δ) < margin. Here C_F ≍ 1/η (single-power) or c ≍ η·√margin (squared Lipschitz).
8. N, which sends D₀ → ∞ and kills the O(1/D₀) and O(1/p²) corrections of 1.3.

Neither margin nor F depends on c, so there is no circularity. One exposition point: the paper lists "θ, δ, G and η".
Strictly, G₀ is chosen before η and G is its (1−η)-rescaling. The paper should say so.

The admissible c depends on η linearly, and through margin (itself ≤ 3·10⁻⁴) on everything else. c is tiny but
positive and fixed. **Correct.**

## 4. Round-1 gaps G2–G4 and the expository items

- **G2 (slicing converse).** Now **fixed**.
  - G is supported in (1−η)ℛ_{k−1}, so Gφ is supported in ℛ_k.
  - Rescaling costs exactly 1−η.
  - J^{(i)}(Gφ) = ‖φ‖₂² J^{(i)}(G) for i ≠ j, and I(Gφ) = ‖φ‖₂² I(G). Re-derived.
  - Remaining defect (expository): the statement of Lemma 2 leaves **η unquantified** ("for every ε > 0 some smooth F
    supported in ℛ_k ∩ {t_j ≤ η}"). The statement is true for every ε, η > 0: use φ supported on [0, η′] with
    η′ ≤ min(η, ε/M_{k−1}). It should say "for every ε, η > 0".
  - Also unsaid: J^{(m)}(F) ≠ 0 for all m, which is Maynard's proviso (minor).
- **G3 (BV for λ).** **Acknowledged, not supplied.** The paper now says it is standard and that Pintz only states
  the proof is Vaughan's. Acceptable as a disclosure. Strictly it remains a cited-but-unproved input, and
  `STATUS`/labels should reflect that.
  - On Theorem B's λ-term (round-1 E6, still present): after factoring out λ([d_j,e_j]) = λ(D), the remaining m runs
    over a class that **is coprime** to the remaining modulus W∏_{i≠j}[d_i,e_i]. This holds because ν₀ + h_j is
    coprime to W and h_j − h_i has only primes < w.
  - So ordinary coprime-residue BV at scale N/D suffices, provided its uniformity in D is used. The moduli are
    ≤ N^{θ−δ}/D ≤ (N/D)^{θ}, and Σ_D τ(D)^{O(1)}·(N/D)(log N)^{−A} ≪ N(log N)^{C−A}.
  - The parenthesis "in the form with all residues" is then unnecessary. The sentence still mixes the two routes.
    "A progression of length N/[d_j,e_j]" should read "an interval of length N/[d_j,e_j]".
- **G4 (M_k definition).** **Fixed.** The reference is now [May15, Prop 4.2], plus the L² supremum.
  - The L² supremum equals Maynard's Riemann-integrable one by density. I and J^{(i)} are L²-continuous on a fixed
    compact support, since J^{(i)} ≤ I by Cauchy–Schwarz.
  - Polymath (Theorem 3.8) defines M_k over L² directly and could be cited for "as usual".
  - The claim that "only the remark that k = 5 does not suffice depends on this" is correct. Only the upper half of
    Lemma 2 uses it, and only the "only if" uses that half.
- **E1, E2, E3, E5, E7, E8, E9, Mirsky.** All addressed:
  - §4 now lists Theorem B with an abstract predicate.
  - The odd-r variant is in the proof of Theorem A. Shifts {5, 3, −1, −3, −7} re-checked.
  - The degree is stated in Lemma 1.
  - "k = 5 does not suffice **for this criterion**."
  - "not computed" replaces "ineffective".
  - Mirsky is cited for the LWW26 implication.
  - M₄ ≤ (4/3) log 4 = 1.8484 ≤ 1.85: re-computed, correct. (Round 1 printed 1.8454, an arithmetic slip that does
    not affect anything.)
- **Still open from round 1 (minor):**
  - Remark: "the best such weight gives at most 4k(k−1)/j²" should read "has supremum exactly". The value
    80/j_{3,1}² = 1.96529 was re-computed.
  - λ is still not named in the ϑ > 0.584 sentence of the introduction.

## 5. Was anything else broken?

- **Abstract vs theorems.** These agree. "Both proofs need only Maynard's bound M₅ > 2": Theorem B uses k = 6 and
  M_{k−1} = M₅. Correct.
- **Theorem B statement vs proof.**
  - Case (i): two primes among n + h_i, i ≠ j, with H∖{6} = {0, 4, 10, 12, 16}. Differences ≤ 16, so b = 1 and the
    gap bound is 16.
  - Case (ii): shifts 6 − {0, 4, 10, 12, 16} = {6, 2, −4, −6, −10}, so |d| ≤ 10.
  - If n + h_j is itself prime, then λ = −1 and b = 1. Consistent.
  - f ∈ [−1, k−1], so |f| ≤ k−1. Correct.
  - "c halved": N^c > p^{c/2} for p ≤ 2N + 16. Then Ω < 2/c, so C = ⌈2/c⌉. Correct.
- **D₀ is used in the roughness paragraph (line 211) but never defined in the paper.** Only W is defined, in Prop 1
  Step 2. Expository; it should read "D₀ = log log log N".
- **Prop 1 Step 2 still says "built from a smooth symmetric F".** Correct for Theorem A. Theorem B's switch to
  non-symmetric F via Lemma 6.3 is stated in its own bullet. Fine.
- **Theorem B relies on the "iff".** Re-checked: M_{k−1} > 2 lets θ < ½ satisfy 1/θ < ratio; M_{k−1} ≤ 2 forces
  ratio ≤ 2 < 1/θ. Correct.
- No new false statements were found.

## What was checked and what was not

**Checked:**
- Pintz 2017 (v2), Lemmas 1–2: the full proof, (3.3) re-derived, the k-dimensional kernel re-derived, and the two
  omissions in (3.10) and the misprint in (3.11) identified and costed.
- Polymath (18), (47)–(49), the proof outline of Prop 4.2, Remark 4.3, §4.5's use of (49), §5.1 (72)–(85), and
  Corollary 6.4.
- The order of choices and the numeric margins.
- Lemma 2 in both directions.
- The shift sets of Theorem B.
- Every round-1 item.

**Not checked:**
- Maynard's §5 and Lemmas 6.2/6.3 (not re-read this round).
- Polymath's (48) in detail (elided in the source).
- BV for λ (a sketch in its source).
- The Lean development and the scripts.
- The journal versions' numbering of Pintz 2017 and Polymath. The citations match the arXiv numbering.
- [May16, Prop 6.1(4)], which is cited only as "cf.".

## Ranked summary

**Fatal:** none found.

**Gaps:**
1. **G1′ (Theorem B roughness).** Pintz's Lemma 2 is cited for F = Gφ, non-symmetric, at every position. The paper
   says Pintz's proof "uses only the Lipschitz bound", but as printed that proof is not correct:
   - (3.10) omits an O_F(1/p) correction and Maynard's off-diagonal terms;
   - (3.11) is misprinted, and false pointwise for F discontinuous at the slanted face.

   For the paper's smooth F, all of this re-derives correctly. The O(1/p) correction costs O_F(1/D₀), and the
   off-diagonal terms cost o(1) **because** they also carry the difference factor; a naive 1/D₀ bound would diverge
   with D₀ = log log log N. Fix: state the corrected kernel computation (about ten lines) instead of attributing it
   to Pintz. Confidence that the statement is true: high.
2. **G5 (Polymath alternative).** A valid route, cleaner as a citation. As written it is one sentence. It would need:
   - Polymath's Theorems 3.5/3.6 in place of Maynard's Prop 4.1 and Lemma 6.3;
   - a λ-term proof for ν;
   - §5.1's tensor approximation applied to Gφ;
   - a note that (48) is sketched in its source.
3. **G3 (BV for λ).** Disclosed, not supplied. Unchanged in substance.

**Expository:**
- Lemma 2: η is unquantified in the statement; J^{(m)} ≠ 0 is unstated.
- D₀ is undefined.
- "θ, δ, G, η": G₀ precedes η, and G is its rescaling.
- The λ-term sentence in Theorem B still mixes the multiplicativity and all-residues routes. Coprime BV at scale N/D,
  uniform in D, suffices. "Progression of length" should be "interval of length".
- Notation clashes in the Polymath sentence: J, c_l, f.
- The Remark still says "gives at most".
- λ is not named in the 0.584 sentence.

**Verdict.** G2 and G4 are fixed. G3 is disclosed. The round-1 roughness gap G1 has been replaced by a much smaller one.
The cited source does cover the paper's weights in substance, but only after corrections that the source omits and
that the paper attributes to it. The reader re-derived those corrections and found them harmless, so Theorem B is
very likely true and its proof is essentially complete.

Theorem B should **not yet** be labelled "proved on paper". It can be once one of the following is in the paper and has
been read again:
- (a) the corrected Lemma-2 computation: kernel y_a − y_{a·p@i}, O(1/p) and off-diagonal terms, and the Lipschitz
  bound at position j with c ≪ η; or
- (b) the Polymath route written out, including the λ-term.

Either is about a paragraph. Even then, the resulting label would be "proved on paper, read by AI instances", not a
human specialist's reading.
