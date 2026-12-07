# A formula for averages of a two-parameter singular series: for review

*Standalone extract. Notation: Ω(n) = number of prime factors with multiplicity; v_p = p-adic valuation; E_p(z) = (1 − 1/p)/(1 − z/p) is the mean of z^{v_p(n)}; E_p(z, w; h) the mean over n of z^{v_p(n)} w^{v_p(n+h)}.*

### 2.4 Two variables: the joint law and the spectral singular series

**The local factors.** For a prime p and h ≠ 0, let E_p(z, w; h) be the mean over n of
z^{v_p(n)} w^{v_p(n+h)}, and E_p(z) = (1 − 1/p)/(1 − z/p) the mean of z^{v_p(n)}. With q = 1/p and
k = v_p(h), counting the cases v_p(n) < k, = k, > k:

  E_p(z, w; h) = (1 − q) [ Σ_{a<k} (qzw)^a + (qzw)^k ( (p−2)/(p−1) + (1−q)/(p−1) · w/(1 − w/p) )
                           + w^k (qz)^{k+1}/(1 − qz) ].

(Derivation: for a = k ≥ 0 write n = p^k u, h = p^k v with p ∤ u, v; then v_p(u + v) = j ≥ 1 with
probability (1 − q)/(p^{j−1}(p − 1)) and = 0 with probability (p − 2)/(p − 1).) Checked against
enumeration mod p^K within its error budget (claim T4(a)); `lib/spectrum.py:local_pair_closed`.

**The spectral singular series.** 𝔖(z, w; h) = ∏_p E_p(z, w; h)/(E_p(z) E_p(w)). For p ∤ h the factor is
1 − κ/p² + O(p^{−3}), κ = (1 − z)(1 − w) (not 1 + O(|zw|/p²), which wrongly vanishes at the origin; ERRATA B8),
so the product converges absolutely for |z|, |w| < 2. Its values:

- 𝔖(z, 1; h) = 𝔖(1, w; h) = 1 (setting w = 1 forgets n + h); T4(d).
- 𝔖(0, 0; h) is the Hardy–Littlewood singular series of the pair (n, n + h): 2C₂ ∏_{p|h, p>2}(p−1)/(p−2)
  for even h, 0 for odd h. T4(c) checks this against the classical closed form for h = 2, 4, 6, 30
  (two routes, identical truncation; quote only with the tail bound 1/(P − 2) in log).
- In general it interpolates, as a function of (z, w), between "no correlation" (on the lines z = 1,
  w = 1) and the prime-pair constant (at the origin).


### 2.7 Averages over the shift: the spectral singular series in the variable h

*Added 7 Dec 2026, second session block (after Reichardt restated the goal; KNOWLEDGE F4). Derivation
sketch by Claude, numerically scouted (claim T7); not read by anyone else.*

Route 1 below averages over the shift h, because that is where parity is already broken (Matomäki–
Radziwiłł–Tao; round A4). The main term of any averaged joint law is the Cesàro mean of 𝔖(z, w; h) over
h, so that comes first.

