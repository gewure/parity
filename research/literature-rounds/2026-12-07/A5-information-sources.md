# A5 — Information sources that could break parity (literature round 2026-12-07)

Status marks: **read (model)** = I opened the PDF text or abstract page myself; **read† (via summariser)** = opened only through a fetch-summariser; **abstract only**; **memory — unverified**.
Several sources below are **2026 preprints, not refereed, some produced with heavy AI assistance**. Treat them as claims.

---

## HEADLINE (read before anything else)

Between September and November 2026 a group of preprints claims to have broken parity-type barriers for two-point problems, using the Helfgott–Radziwiłł–Pilatte divisibility-graph (expander) method:

- OpenAI preprints (24 Sep 2026): the **ordinary (non-logarithmic) binary Chowla conjecture** with saving (log X)^{-c}; the binary corrected Elliott conjecture for 1-bounded functions; the Poisson–Dirichlet law for the prime factors of p−1; infinitely many p with μ(p−1)=1.
- Lü–Wang–Wu (arXiv:2610.20242): **Σ_{p≤x} μ(p+2) = o(π(x))**, which they explicitly call "a well-known model case for the parity problem in sieve theory".
- Lichtman (arXiv:2611.28392): Σ_{p≤x} μ(p+2) ≪_ε π(x)/(log x)^{1/2−ε}, and Σ_{n≤x} μ(n)μ(n+1) ≪_ε x/(log x)^{1−ε}.
- Walsh (arXiv:2610.40439): Σ_{n≤x} d_k(n) d_l(n+h) ~ S_{k,l}(h) x (log x)^{k+l−2}/((k−1)!(l−1)!) for **all** k, l ≥ 1, with relative error (log x)^{−η}.
- Hu–Lü–Wang–Wu (arXiv:2611.12756): Σ_{x<n≤2x} Λ(n) τ_k(n+h) ~ C_{k,h} x (log x)^{k−1} for every fixed k ≥ 2 (higher Titchmarsh divisor problem), error o(main term).

In the programme's language, the Lü–Wang–Wu and Lichtman results are statements about Σ_p w^{Ω(p+2)} **at w = −1** (strictly about μ, see below). They do **not** contradict the prediction that nothing is accessible for Re w ≤ 0 near 0. With an error of o(π(x)) or π(x)/(log x)^{1/2−ε} on |w| = 1, the w¹ coefficient (the twin count, which is of size π(x)/log x) cannot be recovered by Cauchy's formula. But they make it false to say that "parity-sensitive two-point statements on shifted primes are out of reach". Every A-round document should be checked against this.

---

## Short answers

**Q1 (complex-parameter Selberg–Delange for Ω(p+a) or ω(p+a)).** No Selberg–Delange or Sathe–Selberg asymptotic for Σ_{p≤x} w^{Ω(p+a)} with w in an open complex set has turned up, either classically or recently. What is known:
- **Upper bounds.** Timofeev; Ford 2021 (uniform in k and a): #{p ≤ x : ω(p+a) = k} ≪ π(x)(log log x + O(1))^{k−1}/(k−1)!. These are upper bounds only.
- **Erdős–Kac** for ω(p−1). Halberstam 1956; it follows from Bombieri–Vinogradov via the Granville–Soundararajan moment method. Equivalently, the generating function is asymptotic only for w = e^{it/√(log log x)}, a shrinking neighbourhood of 1.
- **Truncated functions** ω_y(p+a), y = x^{o(1)}: asymptotics for any fixed w follow from Bombieri–Vinogradov. This is my inference, not a cited theorem. The untruncated part costs a factor w^{O(1/ε)}, which is uncontrolled unless w is near 1.
- **Isolated integer points.** w = 1 (the prime number theorem). w = 2 for τ(p+a): Titchmarsh–Linnik, with power-of-log error by Fouvry and Bombieri–Friedlander–Iwaniec. Now, *claimed*, d_k(p+h) for every integer k (Hu–Lü–Wang–Wu, error o(main), Nov 2026).
- **Mean values** of f(p+1) when f has a non-zero mean: Indlekofer–Timofeev (abstract only). This excludes z^Ω with z ≠ 1, whose mean tends to 0.
- **Distribution laws.** The Poisson–Dirichlet law for the large prime factors of p−1 (OpenAI, claimed).
- **w = −1.** Σ_p μ(p+2) = o(π(x)) (Lü–Wang–Wu), with error π(x)(log x)^{−1/2+ε} (Lichtman). Both are **for μ, not λ**. LWW say only that the method is "very likely applicable" to λ. Neither result has relative error (relative to a main term of size (log x)^{Re w −1}) and neither applies to any open set of w.

