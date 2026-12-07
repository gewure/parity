# A4 — Averages over the shift h; novelty check of the spectral singular-series formula

Literature round 2026-12-07. Status marks:
- **read (model)**: I opened the PDF myself, extracted the text, and read the statement quoted here.
- **read† (via summariser)**: arXiv abstract page passed through a fetch summariser.
- **abstract only**: only search snippets or abstract seen.
- **memory — unverified**: not checked against a source in this round.

Notation: X is the length of the n-sum and H the shift range, matching the papers. The task's x is X.

---

## Short answers

**1(a) Smallest H for averaged Hardy–Littlewood, Λ(n)Λ(n+h).**
- The smallest H is **H ≥ X^{8/33+ε}**, from Matomäki–Radziwiłł–Tao I (PLMS 2019, Thm 1.3(i)). For X^{8/33+ε} ≤ H ≤ X^{1−ε}:
  Σ_{X<n≤2X} Λ(n)Λ(n+h) = 𝔖(h)X + O_A(X log^{−A} X)
  holds for all but O_A(H log^{−A} X) of the h with |h−h₀| ≤ H, for any 0 ≤ h₀ ≤ X^{1−ε}.
- Before that, Mikawa (1991) and Perelli–Pintz had X^{1/3+ε} ≤ H with the same log-power error terms.
- **Nothing better for ℓ = 2 as of Jan 2026.** MRSTT II (arXiv:2411.05770v2, Jan 2026, to appear in Invent. Math.) itself says "the case H = X^{8/33+ε} and ℓ = 2 was known by [MRT]". Its own new result is the ℓ-point version Λ(n)Λ(n+h)…Λ(n+(ℓ−1)h) for almost all h ≤ H with H ≥ X^{1/3+ε}. That is the record for ℓ ≥ 3; it does not improve ℓ = 2.
- My searches for 2020–2026 found nothing below 8/33 for prime pairs.
- **Weaker variants reach much smaller H:**
  - Prime × almost-prime and almost-prime × almost-prime: Evans, H ≥ log^{19+ε} X for P₂–P₂ with a size restriction on one prime factor, and X^{1/6+ε} for prime–P₂.
  - Hybrid μ…μΛ…Λ with at least one μ: Lichtman–Teräväinen, H ≥ (log X)^{ℓ+ε}.
  - Divisor and Titchmarsh correlations: MRT II, H ≥ (log X)^{10000 k log k}, with a weak o(·) error.

**1(b) Averaged Chowla (MRT, Algebra & Number Theory 2015).** Yes, H can grow arbitrarily slowly. Thm 1.1: for 10 ≤ H ≤ X,
  Σ_{h₁..h_k ≤ H} |Σ_{n≤X} λ(n+h₁)…λ(n+h_k)| ≪_k (log log H / log H + 1/log^{1/3000} X) H^k X.
- In particular Σ_{h≤H} |Σ_{n≤X} λ(n)λ(n+h)| = o(HX) whenever H → ∞.
- Thm 1.2: for fixed δ there is H(δ) such that |Σ_{n≤X} λ(n)λ(n+h)| ≤ δX for all but H^{1−δ/5000} of the |h| ≤ H.
- Thm 1.6 is an averaged Elliott statement for 1-bounded multiplicative functions under a non-pretentiousness hypothesis (the "corrected" Elliott conjecture with M(g; X, Q) → ∞).

**1(c) Averages over h of z^{Ω(n)} w^{Ω(n+h)}, or of multiplicative functions with complex parameters.**
- **I found no result giving a main-term asymptotic.**
- What exists:
  - MRT 2015 Thm 1.6 covers 1-bounded g, so |z|, |w| ≤ 1, but it gives only an o(H^k X) upper bound under non-pretentiousness. That is useless for a main term of size X(log X)^{Re z + Re w − 2}.
  - MRT I/II and MRSTT II cover d_k with **integer** k only.
  - Teräväinen (FMS 2018) treats log-averaged correlations of z^{ω_{>x^a}(n)} w^{ω_{>x^b}(n+1)}. These count large prime factors only, so no small-prime singular series appears.
  - Gorodetsky–Rodgers (2018/2020) conjecture the short-interval variance of d_z for real z > 0 at H = X^δ. They do this through function-field z-measures, not singular-series averages.
