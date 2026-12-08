# A22: Pintz's mechanism for λ(p+d) = −1, why it cannot pin d, and the smallest statement that would

*Literature round and analysis, 8 Dec 2026. Model sub-agent (claude-opus-5-5) briefed by the session (so not independent
of it; R38). Nobody else has read this report. Prompt: `prompts/06-literature-round.md`. Small numerical checks
only (seconds; the scripts are in the appendix, because this round was allowed to write this file only).*

**Status marks.** **read (model)**: I opened the PDF from arXiv (`curl`, `pdftotext -layout`) and saw the statement;
page or line given. **abstract only**. **secondary**: quoted in a source I read. **memory**: flagged where used and
not to be cited. Nothing here is "read (human)". Everything marked **ours** is a derivation by this agent. Nobody has
read it, it is not proved in the sense of AGENTS.md rule 1, and nobody has checked whether it is new (rule 12).

**Sources opened (read (model)):**
- **[P]** J. Pintz, *An approximation to the twin prime conjecture and the parity phenomenon*, arXiv:1004.1065v1
  (7 Apr 2010), the whole paper (18 pp.). Published in Indag. Math. (N.S.) 26 (2015) 883–896 (data from the
  reference lists of [LT] and [TT]; the published version was not opened).
- **[GGPY]** Goldston–Graham–Pintz–Yıldırım, *Small gaps between almost primes, the parity problem, and some
  conjectures of Erdős on consecutive integers*, arXiv:0803.2636v1, pp. 1–5.
- **[M]** J. Maynard, *Small gaps between primes*, arXiv:1311.4600: §1 (pp. 1–3), Props. 4.1–4.3 (pp. 7–9), and
  (8.16)–(8.17).
- **[TT]** Tao–Teräväinen, *The Hardy–Littlewood–Chowla conjecture in the presence of a Siegel zero*,
  arXiv:2109.06291, Cor. 1.8 and the text after it (pp. 4–5).
- **[LT]** Lichtman–Teräväinen, arXiv:2111.08912, pp. 1–3: only the sentence that cites [P].
- Huang–Li, arXiv:2005.03811 (cites [P] in the bibliography only); Pintz arXiv:1305.6289 and arXiv:1407.2213
  (searched for "Liouville" and "parity", no hits).
- **Abstract only:** Banks–Freiberg–Turnage-Butterbaugh, *Consecutive primes in tuples*, arXiv:1311.7003
  (Acta Arith. 167 (2015)).

**Citation search for [P].** Semantic Scholar, 8 Dec 2026, 10 citing items: [LT], [TT], Huang–Li, Murty–Vatwani
(JNT 2017), Pintz's own sequel, a 2026 diagonal-EH paper (arXiv:2607.09110, not opened), and two items not
identified further. Two web searches found nothing else. None of these improves |d| ≤ 16 or 0.729 (Q5).

---

## Q1. The mechanism, step by step

**Answer in one paragraph.** Pintz takes a GPY sieve weight a_n ≥ 0 attached to an admissible tuple n + H and adds one
extra position n + r with r ∉ H. Two averages are computable:
- the weighted proportion of primes in the tuple, via Bombieri–Vinogradov;
- the weighted proportion of n with λ(n+r) = −1, which is exactly 1/2. This holds because λ is equidistributed in
  progressions (a BV theorem for λ), so it does not correlate with a Type I sieve weight.

If (number of primes in n+H) + 1[λ(n+r) = −1] has weighted mean > 1, then some n has this integer ≥ 2. Then either
two members of n+H are prime (two primes at distance ≤ diam H, and the second prime *is* an odd almost prime,
Ω = 1), or one member p = n+h_i is prime and λ(p + (r − h_i)) = −1.

The odd number of prime factors comes from two places:
1. a free half: λ averages to zero against Type I weights;
2. the other prime itself.

Neither of them knows *which* member of the tuple is prime. The output is a disjunction over the positions, and that
disjunction is the only way parity information enters.

### The objects ([P] §3, pp. 6–10)
- **Weights (3.1)–(3.2):**
  - Λ_R(n; H, l) = (1/(k+l)!) Σ_{d | P_H(n), d ≤ R} μ(d) (log R/d)^{k+l}, with P_H(n) = ∏(n + h_i).
  - a_n = (Λ_R(n;H,0) + u(k+1)/log R · Λ_R(n;H,1))².

  These are the GPY weights (one-variable F, polynomial of degree 1 in the l-direction), with R = N^{(ϑ−ε)/2}.