So the honest range statement is: real or complex w only in o(1)-neighbourhoods of 1 (CLT scale), plus the integer points w ∈ {1, 2} (classical) or w ∈ ℕ (claimed 2026), plus w = −1 for μ in place of λ (claimed 2026, absolute error only). No result covers |w| < 1, or Re w > 0 with w ≠ 1 fixed, with relative error.

**Q2 (prime pairs averaged over thin structured families of shifts).**
- **Polynomial shift families.** Lyall–Rice (arXiv:1103.5030), using the circle method: for any f ∈ ℤ[x] of degree k with positive leading coefficient, the number of pairs (p1, p2) ≤ N with p1 − p2 ∈ f(ℕ) is asymptotic to an explicit singular product × (k/(k+1)) c_k^{−1/k} N^{(k+1)/k}/log² N, with relative error O(log log N/log N). This covers h = 2y² and h = y^k for every k. The family has only ≍ N^{1/k} members, so a family of size N^{ε} is fine, **but the shifts range up to N**, i.e. the shifts are comparable to x.
- **Short ranges of shifts.** Almost all h ≤ H with H ≥ x^{8/33+ε} (Matomäki–Radziwiłł–Tao 2019; earlier x^{1/3+ε} by Mikawa, Perelli–Pintz and others). Matomäki–Radziwiłł–Shao–Tao–Teräväinen (Invent. Math. 2026) get Hardy–Littlewood with a short average over one variable for steps around X^{1/3+ε} (read† only). These are "almost all h" statements with exceptional sets of size H(log x)^{−A}, which is far larger than the number of squares ≤ H. **They say nothing about squares.**
- **Squares with H ≪ x^{1−δ}.** I found no result for h = y² ≤ H with H ≤ x^{1−δ}, i.e. family size ≤ x^{(1−δ)/2}. This includes the case "family much smaller than x^{1/3}" with small shifts.
- **Bilinear structure.** No use was found of Friedlander–Iwaniec or Heath-Brown-type bilinear structure (x² + y⁴, x³ + 2y³, a² + p⁴) for prime *pairs* with structured gaps. Those works produce primes in thin polynomial *value* sets, not pairs.
- **Smallest family.** The smallest family known is therefore ≍ N^{1/k} for any fixed k (Lyall–Rice), only when the shifts are allowed up to N.