- I saw no paper proving an averaged-over-h asymptotic for d_z(n)d_w(n+h) or z^{Ω(n)}w^{Ω(n+h)} with non-integer or complex z, w. This is a search result, not a proof of absence.

**1(d) From "almost all h" to a specific h.**
- **No method does this for Λ.** All known averaged-HL results are circle-method or "almost all short interval" statements and say nothing about an individual h. MRT I remarks that (12) "is not known to hold for any single choice of h".
- The only "averaged → fixed h" mechanism I found is Tao's two-point log-Chowla argument (Forum Math. Pi 2016).
  - It uses the complete multiplicativity λ(pn) = −λ(n) and logarithmic averaging. These turn the fixed-shift sum into a sum over shifts p·(small) for primes p ∈ 𝒫.
  - An entropy-decrement argument then decouples it, and the averaged MRT bound finishes.
  - It needs bounded multiplicative functions and log-averaging, and it gives only o(·) with no main term. It does not apply to Λ.
- **Explicit obstructions:**
  - MRT 2015 says its methods "cannot produce a gain much larger than 1/log H". A gain beyond 1/log X "could then potentially localize λ to primes" and give averaged prime tuples in short h-ranges, "well beyond the capability of our methods".
  - MRT II says an O_A(X log^{−A} X) error for averaged d_k correlations "likely would allow us to obtain the Hardy–Littlewood conjectures on average with a small averaging 0 < |h| ≤ X^ε". So the H-range for Λ is held back by the error-term quality, not by the averaging.
- **Maynard–Tao and Polymath8b give existence only.**
  - H₁ ≤ 246 unconditionally. Under GEH, H₁ ≤ 6, and "for any admissible triple (h₁,h₂,h₃) … at least two of n+h₁, n+h₂, n+h₃ are prime" infinitely often.
  - Polymath8b §8 shows by a modified Selberg parity argument that 6 "is the best possible that one can obtain from purely sieve-theoretic considerations", even under GEH.
  - For H₁ = 2, the blocking weight is ω(n) = 1 − λ(n)λ(n+2), which is Selberg's argument.
  - Under plain EH, Maynard's 12 was not improved, but parity does not exclude 6.

**2(i) The twin case of our formula. It is known; this is the exact form.** With 𝔖(k) = 0 for odd k:
- **Cesàro mean:**
  Σ_{k≤x} (x−k)𝔖(k) = ½x² − ½x log x + ½(1−γ−log 2π)x + E(x).
  - E(x) = O(x^{1/2+ε}) is from Friedlander–Goldston 1995 Prop. 2 together with Montgomery–Soundararajan.
  - Vaughan (PLMS 2001) improves this to E(x) ≪ x^{1/2} exp(−c (log x)^{3/5}(log log x)^{−1/5}) unconditionally, and to x^{5/12+ε} on RH.
  - Goldston–Suriajaya (2020) prove E(x) = Ω_±(x^{1/4}).
  - Dividing by x: Σ_{h≤H}(1−h/H)𝔖(h) = H/2 − ½ log H + ½(1−γ−log 2π) + O(H^{−1/2+ε}).
  - This matches our conjecture at z = w = 0, since κ = 1, E(0) = 1 and Γ(2) = 1. Our conjectured error O((log H)^{κ−1}) = O(1) is consistent, but much weaker than the truth, because a nonzero constant ½(1−γ−log 2π) is present.
- **Montgomery–Soundararajan (CMP 2004)**, eq. (47), citing Goldston (Glasgow Math. J. 1990):
  2Σ_{m=1}^{h} (h−m)𝔖({0,m}) = h² − h log h + Bh + O(h^{1/2+ε}), B = 1 − γ − log 2π.
  Their Theorem 2 extends this to all k-point averages R_k(h).
- **Unweighted sum (Friedlander–Goldston 1995):**
  Σ_{k≤x} 𝔖(k) = x − ½ log x + O((log x)^{2/3}).
  - Our framework predicts the analogue Σ_{h≤H} 𝔖(z,w;h) = H − (E(0)/(2Γ(1+κ)))(log H)^κ + … . The s = 0 singularity gives the same coefficient for the unweighted and the Cesàro-weighted sums. This is my derivation, not a source.
  - This unweighted form is a cheap second numerical test.

