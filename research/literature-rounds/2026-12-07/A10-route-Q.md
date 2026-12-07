# A10: Route Q — FI's (B) for the shifted primes through the split quadric ab − mn = −2

Literature round of 2026-12-07, part A10.

Status marks:
- **read (model) p./§**: I opened the PDF (arXiv or journal text) and read the cited passage myself.
- **read via restatement**: I read a precise restatement of the result in another paper (named), not the original.
- **read† (summariser)**: a web-search summariser read the source, not me.
- **abstract only**: I saw only the abstract.
- **not opened**: I could not get the text (blocked or paywalled). Anything said about it comes from the citing paper named.
- **memory: unverified**: from memory, not checked against a source.
- **[our inference]**: a deduction of ours from the sources. No source states it.

Notation. x is the size of k = p + 2. FI's level is D = x^θ. The (B) variables are n ~ N = x^ν and m ~ M = x/N. The prime p = k − 2 is split as p = ab with a ~ x^α and b ~ x^{1−α}.

---

## 0. Two corrections to the set-up, before the answers

**0a. FI's theorem needs more than (B). It also needs a level that is itself open for shifted primes.**
- Theorems 1 and 2 of FI assume (R) (squarefree case) or (R3) (§9). Both are stated **with absolute values**: Σ_{d≤D} μ²(d)|r_d(t)| ≤ A(x)(log x)^{−2^{22}}, and (R3) is Σ³_{d<DL²} |r_d(t)| ≤ A(x)L^{−2} with L = (log x)^{2^{24}}. Both are assumed at level **x^{2/3} < D(x) < x**, which is (R1).
  - Source: FI, Ann. Math. 148, p. 1043 for (R), (R1), (B); p. 1059 for (R3) and Thm 2. Status: read (model).
- FI's own words: "our hypothesis (B) can be realistic only if D is somewhat larger than x^{2/3+ε}" (p. 1045).
- On twin primes, FI write: "we have no idea how to prove that the relevant sequence satisfies the condition (B). Even proving (R) to such a high level is currently beyond reach" (p. 1046).
- For a_k = 1[k − 2 prime], (R3) says that primes in the single class −2 mod d are equidistributed, with absolute values, for d up to x^{2/3+}.
  - Known unconditionally with absolute values: level 1/2 (Bombieri–Vinogradov). Slightly beyond 1/2, only with weak savings or for restricted moduli (§2 below).
  - GRH gives nothing beyond 1/2.
  - EH implies it.
- **Consequence [our inference]:** route Q addresses only one of FI's two non-classical inputs. Even a complete proof of (B) for the shifted primes would leave (R3) at level x^{2/3+} open.

**0b. In (B) the variable m has arbitrary coefficients.**
- (B) is Σ_m |Σ_n γ(n,C) μ(mn) a_{mn}|. The absolute value over m means the m-coefficient is c_m μ(m), where c_m is the sign of the inner sum, an arbitrary unimodular sequence (FI p. 1043, (B)).
- It is not μ(m). The same holds in FI's reduced forms (B*) and (∫B) (§10, p. 1063).
- So in route Q:
  - the variable **m is never smooth and never Siegel–Walfisz**;
  - **n carries μ′(n) = μ(n)γ(n,C)**, which is Siegel–Walfisz but not smooth;
  - **only the p-side (a, b) can supply a smooth variable**.
- The ranges are not "all between x^ε and x^{1/2+}":
  - (B1) is Δ^{−1}√D < N < δ^{−1}√x, and D > x^{2/3}, so **ν ∈ (1/3, 1/2)** and **M = x^{1−ν} ∈ (x^{1/2}, x^{2/3})**;
  - C ≤ x/D < x^{1/3} by (B3) (FI p. 1044). [our inference from (B1), (B3), (R1)]

---

## 1. Short answers

### Q1. Is the decomposition in the literature?

**The machinery is standard. The target is not, and no source treats it.**

