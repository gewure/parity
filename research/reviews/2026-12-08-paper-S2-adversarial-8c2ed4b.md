# Adversarial referee report: paper-S2 `main.md` at commit 8c2ed4b

*Referee: Claude (claude-opus-5-5), sub-agent, 8 Dec 2026. Source read: only `research/paper-S2/main.md`. Earlier reviews,
ERRATA, experiments and the Lean file were **not** read, so references to them (B12, B13, G1, G2, G6, T7, T13,
`localRatio_eq`) are taken at face value. Scripts: `/tmp/claude-1000/s/969581083879/scratchpad/referee3/`
(`sym.py` symbolic checks, `num.py` + `run1.py` + `run2.py` brute force against the predicted expansion,
`taylor.py` Cauchy-integral Taylor coefficients of Φ_r). That directory is scratch and may be cleared. The numbers
below are reproduced in this report.*

## Summary

No fatal error found. For fixed (z, w) in the stated domain, the main claim (expansion with H/(r+1), P_r and the
log terms c_{r,j}) is consistent with every check I could run: brute force to H = 10⁶ at seven points, four of them
with pole terms, including one with poles on Re s = 0. The Hankel/Mellin skeleton is correct. The proof outline has
these problems:
- one wrong estimate (step 5′);
- one false remark (the RH paragraph in §5);
- one false sentence in the proof of Lemma 2 (zeros of e_p);
- several unproved points about the contour (poles on or near the Hankel cut; E not bounded on the contour when |zw| = p);
- an understatement of how far the non-uniformity reaches;
- "exactly as in Selberg–Delange", which is an overstatement: the textbook theorem does **not** apply, and the
  argument must be written by hand. Only the Hankel-contour lemma carries over verbatim.

There is also a numerical concern about T13. Its quoted remainder/signal ratio (3·10⁻³ at H = 10⁶) is about 100–300
times larger than what an accurate computation leaves (≈10⁻⁵ at r = 2). With such a remainder, the claim that
"m ≠ 0 terms are below the remainder" says more about T13's accuracy than about the m ≠ 0 terms.

## Findings, ranked

Classes: **F** = fatal, **G** = gap (the statement is probably true but the argument as written is wrong or
missing), **E** = expository. Confidence is in brackets.

### G-1 (high). Step 5′: the tail estimate is wrong as written, but the fix is easy.
"The part beyond height T is ≪ T^{−1/2−r+ε}(log T)^C H^{σ_max}·(residue bookkeeping)". If σ_max > 0, which it is
whenever the truncated vertical pieces include any line with Re s > 0 (the original line c > 1, or pieces to the
right of the poles), then with T = exp(√log H) this is H^{σ_max} exp(−(1/2+r)√log H), which **grows**. The second
bound, "≪ H^{−c/log T} T^C = exp(−c√log H + C√log H·…)", is small only if c > C. Nothing in the draft ensures this,
because c is the zero-free-region constant and C comes from growth.

Fix: no truncation is needed. On the whole contour Re s = −c/log(|t|+2), the integrand is ≪ |t|^{−1/2−r+ε}(log |t|)^{C|κ|}
uniformly in H, because |H^s| ≤ 1 there. So the integral converges absolutely. Then split at |t| = T:
- |t| ≤ T contributes ≪ H^{−c/log(T+2)};
- |t| > T contributes ≪ T^{−1/2−r+ε}.

With log T = √log H this gives exp(−c′√log H). The parts right of Re s = 0 are not truncated: they become the
complete residue series in P_r, which converges absolutely, and the horizontal segments vanish (step 4). The
phrase "residue bookkeeping" should be replaced by this argument.

### G-2 (high). §5 "Under RH": the claimed O(H^{−1/2+ε}) "after the full log expansion" is not meaningful.
Φ_r has finite radius of convergence ρ at s = 0. Singularities of Φ_r include:
- the pole of K_r at −1;
- poles of E at log_p|zw| − 1, as close as |s_{3,0}| = 0.07 at (1.8, 1.8);
- poles s_{p,m} on Re s = 0 when |zw| = p.

