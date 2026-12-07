# A6 — Hostile audit of two 2026 preprints on μ(p+2)

Date: 2026-12-07. Auditor: model (Claude), acting as referee.

Sources, all downloaded from arxiv.org on 2026-12-07 and converted with `pdftotext -layout`. The text extraction was clean enough to read. Displayed formulas come out with their sums and limits on separate lines, but no statement used below was ambiguous after reading. No passage was garbled beyond recovery.

- **P1**: G. Lü, Z. Wang, J. Wu, *On the Hardy–Littlewood–Chowla conjecture*, arXiv:2610.20242.
  - v1: 14 Oct 2026, 52 pp.
  - v2: 19 Nov 2026, 75 pp. This is the current version; its PDF header is dated November 20, 2026.
  - I read both versions. Page numbers below are v2 PDF pages unless stated.
- **P2**: J. D. Lichtman, *Improved bounds for the binary Chowla conjecture*, arXiv:2611.28392.
  - v1 only: 20 Nov 2026, 36 pp.

Tags used:
- **read (model) p. N / §N**: I read the PDF text myself.
- **read† (via summariser)**: the information came through a web-search summariser.
- **not accessible**: I could not get the source.
- **[inference]**: my own analysis. The authors do not say it.

---

## P1 — Lü–Wang–Wu, arXiv:2610.20242

### 1. Main theorems

- **Theorem 1.** As x → ∞, Σ_{p≤x} μ(p+2) = o(π(x)). [read (model) p. 3, §1]
  - Purely qualitative. No rate is given, and no constant depends on anything.
  - The function is μ, not λ, and the density is natural, not logarithmic.
  - The shift is h = 2 only.
- **Theorem 2.** For κ = ±1: #{p ≤ x : μ(p+2) = κ} = (½ ∏_{p>2}(1 − 1/(p(p−1))) + o(1)) π(x). [read (model) p. 3]
  - So among primes with p+2 squarefree, each sign has density ½.
  - It follows at once from Theorem 1 and Prop. 6.1 (the squarefree density of p+h, proved with Siegel–Walfisz). [read (model) pp. 71–72, §6]
- **Remark 1.** The authors say the method is "very likely applicable to general bounded multiplicative function f, with f satisfying the Bombieri–Vinogradov type, such as the Liouville function". They do not pursue this. [read (model) p. 3]
- **Remark 2.** They say one "should be able to obtain" O(π(x)/(log log x)^A) "by removing the auxiliary weight W with more delicate arguments". This is not done. [read (model) p. 3]
- **Remark 3.** They say shifts h ≍ x could be handled under quasi-RH for Dirichlet L-functions, "left to the interested reader". [read (model) p. 3]
- **Consistency check.** The abstract and Theorem 1 agree. The abstract's density-½ statement matches Theorem 2. [read (model) pp. 1, 3]
- **What the proof actually gives.**
  - The real quantitative output is a *weighted* statement: Σ_{x<p≤2x} (log p) μ(p+2) W(p+2) = O(x L^{−A}) for every A, eq. (5.33). [read (model) p. 70, §5.3]
  - Here L = log x, and W(n) = ∏_{i=1}^K ω_i(n) ρ^{ω_i(n)−1}/V_i, eq. (2.13).
  - ω_i(n) counts the prime factors of n in P_i = (exp(L^{a_i}), exp(2L^{a_i})], with 1/10 < a_1 < … < a_K < 1/5 and 0 < ρ < 1 fixed. [read (model) p. 7, §2.3]
  - The o(1) is lost only when W is removed. They average b disjoint weights W_j and apply Cauchy–Schwarz with Prop. 2.3, which gives a loss of x·√(C_{K,ρ}/b). Then x → ∞ and afterwards b → ∞. [read (model) pp. 7–10 and p. 70]
  - So the error in Theorem 1 is not effective in any form.

### 2. Method in 10 lines

All lines read (model) §§2–5 unless marked otherwise.

