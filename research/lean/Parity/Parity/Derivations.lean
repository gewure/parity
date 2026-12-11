import Mathlib

/-!
# Derivations over ℤ: why the function-field step has no integer analogue (map paper, §7 "non-sieve observables")

Over `𝔽_q[T]` the parity-breaking step uses `f ↦ f'`, which is additive (so `(f+2)' = f'`) **and** obeys Leibniz.
Over `ℤ`:

* `leibniz_additive_eq_zero`: an additive map `ℤ → ℤ` obeying Leibniz is zero (every derivation of `ℤ` vanishes);
* `buium_product`: Buium's `p`-derivation `δ_p x = (x − x^p)/p` obeys an exact twisted product rule;
* `buium_add`: but `δ_p` is not additive — the defect is the carry polynomial `((a+b)^p − a^p − b^p)/p`;
* `buium_two_shift`: for `p = 2`, `δ₂(n+2) − δ₂(n) = −2n − 1` depends on `n`: the shift by 2 is not invisible.

So a map can respect multiplication exactly (`δ_p`) or addition exactly (digits, `Parity.DigitPoly`), not both. These
are exact algebraic statements; what they mean for parity is a reading (`[heur]` in the map).
-/

namespace Parity

/-- Every additive map `ℤ → ℤ` that obeys the Leibniz rule is zero. -/
theorem leibniz_additive_eq_zero (D : ℤ →+ ℤ) (hD : ∀ m n : ℤ, D (m * n) = m * D n + n * D m) :
    ∀ n, D n = 0 := by
  have h1 : D 1 = 0 := by
    have := hD 1 1
    simp at this
    linarith
  intro n
  have : D n = n * D 1 := by
    calc D n = D (n • (1 : ℤ)) := by simp
      _ = n • D 1 := map_zsmul D n 1
      _ = n * D 1 := by simp
  rw [this, h1, mul_zero]

/-- Buium's `p`-derivation on `ℚ`. -/
noncomputable def buium (p : ℕ) (x : ℚ) : ℚ := (x - x ^ p) / p

/-- The twisted product rule `δ(mn) = m^p δ(n) + n^p δ(m) + p δ(m) δ(n)`. -/
theorem buium_product (p : ℕ) (hp : p ≠ 0) (m n : ℚ) :
    buium p (m * n) = m ^ p * buium p n + n ^ p * buium p m + p * buium p m * buium p n := by
  have hp' : (p : ℚ) ≠ 0 := by exact_mod_cast hp
  unfold buium
  field_simp
  ring

/-- Additivity fails by exactly the carry polynomial. -/
theorem buium_add (p : ℕ) (hp : p ≠ 0) (a b : ℚ) :
    buium p (a + b) = buium p a + buium p b - ((a + b) ^ p - a ^ p - b ^ p) / p := by
  have hp' : (p : ℚ) ≠ 0 := by exact_mod_cast hp
  unfold buium
  field_simp
  ring

/-- For `p = 2` the shift by `2` changes `δ₂` by `−2n − 1`, which depends on `n`. -/
theorem buium_two_shift (n : ℚ) : buium 2 (n + 2) - buium 2 n = -2 * n - 1 := by
  unfold buium
  push_cast
  ring

