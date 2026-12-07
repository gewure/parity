# Adversarial referee report: §2.7 "complete formula" for Σ_{h≤H}(1 − h/H)^r 𝔖(z, w; h)

Input: `reviews/inputs/2026-12-07-review-extract-S2-complete.md` (state of commit 269466e). I read only that file, plus
the published sources listed under item 6. Scripts are in `/tmp/claude-1000/s/969581083879/scratchpad/referee/`
(standard-library Python). I derived everything on paper before running any script.

## Verdict in one paragraph

The local algebra, the Dirichlet-series factorisation, the Hankel constants a and b_r, and the residue formula for the
p-adic poles are all correct. I re-derived each one and checked it numerically to 6 or more digits. The **statement**
is wrong on part of its claimed domain. On the circles |zw| = 2 and |zw| = 3 with zw ≠ 2, 3, the poles s_m lie on
Re s = 0. The formula neither includes them (its sum is over p < |zw|) nor legitimately drops them (they do not have
Re s_m < 0). They contribute oscillating terms of size O(1), far larger than the claimed O((log H)^{κ−2}). An explicit
counterexample at (z, w) = (√2, −√2) is confirmed numerically (Finding 1).

Separately, the T13 numbers do not test most of what the "complete formula" adds:
- The quoted ratio "remainder/signal ≤ 3·10⁻³" is dominated by the m = 0 2-adic pole.
- The m ≠ 0 pole terms are below or at the remainder level at every T13 point.
- At (1.8, 1.8) the 1/log H expansion is already divergent from its third term at H ≤ 10⁶.

## Findings, ranked

### FATAL (the statement is false as written on part of its stated domain)

**F1. The circles |zw| = p (p = 2, 3) with zw ≠ p are not covered, and the formula fails there by O(1).**
- *Location:* "The complete formula on |z|, |w| < 2". This covers the display (sum Σ_{p<|zw|}), the sentence "Poles
  with Re s_m < 0 (|zw| < p) … are dropped; zw ∈ {2, 3} (double poles) is excluded", and the claimed domain
  "|z|, |w| < 2".
- *Claim:* For all |z|, |w| < 2 with zw ∉ {2, 3}, the sum equals H/(r+1) + Σ_{p<|zw|} (pole terms) + a L^κ + b_r L^{κ−1} + O(L^{κ−2}), where L = log H.
- *Why it is wrong:*
  - If |zw| = p but zw ≠ p, then Re s_m = log_p|zw| − 1 = 0 and Im s_m = (arg(zw) + 2πm)/log p ≠ 0 for every m.
  - These are simple poles of D(s), because F_p has the term α₁/(1 − (zw/p)p^{−s}).
  - They lie on the line the Selberg–Delange contour must cross, and they are distinct from the branch point s = 0.
  - Each one contributes (α₁/log p) D^{(p)}(s_m) K_r(s_m) H^{s_m}, which has modulus independent of H.
  - The formula omits them: p < |zw| is false, and Re s_m < 0 is false.
  - Such points lie inside the domain, for example z = √2, w = −√2, or z = w = i√2.
- *Explicit counterexample:* (z, w) = (√2, −√2) gives zw = −2, κ = (1 − √2)(1 + √2) = −1 and α₁(2) = 3/2 ≠ 0.
  - Because κ = −1, both 1/Γ(κ) and 1/Γ(κ+1) vanish, so a = b_r = 0. The stated formula therefore predicts
    M_2(H) − H/3 = O((log H)^{−3}), about 4·10⁻⁴ at H = 10⁶.
  - Direct summation (`t_circle.py`, H = 10³…10⁶) gives instead a non-decaying oscillation:
    - r = 2: amplitude about 0.10.
    - r = 1: amplitude about 0.34.
    - Because 2^{s_m} = −1, the oscillation changes sign under H → 2H. Examples: M_2 − H/3 = +0.0286, −0.0279, +0.0271 at
      H = 1.25·10⁵, 2.5·10⁵, 5·10⁵; and −0.0745 / +0.0736 at 2.73·10⁵ / 5.45·10⁵.
  - The residue sum on Re s = 0, Σ_m (α₁/log 2) D^{(2)}(s_m) K_r(s_m) H^{s_m} with s_m = iπ(2m+1)/log 2, |m| ≤ 40,
    reproduces the data. For r = 2 the agreement is to about 10⁻³ at every H tested, for example −0.02685 observed
    against −0.02771 predicted at H = 10⁶. For r = 1 it is to about 5·10⁻³.
