# A23: Is K0 ("λ(p+2) = −1 for infinitely many primes p") established or claimed in 2026 work?

Date: 2026-12-09. Reader: model (Claude), acting as referee (`prompts/02`, `prompts/06`). No person has read
this report. Nothing in it is a verification; it is a model reading plus our analysis, labelled line by line.

## Sources and status marks

Tags: **read (model) p. N** = I opened the PDF text myself (pdftotext -layout) and read the passage;
**our analysis** = an inference made here, not stated by any author; **memory, unverified** = not checked
against a source in this round and not citable.

| key | source | version | what I read |
|---|---|---|---|
| LWW | Lü–Wang–Wu, *On the Hardy–Littlewood–Chowla conjecture*, arXiv:2610.20242 | v2 (19 Nov 2026, 75 pp.) is the latest; the arXiv abstract page on 9 Dec lists only v1, v2 | pp. 1–17 (intro, §2.1–2.3, start of §4), p. 27, pp. 46–47, pp. 70–72 (end of §5.3, §6) in full; the remaining §4 pages only at the passages located by search (list in Q3) |
| Li | Lichtman, *Improved bounds for the binary Chowla conjecture*, arXiv:2611.28392 | **v1 only** (20 Nov 2026, 36 pp.); the abstract page on 9 Dec shows no v2 | pp. 1–3, §5 (Prop. 5.2), Prop. 7.1 (pp. 19–20); full-text search for any shifted-prime proof |
| OAI-PD | OpenAI, *The Poisson–Dirichlet law for prime predecessors*, 24 Sep 2026, 74 pp., `github.com/openai/math`, `preprints/The-Poisson-Dirichlet-Law-for-Prime-Predecessors-September-24-2026/paper.pdf` (LaTeX in `build/`) | single dated version | abstract, contents, §1 (pp. 2–5), the import passages (pp. 5–6, §6.1), Lemma 3.3 statement (p. 15) |
| OAI-EV | OpenAI, *Prime Predecessors with an Even Number of Prime Factors*, dated 17 Sep 2026, 45 pp., same repository | single dated version | §1–2, §5 (weights), §8 (extraction, pp. 36–45), reference list |
| OAI-2pt | OpenAI, *Ordinary two-point correlations of multiplicative functions*, 24 Sep 2026 | – | not re-read; A16 read §1 |
| repo | `openai/math` README, CONTENTS.md, `lean/formalization.yaml` | fetched 9 Dec | searched for families 007 and 011 |

All files are in the session scratchpad (`a23/`, `dl/lww.txt`, `dl/li.txt`); none was copied into the repository.

## Correction to the brief and to A16 (flag only; I edited nothing)

- **LWW do not depend on OAI-2pt.** LWW's reference list (read (model) p. 75) has exactly two OpenAI items:
  [17] = OAI-PD, the source of the determinant/operator method, and [18] = OAI-EV, cited only in Remark 4.
  OAI-2pt is not cited. Lichtman cites OAI-2pt as [18], but only for context (pp. 1–2): his Theorem 1.1 is
  presented as an improvement on it, not as a consequence.
- **A16, line 117**, says "Lü–Wang–Wu (audit A6) rest on it" (on OAI-2pt). That is wrong: they rest on
  OAI-PD. Candidate for ERRATA.
- **A6** listed OAI-PD as "not accessible (not attempted)". It is public (path above), with LaTeX sources.

---

## Q1. Exact statements, and whether they imply K0 or K0′

K0: λ(p+2) = −1 for infinitely many primes p. K0′: λ(p+2) = +1 infinitely often. If μ(n) = ±1 then
λ(n) = μ(n), so μ(p+2) = −1 implies λ(p+2) = −1, and μ(p+2) = +1 implies λ(p+2) = +1.

**LWW Theorem 1** (read (model) p. 3): "As x → ∞, Σ_{p≤x} μ(p+2) = o(π(x))."

**LWW Theorem 2** (read (model) pp. 3–4): for each κ ∈ {−1, 1},
#{p ≤ x : μ(p+2) = κ} = (½ ∏_{p>2}(1 − 1/(p(p−1))) + o(1)) π(x); "in particular, among the primes p for
which μ²(p+2) = 1, each of the values 1 and −1 occur with asymptotic density 1/2". The abstract (p. 1)
states the same ratio form.

