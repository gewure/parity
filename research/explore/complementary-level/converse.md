# The converse (ν + α < 1): prime removal under ordinary and twisted level data, single-prime ansatz

*Exploration note, 2026-12-11. Session agent (Claude), on Reichardt's instruction to start the converse.
Result: the direction is closed. Our construction is weaker than what an unrefereed 2026 preprint already claims.*

## Setting

As in Ford 2005 and Theorem C: 0 ≤ a_n ≤ 2, ordinary data R(ν), and Möbius-twisted data H(x^α), including the
global sum d = 1. Theorem C says ν + α > 1 forces the primes. The converse asks: for fixed ν and α < 1 − ν, can a
sequence remove all of the primes, or a fixed fraction of them?

## The single-prime ansatz [ours; sketch]

Take a_n = 1 + λ(n)(1 − M(n)), with M(n) = Σ_{p|n} t_p v(t_p), t_p = log p/log x, and v ≥ 0 smooth and supported in
(α, 1 − ν).

- **Ordinary level ν.** λ(n)M(n) = −Σ_p t_p v(t_p)·λ(n/p)·1[p | n] is a prime weight convolved with λ.
  - For d ≤ x^ν and p ∤ d, the inner sum is λ(d)·L(x/(pd)) with x/(pd) ≥ x^ε, since p ≤ x^{1−ν−ε}.
  - For p | d it is λ(d/p)·L(x/d).
  - The PNT for λ gives the saving, and the λ·1 part is the same as in Selberg's example.
- **Twisted level α.** μ(n)(a_n − 1) = μ(n)²(1 − M(n)). For d ≤ x^α every prime in M exceeds d, so the main terms
  are (x/d)·c_d·(1 − ∫v), with relative errors of size exp(−c√log x) (Mertens with the PNT error, v smooth). With
  ∫v = 1 they vanish, d = 1 included.
- **Primes.** For p > x^{1−ν}, t_p is outside the support of v, so M(p) = 0 and a_p = 0.
- **Height.** 0 ≤ a_n ≤ 2 holds if and only if 0 ≤ M(n) ≤ 2 for all n. Since Σ_{p|n} t_p ≤ 1, this is the knapsack
  condition Σ_i t_i v(t_i) ≤ 2 for every multiset {t_i} ⊂ (α, 1 − ν) with Σ t_i ≤ 1.

So **complete removal holds in this ansatz iff V(ν, α) := max{∫v : v ≥ 0, knapsack} ≥ 1**. For V < 1 the same
construction, scaled, removes a fraction V/(2 − V) of the primes.

- The constant v ≡ 2 gives V ≥ 2(1 − ν − α). So **ν + α ≤ ½ gives complete removal** [ours, sketch].
- Near the line the knapsack forces small values. For ν = 0.5, α = 0.49, pairs are admissible and force w ≤ 1, so
  V ≤ log(0.5/0.49) ≈ 0.02.

## Numerics (DATA)

Script: `scripts/removal_lp.py`, cutting-plane LP on a grid of step 1/100; command `python3 removal_lp.py 100`
(under a minute). Values of V:

| ν \ α | 0.05 | 0.1 | 0.2 | 0.3 | 0.4 | 0.5 | 0.6 |
|---|---|---|---|---|---|---|---|
| 0.1 | 1.68 | 1.58 | 1.42 | 1.30 | 1.20 | 1.14 | 0.78 |
| 0.2 | 1.48 | 1.38 | 1.18 | 1.06 | 0.96 | 0.91 | 0.55 |
| 0.3 | 1.28 | 1.18 | 0.98 | 0.79 | 0.70 | 0.64 | 0.28 |
| 0.4 | 1.08 | 0.98 | 0.78 | 0.61 | 0.38 | 0.33 | — |
| 0.5 | 0.88 | 0.78 | 0.58 | 0.43 | 0.20 | — | — |

The grid discretisation error has not been estimated, so these values carry no verdict beyond the clear cases.

## Comparison with the literature, and verdict

- **The partial converse is known in this form.** Aquila (hexagon:2611.01251, unrefereed) uses
  a_n = 1 + (h/2)λ(n)(1 − M(n)) with the same M, and gets a deficit h/2 [preprint]. Our LP only optimises v.
- **Complete removal: the preprint claims much more.** It claims height below 2 for twisted exponents below 0.13 at
  ordinary level ½, with twisted equidistribution in all residue classes. Our ansatz never reaches V ≥ 1 at ν = ½.
  It also claims that the least height needed for complete removal near the line grows like h^{−1+o(1)}
  [preprint].
- **Verdict.** In this direction our work reproduces or falls short of claims already in print, so it is closed.
  For the map: the converse at bounded height is a quantitative question (how many primes can be removed, at which
  height), studied in [Aq26]; complete removal is easy far from the line (ν + α ≤ ½) [ours, sketch]. No paper.
- **Does not affect** Theorem C or the Zenodo paper.
