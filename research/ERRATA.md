# Errata

Project-wide, dated, append-only. **Nothing is ever deleted or shortened**: this file records what was
wrong, not what is currently true.

- **Part A**: findings against the sources and inputs (ulamnd, lnd4, leancoop, Astra's reflection,
  cited papers). Findings against another author's repository are communicated to that author and fixed
  there, under that repository's rules (AGENTS rule 17).
- **Part B**: corrections to our own documents, Lean statements and status pages.

Errors in claim conditions, scripts and drafts that never left the session are recorded in
`KNOWLEDGE.md` §3 only.

## Rules

1. **Same day.** An erratum to a headline statement of one of our documents, or to a Lean statement that a
   document quotes, is applied the same day, or the document is marked *do not circulate*.
2. **Each item contains:** the date, the document and location; the text that was wrong, quoted; why it is
   wrong; the replacement; how it was found and by whom (provenance, R38); whether the fix is applied.
3. **Rejected findings go in too**, with the reason.
4. **If it could recur, it is also a rule** in `KNOWLEDGE.md` §3.
5. **If it changes a label** on the status board, change the label in the same commit.

## Format

> **B{{n}}.** ({{date}}; {{document, location}}) "{{the wrong text}}" {{Why it is wrong.}} **Replacement:**
> {{…}} **Found by:** {{who, how}}. **Applied:** {{yes, commit / Open: …}}

## Part A: against the sources and inputs

