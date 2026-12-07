# Lean statement check — 2026-12-07 (unversioned)

Scope: whether the Lean STATEMENTS in `research/lean/Parity/Parity/{Statement,Spectrum,Hypotheses,Reductions,HalfPlane,FIConditions}.lean`
say what the "informal statement" / "stands for" columns of `research/lean/STATUS.md` (tables "Theorems",
"Named hypotheses", FI rows) say. Proofs were not checked; the compiler checks those. No other repository file was read.

Sources opened:
- Mathlib source (the ulamnd checkout `.lake/packages/mathlib`): `cardFactors`, `liouville`, `moebius`
  (ArithmeticFunction/Misc, Liouville, Moebius), `Complex.Gamma` (Gamma/Basic), `tprod` (InfiniteSum/Defs),
  `Complex.cpow` (Pow/Complex), `Real.rpow` (Pow/Real), `Real.log`, `not_squarefree_zero`,
  `multipliable_one_add_of_summable` (Log/Summable).
- Friedlander–Iwaniec, arXiv:math/9811186 (= Ann. of Math. 148 (1998) 1041–1065), pp. 1041–1046 and §9
  (pp. 1058–1059). Page 1043 was rendered as an image to read (R) and (B), because text extraction drops the
  absolute-value bars.
- Cellarosi, arXiv:1304.6610, eq. (10)–(11) and Theorem 2.1 (Selberg's and Delange's results as quoted there).
- NOT opened: Selberg 1954, Delange 1971, Tenenbaum's book (not accessible here). The Selberg–Delange check below
  rests on Cellarosi's quotation.

## 1. Definitions (what each object is, in ordinary mathematics)

