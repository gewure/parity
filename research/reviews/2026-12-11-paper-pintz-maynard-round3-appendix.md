third adversarial reading by a fresh Claude agent of the appendix lemma of research/paper-pintz-maynard/main.tex, 2026-12-11

Revision read: `research/paper-pintz-maynard/main.tex` as on disk on 2026-12-11 (323 lines). Focus: Appendix A,
Lemma `lem:rough` (lines 259–268), its sketch proof (270–301), the summation paragraph (303–305), and the roughness
paragraph and order of choices in the proof of Theorem B (lines 213–225). Also read: `prompts/02-adversarial-reading.md`
and the round-2 report `research/reviews/2026-12-11-paper-pintz-maynard-round2.md` (§1 is the derivation the appendix
implements). Nothing else in the repository was read.

Sources, downloaded as arXiv TeX source and read in the relevant parts:
- J. Maynard, arXiv:1311.4600 (current e-print). Read: §4 (Prop 4.1, Prop 4.2 and its proof), all of §5 (Lemmas 5.1,
  5.2, 5.3 with proofs, including the s_{i,j} off-diagonal estimate), §6 (Lemma 6.1 = partial summation, Lemma 6.2 =
  S₁, Lemma 6.3 = S₂^{(m)}, the choice (6.3) of y). Section numbering checked: "Motivation" is commented out of the
  source, so Introduction = §1, … , Outline = §4, Selberg manipulations = §5, Smooth choice = §6. The paper's citations
  "Prop 4.1", "Prop 4.2", "Lemma 6.3" match this numbering.
- J. Pintz, arXiv:1509.01564v2. Read: Lemma 1 (2.21), Lemma 2 (3.1) and its proof (3.2)–(3.12).

This reading is by an AI instance. It is not a reading by a human specialist.

---

## 0. What the appendix has to deliver

Theorem B needs: for F fixed (F = Gφ of Lemma `lem:slice`), the w-weight of the n with some n+h_i having a prime
factor in (D₀, N^c) is at most ε(c)·S₁ + o(S₁) as N → ∞, with ε(c) → 0 as c → 0 (F fixed). The c ∝ η claim is a side
remark; the theorem only needs *some* c > 0 once F is fixed.

## 1. Re-derivation

Notation: S_{1,p,i} := Σ_{N<n≤2N, n≡ν₀ (W), p | n+h_i} w(n), s = s_p = log p / log R, A(a) := Σ_{a|d} λ_d/∏d_l.

**1.1 Expansion.** Expanding the square, the n-count for (d, e) is over a class mod W·∏_{l≠i}[d_l,e_l]·[d_i,e_i,p],
non-empty iff W, the [d_l,e_l] are pairwise coprime and p ∤ [d_l,e_l] for l ≠ i (p > D₀ > max|h_l − h_i| for N large,
so p cannot divide two of the n+h_l). For squarefree q, [q,p] = p·h(q) with h multiplicative, h(p) = 1, h(ℓ) = ℓ
otherwise. So

  S_{1,p,i} = (N/(pW)) Σ'' λ_d λ_e / ( h([d_i,e_i]) ∏_{l≠i}[d_l,e_l] ) + O(Σ|λ_dλ_e|),

where Σ'' carries Maynard's coprimality conditions and p ∤ d_l e_l (l ≠ i). The error is
≪ y_max² R² (log N)^{4k} exactly as in Lemma 5.1.

**Finding A1 (expository, certain).** The paper's line 274 gives the prefactor as N/W. It is N/(pW). With h_i(p) = 1
the factor p of [d_i,e_i,p] has been removed from the denominator, so it must reappear in front. The 1/p in the lemma's
bound comes from exactly this factor, so as printed the sketch never produces it.

