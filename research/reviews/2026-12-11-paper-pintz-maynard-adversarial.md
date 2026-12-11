adversarial reading by a fresh Claude agent of research/paper-pintz-maynard/main.tex, 2026-12-11

Revision read: `main.tex` as on disk 2026-12-11 15:37 (sha256 prefix `b264ed164ef5fec0`, 239 lines); `main.pdf` of the
same timestamp, spot-checked to match. The reader had no session context. Per its brief it read only
`prompts/02-adversarial-reading.md`, the paper, and the paper's `scripts/`.
Sources consulted: Pintz arXiv:1004.1065v1, Maynard arXiv:1311.4600 and Polymath arXiv:1407.4897, all downloaded
and read in the relevant parts. The arXiv abstract page of 2610.20242 was also looked at. Equation and lemma numbers
below are those of the **arXiv** versions. The journal versions may number things differently, and the reader did
not check them.

This reading is by an AI instance. It is not a reading by a human specialist.

---

## 1. Statements against each other

- **Abstract vs Theorem A.** These agree: 16 → 12, 18 → 14, and {±2, ±4, ±8} ∪ gaps ≤ 16 → {±2, ±4, −8} ∪ gaps ≤ 12.
  Each one matches Theorem A(A′)/(A″) and Pintz's Theorems 1, 1′, 1″ as read in arXiv v1.
- **Abstract vs Theorem B.** Both say "some 0 < |d| ≤ 16 (Pintz: 30)". The abstract leaves out the dichotomy (|d| ≤ 10
  or gaps ≤ 16). That is acceptable.
- **Abstract, last sentence.** "The combinatorial deductions are formally verified in Lean." §4 lists only the
  deductions to Theorem **A**. The pigeonhole over pairs (d, b) in Theorem B is not listed. This is a **drift** (E1).
- **Intro, the Pintz bounds.** Each was checked against arXiv v1:
  - Theorem 2 gives |d| ≤ 30. Theorem 2′ gives |d| ≤ 18 or gaps ≤ 30. Both correct.
  - Theorem 8: C₅(0.584) = 16. Theorem 8′: C₆(0.584) = 10, or gaps ≤ C₅ = 16. Correct.
  - Theorems 5 and 7: C₁(0.515) = 5 and C₃(0.515) = 12. Correct.
  - Conditional (2.2) for λ is assumed in Theorems 5–8. The paper says so for Theorems 5 and 7. For Theorems 8 and 8′
    it says only "level ϑ > 0.584"; λ is not named in that sentence. Minor.
- **"Theorem A is the unconditional version of that case."** Pintz's Theorem 7′ at ϑ > 0.515 gives an **integer**
  |d| ≤ C₄ = 7, or gaps ≤ 12. Theorem A′ gives even d with |d| ≤ 8.
  - The same proof with an odd r gives |d| ≤ 7. With H = {0,2,6,8,12}, r = 5 gives shifts {5, 3, −1, −3, −7}, and
    r = 7 gives {7, 5, 1, −1, −5}.
  - So the odd analogue of A′ is available and not stated, and Pintz's 7′ is not fully matched. Expository (E5).
- **Prop 1 is the same statement as Pintz's Theorem 3, with "6-tuple" replaced by "M_k > 1/θ".** Checked. Note that
  Pintz requires r ≠ 0. The paper has no such condition, and none is needed, because 0 ∉ H is not assumed.
- **"Maynard's quantity [May15, (1.4)]".** In arXiv:1311.4600, (1.4) is lim inf (p_{n+2} − p_n)/log p_n = 0. M_k is
  defined in **Proposition 4.2**. This is a wrong pointer, unless the Annals numbering differs, which the reader did
  not check (E2).
- **"[Pin15, Lemma 4]" cited for roughness.** In arXiv v1, Pintz's Lemma 4 is the λ-analogue (3.11), i.e. the
  negligibility of the λ-term. Roughness is his **Lemma 5**, (4.1), which quotes Lemma 4 of a different paper
  [Pin = arXiv:1002.2899]. So the citation is wrong as it stands, unless the journal numbering differs (E3).