**2(ii) Generalised singular series with a (log H)^κ secondary term. Not found.**
- The (log H)^κ term with non-integer κ = (1−z)(1−w), the constant E(0)/(2Γ(1+κ)), and the definition 𝔖(z,w;h) = ∏ E_p(z,w;h)/(E_p(z)E_p(w)) all appear to be **new as far as this search could tell**.
- The closest sources:
  - **Conrey–Keating III** bring a sum over h inside and handle Σ_h h^{−s−α̂−β̂} of divisor-correlation singular series (with shifts) by Perron's formula. This is the same mechanism (a Dirichlet series in h, with the secondary term coming from s = 0), but for integer-k divisor functions with shifts, aimed at zeta moments. I saw no closed (log H)^κ formula stated there.
  - **Smilansky (IJNT 2013)**, for sums of two squares: writes D(s) = ζ(s)A(s) and gets only the leading term of Σ(H−h)T_h. He does not analyse s = 0.
  - **Ng–Thom** derive the singular series for d_k(n)d_l(n+h) at fixed h. They do not average over h.
  - **Gorodetsky–Rodgers** give the variance of d_z in short intervals for real z, at scale X^δ.
- **Plausible consistency check (my inference, not in any source):**
  - The (1−h/H)-weighted sum is exactly the off-diagonal part of the variance of Σ_{x<n≤x+H} f(n).
  - For f = z^Ω and w = z̄, the diagonal is ≍ H(log X)^{|z|²−1} = H(log X)^{z+z̄−2}(log X)^{κ}.
  - The off-diagonal correction from our formula is ≍ −H(log X)^{z+z̄−2}(log H)^{κ}.
  - So our formula predicts Var ≈ c·H(log X)^{z+z̄−2}[(log X)^κ − (log H)^κ]·(…). This is the analogue of Montgomery–Soundararajan's H log(X/H).
  - For real z it should match the δ → 0 behaviour of Gorodetsky–Rodgers' F_z(1−δ), with 1 − F_z(1−δ) ∝ δ^{(1−z)²}. **Not checked.** This would be a worthwhile cross-check against their function-field theorem (Thm 1.5/1.8 and Prop. 1.6), which is proved in the q → ∞ limit.

---

## Sources

### Part 1(a): averaged Hardy–Littlewood

1. **K. Matomäki, M. Radziwiłł, T. Tao, "Correlations of the von Mangoldt and higher divisor functions I. Long shift ranges", Proc. LMS 118 (2019) 284–350.** arXiv:1707.01315 (v3). https://arxiv.org/abs/1707.01315
   - Thm 1.3: fix A, ε, k, l ≥ 2, X^{σ+ε} ≤ H ≤ X^{1−ε} with σ = 8/33, and 0 ≤ h₀ ≤ X^{1−ε}. Then (i) Λ·Λ, (ii) d_k·d_l, (iii) Λ·d_k and (iv) Goldbach Λ(n)Λ(N−n) each hold with error O_A(X log^{−A} X) for all but O_A(H log^{−A} X) of the h with |h−h₀| ≤ H.
   - §1.1: the best previous range was Mikawa and Perelli–Pintz, X^{1/3+ε} ≤ H; for d₃·d₃ it was Baier–Browning–Marasingha–Zhao (power saving).
   - The method is the circle method plus Dirichlet-polynomial mean values for "Type d₃/d₄" sums.
   - Status: **read (model)** (intro §1.1–1.2 extracted and read).
2. **K. Matomäki, M. Radziwiłł, T. Tao, "Correlations of the von Mangoldt and higher divisor functions II. Divisor correlations in short ranges", Math. Ann. 374 (2019).** arXiv:1712.08840. https://arxiv.org/abs/1712.08840
   - Thm 1.1: for k ≥ l ≥ 2 and log^{10000 k log k} X ≤ H ≤ X^{1−ε}:
     Σ_{0<|h|≤H} |Σ_{X<n≤2X} d_k(n)d_l(n+h) − C_{k,l,h} X(log X)^{k+l−2}| = o(HX(log X)^{k+l−2}),
     and the same for Λ·d_k. Here C_{k,l,h} = (Γ(k)Γ(l))^{−1} ∏_p S_{k,l,p}(h).
   - The saving is only (log X)^{−ε(X)}. Λ·Λ is explicitly omitted ("nothing new to say").
   - The method cannot go below H ≈ (log X)^{k log k − k + 1}.
   - Status: **read (model)**.
