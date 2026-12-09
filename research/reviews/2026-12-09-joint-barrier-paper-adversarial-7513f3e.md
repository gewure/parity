adversarial reading by a fresh Claude agent of research/paper-joint-barrier/main.tex at commit 7513f3e

Reader: a fresh Claude agent (Opus 5.5) with no session context. It read only `prompts/02-adversarial-reading.md`
and `research/paper-joint-barrier/main.tex`. This is an AI reading, not a human specialist's.
Date: 2026-12-09.

## Sources consulted, and how

- K. Ford, *Sieve methods*, lecture notes, Spring 2023 (ford126.web.illinois.edu/sieve2023.pdf). I ran
  `pdftotext` on the downloaded PDF and read Theorem 3.6, its proof, and Theorem 3.7, in the text myself.
- T. Tao, "Notes on the Bombieri asymptotic sieve" (blog, 17 July 2016). Read by web-fetch sub-agents. I have
  their verbatim quotes of the axioms, the §2 statements and the first sentence of Remark 4. The rest of
  Remark 4 reached me only as a paraphrase.
- K. Ford, arXiv:math/0401215v1 (arXiv HTML rendering). Read by a web-fetch sub-agent. I have its verbatim
  quotes of R(ν), (1.3), (1.6), Theorems 1 and 2, the question, and the Hooley paragraph. There are no page
  numbers, because the HTML has none.
- Not consulted: Murty–Vatwani (J. Number Theory 2017) and Ford–Maynard (arXiv:2407.14368).

The reference text of Ford's Theorem 3.6 (fundamental lemma), as read:
(a) for integers 2 ≤ z ≤ D^{1/2} there are sieves λ^± with |λ^±_d| ≤ 1, supported on squarefree d with
P^+(d) ≤ z and d ≤ D, such that Σ λ^±_d g(d) = (1 + O(e^{−s log s + s log_3 s + O_{κ,B}(s)})) Π_{p≤z}(1 − g(p)),
where s = max(100, log D/log z). (b) S(A,z) = XV(z)(1 + O(same)) + Δ Σ_{d≤D, d∈P(z)} |r_d|, with |Δ| ≤ 1.

---

## 1. Statements against each other

1.1 **The title against Proposition B (expository, medium).** The title says "Möbius cancellation at level
x^α does [break parity]". Proposition B also assumes R(ν) for every ν<1 (that is, Elliott–Halberstam-strength
Type I information) and 0 ≤ a_n ≤ 2. The abstract states the regime ("in Bombieri's regime"); the title does
not. "Breaks parity" is also a strong phrase for a result that assumes Möbius cancellation in progressions.
That assumption is parity-sensitive information supplied as input, and the paper itself calls the step "a
routine transfer" and does not claim it as new. Suggestion: put the regime in the title, or use the abstract's
wording ("forces the prime number theorem for the sequence").

1.2 **Abstract against theorems.** These are consistent. Theorem A gives R(ν) for every ν<1, which is
stronger than Ford's question (one fixed ν). Theorem A′ gives H with error x(log x)^{−B}. Proposition B needs
only error o(x/log x). The "no" example satisfies the stronger condition and the "yes" result needs only the
weaker one, so the threshold comparison is in the right direction. H(D,η) is monotone in D (a sum of
non-negative terms), so "the threshold" is meaningful.

1.3 **Objects.** Ford's R(ν) (verbatim: "for all B>0, Σ_{d≤x^ν} |r_d(x)| ≪_{ν,B} A(x)/log^B x", over all d) is
the paper's R(ν) with A(x)=x and g(d)=1/d. (1.3) and (1.6) match Ford's. Hooley's condition as Ford prints it
(Σ_{d≤x^α} |Σ_{n≤x, d|n} μ(n)a_n| ≪_B x(log x)^{−B}) matches H(x^α, O_B(x(log x)^{−B})). The quotations "We
cannot as yet answer this question entirely", "These sequences do satisfy (1.3) for k=1" and "The case
α+ν>1 remains open" are all accurate.

## 2. Findings, ranked

### Fatal

None found. Every estimate below was re-derived; §3 lists exactly what was checked.

### Gaps

