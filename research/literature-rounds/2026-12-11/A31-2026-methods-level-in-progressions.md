# A31: What level of distribution in arithmetic progressions do the 2026 "μ(p+2)" methods give?

Date: 2026-12-11. Agent: Claude (subagent). Directed by: the parent session for Reichardt.
Repository files read: `paper-map/main.tex` §§4.1, 5.2, 6.1, 6.2 (lines 450–496, 663–856);
`explore/complementary-level/theoremC.md`; `literature-rounds/2026-12-10/A29-map-literature-currency.md`.
Nothing else in the repository was edited.

**Status of this file.** A literature scouting report by an AI agent. **No proof was checked.** "Full text, §X"
means the PDF was converted to text and that section was read; "statement read" means only the theorem statement and
its immediate context. Nothing here is "read" in the sense of `research/LITERATURE.md` (rule 11). **Q** marks a
quotation or a close paraphrase of a stated result, with its location. **INF** marks my inference. Inferences are
not results and are not to be quoted as such.

---

## 0. Answer in four lines

1. **Uniformity in the modulus, as stated.** None of the five 2026 texts states any uniformity in q for
   μ(p+2), Λ(n)μ(n+2) or λ(n)λ(n+h) in progressions. OpenAI 007 proves its bound in every **fixed** progression and
   says explicitly that no uniformity in growing coefficients is claimed. Nothing of Siegel–Walfisz type and nothing of
   Bombieri–Vinogradov type is stated.
2. **Where q would enter (INF).** Every argument has the same skeleton: Vaughan or Ramaré, then a Type II sum with a
   manufactured medium factor, then Cauchy–Schwarz, then a determinant equation, then major arcs with denominators
   ≤ (log x)^{A₀} plus graph-expansion minor arcs. Every saving in this chain is a **power of log x**, and the
   character input is Siegel–Walfisz-type (conductor ≤ (log x)^B). The plausible reach of the same tools is
   **q ≤ (log x)^A, individually** (Siegel–Walfisz range). A Bombieri–Vinogradov average is blocked: the shifted
   factor μ(mn+2) does not factor through the bilinear variables, so the multiplicative large sieve cannot be
   inserted.
3. **Other literature.** I found no result, refereed or not, that gives Λ(n)μ(n+h) or λ(n)λ(n+h) equidistributed in
   progressions to a power level x^ϑ at a fixed h, even assuming EH for the primes. The nearest are:
   - Tao–Teräväinen 2025/26: moduli W ≤ (log X)^c, outside an exceptional set of scales;
   - Lichtman–Teräväinen 2022: averages over h, no progressions;
   - over F_q[T], Sawin–Shusterman: level close to 1 for μ, beyond 1/2 for primes.
   The conditional frameworks that would use such a result are Murty–Vatwani (twins), Huang–Li (Goldbach) and
   Vatwani 2019 (title only).
4. **The gap.** The modulus would have to go from (log x)^A to x^{1/2+} (with BV), or from (log x)^A to x^ε (with
   EH). That is a change from a power of log x to a power of x, not a matter of constants: at x = 10^100,
   (log x)^5 ≈ 6·10^11 against x^{1/2} = 10^50. A second gap is in the size of the saving. The best claimed global
   saving for μ(p+2) is (log x)^{−1/2+ε}. MV and Theorem C need, per modulus and on average, a relative saving better
   than (log x)^{−2}. The polylog-modulus target is provably useless for sieve deduction (repo Theorem A′). The
   genuine intermediate target is a single **signed, Möbius-weighted** sum over moduli up to x^ϑ (§4.3), not a
   BV-type absolute average. It is still open, and given EH it is equivalent in strength to the twin asymptotic.

---

## 1. Sources opened, and how far

