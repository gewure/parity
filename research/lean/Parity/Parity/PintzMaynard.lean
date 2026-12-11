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

end Parity
