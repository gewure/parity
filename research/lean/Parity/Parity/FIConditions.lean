import Parity.Hypotheses

/-!
# Friedlander–Iwaniec's conditions (R) and (B) for the shifted primes

The target of the programme in the field's standard form (`research/ROADMAP.md` §2.14–§2.15).
Friedlander–Iwaniec, *Asymptotic sieve for primes*, Ann. of Math. 148 (1998), pp. 1041–1045
(arXiv:math/9811186), as read by a model (round A7); **not read by a person**:

* (R)  `Σ_{d ≤ D} μ²(d) |r_d(t)| ≤ A(x) (log x)^{-2^{22}}` for `t ≤ x`, with `x^{2/3} < D(x) < x`;
* (B)  `|Σ_m Σ_{N<n≤2N} γ(n,C) μ(mn) a_{mn}| ≤ A(x) (log x)^{-2^{22}}` for
       `Δ⁻¹ √D < N < δ⁻¹ √x`, `1 ≤ C ≤ x/D`, where `γ(n,C) = Σ_{d | n, d ≤ C} μ(d)`.

Here the sequence is `a_k = 1[k - 2 is prime]`, i.e. the shifted primes `p + 2`.

**What is deliberately NOT here: FI's theorem itself.** It has side conditions (on `A(x)`, on the
density function `g` defining `r_d`, on `Δ, δ`) that were not transcribed. A `hyp_*` stating
"(R) ∧ (B) ⟹ primes" without them could be strictly stronger than the theorem, i.e. false, and every
reduction through it vacuous (AGENTS rule 4). It will be added only after the full statement has been
read with the source open.

Definitional choices to check (`prompts/08`): `μ` is Mathlib's `ArithmeticFunction.moebius` (μ(0) = 0);
`(log x)^{-K}` is `Real.rpow`; the sum over `mn = p + 2` is written as a sum over primes `p` and divisors
`n ∣ p + 2`, which is the same sum because `m` is determined by `n`.
-/

namespace Parity

open ArithmeticFunction

/-- `γ(n, C) = Σ_{d ∣ n, d ≤ C} μ(d)`, FI's (B2). -/
def fiGamma (n C : ℕ) : ℤ :=
  ∑ d ∈ n.divisors.filter (· ≤ C), (moebius d : ℤ)

/-- FI's divisor weight at `k`: `Σ_{n ∣ k, N < n ≤ 2N} γ(n, C)`. -/
def fiWeight (k N C : ℕ) : ℤ :=
  ∑ n ∈ k.divisors.filter (fun n => N < n ∧ n ≤ 2 * N), fiGamma n C

/-- FI's bilinear sum (B) for the shifted primes `a_k = 1[k - 2 prime]`, up to `x`, **with the absolute
value inside the sum over `m`** (FI98 p. 1043, checked against the rendered page by the statement check
of 7 Dec; the first transcription had the bars outside, ERRATA B1):
`Σ_{m ≤ x} |Σ_{N < n ≤ 2N, mn ≤ x} γ(n, C) μ(mn) a_{mn}|`. -/
def fiBilinear (x N C : ℕ) : ℤ :=
  ∑ m ∈ Finset.range (x + 1),
    |∑ n ∈ (Finset.Icc (N + 1) (2 * N)).filter (fun n => m * n ≤ x ∧ (m * n - 2).Prime),
      fiGamma n C * (moebius (m * n) : ℤ)|

/-- `A(t)`: the number of `p` with `p + 2 ≤ t`. -/
def shiftedPrimeCount (x : ℕ) : ℕ :=
  ((Finset.range (x + 1)).filter (fun p => p.Prime ∧ p + 2 ≤ x)).card

/-- OPEN (the parity-breaking half of the target): FI's condition (B) for the shifted primes.
`D, Δ, δ` are functions of `x` (FI: `x^{2/3} < D(x) < x`, `Δ(x), δ(x) ≥ 2`, the useful choice
`Δ = x^η`), `K > 0` the saving exponent (FI: `2^{22}`). Uniform in `N` in the window
`Δ⁻¹√D < N < δ⁻¹√x` and `1 ≤ C ≤ x/D`. Status: open; nothing known in FI's window (ROADMAP §2.15). -/
def hyp_FI_B_shiftedPrimes (D Δ δ : ℕ → ℝ) (K : ℝ) : Prop :=
  0 < K ∧ (∀ x, 2 ≤ Δ x ∧ 2 ≤ δ x) ∧
  ∃ x₀ : ℕ, ∀ x : ℕ, x₀ ≤ x → ∀ N C : ℕ,
    Real.sqrt (D x) / Δ x < N → (N : ℝ) < Real.sqrt x / δ x → 1 ≤ C → (C : ℝ) ≤ x / D x →
      (fiBilinear x N C : ℝ) ≤ (shiftedPrimeCount x : ℝ) * Real.log x ^ (-K)