1. They apply a Vaughan identity to Λ(n), restricted to Z-rough variables with Z = exp(L^{0.24}) and U = V = x^{1/5}, and test it against F(n) = μ(n+2)W(n+2). Prop. 2.1, p. 4.
2. The Type I sums T1 and T2 are bounded by O(x L^{−A}) using Bombieri–Vinogradov for μ (eq. (3.1), quoting Murty–Vatwani [16]) at level q ≤ x^{2/5}. Prop. 3.1, pp. 10–14.
3. The Type II sum is T3 = Σ_{m>x^{1/5}, n>x^{1/5}} μ(m)R_Z(m) c_V(n)R_Z(n) μ(mn+2)W(mn+2), eq. (4.1), p. 15.
   - After Mellin separation, it covers dyadic boxes M, N ≥ x^{1/5} with MN ≍ x.
   - The coefficients are α_m = μ(m)R_Z(m)m^{iv} and β_n = c_V(n)R_Z(n)n^{iv}.
4. The weight W is expanded over a = p_1⋯p_K with p_i ∈ P_i, writing mn+2 = ah and using μ(ah) = (−1)^K μ(h). Then they apply Cauchy–Schwarz over h. pp. 15–16, (4.5)–(4.7).
   - **At this point μ(h)ρ^{ω(h)} is discarded through |·| ≤ 1.**
   - What remains is Q_Y = Σ_{a,b ∈ A, a,b ~ Y} Σ α_m ᾱ_r β_n β̄_s subject to the determinant equation bmn − ars = 2(a−b), eq. (4.12), p. 17. Here log Y ≍ L^{≤0.2}.
5. Q_Y is split into major arcs Q^maj (rationals j/k with k ≤ L^{A_0}, (4.13)–(4.14)) and minor arcs. Prop. 4.2 claims |Q_Y − Q^maj| ≪ XY L^{−A}. p. 18.
6. **The minor arcs are the parity-breaking step.** Pp. 18–61 build a Hilbert space on "states" (P, p). A state is a primitive lattice vector P = (Dbm, s) together with lists of J+1 = ⌊L^{0.01}⌋+1 primes from each P_i that divide P_1. On this space they define transition operators T, G, S, A, given by kernel (4.23) on pp. 19–20.
7. The bilinear form becomes ⟨f, A f⟩. They bound high moments ⟨u_P, (AA*)^R u_P⟩ ≪ L^{−2RE_0} with R = ⌈L^{1/2}/2⌉: Prop. 4.3 on p. 27 and Prop. 4.6 on p. 53. The method is to expand into paths, transform to a standard base point (§4.4), equidistribute over lines in P¹(F_p) (§4.5), and use auxiliary operators G_j, O_j to handle repeated primes (§4.6, p. 47).
8. The authors credit the construction to "OpenAI [17]", *The Poisson–Dirichlet law for prime predecessors*, an OpenAI Math Release preprint from September 2026 that is not on arXiv. In v2 they add that this "builds on the work of Helfgott–Radziwiłł [4] and … Pilatte [19], including their treatment of dependencies caused by repeated primes". [read (model) p. 27, p. 47]
9. **The major arcs** are handled in Section 5, pp. 61–69:
   - Q^maj is small because of cancellation in α_m = μ(m)R_Z(m) twisted by characters modulo q ≤ L^B. This is Prop. 2.2, which quotes Matomäki–Shao–Tao–Teräväinen [12, Lemma 3.9(ii)].
   - They also use a large-values / sparse mean-square bound over the prime-supported Dirichlet polynomials, Lemma 5.2 on p. 61.
   - Remark 5 on p. 62 notes a near-simultaneous related lemma by Matomäki–Pandey–Pliego–Teräväinen–Wang, arXiv:2610.09567.
10. **Assumptions used:**
    - No GRH. No Siegel-zero assumption.
    - Bombieri–Vinogradov is used in the Type I sums and in Prop. 2.3, eq. (2.23).
    - Siegel–Walfisz is used in Prop. 6.1.
    - [inference] Prop. 2.2 rests on character sums modulo q ≤ (log x)^B. That makes all implied constants **ineffective** (Siegel), and the paper never says so.

### 3. Generality (other g, |g| ≤ 1)

- **What the authors say.** Only Remark 1: "general bounded multiplicative function f … satisfying the Bombieri–Vinogradov type, such as the Liouville function". [read (model) p. 3]
  - They give no non-pretentiousness condition and say nothing about uniformity in a parameter.
  - They never mention e^{iφΩ} or i^{Ω}.
