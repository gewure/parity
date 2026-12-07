import Mathlib

/-!
# The twin prime conjecture: the statement

`Parity.TwinPrimeConjecture` is the problem that motivates the programme. Nothing in this file
proves it or bears on it: the file fixes the statement and proves that two ways of writing it are
the same statement. The programme's actual object is the parity barrier (`research/ROADMAP.md`).
-/

namespace Parity

/-- **The twin prime conjecture** (open): infinitely many `p` with `p` and `p + 2` both prime. -/
def TwinPrimeConjecture : Prop := Set.Infinite {p : ℕ | p.Prime ∧ (p + 2).Prime}

/-- The number of `1 ≤ n ≤ N` with `n` and `n + 2` both prime. -/
def twinCount (N : ℕ) : ℕ :=
  ((Finset.Icc 1 N).filter fun n => n.Prime ∧ (n + 2).Prime).card

/-- The same statement, unfolded: beyond every bound there is a twin pair. -/
theorem twinPrimeConjecture_iff_forall_exists :
    TwinPrimeConjecture ↔ ∀ N : ℕ, ∃ p, N < p ∧ p.Prime ∧ (p + 2).Prime := by
  unfold TwinPrimeConjecture
  constructor
  · intro h N
    obtain ⟨p, hp, hN⟩ := h.exists_gt N
    exact ⟨p, hN, hp⟩
  · intro h
    refine Set.infinite_of_not_bddAbove ?_
    rw [not_bddAbove_iff]
    intro N
    obtain ⟨p, hN, hp⟩ := h N
    exact ⟨p, hp, hN⟩

/-- The count is monotone in `N`. -/
theorem twinCount_mono {M N : ℕ} (h : M ≤ N) : twinCount M ≤ twinCount N := by
  unfold twinCount
  apply Finset.card_le_card
  intro n
  simp only [Finset.mem_filter, Finset.mem_Icc]
  rintro ⟨⟨h1, h2⟩, hp⟩
  exact ⟨⟨h1, h2.trans h⟩, hp⟩

/-- The conjecture is equivalent to the twin count being unbounded. -/
theorem twinPrimeConjecture_iff_countUnbounded :
    TwinPrimeConjecture ↔ ∀ B : ℕ, ∃ N : ℕ, B ≤ twinCount N := by
  constructor
  · intro h B
    -- B + 1 twin pairs exist; take N beyond all of them
    obtain ⟨t, ht, hcard⟩ := h.exists_subset_card_eq (B + 1)
    refine ⟨t.sup id, ?_⟩
    have hsub : t ⊆ (Finset.Icc 1 (t.sup id)).filter fun n => n.Prime ∧ (n + 2).Prime := by
      intro n hn
      have hn' := ht hn
      simp only [Set.mem_ofPred_eq] at hn'
      simp only [Finset.mem_filter, Finset.mem_Icc]
      exact ⟨⟨hn'.1.one_lt.le, Finset.le_sup (f := id) hn⟩, hn'⟩
    have := Finset.card_le_card hsub
    unfold twinCount
    omega
  · intro h
    by_contra hfin
    rw [TwinPrimeConjecture, Set.not_infinite] at hfin
    obtain ⟨B, hB⟩ := hfin.bddAbove
    obtain ⟨N, hN⟩ := h (B + 1)
    have hsub : ((Finset.Icc 1 N).filter fun n => n.Prime ∧ (n + 2).Prime) ⊆ Finset.Icc 1 B := by
      intro n hn
      simp only [Finset.mem_filter, Finset.mem_Icc] at hn ⊢
      exact ⟨hn.1.1, hB hn.2⟩
    have := Finset.card_le_card hsub
    simp only [Nat.card_Icc] at this
    unfold twinCount at hN
    omega

end Parity