> **A1.** (7 Dec 2026; Astra's reflection, §4, `inputs/2026-12-07-opening.md`) "The coefficient of z¹w¹
> counts twin primes (apart from the usual issue of prime powers and the choice of counting
> convention)." With Ω counted with multiplicity, Ω(n) = 1 if and only if n is prime; a prime power p^k
> with k ≥ 2 has Ω = k. So the coefficient is exactly the twin count, with no correction. The caveat
> belongs to ω (where Ω-free counting of p^k gives ω = 1) or to von Mangoldt weights. **Replacement:**
> "The coefficient of z¹w¹ is exactly #{n ≤ N : n, n + 2 both prime}." **Found by:** Claude, setup
> session; proved in Lean (`jointCount_one_one`). **Applied:** not applicable (an input is archived
> unedited); the roadmap uses the corrected statement.

> **A2.** (7 Dec 2026; Astra's reflection, §3) "And importantly, it preserves more information about the
> prime factor count." Taken alone, this suggests the phase family contains information beyond the
> distribution of Ω. It does not: the family is equivalent to the count table (claim T2). Astra's own next
> paragraph says so ("We have changed the representation, not yet overcome the obstruction"), so this is
> an imprecision rather than an error. **Found by:** Claude, setup session. **Applied:** not applicable;
> ROADMAP §1 records it as "misleading".

## Part B: our documents

*Errors in the roadmap draft before it left the session: KNOWLEDGE F2.*

> **B1.** (7 Dec 2026; `lean/Parity/Parity/FIConditions.lean`, `hyp_FI_B_shiftedPrimes` and `fiBilinear`; also
> ROADMAP §2.14) "(B): |Σ_m Σ_{N<n≤2N} γ(n,C)μ(mn)a_{mn}| ≤ A(x)(log x)^{−2^{22}}". FI's (B) is
> Σ_m |Σ_{N<n≤2N, mn≤x} γ(n,C)μ(mn)a_{mn}|: the absolute value is inside the sum over m. The transcribed
> form is strictly weaker and cannot feed FI's theorem. Also Δ, δ are functions of x with Δ, δ ≥ 2 and
> K > 0 was unguarded (δ ≤ 0 made the hypothesis vacuous). **Replacement:** as now in the file.
> **Found by:** fresh model reader, Lean statement check (prompts/08), from an image of FI98 p. 1043; the
> first transcription (round A7) came from extracted PDF text, which drops the bars. **Applied:** yes, same
> day, build clean.

> **B2.** (7 Dec 2026; `hyp_FI_R_shiftedPrimes`; `lean/STATUS.md`; ROADMAP §2.14) "(R) ... for t ≤ x" was
> formalised at t = x only; and "(R) + (B) + FI's theorem ⟹ twin primes" is wrong in form: FI's basic theorem
> assumes the sequence is supported on squarefree numbers, which the shifted primes are not (9 = 7 + 2); for
> such sequences FI's §9, Theorem 2, needs (R3) (cubefree moduli up to D·L², L = (log x)^{2^{24}}) and (9.1),
> (9.2). **Replacement:** (R) for all t ≤ x; new `hyp_FI_R3_shiftedPrimes`; statements of the target now say
> "(R3) + (B) + (9.1), (9.2) + FI Theorem 2". **Found by:** same reader. **Applied:** yes, same day.

> **B3.** (7 Dec 2026; `fiWeight_prime` docstring, `lean/STATUS.md`, ROADMAP §2.15 table) "twins contribute
> nothing to (B)". Only twins with p + 2 > 2N; those with p + 2 ∈ (N, 2N] contribute γ(p+2, C)μ(p+2) each,
> a negligible total. **Found by:** same reader. **Applied:** yes.

> **B4.** (7 Dec 2026; `hyp_jointSelbergDelange` docstring, `lean/STATUS.md`, ROADMAP §2.4) "it is therefore at
> least as strong as `hyp_twinAsymp`". Only together with ∂z∂w F(0,0) > 0, which the hypothesis does not
> force. **Found by:** same reader. **Applied:** yes (docstring and STATUS).

> **B5.** (7 Dec 2026; ROADMAP §2.2, §2.4 displays) Selberg–Delange and the joint law written with a multiplicative
> error "(1 + O(1/log x))". False where the main term vanishes (z = −1; (−1, −1); the curve z + w = zw for odd h):
> it would force Σλ(n)λ(n+h) = 0 exactly. The Lean statements use an additive error; the text now does too.
> **Found by:** adversarial reading (fresh model reader, prompts/02), `reviews/2026-12-07-P1-S2-adversarial-pre-a1223cf.md`.
> **Applied:** yes.

> **B6.** (7 Dec 2026; ROADMAP §0 item 3–5, §2.3 "What P1 says") "whatever the representation … beginning exactly at the
> imaginary axis"; the visible region of sieve information presented as the right half-plane. True for the λ-pair
> only; under the stated weak criterion other fakes (1 + Re η^{Ω}, Re η < 0) are ambiguous near the axis for
> Re z > 0; under the standard (log x)^{−A} criterion those fail but the space of fakes is a function space and the
> exact visible region is open. **Replacement:** §2.3 correction paragraph. **Found by:** same reader (its G1); the
> distinction between the weak and the standard criterion is ours. **Applied:** yes (§2.3); §0 wording adjusted.

> **B7.** (7 Dec 2026; ROADMAP §2.3 "What is classical", route H) Bombieri's ambiguity as a free c; "nothing else is
> ambiguous" in the z-plane. c = 1 − δ ∈ [−1, 1]; Bombieri's statement covers functions of a bounded number of
> prime factors, z^{Ω} is outside that class. **Found by:** same reader (G2). **Applied:** yes.

> **B8.** (7 Dec 2026; ROADMAP §2.2, §2.4) "holomorphic for Re s > 1/2, |z| < 2" (false for |z| ≥ √2: the p = 2 factor
> has a pole where 2^s = z); "the factor is 1 + O(|zw|/p²)" (it is 1 − κ/p² + O(p^{−3}), non-zero at the origin).
> **Found by:** same reader. **Applied:** yes.

> **B9.** (7 Dec 2026; ROADMAP §2.7, the S2 formula, and the recaps of the second and third blocks) The formula
> M(H) = H/2 + a(log H)^κ + b(log H)^{κ−1} + … was stated without a domain, inheriting |z|, |w| < 2. It is false for
> |zw| ≥ 2: the p = 2 factor of D(s) has poles at Re s = log₂|zw| − 1 > 0, giving M − H/2 ≍ H^{log₂|zw|−1}; E(0)
> has poles at zw = 2, 3. Confirmed here numerically ((1.8, 1.8): exponent 0.70 vs 0.696; (1.5, 1.5): wrong sign of
> a). **Replacement:** "for |zw| < 2", with the residue terms named for larger |zw|. **Found by:** same reader (its F1;
> none of our seven test points had |zw| ≥ 2). **Applied:** yes (ROADMAP, T7 statement).

> *Follow-up to B9 (same day):* the complete formula for |zw| ≥ 2, with the p-adic pole terms, is in ROADMAP
> §2.7 and claim T13; B9's restriction "for |zw| < 2" stands for the (log H)^κ expansion alone.

> **B10.** (7 Dec 2026; claim T3 and its CONCLUSIONS entry) The sign pattern at θ > 90° offered as support; it is the
> reciprocal of θ < 90° by an identity (now Lean `norm_gen_neg_conj`). No error scale was quoted. **Applied:** note
> added to T3. **Found by:** same reader.

> **B11.** (7 Dec 2026; ROADMAP §2.7 novelty line) "no source found with a (log H)^κ secondary term for non-integer κ".
> David–Devin–Nam–Schlitt (arXiv:2105.05048, Thm 1.2) have κ = ½ for sums of two squares, same method.
> **Found by:** same reader. **Applied:** yes.

*Not applied, recorded:* the reader's minor note that the origin constant −0.7078 vs −0.70753 shows an unbudgeted
truncation: correct; the residual 2.7·10⁻⁴ is the remaining tail of A at P = 10⁶ times H/2 (F5) and of the Cesàro
weights at H = 10⁵; it is DATA and is not quoted as agreement.

> **B12.** (7 Dec 2026; ROADMAP §2.7 complete formula, `lib/spectrum.py:shift_average_poles`, claim T13 text; commit
> 269466e) "Σ_{p < |zw|}": the pole terms were included only for p < |zw|. For |zw| = p with zw ≠ p the poles
> s_m = log_p(zw) − 1 + 2πim/log p lie on Re s = 0 away from 0 and contribute O(1) oscillating terms. Example:
> (√2, −√2), κ = −1, a = b = 0: the formula claimed O((log H)^{−3}), the sums oscillate by ±0.10 (r = 2) and the
> residues on Re s = 0 reproduce it to 10⁻³. **Replacement:** Σ_{p ≤ |zw|, zw ≠ p}. **Found by:** second adversarial
> reading (`reviews/2026-12-07-S2-complete-adversarial-269466e.md`, its F1). **Applied:** yes (library, draft, ROADMAP).

> **B13.** (7 Dec 2026; ROADMAP §2.7, CONCLUSIONS T13, the conversation recap) "remainder ≤ 3·10⁻³ of the signal at
> four points": at (1.8, 1.8) the signal is 99.99% the m = 0 pole term, so the ratio tests that term, not the log
> terms (≈ 7·10⁻⁵ of the signal); the ratio holds at H = 10⁶ only (3·10⁻² at H = 10³); T13 does not test the m ≠ 0
> terms; at (1.8, 1.8) b dominates a and T13 cannot tell b from 1.2b. **Replacement:** paper-S2 §5 wording. **Found by:**
> same reader (G3–G5). **Applied:** yes.

> **B14.** (7 Dec 2026; ROADMAP §2.18 I1 and route Q) "with weights factorable for coprime m, n … μ(m) …", "all variables
> ≈ x^{1/4}…x^{1/2}", "quadrilinear Kloosterman-type forms … handles such forms when enough variables are smooth". With the
> absolute value inside the m-sum (B1), m carries an arbitrary coefficient times μ(m); the ranges are n ∈ (x^{1/3}, x^{1/2}),
> m ∈ (x^{1/2}, x^{2/3}); and the Type II × Type II pieces have no smooth variable, so no Kloosterman/spectral input applies.
> **Replacement:** ROADMAP §2.19. **Found by:** literature round A10 (model). **Applied:** yes. (§2.18 is kept as written,
> with this erratum pointing to the correction.)

> **B15.** (8 Dec 2026; paper-S2 §4 step 5′) Tail bounds of the truncated contour were wrong (a growing H^{σ_max}T^{−1/2−r}
> term; H^{−c/log T}T^C small only if c > C). **Replacement:** absolute integrability on the full contour, no truncation.
> **Found by:** third adversarial reading (`reviews/2026-12-08-paper-S2-adversarial-8c2ed4b.md`, G-1). **Applied:** yes.

> **B16.** (8 Dec 2026; paper-S2 §5 and ROADMAP §2.16) "under RH the remainder after the full log expansion improves to
> O(H^{−1/2+ε})". The full expansion diverges; the meaningful statement keeps the s = 0 part as an exact Hankel integral.
> **Found by:** same (G-2). **Applied:** yes (paper; ROADMAP §2.16 annotated).

> **B17.** (8 Dec 2026; paper-S2 §4 steps 2, 4) A fixed cut (−c/log 2, 0] (poles of E can sit on it; the cut must depend
> on (z, w)); "only p = 2, 3" for relevant poles (poles of factors with p ≤ 13 can lie in (−1/2, 0) and govern
> uniformity); E bounded on the contour (it grows like log|t| when |zw| = p). **Found by:** same (G-3–G-5). **Applied:** yes.

> **B18.** (8 Dec 2026; paper-S2 Lemma 2 consequence) "the zero of e_p, if any, is excluded by α₀ ≠ 0". e_p does vanish
> (near p^{−s} ≈ p/(z + w − 1)); α₀ ≠ 0 gives only E(0) ≠ 0. **Found by:** same. **Applied:** yes.

> **B19.** (8 Dec 2026; paper-S2 §4A, commit 16524e4) Three gaps in the written proof: (F1) Hankel circle of fixed radius,
> on which H^{Re s} grows, so the R_J bound and the O(H^{−ρ/2}) claim were false; (F2) δ chosen without excluding poles
> with 0 ≤ Re s < δ/2 (e.g. s_{3,0} = 0.070 at (1.8, 1.8)); (F3) δ defined from T₀ and T₀ from δ. Plus contour pieces not
> meeting, "convexity" left of 0 (functional equation), citations, the Euler-product justification, wording.
> **Replacement:** §4A repaired (radius 1/log H; δ < min|s_{p,m}|; c₀ from a zero-free region valid for all t).
> **Found by:** fourth adversarial reading (`reviews/2026-12-08-paper-S2-proof-adversarial-16524e4.md`). **Applied:** yes.

> **B20.** (8 Dec 2026; ROADMAP §2.21 J1 and the conversation of that block) "a map, multiplicative where it matters,
> exchanging n + 2 with a progression condition, would turn twins into a progression problem". Keating–Rudnick's reversal
> exchanges short intervals with progressions; it maps a twin pair (f, f + 2) to (f*, f* + 2T^n), still a binary problem.
> J1 is irrelevant to twins. **Replacement:** §2.22. **Found by:** Claude, when developing J1 at Reichardt's request (by
> computing what the map does to the specific object). **Applied:** yes.

> **B21.** (8 Dec 2026; paper-S2 §4A, commit 437c8eb) Two justifications: the Euler product D = ∏_p F_p was justified by a
> normalisation that fails when some f_p(0) = 0 (it happens: f₂(0) = 0 at the origin); c₀ = c/2 could put the contour on the
> edge of the region of the cited log ζ bound. **Replacement:** finite products and dominated convergence on Re s = 2;
> c₀ = min(c/3, δ log 2/2). Plus expository corrections. **Found by:** fifth adversarial reading
> (`reviews/2026-12-08-paper-S2-proof-reread-437c8eb.md`; verdict "proof complete modulo cited standard results"). **Applied:** yes.

> **B22.** (8 Dec 2026; paper-S2 §4A (b), (e)) "c₀ = min(c/3, …)" mixed two normalisations of the zero-free-region constant,
> and "ζ(1 + s) has no zero in |s| < δ by the choice of δ" did not follow from that choice. **Replacement:** c₀ = min(c₁/5,
> δ log 2/2) with c₁ from Montgomery–Vaughan Thm 6.6, and δ < c₁/log 5. **Found by:** A12 (model reader with the sources,
> `literature-rounds/2026-12-08/A12-standard-results-S2.md`). **Applied:** yes (main.md, main.tex).


> **B23.** (8 Dec 2026; `lib/spectrum.py` `ratio_tail`, paper-S2 table, claims T7/T13) The Euler-product tail Σ_{p>P} p⁻² was
> approximated by 1/(P log P), 6.4% too large at P = 10⁶ (7.238·10⁻⁸ against 6.778·10⁻⁸). The resulting bias in the Riesz
> means grows like H and dominated the table's H = 10⁶ column: at (0.5, 0.5) the printed remainder −3.85·10⁻⁴ is −1.20·10⁻⁶
> after correction; at (√2, −√2) 1.71·10⁻³ becomes 1.72·10⁻⁴. **Replacement:** `prime_zeta_tail`, P(2) − Σ_{p≤P}p⁻² with P(2)
> from Möbius inversion of log ζ(2k); checked against a direct sum to 2·10⁷ plus an integral tail (agreement to 2·10⁻¹¹).
> Also in the same reading: DDNS title wrong; Goldston reference wrong (Mathematika 1992 for Glasgow 1990); Friedlander–
> Goldston cited as read; abstract and Lemma 1 missing zw ≠ p; "formally verified" overstated; Titchmarsh cited outside
> its range; cover note out of date. **Found by:** sixth adversarial reading
> (`reviews/2026-12-08-paper-S2-tex-adversarial-16afa5f.md`). **Applied:** yes (main.tex, SPECIALIST-SUMMARY.md, table
> regenerated, claim suite rerun).

> **B25.** (8 Dec 2026; `research/map/MAP.md` §0 table, map page, paper-map draft 64f0bae) "prime pairs for almost all h in
> windows ≥ (log x)^6 (GRH)" is on the do-not-claim list: the (log N)^{6+ε} windows under GRH are Kaczorowski–Perelli–Pintz's,
> for Goldbach; for prime pairs the unconditional range is H ≥ x^{8/33+ε} (MRT). Same reading: the twin barrier stated
> without its Chowla hypothesis; Sawin–Shusterman without p odd, q > 685090p²; [Lean] glossed as "formally verified"; and
> 26 further points. **Found by:** fresh didactic reading (`reviews/2026-12-08-paper-map-didactic-64f0bae.md`). **Applied:**
> yes (MAP, page, paper-map revision).

> **B26.** (8 Dec 2026; paper-map bibliography, LITERATURE.md) Titles and identifications typed from memory were wrong:
> arXiv:1009.0287 is Poonen–Rains "Random maximal isotropic subspaces and Selmer groups" (JAMS 2012), not "Self cup
> products…"; arXiv:0806.3583 is Diaconis–Fulman "Carries, shuffling, and an amazing matrix" (Amer. Math. Monthly 2009);
> arXiv:math/0401215 is Ford "On Bombieri's asymptotic sieve"; arXiv:2302.11331 is Merikoski "On Gaussian primes in sparse
> sets", not the n²+1 paper (arXiv:1908.08816); GMPP26's title is "Primes and the Möbius function over quadratic
> polynomials"; Delange 1959 is in Bull. Sci. Math. The A15/A19 readings themselves read the right arXiv ids; only the
> titles we attached were wrong. **Found by:** bibliography verification against Crossref/zbMATH/arXiv
> (`paper-map/data/refs-verification.md`). **Applied:** yes (paper-map refs.tex; LITERATURE Mer23/Mer25). Rule (rule 6
> extended to references): no bibliographic field from memory.

> **B27.** (8 Dec 2026; paper-map revision at fc58591) The revision introduced three false statements and a silent layout
> bug: (i) every takeaway box (including the label legend) was missing from the PDF — `\colorbox{soft}\bgroup…\egroup`
> passes one token; (ii) "among any admissible k shifts, at least two give primes" (for k = 2 that is the twin prime
> conjecture; correct: for every sufficiently large k); (iii) "the fake's zeros all lie on the imaginary axis [num]": only
> inside |z| < 1.95 (16 of 22 sit on the ring near |z| = 2), inherited from a wrong premise in the first reading's C8;
> (iv) the joint-law route drawn as a theorem arrow. Plus: `parity_barrier_twins` also assumes the conjecture; Murty–Vatwani
> misstated; "level 1" wording; KNOWLEDGE §0b item 0 said "odd" component where "even" is right. **Found by:** second fresh
> reading (`reviews/2026-12-08-paper-map-second-e980105.md`). **Applied:** yes. Rule: proof-read the *PDF text*
> (`pdftotext`), not only the source, after every layout change.

> **B28.** (8 Dec 2026; `Barrier.lean`, `Spectrum.lean`, paper-map, MAP, KNOWLEDGE) The formal parity-barrier theorems
> `parity_barrier_primes`, `parity_barrier_twins`, `twin_detector_refutes` are true for a trivial reason: "detects" meant
> unbounded mass, which the sparse weight 1/p on primes achieves with negligible Type-I data, so the λ/Chowla hypotheses
> do no work (the checker proved the prime version without its hypothesis in Lean). `PairTypeIEquiv` bounded d₁, d₂
> separately, so `hyp_chowla_typeI θ` is false for θ ≥ 1/2. `gap2Gen_odd` was a tautology about `jointGen`. The paper,
> MAP and KNOWLEDGE cited them as "the barrier is a Lean theorem". **Replacement:** `BarrierDense.lean` — detection at
> positive density (x/log x, resp. x/log²x), weights 0 ≤ a ≤ 2, pair moduli d₁d₂ ≤ x^θ; theorems
> `parity_barrier_primes_dense`, `parity_barrier_twins_dense`, `twin_detector_refutes_dense`; `gap2Gen` defined and
> `gap2Gen_eq`, `gap2Gen_odd'` proved. That the new hypotheses are *necessary* is not proved. **Found by:** independent
> Lean statement check (`reviews/2026-12-08-lean-statement-check-1a2910d.md`). **Applied:** yes. Rule: a "barrier"
> theorem must be checked against the cheapest counterexample class (sparse, degenerate, bounded) before it is cited.

> **B29.** (9 Dec 2026; A16 line ~117, the A23 brief, ROADMAP §2.33) Lü–Wang–Wu's dependency was named as OpenAI's
> "Ordinary two-point correlations of multiplicative functions"; it is OpenAI's "The Poisson–Dirichlet law for prime
> predecessors" (their ref. [17]), public at github.com/openai/math. LWW import no unproved lemma from it. **Found by:**
> A23. **Applied:** recorded here (A16 is not rewritten).

> **B30.** (9 Dec 2026; ROADMAP §2.33) Two statements of the bridge analysis were wrong: (i) "a bulk method whose
> exceptional set has density o((log x)^{−1})" — no window can achieve this, since the exceptional set always contains the
> twins and the rough p + 2 (density ≥ c/log x); the requirement is sign information *on* that set; (ii) "at θ = ½ the
> second Murty–Vatwani hypothesis is Bombieri–Vinogradov" — it is EH for Λ at x^{1/2}(log x)^C, slightly beyond BV. Also
> "the window top cannot exceed exp((log x)^{1/2})" is a method limit ((log Q)² ≲ log x), not a necessity. **Found by:**
> A24. **Applied:** yes.

> **B31.** (9 Dec 2026; paper-joint-barrier/note.md rev. 1, A26 §2.2, paper-joint-barrier/STATUS.md) Rev. 1 presented the
> "two-scale compensation" (second scale y₂ = exp((log x)^{2/3})) as the essential new step and said the parity defect
> "hides in (y₂, y₁]". The second scale is unnecessary: compensating with −βλ(n) on all non-y₁-rough n keeps R(ν)
> (λ has small sums on multiples of d, by the PNT) and cancels the Möbius main term with β = V(y₁)/(6/π² − V(y₁)).
> The localisation of the defect in (y₂, y₁] was an artefact of the construction. Also: (iii) had the constant 2 where
> 2 + 4α is right; Σ X_j < 2x, not ≤ x; the FL citation "Opera de Cribro Lemma 6.3 / Cor. 6.10" was unverified and has
> been dropped. **Found by:** adversarial reading 2026-12-09 (G2, G4, expository items), re-derived in session.
> **Applied:** yes (note.md rev. 2, one-scale). Not a mathematical error in the theorem: rev. 1's proof was correct.

> **B32.** (9 Dec 2026; paper-joint-barrier/note.md rev. 3, §6.2–§7) Several errors in rev. 3:
> 1. The credit paragraph quoted "S₁ ∼ x ⟺ Σ μ1_R a_n = o(x/log x)" for x^α-rough R. This is false: for a ≡ 1 and
>    α > ½ the sum is ∼ −x/log x. The correct form compares with a ≡ 1. Tao's blog sentence has the same shape for
>    Λ(n+2) and should not be quoted without the subtraction.
> 2. §6.3 said the parity information "has to reach moduli x^α" and "below x^{o(1)} it is invisible". Only the two
>    bounds x^{1/(6(log log x)²)} (no) and fixed x^α (yes) are proved; the window between them is open.
> 3. §6.3 claimed, without proof, that the construction can be "pushed toward x^{c logloglog x/loglog x}". With
>    fixed c this saves only a fixed power of log x.
> 4. §6.3 carried the rows over to a_n = Λ(n−2) without proof, which changes the object (rule 9).
> 5. Ford's own p. 4 remark (Hooley's condition holds for his Theorem 1 sequences for α < 1 − ν; the case α + ν > 1 is
>    open) was missing.
> 6. §7.1 said rev. 2's rough-cancellation question "restates S₁ ∼ x". Read as plain cancellation, it actually forces
>    S₁ = o(x).
>
> Also fixed: the upper sandwich in Step 3 at the faces of Tao's ordered simplex (repaired by a trivial bound on the
> boundary layer, using a_n ≤ 2); citing an unverifiable text [A] (dropped); and expository items.
>
> **Found by:** second adversarial reading, 2026-12-09, re-derived in session. **Applied:** yes, in main.tex rev. 4.
> note.md is marked superseded.