- **Counting function (3.3)–(3.4):**
  - s(n) = Σ_{i≤k} χ_P(n+h_i) + χ_λ(n+r), where χ_λ = (1 − λ)/2 = 1[λ = −1].
  - S = (1/N)Σ_{n∼N} a_n s(n) and A = (1/N)Σ a_n.
- **The three inputs:**
  - **Lemma 1** (GPY Prop. 1, R ≤ N^{1/2−ε}) evaluates A: A ∼ B(1 + 2u + 2u²(k+1)/(k+2)), with
    B = S(H) log^k R/k! (3.18).
  - **Lemma 2** (GPY Prop. 2, needs level ϑ for primes, BV gives ϑ = 1/2) evaluates the prime part:
    S_P ∼ B k(ϑ−ε)/2 · (2/(k+1) + 6u/(k+2) + 6u²(k+1)/((k+2)(k+3))) (3.19).
  - **Lemmas 3–4** are the λ input. Lemma 3 is λ in progressions to level 1/2: "Its proof runs completely
    analogously to Theorem 4 of Vaughan [Vau] which is the analogous assertion for the Möbius function" (p. 8).
    Lemma 4 then gives Σ a_n λ(n+r) ≪ N(log N)^{−A} for every r ≤ N (3.11). Its proof (3.12)–(3.16) is a pure
    Type I interchange: open the square, sum λ over n in the residue classes mod [d,e] ≤ R², apply (2.2). So
    **S_λ ∼ A/2** (3.20). Pintz: "it is (unlike the case of primes) a simple consequence of the analogue of the
    Bombieri–Vinogradov theorem" (p. 8).
- **The decisive inequality (3.21)–(3.22):** S > A ⟺ S_P > A/2 ⟺
  kϑ(2/(k+1) + 6u/(k+2) + 6u²(k+1)/((k+2)(k+3))) > 1 + 2u + 2u²(k+1)/(k+2).
  At ϑ = 1/2 and k = 6, (3.23) holds iff u > 4/7. **Checked (script A):** the u² terms cancel and 3L − R =
  u/4 − 1/7, with root 4/7.
- **Pintz's remark (p. 11):** with u = 0 (pure Selberg weights, no l = 1 term) "we are not able to prove any
  unconditional result, even for arbitrarily large value of k".

### The positivity (pigeonhole) step, precisely
- a_n ≥ 0 and S − A = (1/N)Σ a_n (s(n) − 1) > 0, so some n ∼ N has s(n) ≥ 2, because s is integer-valued.
- s(n) ≥ 2 means one of two things (p. 7):
  - (i) two primes n+h_i, n+h_j; or
  - (ii) a prime n+h_i together with λ(n+r) = −1, where r ≠ h_i.
- **Theorem 3 (p. 3)** applies this with H₀ = {0,4,6,10,12,16} and r = 8:
  - in case (ii), d = r − h_i ∈ {8, 4, 2, −2, −4, −8};
  - in case (i), p and p + (h_j − h_i) are both prime, so λ(p + d) = −1 with d = h_j − h_i ≤ 16. The second prime
    supplies the oddness.
  - Hence Theorem 1 (some even 0 < |d| ≤ 16), and Theorem 1′ (|d| ∈ {2,4,8}, or liminf (p_{n+1} − p_n) ≤ 16).
- **Why r ∉ H in Theorem 3.** If r = h_i, a single prime n + h_i gives χ_P + χ_λ = 2 by itself, and the conclusion
  is empty. In Theorems 4/6 Pintz puts r = h_j inside H, removes j from the prime count, and sieves it to be an
  almost prime. That is (4.5), with (k−1)ϑ in place of kϑ, and it gives Ω(p+d) = b odd with P⁻(p+d) > p^c
  (Theorem 2, |d| ≤ 30; k = 9, u > 1.1, (4.6), checked).

### Why this does not break the parity barrier for a prescribed member
- **What is known: the marginals.**
  - the weighted prime mass of each position (Lemma 2, equal for all positions by symmetry);
  - the weighted λ mass of position r (= A/2, Lemma 4).