- **[inference] Where the target function enters.** In step 4, the only property of the target used in the Type II analysis is a factorisation g(ah) = c(a)·g(h) with |g(h)| ≤ 1. After Cauchy–Schwarz over h, g(h) disappears completely.
  - For completely multiplicative g, such as g = w^{Ω} with |w| = 1, the factor g(a) attaches to a.
  - The major-arc Lemma 5.2 is stated uniformly in complex prime weights |v_p| ≤ 1 [read (model) p. 61–62].
  - So the **Type II bound should transfer uniformly in w on the unit circle**, provided the minor-arc operator bounds tolerate unimodular weights on a, b. The paper does not check this.
- **[inference] Type I is where g matters.** T1 and T2 need a Bombieri–Vinogradov theorem for g at level x^{2/5}.
  - For g = μ or λ the Type I sums are small.
  - For g = w^{Ω} with w ≠ −1 they are **not small**: they carry the main term, with local factors from W. The paper contains nothing about computing such main terms.
- **[inference] Where the parity input sits.** The Type II input is cancellation of μ(m) (the Vaughan variable) on major arcs, plus expansion on minor arcs. In neither place is the sign of the target μ(p+2) used.
  - Lichtman (P2, §6 p. 15) says this explicitly for his version: "On the minor arcs, we do not exploit any Möbius cancellation".
  - The target's own oscillation is used only in Type I, through Bombieri–Vinogradov.

### 4. Asymptotic with main term?

- None. The paper proves only o(π(x)) for μ(p+2). The asymptotic in Theorem 2 is purely sieve/Siegel–Walfisz input for μ²(p+2), combined with Theorem 1. [read (model) pp. 71–72]
- Nothing is said about g with a nonzero mean along shifted primes.

### 5. Twin primes and parity

- The paper calls (1.3) "a well-known model case for the parity problem in sieve theory". [read (model) pp. 1, 3]
- It says h = 2 was chosen because it is "closely related to the twin prime conjecture" (Remark 3). [read (model) p. 3]
- **There is no discussion** of why the result does not give twin primes, or of what improvement would be needed.
- Remark 4 on p. 4 cites an OpenAI release, [18] *Prime Predecessors with an Even Number of Prime Factors* (Sept 2026), as giving infinitely many p with μ(p−1) = 1. [read (model) p. 4]

### 6. AI statements, history, weak points

**AI statement.** [read (model) pp. 74–75] "The authors would like to thank ChatGPT for its assistance in understanding the methods in [17], and in establishing the Appendix A. The authors also thank ChatGPT for helping to check the manuscript."
- Appendix A (pp. 72–74) is the counting lemma for primitive vectors that §4.5 uses. So a load-bearing lemma was, by the authors' own account, worked out with an LLM.

**Version history.** [read (model) both PDFs]
- v1 (52 pp.) does not cite Helfgott–Radziwiłł or Pilatte. It attributes the graph/moment method to OpenAI [11 in v1].
- v2 (75 pp.) adds Helfgott's acknowledgement "for pointing out the methodological contributions of Helfgott–Radziwiłł [4] and Pilatte [19] … which is prior to OpenAI [17]". It also adds Remarks 1–2 and 5.
- §4 grows from about 25 to about 46 pages. Appendix A is retitled from "Proof of the root-counting estimate" to "A counting estimate for primitive vectors".
- The v1 proof of Theorem 1 (v1 p. 45–46) has the same weight-averaging structure as v2.

**Key dependency on an unrefereed, non-arXiv source.** The minor-arc machinery is adapted from OpenAI [17]: a 74-page "OpenAI Math Release preprint, 2026, September", which is not on arXiv. [read (model) p. 75, ref. 17] I did not access [17] (**not accessible**: not attempted, not on arXiv).

**Concrete weak points:**
1. **p. 16, §4.1.** The terms with (a, h) > 1 are dispatched in one sentence: "By trivial estimate, we may see that The contribution … is O_{K,ρ}(XL exp(−L^{1/20}))". There is no computation, and the capitalisation error suggests unedited text. The claim is plausible, since it needs p_i² | mn+2 with p_i > exp(L^{1/10}).
2. **p. 7, §2.3.** "By calculation, one may find that m_W = 2^{K(ρ−1)} + o(1)" is not shown. Only m_W ≍ 1 is needed, so this is harmless.
3. **p. 22.** "it is easy to see G₁* = G₁" is asserted for a self-adjointness that the later Hölder/moment argument relies on.
4. **Prop. 4.5(ii), p. 46.** "almost identical, and hence we omit the details".
   - The same section has several "by calculation, one may find" steps at pp. 21, 32, 38, 44, 45, inside the error analysis of the moment expansion.
   - This is the core of the parity-breaking argument, and those error terms are not displayed.
