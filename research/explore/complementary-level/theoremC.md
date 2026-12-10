# Theorem C: ordinary level + twisted level > 1 forces primes (fixed ν, no Bombieri)

*Exploration note, 2026-12-11. The argument was proposed by Gemini (Google) in a discussion with Reichardt, pasted
on 11 Dec (input archived in `research/inputs/2026-12-11-gemini-theoremC.md`). It was re-derived and written out
here by the session agent (Claude). Proved on paper; read by nobody yet; to be refereed (rule 15). It is not in any
document until then.*

## Statement

Setting: a_n ≥ 0 with A(x) = x and g(d) = 1/d, as in Ford 2005 and the Zenodo paper.
- R(ν): Σ_{d≤x^ν} |A_d(x) − x/d| ≪_B x(log x)^{−B} for all B.
- H(D, η): Σ_{d≤D} |Σ_{n≤x, d|n} μ(n)a_n| ≤ η(x) for all large x. The case d = 1 is the global sum.

**Theorem C.** Let 0 ≤ a_n ≤ C, let ν, α ∈ (0,1) be fixed with ν + α > 1, and assume:
- R(ν), with a saving of (log x)^{−8} or better;
- H(x^α, η) with η(t) ≪ t(log t)^{−5} at every scale t.

Then S₁(x) = Σ_{n≤x} a_nΛ(n) ∼ x.

This is the case k = 1 of Ford's question in the regime α + ν > 1, which he calls open [Ford 2005, p. 4]: (1.3) holds
there, so it cannot fail. Our published Proposition B (Bombieri regime) follows, except for the size of the error:
B assumed only η = o(x/log x).

## Proof

Fix θ with 1 − α < θ < ν, and put U = x^θ.

**0. Reduction.** Since 0 ≤ a_n ≤ C, Σ_{n≤x} a_nΛ(n) = Σ_{n≤x} a_nμ²(n)Λ(n) + O(√x log x). On squarefree n,
Λ(n) = −Σ_{d|n} μ(d) log d (valid for n > 1; both sides vanish at n = 1).

**1. Pointwise identity.** For m | n: μ²(n)μ(n/m) = μ(m)μ(n).
- If n is not squarefree, both sides are 0.
- If n is squarefree, (m, n/m) = 1, so μ(n) = μ(m)μ(n/m), hence μ(n/m) = μ(m)μ(n).

[Lean: `moebius_sq_mul_div`.]

**2. Hyperbola split.** Write d = n/m and split at d ≤ U and d > U (equivalently m < n/U):

  Σ_{n≤x} a_nμ²(n)Λ(n) = −Σ_{d≤U} μ(d)log d·Σ_{n≤x, d|n} a_nμ²(n) − Σ_{m<x/U} μ(m)·Σ_{mU<n≤x, m|n} a_nμ(n)log(n/m)
                        =: −F(a) − G(a).

The second term uses step 1: μ²(n)μ(d) = μ(m)μ(n) for d = n/m. Note that m < n/U if and only if n > mU, and that
log d = log(n/m).

**3. F (small d) by R(ν).** Expand μ²(n) = Σ_{k²|n} μ(k) and truncate at K = (log x)⁶.
- *Tail k > K.* Bounded by C·log x·Σ_{k>K} Σ_{n≤x, k²|n} τ(n) ≪ x(log x)²·Σ_{k>K} τ(k²)/k² ≪ x(log x)^{O(1)}/K. With
  the divisor-sum bound Σ_{n≤x, k²|n} τ(n) ≪ (x/k²)τ(k²)log x this is ≪ x(log x)^{−1}. [To check: the exponent; if
  needed take K = (log x)^{10}.]
- *Head k ≤ K.* The inner sum is Σ_{n≤x, q|n} a_n with q = lcm(d, k²) ≤ UK² < x^ν for large x. Each q arises from at
  most K² pairs (d, k), with d squarefree. R(ν) replaces a_n by 1 at a cost of
  ≪ log x·K²·Σ_{q≤x^ν} |A_q(x) − x/q| ≪ x(log x)^{13−B}.
