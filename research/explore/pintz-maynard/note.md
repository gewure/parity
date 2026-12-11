# Pintz's parity theorem with Maynard's sieve: λ(p + d) = −1 for some even 0 < |d| ≤ 12

*Exploration note, 2026-12-11, revision 2. Session agent (Claude), directed by Reichardt ("find something unknown and
interesting that can help the state of the art"). Proved on paper. Read by one fresh AI referee
(`reviews/2026-12-11-pintz-maynard-adversarial-36a1b18.md`): no fatal error; the gaps it found are closed below.
Novelty is not claimed until a literature check is done. The 12 citing works of Pintz's paper listed by OpenAlex were
screened: none applies Maynard weights to his problem.*

## Background

Pintz [P] (arXiv:1004.1065 v1 2010; Indag. Math. 26 (2015) 883–896):

- **Theorem 1.** There is an even d with 0 < |d| ≤ 16 such that λ(p + d) = −1 for infinitely many primes p.
- **Theorem 1′.** Either λ(p+d) = −1 i.o. for some |d| ∈ {2, 4, 8}, or lim inf (p_{n+1} − p_n) ≤ 16.
- **Theorem 1″.** The same with a positive even d ≤ 18.

All three follow from his Theorem 3, proved with GPY weights at the Bombieri–Vinogradov level:

> **Theorem 3.** Let H be an admissible 6-tuple and r ∉ H. Then for infinitely many n, either (i) n + H contains at
> least two primes, or (ii) n + h_i is prime for some i and λ(n + r) = −1.

His conditional Theorems 5/7 (level ϑ > ½, with λ also at level ϑ) give |d| ≤ C₃(ϑ). In particular they already give
|d| ≤ 12 when ϑ > 0.515 (k = 5). **Theorem A below is exactly the unconditional version of that case.** His printed
thresholds 0.729/0.616/0.554/0.515 are loose; his own (3.22) gives 0.7230/0.6126/0.5516/0.5126 (referee's
computation).

## The criterion with Maynard weights

**Proposition.** Let 0 < θ < ½ be an admissible level for the primes (Bombieri–Vinogradov: any θ < ½), for which λ
also satisfies a Bombieri–Vinogradov estimate (true for θ < ½). Let H be an admissible k-tuple with M_k > 1/θ, and
let r ∉ H be an integer. Then for infinitely many n, (i) or (ii) of Theorem 3 holds.

**Proof sketch.**
1. **Pointwise inequality.** For each n put f(n) = Σ_i 1_P(n + h_i) − (1 + λ(n+r))/2. If neither (i) nor (ii) holds
   at n, then f(n) ≤ 0:
   - with no prime in n + H, f(n) = −(1 + λ(n+r))/2 ≤ 0;
   - with exactly one prime, λ(n+r) = +1 (otherwise (ii) holds), so f(n) = 1 − 1 = 0.
   So it suffices to find weights w(n) ≥ 0 with Σ_{N<n≤2N} w(n)f(n) > 0 for all large N.
2. **Weights.** Take Maynard's weights [M, §2]:
   - w(n) = (Σ_{d_i | n+h_i ∀i} λ_{d_1,…,d_k})² for n ≡ ν₀ (mod W), with W = Π_{p≤log log log N} p;
   - λ_d supported on Π d_i < R = N^{θ/2−δ}, with (d_i, W) = 1 and the d_i pairwise coprime;
   - λ_d built from a smooth F supported on the simplex.
   Maynard's Proposition 4.1 [M] gives:
   - S₁ := Σ w(n) = (1 + o(1)) φ(W)^k N (log R)^k I_k(F) / W^{k+1};
   - S₂^{(m)} := Σ w(n)1_P(n+h_m) = (1 + o(1)) φ(W)^k N (log R)^{k+1} J_k^{(m)}(F) / (W^{k+1} log N).
   The second uses Bombieri–Vinogradov for the primes at level θ.
3. **The λ term is negligible.**
   - Expand: Σ w(n)λ(n+r) = Σ_{d,e} λ_d λ_e Σ_{n≡ν₀ (W), [d_i,e_i] | n+h_i} λ(n+r).
   - The inner sum runs over one residue class a modulo q = W·Π[d_i, e_i] ≤ W·R² < N^{θ−δ}.
   - **Classes with a common factor do occur.** For H = {0, 2, 6, 8, 12} and r = 4, every n in the sum has
     15 | n + 4, since ν₀ is fixed mod W and W contains 3 and 5. Write g = gcd(ν₀ + r, W): it depends only on ν₀ and
     W, not on the d, e. The d_i, e_i are coprime to W, and their primes exceed every prime factor of r − h_i (for
     large N those factors divide W). So n + r = g·m with m in a residue class coprime to q/g, and
     λ(n + r) = λ(g)λ(m) by complete multiplicativity. The sum is λ(g) times a sum of λ over one coprime class
     modulo q/g, whose expected main term is 0.
   - So |Σ w λ(n+r)| ≤ λ_max²·Σ_{q < N^{θ−δ}} τ_{3k}(q)·max_a |Σ_{m≤2N+r, m≡a (q)} λ(m) − (m ≤ N+r part)|. By
     Cauchy–Schwarz and Bombieri–Vinogradov for λ, this is ≪ N(log N)^{−A}, which is o(S₁). Pairs (d, e) that are
     not pairwise coprime give empty sums, and the (d, e) giving a fixed q are counted by τ_{3k}(q).
   - **Reference for BV for λ.** This is Pintz's Lemma 3 (his (2.2) at ϑ = ½). He states that its proof runs as in
     Vaughan's Theorem 4 for μ (J. London Math. Soc. (2) 10 (1975) 153–162).
4. **Conclusion.** Σ w f = S₂ − ½S₁ − ½Σ wλ(n+r), where S₂ = Σ_m S₂^{(m)}. For symmetric F,
   S₂/S₁ → (log R/log N)·k J_k/I_k = (θ/2 − δ)·k J_k/I_k. So Σ w f > 0 for large N as soon as
   (θ/2)·M_k > ½, i.e. M_k > 1/θ, choosing F near-optimal and δ small. This is Maynard's S₂ − ρS₁ with ρ = ½, and
   it matches Pintz's (3.21)–(3.23).
5. **Smooth F.** Proposition 4.1 of [M] needs a smooth F. The truncated polynomial is not smooth, so pass through
   Maynard's approximation argument (proof of his Proposition 4.2): smooth F can approach the polynomial's ratio as
   closely as we like. ∎

**Numerics (certified lower bounds).** Script `scripts/maynard_Mk.py`, run as `python3 maynard_Mk.py k deg`. It uses
Maynard's ansatz F = Σ a_{bc}(1 − P₁)^b P₂^c, exact rational integrals over the simplex, and a rational eigenvector,
so each printed value is a certified lower bound:
- M₅ ≥ 2.00274719 (deg 3), M₅ ≥ 2.00402717 (deg 5);
- M₄ ≥ 1.84394788 (deg 5);
- M₃ ≥ 1.64603920 (deg 6);
- M₂ ≥ 1.38593326 (deg 6).

**The load-bearing bound is Maynard's published M₅ ≥ 1417255/708216 ≈ 2.001162 ([M], eq. (8.17)).** The
referee's independent exact integration reproduces it exactly, and also reproduces our 2.002747194. Our values are
cross-checks. Pintz's weights depend on Σt_i only, and the best such weight gives 4k(k−1)/j²_{k−2} = 1.9653 < 2 at
k = 5 (j the first zero of J_{k−2}; referee's computation). So the gain from 16 to 12 genuinely comes from the
multidimensional weights.

## Consequences

Take θ just below ½. Then M₅ > 2 = 1/θ, so the Proposition holds with k = 5.

**Theorem A.** There is an even d with 0 < |d| ≤ 12 such that λ(p + d) = −1 for infinitely many primes p.

*Proof.* Take H = {0, 2, 6, 8, 12}, which is admissible (mod 3 the residues {0, 2, 0, 2, 0} miss 1; mod 5 the
residues {0, 2, 1, 3, 2} miss 4), and r = 4. For infinitely many n:
- in case (i), there are primes p < p′ in n + H with d = p′ − p ∈ (H − H)⁺ ⊂ [2, 12], and λ(p + d) = λ(p′) = −1;
- in case (ii), p = n + h_i is prime and λ(p + (r − h_i)) = −1 with r − h_i ∈ {4, 2, −2, −4, −8}.

So infinitely many primes p have λ(p + d) = −1 for some d in the finite set {±2, ±4, 6, 8, −8, 10, 12}, all even
with |d| ≤ 12. By pigeonhole, one fixed d works for infinitely many p. ∎

**Theorem A′.** Either λ(p + d) = −1 for infinitely many p for some d ∈ {2, 4, −2, −4, −8}, or
lim inf (p_{n+1} − p_n) ≤ 12. (Same H and r. Case (i) gives two primes within 12.)

**Theorem A″.** There is an even d with 0 < d ≤ 14 such that λ(p + d) = −1 for infinitely many p. With odd d allowed,
there is d with 0 < d ≤ 13. (H = {0, 2, 6, 8, 12} and r = 14, resp. r = 13, so that r − h_i > 0.)

**Conditional versions.** If the primes and λ have level θ, the Proposition holds as soon as M_k > 1/θ:
- k = 2 needs θ > 0.7216, and gives |d| ≤ 2 (H = {0, 2}, r = 1, d ∈ {±1, 2}); Pintz's own method gives 0.7230;
- k = 3 needs θ > 0.6075 (Pintz's method: 0.6126);
- k = 4 needs θ > 0.5424 (Pintz's method: 0.5516).

The conditional gains are small. The real content is Theorem A, which is unconditional.

The tuple and shift optimisation is in `scripts/tuple_search.py`; the conditional values of D still have to be
taken from it.

## Status and next steps

- **Ingredients.**
  - Maynard's Proposition 4.1 [M] is published; it holds at any level θ < ½ via Bombieri–Vinogradov.
  - Bombieri–Vinogradov for λ is standard (via Vaughan's identity). To be cited precisely.
  - The certified M_k bounds come from our own script.
- **Novelty.**
  - Pintz's 16 has stood since 2010 in the refereed literature, per the citation screen on OpenAlex.
  - The unrefereed 2026 preprints claim much more for μ(p+2), e.g. Lü–Wang–Wu arXiv:2610.20242. If they hold,
    Theorem A is superseded; in the refereed literature it would be an improvement until then.
  - Not checked, and the most likely places for a prior remark: Merikoski's Turku thesis (2021; it combines the
    Maynard–Tao and Chen sieves; download blocked); Polymath 8b; Banks–Freiberg–Maynard;
    Granville–Kane–Koukoulopoulos–Lemke Oliver; Pintz's papers after 2013.
  - Experts may regard it as a routine application of Maynard's sieve. A literature check (rule 12) is owed.
- **Possible further gains.**
  - Polymath's ε-enlarged simplex M_{4,ε} at θ = ½: if it exceeds 2, then |d| ≤ 8 with H = {0, 2, 6, 8}.
  - Pintz's Theorems 2/4 (almost primes with odd Ω and large least prime factor, |d| ≤ 30) under Maynard weights.
- **Lean.** Formalise the combinatorial deduction: the Proposition implies Theorems A, A′, A″, with admissibility
  checked by `decide`.

## References

- [M] J. Maynard, Small gaps between primes, Ann. of Math. 181 (2015), 383–413, arXiv:1311.4600.
- [P] J. Pintz, An approximation to the twin prime conjecture and the parity phenomenon, Indag. Math. 26 (2015),
  883–896, arXiv:1004.1065 (preprint 2010).


## Theorem B: odd Ω at a rough shift, |d| ≤ 26 (2026-12-11; sketch, not yet refereed)

Pintz's Theorem 2: for some odd b ≤ C and some d with 0 < |d| ≤ 30, infinitely many p have P⁻(p+d) > p^c and
Ω(p+d) = b. It came from a 9-tuple. The same idea works with the λ-position **inside** the tuple.

- **Criterion.** Fix an admissible k-tuple H and a position j. Use Maynard's weights restricted to n for which every
  n + h_i has no prime factor below n^c; Maynard's Proposition 4.2 bounds the loss as c → 0, and Ω(n+h_i) ≤ 1/c.
  Put f(n) = Σ_{i≠j} 1_P(n+h_i) − (1 + λ(n+h_j))/2.
  - If there is no prime among i ≠ j, or one prime with λ(n+h_j) = +1, then f(n) ≤ 0.
  - The other cases give either two primes, or a prime n + h_i with Ω(n+h_j) odd, n + h_j rough and Ω ≤ 1/c.
  - The sum Σ wλ(n+h_j) is o(S₁): [d_j, e_j] | n + h_j, so complete multiplicativity leaves a λ-sum over a
    progression, controlled by BV for λ.
  - So we need (θ/2)·Σ_{i≠j} J^{(i)}/I > ½. For symmetric F this is M_k > 2k/(k−1).
- **Numerics** (certified, `maynard_Mk.py k 2`):
  - M₆ ≥ 2.1156 < 2.4;
  - M₇ ≥ 2.2200 < 2.333;
  - **M₈ ≥ 2.30862 > 16/7 ≈ 2.2857.**
- **Theorem B.** There are C, c > 0, an odd b ≤ C and an even d with 0 < |d| ≤ 26 such that P⁻(p+d) > p^c and
  Ω(p+d) = b for infinitely many primes p. This uses H = {0,2,6,8,12,18,20,26}, the admissible 8-tuple of minimal
  diameter 26; Pintz had 30.
- **Theorem B′.** Either the conclusion of B holds with |d| ≤ 14, or lim inf (p_{n+1} − p_n) ≤ 26. Take j at h = 12,
  so the shifts are {12, 10, 6, 4, −6, −8, −14}; Pintz had 18 or 30.
- **To check.**
  - The margin is 0.023, so the roughness loss must be shown to be smaller. Maynard's argument makes it o(1) as
    c → 0.
  - Non-symmetric F could do better.
  - A fresh referee is needed.

## Update (2026-12-11): Theorem B improved to |d| ≤ 16

The Theorem B referee (`reviews/2026-12-11-pintz-maynard-theoremB-adversarial-60a6e67.md`) showed, by slicing at t_j = s,
that Σ_{i≠j}J^{(i)} ≤ M_{k−1}·I, with equality approached by F = G(t_{−j})·φ(t_j), φ supported in [0, η]. So the
in-tuple criterion is M_{k−1} > 2, and k = 6 works with H = {0,4,6,10,12,16}. The |d| ≤ 26 above is superseded by
|d| ≤ 16, with the dichotomy |d| ≤ 10 or gaps ≤ 16; see paper-pintz-maynard/main.tex. Roughness: Polymath 8b
Prop. 4.2 (not Maynard's Prop. 4.2).