- **As stated, Theorem 2 with κ = −1 is K0, with a positive proportion of all primes.** κ = +1 gives K0′
  likewise. The brief's paraphrase "each sign with density ½ among squarefree p+2" is exact.
- Theorem 1 alone already implies both, given any lower bound #{p ≤ x : μ²(p+2) = 1} ≫ π(x). That bound
  is classical (Siegel–Walfisz), and LWW prove it as Prop. 6.1 (p. 71).
- **Re-derived here, from the definitions (our analysis, a routine check):** 1{μ(m) = κ} = (μ²(m) + κμ(m))/2.
  For p+2 odd, the density of ℓ² | p+2 among primes is 1/φ(ℓ²) = 1/(ℓ(ℓ−1)) for ℓ > 2, which gives
  A₂ = ∏_{ℓ>2}(1 − 1/(ℓ(ℓ−1))). The Möbius-inversion and truncation argument of Prop. 6.1, with trivial
  tail d > L^{B+2} and Siegel–Walfisz for d ≤ L^{B+2}, is correct as written. **Theorem 2 is a correct
  two-line consequence of Theorem 1.** Everything rests on Theorem 1.
- **Expository error, LWW p. 4, footnote to Remark 4:** "μ(p − 1) = 1 is essentially the same as
  μ(p + 2) = 1." It is not the same. p − 1 is even, p + 2 is odd, and the shifts differ. OAI-EV's statement is
  about a different object.

**Lichtman** (v1, read (model) p. 2):
- **Theorem 1.1:** Σ_{n≤X} μ(n)μ(n+1) ≪_ε X/(log X)^{1−ε}. Binary Chowla; no primes; irrelevant to K0.
- **Theorem 1.2:** Σ_{p≤X} μ(p+2) ≪_ε π(X)/(log X)^{1/2−ε}. With the squarefree density this would give K0
  and K0′, each for a proportion A₂/2 + O((log X)^{−1/2+ε}) of primes. Lichtman does not state that corollary.
- **Theorem 1.3:** #{p ≤ x : P⁺(p−1) ≤ x^{1/u}} = ρ(u)π(x) + O(π(x)/(log x)^{1/2−ε}). This is about the
  shift −1 and smoothness, and has no sign content. Not K0.
- **No later version exists.** arXiv shows v1 only on 9 Dec, so no proofs of 1.2–1.3 have been added. A
  full-text search of v1 finds "Theorem 1.2" only on pp. 2–3, and no shifted-prime sum in the body
  (confirms A6).

**OAI-EV, Theorem 1.1** (read (model) p. 1): infinitely many primes p with p − 1 squarefree and Ω(p−1) even,
i.e. μ(p−1) = 1.
- This is the **shift −1, sign +** analogue of K0′. It is not K0: the shift is wrong and the sign is wrong.
- It is one half of Sarnak's AIM question as LWW quote it (p. 3): both signs of λ(p−1).
- Its method is positivity, not cancellation (Q2).

**OAI-PD, Theorem 1.1** (read (model) p. 3): the ordered log-factors of p − 1 converge to PD(1). No sign content.

**Verdict on Q1.**
- **K0 and K0′ are each *claimed*, with a written proof, in LWW v2 Theorem 2** (unrefereed, AI-assisted,
  two months old).
- They are also implied by Lichtman's Theorem 1.2, which is stated without proof.
- In refereed literature both remain open (A21).
- ROADMAP §2.32's line "K0: … Believed open" should become "claimed (LWW Thm 2, κ = −1; unrefereed); open
  in refereed work". Per AGENTS rule 11, K0 may not be called known.

---

## Q2. The mechanism, as a referee's summary

### LWW (read (model) pp. 4–17, 27, 70)