What is standard:
- Writing a binary problem as a sum over a split quadric mn − qr = h and dispersing is Linnik's dispersion method.
  - Fouvry–Radziwiłł 2018b, p. 2: "In [14] Linnik developed his 'dispersion method' to tackle such expressions. The method relies crucially on the bilinearity of the problem, followed by the use of various estimates for Kloosterman sums".
  - Primes to large moduli in a fixed class a means Σ_q λ_q Σ_{mn ≡ a (q)} α_m β_n. This is exactly a quadrilinear sum over mn − qr = a, with the **fourth variable r smooth** (weight 1). The same holds for the Titchmarsh divisor problem Σ_p τ(p − 1), i.e. p − 1 = ab with a, b smooth (Fouvry 1985, BFI 1986, Drappeau 2017).
- **Chen's switching is the nearest classical relative.**
  - Chen counts p with p + 2 = p₁p₂p₃ and removes them by an upper-bound sieve on the switched sequence p₁p₂p₃ − 2 (Matomäki–Zuniga-Alterman, pp. 1–2).
  - The switched problem needs the bilinear sequence p₁p₂p₃ to be equidistributed in the class 2 mod d, weighted by linear-sieve weights.
  - Fouvry–Grupp (1986) avoid switching using BFI/Fouvry levels beyond 1/2, again from a bilinear-forms-in-progressions lemma (Grimmelt–Teräväinen §2, §4; Matomäki–Zuniga-Alterman p. 2).
  - **[our inference]** Route Q's piece (i) is the Möbius-signed analogue of Chen's switched problem. It has (c·μ) * μ′ in place of p₁p₂p₃, and prime-type moduli weights α(a) in place of sieve weights.

What is not in the literature:
- I found no paper that attacks FI's (B), or any Möbius-weighted correlation with shifted primes, by expanding the prime side with Heath-Brown's identity and estimating the resulting forms over ab − mn = −2.
- Searches covered:
  - the arXiv and journal texts opened below;
  - web search for "(B)" + twin primes, and "dispersion method" + twin prime;
  - the citing literature of FI 1998.
- The closest formulations:
  - Murty–Vatwani (JNT 180, 2017; read† summariser): EH together with a Möbius-twisted EH for shifted primes implies the twin prime asymptotic.
  - Cantarini, arXiv:2607.09110 (abstract only): the Möbius-twisted EH for Λ(n)μ(N − n), the Goldbach analogue.
- Neither paper decomposes the problem the route-Q way.
- **This "not found" is a search result, not a proof of absence.** The obvious unopened places are *Opera de Cribro* (the chapters on the asymptotic sieve and on bilinear forms) and Iwaniec 1972.

### Q2. Piece (i): level for μ (or μ-convolutions) in a fixed residue class

**Triply well-factorable weights: level 3/5 for μ is in print.**
- Grimmelt–Teräväinen, arXiv:2207.08805, Thm 1.3 (read (model), p. 3). It holds for fixed a ≠ 0 and |λ_d| ≤ τ_k(d) triply well-factorable of level N^{3/5−ε}, with moduli restricted to d⁻ > P.
- The bound is ≪ min{C_A N(log N)^{−A}, N P^{−1/200}}.
- They describe it as Maynard's 3/5 for Λ "replacing Λ by µ".
- **[our inference]** The Type II input of Maynard II, Prop. 5.1, explicitly allows α_n = μ(n) as the Siegel–Walfisz factor (Maynard II p. 6–7). So the Λ levels 4/7 (BFI), 3/5 (Maynard), 66/107 (Lichtman) and 5/8 (Pascadi 2025) should transfer to μ with the same weights. **Only 3/5 is stated for μ in a source I read.**
- **Update to the task's numbers:** the record for Λ is now **5/8 − ε unconditionally** with triply well-factorable weights, and 3/5 − ε with the well-factorable linear-sieve weights. Source: Pascadi, arXiv:2505.00653, Thm 1.3, read (model), p. 2. It removes the dependence on Selberg's conjecture in Lichtman's 66/107. Lichtman's 66/107 is (5 − 4θ)/(8 − 6θ) at Kim–Sarnak's θ = 7/32 in his normalisation (Lichtman 2309.08522, Thm 1.7, p. 3).

