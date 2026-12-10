# Theorem C: ordinary level + twisted level > 1 forces primes (fixed ν, no Bombieri)

*Exploration note, 2026-12-11, revision 2.*

- **Origin.** The argument was proposed by Gemini (Google) in a discussion with Reichardt, pasted on 11 Dec (input
  archived in `research/inputs/2026-12-11-gemini-theoremC.md`). It was re-derived and written out by the session agent
  (Claude).
- **Reading.** Read by one fresh AI referee (`reviews/2026-12-11-theoremC-adversarial-a46f3fb.md`), whose findings are
  applied here.
- **Status.** Proved on paper, read by one AI referee, not by a human.
- **Novelty.** Not claimed: the literature check (rule 12) is still owed.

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
- *Tail k > K.* Bounded by C·log x·Σ_{d≤U}·#{n ≤ x : d | n, k² | n} summed over k > K, which is
  ≤ C·log x·Σ_{k>K} Σ_{n≤x, k²|n} τ(n) ≪ x(log x)²·Σ_{k>K} τ(k²)/k² ≪ x(log x)^{O(1)}/K = O(x/log x) for K = (log x)^6.
  (Checked by the reader.)
- *Head k ≤ K.* The inner sum is Σ_{n≤x, q|n} a_n with q = lcm(d, k²) ≤ UK² < x^ν for large x.
  - Multiplicity. Given q and a squarefree k with k² | q, the squarefree d with lcm(d, k²) = q is determined up to the
    factors of k. So each q arises from at most Σ_{k≤K} 2^{ω(k)} ≪ K log K pairs (d, k), not K² (correction from the
    reading).
  - R(ν) replaces a_n by 1 at a cost of ≪ log x·K log K·Σ_{q≤x^ν} |A_q(x) − x/q| ≪ x(log x)^{8−B+o(1)}.
- For a ≡ 1 the inner count is ⌊x/q⌋, not x/q. Passing between them costs O(UK log x) = o(x) in total.
- So F(a) = F(1) + o(x) as soon as R(ν) saves more than (log x)^{8} (K = (log x)^6). A smaller K gives a smaller
  requirement; any saving better than (log x)^{−3} can be reached by optimising K.

**4. G (large d) by H.** Put M_m(t) = Σ_{n≤t, m|n} a_nμ(n). Partial summation gives, for each m,

  Σ_{mU<n≤x, m|n} a_nμ(n)log(n/m) = log(x/m)·M_m(x) − log U·M_m(mU) − ∫_{mU}^x M_m(t) dt/t.

- *(i) Endpoint term.* m < x/U = x^{1−θ} < x^α, so Σ_m log(x/m)|M_m(x)| ≤ log x·η(x).
- *(ii) Integral term.* (Here and in (iii), any saving η(t) ≪ t(log t)^{−2−ε} suffices; the reader checked this.)
-  Exchange the sum and the integral: ∫_U^x (Σ_{m<t/U} μ(m)M_m(t)) dt/t. For t ∈ [U, x],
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

  S₁(a) = −F(a) − G(a) + O(√x log x) = −F(1) + o(x) = S₁(1) + G(1) + o(x) = ψ(x) + o(x) ∼ x. ∎

## Points to check

- (3) The divisor-sum tail bound and the multiplicity K² of (d, k) ↦ q. R(ν) as defined sums over *all* d ≤ x^ν,
  including non-squarefree ones; that is needed, because q = lcm(d, k²) is not squarefree.
- (4iii) The block inequality m ≤ T^α, written out with exponents.
- The level of the H-hypothesis needed (η ≪ t(log t)^{−5}) versus Ford's (log x)^{−B} for all B.
- k ≥ 2. The reader sketches an extension: split Λ_k = Σ μ(d) log^k(n/d) at d ≤ U. Our own estimate of the
  non-squarefree n with Ω(n) ≤ k, weighted by Λ_k, is of the size of the main term up to log log factors, not
  O(x(log x)^{k−2}) as the reader suggests. So the extension needs a different treatment of non-squarefree n. Open;
  not claimed.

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

## Revision 2 notes (2026-12-11)

Applied from the reading:
- the multiplicity K log K (not K²), so the stated (log x)^{−8} saving suffices;
- the ⌊x/q⌋ step;
- ψ for θ;
- the tail written out;
- the Hooley saving needed is better than (log t)^{−2}.

Not applied:
- the reader's claim that k ≥ 2 follows with O(x(log x)^{k−2}) loss. We doubt it (see "Points to check").

Unused hypothesis: a_n ≥ 0. Boundedness, 0 ≤ a_n ≤ C, is used; Ford's question does not require it.

## Novelty (2026-12-11, A31)

There are earlier theorems of the same "two levels sum to more than 1" shape, for specific sequences:
- Pan, Chinese Ann. Math. 3 (1982) 555–560, for Goldbach (title only);
- Murty–Vatwani 2017, for twins: EH for primes at x^θ plus twisted equidistribution at x^{1−θ};
- Huang–Li, arXiv:2005.03811, for Goldbach.

Theorem C is the version for general bounded sequences in Ford's abstract setting, with one fixed ν. It generalises
their mechanism; it is not independent of it. Together with "probably easy for an expert" (the first reading), this
settles the status: a clean observation, not a new idea. Theorem C may be cited only as "the abstract form of the
Pan/Murty–Vatwani/Huang–Li mechanism".
