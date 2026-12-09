# A25 — ulamnd's band u ≈ H^{1/3} against GMPP's "hard barrier at 1/3"

Literature round, 2026-12-09. The format follows `prompts/06-literature-round.md`. Directed by J. Reichardt (the session
agent set the task). Written by Claude (claude-opus-5-5). **Nobody outside this session has read this report.** It edits
nothing else in this repository, and nothing in ulamnd or leancoop.

**Question.** Is the open band u ≈ H^{1/3} of J. Reichardt's ulamnd programme (paper V, §"What remains") the same
obstruction as the "hard barrier at 1/3" of Grimmelt–Merikoski–Pandey–Pascadi (GMPP)?

**Short answer (our analysis).** No. The two 1/3's come from different sums, different averaged parameters and
different inequalities. They are related only loosely: both live in the family of quadratic polynomials aℓ² + h,
and both programmes draw on the same Grimmelt–Merikoski 2025 paper, though in neither case at GMPP's barrier.
There is one numerical coincidence: measured against the size X of the polynomial values, both thresholds sit at a
coefficient of size X^{1/3} (§2.3). No common lemma was found that produces both. Neither programme's partial
results move the other's threshold. Neither bears on twin primes.

---

## 0. Sources and status marks

- **read**: I opened the text and saw the statement myself. "Read" is not "checked"; no proof was verified.
- **read (cited)**: I saw the statement quoted inside a source I opened, not in the original.
- **memory, unverified**: not checked in this round; may not be cited.
- **our analysis**: an argument made here; no source; not a theorem.

| source | what was opened | mark |
|---|---|---|
| ulamnd @ b65dd36, `README.md` | whole | read |
| ulamnd `research/paper-V/main.tex` (1 Oct 2026, corr. 16 Nov) | whole: abstract, §1, Lemmas K, E, B, Cor. B, Theorem M with proof, §"small dilations" (normal form, Lemma Aoff, Remark CGM, Theorem S, Step S1, the budget), §"What remains" | read |
| ulamnd `research/paper-III/main.tex` | related-work paragraph, l. 170–186 only | read |
| ulamnd `research/explore/PROOFS-uniform.md` | §31, §32, §38, §39, §40 (headline), §41, §42 (head) | read |
| ulamnd `research/LITERATURE-uniformity.md` | l. 15–30 and entry 1 (GM 2505.00493) | read |
| ulamnd `research/KNOWLEDGE.md` | F48, F49 (l. 615–625) | read |
| GMPP, arXiv:2610.41356 v1 | refetched with curl, sha256 `a5bbd01a8fa3e6a8…f921fddf54c` (same file as A18), `pdftotext -layout`, 3880 lines, same line numbers as A18. Opened: l. 40–200 (§1), l. 230–300 (§2.2–2.3, Props 2.1–2.4), l. 420–540 (§2.5 Type II sketch), l. 1640–1760 (§6, Theorem 6.1, proof of Prop 2.3), l. 3830–3845 (bibliography) | read; §8 itself via A18 |
| A18 (`../2026-12-08/A18-GMPP-h-average.md`) | whole | our earlier model reading; used for §8 line references |
| A17 | GMPP rows only | as corrected by A18 |
| Grimmelt–Merikoski arXiv:2505.00493 and 2505.00489 | **not opened in this round**. Statements reach this report through ulamnd paper V, `LITERATURE-uniformity.md` entry 1, and GMPP §6 | read (cited) |
| Bourgain–Garaev, Acta Arith. 164 (2014); Izv. Math. 78 (2014) | not opened. Statements reach this report through paper V Lemma B and Cor. B, and PROOFS §38 | read (cited) |

GMPP is a fresh, unrefereed preprint with an AI-use statement (l. 190–193); by rule 11 it is not "known". ulamnd paper V
says of itself: "No human expert has checked this paper" (verification remark before §"What remains"); its theorems are
model-read, not refereed. Nothing below promotes either.

---

## 1. Q1 — the two barriers, stated

### 1.1 ulamnd (paper V; read)

- **Object.** f = t² + bt + c, monic, irreducible, no fixed prime divisor, discriminant D. Paper III writes the Cesàro
  off-diagonal of the *pair singular series* as Off*_f(H) = P(1) Σ_u λ(u)ω(u) 𝒫_u(H/u), one *piece* per squarefree
  dilation u. The weight is w(u) = P(1)λ(u)ω(u), with Σ_{u≤t}|w(u)| ≪ t (paper V §1–§2).
