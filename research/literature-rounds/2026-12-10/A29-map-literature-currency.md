# A29: literature-currency check for the map paper (`research/paper-map`)

Date: 2026-12-10. Agent: Claude (subagent, no session context beyond `paper-map/main.tex` and
`paper-map/data/refs_pdf.tex`, which were the only repository files read). Directed by: the parent session
for Reichardt.

**Status of this file.** This is a literature scouting report written by an AI agent. Every "abstract read" below
means that the arXiv/Crossref abstract was fetched and read in this session. "Full text skimmed" means that the PDF
was downloaded and the introduction, theorem statements and AI statement were read. **No proof was checked.** None
of the items below is "read" in the sense of `research/LITERATURE.md` until a human or a separate reading records it
there (rule 11). Bibliographic data come from Crossref (`api.crossref.org/works/<doi>`), the arXiv API
(`export.arxiv.org/api/query`), or the place named next to the item.

---

## 0. The headline: two results the map treats as open are now claimed, and one route is (claimed) dead

Between 17 Sept and 4 Dec 2026, OpenAI released a collection of about 736 machine-generated manuscripts
(`github.com/openai/math`, README and `CONTENTS.md` read; `history.md` read). Three families bear directly on the
map. Follow-up human papers have appeared on arXiv. The map, as written, does not mention any of them, and three of
its sentences are now out of date:

| Map sentence (main.tex) | What changed (claim status) |
|---|---|
| l.201–203: the barrier "is a theorem *under Chowla* … binary Chowla in progressions, sieve level at least √x. Nobody expects Chowla to fail." | The **ordinary (non-logarithmic) two-point Chowla conjecture** is claimed proved for every *fixed* pair of affine forms (OpenAI, family 007; improved by Lichtman, 2611.28392). The manuscript says explicitly that "no uniformity for coefficients growing with X is asserted" (p. 3), so the *in-progressions-to-level-√x* hypothesis used by the map's barrier theorem is **not** covered. The map should say which half is now claimed and which half is still open. |
| §2.1 (budget), "entropy methods save a small power of log x, but only for logarithmically averaged sums" | Out of date if the claims stand: ordinary sums with saving (log x)^{-c} (OpenAI) and (log x)^{-1+ε} (Lichtman). |
| Fig. 6 caption and glossary l.957: "Only Siegel zeros [HB83] (an infinite sequence; excluded by GRH) … reach the cell" | **Landau–Siegel zeros are claimed excluded unconditionally**: (1−β) log q ≥ c (OpenAI, family 003), independently re-derived by Banks (explicit δ₀ = 3·10⁻³), Kerr, Guo (c = 1/100), and Granville (any c < 1). If this stands, Heath-Brown's 1983 route is vacuous, not merely "excluded by GRH". |
| §6 (crack): "In the refereed literature both signs are open [Pin10, GGPY08]" | Still literally true (refereed), but: OpenAI claims μ(p−1) = 1 infinitely often (shift −1; "Prime Predecessors with an Even Number of Prime Factors", 17 Sept 2026), and LWW26 builds on OpenAI's Poisson–Dirichlet-law manuscript. The text should cite these as the source of the 2026 wave. |