**Absolute values (arbitrary moduli weights), fixed class: beyond 1/2 for μ, but only with a logarithmic saving.**
- Fouvry–Radziwiłł 2018a, Cor. 1.3 (read (model), p. 4): for multiplicative g with |g| ≤ τ_k and g·1_primes Siegel–Walfisz, Q ≤ x^{17/33−ε}, and 1 ≤ |a| ≤ x/12, the sum Σ_{Q<q≤2Q} |Σ_{n≡a(q)} g(n) − main| is ≪ x/(log x)^{1−ε}. This covers g = μ.
- The authors: "if we could replace (log x)^{1−ε} with (log x)^{1+ε} in (5) then interesting consequences for prime numbers would ensue" (p. 4).
- Earlier results:
  - Green (arXiv:1604.04481, Thm 1.1, read (model) p. 1): bounded multiplicative f, prime moduli q ≤ X^{1/2+1/78−σ}, an o(1)-type exceptional set. Green: "We do expect Theorem 1.1 to hold when f = µ … even if q is allowed to be composite. However, our methods do not give such a statement" (p. 2).
  - Granville–Shao extended this to all moduli, at 20/39 (per FR 2018a p. 4).
- **FI need savings (log x)^{−2^{22}}.** These results are therefore useless for (B) or (R3) at the strength FI need. The barrier to a better saving is exactly the rough-n part, which is prime-like.

**Type II convolutions with absolute values (the shape piece (i) actually needs: (c·μ) * μ′, with c arbitrary).**
- Fouvry–Radziwiłł 2018b, Thm 1.1 (read (model), p. 3): α arbitrary, β Siegel–Walfisz of length N. It holds for N^{56/23}X^{−17/23+ε} ≤ Q ≤ N X^{−ε}. **The modulus must be shorter than the Siegel–Walfisz factor.**
- Fouvry–Radziwiłł 2018a, Cor. 1.1(i) (p. 3): needs N ≤ Q^{−11/12}x^{17/36−ε}. That is about x^{1/72} at Q = x^{1/2}.
- Older results need the Siegel–Walfisz factor no longer than x^{1/6} or x^{1/12} (BFI I Thm 3, Fouvry 1984, Fouvry 1987, as summarised by FR 2018a p. 2).
- Below 1/2 (Q ≤ x^{1/2}(log x)^{−B}): Bombieri–Vinogradov for convolutions holds (BFI I Thm 0; FI *Opera* Thm 9.16; cited by FR 2018a p. 2).

**Under GRH.** GRH gives the individual-modulus bound for q ≤ x^{1/2}(log x)^{−B} (Maynard I p. 2 for primes; for μ [our inference], same argument). Nothing beyond 1/2 follows from GRH. FR 2018a p. 2: beyond 1/2 "lies beyond the capability of the Generalized Riemann Hypothesis". I found no conditional result for μ beyond 1/2 that is stronger than the unconditional ones.

### Q3. Piece (ii): quadrilinear forms Σ α_a β_b γ_m δ_n 1[ab − mn = h]

**What exists.** Every known estimate of this kind has at least one smooth variable on the quadric.
- **Classical dispersion.** The form is mn − qr = a with r smooth. Arbitrary coefficients sit on m, n, and the moduli carry well-factorable weights, or absolute values in the narrow ranges of Q2.
- **The Kloosterman step.** It is a quintilinear sum Σ b_{n,r,s} g(c,d,n,r,s) e(n·\overline{rd}/sc).
  - It has **two smooth variables c, d** (after Poisson and after Cauchy–Schwarz) and **three arbitrary ones (n, r, s, jointly)**.
  - This is Deshouillers–Iwaniec 1982 Thm 12, as extended by Drappeau 2017 Thm 2.1 (read (model), p. 5, with the bound K(C,D,N,R,S)). DI 1982 itself is read via restatement only.
  - Lichtman 2309.08522 Thm 1.8 refines its exceptional-spectrum dependence (read (model), pp. 3–4).
  - Pascadi 2404.04239 gives a large sieve for exceptional Maass forms "for sequences as long as the level". It covers the two sequence types that arise in the dispersion method (read (model), abstract and pp. 2–3).
