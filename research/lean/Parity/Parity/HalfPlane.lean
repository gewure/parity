import Parity.Hypotheses

/-!
# Proposition P1(b): Selberg's ambiguity is negligible on the right half-plane

`research/ROADMAP.md` §2.3. Selberg's weights `1 + λ(n)` have transform `gen x z + gen x (-z)`
(`selbergGen_eq`). Here: on a set `K` with `Re z ≥ σ₀ > 0` and `‖z‖ ≤ R < 2`, the extra term
`gen x (-z)` is eventually at most `ε · ‖gen x z‖`, uniformly on `K`, for every `ε > 0`.

Inputs, all explicit:
* `hyp_selbergDelange` (a known theorem, stated in `Hypotheses.lean`, source not yet read here);
* a lower bound `c ≤ ‖sdConst z‖` on `K` and an upper bound `‖sdConst (-z)‖ ≤ C` on `K`. Both are
  true for compact `K` inside `{Re z > 0, ‖z‖ < 2}` (the Euler product converges to a non-zero
  continuous function there and `1/Γ` has no zeros with `Re z > 0`), but that is not proved here:
  it is a separate debt (`research/lean/STATUS.md`, ledger), and the theorem takes the bounds as
  arguments rather than hiding them.
-/

namespace Parity

open Filter

/-- Norm of the Selberg–Delange main term: `‖x · L^{z-1} · s‖ = x · L^{Re z - 1} · ‖s‖` for `L > 0`. -/
lemma norm_mainTerm (x : ℕ) {L : ℝ} (hL : 0 < L) (z s : ℂ) :
    ‖(x : ℂ) * ((L : ℝ) : ℂ) ^ (z - 1) * s‖ = x * L ^ (z.re - 1) * ‖s‖ := by
  rw [norm_mul, norm_mul, Complex.norm_natCast, Complex.norm_cpow_eq_rpow_re_of_pos hL]
  simp

