import Parity.Statement
import Mathlib

/-!
# The ladder of cracks at the shift 2 (ROADMAP §2.32–§2.33), as verified implications

Statements, from weakest to strongest on the two branches:

* `K0`  : `λ(p+2) = −1` for infinitely many primes `p` (`Ω(p+2)` odd infinitely often);
* `K0'` : `λ(p+2) = +1` for infinitely many primes `p`;
* `K1`  : `Σ_{p ≤ x} λ(p+2) = o(π(x))` (the cancellation branch);
* `MuSign κ` : `μ(p+2) = κ` for infinitely many primes `p` (the form claimed, for both signs, in an unrefereed 2026
  preprint, Lü–Wang–Wu, Thm 2 — a claim, not a theorem);
* `DilatedTwins K` : infinitely many primes `p` with `p + 2 = a·q`, `q` prime, `Ω(a) = K` ("twins up to a dilation";
  `K = 0` is the twin prime conjecture).

Proved here (no hypotheses beyond the standard axioms): the twin prime conjecture implies `K0`; `MuSign (−1)` implies
`K0` and `MuSign 1` implies `K0'`; `K1` implies both `K0` and `K0'`; `DilatedTwins K` with `K` even implies `K0`. Whatever
the analytic literature establishes about these statements plugs into this verified chain. Nothing here proves any of them.
-/

namespace Parity

open ArithmeticFunction Filter Topology
open scoped ArithmeticFunction.Omega ArithmeticFunction.Moebius

def K0 : Prop := Set.Infinite {p : ℕ | p.Prime ∧ liouville (p + 2) = -1}
def K0' : Prop := Set.Infinite {p : ℕ | p.Prime ∧ liouville (p + 2) = 1}
def MuSign (κ : ℤ) : Prop := Set.Infinite {p : ℕ | p.Prime ∧ μ (p + 2) = κ}

/-- `Σ_{p ≤ x, p prime} λ(p + 2)`. -/
noncomputable def liouvilleShiftSum (x : ℕ) : ℝ :=
  ∑ p ∈ (Finset.range (x + 1)).filter Nat.Prime, (liouville (p + 2) : ℝ)

/-- The cancellation statement `Σ_{p ≤ x} λ(p+2) = o(π(x))`. -/
def K1 : Prop := Tendsto (fun x : ℕ => liouvilleShiftSum x / (Nat.primeCounting x : ℝ)) atTop (𝓝 0)

/-- Twins up to a dilation by a number with `K` prime factors. -/
def DilatedTwins (K : ℕ) : Prop :=
  Set.Infinite {p : ℕ | p.Prime ∧ ∃ a q : ℕ, p + 2 = a * q ∧ q.Prime ∧ Ω a = K}

lemma liouville_prime {q : ℕ} (hq : q.Prime) : liouville q = -1 := by
  rw [liouville_apply hq.ne_zero, cardFactors_apply_prime hq]; norm_num

lemma liouville_pm (n : ℕ) (hn : n ≠ 0) : liouville n = 1 ∨ liouville n = -1 := by
  rw [liouville_apply hn]; exact neg_one_pow_eq_or ℤ _

/-- **Twin primes imply K0.** -/
theorem twin_imp_K0 (h : TwinPrimeConjecture) : K0 :=
  h.mono fun _p hp => ⟨hp.1, liouville_prime hp.2⟩

/-- `μ(n) = −1` forces `λ(n) = −1` (then `n` is squarefree and `μ = λ`). -/
lemma liouville_eq_of_moebius_neg {n : ℕ} (h : μ n = -1) : liouville n = -1 := by
  have hsf : Squarefree n := moebius_ne_zero_iff_squarefree.mp (by rw [h]; norm_num)
  have hn : n ≠ 0 := hsf.ne_zero
  rw [liouville_apply hn, ← moebius_apply_of_squarefree hsf, h]

lemma liouville_eq_of_moebius_pos {n : ℕ} (h : μ n = 1) : liouville n = 1 := by
  have hsf : Squarefree n := moebius_ne_zero_iff_squarefree.mp (by rw [h]; norm_num)
  rw [liouville_apply hsf.ne_zero, ← moebius_apply_of_squarefree hsf, h]

theorem muSign_neg_imp_K0 (h : MuSign (-1)) : K0 :=
  h.mono fun _p hp => ⟨hp.1, liouville_eq_of_moebius_neg hp.2⟩

theorem muSign_pos_imp_K0' (h : MuSign 1) : K0' :=
  h.mono fun _p hp => ⟨hp.1, liouville_eq_of_moebius_pos hp.2⟩

