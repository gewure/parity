# A30. Map paper: constants and quoted statements checked against sources (10 Dec 2026)

Scope: specific literature claims in `research/paper-map/main.tex`, located by grep. Checked against
`data/refs-verification.md`, which verifies bibliographic fields only and does not check content. This
round opened the sources themselves.

Reading status: **AI reading** (one model instance, this session). No human specialist read any of
this. Downloads went to the session scratchpad (`dl/`, `a30mv/`), not to the repository.

Legend for "opened": *full text* = the whole PDF, text extracted with `pdftotext`; *secondary* = the
statement as restated by another paper, which was itself opened.

---

## 1. Friedlander–Iwaniec, "Asymptotic sieve for primes" (FI98)

**Opened:** full text, arXiv:math/9811186. The PDF carries the Annals pagination (pp. 1041–1065).

**Source.**
- (R), p. 1043: Σ_{d≤D} μ²(d)|r_d(t)| ≤ A(x)(log x)^{-2} for all t ≤ x. (R1), p. 1043:
  **x^{2/3} < D(x) < x.**
- (B), (B1)–(B3), pp. 1043–1044: Σ_m |Σ_{N<n≤2N, mn≤x} γ(n)μ(mn)a_{mn}| ≤ A(x)(log x)^{-2}, for every N with
  Δ^{-1}√D < N < δ^{-1}√x, where γ(n) = γ(n,C) = Σ_{d|n, d≤C} μ(d) and 1 ≤ C ≤ xD^{-1}.
- Theorem 1 (p. 1044) assumes (1.16), i.e. a_n supported on squarefree n. The twin sequence
  a_n = 1[n−2 prime] is not supported on squarefree numbers, so the relevant result is
  **Theorem 2, §9, p. 1059**. It replaces (1.16) by (9.1) (0 ≤ g(p²) ≤ g(p), g(p²) ≪ p^{-2}) and (9.2)
  (Σ a_n² ≤ x^{-2/3}A(x)²), and replaces (R) by **(R3)**: Σ³_{d<DL²} |r_d(t)| ≤ A(x)L^{-2}, a sum over
  cubefree moduli, with L = (log x)^{2^{24}}. (R1) is still assumed. "R3" is therefore not a level. The
  level is (R1), x^{2/3} < D < x, in both theorems.