5. **Parameter dependencies (pp. 53, 70).** K > 200(A+3) must grow with the required log-power saving A, while the weight-removal constant C_{K,ρ} depends on K. The proof handles this correctly by fixing A first and taking b → ∞ last, but this is exactly why no rate comes out.
   - Remark 2's (log log x)^{−A} claim is unsupported.
   - P2 claims a rate of (log x)^{−1/2+ε} by a different decomposition.
6. **Moment length R = ⌈L^{1/2}/2⌉ (p. 27).** The moment bound needs a saving of L^{−2RE_0}, that is exp(−c L^{1/2} log L). This must beat the trivial losses from S^{1/(2R)} with log S ≪ L^{0.2+0.01}. The ranges fit (0.21 < 1/2), but only just, and there is no slack discussion.
7. **Ineffectivity (Siegel) is never mentioned.** [inference]
8. **Credit and provenance.** The core minor-arc construction is described as following OpenAI [17] "by introducing auxiliary operators G_j, O_j" (p. 47). The paper does not say which parts are new and which are transcribed from [17].

### 7. Follow-up and critique found online

- P2 (Lichtman) is a direct follow-up. It quantifies P1, calls P1's averaged weights the bottleneck, and describes P1 (with OpenAI's papers) as "quite difficult to read". [read (model) P2 p. 3]
- P1 v2 itself records Helfgott's correction about priority (Helfgott–Radziwiłł, Pilatte). [read (model) p. 74]
- Tao's blog: a site search for "Chowla" turned up no 2026 post; the most recent dated hit was 2025-12-01. [read (model), raw HTML of terrytao.wordpress.com/?s=chowla]
- MathOverflow: the StackExchange API search for "Chowla" since Oct 2026 returned no relevant question. [read (model), API JSON]
- Web search found no third-party commentary. [read† (via summariser)]
- Semantic Scholar citations: for P2, 0 citations; for P1, the request was rate-limited (**not accessible**).

---

## P2 — Lichtman, arXiv:2611.28392

### 1. Main theorems

[read (model) p. 2, §1]

- **Theorem 1.1.** For 0 < ε < 1 and all X > 1: Σ_{n≤X} μ(n)μ(n+1) ≪_ε X/(log X)^{1−ε}.
  - Natural density. The constant depends on ε and, [inference], is ineffective.
  - The text says the proof "appl[ies] equally with the Liouville function λ … and with an arbitrary fixed shift n + h with h ≠ 0". This is not proved separately.
- **Theorem 1.2.** For 0 < ε < 1 and all X > 1: Σ_{p≤X} μ(p+2) ≪_ε π(X)/(log X)^{1/2−ε}.
- **Theorem 1.3.** For fixed u ≥ 1: #{p ≤ x : P⁺(p−1) ≤ x^{1/u}} = ρ(u)π(x) + O_{u,ε}(π(x)/(log x)^{1/2−ε}).
  - The paper also claims "the same quantitative rate" for the OpenAI [19] joint Poisson–Dirichlet law.
- **Consistency check.** The abstract and theorems agree: 1−ε for Chowla, 1/2−ε for shifted primes. Theorem 1.3 is not in the abstract.
- **The improvement is stated relative to OpenAI [18].** OpenAI [18] is credited with resolving binary Chowla with savings (log X)^{−c}, c ≈ 10^{−5}. [read (model) p. 1–2] I did not access [18] (**not accessible**: not on arXiv).

### 2. Method in 10 lines

All lines read (model) §§2–11.

1. **Typical/exceptional split.** Cover [exp(L^α), exp(L^β)] by B ≈ (β−α) log L / log 2 consecutive intervals (y, y²]. Call n typical if at least 3k of these intervals contain a prime factor of n. §2 p. 3; §4 p. 10.
   - The exceptional density is 2^{−B}B^{O(k)} = L^{−(β−α)+o(1)}.
   - For consecutive pairs it is L^{−2(β−α)+o(1)}, by the fundamental lemma of the sieve (Lemma 4.1, p. 11).
