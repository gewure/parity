# A21: the weakest open statements in the empty cell (sign of λ at p+2), and the ladder up to twins

*Literature round, 8 Dec 2026. Model sub-agent (claude-opus-5-5) briefed by the session (so not independent
of it; R38). Nobody else has read this report. Prompt: `prompts/06-literature-round.md`. No computation.*

**Status marks.** **read (model)**: I opened the PDF (arXiv, extracted with `pdftotext`) and saw the
statement; page or section given. **abstract only**: abstract or search-engine summary only.
**secondary**: seen quoted in another source I read; the primary source was not opened. **memory**: not
used. Nothing below is "read (human)".

**Sources opened this round (PDF, read (model)):**
- Pintz, arXiv:1004.1065v1, all of §§1–2 (pp. 1–5) and §5 (pp. 12–15). Published as Indag. Math. (N.S.) 26 (2015)
  883–896 (bibliographic data from LWW's reference [20]; the published version was not opened).
- Teräväinen, arXiv:2010.07924v4 (Amer. J. Math. 146 (2024)), §§1–3 (pp. 1–8) and the start of §7 (pp. 27–29).
- Goldston–Graham–Pintz–Yıldırım (GGPY), arXiv:0803.2636v1, introduction (pp. 1–3).
- J. Wu, arXiv:0705.1652 (Acta Arith. 114 (2004) 215–273), §1 (pp. 1–5).
- Lü–Wang–Wu (LWW26), arXiv:2610.20242, §1 (pp. 1–4) and the bibliography (re-read; A6 audited the paper).
- Lichtman (Li26), arXiv:2611.28392v1, §1 (pp. 1–2) (re-read; A6 audited the paper).

**Not opened:** the AIM problem list (aimpl.org: expired TLS certificate; I did not bypass it, so Sarnak's
Problem 5.2 is **secondary, via LWW p. 3**). Not opened either: Hildebrand 1989 (PLMS 59, 209–232),
Srinivasan (arXiv:2104.15004, **abstract only**), Lichtman–Teräväinen (arXiv:2111.08912, **abstract only**),
Tao–Teräväinen on Siegel zeros (JLMS 106 (2022), **secondary via LWW**), Cassaigne–Ferenczi–Mauduit–Rivat–Sárközy
2000 (**secondary via Teräväinen**), and Carella arXiv:2206.12956 (search hit only; an unrefereed claim; do not
use).

---

## Q1. λ(p+2) = −1 infinitely often? λ(p+2) = +1? μ(p+2) = ±1? Other fixed even h?

### Answer
**For a prescribed shift, both signs are open in the refereed literature: λ(p+2) = −1 infinitely often, and
λ(p+2) = +1 infinitely often. The same holds for every fixed h.** Both signs are *claimed*, for μ and hence
for λ, by an unrefereed 2026 preprint (LWW26, Thm 2).

### Evidence
1. **Pintz, arXiv:1004.1065, abstract and p. 1 (read (model)).**
   > "However, due to the parity problem we do not know whether p+2 has an odd (or even) number of prime
   > factors infinitely often."

   p. 1:
   > "it is not known whether there are infinitely many primes p such that p + 2 has an odd number of prime
   > factors."

2. **Pintz, p. 3: the EH sentence requested, quoted exactly.**
   > "The Bombieri–Vinogradov theorem asserts that ϑ = 1/2 is an admissible level, while the
   > Elliott–Halberstam conjecture states that ϑ = 1 is admissible too. If ϑ is larger we can get closer to
   > the original conjecture stating λ(p + 2) = −1 infinitely often. For ϑ > 0.729 we can prove (see
   > Theorem 7) the existence of infinitely many pairs n1, n2 with |n1 − n2| ≤ 2, n1 ∈ P, λ(n2) = −1.
   > However, even assuming the Elliott–Halberstam conjecture we cannot prove the existence of infinitely
   > many primes p with λ(p + d) = −1 for even a single a priori given d."

   **Caveat (the programme's reading, not Pintz's words):** this is a statement about the reach of
   *his method*. It is not an impossibility theorem. The supporting theorem-level fact is Selberg/Bombieri
   parity (A1).

3. **GGPY, arXiv:0803.2636, p. 2 (read (model)).**
   > "while Chen's method yields that p + 2 (or 2p + 1) has infinitely often at most two prime factors, the
   > method is unable to specify the parity of the number of prime factors of p + 2 (or 2p + 1). As a
   > result, the seemingly much easier assertion that for infinitely many primes p, p + 2 (or 2p + 1) has an
   > odd (or even) number of prime factors, is still open [8, p. 310]."

   Here [8] is Hildebrand, *Erdős' problems on consecutive integers* (2002) (not opened).

### Does λ(p+2) = +1 infinitely often follow from Chen plus the twin upper bound?
**No.** The constants, from Wu 2004 §1 (read (model)), with Π(x) = C x/(log x)², C = 2∏_{p>2}(1 − (p−1)^{−2}):
- Thm 4: π_{1,2}(x) := #{p ≤ x : Ω(p+2) ≤ 2} ≥ 1.104 Π(x). Chen's original constant was 0.335; Cai had 1.0974.
- Thm 3: π_2(x) ≤ 3.3996 Π(x).

Since 1.104 < 3.3996, subtracting the twins does not leave a positive count of p with Ω(p+2) = 2.
- What does follow is only a disjunction: either twins are infinite (λ(p+2) = −1 infinitely often), or
  p+2 = p₁p₂ infinitely often (λ(p+2) = +1 infinitely often).
- That disjunction is trivial anyway, since λ(p+2) takes *some* value for every p.
- Pintz's Remark after Thm 1′ (p. 2) treats the +1 case as parallel to −1 ("remains true if λ(p+d) = −1 is
  replaced by λ(p+d) = 1"). Neither sign is known for a prescribed d.

### What is known unconditionally (Pintz, read (model))
- **Thm 1:** there is an even d, 0 < |d| ≤ 16, with λ(p+d) = −1 for infinitely many p.
- **Thm 1″:** there is an even d with 0 < d ≤ 18.
- **Thm 1′:** either some |d| ∈ {2, 4, 8} works, or liminf(p_{n+1} − p_n) ≤ 16. The second alternative is
  still not known; Polymath 8b gives 246.
- **Thm 2:** there are an odd b ≤ C and 0 < |d| ≤ 30 with P⁻(p+d) > p^c and Ω(p+d) = b infinitely often,
  i.e. an odd almost prime at an unspecified shift.
- **§5, (5.12):** the set D₀ of even d with λ(p+d) = −1 infinitely often has lower density ≥ 2/273.
  The text below (5.12) writes "λ(p+d) = 1" once where (5.3) defines D₀ with −1; this looks like a slip
  in the paper.
- **(5.14):** the count is only ≥ N exp(−C log N / log log N) for some d ∈ D₀.
- **Ingredients:** GPY weights, Bombieri–Vinogradov, and Siegel–Walfisz for λ ((3.11)).

### μ(p+2) = ±1
- Open in the refereed literature, in both signs.
- **LWW26, Thm 2 (p. 3, read (model), unrefereed):** for κ = ±1, #{p ≤ x : μ(p+2) = κ} =
  (½∏_{p>2}(1 − 1/(p(p−1))) + o(1))π(x). This follows from their Thm 1, Σ_{p≤x} μ(p+2) = o(π(x)), together
  with the density of squarefree p+2.
- Since μ(n) = ±1 implies λ(n) = μ(n), **LWW Thm 2 would give both λ(p+2) = −1 and λ(p+2) = +1 infinitely
  often, each for a positive proportion of primes.**
- Status: claim in an unrefereed preprint. A6 found the core argument adapted from an inaccessible OpenAI
  preprint, with ChatGPT credited.
- **Li26, Thm 1.2:** Σ_{p≤X} μ(p+2) ≪ π(X)(log X)^{−1/2+ε}. Per A6 this is stated but not proved in the paper.
  Li26 p. 2: "The proof techniques apply equally with the Liouville function λ in place of µ, and with an
  arbitrary fixed shift n + h with h ≠ 0". The surrounding text shows that this sentence is about Thm 1.1
  (binary Chowla), not explicitly about Thm 1.2.

### Sarnak's AIM Problem 5.2 (secondary, via LWW p. 3)
- LWW quote it as: "It would even be interesting to show that both sets {p : λ(p − 1) = 1} and
  {p : λ(p − 1) = −1} are infinite."
- LWW also attribute to Sarnak 5.2 the upper bound Σ_{p≤x} λ(p+h₁) < (1−ε)π(x).
- Not verified at the source. Note that the problem is posed at the shift **−1** (odd shift, even p−1).
- LWW Remark 4: OpenAI (Oct 2026, unrefereed) "stated that there are infinitely many primes p such that
  µ(p − 1) = 1". OpenAI's work is on the programme's do-not-use list (LITERATURE.md, OAI26).

### Averaged shifts
These results are about almost all h. They do not reach h = 2 (rule 9).
- **Lichtman, Q. J. Math. 73 (2022) (arXiv:2009.08969, abstract only):** Σ_{h≤H} Σ_{p≤X} μ(p+h) = o(Hπ(X))
  when log H/log log X → ∞.
- **Lichtman–Teräväinen, Forum Math. Sigma 10 (2022) e57, Cor. 1.4 (abstract only; also as quoted by LWW
  p. 3):** Σ_{p≤x} μ(p+h) = o(π(x)) for all but o(H) shifts h ≤ H, when (log x)^{1+ε} ≤ H ≤ x.
  The abstract says this extends to non-pretentious g, so presumably to λ; not checked.

---

## Q2. Landau's n² + 1

**Both signs of λ(n²+1) occur infinitely often. This is known, refereed, and proved by algebra, not by a
sieve.**

- **Teräväinen (read (model)).**
  - Thm 2.3 (p. 2): for P(x) = ∏_{j≤k}((x+h_j)² + 1) with distinct h_j, both values λ(P(n)) = ±1 occur
    infinitely often. Take k = 1 for n² + 1.
  - The proof (§7, p. 28) is algebraic, in four steps:
    1. the recurrence makes η(n) = λ(n²+1) eventually periodic;
    2. a three-variable functional equation from (x²+1)(y²+1)(z²+1) = (xyz−x−y−z)² + (xy+yz+zx−1)²;
    3. solving that equation;
    4. the negative Pell equation (Legendre), which gives the contradiction.
  - Thm 2.3 asserts **no positive density**, unlike Cor. 2.1 and Thm 2.2 (≫ x).
- **Problem 3.1 (p. 8):** "Show that for every integer d ≠ 0 we have λ(n² + d) = −1 for infinitely many
  n ≥ 1." This is immediately followed by "Very recently, this problem was solved by Srinivasan [46]".
  [46] is Srinivasan, *Infinitely many sign changes of the Liouville function on x² + d*, Proc. AMS 150 (2022)
  3799–3809 (arXiv:2104.15004, abstract only; method: genus theory of binary quadratic forms).
- **Earlier: Borwein–Choi–Ganguli** (Canad. Math. Bull. 56 (2013); secondary via Teräväinen p. 8). For an
  irreducible quadratic, one sign change past an explicit N_P forces infinitely many.
- **The +1 sign for n² + 1** also follows elementarily from (n²+1)((n+1)²+1) = (n²+n+1)² + 1, which rules
  out "λ(n²+1) = −1 eventually". The identity is checked by hand at n = 1, 2. That this is the classical
  argument (CFMRS 2000) is **inference, not verified**.
- **Still open** (Teräväinen pp. 2, 7–8):
  - (1.1) Σ_{n≤x} λ(P(n)) = o(x) for P with a nonlinear irreducible factor ("wide open").
  - Positive density of either sign of λ(n²+1): not found anywhere; presumed open.
  - Problem 3.2, λ(n³+2) = −1 infinitely often.
- **So for n² + 1 the "infinitely often" sign rung has fallen, while density and mean zero have not.** The
  break uses a multiplicative composition law on the *values* of the polynomial: products of values are
  again values (a norm-form identity).
- **Our inference, not a source:** the set {p + 2 : p prime} has no such law. A product of two numbers of
  the form p+2 is not of that form, and the primality condition breaks any recurrence. Teräväinen's
  route therefore has no evident analogue for shifted primes. Teräväinen p. 7 says why sign changes
  need to bypass parity ("Finding sign changes in the sequence λ(P(n)) requires bypassing the parity
  problem in sieve theory") and that the Pell route "makes the problem much more algebraic in nature and
  hence avoids the aforementioned difficulties".
- **Same lesson in GGPY Thm 1 (read (model), p. 3):** Ω(x) = Ω(x+1) = A for every A ≥ 4 infinitely
  often. For odd A this gives λ(x) = λ(x+1) = −1 with the value specified. GGPY say the parity problem is
  there "not bypassed but overcome". There is **no prime condition** in it, so it is outside the empty cell.

---

## Q3. Known statements weaker than twins, parity-sensitive at the fixed shift 2

**None found, at shift exactly 2, in the refereed literature.** What exists:

| statement | hypothesis | status |
|---|---|---|
| ∃ even d, 0<\|d\|≤16 (or 0<d≤18): λ(p+d) = −1 i.o.; density(D₀) ≥ 2/273 | none (BV + Siegel–Walfisz for λ) | **known**, Pintz Thm 1, 1″, (5.12), read (model) |
| ∃ odd b ≤ C, 0<\|d\|≤30: P⁻(p+d) > p^c, Ω(p+d) = b i.o. | none | **known**, Pintz Thm 2 |
| ∃ d, 0<\|d\|≤2: λ(p+d) = −1 i.o. (d may be ±1) | primes have level ϑ > 0.729 **and** λ has level ϑ ((2.2)) | **conditional**, Pintz Thm 7 / Remark A |
| TPC **or** λ(p±1) = −1 i.o. | same, ϑ > 0.729 | conditional, Pintz Remark B |
| Ω(p+d) = b odd, P⁻ > p^c, d = 2 or −4 (or d = 4 or −2), unless liminf gaps ≤ 6 | ϑ > 0.924 | conditional, Pintz Remark D |
| Σ_{p≤x} μ(p+2) = o(π(x)), hence both signs i.o. | a Siegel zero exists | **secondary** (Tao–Teräväinen JLMS 2022, as summarised by LWW p. 2: (1.2) for all k ≥ 0, ℓ ≤ 2); with a Siegel zero, twins also follow (Heath-Brown 1983, memory, LITERATURE HB83) |
| twins | EH_Λ(x^θ) + "shifted-Möbius EH" for Λ(n)μ(n+2) at x^{1−θ} | Murty–Vatwani Thm 1.1 (read (model), A7) |
| Σ_p μ(p+h) = o(π(x)) for almost all h ≤ H, H ≥ (log x)^{1+ε} | none | Lichtman–Teräväinen 2022 (abstract only); **not h = 2** |
| Σ_p μ(p+2) = o(π(x)); both signs of μ(p+2), hence of λ(p+2), i.o. with density | none | **claimed, unrefereed** (LWW26 Thms 1–2; Li26 Thm 1.2 stated, not proved per A6) |

Searched for and **not found**:
- a log-averaged Σ_p λ(p+2)/p = o(log log x);
- λ(p+2) restricted to p in progressions;
- any GRH-conditional parity statement at shift 2.

Under EH, Pintz's sentence above and Bombieri's asymptotic sieve (TaoB, A1) say that level of
distribution alone does not decide it.

---

## Q4. The ladder (shift 2; "→" means "implies")

**The ladder is not a chain: it forks.** TPC and the cancellation statement L4 are independent rungs. They
meet only at the bottom, at L1.
- Twin primes are a density-zero subset of the primes, so TPC says nothing about Σ_p λ(p+2).
- L4 says nothing about the almost-prime p+2. A6: the twins lie entirely in LWW/Li26's exceptional set.

| rung | statement | status |
|---|---|---|
| L0 | ∃ d ∈ {2,…,18} even: λ(p+d) = −1 i.o.; or ∃ \|d\| ≤ 30 with an odd almost prime at p+d | **known** (Pintz) |
| L0′ | same with \|d\| ≤ 2 (d = ±1 allowed) | **open; known under ϑ > 0.729 + λ-BV at ϑ** (Pintz Thm 7). EH (ϑ = 1) suffices if λ has level 1 too |
| **L1** | **λ(p+2) = −1 for infinitely many p** (Ω(p+2) odd i.o.) | **open; Pintz: his method does not give it even under EH** (prescribed d); implied by TPC and by L3; **claimed via LWW26 Thm 2 (unrefereed)** |
| L1′ | λ(p+2) = +1 i.o. (Ω(p+2) even i.o.) | **open**; same status as L1; implied by ¬TPC (Chen), *not* by TPC; claimed via LWW26 Thm 2 |
| L1″ | both signs i.o. (a sign change of λ at shifted primes; the n²+1 analogue is known, Q2) | open; claimed via LWW26 |
| L2a (twins branch) | ∃ odd b ≤ C: Ω(p+2) = b, P⁻(p+2) > p^c, i.o.: an odd almost prime at the prescribed shift | **open; reachable under ϑ > 0.924 only as "d = 2 or d = −4", or else gaps ≤ 6** (Pintz D) |
| L2b (cancellation branch) | #{p ≤ x : λ(p+2) = −1} ≥ δπ(x), i.e. Σ_p λ(p+2) ≤ (1−2δ)π(x) (Sarnak-type, cf. Problem 5.2 at shift −1) | open; claimed via LWW26 |
| L3 | Σ_{p≤x} λ(p+2) = o(π(x)) (Hildebrand 1989 folklore, per LWW p. 3) | **open for λ**; for μ **claimed, unrefereed** (LWW26 Thm 1). For λ only "very likely applicable" (LWW Remark 1), not claimed |
| L4 | L3 with rate π(x)(log x)^{−1/2+ε} | for μ, **stated but not proved** in Li26 (A6) |
| T1 | π₂(x) → ∞ (twin prime conjecture) | open; known under a Siegel zero (HB83, memory) or Murty–Vatwani's two EH-type hypotheses |
| T2 | π₂(x) ≫ x/(log x)²; then L2a holds with b = 1, at density Π(x) | open (upper bound 3.3996 Π(x) known, Wu Thm 3) |
| T3 | π₂(x) ~ Π(x) (Hardy–Littlewood) | open |

Implications: T3 → T2 → T1 → L2a → L1. Separately, L4 → L3 → L2b → L1″ → L1 and L1′.

Our reading of the table:
- **L1 is the weakest open statement at the prescribed shift 2 that twins imply.**
- **L2a is the weakest that is on the twins branch and that a sieve would hand over to twins.** Its
  odd-Ω part is exactly where Selberg's example (A1) bites.
- The cancellation branch (L2b–L4) is where the 2026 preprints work. By A6, it does not feed T1.

---

## What a referee would ask that we have not looked at
1. The AIM Problem 5.2 text itself. LWW's paraphrase moves it from λ(p−1) to λ(p+h₁).
2. Whether Maynard–Tao weights shrink Pintz's |d| ≤ 16 (Thm 1) or |d| ≤ 30 (Thm 2). Searched, nothing
   found. This is the cheapest possible "progress" item and should be checked before any claim on L0-type
   statements.
3. Hildebrand 1989: what it proves about multiplicative functions on p+1. Not opened.
4. Whether L1 is implied by anything weaker than L2b, for example a lower bound for #{p : μ(p+2) = −1} of
   any size.

## Do-not-claim items this round supports
- **Do not say** "λ(p+2) = +1 infinitely often follows from Chen's theorem". Chen's constant is
  1.104 Π(x) against the twin upper bound 3.3996 Π(x) (Wu 2004).
- **Do not say** "Pintz proved that EH cannot give λ(p+2) = −1". He says his method cannot.
- **Do not say** "λ(n²+1) = −1 i.o. is open". It is known (Teräväinen Thm 2.3; Srinivasan 2022).
- **Do not say** "both signs of λ(p+2) are known". They are claimed only through LWW26 Thm 2, unrefereed.
- **Do not place** Σ_p λ(p+2) = o(π(x)) on the route to twins. TPC does not imply it, and it does not
  imply TPC. They share only the rung L1.
