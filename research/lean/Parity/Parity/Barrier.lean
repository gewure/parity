import Parity.Spectrum

/-!
# The parity barrier as a theorem about procedures ("it cannot be proven this way")

`research/ROADMAP.md` §2.16. A *sieve-type procedure* is modelled as any property `P` of weight sequences
`a : ℕ → ℝ` that cannot tell apart two sequences whose Type-I data agree: the congruence sums
`Σ_{n ≤ x, d ∣ n} a_n` (for pairs: `d₁ ∣ n, d₂ ∣ n + 2`), summed in absolute value over moduli up to
`x^θ`, differ by at most `C x (log x)^{-A}` for every `A`. This is the strength of Type-I information
that sieve theorems consume (Ford's `R(ν)`, Friedlander–Iwaniec's `(R)`).

**WARNING (B28, 8 Dec 2026):** the theorems of this file hold for a *trivial* reason (sparse weights such as `1/p` on
primes have unbounded prime mass and negligible Type-I data), so their hypotheses do no work; and `PairTypeIEquiv`
bounds `d₁`, `d₂` separately, so `hyp_chowla_typeI θ` is false for `θ ≥ 1/2`. Kept for the record; the repaired
statements are in `BarrierDense.lean`.

* `parity_barrier_primes`: no such `P` decides whether a nonnegative sequence puts unbounded weight on
  primes. The only input is `hyp_liouville_typeI` (the prime number theorem for `λ` with arbitrary
  log-power saving, summed over moduli up to `x^θ`, `θ < 1`: a known theorem, not formalised here).
* `parity_barrier_twins`: under `hyp_chowla_typeI` (binary Chowla for `λ(n)λ(n+2)` in progressions
  with arbitrary log-power saving: OPEN), *if* the twin prime conjecture is true then no such `P` decides
  whether a nonnegative sequence puts unbounded weight on twin pairs. Equivalently: a Type-I-invariant
  twin detector would refute the twin prime conjecture.

This is the "it cannot be proven" of the programme in its only provable form: not independence from
the axioms, but impossibility for a class of methods. It says nothing about methods that use more than
Type-I data (bilinear sums, averages over shifts, Euler products).
-/

namespace Parity

open ArithmeticFunction
open scoped ArithmeticFunction.Omega

/-! ## One variable: primes -/

/-- `Σ_{d ≤ D} |Σ_{n ≤ x, d ∣ n} (a_n - b_n)|`: how far apart the Type-I data of `a` and `b` are. -/
def typeIDiff (a b : ℕ → ℝ) (x D : ℕ) : ℝ :=
  ∑ d ∈ Finset.Icc 1 D, |∑ n ∈ (Finset.Icc 1 x).filter (d ∣ ·), (a n - b n)|

/-- `a` and `b` have the same Type-I data to level `x^θ`, with arbitrary log-power saving. -/
def TypeIEquiv (θ : ℝ) (a b : ℕ → ℝ) : Prop :=
  ∀ A : ℝ, 0 < A → ∃ C : ℝ, ∃ x₀ : ℕ, ∀ x : ℕ, x₀ ≤ x →
    typeIDiff a b x ⌊(x : ℝ) ^ θ⌋₊ ≤ C * x * Real.log x ^ (-A)

/-- The weight `a` puts on primes up to `x`. -/
def primeMass (a : ℕ → ℝ) (x : ℕ) : ℝ :=
  ∑ p ∈ (Finset.Icc 1 x).filter Nat.Prime, a p

/-- `a` puts unbounded weight on primes. -/
def DetectsPrimes (a : ℕ → ℝ) : Prop := ∀ B : ℝ, ∃ x : ℕ, B ≤ primeMass a x