| Lean | mathematics | remarks |
|---|---|---|
| `Ω` = `cardFactors` | n ↦ length of `n.primeFactorsList` = number of prime factors with multiplicity | Ω(0) = Ω(1) = 0. |
| `liouville` | λ(n) = (−1)^Ω(n) for n ≠ 0, λ(0) = 0, values in ℤ | |
| `moebius` | μ(n) = (−1)^Ω(n) if n squarefree, else 0; μ(0) = 0 (0 is not squarefree) | |
| `TwinPrimeConjecture` | {p ∈ ℕ : p, p+2 prime} is infinite | correct statement of the conjecture |
| `twinCount N` | #{1 ≤ n ≤ N : n, n+2 prime} | n = 0 excluded, harmless (0 not prime). Counts by the smaller member, so pairs up to N+2. |
| `jointCount N a b` | #{1 ≤ n ≤ N : Ω(n)=a, Ω(n+2)=b} | |
| `jointGen N z w` | Σ_{n=1}^{N} z^Ω(n) w^Ω(n+2) in any commutative ring, z^0 = 1 (monoid power) | |
| `gen N z` | Σ_{n=1}^{N} z^Ω(n) | the n = 1 term is 1 for every z, including z = 0. |
| `selbergGen N z` | Σ_{n=1}^{N} (1+λ(n)) z^Ω(n) | λ cast ℤ → R. |
| `sdConst z` | (∏'_{p} (1−1/p)^z (1−z/p)^{−1}) · Γ(z)^{−1} | `(1−1/p)^z` is `cpow` with positive real base 1−1/p, i.e. exp(z log(1−1/p)), principal branch: correct. `tprod` is unconditional; it is 1 if the family is not multipliable. For ‖z‖ < 2 the factors are 1 + O_R(1/p²) and non-zero, so the family is multipliable (Mathlib `multipliable_one_add_of_summable`) and `tprod` is the true Euler product. Mathlib: Γ(0) = Γ(−n) = 0, so `(Gamma z)⁻¹` = 0 there = the entire function 1/Γ. So on ‖z‖ < 2, `sdConst` = Selberg's H(z) (Cellarosi (11)) exactly. For ‖z‖ ≥ 2 it is junk (z = p gives a factor 0⁻¹ = 0 in Lean), but no statement uses ‖z‖ ≥ 2. Sanity: `sdConst 1` = 1 (cpow_one, factors are 1), `sdConst (−1)` = 0. |
| `(Real.log x : ℂ) ^ (z−1)` | cpow with real base log x > 1 for x ≥ 3: (log x)^{z−1} principal | correct. |
| `Real.log x ^ (z.re − 2)` | rpow with positive base | correct. |
| `fiGamma n C` | γ(n, C) = Σ_{d∣n, d≤C} μ(d) | FI (B2), with C restricted to ℕ (harmless: γ depends only on ⌊C⌋). |
| `fiWeight k N C` | Σ_{n∣k, N<n≤2N} γ(n, C) | |
| `fiBilinear x N C` | Σ_{p prime, p+2≤x} μ(p+2) fiWeight(p+2, N, C) = Σ_{k≤x} a_k μ(k) Σ_{n∣k, N<n≤2N} γ(n,C) = Σ_m Σ_{N<n≤2N, mn≤x} γ(n)μ(mn)a_{mn}, with a_k = 1[k−2 prime] | the regrouping is correct (m determined by n). Note: the absolute value is NOT inside (see §4). |
| `shiftedPrimeCount x` | A(x) = #{p prime : p+2 ≤ x} = π(x−2) = Σ_{k≤x} a_k | correct. |
| `shiftedPrimeRemainder x d` | r_d(x) = #{p : p+2≤x, d∣p+2} − A(x)/φ(d) | i.e. g(d) = 1/φ(d); for odd d this is the right density. |

## 2. Theorems (table "Theorems")

All of these are exact finite identities; for each, the Lean statement was compared with the informal one.

| Lean name | verdict | notes |
|---|---|---|
| `twinPrimeConjecture_iff_forall_exists` | faithful | ∀N ∃p > N twin. |
| `twinCount_mono` | faithful | |
| `twinPrimeConjecture_iff_countUnbounded` | faithful | "unbounded" = ∀B ∃N, B ≤ twinCount N. |
| `jointCount_one_one` | faithful | |
| `jointGen_one_one` | faithful | value is the cast (N : R). |
| `jointGen_neg_one` | faithful | sum over 1 ≤ n ≤ N, λ cast to R. |
| `selberg_weight_mul_pow` | faithful | hypothesis n ≠ 0 is necessary (n = 0: LHS 1, RHS 2). |
| `selbergGen_eq` | faithful | |
| `selberg_weight_prime` | faithful | in ℤ. |
| `selberg_weight_nonneg` | faithful | in ℤ, for all n including n = 0 (slightly more than stated). |
| `gen_coeff_one` | faithful with stated difference | Lean states the count identity #{n ≤ N : Ω(n)=1} = #{p ≤ N prime}; the gloss "z¹ coefficient of gen" is not formalised (gen is not taken in a polynomial ring), it is the reader's identification. Correct identification. |
| `selberg_coeff_one` | faithful with the same difference | sum over {n ≤ N : Ω(n)=1} of (1+λ(n)) = 0 in ℤ. |
| `gen_neg_eq_conj_of_re_eq_zero` | faithful | |
| `norm_gen_neg_of_re_eq_zero` | faithful | |
| `norm_selbergGen_sub_of_re_eq_zero` | faithful | |
| `gap2_weight_mul_pow` | faithful with stated difference | Lean has n ≠ 0, the informal row omits it; it is necessary (n = 0: LHS w, RHS 2w). Implicit n ≥ 1 in the row. |
| `gap2_weight_twin` | faithful | |
| `jointGen_neg_eq_conj` | faithful | |
| `norm_jointGen_neg_of_re_eq_zero` | faithful | |
| `jointCount_two_zero`, `jointCount_zero_two` | faithful | |
| `boundary_coeff_two` | faithful with stated difference | Lean states T(2,0) − T(1,1) + T(0,2) = −twinCount in ℤ. That this is [z²]G_N(z,−z) = Σ_{a+b=2} T(a,b)(−1)^b is checked by hand here (G_N(z,−z) = Σ_n (−1)^Ω(n+2) z^{Ω(n)+Ω(n+2)}), not in Lean. Correct. |
| `fiWeight_prime` | faithful with stated differences | Lean: q prime, 1 ≤ N, 2N < q ⇒ weight 0. The hypothesis 1 ≤ N is superfluous (N = 0 gives an empty window) — harmless, slightly weaker. The gloss "twins contribute nothing to (B)" is OVERSTATED: a twin with q = p+2 ∈ (N, 2N] contributes μ(q)γ(q,C) = −(1 − [q ≤ C]), generally −1 (the theorem correctly excludes it). These are at most ~N < √x/δ terms, negligible against A(x)(log x)^{−K}, so the gloss is true up to a negligible term, not literally. |
| `selberg_ambiguity_negligible` (P1(b)) | faithful | Hypotheses exactly as in the row: `hyp_selbergDelange`, 0 < σ₀, R < 2, 0 < c, K ⊂ {Re z ≥ σ₀, ‖z‖ ≤ R}, c ≤ ‖sdConst z‖ and ‖sdConst(−z)‖ ≤ C on K. Conclusion ∀ε>0 ∃x₀ ∀x ≥ x₀ ∀z ∈ K, ‖gen x (−z)‖ ≤ ε‖gen x z‖: uniform in z, x₀ depends on ε (and K, constants) only — matches. Satisfiability (non-vacuity) checked: K = {1}, σ₀ = R = 1, c = 1, C = 0 works, since `sdConst 1 = 1` and `sdConst (−1) = 0` in Mathlib (Γ(−1) = 0 convention); more generally any compact K in {Re z > 0, ‖z‖ < 2} satisfies the bounds mathematically (non-vanishing Euler product, 1/Γ ≠ 0 on Re z > 0, continuity), as the file says. K is not required compact or non-empty; that only makes the theorem more general. |
| `selberg_ambiguity_dominant` (P1(c)) | faithful | K ⊂ {Re z ≤ −σ₀, ‖z‖ ≤ R}, lower bound at −z, upper at z; conclusion ‖gen x z‖ ≤ ε‖gen x (−z)‖. Satisfiable with K = {−1}. |
| `twinPrimeConjecture_of_twinAsymp` (R1) | faithful | `hyp_twinAsymp`: ∃C > 0, twinCount(x)(log x)²/x → C along x ∈ ℕ (x = 0 term is 0/0 = 0 in Lean, irrelevant to the limit). |

## 3. Named hypotheses

### `hyp_twinCountUnbounded` — faithful.

### `hyp_twinAsymp` — faithful. Hardy–Littlewood with free positive constant, x through ℕ (equivalent to real x by monotonicity).

### `hyp_selbergDelange` — faithful with stated differences.
Source comparison (Cellarosi (10)–(11), quoting Selberg 1954; Delange's Theorem 2.1 there): for |z| < 2,
Σ_{n≤x} z^Ω(n) = H(z) x (log x)^{z−1} + O(x (log x)^{Re z − 2}), H(z) = Γ(z)^{−1} ∏_p (1−z/p)^{−1}(1−1/p)^z,
uniformly on compact subsets of |z| < 2. Lean: ∀R < 2 ∃C ∀z, ‖z‖ ≤ R, ∀x ∈ ℕ, x ≥ 3: ‖gen x z − x (log x)^{z−1} sdConst z‖ ≤ C x (log x)^{Re z − 2}.
- Constant: C depends on R only, not on z (∃C before ∀z) — this is the uniform version, which is what the source asserts (closed disc ‖z‖ ≤ R is compact in |z| < 2). Correct order of quantifiers.
- Main term: `sdConst` = H(z) on ‖z‖ < 2 (see §1: multipliable there; Γ-pole convention = 1/Γ). Correct.
- Differences: (i) x restricted to integers ≥ 3 (equivalent: for real x the main term changes by O(x(log x)^{Re z−1}·x^{−1}), absorbed); (ii) "for all x ≥ 3 with one C" instead of "x → ∞" — equivalent here because for 3 ≤ x ≤ x₀ both sides are bounded uniformly on the disc and (log x)^{Re z−2} ≥ (log 3)^{−4}·... > 0; (iii) leading term only (as stated in the file). (iv) R ≤ 0 or negative R makes the clause vacuous/trivial — harmless.
- Not checked against Selberg's or Tenenbaum's own text (not accessible); Cellarosi is a secondary quotation. Tenenbaum (II.6) is recalled to give the same main term with the error O(x(log x)^{Re z−2}) for x ≥ 3, |z| ≤ R < 2, but this was not seen.

### `hyp_jointSelbergDelange` — faithful to its informal row (it is the project's own formulation), with two remarks.
- The STATUS question "does leaving F free weaken it?": no. If the estimate holds, F(z,w) = lim_x jointGen x z w / (x(log x)^{z+w−2}) uniformly on ‖z‖,‖w‖ ≤ R (error/main ≪ 1/log x), so F is uniquely determined and holomorphic on the open bidisc (uniform limit of polynomials). Free F is not weaker than "some F"; it is weaker than the conjecture with F = sd·sd·𝔖 fixed.
- The docstring/position claim "at least as strong as `hyp_twinAsymp`" is not right as stated: Cauchy's formula gives twinCount(x) = F₁₁ x/(log x)² + o(x/(log x)²) where F₁₁ = ∂_z∂_w F(0,0) (F vanishes on z = 0 and on w = 0, so no log log terms), but the hypothesis does not force F₁₁ > 0; `hyp_twinAsymp` needs C > 0. So R2 can only give `hyp_twinAsymp` under the extra assumption F₁₁ > 0 (or with F fixed to the conjectured value). Flag for target R2.

### `hyp_FI_B_shiftedPrimes D Δ δ K` — NOT the same statement as FI's (B).
FI p. 1043 (read from the rendered page): (B) Σ_m | Σ_{N<n≤2N, mn≤x} γ(n)μ(mn)a_{mn} | ≤ A(x)(log x)^{−2^{22}}, for every N with Δ^{−1}√D < N < δ^{−1}√x, for some δ = δ(x) ≥ 2 and Δ = Δ(x) ≥ 2, and every C with 1 ≤ C ≤ x/D.
1. Absolute value placement (material): FI put |·| around the inner n-sum, inside Σ_m. Lean (and the file's docstring transcription) takes |Σ_m Σ_n …|. Lean's condition is implied by FI's but is strictly weaker (it allows cancellation between different m). It cannot be fed into FI's theorem.
2. Δ, δ are real constants in Lean; in FI they are functions of x, ≥ 2, and FI's error term is O(log δ(x)/log Δ(x)), useful only when Δ(x) grows (FI's typical choice Δ = x^η, δ = (log x)^α). With constant Δ, δ the hypothesis cannot express the intended input.
3. No constraints Δ, δ ≥ 2 in Lean. Degenerate instances are trivially true: δ ≤ 0 makes √x/δ ≤ 0 (Lean: /0 = 0), so no N qualifies and the hypothesis is vacuous. Similarly K ≤ 0 (or very negative) weakens it to a triviality; FI's K = 2^{22} (the rendering shows "2" with superscript "22"; a tower 2^{2^2} cannot be ruled out from the image alone, immaterial since K is free).
4. N restricted to ℕ (FI: real N) — weaker, minor.
5. D unconstrained (FI (R1): x^{2/3} < D(x) < x) — acceptable as a parameter, but every use must add (R1).
What is right: the sequence, A(x), γ(n,C), the range 1 ≤ C ≤ x/D, the window Δ^{−1}√D < N < δ^{−1}√x, mn ≤ x, (log x)^{−K} as rpow, "for all large x".

### `hyp_FI_R_shiftedPrimes D K` — NOT the same statement as FI's (R); and (R) is not FI's condition for this sequence.
FI p. 1043: (R) Σ_{d≤D} μ²(d)|r_d(t)| ≤ A(x)(log x)^{−2^{22}} for all t ≤ x, with D = D(x), x^{2/3} < D(x) < x, where A_d(t) = g(d)A(t) + r_d(t), g multiplicative with (1.8), (1.9).
1. Uniformity in t (material): FI require the bound for all t ≤ x with D(x) and A(x) fixed. Lean only has t = x (r_d(x), D(x), A(x)). Instances at smaller x do not recover it (different D and A). Lean's is strictly weaker.
2. Odd squarefree moduli only (stated simplification). With g(2) = 0 this is harmless for this sequence: an even squarefree d divides p+2 only for p = 2, d = 2, so even moduli contribute |r_2(x)| = 1. Lean's A(x)/φ(d) main term for even d is never used. g(d) = 1/φ(d) on odd d, g(2) = 0 satisfies (1.8) and (1.9).
3. FI's Theorem 1 assumes (1.16): a_n supported on squarefree n. a_k = 1[k−2 prime] is not (e.g. k = 9). For such sequences FI §9 (Theorem 2) replaces (R) by the stronger (R3): Σ over cubefree d < D L² of |r_d(t)| ≤ A(x)L^{−2}, L = (log x)^{2^{24}} (as rendered), all t ≤ x, plus (9.1) g(p²) ≤ g(p), g(p²) ≪ p^{−2} and (9.2) Σ a_n² ≤ x^{−2/3}A(x)² (true here). So even a faithful (R) is not the hypothesis FI's theorem needs for the shifted primes; (R3) is. The file's statement that FI's theorem is not stated is correct and prudent; but the STATUS row "with (R) and FI's theorem ⟹ twin primes" should say (R3) and FI's Theorem 2.
4. D, K unconstrained (D(x) < 0 gives an empty sum: trivially true). Uses must add (R1) and K > 0.
What is right: A(x), the remainder for odd d, squarefreeness (d = 0 excluded since 0 is not squarefree and not odd), d ≤ ⌊D⌋ ⟺ d ≤ D.

## 4. Summary of verdicts

Not the same statement:
- `hyp_FI_B_shiftedPrimes`: |Σ_m Σ_n| instead of FI's Σ_m |Σ_n| (strictly weaker); Δ, δ constants rather than functions ≥ 2; no Δ, δ ≥ 2 or K > 0 guard (δ ≤ 0 makes it vacuous).
- `hyp_FI_R_shiftedPrimes`: only t = x instead of all t ≤ x (strictly weaker); moreover, for a sequence not supported on squarefrees FI's theorem needs (R3) (cubefree moduli to D L², stronger saving), not (R).

Faithful with stated differences: `hyp_selbergDelange` (integer x ≥ 3, explicit C for all x ≥ 3, leading term; checked against Cellarosi's quotation, not Selberg/Tenenbaum), `hyp_jointSelbergDelange` (as a formulation; but its claimed strength over `hyp_twinAsymp` needs F₁₁ > 0), `gen_coeff_one`, `selberg_coeff_one`, `boundary_coeff_two` (coefficient reading is informal), `gap2_weight_mul_pow` (n ≠ 0), `fiWeight_prime` (superfluous 1 ≤ N; the gloss "twins contribute nothing to (B)" is overstated: twins with p+2 ∈ (N, 2N] contribute).

Faithful: all other theorems in the table, including P1(b), P1(c) (hypotheses satisfiable: K = {1} resp. {−1}), R1, `hyp_twinCountUnbounded`, `hyp_twinAsymp`.

## 5. Not checked
- Selberg 1954, Delange 1971, Tenenbaum Part II ch. 5–6 themselves (only Cellarosi's quotation).
- FI's exponent: the rendered PDF shows −2^{22} for (R)/(B) and L = (log x)^{2^{24}} in (R3); a tower reading could not be excluded from the image. Immaterial (K free).
- FI's other side conditions (1.4), (1.6), (1.8), (1.9), (9.1), (9.2) for this sequence were not examined in detail beyond the remarks above (they are not stated in Lean).
- The Lean proofs (by instruction). The multipliability of the Euler product for ‖z‖ < 2 was argued mathematically and the Mathlib lemma located, not proved in Lean.
