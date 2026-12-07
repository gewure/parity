# Adversarial referee report: extract "Two claims for review" (P1, S2)

Input: `reviews/inputs/2026-12-07-review-extract-P1-S2.md` (the only repository file read).
Date: 2026-12-07. Reviewer: Claude (subagent). Repository unversioned.

Scratch computations (not in the repository): `/tmp/claude-1000/s/969581083879/scratchpad/scripts/{sym.py,s2.py,t3.py}`.

## Summary ranking

| # | Class | Location | One line | Confidence |
|---|---|---|---|---|
| F1 | FATAL (for stated range) | §2.7 S2 formula, E(s), E(0) | False once \|zw\| ≥ 2: the p = 2 factor of E(s) has poles at Re s = log₂\|zw\| − 1 ≥ 0, which give terms of size H^{log₂\|zw\|−1}. E(0) has poles at zw = 2 and zw = 3. Confirmed numerically. | high |
| F2 | FATAL as printed (easy fix) | §2.2 display, §2.4 joint law display | The multiplicative form "(1 + O(1/log x))" is false wherever the main term vanishes. As printed, the joint law asserts Σλ(n)λ(n+h) = 0 exactly, and G_x = 0 on the curve z + w = zw for odd h. The Lean statements and the consequences in the text use an additive error, so this is a drift between the printed statement and Lean. | high |
| G1 | GAP | §2.3 "What P1 says" | "Whatever the representation" and "beginning exactly at the imaginary axis" hold for this one pair only. By the extract's own Type-I criterion, other weights 1 + Re(η^{Ω(n)}) are just as invisible and are ambiguous at leading order at points with Re z > 0. | medium |
| G2 | GAP | §2.3 Bombieri paragraph | The translation is unsupported. The unknown is c = 1 − δ ∈ [−1, 1], not a free c. Bombieri concerns a bounded number of prime factors and z^{Ω} is outside that class, so "nothing else is ambiguous" in the z-plane is not established. | medium |
| G3 | GAP | §2.7 "Status: standard" | The proof sketch is standard only for \|zw\| < 2. Even there, the continuation strip of E and the O-constants degrade as \|zw\| → 2. The domain of (z, w) is never stated in §2.7. | high |
| X1 | EXPOSITORY (false as stated) | §2.2 third bullet | "Holomorphic for Re s > 1/2, \|z\| < 2" is false for √2 ≤ \|z\| < 2 (example: z = 1.9, s = log₂1.9 ≈ 0.926). | high |
| X2 | EXPOSITORY (false as stated) | §2.4 "1 + O(\|zw\|/p²)" | In fact f_p(0) = 1 − κ/p² + O(p⁻³), which is nonzero at z = w = 0. The conclusion (absolute convergence) survives. | high |
| X3 | EXPOSITORY / numbers | §2.3 Claim T3 | The 120° value is exactly the reciprocal of the 60° value, an identity rather than independent evidence. The agreement is quoted without an error scale. | high |
| X4 | EXPOSITORY / novelty | §2.7 "Novelty" | A (log H)^{1/2} secondary term for an averaged singular series is published: David–Devin–Nam–Schlitt, arXiv:2105.05048, Thm 1.2. That is a non-integer exponent. | high |
| X5 | minor | various | Listed at the end. | — |

---

## 1. Statements against each other (drift)