/-- **P1(b).** Under Selberg–Delange, with the constant bounded below on `K` and its reflection
bounded above, the reflected transform is eventually negligible, uniformly on `K`. -/
theorem selberg_ambiguity_negligible (hSD : hyp_selbergDelange)
    {K : Set ℂ} {σ₀ R c C : ℝ} (hσ₀ : 0 < σ₀) (hR : R < 2) (hc : 0 < c)
    (hK : ∀ z ∈ K, σ₀ ≤ z.re ∧ ‖z‖ ≤ R)
    (hlow : ∀ z ∈ K, c ≤ ‖sdConst z‖) (hup : ∀ z ∈ K, ‖sdConst (-z)‖ ≤ C) :
    ∀ ε > 0, ∃ x₀ : ℕ, ∀ x : ℕ, x₀ ≤ x → ∀ z ∈ K, ‖gen x (-z)‖ ≤ ε * ‖gen x z‖ := by
  intro ε hε
  obtain ⟨C₁, hC₁⟩ := hSD R hR
  -- choose L₀ so that C₁/L ≤ c/2 and (C + |C₁|) ≤ ε (c/2) L^{2σ₀} for L ≥ L₀
  set B : ℝ := |C₁| + |C| + 1 with hB
  have hBpos : 0 < B := by positivity
  -- L^{2σ₀} → ∞
  have hpow : Tendsto (fun L : ℝ => L ^ (2 * σ₀)) atTop atTop :=
    tendsto_rpow_atTop (by linarith)
  obtain ⟨L₁, hL₁⟩ := Filter.eventually_atTop.mp ((tendsto_atTop.mp hpow) (2 * B / (ε * c)))
  set L₀ : ℝ := max (max L₁ (2 * B / c)) 3 with hL₀
  -- x₀ with log x₀ ≥ L₀
  obtain ⟨x₀, hx₀⟩ : ∃ x₀ : ℕ, Real.exp L₀ ≤ x₀ := exists_nat_ge _
  refine ⟨max x₀ 3, fun x hx z hz => ?_⟩
  have hx3 : 3 ≤ x := le_of_max_le_right hx
  have hxpos : (0 : ℝ) < x := by exact_mod_cast (by omega : 0 < x)
  set L := Real.log x with hLdef
  have hLL₀ : L₀ ≤ L := by
    rw [hLdef, Real.le_log_iff_exp_le hxpos]
    exact hx₀.trans (by exact_mod_cast le_of_max_le_left hx)
  have hL3 : 3 ≤ L := le_trans (le_max_right _ _) hLL₀
  have hLpos : 0 < L := by linarith
  have hL1 : 1 ≤ L := by linarith
  obtain ⟨hσz, hzR⟩ := hK z hz
  have hzR' : ‖-z‖ ≤ R := by rwa [norm_neg]
  -- the two Selberg–Delange estimates
  have e1 := hC₁ z hzR x hx3
  have e2 := hC₁ (-z) hzR' x hx3
  rw [← hLdef] at e1 e2
  have hm1 := norm_mainTerm x hLpos z (sdConst z)
  have hm2 := norm_mainTerm x hLpos (-z) (sdConst (-z))
  -- rpow bookkeeping: L^{a-2} = L^{a-1} / L
  have hsplit : ∀ a : ℝ, L ^ (a - 2) = L ^ (a - 1) / L := by
    intro a
    rw [show a - 2 = (a - 1) - 1 by ring, Real.rpow_sub hLpos, Real.rpow_one]
  rw [hsplit] at e1 e2
  set P := L ^ (z.re - 1) with hP
  set Q := L ^ ((-z).re - 1) with hQ
  have hPpos : 0 < P := Real.rpow_pos_of_pos hLpos _
  have hQpos : 0 < Q := Real.rpow_pos_of_pos hLpos _
  -- lower bound for ‖gen x z‖ and upper bound for ‖gen x (-z)‖
  have hlowG : x * P * (c - |C₁| / L) ≤ ‖gen x z‖ := by
    have h1 := norm_sub_norm_le (gen x z) ((x : ℂ) * ((L : ℝ) : ℂ) ^ (z - 1) * sdConst z)
    have h2 : ‖(x : ℂ) * ((L : ℝ) : ℂ) ^ (z - 1) * sdConst z‖ ≥ x * P * c := by
      rw [hm1]; gcongr; exact hlow z hz
    have h3 : C₁ * x * (P / L) ≤ |C₁| * x * (P / L) := by
      gcongr; exact le_abs_self _
    have h4 : x * P * (c - |C₁| / L) = x * P * c - |C₁| * x * (P / L) := by ring
    have h5 := norm_sub_rev (gen x z) ((x : ℂ) * ((L : ℝ) : ℂ) ^ (z - 1) * sdConst z)
    have h6 := norm_sub_norm_le ((x : ℂ) * ((L : ℝ) : ℂ) ^ (z - 1) * sdConst z) (gen x z)
    rw [norm_sub_rev] at h6
    linarith
  have hupG : ‖gen x (-z)‖ ≤ x * Q * (C + |C₁| / L) := by
    have h1 := norm_le_insert' (gen x (-z)) ((x : ℂ) * ((L : ℝ) : ℂ) ^ (-z - 1) * sdConst (-z))
    have h2 : ‖(x : ℂ) * ((L : ℝ) : ℂ) ^ (-z - 1) * sdConst (-z)‖ ≤ x * Q * C := by
      rw [hm2]; gcongr; exact hup z hz
    have h3 : C₁ * x * (Q / L) ≤ |C₁| * x * (Q / L) := by
      gcongr; exact le_abs_self _
    have h4 : x * Q * (C + |C₁| / L) = x * Q * C + |C₁| * x * (Q / L) := by ring
    have h5 : ‖gen x (-z)‖ ≤ ‖(x : ℂ) * ((L : ℝ) : ℂ) ^ (-z - 1) * sdConst (-z)‖ +
        ‖gen x (-z) - (x : ℂ) * ((L : ℝ) : ℂ) ^ (-z - 1) * sdConst (-z)‖ := by
      have := norm_add_le ((x : ℂ) * ((L : ℝ) : ℂ) ^ (-z - 1) * sdConst (-z))
        (gen x (-z) - (x : ℂ) * ((L : ℝ) : ℂ) ^ (-z - 1) * sdConst (-z))
      simpa using this
    linarith
  -- Q = P · L^{-2 Re z}, and L^{2 Re z} ≥ L^{2σ₀} ≥ 2B/(εc)
  have hQP : Q * L ^ (2 * z.re) = P := by
    rw [hQ, hP, ← Real.rpow_add hLpos]
    congr 1; simp; ring
  have hbig : 2 * B / (ε * c) ≤ L ^ (2 * z.re) := by
    have h1 : 2 * B / (ε * c) ≤ L ^ (2 * σ₀) := hL₁ L (le_trans (le_trans (le_max_left _ _) (le_max_left _ _)) hLL₀)
    have h2 : L ^ (2 * σ₀) ≤ L ^ (2 * z.re) :=
      Real.rpow_le_rpow_of_exponent_le hL1 (by linarith)
    linarith
  have hsmall : |C₁| / L ≤ c / 2 := by
    have hL2 : 2 * B / c ≤ L := le_trans (le_trans (le_max_right _ _) (le_max_left _ _)) hLL₀
    rw [div_le_iff₀ hLpos]
    have : 2 * |C₁| / c ≤ L := le_trans (by gcongr; linarith [abs_nonneg C]) hL2
    rw [div_le_iff₀ hc] at this
    nlinarith
  have hCB : C + |C₁| / L ≤ B := by
    have : |C₁| / L ≤ |C₁| := div_le_self (abs_nonneg _) hL1
    linarith [le_abs_self C]
  -- combine: ‖gen(-z)‖ ≤ xQ·B ≤ ε · xP · (c/2) ≤ ε ‖gen z‖
  have hxQ : 0 ≤ (x : ℝ) * Q := by positivity
  calc ‖gen x (-z)‖ ≤ x * Q * (C + |C₁| / L) := hupG
    _ ≤ x * Q * B := by gcongr
    _ ≤ ε * (x * P * (c / 2)) := by
        rw [← hQP]
        have hεc : 0 < ε * c := by positivity
        have : B ≤ ε * (c / 2) * L ^ (2 * z.re) := by
          rw [div_le_iff₀ hεc] at hbig
          nlinarith
        calc x * Q * B ≤ x * Q * (ε * (c / 2) * L ^ (2 * z.re)) := by gcongr
          _ = ε * (x * (Q * L ^ (2 * z.re)) * (c / 2)) := by ring
    _ ≤ ε * ‖gen x z‖ := by
        gcongr
        calc x * P * (c / 2) ≤ x * P * (c - |C₁| / L) := by gcongr; linarith
          _ ≤ ‖gen x z‖ := hlowG