1. **Weighted target.** Replace μ(p+2) by F(n) = μ(n+2)W(n+2), where
   W(n) = ∏_{i=1}^{K} ω_i(n)ρ^{ω_i(n)−1}/V_i (eq. 2.13, p. 7).
   - ω_i counts the prime factors of n in P_i = (exp(L^{a_i}), exp(2L^{a_i})], with 1/10 < a_1 < … < a_K < 1/5
     and L = log x.
   - **W(n) = 0 whenever n has no prime factor in some P_i. In particular W(p+2) = 0 when p+2 is prime.**
2. **Vaughan for Λ** with Z-rough variables (Prop. 2.1, pp. 4–5; Z = exp(L^{0.24}), U = V = x^{1/5}):
   Σ Λ(n)R_Z(n)F(n) = T₁ − T₂ + T₃.
   - **Type I:** T₁, T₂ need distribution of F(qk) over k at moduli q ≤ UV = x^{2/5}. They are bounded by
     O(xL^{−A}) via Bombieri–Vinogradov for μ in progressions (Prop. 3.1, p. 10, quoting Murty–Vatwani).
   - **Type II:** T₃ = Σ_{m>U, n>V} μ(m)R_Z(m)c_V(n)R_Z(n)F(mn).
     - The ranges are M, N ≥ x^{1/5} with MN ≍ x (p. 15).
     - The Möbius function sits on the **prime-side** variable m (from Λ = μ ∗ log), not on p+2.
3. **The step where p+2 must be "bulk"** (pp. 15–16).
   - Expand W over a = p_1⋯p_K, one prime p_i from each P_i, and write mn+2 = ah.
     Then μ(ah) = (−1)^K μ(h) for (a, h) = 1.
   - Apply Cauchy–Schwarz over the cofactor h, **discarding μ(h)ρ^{ω(h)} by |·| ≤ 1** (eq. 4.6).
   - What remains, Q_Y (eq. 4.7), counts solutions of (mn+2)/a = (rs+2)/b, i.e. bmn − ars = 2(a − b).
     Here a, b ∈ A have size Y with log Y ≍ L^{≤0.2}.
   - **The sign of p+2 has disappeared at this point.**
4. **The cancellation is proved in Q_Y**, and comes from two sources.
   - Major arcs (§5, pp. 61–69): Möbius cancellation of α_m = μ(m)R_Z(m) twisted by characters to moduli
     ≤ L^B, via Matomäki–Shao–Tao–Teräväinen Lemma 3.9(ii).
   - Minor arcs (§4, pp. 18–61): high moments of a Hilbert-space operator on primitive lattice vectors with
     marked primes from the P_i, i.e. expansion of a divisibility graph à la Helfgott–Radziwiłł and Pilatte,
     with the base-point and root-residue mechanism of OAI-PD.
   - Lichtman (p. 9, p. 15) states for his version that "neither minor arc step uses Möbius cancellation".
5. **Removing W** (p. 70) is an L² argument over b disjoint copies W_j (Prop. 2.3).
   - The loss is x·√(C_{K,ρ}/b): take x → ∞, then b → ∞. Hence o(·) with no rate.
   - **The twins sit in this trivially bounded remainder**: where all W_j(p+2) = 0, the factor
     1 − b^{−1}ΣW_j/m_j equals 1.

### Lichtman (read (model) pp. 3, 12, 19)

- Same architecture. The averaged weight is replaced by an exact partition: n is "typical" if at least 3k of
  B ≈ (β−α)log L/log 2 dyadic-type intervals (y, y²] ⊂ [exp(L^α), exp(L^β)] contain a prime factor of n
  (p. 3). A Ramaré identity is applied for typical n.
- **Type II (Prop. 7.1, p. 19):** M, N ≥ x^δ for any fixed δ > 0, with α_m = μ(m)R_z(m)m^{iv}(·) and β
  **arbitrary** (only one variable rough).
- **Type I (Prop. 5.2, p. 12):** level only q ≤ W⁵ with W³ = x^{3/100}, i.e. q ≤ x^{1/20} (Chowla case).
- The exceptional (atypical) set is bounded trivially. Its density is L^{−(β−α)+o(1)}, and β < ½ is forced
  by the moment/congruence constraints (A6, from (3.1) p. 9). This is the source of the exponent ½ in
  Theorem 1.2.

### Confirmation or refutation of the map's explanation (ROADMAP §2.12)

