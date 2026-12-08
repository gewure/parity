# Averages of a two-parameter singular series over the shift

*Working draft, 7–8 Dec 2026. **Theorem with a written proof; fifth reading (8 Dec): "proof complete modulo cited
standard results"; read by AI instances only, no human reading.****Third adversarial reading (8 Dec, `../reviews/2026-12-08-paper-S2-adversarial-8c2ed4b.md`):
nothing fatal; the expansion agrees with an independent brute force to H = 10⁶ at nine point/weight pairs; Lemma 2
confirmed; but the textbook Selberg–Delange theorem does NOT apply as is (branch point one unit inside the
half-plane of absolute convergence, pole at 1, poles of E in [0, 1)); the contour argument must be proved by hand
with the method's tools. Gaps G-1 to G-5 recorded below (ERRATA B15–B18).**
 Written by Claude (claude-opus-5-5) in a session directed by J. Reichardt.
**Status (8 Dec): proof written (§4A), complete modulo cited standard results per the fifth reading; §4 is the earlier outline, kept for the record.** The derivation of §3–§4 has been read once adversarially in an earlier
form (`../reviews/2026-12-07-P1-S2-adversarial-pre-a1223cf.md`; it found the domain error that §4 repairs); the
pole terms are under a second reading (`../reviews/2026-12-07-S2-complete-adversarial-269466e.md`, pending).
Nothing here bears on primes; it is a statement about singular series (AGENTS rule 9).*

## 1. The object

For a prime p and z, w ∈ ℂ with |z|, |w| < p, let E_p(z) = (1 − 1/p)/(1 − z/p) (the mean of z^{v_p(n)}) and
E_p(z, w; h) the mean over n of z^{v_p(n)} w^{v_p(n+h)}. For |z|, |w| < 2 and h ≥ 1 put

  𝔖(z, w; h) = ∏_p E_p(z, w; h) / (E_p(z) E_p(w)).

𝔖(0, 0; h) is the Hardy–Littlewood singular series of the pair (n, n + h); 𝔖(z, 1; h) = 𝔖(1, w; h) = 1. It is
the main-term constant of the conjectured joint distribution of (Ω(n), Ω(n + h)) (`../ROADMAP.md` §2.4).

## 2. Statement

**Theorem S2** (proof in §4A, written 8 Dec and repaired after the fourth adversarial reading; read by AI instances
only, no human specialist; constants depend on (z, w, r)). Let |z|, |w| < 2, zw ∉ {2, 3}, κ = (1 − z)(1 − w), r ∈ {1, 2},
K_r(s) = r!/(s(s+1)⋯(s+r)). For every J ≥ 0, as H → ∞,

  Σ_{h≤H} (1 − h/H)^r 𝔖(z, w; h) = H/(r+1) + P_r(H) + Σ_{j=0}^{J} c_{r,j} (log H)^{κ−j} + O_{J,z,w,r}((log H)^{Re κ − J − 1}),

where
- c_{r,j} = Φ_r^{(j)}(0)/(j! Γ(κ + 1 − j)), Φ_r(s) = ζ(s) (s ζ(s+1))^κ E(s) · s K_r(s); so c_{r,0} = −E(0)/(2Γ(1+κ)) and
  c_{r,1} = −(E(0)/(2Γ(κ))) [log 2π + κγ + E′(0)/E(0) + (sK_r)′(0)], where (sK_r)(0) = 1 and (sK_r)′(0) = −1 (r = 1),
  −3/2 (r = 2) (§4, step 6);
- E(s) = ∏_p [α₀(p) + α₁(p)(1 − p^{−s})/(1 − (zw/p)p^{−s})] (1 − p^{−1−s})^κ, E(0) = ∏_p α₀(p)(1 − 1/p)^κ;
- α₀(p), α₁(p) are defined by f_p(k) := E_p(z, w; p^k u)/(E_p(z)E_p(w)) = α₀(p) + α₁(p)(zw/p)^k (all k ≥ 0, p ∤ u);
  explicitly α₁(p) = −κ(p² − zw)/((p − 1)²(p − zw)) (found by the second adversarial reader; checked to 10⁻¹⁵), so all pole
  terms vanish on κ = 0;