Hence Φ_r^{(j)}(0)/j! ≈ ρ^{−j}, and 1/Γ(κ+1−j) grows like (j−1)!. So Σ_j c_{r,j}(log H)^{κ−j} **diverges for every H**.
It is an asymptotic series. At (0.5, 0.5) I find c_{1,2..4} = 0.120, −0.173, 0.434, already growing.

Under RH the correct statement is:
- the contribution of s = 0 is the Hankel integral along the cut to −1/2+ε (a specific function of H), not a sum;
- optimal truncation at J ≍ ρ log H gives an error of about H^{−ρ}, not H^{−1/2+ε}, unless ρ ≥ 1/2.

Recommend deleting the sentence or restating it.

### G-3 (medium-high). Poles on or near the Hankel cut; "contour crossing" for −c/log 2 < σ_p < 0.
Step 4 uses a Hankel loop "cut along (−c/log 2, 0]" with c the zero-free-region constant.
- **Real poles on the cut.** If zw is real and 2^{1−c/log 2} < zw < 2, the pole s_{2,0} = log₂ zw − 1 is real and
  lies **on the cut**. There ζ(s+1) < 0 and ζ(s+1)^κ is two-valued, so the residue is not even defined there. The
  same happens for p = 3, 5, 7, … whenever log_p|zw| − 1 ∈ (−c/log 2, 0) and zw > 0.
- **Complex poles crossed by the contour.** More generally, every pole with σ_p ∈ (−c/log 2, 0) lies to the right of
  the contour Re s = −c/log(|t|+2) for small |t| and to its left for large |t|. Finitely many are picked up.
  The contour crosses the line Re s = σ_p, and must be routed between poles there.

These residues are O(H^{σ_p}) and are absorbed into the O-term for fixed (z, w), so the theorem survives. But the
outline must:
1. take the cut length < min_p |σ_p| (that is, c = c(z, w)), or else treat a pole on the cut by indenting both banks;
2. state explicitly where the finitely many picked-up poles with σ_p < 0 go.

Step 5′ quietly avoids this because c/log T → 0, but step 4 and step 5 are written with a fixed cut.

### G-4 (medium). E is not bounded on the contour when |zw| = p.
Step 4 says "E(s) bounded (Lemma 2) away from the vertical lines of poles". When |zw| = p ∈ {2, 3}, the line of poles is
Re s = 0. The contour Re s = −c/log(|t|+2) approaches that line as |t| → ∞, passing within c/log|t| of the poles
s_{p,m}. So on the contour, |E(s)| ≍ log|t| at those heights. This is harmless (one more log in the integrand) but
must be said.

The same applies to the bound on E^{(p)}(s_{p,m}) in the m-series when the other small prime also has |zw| = p′. That
cannot happen, since |zw| cannot equal both 2 and 3. Still, the uniformity claim in Lemma 2 ("away from the poles")
should be quantified: dist(s, poles)^{−1}.

### G-5 (medium). The non-uniformity is wider than "near |zw| = 2, 3".
§2 says the O-term "is not uniform near |zw| = 2, 3". But E has poles at Re s = log_p|zw| − 1 ∈ (−1/2, 0) for **every**
p < |zw|² ≤ 16, that is p ∈ {2, 3, 5, 7, 11, 13} as |zw| → 4. Their contributions H^{σ_p} are absorbed into
O_J((log H)^{Re κ−J−1}) only for log H ≫ J log log H/|σ_p|.

The draft's own example (1.3, 1.3), with |zw| = 1.69, is not near 2 or 3. Brute force at that point confirms it: the
remainder after two log terms is 0.080, 0.052, 0.032, 0.020 at H = 10³…10⁶. That is a decay of about H^{−0.21} per
decade, matching H^{−0.243} from s_{2,0} = −0.243, not (log H)^{κ−2}.