None of the OpenAI manuscripts claims twin primes, binary Goldbach, or n²+1 (grep of `CONTENTS.md` for "twin
prime": 0 hits; "Goldbach": only Ostmann's inverse Goldbach problem). So the empty cell of Fig. 6 is still empty.
What has changed is the status of the hypotheses that surround it.

Crank-check note (AGENTS.md): these are claims, mostly unrefereed and machine-produced. OpenAI's own README says
"Some of the unformalized results could have issues", and `history.md` records withdrawals (7 Oct 2026, Weil
classes). The map should label them *claimed, unrefereed, AI-generated; Lean formalisation reported by OpenAI*
(where that applies). They must not be labelled "known" (rule 11).

---

## A. Relevant results the map does not cite

### A1. OpenAI, *Ordinary two-point correlations of multiplicative functions* (24 Sept 2026)
- Ref: OpenAI, OpenAI Math Release preprint, 24 Sept 2026, 87 pp.
  `https://raw.githubusercontent.com/openai/math/main/preprints/Ordinary-two-point-correlations-of-multiplicative-functions-September-24-2026/final.pdf`
  (family 007).
- Result: there is an absolute c > 0 such that Σ_{n≤X} λ(a₁n+b₁)λ(a₂n+b₂) ≪ X/(log X)^c for every fixed
  pair of non-proportional affine forms, which includes λ(n)λ(n+2). It also proves the binary corrected Elliott
  conjecture (qualitative) in fixed residue classes. Constants are not effective, and there is no uniformity in
  coefficients growing with X.
- Verified: full text skimmed (abstract, table of contents, Theorem 1.1, the uniformity remark on p. 3). Lean: OpenAI
  `lean/docs/007.md` lists Comparator statements. I read `ComparatorChallenges/OrdinaryTwoPointCorrelations.lean`:
  the statement `liouville_log_saving` matches Theorem 1.1. That file is the challenge statement with `sorry`; I did
  **not** build or inspect the solution.
- Status: unrefereed, AI-generated (the whole collection is "produced by an unnamed internal OpenAI model"). Lichtman
  (2611.28392) treats it as a resolution ("recently resolved in the case k = 2 by OpenAI"). Wang–Yi (2610.16394)
  build on it.
- Why it matters: the map's barrier theorem is stated "under Chowla". Binary Chowla at a fixed shift is now claimed.
  The map must (i) say this and (ii) explain that its hypothesis (Chowla uniformly in progressions to level ≥ √x)
  is stronger and still open. It also updates the "edge vs bulk" paragraph (l.507): the new method still works by
  removing exceptional integers (Lichtman: "once sieving out exceptional integers").

### A2. J. D. Lichtman, *Improved bounds for the binary Chowla conjecture*, arXiv:2611.28392 (v1, 20 Nov 2026)
- Already cited as [Lic26], but its abstract now states more than the map reports. **Theorem 1.1**:
  Σ_{n≤x} μ(n)μ(n+1) ≪_ε x/(log x)^{1−ε} (also for λ and any fixed shift). **Theorem 1.2**:
  Σ_{p≤x} μ(p+2) ≪_ε π(x)/(log x)^{1/2−ε}.
- Verified: full text skimmed (abstract, §1, AI statement, reference list, section headings). The section headings
  show "7. Completion of the proof of Theorem 1.1" and no section titled for Theorem 1.2. This is consistent with the
  map's "(without proof in the current version)", but I did not read enough to confirm that the proof is absent.
- AI statement: yes. "The author used ChatGPT-6 Astra for assistance writing up the article, checking, and
  transcribing routine adaptations of arguments"; the author "found it much more helpful to ask questions … with
  ChatGPT-6, rather than read the primary materials".
- Status: unrefereed, single version. Lichtman is an established researcher (published Erdős primitive set
  conjecture, Forum Math. Pi 2023).
- Why it matters: the map's [Lic26] bibitem should carry the title-level fact that the paper's main theorem is
  *ordinary binary Chowla with saving (log x)^{1−ε}*. The map currently cites it only for μ(p+2).

### A3. OpenAI, *Uniform exclusion of Landau–Siegel zeros* (1 Oct 2026), and *The Quasi-Riemann Hypothesis* (30 Sept / 5 Oct 2026)
- Ref: OpenAI Math Release, family 003, `preprints/Uniform-exclusion-of-Landau-Siegel-zeros-October-1-2026/paper.pdf`.
- Result: there is an absolute c > 0 such that every real zero β of L(s,χ), χ primitive real of conductor q ≥ 3,
  satisfies (1−β) log q ≥ c. The quasi-RH manuscripts claim a zero-free half-plane Re s > 7/8 for all Dirichlet
  L-functions.
- Verified: abstracts in `CONTENTS.md` read. `lean/docs/003.md` read: OpenAI reports a Lean formalisation of the
  7/8 bound and the uniform real-zero gap. I read the statement `ComparatorChallenges/SiegelZeros.lean`; it matches.
  The solution was not checked.
- Independent human accounts (abstracts read):
  - W. D. Banks, *On the OpenAI proof that Landau–Siegel zeros do not exist*, arXiv:2610.15483: a detailed account
    with explicit constants, q₀ = 10¹⁰, δ₀ = 3.0·10⁻³, and all q ≥ 3 using Lu–Zaman–Zhao's computation.
  - B. Kerr, *A simpler proof that there are no Landau–Siegel zeros*, arXiv:2610.21099.
  - V. Z. Guo, *An explicit elementary proof of no Landau–Siegel zeros*, arXiv:2610.30476 (c = 1/100).
  - A. Granville, *Consequences of "No Siegel zeros"*, arXiv:2611.40179: any c < 1; L(1,χ_d) ≥ c/log|d| for
    c < 1/5; an elementary explicit Linnik theorem with p ≤ Q^138. AI statement in the abstract: "Claude helped with
    some of the more technical aspects."
  - Quanta (`quantamagazine.org/update/168664/`, read via fetch) quotes Granville ("It's all moot now") and reports
    re-proofs by Green and others. Green said his version came from conversations with OpenAI's "Astra" model.
- Status: unrefereed, but within two months at least four independent re-derivations by established analytic number
  theorists. Of everything in this report, this is the best-established 2026 claim.
- Why it matters: Fig. 6 says only Siegel zeros or the function field "reach the cell". If there are no Siegel zeros,
  Heath-Brown [HB83] is a conditional theorem whose hypothesis is (claimed) false. The map should say so. It
  strengthens the map's thesis that nothing over ℤ reaches the cell.

### A4. OpenAI, *Prime Predecessors with an Even Number of Prime Factors* (17 Sept 2026) and *The Poisson–Dirichlet law for prime predecessors* (24 Sept 2026)
- Ref: OpenAI Math Release, family 011.
- Result: infinitely many primes p with μ(p−1) = 1. The prime factors of p−1 follow the PD(1) law (the
  Ford–Konyagin–Luca conjecture).
- Verified: abstracts in `CONTENTS.md` read. Family 011 has **no** Lean link in `CONTENTS.md`.
- Status: unrefereed, AI-generated, not formalised. LWW26 (Remark 4) and Lichtman cite it as the source of the
  method.
- Why it matters: this is the K0′ rung of the map's ladder (Fig. 7) at shift −1 instead of +2. It is the first
  2026 parity-at-a-fixed-shift claim, and the LWW26/Lic26 papers the map cites descend from it.

### A5. J. D. Lichtman, *Averages of the Möbius function on shifted primes*, Q. J. Math. 73 (2022), 729–757, doi:10.1093/qmath/haab054; and J. D. Lichtman, J. Teräväinen, *On the Hardy–Littlewood–Chowla conjecture on average*, Forum Math. Sigma 10 (2022) e57, doi:10.1017/fms.2022.54, arXiv:2111.08912
- Result (L–T, abstract read): Σ_{n≤X} μ(n+h₁)…Λ(n+a_ℓ) = o(X) for all but o(H) values of h₁ ≤ H once
  H ≥ (log X)^{ℓ+ε}. In particular this covers Σ Λ(n)μ(n+h) for almost all shifts h.
- Verified: Crossref for both. Abstract read for L–T. Lichtman QJM: title and bibliographic data only.
- Why it matters: this is the refereed "average over the shift" result for exactly the map's distributional core
  (Murty–Vatwani's Λ(n)μ(n+2)). It belongs next to MRT19 in §3 and in the ladder discussion.

### A6. M. R. Murty, A. Vatwani, *A remark on a conjecture of Chowla*, J. Ramanujan Math. Soc. 33 (2018), no. 2, 111–123
- Verified: **title only**. Bibliographic data are taken from Lichtman 2611.28392's reference list [17], not found in
  Crossref, and not opened.
- Why it matters: a Murty–Vatwani follow-up on Chowla and parity, which the map, citing MV17 three times, should at
  least check.

### A7. K. Matomäki, M. Radziwiłł, *Multiplicative functions in short intervals*, Ann. of Math. 183 (2016), 1015–1056, doi:10.4007/annals.2016.183.3.6; and K. Matomäki, M. Radziwiłł, T. Tao, *An averaged form of Chowla's conjecture*, Algebra Number Theory 9 (2015), 2167–2196, doi:10.2140/ant.2015.9.2167
- Verified: Crossref (DOIs resolve to these titles). Content not reread here.
- Why it matters: these are the foundations of every "bulk" method the map describes (Tao16, HR, Pilatte, OpenAI and
  Lichtman all use MR16). They are missing from a map that names the entropy and expansion methods.

### A8. T. Tao, J. Teräväinen, *Odd order cases of the logarithmically averaged Chowla conjecture*, J. Théor. Nombres Bordeaux 30 (2018), 997–1015, doi:10.5802/jtnb.1062; *The structure of logarithmically averaged correlations of multiplicative functions…*, Duke Math. J. 168 (2019), 1977–2027, doi:10.1215/00127094-2019-0002
- Verified: Crossref. Title-level only.
- Why it matters: log-Chowla for all odd k, which is the parity-sensitive state of the art for k ≥ 3. The map cites
  only the k = 2 case.

### A9. T. Tao, J. Teräväinen, *The Hardy–Littlewood–Chowla conjecture in the presence of a Siegel zero*, J. London Math. Soc. 106 (2022), 3317–3378, doi:10.1112/jlms.12663; K. Matomäki, J. Merikoski, *Siegel zeros, twin primes, Goldbach's conjecture, and primes in short intervals*, IMRN 2023, 20337–20384, doi:10.1093/imrn/rnad069, arXiv:2112.11412
- Result (M–M, abstract read): under Siegel zeros, an asymptotic for Σ Λ(n)Λ(±n+h) uniformly for h = O(X). This
  improves Heath-Brown 1983 and Tao–Teräväinen.
- Verified: Crossref for both. Abstract read for M–M.
- Why it matters: these are the modern versions of [HB83], the only "route into the cell" the map names. If item A3
  stands, they are vacuous too, and the map can say so in one sentence.

### A10. J. Merikoski, *The polynomials X²+(Y²+1)² and X²+(Y³+Z³)² also capture their primes*, Proc. London Math. Soc. (3) 127 (2023), 1057–1133, doi:10.1112/plms.12557, arXiv:2112.03617
- Result (abstract read): infinitely many primes of both forms, by Harman's sieve with Type II information "too
  narrow for an asymptotic formula".
- Why it matters: a clean example of the map's §2.2 point (a lower bound needs less than an asymptotic, via Harman's
  sieve). It also belongs in the "two free variables, one prime condition" cell.

### A11. J. Maynard, *Primes represented by incomplete norm forms*, Forum Math. Pi 8 (2020) e3, doi:10.1017/fmp.2019.8
- Verified: Crossref, title only. Content known to the map's genre, but not reread here.
- Why it matters: a major parity-breaking polynomial-values result, missing from Fig. 6's sources. Check that it is
  among the 43 in the catalogue.

### A12. A. Pascadi, *Large sieve inequalities for exceptional Maass forms and the greatest prime factor of n²+1*, Forum Math. Pi 14 (2026) e8, doi:10.1017/fmp.2026.10025, arXiv:2404.04239; L. Grimmelt, J. Merikoski, *On the greatest prime factor and uniform equidistribution of quadratic polynomials*, arXiv:2505.00493 (preprint)
- Result (abstracts read): P⁺(n²+1) > n^{1.3} infinitely often (Pascadi), which improves Merikoski's n^{1.279}
  [Mer23]. P⁺(n²+h) ≥ n^{1.312} infinitely often (Grimmelt–Merikoski, unconditional; previously known under
  Selberg's eigenvalue conjecture).
- Why it matters: the map cites Mer23. That record is improved, see B5.

### A13. J. Merikoski, *Exceptional characters and prime numbers in sparse sets*, Algebra Number Theory 18 (2024), 1305–1332, doi:10.2140/ant.2024.18.1305, arXiv:2108.01355
- Verified: Crossref and arXiv record; title only.
- Why it matters: the exceptional-character route to sparse sets. With A3 it becomes another conditional route whose
  hypothesis is (claimed) false. Optional.

### A14. J. D. Lichtman, *A modification of the linear sieve, and the count of twin primes*, Algebra Number Theory 19 (2025), 1–38, doi:10.2140/ant.2025.19.1, arXiv:2109.02851
- Verified: Crossref. Title only (the upper-bound constant for twin primes).
- Why it matters: this is the current refereed sieve upper bound for twins. The map says sieves give "the right
  order of magnitude for twin primes as an upper bound", and this is the reference for the best constant.

### A15. Goldbach side (the cell also contains binary Goldbach)
- L. Grimmelt, J. Teräväinen, *The exceptional set in Goldbach's problem with two Chen primes*, arXiv:2508.16400
  (preprint; abstract read). Every n ≡ 4 (mod 6) is a sum of two Chen primes, outside a power-saving exceptional set.
  This is "optimal, barring substantial progress on the twin prime or binary Goldbach conjectures". It is the
  nearest neighbour of the cell on the Goldbach side, the analogue of Chen for twins.
- J. D. Lichtman, *Primes in arithmetic progressions to large moduli, and Goldbach beyond the square-root barrier*,
  arXiv:2309.08522 (title only; publication status not checked).

### A16. H. A. Helfgott, *Expansion, divisibility and parity: an explanation*, in: Combinatorial and Additive Number Theory V, Springer Proc. Math. Stat. 395, 199–237, doi:10.1007/978-3-031-10796-2_10, arXiv:2201.00799
- Verified: Crossref, title only. The year is 2022 in Crossref; Lichtman's bibliography gives 2023.
- Why it matters: a published exposition of HR. [HR] is still an unpublished preprint (see B), so the map could cite
  both.

### A17. Further OpenAI claims touching the catalogue (lower priority)
- Family 029, *Primitive roots for every admissible integer base* (4 Oct 2026; abstract read; no Lean link): the
  infinitude part of Artin's conjecture for every a ≠ −1, non-square. Heath-Brown's Artin theorem is a classical
  sieve/parity-adjacent result. If the 43-result catalogue includes Artin, note this claim.
- Family 012 (Erdős–Pomerance joint Dickman for P⁺(n), P⁺(n+1); Lean link present): consecutive-integer anatomy at
  natural density, the same "bulk" toolkit. Abstract read.

---

## B. Cited items that are outdated or carry imprecise data

| Key | Issue | Correct data (source) |
|---|---|---|
| **Pin10** | Cited as arXiv:1004.1065 (2010), but published. The text says "In the refereed literature…" while citing it as arXiv. | J. Pintz, *An approximation to the twin prime conjecture and the parity phenomenon*, Indag. Math. (N.S.) 26 (2015), no. 5, 883–896, doi:10.1016/j.indag.2015.09.008 (Crossref). |
| **GGPY08** | Cited as arXiv:0803.2636 (2008), but published. | D. A. Goldston, S. W. Graham, J. Pintz, C. Y. Yıldırım, Int. Math. Res. Not. IMRN, doi:10.1093/imrn/rnq124 (Crossref: online 18 June 2010; Crossref gives no volume or pages. I believe it is IMRN 2011, no. 7, 1439–1450, but **unverified**). Related: a 2021 sequel by Goldston–Graham–Panidapu–Pintz with the same title, J. Number Theory 2021, doi:10.1016/j.jnt.2020.06.002 (Crossref, title only). |
| **Gol04** | Cited as arXiv:math/0412313, but published. | D. A. Goldston, *Notes on pair correlation of zeros and prime numbers*, in: Recent Perspectives in Random Matrix Theory and Number Theory, LMS Lecture Note Ser. 322, Cambridge Univ. Press, 2005, 79–110, doi:10.1017/CBO9780511550492.004 (Crossref; the series number is from memory, check it). |
| **GS24** | Cited as "arXiv:2410.04189 (2024), preprint". | The arXiv comment (v3, 6 June 2026) reads "accepted for publication in Acta Math. v3 corrects an error with a partial summation argument in Section 8.3 and a minor inaccuracy in Section 8.7". So: Acta Math., to appear; cite v3. |
| **Mer23** | Correct data (JEMS 25 (2023) no. 4, 1253–1284, Crossref). | The result is superseded: n^{1.279} is improved to n^{1.3} (Pascadi, Forum Math. Pi 14 (2026) e8) and to n^{1.312} for n²+h (Grimmelt–Merikoski, preprint). If the map uses Mer23 as "state of the art", update it; if it uses it as "method", keep it. |
| **Pil** | Fine: Crossref shows JAMS, published online 10 Sept 2026, doi:10.1090/jams/1084 (no volume yet). The arXiv version is now v3 (25 Aug 2026). | No change needed. |
| **HR** | Still an arXiv preprint (v2, 13 Apr 2021). No journal record found (Crossref, web search). | Keep "preprint". Optionally add Helfgott's published exposition (A16). |
| **FM24** | Still unpublished. Ford's papers page reads "submitted August, 2024. 107 pages". arXiv v1 only. | No change. |
| **LWW26** | Now at v2 (19 Nov 2026). | Cite the version read. The AI statement exists (see C). |
| **Lic26** | Description incomplete (see A2): the paper's Theorem 1.1 is ordinary binary Chowla with (log x)^{1−ε}; Theorem 1.2 gives the μ(p+2) rate. | Adjust the sentence in §6. |
| **He** | arXiv:math/0408141, v3 2009 ("65 pages; major changes"). No journal record found. | Probably fine as a preprint. Cite v3. |
| **SS22** | Correct (Annals 196 (2022)). | Consider adding the follow-up: W. Sawin, M. Shusterman, *Möbius cancellation on polynomial sequences and the quadratic Bateman–Horn conjecture over function fields*, Invent. Math. 229 (2022), 751–927, doi:10.1007/s00222-022-01115-y (Crossref). This is the function-field analogue of n²+1, which the map says shares the wall. |
| **GMPP26** | Correct (arXiv:2610.41356, v1, 30 Oct 2026). | See C for the AI statement. |

---

## C. Recent (2025–2026) preprints: refereeing, AI statements, standing

| Item | Refereed? | AI statement | How established |
|---|---|---|---|
| GMPP26: Grimmelt, Merikoski, Pandey, Pascadi, arXiv:2610.41356 (cited) | No (v1 only). | **Yes**: "Large language models (Gemini, ChatGPT, and Claude) have been used as assistants for writing up the manuscript, checking, and typesetting some routine details … All new ideas in the paper were conceived without the use of LLMs." A footnote also cites an "unverified" ChatGPT 6 Pro check for an exponent improvement. | Strong author team with a track record in this exact area. Its Type II is non-trivial for H ≥ X^{1/3+ε}, which is consistent with the map's "needs at least X^{1/3} values of h". It mentions using the OpenAI Siegel-zero result for a power saving. Full text skimmed (intro). |
| LWW26: Lü, Wang, Wu, arXiv:2610.20242 (cited) | No (v2, 19 Nov 2026). | **Yes**, in the acknowledgements: "thank ChatGPT for its assistance in understanding the methods in [17] [OpenAI PD-law], and in establishing the Appendix A … for helping to check the manuscript." | Established authors. Builds on OpenAI's unrefereed PD-law manuscript. Lichtman treats its qualitative result as a theorem that he refines. Full text skimmed (Thm 2, Remark 4, acknowledgements). |
| Lic26: Lichtman, arXiv:2611.28392 (cited) | No (v1). | **Yes** (ChatGPT-6 Astra; see A2). | Established author. The claim depends on OpenAI 007. |
| OpenAI 007 (two-point Chowla) | No; it is not even a conventional preprint ("raw research data", README). | It *is* AI output: no human authors. | OpenAI reports a Lean formalisation. Used as a theorem by Lichtman and Wang–Yi. No independent human re-derivation found (I searched arXiv for "Chowla" titles to Dec 2026 and found builds-on papers, not re-proofs). |
| OpenAI 003 (no Siegel zeros) | No. | AI output. | Lean reported by OpenAI. Independent human re-derivations: Banks, Kerr, Guo, Granville (all unrefereed, Oct–Nov 2026). The best-established of the 2026 claims. |
| OpenAI 011 (μ(p−1) = 1 i.o.; PD law) | No. | AI output. | Not formalised (no Lean link). Used by LWW26 and Lichtman. |
| Granville, arXiv:2611.40179 | No. | Yes ("Claude helped…"). | Leading expert; a simplification and extension of 003. |
| Grimmelt–Merikoski, arXiv:2505.00493 | No (v2, "minor corrections"). | Not checked. | Abstract read. |
| Grimmelt–Teräväinen, arXiv:2508.16400 | No. | Not checked. | Abstract read. |
| Pascadi, arXiv:2404.04239 | **Yes**: Forum Math. Pi 14 (2026) e8. | Not checked (2024 preprint). | Refereed. |
| Green–Sawhney, arXiv:2410.04189 (cited) | Accepted, Acta Math. | Not checked. | Refereed (accepted). |

---

## Method and limits

- Tools: the arXiv API (id_list and search queries on "parity problem", "Siegel zero", "quasi-Riemann", "Chowla",
  and author queries for Pascadi, Grimmelt, Merikoski, Lichtman, Teräväinen); the Crossref REST API (bibliographic
  queries and DOI lookups); WebSearch; WebFetch (Quanta update page, Ford's papers page); the `openai/math` GitHub
  raw files (README.md, CONTENTS.md, history.md, lean/docs/003.md and 007.md, two Comparator .lean files, and the
  007 PDF).
- I did not check any proof. I did not build or inspect OpenAI's Lean solutions; I only read the Comparator
  statements.
- I did not search exhaustively for 2015–2020 items (Heath-Brown–Moroz, Friedlander–Iwaniec hyperbolic PNT,
  Teräväinen on λ at polynomial arguments, Matomäki–Shao–Tao–Teräväinen higher uniformity). They are omitted rather
  than listed unverified.
- Not relevant to parity and therefore omitted: OpenAI's other families (Hodge, BSD, etc.), and the "Anthropic
  proof" on simple zeta zeros mentioned in Lichtman's acknowledgements (Alpöge–Furman arXiv:2608.13637; Lamzouri
  arXiv:2609.02882; title only).