/-- The Euler product in `sdConst`: `H(z) = ∏' p, (1 - 1/p)^z (1 - z/p)⁻¹`. -/
noncomputable def eulerH (z : ℂ) : ℂ :=
  ∏' p : Nat.Primes, (1 - ((p : ℕ) : ℂ)⁻¹) ^ z * (1 - z / ((p : ℕ) : ℂ))⁻¹

lemma sdConst_eq (z : ℂ) : sdConst z = eulerH z * (Complex.Gamma z)⁻¹ := rfl

/-- **The Γ half of P1's bounds, proved.** On a compact set with `Re z ≥ σ₀ > 0`, `1/Γ(z)` is bounded away
from `0` and `1/Γ(-z)` is bounded. (Compactness, continuity of the entire function `1/Γ`, and `Γ(z) ≠ 0`
for `Re z > 0`.) -/
lemma invGamma_bounds {K : Set ℂ} (hKc : IsCompact K) {σ₀ : ℝ} (hσ₀ : 0 < σ₀)
    (hK : ∀ z ∈ K, σ₀ ≤ z.re) :
    (∃ g > 0, ∀ z ∈ K, g ≤ ‖(Complex.Gamma z)⁻¹‖) ∧ (∃ G, ∀ z ∈ K, ‖(Complex.Gamma (-z))⁻¹‖ ≤ G) := by
  have hcont : Continuous fun s : ℂ => (Complex.Gamma s)⁻¹ :=
    Complex.differentiable_one_div_Gamma.continuous
  constructor
  · rcases K.eq_empty_or_nonempty with rfl | hne
    · exact ⟨1, one_pos, fun z hz => absurd hz (Set.notMem_empty z)⟩
    obtain ⟨z₀, hz₀, hmin⟩ := hKc.exists_isMinOn hne (hcont.norm.continuousOn)
    refine ⟨‖(Complex.Gamma z₀)⁻¹‖, ?_, fun z hz => hmin hz⟩
    have hre : 0 < z₀.re := lt_of_lt_of_le hσ₀ (hK z₀ hz₀)
    simpa using Complex.Gamma_ne_zero_of_re_pos hre
  · obtain ⟨G, hG⟩ := hKc.exists_bound_of_continuousOn
      ((hcont.comp continuous_neg).continuousOn)
    exact ⟨G, fun z hz => hG z hz⟩