The same issue arises as zw → p from any direction: a pole approaches s = 0, so the radius ρ of the Taylor expansion
shrinks. It also arises as |z| or |w| → 2, where α₀(2) → 0 and E(0) → 0.

The honest statement is: uniform for (z, w) in compact subsets of the domain, with constants depending on
min_p dist(s_{p,·}, 0) and on max over p with σ_p ∈ (−1/2, 0) of H^{σ_p}. Better still, put all poles with
Re s > −1/2 + ε into the main terms.

### G-6 (medium-high). "Exactly as in the Selberg–Delange method": the textbook theorem does not apply.
See the separate section below. Steps 4–5′ need to be a self-contained proof. The pieces that can be cited are:
- Hankel's formula with error for the truncated contour (Tenenbaum II.5, the Hankel lemma);
- the bound |log ζ(σ+it)| ≤ log log |t| + O(1) in a zero-free region (Tenenbaum II.3, the theorem on ζ near σ = 1);
- the convexity bound.

### E-1 (high). Lemma 2, closing sentence: "the zero of e_p, if any, is excluded by α₀ ≠ 0" is false as stated.
e_p(s) = 0 exactly when X = p^{−s} equals X₀ = f_p(0)/(cα₀ + α₁). Symbolically (sympy):

  X₀ = (1 − 2q + q²(z + w − zw)) / (q(w + z − 1 − 2qzw + q²zw)) ≈ p/(z + w − 1).

This gives zeros of e_p on Re s ≈ log_p|z + w − 1| − 1. For p = 2, 3 these can lie in Re s > 0 (for example
z + w − 1 = 2.5). α₀ ≠ 0 only shows that e_p(0) = α₀(1 − 1/p)^κ ≠ 0, which is what is actually needed (E(0) ≠ 0, so
c_{r,0} ≠ 0 and E′(0)/E(0) is defined).

Zeros of E elsewhere are harmless, since nothing divides by E except at 0. Rewrite: "E(0) = ∏ α₀(p)(1 − 1/p)^κ ≠ 0
since α₀(p) = (1 − z/p)(1 − w/p)/((1 − 1/p)(1 − zw/p)) ≠ 0 for |z|, |w| < 2 ≤ p, and the product converges absolutely
(each factor is 1 + O(p⁻²))."

**α₀ ≠ 0 itself: checked, true.** It is also finite, because zw ∉ {2, 3} and |zw| < 4 < p for p ≥ 5.

### E-2 (medium). Lemma 2: the error term "+ p^{−1−ε}·p^{−1}" is not produced by the proof.
The proof gives e_p = 1 + O(|X|/p² + |X|²/p² + 1/p²) = 1 + O(p^{−2+2max(0,−σ)}). The extra term is harmless but
unexplained; delete it.

### E-3 (medium). Step 4: two descriptions of the poles disagree.
- Step 4 says the contour picks up "the simple poles s_{p,m} with Re s > 0", but the statement (ERRATA B12) includes
  Re s = 0 when |zw| = p.
- "Branch points at the zeros of ζ(s+1), which approach Re s = 0 as |Im s| grows" is inaccurate. What is known is
  that the **zero-free region** narrows toward Re s = 0. The zeros themselves are not known to approach it, and under
  RH they lie on Re s = −1/2.

Also, P_r should say which branch of ζ(s+1)^κ is used at s_{p,m}: the one continued horizontally from Re s > 1. For
Re s_{p,m} ≥ 0 this agrees with the principal branch only while |arg ζ(1 + σ + it)| < π. That holds in the numerically
relevant range, but not necessarily for all m, since arg ζ(1+it) is unbounded (≍ log log t).