- **The role of the spectral theory.**
  - The Kuznetsov formula turns sums of Kloosterman sums into the spectrum of Γ₀(q).
  - Exceptional eigenvalues (λ₁ < 1/4) cost a power of x. The loss is measured by θ, with Kim–Sarnak θ ≤ 7/64 in Pascadi's normalisation (Pascadi 2404.04239 p. 2).
  - The gap between 66/107 and 5/8 was exactly this loss (Lichtman §1.2). Pascadi's large sieve removed it for these applications (Pascadi 2505.00653 abstract).
- **Bilinear Kloosterman-fraction bounds.** These are DFI 1997 (Σ α_m β_n e(a\bar m/n)) and Bettin–Chandee (trilinear). They are the unconditional substitute for Hooley's R* that FR use (FR 2018a pp. 1, 3).

**What route Q's Type II × Type II pieces look like [our inference].**
- Take a p-side piece where neither a nor b is smooth, i.e. both carry μ- or Λ-type coefficients from Heath-Brown/Vaughan. Then all four variables a, b, m, n of ab − mn = −2 carry non-smooth coefficients.
- Cauchy–Schwarz over one variable does not create a smooth variable. After fixing the others, the eliminated variable is tied to a coefficient on the other side: for example n = (ab + 2)/m carries μ′(n).
- So there is no Poisson step, no Kloosterman sum, and nothing to which DI or Kuznetsov applies.
- **Calling these pieces "of Kloosterman type" is therefore not justified.** They are of the type "binary correlation of two Type II convolutions", for which I found no estimate in any range.
- Tao's 2014 post on the parity obstruction for binary Goldbach says that controlling discrepancies for "combinations of more than one multiplicative function, e.g. Λ(n)Λ(n+2) … looks to be at least as difficult as the twin prime conjecture". Read (model), the paragraph after (4).
- FR 2018b p. 2 recalls BFI's Conjecture 1 (BFI I): (3) should hold whenever min(M,N) > X^ε and one factor is Siegel–Walfisz. "We are however very far from proving a result of this type." That conjecture still has a smooth r.

**The standard dispersion alternative [our inference].**
- Apply Cauchy–Schwarz over m first. This removes c_m and makes m smooth.
- The off-diagonal becomes Σ_{n₁≠n₂} μ′(n₁)μ′(n₂) #{m : mn₁ − 2, mn₂ − 2 both prime}. This is prime pairs along the 2-parameter family of linear forms (n₁m − 2, n₂m − 2), with N ≥ x^{1/3}.
- The requirement is a mean-value Hardy–Littlewood for this family, saving (log x)^{2K−2} after the μ′μ′ main terms cancel.
- The family has about xN ≤ x^{3/2} points, against about x² pairs (p₁, p₂). It is thin.
- I found no averaged-Hardy–Littlewood theorem over slopes of this kind. Averages over the shift h are a different problem (round A4).

### Q4. Table: (B) for the shifted primes, by piece

Parameters: θ ∈ (2/3, 1) (FI (R1)); ν ∈ (θ/2, 1/2) ⊂ (1/3, 1/2); m has length 1 − ν ∈ (1/2, 2/3) with arbitrary coefficient c_m μ(m); n has μ′, which is Siegel–Walfisz. The p-side is expanded by Vaughan with U = V = x^{u}, or by Heath-Brown. All exponent bookkeeping in this table is **[our inference]**. Vaughan's identity is memory: unverified (IK Prop. 13.4).