> **B33.** (9 Dec 2026; paper-joint-barrier/main.tex rev. 5) Corrections:
> - (i) The window was stated as "1 ≪ u ≪ log log x/log log log x". That relied on an extension of Theorem A′ which
>   has not been written out; the proved window is u → ∞ with u < 7 log log x.
> - (ii) Tao's Remark 4 was cited for "no uniformity in r"; it says something else (fixed level 1 − c), and the
>   "would need" claim was unproved.
> - (iii) Corollary 1 cited Ford's Theorem 2 for the bound 0 ≤ b_n ≤ 2 and the normalisation; both come from his §2,
>   (2.3)–(2.4).
> - (iv) Ford's p. 4 remark was relayed without noting that, as printed, it conflicts with (1.5) at d = 1.
>
> Gaps closed:
> - Step 3: the layer bound now uses the a ≡ 1 asymptotic on Jordan-measurable sets, and the mismatch set lies in the
>   layer; the case r = 1 is handled by partial summation; Θ ≥ 1 suffices.
> - The j₀ conditions for Theorem A′.
> - The title, which now names Bombieri's regime.
>
> **Found by:** third adversarial reading (G1–G8, E1–E7) and an outside review by Gemini (checked in session; its
> "Θ ≥ u" and "missing X" points referred to older builds). **Applied:** yes, rev. 6.