/-- KNOWN THEOREM (not formalised): the weights `1` and `1 + λ(n)` have the same Type-I data to level
`x^θ`. The difference of congruence sums is `λ(d) Σ_{m ≤ x/d} λ(m)`, and the prime number theorem with
classical error term gives `Σ_{d ≤ x^θ} |Σ_{m ≤ x/d} λ(m)| ≪_A x (log x)^{-A}` for every fixed `θ < 1`
(Selberg's parity example; Heath-Brown, *Lectures on sieves* §4; Ford, R(ν)). -/
def hyp_liouville_typeI (θ : ℝ) : Prop :=
  TypeIEquiv θ (fun _ => 1) (fun n => 1 + (liouville n : ℝ))

/-- Infinitely many primes, as unbounded prime mass of the constant weight `1`. -/
lemma detectsPrimes_one : DetectsPrimes (fun _ => 1) := by
  intro B
  obtain ⟨k, hk⟩ := exists_nat_ge B
  obtain ⟨t, ht, hcard⟩ := Nat.infinite_setOfPred_prime.exists_subset_card_eq k
  refine ⟨t.sup id, le_trans hk ?_⟩
  have hsub : t ⊆ (Finset.Icc 1 (t.sup id)).filter Nat.Prime := by
    intro p hp
    have hp' : p.Prime := ht hp
    simp only [Finset.mem_filter, Finset.mem_Icc]
    exact ⟨⟨hp'.one_lt.le, Finset.le_sup (f := id) hp⟩, hp'⟩
  have := Finset.card_le_card hsub
  unfold primeMass
  simp only [Finset.sum_const, nsmul_eq_mul, mul_one]
  exact_mod_cast hcard ▸ this

/-- Selberg's weights put no mass on primes. -/
lemma primeMass_selberg (x : ℕ) : primeMass (fun n => 1 + (liouville n : ℝ)) x = 0 := by
  unfold primeMass
  refine Finset.sum_eq_zero fun p hp => ?_
  simp only [Finset.mem_filter] at hp
  have := selberg_weight_prime hp.2
  exact_mod_cast this

/-- **The parity barrier for primes, as a theorem about procedures.** Given the prime number theorem for
`λ` in the form `hyp_liouville_typeI θ`, no property of weight sequences that is invariant under
Type-I equivalence decides, for every nonnegative sequence, whether it puts unbounded weight on primes. -/
theorem parity_barrier_primes {θ : ℝ} (h : hyp_liouville_typeI θ) :
    ¬ ∃ P : (ℕ → ℝ) → Prop, (∀ a b, TypeIEquiv θ a b → (P a ↔ P b)) ∧
        ∀ a : ℕ → ℝ, (∀ n, 0 ≤ a n) → (P a ↔ DetectsPrimes a) := by
  rintro ⟨P, hinv, hdet⟩
  have h1 : P (fun _ => 1) := (hdet _ (fun _ => zero_le_one)).mpr detectsPrimes_one
  have hnn : ∀ n, (0 : ℝ) ≤ 1 + (liouville n : ℝ) := fun n => by exact_mod_cast selberg_weight_nonneg n
  have h2 : P (fun n => 1 + (liouville n : ℝ)) := (hinv _ _ h).mp h1
  obtain ⟨x, hx⟩ := (hdet _ hnn).mp h2 1
  rw [primeMass_selberg] at hx
  norm_num at hx

/-! ## Pairs: twin primes -/

/-- `Σ_{d₁, d₂ ≤ D} |Σ_{n ≤ x, d₁ ∣ n, d₂ ∣ n + 2} (a_n - b_n)|`: Type-I data of the pair `(n, n + 2)`. -/
def pairTypeIDiff (a b : ℕ → ℝ) (x D : ℕ) : ℝ :=
  ∑ d₁ ∈ Finset.Icc 1 D, ∑ d₂ ∈ Finset.Icc 1 D,
    |∑ n ∈ (Finset.Icc 1 x).filter (fun n => d₁ ∣ n ∧ d₂ ∣ n + 2), (a n - b n)|

def PairTypeIEquiv (θ : ℝ) (a b : ℕ → ℝ) : Prop :=
  ∀ A : ℝ, 0 < A → ∃ C : ℝ, ∃ x₀ : ℕ, ∀ x : ℕ, x₀ ≤ x →
    pairTypeIDiff a b x ⌊(x : ℝ) ^ θ⌋₊ ≤ C * x * Real.log x ^ (-A)

/-- The weight `a` puts on twin pairs `(n, n + 2)` up to `x`. -/
def twinMass (a : ℕ → ℝ) (x : ℕ) : ℝ :=
  ∑ n ∈ (Finset.Icc 1 x).filter (fun n => n.Prime ∧ (n + 2).Prime), a n

def DetectsTwins (a : ℕ → ℝ) : Prop := ∀ B : ℝ, ∃ x : ℕ, B ≤ twinMass a x

/-- OPEN: binary Chowla in progressions with arbitrary log-power saving: the weights `1` and
`1 - λ(n)λ(n+2)` (Polymath8b's gap-2 obstruction) have the same pair Type-I data to level `x^θ`.
Believed (it follows from Chowla's conjecture with a power saving, uniform in progressions). Not known in
this form (uniform in moduli up to `x^θ`). Known nearby (A16): logarithmically averaged binary Chowla (Tao 2016), with a
rate for shift 1 (Pilatte); an unweighted bound `≪ X/(log X)^c` for fixed forms and residue classes is CLAIMED in an
unrefereed AI-authored preprint (OpenAI, Sep 2026), not uniform in the moduli. -/
def hyp_chowla_typeI (θ : ℝ) : Prop :=
  PairTypeIEquiv θ (fun _ => 1) (fun n => 1 - (liouville n : ℝ) * liouville (n + 2))

/-- Twin mass of the constant weight is unbounded exactly when the twin prime conjecture holds. -/
lemma detectsTwins_one_iff : DetectsTwins (fun _ => 1) ↔ TwinPrimeConjecture := by
  rw [twinPrimeConjecture_iff_countUnbounded]
  have key : ∀ x, twinMass (fun _ => 1) x = twinCount x := by
    intro x
    simp [twinMass, twinCount]
  constructor
  · intro h B
    obtain ⟨x, hx⟩ := h B
    rw [key] at hx
    exact ⟨x, by exact_mod_cast hx⟩
  · intro h B
    obtain ⟨k, hk⟩ := exists_nat_ge B
    obtain ⟨x, hx⟩ := h k
    refine ⟨x, ?_⟩
    rw [key]
    exact le_trans hk (by exact_mod_cast hx)

lemma twinMass_gap2 (x : ℕ) :
    twinMass (fun n => 1 - (liouville n : ℝ) * liouville (n + 2)) x = 0 := by
  unfold twinMass
  refine Finset.sum_eq_zero fun n hn => ?_
  simp only [Finset.mem_filter] at hn
  have := gap2_weight_twin hn.2.1 hn.2.2
  exact_mod_cast this

lemma gap2_weight_nonneg (n : ℕ) : (0 : ℝ) ≤ 1 - (liouville n : ℝ) * liouville (n + 2) := by
  by_cases hn : n = 0
  · subst hn; simp
  rw [liouville_apply hn, liouville_apply (by omega : n + 2 ≠ 0)]
  rcases neg_one_pow_eq_or ℤ (Ω n) with h1 | h1 <;>
    rcases neg_one_pow_eq_or ℤ (Ω (n + 2)) with h2 | h2 <;> rw [h1, h2] <;> norm_num

/-- **The parity barrier for twin primes, as a theorem about procedures (conditional).** Under
`hyp_chowla_typeI θ`, if the twin prime conjecture is true then no property invariant under pair Type-I
equivalence decides, for every nonnegative sequence, whether it puts unbounded weight on twin pairs. -/
theorem parity_barrier_twins {θ : ℝ} (h : hyp_chowla_typeI θ) (hT : TwinPrimeConjecture) :
    ¬ ∃ P : (ℕ → ℝ) → Prop, (∀ a b, PairTypeIEquiv θ a b → (P a ↔ P b)) ∧
        ∀ a : ℕ → ℝ, (∀ n, 0 ≤ a n) → (P a ↔ DetectsTwins a) := by
  rintro ⟨P, hinv, hdet⟩
  have h1 : P (fun _ => 1) := (hdet _ (fun _ => zero_le_one)).mpr (detectsTwins_one_iff.mpr hT)
  have h2 : P (fun n => 1 - (liouville n : ℝ) * liouville (n + 2)) := (hinv _ _ h).mp h1
  obtain ⟨x, hx⟩ := (hdet _ gap2_weight_nonneg).mp h2 1
  rw [twinMass_gap2] at hx
  norm_num at hx

/-- The same, read the other way: a Type-I-invariant twin detector, together with binary Chowla in
progressions, would *refute* the twin prime conjecture. -/
theorem twin_detector_refutes {θ : ℝ} (h : hyp_chowla_typeI θ)
    (hP : ∃ P : (ℕ → ℝ) → Prop, (∀ a b, PairTypeIEquiv θ a b → (P a ↔ P b)) ∧
        ∀ a : ℕ → ℝ, (∀ n, 0 ≤ a n) → (P a ↔ DetectsTwins a)) :
    ¬ TwinPrimeConjecture := fun hT => parity_barrier_twins h hT hP

/-- The Riemann Hypothesis, as stated in Mathlib. ASSUMPTION at the author's direction (7 Dec 2026:
"assume that Alpöge's RH proof is correct"). Status per round A8 (model reading): a machine-checked Lean proof
(Alpöge, 20 Nov 2026, with Claude; a shorter version github.com/lsernau/grh-lean, Lean 4.35.0) of Mathlib's
`RiemannHypothesis` and of GRH for Dirichlet L-functions, certified by a Lean FRO / Mathlib Initiative statement;
no paper, not refereed or read through by a mathematician. Not checked by this repository; it could be
discharged by importing that proof. Nothing above uses it: the barrier theorems hold with or without RH, because
RH is information about one variable and does not change the Type-I equivalence of the fake weights. -/
def hyp_RH : Prop := RiemannHypothesis

end Parity
