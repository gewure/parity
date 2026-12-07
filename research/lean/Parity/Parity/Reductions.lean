import Parity.Hypotheses

/-!
# Reductions

Checked implications between hypotheses and towards the goal. A reduction says nothing about
whether its hypothesis is true (`research/lean/README.md`, rule 4).
-/

namespace Parity

open Filter Topology

theorem twinPrimeConjecture_iff_hyp : TwinPrimeConjecture ↔ hyp_twinCountUnbounded :=
  twinPrimeConjecture_iff_countUnbounded

/-- **R1.** The Hardy–Littlewood asymptotic (with any positive constant) implies the conjecture. -/
theorem twinPrimeConjecture_of_twinAsymp (h : hyp_twinAsymp) : TwinPrimeConjecture := by
  obtain ⟨C, hC, hlim⟩ := h
  rw [twinPrimeConjecture_iff_countUnbounded]
  by_contra hb
  push Not at hb
  obtain ⟨B, hB⟩ := hb
  -- the ratio is squeezed between 0 and B (log x)² / x → 0
  have hzero : Tendsto (fun x : ℕ => (B : ℝ) * (Real.log x ^ 2 / x)) atTop (𝓝 0) := by
    have h1 : Tendsto (fun x : ℝ => Real.log x ^ 2 / (1 * x + 0)) atTop (𝓝 0) :=
      Real.tendsto_pow_log_div_mul_add_atTop 1 0 2 one_ne_zero
    simp only [one_mul, add_zero] at h1
    have h2 := h1.comp tendsto_natCast_atTop_atTop
    simpa using h2.const_mul (B : ℝ)
  have hsq : Tendsto (fun x : ℕ => (twinCount x : ℝ) * Real.log x ^ 2 / x) atTop (𝓝 0) := by
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hzero ?_ ?_
    · intro x
      positivity
    · intro x
      have hx : (twinCount x : ℝ) ≤ B := by exact_mod_cast (hB x).le
      have hnn : 0 ≤ Real.log x ^ 2 / (x : ℝ) := by positivity
      calc (twinCount x : ℝ) * Real.log x ^ 2 / x = (twinCount x : ℝ) * (Real.log x ^ 2 / x) := by
            ring
        _ ≤ B * (Real.log x ^ 2 / x) := mul_le_mul_of_nonneg_right hx hnn
  have := tendsto_nhds_unique hlim hsq
  linarith

end Parity
