import Mathlib

/-!
# Pintz's criterion with Maynard weights: the combinatorial deductions (explore/pintz-maynard/note.md)

**Analytic input, as a named hypothesis** `hyp_pintzMaynard H r` (proved on paper for admissible 5-tuples from
Maynard's Proposition 4.1, Bombieri–Vinogradov for the primes and for `λ`, and `M₅ > 2`; not formalised): for
infinitely many `n`, either (i) two members of `n + H` are prime, or (ii) some `n + h` (`h ∈ H`) is prime and
`λ(n + r) = −1`.

Here: `admissible` is decided for concrete tuples; for general `(H, r)` the criterion yields shifts in the finite set
`(H − H)⁺ ∪ (r − H)`; Theorems A (`|d| ≤ 12`), A″ (`0 < d ≤ 14`) and the dichotomy A′ follow for `H = {0,2,6,8,12}`.
Shifts are integers; `λ` is evaluated at `(p + d).toNat` and only `p + d ≥ 1` is used.
-/

namespace Parity

open ArithmeticFunction
open scoped ArithmeticFunction.Omega

/-- `H` is admissible: for every prime `p`, some residue class mod `p` misses `H`. It suffices to check `p ≤ #H`;
here we check the primes up to `bound`, which for the tuples below covers all `p ≤ #H`. -/
def admissibleUpTo (H : Finset ℕ) (bound : ℕ) : Prop :=
  ∀ p ∈ (Finset.range (bound + 1)).filter Nat.Prime, ∃ a < p, ∀ h ∈ H, h % p ≠ a

instance (H : Finset ℕ) (bound : ℕ) : Decidable (admissibleUpTo H bound) := by
  unfold admissibleUpTo; infer_instance

/-- The tuple. -/
def Hpm : Finset ℕ := {0, 2, 6, 8, 12}

/-- `{0,2,6,8,12}` misses a class modulo every prime `p ≤ 5` (hence modulo every prime, since `#H = 5`). -/
theorem Hpm_admissible : admissibleUpTo Hpm 5 := by decide

/-- The criterion for the pair `(H, r)` (hypothesis; proved on paper for admissible 5-tuples). -/
def hyp_pintzMaynard (H : Finset ℕ) (r : ℕ) : Prop :=
  Set.Infinite {n : ℕ | (∃ h₁ ∈ H, ∃ h₂ ∈ H, h₁ < h₂ ∧ (n + h₁).Prime ∧ (n + h₂).Prime) ∨
                        (∃ h ∈ H, (n + h).Prime ∧ liouville (n + r) = -1)}

/-- Shifts produced by the criterion: positive differences of `H`, and `r − h`. -/
def shifts (H : Finset ℕ) (r : ℕ) : Finset ℤ :=
  ((H ×ˢ H).filter (fun x => x.1 < x.2)).image (fun x => (x.2 : ℤ) - x.1) ∪ H.image (fun h : ℕ => (r : ℤ) - (h : ℤ))

/-- The set of primes `p` with `λ(p + d) = −1` (and `p + d ≥ 1`). -/
def goodPrimes (d : ℤ) : Set ℕ := {p : ℕ | p.Prime ∧ 1 ≤ (p : ℤ) + d ∧ liouville ((p : ℤ) + d).toNat = -1}

lemma witness {H : Finset ℕ} {r n : ℕ} (hr : 1 ≤ r)
    (hn : (∃ h₁ ∈ H, ∃ h₂ ∈ H, h₁ < h₂ ∧ (n + h₁).Prime ∧ (n + h₂).Prime) ∨
          (∃ h ∈ H, (n + h).Prime ∧ liouville (n + r) = -1)) :
    ∃ p : ℕ, n ≤ p ∧ ∃ d ∈ shifts H r, p ∈ goodPrimes d := by
  rcases hn with ⟨h₁, hh₁, h₂, hh₂, hlt, hp₁, hp₂⟩ | ⟨h, hh, hp, hl⟩
  · refine ⟨n + h₁, by omega, (h₂ : ℤ) - h₁, ?_, hp₁, by omega, ?_⟩
    · exact Finset.mem_union_left _ (Finset.mem_image.mpr ⟨(h₁, h₂), Finset.mem_filter.mpr
        ⟨Finset.mem_product.mpr ⟨hh₁, hh₂⟩, hlt⟩, rfl⟩)
    · have : ((↑(n + h₁) : ℤ) + (↑h₂ - ↑h₁)).toNat = n + h₂ := by omega
      rw [this, liouville_apply hp₂.ne_zero, cardFactors_apply_prime hp₂]; norm_num
  · refine ⟨n + h, by omega, (r : ℤ) - h, Finset.mem_union_right _ (Finset.mem_image.mpr ⟨h, hh, rfl⟩),
      hp, by omega, ?_⟩
    have : ((↑(n + h) : ℤ) + (↑r - ↑h)).toNat = n + r := by omega
    rw [this]; exact hl

/-- **General deduction**: the criterion for `(H, r)` gives a shift `d ∈ shifts H r` with infinitely many primes `p`
satisfying `λ(p + d) = −1`. -/
theorem exists_shift_of_hyp {H : Finset ℕ} {r : ℕ} (hr : 1 ≤ r) (h : hyp_pintzMaynard H r) :
    ∃ d ∈ shifts H r, Set.Infinite (goodPrimes d) := by
  have hunion : Set.Infinite (⋃ d ∈ (shifts H r : Set ℤ), goodPrimes d) := by
    refine Set.infinite_of_forall_exists_gt (fun N => ?_)
    obtain ⟨n, hn, hnN⟩ := h.exists_gt N
    obtain ⟨p, hnp, d, hd, hp⟩ := witness hr hn
    exact ⟨p, Set.mem_biUnion hd hp, by omega⟩
  by_contra hne
  push Not at hne
  exact hunion (Set.Finite.biUnion (shifts H r).finite_toSet (fun d hd => hne d hd))

/-- **Theorem A**: some even `d`, `0 < |d| ≤ 12`, has `λ(p + d) = −1` for infinitely many primes `p`. -/
theorem theoremA_of_hyp (h : hyp_pintzMaynard Hpm 4) :
    ∃ d : ℤ, d ≠ 0 ∧ |d| ≤ 12 ∧ Even d ∧ Set.Infinite (goodPrimes d) := by
  obtain ⟨d, hd, hinf⟩ := exists_shift_of_hyp (by norm_num) h
  have hp : d ≠ 0 ∧ |d| ≤ 12 ∧ Even d := by
    simp only [shifts, Finset.mem_union, Finset.mem_image, Finset.mem_filter, Finset.mem_product, Prod.exists, Hpm,
      Finset.mem_insert, Finset.mem_singleton] at hd
    rcases hd with ⟨a, b, ⟨⟨ha, hb⟩, hab⟩, rfl⟩ | ⟨a, ha, rfl⟩
    · rcases ha with rfl | rfl | rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl | rfl | rfl <;>
        first | omega | exact ⟨by norm_num, by norm_num, by decide⟩
    · rcases ha with rfl | rfl | rfl | rfl | rfl <;> exact ⟨by norm_num, by norm_num, by decide⟩
  exact ⟨d, hp.1, hp.2.1, hp.2.2, hinf⟩

/-- **Theorem A″**: some even `d` with `0 < d ≤ 14` has `λ(p + d) = −1` for infinitely many primes `p`. -/
theorem theoremA''_of_hyp (h : hyp_pintzMaynard Hpm 14) :
    ∃ d : ℤ, 0 < d ∧ d ≤ 14 ∧ Even d ∧ Set.Infinite (goodPrimes d) := by
  obtain ⟨d, hd, hinf⟩ := exists_shift_of_hyp (by norm_num) h
  have hp : 0 < d ∧ d ≤ 14 ∧ Even d := by
    simp only [shifts, Finset.mem_union, Finset.mem_image, Finset.mem_filter, Finset.mem_product, Prod.exists, Hpm,
      Finset.mem_insert, Finset.mem_singleton] at hd
    rcases hd with ⟨a, b, ⟨⟨ha, hb⟩, hab⟩, rfl⟩ | ⟨a, ha, rfl⟩
    · rcases ha with rfl | rfl | rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl | rfl | rfl <;>
        first | omega | exact ⟨by norm_num, by norm_num, by decide⟩
    · rcases ha with rfl | rfl | rfl | rfl | rfl <;> exact ⟨by norm_num, by norm_num, by decide⟩
  exact ⟨d, hp.1, hp.2.1, hp.2.2, hinf⟩

/-- **Theorem A′** (dichotomy): either some `d ∈ {4, 2, −2, −4, −8}` has `λ(p + d) = −1` for infinitely many primes,
or infinitely many primes `p` have another prime in `(p, p + 12]`. -/
theorem theoremA'_of_hyp (h : hyp_pintzMaynard Hpm 4) :
    (∃ d ∈ ({4, 2, -2, -4, -8} : Finset ℤ), Set.Infinite (goodPrimes d)) ∨
      Set.Infinite {p : ℕ | p.Prime ∧ ∃ q, q.Prime ∧ p < q ∧ q ≤ p + 12} := by
  by_contra hne
  push Not at hne
  obtain ⟨hfin, hgap⟩ := hne
  -- split the criterion set into the two cases
  have hsplit : {n : ℕ | (∃ h₁ ∈ Hpm, ∃ h₂ ∈ Hpm, h₁ < h₂ ∧ (n + h₁).Prime ∧ (n + h₂).Prime) ∨
                        (∃ h ∈ Hpm, (n + h).Prime ∧ liouville (n + 4) = -1)} ⊆
      {n : ℕ | ∃ p ∈ {p : ℕ | p.Prime ∧ ∃ q, q.Prime ∧ p < q ∧ q ≤ p + 12}, n ≤ p ∧ p ≤ n + 12} ∪
      {n : ℕ | ∃ d ∈ ({4, 2, -2, -4, -8} : Finset ℤ), ∃ p ∈ goodPrimes d, n ≤ p ∧ p ≤ n + 12} := by
    intro n hn
    rcases hn with ⟨h₁, hh₁, h₂, hh₂, hlt, hp₁, hp₂⟩ | ⟨hh, hhm, hp, hl⟩
    · left
      have hb : h₂ ≤ 12 := by
        simp only [Hpm, Finset.mem_insert, Finset.mem_singleton] at hh₂; omega
      exact ⟨n + h₁, ⟨hp₁, n + h₂, hp₂, by omega, by omega⟩, by omega, by omega⟩
    · right
      have hb : hh ≤ 12 := by
        simp only [Hpm, Finset.mem_insert, Finset.mem_singleton] at hhm; omega
      refine ⟨4 - (hh : ℤ), ?_, n + hh, ⟨hp, by omega, ?_⟩, by omega, by omega⟩
      · simp only [Hpm, Finset.mem_insert, Finset.mem_singleton] at hhm
        rcases hhm with rfl | rfl | rfl | rfl | rfl <;> decide
      · have : ((↑(n + hh) : ℤ) + (4 - ↑hh)).toNat = n + 4 := by omega
        rw [this]; exact hl
  -- each of the two sets on the right is finite
  have hA : Set.Finite {n : ℕ | ∃ p ∈ {p : ℕ | p.Prime ∧ ∃ q, q.Prime ∧ p < q ∧ q ≤ p + 12}, n ≤ p ∧ p ≤ n + 12} := by
    obtain ⟨M, hM⟩ := hgap.bddAbove
    refine (Set.finite_Iic M).subset (fun n hn => ?_)
    obtain ⟨p, hp, hnp, -⟩ := hn
    exact le_trans hnp (hM hp)
  have hB : Set.Finite {n : ℕ | ∃ d ∈ ({4, 2, -2, -4, -8} : Finset ℤ), ∃ p ∈ goodPrimes d, n ≤ p ∧ p ≤ n + 12} := by
    have hU : Set.Finite (⋃ d ∈ (({4, 2, -2, -4, -8} : Finset ℤ) : Set ℤ), goodPrimes d) :=
      Set.Finite.biUnion (Finset.finite_toSet _) (fun d hd => hfin d hd)
    obtain ⟨M, hM⟩ := hU.bddAbove
    refine (Set.finite_Iic M).subset (fun n hn => ?_)
    obtain ⟨d, hd, p, hp, hnp, -⟩ := hn
    exact le_trans hnp (hM (Set.mem_biUnion hd hp))
  exact h ((hA.union hB).subset hsplit)

/-! ## Theorem B (odd Ω at a rough shift): the deduction

`G` stands for "free of prime factors below `n^c` and `Ω ≤ C`". The analytic criterion gives infinitely many `n` with
`G (n + h)` for all `h ∈ H`, and either two primes among `n + h` (`h ≠ hj`) or one prime there with
`λ(n + hj) = −1`. Odd `Ω` is `λ = −1`. -/

/-- The 6-tuple of Theorem B. -/
def H6 : Finset ℕ := {0, 4, 6, 10, 12, 16}

theorem H6_admissible : admissibleUpTo H6 6 := by decide

/-- The criterion of Theorem B for `(H, hj, G)` (hypothesis; proved on paper via the slicing lemma, Maynard's
Lemma 6.3, BV for primes and for `λ`, and Polymath's roughness bound). -/
def hyp_pintzMaynardB (H : Finset ℕ) (hj : ℕ) (G : ℕ → Prop) : Prop :=
  Set.Infinite {n : ℕ | (∀ h ∈ H, G (n + h)) ∧
    ((∃ h₁ ∈ H, ∃ h₂ ∈ H, h₁ ≠ hj ∧ h₂ ≠ hj ∧ h₁ < h₂ ∧ (n + h₁).Prime ∧ (n + h₂).Prime) ∨
     (∃ h ∈ H, h ≠ hj ∧ (n + h).Prime ∧ liouville (n + hj) = -1))}

/-- Primes `p` with `G (p + d)` and `λ(p + d) = −1`. -/
def goodPrimesB (G : ℕ → Prop) (d : ℤ) : Set ℕ :=
  {p : ℕ | p.Prime ∧ 1 ≤ (p : ℤ) + d ∧ G ((p : ℤ) + d).toNat ∧ liouville ((p : ℤ) + d).toNat = -1}

/-- **Theorem B** (from the criterion with `H = {0,4,6,10,12,16}`, `hj = 6`): some `d` with `0 < |d| ≤ 16` has
infinitely many primes `p` with `G (p + d)` and `λ(p + d) = −1`. -/
theorem theoremB_of_hyp (G : ℕ → Prop) (h : hyp_pintzMaynardB H6 6 G) :
    ∃ d : ℤ, d ≠ 0 ∧ |d| ≤ 16 ∧ Set.Infinite (goodPrimesB G d) := by
  let D : Finset ℤ := (Finset.Icc (-16 : ℤ) 16).erase 0
  have hunion : Set.Infinite (⋃ d ∈ (D : Set ℤ), goodPrimesB G d) := by
    refine Set.infinite_of_forall_exists_gt (fun N => ?_)
    obtain ⟨n, ⟨hG, hn⟩, hnN⟩ := h.exists_gt N
    rcases hn with ⟨h₁, hh₁, h₂, hh₂, -, -, hlt, hp₁, hp₂⟩ | ⟨h₀, hh₀, hne, hp, hl⟩
    · have hb₁ : h₁ ≤ 16 := by simp only [H6, Finset.mem_insert, Finset.mem_singleton] at hh₁; omega
      have hb₂ : h₂ ≤ 16 := by simp only [H6, Finset.mem_insert, Finset.mem_singleton] at hh₂; omega
      refine ⟨n + h₁, Set.mem_biUnion (x := (h₂ : ℤ) - h₁) ?_ ⟨hp₁, by omega, ?_, ?_⟩, by omega⟩
      · simp only [D, Finset.coe_erase, Set.mem_diff, Finset.mem_coe, Finset.mem_Icc, Set.mem_singleton_iff]
        omega
      · have : ((↑(n + h₁) : ℤ) + (↑h₂ - ↑h₁)).toNat = n + h₂ := by omega
        rw [this]; exact hG h₂ hh₂
      · have : ((↑(n + h₁) : ℤ) + (↑h₂ - ↑h₁)).toNat = n + h₂ := by omega
        rw [this, liouville_apply hp₂.ne_zero, cardFactors_apply_prime hp₂]; norm_num
    · have hb₀ : h₀ ≤ 16 := by simp only [H6, Finset.mem_insert, Finset.mem_singleton] at hh₀; omega
      refine ⟨n + h₀, Set.mem_biUnion (x := (6 : ℤ) - h₀) ?_ ⟨hp, by omega, ?_, ?_⟩, by omega⟩
      · simp only [D, Finset.coe_erase, Set.mem_diff, Finset.mem_coe, Finset.mem_Icc, Set.mem_singleton_iff]
        omega
      · have : ((↑(n + h₀) : ℤ) + (6 - ↑h₀)).toNat = n + 6 := by omega
        rw [this]; exact hG 6 (by simp [H6])
      · have : ((↑(n + h₀) : ℤ) + (6 - ↑h₀)).toNat = n + 6 := by omega
        rw [this]; exact hl
  by_contra hne
  push Not at hne
  apply hunion
  refine Set.Finite.biUnion (Finset.finite_toSet D) (fun d hd => ?_)
  simp only [D, Finset.coe_erase, Set.mem_diff, Finset.mem_coe, Finset.mem_Icc, Set.mem_singleton_iff] at hd
  exact hne d hd.2 (abs_le.mpr ⟨hd.1.1, hd.1.2⟩)

/-! ## Step 1 of the proof, formalised: positivity of a weighted sum forces the criterion

`f n = Σ_{h ∈ H} 1_P(n + h) − (1 + λ(n + r))/2`. If neither (i) nor (ii) holds at `n`, then `f n ≤ 0`.
Hence if for all large `N` some non-negative weight `w` has `Σ_{N < n ≤ 2N} w n · f n > 0`, the criterion
`hyp_pintzMaynard H r` holds. The positivity itself is the output of Maynard's sieve (Proposition 1 of the paper,
via Maynard's Proposition 4.1, BV for primes and for `λ`, and `M₅ > 2`); it is the named hypothesis
`hyp_weightedPositive`. -/

/-- The test function of Step 1. -/
noncomputable def pmF (H : Finset ℕ) (r n : ℕ) : ℝ :=
  (∑ h ∈ H, if (n + h).Prime then (1 : ℝ) else 0) - (1 + (liouville (n + r) : ℝ)) / 2

lemma liouville_cases (m : ℕ) (hm : m ≠ 0) : liouville m = 1 ∨ liouville m = -1 := by
  rw [liouville_apply hm]; exact neg_one_pow_eq_or ℤ _

/-- Step 1: outside the criterion set, `f n ≤ 0`. -/
lemma pmF_nonpos {H : Finset ℕ} {r n : ℕ} (hr : 1 ≤ r)
    (hno : ¬ ((∃ h₁ ∈ H, ∃ h₂ ∈ H, h₁ < h₂ ∧ (n + h₁).Prime ∧ (n + h₂).Prime) ∨
              (∃ h ∈ H, (n + h).Prime ∧ liouville (n + r) = -1))) :
    pmF H r n ≤ 0 := by
  push Not at hno
  obtain ⟨h1, h2⟩ := hno
  unfold pmF
  have hcase := liouville_cases (n + r) (by omega)
  -- the number of primes in n + H is at most 1
  have hle : (∑ h ∈ H, if (n + h).Prime then (1 : ℝ) else 0) ≤ 1 := by
    rw [Finset.sum_boole]
    have : ((H.filter (fun h => (n + h).Prime)).card : ℝ) ≤ 1 := by
      have hc : (H.filter (fun h => (n + h).Prime)).card ≤ 1 := by
        rw [Finset.card_le_one]
        intro a ha b hb
        simp only [Finset.mem_filter] at ha hb
        by_contra hab
        rcases lt_or_gt_of_ne hab with hlt | hlt
        · exact h1 a ha.1 b hb.1 hlt ha.2 hb.2
        · exact h1 b hb.1 a ha.1 hlt hb.2 ha.2
      exact_mod_cast hc
    simpa using this
  by_cases hp : ∃ h ∈ H, (n + h).Prime
  · obtain ⟨h, hh, hph⟩ := hp
    have hl : liouville (n + r) = 1 := by
      rcases hcase with h' | h'
      · exact h'
      · exact absurd h' (h2 h hh hph)
    rw [hl]; push_cast; linarith
  · push Not at hp
    have h0 : (∑ h ∈ H, if (n + h).Prime then (1 : ℝ) else 0) = 0 :=
      Finset.sum_eq_zero (fun h hh => by simp [hp h hh])
    rw [h0]
    rcases hcase with h' | h' <;> rw [h'] <;> norm_num

/-- The analytic output of Maynard's sieve, as a named hypothesis: for all large `N` there is a non-negative
weight with positive weighted sum of `f` over `(N, 2N]`. -/
def hyp_weightedPositive (H : Finset ℕ) (r : ℕ) : Prop :=
  ∀ N₀ : ℕ, ∃ N ≥ N₀, ∃ w : ℕ → ℝ, (∀ n, 0 ≤ w n) ∧
    0 < ∑ n ∈ Finset.Ioc N (2 * N), w n * pmF H r n

/-- **Step 1 + infinitude**: weighted positivity implies the criterion. -/
theorem hyp_of_weightedPositive {H : Finset ℕ} {r : ℕ} (hr : 1 ≤ r) (h : hyp_weightedPositive H r) :
    hyp_pintzMaynard H r := by
  refine Set.infinite_of_forall_exists_gt (fun M => ?_)
  obtain ⟨N, hN, w, hw, hpos⟩ := h (M + 1)
  by_contra hnone
  push Not at hnone
  apply absurd hpos
  push Not
  refine Finset.sum_nonpos (fun n hn => ?_)
  simp only [Finset.mem_Ioc] at hn
  have hnot : n ∉ {n : ℕ | (∃ h₁ ∈ H, ∃ h₂ ∈ H, h₁ < h₂ ∧ (n + h₁).Prime ∧ (n + h₂).Prime) ∨
                        (∃ h ∈ H, (n + h).Prime ∧ liouville (n + r) = -1)} := by
    intro hmem; have := hnone n hmem; omega
  exact mul_nonpos_of_nonneg_of_nonpos (hw n) (pmF_nonpos hr hnot)

/-- **Theorem A from weighted positivity.** -/
theorem theoremA_of_weightedPositive (h : hyp_weightedPositive Hpm 4) :
    ∃ d : ℤ, d ≠ 0 ∧ |d| ≤ 12 ∧ Even d ∧ Set.Infinite (goodPrimes d) :=
  theoremA_of_hyp (hyp_of_weightedPositive (by norm_num) h)

/-- Step 1 for Theorem B: the in-tuple test function. -/
noncomputable def pmFB (H : Finset ℕ) (hj n : ℕ) : ℝ :=
  (∑ h ∈ H.erase hj, if (n + h).Prime then (1 : ℝ) else 0) - (1 + (liouville (n + hj) : ℝ)) / 2

lemma pmFB_nonpos {H : Finset ℕ} {hj n : ℕ} (hn0 : n + hj ≠ 0)
    (hno : ¬ ((∃ h₁ ∈ H, ∃ h₂ ∈ H, h₁ ≠ hj ∧ h₂ ≠ hj ∧ h₁ < h₂ ∧ (n + h₁).Prime ∧ (n + h₂).Prime) ∨
              (∃ h ∈ H, h ≠ hj ∧ (n + h).Prime ∧ liouville (n + hj) = -1))) :
    pmFB H hj n ≤ 0 := by
  push Not at hno
  obtain ⟨h1, h2⟩ := hno
  unfold pmFB
  have hcase : liouville (n + hj) = 1 ∨ liouville (n + hj) = -1 := liouville_cases _ hn0
  have hle : (∑ h ∈ H.erase hj, if (n + h).Prime then (1 : ℝ) else 0) ≤ 1 := by
    rw [Finset.sum_boole]
    have hc : ((H.erase hj).filter (fun h => (n + h).Prime)).card ≤ 1 := by
      rw [Finset.card_le_one]
      intro a ha b hb
      simp only [Finset.mem_filter, Finset.mem_erase] at ha hb
      by_contra hab
      rcases lt_or_gt_of_ne hab with hlt | hlt
      · exact h1 a ha.1.2 b hb.1.2 ha.1.1 hb.1.1 hlt ha.2 hb.2
      · exact h1 b hb.1.2 a ha.1.2 hb.1.1 ha.1.1 hlt hb.2 ha.2
    exact_mod_cast hc
  by_cases hp : ∃ h ∈ H.erase hj, (n + h).Prime
  · obtain ⟨h, hh, hph⟩ := hp
    rw [Finset.mem_erase] at hh
    have hl : liouville (n + hj) = 1 := by
      rcases hcase with h' | h'
      · exact h'
      · exact absurd h' (h2 h hh.2 hh.1 hph)
    rw [hl]; push_cast; linarith
  · push Not at hp
    have h0 : (∑ h ∈ H.erase hj, if (n + h).Prime then (1 : ℝ) else 0) = 0 :=
      Finset.sum_eq_zero (fun h hh => by simp [hp h hh])
    rw [h0]
    rcases hcase with h' | h' <;> rw [h'] <;> norm_num

/-- Weighted positivity for Theorem B: non-negative weights supported on `n` with every `n + h` satisfying `G`. -/
def hyp_weightedPositiveB (H : Finset ℕ) (hj : ℕ) (G : ℕ → Prop) : Prop :=
  ∀ N₀ : ℕ, ∃ N ≥ N₀, ∃ w : ℕ → ℝ, (∀ n, 0 ≤ w n) ∧ (∀ n, w n ≠ 0 → ∀ h ∈ H, G (n + h)) ∧
    0 < ∑ n ∈ Finset.Ioc N (2 * N), w n * pmFB H hj n

theorem hypB_of_weightedPositive {H : Finset ℕ} {hj : ℕ} {G : ℕ → Prop}
    (h : hyp_weightedPositiveB H hj G) : hyp_pintzMaynardB H hj G := by
  refine Set.infinite_of_forall_exists_gt (fun M => ?_)
  obtain ⟨N, hN, w, hw, hsupp, hpos⟩ := h (M + 1)
  by_contra hnone
  push Not at hnone
  apply absurd hpos
  push Not
  refine Finset.sum_nonpos (fun n hn => ?_)
  simp only [Finset.mem_Ioc] at hn
  by_cases hw0 : w n = 0
  · simp [hw0]
  · have hG := hsupp n hw0
    have hnot : ¬ ((∃ h₁ ∈ H, ∃ h₂ ∈ H, h₁ ≠ hj ∧ h₂ ≠ hj ∧ h₁ < h₂ ∧ (n + h₁).Prime ∧ (n + h₂).Prime) ∨
                   (∃ h ∈ H, h ≠ hj ∧ (n + h).Prime ∧ liouville (n + hj) = -1)) := by
      intro hc
      have := hnone n ⟨hG, hc⟩
      omega
    exact mul_nonpos_of_nonneg_of_nonpos (hw n) (pmFB_nonpos (by omega) hnot)

/-- **Theorem B from weighted positivity.** -/
theorem theoremB_of_weightedPositive (G : ℕ → Prop) (h : hyp_weightedPositiveB H6 6 G) :
    ∃ d : ℤ, d ≠ 0 ∧ |d| ≤ 16 ∧ Set.Infinite (goodPrimesB G d) :=
  theoremB_of_hyp G (hypB_of_weightedPositive h)

/-! ## Completing the statements (after the statement check f279c52) -/

/-- With `r ∉ H`, no shift is `0`. -/
lemma shifts_ne_zero {H : Finset ℕ} {r : ℕ} (hrH : r ∉ H) : ∀ d ∈ shifts H r, d ≠ 0 := by
  intro d hd
  simp only [shifts, Finset.mem_union, Finset.mem_image, Finset.mem_filter, Finset.mem_product, Prod.exists] at hd
  rcases hd with ⟨a, b, ⟨⟨-, -⟩, hab⟩, rfl⟩ | ⟨a, ha, rfl⟩
  · omega
  · intro h0
    have : a = r := by omega
    exact hrH (this ▸ ha)

/-- **Theorem A″, second clause**: some `d` with `0 < d ≤ 13` (`r = 13`). -/
theorem theoremA''13_of_hyp (h : hyp_pintzMaynard Hpm 13) :
    ∃ d : ℤ, 0 < d ∧ d ≤ 13 ∧ Set.Infinite (goodPrimes d) := by
  obtain ⟨d, hd, hinf⟩ := exists_shift_of_hyp (by norm_num) h
  have hp : 0 < d ∧ d ≤ 13 := by
    simp only [shifts, Finset.mem_union, Finset.mem_image, Finset.mem_filter, Finset.mem_product, Prod.exists, Hpm,
      Finset.mem_insert, Finset.mem_singleton] at hd
    rcases hd with ⟨a, b, ⟨⟨ha, hb⟩, hab⟩, rfl⟩ | ⟨a, ha, rfl⟩
    · rcases ha with rfl | rfl | rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl | rfl | rfl <;> omega
    · rcases ha with rfl | rfl | rfl | rfl | rfl <;> omega
  exact ⟨d, hp.1, hp.2, hinf⟩

/-- **Odd-shift dichotomy** (`r = 5`): either some odd `d ∈ {5, 3, −1, −3, −7}` has `λ(p+d) = −1` for infinitely
many primes, or infinitely many primes `p` have another prime in `(p, p + 12]`. -/
theorem theoremA'odd_of_hyp (h : hyp_pintzMaynard Hpm 5) :
    (∃ d ∈ ({5, 3, -1, -3, -7} : Finset ℤ), Set.Infinite (goodPrimes d)) ∨
      Set.Infinite {p : ℕ | p.Prime ∧ ∃ q, q.Prime ∧ p < q ∧ q ≤ p + 12} := by
  by_contra hne
  push Not at hne
  obtain ⟨hfin, hgap⟩ := hne
  have hsplit : {n : ℕ | (∃ h₁ ∈ Hpm, ∃ h₂ ∈ Hpm, h₁ < h₂ ∧ (n + h₁).Prime ∧ (n + h₂).Prime) ∨
                        (∃ h ∈ Hpm, (n + h).Prime ∧ liouville (n + 5) = -1)} ⊆
      {n : ℕ | ∃ p ∈ {p : ℕ | p.Prime ∧ ∃ q, q.Prime ∧ p < q ∧ q ≤ p + 12}, n ≤ p ∧ p ≤ n + 12} ∪
      {n : ℕ | ∃ d ∈ ({5, 3, -1, -3, -7} : Finset ℤ), ∃ p ∈ goodPrimes d, n ≤ p ∧ p ≤ n + 12} := by
    intro n hn
    rcases hn with ⟨h₁, hh₁, h₂, hh₂, hlt, hp₁, hp₂⟩ | ⟨hh, hhm, hp, hl⟩
    · left
      have hb : h₂ ≤ 12 := by
        simp only [Hpm, Finset.mem_insert, Finset.mem_singleton] at hh₂; omega
      exact ⟨n + h₁, ⟨hp₁, n + h₂, hp₂, by omega, by omega⟩, by omega, by omega⟩
    · right
      have hb : hh ≤ 12 := by
        simp only [Hpm, Finset.mem_insert, Finset.mem_singleton] at hhm; omega
      refine ⟨5 - (hh : ℤ), ?_, n + hh, ⟨hp, by omega, ?_⟩, by omega, by omega⟩
      · simp only [Hpm, Finset.mem_insert, Finset.mem_singleton] at hhm
        rcases hhm with rfl | rfl | rfl | rfl | rfl <;> decide
      · have : ((↑(n + hh) : ℤ) + (5 - ↑hh)).toNat = n + 5 := by omega
        rw [this]; exact hl
  have hA : Set.Finite {n : ℕ | ∃ p ∈ {p : ℕ | p.Prime ∧ ∃ q, q.Prime ∧ p < q ∧ q ≤ p + 12}, n ≤ p ∧ p ≤ n + 12} := by
    obtain ⟨M, hM⟩ := hgap.bddAbove
    exact (Set.finite_Iic M).subset (fun n ⟨p, hp, hnp, _⟩ => le_trans hnp (hM hp))
  have hB : Set.Finite {n : ℕ | ∃ d ∈ ({5, 3, -1, -3, -7} : Finset ℤ), ∃ p ∈ goodPrimes d, n ≤ p ∧ p ≤ n + 12} := by
    have hU : Set.Finite (⋃ d ∈ (({5, 3, -1, -3, -7} : Finset ℤ) : Set ℤ), goodPrimes d) :=
      Set.Finite.biUnion (Finset.finite_toSet _) (fun d hd => hfin d hd)
    obtain ⟨M, hM⟩ := hU.bddAbove
    exact (Set.finite_Iic M).subset (fun n ⟨d, hd, p, hp, hnp, _⟩ => le_trans hnp (hM (Set.mem_biUnion hd hp)))
  exact h ((hA.union hB).subset hsplit)

/-- **Theorem B as printed** (from the criterion): if `G` forces `Ω ≤ C`, then there are an even `d` with
`0 < |d| ≤ 16` and an odd `b ≤ C` such that infinitely many primes `p` have `G (p + d)` and `Ω(p + d) = b`.
(`G m` is to be read as `P⁻(m) > m^{c}` and `Ω(m) ≤ C`; the passage from the sieve's `N^c` to `m^{c/2}` is done on
paper.) -/
theorem theoremB_printed_of_hyp (G : ℕ → Prop) (C : ℕ) (hGC : ∀ m, G m → Ω m ≤ C)
    (h : hyp_pintzMaynardB H6 6 G) :
    ∃ d : ℤ, d ≠ 0 ∧ |d| ≤ 16 ∧ Even d ∧ ∃ b : ℕ, Odd b ∧ b ≤ C ∧
      Set.Infinite {p : ℕ | p.Prime ∧ 1 ≤ (p : ℤ) + d ∧ G ((p : ℤ) + d).toNat ∧ Ω ((p : ℤ) + d).toNat = b} := by
  -- shifts are even: differences within H6, and 6 − h
  let D : Finset ℤ := ((Finset.Icc (-16 : ℤ) 16).erase 0).filter Even
  have hunion : Set.Infinite (⋃ d ∈ (D : Set ℤ), goodPrimesB G d) := by
    refine Set.infinite_of_forall_exists_gt (fun N => ?_)
    obtain ⟨n, ⟨hG, hn⟩, hnN⟩ := h.exists_gt N
    rcases hn with ⟨h₁, hh₁, h₂, hh₂, -, -, hlt, hp₁, hp₂⟩ | ⟨h₀, hh₀, hne, hp, hl⟩
    · refine ⟨n + h₁, Set.mem_biUnion (x := (h₂ : ℤ) - h₁) ?_ ⟨hp₁, by omega, ?_, ?_⟩, by omega⟩
      · simp only [H6, Finset.mem_insert, Finset.mem_singleton] at hh₁ hh₂
        simp only [D, Finset.coe_filter, Finset.mem_erase, Finset.mem_Icc, Set.mem_setOf_eq]
        rcases hh₁ with rfl | rfl | rfl | rfl | rfl | rfl <;> rcases hh₂ with rfl | rfl | rfl | rfl | rfl | rfl <;>
          first | omega | exact ⟨⟨by norm_num, by norm_num, by norm_num⟩, by decide⟩
      · have : ((↑(n + h₁) : ℤ) + (↑h₂ - ↑h₁)).toNat = n + h₂ := by omega
        rw [this]; exact hG h₂ hh₂
      · have : ((↑(n + h₁) : ℤ) + (↑h₂ - ↑h₁)).toNat = n + h₂ := by omega
        rw [this, liouville_apply hp₂.ne_zero, cardFactors_apply_prime hp₂]; norm_num
    · refine ⟨n + h₀, Set.mem_biUnion (x := (6 : ℤ) - h₀) ?_ ⟨hp, by omega, ?_, ?_⟩, by omega⟩
      · simp only [H6, Finset.mem_insert, Finset.mem_singleton] at hh₀
        simp only [D, Finset.coe_filter, Finset.mem_erase, Finset.mem_Icc, Set.mem_setOf_eq]
        rcases hh₀ with rfl | rfl | rfl | rfl | rfl | rfl <;>
          first | omega | exact ⟨⟨by norm_num, by norm_num, by norm_num⟩, by decide⟩
      · have : ((↑(n + h₀) : ℤ) + (6 - ↑h₀)).toNat = n + 6 := by omega
        rw [this]; exact hG 6 (by simp [H6])
      · have : ((↑(n + h₀) : ℤ) + (6 - ↑h₀)).toNat = n + 6 := by omega
        rw [this]; exact hl
  -- some d ∈ D has infinitely many good primes
  obtain ⟨d, hdD, hdinf⟩ : ∃ d ∈ D, Set.Infinite (goodPrimesB G d) := by
    by_contra hne
    push Not at hne
    exact hunion (Set.Finite.biUnion (Finset.finite_toSet D) (fun d hd => hne d hd))
  simp only [D, Finset.mem_filter, Finset.mem_erase, Finset.mem_Icc] at hdD
  obtain ⟨⟨hd0, hlo, hhi⟩, hev⟩ := hdD
  -- pigeonhole over b ∈ [0, C]
  have hsub : goodPrimesB G d ⊆ ⋃ b ∈ ((Finset.range (C + 1)).filter Odd : Set ℕ),
      {p : ℕ | p.Prime ∧ 1 ≤ (p : ℤ) + d ∧ G ((p : ℤ) + d).toNat ∧ Ω ((p : ℤ) + d).toNat = b} := by
    intro p ⟨hp, h1, hG, hl⟩
    have hz : ((p : ℤ) + d).toNat ≠ 0 := by omega
    have hodd : Odd (Ω ((p : ℤ) + d).toNat) := by
      rw [liouville_apply hz] at hl
      rcases Nat.even_or_odd (Ω ((p : ℤ) + d).toNat) with he | ho
      · rw [he.neg_one_pow] at hl; norm_num at hl
      · exact ho
    refine Set.mem_biUnion (x := Ω ((p : ℤ) + d).toNat) ?_ ⟨hp, h1, hG, rfl⟩
    simp only [Finset.coe_filter, Finset.mem_range, Set.mem_setOf_eq]
    exact ⟨by have := hGC _ hG; omega, hodd⟩
  obtain ⟨b, hb, hbinf⟩ : ∃ b ∈ ((Finset.range (C + 1)).filter Odd),
      Set.Infinite {p : ℕ | p.Prime ∧ 1 ≤ (p : ℤ) + d ∧ G ((p : ℤ) + d).toNat ∧ Ω ((p : ℤ) + d).toNat = b} := by
    by_contra hne
    push Not at hne
    exact hdinf ((Set.Finite.biUnion (Finset.finite_toSet _) (fun b hb => hne b hb)).subset hsub)
  simp only [Finset.mem_filter, Finset.mem_range] at hb
  exact ⟨d, hd0, abs_le.mpr ⟨hlo, hhi⟩, hev, b, hb.2, by omega, hbinf⟩

/-- **Theorem B′** (dichotomy): either some `d ∈ {6, 2, −4, −6, −10}` has infinitely many primes `p` with `G (p+d)`
and `λ(p+d) = −1`, or infinitely many primes `p` have another prime in `(p, p + 16]`. -/
theorem theoremB'_of_hyp (G : ℕ → Prop) (h : hyp_pintzMaynardB H6 6 G) :
    (∃ d ∈ ({6, 2, -4, -6, -10} : Finset ℤ), Set.Infinite (goodPrimesB G d)) ∨
      Set.Infinite {p : ℕ | p.Prime ∧ ∃ q, q.Prime ∧ p < q ∧ q ≤ p + 16} := by
  by_contra hne
  push Not at hne
  obtain ⟨hfin, hgap⟩ := hne
  have hsplit : {n : ℕ | (∀ h ∈ H6, G (n + h)) ∧
      ((∃ h₁ ∈ H6, ∃ h₂ ∈ H6, h₁ ≠ 6 ∧ h₂ ≠ 6 ∧ h₁ < h₂ ∧ (n + h₁).Prime ∧ (n + h₂).Prime) ∨
       (∃ h ∈ H6, h ≠ 6 ∧ (n + h).Prime ∧ liouville (n + 6) = -1))} ⊆
      {n : ℕ | ∃ p ∈ {p : ℕ | p.Prime ∧ ∃ q, q.Prime ∧ p < q ∧ q ≤ p + 16}, n ≤ p ∧ p ≤ n + 16} ∪
      {n : ℕ | ∃ d ∈ ({6, 2, -4, -6, -10} : Finset ℤ), ∃ p ∈ goodPrimesB G d, n ≤ p ∧ p ≤ n + 16} := by
    intro n ⟨hG, hn⟩
    rcases hn with ⟨h₁, hh₁, h₂, hh₂, -, -, hlt, hp₁, hp₂⟩ | ⟨hh, hhm, hne6, hp, hl⟩
    · left
      have hb : h₂ ≤ 16 := by
        simp only [H6, Finset.mem_insert, Finset.mem_singleton] at hh₂; omega
      exact ⟨n + h₁, ⟨hp₁, n + h₂, hp₂, by omega, by omega⟩, by omega, by omega⟩
    · right
      have hb : hh ≤ 16 := by
        simp only [H6, Finset.mem_insert, Finset.mem_singleton] at hhm; omega
      refine ⟨6 - (hh : ℤ), ?_, n + hh, ⟨hp, by omega, ?_, ?_⟩, by omega, by omega⟩
      · simp only [H6, Finset.mem_insert, Finset.mem_singleton] at hhm
        rcases hhm with rfl | rfl | rfl | rfl | rfl | rfl <;> first | omega | decide
      · have : ((↑(n + hh) : ℤ) + (6 - ↑hh)).toNat = n + 6 := by omega
        rw [this]; exact hG 6 (by simp [H6])
      · have : ((↑(n + hh) : ℤ) + (6 - ↑hh)).toNat = n + 6 := by omega
        rw [this]; exact hl
  have hA : Set.Finite {n : ℕ | ∃ p ∈ {p : ℕ | p.Prime ∧ ∃ q, q.Prime ∧ p < q ∧ q ≤ p + 16}, n ≤ p ∧ p ≤ n + 16} := by
    obtain ⟨M, hM⟩ := hgap.bddAbove
    exact (Set.finite_Iic M).subset (fun n ⟨p, hp, hnp, _⟩ => le_trans hnp (hM hp))
  have hB : Set.Finite {n : ℕ | ∃ d ∈ ({6, 2, -4, -6, -10} : Finset ℤ), ∃ p ∈ goodPrimesB G d, n ≤ p ∧ p ≤ n + 16} := by
    have hU : Set.Finite (⋃ d ∈ (({6, 2, -4, -6, -10} : Finset ℤ) : Set ℤ), goodPrimesB G d) :=
      Set.Finite.biUnion (Finset.finite_toSet _) (fun d hd => hfin d hd)
    obtain ⟨M, hM⟩ := hU.bddAbove
    exact (Set.finite_Iic M).subset (fun n ⟨d, hd, p, hp, hnp, _⟩ => le_trans hnp (hM (Set.mem_biUnion hd hp)))
  exact h ((hA.union hB).subset hsplit)

/-! ## Conditional: |d| ≤ 8 from the criterion for the 4-tuple {0,2,6,8} (A36)

The criterion for `H = {0,2,6,8}`, `r = 4` follows on paper from Polymath's enlarged-simplex bound
`M_{4,0.168} > 2.0056` together with a Bombieri–Vinogradov estimate for `λ` at level ≈ `x^{0.5525}`, which is
unproved (a case of Elliott–Halberstam for `λ`). Here only the deduction is formalised. -/

def H4 : Finset ℕ := {0, 2, 6, 8}

theorem H4_admissible : admissibleUpTo H4 4 := by decide

theorem theoremA8_of_hyp (h : hyp_pintzMaynard H4 4) :
    ∃ d : ℤ, d ≠ 0 ∧ |d| ≤ 8 ∧ Even d ∧ Set.Infinite (goodPrimes d) := by
  obtain ⟨d, hd, hinf⟩ := exists_shift_of_hyp (by norm_num) h
  have hp : d ≠ 0 ∧ |d| ≤ 8 ∧ Even d := by
    simp only [shifts, Finset.mem_union, Finset.mem_image, Finset.mem_filter, Finset.mem_product, Prod.exists, H4,
      Finset.mem_insert, Finset.mem_singleton] at hd
    rcases hd with ⟨a, b, ⟨⟨ha, hb⟩, hab⟩, rfl⟩ | ⟨a, ha, rfl⟩
    · rcases ha with rfl | rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl | rfl <;>
        first | omega | exact ⟨by norm_num, by norm_num, by decide⟩
    · rcases ha with rfl | rfl | rfl | rfl <;> exact ⟨by norm_num, by norm_num, by decide⟩
  exact ⟨d, hp.1, hp.2.1, hp.2.2, hinf⟩

end Parity
