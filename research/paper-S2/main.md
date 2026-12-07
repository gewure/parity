# Averages of a two-parameter singular series over the shift

*Working draft, 7 Dec 2026. Written by Claude (claude-opus-5-5) in a session directed by J. Reichardt.
**Status: proof OUTLINE, not a proof.** The derivation of §3–§4 has been read once adversarially in an earlier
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

**Conjecture-theorem S2** (outline of proof in §4). Let |z|, |w| < 2, zw ∉ {2, 3}, κ = (1 − z)(1 − w), r ∈ {1, 2},
K_r(s) = r!/(s(s+1)⋯(s+r)). For every J ≥ 0, as H → ∞,

  Σ_{h≤H} (1 − h/H)^r 𝔖(z, w; h) = H/(r+1) + P_r(H) + Σ_{j=0}^{J} c_{r,j} (log H)^{κ−j} + O_J((log H)^{Re κ − J − 1}),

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
   the zero of e_p, if any, is excluded by α₀ ≠ 0 (α₀ = (1 − 1/p)/((1 − zw/p)E_p(z)E_p(w)) ≠ 0).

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
5′. **Hankel remainder (8 Dec, as in Selberg–Delange).** Truncate the vertical integrals at height T = exp(√log H) and
   take the left contour Re s = −c/log T near s = 0 (inside the zero-free region of ζ(s+1)). The part beyond height T
   is ≪ T^{−1/2−r+ε}(log T)^{C} H^{σ_max}·(residue bookkeeping) and the part on the left contour is
   ≪ H^{−c/log T} T^{C} = exp(−c√log H + C√log H·…) ; choosing c, T as in Tenenbaum's proof gives
   O(exp(−c′√log H)), which is o((log H)^{Re κ−J−1}) for every J. *To be checked against Tenenbaum's statement
   (not read here) and written with explicit constants.*
5. **The Hankel loop** gives Σ_j Φ_r^{(j)}(0)/j! · (1/2πi)∫_ℋ s^{j−κ−1} H^s ds = Σ_j Φ_r^{(j)}(0)/(j! Γ(κ+1−j)) (log H)^{κ−j}
   (Hankel's formula), the remaining contour contributes O(exp(−c√log H)) after optimising the cut, as in
   Selberg–Delange.
6. **The coefficients.** Φ_r(0) = ζ(0) E(0) = −E(0)/2 (since s ζ(s+1) → 1), and
   Φ_r′(0)/Φ_r(0) = ζ′(0)/ζ(0) + κγ + E′(0)/E(0) + (sK_r)′(0) = log 2π + κγ + E′(0)/E(0) + (sK_r)′(0), with
   E′(0)/E(0) = Σ_p log p [κ/(p − 1) + α₁/(α₀(1 − zw/p))].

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
  oscillation of ±0.10 to 10⁻³ (ERRATA B13).
- Two adversarial readings: the first found the domain error (B9), the second the missing poles at |zw| = p (B12),
  the reporting overstatement (B13), and confirmed a, b_r (to 6 digits against Cauchy-integral Taylor coefficients),
  E(0), E′(0), the residues and H/(r+1).
- **Under RH** (assumption, ROADMAP §2.16): the zeros of ζ(s+1) lie on Re s = −1/2, the contour can be taken to
  Re s = −1/2 + ε, and the remainder after the full log expansion improves from exp(−c√log H) to O_ε(H^{−1/2+ε}),
  modulo the poles of E with −1/2 < Re s < 0, which then become explicit secondary terms.

## 6. Literature (as far as checked; not a novelty claim)

Twin case κ = 1: classical (above). A non-integer secondary term (log H)^{1/2} for singular series of sums of two
squares: David–Devin–Nam–Schlitt, arXiv:2105.05048, Thm 1.2 (opened by a model reader). Integer-κ analogues for
divisor-function singular series via the same Dirichlet series in h: Conrey–Keating (as reported). The
two-parameter family 𝔖(z, w; h), the exponent κ = (1 − z)(1 − w), the constant E(0) and the p-adic terms: not
found in the sources checked by model readers.

## 7. What is missing before this is a theorem

(i) steps 2, 4, 5 written out with all estimates; (ii) a reading of Tenenbaum's Selberg–Delange theorem with its
hypotheses checked against Φ_r; (iii) a second adversarial reading of the full proof; (iv) a literature check by a
person; (v) the formalisable parts (§3, the α-decomposition, the factorisation identities) in Lean.