G1. **§5.3 (threshold): the unsettled range is understated, and the understatement rests on an unproved
claim (medium-high confidence).** The paper says "The range 1 ≪ u ≪ log log x/log log log x is not settled."
What is *proved* is the "no" at u = 7 log log x (and, by monotonicity, at larger u) and the "yes" at bounded u.
The unsettled range is therefore everything between: u → ∞ with u < 7 log log x. Narrowing it to
u ≪ log log x/log log log x uses the extension "u log u/log log x → ∞ appears to suffice", which the
preceding bullet itself labels as not written out.

I re-derived that heuristic, and it looks right. With y_1 = X^{1/u}, the error in (iv) is
E(u/2) = exp(−(u/2) log u (1+o(1))), and the error in (iii) is E(εu/2). Both beat every power of log x
exactly when u log u/log log x → ∞. The level becomes x^{1/(6u)}, which does not change the condition. It is
still a claim, not a theorem.

Fix: state the proved window as (bounded, 7 log log x), and give the smaller window conditionally. The table
and abstract are fine, because they quote 7 log log x.

G2. **§5.2 Remark and §5.3: the citation of Tao's Remark 4 does not say what it is cited for (medium
confidence; Remark 4 was read only partly verbatim).** The paper cites [Ta16, Remark 4] for "Bombieri's
parametrisation has o(1) errors for each fixed r with no uniformity in r". Remark 4, as relayed, says that
the sieve needs the full power of EH, that the level 1−ε must tend to 1, and that the decay rate of the o(1)
is very poor. The post makes every statement for fixed r, with implied constants allowed to depend on r. It
nowhere asserts, or discusses, non-uniformity in r.

The second use, "with R(ν) for one fixed ν only, Bombieri's parametrisation is not available [Remark 4]", is
supported.

Fix: cite the "for any fixed r" convention, not Remark 4, for the r-dependence.

The same bullet's sentence "Closing the window from above would need a version of Bombieri's theorem that is
uniform in the number of prime factors" is a claim of necessity with no proof. Write "one route would be".

G3. **Corollary 1: "As stated there" (medium-low confidence).** Ford's Theorem 2, verbatim: "Fix ν∈(0,1).
There is a sequence (a_n) which satisfies R(ν), (1.6) and for which (1.3) fails for all k≥2."

- It does not state 0 ≤ b_n ≤ 2. That bound comes from the construction in Ford's §2 (eq. (2.3)).
- Unlike Theorem 1, it does not state A(x)=x, g(d)=1/d.

Averaging with (a_n) needs both sequences to have the same normalisation A(x)=x, g=1/d, so that R(ν) passes
to the average. This is almost certainly true of Ford's construction, but it is a property of the
construction, not of the stated theorem. Fix: cite Ford's §2 for both, and say so.

The k=1 claim is supported ("These sequences do satisfy (1.3) for k=1"). The k≥2 step (Bombieri's theorem for
a, then S_k^c = (S_k^a+S_k^b)/2) is correct.

G4. **§5 opening: the relayed Ford remark is internally inconsistent (low-medium confidence; check
against Ford's journal text).** The paper relays: "Ford remarks that his Theorem 1 sequences … satisfy
Hooley's condition for every fixed α<1−ν". The paper itself notes that "The term d=1 is (1.6)". Ford says the
Theorem 1 sequences "all exhibit a 'global parity bias', meaning that (1.5) is large (or large infinitely
often)", so they fail (1.6), and hence fail Hooley's condition at d=1. Either Ford's sentence means the
Theorem 2 sequences, or it means something other than the literal sum over all d ≤ x^α.

The paper repeats the remark and builds its framing on it ("the case α+ν>1 that Ford leaves open"). Check
the journal version, and if the inconsistency is Ford's, say so in a footnote rather than relaying it.

G5. **Prop. B Step 3: the layer estimate is asserted, not shown (low severity; the claim is true).** "The n in
the layer contribute O(η′x/log x) … by the trivial bound and Mertens' theorem."

- For a, the bound a_n ≤ 2 reduces the estimate to counting n = p_1⋯p_r ≤ x with (log p_i/log n) in a set of
  measure ≤ η′. Mertens alone does not count the largest prime p_r. One needs Chebyshev's upper bound
  π(X) ≪ X/log X for p_r ≤ x/(p_1⋯p_{r−1}), or the classical P_r asymptotic, which is Step 1 with a ≡ 1.