> **B34.** (9 Dec 2026; paper-joint-barrier/main.tex rev. 7) Corrections:
> - **(i) Window framing.** The paper said the window "is only well posed once the errors in R(ν) are quantified" and
>   that "R(ν) in its qualitative form cannot give" a sequence-independent threshold. Neither is proved. The obstacle
>   for the construction is that R(ν) demands every power of log x, quantified or not.
> - **(ii) "This construction cannot go further."** The claim rested on an example with σ < 1, which says nothing at
>   σ ≍ u → ∞. No lower bound for the Type I errors is proved.
> - **(iii) Proposition B′, monotonisation.** The proof took a maximum over a continuum of U′; it now uses integer U.
> - **(iv) Proposition B′, the "bounded u" case.** An oscillating u was not covered; this is now handled by the
>   monotonicity of H in D.
> - **(v) Heuristic remark.** It was worded more strongly than the evidence and is now posed as a question.
>
> **Found by:** adversarial reading of the window subsection (I1, W1, P1, P2, H1–H3), re-derived in session.
> **Applied:** yes, rev. 8.

> **B35.** (9 Dec 2026; paper-S2/main.tex step (e)) The Hankel truncation bound carried the constant 1/(2π)·e^{π|Im z|}.
> It came from a secondary quotation of Lau–Wu Lemma 5 that was never checked against the exact tail
> (sin πz/π)∫_X^∞ t^{−z}e^{−t}dt; the correct constant is 1/π. The conclusion O(e^{−X/2}) is unaffected. Also: step
> (b) stated the singularities in Re s > −1/2, which would need RH-strength input; it is now restricted to the region
> right of the contour. **Found by:** adversarial reading 2026-12-09 (F1, G1). **Applied:** yes.