| # | piece | exponents | what it needs | best known theorem | status |
|---|---|---|---|---|---|
| R | (R3), not (B) | D = x^θ, θ > 2/3, Σ \|r_d\| | primes ≡ −2 mod d, absolute values, level > 2/3 | BV: 1/2. Abs. values beyond 1/2: BFI II/III "Theorem A" saves only δ²·x/log x at Q = x^{1/2+δ} (Maynard I p. 4); Maynard I Thm 1.1: up to x^{11/21} but only for moduli with a convenient factor. Weighted levels 4/7…5/8 do not apply (FI use \|r_d\|) | **OPEN** (follows from EH; not from GRH) |
| I | p-side Type I: b smooth, 1 − α ≥ 1/2 + ε | a ≤ x^{1/2−ε} | BV for (c·μ) * μ′ in the class 2 mod a, absolute values | BFI I Thm 0 / *Opera* Thm 9.16 (μ′ Siegel–Walfisz, N ≥ x^ε) | **covered** [our inference that it applies verbatim; main term killed by Siegel–Walfisz of μ′] |
| I⁺ | piece (i): b smooth, 1/2 − δ ≤ 1 − α < 1/2 | a ∈ [x^{1/2}, x^{1/2+δ}], weight α(a) from HB/Vaughan | beyond-1/2, absolute values or prime-type weights, Type II with Siegel–Walfisz length ν ∈ (1/3, 1/2) and modulus > Siegel–Walfisz length | FR 2018b needs Q ≤ N x^{−ε} (fails: Q > x^{1/2} > N). FR 2018a needs N ≲ x^{1/72}. BFI/Fouvry need N ≤ x^{1/6}. Maynard II Prop 5.1 covers ν ≤ 2/5 **only for triply well-factorable moduli weights**, which α(a) is not in general | **OPEN** |
| III | p-side Type III: three smooth factors near x^{1/3}, none > x^{1/2} | — | correlation of a τ₃-type sequence with the Type II sequence (c·μ) * μ′ at shift 2 | none found | **OPEN** (no source located) |
| II | p-side Type II: a, b both non-smooth; with Type I level x^{θ_I}, Vaughan U = V = x^{θ_I/2} leaves α ∈ [θ_I/2, 1 − θ_I/2] | at BV level θ_I = 1/2: α ∈ [1/4, 3/4]; all of ν ∈ (θ/2, 1/2) | quadrilinear form over ab − mn = −2 with **no smooth variable** (α_a, β_b, c_mμ(m) non-smooth, μ′(n) Siegel–Walfisz) | none in any range; DI/Drappeau/Lichtman/Pascadi all need two smooth variables after dispersion | **OPEN, and not in the reach of the dispersion/Kuznetsov method as it stands** |

**Minimal missing range [our inference].**
1. Row R, in full: θ > 2/3 with absolute values.
2. Row II, for α ∈ [1/4, 3/4] (or [1/4, 1/2] after the symmetry of grouping), for every ν ∈ (θ/2, 1/2).
3. Row I⁺/III, only to the extent one chooses to push the Type I level beyond 1/2.

Row II shrinks as the Type I level θ_I grows, as [θ_I/2, 1 − θ_I/2], but **never disappears for θ_I < 1**. That is the bilinear (parity-carrying) part of the problem, the same structural fact as Bombieri's and FI's sieves needing (B) at all.

**No published table of this kind was found.** The nearest are the range tables for Λ-pieces in BFI, Maynard I (§§7–18 by size of factors: x^{1/7}, x^{1/21}, x^{1/2}, x^{1/5}), Lichtman and Pascadi. Those are for primes in progressions with smooth r, not for (B).

