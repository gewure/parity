import Parity.Multiples

/-!
# The two-scale rough fake: the exact (non-analytic) skeleton (paper-joint-barrier)

`rough y n` : every prime factor of `n` exceeds `y` (so `1` is rough). For thresholds `y₂ ≤ y₁` and `α ∈ [0,1]`,
`w n = 1 + λ(n)·[rough y₁ n] − α·λ(n)·[rough y₂ n ∧ ¬ rough y₁ n]`.

Proved here: `0 ≤ w ≤ 2`; `w p = 0` for primes `p > y₁`; the global sign identity
`Σ_{n ≤ x} w(n)λ(n) = Σ λ(n) + R₁ − α(R₂ − R₁)` (`R_y` = number of `y`-rough `n ≤ x`), hence exact preservation of
`Σ λ` for `α = R₁/(R₂ − R₁)`; and the reduction of sieve data: the sum of `λ·[rough y]` over multiples of `d` is `0` if
`d` has a prime factor `≤ y`, and `λ(d)·Σ_{m ≤ x/d} λ(m)[rough y m]` otherwise. The analytic decay of the latter sum
(Buchstab-type) is NOT proved here.
-/

namespace Parity

open ArithmeticFunction
open scoped ArithmeticFunction.Omega ArithmeticFunction.Moebius

def rough (y n : ℕ) : Prop := ∀ p ∈ n.primeFactors, y < p

instance (y n : ℕ) : Decidable (rough y n) := by unfold rough; infer_instance

lemma rough_mono {y₂ y₁ n : ℕ} (h : y₂ ≤ y₁) (hn : rough y₁ n) : rough y₂ n :=
  fun p hp => lt_of_le_of_lt h (hn p hp)

lemma rough_mul {y a b : ℕ} (ha : a ≠ 0) (hb : b ≠ 0) : rough y (a * b) ↔ rough y a ∧ rough y b := by
  unfold rough
  rw [Nat.primeFactors_mul ha hb]
  constructor
  · intro h; exact ⟨fun p hp => h p (Finset.mem_union_left _ hp), fun p hp => h p (Finset.mem_union_right _ hp)⟩
  · rintro ⟨h1, h2⟩ p hp
    rcases Finset.mem_union.mp hp with hp | hp
    · exact h1 p hp
    · exact h2 p hp

noncomputable def twoScale (y₁ y₂ : ℕ) (α : ℝ) (n : ℕ) : ℝ :=
  1 + (liouville n : ℝ) * (if rough y₁ n then 1 else 0)
    - α * (liouville n : ℝ) * (if rough y₂ n ∧ ¬ rough y₁ n then 1 else 0)

lemma liouville_real_abs_le (n : ℕ) : |(liouville n : ℝ)| ≤ 1 := by
  by_cases hn : n = 0
  · subst hn; simp
  rw [liouville_apply hn]
  rcases neg_one_pow_eq_or ℤ (Ω n) with h | h <;> rw [h] <;> norm_num

theorem twoScale_bounds (y₁ y₂ : ℕ) {α : ℝ} (h0 : 0 ≤ α) (h1 : α ≤ 1) (n : ℕ) :
    0 ≤ twoScale y₁ y₂ α n ∧ twoScale y₁ y₂ α n ≤ 2 := by
  unfold twoScale
  have hl := liouville_real_abs_le n
  rw [abs_le] at hl
  by_cases hr : rough y₁ n
  · simp only [hr, if_true, not_true_eq_false, and_false, if_false]
    constructor <;> nlinarith [hl.1, hl.2]
  · simp only [hr, if_false, not_false_eq_true, and_true]
    split_ifs <;> constructor <;> nlinarith [hl.1, hl.2]

theorem twoScale_prime {y₁ y₂ : ℕ} (α : ℝ) {p : ℕ} (hp : p.Prime) (hy : y₁ < p) :
    twoScale y₁ y₂ α p = 0 := by
  have hr : rough y₁ p := by
    intro q hq
    rw [Nat.Prime.primeFactors hp, Finset.mem_singleton] at hq
    rw [hq]; exact hy
  have hl : (liouville p : ℝ) = -1 := by
    rw [liouville_apply hp.ne_zero, cardFactors_apply_prime hp]; norm_num
  unfold twoScale
  simp [hr, hl]

