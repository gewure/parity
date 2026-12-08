# Lean statement check (prompt 08): the theorems cited in `research/paper-map/main.tex`

- **Revision checked:** `1a2910d` (HEAD; working tree differs only in `research/paper-map/main.pdf`).
- **Reader:** a fresh model instance (Claude, subagent), no session context beyond the files; 8 Dec 2026.
  Not a human reader. It did not see the formaliser's reasoning, only the files.
- **Scope:** every theorem in Appendix "Formal statements" of `main.tex` and every `\Lean` / `\LeanH` label in the
  text; the STATUS.md rows marked "pending" for those theorems (rows for `invGamma_bounds`, `eulerH_bounds`,
  `selberg_ambiguity_negligible_of_eulerH`, `detectsTwins_one_iff` included as part of the chains).
  Not in scope: `LocalFactor.lean` (`localRatio_eq`, `local_mean_one`; not cited in the paper), `FIConditions.lean`.
- **Build:** `lake build` at `1a2910d` succeeds; every theorem listed below prints
  `[propext, Classical.choice, Quot.sound]`.
- **Method:** definitions first (`Statement`, `Spectrum`, `Hypotheses`, `HalfPlane`, `Barrier`, `LeeYang`, `Trinity`,
  `Alternating`, `DigitPoly`; Mathlib `liouville`, `cardFactors`, `Complex.Gamma`, `tprod`, `Nat.digits`), then each
  statement against (a) its STATUS.md row and (b) the paper's sentence. Sources for `hyp_selbergDelange` were NOT
  opened (Tenenbaum); that hypothesis is compared with the reader's recollection of the theorem only, so it remains
  unchecked in the sense of prompt 08.

## Headline

**`parity_barrier_primes`, `parity_barrier_twins` and `twin_detector_refutes` do not say what the paper says.** Their
hypotheses (PNT for λ; binary Chowla in progressions) are idle: the conclusions hold without them, for reasons that
have nothing to do with parity. `DetectsPrimes a` ("unbounded prime mass") is not robust under Type-I equivalence at
tolerance `x (log x)^{-A}`: the sequence `a_p = 1/p` on primes (0 elsewhere) has unbounded prime mass
(Σ 1/p diverges) but its Type-I data differ from those of the zero sequence by at most
`⌊x^θ⌋ (1 + log x) ≤ x (log x)^{-A}` for θ < 1. So any Type-I-invariant `P` must give `a` and `0` the same answer,
and no `P` can agree with `DetectsPrimes`, whatever λ does. This was **checked in Lean**
(`parity_barrier_primes_unconditional`, below; builds on the project at `1a2910d`, axioms
`[propext, Classical.choice, Quot.sound]`). For θ ≥ 1 `hyp_liouville_typeI θ` is false (see below), so the
hypothesis is idle in the whole range where it can hold.

The twin version has the same defect (argued on paper here, not formalised): under the twin prime conjecture take
`a_n = 1/twinCount(n)` on lower twin members, 0 elsewhere. Its twin mass up to `x` is the harmonic number
`H_{twinCount x}` → ∞, its total mass is ≤ 1 + log x, so `pairTypeIDiff a 0 x ⌊x^θ⌋ ≤ x^{2θ}(1 + log x) ≤ x (log x)^{-A}`
for θ < 1/2. So `parity_barrier_twins` holds for θ < 1/2 **from the twin prime conjecture alone**, and
`twin_detector_refutes` holds for θ < 1/2 with no Chowla hypothesis. For θ ≥ 1/2, `hyp_chowla_typeI θ` is false
(see below). Chowla is idle throughout.

Consequence for the paper: "for twins the barrier is a theorem *under Chowla* [Lean, assuming binary Chowla in
progressions]", "(In Lean: `twin_detector_refutes` under Chowla alone; …)" and the appendix item "`parity_barrier_primes`
(the prime number theorem for λ, as a hypothesis): no procedure invariant under sieve data detects primes" all
attribute to Lean a parity-barrier theorem that the Lean statements do not contain. Under the crank check of
AGENTS.md this is the expected kind of error: a definition (`DetectsPrimes`/`DetectsTwins`) that makes the conclusion
true for a trivial reason.

