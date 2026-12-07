# A9 — Averaged Hardy–Littlewood (prime pairs) under GRH: how short can the h-range be?

Date: 2026-12-07. Author: model (Claude). Literature round, part A9.

**Question.** Assume GRH for Dirichlet L-functions (and RH). What is known about

  Σ_{n≤x} Λ(n)Λ(n+h) = 𝔖(h)x + o(x)  for almost all h in a window of length H,

and how small can H be as a function of x? The unconditional record is H ≥ x^{8/33+ε} (Matomäki–Radziwiłł–Tao 2019, Thm 1.3).

**Status tags**
- **read (model) p./§**: I read the PDF or scan myself.
- **read† (via summariser)**: the content came through a web-search or fetch summariser, or a zbMATH review.
- **abstract only**: I saw only the abstract.
- **memory — unverified**: from my memory, not checked against the source here.
- **[inference]**: my own deduction. The source does not say it.

Notation:
- L = log N (or log x).
- "Goldbach window": even targets 2n ∈ [N, N+H], with R(2n) = Σ_{h+k=2n} Λ(h)Λ(k).
- "Shift window": h ∈ [h0, h0+H], with the sum over n of length about x.

---

## Short answers

1. **Smallest H under GRH.**
   - **Goldbach window (published).** Kaczorowski–Perelli–Pintz (Monatsh. Math. 116, 1993) assume GRH and prove
     Σ_{N≤2n≤N+H} |R(2n) − 2n𝔖(2n) + F(n,N,H)|² ≪ H^{1/2} N² L³, with F ≪ N H^{−1/8}(LM)^{1/2} and M = log H.
     So the asymptotic R(2n) = 2n𝔖(2n) + o(N) holds for all but O(H^{1/2}L³) even 2n ∈ [N, N+H], as soon as H/L⁶ → ∞. That is, **H = (log N)^{6+ε}**. [read (model) pp. 275–276, 282]
     - The result needs RH only for L(s,χ) with moduli ≤ H^{1/2}. [KPP p. 276]
     - Dufner (Period. Math. Hungar., 1994/95) has a variant: under GRH, for C > 14/ε, the asymptotic with error N(log N)^{−1}(log log N)³ fails for at most (log x)^{C(1/2+ε)} even N ∈ (x, x+(log x)^C]. [read† zbMATH review]
   - **Shift window (twin / prime-pair).** I found **no paper that I could open** that states the prime-pair analogue under GRH with polylogarithmic H.
     - KPP (p. 276) report: "D. Wolke and G. Dufner proved independently a result similar to ours for the twin primes and the Goldbach problems respectively, with the condition H ≥ L^{27}." No reference is given for Wolke's twin result, and I could not locate it.
     - The KPP argument transfers line by line to ∫|S(α)|²e(−hα)dα. The minor-arc step (KPP (18)–(19)) bounds |S|² identically, and the major-arc and singular-series analysis is the same. **[inference]**
     - So the expected GRH statement is: Σ_{h0<h≤h0+H} |Σ_{n≤x}Λ(n)Λ(n+h) − 𝔖(h)(x−h) + F|² ≪ H^{1/2}x²L³, giving almost all h in any window with H/(log x)⁶ → ∞.
     - **Treat this as "folklore since 1993, reported by KPP for H ≥ (log)^{27}", not as a theorem with a citation we have checked.**
   - The error term is weak: with H = L^C one saves only about L^{−C/8+O(1)} over the main term, not an arbitrary power of log.

2. **Global exceptional set under GRH (all h ≤ x/2 at once).** The Hardy–Littlewood (1924) GRH method gives O(x^{1/2+ε}) exceptions, and the same method covers the difference problem.
   - Li–Liu (arXiv:2610.26756, Oct 2026, unrefereed) prove E₋(N) ≪ N^{1/2}(log N)^{100} for the even h ≤ N that are not differences of two primes. They assume only quasi-GRH with Θ < 11/12.
   - Their major-arc Prop. 4.1 and minor-arc 4th-moment bound (Thm 1) also give the asymptotic R₋(h) = 𝔖(h)I(h) + O(X/L^A) for all but O(X^{1/2}L^{100+2A}) even h ≤ X/2. **[inference]**
   - **As a short-window statement this is useful only for H ≥ x^{1/2+ε}, which is worse than 8/33.** The good short-window result is the KPP-type one in item 1, not the global x^{1/2} bound.
   - Perelli–Pintz (1992, p. 356) record the older view that GRH or GDH "easily implies" H ∈ [N^{1/2+ε}, N/2]. That was via Wolke's 1989 method, and it is superseded by item 1.