/-- The global sign identity. -/
theorem twoScale_sign_sum {y₁ y₂ : ℕ} (hy : y₂ ≤ y₁) (α : ℝ) (x : ℕ) :
    ∑ n ∈ Finset.Icc 1 x, twoScale y₁ y₂ α n * (liouville n : ℝ) =
      ∑ n ∈ Finset.Icc 1 x, (liouville n : ℝ)
      + ((Finset.Icc 1 x).filter (rough y₁)).card
      - α * (((Finset.Icc 1 x).filter (rough y₂)).card - ((Finset.Icc 1 x).filter (rough y₁)).card) := by
  have hsq : ∀ n ∈ Finset.Icc 1 x, (liouville n : ℝ) * (liouville n : ℝ) = 1 := by
    intro n hn
    have hn0 : n ≠ 0 := by simp only [Finset.mem_Icc] at hn; omega
    rw [liouville_apply hn0]; push_cast
    rw [← pow_add, ← two_mul, pow_mul]; norm_num
  have hsplit : ((Finset.Icc 1 x).filter (rough y₂)).card =
      ((Finset.Icc 1 x).filter (rough y₁)).card +
      ((Finset.Icc 1 x).filter (fun n => rough y₂ n ∧ ¬ rough y₁ n)).card := by
    rw [← Finset.card_union_of_disjoint]
    · congr 1; ext n; simp only [Finset.mem_filter, Finset.mem_union]
      constructor
      · rintro ⟨h1, h2⟩; by_cases h : rough y₁ n
        · exact Or.inl ⟨h1, h⟩
        · exact Or.inr ⟨h1, h2, h⟩
      · rintro (⟨h1, h⟩ | ⟨h1, h2, _⟩)
        · exact ⟨h1, rough_mono hy h⟩
        · exact ⟨h1, h2⟩
    · rw [Finset.disjoint_filter]; intro n _ h1 h2; exact h2.2 h1
  have key : ∀ n ∈ Finset.Icc 1 x, twoScale y₁ y₂ α n * (liouville n : ℝ) =
      (liouville n : ℝ) + (if rough y₁ n then 1 else 0)
        - α * (if rough y₂ n ∧ ¬ rough y₁ n then 1 else 0) := by
    intro n hn
    have h := hsq n hn
    unfold twoScale
    split_ifs with h1 h2 h2 <;>
      first | (exfalso; exact h2.2 h1) | linear_combination h | linear_combination (-α) * h | ring
  rw [Finset.sum_congr rfl key, Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum,
    Finset.sum_boole, Finset.sum_boole]
  push_cast [hsplit]
  ring

/-- Sieve data of `λ·[rough y]`, part 1: a modulus with a small prime factor sees nothing. -/
theorem sum_rough_multiples_of_not_rough {y d x : ℕ} (hd : ¬ rough y d) :
    ∑ n ∈ (Finset.Icc 1 x).filter (d ∣ ·), (liouville n : ℝ) * (if rough y n then 1 else 0) = 0 := by
  refine Finset.sum_eq_zero fun n hn => ?_
  simp only [Finset.mem_filter, Finset.mem_Icc] at hn
  have hn0 : n ≠ 0 := by omega
  have : ¬ rough y n := by
    intro hr; apply hd; intro p hp
    exact hr p (Nat.primeFactors_mono hn.2 hn0 hp)
  simp [this]

