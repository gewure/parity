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

/-! ### The Euler-product half of the bounds -/

/-- The logarithm of one Euler factor: `g_p(z) = z log(1 - 1/p) - log(1 - z/p)`. -/
noncomputable def gFactor (z : ℂ) (p : ℕ) : ℂ :=
  z * Complex.log (1 - (p : ℂ)⁻¹) - Complex.log (1 - z / (p : ℂ))

lemma factor_eq_exp (z : ℂ) {p : ℕ} (hp : 2 ≤ p) (hz : ‖z‖ < 2) :
    (1 - (p : ℂ)⁻¹) ^ z * (1 - z / (p : ℂ))⁻¹ = Complex.exp (gFactor z p) := by
  have hp0 : (0 : ℝ) < p := by exact_mod_cast (by omega : 0 < p)
  have hpne : (p : ℂ) ≠ 0 := by exact_mod_cast (by omega : p ≠ 0)
  have h1 : (1 - (p : ℂ)⁻¹) ≠ 0 := by
    intro h
    have hinv : (p : ℂ)⁻¹ = 1 := by linear_combination -h
    have : (p : ℂ) = 1 := inv_eq_one.mp hinv
    have : (p : ℕ) = 1 := by exact_mod_cast this
    omega
  have h2 : (1 - z / (p : ℂ)) ≠ 0 := by
    intro h
    have hdiv : z / (p : ℂ) = 1 := by linear_combination -h
    have hzp : z = p := (div_eq_one_iff_eq hpne).mp hdiv
    have : ‖z‖ = p := by rw [hzp]; simp
    have : (2 : ℝ) ≤ p := by exact_mod_cast hp
    linarith
  unfold gFactor
  rw [Complex.cpow_def_of_ne_zero h1, sub_eq_add_neg (z * _), Complex.exp_add, Complex.exp_neg,
    Complex.exp_log h2, mul_comm (Complex.log _) z]

/-- **Per-prime bound.** For `p ≥ 2` and `‖z‖ ≤ R < 2`: `‖g_p(z)‖ ≤ (R + R²/(2 - R)) / p²`
(the first-order terms `∓ z/p` cancel). -/
lemma norm_gFactor_le {R : ℝ} (hR0 : 0 ≤ R) (hR : R < 2) {z : ℂ} (hz : ‖z‖ ≤ R) {p : ℕ} (hp : 2 ≤ p) :
    ‖gFactor z p‖ ≤ (R + R ^ 2 / (2 - R)) / (p : ℝ) ^ 2 := by
  have hpR : (2 : ℝ) ≤ p := by exact_mod_cast hp
  have hp0 : (0 : ℝ) < p := by linarith
  set v : ℂ := -(p : ℂ)⁻¹ with hv
  set u : ℂ := -(z / (p : ℂ)) with hu
  have hnv : ‖v‖ = 1 / (p : ℝ) := by rw [hv, norm_neg, norm_inv]; simp
  have hnu : ‖u‖ = ‖z‖ / (p : ℝ) := by rw [hu, norm_neg, norm_div]; simp
  have hv1 : ‖v‖ < 1 := by rw [hnv]; rw [div_lt_one hp0]; linarith
  have hvhalf : ‖v‖ ≤ 1 / 2 := by rw [hnv]; gcongr
  have hu1 : ‖u‖ ≤ R / 2 := by rw [hnu]; exact div_le_div₀ hR0 hz (by norm_num) hpR
  have hu1' : ‖u‖ < 1 := by linarith
  have e1 := Complex.norm_log_one_add_sub_self_le hv1
  have e2 := Complex.norm_log_one_add_sub_self_le hu1'
  have hg : gFactor z p = z * (Complex.log (1 + v) - v) - (Complex.log (1 + u) - u) := by
    unfold gFactor; rw [hv, hu]; ring_nf
  rw [hg]
  -- bound each error term
  have b1 : ‖Complex.log (1 + v) - v‖ ≤ 1 / (p : ℝ) ^ 2 := by
    refine e1.trans ?_
    have hinv : (1 - ‖v‖)⁻¹ ≤ 2 := by
      rw [inv_le_comm₀ (by linarith) (by norm_num)]; linarith
    rw [hnv] at hinv ⊢
    have : (1 / (p : ℝ)) ^ 2 * (1 - 1 / (p : ℝ))⁻¹ / 2 ≤ (1 / (p : ℝ)) ^ 2 * 2 / 2 := by gcongr
    calc (1 / (p : ℝ)) ^ 2 * (1 - 1 / (p : ℝ))⁻¹ / 2 ≤ (1 / (p : ℝ)) ^ 2 * 2 / 2 := this
      _ = 1 / (p : ℝ) ^ 2 := by ring
  have b2 : ‖Complex.log (1 + u) - u‖ ≤ R ^ 2 / (2 - R) / (p : ℝ) ^ 2 := by
    refine e2.trans ?_
    have hinv : (1 - ‖u‖)⁻¹ ≤ 2 / (2 - R) := by
      rw [inv_le_comm₀ (by linarith) (by positivity)]
      rw [inv_div]; linarith
    have hnu2 : ‖u‖ ^ 2 ≤ R ^ 2 / (p : ℝ) ^ 2 := by
      rw [hnu, div_pow]; gcongr
    calc ‖u‖ ^ 2 * (1 - ‖u‖)⁻¹ / 2 ≤ R ^ 2 / (p : ℝ) ^ 2 * (2 / (2 - R)) / 2 := by
          gcongr
      _ = R ^ 2 / (2 - R) / (p : ℝ) ^ 2 := by field_simp
  calc ‖z * (Complex.log (1 + v) - v) - (Complex.log (1 + u) - u)‖
      ≤ ‖z‖ * ‖Complex.log (1 + v) - v‖ + ‖Complex.log (1 + u) - u‖ := by
        refine (norm_sub_le _ _).trans ?_; rw [norm_mul]
    _ ≤ R * (1 / (p : ℝ) ^ 2) + R ^ 2 / (2 - R) / (p : ℝ) ^ 2 := by gcongr
    _ = (R + R ^ 2 / (2 - R)) / (p : ℝ) ^ 2 := by ring

