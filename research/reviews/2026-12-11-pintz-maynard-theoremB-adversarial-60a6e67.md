adversarial reading by a fresh Claude agent of the Theorem B section of research/explore/pintz-maynard/note.md, 2026-12-11

# Referee report: "Theorem B: odd Ω at a rough shift, |d| ≤ 26"

**Reader.** A fresh Claude agent with no session context. This is an AI reading, not a human specialist's.
**What I read.** `prompts/02-adversarial-reading.md`; `research/explore/pintz-maynard/note.md` (the Theorem B section
in full, the earlier sections for context); the scripts in `research/explore/pintz-maynard/scripts/`; and the earlier
review `research/reviews/2026-12-11-pintz-maynard-adversarial.md` was available to me but I did not rely on it. The note
changed on disk while I was reading it. I re-read the Theorem B section afterwards and it had not changed.
**External sources read (by a model).** Pintz arXiv:1004.1065v1, all of it, Theorems 1–10 and §§3–5.
Maynard arXiv:1311.4600, Propositions 4.1–4.3 with the proof of 4.2, Lemmas 6.2–6.3, §8. Polymath 8b
arXiv:1407.4897, Theorem 3.6, Proposition 4.2 with Remark 4.3, Corollary 6.4. Pintz arXiv:1305.6289 §3 (Lemmas 1–2,
roughness for GPY weights).
**Computations (mine, independent of `maynard_Mk.py`).**
- `/tmp/claude-1000/s/969581083879/scratchpad/chk/mk.py` evaluates I_k and J_k exactly for Maynard's ansatz through
  closed-form moment formulas, with no symbolic expansion, and certifies a rational eigenvector.
- `/tmp/claude-1000/s/969581083879/scratchpad/chk/adm.py` checks admissibility and minimal diameters by brute force.
- Both live in the session scratchpad, outside the repository. The author should copy them into
  `scripts/` before any number below is quoted (rule 6).

---

## 1. Statements against each other

- **Theorem B against its criterion.** They agree. Two primes in n + H give d ∈ (H − H)⁺, so |d| ≤ 26 with b = 1. One
  prime n + h_i together with λ(n + h_j) = −1 gives d = h_j − h_i, so |d| ≤ 26. Every element of H is even, so d is even.
- **Theorem B′.** For j at h = 12 the shifts are h_j − h_i = {12, 10, 6, 4, −6, −8, −14}, so max |d| = 14 (script
  adm.py). Case (i), two primes among i ≠ j, gives a gap ≤ 26. Case (ii) has n + h_j prime together with one other
  prime, so b = 1 and d is one of the shifts. Correct.
- **Drift: "Pintz's Theorem 2 … came from a 9-tuple. The same idea works with the λ-position *inside* the tuple."**
  This suggests that putting the λ-position inside the tuple is new. It is not. Pintz's Theorem 4 already does it:
  H′ = H \ {h_j}, Ω(n + h_j) = b, and his §4 sieves all k positions including j. What is new here is the weight
  (Maynard instead of GPY), and only that. (Expository, high confidence.)
- **Missing comparison (expository, but it bears on novelty).** Theorem B is the unconditional version of Pintz's
  *conditional* Theorem 8 at ϑ > 0.516, where C₅(0.516) = 26 with k = 8 and the same H₈. Theorem B′ is likewise his
  Theorem 8′, with C₆(0.516) = 14 (his recipe "choose r = h_j with |r − h_k/2| minimal" gives h_j = 12). The Theorem A
  section makes the analogous remark about Pintz's Theorems 5/7 ("Theorem A is exactly the unconditional version of
  that case"). The Theorem B section should make it too.
- **"H = {0,2,6,8,12,18,20,26}, *the* admissible 8-tuple of minimal diameter 26".** Diameter 26 is minimal: adm.py
  finds no admissible 8-tuple of diameter ≤ 25. But the tuple is not unique. There are three:
  - {0,2,6,8,12,18,20,26};
  - {0,2,6,12,14,20,24,26} (symmetric about 13);
  - {0,6,8,14,18,20,24,26} (the mirror of the first).

  So "the" should be "an". Among all three and all j, 14 is the least possible max |h_j − h_i|, so B′'s 14 is optimal
  *for 8-tuples*. (Expository.)

## 2. The in-tuple criterion and the case analysis (item 1)

f(n) = Σ_{i≠j} 1_P(n+h_i) − (1+λ(n+h_j))/2 takes integer values. Write π = #{i ≠ j : n + h_i prime}.

