# Lean statement check: pending rows of TwoScale, Multiples, Cracks, Alternating, LeeYang, Trinity, DigitPoly

- **Reader:** a fresh Claude instance (Opus 5.5) with no session context. This is an AI reading, not a human
  specialist's, and it does not count as one (rule 8).
- **Date:** 2026-12-09. **Revision assessed:** 871fb91 (as named in the commission).
- **Protocol:** `prompts/08-lean-statement-check.md`. I read definitions and statements, not proofs, except to
  check non-vacuity. Informal statements compared: the rows of `research/lean/STATUS.md`. For TwoScale I also used
  `research/paper-joint-barrier/main.tex`: §2 notation and (eq:def), Lemma 1 (`lem:mult`), Theorem A (i)–(ii) and
  their proofs, §5.1 (Theorem A′ and its Hooley step), and the appendix "Formalisation".
- **Mechanical check** (scratch file outside the repo, `lake env lean`): `#print axioms` on
  `twoScale_moebius_sum`, `sum_liouville_multiples`, `K1_imp_K0_and_K0'`, `alt_finrank_ker_mod_two'`,
  `selbergGen_zero_of_sign_change`, `inv_Gamma_root_of_unity` and `digitPoly_mul_sub_dvd` shows only `propext`,
  `Classical.choice` and `Quot.sound`. I also checked by `example` that `rough y 0` holds, that `rough 0 n` holds
  for n ≥ 1, and that `¬ Squarefree (0 : ℕ)`.

## Summary

None of the statements is NOT THE SAME or VACUOUS.