**1.2 Diagonalisation.** For squarefree d, e: 1/h([d,e]) = (1/(h(d)h(e))) Σ_{u|(d,e)} φ_h(u), with
φ_h(u) = ∏_{ℓ|u}(h(ℓ) − 1), so φ_h(p) = 0 and φ_h(ℓ) = φ(ℓ) for ℓ ≠ p. Correct. Hence p ∤ u_i, as the paper says. For
l ≠ i, p ∤ u_l because p ∤ d_l. The Möbius variables s_{l,m} | d_l, e_m are p-free too: one of d_l, e_m is in a slot
≠ i. So every a, b that occurs (a_l = u_l∏_m s_{l,m}, b_l = u_l∏_m s_{m,l}) is p-free, and φ_{h_l}(a_l) = φ(a_l).
The s = 1 part is Σ_u ∏μ²(u_l)φ(u_l)·B(u)², with B(a) := Σ_{a|d, p∤d_l (l≠i)} λ_d/∏h_l(d_l).

**1.3 The inner sum, exactly.** For p-free a:
- Unrestricted in l ≠ i: split d_i by p ∤ d_i or p | d_i. This gives
  [A(a) − A(a·p@i)] + p·A(a·p@i) = A(a) + (p−1)A(a·p@i).
- The support of λ is squarefree, so p divides at most one d_l. Inclusion–exclusion therefore reduces to subtracting,
  for each l ≠ i, the terms with p | d_l (there p ∤ d_i, so h_i(d_i) = d_i). That term is A(a·p@l).
- With Maynard's inversion A(a) = μ(a)y_a/∏φ(a_l) (correct, from the definition of y in Lemma 5.1), and
  μ(a·p@l) = −μ(a), φ(a·p@l) = (p−1)φ(a), one gets the exact formula

  **B(a) = μ(a)/∏φ(a_l) · ( y_a − y_{a·p@i} + (1/(p−1)) Σ_{l≠i} y_{a·p@l} ).**

So the paper's "O(y_max/(p∏φ(u_l)))" is right, with explicit constant (k−1)/(p−1), and its origin ("removing the pairs
with p | d_l, l ≠ i") is right. The one-dimensional case k = 1 is Pintz's (3.3), re-derived. The paper's phrase "For
l = i and u = 1 this is the one-dimensional identity" is garbled: it is the case k = 1, summed over u.

**1.4 Pintz's printed (3.10).** I confirm round 2's reading against the source. (3.10) sums over all u with no
p ∤ u₁ condition and no correction term. (3.11) writes F² − F² for (F − F)². The paper's appendix repairs both.

**1.5 The difference factor.** Maynard's (6.3) *defines* y_r = F(log r₁/log R, …) **exactly** for squarefree r coprime
to W, and λ is obtained from y by the inversion (5.x); Prop 4.1's λ-formula is that inversion. a·p@i is squarefree and
coprime to W when a is (p > D₀, p ∤ a). So y_a − y_{a·p@i} = F(t) − F(t + s e_i) exactly, with t = (log a_l/log R)_l.

**Finding A2 (gap in wording, certain; the mathematics is fine).** Line 292 says "y_u = F(…) up to a factor 1+o(1)".
That is not what Maynard does. Worse, if it were true the argument would break:
- a multiplicative o(1) error in y_u and in y_{u·p@i} does not cancel in the difference;
- it would give |Δ| ≤ s‖∂_iF‖ + o(1)·F_max;
- the o(1)² term, summed as Σ_{p<N^c} 1/p, is o(1)·log log N, which is not controlled.

The text must say "exactly, by the choice (6.3) of [May15]".

**Lipschitz.** F is smooth on [0,∞)^k and supported in the closed simplex, so F vanishes on the slanted face and F is
C¹ on [0,∞)^k with bounded gradient. The segment t → t + s e_i stays in [0,∞)^k. Hence |F(t) − F(t+se_i)| ≤ s‖∂_iF‖_∞
for every t and every s ≥ 0, including s ≥ 1 − Σt (p ≥ R included). **Correct**, and pointwise.

But see Finding A5: this needs the F of Lemma `lem:slice` to be smooth on [0,∞)^k, not merely on ℛ_k.