## 2. Re-derivations

### Lemma 2 (slicing): both directions re-derived

**Upper bound.** Fix t_j = s. For i ≠ j, the outer variables of J^{(i)} include t_j. Hence

J^{(i)}(F) = ∫₀¹ J^{(i)}_{k−1}(G_s) ds,  I(F) = ∫₀¹ I_{k−1}(G_s) ds,

where G_s = F(·, s) lives on (1−s)ℛ_{k−1}.

Rescale with H(v) = G(ρv):
- I(G) = ρ^{k−1} I(H);
- J^{(i)}(G) = ρ^{k−2} · (ρ ∫H dv_i)² integrated over the other variables, which gives ρ^{k} J^{(i)}(H).

So the ratio J/I is multiplied by ρ, as the paper says. Then Σ_{i≠j} J(G_s) ≤ (1−s) M_{k−1} I(G_s), and integrating
over s gives the claim. **Correct.**

Two technical points:
- M_{k−1} is defined by Maynard (Prop 4.2) as a sup over *Riemann-integrable* F with every J^{(m)} ≠ 0.
- The slices G_s of a square-integrable F need not be in that class.

The bound therefore needs the (standard) fact that the sup is the same over L². The paper's "F square-integrable"
assumes this silently. This is minor, and it matters only for the "only if" direction, which the theorems do not use
(G4).

**Converse.** F = G(t_{−j}) φ(t_j) gives:
- J^{(i)}(F) = ‖φ‖₂² J^{(i)}(G) for i ≠ j;
- I(F) = ‖φ‖₂² I(G).

So the ratio is exactly that of G. **But** F is supported in ℛ_k only if G is supported in (1−η)ℛ_{k−1}. That forces
G(u) = G₀(u/(1−η)), and the ratio becomes (1−η)·ratio(G₀). This is the real reason for "let η → 0". The paper does not
mention the support constraint, and as written "G near-optimal for M_{k−1}" (supported on all of ℛ_{k−1}) times
φ on [0, η] is **not** supported in ℛ_k. The claim is true. The proof as written is incomplete (E4).

**Compatibility with Maynard's Lemma 6.2/6.3 and Prop 4.1.**
- Those results need F smooth and supported in ℛ_k, with J^{(m)}(F) ≠ 0 for every m (the proviso in Prop 4.1),
  and an error term O(F_max²/D₀) with F_max = sup|F| + Σ sup|∂F|.
- G₀ comes from Maynard's polynomial (8.16), which is not smooth across ∂ℛ. It has to be replaced first by a smooth
  approximant on a slightly shrunk simplex. Maynard's proof of Prop 4.2 does exactly this.
- J^{(j)}(F) = (∫φ)² ∫G² ≠ 0, so the proviso is met.
- F_max ≍ 1/η. That is fixed once η is fixed, so the error stays o(main term).

Compatible.

The numbers are not tight. Theorem B needs (θ/2 − δ)(1−η)(ratio of the smoothed G₀) > 1/2, i.e. a product of losses
below about 0.06 % against M₅ ≥ 2.00116. With the paper's own certified 2.00402 there is about 0.2 %. Either way the
condition is satisfiable, because θ → 1/2 and δ, η, and the smoothing loss can each be made arbitrarily small.

### Proposition 1

- **Step 1.** If neither (i) nor (ii) holds, then f ≤ 0. Checked case by case: no prime gives f = −½(1+λ) ≤ 0; one
  prime with λ(n+r) = 1 gives f = 0. Then Σ w f > 0 on (N, 2N] for every large N yields infinitely many n. Correct.
- **Step 2.** S₂/S₁ → (log R/log N)·Σ_m J^{(m)}/I = (θ/2 − δ)·kJ/I for symmetric F. This matches Maynard's Prop 4.1.
  - The criterion (θ/2)kJ/I > 1/2 is equivalent to M_k > 1/θ. Correct.
  - Maynard's Prop 4.1 holds for any level θ > 0. The restriction θ < 1/2 is only there so that BV applies.
  - Smooth approximation of a polynomial F is done as in Maynard's proof of Prop 4.2. The paper cites this correctly.