The explanation is **confirmed, with one sharpening.**

- Confirmed:
  - The sign is evaluated at p+2.
  - The method needs p+2 to have (many) prime factors in a medium window, [exp(L^{1/10}), exp(2L^{1/5})] for
    LWW and [exp(L^α), exp(L^β)] with β < ½ for Lichtman.
  - Every twin (p+2 prime) lies in the part that is bounded trivially.
- The sharpening (our analysis, from eq. 4.6–4.7):
  - **the parity barrier is not broken by "seeing" μ(p+2).** The sign at p+2 is thrown away by Cauchy–Schwarz.
  - What breaks it is a **Type II (bilinear) estimate for the weighted sequence a_n = W(n+2)·g(n+2)**,
    which holds for *every* 1-bounded g on the cofactor.
  - Its proof uses the medium factor a of p+2 as a second variable: the Cauchy–Schwarz pivot and the vertex
    set of the divisibility graph. The cancellation comes from μ of the prime-side Vaughan variable and from
    graph expansion.
  - The sign of μ(p+2) enters only through **Type I** (Bombieri–Vinogradov for μ), where it makes the main
    term zero.
- In the language of §2.12: this is a **Friedlander–Iwaniec-type method with the second variable supplied by
  a forced medium prime factor of p+2**, not an Euler-product method.
- The crank-check sentence for this route: *the left-half-plane estimate (z = −1 in Σ_p z^{Ω(p+2)}) comes
  from a bilinear sum (Type II with μ in the prime-side variable) on the sequence restricted to p+2 having
  medium prime factors.*

### OAI-EV: a second, positivity mechanism (read (model) pp. 1–2, 22–24, 36–45)

- The weights are A(u) = W₁(u)·a(u*)·(1 − E(u))/2 on odd u, where:
  - a(u*) forces u* to be a product of exactly r₀ primes from each of ≈ log L/log 2 bands Q_j;
  - E(u) = (−1)^{Σ_{p∈P} v_p(u)} is Liouville restricted to "group" primes in [exp(L^{1/10}), exp(L^{1/5})]
    and [exp(L^{3/10}), exp(L^{2/5})].
- Hence A(u) > 0 implies Ω(u) odd and Ω(2u) even (eq. 5.5, p. 23).
- Primes p = 2u + 1 are then extracted, Harman/Chen-style, in three steps:
  - presieve;
  - remove unbalanced composites by Type II proxy estimates (Lemma 8.8);
  - bound balanced semiprimes (Lemma 8.9).
  The positive remainder is a prime mass ≫ X_A/L (p. 44).
- The parity-breaking input is a Type II theorem for this **nonnegative, sign-selected** weight (Thm 6.1).
  In the correlation, the "group-supported Liouville sign … occurs twice … and cancels by complete
  multiplicativity" (p. 2).
- **Again the sign is imposed on an integer that is entirely bulk.** u is a product of ≍ log log x band
  primes, and primality is detected on the other side.
- Unlike Pintz's positivity method (A22), this one **prescribes the shift**.
- **Adapting it to K0 (our analysis):** put the weight on u = p+2 with Ω(u) odd and detect primes u − 2.
  Nothing in the construction looks specific to −1 except the bookkeeping of the factor 2. This is not
  written anywhere.

### Role of the OpenAI preprint(s)

- **OAI-PD is LWW's dependency.** It is publicly checkable now (path above).
  - LWW adapt its one-sided marked Type II / determinant estimate (OAI-PD Thm 3.1, §§3–5).
  - LWW p. 27: "we reduce … to a moment estimate … as in [17]".
  - LWW p. 47: they follow "the construction of OpenAI [17] by introducing auxiliary operators G_j, O_j".
  - Appendix A (p. 72) reproves a variant of OAI-PD Lemma 3.3 (root residues), "the proof follows the
    argument of [17]".
- **I found no OAI-PD lemma that LWW import without proof.** The adaptation is rewritten, with the omissions
  listed in Q3.
