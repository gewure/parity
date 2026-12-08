import Parity.Barrier

/-!
# The parity barrier, repaired: detection at the true density (B28)

The statement check of 8 Dec 2026 found that `parity_barrier_primes` / `parity_barrier_twins` (Barrier.lean) hold for a
trivial reason: "unbounded mass on primes" is achieved by the sparse weight `1/p` on primes, whose Type-I data are
negligible, so the hypotheses about `λ` do no work. Here detection means *positive density*: prime mass at least
`c x / log x` (twins: `c x / (log x)²`), and procedures are only asked to work on weights with `0 ≤ a ≤ 2`. Sparse
weights can no longer fake detection, and the proof goes through Selberg's (resp. Polymath's) weight. Pair Type-I data
are taken over moduli with `d₁ d₂ ≤ x^θ` (the earlier definition bounded `d₁`, `d₂` separately, so its Chowla hypothesis
failed for `θ ≥ 1/2`).

The barrier theorems take `1/2 ≤ θ` (level at least `√x`): below it the λ/Chowla hypotheses are idle (θ ≤ 0: proved
from density alone by a shift witness; small θ > 0: rough-number witnesses, argued) — statement check of 8 Dec,
`reviews/2026-12-08-lean-statement-check-barrierdense-d596133.md`. We do not prove that the hypotheses are *necessary* (that no other pair of weights separates detection without them);
we believe the parity weights are the essential obstruction (Selberg, Bombieri, Ford–Maynard), which is a literature
statement.
-/

namespace Parity

open ArithmeticFunction
open scoped ArithmeticFunction.Omega

lemma liouville_real_bounds (n : ℕ) : -1 ≤ (liouville n : ℝ) ∧ (liouville n : ℝ) ≤ 1 := by
  by_cases hn : n = 0
  · subst hn; simp
  rw [liouville_apply hn]
  rcases neg_one_pow_eq_or ℤ (Ω n) with h | h <;> rw [h] <;> norm_num

/-- Positive-density prime mass. -/
def DetectsPrimesDensely (a : ℕ → ℝ) : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∃ x₀ : ℕ, ∀ x : ℕ, x₀ ≤ x → c * x / Real.log x ≤ primeMass a x

/-- KNOWN THEOREM (Chebyshev; not formalised here): the primes have positive density relative to `x / log x`. -/
def hyp_chebyshev : Prop := DetectsPrimesDensely (fun _ => 1)

lemma not_detectsPrimesDensely_of_zero {a : ℕ → ℝ} (h : ∀ x, primeMass a x = 0) : ¬ DetectsPrimesDensely a := by
  rintro ⟨c, hc, x₀, hx⟩
  have := hx (max x₀ 3) (le_max_left _ _)
  rw [h] at this
  have h3 : (3 : ℝ) ≤ (max x₀ 3 : ℕ) := by exact_mod_cast le_max_right _ _
  have hlog : 0 < Real.log (max x₀ 3 : ℕ) := Real.log_pos (by linarith)
  have : 0 < c * ((max x₀ 3 : ℕ) : ℝ) / Real.log (max x₀ 3 : ℕ) := by positivity
  linarith

/-- **The parity barrier for primes (repaired).** Given the prime number theorem for `λ` in Type-I form and Chebyshev's
bound, no property invariant under Type-I equivalence decides, for every weight `0 ≤ a ≤ 2`, whether `a` puts
positive-density mass on the primes. -/
theorem parity_barrier_primes_dense {θ : ℝ} (_hθ : 1 / 2 ≤ θ) (h : hyp_liouville_typeI θ) (hC : hyp_chebyshev) :
    ¬ ∃ P : (ℕ → ℝ) → Prop, (∀ a b, TypeIEquiv θ a b → (P a ↔ P b)) ∧
        ∀ a : ℕ → ℝ, (∀ n, 0 ≤ a n ∧ a n ≤ 2) → (P a ↔ DetectsPrimesDensely a) := by
  rintro ⟨P, hinv, hdet⟩
  have h1 : P (fun _ => 1) := (hdet _ (fun _ => ⟨zero_le_one, by norm_num⟩)).mpr hC
  have hb : ∀ n, (0 : ℝ) ≤ 1 + (liouville n : ℝ) ∧ 1 + (liouville n : ℝ) ≤ 2 := fun n => by
    have := liouville_real_bounds n; constructor <;> linarith
  have h2 : P (fun n => 1 + (liouville n : ℝ)) := (hinv _ _ h).mp h1
  exact not_detectsPrimesDensely_of_zero primeMass_selberg ((hdet _ hb).mp h2)

/-- Pair Type-I data over moduli with `d₁ d₂ ≤ D`. -/
def pairTypeIDiff' (a b : ℕ → ℝ) (x D : ℕ) : ℝ :=
  ∑ d₁ ∈ Finset.Icc 1 D, ∑ d₂ ∈ (Finset.Icc 1 D).filter (fun d₂ => d₁ * d₂ ≤ D),
    |∑ n ∈ (Finset.Icc 1 x).filter (fun n => d₁ ∣ n ∧ d₂ ∣ n + 2), (a n - b n)|

def PairTypeIEquiv' (θ : ℝ) (a b : ℕ → ℝ) : Prop :=
  ∀ A : ℝ, 0 < A → ∃ C : ℝ, ∃ x₀ : ℕ, ∀ x : ℕ, x₀ ≤ x →
    pairTypeIDiff' a b x ⌊(x : ℝ) ^ θ⌋₊ ≤ C * x * Real.log x ^ (-A)