- P_r(H) = Σ_{p ∈ {2,3}, |zw| ≥ p} Σ_{m ∈ ℤ} (α₁(p)/log p) D^{(p)}(s_{p,m}) K_r(s_{p,m}) H^{s_{p,m}},
  s_{p,m} = log_p(zw) − 1 + 2πi m/log p, the sum over p ∈ {2, 3} with p ≤ |zw| (poles on Re s = 0 count when
  |zw| = p, zw ≠ p: ERRATA B12), D^{(p)}(s) = ζ(s)(1 − p^{−s}) ζ(s+1)^κ (1 − p^{−1−s})^κ E^{(p)}(s), E^{(p)} the
  product without the p-factor (principal branch of log zw; the series in m converges absolutely, terms ≪ |m|^{−1−r+(1−σ)/2+ε}).

For |zw| < 2, P_r = 0 and the statement is a log-power expansion. **Uniformity (second reading, G1, G2):** the O-term is not uniform
near |zw| = 2, 3: a pole just left of Re s = 0 (e.g. s = −0.243 at (1.3, 1.3)) exceeds (log H)^{κ−2} at all accessible
H, and a pole just right of 0 (s = 0.07 at (1.8, 1.8)) makes the log expansion diverge from its fourth term on
(an asymptotic series with a small radius). The branch of ζ(s+1)^κ is the continuous one along the contour, not
the principal one; the contour crosses infinitely many vertical poles and the residue series must be shown to
converge; both are steps of the proof (§7). A remainder O(exp(−c√(log H))) from the
zero-free region is absorbed in the O-term for every J.

## 3. The local factor (exact)

With q = 1/p and k = v_p(h): E_p(z, w; h) = (1 − q)[Σ_{a<k}(qzw)^a + (qzw)^k β_p(w) + w^k (qz)^{k+1}/(1 − qz)],
β_p(w) = (p − 2)/(p − 1) + (1 − q) w/((p − 1)(1 − w/p)). Summing the geometric series gives
f_p(k) = α₀ + α₁ (zw/p)^k with α₀ = (1 − q)/((1 − qzw) E_p(z)E_p(w)) and
α₁ = (1 − q)(β_p(w) − 1/(1 − qzw) + qz/(1 − qz))/(E_p(z)E_p(w)). Checked: closed form against enumeration
mod p^K within an explicit budget (claim T4), the α-decomposition (unit test). **Lean (8 Dec):** the decomposition
f_p(k) = α₀ + α₁(zwq)^k with α₁ = −κq(1 − q²zw)/((1 − q)²(1 − qzw)) (`localRatio_eq`) and the local mean value
α₀ + α₁(1 − q)/(1 − zwq²) = 1 (`local_mean_one`), as identities of rational functions over ℂ, q = 1/p
(`research/lean/Parity/Parity/LocalFactor.lean`; that EPair is the density is not formalised). Expansions: α₀ = 1 + κ/p + O(p^{−2}),
f_p(0) = α₀ + α₁ = 1 − κ/p² + O(p^{−3}).

## 4. Proof outline

1. **Dirichlet series.** D(s) = Σ_h 𝔖(z, w; h) h^{−s} = ∏_p F_p(s), F_p(s) = Σ_k f_p(k)p^{−ks}
   = α₀/(1 − p^{−s}) + α₁/(1 − (zw/p)p^{−s}), absolutely convergent for Re s > 1.