> **B36.** (10 Dec 2026; paper-map, after the assessment `reviews/2026-12-10-paper-map-assessment-81a66f2.md` and the literature
> round A29) Statements in the map paper that were wrong or overstated:
> 1. **Fig. "routes".** It drew an arrow from balanced Selmer parity over E_{p+1} to twin primes. That statement is
>    cancellation of Σλ(p+2) and gives only K1, hence K0 and K0′.
> 2. **"The core, under three names".** Item 3 (λ along k² − 1 at the edge) was the twin problem restated, not a
>    formulation of a missing input. "Equivalently, Selmer…" was unfounded. The section now gives two formulations,
>    (B) and Murty–Vatwani, without claiming any implication between them.
> 3. **Murty–Vatwani's hypotheses were stated inconsistently.** "EH" in the figures versus "with Bombieri–Vinogradov
>    this asks for level slightly above √x". The correct form is primes to level x^θ plus Λμ(·+2) to level x^{1−θ};
>    at θ = ½ the primes are needed slightly beyond BV.
> 4. **"A pattern".** It said every aggregated linear statistic is shared by a fake and that the only estimable
>    nonlinear statistics are Gowers norms. Type II bounds over arbitrary coefficients distinguish fakes and break
>    parity, so the paragraph is rewritten.
> 5. **"Theorem under Chowla".** The hypothesis is Chowla *in progressions* to level √x, an EH-type strengthening.
>
> Out of date:
> - Ordinary two-point Chowla, μ(p − 1) = +1 i.o., and the exclusion of Landau–Siegel zeros are now claimed (OpenAI
>   manuscripts 2026; Banks, Kerr). They are added with the new [preprint] label.
> - Pintz 2010 → Indag. Math. 2015; GGPY → IMRN; GS24 accepted in Acta Math.
>
> **Rejected finding:** the assessor's claim that `hyp_liouville_typeI` at θ > ½ is "EH for λ". The definition uses
> multiples of d only (residue 0). There Σ_{d|n} λ(n) = λ(d)L(x/d), and the PNT gives every level θ < 1
> unconditionally.
>
> **Found by:** assessment and A29, both re-checked in session (OpenAI collection CONTENTS.md, sha256 360b1182…; arXiv
> abstracts of Banks and Kerr). **Applied:** paper-map, step 1.

