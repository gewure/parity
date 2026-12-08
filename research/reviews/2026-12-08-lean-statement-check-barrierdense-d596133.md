# Lean statement check (prompt 08): `BarrierDense.lean`

- **Revision checked:** `d596133` (HEAD).
- **Reader:** a fresh model instance (Claude, subagent), 8 Dec 2026. Its only context was the files plus the brief: "the
  earlier versions were trivially true (B28); try to find cheap constructions". It did not see the formaliser's
  reasoning. Not a human reader.
- **Scope:** `parity_barrier_primes_dense`, `parity_barrier_twins_dense`, `twin_detector_refutes_dense`, `gap2Gen_eq`,
  `gap2Gen_odd'`; definitions `DetectsPrimesDensely`, `DetectsTwinsDensely`, `hyp_chebyshev`, `hyp_twinsDense`,
  `pairTypeIDiff'`, `PairTypeIEquiv'`, `hyp_chowla_typeI'`, `gap2Gen`; and the definitions they import
  (`typeIDiff`, `TypeIEquiv`, `primeMass`, `twinMass`, `hyp_liouville_typeI` in `Barrier.lean`, `jointGen` and
  `gap2_weight_mul_pow` in `Spectrum.lean`). Informal statements: `paper-map/main.tex` §1 ("Twin primes" paragraph,
  ll. 197–204), l. 314, Appendix B (ll. 843–862); `lean/STATUS.md` rows 42–45.
- **Build:** `lake build` at `d596133` succeeds. All five theorems print `[propext, Classical.choice, Quot.sound]`.

## Headline

The B28 defect is repaired. Under the positive-density definitions the sparse weights no longer work: the `d = 1`
(resp. `(1,1)`) term sees the whole mass. I found no cheap pair in the range **θ₀ ≤ θ < 1**. But the hypotheses are
still **idle at the bottom of the θ-range**, and the theorems leave θ free:

1. **θ ≤ 0: checked in Lean.** The twin theorem holds from `hyp_twinsDense` alone, with no Chowla hypothesis
   (`parity_barrier_twins_dense_nonpos` below). For θ ≤ 0 we have ⌊x^θ⌋ ≤ 1, so the pair data are at most the total
   mass. The witness is a = 1[n, n+2 prime] against its shift b(n) = a(n−1). The partial sums differ by at most 1, and b
   puts no mass on twins. The primes version is the same argument (a = 1_P against a shift by one, with n = 3 removed),
   argued here but not formalised.