/-- Sieve data of `λ·[rough y]`, part 2: for a `y`-rough modulus `d`, the multiples of `d` give `λ(d)` times the same sum
up to `x/d`. -/
theorem sum_rough_multiples_of_rough {y d x : ℕ} (hd0 : 0 < d) (hd : rough y d) :
    ∑ n ∈ (Finset.Icc 1 x).filter (d ∣ ·), (liouville n : ℝ) * (if rough y n then 1 else 0) =
      (liouville d : ℝ) * ∑ m ∈ Finset.Icc 1 (x / d), (liouville m : ℝ) * (if rough y m then 1 else 0) := by
  rw [Finset.mul_sum]
  symm
  refine Finset.sum_nbij' (fun m => d * m) (fun n => n / d) ?_ ?_ ?_ ?_ ?_
  · intro m hm
    simp only [Finset.mem_filter, Finset.mem_Icc] at hm ⊢
    refine ⟨⟨by nlinarith [hm.1], ?_⟩, dvd_mul_right d m⟩
    calc d * m ≤ d * (x / d) := Nat.mul_le_mul_left d hm.2
      _ ≤ x := Nat.mul_div_le x d
  · intro n hn
    simp only [Finset.mem_filter, Finset.mem_Icc] at hn ⊢
    obtain ⟨⟨h1, h2⟩, k, rfl⟩ := hn
    have hk : 0 < k := by
      rcases Nat.eq_zero_or_pos k with h | h
      · subst h; simp at h1
      · exact h
    rw [Nat.mul_div_cancel_left k hd0]
    exact ⟨hk, Nat.le_div_iff_mul_le hd0 |>.mpr (by rw [mul_comm]; exact h2)⟩
  · intro m _; simp [Nat.mul_div_cancel_left m hd0]
  · intro n hn
    simp only [Finset.mem_filter] at hn
    exact Nat.mul_div_cancel' hn.2
  · intro m hm
    simp only [Finset.mem_Icc] at hm
    have hm0 : m ≠ 0 := by omega
    rw [liouville_mul hd0.ne' hm0]
    have hr : rough y (d * m) ↔ rough y m := by
      rw [rough_mul hd0.ne' hm0]; exact ⟨fun h => h.2, fun h => ⟨hd, h⟩⟩
    by_cases hrm : rough y m <;> simp [hrm, hr]

/-- `μ(n)·λ(n)` is the indicator of the squarefree integers. -/
lemma moebius_mul_liouville (n : ℕ) :
    (μ n : ℝ) * (liouville n : ℝ) = if Squarefree n then 1 else 0 := by
  by_cases h : Squarefree n
  · have hn0 : n ≠ 0 := h.ne_zero
    rw [if_pos h, moebius_apply_of_squarefree h, liouville_apply hn0]; push_cast
    rw [← pow_add, ← two_mul, pow_mul]; norm_num
  · rw [if_neg h, moebius_eq_zero_of_not_squarefree h]; simp

/-- The Möbius identity behind Ford's (1.6): against `μ`, the two-scale weight adds the squarefree `y₁`-rough count and
subtracts `α` times the squarefree count with least prime factor in `(y₂, y₁]`. -/
theorem twoScale_moebius_sum {y₁ y₂ : ℕ} (hy : y₂ ≤ y₁) (α : ℝ) (x : ℕ) :
    ∑ n ∈ Finset.Icc 1 x, twoScale y₁ y₂ α n * (μ n : ℝ) =
      ∑ n ∈ Finset.Icc 1 x, (μ n : ℝ)
      + ((Finset.Icc 1 x).filter (fun n => Squarefree n ∧ rough y₁ n)).card
      - α * (((Finset.Icc 1 x).filter (fun n => Squarefree n ∧ rough y₂ n)).card
              - ((Finset.Icc 1 x).filter (fun n => Squarefree n ∧ rough y₁ n)).card) := by
  have hsplit : ((Finset.Icc 1 x).filter (fun n => Squarefree n ∧ rough y₂ n)).card =
      ((Finset.Icc 1 x).filter (fun n => Squarefree n ∧ rough y₁ n)).card +
      ((Finset.Icc 1 x).filter (fun n => Squarefree n ∧ (rough y₂ n ∧ ¬ rough y₁ n))).card := by
    rw [← Finset.card_union_of_disjoint]
    · congr 1; ext n; simp only [Finset.mem_filter, Finset.mem_union]
      constructor
      · rintro ⟨h1, hs, h2⟩; by_cases h : rough y₁ n
        · exact Or.inl ⟨h1, hs, h⟩
        · exact Or.inr ⟨h1, hs, h2, h⟩
      · rintro (⟨h1, hs, h⟩ | ⟨h1, hs, h2, _⟩)
        · exact ⟨h1, hs, rough_mono hy h⟩
        · exact ⟨h1, hs, h2⟩
    · rw [Finset.disjoint_filter]; intro n _ h1 h2; exact h2.2.2 h1.2
  have key : ∀ n ∈ Finset.Icc 1 x, twoScale y₁ y₂ α n * (μ n : ℝ) =
      (μ n : ℝ) + (if Squarefree n ∧ rough y₁ n then 1 else 0)
        - α * (if Squarefree n ∧ (rough y₂ n ∧ ¬ rough y₁ n) then 1 else 0) := by
    intro n _
    have h := moebius_mul_liouville n
    unfold twoScale
    have hsq : (μ n : ℝ) * (liouville n : ℝ) = 1 ∨ ((μ n : ℝ) = 0 ∧ ¬ Squarefree n) := by
      by_cases hs : Squarefree n
      · left; rw [h, if_pos hs]
      · right; exact ⟨by rw [moebius_eq_zero_of_not_squarefree hs]; simp, hs⟩
    rcases hsq with h' | ⟨h0, hs⟩
    · have hs : Squarefree n := by by_contra hs; rw [h, if_neg hs] at h'; norm_num at h'
      have hs' : (Squarefree n) = True := eq_true hs
      by_cases h1 : rough y₁ n
      · have e1 : (rough y₁ n) = True := eq_true h1
        simp only [e1, hs', not_true_eq_false, and_false, true_and, if_true, if_false, ite_true, ite_false]
        linear_combination h'
      · have e1 : (rough y₁ n) = False := eq_false h1
        by_cases h2 : rough y₂ n
        · have e2 : (rough y₂ n) = True := eq_true h2
          simp only [e1, e2, hs', not_false_eq_true, and_true, true_and, and_false, if_true, if_false,
            ite_true, ite_false]
          linear_combination (-α) * h'
        · have e2 : (rough y₂ n) = False := eq_false h2
          simp only [e1, e2, hs', false_and, and_false, if_false, ite_false]
          ring
    · simp [hs, h0]
  rw [Finset.sum_congr rfl key, Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum,
    Finset.sum_boole, Finset.sum_boole]
  push_cast [hsplit]
  ring

/-- Hooley's condition below `y₂` (paper-joint-barrier note, Theorem A′): on a multiple of a prime `q ≤ y₂` the two-scale
weight is exactly `1`, provided `y₂ ≤ y₁`. -/
theorem twoScale_eq_one_of_small_prime_dvd {y₁ y₂ : ℕ} (hy : y₂ ≤ y₁) (α : ℝ) {q n : ℕ} (hq : q.Prime)
    (hqy : q ≤ y₂) (hqn : q ∣ n) (hn : n ≠ 0) : twoScale y₁ y₂ α n = 1 := by
  have hmem : q ∈ n.primeFactors := Nat.mem_primeFactors.mpr ⟨hq, hqn, hn⟩
  have h2 : ¬ rough y₂ n := fun h => absurd (h q hmem) (not_lt.mpr hqy)
  have h1 : ¬ rough y₁ n := fun h => h2 (rough_mono hy h)
  unfold twoScale
  simp [h1, h2]

/-- Theorem C, step 1 (explore/complementary-level): for `m ∣ n`, `μ(n)² μ(n/m) = μ(m) μ(n)`. -/
theorem moebius_sq_mul_div {m n : ℕ} (hmn : m ∣ n) (hn : n ≠ 0) :
    (μ n : ℤ) ^ 2 * μ (n / m) = μ m * μ n := by
  obtain ⟨k, rfl⟩ := hmn
  have hm : m ≠ 0 := by rintro rfl; simp at hn
  have hk : k ≠ 0 := by rintro rfl; simp at hn
  rw [Nat.mul_div_cancel_left k (Nat.pos_of_ne_zero hm)]
  by_cases hsq : Squarefree (m * k)
  · have hcop : Nat.Coprime m k := Nat.coprime_of_squarefree_mul hsq
    rw [ArithmeticFunction.isMultiplicative_moebius.map_mul_of_coprime hcop]
    have hmsq : Squarefree m := hsq.of_mul_left
    have hksq : Squarefree k := hsq.of_mul_right
    have hk1 : (μ k : ℤ) ^ 2 = 1 := by
      rw [moebius_apply_of_squarefree hksq, ← pow_mul, mul_comm, pow_mul]; norm_num
    linear_combination ((μ m : ℤ) ^ 2 * (μ k : ℤ)) * hk1
  · rw [moebius_eq_zero_of_not_squarefree hsq]; ring

/-- Theorem C, step 2 (the hyperbola split), pointwise: for `n ≠ 0` and any cut `U`,
`μ(n)² Λ(n) = −Σ_{d ∣ n, d ≤ U} μ(n)² μ(d) log d − Σ_{m ∣ n, n/m > U} μ(m) μ(n) log(n/m)`. -/
theorem hyperbola_pointwise (n U : ℕ) (hn : n ≠ 0) :
    (μ n : ℝ) ^ 2 * Λ n =
      -(∑ d ∈ n.divisors.filter (· ≤ U), (μ n : ℝ) ^ 2 * μ d * Real.log d)
      - ∑ m ∈ n.divisors.filter (fun m => U < n / m), (μ m : ℝ) * μ n * Real.log (n / m : ℕ) := by
  have hΛ : (Λ n : ℝ) = -(∑ d ∈ n.divisors, (μ d : ℝ) * Real.log d) := by
    have h := ArithmeticFunction.sum_moebius_mul_log_eq (n := n)
    simp only [ArithmeticFunction.log_apply] at h
    linarith
  have hsplit : (∑ d ∈ n.divisors, (μ n : ℝ) ^ 2 * ((μ d : ℝ) * Real.log d)) =
      (∑ d ∈ n.divisors.filter (· ≤ U), (μ n : ℝ) ^ 2 * μ d * Real.log d) +
      ∑ d ∈ n.divisors.filter (fun d => ¬ d ≤ U), (μ n : ℝ) ^ 2 * μ d * Real.log d := by
    rw [← Finset.sum_filter_add_sum_filter_not n.divisors (· ≤ U)]
    congr 1 <;> refine Finset.sum_congr rfl (fun _ _ => by ring)
  -- reindex the large-divisor part by d = n / m
  have hre : (∑ d ∈ n.divisors.filter (fun d => ¬ d ≤ U), (μ n : ℝ) ^ 2 * μ d * Real.log d) =
      ∑ m ∈ n.divisors.filter (fun m => U < n / m), (μ m : ℝ) * μ n * Real.log (n / m : ℕ) := by
    rw [Finset.sum_filter, Finset.sum_filter]
    rw [← Nat.sum_div_divisors n (fun d => if ¬ d ≤ U then (μ n : ℝ) ^ 2 * μ d * Real.log d else 0)]
    refine Finset.sum_congr rfl (fun m hm => ?_)
    have hmn : m ∣ n := Nat.dvd_of_mem_divisors hm
    have key : (μ n : ℝ) ^ 2 * μ (n / m) = μ m * μ n := by
      exact_mod_cast moebius_sq_mul_div hmn hn
    by_cases hU : U < n / m
    · have : ¬ (n / m ≤ U) := by omega
      rw [if_pos this, if_pos hU, key]
    · have : ¬ ¬ (n / m ≤ U) := by omega
      rw [if_neg this, if_neg hU]
  rw [hΛ, mul_neg, Finset.mul_sum, hsplit, hre]; ring

end Parity