**Q3 (entropy decrement, Elliott conjecture, Matomäki–Radziwiłł with relative error for small or unbounded functions).**
- **Two-point correlations of bounded functions.** Tao's log-averaged two-point Elliott (arXiv:1509.05422) needs bounded functions and gives o(log x) absolute error. Quantitative versions: Helfgott–Radziwiłł; Pilatte ((log)^{−c}). Non-logarithmic: OpenAI (Sep 2026, claimed); Lichtman ((log)^{−1+ε}, claimed). All of these are for 1-bounded functions with absolute error.
- **Unbounded functions with relative error.** Only the divisor-function case is claimed: Walsh, d_k(n)d_l(n+h) with relative (log x)^{−η}, k, l positive integers, i.e. "z = k ≥ 1". MRT II gives almost all h in short ranges.
- **Short intervals, relative error.** Two results apply:
  - Matomäki–Radziwiłł "Multiplicative functions in short intervals II" (arXiv:2007.04290), Thm 1.9 as quoted by Mangerel: for 1-bounded f with Σ_{z<p≤w} |f(p)|/p ≥ A Σ_{z<p≤w} 1/p − O(1/log z), the error is o(∏_{p≤X}(1 + (|f(p)|−1)/p)), i.e. relative to the natural size, in intervals of length h0·H(f;X) with H(f;X) = ∏(1 + (|f(p)|−1)²/p).
  - Mangerel (arXiv:2108.11401): the same for divisor-bounded f, in intervals of length h(log X)^{c_f}.

  For f = z^Ω with 0 < |z| < 1, the Matomäki–Radziwiłł hypothesis holds with A = |z|. Then H ≍ (log X)^{(1−|z|)²}, so **relative-error Matomäki–Radziwiłł for z^Ω holds in almost all intervals of length h0 (log X)^{(1−|z|)²}**. This is my specialisation; the paper does not state it for z^Ω.
- **Two-point correlation of z^Ω with |z| < 1.** I found **no** quantitative two-point correlation result for z^{Ω(n)}, 0 < |z| < 1, with error relative to (log x)^{2Re z − 2} (or relative to the product of means), in either logarithmic or ordinary averaging.

**Q4 (bilinear equidistribution of primes in a fixed residue class to large moduli).**
- **Maynard I.** Maynard, "Primes in APs to large moduli I" (arXiv:2006.06572), Thm 1.1: for fixed a, Σ_{q1≤Q1} Σ_{q2≤Q2} |π(x; q1q2, a) − π(x)/φ(q1q2)| ≪ x/(log x)^A whenever Q1Q2² < x^{1−100ε}, Q1^{12}Q2^{7} < x^{4−100ε} and Q1^{20}Q2^{19} < x^{10−100ε}. This is with absolute values, so it implies the bilinear form with arbitrary bounded α_{q1}, β_{q2}. The moduli reach x^{11/21−ε} with Q1 ≈ x^{1/21}. Equivalently (Cor 1.2), with q = d·q2 of size x^{1/2+δ}, one needs x^{2δ} < d < min(x^{1/10−7δ/5}, x^{1/2−19δ}).
- **Level beyond 4/7.** BFI give x^{4/7−ε} for well-factorable weights (Theorem B there), Maynard II x^{3/5−ε}, and Lichtman 66/107 for triply well-factorable weights (search snippet only). These require factorable weights, not arbitrary α ⊗ β on a *fixed* split.
- **Uniform residues.** Zhang–Polymath give x^{1/2+7/300} for smooth moduli, uniformly in a.
- **Obstructions.** Friedlander–Granville (Ann. Math. 1989): the summed error over q ≤ x/(log x)^N is ≫ x for suitable arbitrarily large a. This is a limitation for *large a*, not for fixed a = −2. For fixed a, Maynard I remarks that without progress on Siegel zeros one cannot unconditionally improve the range in the classical uniform setting.
- **Main conceptual point.** Bilinear forms *in the modulus* are still level-of-distribution (Type I for the sequence {p+2}) information. Even full Elliott–Halberstam for {p+2} is known not to break parity: Bombieri's asymptotic sieve gives P_2 / Chen-type results but not primes (memory — unverified for exact attribution). The parity-breaking Type II input is bilinear *in the sequence variable*, Σ α_m β_n 1_{mn = p+2}, or equivalently Σ_{dr} μ(d) c(r) F(dr) with F(n) = μ(n+2). That is precisely what Lü–Wang–Wu (Section 4, "The Type II estimate", 46 pp.) claim to control via divisibility-graph operator moments, for F = μ(·+2).

---

## Sources

### Q1