- So F(a) = F(1) + o(x), provided R(ν) holds with B > 13 (or B > 13 for the chosen K; Ford's R(ν) holds for all B).

**4. G (large d) by H.** Put M_m(t) = Σ_{n≤t, m|n} a_nμ(n). Partial summation gives, for each m,

  Σ_{mU<n≤x, m|n} a_nμ(n)log(n/m) = log(x/m)·M_m(x) − log U·M_m(mU) − ∫_{mU}^x M_m(t) dt/t.

- *(i) Endpoint term.* m < x/U = x^{1−θ} < x^α, so Σ_m log(x/m)|M_m(x)| ≤ log x·η(x).
- *(ii) Integral term.* Exchange the sum and the integral: ∫_U^x (Σ_{m<t/U} μ(m)M_m(t)) dt/t. For t ∈ [U, x],
  t/U ≤ t^α, because t^{1−α} ≤ x^{1−α} < x^θ = U. So the integrand is ≤ η(t)/t, and the integral is
  ≪ ∫_U^x (log t)^{−5} dt ≪ x(log x)^{−5}.
- *(iii) Boundary term.* log U·Σ_{m<x/U} |M_m(mU)|.
  - For m ≤ (log x)², bound trivially by C·mU each; the total is ≪ x^θ(log x)⁴ = o(x).
  - For larger m, put δ = (log x)^{−2} and group m into blocks [M, (1+δ)M). Replacing M_m(mU) by M_m(MU) changes it by
    at most C(δU + 1). The total over all m < x/U is ≪ log x·(δx + x/U) = o(x).
  - On each block, with T = MU, the condition m ≤ (1+δ)M ≤ T^α holds, because M < x^{1−θ} gives M^{1−α}(1+δ) < x^{(1−θ)(1−α)}(1+δ),
    and (1−θ)(1−α) < θα (equivalent to θ + α > 1), so this is < x^{θα} = U^α for large x. So H at scale T gives ≤ η(T) ≤ x(log x)^{−5} per block.
  - There are O(δ^{−1}log x) = O((log x)³) blocks, so the total is ≪ log x·(log x)³·x(log x)^{−5} = x/log x.
- So G(a) = o(x).

**5. Conclusion.** The sequence a ≡ 1 satisfies H(x^α, x·exp(−c√log x)) (μ in progressions 0 mod m, m ≤ x^α < x,
from the PNT with Rankin, as in the Zenodo paper, Theorem A′). So G(1) = o(x) as well. Hence

  S₁(a) = −F(a) − G(a) + O(√x log x) = −F(1) + o(x) = S₁(1) + G(1) + o(x) = θ(x) + o(x) ∼ x. ∎

## Points to check

- (3) The divisor-sum tail bound and the multiplicity K² of (d, k) ↦ q. R(ν) as defined sums over *all* d ≤ x^ν,
  including non-squarefree ones; that is needed, because q = lcm(d, k²) is not squarefree.
- (4iii) The block inequality m ≤ T^α, written out with exponents.
- The level of the H-hypothesis needed (η ≪ t(log t)^{−5}) versus Ford's (log x)^{−B} for all B.
- Whether the argument extends to k ≥ 2. Λ_k is supported on non-squarefree n with positive weight, so step 0 fails
  as written.

## Consequences (if it survives refereeing)

- The complementary-level pattern becomes a theorem on the sufficiency side: α + ν > 1 forces primes, for every fixed
  ν, for bounded sequences.
- The published Zenodo paper's Remark ("Status and credit": "with R(ν) for one fixed ν only, Bombieri's
  parametrisation is not available, and the question remains open") is superseded. This is a material statement in
  a published paper: report it to Reichardt, who decides on a Zenodo v2.
- What remains open is the converse: fixed ν and α < 1 − ν, with complete removal of the primes. That is our next
  project (ROADMAP §2.39).
- Novelty: very likely known to experts or easy for them. It is the standard hyperbola method; Aquila's Thm 6
  [preprint] claims a quantitative form. Ford, however, wrote "remains open". No claim without a literature check.
