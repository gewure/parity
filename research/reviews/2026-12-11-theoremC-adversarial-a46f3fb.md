adversarial reading by a fresh Claude agent of research/explore/complementary-level/theoremC.md at commit a46f3fb

*Reader: a Claude agent (Opus) with no session context. Inputs: `prompts/02-adversarial-reading.md`, the note
itself, K. Ford, "On Bombieri's asymptotic sieve", arXiv:math/0401215v1, pp. 1–5 (text extracted, and page 3
rendered as an image to check the absolute-value bars), and the published version from Ford's homepage
(`ford126.web.illinois.edu/wwwpapers/asymsieve.pdf`, grep only, to check that the "remains open" sentence is
unchanged). Nothing else in the repository was read. This is a reading by an AI instance, not by a human specialist.*

---

## 0. Ford's exact formulation (read for item (b))

- Setting (p. 1): a_n ≥ 0, A_d(x) = Σ_{n≤x, d|n} a_n = g(d)A(x) + r_d(x); R(ν): for every B > 0,
  Σ_{d≤x^ν} |r_d(x)| ≪_{ν,B} A(x)/log^B x.
- (1.3): S_k(x) = Σ_{n≤x} a_nΛ_k(n) ∼ kHA(x)(log x)^{k−1}; H = 1 when A(x) = x, g(d) = 1/d.
- Theorem 1 (p. 3): for each fixed ν there is (a_n) with R(ν), A(x) = x, g(d) = 1/d, for which (1.3) fails for
  **every k ≥ 1**. The sequences can be taken with a_n ∈ {0,1,2}. In the construction, 0 ≤ a_n ≤ 2 (2.3).
- Hooley's condition (p. 3, "something like"):
  Σ_{d≤x^α} |Σ_{n≤x, d|n} μ(n)a_n| ≪_B x(log x)^{−B} for all B > 0.
  I checked the rendered page: the absolute value **is** around the inner sum, and the right-hand side is x (so
  it is meant in the normalisation A(x) = x).
- p. 4: "The sequences we construct for the proof of Theorem 1 do satisfy this condition with arbitrary but
  fixed α < 1 − ν. The case α + ν > 1 remains open." The same sentence is in the published version.

The note's R(ν) and H(x^α, η) match Ford's definitions in his normalisation A(x) = x, g(d) = 1/d. Ford's
hypotheses ("for all B", at every large x) imply the note's quantitative ones (saving (log x)^{−8};
η(t) ≪ t(log t)^{−5} at every large scale t). The extra hypothesis in Theorem C is **0 ≤ a_n ≤ C**, which
Ford's question does not impose but which all his examples satisfy.

## 1. Statements against each other

- The title says "ordinary level + twisted level > 1 forces primes". The theorem is about S₁ for bounded
  sequences with A(x) = x, g = 1/d. That is consistent with the body. "Forces primes" means S₁(x) ∼ x, the
  k = 1 case of (1.3), and nothing about prime-producing sequences in general (sparse A(x), general g). See
  finding E4.
- "A(x) = x" taken literally is impossible for a step function. It must mean the normalisation r_d(x) :=
  A_d(x) − x/d. Expository (E1).
- The sentence "(1.3) holds there, so it cannot fail" overstates the scope slightly. Ford's open case covers
  every k and does not require boundedness. Theorem C covers k = 1 and bounded a_n (see (b)).
- "Our published Proposition B follows": I cannot check this. I was not given the Zenodo paper.

## 2. Re-derivation, step by step

**Admissible parameters.** θ ∈ (1 − α, ν) is non-empty exactly when α + ν > 1. Then x/U = x^{1−θ} < x^α, and
UK² = x^θ(log x)^{12} < x^ν for large x. Checked.

**Step 0.** The prime powers p^j with j ≥ 2 and p^j ≤ x contribute Σ log p ≪ √x, and with a_n ≤ C this is
O(√x), which is better than the stated O(√x log x). The identity Λ(n) = −Σ_{d|n} μ(d) log d holds for **all**
n ≥ 1, including n = 1 (both sides are 0). Correct.

**Step 1.** For m | n with n squarefree: (m, n/m) = 1, so μ(n) = μ(m)μ(n/m) and μ(n/m) = μ(m)μ(n) because
μ(m)² = 1. If n is not squarefree, both sides are 0. Correct. (I did not open the Lean file.)

