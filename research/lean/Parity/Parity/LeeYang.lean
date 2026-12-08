import Parity.Spectrum

/-!
# The Lee–Yang picture of Selberg's fake (ROADMAP §2.27)

Selberg's fake transform `selbergGen N z = gen N z + gen N (-z)` is even in `z` (an Ising-type `ℤ/2` symmetry,
`selbergGen_even`). On the imaginary axis it is real-valued (`selbergGen_imAxis`), so every sign change of
`Re gen N (iy)` forces a zero of the fake on the imaginary axis (`selbergGen_zero_of_sign_change`): the fake's
"Lee–Yang zeros" sit on the boundary line of the parity half-plane P1. That the sign changes occur, about
`(Y/π) log log N` of them on `0 < y < Y`, needs Selberg–Delange and is NOT proved here (numerics:
`research/explore/ly/`).
-/

namespace Parity

open Complex

theorem selbergGen_imAxis (N : ℕ) (y : ℝ) :
    selbergGen N ((y : ℂ) * I) = ((2 * (gen N ((y : ℂ) * I)).re : ℝ) : ℂ) := by
  have hre : ((y : ℂ) * I).re = 0 := by simp
  rw [selbergGen_eq, gen_neg_eq_conj_of_re_eq_zero N hre, Complex.add_conj]

theorem continuous_gen_imAxis_re (N : ℕ) : Continuous fun y : ℝ => (gen N ((y : ℂ) * I)).re := by
  unfold gen
  fun_prop

theorem selbergGen_zero_of_sign_change (N : ℕ) {a b : ℝ} (hab : a ≤ b)
    (hs : (gen N ((a : ℂ) * I)).re * (gen N ((b : ℂ) * I)).re ≤ 0) :
    ∃ y ∈ Set.Icc a b, selbergGen N ((y : ℂ) * I) = 0 := by
  set f := fun y : ℝ => (gen N ((y : ℂ) * I)).re with hf
  have hc : ContinuousOn f (Set.uIcc a b) := (continuous_gen_imAxis_re N).continuousOn
  have hs' : f a * f b ≤ 0 := hs
  have h0 : (0 : ℝ) ∈ Set.uIcc (f a) (f b) := by
    rw [Set.mem_uIcc]
    rcases le_total (f a) 0 with h | h
    · by_cases hb : 0 ≤ f b
      · exact Or.inl ⟨h, hb⟩
      · push Not at hb
        refine Or.inr ⟨hb.le, ?_⟩
        by_contra ha; push Not at ha
        nlinarith [mul_pos_of_neg_of_neg ha hb]
    · by_cases hb : f b ≤ 0
      · exact Or.inr ⟨hb, h⟩
      · push Not at hb
        refine Or.inl ⟨?_, hb.le⟩
        by_contra ha; push Not at ha
        nlinarith [mul_pos ha hb]
  obtain ⟨y, hy, hfy⟩ := intermediate_value_uIcc hc h0
  refine ⟨y, by rwa [Set.uIcc_of_le hab] at hy, ?_⟩
  rw [selbergGen_imAxis]
  simp only [hf] at hfy
  rw [hfy]; simp

end Parity