**Suggested correction (Lean).** Make "detection" a promise problem at the scale of the true count, so that the
`d = 1` term of the Type-I data rules out the sparse trick:

```lean
/-- `a` has prime mass of the order of π(x). -/
def HasPrimeMass (a : ℕ → ℝ) : Prop :=
  ∃ c > 0, ∃ x₀ : ℕ, ∀ x ≥ x₀, c * x / Real.log x ≤ primeMass a x
/-- No Type-I-invariant property separates nonnegative sequences bounded by 2 with prime mass ≍ x/log x
from those with prime mass 0. -/
theorem parity_barrier_primes' {θ : ℝ} (h : hyp_liouville_typeI θ) :
    ¬ ∃ P : (ℕ → ℝ) → Prop, (∀ a b, TypeIEquiv θ a b → (P a ↔ P b)) ∧
      (∀ a, (∀ n, 0 ≤ a n ∧ a n ≤ 2) → HasPrimeMass a → P a) ∧
      (∀ a, (∀ n, 0 ≤ a n ∧ a n ≤ 2) → (∀ x, primeMass a x = 0) → ¬ P a)
```
(the proof needs a Chebyshev lower bound for the constant weight 1, and Selberg's 1 + λ as before; the twin
version needs `c x/(log x)²` lower bound for twins as its hypothesis in place of `TwinPrimeConjecture`, i.e. a
Hardy–Littlewood-type lower bound, which is what a barrier statement for twins actually has to assume). Whether the
corrected statement still has a trivial proof was not settled here; the sparse counterexample no longer works,
because the `d = 1` Type-I sum already sees a prime mass of size `x/log x > x(log x)^{-A}`.

**Suggested correction (text), until then.** "In Lean: a model in which a 'detector' must recognise unbounded mass on
primes; in that model no Type-I-invariant detector exists, but for a trivial reason (sparse weights), so the Lean
theorem does not capture the parity barrier and its hypothesis is not used." Better: drop the `\Lean`/`\LeanH` labels
on the barrier sentences and mark them `\lit` (Selberg) / `\here` until the corrected statement is proved.

## Further statement-level findings on the hypotheses

1. **`hyp_liouville_typeI θ` is false for θ ≥ 1** (for d ∈ (x/2, x], the congruence sum of λ over n ≤ x, d | n is λ(d),
   so the Type-I distance is ≥ x/2 − 1). True for θ < 1 as STATUS says (PNT with classical error), and trivially true
   for θ < 0 (empty sum). The theorems quantify θ freely; harmless but worth a docstring line.
2. **`hyp_chowla_typeI θ` is provably true for θ < 0** (⌊x^θ⌋ = 0 for x ≥ 2, empty sum), **is plain binary Chowla with
   log-power saving at θ = 0**, and **is false for θ ≥ 1/2**: the moduli are `d₁, d₂ ≤ x^θ` separately, so the
   combined modulus `d₁d₂` reaches `x^{2θ}`; at θ = 1/2 there are ≫ x coprime odd pairs with `d₁d₂ ∈ (0.9x, x]`, whose
   progression in [1, x] has exactly one element for a positive proportion of them, each contributing |λλ| = 1, so
   the pair Type-I distance is ≫ x. (Argued, not formalised.) STATUS and the docstring say "level x^θ"; the level of
   the pair data is `x^{2θ}`, and the believed range is θ < 1/2.
3. **`hyp_selbergDelange`**: definitions agree with the theorem as the reader recalls it (Tenenbaum II.6, Ω-version,
   |z| ≤ R < 2): `gen` sums n ∈ [1, x]; `sdConst z = H(z)/Γ(z)` with `H(z) = ∏_p (1 − 1/p)^z (1 − z/p)^{-1}`; the cpow
   base `log x > 0` (x ≥ 3) is a positive real, so the principal branch is the intended one; Mathlib's `Γ(−m) = 0`
   and `0⁻¹ = 0` make `(Γ z)⁻¹` the entire function 1/Γ. Spot checks: z = 0 (gen = 1, main term 0, error bound
   C x/log² x: fine), z = −1 (main term 0, requires Σλ ≪ x/log³ x: true), z = 1 (gen = x exactly, main term x).
   The `tprod` is genuinely multipliable for ‖z‖ < 2 (the proof of `eulerH_bounds` produces a `HasProd`), so the
   junk-value trap does not bite — but note that the *statement* of `eulerH_bounds` would also be true with the junk
   value 1, so it does not by itself certify multipliability. Not compared with the source: still unchecked per
   prompt 08.