1. **K. Ford**, A Hardy–Ramanujan type inequality for shifted primes and sifted sets, Lithuanian Math. J. 61 (2021). arXiv:2101.03440.
   Uniformly in k ≥ 1 and in a, #{p ≤ x : ω(p+a) = k} ≪ (|a|/φ(|a|)) π(x)(log log x + O(1))^{k−1}/(k−1)!. Upper bound only. Recalls Erdős 1935 (normal order of ω(p−1)) and Timofeev's conjecturally sharp upper bound for k = O(log log x), and corrects a small error in Timofeev for odd a. **read (model)** (introduction).
2. **N. M. Timofeev**, the shifted-prime Hardy–Ramanujan bound (as cited by Ford [15]). **memory — unverified**; citation details not checked.
3. **H. Halberstam**, On the distribution of additive number-theoretic functions (III), J. London Math. Soc. 31 (1956) 15–27. Erdős–Kac for p−1. Statement verified only through citation 4; original not opened. **memory — unverified** (cited).
4. **A. Granville, K. Soundararajan**, Sieving and the Erdős–Kac theorem, arXiv:math/0606039.
   Moment proof of Erdős–Kac in a sieve setting. They remark that Halberstam's Erdős–Kac for p−1 follows from their Proposition 3 plus Bombieri–Vinogradov. **read (model)**.
5. **K.-H. Indlekofer, N. M. Timofeev**, A mean-value theorem for multiplicative functions on the set of shifted primes, Ramanujan J. (1998), DOI 10.1023/A:1009766010041.
   Existence of the mean of f(p+1) when the mean of f (or of fχ) exists and is non-zero. **abstract only** (search snippet; Springer page not reachable).
6. **G. Hu, G. Lü, Z. Wang, J. Wu**, On the higher-order Titchmarsh divisor problem, arXiv:2611.12756 (9 Nov 2026).
   Claimed Thm 1.1: Σ_{x<n≤2x} Λ(n)τ_k(n+h) = C_{k,h} x(log x)^{k−1} + o(x(log x)^{k−1}) for fixed k ≥ 2, h ≠ 0. The introduction states this was open for k ≥ 3 and that a level of distribution > 1 − 1/k would suffice. The method adapts Walsh's density model and dilation-graph estimates. Unrefereed; the acknowledgements credit ChatGPT for help understanding and checking. **read (model)** (introduction and theorem).
7. **OpenAI**, The Poisson–Dirichlet law for prime predecessors, OpenAI Math Release preprint, 24 Sep 2026 (github.com/openai/math).
   For p ≤ x uniform, the normalised log-sizes of the prime factors of p−1 (with multiplicity) converge to PD(1). This settles the Ford–Konyagin–Luca conjecture. **abstract only** (repository index).
8. **OpenAI**, Prime predecessors with an even number of prime factors, preprint, 17 Sep 2026.
   Infinitely many p with μ(p−1) = 1. **abstract only** (repository index).
9. **G. Lü, Z. Wang, J. Wu**, On the Hardy–Littlewood–Chowla conjecture, arXiv:2610.20242 (v2 19 Nov 2026).
   Claimed Thm 1: Σ_{p≤x} μ(p+2) = o(π(x)). Thm 2: each of μ(p+2) = ±1 has density 1/2 among the p with p+2 squarefree. Remark 1: "very likely applicable" to general bounded multiplicative f satisfying a Bombieri–Vinogradov-type hypothesis, e.g. λ (not proved). Method: Vaughan decomposition, a Type II estimate via Helfgott–Radziwiłł/Pilatte/OpenAI operator moments, and major arcs via character–Mellin bounds. **read (model)** (introduction, Remarks 1–4, method paragraph).