2. **0 < θ < θ₀, for a small absolute constant θ₀ > 0: argued on paper, not formalised.** The conclusions follow from
   Chebyshev (resp. `hyp_twinsDense`) and classical sieve theorems, without λ or Chowla. The argument:
   - Take a = ε·1_P (resp. ε·1_{twins}). Take b ≥ 0 supported on composites n with P⁻(n) > n^{θ'}, with θ < θ'
     (resp. on non-twin n with P⁻(n(n+2)) > n^{θ'}). Choose b(n) ∈ [0,2] greedily so that Σ_{n≤x} b tracks
     Σ_{n≤x} a; the greedy rule never overshoots the target.
   - For a modulus d ≥ 2 (resp. a pair (d₁,d₂) ≠ (1,1)) with d ≤ x^θ:
     - a's congruence sum is at most ε (d itself must be the prime);
     - b's congruence sum only sees n < x^{θ/θ'}.

     So these terms total at most x^θ + x^{θ/θ'+o(1)}, which is ≪ x(log x)^{−A}.
   - The `d = 1` term is the tracking error. It is ≪ x(log x)^{−A} provided the support of b has more elements than a
     in every interval (y, x] of length ≥ x/(log x)^A, up to the factor 2/ε. Brun–Titchmarsh (resp. Brun's upper
     bound for twins) and the fundamental lemma of sieve theory give this for θ' small. They are elementary sieve
     theorems; no parity input is needed.
   - For primes the range extends further using PNT with classical error, which counts the needed numbers in such
     intervals:
     - up to θ < 1/3 with b on n = pqr, all factors > n^{θ'}. Here λ = −1 = λ(prime), so this witness is not a
       parity phenomenon at all: the level is simply too low.
     - up to θ < 1/2 with b on balanced semiprimes (Ω = 2). This witness is parity-flavoured but does not use λ.

   For **θ ≥ 1/2** every construction of this rough-number kind dies. The only n ≤ x with P⁻(n) > x^{1/2} are primes
   (resp. the only rough pairs are twin pairs). Every fake I could build there (1 + λ, 1 + μ) is a parity function.
3. **θ ≥ 1: both hypotheses are false, so both theorems are vacuous.** For `hyp_liouville_typeI` see the previous
   check. For `hyp_chowla_typeI'`: the pairs (d₁, 1) with d₁ ∈ (x/2, x] each give a one-element progression
   {d₁} contributing |λ(d₁)λ(d₁+2)| = 1, so the pair distance is ≥ x/2.

**Verdict:** not TRIVIAL in the B28 sense. No sparse or degenerate pair works, and nothing cheap works in θ₀ ≤ θ < 1.
But "the barrier is a theorem under Chowla" is accurate only in the range where Chowla does work. For θ ≤ 0 (Lean)
and small θ > 0 (paper), the Lean theorem is true for a non-parity reason: the level is too low.

**Suggested repair:** add `(hθ : 1/2 ≤ θ)` to the three barrier theorems. The proofs do not use θ, so they go through
unchanged. Then every rough-number witness above is excluded, and the hypotheses are the believed ones in exactly that
range (true / believed for θ < 1, false for θ ≥ 1). Until then, the STATUS rows and the appendix should say that the
λ/Chowla hypotheses are idle for θ ≤ 0 (proved) and for small θ > 0 (argued).

## Definitions, read

- `primeMass a x = Σ_{p ≤ x prime} a(p)`.
- `twinMass a x = Σ_{n ≤ x, n and n+2 prime} a(n)`: the weight sits on the lower member.
- `DetectsPrimesDensely a`: ∃ c > 0, ∃ x₀, ∀ x ≥ x₀, c·x/log x ≤ primeMass a x. Here x is a natural number; log 0 = log 1 = 0 is
  harmless because x₀ is free. `DetectsTwinsDensely` is the same with x/(log x)².
- `typeIDiff a b x D = Σ_{1≤d≤D} |Σ_{1≤n≤x, d|n} (a−b)(n)|`.
- `TypeIEquiv θ a b`: ∀ A > 0, ∃ C, x₀, ∀ x ≥ x₀, typeIDiff a b x ⌊x^θ⌋₊ ≤ C·x·(log x)^{−A}. This is an equivalence
  relation (triangle inequality).
- `pairTypeIDiff' a b x D = Σ_{d₁ ≤ D} Σ_{d₂ ≤ D, d₁d₂ ≤ D} |Σ_{n ≤ x, d₁|n, d₂|n+2} (a−b)(n)|`. The modulus is now
  bounded through the product d₁d₂ ≤ x^θ, as the paper says ("combined moduli"). Pairs with gcd(d₁,d₂) ∤ 2 give empty
  sums, which is harmless.
- `hyp_chebyshev` = `DetectsPrimesDensely 1` = Chebyshev's lower bound π(x) ≫ x/log x. This is a known theorem, not
  formalised.
- `hyp_twinsDense` = `DetectsTwinsDensely 1` = π₂(x) ≫ x/(log x)². It is open, is strictly a lower-bound form of
  Hardy–Littlewood, and implies TPC.
- **Logical form of the barrier theorems.** Because TypeIEquiv is an equivalence relation, "¬∃ P invariant with
  P ↔ Detects on [0,2]-weights" is *equivalent* to "∃ a, b with values in [0,2], TypeIEquiv θ a b, a detects
  densely and b does not". (If every class were homogeneous on bounded weights, P a := ∃ bounded b ∼ a that detects
  would be a detector.) So each theorem is exactly an existence-of-a-fake statement, and my search was a search for
  cheap fakes.
- P is required to be invariant on *all* pairs, not only bounded ones. That makes the theorem weaker than the promise
  version, but harmlessly so: the proof only uses bounded pairs.

## Hypotheses: status and plausibility

| hypothesis | θ < 0 | θ = 0 | 0 < θ < 1 | θ ≥ 1 |
|---|---|---|---|---|
| `hyp_liouville_typeI θ` | trivially true (empty sum) | PNT for λ with log saving (known) | true (the difference of congruence sums is λ(d)Σ_{m≤x/d}λ(m); classical PNT error, since x/d ≥ x^{1−θ}) | false |
| `hyp_chowla_typeI' θ` | trivially true (empty sum) | binary Chowla Σλ(n)λ(n+2) ≪ x/(log x)^A: open, believed | open, believed: like Elliott–Halberstam for λ(n)λ(n+2) on the residue 0/−2 classes. A square-root-cancellation heuristic gives x^{(1+θ)/2+o(1)} | false (shown above) |

- Neither hypothesis is vacuous in 0 ≤ θ < 1.
- `hyp_chowla_typeI'` is genuinely open even at θ = 0. Tao's theorem is the logarithmically averaged version, without a
  rate.
- The theorems quantify θ freely. They are vacuous for θ ≥ 1, and Chowla-free for θ ≤ 0 and small θ > 0 (above).

**Ledger gap (rule 4).** `lean/STATUS.md`'s hypothesis table has no rows for `hyp_chebyshev`, `hyp_twinsDense` or
`hyp_chowla_typeI'`. Row 76 is the superseded `hyp_chowla_typeI`. None of the three has a `claims.py` entry either.

## Statement against paper and STATUS

- **`parity_barrier_primes_dense`.** The appendix (l. 858) says: "no procedure invariant under sieve data decides,
  for weights 0 ≤ a ≤ 2, whether a puts mass ≫ x/log x on primes". The Lean statement says exactly this, with
  "sieve data" = TypeIEquiv at level x^θ with saving (log x)^{−A}. The paper never names θ. The hypothesis is cited as
  a known theorem; that is correct for θ < 1.
- **`parity_barrier_twins_dense` / `twin_detector_refutes_dense`.** The paper (ll. 199–204) says "a procedure that
  sees only sieve data and recognised twin pairs at their true density would, assuming binary Chowla in progressions,
  refute the quantitative twin prime conjecture". It also says the Lean theorem assumes density ≫ x/(log x)². Lean has
  `hyp_chowla_typeI' θ → (∃ P …) → ¬hyp_twinsDense`, which matches. The paper's remark "(Stated as a barrier, the Lean
  theorem also assumes … twins have density …)" is accurate.
- **`gap2Gen_eq`.** In any commutative ring:

  Σ_{1≤n≤N} (1 − λ(n)λ(n+2)) z^{Ω(n)} w^{Ω(n+2)} = G_N(z,w) − G_N(−z,−w),

  with G_N = `jointGen` = Σ_{1≤n≤N} z^{Ω(n)} w^{Ω(n+2)}. This matches l. 314 ("for pairs the fake is
  G(z,w) − G(−z,−w)") with l. 304's G_x. This time the identity is a real statement about the gap-2 weight, unlike the
  old `gap2Gen_odd`.
- **`gap2Gen_odd'`.** gap2Gen(−z,−w) = −gap2Gen(z,w): "odd under the double rotation". It matches, and it is no
  longer a tautology because `gap2Gen` is defined independently of `jointGen`.

## Table

| theorem | verdict | reason |
|---|---|---|
| `parity_barrier_primes_dense` | MATCHES WITH CAVEAT | Says what appendix l. 858 says. Not trivial: sparse weights are killed by the d = 1 term. But θ is free. For θ ≤ 0 the conclusion follows from Chebyshev alone (shift witness). For 0 < θ < 1/2 it follows from Chebyshev + sieve/PNT via rough-number witnesses, which are not λ (and below 1/3 not parity: Ω = 3). Vacuous for θ ≥ 1. The λ hypothesis does real work only for 1/2 ≤ θ < 1. Add `1/2 ≤ θ`. |
| `parity_barrier_twins_dense` | MATCHES WITH CAVEAT | Matches §1 ll. 199–204 and the appendix. Chowla is idle for θ ≤ 0 (**Lean proof below**, from `hyp_twinsDense` only) and for 0 < θ < θ₀ (paper argument: rough pairs, fundamental lemma + Brun). Vacuous for θ ≥ 1 (`hyp_chowla_typeI'` false). No cheap witness found for θ₀ ≤ θ < 1, and none of rough type exists for θ ≥ 1/2. Add `1/2 ≤ θ`. |
| `twin_detector_refutes_dense` | MATCHES WITH CAVEAT | A restatement of the previous one (`¬hyp_twinsDense`), so it has the same θ caveat: for θ ≤ 0 it holds without Chowla. |
| `gap2Gen_eq` | MATCHES | Σ(1−λ(n)λ(n+2))z^Ω(n) w^Ω(n+2) = G(z,w) − G(−z,−w), summed over n ∈ [1,N], in any commutative ring. |
| `gap2Gen_odd'` | MATCHES | The gap-2 transform is odd under (z,w) ↦ (−z,−w); it is a genuine statement now. |

Also: `liouville_real_bounds` (−1 ≤ λ(n) ≤ 1 as reals, with λ(0) = 0) is fine, and the boundedness side conditions
(0 ≤ 1+λ ≤ 2, 0 ≤ 1 − λλ ≤ 2) are proved.

## What I could not check

- The θ₀-range argument is on paper and was read only by its author (this reader). Its sieve inputs are standard but
  were not looked up with the sources open: the fundamental lemma in dimension 2 in intervals of length x/(log x)^A,
  and Brun's upper bound for twins in such intervals. θ₀ was not computed.
- That no non-λ fake exists for 1/2 ≤ θ < 1 is not proved; it is the literature's belief (Bombieri, Ford–Maynard),
  not checked here.
- `hyp_chebyshev` was not checked against Mathlib (it might already be there).

## Lean check of the θ ≤ 0 finding

Builds with `lake env lean` against the project at `d596133`. Output:
`'Parity.parity_barrier_twins_dense_nonpos' depends on axioms: [propext, Classical.choice, Quot.sound]`.
Not added to the repository. A version with `1/2 ≤ θ` must make this regression test inapplicable.

```lean
import Parity.BarrierDense
open Filter Asymptotics ArithmeticFunction

namespace Parity

lemma eventually_one_le (A : ℝ) (hA : 0 < A) :
    ∃ x₀ : ℕ, ∀ x : ℕ, x₀ ≤ x → (1 : ℝ) ≤ 1 * x * Real.log x ^ (-A) := by
  have ho := isLittleO_log_rpow_rpow_atTop A (by norm_num : (0 : ℝ) < 1)
  have hev := (ho.def (by norm_num : (0 : ℝ) < 1 / 2)).natCast_atTop
  obtain ⟨x₁, hx₁⟩ := eventually_atTop.mp hev
  refine ⟨max x₁ 3, fun x hx => ?_⟩
  have hx3 : (3 : ℝ) ≤ x := by exact_mod_cast le_of_max_le_right hx
  have hlog : 0 < Real.log x := Real.log_pos (by linarith)
  have h := hx₁ x (le_of_max_le_left hx)
  have hpos : 0 < Real.log x ^ A := Real.rpow_pos_of_pos hlog A
  rw [Real.norm_of_nonneg hpos.le, Real.norm_of_nonneg (by positivity), Real.rpow_one] at h
  rw [Real.rpow_neg hlog.le, one_mul, ← div_eq_mul_inv, le_div_iff₀ hpos]
  linarith

lemma floor_rpow_le_one {θ : ℝ} (hθ : θ ≤ 0) (x : ℕ) : ⌊(x : ℝ) ^ θ⌋₊ ≤ 1 := by
  rcases Nat.eq_zero_or_pos x with rfl | hx
  · rcases eq_or_lt_of_le hθ with h | h
    · subst h; simp
    · simp [Real.zero_rpow h.ne]
  · have : (x : ℝ) ^ θ ≤ 1 := Real.rpow_le_one_of_one_le_of_nonpos (by exact_mod_cast hx) hθ
    exact Nat.floor_le_one_of_le_one this

lemma sum_sub_shift (f : ℕ → ℝ) (x : ℕ) :
    ∑ n ∈ Finset.Icc 1 x, (f n - f (n - 1)) = f x - f 0 := by
  induction x with
  | zero => simp
  | succ k ih =>
    rw [Finset.sum_Icc_succ_top (by omega), ih]; simp

noncomputable def twinInd : ℕ → ℝ := fun n => if n.Prime ∧ (n + 2).Prime then 1 else 0

lemma pairDiff_le {θ : ℝ} (hθ : θ ≤ 0) (x : ℕ) :
    pairTypeIDiff' twinInd (fun n => twinInd (n - 1)) x ⌊(x : ℝ) ^ θ⌋₊ ≤ 1 := by
  have hD := floor_rpow_le_one hθ x
  interval_cases h : ⌊(x : ℝ) ^ θ⌋₊
  · simp [pairTypeIDiff']
  · have hf : (Finset.Icc 1 x).filter (fun n => 1 ∣ n ∧ 1 ∣ n + 2) = Finset.Icc 1 x :=
      Finset.filter_true_of_mem (fun n _ => ⟨one_dvd _, one_dvd _⟩)
    have hg : ({1} : Finset ℕ).filter (fun d₂ => 1 * d₂ ≤ 1) = {1} := by decide
    unfold pairTypeIDiff'
    rw [Finset.Icc_self, Finset.sum_singleton, hg, Finset.sum_singleton, hf]
    rw [sum_sub_shift]
    simp only [twinInd, Nat.not_prime_zero, false_and, if_false, sub_zero]
    split_ifs <;> norm_num

lemma twinMass_shift (x : ℕ) : twinMass (fun n => twinInd (n - 1)) x = 0 := by
  unfold twinMass
  refine Finset.sum_eq_zero fun n hn => ?_
  simp only [Finset.mem_filter, Finset.mem_Icc] at hn
  obtain ⟨⟨h1, _⟩, hp, hp2⟩ := hn
  simp only [twinInd]
  rw [if_neg]
  rintro ⟨hq, hq2⟩
  rcases hq.eq_two_or_odd' with h | h <;> rcases hp.eq_two_or_odd' with h' | h'
  · omega
  · have : n = 3 := by omega
    subst this; norm_num at hq2
  · subst h'; norm_num at hq
  · rcases h with ⟨k, hk⟩; rcases h' with ⟨m, hm⟩; omega

lemma twinMass_ind (x : ℕ) : twinMass twinInd x = twinMass (fun _ => 1) x := by
  unfold twinMass
  refine Finset.sum_congr rfl fun n hn => ?_
  simp only [Finset.mem_filter] at hn
  simp [twinInd, hn.2.1, hn.2.2]

/-- At `θ ≤ 0` the twin barrier holds with NO Chowla hypothesis. -/
theorem parity_barrier_twins_dense_nonpos {θ : ℝ} (hθ : θ ≤ 0) (hT : hyp_twinsDense) :
    ¬ ∃ P : (ℕ → ℝ) → Prop, (∀ a b, PairTypeIEquiv' θ a b → (P a ↔ P b)) ∧
        ∀ a : ℕ → ℝ, (∀ n, 0 ≤ a n ∧ a n ≤ 2) → (P a ↔ DetectsTwinsDensely a) := by
  rintro ⟨P, hinv, hdet⟩
  have hb : ∀ n, 0 ≤ twinInd n ∧ twinInd n ≤ 2 := fun n => by
    unfold twinInd; split_ifs <;> norm_num
  have ha : DetectsTwinsDensely twinInd := by
    obtain ⟨c, hc, x₀, hx⟩ := hT
    exact ⟨c, hc, x₀, fun x h => (twinMass_ind x).symm ▸ hx x h⟩
  have h1 : P twinInd := (hdet _ hb).mpr ha
  have heq : PairTypeIEquiv' θ twinInd (fun n => twinInd (n - 1)) := by
    intro A hA
    obtain ⟨x₀, hx₀⟩ := eventually_one_le A hA
    exact ⟨1, x₀, fun x hx => (pairDiff_le hθ x).trans (hx₀ x hx)⟩
  have h2 := (hinv _ _ heq).mp h1
  exact not_detectsTwinsDensely_of_zero twinMass_shift ((hdet _ (fun n => hb (n - 1))).mp h2)

end Parity
```