### Q5. Statements we should not make
1. "Route Q reduces twin primes to (B)." No. FI's theorem also needs (R3) at level x^{2/3+} with absolute values, which is open for shifted primes (FI p. 1043, (R1); p. 1045; p. 1046).
2. "The m-variable carries μ(m)." In (B) it carries c_m μ(m) with c_m arbitrary, because of the absolute value (FI p. 1043).
3. "All variables lie between x^ε and x^{1/2+}." m ~ x^{1−ν} with 1 − ν up to 2/3 (from (B1) and (R1)).
4. "The Type II × Type II pieces are Kloosterman-type quadrilinear forms, treatable by Kuznetsov/DI." No smooth variable exists in them. DI-type bounds need two (Drappeau Thm 2.1; Lichtman Thm 1.8). [our inference, but the shape of the theorems is read]
5. "μ has level 1/2 + δ in a fixed class" without qualification. True with triply well-factorable weights (3/5, Grimmelt–Teräväinen Thm 1.3). True with absolute values only up to 17/33 with a (log x)^{1−ε} saving (FR 2018a Cor 1.3), which is far below what FI need. **Not known with absolute values at power-of-log saving.**
6. "66/107 is the record." The record is 5/8 − ε unconditional with triply well-factorable weights (Pascadi arXiv:2505.00653, v2 June 2025; refereed status unknown). The twin upper bound is π₂(x) ≤ (3.203 + o(1))Π₂(x) (Pascadi Cor 1.4).
7. "Selberg's eigenvalue conjecture is the bottleneck." For these level-of-distribution problems Pascadi removed the dependence (2505.00653 abstract). It is not the obstruction for route Q's open rows.
8. "GRH would supply piece (i)." GRH stops at 1/2 (FR 2018a p. 2; Maynard I p. 2).
9. "No one has thought of this." Untested. *Opera de Cribro* and Iwaniec 1972 were not opened. Say "not found in the sources opened".
10. Any claim that the route breaks parity. Row II is the parity-carrying part, and no method is known for it. Tao: such correlations are "at least as difficult as the twin prime conjecture".

---

## 2. Source entries

**[FI98]** J. Friedlander, H. Iwaniec, *Asymptotic sieve for primes*, Ann. Math. 148 (1998) 1041–1065, arXiv:math/9811186. **read (model)**.
- p. 1043: (R) with Σ μ²(d)|r_d(t)|; (R1) x^{2/3} < D < x; (B) with Σ_m |Σ_{N<n≤2N} γ(n)μ(mn)a_{mn}|; (B1) Δ^{−1}√D < N < δ^{−1}√x.
- p. 1044: (B2), (B3) 1 ≤ C ≤ xD^{−1}; Theorem 1.
- p. 1045: the cancellation comes from μ(mn); "(B) can be realistic only if D is somewhat larger than x^{2/3+ε}"; Selberg's example fails (B).
- p. 1046: "the twin prime problem. The stumbling block is that … we have no idea how to prove that the relevant sequence satisfies the condition (B). Even proving (R) to such a high level is currently beyond reach."
- §9, p. 1059: (9.1), (9.2), (R3) with cubefree moduli and absolute values; Theorem 2.
- §10, pp. 1063–1064: (B*) with n free of primes < P; the integrated form (∫B); Theorem 3.

**[Dra17]** S. Drappeau, *Sums of Kloosterman sums in arithmetic progressions, and the error term in the dispersion method*, Proc. LMS 114 (2017) 684–732, arXiv:1504.05549. **read (model)**.
- Thm 1.1 (p. 3): GRH ⟹ power saving in Σ τ(p − 1).
- Thm 1.2 (p. 3): unconditionally, the Siegel-zero contribution is isolated.
- Thm 1.5: power saving for Σ τ_k(n)τ(n+1).
- Thm 2.1 (pp. 5–6): quintilinear Kloosterman bound extending DI82 Thm 12. It has smooth c, d (with congruence conditions mod q) and arbitrary b_{n,r,s}.
- Remark p. ~14: uses only Selberg's θ ≤ 1/4.

**[DI82]** J.-M. Deshouillers, H. Iwaniec, *Kloosterman sums and Fourier coefficients of cusp forms*, Invent. Math. 70 (1982). **not opened; read via restatement** (Drappeau Thm 2.1, Lichtman Thm 1.8, Maynard I §3.4 "we use the work of Kim–Sarnak … in the estimates of Deshouillers–Iwaniec").

**[Dra15]** S. Drappeau, *Théorèmes de type Fouvry–Iwaniec pour les entiers friables*, Compositio 151 (2015). **not opened; read via restatement**: Pascadi 2505.00653 p. 3 says smooth numbers have level 3/5 with absolute values, "possible beyond the square-root barrier due to the flexible factorization properties of smooth numbers".