### E-4 (low). §5 bullet: the claim that m ≠ 0 terms are "below the remainder in T13" depends on T13's remainder.
See the numerics section below. Accurate brute force shows the m ≠ 0 terms are clearly detectable at (1.8, 1.8):
- r = 2, H = 10⁵: their sum is +2.36 against a remainder of 2.43 after the m = 0 term, and 0.076 after all m.
- r = 1, H = 10⁶: they contribute −87, which is 1% of the signal.

## Lemma 2, line by line (priority 1)

Checked symbolically (sympy, `sym.py`) and by hand.
- Closed form of E_p(z, w; h). Re-derived from the three cases v_p(n) < k, = k, > k. β_p matches: conditionally on
  p | n′ + h′, which has probability 1/(p−1), v_p is geometric.
- f_p(k) = α₀ + α₁(zw/p)^k: an exact identity for k = 0…4.
- α₁ = −κq(1 − q²zw)/((1−q)²(1−qzw)) = −κ(p² − zw)/((p−1)²(p − zw)): exact.
- Local mean α₀ + α₁(1−q)/(1 − zwq²) = 1: exact.
- α₀ = 1 + κq + O(q²) and f_p(0) = 1 − κq² + O(q³): exact (the q² coefficient of f_p(0) is −(1−z)(1−w)).
- F_p(s)(1 − X) = f_p(0) − α₁(1−c)X/(1−cX): exact.

Cancellation of p^{−1−s}: correct. (κX/p)·A from F_p(1−X), with A = (1+O(1/p))(1−c)/(1−cX), against −κX/p from
(1 − X/p)^κ, leaves (κX/p)(A − 1) − κ²X²A/p² + O(p⁻²). With A − 1 = O((1+|X|)/p), this gives the bound
O(|X|/p² + |X|²/p² + p⁻²).

Uniformity: the constants depend only on R, through |κ| ≤ (1+R)² and |zw| ≤ R² < 4. They depend on s only through
|X| = p^{−σ}, so the bound is uniform in t. The conditions |cX| ≤ 4p^{−1/2−ε} and |X/p| ≤ p^{−1/2−ε} hold for
σ ≥ −1/2 + ε. The binomial expansion is the principal branch per factor, which is consistent with
ζ(s+1)^κ = ∏(1 − p^{−1−s})^{−κ} for Re s > 0. The small-p factors have no singularities in Re s > −1 other than at
cX = 1. **Lemma 2 is correct**, up to E-1 and E-2.

E(0) = ∏ α₀(1−1/p)^κ and E′(0)/E(0) = Σ log p [κ/(p−1) + α₁/(α₀(1 − zw/p))]: re-derived, correct.

## The contour argument (priority 2)

- **Mellin formula.** Correct; K_r ≪ |s|^{−1−r}.
- **Residue at s = 1.** H·K_r(1) = H/(r+1) via ζ(2)^κE(1) = ∏ F_p(1)(1 − 1/p) = ∏(local means) = 1: correct.
- **Residues at s_{p,m}.** Residue of α₁/(1 − cp^{−s}) is α₁/log p, and D^{(p)} is the remaining Euler factors
  continued: correct.
- **Poles.** All poles are simple, and no p = 2 pole coincides with a p = 3 pole (that would need |zw| = 1).
- **Growth.** |ζ(s)| ≪ |t|^{1/2+ε} on Re s ≥ −c/log(|t|+2): correct (convexity). |log ζ(s+1)| ≤ log log |t| + O(1)
  holds in a slightly smaller region than the zero-free region: standard, Tenenbaum II.3. So
  |ζ(s+1)^κ| ≤ (log|t|)^{|κ|+o(1)} for the continued branch. The region minus the cut is simply connected, so that
  branch is well defined.
- **Integrability.** The integrand is ≪ |t|^{−1/2−r+ε}(log|t|)^{C}, so it is integrable for r ≥ 1. It is **not**
  integrable for r = 0, which correctly excludes r = 0.