- **What is not known: the joint masses** Σ a_n χ_P(n+h_i) χ_λ(n+r). These are correlations of primes with λ
  at a fixed shift, i.e. K0/K1-type quantities.
- **How the method gets by.** It never evaluates them. It uses only the elementary inequality x₁ + … + x_k + z − 1 ≤
  Σ_{i<j} x_i x_j + Σ_i x_i z for 0/1 variables (ours, the form of the pigeonhole used in Q4). So the total joint
  mass over all branches is bounded below, and nothing is said about any single branch. This is how parity
  information is obtained for "one member" and never for a prescribed one.
- **In the language of the crank check:** the only left-half-plane input is λ's cancellation in progressions
  (Lemma 3: Siegel–Walfisz plus large sieve, i.e. zero-free regions of Dirichlet L-functions at z = −1, weighted
  by Type I sieve weights).
- **Our reformulation of the size of the λ term:** the λ term contributes exactly half the weight mass, so it is
  worth a doubling of the level of distribution. "Prime + λ = −1" at level ϑ has the same numerical criterion as
  "two primes" at level 2ϑ:
  - Pintz: S_P/A > 1/2. In Maynard's normalisation this is ϑ M_k/2 > 1/2, i.e. ϑ M_k > 1.
  - Two primes: ϑ M_k/2 > 1.
  - Check: Pintz's k = 2 GPY ratio is 1/0.72302 = 1.38310, which equals the degree-1 polynomial value of M_2 that
    script B computes independently (1.383095). The two routes agree.
- **The tuple k = 1 (a single position, r = 2) would give K0 directly.** It needs ϑ M_1 > 1. But M_1 = 1:
  J/I = (∫F)²/∫F² ≤ 1 by Cauchy–Schwarz, with equality for constant F; scripts A and B both give θ₀ = 1.0000.
  So the method gives K0 iff ϑ > 1. EH (ϑ = 1 − ε) misses by exactly the boundary. **This is the quantitative
  content of Pintz's EH sentence (Q3):** for a single prescribed shift, the criterion is Selberg's prime/sieve-mass
  ratio ϑ/2 against the free λ half 1/2, i.e. the parity limit itself.

### GGPY's contrast (read (model), pp. 2–5)
- GGPY's "Basic Theorem": in any admissible triple of linear forms a_i x + b_i, two forms are E₂ infinitely often.
- They pin the value (Ω(x) = Ω(x+1) = A) by *designing the forms so that every branch of the pigeonhole yields the
  target*, using multiplicativity of the exponent pattern under multiplication by fixed constants.
- Their words: the parity problem is "not bypassed but overcome" (p. 3). That is the template used in Q4(c).

---

## Q2. The conditional Theorem 7 (level > 0.729, |d| ≤ 2, d = ±1 allowed)

- **Hypotheses ([P] §2, pp. 3–4).** Two hypotheses, both at level ϑ:
  - (2.1) for primes;
  - **(2.2), the same for λ:** Σ_{q ≤ N^{ϑ−ε}} max_{y≤N} max_a |Σ_{n≤y, n≡a (q)} λ(n)| ≪ N/(log N)^A.

  (2.2) is "an unproved condition" for ϑ > 1/2 (p. 8). The two hypotheses are separate. A λ-EH is not implied by
  EH for primes. Any statement of the form "under EH" must name both.
- **What changes.** Only the number k in (3.22): a larger ϑ allows a smaller k. Theorem 5 gives C1(0.729) = 2,
  C1(0.616) = 3, C1(0.554) = 4, C1(0.515) = 5.
- **Theorem 7 (p. 4).** With k = 2 and H₂ = {0,2}, Pintz takes r = 1 (r ∉ H, 0 < r < h_k). Then:
  - case (ii) gives d = r − h_i ∈ {1, −1};
  - case (i) gives twins, so λ(p+2) = −1.

  Hence |d| ≤ 2, and d = ±1 is possible. In that case p ± 1 is even, and the statement is about λ((p±1)/2) up to
  a sign.
- **Pintz's Remark, p. 4.** "Apart from the first case ϑ = 0.729 we can assume r to be even." With r = 4 the same
  k = 2 argument gives, under ϑ > 0.729 (ours, immediate): **λ(p+2) = −1 i.o. or λ(p+4) = −1 i.o.** Both branches
  are at even shifts, and d = 2 is carried by two of the three branches:
  - twins;
  - (p = n+2, λ(n+4) = −1).

  The only competitor is (p = n, λ(n+4) = −1). This is the starting point of Q4. Corollary 1 ([P] p. 6) is the
  same idea with H = {0, 2d}, r = d.