- **Step 3.**
  - Cross terms with gcd(d_i, e_{i′}) > 1 for i ≠ i′ have an empty n-sum. A common prime would divide h_i − h_{i′}, so
    it would be < w, but it is coprime to W.
  - q = W∏[d_i, e_i] < W·R² ≤ N^{θ−δ}. Checked.
  - g = gcd(ν₀ + r, W) and m ≡ (a + r)/g (mod q/g), coprime to q/g. Checked: primes of [d_i, e_i] are > w > |r − h_i|,
    and r ∉ H.
  - λ_max ≪ y_max (log R)^k, the number of (d, e) with given q is ≤ τ_{3k}(q/W), and Cauchy–Schwarz with the trivial
    bound N/q all check, and Σ w λ ≪ N(log N)^{C−A/2}.
  - The main term Σ w ≍ φ(W)^k N (log R)^k / W^{k+1} ≫ N(log N)^k (log log N)^{−O(1)}. Correct.
  - The decomposition n + r = gm is unnecessary if one uses Pintz's (2.2), which takes the max over **all** residues a.
    It is harmless either way.
- **Step 4.** Correct.
- **BV for λ at θ < 1/2.** This rests on Pintz's Lemma 3. Pintz gives only the sentence that the proof "runs
  completely analogously to Theorem 4 of Vaughan" (who treats μ). The result is standard, since λ = Σ_{d²|n} μ(n/d²),
  or via Vaughan's identity and Siegel–Walfisz for λ. Still, the cited source is a sketch, and the paper should say
  so or add a line (G3).

### Step 3 transplanted to Theorem B (λ at position j)

[d_j, e_j] | n + h_j, so the expected main term is not obviously zero from the coprimality argument. The paper gives
two arguments in one sentence:
- (a) complete multiplicativity: λ(n + h_j) = λ(D)λ(m), with m in a progression of length N/D;
- (b) BV "in the form with all residues", i.e. (2.2).

Either works:
- (b) directly: apply (2.2) with modulus q ≤ N^{θ−δ} and the residue −h_j, which is not coprime. The main term is 0.
- (a): for each D apply BV at scale N/D, with moduli q′ ≤ N^{θ−δ}/D ≤ (N/D)^{1/2−ε}, then sum over D with divisor
  weights.

As written, the sentence mixes (a) and (b) and does not state the uniformity in D that (a) needs. A careless reading
of (a), with (2.2) at fixed scale N and summed over D, loses a factor ≈ R². This is expository, but worth one more
sentence (E6).

### Theorem B: the roughness step (the most important finding)

The paper says that for Maynard's weights the contribution of n with some n + h_i having a prime factor < n^c is
O_F(c) times the main term, "by [Pol14, Proposition 4.2]".

Polymath's Proposition 4.2 (Almost primality) is stated for products ∏_j |λ_{F_j}(n + h_j)|^{a_j} τ(n + h_j)^{m_j}.
Here λ_F(n) = Σ_{d|n} μ(d) F(log_x d) is a **one-variable** divisor sum with F_j smooth and compactly supported on
[0, ∞). Its proof bounds each λ_{F_j}(n + h_j) separately by sums over the prime factors of n + h_j, so it uses the
tensor-product structure essentially.

**Maynard's weights, as the paper defines them in Prop 1 Step 2, are not of this form.** Their λ_{d₁…d_k} comes from
y_r = F(log r₁/log R, …) through Maynard's (5.x) inversion, and it carries the support conditions
- ∏d_i < R,
- pairwise coprimality,
- (d_i, W) = 1.

So Polymath's Proposition 4.2 does not apply as cited.

