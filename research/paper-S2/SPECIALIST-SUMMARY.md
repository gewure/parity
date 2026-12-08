# Averages of a two-parameter singular series: summary for a specialist reader

*Draft, 8 Dec 2026, prepared by Claude (claude-opus-5-5) in a session directed by J. Reichardt. Accompanies `main.tex`
(the proof is its §3). Sixth reading (of main.tex) processed; not for circulation until Reichardt has read it. Produced with AI assistance throughout;
no human specialist has read the mathematics.*

## The object

For a prime p and z, w ∈ ℂ, let E_p(z) = (1 − 1/p)/(1 − z/p) be the mean of z^{v_p(n)}, and E_p(z, w; h) the mean over n of
z^{v_p(n)} w^{v_p(n+h)}. For |z|, |w| < 2 define

  𝔖(z, w; h) = ∏_p E_p(z, w; h) / (E_p(z) E_p(w)).

At (z, w) = (0, 0) this is the Hardy–Littlewood singular series of the pair (n, n + h); on the lines z = 1, w = 1 it is
identically 1. It is the main-term constant one would conjecture for Σ_{n≤x} z^{Ω(n)} w^{Ω(n+h)}.

## The claim

**Theorem S2.** Let |z|, |w| < 2, zw ∉ {2, 3}, κ = (1 − z)(1 − w), r ∈ {1, 2}. For every J ≥ 0,

  Σ_{h≤H} (1 − h/H)^r 𝔖(z, w; h) = H/(r+1) + P_r(H) + Σ_{j≤J} c_{r,j} (log H)^{κ−j} + O_{J,z,w,r}((log H)^{Re κ − J − 1}),

where c_{r,0} = −E(0)/(2Γ(1+κ)), E(0) = ∏_p (1 − 1/p)^{κ−1}(1 − z/p)(1 − w/p)/(1 − zw/p), the further c_{r,j} are the Taylor
coefficients of an explicit Φ_r(s) = ζ(s)(sζ(s+1))^κ E(s)·sK_r(s) divided by Γ(κ + 1 − j), and P_r(H) is an explicit sum of
oscillating terms H^{s} over the poles s = log_p(zw) − 1 + 2πim/log p of the factors p ∈ {2, 3} with p ≤ |zw|, zw ≠ p.

At (0, 0) it reduces to the known Σ_{h≤H}(1 − h/H)𝔖(h) = H/2 − ½ log H + ½(1 − γ − log 2π) + … (Goldston; Friedlander–
Goldston; Montgomery–Soundararajan). The mechanism: the local factor is exactly α₀ + α₁(zw/p)^{v_p(h)} with
α₁ = −κ(p² − zw)/((p − 1)²(p − zw)), so D(s) = Σ_h 𝔖(z, w; h)h^{−s} = ζ(s)ζ(s+1)^κ E(s), with E holomorphic in Re s > −1/2 apart
from the small-prime poles; the (log H)^κ terms come from the branch point of ζ(s+1)^κ at s = 0, one unit inside the
half-plane of absolute convergence.

## How it was checked

- **Lean 4 / Mathlib:** the local algebra (the decomposition f_p(k) = α₀ + α₁(zwq)^k and the local mean value
  α₀ + α₁(1 − q)/(1 − zwq²) = 1, q = 1/p) is formally verified. The rest is not formalised.
- **Numerics, nothing fitted** (`scripts/table.py`, table in main.tex §4): five points, κ from −1 to 0.64, H = 10⁴, 10⁵,
  10⁶, including points with pole terms and with poles on Re s = 0. At (0.5, 0.5) (J = 3) the remainder after the
  prediction falls from 5.3·10⁻⁵ to 1.2·10⁻⁶; near poles of E close to 0 it decreases slowly (J = 1 only). No error budget:
  the O-constant is not explicit. (An earlier version of the table was biased by a 6.4% error in the Euler-product tail;
  found by the sixth reader, corrected, ERRATA B23.)
- **Six adversarial readings by fresh model instances** (no human; the fifth: "proof complete modulo cited standard
  results"; the sixth, of main.tex: no fatal finding, references and table corrected): they found and we corrected a domain error (the
  formula fails for |zw| ≥ 2 without the pole terms), missing poles on Re s = 0, errors in the first contour argument (a
  fixed Hankel radius; a choice of cut that could swallow a pole; a circular definition), and reporting overstatements.
  All are recorded with the corrections (ERRATA B9, B12–B19, B21–B23).

## What has NOT been checked, and what we would ask a specialist

1. **The contour argument (main.tex §3).** Selberg–Delange's theorem does not apply as stated (the branch point is
   not at the abscissa of absolute convergence); the argument is written by hand with its tools. Is it complete?
2. **Cited estimates.** The cited results (Hardy–Riesz Thm 40; Montgomery–Vaughan Thms 6.6, 6.7; Whittaker–Watson §12.22;
   Lau–Wu Lemma 5, as quoted) were checked against the sources by an AI reader. Not checked in a source: the bound
   |χ(σ + it)| ≍ |t|^{1/2−σ} uniform for σ in a bounded interval (Stirling), used on the contour. Are they all used within
   their hypotheses?
3. **Novelty.** A (log H)^{1/2} secondary term is known for singular series attached to sums of two squares
   (David–Devin–Nam–Schlitt, arXiv:2105.05048); integer-κ analogues for divisor-function singular series appear in
   Conrey–Keating. Is the two-parameter family 𝔖(z, w; h), its exponent κ = (1 − z)(1 − w) or the p-adic terms known?
4. **Interest.** Is the statement worth writing up as a short paper, and in which form (e.g. only |zw| < 2, only r = 2)?

## What this is not

It says nothing about primes. It is a statement about averages of singular series, motivated by, but not bearing on, the
parity problem (the programme's context is in `research/ROADMAP.md`).