2. Write T = Σ_J φ_J over patterns, choosing k "active" intervals that are well separated (λ ratio ≥ 8 > 19/3). (4.3)–(4.4), p. 10–11.
3. **Vaughan is applied to μ at n, not at n+1.** The target is G(n) = μ(n+1)φ(n+1), and the smooth part of n is absorbed through U(s_n). Prop. 5.2, p. 12.
   - Type I sums are bounded by O(xL^{−A}) using a weighted Bombieri–Vinogradov for μ (Lemma 5.4, quoting Murty–Vatwani). Prop. 5.5, pp. 14–15.
4. **Type II sum.** Σ μ(m)R_z(m) B(n) μ(mn+1)φ(mn+1), with z = exp(L^ζ) and ζ > β. Here **only m needs to be rough**; B(n) is arbitrary and divisor-bounded. (2.7), Prop. 7.1, p. 19.
   - The paper calls this the "extra uniformity" missed in P1 (p. 3).
5. **Ramaré identity (Lemma 6.1, p. 16).** μ(v)φ(v) = (−1)^k Σ_{a|v, a∈A} μ(v/a)φ⁻(v/a)/∏(ω_i(v/a)+1). This *replaces P1's weight W*: it is an exact identity for typical v, not an averaged weight.
   - Cauchy–Schwarz over q = v/a then discards c(q) by |c| ≤ 1, eq. (6.10) p. 17. What remains is the determinant equation bmn − ars = a − b.
