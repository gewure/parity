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

end Parity