**[FR18a]** É. Fouvry, M. Radziwiłł, *Level of distribution of unbalanced convolutions*, arXiv:1811.08672 (journal version: Ann. Sci. ÉNS, memory: unverified). **read (model)**.
- p. 2: beyond 1/2 "lies beyond the capability of GRH"; known absolute-value Type II results need the Siegel–Walfisz factor short.
- Cor 1.1 (p. 3): level up to x^{1/2+1/66}, for tiny Siegel–Walfisz factors.
- Cor 1.3 (p. 4): multiplicative g including μ, level 17/33, saving (log x)^{1−ε}; the remark about (log x)^{1+ε}.
- References: BFI I Thm 0 and *Opera* Thm 9.16 for the BV range.

**[FR18b]** É. Fouvry, M. Radziwiłł, *Another application of Linnik's dispersion method*, arXiv:1812.00562. **read (model)**.
- p. 2: Linnik's method; BFI Conjecture 1 "we are however very far from proving".
- Thm 1.1 (p. 3): narrow Type II, N^{56/23}X^{−17/23+ε} ≤ Q ≤ NX^{−ε}; δ₀ = 1/112.

**[BFI86/87/89]** Bombieri–Friedlander–Iwaniec, *Primes in arithmetic progressions to large moduli* I–III (Acta Math 156; Math. Ann. 277; JAMS 2). **not opened** (Project Euclid and Springer refused). Content used only via Maynard I p. 4 (Theorems A, B), Lichtman p. 2, FR18a p. 2 and FR18b p. 2.

**[MayI]** J. Maynard, *Primes in APs to large moduli I*, arXiv:2006.06572. **read (model)**.
- Thm 1.1 (p. 3): absolute values, moduli with a convenient factor, x^{11/21}.
- pp. 4–5: BFI Theorem A (δ² saving) and Theorem B (4/7 well-factorable).
- §3.4–3.5 (p. ~9): Kim–Sarnak plus DI for five factors near x^{1/5}; four factors near x^{1/4} need Zhang-type ideas and a convenient modulus factor.

**[MayII]** J. Maynard, *… II: well-factorable estimates*, arXiv:2006.07088. **read (model)**.
- Thm 1.1 (p. 2): level 3/5 with triply well-factorable weights.
- p. 3: "handling moduli of size x^{3/5−ε} is the limit of the current method"; Thm 1.2: linear sieve weights at 7/12.
- Prop 5.1 (p. 7): Type II with x^ε ≤ N ≤ x^{2/5}, α_n Siegel–Walfisz (μ allowed, p. 6).

**[Lic21]** J. D. Lichtman, *A modification of the linear sieve, and the count of twin primes*, arXiv:2109.02851 (ANT). **read (model)**, abstract and §1.1 only. Twin upper bound 3.2996 (the table in Lic23 p. 2).

**[Lic22]** J. D. Lichtman, *Primes in APs to large moduli and shifted primes without large prime factors*, arXiv:2211.09641. **read (model)**. Thm 1.4 (p. 3): quadrilinear (factored) moduli up to x^{17/32}.

**[Lic23]** J. D. Lichtman (appendix with S. Drappeau), *Primes in APs to large moduli, and Goldbach beyond the square-root barrier*, arXiv:2309.08522. **read (model)**.
- Cor 1.5 (p. 3): 66/107 with triply well-factorable weights.
- Thm 1.7 (p. 3): ϑ = (5 − 4θ)/(8 − 6θ), with uniformity in |a| < x^ε.
- Thm 1.8: refined DI-type bound.
- §7 (p. 28): twin and Goldbach bounds via the Chen–Iwaniec switching principle, following Fouvry–Grupp and Wu.

**[Pas24]** A. Pascadi, *Large sieve inequalities for exceptional Maass forms and the greatest prime factor of n² + 1*, arXiv:2404.04239 (v3 Jan 2026; Forum Math. Pi per web search, unverified). **read (model)**: abstract, pp. 1–3 (θ ≤ 7/64; announcement of 5/8).