- *Repair:*
  - Sum over p ≤ |zw| with zw ≠ p, and include every m.
  - Exclude zw = p as now, or treat it separately. At zw = p the factor F_p(s) = A/(1 − p^{−s}) + B p^{−s}/(1 − p^{−s})²
    has double poles at all s = 2πim/log p. That gives terms of size log H·H^{it} for m ≠ 0 and an extra log at s = 0.
  - State the result for fixed (z, w), not uniformly (see G1).
- *Confidence:* high. I derived this on paper, and the numerical check agrees with the residue formula to about 10⁻³.

### GAPS (statement true, or probably true, but unsupported or non-uniform as stated)

**G1. Non-uniformity near |zw| = p (from either side), with no statement of it.**
- *Location:* "Poles with Re s_m < 0 … contribute H^{Re s_m} → 0 and are dropped". Also "E(s) … converges absolutely
  near s = 0" and the error term O((log H)^{κ−2}).
- *Why:* For fixed (z, w) the asymptotic statement is fine, because any H^{−δ} is o(L^{−A}). However:
  - The implied constant blows up as |zw| → p. The dropped (or included) poles approach Re s = 0.
  - The radius of the Taylor expansion of G_r(s) = ζ(s)(sζ(s+1))^κ E(s)·sK_r(s) at 0 shrinks to |log_p|zw| − 1|.
  - E(0), E′(0)/E(0) and α₁ have poles at zw = p.
- Concrete cases at H ≤ 10⁶:
  - At (1.3, 1.3) (listed as "the formula holds") the dropped 2-adic pole at s = −0.243 contributes 0.085 at
    H = 10³ and 0.016 at H = 10⁶. Both exceed L^{κ−2} = 0.025 and 0.0066 at those H (κ = 0.09).
  - At (1.8, 1.8) the included 3-adic pole sits at s = 0.070. It is 1/0.07 ≈ 14 log-units from 0, and that is exactly
    log 10⁶.
- *What to state:* the error bound holds for fixed (z, w) with |zw| ∉ {2, 3}. It is not uniform near those circles, and
  E(s) is meromorphic, not analytic, in any fixed neighbourhood of 0.
- *Confidence:* high.

**G2. The Hankel expansion is effectively divergent at the test points with poles, so the second coefficient is barely tested there.**
- *Location:* "Numerics (T13 …): … shrinking in H as the next term should."
- *Why:* I computed the Taylor coefficients g_j of G_2 at 0 by a Cauchy integral (`taylor.py`). g₀ and g₁ reproduce a
  and b_2 to 6 digits at all four T13 points. The Hankel terms g_j L^{κ−j}/Γ(κ+1−j) at H = 10⁶ for j = 0…5 are:

  | Point | Hankel terms j = 0…5 at H = 10⁶ |
  |---|---|
  | (1.8, 1.8) | −0.213, −0.300, **+0.127, −0.182, +0.445, −1.55** |
  | (1.5, 1.5) | +1.336, +0.202, −0.068, +0.051, −0.060, +0.096 |
  | (1.2, 1.9) | +0.301, +0.071, −0.020, +0.016, −0.016, +0.025 |
  | (0.5, 0.5) | −1.201, −0.0038, +0.0011, −0.0001, … |

- Consequences:
  - At (1.8, 1.8) the series diverges from j = 3 on. The optimal-truncation error (about 0.13–0.18) is larger than the
    observed remainder (0.066) and about half the size of the b term.
  - There, |b L^{κ−1}| > |a L^κ| throughout H ≤ 10⁶: the "leading" term is not leading. E(0) = 0.071 is small, while
    E′(0)/E(0) = 29.7 is driven by the 3-adic pole at s = 0.07.
  - Replacing b by 1.2b changes the prediction by 0.06, which equals the remainder. So T13 cannot distinguish b from 1.2b
    at (1.8, 1.8).
  - The remainder ratio rem/L^{κ−2} does not level off:
    - (1.8, 1.8): 1.6 → 2.4.
    - (1.5, 1.5): −3.2 → −4.2.
    - (1.2, 1.9): −0.65 → −1.04.
  - "Shrinking as the next term should" is true only in the weak sense that both shrink.