**Local facts** (from the closed form of §2.4; write f_p(k) = E_p(z, w; h)/(E_p(z)E_p(w)) for v_p(h) = k):
- Averaging over h makes n and n + h independent at p: Σ_k P(v_p(h) = k) f_p(k) = 1. Hence the mean value
  of 𝔖(z, w; h) over h is 1 (Gallagher's theorem at (0, 0)).
- f_p(1) = 1 + (1 − z)(1 − w)/p + O(1/p²), and every f_p(k), k ≥ 1, has the same first-order term.
- f_p(∞) := lim_k f_p(k) = (1 − z/p)(1 − w/p)/((1 − 1/p)(1 − zw/p)) (h divisible by a high power of p:
  then v_p(n + h) = v_p(n)).

**The Dirichlet series in h.** With κ = (1 − z)(1 − w),

  D(s) = Σ_h 𝔖(z, w; h) h^{−s} = ζ(s) ζ(s + 1)^κ E(s),

where E(s) has an Euler product that converges absolutely near s = 0 (after the factor (1 − p^{−s}) of
ζ(s) and (1 − p^{−1−s})^κ of ζ(s+1)^κ are taken out, the remaining terms are O(p^{−2+2|Re s|})), and

  E(0) = ∏_p (1 − 1/p)^{κ−1} (1 − z/p)(1 − w/p)/(1 − zw/p).

**The second-order term.** M(H) = Σ_{h≤H}(1 − h/H) 𝔖(z, w; h) = (1/2πi)∫ D(s) H^s ds/(s(s + 1)). The pole
at s = 1 gives H/2. At s = 0, ζ(0) = −½ and ζ(s+1)^κ ~ s^{−κ}, and the Hankel integral gives

  **M(H) = H/2 − E(0)/(2Γ(1 + κ)) · (log H)^κ + O((log H)^{κ−1}),   κ = (1 − z)(1 − w),   for |zw| < 2.**

**Domain (ERRATA B9; found by the adversarial reading).** For |zw| > p the local factor f_p(k) grows like
(zw/p)^k (gaps h divisible by a high power of p weight pairs by (zw)^{v_p(h)}); the p = 2 Euler factor of
D(s) then has poles at s = log₂(zw/2) + 2πim/log 2, which give M(H) − H/2 ≍ H^{log₂|zw| − 1}, and E(0) has
poles at zw = 2 and zw = 3. Checked here: at (1.8, 1.8) M − H/2 = −76, −371, −1855, −9313 for H = 10³…10⁶
(growth exponent 0.70 per decade against log₂ 3.24 − 1 = 0.696); at (1.5, 1.5) the predicted a has the
wrong sign; at (1.3, 1.3) (|zw| = 1.69) the formula holds. So the formula is a statement for |zw| < 2;
beyond, the 2-adic (and from |zw| = 3 the 3-adic) residue terms must be added. The reading confirmed the
full expansion (a, b, E(0), E′(0)/E(0), the error term) for |zw| < 2.

**The complete formula on |z|, |w| < 2 (7 Dec, thirteenth block, after B9).** The closed form gives, exactly for
every k ≥ 0, f_p(k) = α₀ + α₁·(zw/p)^k (`lib/spectrum.py: local_alphas`, unit-tested), so the p-part of D is
F_p(s) = α₀/(1 − p^{−s}) + α₁/(1 − (zw/p)p^{−s}). Hence, for Riesz weights of order r ∈ {1, 2},

  Σ_{h≤H}(1 − h/H)^r 𝔖(z, w; h) = H/(r+1) + Σ_{p < |zw|} Σ_m (α₁/log p) D^{(p)}(s_m) K_r(s_m) H^{s_m}
                                   + a (log H)^κ + b_r (log H)^{κ−1} + O((log H)^{κ−2}),

with s_m = log_p(zw) − 1 + 2πim/log p (p ∈ {2, 3} since |zw| < 4), D^{(p)}(s) = ζ(s)(1 − p^{−s}) ζ(s+1)^κ
(1 − p^{−1−s})^κ E^{(p)}(s), K_1(s) = 1/(s(s+1)), K_2(s) = 2/(s(s+1)(s+2)); a as before, b_r with
K_r′(0)/K_r(0) = −1, −3/2 in place of "−1"; E(0) and E′(0)/E(0) by analytic continuation of the closed forms
(the earlier code summed a series that diverges for |zw| > 2). Poles with Re s_m < 0 (|zw| < p) contribute
H^{Re s_m} → 0 and are dropped; zw ∈ {2, 3} (double poles) is excluded. **Numerics (T13, r = 2, nothing
fitted, H ≤ 10⁶):** remainder/signal ≤ 3·10⁻³ at (1.8, 1.8) (zw = 3.24, 2- and 3-adic terms; remainder
0.01–0.08 against −6844), (1.5, 1.5), (1.2, 1.9), (0.5, 0.5), shrinking in H as the next term should. With
r = 1 the pole series converges too slowly (terms ~ m^{−1.5}) for a clean numerical test. Status: derived,
numerically supported, unproved; the derivation of the pole terms has not been read by anyone else.

It is the Selberg–Delange method again, now in the shift variable h. Checks: at (z, w) = (0, 0), κ = 1 and
E(0) = 1, giving −½ log H, the classical second-order term of the Cesàro mean of the twin singular series
(confirmed by round A4: Σ_{k≤x}(x−k)𝔖(k) = ½x² − ½x log x + ½(1 − γ − log 2π)x + E(x), Goldston 1990,
Friedlander–Goldston 1995, Montgomery–Soundararajan 2004; seen by A4 partly second-hand). On the lines z = 1 or w = 1,
κ = 0 and 𝔖 ≡ 1, and the formula gives M(H) = H/2 − ½, which is exact up to O(1/H).

**Status.** Derivation sketch, unproved: the continuation of E(s) to the left of 0 and the
Selberg–Delange contour in h need writing out (standard, since 𝔖 is an explicit multiplicative function
of h up to the p = 2 factor; the zero-free region needed is that of ζ near Re s = 1, through ζ(s+1)).
**Numerics (T7, full, after the tail fix F5; read with F6):** for seven points (z, w), H up to 10⁶, a
3-term fit of M(H) − H/2 with free coefficients. What the data can and cannot say:
- the exponent κ is *resolved* (residual at least ×2.7 worse with κ ± 0.1) only at κ = 0.25 and κ = 0.5;
  there the fitted leading coefficient is within 0.1% of the prediction and stable to 0.3–0.6% across
  H-windows. That is the one sharp numerical test of §2.7;
- at κ ≈ 1 (including the known case at the origin) the fit cannot exclude κ + 0.1; at κ = 2.25 and
  κ = −0.4 it cannot resolve the exponent at all (window spread 5% and 9%), so the near-agreement of the
  coefficient there is not evidence;
- the size of the tested term is small: M(H) − H/2 runs from 0.07 (κ = −0.4) to 70 (κ = 2.25), while M
  itself is ~H/2. At the origin, where the formula is classical, the next term is also checked: M(H) − H/2 + ½ log H =
−0.7078 at H = 10⁵ against the published constant ½(1 − γ − log 2π) = −0.70755. (Before the fix, the
first version of this paragraph reported 1.5–2.5% agreement and an ill-conditioned κ < 0; both were
artefacts of an uncompleted tail, F5.)

**Novelty** (round A4 and the adversarial reading, model searches, not a novelty check): a non-integer
secondary term of this kind is **known**: David–Devin–Nam–Schlitt (arXiv:2105.05048, Thm 1.2, opened by the
reader) prove a √(log H) term (κ = ½) for averaged singular series attached to sums of two squares, by the
same method. Not found: the two-variable family 𝔖(z, w; h), its κ = (1−z)(1−w), the constant E(0). Closest: Conrey–Keating (moments of ζ and
divisor correlations), same Perron-in-h method for integer-k divisor singular series. A4's suggested
cross-check: §2.7 is the off-diagonal part of the short-interval variance of z^{Ω}, predicting a variance
∝ (log X)^κ − (log H)^κ, which should match Gorodetsky–Rodgers' conjecture for d_z (derived there from
function fields); not yet checked.