**Step 2.** Σ_{n≤x} a_nμ²(n)Λ(n) = −Σ_n a_nμ²(n) Σ_{d|n} μ(d) log d. I split at d ≤ U and d > U.
- d ≤ U gives exactly −F(a), with μ²(n) kept. ✓
- d > U: put m = n/d. Then d > U ⇔ m < n/U ⇔ n > mU, and n ≤ x forces m < x/U. Also
  μ²(n)μ(d) = μ(m)μ(n) (step 1), and log d = log(n/m). This gives −Σ_{m<x/U} μ(m) Σ_{mU<n≤x, m|n} a_nμ(n)log(n/m).
  The factor μ²(n) can be dropped because μ(m)μ(n) already vanishes off the squarefree numbers. ✓
- Edge cases: d = 1 has log 1 = 0, so it contributes nothing in either part. n = 1 has only d = 1. For m = 1 the
  condition is U < n ≤ x, which is correct. The equality is exact. ✓

**Step 3. Expansion.** μ²(n) = Σ_{k²|n} μ(k). This gives F(a) = Σ_{d≤U} μ(d) log d Σ_k μ(k) A_{[d,k²]}(x). ✓

**Step 3. Tail k > K.** I bound the tail by C log x Σ_{k>K} Σ_{d≤U} #{n ≤ x : [d,k²] | n}, which is at most
C log x Σ_{k>K} Σ_{n≤x, k²|n} τ(n). Then Σ_{n≤x, k²|n} τ(n) ≤ τ(k²) Σ_{j≤x/k²} τ(j) ≪ τ(k²)(x/k²) log x
(submultiplicativity of τ), and the sum is empty for k² > x. Since Σ_{k≤y} τ(k²) ≍ y log² y, partial summation
gives Σ_{k>K} τ(k²)/k² ≪ (log K)²/K. So the tail is ≪ x(log x)²(log log x)²/K. With K = (log x)⁶ this is
x(log x)^{−4}(log log x)², which is o(x). The note's intermediate line "≪ x(log x)^{O(1)}/K … ≪ x(log x)^{−1}"
is correct but loose, and the bracket "[To check: the exponent …]" was left in the text (E2).

**Step 3. Multiplicity.** Fix q. For each k ≤ K with k² | q, the squarefree d with [d, k²] = q must contain
every prime p with v_p(q) > v_p(k²), and may or may not contain each prime of k. So there are at most 2^{ω(k)}
choices of d. Hence mult(q) ≤ Σ_{k≤K} 2^{ω(k)} ≪ K log K. The note's bound K² is also valid
(2^{ω(k)} ≤ k ≤ K), but it is wasteful. **This is where the inconsistency below (G1) comes from.**

**Step 3. Use of R(ν).** The cost is ≤ log x · max_q mult(q) · Σ_{q≤x^ν} |r_q(x)|. R(ν) as defined sums over
all q ≤ x^ν, squarefree or not, and that is what is needed here, since q = [d, k²] is generally not squarefree.
Ford's R(ν) also sums over all d ≤ x^ν. ✓

