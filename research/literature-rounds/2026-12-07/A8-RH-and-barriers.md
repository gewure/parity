# A8 — The claimed RH proof, consequences of RH/GRH for prime pairs, and "cannot be proven" barriers

Literature round 2026-12-07. Status tags:
- **read (model) p./§**: the agent extracted the PDF text itself (`pdftotext`) and read the cited passage.
- **read† (via summariser)**: the web page was read through a fetch tool that summarises. Quotes are short, and details may be lossy.
- **abstract only**: only the arXiv abstract page was read.
- **memory — unverified**: not opened this round.

Scratch copies of the PDFs that were read are in `/tmp/claude-1000/s/969581083879/scratchpad/src/`. These are temporary and may be deleted.

---

## Short answers

**Q1 (the RH claim).**
- **The claim exists.** On 2026-11-20 Levent Alpöge, who works at Anthropic, announced in a 4-page note, alpo.ge/remark.pdf, that "working with Claude" he had found a proof of RH and of GRH for Dirichlet L-functions. He released it only as a Lean 4 archive: 175,187 files, about 17 million lines.
  - There is **no arXiv paper by Alpöge** and **no natural-language proof**.
  - He writes: "I decided to only present Lean."
- **Shorter Lean proof.** On 2026-11-25 Luke Sernau and Anthropic colleagues released a shorter Lean proof of the same five theorems: github.com/lsernau/grh-lean, Lean v4.35.0, Mathlib 56a00585, about 76k lines (compact edition) or 300k lines (readable edition).
- **Lean community certification.** On 2026-11-21 the Lean FRO and the Mathlib Initiative published a joint statement: "We hereby certify that both the statement and the proof of the Riemann Hypothesis are correct." It covers Mathlib's `RiemannHypothesis` and was checked by:
  - the Lean kernel, `con-leche`, `con-ron` and other kernels;
  - `comparator` for statement matching.

  The statement mentions only RH. GRH for Dirichlet L-functions was checked separately:
  - Sutherland (MIT) checked it.
  - Rubinstein (Waterloo) ran `lake comparator --paranoid` with six kernels, unsandboxed; Sutherland's sandboxed runs reached the same verdict.
- **Not yet refereed or understood by humans.**
  - The grh-lean README: no mathematician has read the proof through, and no paper accompanies it.
  - The Naskręcki dashboard: "not yet refereed by a human".
  - The guide to the original proof (265 pp.) still treats the main inequality (M) as reduced to 13 hypotheses.
  - Askianakis (arXiv:2612.00887) traces 58 proof steps to prior techniques.