**[Pas25]** A. Pascadi, *On the exponents of distribution of primes and smooth numbers*, arXiv:2505.00653 (v2 June 2025). **read (model)**.
- Thm 1.3 (p. 2): 5/8 − ε triply well-factorable; 3/5 − ε for linear sieve weights.
- Cor 1.4 (p. 3): π₂ ≤ (3.203 + o(1))Π₂.
- Thm 1.5 (p. 3): smooth numbers at 5/8 with arbitrary weights.

**[GT22]** L. Grimmelt, J. Teräväinen, *The exceptional set in Goldbach's problem with almost twin primes*, arXiv:2207.08805. **read (model)**.
- Thm 1.3 (p. 3): μ at level 3/5 with triply well-factorable weights.
- §2 (pp. ~6–8): the Fouvry–Grupp route to Chen primes without switching, and its limitations.
- §4 (p. ~13): "the parity problem prevents admissible main sieves from detecting products of at most two primes without the use of sieve switching".

**[Gre16]** B. Green, *A note on multiplicative functions on progressions to large moduli*, arXiv:1604.04481. **read (model)**. Thm 1.1 (p. 1): prime moduli up to X^{1/2+1/78}. p. 2: μ with composite moduli "expected", "our methods do not give such a statement".

**[MZ24]** K. Matomäki, S. Zuniga-Alterman, *Weighted sieves with switching*, arXiv:2405.19063. **read (model)**, pp. 1–2: description of Chen's switching; "Fouvry and Grupp [3] managed to show that p + 2 = P₂ infinitely often without using switching, but a better level of distribution coming from deep estimates for sums of Kloosterman sums".

**[FG86]** É. Fouvry, F. Grupp, *On the switching principle in sieve theory*, J. reine angew. Math. 370 (1986) 101–126. **not opened**. Content only via MZ24 p. 2 and GT22 §2, §4.

**[Iw72]** H. Iwaniec, *Primes of the type φ(x, y) + A where φ is a quadratic form*, Acta Arith. 21 (1972) 203–234. **not opened** (matwbn.icm.edu.pl returned 403). Nothing about it is used here.

**[Iw80]** H. Iwaniec, *A new form of the error term in the linear sieve*, Acta Arith. 37 (1980). **not opened**. Used only via Maynard II p. 3: well-factorable variant of β-sieve weights.

**[Tao14]** T. Tao, *The parity problem obstruction for the binary Goldbach problem with bounded error*, blog, 10 July 2014. **read (model)**: the weight ω(n) argument; "controlling such functions looks to be at least as difficult as the twin prime conjecture".

**[MV17]** M. R. Murty, A. Vatwani, *Twin primes and the parity problem*, J. Number Theory 180 (2017) 643–659. **read† (summariser)**; PDF redirect refused. Content: EH together with a Möbius-twisted EH for shifted primes implies twin primes.

**[Can26]** M. Cantarini, arXiv:2607.09110. **abstract only**. The Möbius-twisted EH for Λ(n)μ(N − n) and its averaged variants under GRH.

**[Li26]** R. Li, arXiv:2602.20917. **abstract only**. Majorants and minorants (not asymptotics) with bilinear moduli to x^{9/17} and trilinear moduli to x^{17/32}.

**[Kon05]** A. Kontorovich, *A pseudo-twin primes theorem*, arXiv:math/0507569. **read (model)**, pp. 1–2. It is a Piatetski-Shapiro-type model, not relevant to route Q.

**[KS03]** H. Kim, P. Sarnak, appendix 2 to Kim, JAMS 16 (2003). **not opened**. θ ≤ 7/64 is used via Pascadi p. 2 and Lichtman p. 3. Lichtman's normalisation doubles it to 7/32.

**[OdC]** J. Friedlander, H. Iwaniec, *Opera de Cribro* (AMS 2010). **not opened**. Thm 9.16 is cited via FR18a.

**[IK04]** Iwaniec–Kowalski, *Analytic Number Theory*: Vaughan's identity, Prop. 13.4. **memory: unverified**.