- OAI-PD itself is not self-contained. §6 imports the dilation-graph and ideal-kernel theorems of the
  companion OAI-S, *Weighted dilation graphs, smooth shifted primes and totient fibers* (OAI-PD p. 5 and §6.1:
  "This is S [21, Theorem 4.1 and Lemma 4.3]"). That import serves the two-sided correlations of the PD
  extraction, not the one-sided estimate LWW use.
- OAI-EV imports from the same S: dilation-graph transference, ideal kernel, the Block sieve (Lemma 8.1), and
  the proxy estimates (Lemma 8.2), "We do not reprove those results" (p. 1).
- **Formalisation:** none found.
  - The repository's CONTENTS.md family 011 (PD, S, EV) has no Lean link; family 007 (OAI-2pt) does.
  - `lean/formalization.yaml` has no entry matching these titles (grep).
  - The repository README: "Some of the unformalized results could have issues."
- **Provenance oddity:** OAI-EV is dated 17 Sep 2026 but cites OAI-S, dated 24 Sep 2026. The files may have
  been revised without a new date. Record it; it does not bear on correctness.

---

## Q3. Gaps, omissions, doubtful steps

### LWW v2 (page numbers are PDF pages)

1. p. 7: "By calculation, one may find that m_W = 2^{K(ρ−1)} + o(1)". Not shown; only m_W ≍ 1 is needed.
   Harmless.
2. p. 13: "one may find that" (choice of C in R₀ = ⌈C log L⌉). Routine.
3. **p. 16: the terms with (a, h) > 1 are "O(XL exp(−L^{1/20}))" "by trivial estimate"**, one sentence with no
   computation. Plausible: it needs p_i² | mn+2 with p_i > exp(L^{1/10}).
4. p. 20, p. 33, p. 37, p. 44 ("By calculate"), p. 60: "by calculation, one may find" steps inside the moment
   expansion and its error terms. These are the core of the parity-breaking argument, and the computations are
   not displayed.
5. **p. 22: "it is easy to see G₁* = G₁"**. This self-adjointness feeds the moment/Hölder step.
6. **p. 46, Prop. 4.5(ii): "the argument is almost identical, and hence we omit the details."**
7. p. 53 and p. 69: "the same argument applies to the adjoint" or "to Q". Routine if true.
8. pp. 72–74, Appendix A (counting primitive vectors in a matrix congruence class) was "established" with
   ChatGPT's assistance (p. 75). It is a load-bearing lemma.
9. **Imported statements:**
   - Matomäki–Shao–Tao–Teräväinen Lemma 3.9(ii) (refereed, Forum Math. Pi), used beyond its stated range?
     Not checked by me.
   - Murty–Vatwani Bombieri–Vinogradov for μ (refereed).
   - Bombieri–Vinogradov and Siegel–Walfisz.
   - No unproved OpenAI lemma is imported.
10. **Ineffectivity (Siegel) is never stated.** Our analysis; this does not affect truth.
11. Not checked by me at all: the ≈ 40 pages of §4.2–4.7 (path expansion, base-point transform, equidistribution
    over lines in P¹(F_p), repeated-prime operators). This is where an error would be.

### Lichtman v1

1. **Theorems 1.2 and 1.3 have no proof.** One sentence (p. 2): "the same proof method also establishes a
   companion result".
2. Minor arcs, §§9–11: "a technical adaption of Lü–Wang–Wu [11], which we outline for completeness" (p. 6).
   The proof of Theorem 1.1 inherits LWW's unwritten steps.
3. Prop. 8.1 (major arcs) is one line: "This is [11, Prop. 2.2] … Both changes follow from their proof"
   (A6, p. 22). The large-values count is used in a wider range than LWW's without rechecking.
4. The author states that he did not read the primary materials closely: "much more helpful to ask questions
   … with ChatGPT-6, rather than read the primary materials themselves" (p. 3).
5. **What a proof of 1.2 would need (our analysis).**
   - A Vaughan identity for Λ whose rough variable carries μ(m)R_z(m); LWW Prop. 2.1 supplies one.
   - Prop. 7.1 with mn+2 in place of mn+1.
   - A fundamental-lemma bound for the atypical set of shifted primes p+2, needing Bombieri–Vinogradov for
     primes at level ≈ x^{1/3}.
   - Type I at p+2.
   Each piece looks available. None is written.

