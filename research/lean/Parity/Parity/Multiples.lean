import Mathlib

/-!
# Why λ cancels on the multiples of every d (paper §1 box)

`Σ_{n ≤ x, d ∣ n} λ(n) = λ(d) · Σ_{m ≤ x/d} λ(m)`: the multiples of `d`, read through `λ`, are `λ` again with every sign
multiplied by `λ(d)`. Combined with the prime number theorem for `λ` (not formalised), this is why Selberg's weights
`1 + λ` have the same counts of multiples as the constant sequence.
-/

namespace Parity

open ArithmeticFunction
open scoped ArithmeticFunction.Omega

lemma liouville_mul {a b : ℕ} (ha : a ≠ 0) (hb : b ≠ 0) : liouville (a * b) = liouville a * liouville b := by
  rw [liouville_apply (mul_ne_zero ha hb), liouville_apply ha, liouville_apply hb, cardFactors_mul ha hb, pow_add]

theorem sum_liouville_multiples (x d : ℕ) (hd : 0 < d) :
    ∑ n ∈ (Finset.Icc 1 x).filter (d ∣ ·), liouville n =
      liouville d * ∑ m ∈ Finset.Icc 1 (x / d), liouville m := by
  rw [Finset.mul_sum]
  symm
  refine Finset.sum_nbij' (fun m => d * m) (fun n => n / d) ?_ ?_ ?_ ?_ ?_
  · intro m hm
    simp only [Finset.mem_filter, Finset.mem_Icc] at hm ⊢
    refine ⟨⟨by nlinarith [hm.1], ?_⟩, dvd_mul_right d m⟩
    calc d * m ≤ d * (x / d) := Nat.mul_le_mul_left d hm.2
      _ ≤ x := Nat.mul_div_le x d
  · intro n hn
    simp only [Finset.mem_filter, Finset.mem_Icc] at hn ⊢
    obtain ⟨⟨h1, h2⟩, k, rfl⟩ := hn
    have hk : 0 < k := by
      rcases Nat.eq_zero_or_pos k with h | h
      · subst h; simp at h1
      · exact h
    rw [Nat.mul_div_cancel_left k hd]
    exact ⟨hk, Nat.le_div_iff_mul_le hd |>.mpr (by rw [mul_comm]; exact h2)⟩
  · intro m _; simp [Nat.mul_div_cancel_left m hd]
  · intro n hn
    simp only [Finset.mem_filter] at hn
    exact Nat.mul_div_cancel' hn.2
  · intro m hm
    simp only [Finset.mem_Icc] at hm
    rw [liouville_mul hd.ne' (by omega)]

end Parity