**1.6 Diagonal sum against S₁.** Write Ỹ_a for the bracket in 1.3. By (x + y)² ≤ 2x² + 2y²:

  Ỹ_a² ≤ 2s²‖∂_iF‖²·1[t ∈ B] + 2(k−1)²F_max²/(p−1)².

Here B is any set containing supp F ∪ (supp F − s e_i).

- The second term: Σ_{∏a<R,(a,W)=1} μ²/∏φ(a_l) ≪_k (φ(W)/W)^k (log R)^k. With the prefactor N/(pW) and
  S₁ = (1+o(1))(N/W)(φ(W)/W)^k(log R)^k I_k(F) (Lemma 6.2), it is ≪_k F_max²/(I_k(F)p³)·S₁.
  - The paper says 1/p². That is true but not sharp: the correction enters squared, and with the 1/p prefactor it
    gives 1/p³. The cross term is absorbed by the inequality above. Harmless either way: Σ_{p>D₀} 1/p² ≍ 1/(D₀ log D₀).
- The first term: one needs Σ_{t(a)∈B} μ²/∏φ(a_l) ≪_k vol(B)(φ(W)/W)^k(log R)^k. For a box
  B = ∏[0, β_l] this is a product of one-variable sums,
  Σ_{u≤R^β,(u,W)=1} μ²/φ(u) = (φ(W)/W)(β log R + O(log D₀)) (Lemma 6.1). That is ≤ 2β(φ(W)/W) log R for N ≥ N₀(β).
  A box containing supp F also contains supp F − s e_i ∩ [0,∞)^k.

**Finding A3 (gap in the statement, minor).** The lemma writes vol(supp F). For a general compact support the
lattice-to-volume comparison is not justified as stated, and supp F − s e_i must be covered too. What is proved is the
bound with vol(supp F) replaced by the volume of a box containing supp F (or of any fixed Jordan-measurable set
containing all the downward e_i-shifts of supp F).

For F = Gφ the box is (t_j ≤ η) × [0,1]^{k−1}, of volume η. Since I(Gφ) = ‖φ‖₂²I(G) ≍ η·I(G) for φ = φ₀(·/η), the ratio
vol/I = O_{G₀,φ₀}(1). That is exactly what makes c ∝ η come out. If vol(ℛ_k) were used instead, vol/I ≍ 1/η, and the
admissible c would be ∝ η^{3/2}. Theorem B is unaffected by this.

**Finding A4 (statement inconsistency, minor).** The bound is written "≪_F" while displaying an explicit F-dependence
(‖∂_iF‖², vol, I). If the constant may depend on F, the displayed factor is decorative and c ∝ η does not follow.
What is proved (1.6) is: the main term holds with a constant depending only on k, for N ≥ N₀(F). The 1/p³ term and the
off-diagonal term (1.7) have F-dependent constants.

**1.7 Off-diagonal terms.**
- As in Lemma 5.1, the s ≠ 1 terms are
  (N/(pW)) Σ_u ∏μ²(u)/φ(u) Σ*_{s≠1} ∏μ(s)/φ(s)² · Ỹ_a Ỹ_b.
- With |Ỹ_aỸ_b| ≤ sup Ỹ² ≤ 2s²‖∂_iF‖² + 2(k−1)²F_max²/(p−1)² (pointwise Lipschitz, sup over all a) and
  Σ_{s>D₀} μ²/φ(s)² ≪ 1/D₀, they are
  ≪_k (1/(pD₀)) (s²‖∂_iF‖² + F_max²/p²)/I_k(F) · S₁.
- Summed over p < N^c this is O_F(c²/D₀ + 1/D₀²) = o(1). The paper's claim "they factor through the same differences"
  is **correct**: they factor through Ỹ, which is difference + O(1/p).
- The paper's warning that a bound y_max²/D₀ per prime diverges is also correct: Σ_{D₀<p<N^c} 1/(pD₀) ≍ log log N /
  log log log N → ∞.