The gap can be closed in at least two ways:
- **(i)** Run the whole proof of Theorem B in Polymath's framework, with ν = (Σ_ℓ c_ℓ ∏_i λ_{F_{ℓ,i}}(n + h_i))², F
  a finite linear combination of tensor products supported in the simplex.
  - Polymath's Section 4 gives the S₁ and S₂^{(i)} asymptotics.
  - The λ-term needs its analogue, which is the same BV argument.
  - (49) applies to each cross term by Cauchy–Schwarz, as in the display after Remark 4.3. The implied constant
    depends on the F_{ℓ,i}, which are fixed before ε (= the paper's c).
  - Lemma 2 then needs near-optimal F of tensor-product type. These are dense, as Polymath shows.
- **(ii)** Prove an almost-primality lemma for Maynard's own weights. Such lemmas exist in the literature (Maynard's
  later "Dense clusters of primes in subsets" has one), but the paper cites none.

On the specific worries in the brief:
- **"Constant depends on F; harmless when c is chosen after F."** Correct. In (49) the bound is ≪ ε B^{−k} x/W with the
  constant depending on k and the fixed F_j. The main term is ≍_F B^{−k} x/W. So the relative loss is O_F(ε), and
  choosing ε after F is legitimate. |f| ≤ k − 1, so subtracting the non-rough n costs O_F(c)·(k−1)·S₁.
- **"Does roughness at position j hold when the weight there is supported only up to R^η?"** Yes, in the sense needed.
  Polymath's Prop 4.2 puts no condition on the size of supp F_j. A short support only makes the constant larger. The
  heuristic is that p ≤ R^c with c ≪ η is sieved with relative weight ≈ (log p/(η log R))², and the sum over p gives
  O(c²/η²). So c must be ≪ η. That is allowed, because c is chosen after F, hence after η.

  This should be **said**. As written, a reader will ask why a component sieved only to level R^η is rough at level
  N^c. The answer is "because c ≪_F η", and the paper does not give it.

Classification: **gap** (a citation applied outside its hypotheses), confidence high that the citation does not
literally apply, and high that the statement is true and repairable along (i). (G1)

### Remark after Prop 1

The optimum of kJ/I over F = f(Σt_i) was checked numerically. The reader's own script used a Rayleigh quotient in
the basis g = (1−u)^a, a = 1..12. Results:

| k | numerical optimum | 4k(k−1)/j_{k−2}² |
|---|---|---|
| 5 | 1.9652897 | 1.9652897 |
| 6 | 2.0839505 | 2.0839505 |

So "1.965 < 2" is right. "Gives at most" should read "has supremum exactly". Pintz's actual two-term weight does
worse: his threshold ϑ = 0.515 corresponds to about 1.94, which is consistent.

### Lemma 1 (M₅)

Reproduced in this reading:
- Maynard's (8.16) inserted into the paper's `mk_independent.mats(5,3)` gives exactly **1417255/708216 = 2.0011620…**,
  agreeing with (8.17).
- `maynard_Mk.py 5 3` and `mk_independent.py 5,3` both give 2.00274719 (certified).
- `mk_independent.py 5,4` gives 2.00397485, and `5,5` gives **2.00402717**.
- `maynard_Mk.py 5 5` did **not** finish within 60 s, so the second route was not reproduced at the degree that gives
  2.00402.

Remarks:
- The paper does not state the degree (deg = 5, b + 2c ≤ 5) behind "2.00402". Nor does it say that the symbolic
  script needs more than a minute there.
- `data/` is empty, so no run output is archived.
- The two scripts are independent only in how the moment integrals are computed. They share the ansatz, the numerical
  eigenvector and the rationalisation scheme. That is fine for a lower bound, because any exact rational evaluation
  is a valid lower bound, but "independent" claims a little more than that.
- The proof of Theorem A only needs Maynard's 2.0011. (E7)

Also checked: k = 4, deg 3 gives 1.8435, consistent with Polymath's Corollary 6.4 upper bound M₄ ≤ (4/3) log 4 =
1.8454 ≤ 1.85.

## 3. Deductions, tuples, shifts