### Verdicts (model reading; none is a verification)

| statement | verdict | reason |
|---|---|---|
| LWW Thm 1, Σ_p μ(p+2) = o(π(x)) | **(b) plausible with gaps** | coherent architecture; the core §4 has several undisplayed computations, one omitted case (p. 46), an LLM-assisted counting lemma, and no referee; the same core is used independently by OAI-PD and Lichtman, which is consistency, not verification |
| LWW Thm 2 (both signs, density A₂/2 each; **contains K0, K0′**) | **(a) complete and plausible *given* Thm 1** | the deduction pp. 71–72 is re-derived above; its status is exactly that of Thm 1 |
| Lichtman Thm 1.2 | **(b) plausible, but the proof is absent** | stated without proof; ingredients exist (above) |
| Lichtman Thm 1.3 | **(c) unsupported as a claim of this paper** | no proof; it is a rate for OAI-PD's theorem, whose extraction (OAI-PD §§6–8, importing OAI-S) Lichtman does not redo |
| OAI-EV Thm 1.1 (μ(p−1) = 1 i.o.) | **not assessed**: (b) at best | rests on OAI-S statements not reproved; I read only §§1, 2, 5, 8 |

---

## Q4. The bridge question: from bulk sign to the edge

### (i) What the LWW Type II gives on the twins branch, if it is correct (our analysis, not stated by any author)

The bound on Q_Y (eq. 4.7) does not involve the cofactor function at all. So if LWW §§4–5 are correct, their
argument proves, for **every** 1-bounded g,

  T₃ for F_g(n) = Σ_{a∈A, a | n+2} c(a)·g((n+2)/a)  is  O(xL^{−A}),

where A = {p_1⋯p_K : p_i ∈ P_i} and c(a) = ∏ 1/V_i.

- Take **g = 1_{prime}**. The Type I sums then need primes h in progressions ah ≡ 2 (mod qr) with
  qr ≤ x^{2/5+o(1)}. That is Bombieri–Vinogradov, and it has a computable main term.
- The method would therefore give an **asymptotic** for
  #{p ≤ x : p + 2 = p_1⋯p_K·q, p_i ∈ P_i, q prime},
  of order x/(log x)², the same order as the twin count.
- With K even this is **K0 at bounded Ω**: Ω(p+2) = K+1 is odd. Here K is fixed, and A6 records that LWW need
  K > 200(A+3).
- It also gives **P⁺(p+2) ≥ p^{1−o(1)}** infinitely often, because a ≤ exp(2K L^{1/5}) = x^{o(1)}.

**Crank check on this inference.**
- I recall the best refereed exponent for the largest prime factor of shifted primes as well below 1
  (memory, unverified; not to be quoted). If so, the inference shows that **LWW's Type II, if true, is
  stronger than the stated Theorem 1**: it contains "twin primes up to a medium dilation".
- That is not a contradiction. OAI-PD's Theorem 1.1 claims the analogous statement at the shift −1 with a much
  larger dilation. Since P(L₁ > t) = log(1/t) for t ≥ ½ under PD(1) (from ρ(u) = 1 − log u on [1, 2],
  derived from the ODE quoted in OAI-PD (1.3)), PD(1) puts mass ≈ ε on P⁺(p−1) ≥ p^{1−ε}.
- **This is a testable consequence, and a specialist should be asked about it.** If a referee knows a reason
  the cofactor-insensitive Type II cannot hold for g = 1_{prime}, that reason is an error in LWW.
- It should become a named `hyp_*` (status: open, our inference from a claimed preprint), not a theorem.

### (ii) Where the method stops

- Every version needs **a divisor a of p+2 built from k ≥ 1 (in practice large, fixed) primes in a medium
  window**:
  - LWW: [exp(L^{1/10}), exp(2L^{1/5})];
  - Lichtman: [exp(L^α), exp(L^β)], β < ½;
  - OAI-EV: band and group primes, with u entirely composed of them.
- The window's upper end is forced (β < ½, Lichtman (3.1)): the moment length and the congruence moduli must
  stay small. The window cannot move up toward x.