3. **All h in a range, or a fixed h.** Nothing. No source gives, under GRH or GRH plus pair correlation, an asymptotic (or even a lower bound ≫ x) for Σ Λ(n)Λ(n+h) for one fixed h or for every h in a range.
   - MRT (p. 4) say (12) "is not known to hold for any single choice of h". That remark is in the unconditional discussion.
   - On p. 5 and in footnote 4 they say GRH helps only the averaged problem.
   - All GRH results found are almost-all or exceptional-set statements. With H = (log)^C the exceptional set is still about H^{1/2}, never empty.
   - The parity-barrier discussion is in A1 and A8. No source claims GRH breaks it.

4. **Mechanism.**
   - **Unconditional (MRT).** Below x^{1/3}, MRT need mean values of Dirichlet polynomials on short t-intervals: Jutila's short-interval mean value theorem, Robert–Sargos, and van der Corput (1/14, 2/7). Below x^{8/33} the type-d₃ and d₄ pieces cannot be handled. [read (model) MRT pp. 8–9, Remark 1.4]
   - **The x^{1/6} barrier.** Below x^{1/6−ε} no such method can work unconditionally. HL for most h ≤ x^{1/6−ε} would give, via Gallagher, the PNT in almost all intervals of length x^{1/6−ε}, which is open. [MRT p. 5]
   - **What GRH supplies (KPP §2–3).**
     - (a) Major arcs extend to q ≤ P = H^{1/4}M/L with an explicit main term.
     - (b) Lemma 1: ∫_{|η|≤1/qQ} |ψ'(2N,χ,η)|² dη ≪ N L²/(qQ) for every χ mod q. It follows from Gallagher's lemma plus the GRH mean square of ψ(x+h,χ) − ψ(x,χ) over short intervals of length about qQ. This is the "PNT in almost all short intervals in APs, with square-root error" input.
     - (c) The minor arcs are then bounded through max_{α∈m} ∫_{|ξ−α|<1/H} |S(ξ)|²dξ. Q is the Farey-dissection order (≈ H^{1/2}); KPP's display gives Q ≈ ½H^{1/2}, read from a poor OCR scan.
     - GRH thus replaces zero-density estimates. Perelli–Pintz 1992 show that density estimates already give H ≥ N^{1/2+ε} and that any weaker density estimate fails.
   - **The log-scale floor.** MRT, footnote 4: their arguments "certainly cannot work for H slower than log X even if one assumes … GLH, GRH or EH, as the h = 0 term would dominate". KPP's L^{6+ε} is within a power of log of this floor.