1. **§2.2, the Selberg–Delange display against the Lean version.** The display reads `gen_x(z) = x(log x)^{z−1} H(z)/Γ(z) (1 + O(1/log x))`. The Lean version `hyp_selbergDelange` has an absolute error O(x(log x)^{Re z−2}). The two are not equivalent. The multiplicative form is false at z = 0, where gen_x(0) = 1 but the main term is 0. It is also false at z = −1, where it would force Σλ(n) = 0 exactly, and it fails near both points. The additive form is the correct one (Tenenbaum's form is λ₀(z)/Γ(z) + O(1/log x)). The proofs of P1(b) and (c) correctly use the additive form. → F2.
2. **§2.4, the joint-law display against the Lean version and the stated consequences.** The display again has "(1 + O(1/log x))". The text then derives Σλ(n)λ(n+h) = O(x(log x)^{−5}), which is the additive form with error x(log x)^{Re(z+w)−3}. Taken literally, the display at (−1,−1) gives Σλ(n)λ(n+h) = 0 exactly. It fails in a second place too. For odd h the p = 2 factor is E₂(z,w;h) = ¼[w/(1−w/2) + z/(1−z/2)], which vanishes on z + w = zw (checked exactly: E₂ = 0 at (1/3, −1/2)). So at (1/3, −1/2) with h odd, the display asserts G_x = 0 identically. → F2.
3. **§2.2, the Euler-product bullet against the |z| < 2 range.** See X1.
4. **§2.4, "1 + O(|zw|/p²)" against the actual expansion.** See X2.
5. **§2.7 against §2.4: the range of (z, w).** §2.4 works on |z|, |w| < 2 (the joint law and the convergence of 𝔖). §2.7 states no range, so the reader inherits |z|, |w| < 2. The S2 formula is false on part of that range. → F1.
6. **§2.3 "What P1 says" against P1.** P1 is about one pair. The prose claims a property of "Type-I information … whatever the representation". → G1.
7. **§2.3, the Bombieri paragraph.** It says "gen(z) + c·gen(−z) with c unknown". The correct translation is c = 1 − δ ∈ [−1, 1]. → G2.
8. **§2.7 "Status": "explicit multiplicative function of h up to the p = 2 factor".** In fact h ↦ 𝔖(z,w;h) is (constant) × (multiplicative) at every prime, p = 2 included. The real exceptional role of p = 2 is the analytic one in F1, which the sketch does not mention.

## 2. Re-derivations (done independently)

- **Reflection identity.** (1+λ(n))z^{Ω(n)} = z^{Ω} + (−z)^{Ω}, so gen^B_x(z) = gen_x(z) + gen_x(−z) exactly. Correct.
- **Selberg's Type-I identity.** Σ_{n≤x, d|n} λ(n) = λ(d) Σ_{m≤x/d} λ(m), since λ is completely multiplicative. This is O((x/d)exp(−c√(ε log x))) uniformly for d ≤ x^{1−ε}, so the summed remainder over d ≤ x^{1−ε} is still o(x). Correct.
- **P1(a).** gen_x has integer coefficients, so gen_x(z̄) = conj(gen_x(z)). On Re z = 0 we have −z = z̄, so |gen_x(−z)| = |gen_x(z)|. Correct.
- **P1(b), (c).** Re-proved from the additive Selberg–Delange form.
  - H(z) ≠ 0 on |z| < 2: log of each factor = O((|z| + |z|²)/p²), and every factor is finite and nonzero.
  - 1/Γ ≠ 0 on Re u > 0.
  - On compact K, the lower bound |gen_x(z)| ≥ x(log x)^{Re z−1}(min_K|c| − O(1/log x)) holds for x ≥ x₀(K).
  - The ratio is ≪ (log x)^{−2 min_K Re z}.
  - (c) by symmetry needs only |c(−z)| bounded below and |c(z)| bounded above. Correct; the remark about 1/Γ(−1) = 0 is right.
  - Note: K must lie in |z| < 2 so that both z and −z are in range. It does.
- **P1(d).** [z¹]gen^B = Σ_p (1 + λ(p)) = 0. Correct; in fact every odd coefficient of gen^B vanishes.
- **Coefficient extraction (§2.2 bullet 1, §2.4 at the origin).** Use a circle of radius r < 1 (r < 1/2 in two variables). The error integrates to O(x(log x)^{r−2}), respectively O(x(log x)^{2r−3}). The main-term coefficients are x/log x, respectively 𝔖(0,0;h)x/(log x)², using H(0) = 1. Correct.
- **Local factor E_p(z,w;h).** Re-derived case by case (v_p(n) < k, = k, > k) and got the same formula. The conditional law of v_p(u+v), namely P(=j) = (1−q)/(p^{j−1}(p−1)) and P(=0) = (p−2)/(p−1), is correct. Also verified by exact rational brute force mod p^K, with the tail v ≥ K summed exactly:

  | (p, h, K) | (2,1,7) | (2,4,8) | (3,9,6) | (5,5,4) | (3,2,6) |
  |---|---|---|---|---|---|
  | brute force = closed form at (z,w) = (1/3, −3/4) | −0.036364 | 0.436932 | 0.613079 | 0.772360 | 0.283333 |

  Closed form correct.
- **𝔖(z,1;h) = 1 and 𝔖(0,0;h) = Hardy–Littlewood.** Correct (re-derived: f_p(0) = p(p−2)/(p−1)², f_p(k ≥ 1) = p/(p−1); f₂(0) = 0, f₂(k ≥ 1) = 2).
- **Expansions (symbolic, sympy).** f_p(0) = 1 − κq² + O(q³); f_p(1) = 1 + κq + κq² + …; f_p(2) = 1 + κq + κ(1+zw)q² + …; f_p(∞) = 1 + κq + …, where κ = (1−z)(1−w). The §2.7 "local facts" are correct. The §2.4 "O(|zw|/p²)" is not (X2).
- **f_p(∞).** (1−z/p)(1−w/p)/((1−1/p)(1−zw/p)). Correct, **but only for |zw| < p**. For |zw| > p, f_p(k) grows like (zw/p)^k. Numerically, f₂(k) at z = w = 1.5 is 0.75, 0.97, 1.22, 1.49, 1.80, …, 5.39 at k = 11, with ratio → 1.125 = zw/2. f₃(k) at z = w = 1.8 grows with ratio → 1.08 = zw/3. This is the root of F1.
- **Mean over h equals 1.** Σ_k (1−q)q^k f_p(k) = 1 holds for |zw| < p² (verified numerically). Correct for |z|, |w| < 2.
- **D(s) = ζ(s)ζ(s+1)^κ E(s).** Re-derived. E_p(s) = (1 − p^{−1−s})^κ [f_p(0) + Σ_{k≥1}(f_p(k) − f_p(k−1))p^{−ks}].
  - Each factor is analytic near Re s = 0 provided |zw| < p^{1+Re s}.
  - E_p(s) − 1 = O(p^{−2+2|Re s|}) for p large in terms of |z|, |w|.
  - For p = 2 the condition |zw| < 2^{1+Re s} is a real restriction (F1).
- **E(0).** lim_{s→0} D_p(s)(1 − p^{−s}) = f_p(∞), so E_p(0) = (1−1/p)^κ f_p(∞), which is the stated formula. The log of each factor is 0·(1/p) + O(1/p²), so the product converges. Checks: E(0) = 1 at (0,0) and on z = 1 or w = 1. Correct, as a value of the meromorphic continuation, with poles at zw = 2 and zw = 3 inside |z|, |w| < 2.
- **Perron/Riesz kernel.** (1/2πi)∫ y^s ds/(s(s+1)) = 1 − 1/y for y > 1. Correct. The residue at s = 1 is ∏_p (1 − 1/p)D_p(1) = 1, which gives H/2. Correct.
- **Hankel term a.** Φ(s) = ζ(s)(sζ(s+1))^κ E(s)/(s+1) and (1/2πi)∫_Hankel s^{−κ−1}H^s ds = L^κ/Γ(1+κ), with Φ(0) = −E(0)/2. Correct.
- **Next coefficient b.** Φ′/Φ(0) = log 2π + κγ + E′/E(0) − 1, and the coefficient is Φ(0)Φ′/Φ(0)/Γ(κ). Correct. The formula E′/E(0) = Σ_p log p[κ/(p−1) − Σ_k (f_p(∞) − f_p(k))/f_p(∞)] was re-derived from D_p(1 − p^{−s}) = f_p(∞) − (1 − p^{−s})Σ_k (f_p(∞) − f_p(k))p^{−ks}. Correct. The terms are O(log p/p²), but again only for |zw| < p, so the p = 2 term diverges when |zw| ≥ 2.
- **E′(0) = 0 at z = w = 0.** Re-derived the factor [(p² − 2p) + p·p^{−s}](1 − p^{−1−s})/(p−1)², including p = 2, where it is 2^{1−s} − 2^{−2s}. The log-derivative at 0 is −log p/(p−1) + log p/(p−1) = 0 and the value is 1. Correct. So b = ½(1 − γ − log 2π) = −0.707546 at the origin. This matches eq. (1.8) of Goldston–Suriajaya, arXiv:2007.14616 (opened).
- **κ = 0 lines.** Exact: M(H) = H/2 − ½ + θ(1−θ)/(2H) with θ = {H}. Correct.

**Independent numerical test of S2** (𝔖 computed exactly as constant × multiplicative function; constant from primes ≤ 2·10⁷ plus tail; H ≤ 10⁶). The table gives the remainder (M − H/2 − aL^κ − bL^{κ−1})·L^{2−κ}, L = log H:

| (z,w) | κ | zw | H=10³ | 10⁴ | 10⁵ | 10⁶ | verdict |
|---|---|---|---|---|---|---|---|
| (0,0) | 1 | 0 | 0.018 | 0.008 | 0.0002 | −0.0009 | confirms a, b |
| (0.5,0.5) | 0.25 | 0.25 | 0.093 | 0.099 | 0.104 | 0.106 | confirms |
| (0.5,0) | 0.5 | 0 | 0.063 | 0.070 | 0.079 | 0.084 | confirms |
| (−0.5,−0.5) | 2.25 | 0.25 | −0.600 | −0.588 | −0.602 | −0.601 | confirms; reproduces the author's κ = 2.25 numbers digit for digit |
| (0.5i, −0.5i) | 1.25 | 0.25 | 0.013 | 0.003 | −0.012 | −0.016 | confirms (complex z, w; not tested by the author) |
| (0.5,1.8) | −0.4 | 0.9 | 0.012 | −0.28 | −0.23 | −0.16 | weak (term ~10⁻³), as the author says |
| (1.3,1.3) | 0.09 | 1.69 | 3.2 | 3.6 | 3.4 | 3.0 | roughly consistent; large constant from the 2-adic pole at s ≈ −0.24 |
| **(1.5,1.5)** | 0.25 | **2.25** | | | | | **fails**: see below |
| **(1.8,1.8)** | 0.64 | **3.24** | | | | | **fails**: see below |

At (1.5,1.5), M − H/2 = −3.87, −6.23, −9.88, −15.39 for H = 10³…10⁶. The formula predicts a = +0.69 (the wrong sign) times L^{0.25}, and the E′/E series diverges (~10²¹). The growth per decade is about 1.6, consistent with H^{log₂2.25 − 1} = H^{0.170} times oscillation/log factors.

At (1.8,1.8), M − H/2 = −76, −371, −1855, −9313, i.e. a factor 5.0 per decade. That is H^{0.70}, against the predicted H^{log₂3.24 − 1} = H^{0.696}.

## 3. Citations: hypotheses against use

- **Selberg–Delange (Tenenbaum II.5.2; for Ω, the |z| ≤ R < 2 version).** The hypotheses are an Euler product equal to ζ(s)^z G(z;s), with G holomorphic and bounded in σ > 1 − c₀ uniformly for |z| ≤ R. The conclusion has an *additive* error, uniform on |z| ≤ R.
  - Used correctly in the P1 proof.
  - Misstated, multiplicatively, in the §2.2 display (F2).
  - I did not open Tenenbaum or Cellarosi; this is from memory and from re-derivation.
- **Selberg's parity example.** The level x^{1−ε} is correct, by the PNT with error term for λ (re-derived above). Heath-Brown and Ford were not opened.
- **Bombieri's asymptotic sieve.** I opened Tao, *254A Notes 4: some sieve theory* (terrytao.wordpress.com, 21 Jan 2015), Remark 51. It is informal: under EH, for the binary problem n, n+2, a single parameter 0 ≤ δ ≤ 2 governs the twin count, and "essentially all other asymptotics regarding the prime factorisation of n and n+2" are then determined.
  - The extract cites "Tao's 2016 notes". I found the remark in the 2015 notes; there may be a 2016 source I did not find.
  - The hypotheses (EH level x^{1−ε} for all ε, test functions of a bounded number of normalized prime factors, as in Bombieri's Λ_k formulation) do not cover z^{Ω(n)} with |z| ≠ 1. That weight puts mass on n with Ω(n) ~ |z| log log x → ∞ prime factors. The uniformity in k this would need is not in the source. → G2.
  - The translation itself, done explicitly: Σ a_n z^{Ω} = (2−δ)·even + δ·odd = gen(z) + (1−δ)gen(−z). So the unknown is c = 1 − δ ∈ [−1, 1].
- **Bombieri–Vinogradov for λ.** True: it holds for bounded multiplicative functions satisfying Siegel–Walfisz, λ included. For pair data (d | n, e | n+h) the relevant modulus is about lcm(d,e), so a level stated "x^{1/2−ε}" refers to that modulus. The author marks it "to be read"; acceptable.
- **Goldston 1990 / Friedlander–Goldston 1995 / Montgomery–Soundararajan.** Verified via Goldston–Suriajaya, arXiv:2007.14616 (opened), eq. (1.8): Σ_{k≤x}(x−k)𝔖(k) = ½x² − ½x log x + ½(1 − γ − log 2π)x + O(x^{1/2+ε}).
  - The same paper (Thm 1) proves the error is Ω±(x^{1/4}). Normalized, the remainder of M(H) is H^{−3/4} at best, so the origin numerics are not error-limited by it.
  - Note (their 1.7): the *unweighted* mean has error only O((log x)^{2/3}). The Cesàro weight matters.
- **Pilatte arXiv:2310.19357, Mangerel, Conrey–Keating, Gorodetsky–Rodgers.** Not opened; I cannot confirm.

## 4. Restrictions on variables

- **|z| < 2 (single variable).** Correct for Selberg–Delange. But the §2.2 Euler-product remainder is holomorphic only on σ > max(1/2, log₂|z|), not on σ > 1/2 (X1). This is harmless for Selberg–Delange, which works near σ = 1.
- **|z|, |w| < 2 (pairs).**
  - 𝔖 converges.
  - 𝔖(z,w;h) is **unbounded in h** when |zw| > 2 (geometric growth along h = 2^k). Any h-averaged statement inherits this.
  - **The S2 formula requires |zw| < 2** (F1).
  - At |zw| = 2 the 2-adic poles lie on Re s = 0. When zw = 2 exactly, E(0) = ∞.
  - At zw = 3, E(0) has a further pole from p = 3.
- **Zeros of 1/Γ.**
  - κ = −1, −2, …: a = b = 0 and the integrand is regular at 0, so the formula holds trivially.
  - κ = 0: correct.
  - At P1(c) and z = −1: handled correctly.
  - The joint law at z or w ∈ {0, −1} and on 𝔖 = 0: the multiplicative form fails (F2).
- **κ ≤ 0, non-integer κ, complex κ.** ζ(s+1)^κ then has branch points or poles at ρ − 1. These approach Re s = 0 only as |Im| → ∞, inside the zero-free region. Their contribution is O(exp(−c√log H)), negligible against any power of log. I checked one complex point numerically: it agrees.
- **The p = 2 factor.**
  - For odd h it can vanish (z + w = zw). That is harmless for D(s) if handled as an absolute factor rather than by dividing by f₂(0).
  - Its poles are the substance of F1.
- **Euler products where evaluated.**
  - E(0): converges absolutely for |zw| < 2. The value given for 2 < |zw| < 4 is the continuation, not the product.
  - E′/E(0) series: diverges at p = 2 once |zw| ≥ 2.

## 5. Constants and parameters

- **Admissible sets are non-empty:** |zw| < 2 within |z|, |w| < 2 is non-empty.
- **The T5 grid {0.25, 0.5, 1, 1.5}²** contains (1.5,1.5), with zw = 2.25 > 2. Any h-averaged use of those points falls under F1.
- **T7's seven points are not listed in the extract.** κ = 0.25 could be (0.5,0.5), which is fine, or (1.5,1.5), where the formula fails. My κ = 2.25 numbers match the author's exactly at (−0.5,−0.5). So I infer their κ = 0.25 point is (0.5,0.5); I cannot confirm this.
- **Asymptotics read off closed forms, evaluated:** E(0) at (0.5,0.5) = 1.1290, at (0.5,0) = 1.0970, at (−0.5,−0.5) = 0.6188. All consistent with the data.

## 6. The numbers

- **T3, reproduced exactly at x = 2·10⁶.** The ratio is 0.1112 against a prediction of 0.1054 at 60°, and 8.996 against 9.492 at 120°.
  - Since gen_x has real coefficients, R(π − θ) = 1/R(θ) exactly. The 120° figure is the 60° figure inverted, and the "sign pattern for |θ| > 90°" follows from that for |θ| < 90°. Half the stated support is an identity.
  - The 5.5% discrepancy is quoted with no error scale. The natural scale is 1/log x = 0.069.
  - Away from 90° the leading-term fit degrades: relative deviation is +29% at 30°, +15% at 45°, −13% at 135° and −22% at 150°. These angles are not reported, though "every sampled angle" is.
- **Origin check.** My value of M − H/2 + ½ log H at H = 10⁵ is −0.70753. The author's is −0.7078; the published constant is −0.70755. The author's figure is about 10× further off than mine. This is plausibly truncation of the constant (an error δC in 𝔖 shifts M by (H/2)δC). It should be quoted with that budget.
- **T7 b-test.** Consistent with my independent computation at the points I share with it (κ = 2.25 digit for digit, plus κ = 0.25 and 0.5). The tests are evidence only for the region |zw| < 2. None of them can see F1, because no tested point has |zw| ≥ 2 (as far as I can infer).
- **T5.** Correctly labelled "no verdict"; nothing to add.

## 7. What is not said: attacks on "standard" and "it follows"

- **"Standard, since 𝔖 is an explicit multiplicative function" (S2 status).** This is the main finding (F1/G3).
  - The proof as sketched works for |zw| < 2 and gives the full expansion M(H) = H/2 + Σ_j c_j(log H)^{κ−j}, with error O((log H)^{κ−J}). The O((log H)^{κ−1}) claim is then correct, and so are a and b.
  - No other singularity contributes at comparable order:
    - zeros of ζ(s+1): O(exp(−c√log H));
    - the s = −1 kernel pole: O(1/H);
    - the poles of E(s) for p ≥ 3: at Re s = log_p|zw| − 1 < −0.37.
  - The one exception is the **2-adic poles at s = log₂(zw/2) + 2πim/log 2**. These are:
    - for |zw| < 2: H^{log₂|zw|−1}, smaller than any power of log, but with constants and an effective H-range that degenerate as |zw| → 2;
    - for |zw| = 2: bounded oscillation on Re s = 0, comparable to (log H)^κ when Re κ ≤ 0;
    - for 2 < |zw| < 4: dominant, M(H) − H/2 ≍ H^{log₂|zw|−1} (oscillating with period log 2 in log H), plus 3-adic terms H^{log₃|zw|−1} when |zw| > 3.

  Repair: state the theorem for |zw| < 2. For 2 ≤ |zw| < 4, add the explicit 2-adic (and 3-adic) residue series; the (log H)^κ term then has the continued E(0) as its coefficient.
- **"Every closed contour around 0 passes through Re z ≤ 0, so out of reach whatever the representation" (§2.3).** The impossibility already follows from (d) alone (equal Type-I data, z¹ coefficients π(x) against 0). The geometry adds a description of this pair, not a theorem about Type-I information.
  - Under the extract's criterion (o(x/d) uniformly to d ≤ x^{1−ε}), take b′_n = 1 + Re(η^{Ω(n)}) with |η| = 1 and Re η < 0, say η = e^{0.9πi}. Then b′_n ∈ [0, 2], Σ_{d|n} η^{Ω(n)} = η^{Ω(d)} Σ_{m≤x/d} η^{Ω(m)} ≪ (x/d)(log x)^{Re η − 1}, and Σ_{d≤x^{1−ε}}|r_d| ≪ x(log x)^{−0.95}.
  - Its z-plane ambiguity has relative size (log x)^{Re(η̄z) − Re z}. At z = e^{i85°} (Re z > 0) the exponent is +0.14.
  - So the "parity half-plane" is not intrinsic to Type-I data unless Type-I data is defined with Σ|r_d| ≪ X(log X)^{−A} for every A. The extract never fixes that definition.
- **"What remains is to check the translation" (Bombieri).** This is presented as near-routine; it is not (G2).
- **"Proved on paper … a debt".** I re-proved P1 (a)–(d); they are correct as stated (with the additive Selberg–Delange form).

## Is anything like S2 known? (cited only what I opened)

- **David, Devin, Nam, Schlitt, arXiv:2105.05048, Theorem 1.2:** Σ_{h≥1} 𝔖({0,h})e^{−h/H} = H − (2/(Kπ))√(log H) + Σ_{j≤J} c(j)(log H)^{1/2−j} + O((log H)^{−1/2−J}) for the singular series of pairs of sums of two squares. The keywords include the Selberg–Delange method. They cite Smilansky (arXiv:1208.2419; abstract opened) and Freiberg–Kurlberg–Rosenzweig for related averages.
  - This is exactly the S2 mechanism in h, with a non-integer exponent κ = 1/2, applied to a d_{1/2}-like function. So the A4 novelty line ("no source … with a (log H)^κ secondary term for non-integer κ") is refuted (X4).
  - What I did not find in what I opened: the specific family 𝔖(z,w;h) for z^{Ω(n)}w^{Ω(n+h)}, and the constant E(0). Their novelty is plausible but untested.
- **Goldston–Suriajaya, arXiv:2007.14616:** the classical κ = 1 case and its error term (above).

## Minor / expository list (X5)

- §2.3: "zeros of 1/Γ at z = 0, −1" on the unit circle — z = 0 is not on it.
- §2.3: "cannot determine gen_x(z) to leading order at any point with Re z ≤ 0" — P1 covers only |z| < 2.
- §2.4: "Under the joint law the ambiguity has relative size (log x)^{−2 Re z}" — this omits the factor 𝔖(−z,w;h)/𝔖(z,w;h), which vanishes or blows up for odd h on z + w = zw or −z + w = −zw.
- "Tao's 2016 notes": the source I found is 2015 (Remark 51).

## What I checked / could not check

- **Checked:** every identity listed in task item 2, by hand and symbolically.
  - The local factor, by exact brute force.
  - S2 a, b and E′(0) = 0, numerically at 9 points, including one complex point and two points with |zw| > 2.
  - T3, reproduced at x = 2·10⁶ at 7 angles.
  - The citations listed as opened above.
- **Could not check:**
  - the Lean files, and the code behind T4, T5 and T7;
  - which seven points T7 used;
  - Tenenbaum's exact theorem statement; Heath-Brown, Ford, Pilatte, Mangerel, Conrey–Keating, Gorodetsky–Rodgers;
  - whether a 2016 Tao source states Bombieri differently;
  - a rigorous proof of S2 for |zw| < 2. My numerics and the sketch agree, but the contour argument was not written out.