- π = 0: f ≤ 0.
- π = 1 and λ(n+h_j) = +1: f = 0.
- π = 1 and λ(n+h_j) = −1: f = 1. This is the good case: a prime p = n + h_i, and n + h_j has odd Ω.
- π ≥ 2: f ≥ 1. Two primes among the i ≠ j, so d ∈ H − H and b = 1.
- n + h_j itself prime: then λ = −1. With π = 0, f = 0 and nothing is needed. With π ≥ 1, f ≥ 1. The conclusion holds
  with b = 1, since P⁻(n+h_j) = n + h_j > p^c. This case is harmless, and indeed helpful.

So f(n) > 0 holds exactly in the good cases. **Correct.**

Two small points:

- **Roughness against p^c (expository).** The restriction gives P⁻(n+h_j) > n^c. The conclusion needs P⁻(p+d) > p^c
  with p = n + h_i ≤ n + 26. Since (n+26)^c > n^c, replace c by c/2 in the statement.
- **Ω bound (expository).** The bound is Ω(n+h_j) < log(n+h_j)/(c log n) = 1/c + o(1), not ≤ 1/c. Take C = ⌈1/c⌉.
- Pigeonhole over finitely many (b, d), and "each p comes from at most k values of n", are fine.

## 3. The λ term at a sifted position (item 2)

**Verified, but the one-line sketch hides two things. (Gap in exposition; the claim is true. High confidence.)**

Expand Σ w(n)λ(n+h_j) = Σ_{d,e} λ_d λ_e Σ_n λ(n+h_j) over n ≡ ν₀ (W) with [d_i,e_i] | n + h_i for all i. Put
D = [d_j,e_j] (squarefree, coprime to W) and n + h_j = Dm. Complete multiplicativity gives
λ(n+h_j) = λ(D)λ(m). No coprimality of D and m is needed. Then:

- m runs over one residue class modulo q′ = W·Π_{i≠j}[d_i,e_i]. The class is coprime to q′, because ν₀ + h_j is
  coprime to W and h_j − h_i has no prime factor > D₀.
- m runs over an interval of length ≈ N/D, **not N**. The note does not say this.
- q′ ≤ W R²/D. BV for λ (max over y) at length N/D applies as long as
  W R²/D ≤ (N/D)^{1/2}(log N)^{−B}. That holds because R² = N^{θ−2δ}, θ < ½ and D ≥ 1. Since D ≤ R² < N^{θ}, every
  length N/D exceeds N^{1−θ}, so the log-power saving survives.
- Summing over D with divisor-function weights (Cauchy–Schwarz, trivial bound E ≪ N/(Dq′)) gives
  ≪ N(log N)^{−A}, which is o(S₁).
- Equivalently, use Pintz's (2.2) with **max over all a**, coprime or not, which is how he states it. His Lemma 4 is
  stated "for any r ≤ N", so it already covers r = h_j ∈ H for GPY weights. The all-a form follows from the coprime
  form by the same reduction g = (a, q): Σ_{q≤Q} Σ_{g|q} (BV at length y/g, modulus q/g). Every y/g ≥ y^{1/2}, so
  the total is ≪ y(log y)^{−A+1}.

**What the note should add:**

- the sign λ(D), which is harmless;
- the varying length N/D;
- that "BV for λ" is used either in Pintz's all-residue form (2.2) or through the reduction above;
- that the λ-sum is o(S₁) only for the **unrestricted** weights. On the rough-restricted weights it is
  o(S₁) + O(Σ_{non-rough} w). See §5: the restriction must be removed *before* the λ-term is evaluated, as in
  Pintz's (4.4).

Pintz's Lemma 3 (BV for λ at ϑ = ½) is asserted by him with "its proof runs completely analogously to Theorem 4 of
Vaughan". I did not check Vaughan.

## 4. The requirement and the symmetric reduction (item 3)

- Σ w f = Σ_{i≠j} S₂^{(i)} − ½S₁ − ½Σ wλ(n+h_j).
- With S₂^{(i)}/S₁ → (log R/log N)·J^{(i)}/I = (θ/2 − δ)J^{(i)}/I, positivity needs (θ/2)Σ_{i≠j} J^{(i)}/I > ½.
- For symmetric F, Σ_{i≠j} J^{(i)} = (k−1)J = ((k−1)/k)·M·I. As θ → ½ the requirement becomes M > 2k/(k−1).
  k = 8 gives 16/7 = 2.285714. **Correct.**

Points:

- **Citation (expository).** Maynard's printed Proposition 4.1 states only the **sum** S₂ = Σ_m S₂^{(m)}. The note
  needs each S₂^{(m)} separately, to drop m = j. That is Maynard's Lemma 6.3 and (5.14), or Polymath 8b Theorem 3.5,
  which works position by position. Cite those.
- **Smooth approximation (expository).** The approximation must now preserve Σ_{i≠j} J^{(i)}/I, not Σ_m J^{(m)}/I.
  It does: each J^{(i)} is L²-continuous on the simplex, because (∫F dt_i)² ≤ ∫F² dt_i on a section of length ≤ 1.
  Say so.
- **Numbers.** My independent route reproduces the note's values to all printed digits:
  - M₈ ≥ 2.30862171 (deg 2);
  - M₅ ≥ 2.00274719 (deg 3);
  - M₅ ≥ 2.00402717 (deg 5).

  Higher degree gives more room:
  - deg 3: M₈ ≥ 2.34551917;
  - deg 4: M₈ ≥ 2.35375410;
  - deg 6: M₈ ≥ 2.35510601, so the margin over 16/7 grows from 0.023 to **0.069**.

  For comparison, M₇ ≥ 2.25393494 and M₆ ≥ 2.13841403 at deg 6 (script mk.py).
- **"k = 7 fails" is not shown by a lower bound.** The note argues that M₇ ≥ 2.2200 < 2.333. A lower bound cannot show
  that k = 7 fails. What shows it is Polymath 8b, Corollary 6.4: M_k ≤ (k/(k−1)) log k. That gives
  M₇ ≤ 2.2702 < 7/3 and M₆ ≤ 2.1501 < 2.4, so within the *symmetric* criterion k = 8 is genuinely minimal. Cite it.

## 5. The roughness restriction (item 4)

**Finding R1 (gap, citation error; high confidence).** The note says "Maynard's Proposition 4.2 bounds the loss as
c → 0", and under "To check" that "Maynard's argument makes it o(1) as c → 0". Both are wrong as citations:

- Maynard's Proposition 4.2 says only that if θM_k/2 > ρ then ⌈θM_k/2⌉ of the n + h_i are prime infinitely often. Its
  proof is the S₂ − ρS₁ step plus smooth approximation.
- I found nothing in arXiv:1311.4600 about restricting to n with all n + h_i free of prime factors below n^c.
- The statement does exist elsewhere. For GPY weights it is Pintz [Pin] = arXiv:1002.2899 Lemma 4, quoted as Lemma 5 in
  1004.1065 and as Lemma 2 in 1305.6289, with loss ≪_k η.
- For Maynard-type weights it is **Polymath 8b, Proposition 4.2, eq. (49)**:

  Σ_{n≡b(W)} Π_j |λ_{F_j}(n+h_j)|^{a_j} τ(n+h_j)^{m_j} · 1_{P⁻(n+h_{j₀}) ≤ x^ε} ≪ ε B^{−k} x/W,

  for fixed smooth compactly supported F_j. Polymath's Remark 4.3 draws exactly the consequence wanted: many n with all
  n + h_i free of prime factors below x^ε and at least m primes.
- To use (49), the argument has to run with Polymath's weights ν(n) = (Σ_J c_J Π_i λ_{F_{J,i}}(n+h_i))². Their
  Section 5.1 reproves Maynard's Proposition 4.2 with these weights, so the same M_k is reached. Then:
  - S₁ ≍_F B^{−k}x/W by their Theorem 3.6(i);
  - Cauchy–Schwarz gives ν ≤ (Σc_J²)·Σ_J Π λ²_{F_{J,i}};
  - so Σ_{non-rough} ν ≪_F c·S₁.
- Polymath's proof of Proposition 4.2 is itself partly sketched ("we omit the details"). It is a published result.

**On "the margin is 0.023, so the roughness loss must be shown smaller" (expository; this concern is misframed).** The
order of quantifiers removes the issue:

1. fix F with (θ/2)Σ_{i≠j} J^{(i)}(F)/I(F) ≥ ½ + κ, for some fixed κ > 0;
2. the λ-term is o(S₁);
3. the roughness loss is ≤ k·Σ_{non-rough} w ≤ C_F·c·S₁;
4. choose c < κ/C_F.

So **any** positive margin suffices. The cost is only that c, and hence C, are ineffective in terms of F. The size of
0.023 matters for nothing except how small c ends up.

**Order of operations (expository).** As in Pintz's (4.4):

Σ_{rough} w f ≥ Σ_{all} w f − k·Σ_{non-rough} w.