**The second coefficient, derived (7 Dec, third block).** Expanding the Hankel integral one step further,
with Φ(s) = ζ(s)(sζ(s+1))^κ E(s)/(s+1), ζ′(0)/ζ(0) = log 2π and sζ(s+1) = 1 + γs + …:

  M(H) = H/2 + a (log H)^κ + b (log H)^{κ−1} + O((log H)^{κ−2}),
  a = −E(0)/(2Γ(1+κ)),   b = −(E(0)/(2Γ(κ))) [log 2π + κγ − 1 + E′(0)/E(0)],
  E′(0)/E(0) = Σ_p log p [κ/(p − 1) − Σ_{k≥0}(f_p(∞) − f_p(k))/f_p(∞)]   (terms O(log p/p²)).

At the origin every Euler factor of E has log-derivative 0 at s = 0 (checked by hand: the factor is
[(p² − 2p) + p·p^{−s}](1 − p^{−1−s})/(p − 1)², and its log-derivative at 0 is −log p/(p−1) + log p/(p−1)),
so b = ½(1 − γ − log 2π): **exactly the published constant**. That checks the derivation, not the
numerics. **Test with both coefficients imposed** (T7, full, nothing fitted): the remainder
(M − H/2 − a L^κ − b L^{κ−1})·L^{2−κ}, L = log H, levels off over H = 10³…10⁶ at all seven points, e.g.
−0.600, −0.588, −0.602, −0.602, −0.601 at κ = 2.25 (untestable by the earlier fit), while the same with b
replaced by 1.2b drifts by a factor 5–30 more (spread ratio ≤ 0.18). At κ = −0.4 the remainder is
~10⁻⁴, at the floor of the truncation error: consistent, weak.

**What it is, and is not.** A statement about singular series: the main-term structure of the h-averaged
joint law. It is exactly the kind of theorem ulamnd and [P] proved for polynomials, and it is probably
provable in weeks. It does not break parity. Its role in route 1 is to make the *main term* of every
averaged statement exact, so that the error terms (where parity lives) can be measured against it.