2. **Factorisation (written out, 7 Dec).** D(s) = ζ(s) ζ(s+1)^κ E(s) with E(s) = ∏_p e_p(s),
   e_p(s) = F_p(s)(1 − p^{−s})(1 − p^{−1−s})^κ.

   **Lemma 2.** Fix R < 2 and ε > 0. For |z|, |w| ≤ R and Re s ≥ −1/2 + ε, every factor with p > p₀(R, ε) satisfies
   e_p(s) = 1 + O_{R,ε}(p^{−2+2 max(0, −Re s)} + p^{−1−ε}·p^{−1}), uniformly; hence ∏_{p>p₀} e_p converges absolutely and
   uniformly there, and E is meromorphic in Re s > −1/2 with poles only from the finitely many factors p ≤ p₀, at
   p^{1+s} = zw.

   *Proof.* Put X = p^{−s}, c = zw/p, σ = Re s, so |X| = p^{−σ} and |cX| ≤ 4p^{−1/2−ε} < 1/2 for p > p₀. With
   α₁ = −κ(p² − zw)/((p−1)²(p − zw)) = −(κ/p)(1 + O(1/p)) and f_p(0) = α₀ + α₁ = 1 − κ/p² + O(p^{−3}):
   F_p(s)(1 − X) = α₀ + α₁(1 − X)/(1 − cX) = f_p(0) − α₁(1 − c)X/(1 − cX)
                = 1 + (κ/p) X (1 + O(1/p)) (1 − c)/(1 − cX) + O(p^{−2}).
   And (1 − X/p)^κ = 1 − κX/p + O(|X|²/p²) (binomial series, |X/p| ≤ p^{−1/2−ε}). Multiplying, the terms ±κX/p cancel,
   and since (1 − c)/(1 − cX) − 1 = c(X − 1)/(1 − cX) = O((1 + |X|)/p),
   e_p(s) = 1 + O(|X|/p² + |X|²/p² + 1/p²), which is the claim (|X|² ≤ p^{2 max(0,−σ)}). ∎

   Consequently E is holomorphic and bounded on Re s ≥ −1/2 + ε away from the poles of the small-prime factors, which lie
   on Re s = log_p|zw| − 1; these are in Re s ≥ 0 exactly when p ≤ |zw| (only p = 2, 3, since |zw| < 4), and
   e_p itself can vanish (near p^{−s} ≈ p/(z + w − 1)); α₀ ≠ 0 gives only E(0) ≠ 0 (the first version said zeros of
   e_p are excluded: false, ERRATA B18). Zeros of E are harmless for the contour (E is a factor, not a divisor).
   Poles of the factors with p ≤ 13 can lie in −1/2 < Re s < 0 (third reading, G-5): they are not crossed by the
   contour of step 4 but they bound the uniformity of the O-term (the remainder at (1.3, 1.3) decays like H^{−0.24}).
   When |zw| = p, E is unbounded on the line of poles, growing like log|t| (G-4); harmless, stated.

3. **Mellin.** M_r(H) := Σ_{h≤H}(1 − h/H)^r 𝔖(h) = (1/2πi)∫_{(c)} D(s) K_r(s) H^s ds, c > 1; absolutely convergent
   since K_r(s) ≪ |s|^{−1−r}.
