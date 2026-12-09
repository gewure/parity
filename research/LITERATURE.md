# Literature

One entry per source. **Verification status is not optional**, and a source may not be cited in one of
our documents until it is marked *read*. Who read it is part of the status (R38).

- **read (human)**: the author or another person opened the source and checked the statement.
- **read (model)**: a model instance opened the source and saw the statement. Recorded as such; not yet
  sufficient for a statement a theorem of ours depends on.
- **read† (model, via summariser)**: full text opened through a fetch tool that summarises; formulas need
  a second look.
- **abstract only** / **memory**: the statement is not verified. Never cite from this state.

**Round 1, 7 Dec 2026.** Three model sub-agents (claude-opus-5-5) with web access, briefed by the session
that wrote the roadmap (so not independent of it; R38). Reports archived unedited in
`literature-rounds/2026-12-07/` (A1 parity barrier, A2 correlations of z^Ω, A3 physics analogies; A4 shift averages, added in the second block; A5 information sources, fourth block); they
hold the exact statements and every source's status. The table below lists the sources the roadmap
leans on. **No source has been read by a person.**

## Sources the roadmap leans on

| key | source | what it gives us | status | report |
|---|---|---|---|---|
| SD | Selberg 1954 (Σ z^{Ω(n)} asymptotic); Delange; Tenenbaum Th. II.5.2 | `hyp_selbergDelange`: x(log x)^{z−1}H(z)/Γ(z) + O(x(log x)^{Re z−2}), uniformly for \|z\| ≤ R < 2 | Selberg's statement **read (model) as quoted in Cellarosi, arXiv:1304.6610**; Tenenbaum not opened, theorem number second-hand | A1 |
| HB | Heath-Brown, *Lectures on sieves*, arXiv:math/0209360, §4 | Selberg's parity example: A± = {λ(n) = ∓1} give the same sieve input, error (x/d)exp(−c√log(x/d)) | read (model) | A1 |
| Fo | Ford, arXiv:math/0401215 (Trans. AMS 2005), introduction | a_n = 1 + λ(n) satisfies R(ν) for every ν < 1 (level x^{1−ε}); a_n = 0 on primes | read (model) | A1 |
| FM | Ford–Maynard, arXiv:2407.14368 | without Type II, 1 + λ(n) and 1 satisfy their (I) for γ < 1 | read (model) | A1 |
| TaoB | Tao, blog notes on the Bombieri asymptotic sieve (2016) | under EH, sieve data fix Σ a_n f(n) up to one unknown δ_x on the odd-Ω part | read (model) | A1 |
| Tao47 | Tao, 254A Notes 4 (blog, 21 Jan 2015), Prop. 47 "Abstract parity barrier (Informal)" | the barrier does not depend on the choice of λ | read (model); **informal, not a theorem** | A1 |
| BT | Brady–Tao, blog, 21 Nov 2014, "Claim 1" | convex-hull obstruction for sign patterns | read (model); **"not precisely a theorem"** | A1 |
| MV | Murty–Vatwani, *Twin primes and the parity problem*, J. Number Theory 180 (2017) 643–659 | (1.4): Λ(n)μ(n+h) equidistributed in APs relative to its mean, level x^{1−θ}; with EH for Λ at x^θ, Σ ΛΛ ~ 𝔖(h)(x − Σ Λ(n)μ(n+h)); Thm 1.1(b) twins with the trivial bound on the last sum | read (model, A7, archived PDF) | A1, A7 |
| FI | Friedlander–Iwaniec, *Opera de Cribro*, ch. 16 (asymptotic sieve, parity) | the reference for route H | **not opened** | A1 |
| FI98 | Friedlander–Iwaniec, *Asymptotic sieve for primes*, arXiv:math/9811186 | (R): x^{2/3} < D < x; (B): Möbius-twisted bilinear bound for Δ⁻¹√D < N < δ⁻¹√x; (R) alone fails even at D = x^{1−ε} | per A7's report | A7 |
| FMy | Ford–Maynard, arXiv:2407.14368 | Thm 2.1 (no primes possible for short Type II range, any γ < 1), Thm 2.2 (asymptotic iff (A1),(A2)), Thm 6.4 (free data below 1 − γ) | read (model, A7, pp. cited) | A1, A7 |
| TZ | Tao–Ziegler 2008, 2016 | prime pairs (x, x + 2y²) with y ≤ x^ε exist; asymptotic for y ≈ x^{1/2} (2016 Thm 1.4) | 2008 abstract only; 2016 per A7 | A7 |
| Xi | Xiao, arXiv:2111.04136, Prop. 5.2 | the large sieve for roots of quadratic congruences needs a non-square discriminant | per A7's report | A7 |
| T16 | Tao, *The logarithmically averaged Chowla and Elliott conjectures for two-point correlations*, Forum Math. Pi 2016 | Σ g₁(n)g₂(n+h)/n = o(log x) under non-pretentiousness (1.8) | read (model), full text | A2 |
| Pil | Pilatte, arXiv:2310.19357 | log-averaged Σλ(n)λ(n+1)/n = O((log x)^{1−c}) | per A2's report | A2 |
| HR | Helfgott–Radziwiłł | log-averaged binary Chowla with rate log x/√(log log x) | per A2's report | A2 |
| CR | Charamaras–Richter, arXiv:2412.17583 | a(Ω(n)), b(Ω(n+1)) asymptotically independent under log-averaging | read† | A2 |
| TT | Tao–Teräväinen, arXiv:2512.01739, Thm 1.7 | P(Ω(n) = Ω(n+1)) ~ 1/(2√(π log log x)) for almost all x | read† | A2 |
| Man | Mangerel, arXiv:1612.09544 | joint Erdős–Kac with rate, n, n+a squarefree; bivariate Kubilius model | read (model), full text | A2 |
| LeV | LeVeque, Trans. AMS 1949 | joint Erdős–Kac for (ω(n), ω(n+a)), as credited by Mangerel | not opened | A2 |
| GGPY | Goldston–Graham–Pintz–Yıldırım | Ω(n) = Ω(n+2) = B infinitely often, some B ≥ 5 | per A2's report | A2 |
| MRT15 | Matomäki–Radziwiłł–Tao, *An averaged form of Chowla's conjecture*, Algebra & Number Theory 2015 | Chowla on average over h ≤ H, H → ∞ arbitrarily slowly; averaged Elliott (Thm 1.6) | per A4's report | A4 |
| MRT-I | Matomäki–Radziwiłł–Tao, *Correlations of the von Mangoldt and higher divisor functions I*, Proc. LMS 2019, Thm 1.3(i) | Hardy–Littlewood for Λ(n)Λ(n+h) for all but O(H log^{−A}X) shifts h ≤ H, H ≥ X^{8/33+ε}; still the record for pairs (A4, 2026) | per A4's report | A4 |
| FG/MS | Goldston 1990; Friedlander–Goldston 1995 Prop. 2; Montgomery–Soundararajan 2004 eq. (47); Vaughan 2001; Goldston–Suriajaya | Σ_{k≤x}(x−k)𝔖(k) = ½x² − ½x log x + ½(1−γ−log 2π)x + E(x), E = O(x^{1/2+ε}), Ω_±(x^{1/4}) | partly second-hand via Goldston–Suriajaya (A4) | A4 |
| P8b | Polymath8b | gap 6 optimal for sieve methods under GEH; 1 − λ(n)λ(n+2) blocks gap 2 | per A4's report | A4 |
| CK | Conrey–Keating, moments of zeta and correlations of divisor sums (III) | Perron-in-h for integer-k divisor singular series | per A4's report | A4 |
| GR | Gorodetsky–Rodgers | conjectured short-interval variance of d_z, via function-field z-measures | per A4's report | A4 |
| Jul, Spe | Julia 1990; Spector, Comm. Math. Phys. 127 (1990) | the primon gas; μ as (−1)^F | Spector **abstract only**; Julia per A3 | A3 |
| TW | Troyer–Wiese, PRL 94 (2005) | sign problem and computational complexity | per A3's report | A3 |
| dF | de Forcrand, arXiv:1005.0539 | QCD at finite density; imaginary chemical potential | per A3's report | A3 |
| Gr | Green 2012 | μ, λ uncorrelated with AC⁰ circuits | per A3's report | A3 |
| LWW26 | Lü–Wang–Wu, arXiv:2610.20242 (2026) | Thm 1: Σ_{p≤x} μ(p+2) = o(π(x)), μ only, plain sum, no rate (p. 3); real estimate weighted (eq. 5.33) | PDF read (model, A6, v1+v2); **unrefereed; core argument adapted from an inaccessible OpenAI preprint; ChatGPT credited; claim** | A5, A6 |
| Li26 | Lichtman, arXiv:2611.28392 (2026) | Thm 1.1 binary Chowla ≪ X(log X)^{−1+ε}: proved in the paper; Thms 1.2–1.3 (shifted primes, (log X)^{−1/2+ε}): **stated, not proved in the paper** (A6) | PDF read (model, A6, v1); unrefereed; ChatGPT-6 drafted adaptations (p. 3) | A5, A6 |
| OAI26 | OpenAI math release (Sep 2026) | claims binary Chowla, Poisson–Dirichlet for p−1, μ(p−1) = 1 infinitely often | abstract only; **on lnd4's and our do-not-use list** | A5 |
| Wal26 | Walsh, arXiv:2610.40439 (2026) | claims relative-error asymptotics for d_k(n)d_l(n+h) | introduction read (model, A5); unrefereed | A5 |
| LR | Lyall–Rice, arXiv:1103.5030 | prime pairs with difference in f(ℕ), circle method, relative error log log N/log N | per A5's report | A5 |
| May1 | Maynard, *Primes in arithmetic progressions to large moduli I* | bilinear-in-modulus bound to x^{11/21}, fixed residue | per A5 (two exponents reconstructed from garbled text; check the PDF) | A5 |
| Alp26 | Alpöge, alpo.ge/remark.pdf (20 Nov 2026), with a Lean 4 archive; Sernau et al., github.com/lsernau/grh-lean (25 Nov 2026) | machine-checked proofs of Mathlib's `RiemannHypothesis` and of GRH for Dirichlet L-functions; Lean FRO / Mathlib Initiative certification of statement and proof (RH) | note read (model, A8); certification statement read (model); **no paper; not refereed; not read through by a mathematician** | A8 |
| GM87 | Goldston–Montgomery 1987 (via Goldston, arXiv:math/0412313 §9) | under RH: F(α) ~ 1 for α ≥ 1 on ranges ⟺ second moment of primes in short intervals | read (model) via survey | A8 |
| MS | Montgomery–Soundararajan, *Primes in short intervals* (2004) | from k-tuple conjectures with uniform square-root error to moments; not the converse for individual h | read (model, A8) | A4, A8 |
| BFH | Berarducci–Fornasiero–Hamkins, arXiv:2110.08640 | a sentence ZF-provably equivalent to the twin prime conjecture and independent of PA; the authors call reading it as independence of TPC "cheating" | per A8's report | A8 |
| Gr12 | Green 2012 | μ uncorrelated with AC⁰ | per A3/A8 | A3, A8 |
| KPP93 | Kaczorowski–Perelli–Pintz, Monatsh. Math. 116 (1993) 275–282 | under GRH (characters to moduli ≤ H^{1/2}): Goldbach asymptotic for all even 2n ∈ [N, N+H] but O(H^{1/2}(log N)³), H/(log N)⁶ → ∞ | read (model, A9, pp. 275–282) | A9 |
| Wo | Wolke (twin version under GRH, H ≥ L^{27}) | attributed by KPP p. 276 | **unlocated** | A9 |
| KLM26 | Kandhil–Languasco–Moree (2026) | GRH + pair correlation for Dirichlet L-zeros ⟹ Montgomery's conjecture for primes in APs ⟹ EH | **abstract only** | A9 |
| MRT-fn4 | MRT I, footnote 4 | their averaging arguments fail for H below ≈ log X even under GRH/GLH/EH (the h = 0 term dominates) | per A9 | A9 |
| Pas25 | Pascadi, arXiv:2505.00653 | primes in APs to level 5/8 − ε with factorable weights (supersedes Lichtman's 66/107) | per A10's report | A10 |
| FR | Fouvry–Radziwiłł | μ in APs to 17/33 with absolute values, saving (log x)^{1−ε} | per A10 | A10 |
| GT | Grimmelt–Teräväinen, Thm 1.3 | level 3/5 for μ with triply well-factorable weights | per A10 | A10 |
| FI98-p1046 | Friedlander–Iwaniec 1998, p. 1046 | "we have no idea how to prove … (B)" | per A10 (read) | A10 |
| SS22 | Sawin–Shusterman, arXiv:1808.04001 (Annals 2022) | twin primes over F_q[T], p odd, q > 685090p², power saving; parity break = Pellet + derivative trick | read (model, A11, pp. 2, 15–16, 30) | A11 |
| KR14 | Keating–Rudnick, arXiv:1204.0708 | multiplicative Λ-preserving involution f* = T^{deg f}f(1/T): short intervals ↔ progressions mod T^k (Lemma 4.2) | read (model, A11, p. 11) | A11 |
| Con05 | K. Conrad, "a non-analogy" (2005) | the F_q[T] Möbius formula needs no factoring; no ℤ counterpart | read (model, A11) | A11 |
| Kow22 | Kowalski, Bourbaki exposé 1193 (2022) | the algebraic Möbius formula and Deligne's RH escape the analogy | read (model, A11) | A11 |
| HB83 | Heath-Brown, "Prime twins and Siegel zeros" (1983) | Siegel zeros ⟹ infinitely many twin primes | memory (cited by many; not opened here) | A11 context |
| HR15 | Hardy–Riesz, *General Theory of Dirichlet's Series* (1915), Thm 40, Lemma 11 | Riesz-mean Perron formula | read (model, A12, pp. 51–52) | A12 |
| MV | Montgomery–Vaughan, *Multiplicative Number Theory I*, Thm 6.6 (p. 172), 6.7 (p. 174) | zero-free region; log ζ, 1/ζ bounds inside it | read (model, A12) | A12 |
| Ti30 | Titchmarsh, *The Zeta-Function of Riemann* (1930), Thm 9, 11 | convexity bounds | read (model, A12) | A12 |
| WW | Whittaker–Watson §12.22 | Hankel's formula | read (model, A12) | A12 |
| LW02 | Lau–Wu (2002), Lemma 5 | truncated Hankel | via arXiv:1606.04877 Lemma 17 (model) | A12 |
| BH | Blomer–Harcos, arXiv:math/0703246 | spectral decomposition of shifted convolutions of automorphic coefficients; individual h | read (model, A13) | A13 |
| HH | Hoffstein–Hulse, arXiv:1110.4868 | multiple Dirichlet series of shifted convolutions (automorphic) | read (model, A13) | A13 |
| DT | Drappeau–Topacogullari | correlation results need one factor close to 1, τ or GL₂ | read (model, A13) | A13 |
| Bh10 | Bhowmik, arXiv:1001.1869 (survey) | Goldbach series: natural boundary Re s = 1 under RH + LI | read (model), result as cited | A13 |
| He04 | Helfgott, arXiv:math/0408141, Thm 6.6, Props 7.15–7.16 | root numbers in families: W(E_t) = g·h·λ(M_E(t)); equivalence with Chowla for M_E | read (model, A14) | A14 |
| DD10 | Dokchitser–Dokchitser, Annals 2010, Thm 1.4 | p^∞-Selmer parity = root number for all E/ℚ, all p | read (model, A14) | A14 |
| CCH | Conrad–Conrad–Helfgott, arXiv:math/0408153 | Pellet in F_q[u] gives constant root numbers (bias) | read (model, A14) | A14 |
| DF09 | Diaconis–Fulman, arXiv:0806.3583 | carries chains; §5.2 random × fixed k | read (model, A19) | A19 |
| BKK20 | Bary-Soroker–Koukoulopoulos–Kozma, arXiv:2007.14567 | almost all integer polynomials with bounded coefficients are irreducible | read Thm 1 (model, A19) | A19 |
| Rud15 | Rudnick, "Some problems in analytic number theory for polynomials over a finite field", arXiv:1501.01769 | the F_q[T]/ℤ dictionary; no carries discussed | read (model, A19) | A19 |
| GMPP26 | Grimmelt–Merikoski–Pandey–Pascadi, arXiv:2610.41356 (Oct 2026; unrefereed; AI statement) | primes n² + h for almost all h ≤ X^{1/2−o(1)}; Type II by Cauchy–Schwarz over m and over (h₁, h₂), Voronoi (via Poisson) and the large sieve, NOT spectral (spectral input, Selberg 3/16, only in Type I₂; A18) | read §1 (A17), §8 in full (A18) (model, A17); not known (rule 11) | A17 |
| GS24 | Green–Sawhney, arXiv:2410.04189 | Gowers norms as a Type II engine (norm-form setting); their "parity" is 2-adic, not Selberg's | read Thm 1.1, §1.1–1.2 (model, A17) | A17 |
| HBL15 | Heath-Brown–Li, arXiv:1504.00531 | primes a² + p⁴ | read intro (model, A17) | A17 |
| Mer25 | Merikoski, "On Gaussian primes in sparse sets", arXiv:2302.11331 (Compositio 2025) | (corrected 8 Dec: earlier listed as the n²+1 paper) | read §1 (model, A17) | A17 |
| Mer23 | Merikoski, largest prime factor of n² + 1, JEMS 25 (2023), arXiv:1908.08816 | spectral Type II | not opened | bib check |
| MM21 | Matomäki–Merikoski, arXiv:2112.11412 | Siegel zeros and prime patterns | read §1 (model, A17) | A17 |
| MMT24 | Matomäki–Merikoski–Teräväinen, arXiv:2401.17570 | multiplicative-group sieve | read §1 (model, A17) | A17 |
| May19 | Maynard, "Digits of primes", arXiv:1910.13402 | Fourier structure of digit sets | read §2, §6 (model, A17) | A17 |
| FI18 | Friedlander–Iwaniec, arXiv:1807.06648 | Bredikhin–Linnik revisited | read Thm 1 (model, A17) | A17 |
| FMy24 | Ford–Maynard, arXiv:2407.14368 | prime-producing sieves; Table 1 | read (model, A17) | A17 |
| Tao16 | Tao, arXiv:1509.05422 (Forum Math Pi 2016) | Thm 1.2: log-averaged two-point Chowla for λ(a₁n+b₁)λ(a₂n+b₂) | read (model, A16) | A16 |
| OAI26 | OpenAI, "Ordinary two-point correlations of multiplicative functions" (Sep 2026, github openai/math; unrefereed, AI-authored) | claims unweighted binary Chowla ≪ X/(log X)^c for fixed forms and classes, not uniform | read §1 only (model, A16); NOT known (rule 11) | A16 |
| Ford05 | Ford, on Bombieri's asymptotic sieve | R(ν), ν < 1, determine Σ a_n f(n) iff f weights even and odd Ω equally | read (model, A16) | A16 |
| Ford05q | Ford, arXiv:math/0401215 pp. 3–4 (PDF sha256 4af579db…) | the question (R(ν) + (1.6) ⇒ (1.3)?), open for k = 1; Hooley's condition with \|·\| inside; Thm 1 sequences satisfy it for α < 1 − ν, "α + ν > 1 remains open" | read (model, A26, A27, session, second referee from a page image) | A26, A27 |
| TaoB16 | Tao, "Notes on the Bombieri asymptotic sieve" (2016), §2 after Thm 1 | under axioms (i)–(iv) (level 1 − ε for all ε), a_n agrees with C G(1)(1 + (1 − δ_x)μ(n)) on sums over p₁⋯p_r with g_r continuous, compactly supported in the interior of the ordered simplex; Remark 4: not uniform, false at fixed level | read (model, session 2026-12-09; quoted in paper-joint-barrier Prop. B) | A26 |
| Ford-check | citation sweep for Ford 2005's k = 1 question | not answered in OpenAlex/S2/Crossref citers checked; gaps: Opera de Cribro, Friedlander 2006, MathSciNet, Ramaré 2010 | model search (A27) | A27 |
| PR12 | Poonen–Rains, arXiv:1009.0287 | Prop 2.22(c): parity-conditioned Selmer laws have the same moments | read (model, A15) | A15 |
| KS26 | Koymans–Smith, arXiv:2606.31649 (2026, unrefereed) | Selmer moments (order of magnitude) for y² = x(x−b)(x−u); non-isotrivial; parity not controlled | read (model, A15) | A15 |
| BS13 | Bhargava–Shankar, arXiv:1312.7859 | average root number over all curves open; >55% equidistributed subfamily | read (model, A14) | A14 |
| MR10 | Mauduit–Rivat (Annals 2010) | sum of digits of primes; Thue–Morse balanced over primes | memory — unverified | M5 |

"per A·'s report" means: the report gives a status for it; check the report before using the entry.

## Novelty checks

| our statement | checked against | result | by |
|---|---|---|---|
| P1, the parity half-plane (ROADMAP §2.3) | Heath-Brown §4, Ford 2005, Ford–Maynard, Tao's 2015 and 2016 notes, Granville–Koukoulopoulos (arXiv:1710.01389), Granville–Soundararajan (arXiv:math/0606039), de la Bretèche–Tenenbaum (arXiv:2010.12929), Friedlander–Iwaniec 1998 | content classical (Selberg; Bombieri); the z-plane packaging not found in these. *Opera de Cribro* and Tenenbaum not opened | model (A1) |
| 𝔖(z, w; h), the joint Selberg–Delange law | A2's search | not found; closest: Mangerel's bivariate Kubilius model (ω, squarefree) | model (A2) |
| §2.7: (log H)^κ second-order term of the h-average of 𝔖(z, w; h), κ = (1−z)(1−w) | A4's search (28 sources) | not found; twin case κ = 1 classical; closest method Conrey–Keating | model (A4) |
| "parity barrier ≈ sign problem" | A3's search | not found written down; the analogy breaks (ROADMAP §2.6) | model (A3) |

None of these is a novelty check in the sense of AGENTS rule 12: that needs a person, or at least the
two unopened books.