- **{0,2,6,8,12}.** Residues mod 2: {0}; mod 3: {0, 2}; mod 5: {0, 1, 2, 3}, missing 1, 1 and 4 respectively, as
  stated. Admissible.
- **{0,4,6,10,12,16}.** Residues mod 3: {0, 1}; mod 5: {0, 1, 2, 4}. Admissible. It is Pintz's H₆, and diameter 16 is
  minimal for k = 6, per Pintz's remark.
- **Theorem A.**
  - Differences in H: {2, 4, 6, 8, 10, 12}. Shifts 4 − H = {4, 2, −2, −4, −8}. So |d| ≤ 12 overall.
  - The A′ dichotomy is correct: (i) infinitely often gives two primes within 12 infinitely often, so lim inf gap
    ≤ 12.
  - A″ with r = 14: shifts {14, 12, 8, 6, 2}. With r = 13: shifts {13, 11, 7, 5, 1}. Correct, and they match Pintz's
    7″ at 0.515 (C₃ + 2 = 14, C₃ + 1 = 13).
  - Each prime p comes from at most k values of n, so infinitely many n give infinitely many p.
- **Theorem B.**
  - The sign analysis of f is correct. With h_j = 6, the shifts 6 − H are {6, 2, −4, −6, −10}, so |d| ≤ 10.
  - Case (i) gives b = 1. Case (ii) needs n + h_j rough to bound Ω, and the restriction to n with all n + h_i rough
    provides this.
  - "c halved to pass from n to p": fine.
  - C = ⌈2/c⌉: after halving, P⁻ > p^{c/2} gives Ω < 2/c + o(1), so this is fine, if loosely stated.
  - The pairs (d, b) form a finite set, so pigeonhole applies. Correct.
- **"Since M₄ ≤ 1.85, k = 5 does not."** True only for *this* criterion, by the "only if" half of Lemma 2. Polymath's
  enlarged-simplex criteria (M_{k,ε}, their Theorems 3.12/3.14) are not covered by Lemma 2. The parenthesis should say
  "this argument with k = 5 fails", not "k = 5 does not" (E8).
- **"The constants c and C are ineffective."**
  - c is fixed by F and the implied constant in Polymath's (49), which is effective in principle.
  - The ineffective quantity is the threshold N₀, through Siegel–Walfisz inside BV for primes and for λ.
  - So the claim that c and C are ineffective is unsupported, and probably wrong. Pintz calls them "absolute
    constants". Either say "not computed" or justify (E9).

## 4. Claims of novelty and caveats

- The novelty paragraph is suitably hedged ("may be known to experts"). One quick web search found no prior
  Maynard-weight version, but this is no literature check.
- [LWW26] exists: arXiv:2610.20242, v1 of 14 Oct 2026 and v2 of 19 Nov 2026, Lü–Wang–Wu. According to its abstract
  it proves Σ_{p≤x} μ(p+2) = o(π(x)).
  - The implication to "λ(p+2) = −1 infinitely often" is correct. If λ(p+2) = +1 for all large p, then μ(p+2) = 1 on
    the positive-density set of primes with p + 2 squarefree, contradicting o(π(x)).
  - That positive-density step (squarefree values of shifted primes, Mirsky) should be stated.
  - "Supersedes Theorem A" is right for A, A′ and A″, since d = 2 lies in each of their shift sets.
  - The reader did not read the preprint itself.
- The paper does not state the dependence on Pintz's Lemma 3, which is only sketched in its source (G3).
- The analytic inputs are not formalised. §4 says so, but the abstract does not (E1).

## 5. Other referee points

- Prop 1 says "H admissible with M_k > 1/θ". M_k does not depend on H, so "k such that M_k > 1/θ" reads better.
- The paper says the proof needs "a smooth symmetric F". Symmetry is used only to write Σ_m J^{(m)} = kJ. Theorem B
  uses non-symmetric F, through Lemma 6.3. Fine, but Step 2 could say this.
- Remark: "S₂ − ρS₁ with ρ = 1/2". Correct.
- The disclosure of AI use is present. For a Lean claim, a journal would want the repository and commit cited.