4. **Contour.** Move the line to the left: the simple pole at s = 1 (residue of ζ: ζ(2)^κ E(1) K_r(1) H; the mean
   value of 𝔖 is 1, i.e. ζ(2)^κ E(1) = 1, so the residue is H·K_r(1) = H/(r+1)); the simple poles s_{p,m} with
   Re s > 0 (residues as in P_r); then the singularity at s = 0. For non-integer κ, ζ(s+1)^κ has branch points at the
   zeros of ζ(s+1), which approach Re s = 0 as |Im s| grows; the contour therefore follows the zero-free region,
   Re s = −c/log(|Im s| + 2), with a Hankel loop around s = 0 cut along (−c/log 2, 0], exactly as in the
   Selberg–Delange method (Tenenbaum, Part II ch. 5, the source not yet read here: its hypotheses must be checked
   against Φ_r, which has polynomial growth |ζ(s)| ≪ |t|^{1/2+ε} near Re s = 0, compensated by K_r).
   **Growth on the contour (sketch, 7 Dec).** On Re s ∈ [−c/log(|t|+2), 2]: |ζ(s)| ≪ |t|^{1/2+ε} (convexity);
   |log ζ(s+1)| ≪ log log(|t|+3) in the zero-free region (standard; Tenenbaum, Part II ch. 3, to be read), so
   |ζ(s+1)^κ| ≪ (log |t|)^{C|κ|}, for the branch continued from Re s > 0 (not the principal branch of the power: the
   second reading, G6); E(s) bounded (Lemma 2) away from the vertical lines of poles; K_r(s) ≪ |t|^{−1−r}. So the
   integrand is ≪ |t|^{−1/2−r+ε}(log |t|)^{C|κ|}, integrable for r ≥ 1. The contour crosses the vertical lines of poles
   s_{p,m}; it is closed by horizontal segments at heights midway between consecutive poles, where
   |1 − (zw/p)p^{−s}| is bounded below, so their contribution vanishes as the height grows. The residue series
   Σ_m converges absolutely: |ζ(s_{p,m})| ≪ |m|^{(1−σ₀)/2+ε} with σ₀ = Re s_{p,m} ∈ [0, 1), against K_r ≪ |m|^{−1−r}.
   **Horizontal segments (8 Dec).** For p ∈ {2, 3} with |zw| ≥ p the factor 1/(1 − c_p p^{−s}), c_p = zw/p, has its poles
   on Re s = σ_p := log_p|zw| − 1 at heights spaced 2π/log p. For δ > 0 the set of t for which
   |1 − c_p p^{−σ−it}| < δ for some σ ∈ [σ_p − 1/2, σ_p + 1/2] is, in each period, an interval of length O_{zw}(δ)
   around the pole height; so for δ small the heights t where both small-prime factors exceed δ have positive
   density, and one can choose T_j → ∞ among them with T_{j+1} − T_j bounded. On the horizontal segment at height T_j
   the integrand is ≪ δ^{−2} T_j^{1/2+ε−1−r} (log T_j)^{C|κ|} → 0, so these segments vanish in the limit and the poles
   between them are picked up one by one.
5′. **Remainder (corrected after the third reading, ERRATA B15).** The first version truncated at height T and
   claimed O(exp(−c′√log H)); its tail bounds were wrong (an H^{σ_max}T^{−1/2−r} term grows when σ_max > 0, and
   H^{−c/log T}T^C is small only if c > C). Correct route: the integrand is absolutely integrable on the whole contour
   (step 4 growth bound with r ≥ 1), so no truncation is needed; the contour near s = 0 is a Hankel loop around a cut
   whose length depends on (z, w) so that no pole of E lies on it (G-3: with a fixed cut (−c/log 2, 0] a real pole
   s_{p,0} can sit on the cut); the far part follows the zero-free region Re s = −c/log(|t| + 2). The remainder is
   then o((log H)^{Re κ − J − 1}) for each J, with constants depending on (z, w). *By hand:* Selberg–Delange's
   theorem does not apply as is (third reading); what must be written out: the contour shift through the pole lines,
   absolute integrability, the (z, w)-dependent cut, Cauchy bounds on a (z, w)-dependent radius for the Hankel
   remainder, and the tail.