- **Remark B (p. 5).** Under ϑ > 0.729: TPC, or λ(p+d) = −1 with |d| = 1 infinitely often.
- **Where 0.729 comes from.** It is the smallest ϑ for which (3.22) with k = 2 has a solution u, i.e. the minimum
  over u of R(u)/(2L(u)) for the GPY weights. **DATA (script A).** Minimising (3.22) as printed gives:
  - k = 2: θ₀ = 0.7230 at u = 0.426. Further k = 3: 0.6126, k = 4: 0.5516, k = 5: 0.5126, k = 6: 0.4855
    (k = 6 is below 1/2, so unconditional, as in Theorem 3).
  - Pintz's printed values (0.729, 0.616, 0.554, 0.515) are slightly larger. So are his Theorem 6 values against
    (4.5): 0.924, 0.739, 0.643, 0.584, 0.544, 0.516 printed, against 0.9189, 0.7355, 0.6408, 0.5826, 0.5431,
    0.5144 computed.
  - His theorems therefore hold as stated, conservatively. The source of the small excess is not stated (possibly
    rounding in the discriminant calculation he describes on p. 10). Not an erratum to his paper. (Minor internal
    inconsistency: (5.7) writes ϑ > 0.927 where Remarks C–D have 0.924.)
- **Bottleneck in structural terms.** At k = 2 the prime mass per position is ϑM_2/4 with M_2 < 2. One needs two
  positions' worth of prime mass to beat the missing half. At k = 1 this would need ϑ > 1 (Q1). So the "four shifts
  to one" collapse of ROADMAP §2.32 is the step from k = 2 (possible at ϑ > 0.72) to k = 1 (impossible at any
  ϑ ≤ 1).

---

## Q3. Why d cannot be prescribed, and what an extra ingredient must supply

**Pintz, p. 3 (quoted exactly):**
> "For ϑ > 0.729 we can prove (see Theorem 7) the existence of infinitely many pairs n1, n2 with |n1 − n2| ≤ 2,
> n1 ∈ P, λ(n2) = −1. However, even assuming the Elliott–Halberstam conjecture we cannot prove the existence of
> infinitely many primes p with λ(p + d) = −1 for even a single a priori given d."

**Reading.** This is a statement about the reach of the method, not an impossibility theorem. The quantitative reason
is the k = 1 computation in Q1 (ϑ > 1 needed).

**A fake that survives for every prescribed d (ours, a heuristic in the Selberg/Bombieri sense, not a theorem).** The
right fakes for tuple methods reweight the measure on n and keep the prime indicators 0/1. This follows Polymath8b's
gap-2 obstruction, where the weight 1 − λ(n)λ(n+2) blocks gap 2 (ROADMAP route A, A4; not re-read this round).

For a prescribed d, take w(n) = ∏_i (1 − λ(n+h_i)λ(n+h_i+d)) / normaliser.
- It is ≥ 0.
- It vanishes whenever some n+h_i is prime with λ(n+h_i+d) = −1.
- Expanded, every non-constant term is a product of λ's at distinct shifts, possibly times χ_P. Conjecturally
  (Chowla, and Chowla twisted by primes) these are invisible to Type I averages. So Lemmas 1, 2 and 4 hold
  for w·a_n as for a_n, while d never occurs.
- Pintz's inequality still holds in the fake world. It is satisfied by the other branches.

So no argument that uses only these inputs and the pigeonhole can pin d. An extra ingredient must break the symmetry
between branches.

**What an extra ingredient must provide (exact form, ours).** Write the branch masses for a tuple H and an extra
position r:
- T_{ij} = Σ a_n x_i x_j (two primes);
- U_i = Σ a_n x_i z (prime at h_i, λ(n+r) = −1);
- here x_i = χ_P(n+h_i) and z = χ_λ(n+r).