The asymptotics of Proposition 4.1 and the λ-term are then evaluated on the unrestricted sum. The note's wording
("use Maynard's weights restricted to n …", then "Σ wλ(n+h_j) is o(S₁)") puts the restriction inside the sums being
evaluated. It should be rewritten in the order above.

## 6. Deduction and tuple facts (item 5)

- Admissibility of H₈ (adm.py):
  - mod 2: {0};
  - mod 3: {0, 2};
  - mod 5: {0, 1, 2, 3}, missing 4;
  - mod 7: {0, 1, 2, 4, 5, 6}, missing 3.
- Minimal diameter of an admissible 8-tuple: 26, by brute force. Also 12, 16 and 20 for k = 5, 6, 7, in agreement with
  Pintz's list H₅–H₈ and his remark that these are of minimal diameter.
- B′ with |d| ≤ 14 is optimal among 8-tuples (§1).
- Deduction of B and B′ from the criterion: correct, subject to the c → c/2 and ⌈1/c⌉ points of §2.

## 7. Non-symmetric F and the choice of j (item 6): a substantially better result follows

**Finding V1 (the symmetric reduction is far from optimal; the true criterion is M_{k−1} > 1/θ; confidence:
high for the variational identity, moderately high for the full argument).**

**The sup of the criterion equals M_{k−1} exactly.** Let F be supported on R_k. Fix t_j = s and slice: F_s(u) = F(u, s)
on {u ≥ 0, Σu ≤ 1 − s} ⊂ ℝ^{k−1}. For i ≠ j, the outer integral in J^{(i)} includes t_j, so

J^{(i)}(F) = ∫₀¹ J^{(i)}_{k−1}(F_s) ds  and  I(F) = ∫₀¹ I_{k−1}(F_s) ds.

On a simplex of size σ, J/I scales by σ, because J carries one extra length factor. Hence
Σ_{i≠j} J^{(i)}_{k−1}(F_s) ≤ (1−s)M_{k−1}·I_{k−1}(F_s) ≤ M_{k−1}·I_{k−1}(F_s). Integrating over s:

**Σ_{i≠j} J^{(i)}(F) ≤ M_{k−1}·I(F) for every F.**

Conversely, take F(t) = G(t_{−j})·1_{t_j≤η}, with G near-optimal for M_{k−1} and rescaled to the (1−η)-simplex.
Then Σ_{i≠j} J^{(i)}/I = (1−η)·Σ J(G̃)/I(G̃) → M_{k−1}. So

sup_F Σ_{i≠j} J^{(i)}/I = M_{k−1}.

Smooth this F as in §4.

The symmetric choice is strictly worse, since ((k−1)/k)M_k ≤ M_{k−1}. Numerically:
- k = 8: (7/8)·2.35511 = 2.0607 ≤ M₇ (≥ 2.2539);
- k = 6: (5/6)·2.1384 = 1.782 ≤ M₅.

**Consequence.** At θ → ½ the requirement becomes **M_{k−1} > 2**. Maynard's Proposition 4.3(1) gives M₅ > 2, and his
(8.17) gives M₅ ≥ 2.00116. So **k = 6 suffices**:
- η must satisfy (1−η)M₅ > 2, so η < 5·10⁻⁴ with Maynard's value, or η < 2·10⁻³ with M₅ ≥ 2.00403 (mk.py, deg 5).
- Position j is still sieved, at level R^η, so the roughness bound (49) applies at j₀ = j with a constant depending on
  the fixed F, hence on η. Choose c after η.
- H must be an admissible 6-tuple, because all six positions are sieved and ν₀ + h_j must be coprime to W. The unique
  one of minimal diameter is H₆ = {0,4,6,10,12,16} (adm.py).

This gives, at the same level of rigour as the note's Theorem B:

- **|d| ≤ 16** in place of 26. For every j the shifts and the in-tuple gaps lie in [−16, 16].
- **B′ with j at h = 6 or 10:** either the conclusion holds with d ∈ {6, 2, −4, −6, −10} (resp. {10, 6, 4, −2, −6}),
  so |d| ≤ 10, or lim inf (p_{n+1} − p_n) ≤ 16. That replaces 14 or 26. Pintz had 18 or 30.
- This is the unconditional version of Pintz's conditional Theorem 8/8′ at ϑ > 0.584 (C₅ = 16, C₆ = 10, k = 6).
- **The method cannot go further.** k = 5 would need M₄ > 2, but M₄ ≤ (4/3) log 4 = 1.848 (Polymath Cor. 6.4).