/-- **The Euler-product bounds.** For every `R < 2` there is `B` with
`exp(-B) ≤ ‖eulerH z‖ ≤ exp B` for all `‖z‖ ≤ R`. -/
theorem eulerH_bounds {R : ℝ} (hR0 : 0 ≤ R) (hR : R < 2) :
    ∃ B : ℝ, ∀ z : ℂ, ‖z‖ ≤ R → Real.exp (-B) ≤ ‖eulerH z‖ ∧ ‖eulerH z‖ ≤ Real.exp B := by
  set c : ℝ := R + R ^ 2 / (2 - R) with hc
  have hsum : Summable (fun p : Nat.Primes => ((p : ℕ) : ℝ) ^ (-2 : ℝ)) :=
    Nat.Primes.summable_rpow.mpr (by norm_num)
  refine ⟨c * ∑' p : Nat.Primes, ((p : ℕ) : ℝ) ^ (-2 : ℝ), fun z hz => ?_⟩
  have hzlt : ‖z‖ < 2 := lt_of_le_of_lt hz hR
  have hbound : ∀ p : Nat.Primes, ‖gFactor z p‖ ≤ c * ((p : ℕ) : ℝ) ^ (-2 : ℝ) := by
    intro p
    have hp2 : 2 ≤ (p : ℕ) := p.2.two_le
    have h := norm_gFactor_le hR0 hR hz hp2
    have hp0 : (0 : ℝ) < (p : ℕ) := by exact_mod_cast (by omega : 0 < (p : ℕ))
    rw [Real.rpow_neg hp0.le, Real.rpow_two]
    calc ‖gFactor z p‖ ≤ c / ((p : ℕ) : ℝ) ^ 2 := h
      _ = c * (((p : ℕ) : ℝ) ^ 2)⁻¹ := by ring
  have hsg : Summable (fun p : Nat.Primes => gFactor z p) :=
    Summable.of_norm_bounded (hsum.mul_left c) hbound
  have hprod : eulerH z = Complex.exp (∑' p : Nat.Primes, gFactor z p) := by
    have h := hsg.hasSum.cexp
    unfold eulerH
    rw [← h.tprod_eq]
    congr 1
    funext p
    exact factor_eq_exp z p.2.two_le hzlt
  have hS : ‖∑' p : Nat.Primes, gFactor z p‖ ≤ c * ∑' p : Nat.Primes, ((p : ℕ) : ℝ) ^ (-2 : ℝ) := by
    rw [← tsum_mul_left]
    exact tsum_of_norm_bounded (hsum.mul_left c).hasSum hbound
  rw [hprod, Complex.norm_exp]
  have hre := Complex.abs_re_le_norm (∑' p : Nat.Primes, gFactor z p)
  constructor
  · exact Real.exp_le_exp.mpr (by linarith [abs_le.mp (hre.trans hS)])
  · exact Real.exp_le_exp.mpr (by linarith [abs_le.mp (hre.trans hS)])

/-- **P1(b) on compact sets, resting on Selberg–Delange alone.** -/
theorem selberg_ambiguity_negligible_compact (hSD : hyp_selbergDelange)
    {K : Set ℂ} (hKc : IsCompact K) {σ₀ R : ℝ} (hσ₀ : 0 < σ₀) (hR0 : 0 ≤ R) (hR : R < 2)
    (hK : ∀ z ∈ K, σ₀ ≤ z.re ∧ ‖z‖ ≤ R) :
    ∀ ε > 0, ∃ x₀ : ℕ, ∀ x : ℕ, x₀ ≤ x → ∀ z ∈ K, ‖gen x (-z)‖ ≤ ε * ‖gen x z‖ := by
  obtain ⟨B, hB⟩ := eulerH_bounds hR0 hR
  refine selberg_ambiguity_negligible_of_eulerH hSD hKc (h₀ := Real.exp (-B)) (C := Real.exp B)
    hσ₀ hR (Real.exp_pos _) hK (fun z hz => (hB z (hK z hz).2).1) (fun z hz => ?_)
  have : ‖-z‖ ≤ R := by rw [norm_neg]; exact (hK z hz).2
  exact (hB (-z) this).2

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

/-- **P1(c) on compact sets, resting on Selberg–Delange alone.** -/
theorem selberg_ambiguity_dominant_compact (hSD : hyp_selbergDelange)
    {K : Set ℂ} (hKc : IsCompact K) {σ₀ R : ℝ} (hσ₀ : 0 < σ₀) (hR0 : 0 ≤ R) (hR : R < 2)
    (hK : ∀ z ∈ K, z.re ≤ -σ₀ ∧ ‖z‖ ≤ R) :
    ∀ ε > 0, ∃ x₀ : ℕ, ∀ x : ℕ, x₀ ≤ x → ∀ z ∈ K, ‖gen x z‖ ≤ ε * ‖gen x (-z)‖ := by
  intro ε hε
  have hKc' : IsCompact {w : ℂ | -w ∈ K} := by
    have : {w : ℂ | -w ∈ K} = (fun w => -w) '' K := by
      ext w; constructor
      · intro hw; exact ⟨-w, hw, neg_neg w⟩
      · rintro ⟨v, hv, rfl⟩; simpa using hv
    rw [this]; exact hKc.image continuous_neg
  have hK' : ∀ w ∈ {w : ℂ | -w ∈ K}, σ₀ ≤ w.re ∧ ‖w‖ ≤ R := by
    intro w hw
    obtain ⟨h1, h2⟩ := hK (-w) hw
    simp only [Complex.neg_re, norm_neg] at h1 h2
    exact ⟨by linarith, h2⟩
  obtain ⟨x₀, hx₀⟩ := selberg_ambiguity_negligible_compact hSD hKc' hσ₀ hR0 hR hK' ε hε
  refine ⟨x₀, fun x hx z hz => ?_⟩
  have := hx₀ x hx (-z) (by simpa using hz)
  simpa using this

end Parity