- **Horizontal segments.** At exact mid-heights, |1 − c_p p^{−s}| = 1 + p^{σ_p−σ} ≥ 1, so for a single prime it is
  trivial. For p = 2 and 3 together the density argument is fine. "T_{j+1} − T_j bounded" is not needed.
- **Residue series.** Converges absolutely, with terms ≪ |m|^{−1−r+(1−σ_p)/2+ε}(log|m|)^C: correct. Convergence is
  slow for r = 1 (|m|^{−3/2} at σ_p = 0). Numerically, 25 terms leave errors of order 10⁻² to 1.
- **Hankel loop.** Integrand = Φ_r(s)s^{−κ−1}H^s with Φ_r = ζ(s)(sζ(s+1))^κE(s)sK_r(s). Branches are compatible on
  the slit disc. (1/2πi)∫_ℋ s^{j−κ−1}H^s ds = (log H)^{κ−j}/Γ(κ+1−j): correct.
- **Coefficients.**
  - c_{r,0} = −E(0)/(2Γ(1+κ)): correct.
  - c_{r,1}: correct, using ζ′/ζ(0) = log 2π, (sζ(s+1))′/(sζ(s+1))(0) = γ, and (sK_r)′(0) = −H_r (−1 for r = 1,
    −3/2 for r = 2).
  - Cross-checked numerically (Cauchy integral, radius 0.1) at (0.5, 0.5), r = 1: c₀ = −0.622787 and c₁ = −0.105285
    from the closed form, equal to all printed digits.
- **Integer κ.** For κ ∈ ℤ_{≤0}, all c_{r,j} vanish (1/Γ(non-positive integer) = 0), consistent with ζ(s+1)^κ being
  entire near 0. The draft might state this case. At (√2, −√2) and (√3, −√3) the log terms are identically zero, and
  the whole secondary structure is P_r.

## Is the Selberg–Delange theorem applicable? (priority 2, verdict)

I could not access Tenenbaum's book. Statement as recalled, cross-checked against de la Bretèche–Tenenbaum,
arXiv:2010.12929 §1, and Granville–Koukoulopoulos, arXiv:1710.01389, eq. (1.1). The theorem, type P/T in
Tenenbaum II.5, concerns F(s) = Σ a_n n^{−s} with:
- absolute convergence for σ > 1;
- G(s) = F(s)ζ(s)^{−z} holomorphic in σ ≥ 1 − c₀/(1 + log(1+|τ|)) with |G| ≤ M(1+|τ|)^{1−δ};
- for complex a_n, a majorant of the same type.

It gives Σ_{n≤x} a_n via a **truncated Perron formula** and a Hankel contour around the **leading** singularity at
s = 1, the abscissa of absolute convergence. The draft's setting violates this in four ways:
1. The branch point is at s = 0, a full unit to the left of the abscissa of absolute convergence of D (which is 1,
   because Σ_{h≤x}|𝔖(h)| ≍ x).
2. G would have to absorb a simple pole at s = 1 (ζ(s)) and the poles of E with 0 ≤ Re s < 1. So no normalisation
   (shifting s → s+1, subtracting ζ(s), or similar) yields a G holomorphic in the required region with the required
   absolute convergence. The coefficient sequence 𝔖(h) − 1 has Σ|𝔖(h) − 1|h^{−σ} divergent for σ < 1.
3. The sum is smoothed (Riesz-type weight (1 − h/H)^r), not sharp. This replaces Perron truncation, which is what
   makes the argument work in the critical strip.
4. The singularity of interest is a secondary term beneath H and H^{σ_p}.

**Verdict: the textbook theorem does not apply as is, and no simple reduction makes it apply.** The *method* applies:
exact Mellin formula, contour shift, Hankel's formula with Taylor expansion of Φ_r. What must be proved by hand:
1. absolute convergence of the shifted contour integral, from the convexity bound for ζ(s) and the log bound for
   ζ(s+1)^κ on Re s ≥ −c/log(|t|+2);