- **The piece.** With Y = H/u,
  𝒫_u(Y) = Σ_{d′ admissible} (λ(d′)/d′) Σ_{x mod d′ : u²x² ≡ D} B^{(Y)}_{d′}(⟨x⟩),
  a discrepancy of the roots of u²x² ≡ D (mod d′) against a Cesàro window of length Y. Here d′ is squarefree, made of
  split primes, and coprime to 2Du. After Step S1 of Theorem S, the piece is "count minus density times mass" for the
  polynomial Q_u(ℓ) = aℓ² + h, where a = Pu′² is essentially u² and h = |D|/(Ps²) = O_D(1):
  ½ Σ_{ℓ≠0, k | aℓ²+h} (Y − |ℓ|)⁺ − (ϱ(k)/2k)·Y². The weight is λ(k) on the moduli, and only k ∈ [Y^{1−δ}, Y^{1+η}] matter.
- **What is wanted.** Every dyadic block u ∼ U has trivial size ≍_f H. The target is Off* = c_off H + O(H), i.e. paper I's
  Hypothesis (E), or + o(H) for the constant A_f. So each block needs a power saving, uniformly in u (paper V §1;
  PROOFS §31–§32).
- **Exponent coordinate.** α = log u / log H. α = 1/3 is the same as u² ≍ Y (u³ = H). The leading coefficient is then
  as large as the root length and as the moduli.
- **Where the 1/3 comes from, from below (Theorem S, D < 0).** The kernel method of Grimmelt–Merikoski runs at level
  q = a·q₀. The per-piece bound is
  𝒫_u ≪ Y·(u²/Y)^{(1−2θ)/2}·H^{Λ} + Y·H^{−t}
  (paper V, end of §Theorem S; θ = 7/64). The saving disappears at u² = Y. Paper V's words: "the kernel method's
  diagonal, the number of orbits of the family, is ≍ u, and at u ≍ Y^{1/2} it meets the trivial bound." The
  off-diagonal is not the limit: Lemma Aoff shows it is bounded independently of u.
- **Where the 1/3 comes from, from above (Theorem M machinery).** After the Fourier expansion, the u-sum carries the
  phase e_{d′}(k r u*), with r a root of x² ≡ D (mod d′) and u* the inverse of u. This is a Kloosterman fraction in u.
  - The weight is factored, w = c_f(1 * χ_D * γ), and u = n₁n₂n₃.
  - Type I (Weil, Lemma K) needs one atom of length ≥ Y^{1/2}.
  - At α = 1/3 the whole dilation has U ≍ Y^{1/2} ≍ m^{1/2}, where m ≍ Y is the modulus. So no atom is long, and the
    balanced Type II atoms sit at N₁ ≈ N₂ ≈ m^{1/4}.
  - The Bourgain–Garaev bilinear bound (Lemma B, read (cited)) then needs the energy J_{2k}(N) at N ≈ m^{1/4}.
    Paper V's J₄ bound (Lemma E) helps only for N ≥ m^{1/3} (Cor. B). For k → ∞ the Hölder constants blow up as
    k₁ ≍ 2/(9|α − 1/3|).
  - What would be needed is J₆(N) below N⁴ at N ≍ m^{1/4}, "not known even for prime moduli" (paper V §"What remains").
    PROOFS §38 reports, as a side-agent literature result that is not marked read there, that BG's own Corollary 1
    excises the lengths m^{1/(2l)}.
- **Status.** Theorem M covers H^{0.47} < u ≤ H^{0.53}. Theorem S covers u ≤ H^{1/3−c} with δ_S ≈ 0.075c, for D < 0
  only. Paper III covers u > H^{1/2+ε}. The band is open, and "no route to it is currently known" (README). The
  Korolev paired-energy substitute was withdrawn (PROOFS §41).

### 1.2 GMPP (read: §1, §2.3, §2.5; §8 via A18)

- **Object.** Λ(n² + h) and μ(n² + h) for n² + h ≤ X, for almost all h ≤ H. Every proposition is stated for an arbitrary
  divisor-bounded weight γ_h on h ≤ H (l. 236–252).
- **The barrier sum.** Prop 2.4 (Type II, l. 286–293). With H = X^{1/2−ν}, MN = X and X^{ν+η} < N < X^{1/4−ν/2−η}:
  Σ_{m∼M} Σ_n α_m β_n w^{(γ)}_{mn} ≺≺ H X^{1/2} R^{−1/4}.
  "The range for N is nonempty for H > X^{1/3+2η}" (l. 284). "We face a hard barrier at 1/3" (l. 91).