**Caveats on V1.**
1. It uses F concentrated near t_j = 0, so the roughness constant at position j is large. This is legitimate for fixed
   F, but it makes c tiny and ineffective.
2. It rests on Polymath Proposition 4.2 holding with F-dependent constants for F_{J,j} supported in [0, η]. Its
   statement allows any fixed smooth compactly supported functions.
3. This is my derivation, read by no one else. It needs the same independent reading as the note before it is used.

**Choice of j.** For the symmetric criterion j does not matter. For V1 it matters only for B′ (§above). For 8-tuples
the note's j = 12 is optimal (§1).

## 8. What is not said

- That the roughness restriction is removed before the main terms are evaluated (§5).
- Which weights are used: Maynard's λ_d, for which no roughness lemma is cited, or Polymath's ν, for which one is
  (§5).
- That J^{(i)} must be taken position by position (§4).
- That the λ-progressions have varying length N/D (§3).
- That Theorem B and B′ are Pintz's conditional Theorems 8/8′ made unconditional (§1).

---

## Ranked summary

**Fatal.** None. Every statement of the Theorem B section, Theorem B (|d| ≤ 26) and Theorem B′ (|d| ≤ 14 or gap ≤ 26),
is true, given the cited results (Maynard Prop. 4.1 and Lemma 6.3, Polymath Prop. 4.2, BV for λ).

**Gaps.**
1. **R1. Wrong citation for the roughness loss.** Maynard's Proposition 4.2 contains no such statement. The correct
   source is Polymath 8b Proposition 4.2 (49) with Remark 4.3, using Polymath's form of the weights, or a proof of the
   analogue of Pintz's [Pin] Lemma 4 for Maynard's λ_d.
2. **λ-term sketch.** It omits the varying length N/D and which form of BV for λ is used (all-residue (2.2), or the
   coprime form plus the g-reduction). The claim is true (§3). Pintz's Lemma 3 rests on an unverified "analogous to
   Vaughan".
3. **Per-position S₂^{(m)}.** Cite Maynard's Lemma 6.3, not Proposition 4.1, and state that the smoothing preserves
   Σ_{i≠j} J^{(i)}/I.

**Substantive improvement (not an error in the note; it changes what the note should claim).**
- **V1.** The optimum of the note's own criterion over non-symmetric F is exactly M_{k−1}. The criterion is therefore
  M_{k−1} > 2, met at k = 6 by Maynard's M₅ > 2. This gives |d| ≤ 16 with H₆ = {0,4,6,10,12,16}, and B′ with
  |d| ≤ 10 or gap ≤ 16. The method cannot reach k = 5, since M₄ ≤ 1.848.
- This is my own derivation. It needs an independent reading before the author adopts it.

**Expository.**
1. "The λ-position inside the tuple" is not new: Pintz's Theorem 4 already does it.
2. Say that B and B′ are the unconditional versions of Pintz's Theorems 8/8′ at ϑ > 0.516.
3. "The admissible 8-tuple of minimal diameter" should be "an": there are three.
4. "M₇ ≥ 2.2200 < 2.333" does not show that k = 7 fails. Polymath Cor. 6.4 (M₇ ≤ 2.2702) does.
5. The margin concern is misframed: any κ > 0 suffices, since c is chosen after F. In any case deg 6 gives
   M₈ ≥ 2.35511, a margin of 0.069.
6. c → c/2 for P⁻(p+d) > p^c, and C = ⌈1/c⌉.
7. Restate the argument in Pintz's order: unrestricted sums first, then subtract the non-rough part.

**What I did not check.**
- Vaughan's proof, or any written proof of BV for λ in the all-residue form. I derived it from the coprime form.
- The omitted details of Polymath's Proposition 4.2.
- Pintz's [Pin] arXiv:1002.2899 itself. I read only its lemma as quoted in 1004.1065 and 1305.6289.
- I did not run `maynard_Mk.py` for k ≥ 8. All my M_k values come from my own script mk.py, by a different route.

**Verdict.** Theorem B and B′ are correct as stated, at the level of a sketch, once R1 is replaced by the correct
citation. The section undersells its own method: with a non-symmetric weight concentrated near t_j = 0, the same
criterion gives |d| ≤ 16 (6-tuple) and "|d| ≤ 10 or lim inf gap ≤ 16". If that holds up under an independent reading,
it, not 26, is the statement to record. It would be the unconditional form of Pintz's conditional Theorem 8 at
ϑ > 0.584. Novelty is not assessed here (rule 12).