> **B37.** (10 Dec 2026; paper-map §6.4 and Fig. ladder, App. B; lean/STATUS; Cracks.lean docstring; since 8 Dec)
> The text said "Chen's theorem gives Ω(p+2) ≤ 2 i.o., so K0 or K0′ holds, without deciding which". The disjunction
> K0 ∨ K0′ is **trivial**: there are infinitely many primes and λ(p+2) = ±1 for each, so one sign occurs i.o. The Lean
> theorem `chen_imp_K0_or_K0'` is true but its hypothesis is idle. What Chen actually gives is "twins i.o. or
> p+2 = q₁q₂ i.o.". New Lean theorems: `K0_or_K0'` (no hypothesis) and `chen_imp_prime_or_semiprime`. The same
> referee also found: a solid Selmer → K1 arrow (now dashed, an outline, with the family defined); "only Siegel zeros
> or function fields reach the cell" (it ignored the open hypotheses); inconsistent labels for the companion-paper
> results; σ(m) − m − 1 < √m failing at m = 1; and several heuristics written as necessities. **Found by:** fresh
> referee of paper-map at 18f6b19 (`reviews/2026-12-10-paper-map-referee-18f6b19.md`). **Applied:** yes.

> **B38.** (11 Dec 2026; paper-map at 754e8b3) The final pre-release referee found overstatements, all fixed:
> - (a) "known global cancellation of μ(p+2)": it is only claimed, in 2026 preprints;
> - (b) necessity claims "the twisted level would have to be ≈ √x", "cannot reach twins" and "needed unconditionally",
>   where only sufficiency (ν + α > 1) is argued;
> - (c) the twin-barrier label listed twin density as a hypothesis, where the prose describes its refutation;
> - (d) "behind all of these stand MR16" included a 1993 result;
> - (e) "no map respects addition and multiplication": the identity does;
> - (f) a garbled H-range;
> - (g) Ford–Maynard and Helfgott labels inconsistent;
> - (h) the twisted criterion labelled [heur] / "sum to 1" in the tables, but [here] / "exceeds 1" in the text;
> - (i) the Chen label lacked its hypothesis;
> - (j) the AI disclosure did not name Gemini's argument;
> - (k) the [here] definition contradicted the Zenodo companion paper.
>
> Uncited bibliography entries were removed (FIw97) or cited again (Mer23). Mirsky, Davenport, Green–Tao and Buium
> were added, verified via Crossref. **Found by:** `reviews/2026-12-11-paper-map-final-754e8b3.md`. **Applied:** yes;
> map version 1.