5. **The Hankel loop** gives Σ_j Φ_r^{(j)}(0)/j! · (1/2πi)∫_ℋ s^{j−κ−1} H^s ds = Σ_j Φ_r^{(j)}(0)/(j! Γ(κ+1−j)) (log H)^{κ−j}
   (Hankel's formula), the remaining contour contributes O(exp(−c√log H)) after optimising the cut, as in
   Selberg–Delange.
6. **The coefficients.** Φ_r(0) = ζ(0) E(0) = −E(0)/2 (since s ζ(s+1) → 1), and
   Φ_r′(0)/Φ_r(0) = ζ′(0)/ζ(0) + κγ + E′(0)/E(0) + (sK_r)′(0) = log 2π + κγ + E′(0)/E(0) + (sK_r)′(0), with
   E′(0)/E(0) = Σ_p log p [κ/(p − 1) + α₁/(α₀(1 − zw/p))].

## 4A. Proof (written out, 8 Dec 2026; replaces the outline of §4 where they differ)

Fix (z, w) with |z|, |w| < 2, zw ∉ {2, 3}, and r ∈ {1, 2}; constants may depend on (z, w, r). Write κ = (1 − z)(1 − w),
Φ_r(s) = ζ(s)(sζ(s+1))^κ E(s) · sK_r(s), so that D(s)K_r(s) = Φ_r(s) s^{−κ−1}.

**(a) Mellin.** Σ_h |𝔖(z, w; h)| h^{−2} < ∞ (𝔖(h) ≪ h^{ε} for |zw| < 2 and ≪ h^{log₂|zw|−1+ε} in general, from
f_p(k) = α₀ + α₁(zw/p)^k), so for c = 2, M_r(H) = (1/2πi)∫_{(c)} D(s) K_r(s) H^s ds (Riesz-mean Perron formula,
absolutely convergent since K_r(s) ≪ |s|^{−1−r}).

**(b) The singularities to the right of the contour.** By Lemma 2, in Re s > −1/2 the function D K_r is meromorphic
except for the branch point of ζ(s+1)^κ at s = 0 and branch points at zeros of ζ(s+1); its poles are: s = 1 (from
ζ(s)); s = 0 (from K_r; part of Φ_r s^{−κ−1}); and the poles of the small-prime factors of E, on the lines
Re s = σ_p := log_p|zw| − 1 (p ≤ 13 only, since σ_p < −1/2 for p ≥ 17 when |zw| < 4). Poles of two different primes
never coincide in Re s > −1 (p^{1+s} = q^{1+s} forces Re s = −1), and since zw ∉ {2, 3} none lies at s = 0. Choose
δ = δ(z, w) with 0 < δ < 1/2, δ < |σ_p| for every p with σ_p < 0, and **δ < min_{p ≤ |zw|, m} |s_{p,m}|** (positive,
since s_{p,m} ≠ 0 and the minimum is attained at small |m|; repair of the fourth reading's F2: without it a pole with
0 ≤ Re s < δ/2, e.g. s_{3,0} = 0.070 at (1.8, 1.8), could fall inside the Hankel circle and its residue be lost).
Fix c > 0 such that ζ(σ + it) ≠ 0 for σ ≥ 1 − c/log(|t| + 2), **all** t (classical zero-free region), and put
c₀ = min(c₁/5, δ log 2 / 2), c₁ the constant of the zero-free region σ ≥ 1 − c₁/log(|t|+4) (Montgomery–Vaughan Thm 6.6,
p. 172), so that Γ lies strictly inside the region σ > 1 − c₁/(2 log(|t|+4)) of MV Thm 6.7 (p. 174) for all t, where
|log ζ| ≤ log log(|t|+4) + O(1) and 1/ζ ≪ log(|t|+4); additionally δ < c₁/log 5, so that ζ(1 + s) ≠ 0 for |s| < δ
(A12: "c/3" mixed two normalisations, and the non-vanishing of ζ(1+s) near 0 did not follow from the choice of δ) (repair of F3: the first version defined δ from T₀ and T₀ from δ).

**(c) The contour (repaired, F1, F3, F4).** C = Γ ∪ ℋ_H: the curve Γ: s = −c₀/log(|t| + 2) + it, t ∈ ℝ, which passes
through s₀ = −c₀/log 2 at t = 0; and the Hankel contour ℋ_H around the cut [s₀, 0]: from s₀ along the lower bank to
−1/log H, the circle |s| = 1/log H, back along the upper bank to s₀ (H large, so 1/log H < |s₀|). The pieces meet at
s₀ (no gaps). Since |s₀| ≤ δ/2 < δ, the region between Re s = 2 and C contains no pole with σ_p < 0 and the circle
contains no s_{p,m}. Between Re s = 2 and C the
only singularities are s = 1 and the poles s_{p,m} with σ_p ≥ 0 (p ≤ |zw|); no zero of ζ(s + 1) lies there. On C:
|ζ(s)| ≪ (|t| + 2)^{1/2+ε} (for −1/2 < Re s ≤ 0 from the functional equation, not convexity: F5), |log ζ(1 + s)| ≪ log log(|t| + 3) (zero-free region; the branch of ζ(1+s)^κ is the
one continued from Re s > 0 along C), so |ζ(1 + s)^κ| ≪ (log(|t| + 3))^{C₁}; |E(s)| ≪ 1 away from pole lines and
≪ log(|t| + 2) where C runs at distance ≍ 1/log|t| from a pole line on Re s = 0 (case |zw| = p, zw ≠ p). Hence
|D(s) K_r(s) H^s| ≪ H^{Re s} (|t| + 2)^{−1/2−r+ε} on Γ (not on all of C: the circle and banks of ℋ_H are treated in (e)):
absolutely integrable for r ≥ 1. The integrand is discontinuous across the cut at s₀ (two branches), harmless.

**(d) Shifting.** Connect Re s = 2 and C by horizontal segments at heights ±T_j → ∞ chosen (as in §4, step 4) where every
small-prime factor satisfies |1 − (zw/p)p^{−s}| ≥ η > 0; there |D K_r H^s| ≪_η H² T_j^{−1/2−r+ε}(log T_j)^{C₁} → 0. By
the residue theorem,
  M_r(H) = Res_{s=1} + Σ_{p ≤ |zw|} Σ_m Res_{s = s_{p,m}} + (1/2πi)∫_C D(s)K_r(s)H^s ds.
- Res_{s=1} = (lim_{s→1}(s − 1)ζ(s)) · ∏_p (1 − p^{−1})F_p(1) · K_r(1) H, where ∏_p (1 − p^{−s})F_p(s) = ζ(s+1)^κ E(s)
  is holomorphic at s = 1. Each factor (1 − 1/p)F_p(1) = α₀ + α₁(1 − 1/p)/(1 − zw/p²) is **exactly 1** (Lean:
  `local_mean_one`), so the product is 1 trivially; and K_r(1) = 1/(r+1). So Res_{s=1} = H/(r+1). (The Euler product
  D = ∏_p F_p, corrected after the fifth reading, G1: the factor ∏_{p∤h} f_p(0) depends on h and some f_p(0) can vanish
  (f₂(0) = 0 at z = w = 0, which is why 𝔖(0, 0; h) = 0 for odd h), so no global normalisation by ∏_p f_p(0) is used.
  Instead: for y ≥ 2, ∏_{p≤y} F_p(s) = Σ_h (∏_{p≤y} f_p(v_p(h))) h^{−s} on Re s = 2, and ∏_{p≤y} f_p(v_p(h)) → 𝔖(z, w; h)
  for each h as y → ∞, with the domination |∏_{p≤y} f_p(v_p(h))| ≪ h^{log₂|zw|−1+ε} + 1 of (a), uniformly in y; dominated
  convergence gives D(s) = lim_y ∏_{p≤y} F_p(s) = ∏_p F_p(s) on Re s = 2, hence everywhere by continuation.)
- At s_{p,m} only the p-factor is singular, with a simple pole; F_p(s) = α₀/(1 − p^{−s}) + α₁/(1 − (zw/p)p^{−s}) gives
  residue α₁/log p of the second term, so Res = (α₁/log p) D^{(p)}(s_{p,m}) K_r(s_{p,m}) H^{s_{p,m}}. The series over m
  converges absolutely (|D^{(p)}(s_{p,m})| ≪ |m|^{(1−σ_p)/2+ε}(log|m|)^{C₁}, |K_r| ≪ |m|^{−1−r}): this is P_r(H).

**(e) The Hankel loop (repaired, F1: the first version used a fixed radius, on which H^{Re s} grows).** Φ_r is
holomorphic in |s| < δ: ζ(s), E(s) and sK_r(s) are holomorphic there, and sζ(1 + s) is holomorphic and non-zero there (it
tends to 1 at 0 and ζ(1 + s) has no zero in the region by the choice of δ), so (sζ(1+s))^κ is holomorphic (fifth reading:
the first wording "ζ(1 + s)^{±1} has no singularity near 0" was false, ζ(1 + s) has a pole at 0). The Cauchy constants
M, M′ are the maxima of |Φ_r| on |s| = δ/2 and depend on (z, w, r) only, so on |s| ≤ |s₀| ≤ δ/2, Φ_r(s) = Σ_{j≤J} a_j s^j + R_J(s) with |a_j| ≤ M(δ/2)^{−j} and
|R_J(s)| ≤ M′|s|^{J+1} (Cauchy). Substituting s = u/log H, ℋ_H becomes the loop of radius 1 around [s₀ log H, 0], and
Hankel's formula with truncation (Hankel's formula: Tenenbaum, Part II, Thm 0.17, confirmed via a citation in
arXiv:2401.04817; the truncation bound for the loop around [−X, 0] follows in one line from |e^u| = e^{Re u} on the banks
beyond −X) gives (1/2πi)∫ u^{j−κ−1}e^u du = 1/Γ(κ + 1 − j) + O_j(e^{−|s₀| log H/2}). Hence
  (1/2πi)∫_{ℋ_H} Φ_r(s) s^{−κ−1} H^s ds = Σ_{j≤J} a_j (log H)^{κ−j}/Γ(κ + 1 − j) + O_J((log H)^{Re κ − J − 1}),
