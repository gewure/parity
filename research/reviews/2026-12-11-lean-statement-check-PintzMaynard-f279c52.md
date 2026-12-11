# Lean statement check: `Parity/PintzMaynard.lean` against `paper-pintz-maynard/main.tex`

- **Reader:** an AI instance (Claude, fresh subagent with no session context), 2026-12-11, following
  `prompts/08-lean-statement-check.md`. **Label: read by an AI instance, not by a human specialist.**
- **Revision:** the file as found on disk, filename tagged `f279c52` by the caller. The directory was not a git
  repository from the reader's shell, so the reader could not confirm the hash.
- **Inputs read:** `research/lean/Parity/Parity/PintzMaynard.lean` (whole file),
  `research/paper-pintz-maynard/main.tex` (whole file: Theorems A, A′, A″, B and the dichotomy, Proposition 1 with
  Steps 1–4, the proofs of A and B, the "Formal verification" section, and the appendix), and from Mathlib
  `ArithmeticFunction.liouville` (`Mathlib/NumberTheory/ArithmeticFunction/Liouville.lean`: `liouville 0 = 0`, and
  `liouville n = (-1)^cardFactors n` for `n ≠ 0`, where `cardFactors` = Ω) and `Finset.Ioc N (2N) = {n : N < n ≤ 2N}`.
- **Scratch check:** `/tmp/claude-1000/s/969581083879/scratchpad/Check.lean` (not in the repository) proves
  `hyp_pintzMaynard H r → hyp_weightedPositive H r` for every `H` and `r`, on the standard axioms only
  (see Issue 2).
- **Not checked:** whether the proofs are correct (the compiler checks those), the analytic content of
  Proposition 1, Lemma 2 or Lemma 3, and the cited sources (Maynard, Pintz, Polymath). The `hyp_*` here stand for
  the paper's own Proposition 1 and its in-tuple form, not for a published theorem. So the comparison is with the
  paper's statement, which is the correct reference.

## Issues first

1. **Theorem B: the Lean theorem is an intermediate step, not the printed Theorem B (NOT THE SAME as printed).**
   `theoremB_of_hyp` concludes: there is `d ≠ 0`, `|d| ≤ 16`, such that infinitely many primes `p` have
   `G(p+d)` and `λ(p+d) = −1`, for an arbitrary predicate `G`. The paper's Theorem B says: there are `C, c > 0`,
   an **odd `b ≤ C`** and an **even** `d` with `0 < |d| ≤ 16` such that `P⁻(p+d) > p^c` **and `Ω(p+d) = b`** for
   infinitely many primes `p`. What is missing from the Lean statement:
   - (a) **`Even d`** is not in the conclusion. All shifts from `H6 = {0,4,6,10,12,16}` with `hj = 6` are even, so
     this would be easy to add, but at present the Lean conclusion is weaker.
   - (b) **`Ω(p+d) = b` for one fixed odd `b ≤ C`.** Lean gives only "Ω(p+d) odd" (`λ = −1`, correct by
     `liouville_apply`). The pigeonhole over `b` needs `G → Ω ≤ C`, and that step is not formalised.
   - (c) **The roughness predicate.** `G : ℕ → Prop` is applied to the number `n + h` (respectively `p + d`) alone.
     So it cannot express "free of primes below `n^c`" or "below `N^c`", which is what the module comment (line 144)
     and the paper's proof use. An instantiation that works is `G m := P⁻(m) > m^{c'}`, which implies
     `Ω(m) < 1/c'`. Passing from the paper's `N^c` (with `N < n ≤ 2N`) to `m^{c'}`, and from `m^{c'}` to `p^c` for
     negative `d`, costs constant factors in `c`. The paper's "with `c` halved" covers this, but it happens outside
     Lean. The dependence of the roughness on `p` versus `n` is therefore **not handled in Lean**. It is
     legitimate on paper, but the module comment "`G` stands for 'free of prime factors below `n^c` and `Ω ≤ C`'"
     describes a predicate that `G : ℕ → Prop` cannot be. It should say `m^c` (`m = n + h`) and note the
     conversion.
   - (d) The **dichotomy** of Theorem B ("`|d| ≤ 10`, or `liminf(p_{n+1} − p_n) ≤ 16`") is not formalised at all.

   The paper's §"Formal verification" says "Theorem B with an abstract predicate for 'free of small prime
   factors, bounded Ω'". That overstates the result slightly. The verified statement has "Ω odd" rather than
   "Ω = b", has no evenness, and leaves the instantiation of `G` and the pigeonhole over `b` to the reader.
   Suggested fix: either add `Even d`, a lemma for `G m := (∀ q, q.Prime → q ∣ m → m^c < q)` giving
   `cardFactors ≤ C`, and the pigeonhole over `b`; or reword the paper and STATUS to "the deduction of Theorem B up
   to the pigeonhole over `b` and the choice of `G`".