10. **J. D. Lichtman**, Improved bounds for the binary Chowla conjecture, arXiv:2611.28392 (20 Nov 2026).
    Claimed: Σ_{n≤X} μ(n)μ(n+1) ≪_ε X/(log X)^{1−ε}; Σ_{p≤X} μ(p+2) ≪_ε π(X)/(log X)^{1/2−ε}; rate π(x)/(log x)^{1/2−ε} for #{p ≤ x : P⁺(p−1) ≤ x^{1/u}} = ρ(u)π(x). He notes the techniques apply to λ and any fixed shift h for the Chowla theorem. **read (model)** (abstract and introduction).

### Q2

11. **N. Lyall, A. Rice**, Polynomial differences in the primes, arXiv:1103.5030 (also in Combinatorial and Additive Number Theory, Springer 2014).
    Thm 1: for f ∈ ℤ[x] of degree k ≥ 1 with c_k > 0, r_f(N) = #{(p1, p2) ∈ P_N² : p1 − p2 ∈ f(ℕ)} = ∏_p (1 + (z_f(p) − 1)/(p−1)²) · (k/(c_k^{1/k}(k+1))) N^{(k+1)/k}/log² N + O(N^{(k+1)/k} log log N/log³ N). The proof is the circle method. **read (model)** (introduction and theorem).
12. **K. Matomäki, M. Radziwiłł, T. Tao**, Correlations of the von Mangoldt and higher divisor functions I. Long shift ranges, Proc. LMS 118 (2019) 284–350, arXiv:1707.01315.
    Asymptotics for Λ(n)Λ(n+h), d_k d_l, Λ d_k, for almost all |h| ≤ H with X^{8/33+ε} ≤ H ≤ X^{1−ε}. Earlier range X^{1/3+ε} (Mikawa; Perelli–Pintz; Baier–Browning–Marasingha–Zhao). **read† (via summariser)** (abstract).
13. **K. Matomäki, M. Radziwiłł, X. Shao, T. Tao, J. Teräväinen**, Higher uniformity of arithmetic functions in short intervals II. Almost all intervals, Invent. Math. (2026), arXiv:2411.05770.
    Gowers uniformity in almost all short intervals. Application: Hardy–Littlewood and divisor-correlation conjectures "with a short average over one variable". **read† (via summariser)** (search summary of abstract and blog).
14. **J. Friedlander, H. Iwaniec**, The polynomial X² + Y⁴ captures its primes, Ann. Math. 148 (1998), arXiv:math/9811185.
    Asymptotic for primes a² + b⁴ via the asymptotic sieve with a bilinear (Type II) axiom. **abstract only**.
15. **D. R. Heath-Brown, X. Li**, Prime values of a² + p⁴ (Invent. Math. 2017). **memory — unverified** (seen only as a search snippet).
16. **J. Merikoski**, Averaged form of the Hardy–Littlewood conjecture, arXiv:1605.04757.
    Asymptotic for averages of π_{2k}(x) over 2k ≤ x^θ with θ > 7/12, and lower bounds for averages over k ≤ C log x. **abstract only**.

### Q3

17. **T. Tao**, The logarithmically averaged Chowla and Elliott conjectures for two-point correlations, Forum Math. Pi (2016), arXiv:1509.05422.
    Two-point log-averaged Chowla and Elliott for *bounded* multiplicative functions (entropy decrement). Error o(1) relative to the trivial bound, which is absolute for 1-bounded functions. **read† (via summariser)** (abstract).
18. **H. A. Helfgott, M. Radziwiłł**, Expansion, divisibility and parity, arXiv:2103.06853.
    Log-averaged μ(n)μ(n+1) ≪ log X/(log log X)^{1/2} via expansion of a divisibility graph. Statement from Lichtman's introduction. **abstract only** (secondary).
19. **C. Pilatte**, Improved bounds for the two-point logarithmic Chowla conjecture, arXiv:2310.19357 (J. Amer. Math. Soc., per secondary sources).
    Log-averaged binary Chowla with saving (log X)^{−c}. **abstract only** (secondary).
