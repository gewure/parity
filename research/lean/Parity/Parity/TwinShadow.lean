import Mathlib

/-!
# The twin-shadow model (explore/twin-shadow/note.md): the exact local-density algebra

The model `b_n = Σ_{m ∣ n} h(m)` (odd `n`), `h` multiplicative on odd squarefree `m` with `h(p) = 1/(p − 2)`, has
divisor-sum densities `g(p) = (1/p)(1 + h(p))/(1 + h(p)/p)`. The identity below shows this equals `1/(p − 1)`,
the local density of the shifted primes `p + 2` at an odd prime `p`. The analytic parts of the note are not
formalised here.
-/

namespace Parity

/-- `(1/p)·(1 + 1/(p−2)) / (1 + 1/(p(p−2))) = 1/(p−1)` for real `p ∉ {0, 1, 2}`. -/
theorem twin_density_ratio (p : ℝ) (h0 : p ≠ 0) (h1 : p ≠ 1) (h2 : p ≠ 2) :
    (1 / p) * (1 + 1 / (p - 2)) / (1 + 1 / (p * (p - 2))) = 1 / (p - 1) := by
  have h2' : p - 2 ≠ 0 := sub_ne_zero.mpr h2
  have h1' : p - 1 ≠ 0 := sub_ne_zero.mpr h1
  have hq : p * (p - 2) + 1 = (p - 1) ^ 2 := by ring
  have hne : p * (p - 2) + 1 ≠ 0 := by rw [hq]; exact pow_ne_zero 2 h1'
  field_simp
  ring

end Parity