| Source | What I opened | AI statement |
|---|---|---|
| Lü–Wang–Wu, arXiv:2610.20242v2 (19 Nov 2026), 78 pp. | Full text §1 (Thm 1, Remarks 1–4), §2.2 (Prop 2.1 Vaughan, Prop 2.2), §2.3 (the W-weight argument, (2.16)–(2.25)), §3 opening ((3.1), Prop 3.1), §4.1 (to Prop 4.2), §5.1–5.2 (Lemma 5.1, 5.2, Prop 5.3, (5.7)–(5.9)), §6 (Siegel–Walfisz use). §4.2–4.8 (operator and moment estimates) not read. | Yes, in the acknowledgements: ChatGPT helped them understand OpenAI's PD-law methods, establish Appendix A, and check the manuscript (as recorded in A29). |
| Lichtman, arXiv:2611.28392v1 (20 Nov 2026) | Full text: abstract, §1 (Thms 1.1–1.3), AI statement, §2 outline (to (2.8)), Lemma 5.4, Prop 8.1, Prop 8.2 opening. Theorem 1.2 has no proof section of its own (agrees with A29). | Yes: "ChatGPT-6 Astra for assistance writing up the article, checking, and transcribing routine adaptations of arguments" (p. 3). |
| OpenAI 007, *Ordinary two-point correlations of multiplicative functions* (24 Sep 2026), 87 pp. | Full text: §1 (Thm 1.1, 1.2, Cor 1.3, the uniformity sentence, §1.1 history), §2.0–2.1 (Prop 2.1, parameters), Lemma 3.1, Prop 18.4. | Machine-generated (no human authors). |
| OpenAI 011a, *The Poisson–Dirichlet law for prime predecessors* (24 Sep 2026), 74 pp. | Abstract, contents, §1 (to the dependency figure), Prop 2.1 (classical inputs), Thm 7.1, Lemma 7.2. | Machine-generated. No Lean link in `CONTENTS.md` (A29). |
| OpenAI 011b, *Prime Predecessors with an Even Number of Prime Factors* (17 Sep 2026), 45 pp. | Abstract, §1, §2 (Prop 2.1, 2.2), Thm 6.1 statement, Thm 7.1 statement and first page of proof, Lemma 8.1. | Machine-generated. |
| Murty–Vatwani, JNT 180 (2017) 643–659 | Full text §1 (conjectures (1.3), (1.4), Thm 1.1, the remark on p. 647), §4 (Props 4.1–4.3). | n/a |
| Tao–Teräväinen, arXiv:2512.01739v2 (25 Apr 2026) | Abstract, Thm 3.1 and Remarks 3.2. Not refereed (no journal ref on arXiv). | ChatGPT generated plotting code; Remark 1.4 credits an observation found by a third party "using GPT 5.4 Thinking". |
| Lichtman–Teräväinen, Forum Math. Sigma 10 (2022) e57, arXiv:2111.08912v3 | Abstract and p. 1. A grep for "progression" in the full text gives no hits. | none seen |
| Huang–Li, arXiv:2005.03811v2 (2022) | Abstract, §1 (conjectures EH, EH_μ, Theorem 1, Corollary 1, remarks), references. Publication venue not checked (the dedication suggests a Nathanson-75 proceedings volume). | none seen |
| Sawin–Shusterman, arXiv:1808.04001 (Annals 2022) | **Abstract only** (this session). Already in LITERATURE.md as SS22. | n/a |
| Vatwani, *Variants of equidistribution in arithmetic progression and the twin prime conjecture*, Math. Z. 293 (2019) 285–317, doi:10.1007/s00209-018-2177-z | **Title and bibliographic data only** (Crossref; cited as [17] by Huang–Li). Not on arXiv; the Springer page gave no abstract. | n/a |

Not opened: Pilatte (JAMS 2026), Helfgott–Radziwiłł, MRT 2015, Tao–Teräväinen JLMS 2022 (Siegel zero),
Matomäki–Merikoski. What I say about them in §3 is labelled.

---

## 2. Question 1: is any uniformity in q stated? (quotations)

### 2.1 Lü–Wang–Wu (arXiv:2610.20242v2)
- **Q** Theorem 1 (p. 3): Σ_{p≤x} μ(p+2) = o(π(x)). No modulus and no rate.
- **Q** Remark 1 (p. 3): the approach is "very likely applicable to general bounded multiplicative function f, with f
  satisfying the Bombieri–Vinogradov type". Here BV is a **hypothesis on f** (needed for their Type I sums), not a
  conclusion about μ(p+2) in progressions.