6. **Major arcs (§8, pp. 22–23).** Cancellation comes from μ(m)R_z(m)χ(m)m^{it}. Prop. 8.1 is P1's Prop. 2.2 with ζ in place of 0.24, giving "Vinogradov–Korobov zero-free region" savings for q ≤ L^B. The large-values count over |P_ξ| > L^{−A_s} is adapted from P1 Lemma 5.2.
7. **Minor arcs (§§9–11, pp. 23–34).** Write Q^min ≈ ⟨f, A f⟩ with A = GTG. Apply Hölder to the 2R-th moment with R = L^ϱ, ϱ = 1/2, and bound the path trace T_R ≪ XS L^{−2RE} (Prop. 9.6).
8. **The path trace has two kinds of saving.**
   - Unlinked steps: Fourier cancellation, reduced to bilinear sums of e(αmp) and bounded by the Matomäki–Radziwiłł–Tao minor-arc argument (Vinogradov's lemma).
   - Linked steps: a counting bound. Well-separated intervals force a unique b among the (J+1)^k choices, giving a (J+1)^{−k} saving with J = L^ȷ.
   - "Neither minor arc step uses Möbius cancellation." (p. 9, p. 15)
9. **The base-point mechanism**, attributed to OpenAI: a unimodular change of variables turns "p | x_j" into "w_j lies on a line ℓ_p mod p". Equidistribution of these lines over base points (Cor. 10.1) gives a factor 1/(p+1) per prime. Section 10 (p. 7, pp. 28–33).
10. **Assumptions:** no GRH and no Siegel hypothesis. Bombieri–Vinogradov is used for Type I, and Vinogradov–Korobov / MSTT for the major arcs. **The ½ barrier comes from the parameter constraint** (3.1), β + ȷ < ϱ < 1 − β − ȷ (p. 9), which forces β < ½.
    - The lower bound on ϱ is needed to recover the bilinear form from the moment.
    - The upper bound "controls the congruence modulus and the total equidistribution error".
    - So the exceptional density L^{−(β−α)} cannot go below L^{−1/2}. For a pair of consecutive integers it is squared, giving L^{−1+ε} in Theorem 1.1. For shifted primes only one factor is available, giving L^{−1/2+ε} [inference from p. 2, where the author says the shifted-prime saving is "effectively doubled" in Theorem 1.1].

### 3. Generality

- **What the author says.** μ ↔ λ and any fixed shift h ≠ 0. [read (model) p. 2] Nothing is said about other multiplicative functions, any non-pretentiousness condition, or uniformity in a parameter.
- **Statements that make generalisation plausible.** [read (model) p. 4, p. 19]
  - The typical-integer estimate (Cor. 7.4) holds "uniformly for any 1-bounded weight U" on the smooth part at n.
  - Prop. 7.1 is uniform in the passive factor φ⁻ and the coefficients.
- **[inference] For g = w^{Ω} at p+2.**
  - The Ramaré step works for completely multiplicative g, with g(a) attaching to a.
  - Minor arcs use no sign cancellation, and the major-arc P_ξ allows |v_p| ≤ 1 complex weights. So the Type II bound should be uniform in |w| ≤ 1.
  - Type I would need Bombieri–Vinogradov *with main terms* for w^{Ω} at the target position, combined with the pattern φ_J, and summed over B^{3k} = L^{o(1)} patterns. None of this is in the paper.
  - The exceptional part is bounded only trivially.

### 4. Asymptotic with main term?

- Only upper bounds in Theorems 1.1–1.2.
- Theorem 1.3 is an asymptotic with main term ρ(u)π(x), but for a smooth-shifted-prime count. The text does not prove it.
- Nothing is said about Σ_p g(p+2) for g with a nonzero mean.

### 5. Twin primes and parity

- **Not discussed.** The words "twin" and "parity" appear only in the title of Helfgott–Radziwiłł's paper in the bibliography. [read (model), full-text grep]

### 6. AI statements, history, weak points

**AI statement.** [read (model) p. 3]
- "The author used ChatGPT-6 Astra for assistance writing up the article, checking, and transcribing routine adaptations of arguments. The author takes full responsibility for the correctness of the proof."
- "The author found it much more helpful to ask questions and discuss extensively with ChatGPT-6, rather than read the primary materials themselves."
- The key observation (only one Type II variable needs to be rough) was reached "from increasingly pointed questioning of ChatGPT-6".
- The author claims two contributions: (i) the prime-interval typical/exceptional decomposition, and (ii) the transfer from shifted primes to Chowla.

**Version history.** v1 only, 20 Nov 2026. [read (model) abstract page]

**Concrete weak points:**
1. **Theorems 1.2 and 1.3 have no proof in the paper.** [read (model), full text]
   - §7 is titled "Completion of the proof of Theorem 1.1", and every later section serves Theorem 1.1 only (Fig. 1, p. 5; p. 28 "hence the final Theorem 1.1").
   - "Theorem 1.2" never appears after p. 3, and "Λ", "log p" and "π(" never appear in the body.
   - The abstract's shifted-prime claim and the "smooth shifted primes" Theorem 1.3 rest on the single sentence "the same proof method also establishes a companion result" (p. 2).
   - [inference] The missing step is non-trivial. For Λ, the decomposition must produce a Type II sum whose *rough* variable carries μ (P1's Prop. 2.1 does this), and the Type I for μ(qh+2) is the shifted-prime analogue. It is plausible but unwritten.
2. **Logical order.** P2 says the shifted-prime savings "may be transferred and effectively doubled" into Chowla (pp. 2–3). Yet only the Chowla theorem is proved, with the shifted-prime case as the unproved "companion".
3. **Major arcs are proved largely by citation to P1 with changed ranges.**
   - Prop. 8.1's proof is one line: "This is [11, Prop. 2.2] … with ζ instead of 0.24 … Both changes follow from their proof." (p. 22)
   - In (8.6), the large-values count now has α down to ε/8, so log|I| ≪ L^{1−α} log L. This replaces P1's L^{0.91}. P1 Lemma 5.2 is then invoked for "Σ sup |N_Ω|² ≪ L^{2C+1}" without rechecking that its hypotheses hold in the wider range. (p. 23)
4. **The minor arcs are "a technical adaption of Lü–Wang–Wu … which we outline for completeness" (p. 6).**
   - They inherit P1's unverified parts and OpenAI [19].
   - The author admits not having read the primary sources closely (p. 3).
5. **Lemma 4.1 (p. 11).** The fundamental lemma is applied with sifting dimension 2 and σ = L^{1−β}/6. That is fine. But the step "V_S = 2^{−2(B−|S|)}(1+o(1))" uses V_i = log 2 + O(L^{−A}) per interval, compounded over B ≈ log L intervals. Acceptable, but the uniformity is not written out.
6. **Dependence on OpenAI preprints.** [18] and [19] are OpenAI Math Release preprints, Sept 2026, not on arXiv (ref. [19] on p. 36). [18] is cited for the qualitative binary Chowla theorem itself.
7. **Ineffectivity is not mentioned.** [inference]

### 7. Follow-up and critique online

- None found. Semantic Scholar lists 0 citations of P2. [read (model), API]
- No Tao blog or MathOverflow discussion. [read (model)]
- The web summariser found nothing beyond the arXiv PDFs. [read† (via summariser)]

---

## What these papers would give, if correct, towards Σ_{p≤x} w^{Ω(p+2)} for |w| = 1

Everything in this section is [inference] from the readings above. Neither paper states anything about w^{Ω}.

**What is proved, and at which w:**
- **Only w = −1, and only for μ, not λ:** Σ_p μ(p+2) = o(π(x)) (P1), or ≪ π(x)(log x)^{−1/2+ε} (P2, stated but not proved).
- μ(p+2) = λ(p+2)μ²(p+2) is not literally (−1)^{Ω(p+2)}. P2 asserts the λ version transfers (p. 2). P1 says "very likely" (Remark 1).
- These are **absolute** errors, relative to π(x).

**Other w on the unit circle (w ≠ ±1), if the methods were extended:**
- **Type II** (bilinear) bounds look target-insensitive, by the discard-after-Cauchy–Schwarz structure (P1 p. 16, P2 p. 17). They should hold uniformly in w with error O(x L^{−A}).
- **Type I** sums would carry the main term, through Bombieri–Vinogradov plus Selberg–Delange in progressions for w^{Ω} with pattern or weight factors. Nothing in either paper supplies this.
- **P1's route** gives at best an asymptotic for the *W-weighted* sum, Σ_p w^{Ω(p+2)}W(p+2) = MainTerm_W(w) + O(x L^{−A}). Removing W costs x·√(C/b) = o(x) **absolutely**.
  - The expected main term is ≍ π(x)(log x)^{Re w−1}, which is itself o(π(x)) for w ≠ 1.
  - So P1-type arguments give **no asymptotic** for any w ≠ 1.
- **P2's route**: the typical part T(p+2) could in principle get MainTerm + O(x L^{−A}). The exceptional part E(p+2), a set of relative density L^{−(β−α)}, can only be bounded: O(π(x)(log x)^{−1/2+ε}) absolute.
  - That beats the main term π(x)(log x)^{Re w−1} only when Re w > ½ + ε.
  - So, conditional on a not-yet-written Type I main-term computation, one would get **an asymptotic only on the arc Re w > ½** of the unit circle.
  - The error is absolute, O(π(x)/(log x)^{1/2−ε}), uniform in w there.
  - On the rest of the circle (Re w ≤ ½, including w = ±i and w = −1) it gives only upper bounds.

**The single most important missing piece for the twin coefficient.**

The twin-prime count Σ_p 1[p+2 prime] is the coefficient of w¹ in Σ_p w^{Ω(p+2)}.
- Extracting it by Cauchy's formula on a circle |w| = r needs error o(x/(log x)²) = o(π(x)/log x) uniformly on that circle, with main terms.
- Both papers handle the parity-blind remainder by restricting to "typical" p+2: integers with (many) prime factors in [exp(L^α), exp(L^β)]. This is done via the weight W (P1) or the pattern T (P2).
- **Twin primes are, by definition, entirely inside the exceptional set.** p+2 prime has no prime factor in those intervals.
- So the coefficient of w¹ comes wholly from the part both methods can only bound trivially.
- The exceptional set's density is L^{−(β−α)}, and P2's constraint (3.1) forces β < ½. Even with β → 1 the density is ≥ L^{−1+o(1)}, never o(L^{−1}).
- The exceptional set's contribution is not small. It *is* the twin-prime signal, and no choice of intervals makes it negligible at scale π(x)/log x.

**What is missing:** a Type II / bilinear estimate whose target factorisation works for p+2 with *no* small or medium prime factors. That means a parity-breaking input for p+2 that is itself almost prime, not one routed through extracting primes a | p+2 from prescribed intervals. Neither paper offers or suggests this. A secondary gap, still necessary, is uniformity of the Type I main-term computation for w^{Ω} in progressions, on a circle around w = 0. Both papers' Type I steps use only cancellation (main term zero) for μ.