- The pivot a must be nontrivial: with a = 1 there is one h, Cauchy–Schwarz gains nothing, and Q_Y becomes the
  square of the twin count itself.
- **Twins are exactly a = 1.**
- In OAI-PD's language, twins are the vertex V₁ = 1 of the simplex. It carries relative mass ≍ 1/log x, which
  any weak-limit law or any o(π(x)) / (log x)^{−1/2+ε} error cannot see.

### (iii) Closest twin-branch statements the method plausibly reaches, from nearest to the edge

1. p+2 = a·q, q prime, a a product of K ≥ k₀ medium primes, with prescribed parity of K: Ω(p+2) = K+1, odd or
   even. Inference (i). Here k₀ is the minimum number of medium factors the expansion step needs (large for
   log-power savings; whether an o(1) version works at small K is not addressed anywhere).
2. Both signs of λ(p+2) among p with P⁺(p+2) ≥ p^{1−ε}, for each fixed ε > 0. This would be a PD-for-(p+2)
   analogue, not written.
3. λ(p+2) = −1 with p+2 ∈ P_r for a bounded r without medium-factor structure: **not reachable.**
   - p+2 = q₁q₂q₃ with all q_i > x^{c} has no medium factor; it is exceptional.
   - Chen-type edge results remain sign-blind.

### (iv) Is there a way to move the bulk sign information to the edge?

**Not by these methods, and the obstruction is structural, not quantitative.**
- Their saving degrades as the required number of medium factors k decreases. It does not exist at k = 0,
  which is the §2.10 "r → 0" degeneration.
- Interpolation in K (or in z) from bounded K+1 down to Ω = 1 would need uniformity as the medium-factor
  constraint vanishes. That is exactly the exceptional set.
- The one nontrivial bridge this round finds is inference (i): the methods seem to reach **Ω(p+2) bounded,
  with a medium cofactor**. That is the nearest the bulk comes to the edge, and it sits one forced medium
  factor away from twins.
- What a genuine bridge would need: a second variable for p+2 prime that is not a divisor of p+2. That is the
  §2.13 obstruction again.

---

## What this changes in the map (recommendations only; I edited nothing)

1. ROADMAP §2.32 ladder: change K0 and K0′ from "believed open" to "claimed (LWW v2 Thm 2; unrefereed; open in
   refereed work); also implied by Lichtman Thm 1.2 (no proof)".
2. ERRATA candidate: A16 l. 117 names the wrong OpenAI dependency of LWW (it is OAI-PD, not OAI-2pt).
3. Do-not-claim candidates:
   - "K0 is known" (it is claimed only);
   - "LWW break parity for twins" (twins are in their trivially bounded remainder);
   - "μ(p−1) = 1 is essentially μ(p+2) = 1" (LWW footnote, false as stated).
4. New hypothesis to state in Lean, our inference, open: `hyp_dilated_twins_medium`, giving the asymptotic for
   p+2 = a·q with a ∈ A_K, as the precise reach of the bulk method on the twin branch. It needs a specialist's
   opinion before use.
5. LITERATURE.md:
   - OAI-PD → **read (model): §1, contents, import passages**;
   - OAI-EV → **read (model): §§1, 2, 5, 8**;
   - Lichtman → v1 confirmed latest on 9 Dec;
   - LWW → v2 confirmed latest on 9 Dec.

## What I checked and what I did not

- **Checked:**
  - theorem statements and abstracts of LWW, Lichtman, OAI-PD and OAI-EV;
  - LWW's Type II reduction pp. 15–17, the weight removal p. 70, and §6 with the proof of Thm 2 (re-derived);
  - Lichtman Props. 5.2 and 7.1, and the absence of shifted-prime proofs;
  - OAI-EV's weight construction and final extraction;
  - the import and formalisation status of the OpenAI files;
  - version histories on arXiv.
- **Not checked:**
  - LWW §4.2–4.7 and §5 in detail, and Appendix A;
  - Lichtman §§8–11;
  - OAI-PD §§3–8;
  - OAI-S (not opened);
  - OAI-2pt beyond A16.
- Inference (i) is ours. It needs a reader who knows the Type I side for g = 1_{prime}, and someone to confirm
  that nothing in §4 secretly uses g.
