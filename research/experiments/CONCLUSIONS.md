# Conclusions from the claim suite

*The only file here written by hand. Every number is traceable to `REPORT.md` / `REPORT-full.md`.*

## 7 Dec 2026 — first suite, T0–T6

Nothing was refuted. T0–T4 are exact checks of finitely many cases or constants with derived budgets;
T5 and T6 are DATA. None of it is evidence for the twin prime conjecture, for Chowla, or for the joint law.

- **T0** (harness): the Ω sieve agrees with trial division, and Ω(n) = 1 exactly on the primes, for
  n ≤ 2·10⁵.
- **T1** (joint spectrum): at N = 2·10⁶ the (1,1) cell is 14871 and equals the twin count by Miller–Rabin.
  The rest of the table is DATA. (`jointCount_one_one` proves the identity; the claim checks the code.)
- **T2** (losslessness): the whole table is recovered exactly from K² phase samples of G_N evaluated
  directly from n (N = 3·10⁴, K = 15). Fourier inversion on a polynomial cannot fail; the claim is there to
  make the point of F1 with a number: the phase family is the table.
- **T3** (the parity half-plane, one variable): |gen(−i)| = |gen(i)| exactly (P1(a), also a Lean
  theorem); the ratio |gen(−z)|/|gen(z)| is below 1 at every sampled |θ| < 80° and above 1 at every
  sampled |θ| > 100°; at N = 2·10⁶ it is 0.111 at 60° and 9.00 at 120°, against 0.105 and 9.49 from the
  Selberg–Delange leading term. The agreement to a few per cent is DATA (relative corrections are
  O(1/log N) ≈ 7%).
- **T4** (spectral singular series): closed-form local factors agree with enumeration within budget (worst
  case 0.32 of the budget); 𝔖(0, 0; h) matches the classical Hardy–Littlewood closed form for
  h = 2, 4, 6, 30 at identical truncation, and vanishes for odd h; 𝔖(z, 1; h) = 𝔖(1, w; h) = 1. The value
  of 𝔖(0, 0; 2) moves in the seventh digit between P = 10⁵ and 10⁶, consistent with the tail bound
  1/(P − 2) in log: quote it only with that bound.
- **T5** (joint law, DATA): data/conjecture ratios in [0.92, 1.09] at N = 2·10⁶ over z, w ∈ {0.25, 0.5, 1,
  1.5}, narrowing from [0.90, 1.11] at N = 2·10⁵. The deviation is largest at the smallest z, w, which are
  closest to the twin-prime corner. Consistent with 1/log N corrections; says nothing about the origin.
- **T6** (phase torus, DATA): the conjectured modulus tracks the data roughly where the main term is
  non-zero; on the lines θ = 180° or φ = 180° the law's main term is 0 and the data are small (|C|/N about
  10⁻³ at N = 2·10⁶), as Chowla-type cancellation would make them. The log-averaged values are dominated by
  small n and are not informative at this scale.

## 7 Dec 2026 (second block) — T7, T8

- **T7** (h-average of 𝔖(z, w; h), DATA): the mean value over h ≤ 10⁶ is 1 to five digits at every
  tested (z, w). A free 3-term fit of M(H) − H/2 gives a leading coefficient 0.977–0.986 times the
  predicted −E(0)/(2Γ(1+κ)) for κ ∈ [0.25, 2.25]; −0.491 against −0.5 at the origin. At κ = −0.4 the fit
  is ill-conditioned (ratio 1.30). The small systematic shortfall is what a truncated expansion leaves; it
  has no error budget, so no verdict. A statement about singular series, not about primes.
- **T8** (circle-method loss, DATA): Cauchy–Schwarz never violated (it cannot be; code check). The
  measured exponent of the loss follows (|z−1|² + |w−1|²)/2 within the coarseness of log log x = 2.67,
  e.g. 2.21 against 2.25 at (−0.5, −0.5).

**Correction, same day (F5).** The T7 numbers above (0.977–0.986; κ = −0.4 ratio 1.30) came from a
truncated constant without tail completion. After the fix: 0.985–1.001 for all seven points, including
κ = −0.4 (0.983); −0.4982 against −0.5 at the origin. The paragraph above is kept as the record of what
was first reported.

**Second correction, same day (F6).** "0.985–1.001" above is a fitted coefficient without discriminating
power. T7 now reports, per point, whether the data resolve the exponent at all. Resolved on both sides
(residual ≥ ×2.7 at κ ± 0.1): κ = 0.25 (×7.4 / ×4.9) and κ = 0.5 (×5.3 / ×2.8), coefficient within 0.1%,
window spread 0.3–0.6%. Not resolved: κ ≈ 1 upward (×0.93–0.99, including the classical origin),
κ = 2.25 (×1.1 / ×0.96, spread 5%), κ = −0.4 (×0.93 / ×1.12, spread 9%). So §2.7 has one sharp numerical
test (small positive κ) and is otherwise only consistent with the data.