Pintz proves Σ_{i<j} T_{ij} + Σ_i U_i ≥ (S − A)·N =: margin > 0. To pin d = 2, one of the following suffices:
- (E1) a **lower bound** U_i > 0 or T_{ij} > 0 for a branch that yields d = 2. This is K0 itself, weighted.
- (E2) an **upper bound** on the total mass of the branches that do *not* yield d = 2, strictly below the margin.
  For example, with H = {0,2} and r = 4 the competitor is U_0 = Σ a_n χ_P(n) χ_λ(n+4).
- (E3) a **comparability** U_0 ≤ K·(T_{01} + U_2) for some fixed K < ∞ (any K works; the margin does the rest).

All three are joint statements about primes and λ at a fixed shift, i.e. parity statements. The fake above violates
each of them while matching every Type I input.

**Is any known result of this kind?**
- **Pinning the sign at a prescribed shift:**
  - **[TT] Cor. 1.8(iii) (read (model), p. 4):** if a Siegel zero exists, then E_{|h|<p≤x} λ(p+h) ≪ 1/log^{1/10} η for
    a range of x. Here η is the quality of the zero. [TT] add that this proves Σ_{p≤x} λ(p+h) = o(π(x)) "for
    infinitely many x under the existence of infinitely many Siegel zeros (of arbitrarily high quality)". So under
    infinitely many Siegel zeros, both signs of λ(p+2) occur for a positive proportion of p. Conditional, on a
    hypothesis believed false.
  - **LWW26 Thm 2 (A21):** for μ (hence λ when μ ≠ 0), unconditional but in an unrefereed preprint.
  - Nothing else found.
- **Mass not concentrated on one member:**
  - **[P] §5 (5.16)–(5.22) (read (model)):** a positive proportion of almost-prime k-tuples (P⁻(n+h_i) > N^c for all
    i) contain one prime and another member with λ = −1. There is no control of positions. This is a statement
    about tuples, not shifts.
  - **[M] Thm 1.2 (read (model)):** a positive proportion of m-subsets of any large set A are prime m-tuples
    infinitely often. Again set-level, the analogue of Pintz's density bound d(D₀) ≥ 2/273 (5.12). Checked by
    script A from (5.11): k = 6 gives 1/136.5 = 2/273, and k = 2..5 give 1/12, 1/30, 1/52, 1/95, as printed (5.13).
  - **Banks–Freiberg–Turnage-Butterbaugh (abstract only):** consecutive primes inside Maynard tuples. That controls
    which primes are consecutive, not which member is prime.
  - **I found no result that bounds the share of Pintz's mass carried by one branch.**

---

## Q4. The smallest new statement that would give λ(p+2) = −1 i.o. (ours; no reader; novelty unchecked)

Three candidates, in increasing order of interest.