- **Q** Remark 2: a rate O(π(x)/(log log x)^A) "should" follow by removing the auxiliary weight W (not done).
- **Q** Remark 3: "One may generalize the shift to all h₁ ≍ x under the Quasi-RH for Dirichlet L-functions." This
  is uniformity in the **shift**, conditional, and not proved in the paper.
- Moduli that do occur internally:
  - **Q** (3.1) is BV for μ at level q ≤ x^{1/2}(log x)^{−B}, used for the Type I sums, whose moduli are
    ≤ UV = x^{2/5}.
  - **Q** Prop 2.2 (p. 5): cancellation of Σ μ(d)R_Z(d)χ(d)d^{it} for χ mod q with **q ≤ (log x)^B**,
    |t| ≤ x^C.
  - **Q** §5.2: major arcs with denominators q ≤ L^{A₀}. They need (5.9) "uniformly for k ≤ 2L^{A₀}, all six
    characters modulo k".
  - **Q** §6, (6.4): Siegel–Walfisz for d ≤ L^{B+2}.
- **No statement about progressions for μ(p+2).**

### 2.2 Lichtman (arXiv:2611.28392v1)
- **Q** Thm 1.1: Σ_{n≤X} μ(n)μ(n+1) ≪_ε X/(log X)^{1−ε}. **Q** Thm 1.2: Σ_{p≤X} μ(p+2) ≪_ε π(X)/(log X)^{1/2−ε}.
  "The proof techniques apply equally with λ … and with an arbitrary fixed shift" (p. 2).
- **Q** The typical-integer estimate (2.6) holds "uniformly for any 1-bounded weight U(s_n)", where s_n is the
  z-smooth part of n and z = exp(L^ζ), ζ < 1. This is uniformity in a weight that depends only on small primes, not
  in a modulus.