5. **RH + pair correlation, and GRH + pair correlation.**
   - **RH + Montgomery's strong pair-correlation conjecture (SPC).** This is equivalent to the Selberg-integral asymptotic ∫₁^X (ψ(x+h)−ψ(x)−h)²dx ~ hX log(X/h) for 1 ≤ h ≤ X^{1−ε} (Goldston–Montgomery 1987). [read (model) via Goldston's notes, §9 Thm 7]
     - By Gallagher's computation this is a Fejér-weighted **first moment** Σ_{|k|≤h}(h−|k|)(prime-pair error at shift k). **[inference]**
     - It is **not** an almost-all-h statement. No source derives almost-all-h prime-pair asymptotics from RH + PC.
     - The HL ⇒ SPC direction (α < 2) is Montgomery/Bolanz. The "converse" (Keating–Smith 2019) is formal/heuristic.
   - **GRH + pair correlation for Dirichlet L-functions, Goldbach only.**
     - Languasco–Perelli (Mathematika 43, 1996) assume GRH plus a pair-correlation bound F(X,T;q,a) ≪ q²TX^ε for q ≤ X^θ. They get E(X, X^{2θ}) ≪ X^ε exceptional non-Goldbach numbers in [X, X+X^{2θ}]. [abstract only, author's list]
     - Languasco (Acta Arith. 83, 1998) assumes RH and F(X,T) ≪ T(log T)^θ. He gets a Goldbach number in every [X, X+(log X)^θ]. [abstract only]
     - Kandhil–Languasco–Moree (Math. Ann. 394, 2026) show that GRH + pair correlation for Dirichlet L-functions ⇒ Montgomery's conjecture for the PNT in APs ⇒ Elliott–Halberstam. [abstract only]
     - **None of these is stated for prime pairs Λ(n)Λ(n+h).**
   - **Goldston–Yıldırım (CJM 1998).** In the variance of primes in short segments of APs, GRH replaces a strong twin-prime hypothesis for "almost all q" with 1 ≤ h/q ≤ h^{1/4−ε}. [read (model) p. 563]

---

## Sources

**[1] K. Matomäki, M. Radziwiłł, T. Tao, "Correlations of the von Mangoldt and higher divisor functions I. Long shift ranges", Proc. LMS 118 (2019) 284–350.** arXiv:1707.01315 (v3).
- Thm 1.3(i): for x^{8/33+ε} ≤ H ≤ x^{1−ε} and 0 ≤ h0 ≤ x^{1−ε}, Σ_{X<n≤2X}Λ(n)Λ(n+h) = 𝔖(h)X + O_A(X log^{−A}X) for all but O(H log^{−A}X) shifts h with |h−h0| ≤ H. Unconditional.
- Earlier records: x^{1/3+ε} (Mikawa 1991; Perelli–Pintz 1993).
- p. 5: the method cannot unconditionally handle H ≤ X^{1/6−ε}, because of the PNT in almost all short intervals. "one can do much better than this if one assumes … GLH … GRH … or … EH. We plan to discuss some of these conditional results in more detail on another occasion."
- Footnote 4 (p. 4): cannot work for H slower than log X even under GLH, GRH or EH (the h = 0 term dominates).
- Remark 1.4: Mikawa uses Weil's Kloosterman bound; Perelli–Pintz use zero-density estimates; MRT use the 4th moment plus Jutila.
- Status: read (model), pp. 1–9, 22, 61; footnotes 4–6.

**[2] J. Kaczorowski, A. Perelli, J. Pintz, "A note on the exceptional set for Goldbach's problem in short intervals", Monatsh. Math. 116 (1993) 275–282.** DOI 10.1007/BF01301533. Scan read from a mirror; text OCR'd with pdftotext.
- Theorem (GRH): Σ_{N≤2n≤N+H} |R(2n) − 2n𝔖(2n) + F(n,N,H)|² ≪ H^{1/2}N²L³, with F ≪ NH^{−1/8}(LM)^{1/2}.
- Corollary (GRH, HL^{−6} → ∞): E(N,H) = O(H^{1/2}L³).
- p. 276: results need RH only for characters with moduli ≤ H^{1/2}.
- p. 276: cites Goldston, E(N,N) = O(N^{1/2}L⁴), improved to O(N^{1/2}L³).
- p. 276: "D. Wolke and G. Dufner proved independently a result similar to ours for the twin primes and the Goldbach problems respectively, with the condition H ≥ L^{27}". Also Voronin announced H ≥ L^c.
- Method:
  - Lemma 1 (GRH, via Gallagher's lemma + Saffari–Vaughan Lemma 6).
  - Major arcs q ≤ P = H^{1/4}M/L.
  - Minor arcs via HNL·max ∫_{|ξ−α|<1/H}|S|² (eqs. (18)–(20)).
- Status: read (model), pp. 275–282.
- **This is the key source for "how small H can be under GRH". It is stated for Goldbach, not for shifts.**

**[3] D. Wolke, "Über das Primzahl-Zwillingsproblem", Math. Ann. 283 (1989) 529–537.** GDZ scan, PPN235181684_0283, LOG_0064.
- Satz: for all k ≤ x except O(x(ln x)^{−A}), ψ₂(y,2k) = H(y,2k) + O(y(ln y)^{−B}) uniformly for 2x ≤ y ≤ x^{8/5−ε}. Unconditional, via density theorems.
- p. 530: the density hypothesis or GRH, with "the method used", give y ∈ [2x, x^{2−ε}], i.e. H ≈ y^{1/2+ε}.
- Status: read (model), pp. 529–530, 537.

**[3′] Wolke's GRH twin result with H ≥ L^{27}.** Known only from KPP p. 276. Not located.
- zbMATH lists Wolke, "Some applications to zero density theorems for L-functions", Acta Math. Hungar. 61 (1993) 241–258 (Zbl 0790.11075). Its review mentions a Bombieri–Vinogradov-type theorem for S(y, a/q+β). It also says that under GRH the asymptotic holds for q ≤ x^{1/3}/log^δ x. It does not mention twins.
- Status: not found / read† (zbMATH review of the Acta Hungar. paper).

**[4] G. Dufner, "The binary Goldbach problem in short intervals. I: Explicit formula", Period. Math. Hungar. 29 (1994) 213–243; "II", Period. Math. Hungar. 30 (1995) 37–60.** Zbl 0828.11054/5.
- Under GRH, for ε > 0 and C > 14/ε: G(N) = N·H(N) + O(N(log N)^{−1}(log log N)³) fails for ≪ (log x)^{C(1/2+ε)} even N ∈ (x, x+(log x)^C].
- Unconditionally, the result holds for H = x^ϑ with ϑ > 0.508…
- Status: read† (zbMATH joint review, in German).

**[5] A. Perelli, J. Pintz, "On the exceptional set for the 2k-twin primes problem", Compositio Math. 82 (1992) 355–372.** numdam CM_1992__82_3_355_0.
- Theorem (unconditional): for N^{1/2+ε} ≤ H ≤ N/4, Σ_{V≤k≤V+H} |Ψ(N,2k) − 𝔖(2k)(N−2k)|² ≪ HN²L^{−A}.
- p. 355: Huxley's density theorem gives the **first moment** Σ_{k≤H} Ψ(N,2k) ~ 2HN for N^{1/6}L^c ≤ H. The density hypothesis gives it for N^ε ≤ H.
- p. 356: GRH or GDH "easily implies" H ∈ [N^{1/2+ε}, N/2] (in Wolke's framework).
- p. 356: notes that HL 1924 (GRH) gives E(X) ≪ X^{1/2+ε}.
- Status: read (model), pp. 355–357.

**[6] H. Li, Z. Liu, "Fourth moments of prime exponential sums and exceptional sets for sums and differences of primes".** arXiv:2610.26756 (v1, 19 Oct 2026, unrefereed).
- Thm 1, under (Q_Θ) with 1/2 ≤ Θ < 11/12: ∫_{m(X^κ)} |S_w(α)|⁴ dα ≪ X^{5/2}(log X)^{100}.
- Thm 2: E₊(N), E₋(N) ≪ N^{1/2}(log N)^{100}. Here E₋ counts even h ≤ N that are not p₂ − p₁, with no size restriction on the primes; the proof gives p₂ < 2N.
- Prop. 4.1: the major-arc coefficient for |S_w|²e(−hα) equals 𝔖(h)I_w^−(h) + O(X^{1−c}) for 2 ≤ h ≤ X/2.
- p. 3: Goldston 1992 (GRH) gives E₊(N) ≪ N^{1/2}(log N)³. Pintz–Althöfer 2026 give N^{7/12+ε} under any fixed quasi-RH. Classical method under Q_Θ gives N^{2Θ−1/2+ε}.
- p. 3: notes that "OpenAI [41] proved the quasi Riemann hypothesis with a 7/8 zero-free boundary". This is an unrefereed claim; not checked here.
- Status: read (model), pp. 1–4, §4.2, proof of Thm 2 (pp. 72–73).

**[7] J. Pintz, I. Althöfer, "The Goldbach exceptional set: an exponent of 7/12 and conditional refinements".** arXiv:2610.15559 (Oct 2026).
- E(X) ≪ X^{7/12+ε} under a common zero-free half-plane Re s > θ₀ for Dirichlet L-functions.
- E(X) ≪ X^{g(θ)+ε} under Re ρ ≤ θ ≤ 2/3, with g(1/2) = 1/2.
- Goldbach only.
- Status: abstract only (plus Li–Liu's summary).

**[8] G. Bhowmik, L. Grimmelt, "The exceptional set of the Goldbach problem" (survey + new results).** arXiv:2607.27282 (v2, Aug 2026).
- §1: HL obtained |E(X)| ≤ X^{1/2+ε} under GRH; Goldston (1992) replaced ε by a log.
- (3.8): under Re ρ ≤ Θ, Σ_{N≤X}|E₂(N)|² ≪ X^{3/2+2Θ+ε}, so almost all N for Θ < 3/4.
- §6.1: zero density ⇒ PNT in almost all short intervals.
- Status: read (model), §§1, 3, 6.1 (excerpts).

**[9] J. Pintz, "A new explicit formula in the additive theory of primes with applications I", Acta Arith. 210 (2023) 53–94.** arXiv:1804.05561.
- Treats Goldbach and the generalized twin problem together. Unconditional E′(X) = #{m ≤ X even, m ≠ p − p′} < X^{3/5+ε} under a weak zero-free hypothesis (2.15–2.16).
- p. 10 recalls HL 1924 under GRH.
- Status: read (model), §§1–2 excerpts, p. 10.

**[10] D. A. Goldston, "On Hardy and Littlewood's contribution to the Goldbach conjecture", Proc. Amalfi Conf. Analytic Number Theory (1992) 115–155.**
- Under GRH, E(N) ≪ N^{1/2}L⁴, improved to N^{1/2}L³.
- Status: read† via KPP p. 276 and Li–Liu p. 3; original not opened.

**[11] G. H. Hardy, J. E. Littlewood, "Partitio Numerorum V", Proc. LMS 22 (1924) 46–56.**
- Under GRH, E(N) ≪ N^{1/2+ε}.
- Status: read† via [5], [6], [8], [9]; original not opened.

**[12] D. A. Goldston, "Notes on pair correlation of zeros and prime numbers".** arXiv:math/0412313 (2004).
- §6: Montgomery's heuristic. HL with error O(N^{1/2+ε}) (eq. 6.3) ⇒ SPC for 1 ≤ α ≤ 2−ε (Bolanz 1987 Diplomarbeit).
- §9, Thm 7 (Goldston–Montgomery 1987): under RH, SPC ⇔ the Selberg-integral asymptotic (9.1)/(9.3) for 1 ≤ h ≤ X^{1−ε}.
- (6.3) ⇒ (9.3) for h ≤ X^{1/2−ε}.
- Status: read (model), §§6, 9.

**[13] T. H. Chan, "More precise pair correlation of zeros and primes in short intervals".** arXiv:math/0206292.
- Second-order terms in the Goldston–Montgomery equivalence.
- Status: abstract only.

**[14] J. P. Keating, D. J. Smith, "Twin prime correlations from the pair correlation of Riemann zeros".** arXiv:1903.07057.
- Formal/heuristic: HL ⇔ two-point correlation with lower-order terms.
- Status: abstract only (also covered in A8).

**[15] A. Languasco, A. Perelli, "A pair correlation hypothesis and the exceptional set in Goldbach's problem", Mathematika 43 (1996) 349–361.**
- Under GRH plus a Dirichlet pair-correlation bound for q ≤ X^θ: E(X, X^{2θ}) ≪_ε X^ε.
- Goldbach only.
- Status: abstract only (author's abstract list, dei.unipd.it/~languasco/lavoripdf/list-abstracts.pdf).

**[16] A. Languasco, "A conditional result on Goldbach numbers in short intervals", Acta Arith. 83 (1998) 93–103.**
- Under RH and F(X,T) ≪ T(log T)^θ, there is a Goldbach number in [X, X+(log X)^θ].
- Status: abstract only (same list).

**[17] D. Bazzanella, A. Languasco, "On the asymptotic formula for Goldbach numbers in short intervals", Studia Sci. Math. Hungar. 36 (2000) 185–199.**
- The first moment Σ_{k∈[n,n+H)} R(k) ~ Σ k𝔖(k) holds for almost all n ∈ [N, 2N] when N^ε ≤ H ≤ N^{1/6+ε}.
- The hypotheses are not legible in the abstract. Possibly conditional; check before citing.
- Status: abstract only.

**[18] N. Kandhil, A. Languasco, P. Moree, "Pair correlation of zeros of Dirichlet L-functions: a possible path towards the conjectures of Chowla, Elliott–Halberstam and Montgomery", Math. Ann. 394 (2026), art. 43.**
- GRH + Dirichlet PC ⇒ Montgomery's (Friedlander–Granville-corrected) conjecture for the PNT in APs ⇒ EH.
- Nothing on averaged HL.
- Status: abstract only.

**[19] D. A. Goldston, C. Y. Yıldırım, "Primes in short segments of arithmetic progressions", Can. J. Math. 50 (1998) 563–580.**
- On GRH, the total variance asymptotic that RH + strong twin conjecture gives holds for "almost all" q with 1 ≤ h/q ≤ h^{1/4−ε}, and on average over q for h/q ≤ h^{1/2−ε}.
- Status: read (model), pp. 563–564.

**[20] Long-range averages of Goldbach under RH. Not almost-all statements.**
- A. Languasco, A. Zaccagnini, PAMS 140 (2012); see also arXiv:1606.00869 for the Cesàro average in short intervals.
- D. A. Goldston, L. Yang, arXiv:1601.06902.
- D. A. Goldston, A. I. Suriajaya, arXiv:2007.16099.
- G. Bhowmik, K. Halupczok, K. Matsumoto, Y. Suzuki, arXiv:1704.06103 (Mathematika 65, 2019).
- All are first-moment (summatory) results, Σ_{n≤N} R(n) or Cesàro/short averages, under RH or a distinct-zeros conjecture.
- Status: abstracts read (model) for 1606.00869, 1601.06902, 2007.16099; read† for 1704.06103.
- I found no Bhowmik–Ramaré paper on averaged Goldbach. The closest is Bhowmik–Ramaré–Schlage-Puchta on Tauberian oscillation (read†, not opened).

**[21] H. Mikawa, "On prime twins", Tsukuba J. Math. 15 (1991) 19–29; K. Kawada, "The prime k-tuplets in arithmetic progressions", Tsukuba J. Math. 17 (1993) 43–57.**
- Unconditional; Mikawa gives H ≥ x^{1/3+ε}.
- Status: read† via MRT [1] §1.1.

**[22] H. L. Montgomery, K. Soundararajan, "Primes in short intervals", CMP 252 (2004).**
- Assumes HL with uniform error and derives Gaussian moments for primes in short intervals. It goes the opposite direction and proves nothing about HL.
- Status: memory — unverified (only referred to in [12]).

**[23] J. B. Friedlander, D. A. Goldston, "Some singular series averages and the distribution of Goldbach numbers in short intervals", Illinois J. Math. 39 (1995) 158–180.**
- The Project Euclid PDF was not accessible (HTML wrapper returned).
- A summariser reports it as conditional on RH-type hypotheses plus EH-type and "MC" hypotheses, for existence of Goldbach numbers in short intervals. Exact statement unverified.
- Status: not accessible / read† (unreliable).

**[24] H. Yu, "Goldbach–Linnik and binary Hua–Goldbach problems with almost equal primes under GRH".** arXiv:2612.07562 (4 Dec 2026).
- Not about prime pairs.
- It states that GRH is "now a theorem by the formal proof of Alpöge and Claude". See A8 for the status of that claim. Use only "GRH for Dirichlet L-functions, machine-checked, not refereed".
- Status: abstract only.

**Discarded.** arXiv:math/0612626 ("Some results in the exceptional set of Twin Prime Problem", 2006). A non-mathematical claim to "solve" twin primes; not a usable source.

---

## Statements we should not make

1. **"Under GRH, Σ Λ(n)Λ(n+h) ~ 𝔖(h)x for almost all h ≤ (log x)^{6+ε} (KPP 1993)."**
   - KPP prove this for **Goldbach targets in [N, N+H]**, not shifts.
   - For shifts, cite it as "the KPP argument transfers [our inference]; KPP report that Wolke had a twin version for H ≥ L^{27}".
2. **"GRH gives almost-all-h HL with error O(x log^{−A}x) for polylog H."**
   - KPP's error term is o(N) with saving about H^{−1/8}, so only a small power of log for H = L^C.
   - The exceptional set is about H^{1/2}L³, not H log^{−A}.
3. **"The GRH exceptional set x^{1/2+ε} (HL 1924 / Goldston / Li–Liu) gives short H."**
   - It is a global count and helps only for windows H ≥ x^{1/2+ε}.
4. **"GRH (or GRH + pair correlation) gives HL for a fixed h, or for all h in a range."** No source does this.
5. **"MRT proved a GRH-conditional version."** They only announced it ("on another occasion"). It was not found in MRT II (arXiv:1712.08840), which by the summariser's report says it has "nothing new to say" about Λ(n)Λ(n+h).
6. **"H below log x is possible under GRH."** MRT footnote 4: the h = 0 diagonal dominates for H ≲ log X, even under GRH/GLH/EH. Any claim must keep H/log x → ∞. KPP need (log)^{6+ε}.
7. **"RH + Montgomery pair correlation ⇒ averaged Hardy–Littlewood for almost all h."**
   - Goldston–Montgomery give equivalence only with the Selberg-integral variance, i.e. a Fejér-weighted first moment over shifts.
   - Keating–Smith's converse is heuristic.
8. **"Languasco–Perelli (1996) / Kandhil–Languasco–Moree (2026) give prime-pair results under GRH + PC."** They are Goldbach-only and PNT-in-AP/EH results respectively.
9. **Citing Wolke's twin GRH result with a reference, or citing Dufner's statement as read.** The first is unlocated; the second is known only from a zbMATH review.
10. **"GRH is proved"** without the A8 qualifications. KPP in any case need RH only for moduli ≤ H^{1/2}.