## What was checked and what was not

**Checked:**
- every theorem statement against Pintz's Theorems 1–8 (arXiv v1);
- Lemma 2 in both directions, including the scaling;
- Prop 1 Steps 1–4;
- the λ-term at a tuple position;
- the hypotheses of Maynard's Prop 4.1, Lemmas 6.2/6.3 and Prop 4.2;
- the hypotheses of Polymath's Prop 4.2 and Corollary 6.4;
- both tuples' admissibility, and all shift and difference sets;
- the GPY one-variable optimum (numerically);
- M₅ via Maynard's exact polynomial, and via the scripts for k = 5 at deg ≤ 5 (`mk_independent`) and deg 3
  (`maynard_Mk`).

**Not checked:**
- the Lean development (out of scope for this reading);
- the journal versions' numbering;
- the details of BV for λ (Pintz's Lemma 3 is a sketch);
- the full proof of Polymath's (48)–(49), beyond reading their structure;
- LWW26's content;
- an exhaustive literature search;
- `maynard_Mk.py` at deg 5 (more than 60 s; not run further, per instructions).

## Ranked summary

**Fatal:** none found. Every theorem statement appears true, and every number the reader re-derived agrees.

**Gaps (true, but not proved as written):**
1. **G1. Theorem B roughness step.** Polymath's Prop 4.2 is applied to Maynard's weights. It is stated and proved
   only for tensor-product divisor sums λ_{F_j}(n + h_j). Fix: redo Theorem B in Polymath's framework, or cite or
   prove an almost-primality lemma for Maynard's weights. Also say explicitly that c ≪_F η (the support of φ) and that
   this is allowed because c is chosen after F.
2. **G2. Lemma 2, converse.** G must be supported in (1−η)ℛ_{k−1}, otherwise G·φ is not supported in ℛ_k. The loss
   factor (1−η) is the reason η → 0. Smoothing of Maynard's polynomial is needed before Lemmas 6.2/6.3 apply. All
   true; the written proof skips this.
3. **G3. BV for λ.** It rests on Pintz's Lemma 3, which is a one-line sketch in its source. This should be
   acknowledged or supplied, including the all-residues form used in Theorem B.
4. **G4. Lemma 2, upper bound.** It needs M_{k−1} to be the sup over L² rather than over Maynard's Riemann-integrable
   class with nonvanishing J's. Standard, but unstated. Only the "only if" remark depends on it.

**Expository / citation:**
- E3. "[Pin15, Lemma 4]" for roughness should be Lemma 5 (arXiv v1).
- E2. "[May15, (1.4)]" for M_k should be Prop 4.2 (arXiv numbering).
- E1. The abstract says "the combinatorial deductions are formally verified". Only Theorem A's are, per §4.
- E9. "c and C are ineffective": unsupported. The ineffectivity is in N₀.
- E8. "k = 5 does not" should be "this criterion with k = 5 does not". Enlarged-simplex criteria are not excluded by
  Lemma 2.
- E6. The λ-term in Theorem B mixes two arguments. State that the all-residues BV is used, or the uniformity in D.
- E5. The odd-r version of A′ (|d| ≤ 7, matching Pintz's 7′ at 0.515) is available and not stated.
- E7. Lemma 1: state the degree behind 2.00402 and archive the outputs (`data/` is empty). "Independent" covers the
  integration routes only.
- Also minor: "gives at most" in the Remark should read "has supremum"; Mirsky's density step for the LWW26
  implication; λ not named in the ϑ > 0.584 sentence.

**Verdict:** the results are very likely correct, and the main idea (Lemma 2 plus Maynard's weights in Pintz's
criterion) is sound. Theorem A is essentially complete modulo G3. Theorem B is not proved as written, because of G1:
the roughness input is cited outside its hypotheses. The repair is standard but needs a paragraph and a change of
framework or citation. Recommendation: **minor-to-moderate revision**. Theorem B should not be called proved until G1
is closed and read.