- The discrepancy set between "p_i > x^{1/u}" and "t_i > 1/u" (t_1 ∈ (1/u, 1/(u(1−η′))]) must also go into
  the layer. The text only says it "lies within O(η′)".
- The constant may depend on u and r. That is harmless, since u is fixed before x → ∞, but say so.

Two lines fix this.

G6. **Prop. B Step 3, r = 1 (expository-level gap).** Δ_1 is a point, so "compactly supported in the
interior" is degenerate. The r=1 term should be handled directly. By partial summation from
S_1(t) = (δ_t+o(1))t and S_1(t) ≪ t, one gets Σ_{x^{1−η′}<p≤x} a_p = δ_x x/log x + O(x/log² x) + O(x^{1−η′}).
This is true and short, but it is not in the paper.

G7. **Prop. B Step 3, the claim Θ(u) ≍ u (low severity).** "Θ(u) is the normalised count of x^{1/u}-rough
numbers, so Θ(u) ≍ u" uses Buchstab's asymptotic Φ(x,x^{1/u}) ~ uω(u)x/log x, which is neither stated nor
cited. The step is true, and the paper already contains what it needs: Lemma 2(a) with σ = u/2 gives
Φ(x,x^{1/u}) ≍ u x/log x for large fixed u.

Only Θ(u) ≫ 1 is actually needed: then |1−δ_x| ≪ u e^{−αu} + o_u(1) → 0 still. So Θ(u) ≍ u is more than the
proof uses. Identifying Σ_r I_r(u) with that count also needs the same η′-layer argument as G5.

G8. **Theorem A′: the choice of j_0 is incomplete (low severity).** §2 fixes j_0 with ℓ_j² > 2σ_0. Theorem A′
applies Lemma 2(a) with σ_1 ≥ ℓ_j/2, so it needs ℓ_j ≥ 2σ_0, and ℓ_j ≥ 4 for the hypothesis
y_1 ≤ D^{1/2} = t^{1/4}, as well as y_2 ≥ 2. The text says only "choose j_0 so that this ratio is at least 2".
The proof only uses blocks with X_j > √x or 2X_j > x^{ν+ε}, so for large x every block used is large and
nothing breaks. The conditions should still be stated.