3. **K. Matomäki, M. Radziwiłł, X. Shao, T. Tao, J. Teräväinen, "Higher uniformity of arithmetic functions in short intervals II. Almost all intervals", arXiv:2411.05770 (v1 Nov 2024, v2 Jan 2026; "to appear in Invent. Math.").** https://arxiv.org/abs/2411.05770
   - Thm 1.5: for ℓ ∈ ℕ and X^{1/3+ε} ≤ H ≤ X^{1−ε},
     Σ_{n≤X} Λ(n)Λ(n+h)…Λ(n+(ℓ−1)h) = (1+o(1))𝔖(0,h,…,(ℓ−1)h)X
     for a proportion 1−o(1) of 1 ≤ h ≤ H.
   - The text states that the ℓ = 2 case at H = X^{8/33+ε} was already known [MRT I], and that for ℓ ≥ 3 there was nothing before except what part I would give (X^{5/8+ε}).
   - Thm 1.6 is the analogue for d_k with X^ε ≤ H.
   - Status: **read (model)** (§1.3 extracted).
4. **H. Mikawa, "On prime twins", Tsukuba J. Math. 15 (1991) 19–29.** https://projecteuclid.org/journals/tsukuba-journal-of-mathematics/volume-15/issue-1/On-prime-twins/10.21099/tkbjm/1496161564.pdf
   - As described by MRT I: averaged HL for X^{1/3+ε} ≤ H ≤ X^{1−ε}, with all but O_A(H log^{−A} X) exceptions and error O_A(X log^{−A} X).
   - Status: **memory — unverified** for the original; the statement is **read (model)** via MRT I's account.
5. **A. Perelli, J. Pintz, "On the exceptional set for Goldbach's problem in short intervals", J. London Math. Soc. (2) 47 (1993) 41–49.** This is the reference MRT I cite.
   - A separate paper also exists: **A. Perelli, J. Pintz, "On the exceptional set for the 2k-twin primes problem", Compositio Math. 82 (1992) 355–372**, http://www.numdam.org/item/CM_1992__82_3_355_0/
   - Statement as for Mikawa (X^{1/3+ε}), per MRT I.
   - Status: **abstract only / via MRT I**. I did not read either paper. MRT I's bibliography lists only the 1993 JLMS paper as [70].