2. **`hyp_weightedPositive` is logically equivalent to `hyp_pintzMaynard`, and so (by the same argument) is
   `hyp_weightedPositiveB` to `hyp_pintzMaynardB`.** The weight `w` is arbitrary (only `w ≥ 0` and, for B,
   support on `G`-good `n`). For a single `n` in the criterion set, the indicator of `{n}` therefore gives a
   positive sum on `(n−1, 2(n−1)]`. The scratch file proves `hyp_pintzMaynard H r → hyp_weightedPositive H r`
   (`#print axioms`: `propext, Classical.choice, Quot.sound`). The converse is `hyp_of_weightedPositive`. For B
   the same construction works, because a good `n` satisfies `∀ h ∈ H, G(n+h)` (argued, not run). This is
   **not an error**: Step 1 of the paper is exactly this reduction, and the hypothesis is a faithful statement of
   what Steps 2–4 must deliver. But it means that `hyp_weightedPositive` is **not a smaller or more primitive
   analytic input** than the criterion, and the Lean records nothing about Maynard's weights (their divisor-sum
   form, the support `n ≡ ν₀ mod W`). Documents should not describe the "weighted positivity" version as having
   reduced the hypothesis. It is the same hypothesis, reworded.

3. **`hyp_pintzMaynard` omits the paper's side condition `r ∉ H`. The general theorem `exists_shift_of_hyp` can
   then output `d = 0`.** If `r ∈ H`, case (ii) with `h = r` holds at every `n` for which `n + r` is prime. So
   `hyp_pintzMaynard H r` follows from the infinitude of primes, and `0 ∈ shifts H r`. This is harmless and not
   vacuous in a misleading way: the conclusion `goodPrimes 0` infinite is then the trivial fact `λ(p) = −1`. All
   instances used (`Hpm, 4`; `Hpm, 14`; `H6, 6`, where `hj ∈ H` is intended) are the paper's. Note only that
   the "general step" in the paper's verification list holds for all `(H, r)` and is informative only when
   `r ∉ H`.

4. **Parts of Theorem A and its proof are not formalised:** the clause of A″ "(and an integer `d` with
   `0 < d ≤ 13`)" (`r = 13`), and the odd-shift dichotomy with `r = 5` in the proof of A. The paper's verification
   section lists "(A), (A′) and (A″)" without that qualification.

## Definitions

