# A27: has the k = 1 case of Ford's 2005 question been answered? (citation sweep)

Literature round, 2026-12-09. The format follows `prompts/06-literature-round.md`. The session agent set the task
for J. Reichardt's programme. Written by Claude (claude-opus-5-5). **Nobody outside this session has read this
report.** It edits nothing else in this repository. No computation was run. Files were fetched with curl into the
session scratchpad (not in the repository), and the sha256 values given below are from `sha256sum` on those files.
Context: A26 §2.2. There, the two-scale fake weight is a *candidate* answer to the k = 1 case of Ford's question.

**Short answer.** In the literature checked, the k = 1 case has **not been answered**. One unrefereed text of
unknown provenance (hexagonmath.org, 21 Nov 2026) restates Ford's question. It says the question "involves no Type II
information", studies a different question (Type II plus Hooley's condition), and does not claim the k = 1 case.
**Verdict: discussed but open, as far as checked.** The coverage has gaps (§3), so this does not license a novelty
claim (rule 12).

---

## 0. Status marks

- **read**: opened in this round, relevant passages seen. Not "checked": no proof was verified.
- **grep only**: the full text was opened and searched for "Ford", "Bombieri's asymptotic sieve", "(1.6)", "parity
  bias", "Hooley". It was not read beyond the hits.
- **abstract/title only**, **not opened**: as stated. These may not be cited for content.

## 1. Ford's question, exact (read)

Source: K. Ford, *On Bombieri's asymptotic sieve*, arXiv:math/0401215v1 (18 Jan 2004), Trans. AMS 357 (2005)
1663–1674. PDF sha256 `4af579dbe2af84c4539bce0ef4067a97364f68bf83ab53622a40a0baea5b86b3` (the same file as A26).

- **Setup (p. 1).** Ford writes A_d(x) = Σ_{n≤x, d|n} a_n and postulates a multiplicative g with
  A_d(x) = g(d)A(x) + r_d(x), "where A(x) is an approximation to A_1(x)".
  **R(ν): ∀B > 0, Σ_{d≤x^ν} |r_d(x)| ≪_{ν,B} A(x)/log^B x.** The sum runs over *all* d ≤ x^ν, not only
  squarefree d. He also requires "mild growth conditions on A(x) and regularity conditions on g", which are not
  specified. Both are "trivially satisfied if A(x) = x and g(d) = 1/d (here H = 1)" (p. 2).
- **Sign.** The abstract says "a sequence (a_n) of non-negative real numbers". The introduction says "a sequence
  (a_n) of positive real numbers (e.g. the characteristic function of a set …)". The question itself (p. 3) does not
  repeat a sign condition. All of Ford's constructions satisfy (2.3) 0 ≤ a_n ≤ 2, and a remark after Theorem 1 gives
  a_n ∈ {0,1,2}. **Reading: non-negative is part of the setup, and boundedness is not required by the question.**
  A matching construction should be non-negative. Bounded is safest.
- **(1.3)** S_k(x) := Σ_{n≤x} a_n Λ_k(n) ∼ kHA(x)(log x)^{k−1}, with Λ_k = μ ∗ log^k. For k = 1 this reads
  S_1(x) ∼ HA(x), the prime sum.
- **The question, verbatim (p. 3).** "it is natural to inquire whether or not, for each ν < 1, there are sequences
  (a_n) satisfying R(ν) and also (1.6) P(x) ≪_B x(log x)^{−B} (∀B > 0), but failing (1.3). We cannot as yet answer
  this question entirely, but for all ν < 1, we can construct sequences satisfying R(ν) and (1.6), but failing (1.3)
  for all k ≥ 2. These sequences do satisfy (1.3) for k = 1."
  Here (1.5) P(x) = Σ_{n≤x} a_n μ(n). Note that (1.6) has x on the right, not A(x).
- **Theorem 2.** "Fix ν ∈ (0,1). There is a sequence (a_n) which satisfies R(ν), (1.6) and for which (1.3) fails for
  all k ≥ 2."