- Note that these terms are ≤ C_F(s²/p + 1/p³)·S₁ and can simply be absorbed into the main bound with an F-dependent
  constant.

**Finding A5 (gap, minor, about the F to which the lemma is applied).** Lemma `lem:slice` takes "a smooth symmetric G₀
on ℛ_{k−1}" and smooths "a polynomial maximiser … as in the proof of [May15, Prop 4.2]".
- Maynard's Prop 4.2 proof says only "there is a smooth function F₁". A polynomial restricted to ℛ_{k−1} is smooth
  *on* ℛ_{k−1} but jumps across the slanted face.
- If G₀ is of that kind, G = G₀(·/(1−η)) jumps across Σ_{l≠j}t_l = 1−η. Then F = Gφ is **not** smooth on
  [0,∞)^k, and the pointwise Lipschitz bound fails for shifts in directions i ≠ j near that face. This is exactly the
  failure round 2 found in Pintz's (3.11).
- Fix: require G₀ ∈ C^∞ with compact support inside ℛ_{k−1} (for instance support in {Σu ≤ 1−η'}). This is possible by
  L²-density, since I and every J^{(m)} are L²-continuous on a fixed bounded set (J^{(m)} ≤ I by Cauchy–Schwarz).
  Symmetrising keeps it.
- φ must likewise be smooth on [0,∞) with support in [0,η] (it may be non-zero at 0).
- With that, F = Gφ meets the lemma's hypothesis. One sentence in Lemma `lem:slice`.

**Finding A6 (citation, certain).** Line 295: "Summing as in [May15, Lemma 5.2]". Lemma 5.2 is the S₂^{(m)} expansion,
which is irrelevant here. The summation is [May15, Lemmas 6.1 and 6.2].

**Finding A7 (statement, minor).** The constant c is used in the lemma's statement ("D₀ < p < N^c") but is not
introduced there. The O(1)-per-residue-class error ≪ y_max²R²(log N)^{4k} per prime is not in the statement either.
Summed over p < N^c it is ≪ N^{c+θ−2δ+o(1)} = o(S₁) for c < 1/2. It should appear, or be absorbed, by restricting
c ≤ 1/4 and writing an o(S₁) total.

## 2. The off-diagonal clause in the statement is wrong as written

Line 267 reads: "up to an additional O_F(1/(pD₀)) times the same factor, coming from the off-diagonal terms." Both
natural readings fail.

- **Reading 1: "the same factor" = Σ_n w(n).** The clause then asserts only an additive O_F(S₁/(pD₀)) per prime. That
  is the bound the proof itself (line 300) says diverges when summed: Σ_{p<N^c} 1/(pD₀) → ∞. The lemma would then not
  imply the paragraph after it.
- **Reading 2: "the same factor" = the bracket.** The clause then asserts (1/(pD₀))·(s²/p + 1/p²)·S₁. That is stronger
  than what is proved. 1.7 gives (1/D₀)(s²/p + 1/p³)·S₁, which is O_F(1/D₀) times the bracket, not O_F(1/(pD₀)) times
  it. Reading 2 is not known to be true.

The proof text (line 299: "O_F(1/D₀) times the bound above") is correct. The statement contradicts it.
**Classification: the statement is defective, a gap (not fatal), and must be restated.** Certain.

## 3. Summation over p and i; c ∝ η

- Σ_{D₀<p<N^c} (1/p)(log p/log R)² = (log N^c)²/(2 log²R) + O(c/log R) = c²/(2(θ/2−δ)²) + o(1). Re-derived;
  ≍ c²/(θ/2−δ)² as stated on line 304.
- Σ_{p>D₀} 1/p² ≍ 1/(D₀ log D₀); the true correction (1/p³) is smaller. The off-diagonal total O_F(c²/D₀ + 1/D₀²) and
  the residue-class error are o(1); line 304 omits them, and they should be written "+ o_F(1)".
- For F = Gφ (with A5 fixed):
  - ‖∂_jF‖_∞ = ‖G‖_∞‖φ₀'‖_∞/η;
  - ‖∂_iF‖_∞ = O_{G₀}(1) for i ≠ j;
  - box-vol/I = O_{G₀,φ₀}(1) (A3).
  
  So the proportion is ≤ C_{k,G₀,φ₀}·(c/(θ/2−δ))²·η^{−2} + o_F(1). The admissible c is ≍ η·√margin.
  **The claim c ∝ η is correct**, but only with the box-volume refinement and a main-term constant that does not
  depend on F (A3, A4).
- Order of choices (lines 223–225): θ, δ, G₀, η, F, margin, then c, then N → ∞ (which kills every D₀ term and the
  residue-class error). No circularity; re-checked. The text still lists "G and η"; strictly G₀ precedes η (round 2,
  unchanged, expository).
- Line 217 says "O_F(c²/η² + 1/D₀)". If the constant is O_F, the η is redundant; it should be O_{G₀,φ₀}. Line 221 then
  says "O_F(c)". That is weaker than the c² just proved but true for c < 1. Harmless.

## 4. Corrected statement of the lemma

The replacement below states only what 1.1–1.7 prove. Part (a) is all Theorem B needs. Part (b) gives the c ∝ η remark.

> **Lemma A.1.** Let F : [0,∞)^k → ℝ be smooth with support in ℛ_k and I_k(F) > 0, and let w(n) be Maynard's weights
> built from F, so that y_{r} = F(log r₁/log R, …, log r_k/log R) exactly for r₁⋯r_k squarefree and coprime to W
> [May15, (6.3)], with R = N^{θ/2−δ}. Write S₁ = Σ_{N<n≤2N, n≡ν₀ (W)} w(n) and, for a prime p and 1 ≤ i ≤ k,
> S_{1,p,i} = Σ_{N<n≤2N, n≡ν₀ (W), p | n+h_i} w(n).
>
> (a) There are C_F and N₀(F) such that for N ≥ N₀(F), every prime p > D₀ and every i,
>   S_{1,p,i} ≤ C_F ( (1/p)(log p/log R)² + 1/p³ ) S₁ + C_F R² (log N)^{4k}.
>
> (b) If supp F ⊂ B = ∏_l [0, β_l], then for N ≥ N₀(F) the coefficient of (1/p)(log p/log R)² in (a) may be taken to be
>   C_k ‖∂_iF‖²_∞ (∏_l β_l)/I_k(F) + C_F/D₀,
> with C_k depending only on k.
>
> Consequently, for 0 < c < 1/4,
>   Σ_i Σ_{D₀<p<N^c} S_{1,p,i} ≤ ( C_k (c/(θ/2−δ))² max_i‖∂_iF‖²_∞ (∏β_l)/I_k(F) + o_F(1) ) S₁   as N → ∞.

In the proof, (a) and (b) are 1.1–1.7 above: the exact formula for B(a) in 1.3, the pointwise Lipschitz bound in 1.5,
the box count in 1.6, and the off-diagonal bound in 1.7. For F = Gφ of Lemma `lem:slice` (with A5 applied), take
β_j = η and β_l = 1. Then (∏β)/I = O_{G₀,φ₀}(1), ‖∂_jF‖_∞ ≍ η^{−1}, and the admissible c is proportional to η.

## 5. Checked / not checked

**Checked (re-derived):**
- the n-count and its non-emptiness conditions;
- the h-identity and φ_h(p) = 0;
- the p-freeness of all u, s, a, b;
- the exact formula for B(a), including the inclusion–exclusion (p divides at most one d_l);
- the inversion A(a) = μ(a)y_a/∏φ;
- exactness of y = F (Maynard (6.3));
- the pointwise Lipschitz bound for smooth F on [0,∞)^k;
- the size of the correction term (1/p³ relative);
- the off-diagonal terms against Maynard's Lemma 5.1 estimate;
- the sum Σ(1/p)(log p/log R)²;
- the η-scaling of ‖∂_jF‖, vol and I for F = Gφ;
- the order of choices;
- Maynard's arXiv section numbering;
- Pintz's (3.3), (3.9)–(3.12) as printed.

**Not checked:**
- Lemma 6.1 itself (GGPY Lemma 4);
- BV for λ (round-2 G3, unchanged: a cited input, Pintz Lemma 3, whose proof in the source is "as Vaughan's");
- the rest of the paper beyond the lines named above;
- the Lean development;
- the journal numbering of [May15] against arXiv;
- [May16, Prop 6.1(4)] and [Pin15, Lemma 5] (cited "cf." only).

## Ranked summary

**Fatal:** none.

**Gaps:**
1. **Statement, off-diagonal clause (line 267).** Wrong as written under either reading (§2). Under one reading it is
   the divergent bound the proof warns against; under the other it is unproved. Restate as in §4. Certain.
2. **A2, "y = F up to 1+o(1)" (line 292).** y = F exactly by Maynard's choice (6.3). The stated weaker version would
   not support the argument. One-word fix. Certain.
3. **A5, smoothness of the F of Lemma `lem:slice`.** G₀ must be smooth with compact support inside ℛ_{k−1}, not a
   polynomial restricted to ℛ_{k−1}. Otherwise the pointwise Lipschitz bound fails near the face Σu = 1−η for
   i ≠ j. One sentence. High confidence that this is needed; certain that it can be arranged.
4. **A3/A4, vol(supp F) and "≪_F".** What is proved is a box volume with a k-only constant. This only matters for
   c ∝ η, not for Theorem B.

**Expository:**
- A1: prefactor N/(pW), not N/W.
- A6: "Lemma 5.2" should be Lemmas 6.1–6.2.
- A7: c is undefined in the lemma; the residue-class error is unstated.
- "For l = i and u = 1" should be "for k = 1".
- The 1/p² term is really 1/p³ (harmless).
- Line 304 omits the o_F(1) terms.
- Line 217's O_F(c²/η²) should be O_{G₀,φ₀}.
- "G and η" should be "G₀, then η".

## Verdicts

**(1) Statement.**
- Main term: correct, modulo A3/A4 (box volume, k-only constant).
- The 1/p² term: correct but not sharp (1/p³).
- Off-diagonal clause: defective.

The statement should be replaced by the one in §4.

**(2) Does the sketch prove it?** Yes, in substance, and every step re-derives:
- the diagonalisation with h_i(p) = 1;
- the inversion;
- the inner-sum formula, in fact exact with the explicit correction (1/(p−1))Σ_{l≠i} y_{a·p@l};
- the Lipschitz bound;
- the comparison with S₁;
- the off-diagonal terms.

It does so once A1 (missing 1/p) and A2 ("exactly", not "1+o(1)") are corrected and A5 is imposed on F.

**(3) Summation and c ∝ η.** Correct: proportion ≪ c²/((θ/2−δ)²η²) + o_F(1), so c ≍ η·√margin. This holds with the
box-volume form of the main term. Theorem B itself needs only c > 0 after F is fixed.

**(4) Label for Theorem B.** **Not yet as the text stands. Yes once three mechanical edits are made**, and the
mathematics needs no further derivation:
- replace the lemma statement by §4;
- in the proof, write N/(pW) and "y = F exactly, [May15, (6.3)]", and cite Lemmas 6.1–6.2;
- in Lemma `lem:slice`, require G₀ smooth with compact support inside ℛ_{k−1}.

After that, Theorem B can carry "proved on paper, read by AI instances". The caveat is the one Theorem A shares: the
Bombieri–Vinogradov estimate for λ is a cited input whose source proof is a one-line reference to Vaughan. Recording the
label needs only a check that the edits were applied as written. A further full adversarial read is not needed for the
appendix; one is advisable only if the proof is expanded beyond these edits. It is not a human specialist's reading.