- *Confidence:* high.

**G3. The T13 test does not test the m ≠ 0 pole terms, which are the novel part of the "complete formula".**
- *Location:* T13 paragraph.
- *Why:* I split the pole sum (r = 2) into m = 0 and m ≠ 0, with |m| ≤ 20 (`extra.py`):

  | Point, prime | m ≠ 0 total, H = 10³ | m ≠ 0 total, H = 10⁶ | T13 remainder (r = 2) |
  |---|---|---|---|
  | (1.8, 1.8), p = 2 | −0.038 | −0.070 | 0.116 → 0.066 |
  | (1.8, 1.8), p = 3 | about 10⁻³ | about 10⁻³ | — |
  | (1.5, 1.5) | ≤ 0.003 | ≤ 0.003 | −0.042 |
  | (1.2, 1.9) | ≤ 0.003 | ≤ 0.003 | −0.009 |

- Deleting every m ≠ 0 term at (1.8, 1.8) moves the remainder from +0.066 to −0.004, which is no worse. T13 is therefore
  evidence for the m = 0 terms (the 2-adic one to about 10⁻⁵ relative, the 3-adic one, 1.28, to about 5%) and for a, b
  only loosely (see G2). It is not evidence for the m ≠ 0 sum.
- The m ≠ 0 terms are in fact correct: the counterexample in F1 consists only of such terms and matches to 10⁻³. That is
  a test T13 should include, at a point with zw ≈ −2.25 or with Im(zw) ≠ 0, where every pole has Im s ≠ 0 and κ is
  chosen so that the log terms vanish or are small.
- *Confidence:* high.

**G4. The quoted numbers do not match a recomputation in two places.**
- (a) "remainder 0.01–0.08 against −6844" at (1.8, 1.8), r = 2. My signal agrees: −6843.65 at H = 10⁶. My remainder
  runs from 0.116 (H = 10³) to 0.066 (H = 10⁶) and is stable to ±0.003 under |m| ≤ 30 vs ≤ 60 and P = 10⁵ vs 2·10⁶. I
  never see 0.01. This may be a different H-grid or truncation; the authors should give the table.
- (b) "remainder/signal ≤ 3·10⁻³" holds only at the top of the range. At H = 10³ my ratios are:
  - 3.2·10⁻² at (1.5, 1.5);
  - 7.4·10⁻³ at (1.2, 1.9);
  - 3.4·10⁻³ at (0.5, 0.5).

  The bound is reached only at H = 10⁶ (3.0·10⁻³ at (1.5, 1.5)).
- *Confidence:* medium for (a), since I cannot see their grid; high for (b).

**G5. The "signal" in the quoted ratio is the wrong normaliser.**
- At (1.8, 1.8) the signal −6844 is 99.99% the m = 0 2-adic residue, which is a single explicit number. The log terms
  together are −0.51, or 7·10⁻⁵ of the signal.
- A ratio of 10⁻⁵ against −6844 says nothing about a, b, the 3-adic term, or m ≠ 0.
- The right normaliser for each tested component is that component's own size: compare the remainder with |a L^κ|,
  |b L^{κ−1}|, and each pole term separately.
- *Confidence:* high.

**G6. The "Status" paragraph understates what is unproved in the complete formula.**
- Beyond "the continuation of E(s) to the left of 0", the contour argument needs the following, none of which is
  mentioned:
  - horizontal-segment bounds across a vertical line of infinitely many poles (Re s_m ∈ (0, 1));
  - absolute convergence of the residue series, which needs |ζ(s_m)| ≪ |m|^{(1−Re s_m)/2+ε} against
    |K_r(s_m)| ≍ |m|^{−r−1} (fine for r = 1, 2, but it must be said);
  - the branch of ζ(s_m + 1)^κ for non-integer κ. It must be the branch of exp(κ Σ Λ(n) n^{−1−s}/log n). The principal
    power is wrong, because ζ(σ + it) with 1 < σ < 1.7 can have |arg| > π. I used the continuous branch.
- *Confidence:* medium (the requirements are standard, but they are missing from the text).

### EXPOSITORY