G9. **Novelty (gap under the paper's own standard; not verifiable here).** "The new steps are the
compensation by −βλ(n) … which answers Ford's k=1 question." Ford's question dates from 2004/05. I did no
literature search, and the paper records none: no forward-citation check of Ford 2005, and no check of
Ford–Maynard 2024 §6, which the paper cites for a related heuristic. Not verified.

### Expository

E1. **§3 (FL).** The weights λ^± with |λ| ≤ 1 and the identity Σλ^±_e/e = V(1+O(·)) are Theorem 3.6(a) in
Ford's notes, not 3.6(b). Ford's error is e^{−s log s + s log_3 s + O(s)}, where log_3 is the triple logarithm,
and s := max(100, log D/log z). The paper's E(s) = exp(−s log s + O(s log log 3s)) is a correct weakening; say
"which implies". Ford states the theorem for integer z, D, which is harmless.

E2. **§5.2 Remark, "correct form of the rough-Möbius criterion".** "… up to an error O(e^{−αu})" has no α in
scope, because the remark has no level hypothesis. From Step 3 the clean statement is: for fixed u > 1,
Σ_{y-rough} μ(n)(a_n−1) = (1−δ_x)Θ(u)x/log x + o_u(x/log x). Since Θ(u) > 0, S_1 ~ x holds if and only if the
sum is o(x/log x) for one, equivalently every, fixed u. No O(e^{−αu}) is needed. The counter-example is
correct: for u<2 the rough n ≤ x are 1 and the primes in (x^{1/u}, x].

E3. **Step 3: "Up to O(x/y) non-squarefree terms."** These terms have μ(n)=0, so they contribute nothing and
need no error term.

E4. **Appendix.** w, Q_1, Q_2 and α are undefined in the paper. The identity is correct with
Q_i = #{squarefree y_i-rough n ≤ x}. "The special case y_2 = 0" lies outside the stated range y ≥ 2 of the
definition of "rough". State which Lean theorems are meant, and whether "(ii)" includes S_1(x) ≪ √x or only
a_p = 0. The appendix does not say whether the Lean statements have been checked by a second reader.

E5. **"1 ≪ u" in §5.3** is ambiguous between "u ≥ c" and "u → ∞". The intended meaning is u → ∞.

E6. **Twin-prime paragraph and Remark (credit).** The statements about Murty–Vatwani (p. 646; "under full EH,
Möbius-twisted equidistribution at level x^ε reduces the twin prime asymptotic to one global sum") were not
verified; the source was not read here.

E7. **§5, D=2 failure.** This is correct. The density of even squarefree numbers is 2/π², and
β_j ≍ ℓ_j²/L_j, giving ≍ x(log log x)²/log x. It may help to note that this is ≫ x/log x, so Theorem A
fails even Proposition B's weaker H.

## 3. What I re-derived (and found correct)

- **Theorem A (i), (ii).** The values lie in {0,1,2,1∓β}. Primes in I_j are y_j-rough with λ = −1, so a_p = 0.
  Prime powers give ≪ √x.
- **Lemma 1 (multiplicativity), Lemma 2(a),(b),(c).**
  - For b^± = (1±λ)/2: Σ_{d|m≤t} b^± = ⌊t/d⌋/2 ± λ(d)L(t/d)/2 by complete multiplicativity, and the remainder
    sum is ≪ √t + t log t·exp(−c√(½ log t)).
  - D = √t and s = σ, so the FL hypothesis y ≤ D^{1/2} is σ ≥ 2.
- **Theorem A (iii).**
  - Split at ε = (1−ν)/2: the small blocks give x^{1−ε} log x.
  - For large blocks, T ∈ (x^ε/2, 2X_j/d] and σ ≥ (ε/2)(1−o(1))ℓ_j² ≥ (ε/3)(log log x)², so
    e^{−σ} = (log x)^{−(ε/3) log log x}.
  - Summing over blocks (Σ 2X_j/d ≤ 4x/d) and over d ≤ x^ν gives x(log x)^{−B}.
- **Theorem A (iv).**
  - μ(n)a_n = μ(n) + μ²(n)((1+β)1_R − β).
  - Main term (1+β)V − 6β/π² = 0 by the choice of β.
  - σ ≥ ℓ_j²/2, and ℓ_j ≥ log log x − log 2 for X_j > √x.
- **Theorem A′ construction.** R_1 ⊂ R_2. V(y_2)/V(y_1) → 3. α_jV(y_2) = V_1/(1−V_1/V_2) ≤ 2V_1. Main term
  (1+α)V_1 − αV_2 = 0.
- **Theorem A′ (iii).**
  - log y_1 = L_j/ℓ_j ≤ log x/ℓ_j and ℓ_j ≥ log log x + O_ν(1), so σ ≥ (ε/3) log log x.
  - At that σ, E(σ) = (log x)^{−(ε/3)(log log log x)(1+o(1))}, which beats every power of log x. The
    O(σ log log 3σ) term is O(log log x · log log log log x) = o(σ log σ).
  - The PNT remainder from Lemma 2(c) is exp(−c√(ε log x/2)).
  - Here E(σ) is needed: e^{−σ} = (log x)^{−ε/3} would not suffice.
- **Theorem A′ (iv).**
  - σ_1 ≥ ℓ_j/2 and σ_2 ≥ 3ℓ_j/2.
  - E(ℓ_j/2) = (log X_j)^{−(1/2) log ℓ_j (1+o(1))}, which beats every power of log x for X_j > √x. Again E is
    needed: e^{−ℓ_j/2} = (log X_j)^{−1/2} would not do.
  - t/y_2 = t·exp(−L_j/(3ℓ_j)).
- **Theorem A′, Hooley.**
  - For X_j > √x (X_j < x): y_2 = exp(L_j/(3ℓ_j)) > exp(log x/(6 log log x)) > D ≥ q, so every multiple of d
    in such a block is not y_2-rough, and a′_n = 1.
  - Blocks with X_j ≤ √x lie below 2√x and give O(√x/d).
  - Σ_{m|d} μ(dm) = μ(d) Σ_{(m,d)=1} μ(m). Dirichlet series identity: Π_{p∤d}(1−p^{−s}) = ζ^{−1} Σ_{k|d^∞} k^{−s}.
  - Split at √(x/d): the first part is Σ_{k|d^∞} 1/k = d/φ(d) ≪ log log 3d. The Rankin part is
    y^{3/4} Π_{p|d}(1−p^{−1/2})^{−1} ≤ y^{3/4}·3.42^{ω(d)}.
  - Summed over d ≤ x^{o(1)}, this is fine. Every use of FL has s ≥ 2, i.e. y ≤ D^{1/2}.
- **Proposition B, Step 1.** Tao's axioms are (i) a_n ≥ 0; (ii) a_n ≪ τ^{O(1)} log^{O(1)}; (iii) Σa_n = (C+o(1))x;
  (iv) level x^{1−ε} for every ε. These are implied, with C=1 and g=1, so G(1)=1 and the two normalisations of δ_x
  in Tao's post (intro versus §2) coincide. Tao's §2 extends from polynomials to "any continuous function g_r
  that is compactly supported in the interior of Δ_r", with the sum over p_1<⋯<p_r, n ≤ x, and error
  o(x/log x). His comparison sequence b_n = CG(1)(1+(1−δ_x)μ(n)) is exactly the statement
  (−1)^r(c_r−1) = 1−δ_x that the paper uses. The measure dt_1⋯dt_{r−1}/(t_1⋯t_r) is the right density for
  P_r-numbers with a ≡ 1 (checked for r=2).
- **Proposition B, Step 2.**
  - |Σ μa(1_rough − S^+)| ≤ Σ a(S^+ − S^-).
  - Σ a(S^+−S^-) = xΣ(λ^+−λ^-)/e + O(Σ_{e≤x^α}|r_e|) = xV(y)O(e^{−s}) + O_B(x/log^B x), using R(α), α<1.
  - V(y) ≍ s/(α log x), and the weights are supported on e ≤ x^α, so H applies.
  - For a ≡ 1, H(x^α, O(xe^{−c√log x})) holds. The Rankin term summed over d ≤ x^α is x^{(3+α)/4+o(1)}; this
    is where α<1 is used.
- **Proposition B, Step 3.**
  - y-rough n ≤ x have r < u prime factors, and μ = (−1)^r.
  - Away from the boundary, the region {t_1>1/u}∩Δ_r has density ≤ u^r, so a cut-off of small measure near
    t_1 = 1/u and the faces t_i = t_{i+1} exists.
  - Order of limits: η′ → 0 (as x → ∞, then η′ ↓ 0), giving o_u(x/log x). The η-term and the R(α) term are
    uniform in u, and the FL constant is absolute once s ≥ s_0.
  - Final inequality: |1−δ_x|Θ(u) ≪ u e^{−αu} + o_u(1), so limsup_x |1−δ_x| ≪ e^{−αu} for each large u, and
    δ_x → 1. Correct.
  - Uniformity is needed only over the finitely many r < u.

**Not checked:**
- Tao's proof itself (the parametrisation is taken as cited; the statement is checked).
- Ford's construction for Theorem 2 (normalisation and bound; G3).
- Murty–Vatwani.
- Any literature after 2005 on Ford's k=1 question.
- The Lean files behind the appendix.
- main.pdf.

No computation was run.

## 4. Ranked summary

- **Fatal:** none found.
- **Gaps:**
  - G1 (unsettled range understated via an unproved extension).
  - G2 (Remark 4 cited for non-uniformity in r, which it does not state; the "would need" is unproved).
  - G3 (Corollary relies on Ford's construction, not his stated Theorem 2, for 0≤b≤2 and A=x, g=1/d).
  - G4 (relayed Ford remark contradicts the paper's own "d=1 term is (1.6)"; check Ford).
  - G5 (layer estimate needs Chebyshev or the P_r asymptotic, not just Mertens).
  - G6 (r=1 case).
  - G7 (Θ(u) ≍ u via an uncited Buchstab; only Θ ≫ 1 is needed).
  - G8 (j_0 conditions for A′).
  - G9 (novelty claim without a recorded literature check).
- **Expository:**
  - E1 (FL is Thm 3.6(a)/(b); exact error form).
  - E2 (undefined α in the criterion remark; no error term is needed).
  - 1.1 (the title overstates).
  - E3 (non-squarefree O(x/y) is unnecessary).
  - E4 (undefined appendix notation; y_2 = 0).
  - E5 ("1 ≪ u").
  - E6 (MV17 unverified).
  - E7 (D=2 remark could note ≫ x/log x).