| Lean | Meaning | Paper | Verdict |
|---|---|---|---|
| `admissibleUpTo H bound` | for every prime `p ≤ bound` some `a < p` with `h mod p ≠ a` for all `h ∈ H` | admissible = misses a class mod every prime; it suffices to check `p ≤ #H` | SAME (with `bound ≥ #H`; `Hpm`: 5 = #H, `H6`: 6 = #H) |
| `Hpm = {0,2,6,8,12}`, `Hpm_admissible` (bound 5) | checked by `decide`; by hand it misses 1, 1, 4 mod 2, 3, 5 | as in the proof of A | SAME |
| `H6 = {0,4,6,10,12,16}`, `H6_admissible` (bound 6) | by hand it misses 1, 2, 3 mod 2, 3, 5 | as in the proof of B | SAME |
| `hyp_pintzMaynard H r` | infinitely many `n ∈ ℕ` with (i) `h₁ < h₂` in `H` and both `n+h₁`, `n+h₂` prime, or (ii) some `n+h` prime and `λ(n+r) = −1` | conclusion of Proposition 1 for `(H, r)` | SAME; `r ∉ H` omitted (Issue 3); admissibility and `M_k > 1/θ` are the paper's route to it, rightly not part of the statement |
| `shifts H r` | `{h₂ − h₁ : h₁ < h₂ ∈ H} ∪ {r − h : h ∈ H} ⊂ ℤ` | `(H−H)⁺ ∪ (r−H)` | SAME |
| `goodPrimes d` | primes `p` with `p + d ≥ 1` and `λ((p+d).toNat) = −1` | primes with `λ(p+d) = −1` (λ on positive integers) | SAME. `p + d ≥ 1` only removes finitely many `p` and is in fact implied, because `λ(0) = 0 ≠ −1`. `toNat` is harmless under `p + d ≥ 1` |
| `pmF H r n` | `Σ_{h∈H} 1_P(n+h) − (1 + λ(n+r))/2` in ℝ | `f(n)` of Step 1 | SAME |
| `hyp_weightedPositive H r` | for every `N₀` there are `N ≥ N₀` and `w : ℕ → ℝ` with `w ≥ 0` and `Σ_{N<n≤2N} w(n) f(n) > 0` | Step 1: "weights `w ≥ 0` with `Σ_{N<n≤2N} w f > 0` for all large `N`" | SAME WITH NOTES: "arbitrarily large `N`" is weaker than "all large `N`", which is the right direction. It is equivalent to the criterion (Issue 2) |
| `hyp_pintzMaynardB H hj G` | infinitely many `n` with `G(n+h)` for all `h ∈ H`, and (i) two primes among `n+h`, `h ≠ hj`, or (ii) one prime `n+h`, `h ≠ hj`, and `λ(n+hj) = −1` | the in-tuple criterion in the proof of B, with roughness | SAME WITH NOTES: `G` is a one-variable predicate (Issue 1c). Requiring `G` at `n + hj` as well matches "every `n+h_i`" |
| `goodPrimesB G d` | primes `p` with `p + d ≥ 1`, `G(p+d)`, `λ(p+d) = −1` | primes with `P⁻(p+d) > p^c`, `Ω(p+d) = b` | NOT THE SAME as printed: roughness is relative to `p+d` through `G`, and Ω is odd rather than equal to a fixed `b` (Issue 1) |
| `pmFB H hj n` | `Σ_{h∈H∖{hj}} 1_P(n+h) − (1 + λ(n+hj))/2` | `f(n)` in the proof of B | SAME |
| `hyp_weightedPositiveB H hj G` | as `hyp_weightedPositive` with `pmFB`, plus `w(n) ≠ 0 → ∀ h ∈ H, G(n+h)` | Maynard's weights restricted to `n` with every `n+h_i` rough, positivity after the restriction | SAME WITH NOTES: the support condition is the right encoding of "restrict to the remaining `n`". It is equivalent to `hyp_pintzMaynardB` (Issue 2) |

## Theorems

| Lean theorem | Paper statement | Verdict | Notes |
|---|---|---|---|
| `Hpm_admissible`, `H6_admissible` | admissibility of the two tuples | SAME | |
| `exists_shift_of_hyp` (`1 ≤ r`) | the general step "criterion ⇒ some shift in `(H−H)⁺ ∪ (r−H)` infinitely often" | SAME WITH NOTES | gives `d = 0` when `r ∈ H` (Issue 3) |
| `theoremA_of_hyp` (from `hyp_pintzMaynard Hpm 4`) | Theorem A: even `d`, `0 < |d| ≤ 12`, `λ(p+d) = −1` for infinitely many primes | SAME | `d : ℤ`, `d ≠ 0 ∧ |d| ≤ 12 ∧ Even d`; the hypothesis is Proposition 1 at `(Hpm, 4)`, `4 ∉ Hpm` |
| `theoremA''_of_hyp` (from `hyp_pintzMaynard Hpm 14`) | A″: even `d`, `0 < d ≤ 14` | SAME WITH NOTES | the `0 < d ≤ 13` clause (`r = 13`) is not formalised (Issue 4) |
| `theoremA'_of_hyp` | A′: some `d ∈ {2,4,−2,−4,−8}` infinitely often, or `liminf(p_{n+1}−p_n) ≤ 12` | SAME | the gap disjunct is "infinitely many primes `p` with a prime `q ∈ (p, p+12]`". This is equivalent to `liminf ≤ 12`: the next prime after `p` is at most `q`, and an integer-valued `liminf ≤ 12` is attained infinitely often. The `d`-set matches |
| `hyp_of_weightedPositive` (`1 ≤ r`) | Step 1 together with "for all large `N`" ⇒ infinitely many `n` | SAME | its converse also holds (Issue 2) |
| `theoremA_of_weightedPositive` | Theorem A from Step 1 | SAME | same conclusion as `theoremA_of_hyp` |
| `theoremB_of_hyp` | Theorem B | NOT THE SAME (an intermediate step of the proof of B) | no `Even d`; Ω odd instead of `Ω = b`; abstract `G` on `p+d`; dichotomy absent (Issue 1) |
| `hypB_of_weightedPositive` | Step 1 for B with the roughness restriction | SAME | equivalent to its hypothesis (Issue 2) |
| `theoremB_of_weightedPositive` | Theorem B | NOT THE SAME (as for `theoremB_of_hyp`) | |

## Vacuity

- No hypothesis is unsatisfiable for the paper's objects. `hyp_pintzMaynard Hpm 4` and `Hpm 14` are open
  statements (they are Proposition 1), not false ones as far as the reader can see. `hyp_pintzMaynardB H6 6 G`
  is unsatisfiable only for unsatisfiable `G` (for example `G = False`), which is not the intended instance.
- None is trivially satisfiable at the instances used. The trivial case `r ∈ H` (Issue 3) does not occur
  in A or A″.
- The `weightedPositive` hypotheses are not vacuous, but they carry no more information than the criteria
  (Issue 2).
- The `1 ≤ p + d` and `toNat` conventions are sound: λ(0) = 0 rules out `p + d = 0` anyway, and `p + d < 0` is
  excluded explicitly.

## Summary verdicts

| Statement | Verdict |
|---|---|
| `theoremB_of_hyp`, `theoremB_of_weightedPositive` vs Theorem B | NOT THE SAME (an intermediate step: no `Even d`, no fixed `b`, `G` abstract and one-variable, dichotomy absent) |
| `hyp_weightedPositive`, `hyp_weightedPositiveB` | SAME WITH NOTES (faithful to Step 1, but equivalent to the criteria themselves) |
| `exists_shift_of_hyp`, `hyp_pintzMaynard` | SAME WITH NOTES (`r ∉ H` omitted; degenerate `d = 0` when `r ∈ H`) |
| `theoremA''_of_hyp` | SAME WITH NOTES (the `≤ 13` clause is missing) |
| `hyp_pintzMaynardB`, `goodPrimesB` | SAME WITH NOTES / NOT THE SAME as Theorem B's object (see the table) |
| `theoremA_of_hyp`, `theoremA_of_weightedPositive`, `theoremA'_of_hyp`, `hyp_of_weightedPositive`, `hypB_of_weightedPositive`, admissibility, `shifts`, `goodPrimes`, `pmF`, `pmFB` | SAME |
