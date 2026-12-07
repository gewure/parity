import Parity.Spectrum

/-!
# Named hypotheses

Every open statement and every borrowed theorem the programme leans on is a `def hyp_* : Prop`
here, never an `axiom`. A conditional result is a theorem that takes the hypothesis as an argument.
Each carries a status in `research/lean/STATUS.md`: *known theorem (citation)*, *open, a standard
conjecture*, or *open, ours*.

Definitional traps recorded for the statement check (`prompts/08`):
* `tprod` is `1` when the product is not multipliable. `sdConst` is only meaningful where the Euler
  product converges (it does for `‖z‖ < 2`, which is the range the hypotheses use).
* `Complex.Gamma` is `0` at `0, -1, -2, …` in Mathlib, so `(Complex.Gamma z)⁻¹ = 0` there, which
  agrees with the entire function `1/Γ`. The statement relies on this convention.
* `(Real.log x : ℂ) ^ (z - 1)` is `Complex.cpow` with a positive real base for `x ≥ 3`.
-/

namespace Parity

open ArithmeticFunction
open scoped ArithmeticFunction.Omega

/-- OPEN, equivalent to the twin prime conjecture (`twinPrimeConjecture_iff_countUnbounded`). -/
def hyp_twinCountUnbounded : Prop := ∀ B : ℕ, ∃ N : ℕ, B ≤ twinCount N

/-- OPEN, a standard conjecture, stronger than the goal: the Hardy–Littlewood asymptotic for twin
primes with an unspecified positive constant, `twinCount x · (log x)² / x → C > 0`.
(Hardy–Littlewood 1923, Conjecture B, with `C = 2 C₂`; the constant is left free here.) -/
def hyp_twinAsymp : Prop :=
  ∃ C : ℝ, 0 < C ∧
    Filter.Tendsto (fun x : ℕ => (twinCount x : ℝ) * Real.log x ^ 2 / x) Filter.atTop (nhds C)

/-- The Selberg–Delange constant for `z^{Ω(n)}`:
`(1/Γ(z)) ∏_p (1 - 1/p)^z (1 - z/p)⁻¹`. -/
noncomputable def sdConst (z : ℂ) : ℂ :=
  (∏' p : Nat.Primes, (1 - ((p : ℕ) : ℂ)⁻¹) ^ z * (1 - z / ((p : ℕ) : ℂ))⁻¹) * (Complex.Gamma z)⁻¹

/-- KNOWN THEOREM (Selberg 1954, Delange; textbook form in Tenenbaum, *Introduction to analytic and
probabilistic number theory*, Part II, ch. 5–6; **not yet read in the source here**, see
`research/LITERATURE.md`): for every `R < 2`, uniformly for `‖z‖ ≤ R`,
`∑_{n ≤ x} z^{Ω(n)} = x (log x)^{z-1} sdConst z + O(x (log x)^{Re z - 2})`.
Stated with the leading term only; that is all the programme uses. -/
def hyp_selbergDelange : Prop :=
  ∀ R : ℝ, R < 2 → ∃ C : ℝ, ∀ z : ℂ, ‖z‖ ≤ R → ∀ x : ℕ, 3 ≤ x →
    ‖gen x z - (x : ℂ) * ((Real.log x : ℝ) : ℂ) ^ (z - 1) * sdConst z‖ ≤
      C * x * Real.log x ^ (z.re - 2)

/-- OPEN, ours (as a formulation): a joint Selberg–Delange law for the shifted pair `(n, n+2)`.
There is a function `F` such that, for every `R < 2`, uniformly for `‖z‖, ‖w‖ ≤ R`,
`∑_{n ≤ x} z^{Ω(n)} w^{Ω(n+2)} = x (log x)^{z+w-2} F(z, w) + O(x (log x)^{Re z + Re w - 3})`.
`F` is left free here; its conjectured value (`sdConst z · sdConst w ·` the spectral singular
series `𝔖(z, w; 2)`) is in `research/ROADMAP.md` §3 and is target S1 of `STATUS.md`.
At `z = w = -1` this contains a quantitative binary Chowla conjecture; at the origin (by Cauchy's
formula) the Hardy–Littlewood twin asymptotic **provided additionally `∂z∂w F(0,0) > 0`**, which the
hypothesis as stated does not force (statement check, 7 Dec); for the conjectured `F` it is
`𝔖(0,0;2) = 2C₂ > 0`. Reduction to `hyp_twinAsymp`: target R2, not yet proved. -/
def hyp_jointSelbergDelange : Prop :=
  ∃ F : ℂ → ℂ → ℂ, ∀ R : ℝ, R < 2 → ∃ C : ℝ, ∀ z w : ℂ, ‖z‖ ≤ R → ‖w‖ ≤ R → ∀ x : ℕ, 3 ≤ x →
    ‖jointGen x z w - (x : ℂ) * ((Real.log x : ℝ) : ℂ) ^ (z + w - 2) * F z w‖ ≤
      C * x * Real.log x ^ (z.re + w.re - 3)

end Parity
