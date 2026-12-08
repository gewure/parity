import Mathlib

/-!
# The digit polynomial: a shift-invariant derivative on ℤ, up to carries (ROADMAP §2.30)

Write `n` in base `b` and read the digits as coefficients: `digitPoly b n ∈ ℤ[X]`, with `digitPoly b n` evaluated at
`b` equal to `n`. If adding `2` causes no carry (`n % b + 2 < b`), then `digitPoly b (n + 2) = digitPoly b n + 2`, so
the derivative is unchanged: the shift-invariant derivative of the function-field twin-prime proof (Sawin–Shusterman,
via Pellet) exists on the integers, in their digits. What fails is the other half: the digit polynomial is only an
*approximate* ring homomorphism (multiplication creates carries), so its factorisation is not that of `n`.
-/

namespace Parity

open Polynomial

/-- The polynomial with the given list of coefficients (lowest degree first). -/
noncomputable def listPoly : List ℕ → ℤ[X]
  | [] => 0
  | d :: L => C (d : ℤ) + X * listPoly L

/-- The base-`b` digit polynomial of `n`. -/
noncomputable def digitPoly (b n : ℕ) : ℤ[X] := listPoly (Nat.digits b n)

theorem listPoly_eval (b : ℕ) (L : List ℕ) : (listPoly L).eval (b : ℤ) = (Nat.ofDigits b L : ℤ) := by
  induction L with
  | nil => simp [listPoly, Nat.ofDigits]
  | cons d L ih => simp [listPoly, ih, Nat.ofDigits]

theorem digitPoly_eval (b n : ℕ) : (digitPoly b n).eval (b : ℤ) = n := by
  unfold digitPoly
  rw [listPoly_eval, ← Nat.coe_ofDigits, Nat.ofDigits_digits]

theorem digitPoly_add_two (b n : ℕ) (hb : 1 < b) (hc : n % b + 2 < b) :
    digitPoly b (n + 2) = digitPoly b n + 2 := by
  unfold digitPoly
  have h2 : n + 2 = (n % b + 2) + b * (n / b) := by have := Nat.mod_add_div n b; omega
  rw [h2, Nat.digits_add b hb _ _ hc (Or.inl (by omega))]
  rcases Nat.eq_zero_or_pos n with rfl | hn
  · simp [listPoly]
  · have h1 : n = n % b + b * (n / b) := (Nat.mod_add_div n b).symm
    conv_rhs => rw [h1]
    rcases Nat.eq_zero_or_pos (n % b) with h0 | h0
    · have hq : n / b ≠ 0 := by
        intro h; rw [h, h0] at h1; omega
      rw [Nat.digits_add b hb _ _ (by omega) (Or.inr hq)]
      simp [listPoly]; ring
    · rw [Nat.digits_add b hb _ _ (by omega) (Or.inl (by omega))]
      simp [listPoly]; ring

/-- No carry, same derivative. -/
theorem derivative_digitPoly_add_two (b n : ℕ) (hb : 1 < b) (hc : n % b + 2 < b) :
    derivative (digitPoly b (n + 2)) = derivative (digitPoly b n) := by
  rw [digitPoly_add_two b n hb hc, derivative_add]
  simp

end Parity

namespace Parity
open Polynomial

/-- **The carry identity.** `f_m · f_n − f_{mn}` vanishes at `T = b`, so it is divisible by `T − b`: the quotient is the
carry polynomial of schoolbook multiplication (A19). Multiplication of digit polynomials agrees with multiplication of
integers exactly up to a multiple of `T − b`. -/
theorem digitPoly_mul_sub_dvd (b m n : ℕ) :
    (X - C (b : ℤ)) ∣ digitPoly b m * digitPoly b n - digitPoly b (m * n) := by
  rw [dvd_iff_isRoot]
  simp [IsRoot, eval_sub, eval_mul, digitPoly_eval]

end Parity