- **What is formally established.**
  - Proved: ζ, and Dirichlet L(s,χ) for every modulus N and every χ.
  - **Not covered:** Dedekind zeta functions, Hecke L-functions and automorphic L-functions (per the scope of Sutherland's record, as reported by TNW).
  - The announcement says "the Extended Riemann Hypothesis too" is expected "with more time". That is **not claimed as proved**.

  So "GRH" in this repository should mean **GRH for Dirichlet L-functions** only.

**Q2 (RH/GRH ⇒ twin-prime-type statements).**
- **(a) Goldston–Montgomery (1987).** Assume RH. Then Montgomery's F(α) ~ 1, uniformly on ranges of α ≥ 1, is **equivalent** to the second moment ∫₁^X (ψ(x+h)−ψ(x)−h)² dx ~ hX log(X/h) on corresponding ranges of h. In particular, SPC (F(α) = 1+o(1) for 1 ≤ α ≤ M) is equivalent to that second moment for 1 ≤ h ≤ X^{1−ε}.
- **(b) What feeds pair correlation.**
  - Hardy–Littlewood for prime pairs with error O(N^{1/2+ε}), uniform in k, implies the variance in the range h ≤ X^{1/2−ε}, and hence SPC for 1 ≤ α < 2.
  - Montgomery–Soundararajan: k-tuples with uniform square-root error imply all moments of ψ(x+H)−ψ(x) for log N ≤ H ≤ N^{1/K}, and Gaussian behaviour.
  - Chan: under RH, the moment conjecture is equivalent to Gaussian moments of Σcos(γ log x).

  These implications run from **twin-prime-type input to zero statistics**. The converse only reaches **variances**, which are averages over h weighted like Σ_{h≤H}(H−h)·Σ_nΛ(n)Λ(n+h). It never reaches individual h.

  Keating–Smith (2019) give a formal/heuristic (not rigorous) Fourier inversion. It says pair correlation *with all lower-order terms* "is equivalent" to Hardy–Littlewood.
- **(c) Fixed h, or h averaged over H < x^{8/33}.** No source found proves anything for a fixed h under RH or GRH.
  - Unconditional almost-all-h results: Mikawa / Perelli–Pintz for H ≥ x^{1/3+ε}; Matomäki–Radziwiłł–Tao for H ≥ x^{8/33+ε}.
  - MRT note that their method "certainly cannot work for H slower than log X even if one assumes … GLH, GRH or EH". They also say "one can do much better … if one assumes … GRH", but defer this to "another occasion". **No published GRH-conditional almost-all-h result for Λ(n)Λ(n+h) with H < x^{8/33} was found.**
  - What RH does give, by our own elementary derivation (not from a source): the **full** average Σ_{h≤H}Σ_{n≤x}Λ(n)Λ(n+h) ~ Hx for H ≥ (log x)^{3+ε}. This is the Λ-weighted first moment of ψ(n+H)−ψ(n). It uses Cauchy–Schwarz with Selberg's RH variance bound. It carries no information on individual h or on S(h).
- **(d) Bogomolny–Keating (1995–96).** These heuristic (physics-style) papers derive the n-point correlations of zeros, including lower-order terms, *from* Hardy–Littlewood k-tuple conjectures. They prove nothing rigorous in either direction. Conrey–Keating (2016) show rigorously that the ratios conjecture and an arithmetic correlation conjecture "imply the same result". That is a consistency statement, not an implication to twin primes.

**Q3 ("it cannot be proven").**
- **(a) Independence.** No literature shows or seriously argues that the twin prime conjecture is independent of PA or ZFC. Berarducci–Fornasiero–Hamkins (arXiv:2110.08640) build a Π₂ sentence F such that ZF proves "F ↔ TPC" and ZF proves "F is independent of PA". The authors themselves say that concluding TPC is independent of PA "would be cheating", because F is an unnatural formalisation. There is no known technique for proving independence of natural Π₂ number-theoretic statements.
- **(b) Method barriers that exist as theorems or rigorous constructions.**
  - **Selberg's parity example** (a_n = 1+λ(n)): a rigorous construction once Type-I equidistribution of λ is known. Tao's formulation is explicitly a heuristic "principle", not a theorem.
  - **Ford (2005):** Bombieri's asymptotic sieve needs level R(ν) for *all* ν < 1. A level ν < 1 for any fixed ν is not enough.
  - **Ford–Maynard (arXiv:2407.14368):** sharp necessary-and-sufficient criteria for Type I/II ranges. Thm 2.1: for every γ < 1 there is ν₀(γ) > 0 such that Type II range ν ≤ ν₀ allows a sequence with no primes.
  - **Polymath8b:** "two of n+h₁, n+h₂, n+h₃ prime" under GEH is the best possible "from purely sieve-theoretic considerations" (parity).
  - **Granville–Koukoulopoulos–Maynard:** smoothed Möbius sieve weights behave as intended only up to a moment threshold. This is a limitation on weights, not a parity theorem.

  No theorem rules out all "analytic" methods.
- **(c) Formalisation.** No proof-assistant formalisation of a parity-barrier theorem was found in the literature or on Lean Zulip. Zulip only has Selberg upper-bound-sieve formalisation threads. The repository's own `research/lean/Parity/Parity/Barrier.lean` seems to be the only one we know of; this is a negative search result, not a proof of absence.
- **(d) Complexity.**
  - Green (2011/12): Möbius is asymptotically uncorrelated with AC⁰ functions of the binary digits.
  - Sarnak's broader conjecture (every polynomial-time computable function is Möbius-pseudorandom) is open, per Kalai–Kumar–Volk (arXiv:2611.21201, Nov 2026), who prove algebraic-circuit cases.
  - **No "natural proofs"-style barrier for analytic number theory was found** in any source.

---

## Sources

### Q1 — the RH claim

**[1] L. Alpöge, untitled announcement note ("Remark"), 4 pp., 2026-11-20.** https://alpo.ge/remark.pdf. Lean archive: https://alpo.ge/lean.tar.gz.part01 … part14.
- **Claim.** "I believe I have, working with Claude, discovered a proof of the Riemann Hypothesis. In fact, the method easily extends much further, resolving the so-called Generalized Riemann Hypothesis, and I expect, with more time, the Extended Riemann Hypothesis too. Claude and I have also formalized the arguments without assumptions."
- **Lean only.** "It being obviously inappropriate to attempt to post some massive unreadable travesty of 'slop', I decided to only present Lean."
- **Method keywords.** These come from a timeline that Alpöge says is partly paraphrased "slop" summary: Stepanov-type multiplicity argument; iterated theta lifts between definite unitary groups, with chain length about √X; GGP/Bessel periods (Rallis seesaw); Bost slope inequality; Iwasawa tower; a "significant weakening of Vandiver"; relative trace formula; Guinand–Weil explicit formula. The timeline is dated 10/6/26–11/16/26 and ends "GRH".
- **Status:** read (model), full text (pp. 1–4, via pdftotext).

**[2] Lean FRO and Mathlib Initiative, joint statement, 2026-11-21.** https://leanprover-community.github.io/blog/posts/riemann-hypothesis/
- **Text.** "We hereby certify that both the statement and the proof of the Riemann Hypothesis are correct." Also: "We have full confidence that Alpöge's proof of the Riemann Hypothesis is correct."
- **Checks.**
  - The statement is Mathlib's `RiemannHypothesis`, "carefully vetted by experts in Lean and number theory".
  - The library compiles, and dozens of people reproduced the same proof export.
  - `comparator` and `con-leche --compare` confirm the statement match.
  - Several kernels accepted the proof. `con-leche`/`con-ron` come with a formal proof, relative to set theory, that they cannot accept a false proof.
- **Scope.** RH only. GRH is not mentioned in the text. The statement asks the community to "help explain the new ideas".
- **Status:** read† (via summariser).

**[3] M. Rubinstein, "Alpöge/Claude proof of the Generalized Riemann Hypothesis" (verification page, Waterloo).** https://www.math.uwaterloo.ca/~mrubinst/alpoge_claude_grh/
- **Original proof** (2026-11-21):
  - all 175,187 modules compiled;
  - the five theorems depend only on `propext`, `Classical.choice`, `Quot.sound`;
  - kernel replay accepted all modules;
  - nanoda checked 1,484,729 declarations.
- **Shortened proof** (2026-11-26): 794 modules; `lake comparator --paranoid` accepted it with six kernels. This run was not sandboxed; Sutherland's sandboxed runs reached the same verdict.
- **Expository guides:**
  - The outline (v1.5, 27 Nov, 45 pp.) "state[s] Theorems A, B, and C without proving them; they rest on the formal proof".
  - The guide to the original proof (v2, 22 Nov, 265 pp.) "still treats the main inequality (M) as unproved and reduces it to thirteen numbered hypotheses".
- **Status:** read† (via summariser).

**[4] L. Sernau et al. (Anthropic), grh-lean.** https://github.com/lsernau/grh-lean
- Lean v4.35.0, Mathlib commit 56a00585.
- Proves RH and GRH for Dirichlet L-functions (five theorems), in two editions.
- Uses only the three standard axioms.
- README: "Research artifact. Not maintained". Machine checks only. No mathematician has read it through, and no paper accompanies it.
- **Status:** read† (via summariser).

**[5] B. Naskręcki, riemann-rev status dashboard.** https://github.com/nasqret/riemann-rev and https://nasqret.github.io/riemann-rev/ (edition 40, 2026-12-05).
- **Lists the five Lean theorems.**
  - `riemannHypothesis : RiemannHypothesis` (Mathlib).
  - `riemannZeta_eq_zero_re : RiemannZetaZerosOnLine`.
  - `LFunction_ne_zero_of_half_lt_re : DirichletLNonvanishingRightOfHalf`.
  - `LFunction_eq_zero_re : DirichletLZerosOnLine`.
  - `LFunction_eq_zero_re_of_isPrimitive : PrimitiveDirichletLZerosOnLine`.
  - Their definitions, as quoted by the dashboard: for all N ≠ 0, every χ mod N, and s with ½ < Re s with (χ ≠ 1 ∨ s ≠ 1), `DirichletCharacter.LFunction χ s ≠ 0`; and zeros in 0 < Re s < 1 have Re s = ½.
- **Lists the checkers:** Sutherland, DeDeo, Arledge, Teżewski, McCarthy.
- **Open items:**
  - Several proof-map components are marked only "Partly checked" or "Source-read".
  - The dashboard notes that the Ferrero–Washington theorem is central to the route but is cited in neither edition of the condensed proof.
- **Explicitly** "does not settle whether the proof is correct" (meaning human understanding). The mathematics is "not yet refereed".
- **Status:** read† (via summariser).

**[6] L. Askianakis, "Recombining earlier mathematics in an AI-assisted proof: The Alpöge-Claude Lean proof of the Riemann hypothesis".** arXiv:2612.00887, 2026-12-01.
- Of 58 steps examined, every one uses at least one technique documented before the proof appeared.
- In 48 steps an earlier argument performs the complete inference.
- An end-to-end reconstruction from prior work "remains conditional on a shared weighted prime-power estimate".
- **Status:** abstract only.

**[7] Hexagon preprint 2611.01087v1, "Reading Alpöge's proof of the Riemann hypothesis".** https://hexagonmath.org/2611.01087v1, 2026-11-25/26.
- AI-assisted exposition. Only a conditional reduction is Lean-checked by its authors. It is "Primarily AI-generated".
- **Status:** read† (via summariser).

**[8] Press coverage.**
- **Scientific American, 2026-11-20 (updated 11-21).**
  - Sutherland: "This is indeed an historic moment".
  - Pasten: "If the proof is correct and understood, this completes a dictionary between different branches of math".
  - Pagano: conditional praise.
  - Status: read† (via summariser).
- **The Next Web, 2026-11-23.** Status: read† (via summariser).
- **Nature news d41586-026-03812-7.** Paywall redirect, not read. A search-engine snippet attributes to Granville the criticism that the document is "garbled" and that a clearer write-up should have come first. It attributes to Maynard: "I suspect that the proof will turn out to be correct". Status: search snippet only — unverified.

### Q2 — RH/GRH and prime pairs

**[9] D. A. Goldston, "Notes on pair correlation of zeros and prime numbers".** arXiv:math/0412313 (Newton Institute lectures 2004; in *Recent Perspectives in Random Matrix Theory and Number Theory*, LMS LN 322).
- **Thm 1 (Montgomery; assumes RH).** F(α) = α + o(1) + (1+o(1))T^{−2α} log T for 0 ≤ α ≤ 1 (§4).
- **§6.** Hardy–Littlewood (6.3) for prime pairs: Σ_{n≤N}Λ(n)Λ(n+k) = S(k)N + O(N^{1/2+ε}) uniformly for 0 < k ≤ N. This is what Montgomery's heuristic for SPC needs. SPC is F(α) = 1+o(1) for 1 ≤ α ≤ M. Bolanz's 1987 thesis proves "(6.3) ⇒ SPC for 1 ≤ α ≤ 2−ε".
- **Thm 4 (assumes RH).** SPC ⇒ PCC and the simple-zeros conjecture.
- **§7.** Gallagher–Mueller: assuming RH and a pair-correlation density, ψ(x) = x + o(x^{1/2}(log x)²).
- **§8.** Heath-Brown, assuming RH and F(α) ~ 1 near α = 1: liminf (p_{n+1}−p_n)/log p_n = 0. Small gaps *between primes*, not twins.
- **§9, Thm 7 (Goldston–Montgomery 1987; assumes RH).**
  - Statement: (9.1) ∫₁^X(ψ((1+δ)x)−ψ(x)−δx)² dx ~ ½δX² log(1/δ) uniformly for X^{−B₂} ≤ δ ≤ X^{−B₁}, *provided* F(x,T) ~ (T/2π) log T for X^{B₁}(log x)^{−3} ≤ T ≤ X^{B₂}(log x)³.
  - The converse also holds.
  - "In particular, one can prove on RH that SPC is equivalent to (9.3)": ∫₁^X (ψ(x+h)−ψ(x)−h)² dx ~ hX log(X/h) for 1 ≤ h ≤ X^{1−ε}.
  - Also: "(6.3) implies (9.1) and (9.3) in the ranges X^{−1} ≤ δ ≤ X^{−1/2−ε} and 1 ≤ h ≤ X^{1/2−ε}".
- **Status:** read (model) pp. 9–19, §§4, 6–9.

**[10] D. A. Goldston and H. L. Montgomery, "Pair correlation of zeros and primes in short intervals".** In *Analytic Number Theory and Diophantine Problems* (Stillwater 1984), Progr. Math. 70, Birkhäuser 1987, 183–203.
- **Statement:** as in [9], Thm 7.
- **Status:** primary not opened; statement via [9] (read) — memory — unverified for the bibliographic details.

**[11] H. L. Montgomery and K. Soundararajan, "Primes in short intervals".** arXiv:math/0409258; Comm. Math. Phys. 252 (2004) 589–617 (DOI 10.1007/s00220-004-1222-4).
- **Thm 2 (unconditional).** R_k(h) = μ_k(−h log h + Ah)^{k/2} + O(h^{k/2−1/(7k)+ε}). This sharpens Gallagher's singular-series average to Σ_{d distinct ≤ h} S(D) = h^k − (k choose 2) h^{k−1} log h + ….
- **Thm 3 (conditional).** *Assume* the k-tuple error E_k(x;D) ≪ N^{1/2+ε} uniformly for k ≤ K and d_i ≤ H. Then M_K(N;H) = μ_K H^{K/2} ∫(log x/H + B)^{K/2} dx + error, for log N ≤ H ≤ N^{1/K}. For k = 1 the hypothesis is RH.
- **Cor. 1.** Gaussian distribution of ψ(n+H)−ψ(n)−H for H/log N → ∞ and log H/log N → 0, under the hypothesis for all K.
- **Conjectures 1–2:** moments and normality for (log N)^{1+δ} ≤ H ≤ N^{1−δ}.
- **p. 6** restates Goldston–Montgomery (assuming RH, F(α) ~ 1 is equivalent to K = 2). It also cites Chan: assuming RH, Conjecture 1 is equivalent to (22), Gaussian moments of Σ_{γ≤T} cos(γ log x).
- **Status:** read (model) pp. 1–7.

**[12] P. X. Gallagher, "On the distribution of primes in short intervals".** Mathematika 23 (1976).
- **Statement:** Hardy–Littlewood k-tuples (no error term needed) ⇒ Poisson distribution of primes in intervals of length λ log x. Uses Σ S(D) ~ h^k.
- **Status:** via [11] p. 1 (read); primary memory — unverified.

**[13] T. H. Chan.**
- **Papers:**
  - "More precise pair correlation of zeros and primes in short intervals", arXiv:math/0206292.
  - "More precise pair correlation conjecture", arXiv:math/0206293: a refined SPC under RH + TPC.
  - "Pair correlation of the zeros of the Riemann zeta function in longer ranges", arXiv:math/0305340.
- **Statement:** second-order terms in Goldston–Montgomery.
- **Status:** abstract only, via search snippets — treat as unverified.

**[14] K. Matomäki, M. Radziwiłł, T. Tao, "Correlations of the von Mangoldt and higher divisor functions I. Long shift ranges".** arXiv:1707.01315; Proc. LMS 118 (2019).
- **Main result (unconditional).** For almost all |h| ≤ H with X^{8/33+ε} ≤ H ≤ X^{1−ε}, Σ_{X<n≤2X}Λ(n)Λ(n+h) = S(h)X + O_A(X log^{−A}X).
- **p. 5.** (12) "is not known to hold for any single choice of h". Mikawa and Perelli–Pintz obtained H ≥ X^{1/3+ε}.
- **Footnote 4.** "the arguments in this paper certainly cannot work for H slower than log X even if one assumes … GLH, GRH or EH, as the h = 0 term would dominate".
- **p. 5.** "one can do much better than this if one assumes … GRH … We plan to discuss some of these conditional results in more detail on another occasion."
- **Status:** read (model) pp. 1–7, 21.

**[15] Matomäki–Radziwiłł–Tao, part II, "Divisor correlations in short ranges".** arXiv:1712.08840; Math. Ann.
- **Statement:** d_k·d_l and Λ·d_k correlations for almost all h ≤ (log X)^{10000 k log k}. Explicitly omits Λ·Λ: "we will have nothing new to say for these correlations".
- **Status:** read (model) pp. 1–2.

**[16] Our derivation — not from a source; check before use.**
- **Claim (assumes RH).** Σ_{n≤x}Λ(n)(ψ(n+H)−ψ(n)) = Hψ(x) + O(x H^{1/2}(log x)^{3/2}).
- **Derivation.** Cauchy–Schwarz combined with Selberg's RH bound Σ_{n≤x}(ψ(n+H)−ψ(n)−H)² ≪ Hx log²x, as cited in [9] §8 (Selberg [34]).
- **Consequence.** The full h-average of Λ(n)Λ(n+h) over 1 ≤ h ≤ H is asymptotic for H ≥ (log x)^{3+ε}. This is consistent with Σ_{h≤H}S(h) ~ H, but it says nothing about individual h. It is a *first moment*, and parity-insensitive in the sense that matters.
- **Status:** model derivation, unverified.

**[17] J. P. Keating and D. J. Smith, "Twin prime correlations from the pair correlation of Riemann zeros".** arXiv:1903.07057 (2019).
- **Statement.** "via a formal/heuristic Fourier inversion calculation … the Hardy–Littlewood twin prime conjecture is equivalent to an asymptotic formula for the two-point correlation function of Riemann zeros at a height E". This requires the Bogomolny–Keating formula *with lower-order terms*. The random-matrix limit alone gives only an averaged form (as in [10]).
- **Rigour:** not rigorous.
- **Status:** read (model) pp. 1–3.

**[18] B. Conrey and J. P. Keating, "Pair correlation and twin primes revisited".** arXiv:1604.06124; Proc. R. Soc. A 472 (2016).
- **Statement (rigorous, both conditional).** The 2-over-2 ratios conjecture and a conjecture on correlations of an arithmetic function "imply the same result". The introduction surveys the Montgomery, Goldston–Montgomery, Montgomery–Soundararajan and Bogomolny–Keating results.
- **Status:** read (model) pp. 1–2.

**[19] E. B. Bogomolny and J. P. Keating.**
- **Papers:**
  - "Random matrix theory and the Riemann zeros I", Nonlinearity 8 (1995) 1115–1131.
  - "… II: n-point correlations", Nonlinearity 9 (1996) 911–935.
  - "Gutzwiller's trace formula and spectral statistics: beyond the diagonal approximation", PRL 77 (1996) 1472–1475.
- **Statement.** Heuristic derivation of n-point correlations of zeros, with lower-order terms, from Hardy–Littlewood k-tuple conjectures.
- **Status:** citations verified via [17] and [18] (read). Content via those secondary sources; primaries not opened.

### Q3 — "it cannot be proven"

**[20] A. Berarducci, A. Fornasiero, J. D. Hamkins, "Is the twin prime conjecture independent of Peano Arithmetic?".** arXiv:2110.08640 (2021).
- **Statement.** They build a Π⁰₂ sentence F with: ZF ⊢ (F independent of PA), and ZF ⊢ (F ↔ TPC). The truth of F is presently undecidable in trusted metatheories.
- **Authors' caveat:** concluding TPC is independent of PA "would be cheating". F would remain PA-undecidable even if TPC had a PA proof.
- **Status:** abstract only, plus search snippet of the introduction.

**[21] T. Tao, "Open question: the parity problem in sieve theory".** Blog, 2007-06-05. https://terrytao.wordpress.com/2007/06/05/open-question-the-parity-problem-in-sieve-theory/
- **Statement.** The parity problem is stated as a heuristic principle ("Roughly speaking"). Selberg's 1+λ(n) weight shows that divisor-sum lower bounds on λ-constant sets are trivial, and upper bounds are off by a factor of 2.
- **Rigour.** Not formalised as a theorem. Tao lists the bypasses: Friedlander–Iwaniec, Heath-Brown cubic forms (norm forms), Heath-Brown's Siegel zero ⇒ twin primes (vacuous under GRH), and GPY / Green–Tao combinatorics.
- **Status:** read† (via summariser), first 100k chars.

**[22] Polymath (D.H.J.), "Variants of the Selberg sieve, and bounded intervals containing many primes".** arXiv:1407.4897; Res. Math. Sci. 1:12 (2014).
- **Results.** H₁ ≤ 246 unconditionally; H₁ ≤ 6 under GEH.
- **Parity claim.** Under GEH, two of n+h₁, n+h₂, n+h₃ are prime infinitely often for admissible triples, and this is "the best obtainable from purely sieve-theoretic considerations", by a Selberg parity argument.
- **Status:** abstract only.

**[23] K. Ford, "On Bombieri's asymptotic sieve".** arXiv:math/0401215; Trans. AMS 357 (2005) 1663–1674.
- **Statement.** Bombieri's asymptotic sieve gives asymptotics for Σa_nΛ_k(n), k ≥ 2, under best-possible distribution in APs. Ford constructs sequences showing that level R(ν) for a fixed ν < 1 does not suffice for any k.
- **Status:** abstract only. Bombieri's original (Symposia Math. / Mem. Accad. XL, 1976–77) and Friedlander–Iwaniec, Ann. SNS Pisa (4) 5 (1978) 719–756, were not opened. Their citations come from search: memory/snippet — unverified.

**[24] K. Ford and J. Maynard, "On the theory of prime-producing sieves".** arXiv:2407.14368 (2024).
- **Setup:** Type I range [0, 1−γ] and Type II range [θ, θ+ν] for w_n = a_n − b_n (§1, (I) and (II)).
- **Thm 2.1.** For all γ < 1 there is ν₀(γ) > 0 such that, if ν ≤ ν₀, there is a bounded non-negative (a_n) satisfying (I) and (II) with a_p = 0 for all primes. Hence C⁻ = 0. These are "the first examples (at least with γ ≥ 1/2 and ν > 0)" of this kind.
- **Thm 2.2.** Necessary and sufficient conditions (A1)–(A2) for an asymptotic.
- **Thms 2.3–2.4.** Discontinuities.
- **§1.** Restates Selberg's example (ν = 0) with a_n = 1+λ(n).
- **Scope.** One-variable primes only. The paper does not treat twin primes (prime pairs).
- **Status:** read (model) pp. 1–4.

**[25] A. Granville, D. Koukoulopoulos, J. Maynard, "Sieve weights and their smoothings".** arXiv:1606.06781; Ann. Sci. ÉNS.
- **Statement.** Asymptotic formulas for 2k-th moments of partially smoothed Möbius divisor sums. Beyond the threshold A = (1/2k)·C(2k,k) − 1, the moments are dominated by integers with many prime factors, "not the intention when designing sieve weights".
- **Status:** abstract only.

**[26] Lean Zulip threads on Selberg-sieve formalisation.**
- Threads: mathlib4, "Advice sought on formalizing Selberg sieve weight properties"; PrimeNumberTheorem+, "Formalizing Selberg Sieve Weights & Errors in Lean 4". See also the FLDutchmann/selberg-sieve4 repository.
- **Statement:** upper-bound sieve machinery only. No parity-barrier formalisation found.
- **Status:** search snippets only.

**[27] B. Green, "On (not) computing the Möbius function using bounded depth circuits".** arXiv:1103.4991; CPC (2012).
- **Statement.** Any f: {0,…,N−1} → {±1} computable by a bounded-depth (AC⁰) circuit from the binary digits has o(N) correlation with μ. Proof via Linial–Mansour–Nisan plus Katai / Harman–Katai.
- **Status:** abstract only.

**[28] G. Kalai, M. Kumar, B. L. Volk, "Möbius-pseudorandomness for algebraic circuits".** arXiv:2611.21201 (2026-11-16).
- **Proves:** Möbius-pseudorandomness for polynomials from circuits with few multiplication gates, polynomials with low-dimensional partial-derivative spaces, the determinant and the permanent.
- **Conjectures:** the general case for polynomial-size algebraic circuits.
- **Search snippet:** Sarnak's conjecture "every polynomial-time computable function is Möbius-pseudorandom" is described as open.
- **Status:** abstract only.

**[29] G. Kalai, blog post "Peter Sarnak is coming to town … Möbius randomness, computational complexity, and AI".** Combinatorics and More; syndicated via tagteam.harvard.edu.
- **Statement:** proposes complexity-theoretic Möbius-randomness conjectures (TC⁰, arithmetic AC⁰). Kalai's earlier "AC0 prime number conjecture" question motivated [27].
- **Status:** search snippet only (the page fetch failed) — unverified.

**[30] P. Pudlák, "Randomness, pseudorandomness and models of arithmetic".** arXiv:1210.4692.
- **Statement:** logic and models-of-arithmetic account of pseudorandomness. Whether it addresses primes or independence is not visible from the abstract.
- **Status:** abstract only.

**[31] Razborov–Rudich natural proofs (1997).**
- **Statement:** a barrier for circuit lower bounds, conditional on pseudorandom generators. No source connecting it to analytic number theory or twin primes was found.
- **Status:** memory — unverified (the search summary only).

---

## Statements we should not make

1. **"RH has been proved and checked by the Lean community."** The accurate wording: on 2026-11-21 the Lean FRO and the Mathlib Initiative *certified the Lean statement and the Lean proof of RH* [2]. GRH for **Dirichlet** L-functions has been machine-checked by several independent individuals [3, 4, 5]. Neither has been refereed or understood by humans as of 2026-12-05 [4, 5]. Call it "the machine-checked Alpöge–Claude proof" and use it as a hypothesis-discharge. Do not cite a "paper": there is none. Do not cite an arXiv id for Alpöge: there is none. 2612.00887 is Askianakis's analysis paper.
2. **"GRH is proved"** without qualification. Only Dirichlet L-functions are covered. Do not use GRH for Dedekind/Hecke zeta functions, for automorphic L-functions, or for ERH / the "Extended RH" that Alpöge only *expects*.
3. **"Under RH (or GRH), Σ_{n≤x}Λ(n)Λ(n+h) ~ S(h)x for any fixed h."** Unknown. Not even for almost all h ≤ H with H < x^{8/33} has a GRH-conditional result been published ([14] only announces that GRH "can do much better").
4. **"Pair correlation / GUE implies the twin prime conjecture."**
   - Rigorous equivalences (assuming RH) connect F(α) only to *second moments* of primes in short intervals [9, 10]. These are averages over h, insensitive to individual S(h).
   - The "HL ⇔ pair correlation" equivalence of [17] is heuristic and needs all lower-order terms.
   - Bogomolny–Keating is heuristic in the HL ⇒ zeros direction.
5. **"Montgomery's pair-correlation conjecture follows from RH."** Montgomery's theorem gives F(α) only for |α| ≤ 1. The range α ≥ 1 is SPC, which is an extra hypothesis.
6. **"RH removes the parity barrier", or "GRH gives level 1/2 beyond Bombieri–Vinogradov for sieve purposes."**
   - For sieve input on average over moduli, GRH gives nothing beyond BV's level 1/2.
   - Even full EH or GEH does not give twin primes: the parity barrier ([21]; [22] gives "two of three" as the sieve-theoretic optimum under GEH).
   - Heath-Brown's Siegel-zero ⇒ twin-primes route is vacuous under GRH.
7. **"The twin prime conjecture might be / has been shown independent of ZFC (or PA)."** No such result or programme exists. [20] is explicitly not evidence for it. TPC is Π₂, so the "if independent then true" argument for Π₁ statements (such as RH) does **not** apply.
8. **"Parity barrier is a theorem."**
   - In general it is a heuristic principle [21].
   - Rigorous versions exist only for precisely defined input classes: Selberg's example; Ford [23]; Ford–Maynard Thm 2.1 [24]; Polymath8b's 2-of-3 [22].
   - These classes contain *Type-I* (and limited Type-II) information. They say nothing about methods using other input. Ford–Maynard concerns primes, not prime pairs.
9. **"There is a natural-proofs barrier for analytic number theory."** None has been found or proposed in the literature we searched. Green's AC⁰ theorem is a *positive* pseudorandomness result, not a barrier.
10. **"Parity barriers have been formalised in Lean (by others)."** Not found. If the repository's own `research/lean/Parity/Parity/Barrier.lean` is presented, present it as ours. Its prime case uses only Type-I sums over the zero residue class, Σ_{d≤x^θ}|Σ_{d|n}(a_n−b_n)|. That case reduces to the PNT for λ with log-power savings, a known theorem: plausible as stated, but check before claiming it. The twin case rests on an **open** Chowla-type hypothesis, as the file itself states.
11. **Quoting Granville's "garbled" or Maynard's "I suspect … correct"** as read. The Nature article was paywalled. These quotes come only from search snippets.