## Table

| theorem | verdict | one-line reason |
|---|---|---|
| `twinPrimeConjecture_iff_countUnbounded` | MATCHES | TPC ⟺ ∀B ∃N, B ≤ #{1 ≤ n ≤ N : n, n+2 prime}; exactly the appendix sentence. |
| `twinPrimeConjecture_of_twinAsymp` | MATCHES | `hyp_twinAsymp` = ∃C>0, twinCount(x)·log²x/x → C (x ∈ ℕ); HL with free positive constant ⟹ TPC. |
| `jointCount_one_one` | MATCHES WITH CAVEAT | T(1,1) = twinCount is exact; "coefficient of z¹w¹ in G_x" is by the definition of `jointCount`, no Lean theorem links `jointCount` to coefficients of `jointGen`. |
| `selbergGen_eq` | MATCHES | Σ_{1≤n≤N}(1+λ(n))z^Ω(n) = gen(z)+gen(−z) in any commutative ring. |
| `selbergGen_even` | MATCHES | selbergGen(−z) = selbergGen(z); the fake is even. No STATUS.md row exists for it (add one). |
| `gap2Gen_odd` | MISMATCH | Lean: J(−z,−w) − J(z,w) = −(J(z,w) − J(−z,−w)) — a tautology true for any function J; it never mentions the gap-2 weight. The paper's "for pairs the fake is G(z,w)−G(−z,−w), odd under the double rotation" needs a summed identity: define `gap2Gen N z w := ∑ n ∈ Icc 1 N, (1 − λ n λ(n+2)) z^Ω(n) w^Ω(n+2)`, prove `gap2Gen N z w = jointGen N z w − jointGen N (−z) (−w)` (from `gap2_weight_mul_pow`) and `gap2Gen N (−z) (−w) = −gap2Gen N z w`. No STATUS row exists. |
| `boundary_coeff_two` | MATCHES WITH CAVEAT | Lean: T(2,0) − T(1,1) + T(0,2) = −twinCount (true); that this alternating sum *is* [z²]G_N(z,−z) is an unformalised (correct) unfolding. |
| `norm_selbergGen_sub_of_re_eq_zero` | MATCHES WITH CAVEAT | With `selbergGen_eq` it is Fact P1(a) |gen(iy)| = |gen(−iy)|; the direct form is `norm_gen_neg_of_re_eq_zero`, which the appendix should cite. "every x": x ∈ ℕ (gen_x = gen_⌊x⌋). |
| `selberg_ambiguity_negligible_compact` | MATCHES WITH CAVEAT | Compact K ⊂ {Re z ≥ σ₀ > 0, ‖z‖ ≤ R < 2} (every compact subset of the open right half-disc qualifies); conclusion ∀ε eventually ‖gen(−z)‖ ≤ ε‖gen(z)‖ uniformly — the ratio statement in multiplicative form (does not itself assert gen_x(z) ≠ 0). Conditional on `hyp_selbergDelange`, source not read. |
| `selberg_ambiguity_dominant_compact` | MATCHES WITH CAVEAT | Same on {Re z ≤ −σ₀, ‖z‖ ≤ R}: ‖gen(z)‖ ≤ ε‖gen(−z)‖. Paper's "on the left half-plane the ratio tends to ∞" must carry the same "compact, inside |z|<2" qualifier; inequality form is the right one since gen_x(z) can vanish near z = −1. |
| `invGamma_bounds` (pending row) | MATCHES | compact K, Re z ≥ σ₀ > 0: ∃g>0, g ≤ ‖1/Γ(z)‖ on K, and ‖1/Γ(−z)‖ bounded on K. |
| `eulerH_bounds` (pending row) | MATCHES WITH CAVEAT | Adds 0 ≤ R (harmless, absent from STATUS row). Statement would also hold for the junk `tprod` value 1; multipliability is established in the proof, not the statement. |
| `selberg_ambiguity_negligible_of_eulerH` (pending row) | MATCHES | As STATUS row 40. |
| `parity_barrier_primes` | MISMATCH | Hypothesis `hyp_liouville_typeI` is idle: the conclusion is provable without it for every θ < 1 (Lean proof below), and the hypothesis is false for θ ≥ 1. "Detects primes" = unbounded prime mass, defeated by sparse weights 1/p. Does not formalise the parity barrier; see corrected statement above. |
| `parity_barrier_twins` | MISMATCH | Chowla idle: for θ < 1/2 the conclusion follows from TPC alone (weights 1/twinCount(n) on twins); for θ ≥ 1/2 `hyp_chowla_typeI θ` is false. Same definitional defect (`DetectsTwins` = unbounded twin mass). |
| `twin_detector_refutes` | MISMATCH | Same: for θ < 1/2 true without Chowla; the paper's "under Chowla alone" attributes to Chowla work it does not do. |
| `detectsTwins_one_iff` (pending row) | MATCHES | twin mass of weight 1 unbounded ⟺ TPC. |
| `selbergGen_imAxis` | MATCHES | selbergGen_N(iy) = 2 Re gen_N(iy) (as a complex number), y real. |
| `selbergGen_zero_of_sign_change` | MATCHES | a ≤ b, Re gen(ia)·Re gen(ib) ≤ 0 ⟹ ∃y ∈ [a,b], selbergGen(iy) = 0 ("every sign change is a zero"). |
| `inv_Gamma_eq_zero_of_norm_one` | MATCHES | ‖z‖ = 1 ⟹ ((Γ z)⁻¹ = 0 ⟺ z = −1); Mathlib's Γ(pole)=0 and 0⁻¹=0 coincide with the entire 1/Γ. |
| `inv_Gamma_root_of_unity` | MATCHES | z^k = 1, k > 0 ⟹ same. The paper's "only λ-fakes are invisible to sieve data" is `\here`, not Lean (correctly labelled). |
| `alt_finrank_ker_mod_two` (and `'`) | MATCHES | Any field, finite dim, B x x = 0 ∀x ⟹ dim ker B ≡ dim V (mod 2), i.e. even rank. Selmer link is `\lit`, not Lean. |
| `digitPoly_eval` | MATCHES | f_n(b) = n for the base-b digit polynomial (any b). |
| `digitPoly_add_two`, `derivative_digitPoly_add_two` | MATCHES | 1 < b and n mod b + 2 < b ("no carry") ⟹ f_{n+2} = f_n + 2, equal derivatives. |
| `digitPoly_mul_sub_dvd` | MATCHES WITH CAVEAT | Lean: (T − b) ∣ f_m f_n − f_{mn} (immediate from evaluation at b). The paper's "whose coefficients are the carries" is not formalised. |