- **Where the 1/3 comes from** (l. 420–533; A18 §A.2–A.3). The range is X^{1/2}/H < N < H^{1/2}.
  - The lower end is the diagonal n₁ = n₂ (with h₁ = h₂) of the first Cauchy–Schwarz over m. It is the density of the
    squares, 1/X^{1/2}, against the h-average.
  - The upper end comes from the third Cauchy–Schwarz, which separates u₁ and u₂, and the large sieve. The sketch
    bound HN⁴ against the reference H²N² gives N < H^{1/2} (l. 520–533). A18 §A.3 argues, as our analysis, that this
    is a diagonal and a better large sieve would not move it.
  - X^{1/2}/H < H^{1/2} ⇔ H > X^{1/3}.
- **Tools** (A18, read). Poisson in the two square-root variables ("Voronoi", Lemma 7.1), the additive large sieve,
  complete Gauss-type sums, and unit counting. A18 reports that a grep of the whole text finds no Kloosterman sum and
  no Kuznetsov formula; I did not rerun that grep. Spectral input appears only in Type I₂ (§6).

### 1.3 A common normalisation (our analysis)

Put both in the family P_{a,h}(ℓ) = aℓ² + h. The root variable ℓ is smooth and of size L. The values have size
X := aL². The discriminant is −4ah.

| | ulamnd band | GMPP barrier |
|---|---|---|
| polynomial | aℓ² + h, a ≈ u² **varies**, h = O_D(1) **fixed** | ℓ² + h, a = 1 **fixed**, h ≤ H **varies** |
| averaged parameter and its weight | the dilation u, weight w(u) (multiplicative, ≈ λ(u)ω(u), not smooth) | the shift h, weight γ_h (arbitrary, divisor-bounded); smoothness is *created* by Cauchy–Schwarz over (h₁, h₂) |
| how the parameter enters the phase | inversely: x ≡ r·u* (mod d′), giving Kloosterman fractions | linearly: n₁h₂ − n₂h₁, giving a lattice in (u₁, u₂) |
| sum | Type I-shaped root discrepancy at moduli k ≍ L, with singular-series weights λ(k) | Type II: bilinear in a factorisation mn of the *values* |
| root length L | Y = H/u | X^{1/2} |
| value size X | u²Y² = H² | X |
| threshold | a ≍ L, i.e. u = L^{1/2} = H^{1/3}; **a ≍ X^{1/3}** | h-range H ≍ X^{1/3} = L^{2/3}; Type II variable N ≍ X^{1/6} |
| side that works | both sides: below by the pointwise kernel method, above by the average over u | only above (more average); there is no pointwise side |
| what fails at 1/3 | below: kernel diagonal ≍ √a meets the trivial bound. Above: Kloosterman fractions with balanced atoms at m^{1/4} (J₆) | the diagonals of the 1st and 3rd Cauchy–Schwarz |
| what is being counted | singular-series constants (no primes) | primes and μ on values |

---

## 2. Q2 — the same obstruction, related, or a coincidence? (our analysis)

**2.1 Not the same.**
- Different sums. ulamnd's is a Type I root discrepancy, uniform in the leading coefficient, for one fixed constant
  term. GMPP's is a Type II bilinear form in the factorisation of values, averaged over the constant term.
- Different failing inequalities.
  - ulamnd from below: the diagonal of the GM kernel method at level ≈ a.
  - ulamnd from above: the Burgess-type range m^{1/4} for Kloosterman fractions u ↦ e_m(c u*) with u = n₁n₂, where
    the BG Hölder step needs J₆.
  - GMPP: a density diagonal and a large-sieve diagonal. A18 reports no Kloosterman sum in GMPP's Type II.
- **The structural reason.** u enters ulamnd's phase as an inverse, x ≡ r u^{−1}. h enters GMPP's equation linearly,
  n₂x₁² − n₁x₂² = n₁h₂ − n₂h₁. So completing the averaged variable produces Kloosterman sums in ulamnd (paper III's
  dispersion; Lemma K). In GMPP it produces a lattice congruence u₁ ≡ θu₂ (mod Δ), on which Poisson in the square
  roots works.

**2.2 Related, loosely.**
- *Same family of objects.* Both concern quadratic polynomials aℓ² + h, binary quadratic forms, and the roots of
  ν² ≡ D (mod k). GM's Lemma 3.1 (read (cited) via paper V §normal-form) is the dictionary for both: Heegner points of
  discriminant ah at level a·d.