**(a) A one-sided density at another shift (E2 for H = {0,2}, r = 4).**
- Write c for the a_n-weighted proportion of primes n with λ(n+4) = −1.
- From Σ(T₀₁ + U₀ + U₂) ≥ S_P + A/2 − A and U₀ ≤ c·S_P/2: K0 follows once c < 2 − 2/(ϑM_2).
- At ϑ → 1 (EH for primes and λ) this is **c < 0.5569** with Maynard weights (0.5540 with Pintz's GPY weights).
  Script B; M_2 = 1.385933.
- The expected value is c = 1/2. The Type I limit is c = 1: the fake weight 1 − λ(n+4) is 2 on every prime with
  λ(p+4) = −1, so it puts all the weighted prime mass there.
- So the statement needs a parity break of almost the full size, at shift 4 instead of 2. **A parity problem in
  disguise; no gain.**

**(b) Comparability, E3 (H = {0,2}, r = 4, ϑ > 0.7215 for primes and λ).**
- Hypothesis: Σ a_n χ_P(n)χ_λ(n+4) ≤ K·Σ a_n [χ_P(n)χ_P(n+2) + χ_P(n+2)χ_λ(n+4)] for some K < ∞. Then K0
  follows.
- It is a ratio statement ("d = 4 does not carry all the mass").
- The fake of Q3 with d = 2 makes the right-hand side zero, so the hypothesis fails in the fake. **Parity in
  disguise.**
- No known mechanism, such as an involution exchanging the two branches, exists for primes.

**(c) Pinning the λ branches by multiplicativity (the GGPY design trick).** This is the most concrete output of the
round.
- **Setup.** Replace shifts by the linear forms L_i(m) = s_i m − 2 (i = 1..k), with distinct **odd** s_i and
  **λ(s_i) = +1**, for example s ∈ {1, 9, 15, 21, 25}. Put the λ position at m itself.
- **Every λ branch now gives d = 2.** If p = s_i m − 2 is prime and λ(m) = −1, then
  λ(p+2) = λ(s_i m) = λ(s_i)λ(m) = −1. Complete multiplicativity carries the sign through.
- **Admissibility.** Take m odd and m ≡ 0 mod every odd prime ℓ: then s_i m − 2 ≡ −2 ≢ 0 (mod ℓ), and
  s_i m − 2 is odd.
- **The λ input.** It is Σ a_m λ(m) over residue classes mod [d,e]·W, i.e. Pintz's Lemma 3/(2.2). The classes are
  reduced, because ℓ | m forces ℓ ∤ L_i(m).
- **Derived disjunction (not proved here).** Pintz's inequality, with Maynard's weights for linear forms (k = 5,
  M_5 > 2, unconditional at level 1/2) or GPY (k = 6), would give the unconditional disjunction:

  > **(D)** For distinct odd s_1, …, s_5 with λ(s_i) = +1: either λ(p+2) = −1 for infinitely many primes p, or for
  > some i ≠ j both s_i m − 2 and s_j m − 2 are prime for infinitely many m.
- **Variants.**
  - With λ(s_i) = −1 (for example odd primes), the same argument gives (D′): λ(p+2) = +1 i.o., or prime pairs.
  - Under level ϑ > 0.7215 for primes and λ, k = 2 suffices. Take s = {1, 9}: **K0, or p and 9p + 16 are both
    prime infinitely often.**
- **What (D) does not do.**
  - It does not break parity. The competitor branch, two primes in the system, is the "prime pair" alternative.
  - It is consistent with the fake world where λ(p+2) = +1 for all p: there, the pairs must occur.
  - Its contrapositive, "¬K0 ⇒ every such 5-system contains prime pairs i.o.", has the flavour of
    "Siegel zero ⇒ twins".
  - Compared with Pintz's Theorem 1′, the λ branch is pinned to d = 2 exactly. The price is a less structured
    alternative branch.
- **Dependencies, each to be read before (D) goes anywhere:**
  - [M] states Prop. 4.1 for shifts and remarks (p. 2) that "our method gives results for simultaneously prime
    values of linear functions" a_i n + b_i. A precise linear-forms statement must be located and read (GGPY's
    Basic Theorem cites such a result, GGPY [10], not opened).
  - Lemma 4 for Maynard's multidimensional weights. It is routine-looking: the same Type I interchange with
    |λ_d| ≪ (log R)^k. Not checked.
  - **Rule 12 applies:** this disjunction may well be in the literature (the GGPY trick is 2008).

**The smallest statement (E2 for system (c)).** With s = {1, 9} at level ϑ → 1 for primes and λ:
- **Mechanism.** On pair configurations the weight is exactly λ_{1,1}², because both forms are primes > R. So the
  competitor mass is an *unweighted* count of prime pairs.
- **Hypothesis U(κ):** #{p ≤ x : p and 9p + 16 prime} ≤ κ · (Hardy–Littlewood prediction) · (1 + o(1)).
- **Threshold.** U(κ) with κ < κ* implies K0, where κ* is the supremum over F of the margin divided by the
  Hardy–Littlewood pair mass (ϑ/2)²(∫F)²/I(F).
- **Numbers (DATA, script C, lower bounds for κ*):**
  - κ* ≥ 1.822 (polynomial F, degree ≤ 10);
  - κ* ≥ 1.773 (piecewise-constant F, 80×80 grid);
  - at the M_2-optimal F alone, κ = 1.629 suffices.
  - The top eigenvalue of (J − bbᵀ) relative to I is 0.9904 < 1, which is equivalent to κ* < 2 for the
    polynomial family.
  - At ϑ = 0.99, 0.95, 0.90: κ* ≈ 1.749, 1.558, 1.331.
- **Comparison with the sieve limit.**
  - The Type I sieve (Selberg upper bound for the dimension-1 set {9p+16}) at level ϑ gives κ = 2/ϑ (memory, the
    standard Selberg constant; to be read).
  - The fake weight 1 − λ(9p+16) shows that 2 is the parity limit for Type I upper bounds.
  - The truth is expected to be κ = 1.