/-- OPEN (binary Chowla in progressions, combined moduli up to `x^θ`, arbitrary log-power saving). -/
def hyp_chowla_typeI' (θ : ℝ) : Prop :=
  PairTypeIEquiv' θ (fun _ => 1) (fun n => 1 - (liouville n : ℝ) * liouville (n + 2))

/-- Positive-density twin mass. -/
def DetectsTwinsDensely (a : ℕ → ℝ) : Prop :=
  ∃ c : ℝ, 0 < c ∧ ∃ x₀ : ℕ, ∀ x : ℕ, x₀ ≤ x → c * x / Real.log x ^ 2 ≤ twinMass a x

/-- OPEN (a quantitative twin prime conjecture; implied by Hardy–Littlewood): twin pairs have density `≫ x/(log x)²`. -/
def hyp_twinsDense : Prop := DetectsTwinsDensely (fun _ => 1)

lemma not_detectsTwinsDensely_of_zero {a : ℕ → ℝ} (h : ∀ x, twinMass a x = 0) : ¬ DetectsTwinsDensely a := by
  rintro ⟨c, hc, x₀, hx⟩
  have := hx (max x₀ 3) (le_max_left _ _)
  rw [h] at this
  have h3 : (3 : ℝ) ≤ (max x₀ 3 : ℕ) := by exact_mod_cast le_max_right _ _
  have hlog : 0 < Real.log (max x₀ 3 : ℕ) := Real.log_pos (by linarith)
  have : 0 < c * ((max x₀ 3 : ℕ) : ℝ) / Real.log (max x₀ 3 : ℕ) ^ 2 := by positivity
  linarith

/-- **The parity barrier for twin primes (repaired, conditional).** Under binary Chowla in progressions, if twin pairs
have positive density relative to `x/(log x)²`, then no property invariant under pair Type-I equivalence decides, for
every weight `0 ≤ a ≤ 2`, whether `a` puts positive-density mass on twin pairs. -/
theorem parity_barrier_twins_dense {θ : ℝ} (_hθ : 1 / 2 ≤ θ) (h : hyp_chowla_typeI' θ) (hT : hyp_twinsDense) :
    ¬ ∃ P : (ℕ → ℝ) → Prop, (∀ a b, PairTypeIEquiv' θ a b → (P a ↔ P b)) ∧
        ∀ a : ℕ → ℝ, (∀ n, 0 ≤ a n ∧ a n ≤ 2) → (P a ↔ DetectsTwinsDensely a) := by
  rintro ⟨P, hinv, hdet⟩
  have h1 : P (fun _ => 1) := (hdet _ (fun _ => ⟨zero_le_one, by norm_num⟩)).mpr hT
  have hb : ∀ n, (0 : ℝ) ≤ 1 - (liouville n : ℝ) * liouville (n + 2) ∧
      1 - (liouville n : ℝ) * liouville (n + 2) ≤ 2 := fun n => by
    have h1 := liouville_real_bounds n; have h2 := liouville_real_bounds (n + 2)
    constructor <;> nlinarith [h1.1, h1.2, h2.1, h2.2]
  have h2 : P (fun n => 1 - (liouville n : ℝ) * liouville (n + 2)) := (hinv _ _ h).mp h1
  exact not_detectsTwinsDensely_of_zero twinMass_gap2 ((hdet _ hb).mp h2)

/-- A pair-Type-I-invariant dense twin detector would refute the quantitative twin prime conjecture (under Chowla). -/
theorem twin_detector_refutes_dense {θ : ℝ} (hθ : 1 / 2 ≤ θ) (h : hyp_chowla_typeI' θ)
    (hP : ∃ P : (ℕ → ℝ) → Prop, (∀ a b, PairTypeIEquiv' θ a b → (P a ↔ P b)) ∧
        ∀ a : ℕ → ℝ, (∀ n, 0 ≤ a n ∧ a n ≤ 2) → (P a ↔ DetectsTwinsDensely a)) :
    ¬ hyp_twinsDense := fun hT => parity_barrier_twins_dense hθ h hT hP

/-! ## The gap-2 transform, defined (replaces the tautological `gap2Gen_odd`) -/

/-- `Σ_{1 ≤ n ≤ N} (1 − λ(n)λ(n+2)) z^{Ω n} w^{Ω (n+2)}`. -/
noncomputable def gap2Gen {R : Type*} [CommRing R] (N : ℕ) (z w : R) : R :=
  ∑ n ∈ Finset.Icc 1 N, (1 - (liouville n : R) * liouville (n + 2)) * (z ^ (Ω n) * w ^ (Ω (n + 2)))

theorem gap2Gen_eq {R : Type*} [CommRing R] (N : ℕ) (z w : R) :
    gap2Gen N z w = jointGen N z w - jointGen N (-z) (-w) := by
  unfold gap2Gen jointGen
  rw [← Finset.sum_sub_distrib]
  refine Finset.sum_congr rfl fun n hn => ?_
  have hn0 : n ≠ 0 := by simp only [Finset.mem_Icc] at hn; omega
  exact gap2_weight_mul_pow hn0 z w

/-- The gap-2 fake transform is odd under `(z, w) ↦ (−z, −w)`. -/
theorem gap2Gen_odd' {R : Type*} [CommRing R] (N : ℕ) (z w : R) :
    gap2Gen N (-z) (-w) = -gap2Gen N z w := by
  rw [gap2Gen_eq, gap2Gen_eq, neg_neg, neg_neg]; ring

end Parity