- p. 1045: "our hypothesis (B) can be realistic only if D is somewhat larger than x^{2/3+ε}".
- **Quote, p. 1046** (verbatim, including the source's typo "satifies"): "Of course such a sequence is
  rather artificial and we certainly expect that the sieve given here is quite capable of settling, for
  instance, the twin prime problem. The stumbling block is that in this case we have no idea how to prove
  that the relevant sequence satifies the condition (B). Even proving (R) to such a high level is
  currently beyond reach."

**Verdict.**
- "sieve information to a level beyond x^{2/3}": **correct** ((R1), p. 1043). For twins the level
  condition is formally (R3) of Theorem 2, which sums over cubefree moduli up to DL².
- The quote "we have no idea how to prove … (B)" is **correct**; the ellipsis is legitimate. Add the page:
  [FI98, p. 1046]. The next sentence of the source supports "Neither is known": "Even proving (R) to such a
  high level is currently beyond reach." The phrase "beyond what even GRH gives" is our gloss. It is
  true, since GRH gives level x^{1/2}, but the source does not say it.
- **Imprecise:** "whose factor n lies in a window around √x". (B1) is Δ^{-1}√D < N < δ^{-1}√x. Since
  D > x^{2/3}, the window runs from about x^{1/3} (times Δ^{-1}) up to just **below** √x. The range
  N ≈ √x is excluded on purpose (p. 1045). Suggested wording: "with any product structure mn whose factor
  n lies in a range ending just below √x (from about √D up to √x/δ)".
- The paper's sentence "with their side conditions" is adequate. If it is ever made more precise, cite
  Theorem 2 (p. 1059), not Theorem 1.

## 2. Matomäki–Radziwiłł–Tao, Correlations … I (MRT19)

**Opened:** full text, arXiv:1707.01315v3.

**Source.** Abstract, and **Theorem 1.3(i)**, p. 8: let A > 0, 0 < ε < 1/2, and suppose
X^{σ+ε} ≤ H ≤ X^{1−ε}, where **σ = 8/33** ((13), p. 8). Let 0 ≤ h_0 ≤ X^{1−ε}. Then
Σ_{X<n≤2X} Λ(n)Λ(n+h) = S(h)X + O_{A,ε}(X log^{-A} X) for all but O_{A,ε}(H log^{-A} X) values of h with
|h − h_0| ≤ H.

**Verdict: correct.** "Almost all" here means all but O(H log^{-A} X) of the h. The range also has an
upper limit, H ≤ X^{1−ε}.

**Side note on the "floor" sentence** ("Below windows of length about log x the averaging arguments fail
even under GRH"). Footnote 4, p. 4, says: "the arguments in this paper certainly cannot work for H
slower than log X even if one assumes conjectures such as [GLH], [GRH] or [EH], as the h = 0 term would
dominate". This is a statement about *their* arguments. Suggested wording: "below windows of length
about log x, these averaging arguments fail even under GRH, because the h = 0 term dominates
([MRT19, p. 4, fn. 4])".

## 3. Kaczorowski–Perelli–Pintz (KPP93), Goldbach under GRH

**Opened:** full text of the Monatsh. Math. 116 (1993) 275–282 article (OCR text of the publisher
scan, downloaded in an earlier session to `dl/kpp/`). The corrigendum (Monatsh. 119 (1995) 215–216)
could not be opened, because Springer served a bot challenge. Its zbMATH review (Zbl 0836.11034) was
read.

**Source.**
- **Theorem, p. 276:** assume GRH. Then Σ_{N≤2n≤N+H} |R(2n) − 2nS(2n) + F(n,N,H)|² ≪ H^{1/2}N²L³,
  where L = log N and F(n,N,H) is an explicit correction, F = o(N) uniformly once H ≥ L^{4+ε}.
- **Corollary, p. 276:** assume GRH and let **H L^{-6} → ∞**. Then all even integers in [N, N+H] except
  **O(H^{1/2} L³)** are sums of two primes. Equivalently, E(N,H) = O(H^{1/2}L³).
- p. 276: the result needs RH only for L-functions of characters to moduli ≤ H^{1/2}.
- Corrigendum (zbMATH review): Goldston found a gap in Eq. (18) and supplied a fix. The original argument
  would have lost a factor log H, but "both, the Theorem and the Corollary hold as they are."

**Verdict.**
- "windows of length (log N)^{6+ε} suffice": **correct.** The condition is H/(log N)^6 → ∞, slightly
  weaker than H ≥ (log N)^{6+ε}. What suffices is stated by the Corollary: every even number in the window
  outside the exceptional set is a sum of two primes. The asymptotic at the predicted frequency also
  follows from the mean-square Theorem, with the same window. Since the sentence sits next to "predicted
  frequency", the precise version is preferable.
- "about √H exceptions (Goldbach analogue under GRH)": **correct.** The source gives O(H^{1/2}(log N)³).
- Suggested citation: [KPP93, Thm. and Cor., p. 276; corrigendum 1995].
- Suggested wording: "under GRH, all even numbers in [N, N+H] except O(H^{1/2}(log N)³) are sums of two
  primes once H/(log N)^6 → ∞ (Kaczorowski–Perelli–Pintz, with the 1995 corrigendum)".

## 4. Pintz, "An approximation to the twin prime conjecture and the parity phenomenon" (Pin10)

**Opened:** full text, arXiv:1004.1065v1 (7 Apr 2010). The journal version (Indag. Math. 26 (2015)
883–896) could not be opened, because doi.org/ScienceDirect returned a redirect page. The pages below are
arXiv pages.

**Source.**
- (1.1), p. 1: λ(n) = (−1)^{Ω(n)}. This is the Liouville function, Ω counted with multiplicity.
- **Theorem 1, p. 2:** "There exists an even number d such that 0 < |d| ≤ 16 and λ(p+d) = −1 for
  infinitely many primes p."
- Theorem 1′: either λ(p+d) = −1 infinitely often for some d with |d| ∈ {2, 4, 8}, or
  lim inf(p_{n+1} − p_n) ≤ 16. A remark says Theorem 1′ (not Theorem 1) also holds with +1 in place of −1.
- Theorem 1″: there is a **positive** even d ≤ 18 with λ(p+d) = −1 infinitely often.
- Theorem 3, p. 3: for an admissible 6-tuple H and r ∉ H, there are infinitely many n with either two
  primes in n+H, or some n+h_i prime and λ(n+r) = −1. Theorems 1, 1′ and 1″ follow from H_0 = {0,4,6,10,12,16}
  with r = 8 (Theorems 1 and 1′) or r = 18 (Theorem 1″).
- p. 3: "even assuming the Elliott–Halberstam conjecture we cannot prove the existence of infinitely many
  primes p with λ(p+d) = −1 for even a single a priori given d."

**Verdict: correct as written.** "λ(p+d) = −1 infinitely often for some even |d| ≤ 16" is Theorem 1
exactly: Liouville λ, sign −1, d ≠ 0 even with |d| ≤ 16, both signs of d allowed. Optional precision:
"(Theorem 1; d may be negative; with d > 0 the bound is 18, Theorem 1″)". The surrounding description of
the positivity argument matches Theorem 3.

## 5. Sawin–Shusterman, twin primes over F_q[T] (SS22)

**Opened:** full text, arXiv:1808.04001v2 (7 Sep 2019). The Annals version (revised 11 March 2022) was
not opened. Its abstract on annals.math.princeton.edu and the zbMATH review of the Annals version
(Zbl 7583009) were read.

**Source.**
- **Theorem 1.1** (arXiv v2, p. 2): "For an odd prime number p, and a power q of p satisfying
  **q > 685090 p²**, the following holds. For any nonzero h ∈ F_q[T] we have
  #{f ∈ F_q[T] : |f| = X, f and f+h are prime} ∼ S_q(h) X / log_q²(X) as X → ∞ through powers of q.
  Moreover, we have a power saving (depending on q)."
- The zbMATH review of the 2022 Annals paper states the same condition, q > 685090 p² with p an odd
  prime, so the constant was not changed in revision.

**Verdict: correct.** "q a power of an odd prime p with q > 685090 p² (q fixed, degree growing)" matches,
and so does "with the Hardy–Littlewood asymptotic". The theorem also gives a power saving.

## 6. Zhang / Maynard / Polymath: 246 and k = 50

**Opened:** full text, Polymath, arXiv:1407.4897v4 (Res. Math. Sci. 1:12). Zhang 2014 and Maynard 2015
were not opened; their bounds are taken from the Polymath abstract.

**Source.**
- Abstract: Zhang H_1 ≤ 70 000 000. Polymath8 H_1 ≤ 4680. Maynard H_1 ≤ 600. This paper:
  "H_1 ≤ 246 unconditionally".
- **Theorem 1.4(i)**, p. 3: H_1 ≤ 246.
- **Theorem 3.2(i)**, p. 9: DHL[50, 2] unconditionally. DHL[k, j] means that every admissible k-tuple
  has, infinitely often, at least j of its translates prime.
- **Theorem 3.3(i)**, p. 9: H(50) = 246, the minimal diameter of an admissible 50-tuple (Figure 1 gives
  the tuple).

**Verdict: correct, one word should change.** "246" and "k = 50, which gives 246" are right. "For every
sufficiently large k (e.g. k = 50 …)" suggests an ineffective threshold. The proved statement is
DHL[50, 2], which implies DHL[k, 2] for every k ≥ 50, because an admissible k-tuple contains an
admissible 50-subtuple. Suggested wording: "for every k ≥ 50 (k = 50 gives 246), among any admissible k
shifts at least two give primes infinitely often". The attribution "Zhang, Maynard, Tao and Polymath
(2013–14)" is fine.

## 7. Chen 1973

**Opened:** not the original (Sci. Sinica 16 (1973) 157–176; no DOI, and zbMATH's web page served a bot
challenge). The zbMATH API record (Zbl 0319.10056) has no review text. Secondary: Pintz arXiv:1004.1065,
p. 1: "The celebrated theorem of Chen … asserts that there are infinitely many primes p for which p+2 is
either a prime or has exactly two prime factors."

**Verdict: consistent with the secondary source; the original was not checked.** "Infinitely many primes
p with p+2 a product of at most two primes" is the standard statement. Chen's P_2 counts prime factors
with multiplicity, so Ω(p+2) ≤ 2, which is what the K0/K0′ argument and `hyp_chen` use. Keep the label
"not opened"; LITERATURE should record that the statement rests on a secondary source.

## 8. Monsky 1996, Baier–Zhao 2007

`grep -i 'monsky\|baier'` over `research/paper-map/` (main.tex, data/, scripts/) finds **no
occurrence**. There is nothing to check. MRT19 cites a Baier–Browning–Marasingha–Zhao paper, but the map
paper does not use it.

## 9. Heath-Brown 1983, "Prime twins and Siegel zeros" (HB83)

**Opened:** not the original (Wiley/LMS served a Cloudflare challenge; Crossref has no abstract).
Two secondary sources were opened in full text:
- Tao–Teräväinen, arXiv:2109.06291, Definition 1.4 and Theorem 1.5(i), p. 2–3. A Siegel zero is a real β
  with L(β, χ) = 0 for a primitive quadratic (real) character χ of conductor q_χ, written
  β = 1 − 1/(η log q_χ) with η ≥ 10, the "quality". [HB83, Thm. 1]: for fixed distinct h_1, h_2,
  E_{n≤x} Λ(n+h_1)Λ(n+h_2) = S + O(1/log log η) uniformly for q_χ^{250} ≤ x ≤ q_χ^{300}.
- Matomäki–Merikoski, arXiv:2112.11412, p. 1: "Heath-Brown proved in 1983 that if there are infinitely
  many Siegel zeros, then there are infinitely many twin primes". Same normalisation β_0 = 1 − 1/(η log q),
  η ≥ 10, with range X ∈ [q^{250}, q^{500}].

The two secondaries disagree on the upper end of the x-range (q^{300} vs q^{500}). The map does not quote
the range.

**Precise hypothesis (from the secondaries):** there is an infinite sequence of real primitive characters
χ (mod q), q → ∞, each with a real zero β = 1 − 1/(η log q) of L(s, χ) such that **η → ∞ along the
sequence**, i.e. (1 − β) log q → 0. Twin primes follow from the asymptotic in the range
x ∈ [q^{250}, q^{300}].

**Verdict: the map's wording is acceptable but vague.** "A hypothetical real zero very close to 1 …;
an infinite sequence of such zeros would imply twin primes". Suggested wording: "if there are infinitely
many real primitive characters χ mod q whose L-function has a real zero β with (1 − β) log q → 0
(Siegel zeros of unbounded quality), then there are infinitely many twin primes (Heath-Brown
[HB83, Thm. 1], as restated in [TT22, Thm. 1.5(i)])". Keep the HB83 label "not opened", or relabel it
"via secondary (TT22, MM23)".

## 10. Murty–Vatwani, J. Number Theory 180 (2017) 643–659 (MV17)

**Opened:** full text, the published JNT version (journal header and pagination), from the Wayback
Machine snapshot 20250808094448 of https://mast.queensu.ca/~murty/TwinPrimes-Parity.pdf. The CDX index
lists the same content hash for all snapshots from 2022 to 2025.

**Source.**
- **(1.3), p. 646, EH_Λ(x^θ):** for every A > 0,
  Σ_{q≤x^θ} max_{y≤x} max_{(a,q)=1} |Σ_{n≤y, n≡a (q)} Λ(n) − y/φ(q)| ≪ x/(log x)^A.
- **(1.4), p. 646, "Shifted Möbius Elliott–Halberstam Conjecture" EH_{μ_h}(x^η):** for every A > 0,
  Σ_{q≤x^η} max_{y≤x} max_{(a,q)=1} |Σ_{n≤y, n≡a (q)} Λ(n)μ(n+h) − (1/φ(q)) Σ_{n≤y} Λ(n)μ(n+h)| ≪ x/(log x)^A.
  **The residue classes are all a coprime to q, with a max over a. The main term is the mean of Λ·μ_h
  itself, not 0.** The text below (1.4) says that assuming (1.2) with a stronger error term "would
  simplify" the conjecture, "but our main theorem below shows why we have not done this."
- **Theorem 1.1, p. 646:** "Let h ≠ 0 be a fixed even integer. Suppose that the conjectures
  EH_Λ(x^θ (log x)^C) and EH_{μ_h}(x^{1−θ}) are true for some fixed θ < 1 and a suitably large fixed C.
  Then (a) the assertions (1.1) [Σ Λ(n)Λ(n+h) ∼ S(h)x] and (1.2) [Σ Λ(n)μ(n+h) = o(x)] are equivalent.
  (b) Σ_{n≤x} Λ(n)Λ(n+h) ≥ (1 − o(1)) S(h)(1 − A_h)x, with A_h = Π_{p∤h, p>2} (1 − 1/(p(p−1)))."
- p. 646: twins follow from EH_Λ(x^θ (log x)^C) and EH_{μ_2}(x^{1−θ}). Under EH_Λ(x^{1−ε}), EH_{μ_2}(x^ε)
  suffices "for any small positive ε".
- **p. 647, remark:** the proof "goes through if we frame the equidistribution conjectures EH_Λ(x^θ) and
  EH_{μ_h}(x^η) for the fixed residue class n ≡ −h (mod q) instead of taking the maximum over all residue
  classes co-prime to q."
- p. 646: the source says BV gives EH_Λ(x^θ) "when θ < 1/2".

**Verdict.**
- §"Bilinear/Distributional" item ("Λ(n)μ(n+2) is equidistributed in arithmetic progressions relative to
  its mean, to level x^{1−θ}, together with equidistribution of the primes to level x^θ"): **correct**,
  with one omission. The primes' hypothesis is at level **x^θ (log x)^C**, not x^θ. That is why "at θ = 1/2
  the primes are needed slightly beyond Bombieri–Vinogradov" is right: BV gives x^{1/2}(log x)^{-B}.
  Suggested: "… equidistribution of the primes to level x^θ(log x)^C".
- "Murty–Vatwani: any fixed θ < 1": correct (Thm 1.1). The source writes θ < 1. Positivity θ > 0 is
  implicit; θ ≤ 0 would make the first hypothesis vacuous and the second EH at level ≥ x.
- "Moduli up to a fixed power x^α are enough … the mechanism of Murty and Vatwani": consistent with the
  p. 646 remark (EH_{μ_2}(x^ε) under EH). Note that this needs EH for the primes at level x^{1−α}, as the
  figure caption says.
- **Needs care:** §"Möbius-twisted sieve information": "It asks whether μ(n)a_n cancels on the multiples
  of d … For twins, a_n = 1[n−2 prime], it is the Murty–Vatwani hypothesis on μ(p+2)." MV's hypothesis is
  **not** a cancellation hypothesis. It asks for equidistribution relative to the mean
  (1/φ(q))Σ Λ(n)μ(n+h), which may be of order x; the authors chose this form on purpose (p. 646). By the
  p. 647 remark, the class n ≡ −h (mod q), i.e. q | n+h ("multiples of d"), suffices. So the "multiples of
  d" part is right, but "cancels" is wrong for MV. Suggested wording: "For twins, a_n = 1[n−2 prime], the
  corresponding hypothesis, in the form 'μ(n)a_n is equidistributed over the multiples of d relative to
  its total', is Murty–Vatwani's (their (1.4), restricted to the class n ≡ −h, which suffices by their
  remark on p. 647)."
- The sentence about Lichtman–Teräväinen ("Λ(n)μ(n+h), the quantity in Murty–Vatwani's hypothesis,
  cancels for almost all h ≤ H once H is a suitable power of log x") was checked against arXiv:2111.08912v3,
  abstract (full text opened). With k = ℓ = 1: Σ_{n≤X} μ(n+h)Λ(n+a) = o(X) for all but o(H) values of
  h ≤ H once **H ≥ (log X)^{1+ε}**. **Correct**; "suitable power" can be sharpened to (log x)^{1+ε}.

---

## Summary table

| # | claim in main.tex | verdict | corrected wording / precision |
|---|---|---|---|
| 1a | FI98: sieve level beyond x^{2/3} | correct | (R1) x^{2/3} < D < x, p. 1043. For twins, Theorem 2 (p. 1059) with (R3) over cubefree d < DL² |
| 1b | FI98 quote "we have no idea how to prove … (B)" | correct | cite p. 1046; full sentence "…we have no idea how to prove that the relevant sequence satifies the condition (B)" |
| 1c | (B): n "in a window around √x" | imprecise | "n in a range ending just below √x (√D/Δ < N < √x/δ)" |
| 2 | MRT19: almost all h ≤ H, H ≥ x^{8/33+ε} | correct | Thm 1.3(i); also H ≤ x^{1−ε}; exceptions O(H log^{-A}x). "Floor" sentence: say "their arguments" (fn. 4, p. 4) |
| 3 | KPP93: GRH, windows (log N)^{6+ε}; √H exceptions | correct | Cor. p. 276: H/(log N)^6 → ∞, exceptions O(H^{1/2}(log N)³); valid as stated after the 1995 corrigendum |
| 4 | Pintz: λ(p+d) = −1 i.o. for some even \|d\| ≤ 16 | correct | Thm 1 (arXiv p. 2), Liouville λ, d ≠ 0, either sign; d > 0 needs d ≤ 18 (Thm 1″) |
| 5 | SS22: q > 685090 p², p odd | correct | Thm 1.1; same constant in the Annals version (zbMATH review) |
| 6 | 246, k = 50 | correct, one word | "for every k ≥ 50" instead of "every sufficiently large k" (DHL[50,2], Thm 3.2(i); H(50) = 246, Thm 3.3) |
| 7 | Chen: p+2 has at most two prime factors | consistent (secondary only) | original not opened; Pintz p. 1 confirms |
| 8 | Monsky, Baier–Zhao | not in the paper | nothing to check |
| 9 | HB83: infinitely many Siegel zeros ⇒ twins | acceptable, vague | "infinitely many real primitive χ mod q with a real zero β, (1−β) log q → 0" (secondary: TT22 Thm 1.5(i), MM23 p. 1) |
| 10a | MV17 hypotheses and θ | correct with omission | primes at level x^θ(log x)^C (Thm 1.1, p. 646); twisted at x^{1−θ}, classes (a,q)=1, main term = own mean |
| 10b | "μ(n)a_n cancels on multiples of d … is the MV hypothesis" | needs change | MV asks equidistribution relative to the mean, not cancellation; class n ≡ −h suffices (p. 647) |
| 10c | LT22: Λμ_h cancels for almost all h, H a power of log x | correct | H ≥ (log x)^{1+ε} |

## Access log

| source | what was opened |
|---|---|
| FI98 | full text, arXiv math/9811186 (Annals pagination) |
| MRT19 | full text, arXiv 1707.01315v3 |
| KPP93 | full text (OCR of the publisher scan, earlier session); corrigendum: zbMATH review only |
| Pin10 | full text, arXiv 1004.1065v1; journal version not accessible |
| SS22 | full text, arXiv 1808.04001v2; Annals abstract page; zbMATH review of the Annals version |
| P8b | full text, arXiv 1407.4897v4 |
| Chen73 | not accessible; secondary (Pintz p. 1) |
| HB83 | not accessible (Wiley challenge); secondaries TT22 (2109.06291), MM23 (2112.11412), full text |
| MV17 | full text, published JNT version, via Wayback snapshot 20250808094448 |
| LT22 | full text, arXiv 2111.08912v3 (abstract checked) |