/-- **P1(b) with only the Euler product left as hypothesis.** For compact `K` with `Re z ≥ σ₀ > 0`,
`‖z‖ ≤ R < 2`, a lower bound for `‖eulerH z‖` and an upper bound for `‖eulerH (-z)‖` on `K` suffice; the
Γ-part is `invGamma_bounds`. -/
theorem selberg_ambiguity_negligible_of_eulerH (hSD : hyp_selbergDelange)
    {K : Set ℂ} (hKc : IsCompact K) {σ₀ R h₀ C : ℝ} (hσ₀ : 0 < σ₀) (hR : R < 2) (hh₀ : 0 < h₀)
    (hK : ∀ z ∈ K, σ₀ ≤ z.re ∧ ‖z‖ ≤ R)
    (hlow : ∀ z ∈ K, h₀ ≤ ‖eulerH z‖) (hup : ∀ z ∈ K, ‖eulerH (-z)‖ ≤ C) :
    ∀ ε > 0, ∃ x₀ : ℕ, ∀ x : ℕ, x₀ ≤ x → ∀ z ∈ K, ‖gen x (-z)‖ ≤ ε * ‖gen x z‖ := by
  obtain ⟨⟨g, hg, hgK⟩, ⟨G, hGK⟩⟩ := invGamma_bounds hKc hσ₀ (fun z hz => (hK z hz).1)
  refine selberg_ambiguity_negligible hSD (c := h₀ * g) (C := C * G) hσ₀ hR (by positivity) hK ?_ ?_
  · intro z hz
    rw [sdConst_eq, norm_mul]
    exact mul_le_mul (hlow z hz) (hgK z hz) hg.le (le_trans hh₀.le (hlow z hz))
  · intro z hz
    rw [sdConst_eq, norm_mul]
    have hC : 0 ≤ C := le_trans (norm_nonneg _) (hup z hz)
    exact mul_le_mul (hup z hz) (hGK z hz) (norm_nonneg _) hC

/-- **P1(c).** On the left half-plane the roles exchange: if `Re z ≤ -σ₀ < 0` on `K` (with the
constant bounded below at `-z` and above at `z`), then `gen x z` is eventually negligible against
`gen x (-z)`, so Selberg's transform `gen x z + gen x (-z)` is dominated by the reflected term.
(No lower bound at `z` is needed: the zero of `1/Γ` at `-1` does no harm, ROADMAP §2.3.) -/
theorem selberg_ambiguity_dominant (hSD : hyp_selbergDelange)
    {K : Set ℂ} {σ₀ R c C : ℝ} (hσ₀ : 0 < σ₀) (hR : R < 2) (hc : 0 < c)
    (hK : ∀ z ∈ K, z.re ≤ -σ₀ ∧ ‖z‖ ≤ R)
    (hlow : ∀ z ∈ K, c ≤ ‖sdConst (-z)‖) (hup : ∀ z ∈ K, ‖sdConst z‖ ≤ C) :
    ∀ ε > 0, ∃ x₀ : ℕ, ∀ x : ℕ, x₀ ≤ x → ∀ z ∈ K, ‖gen x z‖ ≤ ε * ‖gen x (-z)‖ := by
  intro ε hε
  have hK' : ∀ w ∈ {w : ℂ | -w ∈ K}, σ₀ ≤ w.re ∧ ‖w‖ ≤ R := by
    intro w hw
    obtain ⟨h1, h2⟩ := hK (-w) hw
    simp only [Complex.neg_re, norm_neg] at h1 h2
    exact ⟨by linarith, h2⟩
  have hlow' : ∀ w ∈ {w : ℂ | -w ∈ K}, c ≤ ‖sdConst w‖ := by
    intro w hw; simpa using hlow (-w) hw
  have hup' : ∀ w ∈ {w : ℂ | -w ∈ K}, ‖sdConst (-w)‖ ≤ C := fun w hw => hup (-w) hw
  obtain ⟨x₀, hx₀⟩ := selberg_ambiguity_negligible hSD hσ₀ hR hc hK' hlow' hup' ε hε
  refine ⟨x₀, fun x hx z hz => ?_⟩
  have := hx₀ x hx (-z) (by simpa using hz)
  simpa using this

end Parity