/-- **No shift-compatible multiplicative encoding** (A32, no-go (B)). Let `φ` be defined on odd naturals (as a function
on `ℕ`, used only at odd arguments) with values in an integral domain, with `φ (n + 2) = φ n + c` for odd `n` and
`φ (m * n) = φ m * φ n` for coprime odd `m, n`. Then `φ 1 = 0` (so `φ` vanishes on all odd numbers), or `c = 0`
(so `φ ≡ φ 1 = 1`), or `c = 2` (so `φ n = n`). -/
theorem no_shift_multiplicative {R : Type*} [CommRing R] [IsDomain R] (φ : ℕ → R) (c : R)
    (hshift : ∀ n, n % 2 = 1 → φ (n + 2) = φ n + c)
    (hmul : ∀ m n, m % 2 = 1 → n % 2 = 1 → Nat.Coprime m n → φ (m * n) = φ m * φ n) :
    (∀ n, n % 2 = 1 → φ n = 0) ∨ c = 0 ∨ c = 2 := by
  -- φ(2k+1) = φ 1 + k c
  have hlin : ∀ k : ℕ, φ (2 * k + 1) = φ 1 + k * c := by
    intro k
    induction k with
    | zero => simp
    | succ k ih =>
      have := hshift (2 * k + 1) (by omega)
      rw [show 2 * (k + 1) + 1 = 2 * k + 1 + 2 by ring, this, ih]; push_cast; ring
  -- φ 1 = φ 1 * φ 1
  have h1 : φ 1 = φ 1 * φ 1 := by simpa using hmul 1 1 (by norm_num) (by norm_num) (by norm_num)
  by_cases h0 : φ 1 = 0
  · left
    intro n hn
    have := hmul 1 n (by norm_num) hn (Nat.coprime_one_left n)
    rw [one_mul, h0, zero_mul] at this; exact this
  · right
    have hφ1 : φ 1 = 1 := by
      have : φ 1 * (φ 1 - 1) = 0 := by linear_combination -h1
      rcases mul_eq_zero.mp this with h | h
      · exact absurd h h0
      · linear_combination h
    -- 15 = 3·5 and 21 = 3·7 give 2c(c−2) = 0 and 3c(c−2) = 0; subtract (works in every characteristic)
    have h3 := hlin 1; have h5 := hlin 2; have h7 := hlin 3; have h15 := hlin 7; have h21 := hlin 10
    norm_num at h3 h5 h7 h15 h21
    have hm := hmul 3 5 (by norm_num) (by norm_num) (by norm_num)
    have hm' := hmul 3 7 (by norm_num) (by norm_num) (by norm_num)
    norm_num at hm hm'
    rw [h15, h3, h5, hφ1] at hm
    rw [h21, h3, h7, hφ1] at hm'
    have : c * (c - 2) = 0 := by linear_combination hm - hm'
    rcases mul_eq_zero.mp this with h | h
    · left; exact h
    · right; linear_combination h

/-- **No Pellet-type encoding over ℤ** (closes the "open shape" of A32). Let `K` be a perfect field (e.g. a finite
field) and `φ : ℕ → K[X]` any map with `φ 1` constant and shift-invariant derivative on odd arguments,
`(φ (n+2))′ = (φ n)′`. Then no odd `n` has `φ n` irreducible. Sawin–Shusterman's mechanism would need an encoding
`ℤ → 𝔽_q[T]` sending primes to irreducibles with exactly this shift-invariance. -/
theorem no_pellet_encoding {K : Type*} [Field K] [PerfectField K] (φ : ℕ → Polynomial K)
    (h1 : Polynomial.derivative (φ 1) = 0)
    (hshift : ∀ n, n % 2 = 1 → Polynomial.derivative (φ (n + 2)) = Polynomial.derivative (φ n)) :
    ∀ n, n % 2 = 1 → ¬ Irreducible (φ n) := by
  have hzero : ∀ k : ℕ, Polynomial.derivative (φ (2 * k + 1)) = 0 := by
    intro k
    induction k with
    | zero => simpa using h1
    | succ k ih =>
      rw [show 2 * (k + 1) + 1 = 2 * k + 1 + 2 by ring, hshift _ (by omega), ih]
  intro n hn hirr
  obtain ⟨k, rfl⟩ : ∃ k, n = 2 * k + 1 := ⟨n / 2, by omega⟩
  have hsep := PerfectField.separable_of_irreducible hirr
  rw [Polynomial.Separable, hzero k] at hsep
  exact hirr.not_isUnit (isCoprime_zero_right.mp hsep)

end Parity