**G1 (gap; the statement and the proof disagree).** The theorem assumes R(ν) with a saving of (log x)^{−8}.
The proof, with K² and K = (log x)⁶, gives a cost of x(log x)^{13−B}, and it says so ("provided R(ν) holds with
B > 13"). So the proof as written does not prove the theorem as stated. Two repairs, both checked:
- (i) Use mult(q) ≪ K log K. The cost is ≪ x(log x)^{7−B} log log x, which is o(x) at B = 8.
- (ii) Take K = (log x)^{2}(log log x)^{3}. The tail is ≪ x/log log x, and the head is ≪ x(log x)^{3−B}(log log x)^4.
  Then any B > 3 suffices.

Either way Theorem C is true with the stated (log x)^{−8}. Ford's R(ν), which holds for all B, makes the point
moot for (b). Confidence: high.

**G2 (gap, minor; unstated).** "F(a) = F(1) + o(x)": R(ν) compares A_q(x) with x/q, but for a ≡ 1 we have
A_q(x) = ⌊x/q⌋. The two differ by at most 1 per pair (d, k), so the total is O(UK log x) = o(x). The
statement is true, but this step is not written.

**Step 4. Partial summation.** I write the sum as ∫_{(mU, x]} log(t/m) dM_m(t) and integrate by parts:
log(x/m)M_m(x) − log(U)M_m(mU) − ∫_{mU}^x M_m(t) dt/t. The boundary at mU correctly subtracts M_m(mU), which
includes n = mU, as it must, because the sum is over n > mU. ✓

**(i)** m < x/U < x^α and log(x/m) ≤ log x, so the term is ≤ log x · η(x) ≪ x(log x)^{−4}. ✓

**(ii)** Exchanging the finite sum and the integral, the condition t > mU becomes m < t/U. The range t ∈ [U, x]
is correct, because only m ≥ 1 occurs. I need t/U ≤ t^α, that is, t^{1−α} ≤ U. This holds for
t ≤ x^{θ/(1−α)}, which contains [U, x] since θ > 1 − α. ✓ The integral is then ≤ ∫_U^x η(t) dt/t
≪ x(log U)^{−5} ≍_θ x(log x)^{−5}. In fact only η(t) = o(t) is needed here. ✓

**(iii) Boundary term.**
- Small m: |M_m(mU)| ≤ C·#{n ≤ mU : m | n} = CU. This is better than the note's C·mU, and either bound gives
  o(x). The cutoff at (log x)² is not needed for the argument. Its only effect is that blocks of length δM ≥ 1
  are non-trivial.
- Replacement: |M_m(mU) − M_m(MU)| ≤ C(#multiples of m in (MU, mU]) ≤ C((m−M)U/m + 1) ≤ C(δU + 1). Summed over
  m < x/U and multiplied by log U, this gives ≪ log x(δx + x/U) = O(x/log x). ✓
- Block inequality, with explicit exponents: I need (1+δ)M ≤ (MU)^α, that is, M^{1−α}(1+δ) ≤ U^α = x^{θα}.
  From M < x^{1−θ} I get M^{1−α} < x^{(1−θ)(1−α)}. The inequality (1−θ)(1−α) < θα is equivalent to 1 < θ + α,
  which holds. The margin x^{−((θ+α−1))} absorbs (1+δ). ✓ Since H at scale T = MU sums over all m ≤ T^α, the
  whole block is covered, so Σ_{m∈block} |M_m(MU)| ≤ η(MU). ✓
- Number of blocks: log(x/U)/log(1+δ) ≍ δ^{−1} log x = (log x)³. Each block has η(MU) ≪ x(log x)^{−5}, because
  MU ≤ x and log(MU) ≥ log U. The total is log x · (log x)³ · x(log x)^{−5} = x/log x. ✓
- Decay actually needed: δ = o(1/log x) for the replacement term, and δ^{−1}(log x)^{2−A} → 0 for the blocks.
  Using the geometric sum Σ_blocks MU ≍ δ^{−1}x gives the sharper δ^{−1}(log x)^{1−A}. So η(t) ≪ t(log t)^{−A}
  with any A > 2 (A > 3 with the crude block count) suffices. The stated A = 5 is ample.

**Step 5.** For a ≡ 1: Σ_{n≤x, m|n} μ(n) = μ(m) Σ_{j≤x/m, (j,m)=1} μ(j). The Dirichlet series identity
Σ_{(j,m)=1} μ(j)j^{−s} = ζ(s)^{−1} Π_{p|m}(1 − p^{−s})^{−1} gives Σ_{j≤y,(j,m)=1} μ(j) = Σ_{r|m^∞, r≤y} M(y/r).
- The terms with r ≤ √y give ≪ y e^{−c√log y} m/φ(m), by the PNT for M.
- The terms with r > √y give ≤ y^{3/4} Π_{p|m}(1 − p^{−3/4})^{−1} ≪ y^{3/4} e^{O((log m)^{1/4})}.

With y = x/m ≥ x^{1−α}, summing over m ≤ x^α gives ≪ x e^{−c'√log x}, at every scale. So a ≡ 1 satisfies H
with room to spare. This is the Rankin-type argument the note cites. I re-derived it rather than reading the
cited Theorem A′. ✓

**Conclusion line.** For a ≡ 1: Σ_{n≤x} μ²(n)Λ(n) = −F(1) − G(1), so −F(1) = ψ(x) + O(√x) + G(1). Hence
S₁(a) = −F(1) + o(x) = ψ(x) + o(x) ∼ x. The note writes θ(x), where Σ_{n≤x} Λ(n) = ψ(x) is meant. This is
harmless (E3).

**Hypotheses not used.** The sign a_n ≥ 0 is never used: |a_n| ≤ C would suffice.

## 3. Verdicts

**(a) Is Theorem C true as stated?** Yes, in my judgement, with high confidence. Every step re-derives. The one
defect is G1: the written proof needs B > 13 while the statement assumes B = 8. The two repairs above close it,
so the statement stands. G2 is an unwritten but routine step.

**(b) Does it answer Ford's "α + ν > 1 remains open" for k = 1?** Partly, and genuinely for what it covers.
- Ford's Hooley condition is exactly H with absolute values (verified on the rendered page), in the
  normalisation A(x) = x, g(d) = 1/d of his Theorem 1, and with a saving of all B. That implies the note's
  η ≪ t(log t)^{−5}. His R(ν) is the note's R(ν), summed over all moduli. So in Ford's setting, and **for bounded
  a_n**, Theorem C proves (1.3) for k = 1 whenever α + ν > 1. Ford's Theorem 1 sequences satisfy 0 ≤ a_n ≤ 2, so
  boundedness is the natural class for his question.
- What it does not cover:
  - unbounded a_n. Boundedness is used in steps 0, 3 (tail) and 4(iii) (replacement), and removing it would
    need moment bounds that do not follow from R(ν) alone without further work;
  - k ≥ 2, which Ford's "open" equally covers, because his Theorem 1 fails for all k ≥ 1 (see (d));
  - general dimension-1 g or general A(x). Ford's open sentence is stated in the A(x) = x normalisation, so this
    is not a mismatch with his question, but it is a limit on the words "forces primes".

**(c) Is it likely known, and how would an expert view it?** Very likely regarded as easy, and possibly
folklore. The argument is the standard device of splitting Λ = μ ∗ log at a divisor of size U (Vaughan- or
hyperbola-style). The parity-sensitive input is used precisely where the Möbius function is long. A specialist
would see it as a short exercise once the question is posed in this form. My searches (Ford 2005 and its web
footprint, "asymptotic sieve" with Hooley's condition, Friedlander–Iwaniec) found **no** published statement
resolving the case α + ν > 1. The published version of Ford's paper still says "remains open". I could not
access W. Aquila's hexagonmath preprints 2611.00798 / 2611.01251: the hexagonmath.org front page lists neither,
and a web search did not find them. I did not read Friedlander–Iwaniec, *Opera de Cribro*, or Bombieri's
*Le grand crible* / *The asymptotic sieve*. A statement of this kind could plausibly sit in one of them, and
that check is still owed (rule 12). An expert would probably say: correct, and worth a remark or a short note
that answers the k = 1 part of Ford's question. They would add that the real content of Ford's question is
k ≥ 2 and the converse direction.

**(d) Does it extend to k ≥ 2?** Probably yes, for bounded a_n. The note's "step 0 fails as written" is too
pessimistic. This is a sketch: I re-derived it on paper but less carefully than (a), so it is a gap to be
written up, not a result.
- Non-squarefree n: Λ_k ≥ 0, and induction on Λ_{k+1} = Λ_k·log + Λ ∗ Λ_k gives
  Σ_{n≤x, n not squarefree} Λ_k(n) ≪_k x(log x)^{k−2}. The cases are: a non-squarefree prime power,
  a non-squarefree b, or p | b, each ≪ x(log x)^{k−1} at step k+1. So inserting μ²(n) costs
  O(x(log x)^{k−2}) = o(x(log x)^{k−1}).
- Split Λ_k(n) = Σ_{d|n} μ(d) log^k(n/d) at d ≤ U.
  - **Small d:** expand μ² as in step 3 and use partial summation with A_q(t). On t ≥ x(log x)^{−C}, R(ν) applies
    at scale t, since q ≤ UK² ≤ t^ν. Smaller t is trivial. With R(ν) for all B this gives the a ≡ 1 value plus
    o(x(log x)^{k−1}). The tail needs K ≈ (log x)^{k+2}, which is fine with all B.
  - **Large d:** this becomes Σ_{m<x/U} μ(m) log^k m · (M_m(x) − M_m(mU)). It is in fact simpler than the k = 1
    form used in the note: there is no integral term, because log^k m does not depend on n. Steps 4(i) and 4(iii)
    then give ≪ (log x)^k[η(x) + x(δ + 1/U) + δ^{−1} log x · x(log x)^{−A}] = o(x(log x)^{k−1}), for
    δ = o(1/log x) and A large.
  - The same holds for a ≡ 1, so S_k(a) = S_k(1) + o(x(log x)^{k−1}) ∼ kx(log x)^{k−1}.

  If this survives a careful write-up, Ford's whole open case α + ν > 1 is settled for bounded sequences, in the
  direction "(1.3) holds for every k". Crank check: this does not break parity. The Hooley condition is itself a
  parity-sensitive estimate on μ(n)a_n, and that is where the long-Möbius range is paid for. (The same remark
  applies to k = 1.) As a side note, the k = 1 proof could also use Λ = μ ∗ log in the form
  Σ μ(d) log(n/d), which removes term 4(ii).

## 4. Ranked findings

**Fatal:** none found.

**Gap:**
1. **G1** (step 3 vs the statement): the proof needs B > 13, but the theorem assumes B = 8. The repair is
   mult(q) ≤ Σ_{k≤K} 2^{ω(k)} ≪ K log K, which gives B > 7, or a smaller K, which gives B > 3. Confidence: high
   that this is a defect, and high that the repair works.
2. **G2** (step 3): the passage from x/q to ⌊x/q⌋ in F(1) is not written; the cost is O(UK log x) = o(x).
   Routine.
3. **(d)-scope** ("Points to check", last item): the claim that step 0 fails for k ≥ 2 is unsupported, and
   likely wrong. The extension appears to go through (§3(d)). This is a gap in the note's assessment, not in
   Theorem C.
4. The novelty status depends on unread sources (*Opera de Cribro*, Bombieri, Aquila). This is not a gap in the
   proof, but it blocks any claim that the open problem is resolved.

**Expository:**
- E1: "A(x) = x" should read "normalisation r_d(x) = A_d(x) − x/d".
- E2: the tail bound is loosely written, and the "[To check …]" bracket was left in. The true size is
  x(log x)^{−4}(log log x)².
- E3: in step 5, θ(x) should be ψ(x); also, step 0's error is O(√x), not O(√x log x).
- E4: "forces primes" and "(1.3) cannot fail" should say: k = 1, bounded a_n, A(x) = x, g = 1/d. Also,
  a_n ≥ 0 is unused, and the decay needed in H is η ≪ t(log t)^{−A} with A > 2, not 5.
- E5: in step 4(iii), the trivial bound is CU rather than CmU, and the cutoff at (log x)² is unnecessary.

**Verdicts:**
- (a) True as stated, once the exponent bookkeeping G1 is repaired.
- (b) Yes for k = 1 within Ford's exact framework (his Hooley condition with absolute values, R(ν), A(x) = x,
  g = 1/d), under the additional hypothesis that a_n is bounded. Ford's examples satisfy that hypothesis, but his
  question does not require it.
- (c) Probably known to experts or easy for them, but I found no published resolution. *Opera de Cribro*,
  Bombieri, and the Aquila preprints were not checked. An expert would see it as a correct short remark.
- (d) It very likely extends to all k ≥ 2 for bounded a_n, by the same split. This is a sketch only, to be
  written and refereed separately.

## 5. What I checked and what I did not

- **Checked:** every step of §§0–5 of the note, re-derived on paper as recorded above. Ford pp. 1–5 (arXiv v1),
  including the rendered page 3. The published version's "remains open" sentence. Web searches as listed.
- **Not checked:**
  - the Lean lemma `moebius_sq_mul_div`;
  - the Zenodo paper's Proposition B and Theorem A′;
  - *Opera de Cribro*, Bombieri's papers, and the Aquila preprints, which were inaccessible;
  - the full details of the k ≥ 2 extension.

No computation was run.