> **B39.** (11 Dec 2026; paper-pintz-maynard "Formal verification" at 40d8065, lean/STATUS) The section claimed Lean
> verifies Theorem B. The Lean theorem then proved only an intermediate step: no "d even", Ω odd instead of a fixed
> odd b, no dichotomy. It also presented the weighted-positivity hypothesis as a smaller input, when it is logically
> equivalent to the criterion (w is arbitrary). Two smaller points: `hyp_pintzMaynard` lacked r ∉ H, and the r = 13
> and odd-shift clauses of Theorem A were not formalised. **Found by:** Lean statement check
> (`reviews/2026-12-11-lean-statement-check-PintzMaynard-f279c52.md`). **Applied:** `theoremB_printed_of_hyp`,
> `theoremB'_of_hyp`, `shifts_ne_zero`, `theoremA''13_of_hyp` and `theoremA'odd_of_hyp` added; the paper section was
> reworded to say exactly what Lean certifies.

> **B40.** (12 Dec 2026; paper-map at bc645a0) Three false statements:
> - (a) frontier item 5 said no map ℤ → F_q[T] sends primes to irreducibles with (φ(n+2))′ = (φ(n))′. That is false
>   without the hypothesis φ(1)′ = 0 (counterexample φ(n) = T + (n mod p)). The Lean theorem `no_pellet_encoding`
>   carries the hypothesis; the text dropped it.
> - (b) §6.2 last paragraph cited "the third bullet above" for a statement that is the second bullet.
> - (c) Table 1 row 1 gave the trivial "K0 or K0′" as furthest rung; it should be K1 (hence K0 and K0′).
>
> The gaps were also fixed:
> - (G1/G2) "12 is optimal within that method" had no argument, and its CRT-coherent sentence was backwards. It now
>   gives the reason: the 5-tuple diameter, M_4 ≤ (4/3) log 4 by P8b Cor 6.4, and the λ-term beyond ½ for the
>   enlarged supports, with the scripts named. It also says what Zhang-type and spectral methods reach.
> - (G3) Sawin–Shusterman's levels now carry theorem numbers (Thm 6.3, Cor 5.3, Cor 6.1) and a script
>   (`scripts/ss_levels.py`), and the reading is labelled [heur].
> - (G4) The twin-density model b_n and the Type I estimate are stated in the text.
> - (G5) The abstract no longer calls the fixed-level half ours; the hyperbola theorem states its main term; the
>   phrase "prime case of the case" is fixed.
> - (G6) Pan is marked as not read; HL20 is marked as a preprint.
> - (G7) Appendix B gains the Derivations names and states the statement-check status honestly.
> - (G8) FM24 is labelled [preprint] throughout; the Chebotarev remark is cut; the [Lean] label for p-derivations is
>   restricted to p = 2; the conflicting log-saving phrase is removed.
>
> **Found by:** `reviews/2026-12-11-paper-map-v2-referee-bc645a0.md`. **Applied:** yes; map version 2.
