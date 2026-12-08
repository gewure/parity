import Parity.Statement

/-!
# The prime-factor spectrum and its phases

The objects of the opening idea (`research/inputs/2026-12-07-opening.md`), made exact, and the
algebra of Selberg's parity example in that language. Everything here is finite and exact; nothing
here is asymptotic, and nothing here is about infinitely many of anything.

* `jointCount N a b` — the number of `1 ≤ n ≤ N` with `Ω n = a` and `Ω (n + 2) = b`: the
  coefficient of `z^a w^b` in the joint generating function `G_N(z, w)`.
* `jointGen N z w = ∑_{n ≤ N} z^{Ω n} w^{Ω (n+2)}` in any commutative ring. At `z = w = e^{iθ}` it
  is the phase correlation of the opening idea; at `z = w = -1` it is `∑ λ(n) λ(n+2)`.
* `gen N z = ∑_{n ≤ N} z^{Ω n}`, the one-variable transform (Selberg–Delange's object).
* `selbergGen N z = ∑_{n ≤ N} (1 + λ n) z^{Ω n}`: the same transform for Selberg's weights
  `1 + λ(n)`, which a sieve cannot tell apart from the constant weight 1 and which vanish on
  every prime.

Main facts:
* `jointCount_one_one`: the `(1, 1)` coefficient is exactly the twin count (no prime-power
  correction: `Ω n = 1 ↔ n` prime).
* `selbergGen_eq`: `selbergGen N z = gen N z + gen N (-z)`. The whole parity ambiguity in the
  phase picture is the reflection `z ↦ -z`.
* `selberg_weight_prime`: Selberg's weight vanishes on primes, so the `z¹` coefficient of
  `selbergGen` is `0` while that of `gen` is `π(N)` (`selberg_coeff_one`, `gen_coeff_one`).
-/

namespace Parity

open ArithmeticFunction
open scoped ArithmeticFunction.Omega

/-- The number of `1 ≤ n ≤ N` with `Ω n = a` and `Ω (n + 2) = b`. -/
def jointCount (N a b : ℕ) : ℕ :=
  ((Finset.Icc 1 N).filter fun n => Ω n = a ∧ Ω (n + 2) = b).card

/-- The `(1,1)` cell of the joint spectrum is the twin count, exactly. -/
theorem jointCount_one_one (N : ℕ) : jointCount N 1 1 = twinCount N := by
  unfold jointCount twinCount
  congr 1
  apply Finset.filter_congr
  intro n _
  simp [cardFactors_eq_one_iff_prime]

/-- The joint generating function `G_N(z, w) = ∑_{1 ≤ n ≤ N} z^{Ω n} w^{Ω (n+2)}`. -/
def jointGen {R : Type*} [CommRing R] (N : ℕ) (z w : R) : R :=
  ∑ n ∈ Finset.Icc 1 N, z ^ (Ω n) * w ^ (Ω (n + 2))

/-- The one-variable transform `∑_{1 ≤ n ≤ N} z^{Ω n}`. -/
def gen {R : Type*} [CommRing R] (N : ℕ) (z : R) : R :=
  ∑ n ∈ Finset.Icc 1 N, z ^ (Ω n)

/-- The transform of Selberg's weights `1 + λ(n)`: `∑_{1 ≤ n ≤ N} (1 + λ n) z^{Ω n}`. -/
def selbergGen {R : Type*} [CommRing R] (N : ℕ) (z : R) : R :=
  ∑ n ∈ Finset.Icc 1 N, (1 + (liouville n : R)) * z ^ (Ω n)

/-- `G_N(1, 1) = N`: the transform at the trivial phase counts everything. -/
theorem jointGen_one_one {R : Type*} [CommRing R] (N : ℕ) : jointGen N (1 : R) 1 = N := by
  simp [jointGen]

/-- At `z = w = -1` the joint transform is the binary Chowla sum `∑ λ(n) λ(n+2)`. -/
theorem jointGen_neg_one {R : Type*} [CommRing R] (N : ℕ) :
    jointGen N (-1 : R) (-1) = ∑ n ∈ Finset.Icc 1 N, (liouville n : R) * liouville (n + 2) := by
  unfold jointGen
  refine Finset.sum_congr rfl fun n hn => ?_
  have hn0 : n ≠ 0 := by simp only [Finset.mem_Icc] at hn; omega
  rw [liouville_apply hn0, liouville_apply (by omega : n + 2 ≠ 0)]
  push_cast
  ring

/-- **The reflection identity.** For `n ≠ 0`: `(1 + λ n) z^{Ω n} = z^{Ω n} + (-z)^{Ω n}`. -/
theorem selberg_weight_mul_pow {R : Type*} [CommRing R] {n : ℕ} (hn : n ≠ 0) (z : R) :
    (1 + (liouville n : R)) * z ^ (Ω n) = z ^ (Ω n) + (-z) ^ (Ω n) := by
  rw [liouville_apply hn, neg_pow]
  push_cast
  ring

/-- **Selberg's transform is the reflection-symmetrisation of the plain one.**
`∑ (1 + λ n) z^{Ω n} = ∑ z^{Ω n} + ∑ (-z)^{Ω n}`. -/
theorem selbergGen_eq {R : Type*} [CommRing R] (N : ℕ) (z : R) :
    selbergGen N z = gen N z + gen N (-z) := by
  unfold selbergGen gen
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun n hn => ?_
  have hn0 : n ≠ 0 := by simp only [Finset.mem_Icc] at hn; omega
  exact selberg_weight_mul_pow hn0 z

/-- Selberg's weight vanishes on every prime. -/
theorem selberg_weight_prime {p : ℕ} (hp : p.Prime) : 1 + liouville p = 0 := by
  rw [liouville_apply hp.ne_zero, cardFactors_apply_prime hp]
  norm_num

/-- Selberg's weight is `0` or `2`; in particular it is nonnegative. -/
theorem selberg_weight_nonneg (n : ℕ) : 0 ≤ 1 + liouville n := by
  by_cases hn : n = 0
  · simp [hn]
  rw [liouville_apply hn]
  rcases neg_one_pow_eq_or ℤ (Ω n) with h | h <;> rw [h] <;> norm_num

/-- The `z¹` coefficient of the plain transform: the number of primes up to `N`. -/
theorem gen_coeff_one (N : ℕ) :
    ((Finset.Icc 1 N).filter fun n => Ω n = 1).card = ((Finset.Icc 1 N).filter Nat.Prime).card := by
  congr 1
  apply Finset.filter_congr
  intro n _
  exact cardFactors_eq_one_iff_prime

/-- The `z¹` coefficient of Selberg's transform is `0`: its weights see no primes at all. -/
theorem selberg_coeff_one (N : ℕ) :
    ∑ n ∈ (Finset.Icc 1 N).filter (fun n => Ω n = 1), (1 + liouville n) = 0 := by
  refine Finset.sum_eq_zero fun n hn => ?_
  simp only [Finset.mem_filter] at hn
  exact selberg_weight_prime (cardFactors_eq_one_iff_prime.mp hn.2)

/-- **The imaginary axis is the exact boundary.** For purely imaginary `z`, `gen N (-z)` is the
complex conjugate of `gen N z`. So Selberg's ambiguity `gen N (-z)` has exactly the modulus of the
signal `gen N z` there, for every `N` (`norm_gen_neg_of_re_eq_zero`). -/
theorem gen_neg_eq_conj_of_re_eq_zero (N : ℕ) {z : ℂ} (hz : z.re = 0) :
    gen N (-z) = (starRingEnd ℂ) (gen N z) := by
  have hconj : (starRingEnd ℂ) z = -z := by
    apply Complex.ext <;> simp [hz]
  unfold gen
  rw [map_sum]
  refine Finset.sum_congr rfl fun n _ => ?_
  rw [map_pow, hconj]

theorem norm_gen_neg_of_re_eq_zero (N : ℕ) {z : ℂ} (hz : z.re = 0) :
    ‖gen N (-z)‖ = ‖gen N z‖ := by
  rw [gen_neg_eq_conj_of_re_eq_zero N hz, Complex.norm_conj]

/-- On the imaginary axis Selberg's transform and the true one differ by exactly the size of the
true one: `‖selbergGen N z - gen N z‖ = ‖gen N z‖`. -/
theorem norm_selbergGen_sub_of_re_eq_zero (N : ℕ) {z : ℂ} (hz : z.re = 0) :
    ‖selbergGen N z - gen N z‖ = ‖gen N z‖ := by
  rw [selbergGen_eq, add_sub_cancel_left, norm_gen_neg_of_re_eq_zero N hz]

/-- The `(2,0)` cell of the joint spectrum is empty: `Ω (n+2) = 0` forces `n + 2 = 1`. -/
theorem jointCount_two_zero (N : ℕ) : jointCount N 2 0 = 0 := by
  unfold jointCount
  rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
  intro n _ ⟨_, h⟩
  have h1 : n + 2 = 1 := by
    rcases Nat.eq_zero_or_pos (n + 2) with h0 | hpos
    · omega
    · by_contra hne
      have hprime := Nat.exists_prime_and_dvd (by omega : n + 2 ≠ 1)
      obtain ⟨p, hp, hdvd⟩ := hprime
      have : 0 < Ω (n + 2) := by
        rw [cardFactors_apply]
        exact List.length_pos_of_mem ((Nat.mem_primeFactorsList (by omega)).mpr ⟨hp, hdvd⟩)
      omega
  omega

/-- The `(0,2)` cell is empty: `Ω n = 0` forces `n = 1`, and `Ω 3 = 1`. -/
theorem jointCount_zero_two (N : ℕ) : jointCount N 0 2 = 0 := by
  unfold jointCount
  rw [Finset.card_eq_zero, Finset.filter_eq_empty_iff]
  intro n hn ⟨h0, h2⟩
  simp only [Finset.mem_Icc] at hn
  have hn1 : n = 1 := by
    by_contra hne
    obtain ⟨p, hp, hdvd⟩ := Nat.exists_prime_and_dvd (by omega : n ≠ 1)
    have : 0 < Ω n := by
      rw [cardFactors_apply]
      exact List.length_pos_of_mem ((Nat.mem_primeFactorsList (by omega)).mpr ⟨hp, hdvd⟩)
    omega
  subst hn1
  rw [cardFactors_apply_prime (by norm_num : Nat.Prime 3)] at h2
  omega

/-- **The boundary-line identity** (ROADMAP §2.9): the `z²` coefficient of `G_N(z, -z)`,
`Σ_{a+b=2} T(a,b) (-1)^b`, equals minus the twin count. -/
theorem boundary_coeff_two (N : ℕ) :
    ((jointCount N 2 0 : ℤ) - jointCount N 1 1 + jointCount N 0 2) = -(twinCount N : ℤ) := by
  rw [jointCount_two_zero, jointCount_zero_two, jointCount_one_one]
  simp

/-- **The gap-2 blocking weight in the z-plane.** For `n ≠ 0`:
`(1 - λ n λ (n+2)) z^{Ω n} w^{Ω (n+2)} = z^{Ω n} w^{Ω (n+2)} - (-z)^{Ω n} (-w)^{Ω (n+2)}`.
The weight `1 - λ(n)λ(n+2)` (Polymath8b's obstruction to gap 2) is the joint reflection
`(z, w) ↦ (-z, -w)`. -/
theorem gap2_weight_mul_pow {R : Type*} [CommRing R] {n : ℕ} (hn : n ≠ 0) (z w : R) :
    (1 - (liouville n : R) * liouville (n + 2)) * (z ^ (Ω n) * w ^ (Ω (n + 2))) =
      z ^ (Ω n) * w ^ (Ω (n + 2)) - (-z) ^ (Ω n) * (-w) ^ (Ω (n + 2)) := by
  rw [liouville_apply hn, liouville_apply (by omega : n + 2 ≠ 0), neg_pow z, neg_pow w]
  push_cast
  ring

/-- The gap-2 weight vanishes on twin pairs. -/
theorem gap2_weight_twin {p : ℕ} (hp : p.Prime) (hq : (p + 2).Prime) :
    1 - liouville p * liouville (p + 2) = 0 := by
  rw [liouville_apply hp.ne_zero, liouville_apply hq.ne_zero, cardFactors_apply_prime hp,
    cardFactors_apply_prime hq]
  norm_num

/-- On the purely imaginary 2-plane the joint reflection is complex conjugation:
`jointGen N (-z) (-w) = conj (jointGen N z w)` when `Re z = Re w = 0`. -/
theorem jointGen_neg_eq_conj (N : ℕ) {z w : ℂ} (hz : z.re = 0) (hw : w.re = 0) :
    jointGen N (-z) (-w) = (starRingEnd ℂ) (jointGen N z w) := by
  have hcz : (starRingEnd ℂ) z = -z := by apply Complex.ext <;> simp [hz]
  have hcw : (starRingEnd ℂ) w = -w := by apply Complex.ext <;> simp [hw]
  unfold jointGen
  rw [map_sum]
  refine Finset.sum_congr rfl fun n _ => ?_
  rw [map_mul, map_pow, map_pow, hcz, hcw]

theorem norm_jointGen_neg_of_re_eq_zero (N : ℕ) {z w : ℂ} (hz : z.re = 0) (hw : w.re = 0) :
    ‖jointGen N (-z) (-w)‖ = ‖jointGen N z w‖ := by
  rw [jointGen_neg_eq_conj N hz hw, Complex.norm_conj]

/-- `gen` has real (integer) coefficients: `gen N (conj z) = conj (gen N z)`. -/
theorem gen_conj (N : ℕ) (z : ℂ) : gen N ((starRingEnd ℂ) z) = (starRingEnd ℂ) (gen N z) := by
  unfold gen
  rw [map_sum]
  exact Finset.sum_congr rfl fun n _ => by rw [map_pow]

/-- **The reciprocity behind claim T3** (adversarial reading, 7 Dec): with `R(z) = ‖gen(-z)‖/‖gen(z)‖`,
the value at `-conj z` is the reciprocal, because `‖gen(-(-conj z))‖ = ‖gen(conj z)‖ = ‖gen z‖` and
`‖gen(-conj z)‖ = ‖gen(-z)‖`. On the unit circle `-conj e^{iθ} = e^{i(π-θ)}`, so `R(π - θ) = 1/R(θ)`:
half of T3's sign pattern is an identity, not evidence. -/
theorem norm_gen_neg_conj (N : ℕ) (z : ℂ) :
    ‖gen N (-(starRingEnd ℂ) z)‖ = ‖gen N (-z)‖ ∧ ‖gen N (-(-(starRingEnd ℂ) z))‖ = ‖gen N z‖ := by
  constructor
  · rw [← map_neg, gen_conj, Complex.norm_conj]
  · rw [neg_neg, gen_conj, Complex.norm_conj]

/-- **M1: Selberg's transform is even in `z`** ("the sieve cannot tell `+0` from `-0`"): its value at `-z` equals its
value at `z`, so all its odd coefficients, in particular the `z¹` coefficient that counts primes, vanish
(`selberg_coeff_one`). -/
theorem selbergGen_even {R : Type*} [CommRing R] (N : ℕ) (z : R) : selbergGen N (-z) = selbergGen N z := by
  rw [selbergGen_eq, selbergGen_eq, neg_neg, add_comm]

/-- WARNING (B28): a tautology about `jointGen`, true for any function; the gap-2 transform itself is `gap2Gen`
(BarrierDense.lean) and its oddness is `gap2Gen_odd'`. -/
theorem gap2Gen_odd {R : Type*} [CommRing R] (N : ℕ) (z w : R) :
    (jointGen N (-z) (-w) - jointGen N (-(-z)) (-(-w))) = -(jointGen N z w - jointGen N (-z) (-w)) := by
  rw [neg_neg, neg_neg]; ring

end Parity