2. the horizontal segments and the residue series (done in outline);
3. treatment of poles with −c/log 2 < σ_p ≤ 0 (G-3, G-4);
4. the Hankel remainder with explicit O((log H)^{Re κ−J−1}), using Cauchy bounds for Φ_r^{(j)} on a disc of radius
   < ρ(z, w);
5. the tail estimate (G-1).

A possible partial reduction to the textbook theorem exists: 𝔖 = C·(1 ∗ g), with Σ g(n)n^{−s} = ζ(s+1)^κE(s)/C, and
Tenenbaum's theorem applied to a_n = n·g(n) when |zw| < 2. But the passage from Σ g(d) back to the smoothed sum of 𝔖
loses the expansion beyond the first terms. It is not simpler than the direct proof.

## Statement (priority 3)

- **Domain.** |z|, |w| < 2 is needed for E_p(z) at p = 2. zw ∉ {2, 3} is needed because α₁(p) and α₀(p) have the
  factor p − zw, and because a pole would otherwise merge with the branch point at 0. These are sufficient: for
  p ≥ 5, |zw| < 4 < p. Checked.
- **Unstated non-uniformities** (G-5):
  - as zw → 2, 3 from any direction, and also along |zw| = p, a pole s_{p,m} → 0;
  - as |z| or |w| → 2;
  - for poles of p ≤ 13 in (−1/2, 0).

  As |zw| → 4 the pole s_{2,0} → 1, merging with the main pole. α₁(2) ∝ (4 − zw) → 0, so this is mild, but the
  constant in the m-series degrades.
- **P_r condition "p ≤ |zw|, zw ≠ p".** Correct. The Re s = 0 poles are real contributions: at (√3, −√3), r = 2, the
  p = 3 poles on Re s = 0 have amplitude 0.136 at every H. Including them reduces the residual from 0.047/0.10 to
  0.009/0.009 at H = 10⁴/10⁵.
- **"Principal branch of log zw".** Irrelevant, since the sum over m runs over all branches. The branch of
  ζ(s+1)^κ is the relevant choice (E-3).
- **c_{r,j}.** Correct, including c_{r,0}, which is independent of r.

## Numerics (priority 4): my brute force

Method: 𝔖(h) for h ≤ 10⁶ is built exactly. Explicit valuations are used for p ≤ 100; ratios f_p(k)/f_p(k−1) and
∏_{p>100} f_p(0) are used for larger p. That product runs over primes < 10⁷ with tail exp(−κ/(N log N)). E(0) and
E′(0) use primes < 10⁷. D^{(p)}(s_{p,m}) uses mpmath ζ, log ζ(s+1) continued horizontally from Re = 4, and E^{(p)}
over primes < 2·10⁵, with |m| ≤ 25 (or 15). "rem" = M_r − H/(r+1) − P_r − c₀L^κ − c₁L^{κ−1}.

| (z, w), r | H = 10³ | 10⁴ | 10⁵ | 10⁶ | comment |
|---|---|---|---|---|---|
| (0,0), 1 | 2.6e-3 | 9.2e-4 | 1.2e-5 | −1.6e-4 | twin case; matches −½log H + ½(1−γ−log 2π) |
| (0.5,0.5), 1 | 3.2e-3 | 2.0e-3 | 1.4e-3 | 1.0e-3 | after c₂, c₃: −4.7e-5, −3.9e-5, −6.9e-6, −3.8e-5 (draft: ~10⁻⁴; confirmed) |
| (−0.5,1.5), 1 (κ = −0.75) | −2.3e-3 | 4.6e-5 | −9e-6 | 6.9e-5 | fine |
| (1.3,1.3), 1 | 0.080 | 0.052 | 0.032 | 0.020 | decays like H^{−0.21…−0.24}: pole s = −0.243 (G-5) |
| (1.8,1.8), 2, all m | 0.116 | 0.091 | 0.076 | 0.065 | signal −6843.65 at 10⁶; m = 0 term −6843.13 |
| (1.8,1.8), 1, all m | 0.113 | 0.077 | 0.015 | −0.66 | r = 1 m-tail (|m|^{−1.85}) truncated at 25 |
| (1.5,1.5i), 2 | 0.031 | −0.011 | 6.5e-3 | −1.8e-3 | |zw| = 2.25, complex; m ≠ 0 terms essential (rem with m = 0 only ≈ 0.1–0.19) |
| (√2,−√2), 1 | −4.1e-3 | −1.0e-3 | 6.4e-3 | 1.8e-3 | signal oscillates −0.29, +0.095, +0.099, −0.27 |
| (√3,−√3), 2 | 2.7e-3 | −8.6e-3 | −8.7e-3 | 0.108 | needs p = 3 poles on Re s = 0; 10⁶ residual is the m-truncation |