- *Same paper used by both, but away from GMPP's barrier.* Grimmelt–Merikoski arXiv:2505.00493 is
  - ulamnd's engine on the **lower side of the band** (Theorem S, via its Lemma 3.1 and the kernel Theorem 8.1 of
    2505.00489);
  - GMPP's engine for **Type I₂** (§6: "We use [7, Theorem 1.4] with θ = 1/4", l. 1648; restated as Theorem 6.1,
    hypothesis D ≤ Y^{1/2}). That is pointwise in h, at level X^{1/4}, and is not the 1/3 barrier.

  Both uses meet a "level ≲ √(root length)"-type limit of the same kernel bound. In Theorem 6.1 the term
  D·Y^{1/2} reaches the trivial size at D = Y^{1/2}. In ulamnd the factor (u²/Y)^{(1−2θ)/2} reaches 1 at u² = Y.
  The two limits sit at different places (level d ≈ L^{1/2} against leading coefficient a ≈ L), because the parameter
  enters the level differently and Lemma Aoff removes the off-diagonal growth. This comparison is our reading of
  two displayed bounds. It was not checked against GM's proof.

**2.3 A coincidence of exponents.**
- In value normalisation both thresholds put a coefficient at X^{1/3}: ulamnd's a = u² = (H²)^{1/3}, and GMPP's
  h-range H = X^{1/3}. Equivalently, |discriminant| ≍ X^{1/3} at both.
- No argument was found that makes this more than a coincidence. Both 1/3's are balances of two power-law constraints
  (ulamnd: a ≍ L with X = aL²; GMPP: X^{1/2}/H = H^{1/2}), and such balances generically produce small rationals.
- At ulamnd's point the *root length* is also X^{1/3}. At GMPP's it is X^{1/2}. The geometry differs.
- Recorded so that nobody rediscovers it as evidence of a common mechanism.