/-- FI's density `g(d)` for the shifted primes: `1/φ(d)` for odd `d`, `0` for even `d` (for odd `p`,
`p + 2` is odd; the single exception `p = 2` is absorbed in the remainder). -/
noncomputable def shiftedPrimeDensity (d : ℕ) : ℝ :=
  if Odd d then 1 / (Nat.totient d : ℝ) else 0

/-- The remainder `r_d(t) = #{p : p + 2 ≤ t, d ∣ p + 2} - g(d) A(t)`. -/
noncomputable def shiftedPrimeRemainder (t d : ℕ) : ℝ :=
  (((Finset.range (t + 1)).filter (fun p => p.Prime ∧ p + 2 ≤ t ∧ d ∣ p + 2)).card : ℝ) -
    shiftedPrimeDensity d * (shiftedPrimeCount t : ℝ)

/-- OPEN: FI's basic condition (R) for the shifted primes at level `D(x)`, for **all `t ≤ x`**
(statement check of 7 Dec, ERRATA B2), squarefree moduli. **Not sufficient for FI's theorem here**:
the shifted primes are not supported on squarefree numbers (9 = 7 + 2), and for such sequences FI's
§9, Theorem 2, needs (R3) below together with their conditions (9.1), (9.2), which are not transcribed. -/
def hyp_FI_R_shiftedPrimes (D : ℕ → ℝ) (K : ℝ) : Prop :=
  0 < K ∧ ∃ x₀ : ℕ, ∀ x : ℕ, x₀ ≤ x → ∀ t : ℕ, t ≤ x →
    ∑ d ∈ (Finset.range (⌊D x⌋₊ + 1)).filter Squarefree,
        |shiftedPrimeRemainder t d| ≤ (shiftedPrimeCount x : ℝ) * Real.log x ^ (-K)

/-- OPEN: FI's (R3) for the shifted primes (FI98 §9, as reported by the statement check): cubefree moduli
up to `D(x) L²`, `L = (log x)^{2^{24}}`, all `t ≤ x`. With (B), (9.1), (9.2) and FI's Theorem 2 this is
what would give twin primes; (9.1), (9.2) and Theorem 2 are not stated here (their side conditions are
not transcribed, and a partial statement could be false). -/
def hyp_FI_R3_shiftedPrimes (D : ℕ → ℝ) (K : ℝ) : Prop :=
  0 < K ∧ ∃ x₀ : ℕ, ∀ x : ℕ, x₀ ≤ x → ∀ t : ℕ, t ≤ x →
    ∑ d ∈ (Finset.range (⌊D x * (Real.log x ^ ((2 : ℝ) ^ 24)) ^ 2⌋₊ + 1)).filter
        (fun d => 1 ≤ d ∧ ∀ p ∈ d.primeFactors, d.factorization p ≤ 2),
        |shiftedPrimeRemainder t d| ≤ (shiftedPrimeCount x : ℝ) * Real.log x ^ (-K)

/-- A prime `q` above the window has FI weight `0`: its only divisors are `1` and `q`. So twin pairs with
`p + 2 > 2N` contribute nothing to (B); those with `p + 2 ∈ (N, 2N]` contribute `γ(p+2, C) μ(p+2)` each,
a negligible total, not literally zero (statement check, 7 Dec). -/
theorem fiWeight_prime {q N C : ℕ} (hq : q.Prime) (hN : 1 ≤ N) (hNq : 2 * N < q) :
    fiWeight q N C = 0 := by
  unfold fiWeight
  apply Finset.sum_eq_zero
  intro n hn
  simp only [Finset.mem_filter, Nat.mem_divisors] at hn
  obtain ⟨⟨hdvd, _⟩, hlo, hhi⟩ := hn
  rcases (Nat.dvd_prime hq).mp hdvd with rfl | rfl <;> omega

end Parity