- **Verdict on U(κ).** It is a parity problem in disguise, but a quantitatively small one: an upper bound for one
  prime-pair pattern about 10% below the Type I limit at level 1. The numerics suggest κ* stays below 2 and creeps
  towards it as the degree grows. That is what the parity principle requires; otherwise EH would give K0 through a
  Type I sieve. **This is a passed consistency test, not evidence for anything** (rule 5).
- **Comparison with the literature.** Upper bounds below the Type I constant at level 1/2 exist: Wu's 3.3996 for
  twins, against Selberg's 4 at BV level (A21; via Chen's switching, i.e. bilinear input). None below the parity
  limit 2 is known for any prime pair.

**Honest summary of Q4.**
- The smallest new statements are E2/E3 for a pinned system.
- In system (c) every λ branch already gives d = 2. The obstruction is then concentrated in a single upper bound
  on prime pairs, U(κ) with κ ≈ 1.8, at level 1, plus a λ-EH.
- Every candidate fails the map's fake test, as it must (P1). What (c) gains is a *location*: the parity defect is
  moved from a sign at a fixed shift into a sub-parity-limit *upper* bound for a prime pair.
- Unconditionally (k = 5, level 1/2) the margin is tiny: ϑM_5/2 − 1/2 ≈ 0.0003 with Maynard's exact
  M_5 ≥ 1417255/708216. An E2 bound there would need a far stronger pair bound. Not computed.

---

## Q5. Has anyone improved |d| ≤ 16 or 0.729?

**In the literature: nothing found.** The 10 citing items above and two web searches turned up no Maynard-weight
version of [P]. **Current best known (refereed or published): Pintz's own constants** (|d| ≤ 16; 0 < d ≤ 18;
|d| ≤ 30 for the almost-prime version; ϑ > 0.729 for |d| ≤ 2).

**Ours (derivation, no reader). What Maynard's weights give at once, if Lemma 4 holds for them.** The criterion
becomes ϑ M_k > 1 (Q1).
- **Unconditional, k = 5:**
  - [M] Prop. 4.3(1) proves M_5 > 2 in exact arithmetic (M_5 ≥ 1417255/708216 ≈ 2.0012, (8.17), read (model)).
    Script B independently gives M_5 ≥ 2.0059 (degree ≤ 4).
  - So H₅ = {0,4,6,10,12} with r = 8 gives: **some even 0 < |d| ≤ 12 with λ(p+d) = −1 i.o.** Also: |d| ∈ {2,4,8}
    or liminf gaps ≤ 12; and d(D₀) ≥ 1/95 by (5.11) with k = 5.
  - This is the same numerical fact as Maynard's "gaps ≤ 12 under EH" (Thm 1.4): the λ term is a doubling of the
    level.
