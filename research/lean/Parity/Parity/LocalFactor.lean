import Mathlib

/-!
# The local factor of the spectral singular series (paper-S2 §3), as exact algebra

With `q = 1/p`, `k = v_p(h)`, the closed form of the local mean `E_p(z, w; h)` of `z^{v_p(n)} w^{v_p(n+h)}` is
`EPair z w q k`, and `E_p(z) = ESingle z q`. This file proves, as identities of rational functions over `ℂ`
under explicit non-vanishing hypotheses:

* `localRatio_eq`: `EPair z w q k / (ESingle z q · ESingle w q) = α₀ + α₁ (zwq)^k` for every `k`, with
  `α₁ = -κ q (1 - q² zw) / ((1 - q)² (1 - q zw))`, `κ = (1 - z)(1 - w)` (the decomposition behind the p-adic pole
  terms of paper-S2 §2, and the closed form of α₁ found by the second adversarial reader);
* `local_mean_one`: `α₀ + α₁ (1 - q)/(1 - zw q²) = 1`, i.e. averaging over `h` with `P(v_p(h) = k) = (1-q)q^k`
  gives mean `1` (the local reason why the mean of 𝔖(z, w; h) over `h` is `1`).

What this file does NOT prove: that `EPair` is the local density (checked by enumeration mod `p^K` within an
error budget, claim T4, and a unit test). That is a finite counting statement, a later target.
-/

namespace Parity

/-- `E_p(z) = (1 - q)/(1 - qz)`, `q = 1/p`. -/
noncomputable def ESingle (z q : ℂ) : ℂ := (1 - q) / (1 - q * z)

/-- `β_p(w) = (p - 2)/(p - 1) + (1 - q) w / ((p - 1)(1 - w/p))`, written in `q = 1/p`. -/
noncomputable def betaLoc (w q : ℂ) : ℂ := (1 - 2 * q) / (1 - q) + q * w / (1 - q * w)

/-- The closed form of `E_p(z, w; h)` for `v_p(h) = k` (paper-S2 §3). -/
noncomputable def EPair (z w q : ℂ) (k : ℕ) : ℂ :=
  (1 - q) * ((∑ a ∈ Finset.range k, (q * z * w) ^ a) + (q * z * w) ^ k * betaLoc w q +
    w ^ k * (q * z) ^ (k + 1) / (1 - q * z))

noncomputable def alpha0 (z w q : ℂ) : ℂ := (1 - q) / ((1 - q * z * w) * (ESingle z q * ESingle w q))

noncomputable def alpha1 (z w q : ℂ) : ℂ :=
  -((1 - z) * (1 - w)) * q * (1 - q ^ 2 * z * w) / ((1 - q) ^ 2 * (1 - q * z * w))

/-- **The decomposition.** For every `k`, `f_p(k) = α₀ + α₁ (zwq)^k`. -/
theorem localRatio_eq (z w q : ℂ) (k : ℕ) (hq : 1 - q ≠ 0) (hz : 1 - q * z ≠ 0)
    (hw : 1 - q * w ≠ 0) (hzw : 1 - q * z * w ≠ 0) :
    EPair z w q k / (ESingle z q * ESingle w q) = alpha0 z w q + alpha1 z w q * (z * w * q) ^ k := by
  have hr : q * z * w ≠ 1 := fun h => hzw (by rw [h]; ring)
  have hgeom : ∑ a ∈ Finset.range k, (q * z * w) ^ a = ((q * z * w) ^ k - 1) / (q * z * w - 1) :=
    geom_sum_eq hr k
  have hr' : q * z * w - 1 ≠ 0 := sub_ne_zero.mpr hr
  have hpow : (z * w * q) ^ k = (q * z * w) ^ k := by ring
  have hpow2 : w ^ k * (q * z) ^ (k + 1) = (q * z) * (q * z * w) ^ k := by
    rw [pow_succ, mul_pow]; ring
  rw [hpow]
  unfold EPair alpha0 alpha1 betaLoc ESingle
  rw [hgeom, hpow2]
  generalize (q * z * w) ^ k = t
  have hq0 : (1 - q) ^ 2 ≠ 0 := pow_ne_zero 2 hq
  field_simp [hq, hz, hw, hzw, hr', hq0]
  ring

/-- **The local mean value.** `α₀ + α₁ (1 - q)/(1 - zw q²) = 1`. -/
theorem local_mean_one (z w q : ℂ) (hq : 1 - q ≠ 0) (hz : 1 - q * z ≠ 0)
    (hw : 1 - q * w ≠ 0) (hzw : 1 - q * z * w ≠ 0) (hzw2 : 1 - z * w * q ^ 2 ≠ 0) :
    alpha0 z w q + alpha1 z w q * (1 - q) / (1 - z * w * q ^ 2) = 1 := by
  have h2 : 1 - q ^ 2 * z * w ≠ 0 := by
    intro h; apply hzw2; linear_combination h
  have hq0 : (1 - q) ^ 2 ≠ 0 := pow_ne_zero 2 hq
  unfold alpha0 alpha1 ESingle
  field_simp [hq, hz, hw, hzw, hzw2, h2, hq0]
  ring

end Parity