20. **OpenAI**, Ordinary two-point correlations of multiplicative functions, preprint, 24 Sep 2026.
    Ordinary binary Chowla with O(X/(log X)^c), c > 0 absolute. Binary corrected Elliott for complex f with |f| ≤ 1 when one factor is uniformly non-pretentious against χ(n)n^{it}, |t| ≤ X. **abstract only** (repository index).
21. **M. N. Walsh**, Shifted convolutions of divisor functions, arXiv:2610.40439 (v2 12 Nov 2026).
    Claimed Thm 1.1: Σ Φ(n/x) d_k(n)d_l(n+h) = S_{k,l}(h)/((k−1)!(l−1)!) · x(log x)^{k+l−2} ∫Φ + O(x(log x)^{k+l−2−η}) for all k, l ≥ 1, h ≠ 0. This is relative error for unbounded functions. The method uses a density model at primes ≤ exp(L^{2/5}) and OpenAI's weighted dilation graphs, and needs O_A(L^{−A}) graph savings because the reduction loses powers of L. §1.2.4 suggests extensions (|λ_f|², sums of two squares). **read (model)** (introduction and outline).
22. **K. Matomäki, M. Radziwiłł**, Multiplicative functions in short intervals II, arXiv:2007.04290.
    For 1-bounded f whose primes satisfy a sieve-type lower density condition, almost-all-short-interval asymptotics with error relative to ∏(1 + (|f(p)|−1)/p), in intervals of length h0·∏(1 + (|f(p)|−1)²/p). Thm 1.9 as quoted verbatim in Mangerel's introduction. **abstract only** (arXiv abstract) plus **read (model)** of the theorem as quoted by Mangerel.
23. **A. P. Mangerel**, Divisor-bounded multiplicative functions in short intervals, Res. Math. Sci. 10 (2023), arXiv:2108.11401.
    Extends Matomäki–Radziwiłł to f uniformly bounded (not necessarily by 1) on primes, in typical intervals of length h(log X)^{c_f} with c_f explicit. **read (model)** (abstract and introduction).
24. **J. Teräväinen**, On binary correlations of multiplicative functions, Forum Math. Sigma 6 (2018) e10.
    Log-averaged binary correlations ~ product of means for bounded real f equidistributed in APs to fixed moduli. **abstract only**.

### Q4

25. **J. Maynard**, Primes in arithmetic progressions to large moduli I: Fixed residue classes, arXiv:2006.06572.
    Thm 1.1: for fixed a, if (1.3) Q1Q2² < x^{1−100ε}, (1.4) Q1^{12}Q2^{7} < x^{4−100ε}, (1.5) Q1^{20}Q2^{19} < x^{10−100ε}, then Σ_{q1≤Q1, q2≤Q2, (q1q2,a)=1} |π(x; q1q2, a) − π(x)/φ(q1q2)| ≪_{a,ε,A} x/(log x)^A. The exponent placement in (1.4)–(1.5) was reconstructed from garbled text extraction; it is consistent with the Cor 1.2 window x^{2δ} < d < min(x^{1/10−7δ/5}, x^{1/2−19δ}). Cor 1.3: the asymptotic holds for all but 18δQ moduli q ~ Q ≤ x^{1/2+δ}. Cor 1.4: q1 ≤ x^{1/21}, q2 ≤ x^{10/21−ε}. **read (model)** (pages 1–5).
26. **J. Maynard**, Primes in APs to large moduli II: Well-factorable estimates, arXiv:2006.07088.
    Moduli up to x^{3/5−ε} with suitably well-factorable weights; improved level for linear-sieve weights. **read† (via summariser)** (abstract).
27. **J. Maynard**, Primes in APs to large moduli III: Uniform residue classes, arXiv:2006.08250.
    Moduli of size x^{1/2+δ} with conveniently sized divisors, uniformly in residue class. **read† (via summariser)** (abstract).
