# A20. Literature round: E1, the "Palm squeeze" (`research/explore/candidates/ergodic.md` §E1)

*8 Dec 2026. Claude (claude-opus-5-5), a subagent in a session directed by Reichardt. Method: `prompts/06`.
**Nobody outside the session has read this.** Status marks:
- **read (model)**: a model opened the source and read the pages named;
- **abstract only**;
- **unverified — from memory**: may not be cited until it is read.

No number in this file comes from a computation. The constants below are algebra on cited asymptotics, which are
marked. Rule 6 applies before any of them enters a document.*

## Verdict in one paragraph

- **E1 is correct as stated, up to one cosmetic point.** The constant 1/θ − 1 in Corollary E1.2 is right, with D = x^{θ/2},
  so that the moduli [d,e] reach x^θ. The total-variation statement in Lemma E1.1 is true but loose: the exact value of
  d_TV under the stated asymptotics is 1 − θ, and 1 − θ ≤ 1/θ − 1 (§Q2).
- **Literature.** I found the corollary ("binary Chowla / λ-equidistribution in progressions to level θ > 1/2 ⇒
  |Σ_{p≤x} λ(p+2)| ≤ (1/θ − 1 + o(1))π(x)") in none of the sources read.
- **Classification.**
  - Lemma E1.1 is **folklore**. It is assembled from three standard facts:
    - the main term of the Selberg / Barban–Vehov majorant;
    - Selberg's (1 − λ) parity example;
    - the prime number theorem for λ.
  - The corollary is a few-line deduction from the lemma. It is **presumed known** (rule 12), but **no reference was found**.
- **Closest relatives.**
  - Murty–Vatwani 2017: an exact decomposition, about twins, with complementary levels.
  - Pintz 2010: conditional on a level for λ in progressions, with some shift d ≤ C, never a fixed d.
- **Unconditionally, nothing beats the trivial bound for Σ_p λ(p+2)** in refereed work.
  - The nontrivial bound (1 − ε)π(x) is Sarnak's AIM Problem 5.2, as quoted by LWW.
  - Lü–Wang–Wu 2026 claim Σ_p μ(p+2) = o(π(x)). The claim is for μ, not λ, and the paper is unrefereed.
- **Novelty.** Novelty must not be claimed for either statement.

---

## Q1. Is E1 (or an equivalent) in the literature?

### Sources, and what each says

1. **Murty–Vatwani, *Twin primes and the parity problem*, J. Number Theory 180 (2017) 643–659.** **read (model)**, pp. 643–647.
   - Source: a Wayback copy of mast.queensu.ca/~murty/TwinPrimes-Parity.pdf, re-fetched this round. The rest was read in A7.
   - **§2 (p. 647).** Λ(n) = Σ_{d|n, d≤y} μ(d) log(1/d) + Σ_{d|n, d>y} μ(d) log(1/d) =: Λ_y + Λ^y. This is applied to
     squarefree n + h. For such n + h the tail Λ^y becomes **μ(n+h) times a divisor sum at the complementary level**.
     - That is why their hypothesis EH_{μ_h}(x^{1−θ}) (1.4) appears: Λ(n)μ(n+h) equidistributed in APs *relative to its own
       mean*.
   - **Thm 1.1 (p. 646).** Assume EH_Λ(x^θ (log x)^C) and EH_{μ_h}(x^{1−θ}) for some fixed θ < 1. Then:
     - (a) Σ ΛΛ_h ~ 𝔖(h)x ⇔ Σ Λ(n)μ(n+h) = o(x);
     - (b) twins follow from the trivial bound.
   - **p. 647.** Fixed-residue (n ≡ −h) versions of the hypotheses suffice.
   - **Relation to E1.**
     - Same mechanism: a prime-type indicator equals a Type I sum plus μ (or λ) times a Type I sum.
     - MV have an **exact identity** on the twin coefficient, with hypotheses on **Λ·μ_h**.
     - E1 has an **ℓ¹ inequality** on the shifted-prime coefficient Σ_p λ(p+2), with hypotheses on **λ alone**.
     - MV do not state E1, nor any bound on Σ_p μ(p+h) from λ-only hypotheses. They treat (1.2), Σ Λ(n)μ(n+h) = o(x),
       as a conjecture "of the same level of difficulty as (1.1)" (p. 645).
   - E1 §(c)7 already says that E1 does not supply MV's hypothesis. That is consistent with what was read.

2. **Murty–Vatwani, *A remark on a conjecture of Chowla*, J. Ramanujan Math. Soc. 33 (2018) 111–123.** **read (model)**, pp. 111–113.
   - Source: a Wayback copy of mast.queensu.ca/~murty/chowla.pdf.
   - Content: an unconditional bound Σ μ²(n+h₁)…μ²(n+h_{k−1}) μ(n+h_k) ≪ x/(log x)^A, and x^{β_k} on GRH.
   - **Irrelevant to E1.** There are no shifted primes and no sieve-weight transfer.

3. **Lichtman, *Averages of the Möbius function on shifted primes*, arXiv:2009.08969v2 (QJM 73 (2022)).** **read (model)**, §1 (pp. 1–5).
   - Calls Σ_{p≤X} μ(p+h) = o(π(X)) a "folklore conjecture", in print since Hildebrand 1989 (PLMS 59, p. 212), Sarnak's
     Problem 5.2, and MV (1.2).
   - Thm 1.1: the conjecture on average over h ≤ H, for log H / log log X → ∞. With H = X^θ it holds with a saving of
     (log X)^{1/3−δ}.
   - Remark 1.7: the same holds for λ.
   - **No conditional (level-of-distribution) bound appears in the introduction.**

4. **Pintz, *An approximation to the twin prime conjecture and the parity phenomenon*, arXiv:1004.1065 (Indag. Math. 26 (2015)).** **read (model)**, pp. 1–5.
   - Opening (p. 1): it "is not known whether there are infinitely many primes p such that p + 2 has an odd number of
     prime factors".
   - Thm 1 (unconditional): some even d with 0 < |d| ≤ 16 has λ(p + d) = −1 infinitely often. The method is GPY.
   - §2 (pp. 3–4): conditional on a level ϑ for primes, (2.1), **and a BV/EH-type level for λ in APs, (2.2)**.
     - Thm 7: some |d| ≤ C₃(ϑ), with C₃(0.729) = 2.
     - Explicitly (p. 3): "**even assuming the Elliott–Halberstam conjecture we cannot prove the existence of infinitely
       many primes p with λ(p + d) = −1 for even a single a priori given d.**"
   - **Relation to E1.** This is the nearest conditional result found with a λ-level hypothesis, and it is weaker in kind:
     - it gives no fixed shift;
     - it gives no proportion.
   - E1's extra input is (H2), binary Chowla in APs. Pintz's quote is consistent with E1: (H1) alone (λ in APs) cannot
     suffice, by the Selberg-type example.

5. **Lü–Wang–Wu, arXiv:2610.20242v2 (Nov 2026).** **read (model)**: pp. 1–4 and the reference list this round; the body in A6.
   - Unrefereed. A6 records that the core argument was adapted from an inaccessible OpenAI preprint.
   - Thm 1: Σ_{p≤x} μ(p+2) = o(π(x)), **μ only**.
   - Remark 1 (p. 3): the approach is "very likely applicable" to λ. That is not done.
   - p. 3 quotes Sarnak's AIM Problem 5.2: Σ_p λ(p+h₁) < (1 − ε)π(x) is a *problem*. It also quotes: "It would even be
     interesting to show that both sets {p : λ(p − 1) = 1} and {p : λ(p − 1) = −1} are infinite."
   - Remark 4: an OpenAI manuscript claims infinitely many p with μ(p − 1) = 1. **Not read.**
   - **No conditional bound of E1's type is mentioned.**

6. **Tao, *The parity problem in sieve theory* (blog, 2007).** **read (model)**, from the local copy `tao2007.html.txt`.
   - "A similar argument using the weight 1 − λ(n) also shows that any upper bound on |A| obtained via sieve theory has to
     essentially be at least as large as 2|A|."
   - The Selberg sieve gives Brun–Titchmarsh with (2 + o(1))M/log M.
   - **This is the (1 − λ)/2 half of E1.1 at θ → 1, in words.** It is not the ℓ¹ / total-variation form, and not the
     transfer corollary.

7. **Ford–Maynard, arXiv:2407.14368.** **read (model)**, pp. 2–3 (local copy), plus A1/A7.
   - Selberg's example a_n = 1 + λ(n) satisfies their Type I condition (I) for every γ < 1 while Σ_p a_p = 0.
   - The constants C^±(γ, θ, ν) are the best bounds for Σ_p a_p from Type I/II data.
   - **They give no bound on Σ_p λ(p+h).** Their objects are general sequences a_n, not λ along shifted primes.
   - In their language, E1's 1/θ is the Selberg upper-bound constant C⁺ at Type I level θ with no Type II, halved by the
     parity weight. That reading is an inference.

8. **Heath-Brown, *Lectures on sieves*, arXiv:math/0209360, §4**, and **Ford, *On Bombieri's asymptotic sieve*, math/0401215**.
   - read (model) in A1/A7, not re-read.
   - Selberg's parity example, and Bombieri's one-parameter ambiguity at level 1.
   - Neither states a shifted-prime transfer.

### Not checked

- **Not opened:**
  - *Opera de Cribro* ch. 16 (no access);
  - Hildebrand 1989;
  - Sarnak's AIM list (aimpl.org: TLS certificate expired, so Problem 5.2 is known here only as quoted by LWW);
  - Granville–Soundararajan, *Sieving and the Erdős–Kac theorem*;
  - Matomäki–Radziwiłł–Tao, *Sign patterns of the Liouville and Möbius functions*;
  - Lichtman–Teräväinen, FMS 2022 (cited by LWW: the Hardy–Littlewood–Chowla conjecture for almost all h);
  - Tao–Teräväinen, Siegel-zero Hardy–Littlewood–Chowla (cited by LWW).
- **Searches run:**
  - "Liouville shifted primes level of distribution Selberg sieve weights";
  - "Murty Vatwani remark Chowla";
  - "λ(p+1) both signs".
- **Not found:** no source states E1.2 or its k-point form.
- **A referee would ask first about** Tao–Teräväinen (Siegel zero) and Lichtman–Teräväinen. Read them before E1 enters a
  document.

**Standard names.**
- A_θ = ν_θ(1 − λ)/2 is "Selberg's parity example applied to the Λ² (Barban–Vehov / Graham) majorant".
- (H1) is "Elliott–Halberstam for λ, fixed residue, with Selberg weights". It is the λ-analogue of Pintz's (2.2) and of
  MV's fixed-residue remark.
- (H2) is "binary Chowla in arithmetic progressions to level θ". In this repository its named form is
  `hyp_chowla_typeI θ`.

## Q2. Is the inequality correct? Step-by-step check

Normalisation: λ_d = μ(d) log(D/d)/log D for d ≤ D, ν_θ = (Σ_{d|n} λ_d)², D = x^{θ/2}, so that the moduli are
q = [d,e] ≤ D² = x^θ.

1. **Step 1. Correct.**
   - For a prime p > D, only d = 1 divides p, so ν(p) = λ₁² = 1 and A(p) = 1·(1 − (−1))/2 = 1.
   - For p ≤ D, ν(p) = (log p/log D)² < 1. That is O(D) exceptions.
   - A_θ ≥ 0 everywhere.
2. **Step 2. The constant is right, and the source is unverified.**
   - Graham (J. Number Theory 10 (1978), "An asymptotic estimate related to Selberg's sieve") gives
     Σ_{n≤N} ν(n) = N/log D + O(N/log² D). **unverified — from memory; not opened.**
   - With D = x^{θ/2} this is **Σ ν_θ = (2/θ)·x/log x**, not (1/θ)·x/log x.
   - It is consistent with the Brun–Titchmarsh constant 2 quoted in Tao 2007 (read): θ = 1 gives 2x/log x. The linear
     sieve gives the same upper constant 2/θ, from F(s) = 2e^γ/s for s ≤ 3.
   - So "level x^θ" in E1 means D² = x^θ, and the 1/θ in E1 comes from **(2/θ)·½**: the factor ½ is the parity weight.
   - The error term is of order x/log² x, not O(D²). Only the integers are sieved, so no level-of-distribution input is
     needed, as E1 says.
3. **Step 3. Correct, and stronger than stated.**
   - Σ ν λ = Σ_{d,e} λ_dλ_e λ([d,e]) Σ_{m≤x/[d,e]} λ(m). The inner sum is O(y·exp(−c√log y)) with y ≥ x^{1−θ}, and λ has
     no main term.
   - Σ_{d,e≤D} 1/[d,e] ≪ (log x)³.
   - So Σνλ ≪ x·exp(−c′√log x), which is o(x/log x).
   - The step uses complete multiplicativity, λ(dm) = λ(d)λ(m) for every m. With μ instead of λ this step needs coprimality
     bookkeeping.
4. **Step 4.**
   - Σ A_θ = ½Σν − ½Σνλ = (1/θ)·x/log x·(1 + o(1)) = π(x)/θ·(1 + o(1)). **Correct.**
   - ‖A_θ − 1_P‖₁ = ΣA_θ − π(x) + O(D) = (1/θ − 1 + o(1))π(x).
   - **Total variation.** As probability measures, ν_P ≤ (1/θ)ν_A. This gives
     d_TV = ½‖1_P/π − A/ΣA‖₁ = **1 − θ + o(1)**.
     - That is exact under these asymptotics, because 1_P ≤ A off O(D) points.
     - The stated bound 1/θ − 1 is true but loose, since 1 − θ ≤ (1 − θ)/θ.
     - TV is lower semicontinuous under weak limits, so it passes to Furstenberg limits.
   - **Corollary E1.2 is best stated in the unnormalised form**
     |Σ_p λ(p+2) − Σ_n A_θ(n)λ(n+2)| ≤ ‖A_θ − 1_P‖₁ = (1/θ − 1 + o(1))π(x).
     - This is what its proof uses, and it gives the stated constant.
     - Going through normalised TV would give 2(1 − θ). That is worse for θ > 1/2.
5. **Corollary.**
   - ΣA_θ(n)λ(n+2) = ½S₁ − ½S₂, where:
     - S₁ = Σν(n)λ(n+2);
     - S₂ = Σν(n)λ(n)λ(n+2).
   - S_i = Σ_q c_q Σ_{n≤x, q|n} f_i(n), with |c_q| = |Σ_{[d,e]=q} λ_dλ_e| ≤ τ₃(q).
   - The expected main terms are zero. For λ(n+2) on n ≡ 0 (mod q) this follows from the PNT for λ in progressions, after
     pulling out gcd(q, 2).
   - So (H1) and (H2) suffice. **Correct.**
   - "Nontrivial iff θ > 1/2" is correct: 1/θ − 1 < 1 ⇔ θ > 1/2.
   - Remarks:
     - **Only the signed, weighted sums are needed:** S₁, S₂ = o(x/log x). The absolute-value hypotheses are sufficient
       conditions, not necessary ones.
     - **(H2) contains the term q = 1:** Σ_{n≤x} λ(n)λ(n+2) = o(x/log x). That is binary Chowla with a saving beyond
       1/log x.
       - Lichtman's arXiv:2611.28392 Thm 1.1 (unrefereed; A6) claims only ≪ X(log X)^{−1+ε}, which is not enough.
       - So (H2) is open **at every level θ ≥ 0**, not only above 1/2.
       - (H1) holds for θ < 1/2 by Bombieri–Vinogradov for λ. That is standard, but no source was opened this round:
         **unverified — from memory**.
     - **The claim "`hyp_chowla_typeI θ` ⇒ (H2)" holds.**
       - Barrier.lean l. 96–117 gives Σ_{d₁,d₂≤x^θ} |Σ_{d₁|n, d₂|n+2} λ(n)λ(n+2)| ≪_A x(log x)^{−A}. Restricting to
         d₂ = 1 gives Σ_{q≤x^θ} E_q ≪_A x(log x)^{−A}.
       - Cauchy–Schwarz with E_q ≤ x/q + 1 and Σ τ₃(q)²/q ≪ (log x)⁹ then gives
         Σ τ₃ E_q ≪ x(log x)^{(9−A)/2}.
       - This uses the arbitrary log-power saving in `PairTypeIEquiv`. A bare o(x/log x) would not suffice.

**Corrections to `ergodic.md` E1 (for the author of that file; not applied here):**
- Lemma E1.1: d_TV ≤ 1 − θ + o(1), or keep 1/θ − 1 and call it loose.
- Step 2: the error is O(x/log² x) (Graham), not O(D²).
- Step 2: Σν_θ = (2/θ)x/log x.

## Q3. What is known unconditionally about Σ_{p≤x} λ(p+2) (or μ(p+2))?

- **No refereed nontrivial bound.**
  - |Σ_p λ(p+h)| ≤ (1 − ε)π(x) is posed as Sarnak's AIM Problem 5.2, as quoted by LWW p. 3. The AIM page was not opened.
  - Pintz (2010, p. 1) says that even λ(p+2) = −1 infinitely often was not known. His unconditional Thm 1 gives some d with
    0 < |d| ≤ 16.
- **On average over shifts (refereed).**
  - Lichtman (QJM 2022): Σ_{h≤H} Σ_p μ(p+h) = o(Hπ(X)) for log H/log log X → ∞, and also for λ (Remark 1.7).
  - Lichtman–Teräväinen (FMS 2022, abstract-level via the LWW citation, **not read**): for all but o(H) shifts h ≤ H.
- **2026 claims, all unrefereed.**
  - Lü–Wang–Wu: Σ_p μ(p+2) = o(π(x)), no rate, μ only. Thm 2: each sign has density ½ among the p with μ²(p+2) = 1.
    A6 audited the body and found that the real estimate is weighted (eq. 5.33).
  - The claim does **not** give the λ statement:
    - λ(p+2) ≠ μ(p+2) on the positive proportion of primes for which p + 2 is not squarefree;
    - LWW only say λ is "very likely" within reach.
  - Lichtman arXiv:2611.28392: shifted-prime theorems at (log X)^{−1/2+ε} are *stated, not proved* in the paper (A6).
  - OpenAI manuscript (via LWW Remark 4; **not read**): infinitely many p with μ(p − 1) = 1.
- **Against E1.** Unconditionally, E1 at θ ≤ 1/2 gives only the trivial bound. Nothing known supplies (H2) at any level.
  So E1 produces **no unconditional improvement**. It is a transfer statement: binary Chowla in APs beyond the square-root
  level ⇒ a nontrivial bound along primes.

## Novelty ledger for E1

| claim | sources checked | verdict |
|---|---|---|
| Lemma E1.1 (primes = λ = −1 half of the Selberg majorant, up to 1 − θ) | Tao 2007; Ford–Maynard pp. 2–3; Heath-Brown §4; MV 2017 §2 | **folklore**: its ingredients are standard and the (1 − λ) weight is Selberg's example. No source found stating the ℓ¹/TV form. Do not claim novelty. |
| Corollary E1.2 ((H1)+(H2) at θ ⇒ \|Σ_p λ(p+2)\| ≤ (1/θ − 1)π(x)) | MV 2017; MV 2018; Lichtman 2009.08969 §1; Pintz 1004.1065 §1–2; LWW §1; FM | **not found**. Presumed known (rule 12), being a few lines from E1.1. Not yet checked: Tao–Teräväinen, Lichtman–Teräväinen, *Opera de Cribro* ch. 16. |
| k-point version (Chowla in APs ⇒ Chowla along primes up to 1/θ − 1) | as above | not found; same status |

## Entries proposed for `research/LITERATURE.md` (not applied; this round writes only this file)

- MV17: re-read pp. 643–647 (model, A20). The §2 decomposition is recorded above.
- MV18, *A remark on a conjecture of Chowla*, JRMS 33 (2018): read (model) pp. 111–113. Irrelevant to the parity
  transfer.
- Pin10, Pintz arXiv:1004.1065: read (model) pp. 1–5. Thms 1, 5, 7, and the quote "even assuming EH … not for a single a
  priori given d".
- Lic20, Lichtman arXiv:2009.08969v2: read (model) §1.
- LWW26: pp. 1–4 and the references re-read (model, A20). The Sarnak Problem 5.2 quote is second-hand.
- Graham 1978: **unverified — from memory**. It is needed for E1 step 2 and must be opened, or the constant re-derived,
  before E1 is written up.
- AIM Sarnak list, Problem 5.2: **not opened** (certificate error); known here only as quoted by LWW.