All complex residuals are |·| ≲ the real ones shown.

**Consistency of §5 claims:**
- (0, 0): confirmed.
- (0.5, 0.5) "next two terms to ~10⁻⁴": confirmed (~4·10⁻⁵).
- (1.8, 1.8) "99.99% of the signal" and "log terms ~7·10⁻⁵ of it": confirmed **for r = 2** (6843.13/6843.65; 0.513/6843 = 7.5·10⁻⁵). For r = 1 the m = 0 share is 99.05%. Say which r.
- "Remainder/signal ≤ 3·10⁻³ at H = 10⁶ only (3·10⁻² at H = 10³)": **not reproduced.** With any natural definition I get ratios of 10⁻⁵ to 10⁻² (r = 2: 1·10⁻⁵ at 10⁶, 2·10⁻³ at 10³ after all terms). An accurate computation should get far below 3·10⁻³ at 10⁶. Either T13 measures something else, or it has a numerical error of relative size ~10⁻³, for example from truncating ∏ f_p(0) or E^{(p)}, or from a too-short m-sum. Each costs O(H^{σ_2}·rel. err) absolutely. Worth re-checking; this is also why "m ≠ 0 terms below the remainder" was concluded.
- (√2, −√2) "oscillation of ±0.10 matched to 10⁻³": the oscillation and the match are confirmed in kind (residual ≤ 6·10⁻³ with |m| ≤ 25 at r = 1). The amplitude I see at r = 1 is about ±0.28, not ±0.10. Perhaps T13 used r = 2 or a different H range; not resolved.

## "Standard" or "as in Selberg–Delange" claims (priority 5)

| Claim | Status |
|---|---|
| "exactly as in the Selberg–Delange method" (step 4) | No (G-6) |
| "choosing c, T as in Tenenbaum's proof gives O(exp(−c′√log H))" (5′) | The conclusion is right; the displayed estimates are not Tenenbaum's and are wrong as written (G-1) |
| "|log ζ(s+1)| ≪ log log(|t|+3) in the zero-free region (standard)" | Standard, in a slightly shrunk region |
| "the series in m converges absolutely" | Correct |
| "the remaining contour contributes O(exp(−c√log H)) after optimising the cut, as in SD" (step 5) | True, but the cut must also avoid E's poles (G-3) |
| "Under RH … O(H^{−1/2+ε})" | False as phrased (G-2) |

## What I could not check

- Tenenbaum's text itself, including the exact theorem numbers 5.2/5.3 in the 3rd edition.
- Goldston 1990, Friedlander–Goldston 1995, Montgomery–Soundararajan 2004: I checked only that the formula is the
  one usually quoted.
- The Lean file, T7/T13 and the earlier reviews (outside my reading scope).
- Literature novelty (§6).
- Numerics beyond H = 10⁶. For r = 1 the m-tails were not taken to convergence.
- Whether arg ζ(1 + σ + it) exceeds π for some s_{p,m} in the range used. It did not in my computation, which uses
  the continued branch.
