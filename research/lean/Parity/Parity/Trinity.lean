import Mathlib

/-!
# Why a parity and not a trinity (ROADMAP §2.29)

Sieve information cannot see a weight `f(Ω(n))` exactly when its transform vanishes to all orders, which by
Selberg–Delange happens at the zeros of `1/Γ(z)`, i.e. `z ∈ {0, -1, -2, …}`. Among the roots of unity (the "k-ities":
`z^Ω` with `z^k = 1`) the only zero of `1/Γ` is `z = -1`. So `λ = (-1)^Ω` is the only root-of-unity twist of `Ω` whose
mean vanishes beyond every power of `log x`; for `ω = e^{2πi/3}` (a trinity) the mean of `ω^{Ω(n)}` is only
`≍ x (log x)^{-3/2}`, large enough for sieve axioms to detect the corresponding fake. This file proves the Γ fact only.
-/

namespace Parity

open Complex

/-- On the unit circle, `1/Γ` vanishes only at `-1`. -/
theorem inv_Gamma_eq_zero_of_norm_one {z : ℂ} (hz : ‖z‖ = 1) : (Gamma z)⁻¹ = 0 ↔ z = -1 := by
  rw [inv_eq_zero, Gamma_eq_zero_iff]
  constructor
  · rintro ⟨m, rfl⟩
    have : (m : ℝ) = 1 := by simpa using hz
    have hm : m = 1 := by exact_mod_cast this
    simp [hm]
  · rintro rfl
    exact ⟨1, by simp⟩

/-- Among the `k`-th roots of unity, `1/Γ` vanishes only at `-1`: of all "k-ities", only the parity is invisible. -/
theorem inv_Gamma_root_of_unity {z : ℂ} {k : ℕ} (hk : 0 < k) (hz : z ^ k = 1) :
    (Gamma z)⁻¹ = 0 ↔ z = -1 := by
  apply inv_Gamma_eq_zero_of_norm_one
  have h : ‖z‖ ^ k = 1 := by rw [← norm_pow, hz, norm_one]
  exact (pow_eq_one_iff_of_nonneg (norm_nonneg z) hk.ne').mp h

end Parity