28. **E. Bombieri, J. Friedlander, H. Iwaniec**, Primes in arithmetic progressions to large moduli, Acta Math. 156 (1986) 203–251 (and I, II, III series).
    Well-factorable level x^{4/7−ε} for fixed a; Theorem A in Maynard I gives the x^{1/2+δ} result with δ² log-saving. Statements as quoted in Maynard I. **read (model)** (as quoted).
29. **Y. Zhang** (Ann. Math. 2014); **D.H.J. Polymath**, Polymath 8a. x^{1/2+7/300} for smooth moduli, uniform in a. As quoted in Maynard I, Theorem C. **read (model)** (as quoted).
30. **J. Friedlander, A. Granville**, Limitations to the equi-distribution of primes I, Ann. Math. 129 (1989).
    For every N there are arbitrarily large a and x with Σ_{q≤x/log^N x, (q,a)=1} |π(x;q,a) − π(x)/φ(q)| ≫ x. This disproves the endpoint forms of Elliott–Halberstam and of Montgomery's conjecture. **abstract only**.
31. **J. D. Lichtman**, level 66/107 for triply well-factorable weights (2023). **abstract only** (search snippet; arXiv id not verified).

---

## Statements we should not make

1. "Nothing parity-sensitive is known about shifted primes", or "Σ_p λ(p+2) = o(π(x)) is open". Lü–Wang–Wu and Lichtman claim Σ_p μ(p+2) = o(π(x)), with the quantitative bound π(x)(log x)^{−1/2+ε}. These are unrefereed, and the claim is for μ, not λ. Say "claimed (2026, unrefereed) for μ".
2. "Binary Chowla is open in ordinary density". OpenAI (Sep 2026) and Lichtman (Nov 2026) claim it.
3. "The asymptotic for Σ_p τ_k(p+h) is open for k ≥ 3", or "Σ d_k(n)d_l(n+h) is open for k, l ≥ 3". Both are now claimed (Hu–Lü–Wang–Wu; Walsh). Say "open before Oct/Nov 2026; claimed since".
4. "A Selberg–Delange asymptotic for Σ_p w^{Ω(p+a)} is known for |w| < 1 / for Re w > 0 / in a neighbourhood of 1". Nothing found beyond CLT-scale neighbourhoods of 1 and integer points.
5. "Erdős–Kac for shifted primes gives the generating function at fixed w ≠ 1". It does not; it is a CLT statement.
6. "The w = −1 results contradict the prediction for Re w ≤ 0". They do not. Their error is absolute (o(π(x)) or π(x)(log x)^{−1/2+ε}), which is far too large to extract the w¹ coefficient. The prediction concerns relative-error information near w = 0.
7. "Hardy–Littlewood is known on average over h = y² ≤ H with H = x^θ, θ < 1". Not found. Lyall–Rice needs shifts up to N, and the "almost all h" theorems have exceptional sets that can swallow all the squares.
8. "Friedlander–Iwaniec / Heath-Brown bilinear methods have been applied to prime pairs with polynomial gaps". Not found.
9. "Tao's entropy decrement gives relative-error correlations for z^{Ω}, |z| < 1". It handles bounded functions with absolute o(log x) error only. No relative two-point result for z^Ω with 0 < |z| < 1 was found.
10. "Maynard I gives bilinear equidistribution for arbitrary moduli up to x^{11/21}". It requires the factorisation sizes (Q1, Q2) in the stated region; arbitrary α, β are allowed only on that split.
11. "A Type II estimate in the modulus for {p+2} would break parity". Bilinear-in-modulus estimates are level-of-distribution information, and full EH is believed (Bombieri's asymptotic sieve) not to break parity. The parity-breaking input is Type II in the sequence variable. I did not verify the exact attribution — check before writing.
12. "Friedlander–Granville obstructs fixed a = −2". Their counterexamples use large a.
13. Maynard I (1.4)–(1.5) were reconstructed from a garbled text extraction and cross-checked against Cor 1.2. Confirm against the typeset PDF before formal use.