the remainder because ∫_{ℋ_H} |s|^{J−Re κ} H^{Re s} |ds| ≪ (log H)^{Re κ − J − 1}: on the circle H^{Re s} ≤ e and the
length is 2π/log H; on the banks ∫_{1/log H}^{|s₀|} x^{J − Re κ} H^{−x} dx ≪ (log H)^{Re κ − J − 1} (times e^{π|Im κ|}
from the branch).

**(f) The rest of C.** On Γ: the integrand is ≪ H^{−c₀/log(|t|+2)} (|t| + 2)^{−1/2−r+ε}
(log(|t| + 3))^{C₁+1}; the part with |t| ≤ T₁ (any fixed T₁) is O(H^{−c₀/log(T₁+2)}), a power saving (fifth reading). Splitting at |t| = exp(√log H): the lower part is ≪ exp(−c₀√log H)·O(1) (integrable weight), the upper
part ≪ exp(−(r − 1/2 − 2ε)√log H). So this contributes O(exp(−c′√log H)) = o((log H)^{Re κ − J − 1}) for every J.

**Conclusion.** M_r(H) = H/(r+1) + P_r(H) + Σ_{j≤J} c_{r,j}(log H)^{κ−j} + O_{J,z,w,r}((log H)^{Re κ − J − 1}),
c_{r,j} = a_j/Γ(κ + 1 − j), which is §2. ∎ (Constants depend on (z, w); uniformity is not claimed, §2.)