/-- **Twins up to an even dilation imply K0.** -/
theorem dilatedTwins_even_imp_K0 {K : ℕ} (hK : Even K) (h : DilatedTwins K) : K0 := by
  refine h.mono fun p hp => ⟨hp.1, ?_⟩
  obtain ⟨a, q, hpq, hq, ha⟩ := hp.2
  have ha0 : a ≠ 0 := by rintro rfl; simp at hpq
  rw [hpq, liouville_apply (mul_ne_zero ha0 hq.ne_zero), cardFactors_mul ha0 hq.ne_zero,
    cardFactors_apply_prime hq, ha, pow_succ, hK.neg_one_pow]; norm_num

lemma card_filter_prime_eq (x : ℕ) :
    ((Finset.range (x + 1)).filter Nat.Prime).card = Nat.primeCounting x := by
  rw [Nat.primeCounting, Nat.primeCounting', Nat.count_eq_card_filter_range]

/-- Core estimate: if `λ(p+2) = s` for only finitely many primes, then `(−s)·Σ λ(p+2) ≥ π(x) − 2|A|`. -/
lemma shiftSum_bound {s : ℤ} (hs : s = 1 ∨ s = -1)
    (hA : Set.Finite {p : ℕ | p.Prime ∧ liouville (p + 2) = s}) (x : ℕ) :
    (Nat.primeCounting x : ℝ) - 2 * hA.toFinset.card ≤ (-(s : ℝ)) * liouvilleShiftSum x := by
  set F := (Finset.range (x + 1)).filter Nat.Prime
  have key : ∀ p ∈ F, (1 : ℝ) - 2 * (if p ∈ hA.toFinset then 1 else 0) ≤ (-(s : ℝ)) * (liouville (p + 2) : ℝ) := by
    intro p hp
    have hpP : p.Prime := (Finset.mem_filter.mp hp).2
    rcases liouville_pm (p + 2) (by omega) with h1 | h1 <;> rcases hs with rfl | rfl <;>
      by_cases hm : p ∈ hA.toFinset <;> simp_all [Set.Finite.mem_toFinset] <;> norm_num
  have hsum := Finset.sum_le_sum key
  set T := hA.toFinset
  have hL : ∑ p ∈ F, ((1 : ℝ) - 2 * (if p ∈ T then 1 else 0)) =
      (F.card : ℝ) - 2 * ((F.filter (· ∈ T)).card : ℝ) := by
    rw [Finset.sum_sub_distrib, ← Finset.mul_sum, Finset.sum_boole]
    simp
  have hR : ∑ p ∈ F, (-(s : ℝ)) * (liouville (p + 2) : ℝ) = (-(s : ℝ)) * liouvilleShiftSum x := by
    rw [← Finset.mul_sum]; rfl
  have hcard : ((F.filter (· ∈ T)).card : ℝ) ≤ T.card := by
    exact_mod_cast Finset.card_le_card (fun p hp => (Finset.mem_filter.mp hp).2)
  have hF : (F.card : ℝ) = Nat.primeCounting x := by exact_mod_cast card_filter_prime_eq x
  rw [hL, hR] at hsum
  linarith

/-- If `K1` holds, then for each sign `s` there are infinitely many primes with `λ(p+2) = s`. -/
theorem K1_imp_sign {s : ℤ} (hs : s = 1 ∨ s = -1) (h : K1) :
    Set.Infinite {p : ℕ | p.Prime ∧ liouville (p + 2) = s} := by
  intro hfin
  set c : ℝ := 2 * hfin.toFinset.card
  -- π(x) → ∞, so eventually c/π(x) ≤ 1/2
  have hπ : Tendsto (fun x : ℕ => (Nat.primeCounting x : ℝ)) atTop atTop :=
    tendsto_natCast_atTop_atTop.comp Nat.tendsto_primeCounting
  have hev : ∀ᶠ x in atTop, 1 / 2 ≤ (-(s : ℝ)) * (liouvilleShiftSum x / (Nat.primeCounting x : ℝ)) := by
    filter_upwards [hπ.eventually_ge_atTop (max 1 (2 * c))] with x hx
    have hpos : (0 : ℝ) < Nat.primeCounting x := lt_of_lt_of_le one_pos (le_trans (le_max_left _ _) hx)
    have hb := shiftSum_bound hs hfin x
    rw [mul_div_assoc', le_div_iff₀ hpos]
    have : 2 * c ≤ (Nat.primeCounting x : ℝ) := le_trans (le_max_right _ _) hx
    linarith
  have hlim : Tendsto (fun x : ℕ => (-(s : ℝ)) * (liouvilleShiftSum x / (Nat.primeCounting x : ℝ)))
      atTop (𝓝 0) := by simpa using h.const_mul (-(s : ℝ))
  have := ge_of_tendsto hlim hev
  norm_num at this

/-- **The cancellation branch gives both signs.** -/
theorem K1_imp_K0_and_K0' (h : K1) : K0 ∧ K0' :=
  ⟨K1_imp_sign (Or.inr rfl) h, K1_imp_sign (Or.inl rfl) h⟩

end Parity

namespace Parity

open ArithmeticFunction
open scoped ArithmeticFunction.Omega

/-- Chen's theorem in the weak form used here: `Ω(p+2) ≤ 2` for infinitely many primes `p` (a KNOWN THEOREM, Chen 1973;
not formalised, taken as a hypothesis). -/
def hyp_chen : Prop := Set.Infinite {p : ℕ | p.Prime ∧ Ω (p + 2) ≤ 2}

/-- `hyp_chen ⇒ K0 ∨ K0′`. WARNING (B37): the conclusion is TRIVIAL, see `K0_or_K0'` below (no hypothesis needed).
Kept for the record; the content of Chen's theorem is `chen_imp_prime_or_semiprime`. -/
theorem chen_imp_K0_or_K0' (h : hyp_chen) : K0 ∨ K0' := by
  by_contra hne
  push Not at hne
  obtain ⟨h0, h1⟩ := hne
  have hsub : {p : ℕ | p.Prime ∧ Ω (p + 2) ≤ 2} ⊆
      {p : ℕ | p.Prime ∧ liouville (p + 2) = -1} ∪ {p : ℕ | p.Prime ∧ liouville (p + 2) = 1} := by
    intro p hp
    obtain ⟨hpP, hΩ⟩ := hp
    have hpos : Ω (p + 2) ≠ 0 := by
      rw [Ne, cardFactors_eq_zero_iff_eq_zero_or_one]; omega
    have hl : liouville (p + 2) = (-1) ^ Ω (p + 2) := liouville_apply (by omega)
    interval_cases hk : Ω (p + 2)
    · exact absurd rfl hpos
    · left; exact ⟨hpP, by rw [hl]; norm_num⟩
    · right; exact ⟨hpP, by rw [hl]; norm_num⟩
  exact h ((Set.not_infinite.mp h0).union (Set.not_infinite.mp h1) |>.subset hsub)

/-- **`K0 ∨ K0′` is trivial** (B37): there are infinitely many primes, and `λ(p+2) = ±1` for each, so one sign
occurs infinitely often. No sieve input is involved. -/
theorem K0_or_K0' : K0 ∨ K0' := by
  by_contra hne
  push Not at hne
  obtain ⟨h0, h1⟩ := hne
  have hsub : {p : ℕ | p.Prime} ⊆
      {p : ℕ | p.Prime ∧ liouville (p + 2) = -1} ∪ {p : ℕ | p.Prime ∧ liouville (p + 2) = 1} := by
    intro p hp
    have hl : liouville (p + 2) = (-1) ^ Ω (p + 2) := liouville_apply (by omega)
    rcases neg_one_pow_eq_or ℤ (Ω (p + 2)) with h | h
    · right; exact ⟨hp, by rw [hl, h]⟩
    · left; exact ⟨hp, by rw [hl, h]⟩
  exact Nat.infinite_setOf_prime ((Set.not_infinite.mp h0).union (Set.not_infinite.mp h1) |>.subset hsub)

/-- **What Chen's theorem actually gives**: infinitely often `p + 2` is prime, or infinitely often it is a product of
exactly two primes (counted with multiplicity); which alternative holds is open. -/
theorem chen_imp_prime_or_semiprime (h : hyp_chen) :
    Set.Infinite {p : ℕ | p.Prime ∧ Ω (p + 2) = 1} ∨ Set.Infinite {p : ℕ | p.Prime ∧ Ω (p + 2) = 2} := by
  by_contra hne
  push Not at hne
  obtain ⟨h0, h1⟩ := hne
  have hsub : {p : ℕ | p.Prime ∧ Ω (p + 2) ≤ 2} ⊆
      {p : ℕ | p.Prime ∧ Ω (p + 2) = 1} ∪ {p : ℕ | p.Prime ∧ Ω (p + 2) = 2} := by
    intro p hp
    obtain ⟨hpP, hΩ⟩ := hp
    have hpos : Ω (p + 2) ≠ 0 := by
      rw [Ne, cardFactors_eq_zero_iff_eq_zero_or_one]; omega
    rcases (show Ω (p + 2) = 1 ∨ Ω (p + 2) = 2 by omega) with hk | hk
    · left; exact ⟨hpP, hk⟩
    · right; exact ⟨hpP, hk⟩
  exact h ((h0.union h1).subset hsub)

end Parity