- Moduli that occur internally:
  - **Q** Lemma 5.4 is a weighted BV for μ at Q ≤ Y^{1/2}(log Y)^{−B}.
  - **Q** Prop 8.1 is the Möbius–character cancellation for χ mod q with **1 ≤ q ≤ L^B** (it is LWW's Prop 2.2).
  - **Q** Prop 8.2: major arcs with q ≤ L^{A₀}.
- **No statement about progressions.**

### 2.3 OpenAI 007
- **Q** Theorem 1.1 (p. 3): there is an absolute c > 0 such that for every fixed a₁, a₂ ≥ 1, b₁, b₂ ≥ 0 with
  a₁b₂ − a₂b₁ ≠ 0, Σ_{n≤X} λ(a₁n+b₁)λ(a₂n+b₂) ≤ C_{a₁,a₂,b₁,b₂} X/(log X)^c. Then: "The implied constants need not be
  effective, and **no uniformity for coefficients growing with X is asserted.**"
- **Q** Proposition 2.1 (p. 7): "for every fixed h, l ≥ 1 and b ∈ Z,
  (1/X)Σ_{n≤X, n≡b (mod l)} λ(n)λ(n+h) ≪_{h,l} (log X)^{−c}". This is a **fixed-modulus** progression result, with
  the constant depending on l.
- **Q** Proposition 18.4: the qualitative binary Elliott statement on fixed progressions (fixed l).
- **Q** §1.1 (p. 5) points to the only uniform-coefficient result it knows: Tao–Teräväinen [TT26, Thm 3.1, Remarks
  3.2], "with coefficients allowed to grow slowly, outside a quantitatively controlled exceptional set of scales"
  (see §3.1 below).

### 2.4 OpenAI 011a (PD law) and 011b (μ(p−1) = 1 infinitely often)
- **Q** Both list Siegel–Walfisz "uniformly for r ≤ (log y)^C" as the classical prime input. Constants are not
  effective (011b, Prop 2.1; 011a, §2.1).
- **Q** 011b, Thm 6.1 (Type II distribution). Its hypothesis (6.1) is a discrepancy condition on α against
  "mod(χ) ≤ L^B, |t| ≤ L^B". This is a Siegel–Walfisz-range character input.
- **Q** 011b, **Theorem 7.1 (Congruence distribution)**: "For every fixed 0 < ϑ < 1/2 and D > 0,
  Σ_{d≤x^ϑ, d odd squarefree} |r(d)| ≪ x L^{−D} + X_A L^{−18}". Here r(d) is the discrepancy of the
  **parity-selecting weight** A(u) on 2u+1 ≡ 0 (mod d).
  - This is a genuine BV-level statement inside the 2026 corpus.
  - INF: it is the *dual* object, not ours. The modulus is a congruence on the variable u that carries the
    multiplicative weight. That variable has an explicit prime slot, so χ(u)A(u) factors and the large sieve applies.
    Nothing shifted sits inside the sum: primality of 2u+1 is detected afterwards by the sieve. In MV's hypothesis the
    sum contains both μ(·) and the prime indicator at shifted arguments; that is the case where the large sieve cannot
    be inserted (§3.2). So 011b Thm 7.1 is Type I information for a sieved set, like BV in Chen-type arguments. It is
    not equidistribution of μ(p+2) in progressions.
- **Q** 011a, Lemma 7.2: a summed progression remainder over r ≤ x^{c₀}, r | u+1, for weights built from divisor
  marks. This is again Type I information for the predecessor weights, used to presieve.

### 2.5 Murty–Vatwani (what exactly is needed)
- **Q** (1.4) EH_{μ_h}(x^η): Σ_{q≤x^η} max_{y≤x} max_{(a,q)=1} |Σ_{n≤y, n≡a(q)} Λ(n)μ(n+h) − (1/φ(q))Σ_{n≤y} Λ(n)μ(n+h)|
  ≪_A x/(log x)^A.
- **Q** Theorem 1.1: EH_Λ(x^θ(log x)^C) and EH_{μ_h}(x^{1−θ}) for some fixed θ < 1 give (a) twin asymptotic ⟺
  Σ Λ(n)μ(n+h) = o(x), and (b) Σ Λ(n)Λ(n+h) ≥ (1−o(1))𝔖(h)(1−A(h))x.
- **Q** p. 647: the proof works with the single class n ≡ −h (mod q) in place of the maximum over classes.
- INF (from reading §4): part (b) does **not** use global cancellation of Σ Λ(n)μ(n+h) at all. EH_{μ_h} is used
  only through the **signed** sums S₃ = Σ_{e<x/y} μ(e) log e Σ_{n≡−h(e)} Λ(n)μ(n+h) and the analogous S₄
  (Props 4.1–4.3). So the 2026 global results, if correct, would upgrade (b) to an asymptotic via (a). They are not
  the missing ingredient for (b): that is equidistribution in progressions.

---

## 3. Question 3: other results in progressions, at a fixed shift

### 3.1 Tao–Teräväinen, arXiv:2512.01739v2: the most uniform known statement (statement read)
- **Q** Theorem 3.1: for 1-bounded multiplicative g₁, g₂ and 1 ≤ L ≤ log X (non-pretentious or equidistributed
  case), there is an exceptional set E ⊂ [√X, X] of logarithmic density ≪ L^{−c} such that, for any W ∈ [L^c] and
  any b, h₁ ≠ h₂ = O(L^c),
  (W/N) Σ_{N<n≤2N} (g₁(n+h₁) − δ_N) g₂(n+h₂) 1_{n≡b (mod W)} ≪ L^{−c} for all N ∈ [√X, X] \ E.
- **Q** Remarks 3.2: in particular Σ_{n≤N} λ(a₁n+b₁)λ(a₂n+b₂) ≪ N(log N)^{−c} for coefficients up to (log N)^c,
  outside E.
- So the moduli reach (log X)^c with a tiny c, for **almost all scales**, and **without primes**: there is no
  Λ(n)μ(n+h) analogue. Unrefereed.

### 3.2 Why there is no BV-type result for Λ(n)μ(n+h) (INF, the structural obstruction)
- Bombieri–Vinogradov for Λ works as follows. Decompose Λ into bilinear pieces α*β. Then χ(mn) = χ(m)χ(n) splits the
  character sum into a product A(χ)B(χ), and the multiplicative large sieve gives
  Σ_{r≤R}Σ*_χ |A(χ)B(χ)| ≤ (R²+M)^{1/2}(R²+N)^{1/2}‖α‖‖β‖.
- For Σ_{n≡a(q)} Λ(n)μ(n+2) the decomposition gives Σ α_mβ_nχ(m)χ(n)μ(mn+2). The factor μ(mn+2) does not split, so
  there is no product and the large sieve has nothing to act on.
- Decomposing μ(n+2) instead leaves Λ(mn−2) unsplit. The obstruction is symmetric.
- Without bilinear splitting, the large sieve applied to the whole sequence c_n = Λ(n)μ(n+2) gives only the trivial
  bound at R ≤ √x.
- This is the same reason no BV theorem is known for Λ(n)Λ(n+2). I know of no paper that circumvents it for these
  sums (the search is described in §6).

### 3.3 Averages over the shift (no progressions)
- **Q** Lichtman–Teräväinen (FMS 2022, abstract): the HLC sums are o(X) for all but o(H) values of h₁ ≤ H, once
  H ≥ (log X)^{ℓ+ε}. A grep of the full text for "progression" finds nothing.
- **Q** LWW (p. 3) record Lichtman QJM 2022: Σ_{h≤H}Σ_{p≤x} μ(p+h) = o(Hπ(x)).
- MRT 2015 and its successors average over h; not opened here. These are averages over the shift, not over
  moduli.

### 3.4 Conditional frameworks that would consume such a result
- **Murty–Vatwani 2017**: twins, as quoted in §2.5.
- **Huang–Li, arXiv:2005.03811** (abstract and §1 read).
  - **Q** Theorem 1: EH(N^θ(log N)^{2A+8}) and EH_μ(N^{1−θ}) together give r̃(N) ≥ 𝔖(N)(1−A(N))N + O(N/(log N)^A).
  - **Q** Corollary 1: binary Goldbach follows if EH_μ(N^{θ′}) holds for some θ′ > 1/2, using BV.
  - **Q** Here EH_μ is the Goldbach twist Λ(n)μ(N−n) in progressions. It "continues the work of Pan in 1982"
    (Pan, Chinese Ann. Math. 3 (1982) 555–560; title only).
- **Vatwani 2019, Math. Z. 293**: by title, further EH variants and the twin prime conjecture. **Not read.**
- **Relevance to `theoremC.md`** (an observation; the decision is the parent's). Huang–Li, Murty–Vatwani and Pan are
  prior "sum of the two levels exceeds 1" theorems for Goldbach and twins. They must appear in the rule-12 literature
  check that Theorem C still owes. On my reading Theorem C differs from them: it is stated for general bounded
  sequences, with one fixed ν and no Bombieri parametrisation. That makes it a generalisation of the MV/Huang–Li
  mechanism, not an independent one.

### 3.5 Exceptional characters and quasi-RH
- Tao–Teräväinen (JLMS 2022) and Matomäki–Merikoski (IMRN 2023) work under Siegel zeros (titles and abstracts in
  A29; not opened here). In that world the primes acquire level beyond 1/2 (the Friedlander–Iwaniec mechanism).
- The no-Siegel-zero claims (OpenAI 003 and its human re-derivations, A29 §A3) make this branch vacuous if they stand.
- INF: in the other direction, the claimed zero-free half-plane Re s > 7/8 (OpenAI 003, quasi-RH; claimed,
  unrefereed) would extend the Prop 2.2 / Prop 8.1 input from conductors ≤ (log x)^B to conductors up to a small
  power of x, with power saving. LWW's Remark 3 (shift h ≍ x under quasi-RH) points the same way. It would not remove
  the bottleneck of §4.1(b).

### 3.6 Function fields: where the needed statement is a theorem
- **Q** Sawin–Shusterman (abstract): "a level of distribution close to 1 for the Möbius function in arithmetic
  progressions" and "a level of distribution beyond 1/2 for irreducible polynomials", which yields twin primes over
  F_q[T] (q large).
- In SS22 the level comes from geometry (Möbius mimicked by characters on special subspaces; map §4.1 "Pellet +
  derivative"). Nothing analogous is known over ℤ.

---

## 4. Questions 2 and 4: where q enters, what limits it, and how far is the goal

### 4.1 Where a modulus would enter in the 2026 arguments (INF)
Put the congruence p ≡ a (mod q) (or MV's class q | p+2) into LWW's or Lichtman's argument.

1. **W-weight / exceptional-integer step** (LWW §2.3; Lichtman §4 and Lemma 4.1).
   - This step is sieve-theoretic: upper-bound sieves and BV for primes with divisor-sum weights of size x^{o(1)}.
   - In a progression mod q the same bounds hold with q·(moduli) in place of the moduli, so this step is uniform for
     q up to x^{1/2−ε}.
   - **Not the bottleneck for the range of q.** It *is* the bottleneck for the size of the saving: (log x)^{−1/2+ε}
     for μ(p+2), (log x)^{−1+ε} for binary Chowla (Lichtman §2).
2. **Type I sums.**
   - These use BV for μ at level x^{1/2}, with Type I moduli ≤ x^{2/5} (LWW), so an extra q ≤ x^{1/10} fits.
   - Not the bottleneck.
3. **Type II with the manufactured factor**: Cauchy–Schwarz, the determinant equation bmn − ars = 2(a−b), then major
   and minor arcs.
   - **(a) Character input.** A congruence on mn is detected by characters mod q, χ(m)χ(n), which are absorbed into
     the arbitrary coefficients α, β. The minor-arc and operator estimates are stated for general coefficients
     (LWW Prop 4.2), so they survive. But the major arcs (LWW Prop 5.3; Lichtman Prop 8.2) need α_m = μ(m)R_Z(m)
     exactly, and need cancellation of μχ for characters mod q·k. That is Prop 2.2 / Prop 8.1, available for conductor
     ≤ (log x)^B (Siegel–Walfisz range, ineffective).
   - **(b) Size of the saving.** Every Type II bound is X·L^{−A} (LWW Prop 4.2: Q_Y − Q_Y^maj ≪ XY L^{−A}). A
     progression costs a factor ≈ q against the main term x/q. Splitting into φ(q) characters bounded one by one
     gives the progression sum ≪ max_χ |S_χ| ≪ X L^{−A}, which beats x/q only for **q ≤ (log x)^{A−1}**.
   - Going beyond needs either power savings in the determinant/graph-expansion step, or averaging over χ before
     Cauchy–Schwarz. The method has neither. Its savings come from medium primes with log p ≍ L^{a_i}, a fixed number K
     of them, and denominators ≤ L^{A₀}, so the gains are intrinsically log-power. And averaging over χ is blocked by
     §3.2.
4. **The modulus on the μ side (MV's single class q | p+2).**
   - Σ_{p≡−2(q)} μ(p+2) = μ(q)·Σ_{m≤x/q, (m,q)=1} μ(m)·1[qm−2 prime]: a shifted-prime problem with linear coefficient
     q, i.e. affine forms (m, qm−2).
   - This is formally the same as LWW's manufactured factor a | mn+2. But one fixed q gives only the diagonal
     a = b = q in the determinant step; the gain needs averaging over many pairs a ≠ b.
   - Combining (q·a with a from the medium window) leaves the determinant equation unchanged but adds the congruence
     mn ≡ −2 (mod q) on both sides. The lattice-point counting would then have to be uniform in a modulus q ≤ x^ϑ in
     boxes of side ≥ x^δ. That is plausible only for ϑ well below δ.
   - Even then, (b) bounds the result: every modulus contributes an error X L^{−A}, so an average over q ≤ x^ϑ fails
     unless those errors are themselves summable over q. They are not, because each is a full-length bound.

**Plausible maximal range with the same tools (INF): q ≤ (log x)^A, one modulus at a time.**
- For μ(p+2) the likely statement is Σ_{p≤x, p≡a(q)} μ(p+2) ≪ π(x)/(φ(q)(log x)^{1/2−ε}) uniformly for
  q ≤ (log x)^B, with ineffective constants.
- For Chowla the analogue has saving (log x)^{1−ε}. For OpenAI 007 it is (log x)^{−c} with q ≤ (log x)^{c′}, matching
  Tao–Teräväinen's W ≤ L^c.
- **Not stated anywhere; nobody has written it down.**
- A Bombieri–Vinogradov average over q ≤ x^ϑ, for any fixed ϑ > 0, is **not** reachable with these tools.

### 4.2 Distance to Murty–Vatwani, and to Theorem C (INF, with the arithmetic shown)

| | modulus range | saving needed per modulus (relative to the trivial x/φ(q)) |
|---|---|---|
| MV with BV (θ = 1/2) | Σ over q ≤ x^{1/2}(log x)^{C} (just beyond BV) | (log x)^{−A}, all A (as stated); our reading of §4: S₃ = o(x) needs average relative saving better than (log x)^{−2} |
| MV / Theorem C with EH (θ = 1−ε) | Σ over q ≤ x^{ε}, any fixed ε | as above; Theorem C as written: η(t) ≪ t(log t)^{−5}, i.e. relative ≈ (log x)^{−6}; its remark: endpoint needs > (log x)^{−2} |
| 2026 claims, stated | q = 1 (Lichtman, LWW); fixed l (OpenAI 007) | (log x)^{−1/2+ε} for μ(p+2) (Lichtman Thm 1.2, no separate proof section); o(1) (LWW) |
| 2026 tools, plausible (INF) | q ≤ (log x)^A individually; no average | same as above |

So there are two independent gaps.
- **Range.** From (log x)^A to x^{1/2} (BV case) or to x^ε (EH case). In the exponent of x: level 0 against level
  1/2, or against any ε > 0. At x = 10^100, log x ≈ 230, so (log x)^5 ≈ 6·10^11, against x^{1/2} = 10^50 and
  x^{0.01} = 10, as computed. Asymptotically the gap is unbounded in orders of magnitude, since log of the ratio is
  ϑ·log x − A·log log x → ∞. *The figures here are trivial arithmetic, done by hand for illustration; they are not
  data and enter no document.*
- **Saving.** Even at q = 1 the best claimed saving, (log x)^{−1/2+ε}, falls short of the ≈ (log x)^{−2−ε} that the
  hyperbola/MV mechanism consumes. In Lichtman's method the saving is capped by exceptional integers: p+2 with few
  prime factors in the medium windows. Those form a set of density ≈ L^{−(β−α)} and carry the same parity problem in
  sparser form, so this cap is structural, not technical (INF).

Historically, the step from Siegel–Walfisz to Bombieri–Vinogradov for the primes needed the large sieve plus a
bilinear decomposition. For Λ(n)μ(n+2) the bilinear decomposition does not interact with the large sieve (§3.2). So
the gap is a missing method, not a missing optimisation.

### 4.3 Is there an intermediate target worth attacking?
- **(T0) Siegel–Walfisz-range extension** (q ≤ (log x)^A): plausible with the 2026 tools, and not useless as
  mathematics. But it is **provably insufficient for twins by sieve reasoning**: the repository's Theorem A′
  (map §6.2, Figure `fig:twisted`; `RJB` Theorem A′) shows that Möbius-twisted information up to x^{1/(7 log log x)} cannot force primes in Bombieri's
  setting, and (log x)^A lies far below that. Not worth attacking *for the goal*.
- **(T1) Level x^ϑ for a small fixed ϑ, with EH at level 1−ϑ** (MV with θ = 1−ϑ; Theorem C with α = ϑ). This is the
  smallest target in the progression formulation. INF: unreachable with the 2026 tools (§4.1(b), §3.2).
- **(T*) The signed form that the proofs actually use** (INF, from MV §4 and the hyperbola identity in Theorem C).
  - MV's part (b) consumes EH_{μ_h} only through
    S₃ = Σ_{n≤x} Λ(n)μ(n+2)·Σ_{e | n+2, e ≤ D} μ(e) log e and the companion S₄ (weights μ(e), log(n+2)), with
    D = x^ϑ.
  - So what is needed is **one global sum**: μ(p+2) correlated with a Möbius-truncated divisor sum of p+2 of level
    x^ϑ, with a saving of o(x) (more precisely, S₃, S₄ = o(x) once the global sum is o(x)). It is not a sum over q of
    absolute values.
  - This is formally much closer to what the 2026 methods do: they handle global sums μ(p+2)·U(p+2), but only for
    weights U depending on the z-smooth part (z = exp(L^ζ), Lichtman (2.6)). A level-x^ϑ divisor sum depends on large
    divisors.
  - Inserted into LWW's Type II, the factor e = e₁e₂ (e₁ | a, e₂ | h) puts a congruence e₂ | h, e₂ ≤ x^ϑ, inside the
    Cauchy–Schwarz over h. That reintroduces the modulus problem, but now with smooth Möbius weights c_{e₂}, which
    might be averaged in a well-factorable / dispersion manner (à la BFI) rather than in absolute value.
  - **Warning (crank check).** Given EH at level 1−ϑ, the hyperbola identity makes (T*) equivalent in strength to the
    twin asymptotic. Its difficulty is the twin problem's, not an intermediate one. Its only merit is the form: a
    single bilinear sum with smooth Möbius-weighted moduli, which is the shape where Type II technology (and possibly
    BFI-style dispersion) is applied. AGENTS.md requires a one-sentence answer to "which estimate on Re z ≤ 0, from
    where": for (T*) it would be a bilinear estimate (Type II over the manufactured factor) carrying a level-x^ϑ sieve
    weight. No source supplies one.
- **Decision-level summary for the author.**
  - The 2026 wave does not shorten the route to Murty–Vatwani in any measurable way: it fills the q = 1 slot, which
    MV's lower bound (b) does not even need.
  - The part MV needs is a level-of-distribution theorem in a power of x, and no method, old or 2026, gives one for a
    shifted binary sum.
  - If one wants to probe the 2026 machinery, the least-bad target is (T*) at a tiny ϑ, or first at
    D = exp((log x)^{κ}) with κ < 1. The latter lies inside the region of Theorem A′ and so proves nothing about
    twins, but it tests whether the method tolerates divisor weights beyond the z-smooth part.
  - The cost of being wrong is small either way: a month's reading, no claim affected.

---

## 5. Consequences for the map paper (suggestions, not edits)
- Map l. 699–700 ("Extending the global cancellation … to small moduli would climb the ladder … but is not known to
  reach twins") is consistent with this report. It could be sharpened to: "with the 2026 tools, plausibly to moduli
  ≤ (log x)^A, which Theorem A′ shows is far too few".
- Map l. 840–843: correct as far as checked. Note that MV's lower bound (b) does not use global cancellation (§2.5),
  so "its global part alone is not enough" is true in the strong sense: the global part is not even an input to (b).
- Add Huang–Li (and Pan 1982, Vatwani 2019) next to MV17 as the Goldbach analogue and follow-ups. This also bears on
  the rule-12 check for Theorem C.
- Add Tao–Teräväinen arXiv:2512.01739 as the most uniform (W ≤ (log X)^c, almost all scales) two-point
  progression result.

## 6. Method and limits
- Texts came from the PDFs already downloaded in this session's scratchpad (arXiv 2610.20242v2, 2611.28392v1, the 007
  `final.pdf`, MV17), plus fresh downloads this session: OpenAI 011a/011b via `raw.githubusercontent.com` paths from
  `CONTENTS.md`, and arXiv 2005.03811, 2512.01739, 2111.08912. All were converted with `pdftotext -layout`.
- Searches: arXiv API (abstract queries "Chowla AND progressions", "Liouville AND level of distribution",
  "Vatwani", "Hardy–Littlewood–Chowla", and others); Crossref for Vatwani 2019; one web search. The arXiv abstract
  search is coarse, so absence of evidence is weak evidence: a specialist might know a paper I missed. The likeliest
  places are Vatwani 2019 (unread) and work on "Möbius on shifted primes in progressions" by Pintz or Timofeev, which
  I did not search.
- No proof was checked. All statements in §4 marked INF are my reading of the argument structure. They should go to an
  independent reader (prompts/08) before any document relies on them.