6. **K. Kawada, "The prime k-tuplets in arithmetic progressions", Tsukuba J. Math. 17 (1993) 43–57.**
   - Cited by MRT I among averaged results with H growing moderately.
   - Status: **memory — unverified** (citation only, from MRT I's bibliography).
7. **D. Wolke, "Über das Primzahl-Zwillingsproblem", Math. Ann. 283 (1989) 529–537.**
   - Same as Kawada.
   - Status: citation only, from MRT I's bibliography.
8. Other early averaged-HL references from MRT I's list: van der Corput (Acta Arith. 2, 1937), Lavrik (Dokl. 1960), and Balog, "The prime k-tuplets conjecture on average" (Allerton 1989, Birkhäuser 1990).
   - Status: citation only.
9. **N. Evans, "Correlations of almost primes", arXiv:2102.12297 (Math. Proc. Camb. Phil. Soc., forthcoming at time of v3).** https://arxiv.org/abs/2102.12297
   - Asymptotic for #{n = p₁p₂ ≤ X : n+h = P₂} for almost all |h| ≤ H, log^{19+ε} X ≤ H ≤ X^{1−ε}, with a size restriction on one prime factor.
   - Prime vs P₂ for X^{1/6+ε} ≤ H ≤ X^{1−ε}.
   - Status: **read† (via summariser)**.
10. **J. D. Lichtman, J. Teräväinen, "On the Hardy–Littlewood–Chowla conjecture on average", Forum Math. Sigma 10 (2022) e57.** arXiv:2111.08912. https://arxiv.org/abs/2111.08912
    - Thm 1.2: for k, ℓ ≥ 1 and (log X)^{ℓ+ε} ≤ H ≤ exp((log X)^a),
      Σ_{h₁≤H} |Σ_{n≤X} μ(n+h₁)…μ(n+h_k)Λ(n+a₁)…Λ(n+a_ℓ)| ≪ HX log log H / log H.
    - Also a version with a nearly power-saving exceptional set.
    - It needs at least one μ factor (k ≥ 1); the pure k = 0 case is MRT I.
    - Status: **read (model)**.

### Part 1(b): averaged Chowla

11. **K. Matomäki, M. Radziwiłł, T. Tao, "An averaged form of Chowla's conjecture", Algebra & Number Theory 9 (2015) 2167–2196.** arXiv:1503.05121. https://arxiv.org/abs/1503.05121
    - Thm 1.1, Thm 1.2 and Thm 1.6 (averaged corrected Elliott for 1-bounded g, with h_j-averages over arbitrary length-H windows) are as in the short answers.
    - Remark after Thm 1.2: methods "cannot produce a gain much larger than 1/log H"; a gain beyond 1/log X could localise to primes, which is "well beyond the capability of our methods".
    - Status: **read (model)**.
12. **J. Guo, "Logarithmic Chowla correlations across all shift scales", arXiv:2608.23500 (Aug–Sep 2026).** https://arxiv.org/abs/2608.23500
    - Claims |Σ_{n≤y} λ(n)λ(n+h)/n| ≪ (log x)^{1−c} for all h outside an exceptional set of size ≪_A H(log x)^{−A}.
    - Recent, single-author and unrefereed.
    - Status: **read† (via summariser)**. Treat with caution.

### Part 1(c): complex parameters / general multiplicative

13. **J. Teräväinen, "On binary correlations of multiplicative functions", Forum Math. Sigma (2018).** arXiv:1710.01195.
    - Logarithmically averaged discorrelation for real g uniformly distributed in progressions.
    - Application: z^{ω_{>x^a}(n)} w^{ω_{>x^b}(n+1)}, i.e. large prime factors of n and n+1 are independent in log-density.
    - Status: **read (model)** (abstract and grep of Thm 1.11).
14. **J. Kim, "On asymptotics of shifted sums of Dirichlet convolutions", arXiv:2310.00668 (v5 2025).**
    - f = g∗1 with g Ramanujan, assuming moment bounds for its L-function. Asymptotic for Σ f(n)f(n+h) for all but O(HX^{−ε²/3}) of the h ≤ H, with X^{23/24+10ε} ≤ H ≤ X^{1−ε}.
    - Status: **read† (via summariser)**.
15. **J. Kim, "Short exponential sums and ternary correlations of multiplicative functions", arXiv:2603.23250 (2026).**
    - Averaged ternary correlations of divisor-bounded multiplicative functions, conditional on L-function moment bounds.
    - Status: **read† (abstract only)**. Not checked for z^Ω.

### Part 1(d): averaged to fixed h; parity

16. **T. Tao, "The logarithmically averaged Chowla and Elliott conjectures for two-point correlations", Forum Math. Pi 4 (2016) e8.** arXiv:1509.05422.
    - For a₁b₂ − a₂b₁ ≠ 0: Σ_{x/ω(x)<n≤x} λ(a₁n+b₁)λ(a₂n+b₂)/n = o(log ω(x)).
    - Mechanism (§1): use λ(pn) = −λ(n) to pass to Σ_p λ(n)λ(n+p)1_{p|n}; then average over j ≤ H, apply the entropy decrement, then the circle method plus MRT short-interval bounds.
    - This is the only source found that turns an average over shifts into a fixed shift, and it needs complete multiplicativity, |f| ≤ 1 and log-averaging.
    - Status: **read (model)** (§1 overview).
17. **H. A. Helfgott, M. Radziwiłł, "Expansion, divisibility and parity", arXiv:2103.06853.**
    - Σ_{n≤x} λ(n)λ(n+1)/n ≪ log x/√(log log x) (stated as O(1/√(log log x)) after normalisation). Σ_{n≤N} λ(n)λ(n+1) = o(N) at almost all scales.
    - Status: **read† (via summariser)**.
18. **D.H.J. Polymath, "Variants of the Selberg sieve, and bounded intervals containing many primes", Res. Math. Sci. 1 (2014) art. 12.** arXiv:1407.4897.
    - H₁ ≤ 246 unconditionally; H₁ ≤ 6 under GEH (Thm 1.4(xii)), via DHL[3,2].
    - §8: the parity barrier prohibits any sieve-theoretic bound better than 6, even on GEH. The weight is built from 1 − λ(n+i)λ(n+i′); for H₁ = 2 it is 1 − λ(n)λ(n+2) (Selberg).
    - Under EH alone, Maynard's 12 stands, but parity does not exclude 6.
    - Status: **read (model)**.

### Part 2: averages of singular series

19. **H. L. Montgomery, K. Soundararajan, "Primes in short intervals", Comm. Math. Phys. 252 (2004) 589–617.** arXiv:math/0409258.
    - Thm 2: R_k(h) = μ_k(−h log h + Ah)^{k/2} + O_k(h^{k/2−1/(7k)+ε}) with A = 2 − γ − log 2π; R₂(h) = −h log h + Ah + O(h^{1/2+ε}).
    - Eq. (47), attributed to Goldston [Glasgow Math. J. 32 (1990) 285–297]:
      2Σ_{m≤h}(h−m)𝔖({0,m}) = h² − h log h + Bh + O(h^{1/2+ε}), B = 1 − γ − log 2π.
    - Note: in the arXiv version the reference numbers in the text (e.g. "[7]") do not always match the bibliography.
    - Status: **read (model)**.
20. **J. B. Friedlander, D. A. Goldston, "Some singular series averages and the distribution of Goldbach numbers in short intervals", Illinois J. Math. 39 (1995) 158–180.** https://projecteuclid.org/journals/illinois-journal-of-mathematics/volume-39/issue-1/Some-singular-series-averages-and-the-distribution-of-Goldbach-numbers/10.1215/ijm/1255986635.full
    - Σ_{k≤x}𝔖(k) = x − ½ log x + O((log x)^{2/3}).
    - Prop. 2 is the Cesàro form with O(x^{1/2+ε}).
    - Status: **read (model) via Goldston–Suriajaya's account (eqs. 1.7–1.8 of arXiv:2007.14616)**. The original was not opened.
21. **R. C. Vaughan, "On a variance associated with the distribution of primes in arithmetic progressions", Proc. LMS (3) 82 (2001) 533–553.**
    - Cesàro mean error ≪ x^{1/2} exp(−c(log 2x)^{3/5}(log log 3x)^{−1/5}); on RH ≪ x^{5/12+ε}.
    - Also covers a more general singular series for primes in arithmetic progressions.
    - Status: **via Goldston–Suriajaya (read model)**. The original was not opened.
22. **D. A. Goldston, A. I. Suriajaya, "The error term in the Cesàro mean of the prime pair singular series", arXiv:2007.14616.**
    - E(x) = Ω_±(x^{1/4}) in Σ_{k≤x}(x−k)𝔖(k) = ½x² − ½x log x + ½(1−γ−log 2π)x + E(x).
    - Status: **read (model)**.
23. **D. A. Goldston, A. I. Suriajaya, "A singular series average and the zeros of the Riemann zeta-function", arXiv:2007.16099.**
    - Riesz means S_m(x) = Σ_{k≤x}(x−k)^m 𝔖(k) = x^{m+1}/(m+1) − ½x^m(log x − H_m + γ + log 2π) + E_m(x), with an explicit formula for E_m (m ≥ 2) over the zeros of ζ.
    - Status: **read (model)** (intro).
24. **B. Conrey, J. P. Keating, "Moments of zeta and correlations of divisor-sums: III", arXiv:1506.06844** (series I–V: 1506.06842, 1506.06843, 1506.06844, 1603.06893, 1701.06651).
    - The sum over shifts h of the shifted divisor-correlation singular series (with shift parameters α̂, β̂) is handled by Perron's formula on Σ_{h,d,q} μ(q)G_A G_B/(q^{2−α̂−β̂} h^{s+α̂+β̂} d^{1+s}).
    - Structurally this is the closest analogue to our Dirichlet-series-in-h mechanism. No (log H)^κ formula with non-integer κ was seen.
    - Status: **read (model)** (§ around eq. (5) of part III only).
25. **N. Ng, M. Thom, "Bounds and conjectures for additive divisor sums", Funct. Approx. 60 (2019) 97–142.** arXiv:1609.01411.
    - Conjectured singular series and asymptotic for Σ d_k(n)d_l(n+h) at fixed h, uniform for h ≤ x^{1−ε}. Lower bounds for k, l ≥ 3. No averaging over h of the singular series was found by grep.
    - Status: **read (model)** (grep-level only).
26. **O. Gorodetsky, B. Rodgers, "The variance of the number of sums of two squares in F_q[T] in short intervals", arXiv:1810.06002 (Amer. J. Math., per later citations — journal not checked).**
    - Thm 1.5/1.8: for d_z (real z > 0, z ≠ 1) in F_q[T], Var ~ q^{h+1} F_z(1−δ) n^{z²−1}/Γ(z²), with F_z the z-measure distribution function.
    - Conjecture 4 (integers): V_{d_z}(X; X^δ) ~ a_z F_z(1−δ)/Γ(z²) H(log X)^{z²−1}.
    - Derived from z-measures, not from singular-series averages.
    - Status: **read (model)** (§1.3, §5.5).
27. **Y. Smilansky, "Sums of two squares — pair correlation and distribution in short intervals", IJNT (2013).** arXiv:1208.2419.
    - Thm 1: the pair singular series T_h for sums of two squares has mean value β, via Perron's formula with D(s) = ζ(s)A(s), A absolutely convergent for σ > 0. Only the leading term is obtained; the s = 0 behaviour is not analysed.
    - Status: **read (model)** (statement partly garbled in extraction; error term not confirmed).
28. Related but not opened:
    - Freiberg–Kurlberg–Rosenzweig, "Poisson distribution for gaps between sums of two squares…" (CNTP 11, 2017; arXiv:1701.01157).
    - Keating–Rodgers–Roditty-Gershon–Rudnick, "Sums of divisor functions in F_q[t] and matrix integrals" (arXiv:1504.07804).
    - Lester, "On the variance of sums of divisor functions in short intervals" (arXiv:1502.01170).
    - Status: **abstract only**.

---

## Statements we should not make

- **Do not say** averaged Hardy–Littlewood for Λ(n)Λ(n+h) is known for H = X^ε, or for H a power of log X. The record is X^{8/33+ε} (MRT I). MRSTT II's X^{1/3+ε} concerns ℓ ≥ 3 and does not improve ℓ = 2.
- **Do not say** MRSTT II "proves Hardy–Littlewood on average for short H". It proves the ℓ-point progression version Λ(n)Λ(n+h)…Λ(n+(ℓ−1)h) for H ≥ X^{1/3+ε}, with a (1+o(1)) error.
- **Do not cite** MRT II as covering Λ·Λ. It explicitly omits it, and its error is only o(·), saving (log X)^{−ε(X)}.
- **Do not say** averaged Chowla (MRT 2015) gives any main term for z^{Ω}-type functions. It is an o(H^k X) upper bound for 1-bounded functions only.
- **Do not claim** any known method passes from "almost all h ≤ H" to a fixed h for Λ. Tao's two-point argument works only for bounded completely multiplicative functions under log-averaging, and gives only o(·).
- **Do not say** Maynard–Tao/Polymath gives a specific gap. It gives existence of some gap ≤ 246, or ≤ 6 on GEH.
- **Do not say** parity rules out 6 or 4 under EH. Polymath8b's parity argument shows 6 is optimal for sieve methods. Under EH alone they reach only 12, but parity does not forbid 6.
- **Do not attribute** the Cesàro formula with "½ log H" to Montgomery–Soundararajan alone. The chain is: Hardy–Littlewood (unpublished PN VII, via Rankin 1940), Goldston 1990, Friedlander–Goldston 1995 (Prop. 2), Montgomery–Soundararajan 2004, Vaughan 2001 (best error).
- **Do not write** the twin case as "H²/2 − (H/2)log H + O(H)" as if that were the sharp statement. The constant term ½(1−γ−log 2π)H is known, with error O(H^{1/2} exp(−c…)) (Vaughan) and Ω_±(H^{1/4}).
- **Do not claim** our formula is new without the qualifier "not found in this search". The mechanism (a Dirichlet series in h with a ζ(1+s)^κ-type singularity at s = 0) is standard, and Conrey–Keating use it for integer-k divisor singular series. What appears new is the general non-integer κ = (1−z)(1−w), the constant E(0)/(2Γ(1+κ)), and the "spectral singular series" packaging.
- **Do not cite** Kawada, Wolke, Perelli–Pintz or Mikawa statements as read. They are known here only through MRT I's summary.
- **Do not rely on** arXiv:2608.23500 (Guo) or Kim's preprints as established results.