- **Shape of the objects.** The ν is fixed first and the sequence may depend on it. The sequence is a single
  infinite sequence; Ford builds it on blocks I_j = (x_j, x_{j+1}] with x_{j+1} = x_j(1 + e^{−c₁√log x_j}), (2.2).
  The question is asymptotic in x. **A per-x family (as in Ford–Maynard, or the one-scale form of A26) does not
  match it; the glued version of A26 §2.2 is what has to be checked.**
- **Hooley variant (pp. 3–4).** Σ_{d≤x^α} |Σ_{n≤x, d|n} μ(n)a_n| ≪_B x(log x)^{−B}. Ford says his Theorem 1
  sequences satisfy this for α < 1 − ν, and that "the case α + ν > 1 remains open". **Caution:** the hexagon text
  (§2 below) asserts that this remark "does not hold as printed": for Theorem 1's sequences the d = 1 term is
  ≫ x/log x infinitely often, consistent with Ford's own "global parity bias" sentence at (1.5). I have not checked
  that assertion. A26 §2.1 quotes Ford's remark without the caveat.

## 2. Citing works

**Counts.**
- OpenAlex lists W1500500692 with 4 citing works.
- Crossref `is-referenced-by-count` is 1.
- Semantic Scholar lists the arXiv record with 30 citations. Most are misattributions: the citing paper's
  bibliography cites Friedlander–Iwaniec 1978 or Ramaré 2010 (both also titled *On Bombieri's asymptotic sieve*), or
  another Ford paper.
- Google Scholar was not queried.

| work | how checked | cites Ford 2005? | treats the k = 1 question? |
|---|---|---|---|
| Ford–Maynard, *On the theory of prime producing sieves*, arXiv:2407.14368 (v1 is the only version, per the arXiv API) | read (A26) + grep only | bibliography [8]; no in-text "[8]" recovered from the text extraction | no. Setup is Type I + Type II, per-x; no parity-balance condition |
| Ford, Oberwolfach Report 51/2025 abstract "Prime producing sieves" (pp. 2727–2729), sha256 of the full report not recorded | read | no (cites FM) | no. Q1/Q2 on Type I/II; reports a prime-free example at ν = 0.163 |
| Ford, slides "Toward a theory of prime producing sieves" (ford126.web.illinois.edu/prime_sieves_RHB70.pdf), sha256 `68e495fb…99703` | read | states "Theorem (KF, 2005). The conclusion need not hold if A_d is well-behaved up to x^γ for a fixed γ < 1." | no mention of (1.6) or k = 1 |
| Ford, *Sieve methods lecture notes*, Spring 2023 (ford126.web.illinois.edu/sieve2023.pdf), sha256 `3b907045…672f2` | grep only | no "asymptotic sieve" or "parity bias" hit | no. §1.7.4 and §4.2 give Selberg's example only |
| D.H.J. Polymath, *Variants of the Selberg sieve…*, arXiv:1407.4897 | grep only | bibliography item 15; no in-text hit recovered | no. §8 parity heuristic, no (1.6) |
| Friedlander–Iwaniec, *Exceptional zeros, sieve parity, Goldbach*, Essent. Number Theory 1 (2022) (msp PDF) | grep only | **no** (S2 misattribution) | describes Bombieri's δ(x) picture; no Ford |
| W. Aquila, *Hooley's twisted cancellation below level 4/15 does not force primes*, hexagonmath.org/pdf/2611.00798v1, dated 21 Nov 2026, sha256 `9d55e798…8f307` (found by web search; not in any citation index) | read: abstract, §1.1–1.3, §1.8, §2.1 | yes, [3] | **discusses, does not answer** (quotes below) |
| Motohashi math/0505521; Debouzy 1907.06393; Sofos 2606.15698; Zheng 2512.22798; Ramaré–Viswanadham 2509.23260; Ramaré–Sedunova–Sharma 2201.08076 | grep only | **no**: they cite FI 1978 / Ramaré 2010 | — |
| Tao 1201.6656; Koukoulopoulos 1111.2659, 1203.0596, 0905.0163; Chandee–David–Koukoulopoulos–Smith 1405.6923; Parks 1403.5810; Helfgott 1305.2897 | grep only | **no**: other Ford papers or none | — |
| Ramaré, *On Bombieri's asymptotic sieve*, JNT 130 (2010) | abstract only (HAL bot wall; Elsevier) | (S2 says yes) | abstract: the error term for n with at most two prime factors; not the question |
| Friedlander, *Producing prime numbers via sieve methods*, LNM 1891 (2006) | **not opened** (paywall) | per OpenAlex, yes | unknown |
| Alkan–Göral, JNT 2013; Robles–Roy, J. Aust. MS 2020 | title only (bot wall / no OA) | per index, yes | unlikely from title; unknown |
| Helfgott 1404.2224, 1312.7748, 1205.5252; Matomäki 2012; He 2016; Ahlgren 2010; Ramaré *Some steps…*; de la Bretèche–Drappeau 2017/2020; Bisain et al. | not opened | probably misattributions | not checked |
| Friedlander–Iwaniec, *Opera de Cribro* (2010), chapter on the asymptotic sieve | **not opened** | unknown | unknown |

**The hexagon text, quoted.**
- On Ford's question (p. 2): "Ford asked whether, for each Type I level ϑ < 1, there are sequences with Type I
  information at level ϑ and no global parity bias, Σ_{n≤x} μ(n)a_n ≪_B x(log x)^{−B}, for which Bombieri's asymptotic
  formulas … fail. He constructed such sequences for which they fail for every k ≥ 2 and hold for k = 1, the case of
  primes [3, p. 1665 and Theorem 2]."
- On its own scope: "**Ford's question involves no Type II information; this paper studies what (Par) and (H_α) do
  when Type II information is added.**"
- Its Theorem A gives per-x, bounded, prime-free families supported on (x/2, x]. They have Type I level **1/2 only**
  (γ = 1/2), Type II for ν < η, and (H_α), whose d = 1 term is the dyadic parity condition (Par) on w = a − 1.
  Each case rests on a computer-assisted certificate.
- Its Theorem B: (Par) with γ = 1/2 forces primes once the Type II range is ≥ 0.116.
- Its Theorem A does not reach Type I levels above 1/2, is per-x, and needs certificates. It is therefore not an
  answer to Ford's k = 1 question for ν ∈ [1/2, 1), and the text does not claim to answer it.
- Provenance: author and venue unknown. The ID "2611.00798" is an unrelated cond-mat arXiv paper (checked via the
  arXiv API). By rule 11 the text is not "known".

## 3. Verdict and gaps

- **Verdict: discussed but open.** No source opened answers the k = 1 case. The only text that discusses it after
  2005 (hexagon, unrefereed) explicitly sets it aside. Ford's own later material (2023 notes, the RHB70 slides,
  OWR 2025, FM 2024) does not return to it.
- **Gaps a referee would close first:**
  1. Opera de Cribro, the chapter on the asymptotic sieve;
  2. Friedlander's 2006 CIME notes;
  3. a Google Scholar / MathSciNet "cited by" list. MathSciNet is the reliable one, and the indices here disagree
     (1 / 4 / 30).
  4. Ramaré 2010, full text.
  Until these are closed, A26's construction stays a candidate. "Apparently not in the literature citing Ford 2005
  that was checked on 2026-12-09" is the strongest wording allowed.
- **Matching conditions for A26's construction** (from §1):
  - non-negative, ideally bounded;
  - R(ν) with A(x) = x and g = 1/d, over all d ≤ x^ν, for the given ν (A26 claims all ν at once, which is stronger);
  - (1.6) with initial-segment sums n ≤ x;
  - S_1(x) not ~ x;
  - **a single sequence (glued), not a per-x family.**
