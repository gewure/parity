import Mathlib

/-!
# Pintz's criterion with Maynard weights: the combinatorial deduction (explore/pintz-maynard/note.md)

The analytic input, stated as a named hypothesis: for the admissible 5-tuple `H = {0,2,6,8,12}` and `r = 4`, for
infinitely many `n` either (i) two members of `n + H` are prime, or (ii) some `n + h` is prime and `λ(n + 4) = −1`.
(Proved on paper from Maynard's Proposition 4.1, Bombieri–Vinogradov for primes and for `λ`, and `M₅ > 2`; not
formalised.)

From it: some even `d` with `0 < |d| ≤ 12` has `λ(p + d) = −1` for infinitely many primes `p` (Theorem A).
Integers are used so that negative shifts make sense; `λ` is evaluated at the natural number `(p + d).toNat`, and the
statement only concerns `p + d > 0`.
-/

namespace Parity

open ArithmeticFunction

/-- The tuple. -/
def Hpm : Finset ℕ := {0, 2, 6, 8, 12}

/-- OPEN AS FORMALISED, PROVED ON PAPER (explore/pintz-maynard): the criterion for `H = {0,2,6,8,12}`, `r = 4`. -/
def hyp_pintzMaynard : Prop :=
  Set.Infinite {n : ℕ | (∃ h₁ ∈ Hpm, ∃ h₂ ∈ Hpm, h₁ < h₂ ∧ (n + h₁).Prime ∧ (n + h₂).Prime) ∨
                        (∃ h ∈ Hpm, (n + h).Prime ∧ liouville (n + 4) = -1)}

/-- The finite set of shifts that can occur. -/
def Dpm : Finset ℤ := {2, 4, 6, 8, 10, 12, -2, -4, -8}

lemma Dpm_bound : ∀ d ∈ Dpm, d ≠ 0 ∧ |d| ≤ 12 ∧ Even d := by decide

/-- For each `n` in the criterion set there is a prime `p ≥ n` and `d ∈ Dpm` with `p + d ≥ 1` and `λ(p + d) = −1`. -/
lemma witness {n : ℕ}
    (hn : (∃ h₁ ∈ Hpm, ∃ h₂ ∈ Hpm, h₁ < h₂ ∧ (n + h₁).Prime ∧ (n + h₂).Prime) ∨
          (∃ h ∈ Hpm, (n + h).Prime ∧ liouville (n + 4) = -1)) :
    ∃ p : ℕ, n ≤ p ∧ p.Prime ∧ ∃ d ∈ Dpm, 1 ≤ (p : ℤ) + d ∧ liouville ((p : ℤ) + d).toNat = -1 := by
  rcases hn with ⟨h₁, hh₁, h₂, hh₂, hlt, hp₁, hp₂⟩ | ⟨h, hh, hp, hl⟩
  · refine ⟨n + h₁, by omega, hp₁, (h₂ : ℤ) - h₁, ?_, by omega, ?_⟩
    · simp only [Hpm, Finset.mem_insert, Finset.mem_singleton] at hh₁ hh₂
      rcases hh₁ with rfl | rfl | rfl | rfl | rfl <;> rcases hh₂ with rfl | rfl | rfl | rfl | rfl <;>
        first | omega | decide
    · have : ((↑(n + h₁) : ℤ) + (↑h₂ - ↑h₁)).toNat = n + h₂ := by omega
      rw [this, liouville_apply hp₂.ne_zero, cardFactors_apply_prime hp₂]; norm_num
  · refine ⟨n + h, by omega, hp, 4 - (h : ℤ), ?_, ?_, ?_⟩
    · simp only [Hpm, Finset.mem_insert, Finset.mem_singleton] at hh
      rcases hh with rfl | rfl | rfl | rfl | rfl <;> decide
    · omega
    · have : ((↑(n + h) : ℤ) + (4 - ↑h)).toNat = n + 4 := by omega
      rw [this]; exact hl

/-- **Theorem A** (from the hypothesis): some even `d`, `0 < |d| ≤ 12`, has `λ(p + d) = −1` for infinitely many
primes `p`. -/
theorem theoremA_of_hyp (h : hyp_pintzMaynard) :
    ∃ d : ℤ, d ≠ 0 ∧ |d| ≤ 12 ∧ Even d ∧
      Set.Infinite {p : ℕ | p.Prime ∧ 1 ≤ (p : ℤ) + d ∧ liouville ((p : ℤ) + d).toNat = -1} := by
  -- the union over d ∈ Dpm of the good-prime sets is infinite
  have hunion : Set.Infinite (⋃ d ∈ (Dpm : Set ℤ),
      {p : ℕ | p.Prime ∧ 1 ≤ (p : ℤ) + d ∧ liouville ((p : ℤ) + d).toNat = -1}) := by
    refine Set.infinite_of_forall_exists_gt (fun N => ?_)
    obtain ⟨n, hn, hnN⟩ := h.exists_gt N
    obtain ⟨p, hnp, hp, d, hd, h1, hl⟩ := witness hn
    exact ⟨p, Set.mem_biUnion hd ⟨hp, h1, hl⟩, by omega⟩
  by_contra hne
  push Not at hne
  apply hunion
  refine Set.Finite.biUnion (Dpm.finite_toSet) (fun d hd => ?_)
  obtain ⟨h0, hb, he⟩ := Dpm_bound d hd
  exact hne d h0 hb he

end Parity