- **E1.** "K_r′(0)/K_r(0) = −1, −3/2" is meaningless as written, because K_r has a pole at 0. What is meant is
  (sK_r)′(0)/(sK_r)(0). That value is correct: −1 for r = 1 and −1 − ½ = −3/2 for r = 2. Both b_1 and b_2 are verified
  by the Taylor check.
- **E2.** "f_p(∞) := lim_k f_p(k)" ("Local facts") and the series Σ_{k≥0}(f_p(∞) − f_p(k)) in the E′(0)/E(0) formula
  exist only for |zw| < p. For p = 2 they fail on |zw| ≥ 2. The correct closed form is
  E′(0)/E(0) = Σ_p log p [κ/(p−1) + α₁/(α₀(1 − zw/p))], with f_p(∞) replaced by α₀.
- **E3.** For complex κ the error term should read O((log H)^{Re κ − 2}). Also, for κ ∈ {1, 0, −1, −2, …} the coefficient
  1/Γ(κ−1) of the next term vanishes, and the true error is a power of H, coming from the next pole or the zero-free
  region.
- **E4.** A closed form for α₁ that the extract never states, and that I recommend adding:
  - α₁ = −κ(p² − zw)/((p − 1)²(p − zw));
  - α₀ = (1 − z/p)(1 − w/p)/((1 − 1/p)(1 − zw/p)).

  α₁ follows in two lines from "mean over h = 1": α₀ + α₁(1 − 1/p)/(1 − zw/p²) = 1. It makes visible that every pole
  term carries a factor κ, so they vanish on z = 1 or w = 1 as they must. It also shows that α₁ has the pole at zw = p.
- **E5.** "D^{(p)}(s)" is defined through E^{(p)}, which is never defined. It should be E with its p-factor removed,
  equivalently ∏_{q≠p} F_q(s). Likewise, "the p-part of D is F_p(s)" holds only after normalising D = ∏_p F_p(s). That
  normalisation is legitimate because ∏ f_p(0) converges absolutely, but the text should say so.
- **E6.** The text says "Σ_{p<|zw|} … (p ∈ {2, 3} since |zw| < 4)" and "dropped when Re s_m < 0". The poles of the
  p ≥ 5 factors with p < |zw|² (5, 7, 11, 13 at |zw| ≈ 3.2) also lie in −½ < Re s < 0. The text should say that the
  zero-free-region contour stays to the right of them, rather than "dropping" them. Numerically they are tiny: at
  (1.8, 1.8), p = 5 gives less than 10⁻⁴.

## What I checked, and how

1. **E_p(z, w; h) closed form.** Re-derived via the three cases a < k, a = k, a > k. The conditional law of v_p(u+v)
   is correct, including (p−2)/(p−1) = 0 at p = 2. Checked against enumeration mod p^K for p = 2, 3, 5,
   h ∈ {1, p, p², 3p³}, and complex z, w: agreement within the truncation (|z|/p)^K in every case (`local.py`).
2. **f_p(k) = α₀ + α₁(zw/p)^k.** Holds exactly for all k ≥ 0, including k = 0 (the empty sum equals
   (1 − (qzw)^0)/(1 − qzw) = 0) and for zw ≠ p. Numerically the error is below 4·10⁻¹⁵ on 40 random complex (z, w),
   p ≤ 5, k ≤ 5. The closed form of α₁ in E4 is derived and verified.
   - Also confirmed: f_p(0) = 1 − κ/p² + O(p⁻³), Σ_k P(v_p(h) = k) f_p(k) = 1, and f_p(1) = 1 + κ/p + O(p⁻²).
3. **The p-part F_p(s).** F_p(s) = α₀/(1 − p^{−s}) + α₁/(1 − (zw/p)p^{−s}) = Σ_k f_p(k)p^{−ks}: yes.
   - Poles: s = 2πim/log p from the α₀ term are cancelled by the (1 − p^{−s}) taken into ζ(s). The α₁ term has poles at
     p^s = zw/p, which is exactly the set s_m, independent of the branch of log(zw).
   - Residue in s: α₁/log p. The residue formula (α₁/log p) D^{(p)}(s_m) K_r(s_m) H^{s_m} is correct.