*Status: written by Claude, 8 Dec; read by a fourth fresh model reader (`../reviews/2026-12-08-paper-S2-proof-adversarial-16524e4.md`):
no fatal finding; gaps F1 (Hankel radius), F2 (δ vs small positive poles), F3 (circular δ/T₀) repaired above; F4–F10
(gaps in the contour, functional equation, citations, Euler-product justification, wording) applied. Confirmed by
that reader: kernel, 𝔖(h) ≪ h^ε, pole positions and non-coincidence, Lemma 2, E near pole lines, branch, both residue
computations, m-series, c_{r,0}, c_{r,1}, step (f); the heights T_j are fine (each prime's bad set has density O(η)).
Citations still from memory: |log ζ(1 + s)| ≪ log log|t| in the zero-free region (Montgomery–Vaughan Thm 6.7 or
Tenenbaum Part II ch. 3), Hankel's formula with truncation (Tenenbaum Part II ch. 0). The repaired version has not
been re-read.*

## 5. Evidence and checks so far

- At (z, w) = (0, 0): κ = 1, E(0) = 1, E′(0) = 0, and the formula gives Σ_{h≤H}(1 − h/H)𝔖(h) = H/2 − ½ log H
  + ½(1 − γ − log 2π) + …, the known result (Goldston 1990; Friedlander–Goldston 1995; Montgomery–Soundararajan
  2004; as reported, `../LITERATURE.md`).
- Numerics (`../experiments/`, T7, T13; nothing fitted): for |zw| < 2, two imposed coefficients leave a remainder that
  levels off as (log H)^{κ−2} predicts at seven points (κ from −0.4 to 2.25); at (0.5, 0.5) the next two terms match the
  remainder to ~10⁻⁴ (second reading). For |zw| > 2 the p-adic terms are confirmed, but **what that test measures is
  mostly the m = 0 pole term**: at (1.8, 1.8) it is 99.99% of the signal and the log terms are ~7·10⁻⁵ of it; the
  remainder/signal ratio is ≤ 3·10⁻³ at H = 10⁶ only (3·10⁻² at H = 10³); the m ≠ 0 terms are below the remainder in
  T13 and were confirmed only by the reader's test at (√2, −√2) (κ = −1, a = b = 0), where they reproduce an
  oscillation of ±0.10 to 10⁻³ (ERRATA B13). **Third reading:** an accurate computation (more log terms, finer pole
  sums) leaves remainders ≈ 10⁻⁵ of the signal, so T13's 3·10⁻³ is dominated by terms our computation omits (not an
  error of the formula, but T13 as written is not an accurate test); the m ≠ 0 terms are detectable (+2.36 at
  H = 10⁵, r = 2, (1.8, 1.8)); at (√2, −√2) the third reader measures an amplitude ≈ ±0.28 at r = 1 (the second
  reported ±0.34 at r = 1, ±0.10 at r = 2). **Resolved (8 Dec, accurate T13):** the formula predicts both at the
  sampled heights (r = 1: 0.095, 0.099, −0.273 at H = 10⁴, 10⁵, 10⁶; r = 2: 0.10, −0.04, −0.03), and the pole terms
  reproduce the data to ≈ 10⁻³. With optimally truncated log expansions the remainder/signal at H = 10⁶ is 10⁻⁵ at
  (1.8, 1.8) and 3·10⁻⁴ at (0.5, 0.5); at points with a pole of E near s = 0 it stalls near 10⁻³ (asymptotic series).