Text-level items without an appendix entry:
- Fact P1(c) "the prime count is gen′_x(0) … the fake's slope at 0 is zero [Lean]": Lean has `gen_coeff_one`
  (#{n ≤ N : Ω(n)=1} = π(N)), `selberg_coeff_one`, `selbergGen_even`; the derivative is not formalised (correct
  by unfolding). Cite `gen_coeff_one`, `selberg_coeff_one` in the appendix.
- §plane "the coefficient of z¹ in gen_x counts primes; of z¹w¹ in G_x counts twin pairs [Lean]": same caveat as
  `jointCount_one_one`.
- STATUS.md has no rows for `selbergGen_even` and `gap2Gen_odd`, both cited in the paper.

## The Lean check of the primes finding

Builds with `lake env lean` against the project at `1a2910d`;
`#print axioms Parity.parity_barrier_primes_unconditional` → `[propext, Classical.choice, Quot.sound]`.
Not added to the repository (the reader edits nothing but this report); the formaliser may adopt it as a regression
test that any corrected barrier statement must *fail* to admit.

```lean
import Parity.Barrier
open Filter Asymptotics ArithmeticFunction

namespace Parity

noncomputable def recipPrimes : ℕ → ℝ := Set.indicator {p | p.Prime} (fun n : ℕ => (1 : ℝ) / n)

lemma recipPrimes_nonneg (n : ℕ) : 0 ≤ recipPrimes n := by
  unfold recipPrimes; exact Set.indicator_nonneg (fun _ _ => by positivity) _

lemma recipPrimes_le (n : ℕ) : recipPrimes n ≤ (1 : ℝ) / n := by
  unfold recipPrimes; exact Set.indicator_le_self' (fun _ _ => by positivity) _

lemma primeMass_recip (x : ℕ) : primeMass recipPrimes x = ∑ n ∈ Finset.range (x + 1), recipPrimes n := by
  unfold primeMass
  rw [Finset.sum_filter]
  rw [Finset.range_eq_Ico, Finset.sum_eq_sum_Ico_succ_bot (by omega)]
  simp only [recipPrimes, Set.indicator, Set.mem_ofPred_eq, Nat.not_prime_zero, ite_false, zero_add]
  rw [show Finset.Ico 1 (x + 1) = Finset.Icc 1 x from rfl]
  refine Finset.sum_congr rfl fun n _ => ?_
  split_ifs <;> rfl

lemma detects_recip : DetectsPrimes recipPrimes := by
  intro B
  have h := (not_summable_iff_tendsto_nat_atTop_of_nonneg recipPrimes_nonneg).mp
    not_summable_one_div_on_primes
  obtain ⟨n, hn⟩ := (h.eventually_ge_atTop B).exists
  refine ⟨n, ?_⟩
  rw [primeMass_recip]
  refine hn.trans ?_
  apply Finset.sum_le_sum_of_subset_of_nonneg
  · intro i; simp; omega
  · intro i _ _; exact recipPrimes_nonneg i

lemma not_detects_zero : ¬ DetectsPrimes (fun _ => 0) := by
  intro h; obtain ⟨x, hx⟩ := h 1; simp [primeMass] at hx; linarith

lemma typeIDiff_recip_le (x D : ℕ) :
    typeIDiff recipPrimes (fun _ => 0) x D ≤ D * (1 + Real.log x) := by
  unfold typeIDiff
  have : ∀ d ∈ Finset.Icc 1 D,
      |∑ n ∈ (Finset.Icc 1 x).filter (d ∣ ·), (recipPrimes n - 0)| ≤ 1 + Real.log x := by
    intro d _
    rw [abs_of_nonneg (Finset.sum_nonneg fun n _ => by simpa using recipPrimes_nonneg n)]
    calc ∑ n ∈ (Finset.Icc 1 x).filter (d ∣ ·), (recipPrimes n - 0)
        ≤ ∑ n ∈ Finset.Icc 1 x, (recipPrimes n - 0) :=
          Finset.sum_le_sum_of_subset_of_nonneg (Finset.filter_subset _ _)
            (fun n _ _ => by simpa using recipPrimes_nonneg n)
      _ ≤ ∑ n ∈ Finset.Icc 1 x, ((n : ℝ))⁻¹ :=
          Finset.sum_le_sum fun n _ => by simpa using recipPrimes_le n
      _ = harmonic x := by simp [harmonic_eq_sum_Icc]
      _ ≤ 1 + Real.log x := harmonic_le_one_add_log x
  calc _ ≤ ∑ d ∈ Finset.Icc 1 D, (1 + Real.log x) := Finset.sum_le_sum this
    _ = D * (1 + Real.log x) := by simp; ring

lemma typeIEquiv_recip {θ : ℝ} (hθ : θ < 1) : TypeIEquiv θ recipPrimes (fun _ => 0) := by
  intro A hA
  have ho := isLittleO_log_rpow_rpow_atTop (A + 1) (by linarith : (0 : ℝ) < 1 - θ)
  have hev := (ho.def (by norm_num : (0 : ℝ) < 1 / 2)).natCast_atTop
  obtain ⟨x₁, hx₁⟩ := eventually_atTop.mp hev
  refine ⟨1, max x₁ 3, fun x hx => ?_⟩
  have hx3 : (3 : ℝ) ≤ x := by exact_mod_cast le_of_max_le_right hx
  have hxpos : (0 : ℝ) < x := by linarith
  have hL1 : 1 ≤ Real.log x := by
    rw [Real.le_log_iff_exp_le hxpos]; linarith [Real.exp_one_lt_d9]
  have hLpos : 0 < Real.log x := by linarith
  have h1 := hx₁ x (le_of_max_le_left hx)
  rw [Real.norm_of_nonneg (Real.rpow_nonneg hLpos.le _),
    Real.norm_of_nonneg (Real.rpow_nonneg hxpos.le _)] at h1
  have hD : ((⌊(x : ℝ) ^ θ⌋₊ : ℕ) : ℝ) ≤ (x : ℝ) ^ θ := Nat.floor_le (Real.rpow_nonneg hxpos.le _)
  refine (typeIDiff_recip_le x _).trans ?_
  -- x^θ (1 + L) ≤ x^θ · 2 L ≤ x^θ · L^{-A} · 2 L^{A+1} ≤ x^θ · L^{-A} · x^{1-θ} = x L^{-A}
  have hsplit : Real.log x ^ (A + 1) = Real.log x ^ A * Real.log x := by
    rw [Real.rpow_add hLpos, Real.rpow_one]
  have hinv : Real.log x ^ (-A) * Real.log x ^ A = 1 := by
    rw [← Real.rpow_add hLpos]; simp
  have hxx : (x : ℝ) ^ θ * (x : ℝ) ^ (1 - θ) = x := by
    rw [← Real.rpow_add hxpos]; simp
  have hLA : 0 < Real.log x ^ (-A) := Real.rpow_pos_of_pos hLpos _
  have hxθ : 0 ≤ (x : ℝ) ^ θ := Real.rpow_nonneg hxpos.le _
  calc ((⌊(x : ℝ) ^ θ⌋₊ : ℕ) : ℝ) * (1 + Real.log x)
      ≤ (x : ℝ) ^ θ * (2 * Real.log x) := by gcongr; linarith
    _ = (x : ℝ) ^ θ * Real.log x ^ (-A) * (2 * Real.log x ^ (A + 1)) := by
        rw [hsplit]; linear_combination (2 * (x:ℝ) ^ θ * Real.log x) * hinv.symm
    _ ≤ (x : ℝ) ^ θ * Real.log x ^ (-A) * (x : ℝ) ^ (1 - θ) := by
        gcongr; linarith
    _ = 1 * x * Real.log x ^ (-A) := by
        calc _ = ((x : ℝ) ^ θ * (x : ℝ) ^ (1 - θ)) * Real.log x ^ (-A) := by ring
          _ = _ := by rw [hxx]; ring

/-- `parity_barrier_primes` WITHOUT `hyp_liouville_typeI`, for every `θ < 1`. -/
theorem parity_barrier_primes_unconditional {θ : ℝ} (hθ : θ < 1) :
    ¬ ∃ P : (ℕ → ℝ) → Prop, (∀ a b, TypeIEquiv θ a b → (P a ↔ P b)) ∧
        ∀ a : ℕ → ℝ, (∀ n, 0 ≤ a n) → (P a ↔ DetectsPrimes a) := by
  rintro ⟨P, hinv, hdet⟩
  have h1 : P recipPrimes := (hdet _ recipPrimes_nonneg).mpr detects_recip
  have h2 : P (fun _ => 0) := (hinv _ _ (typeIEquiv_recip hθ)).mp h1
  exact not_detects_zero ((hdet _ (fun _ => le_refl 0)).mp h2)

end Parity
```

## What was not checked

- `hyp_selbergDelange` against Tenenbaum with the source open (prompt 08 requires it; still pending).
- The falsity of `hyp_chowla_typeI θ` for θ ≥ 1/2 and the TPC-only proof of the twin barrier are argued above, not
  formalised.
- Whether the suggested corrected barrier statement is non-trivial (i.e. genuinely needs PNT for λ) was not proved.
- Proofs were not read for correctness (the compiler's job); only statements and definitions.

## Handling (per prompt 08)

The three MISMATCH rows for `Barrier.lean` change what the paper and KNOWLEDGE.md (§1 lines ~254–262, "now a Lean
theorem … `Barrier.lean` appears to be the first") claim; they belong in `ERRATA.md` against the formalisation
(definitions `DetectsPrimes`/`DetectsTwins`) and the paper's barrier sentences and appendix. `gap2Gen_odd` is an
erratum against the formalisation (statement is a tautology). Recording these is for the session owner; this reader
edited nothing else.