4. **D(s) = ζ(s)ζ(s+1)^κ E(s).**
   - Each factor of E is 1 + O(p^{−2}) for σ ≥ 0 and 1 + O(p^{−2−2σ}) for σ < 0. So E is meromorphic in σ > −½, with
     poles only at the s_m of the p < |zw|² factors.
   - The residue at s = 1 is ∏_p(mean over h) = 1, giving H/(r+1) since K_1(1) = ½ and K_2(1) = ⅓.
   - E(0) = ∏_p α₀(1 − 1/p)^κ matches the displayed formula and needs no continuation beyond the closed form. Its poles
     are exactly zw = 2, 3. No zero of α₀ is possible for |z|, |w| < 2.
   - (1 − p^{−1−s})^κ has no branch point in σ > −1.
5. **a, b_r and E′(0)/E(0).** Derived on paper. Then checked independently by Cauchy-integral Taylor coefficients of
   G_r at 0: g₀/Γ(κ+1) = a and g₁/Γ(κ) = b_r to 6 digits at (0.5, 0.5), (1.5, 1.5), (1.2, 1.9) and (1.8, 1.8), for
   r = 2, and for r = 1 at two points. The doc's E′(0)/E(0) formula, read with f_p(∞) → α₀ by analytic continuation,
   is right.
6. **Direct sums M_r(H).**
   - Computed as 𝔖(h) = C·∏ f_p(v_p(h))/f_p(0) by a smallest-prime-factor sieve to 10⁶.
   - C = ∏ f_p(0) over p ≤ 2·10⁶, with an analytic tail correction.
   - Validation at a point next to the origin: M_1 − H/2 + ½ log H = −0.70762 at H = 10⁵, against the published
     ½(1 − γ − log 2π) = −0.70755.
7. **Pole terms.**
   - ζ by Euler–Maclaurin; continuous log ζ(s+1) by a horizontal walk from Re s = 8.
   - E^{(p)}(s) as an Euler product over p ≤ 10⁵.
   - |m| ≤ 60, checked against |m| ≤ 30.
   - For r = 1 the residue series converges slowly (the remainder moves by 0.1–0.2 between |m| ≤ 30 and |m| ≤ 60 at
     (1.8, 1.8)). This agrees with the doc's "too slow for r = 1".
8. **The error term (item 4 of the brief).** For fixed (z, w) with |zw| ∉ {2, 3}, O(L^{κ−2}) is right. The true next term
   is g₂ L^{κ−2}/Γ(κ−1), which is nonzero in general. Examples: +0.127 at (1.8, 1.8), −0.068 at (1.5, 1.5), +0.0011 at
   (0.5, 0.5), all at H = 10⁶. At (0.5, 0.5) the j = 2 and j = 3 terms reproduce the observed remainders to about
   10⁻⁴ for H = 10³…10⁶. That is genuine evidence for a and b there, but it is a point with no pole terms. The
   pole terms are not part of the error: they are exact residues, and they dominate when Re s_m > 0.
9. **Novelty (item 6).** Only the sources I actually opened:
   - David–Devin–Nam–Schlitt, arXiv:2105.05048. I opened the PDF. Theorem 1.2 gives
     Σ_h S({0,h})e^{−h/H} = H − (2/(Kπ))√(log H) + Σ_j c(j)(log H)^{1/2−j} + O(…), proved "using the Selberg–Delange
     method" (Section 5). The doc's citation is accurate. It shows the κ = ½ phenomenon and the method are known, with a
     full asymptotic series in (log H)^{1/2−j}.
   - Gorodetsky–Rodgers, arXiv:1810.06002. I saw only search-result summaries of the abstract: sums of two squares in
     F_q[T], plus conjectures for d_z in short intervals over the integers. I did not open the body, so I cannot confirm
     the "(log X)^κ − (log H)^κ" cross-check.
   - I found no source for the two-variable 𝔖(z, w; h) or for its p-adic pole terms. That is absence of evidence from two
     searches, not a novelty check. Goldston 1990, Friedlander–Goldston 1995, Montgomery–Soundararajan 2004 and
     Conrey–Keating were not opened by me.

## What I could not check

- The T13 H-grid and truncation behind "0.01–0.08" (G4a).
- Anything in `lib/spectrum.py`. I was not permitted to read it.
- The behaviour exactly at zw ∈ {2, 3}. I predicted it on paper (double poles at all 2πim/log p, giving log H·H^{it}
  terms) but did not test it numerically.
- Complex κ with large imaginary part.
- H > 10⁶.
- A rigorous bound for the horizontal contour segments.