**Verdict.** The obstructions are different. They are related only through the family of objects and the shared GM
input. The common exponent is a coincidence, as far as this reading can tell. The candidate common objects the
question proposes, and how each fares:
- the distribution of roots of ν² ≡ D (mod u): present in ulamnd, absent from GMPP's Type II;
- reciprocal / Kloosterman energies: ulamnd only;
- Poisson in the square root: GMPP only (ulamnd's lower side uses the kernel method instead);
- a large sieve for roots: neither, at the barrier.

---

## 3. Q3 — does either side's partial result move the other's threshold? (our analysis)

**ulamnd → GMPP: no.**
- *Theorem S* is a pointwise-in-h statement: one constant term, uniform in the leading coefficient a ≤ L^{1−c′}, D < 0.
  - Its output is a root discrepancy with fixed singular-series weights λ(k)μ²(k), decomposed as in Step S1. It is not
    a Type I level with arbitrary or well-factorable coefficients, and certainly not Type II information.
  - GMPP's Type I level is already X^{1/2−η} (Prop 2.1). Their bottleneck is Type II.
  - So Theorem S supplies nothing at GMPP's barrier. Uniformity in a would matter to GMPP only for a family
    aℓ² + h with large a, which GMPP do not consider.
- *Theorem M* bounds bilinear Kloosterman fractions in the dilation variable. A18 reports no Kloosterman fraction in
  GMPP's Type II, so there is nothing for it to act on.
- *A sparse set of h.* ulamnd's family is {(uℓ)² + |D|}: one shift h = |D| with the root restricted to n ≡ 0 (mod u).
  That is a single h, not a sparse set of shifts. A18 §B–§C says single shifts are beyond GMPP (the
  first-Cauchy–Schwarz density diagonal), and sparse h-sets lose (box)/|S| at the second Cauchy–Schwarz. ulamnd
  offers no h-set with a Poisson structure.
- So nothing translates into a lower H for any D, or into a sparse set of h.

**GMPP → ulamnd: one idea, and it is already on ulamnd's list.**
- *GMPP's central move*: Cauchy–Schwarz over the averaged parameter, extend it to a smooth box, then Poisson. The
  ulamnd analogue (Cauchy–Schwarz over u, smooth in u) is paper III's dispersion. Because u enters as an inverse, it
  produces incomplete Kloosterman sums of modulus [d₁, d₂] ≍ Y². Weil then needs u > Y, i.e. α > 1/2 (paper V §1).
  Transplanting GMPP's move recovers paper III's range, not the band.
- *What GMPP's Type II does that ulamnd's Theorem M does not*: it treats the representation count of a binary form as
  the object, and applies Voronoi in the square-root variables to it.
  - In ulamnd the moduli d′ carry the roots r of r² ≡ D (mod d′), so (r, d′) is a representation r² − d′c = D by a
    binary form. The sum over d′ ≍ Y, which Theorem M leaves inside a fixed-modulus Bourgain–Garaev bound, is a second
    average that is not used at the band.
  - The GMPP-style suggestion is to exploit that average: Cauchy–Schwarz over u, keep the d′-sum, and treat
    Σ_{d′,r} e(c r ū/d′) as a Weyl sum for roots of a quadratic congruence twisted by ū.
  - Paper V's last remark already names this: "a level-averaged spectral bound for the twist e(c r d̄/x) with
    x ≍ Y^{1/2} would serve … neither is in the literature." GMPP add no tool for it. Their Voronoi needs smooth
    square roots, and ulamnd's roots r mod d′ are not smooth variables. So there is no new route, only a confirmation
    that this second average is the only unexploited one.
- The J₆ route (upper side) and the a-uniformity of GM's kernel method (lower side) are untouched by GMPP.

---

## 4. Q4 — any bearing on twin primes? (our analysis)

- **Keep the objects apart.**
  - ulamnd's theorems are unconditional statements about *averages of singular series* S_f(h): arithmetic constants.
    ulamnd's README: "Nothing here proves anything about primes without the Hardy–Littlewood conjecture."
  - GMPP's theorems are about *primes* n² + h, for almost all h > 0.
  - Rule 9 forbids letting either stand in for the other.
- **D = 1, f = k² − 1 = (k − 1)(k + 1).**
  - ulamnd excludes it: f is assumed irreducible. For D = 1 every odd prime splits, the "roots of u²x² ≡ 1 (mod d′)" are u*·ε with ε² ≡ 1 (2^{ω(d′)} of them),
    and Kloosterman fractions e_m(±k u*) remain, but the arithmetic of the field (χ_D, Heegner points of negative
    discriminant) that Theorem S uses is gone; Theorem S needs D < 0.
  - GMPP excludes it: h ≥ 1 only. The reducible analogue n(n + h) is MRT's setting (GMPP l. 117–125, read (cited)).
  - For h = −1 the prime question is empty, and λ(k−1)λ(k+1) is two-point Chowla (A18 §D).
- **Crank check.** GMPP's estimate on the left half-plane comes from "an average over shifts" (A18 §F). ulamnd
  produces no estimate on primes at all. Neither gives a fixed-shift Type II estimate, so neither bears on
  `TwinPrimeConjecture`.
- The only value to this programme is a map: two distinct "1/3" walls in neighbouring problems, neither of them the
  parity barrier.

---

## 5. Q5 — the connection between the two groups (read)

- ulamnd paper III, related work (main.tex l. 177–183), cites:
  - **Grimmelt–Merikoski 2025**: arXiv:2505.00489 (automorphic kernel, Part I) and arXiv:2505.00493 (greatest prime
    factor and uniform equidistribution of quadratic polynomials). It records that "the uniformity needed here is
    uniformity in the leading coefficient";
  - **Pascadi 2026** (Forum Math. Pi 14, e8: large sieve for exceptional Maass forms; the greatest prime factor of
    n² + 1).
- Paper V uses GM 2505.00489 Theorem 8.1 and 2505.00493 Lemma 3.1 for Theorem S, and cites GM arXiv:2404.08502 for a
  constant.
- GMPP's authors include Grimmelt, Merikoski and Pascadi. GMPP's [7] is the same arXiv:2505.00493, and its [6] is
  2404.08502.
- So both programmes draw on the same Grimmelt–Merikoski kernel machinery: ulamnd at the lower edge of its band,
  GMPP in Type I₂. Neither uses it at GMPP's 1/3 barrier.
- ulamnd @ b65dd36 does **not** cite GMPP: a grep of `research/` for "2610.41356" and "Pandey" returned nothing.
  The "Pascadi" hits are to Pascadi 2026.
- Per rule 17 nothing is written into ulamnd. If the author wants paper V's related-work paragraph to mention GMPP,
  that is his edit in his repository.

---

## 6. Proposed entries (for the session agent; this report edits nothing else)

- **LITERATURE.md, GMPP26 row.** Add: "§6 read (Theorem 6.1 = GM 2505.00493 Thm 1.4 at θ = 1/4, hypothesis D ≤ Y^{1/2});
  same GM input as ulamnd paper V Theorem S (A25)."
- **LITERATURE.md, an ulamnd row (b65dd36).** "Paper V band u ≈ H^{1/3}: not the same obstruction as GMPP's 1/3; shared
  GM input; exponent coincidence a ≍ X^{1/3} in value normalisation (A25, our analysis)."
- **Do-not-claim candidate.** "ulamnd's band and GMPP's 1/3 barrier are one obstruction" (A25: different sums and
  inequalities).
- **No novelty claims are made.** No outside check was run on the §2.3 normalisation, and it may be folklore.