| Theorem | File | Verdict |
|---|---|---|
| `sum_liouville_multiples` | Multiples | SAME |
| `twin_imp_K0` | Cracks | SAME |
| `muSign_neg_imp_K0`, `muSign_pos_imp_K0'` | Cracks | SAME |
| `K1_imp_K0_and_K0'` | Cracks | SAME |
| `dilatedTwins_even_imp_K0` | Cracks | SAME |
| `chen_imp_K0_or_K0'` | Cracks | SAME WITH NOTES (`hyp_chen` not compared with Chen's paper) |
| `twoScale_bounds` | TwoScale | SAME WITH NOTES |
| `twoScale_prime` | TwoScale | SAME WITH NOTES |
| `twoScale_sign_sum` | TwoScale | SAME |
| `twoScale_moebius_sum` | TwoScale | SAME |
| `moebius_mul_liouville` | TwoScale | SAME |
| `sum_rough_multiples_of_not_rough` | TwoScale | SAME WITH NOTES |
| `sum_rough_multiples_of_rough` | TwoScale | SAME WITH NOTES |
| `twoScale_eq_one_of_small_prime_dvd` | TwoScale | SAME WITH NOTES |
| `alt_finrank_ker_mod_two`, `alt_finrank_ker_mod_two'` | Alternating | SAME |
| `selbergGen_imAxis` | LeeYang | SAME |
| `selbergGen_zero_of_sign_change` | LeeYang | SAME WITH NOTES |
| `inv_Gamma_eq_zero_of_norm_one`, `inv_Gamma_root_of_unity` | Trinity | SAME |
| `digitPoly_eval` | DigitPoly | SAME WITH NOTES |
| `digitPoly_add_two`, `derivative_digitPoly_add_two` | DigitPoly | SAME |
| `digitPoly_mul_sub_dvd` | DigitPoly | SAME WITH NOTES |

## Definitions read

- `liouville` (Mathlib, `ArithmeticFunction ℤ`): λ(n) = (−1)^Ω(n) for n ≠ 0, and λ(0) = 0. Every sum in scope
  runs over `Finset.Icc 1 x`, so 0 never enters. Where λ is cast to ℝ, the cast is harmless.
- `μ` (Mathlib): Möbius, with μ(0) = 0. `Squarefree 0` is false, so the convention for 0 is consistent with μ².
- `Ω` = `cardFactors`, with multiplicity. Ω(0) = Ω(1) = 0.
- `rough y n := ∀ p ∈ n.primeFactors, y < p`. Since `primeFactors 0 = ∅`, 0 and 1 are y-rough for every y. With
  y = 0 or y = 1, every n is rough. The paper defines "y-rough" for real y ≥ 2. For an integer prime p,
  p > y ⇔ p > ⌊y⌋, so the paper's y-rough is the Lean `rough ⌊y⌋`. Natural thresholds lose nothing.
- `twoScale y₁ y₂ α n = 1 + λ(n)·1[rough y₁ n] − α·λ(n)·1[rough y₂ n ∧ ¬rough y₁ n]`. This is the paper's
  w(n), and on a block I_j it is the paper's a′_n with y_i = ⌊y_i(j)⌋. With y₂ = 0 and α = β_j it equals
  (eq:def) for every n ≥ 1, as the appendix says. I checked this: 1[rough 0 n ∧ ¬rough y₁ n] = 1[n not y₁-rough].
- `TwinPrimeConjecture`: `{p | p.Prime ∧ (p+2).Prime}` is infinite. Correct.
- `K0`, `K0'`: infinitely many primes p with λ(p+2) = −1 (respectively +1). `MuSign κ`: infinitely many primes p
  with μ(p+2) = κ. `DilatedTwins K`: infinitely many primes p with p+2 = a·q, q prime, Ω(a) = K. Here a = 0 is
  impossible, and K = 0 forces a = 1, which is the twin prime conjecture, as the docstring says.
- `liouvilleShiftSum x = Σ_{p ≤ x prime} λ(p+2)`, summed over `range (x+1)`, so the endpoint x is included.
  `K1`: liouvilleShiftSum x / π(x) → 0 as x → ∞. The quotient is 0 when π(x) = 0 (x < 2), which cannot affect the
  limit. This is Σ_{p≤x} λ(p+2) = o(π(x)).
- `gen N z = Σ_{1≤n≤N} z^Ω(n)` and `selbergGen N z = Σ_{1≤n≤N} (1+λ(n)) z^Ω(n)`. For n ≥ 1 the latter is
  gen N z + gen N (−z). It is Selberg's fake 1+λ, truncated at N.
- `IsAlt` (Mathlib): B x x = 0 for all x. This is the correct notion in characteristic 2, where it is not the same
  as skew-symmetry. `LinearMap.ker B` is the left radical {v : B v = 0}, which equals the right radical for an
  alternating form.
- `Complex.Gamma`: Mathlib sets Γ = 0 at the poles 0, −1, −2, …, so `(Gamma z)⁻¹` is 0 exactly there and agrees
  everywhere with the entire function 1/Γ. `Gamma_eq_zero_iff : Gamma s = 0 ↔ ∃ m : ℕ, s = −m`.
- `digitPoly b n = Σ_i d_i X^i` over the digits `Nat.digits b n`, lowest digit first, with integer
  coefficients.

## Per theorem

### Multiples.lean

**`sum_liouville_multiples (x d) (hd : 0 < d)`**:
Σ_{1≤n≤x, d∣n} λ(n) = λ(d)·Σ_{1≤m≤⌊x/d⌋} λ(m). The hypothesis d ≥ 1 matches the informal statement. With x ∈ ℕ
and floor division, this is the statement for real x as well. **SAME.**

### Cracks.lean

**`twin_imp_K0`**, **`muSign_neg_imp_K0`**, **`muSign_pos_imp_K0'`**, **`K1_imp_K0_and_K0'`**,
**`dilatedTwins_even_imp_K0`** (with `Even K`). These are exactly the implications in the STATUS row. They have no
extra hypotheses, and every premise is a satisfiable proposition (or an open one). **SAME.**

**`chen_imp_K0_or_K0' (h : hyp_chen)`**, where `hyp_chen` says Ω(p+2) ≤ 2 for infinitely many primes p.
- This is the usual form of Chen's theorem: p+2 is a P₂, with multiplicity, so p+2 = q² is allowed.
- The hypothesis is a published theorem, so it is satisfiable, and the theorem is not vacuous.
- The conclusion is K0 ∨ K0′, as the row says.

**SAME WITH NOTES.** Under the prompt's rule for a `hyp_*` that stands in for a published theorem, `hyp_chen`
has been compared only with the standard paraphrase, not with Chen (1973) itself. I did not have the source open.
That comparison remains open.

### TwoScale.lean

**`twoScale_bounds`** (0 ≤ α ≤ 1 ⇒ 0 ≤ w(n) ≤ 2 for all n, any y₁ and y₂):
- It matches the appendix bullet.
- Against Theorem A(i) / A′(i), it is the pointwise per-block fact. The global sequence (a_n = 1 for n ≤ X_{j₀},
  the block parameters α = β_j or α_j in (0,1]) is assembled on paper, not in Lean. The paper says only that
  the identities are formalised, so this is consistent.

**SAME WITH NOTES.**

**`twoScale_prime`** (p prime, y₁ < p ⇒ w(p) = 0, any y₂ and α):
- It matches the appendix.
- For Theorem A(ii) it gives the per-block step "p > y_j ⇒ a_p = 0". The step "p ∈ I_j ⇒ p > X_j > y_j" and the
  bound S₁(x) ≪ √x are on paper only.

**SAME WITH NOTES.**

**`twoScale_sign_sum`** (y₂ ≤ y₁): Σ_{1≤n≤x} w(n)λ(n) = Σλ + R₁ − α(R₂ − R₁), where R_i = #{1≤n≤x : n y_i-rough}.
- The hypothesis y₂ ≤ y₁ is what makes #(R₂∖R₁) = R₂ − R₁.
- This matches the STATUS row. The paper's appendix does not list it, which is harmless.

**SAME.**

**`twoScale_moebius_sum`** (y₂ ≤ y₁): Σ w μ = Σ μ + Q₁ − α(Q₂ − Q₁), where Q_i counts the squarefree y_i-rough
n in [1, x]. This matches the appendix bullet. It is also consistent with the paper's F_j = (1+α)Q(t,y₁) − αQ(t,y₂)
in Theorem A′(iv). **SAME.**

**`moebius_mul_liouville`**: μ(n)λ(n) = 1[n squarefree] for every n ∈ ℕ, including n = 0, where both sides are
0. The appendix writes μλ = μ², and 1[squarefree] = μ². **SAME.**

**`sum_rough_multiples_of_not_rough`** (¬rough y d ⇒ Σ_{1≤n≤x, d∣n} λ(n)·1[rough y n] = 0) and
**`sum_rough_multiples_of_rough`** (0 < d, rough y d ⇒ the sum equals λ(d)·Φ_λ(⌊x/d⌋, y)). These are Lemma 1, with
the following differences, none of which changes the statement:
- t ∈ ℝ_{>0} becomes x ∈ ℕ, and y ≥ 2 real becomes y ∈ ℕ. Both are equivalent by taking floors:
  ⌊t/d⌋ = ⌊⌊t⌋/d⌋, and roughness depends only on ⌊y⌋.
- Lean also covers y ∈ {0, 1}, which is more general.
- The not-rough case has no hypothesis d ≥ 1. But d = 0 is always rough (`rough y 0`), so the hypothesis already
  excludes it. The paper's d ≥ 1 is respected.

**SAME WITH NOTES.**

**`twoScale_eq_one_of_small_prime_dvd`** (y₂ ≤ y₁, q prime, q ≤ y₂, q ∣ n, n ≠ 0 ⇒ w(n) = 1). This is the step of
Theorem A′'s Hooley argument marked "This step is formalised": a multiple of d, and hence of its prime factor q,
in a block where y₂(j) > D ≥ q is not y₂-rough, so a′_n = 1.
- The paper's strict real inequality q < y₂(j) corresponds to Lean's q ≤ ⌊y₂(j)⌋.
- n ≠ 0 is automatic for the paper's n ≥ 1.
- y₂(j) = X_j^{1/(3ℓ_j)} ≤ y₁(j) = X_j^{1/ℓ_j}, so the hypothesis y₂ ≤ y₁ holds for the paper's objects.
- The surrounding block bookkeeping (X_j > √x ⇒ y₂(j) > D) is paper-only, as the paper says.

**SAME WITH NOTES.**

The appendix's claim that with y₂ = 0 the Lean weight is the one-scale weight (eq:def) is correct (see Definitions).
So the TwoScale theorems apply to both constructions, with y₂ = 0 for Theorem A. `twoScale_moebius_sum` with
y₂ = 0 then has Q₂ = Q(x), as β_j's definition requires.

### Alternating.lean

**`alt_finrank_ker_mod_two'`**: for any field K (characteristic 2 included), any finite-dimensional V and any
alternating bilinear B, dim ker B ≡ dim V (mod 2). **`alt_finrank_ker_mod_two`** is the same statement with
dim V = n as an explicit parameter, the induction form. The statement is the linear algebra only. The link to
Selmer groups is not formalised, and the file says so. **SAME.**

### LeeYang.lean

**`selbergGen_imAxis`**: selbergGen N (iy) = 2·Re gen N (iy), as a real number cast to ℂ. **SAME.**

**`selbergGen_zero_of_sign_change`** (a ≤ b, Re gen N (ia) · Re gen N (ib) ≤ 0 ⇒ ∃ y ∈ [a,b] with
selbergGen N (iy) = 0).
- The informal "sign change" is taken as a non-strict product ≤ 0, so it includes the case where Re gen vanishes
  at an endpoint. That case is still a zero, so the theorem is slightly more general.
- Everything is for the truncation at N.
- The count of sign changes ((Y/π) log log N) is not formalised, and the file says so.

**SAME WITH NOTES.**

### Trinity.lean

**`inv_Gamma_eq_zero_of_norm_one`** (‖z‖ = 1 ⇒ (1/Γ(z) = 0 ↔ z = −1)) and **`inv_Gamma_root_of_unity`** (0 < k,
z^k = 1 ⇒ same). The Mathlib convention Γ(pole) = 0 makes `(Gamma z)⁻¹` the true 1/Γ, and k > 0 excludes the
degenerate k = 0. The mean-value consequences in the docstring are not formalised, and the row does not claim them.
**SAME.**

### DigitPoly.lean

**`digitPoly_eval`**: f_n(b) = n for all b and n. For b ∈ {0, 1}, `Nat.digits` is degenerate (b = 0 gives [n],
b = 1 gives n ones), but the identity still holds. The theorem is more general than "base b ≥ 2" and does no harm.
**SAME WITH NOTES.**

**`digitPoly_add_two`**, **`derivative_digitPoly_add_two`** (1 < b, n mod b + 2 < b ⇒ f_{n+2} = f_n + 2 and
f′_{n+2} = f′_n). The condition n mod b + 2 < b is exactly "adding 2 produces no carry", and it is satisfiable
for b ≥ 3. **SAME.**

**`digitPoly_mul_sub_dvd`**: (T − b) ∣ f_m f_n − f_{mn}, for all b, m and n. This is the row's statement. Two notes:
- It is an immediate consequence of `digitPoly_eval` (both sides evaluate to mn at b), so it carries no information
  beyond f(b) = n.
- The docstring's further claim, that the quotient is the schoolbook carry polynomial, is not formalised.

**SAME WITH NOTES.**

## What I did not check

- I did not compare `hyp_chen` with Chen (1973) or a textbook statement, because the source was not open.
- I did not check the ROADMAP §2.26–§2.33 texts against the STATUS rows. I compared the Lean statements with the
  STATUS rows, and for TwoScale with main.tex.
- I read `note.md` (paper-joint-barrier) only by grep. The informal source for TwoScale was main.tex plus the
  STATUS row.
- I did not read the proofs (the compiler checks them).
