import Mathlib

/-!
# Alternating forms have even rank (ROADMAP §2.26, the Selmer side of M4)

Over any field `K`, including characteristic 2, an alternating bilinear form `B` (`B x x = 0`) on a
finite-dimensional space `V` has a radical whose dimension has the parity of `dim V`.

Why this is in the repository: in 2-descent, the 2-Selmer group of a curve whose bad places are `k` primes is the
kernel of a `k × k` (or `2k × 2k`) matrix of local symbols, and the Cassels–Tate pairing makes the relevant form
alternating. So the *parity* of the Selmer rank is the parity of the size of the matrix, i.e. of the number of
primes, and not of any of the Legendre symbols in it: arithmetic geometry's local data are invisible to parity.
This file proves only the linear algebra; the link to Selmer groups is the literature's (A15) and is not formalised.
-/

namespace Parity

open Module LinearMap LinearMap.BilinForm

theorem alt_finrank_ker_mod_two {K : Type*} [Field K] :
    ∀ (n : ℕ) {V : Type*} [AddCommGroup V] [Module K V] [FiniteDimensional K V]
      (B : LinearMap.BilinForm K V), B.IsAlt → finrank K V = n →
      finrank K (LinearMap.ker B) % 2 = n % 2 := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro V _ _ _ B hB hn
  by_cases h0 : ∀ x y : V, B x y = 0
  · have : LinearMap.ker B = ⊤ := by
      ext v; simp only [LinearMap.mem_ker, Submodule.mem_top, iff_true]; ext y; exact h0 v y
    rw [this, finrank_top, hn]
  push Not at h0
  obtain ⟨x, y, hxy⟩ := h0
  have hR : B.IsRefl := hB.isRefl
  have hxx : B x x = 0 := hB.self_eq_zero x
  have hyy : B y y = 0 := hB.self_eq_zero y
  have hyx : B y x = -B x y := (hB.neg_eq x y).symm
  set W : Submodule K V := Submodule.span K (Set.range ![x, y]) with hW
  have memW : ∀ w ∈ W, ∃ a b : K, a • x + b • y = w := by
    intro w hw
    obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun K).mp hw
    exact ⟨c 0, c 1, by rw [← hc, Fin.sum_univ_two]; rfl⟩
  have hxW : x ∈ W := Submodule.subset_span ⟨0, rfl⟩
  have hyW : y ∈ W := Submodule.subset_span ⟨1, rfl⟩
  -- B restricted to W is nondegenerate
  have hRW : (B.restrict W).IsRefl := fun a b h => hR a b h
  have hnd : (B.restrict W).Nondegenerate := by
    show LinearMap.Nondegenerate (B.restrict W)
    rw [LinearMap.IsRefl.nondegenerate_iff_separatingLeft hRW]
    rintro ⟨w, hw⟩ hw0
    obtain ⟨a, b, rfl⟩ := memW w hw
    have h1 := hw0 ⟨y, hyW⟩
    have h2 := hw0 ⟨x, hxW⟩
    simp only [BilinForm.restrict_apply, LinearMap.domRestrict_apply, map_add, map_smul, LinearMap.add_apply,
      LinearMap.smul_apply, smul_eq_mul, hxx, hyy, hyx] at h1 h2
    have ha : a = 0 := by
      have : a * B x y = 0 := by linear_combination h1
      exact (mul_eq_zero.mp this).resolve_right hxy
    have hb : b = 0 := by
      have : b * B x y = 0 := by linear_combination -h2
      exact (mul_eq_zero.mp this).resolve_right hxy
    simp [ha, hb]
  have hc : IsCompl W (B.orthogonal W) := isCompl_orthogonal_of_restrict_nondegenerate hR hnd
  set U := B.orthogonal W with hU
  -- dim W = 2
  have hli : LinearIndependent K ![x, y] := by
    rw [LinearIndependent.pair_iff]
    intro s t hst
    have h1 : B (s • x + t • y) y = 0 := by rw [hst]; simp
    have h2 : B (s • x + t • y) x = 0 := by rw [hst]; simp
    simp only [map_add, map_smul, LinearMap.add_apply, LinearMap.smul_apply, smul_eq_mul, hxx, hyy,
      hyx] at h1 h2
    constructor
    · have : s * B x y = 0 := by linear_combination h1
      exact (mul_eq_zero.mp this).resolve_right hxy
    · have : t * B x y = 0 := by linear_combination -h2
      exact (mul_eq_zero.mp this).resolve_right hxy
  have hW2 : finrank K W = 2 := by
    rw [hW, finrank_span_eq_card hli]; simp
  have hsum : finrank K W + finrank K U = n := by
    rw [← hn]; exact Submodule.finrank_add_eq_of_isCompl hc
  have hUn : finrank K U = n - 2 := by omega
  -- the kernel of B lies in U and equals the kernel of B restricted to U
  have hkerU : LinearMap.ker B ≤ U := by
    intro v hv w hw
    have : B v w = 0 := by rw [LinearMap.mem_ker.mp hv]; rfl
    exact hR v w this
  have horth : ∀ u ∈ U, ∀ w ∈ W, B u w = 0 := fun u hu w hw => hR w u (hu w hw)
  have hker : LinearMap.ker (B.restrict U) = (LinearMap.ker B).comap U.subtype :=
    ker_restrict_eq_of_codisjoint hc.symm.codisjoint horth
  have hfr : finrank K (LinearMap.ker (B.restrict U)) = finrank K (LinearMap.ker B) := by
    rw [hker]; exact (Submodule.comapSubtypeEquivOfLe hkerU).finrank_eq
  have hBU : (B.restrict U).IsAlt := fun u => hB.self_eq_zero u
  have := ih (n - 2) (by omega) (B.restrict U) hBU hUn
  rw [← hfr, this]
  omega

/-- The form used in the text: `dim ker B ≡ dim V (mod 2)` for alternating `B`. -/
theorem alt_finrank_ker_mod_two' {K V : Type*} [Field K] [AddCommGroup V] [Module K V]
    [FiniteDimensional K V] (B : LinearMap.BilinForm K V) (hB : B.IsAlt) :
    finrank K (LinearMap.ker B) % 2 = finrank K V % 2 :=
  alt_finrank_ker_mod_two _ B hB rfl

end Parity