## 7 Dec 2026 (third block) — T7 with two coefficients imposed; T9

- **T7** now imposes a and the derived b and fits nothing. (i) b at the origin equals the published
  ½(1 − γ − log 2π) to 10⁻⁹: SUPPORTED (checks the derivation). (ii) DATA: (M − H/2 − aL^κ − bL^{κ−1})L^{2−κ}
  levels off over H = 10³…10⁶ at all seven points (κ = 2.25: −0.600 … −0.601), while with 1.2b the spread is
  5–30 times larger. κ = −0.4 is at the truncation floor (remainder ~10⁻⁴). This supersedes the fits above.
- **T9** (gap-2 obstruction): [z²]G(z, −z) = −(twin count) exactly; the imaginary-plane symmetry holds; the
  sign of log|G(−z,−w)/G(z,w)| matches −(Re z + Re w) at every grid point off the hyperplane, ratios from
  4.7·10⁻⁴ to 2.1·10³; on the hyperplane 0.93–1.08. A finite-x picture of a conditional statement.

## 7 Dec 2026 (fourth block) — T10, T11

- **T10** (slice): [w¹]Σ_p w^{Ω(p+2)} = twin count exactly (14871 at 2·10⁶); |f(−w)/f(w)| is 1 at Re w = 0
  exactly, 0.0039 at w = 1, 255 at w = −1, sign pattern right at every sampled angle.
- **T11** (exchange rate, DATA): signal/mass on |z| = r of the line w = −z scales between N = 2·10⁵ and
  2·10⁶ by 0.964/0.907/0.826/0.761/0.712 at r = 0.1/0.25/0.5/0.75/1, predicted 0.966/0.917/0.841/0.772/0.708.
  Constants are not tested; the exponent 2r of the exchange rate is.

## 7 Dec 2026 (fifth block) — T12

- **T12** (shifted-prime slice): S/P = 1.08, 1.06, 1.03 − 0.14i, 1.06 − 0.21i at 0/45/90/135° (x = 2·10⁶;
  1.10…1.23 at 2·10⁵): the slice law derived from the joint law fits with the usual O(1/log x) excess.
  Twin count by arcs: +1.42 / −0.38 / −0.03 (right / band / left). Bombieri-family algebra exact. DATA except (c).

## 7 Dec 2026 (thirteenth block) — T13

- **T13** (complete h-average, DATA): with weights (1 − h/H)², the formula with p-adic pole terms (p = 2, 3 < |zw|)
  and the (log H)^κ, (log H)^{κ−1} terms leaves remainders 0.08 (of −6844) at (1.8, 1.8), −0.043 (of −14.0) at
  (1.5, 1.5), −0.009 (of −10.6) at (1.2, 1.9), 0.0007 (of −1.2) at (0.5, 0.5), H = 10⁶; pole series truncated at
  |m| ≤ 5 and 15 (difference ≤ 0.07). Nothing fitted.

## 8 Dec 2026 — T13 made accurate

- **T13** now uses optimally truncated log expansions (coefficients from Cauchy integrals; c₀, c₁ agree with the closed
  forms to 6 digits) and pole sums to |m| ≤ 30. Remainder/signal at H = 10⁶: (0.5, 0.5) 3·10⁻⁴ (J = 3);
  (1.8, 1.8) 10⁻⁵; (1.5, 1.5) 3·10⁻³ and (1.2, 1.9) 8·10⁻⁴, limited by a pole of E within ≈ 0.2 of s = 0, where the
  asymptotic expansion diverges early; (√2, −√2) (κ = −1, every c_j = 0): the pole terms on Re s = 0 reproduce the
  oscillation (values 0.10, −0.04, −0.03 at r = 2; 0.095, 0.099, −0.273 at r = 1 for H = 10⁴, 10⁵, 10⁶) to ≈ 10⁻³.
- **The readers' discrepancy is resolved:** ±0.10 at r = 2 (second reader) and up to ±0.28 at r = 1 (third reader) are
  both what the formula predicts at their sampled H; there is no conflict.

## 8 Dec 2026 — T14 (J1′ candidates)

- **T14** REFUTED (as intended: the claim is the J1′ structure): λ and λ(k² − 1) correlate with real characters of
  modulus ≤ 200 on 1000-blocks up to 2·10⁶ no more than random signs (median block-maximum 0.076, 0.076, 0.075; none > 0.5).
  The largest λ value, 0.274 on [1000, 2000) with (·/163), is Heegner's 163: (p/163) = −1 for all p < 41, so λ agrees with
  that character on 37-smooth numbers; it fades with n (0.27, 0.22, 0.21 on successive blocks).