- **Almost-prime version (Pintz's Theorem 2 analogue).** The criterion is ϑ M_k (k−1)/k > 1.
  - Symmetric polynomial F: k = 8 needs ϑ > 0.4872 (script B), so H₈ = {0,2,6,8,12,18,20,26} gives |d| ≤ 26.
  - Against Pintz's 30. An asymmetric F, exploiting the excluded position, may do better. Not tried.
- **Conditional (Theorem 7):** ϑ > 1/M_2 = 0.7215, against 0.729 printed and 0.7230 from Pintz's own (3.22).
  Negligible.
- **Not checked:** Polymath8b's enlarged supports (ε-trick, GEH) for the λ version.
- **None of this reaches a prescribed d.** k = 1 remains ϑ > 1.

---

## What a referee would ask that we have not looked at
1. The precise linear-forms version of GPY/Maynard (GGPY [10]; Maynard's remark p. 2; Maynard *Dense clusters*,
   not opened). (D) depends on it.
2. Lemma 4 for Maynard's weights, written out.
3. Murty–Vatwani (JNT 2017) cites [P]. Their "shifted Möbius EH" is an E1-type joint hypothesis (A7 has it). Compare
   with U(κ).
4. The Selberg upper-bound constant 2/ϑ for {9p+16} at level ϑ, from a read source (memory here).
5. Whether κ* → 2 exactly as the degree → ∞ (a parity-tightness statement for this sieve problem).

## Do-not-claim items this round supports
- Do not say Pintz proves anything at a prescribed shift. Do not say his EH remark is an impossibility theorem.
- Do not quote |d| ≤ 12, |d| ≤ 26, 0.7215, (D) or U(κ) ⇒ K0 as results. They are model derivations, unread and
  novelty-unchecked.
- Do not describe U(κ) as "weaker than twins" without the qualifier "a sub-parity-limit upper bound". It fails the
  fake test.
- Do not cite κ* numerics as support for anything. They are a consistency check on the derivation (DATA).

---

## Appendix: scripts (run 8 Dec 2026, python3 + numpy/scipy, a few seconds each)

**Script A**: Pintz's thresholds from (3.22)/(4.5), the checks of (3.23)/(4.6), and the densities (5.11).
```python
import numpy as np; from fractions import Fraction as Fr; from scipy.optimize import minimize_scalar
def LR(k,u): return (2/(k+1)+6*u/(k+2)+6*u*u*(k+1)/((k+2)*(k+3)), 1+2*u+2*u*u*(k+1)/(k+2))
def thr(k,m): r=minimize_scalar(lambda u: LR(k,u)[1]/(m*LR(k,u)[0]),bounds=(-5,50),method='bounded'); return r.fun,r.x
for k in range(1,7): print('(3.22)',k,thr(k,k))       # 1.0000, .7230, .6126, .5516, .5126, .4855
for k in range(3,10): print('(4.5)',k,thr(k,k-1)[0])  # .9189 .7355 .6408 .5826 .5431 .5144 .4927
for k,m in [(6,3),(9,4)]:
    us=np.linspace(-2,3,6); print(np.roots(np.polyfit(us,[m*LR(k,x)[0]-LR(k,x)[1] for x in us],2)))  # 4/7, 1.1
for k,P,phi in [(6,30,8),(2,2,1),(3,6,2),(4,6,2),(5,30,8)]: print(k,1/(4*k+Fr(k*(k-1)*P,phi)))  # 2/273,1/12,1/30,1/52,1/95
```
**Script B**: lower bounds for Maynard's M_k (polynomial F of total degree ≤ D on the simplex; generalised eigenvalue).
```python
import itertools, numpy as np; from math import factorial as f; from scipy.linalg import eigh
def simplex(ex,e0=0):
    num=f(e0)
    for x in ex: num*=f(x)
    return num/f(sum(ex)+e0+len(ex))
def Mk(k,D):
    B=[a for a in itertools.product(range(D+1),repeat=k) if sum(a)<=D]; n=len(B)
    I=np.zeros((n,n)); J=np.zeros((n,n))
    for i,a in enumerate(B):
        for j,c in enumerate(B):
            I[i,j]=simplex([x+y for x,y in zip(a,c)])
            J[i,j]=sum(simplex([a[t]+c[t] for t in range(k) if t!=m],a[m]+c[m]+2)/((a[m]+1)*(c[m]+1)) for m in range(k))
    return max(eigh(J,I,eigvals_only=True))
# M_1=1.00000, M_2>=1.385933 (D=8), M_3>=1.64644 (6), M_4>=1.84531 (5), M_5>=2.00588 (4), M_6>=2.13541 (3)
# almost-prime criterion theta > k/((k-1)M_k): k=6 .5605 (D4), k=7 .5189 (D3), k=8 .4872 (D3), k=9 .4717 (D2)
```
**Script C**: κ* for system (c) at k = 2. Same I, J as script B with k = 2, D = 10, monomials t1^a t2^b; b_i = ∫F_i over
the simplex.
```python
# margin(F) = theta*M(F)/2 - 1/2 ; HL pair mass = (theta/2)^2 (int F)^2 / I(F)
# K0 follows from U(kappa) iff some F has  theta/2*J - I/2 - kappa*(theta^2/4)*b b^T  with positive top eigenvalue rel. I
# bisection on kappa: theta=1 -> 1.8219 (D=10), 1.7914 (D=6); theta=.99/.95/.90 -> 1.7487/1.5584/1.3306
# top eigenvalue of (J - b b^T) rel I at D=10: 0.990449 (< 1, i.e. kappa* < 2 in this family)
# piecewise-constant F on n x n squares inside the simplex: n=20,40,80 -> kappa* >= 1.6583, 1.7278, 1.7729
```
(Degree ≥ 12 in the monomial basis is numerically ill-conditioned: the Cholesky factorisation of I fails. Hence the
grid cross-check.)