- Two adversarial readings: the first found the domain error (B9), the second the missing poles at |zw| = p (B12),
  the reporting overstatement (B13), and confirmed a, b_r (to 6 digits against Cauchy-integral Taylor coefficients),
  E(0), E′(0), the residues and H/(r+1).
- **Under RH** (assumption, ROADMAP §2.16; corrected after the third reading, ERRATA B16): the "full log expansion" is a
  divergent asymptotic series (Φ_r has a finite radius at 0; 1/Γ(κ+1−j) grows like (j−1)!), so "the remainder after the
  full expansion is O(H^{−1/2+ε})" is not meaningful. What RH gives: the s = 0 contribution can be kept as an exact
  Hankel integral, the contour moved to Re s = −1/2 + ε, and M_r(H) = H/(r+1) + P_r(H) + (Hankel integral) +
  (explicit terms from poles of E in −1/2 < Re s < 0) + O_ε(H^{−1/2+ε}).

## 6. Literature (as far as checked; not a novelty claim)

Twin case κ = 1: classical (above). A non-integer secondary term (log H)^{1/2} for singular series of sums of two
squares: David–Devin–Nam–Schlitt, arXiv:2105.05048, Thm 1.2 (opened by a model reader). Integer-κ analogues for
divisor-function singular series via the same Dirichlet series in h: Conrey–Keating (as reported). The
two-parameter family 𝔖(z, w; h), the exponent κ = (1 − z)(1 − w), the constant E(0) and the p-adic terms: not
found in the sources checked by model readers.

## 7. What is missing before this is a theorem

Done (8 Dec): (i) the proof written out (§4A); (iii) adversarial readings of it (fourth and fifth); (v) the local algebra in
Lean. Remaining: (ii′) the cited standard results read in the sources: the Riesz-mean Perron formula, the zero-free region
of ζ and |log ζ(1 + s)| ≪ log log(|t| + 3) in it (Montgomery–Vaughan Thm 6.7, from memory), the convexity/functional-equation
bounds for ζ near Re s = 0; (iv) a literature check and a reading by a human specialist.
