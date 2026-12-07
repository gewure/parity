# A2: correlations Σ z^{Ω(n)} w^{Ω(n+h)} and the joint law of (Ω(n), Ω(n+h))

Literature round 2026-12-07. Sources were opened with web fetch on 2026-12-07. Status marks:
"read (model)" means I opened the paper (full text or the relevant pages) and saw the statement myself.
"read† (via summariser)" means the statement came through a fetch summariser, not a check against the PDF.
"abstract only" means only the arXiv abstract page was seen.
"memory — unverified" means the source was not opened in this round.
Theorem numbers are given only where the opened text showed them.

## Short answers

**Q1. Joint Erdős–Kac.**
- *Qualitative result.* Mangerel (arXiv 1612.09544, p. 4) attributes the bivariate Erdős–Kac theorem for (ω(n), ω(n+a)) to **LeVeque, Trans. AMS 66 (1949) 440–463**. In this theorem the normalized pair converges to two independent standard Gaussians, with no rate. Mangerel also points to **Kubilius, *Probabilistic Methods in the Theory of Numbers*, Ch. VII** for more general joint laws of additive functions at shifted arguments, proved by Cramér–Wald methods with no rates.
- *First quantitative version.* Mangerel's own Theorem 1.7 gives an L^∞ distance ≪ (log₃x)(log₂x)^{-1/4}, restricted to n, n+a both squarefree.
- *Halberstam.* I did not find a Halberstam result specific to this joint problem and did not open his papers. Do not cite him for it.
- *Ω(n), Ω(n+1) with logarithmic averaging.* Charamaras–Richter (arXiv 2412.17583) prove that for any bounded a, b, the log-average of a(Ω(n))b(Ω(n+1)) equals the product of the separate means, up to O((log₃N)²/√(log₂N)).
- *Local limit theorems.*
  - Tao–Teräväinen (arXiv 2512.01739, Thm 1.7) give P(Ω(n)=Ω(n+1)) = (1+O((log₂x)^{-c}))/(2√(π log₂x)) for x in a set of logarithmic density 1. The same holds for ω, and for τ with a constant c_τ. This proves the Erdős–Pomerance–Sárközy conjecture.
  - Andreevski (arXiv 2610.28328, Oct 2026, Thm 1.1; not yet refereed) gives a joint local limit theorem for #{n≤x: ν₀(n)=m₀, ν₁(n+1)=m₁}, with ν_i ∈ {ω, Ω}. The main term is the product Gaussian G_{log₂x}(m). The error is O((log₂x)^{-1-c}), *additive* and uniform in m ∈ ℤ², for x in a set of logarithmic density 1.

**Q2. Real z, w: bounds, asymptotics, Sathe–Selberg for pairs.**
- *Upper bounds.* Nair–Tenenbaum (Acta Math. 180, 1998) and Henriot (arXiv 1102.1643) bound Σ F(|Q₁(n)|,…,|Q_k(n)|) from above for F in the class M_k(A,B,ε). That class covers F(a,b) = z^{Ω(a)}w^{Ω(b)} directly only when z, w ≤ 2^{ε}, or after standard modifications (our inference). The expected bound Σ_{n≤x} z^{Ω(n)}w^{Ω(n+h)} ≪_{z,w,h} x(log x)^{z+w-2} for 0 < z, w < 2 then follows; we did not see it stated in this form.
- *Asymptotics.* I found no asymptotic formula, and no matching lower bound, for real z, w ≠ 1. Not even a neighbourhood of (1,1) is covered.
- *Sathe–Selberg for pairs.* None found. The local laws above (Tao–Teräväinen, Andreevski) give only an additive error of size (log₂x)^{-1-c}. They therefore say nothing about #{Ω(n)=k, Ω(n+1)=l} when k or l is far from log₂x, such as k = l = 1.
- *Ω(n) = Ω(n+1) infinitely often.*
  - Heath-Brown 1984 proved d(n)=d(n+1) infinitely often. According to Goldston–Graham–Pintz–Yıldırım (GGPY) his method also gives Ω(n)=Ω(n+1), and according to Tao–Teräväinen he obtained a count ≫ x/log⁷x.
  - Hildebrand (Pac. J. Math. 129, 1987) obtained ≫ x/(log₂x)³ for d(n)=d(n+1).
  - Schlage-Puchta proved ω(n)=ω(n+1) infinitely often.
  - GGPY (arXiv 0803.2636): Ω(x)=Ω(x+1)=A infinitely often for each A≥4; ω(x)=ω(x+1)=A for each A≥3; Ω(x)=Ω(x+2)=B for each B≥5.
  - Tao–Teräväinen (Thm 1.7) give the asymptotic density, for almost all x in logarithmic density.

**Q3. Tao 2016, the later papers, and quantitative rates.**
- *Tao (Forum Math. Pi 2016, arXiv 1509.05422).*
  - Theorem 1.3 is the logarithmically averaged non-asymptotic Elliott conjecture. Corollary 1.5 is the asymptotic form: Σ_{x/ω<n≤x} g₁(a₁n+b₁)g₂(a₂n+b₂)/n = o(log ω(x)).
  - Hypotheses of Corollary 1.5: g₁, g₂ are multiplicative with |g_i| ≤ 1, and a₁b₂−a₂b₁ ≠ 0.
  - Non-pretentiousness (1.8): inf_{|t|≤Ax} Σ_{p≤x}(1−Re g₁(p)χ(p)p^{-it})/p → ∞ for every Dirichlet character χ and every A ≥ 1.
- *Does g = e^{iθΩ} qualify?*
  - For the principal character at t=0 the sum is (1−cos θ)log₂x → ∞.
  - For general χ and |t| ≤ Ax one needs the Vinogradov–Korobov computation that Tao calls "not difficult" for λ.
  - I believe it holds for every θ ∉ 2πℤ. This is our inference, not seen stated for general θ.
  - Charamaras–Richter Cor. 1.8 handles e(kαΩ(n)) with α irrational. Tao–Teräväinen §4 verify the needed pretentiousness lower bound for e(αΩ_{>w}(n)) with 1/R ≤ |α| ≤ 1/2.
  - In every case the conclusion is only o(log x), or a saving of a power of log. The conjectured main term (log x)^{z+w−2} is smaller still (see (c)).
- *Matomäki–Radziwiłł–Tao (Algebra & Number Theory 9, 2015, arXiv 1503.05121).* Chowla holds averaged over shifts h ≤ H for any H → ∞.
- *Tao–Teräväinen, Duke 2019 (arXiv 1708.02610).* Logarithmic correlation sequences are uniform limits of periodic sequences, which gives the odd-order log-Chowla cases.
- *Tao–Teräväinen, J. Théor. Nombres Bordeaux 2018 (arXiv 1710.02112).* A shorter proof of the odd-order cases.
- *Rates for Σ_{n≤x} λ(n)λ(n+1)/n:*
  - Helfgott–Radziwiłł (arXiv 2103.06853): (1/log x)·Σ = O(1/√(log₂x)).
  - Pilatte (arXiv 2310.19357): Σ = O((log x)^{1−c}) for an absolute c > 0. This is the best known rate.
  - Tao–Teräväinen 2512.01739, citing Pilatte: (1/N)Σ_{n≤N}λ(n)λ(n+1) ≪ (log N)^{-c}, for almost all scales N in logarithmic density. For non-pretentious g₁ there is a general version, their Thm 3.1.

**Q4. Pretentious and Poisson-like functions.**
- Klurman (Compositio 153, 2017, arXiv 1603.08453) gives asymptotics for correlations of bounded *pretentious* multiplicative functions. I saw only the abstract. From memory, the hypotheses require finite distance to some χn^{it}, and z^Ω with z ≠ 1 is not of that kind, since Σ(1−z)/p diverges.
- Teräväinen (Forum Math. Sigma 6, 2018, arXiv 1710.01195): for real bounded multiplicative g_j that are equidistributed in progressions, the log-correlation is asymptotic to the product of the means. The class of g is stated only loosely in the abstract.
- I found nothing that treats "Poisson-like" z^Ω pairs with a main term of size (log x)^{z+w−2}.

**Q5. Two-variable generating functions and twin-prime heuristics.**
- No paper found that writes Σ z^{Ω(n)}w^{Ω(n+h)} as a two-variable Selberg–Delange object, or that derives the twin-prime singular series from such a law.
- Nearest framework: Mangerel's §2, "A Bivariate Kubilius Model and Multivariate Poisson Approximation" (for ω, squarefree n).
- Tao–Teräväinen write heuristic covariances −Cov(Ω(n),Ω(n+1)) ∼ Σ_p 1/(p−1)² and −Cov(ω(n),ω(n+1)) ∼ Σ_p 1/p². These are local-factor (𝔖-type) corrections at second order, stated as heuristics only.
- Granville's Cramér paper (1995) is relevant only as a model-of-primes heuristic (memory — unverified).

## Sources

1. **T. Tao**, "The logarithmically averaged Chowla and Elliott conjectures for two-point correlations", Forum Math. Pi 4 (2016). arXiv:1509.05422.
   - Theorem 1.2 (log-Chowla): for a₁b₂−a₂b₁ ≠ 0, Σ_{x/ω(x)<n≤x} λ(a₁n+b₁)λ(a₂n+b₂)/n = o(log ω(x)).
   - Theorem 1.3 and Corollary 1.5 (log-Elliott): hypothesis (1.8) as in Q3.
   - Footnote 2 estimates the implicit rate as O((log₃x/log₂x)^c).
   - **read (model)** (PDF text extracted, pp. 4–6).
2. **D. Charamaras, F. K. Richter**, "Asymptotic independence of Ω(n) and Ω(n+1) along logarithmic averages", arXiv:2412.17583 (v3, Aug 2026).
   - Theorem A: for bounded a, b: ℕ→ℂ, (1/log N)Σ_{n≤N} a(Ω(n))b(Ω(n+1))/n = (1/N Σ a(Ω(n)))(1/N Σ b(Ω(n))) + O((log₃N)²/√(log₂N)).
   - Shift 1 only. Appendix A gives the optimal O(1/√(log₂N)).
   - Cor. 1.8 treats e(αΩ) with α irrational.
   - **read† (via summariser)**.
3. **T. Tao, J. Teräväinen**, "Quantitative correlations and some problems on prime factors of consecutive integers", arXiv:2512.01739 (v2, Apr 2026).
   - Thm 1.7: P(ω(n)=ω(n+1)) and P(Ω(n)=Ω(n+1)) equal (1+O((log₂x)^{-c}))/(2√(π log₂x)), for x outside a set of logarithmic density ≪ (log₂X)^{-c}.
   - Thm 3.1: for 1-bounded multiplicative g₁, g₂, either (i) real and equidistributed in progressions or (ii) non-pretentious with exp(M(g₁; X², log^{1/125}X)) ≫ ℒ, one has (W/N)Σ(g₁(n+h₁)−δ_N)g₂(n+h₂)1_{n≡b(W)} ≪ ℒ^{-c} for N outside an exceptional set of logarithmic measure ≪ ℒ^{-c}.
   - **read† (via summariser)** (HTML).
4. **J. Andreevski**, "A Joint Local Limit Theorem for Prime Divisor Counting Functions", arXiv:2610.28328 (Oct 2026).
   - Thm 1.1: (1/x)#{n≤x: ν₀(n)=m₀, ν₁(n+1)=m₁} = G_{log₂x}(m) + O((log₂x)^{-1-c}), uniformly in m ∈ ℤ² and ν_i ∈ {ω, Ω}, for x in a set of logarithmic density 1. The intro says c = 1/16 is admissible.
   - Recent and not refereed as far as seen.
   - **read† (via summariser)**.
5. **A. P. Mangerel**, "On the bivariate Erdős–Kac theorem and correlations of the Möbius function", Math. Proc. Cambridge Philos. Soc. (published version; year per search listing 2019), arXiv:1612.09544.
   - Thm 1.7: for fixed a, the distribution of normalized (ω(n), ω(n+a)) over n with μ²(n)=μ²(n+a)=1 is within (log₃x)(log₂x)^{-1/4} of Φ⊗Φ in L^∞.
   - Thm 1.2: Σ_{n≤x} μ_y(n)μ_y(n+a) ≪ x(1/log₂y + e^{−β log β/21}), where β = log x/log y.
   - **read (model)** (PDF text extracted, pp. 4–5 and bibliography).
6. **W. J. LeVeque**, "On the size of certain number-theoretic functions", Trans. AMS 66 (1949) 440–463.
   - Per Mangerel: proves the qualitative bivariate Erdős–Kac law for (ω(n), ω(n+a)).
   - **memory — unverified** (attribution seen in Mangerel, paper not opened).
7. **J. Kubilius**, *Probabilistic Methods in the Theory of Numbers*, AMS Transl. Math. Monographs, 1964.
   - Per Mangerel: Ch. VII covers joint distributions of additive functions at shifts; Ch. V covers quantitative results for Σ f_j(n+a_j).
   - **memory — unverified** (attribution only).
8. **K. Matomäki, M. Radziwiłł, T. Tao**, "An averaged form of Chowla's conjecture", Algebra & Number Theory 9 (2015) 2167–2196. arXiv:1503.05121.
   - Σ_{h₁..h_k≤H} |Σ_{n≤X} λ(n+h₁)…λ(n+h_k)| = o(H^k X) whenever H → ∞.
   - Also an averaged corrected Elliott conjecture.
   - **abstract only**.
9. **H. Helfgott, M. Radziwiłł**, "Expansion, divisibility and parity", arXiv:2103.06853.
   - (1/log x)Σ_{n≤x} λ(n)λ(n+1)/n = O(1/√(log₂x)).
   - **abstract only**.
10. **C. Pilatte**, "Improved bounds for the two-point logarithmic Chowla conjecture", arXiv:2310.19357.
    - Σ_{n≤x} λ(n)λ(n+1)/n = O((log x)^{1−c}).
    - **abstract only**.
11. **T. Tao, J. Teräväinen**, "The structure of logarithmically averaged correlations of multiplicative functions, with applications to the Chowla and Elliott conjectures", Duke Math. J. 168 (2019) 1977–2027. arXiv:1708.02610.
    - Correlation sequences are uniform limits of periodic sequences. If g₀⋯g_k does not weakly pretend to be a character, the correlation vanishes. This gives the odd-order log-Chowla cases.
    - **abstract only**.
12. **T. Tao, J. Teräväinen**, "Odd order cases of the logarithmically averaged Chowla conjecture", J. Théor. Nombres Bordeaux 30 (2018) 997–1015. arXiv:1710.02112.
    - A short proof of the odd-order cases.
    - **abstract only** (via search listing).
13. **J. Teräväinen**, "On binary correlations of multiplicative functions", Forum Math. Sigma 6 (2018) e10. arXiv:1710.01195.
    - For real bounded multiplicative g_j that are uniformly distributed in progressions to fixed moduli, the log-correlation is asymptotic to the product of the means.
    - **abstract only**.
14. **O. Klurman**, "Correlations of multiplicative functions and applications", Compositio Math. 153 (2017) 1622–1657. arXiv:1603.08453.
    - Asymptotics for Σ f₁(P₁(n))⋯f_m(P_m(n)) when the f_i are bounded pretentious multiplicative functions, "under natural hypotheses".
    - **abstract only**. The exact hypotheses were not seen.
15. **D. A. Goldston, S. W. Graham, J. Pintz, C. Y. Yıldırım**, "Small gaps between almost primes, the parity problem, and some conjectures of Erdős on consecutive integers", IMRN (2011). arXiv:0803.2636.
    - Thm 1: Ω(x)=Ω(x+1)=A infinitely often for each A≥4.
    - Thm 2: ω(x)=ω(x+1)=A infinitely often for each A≥3.
    - Thm 3: d(x)=d(x+1)=A infinitely often for each A with 24 | A.
    - Thms 5, 6: shift 2 (ω for B≥4, Ω for B≥5).
    - **read† (via summariser)** (ar5iv).
16. **D. R. Heath-Brown**, "The divisor function at consecutive integers", Mathematika 31 (1984).
    - d(n)=d(n+1) infinitely often. Per GGPY the method also gives Ω(n)=Ω(n+1). Per Tao–Teräväinen the count is ≫ x/log⁷x.
    - **memory — unverified** (journal details from memory; content via GGPY and Tao–Teräväinen).
17. **A. Hildebrand**, "The divisor function at consecutive integers", Pacific J. Math. 129 (1987) 307–319.
    - #{n≤x: d(n)=d(n+1)} ≫ x/(log₂x)³, per Tao–Teräväinen.
    - **memory — unverified** (citation from Mangerel's bibliography).
18. **P. Erdős, C. Pomerance, A. Sárközy**, "On locally repeated values of certain arithmetic functions III", Proc. AMS 101 (1987) 1–7.
    - Source of the conjecture P(ω(n)=ω(n+1)) ∼ 1/(2√(π log₂x)), which Tao–Teräväinen confirm.
    - **memory — unverified** (citation from Mangerel's bibliography; conjecture per Tao–Teräväinen).
19. **M. Nair, G. Tenenbaum**, "Short sums of certain arithmetic functions", Acta Math. 180 (1998) 119–144.
    - Upper bound for Σ_{x<n≤x+y} F(|Q₁(n)|,…,|Q_k(n)|) when F ∈ M_k(A,B,ε): F(a₁b₁,…) ≤ min(A^{Ω(a₁⋯a_k)}, B(a₁⋯a_k)^ε)F(b₁,…). The constant depends on the discriminant.
    - **read† (via summariser)** (as restated in Henriot).
20. **K. Henriot**, "Nair–Tenenbaum bounds uniform with respect to the discriminant", Math. Proc. Cambridge Philos. Soc. 152 (2012) 405–424, plus an erratum. arXiv:1102.1643.
    - Makes the Nair–Tenenbaum bounds uniform in the discriminant.
    - **read† (via summariser)**.
21. **A. Granville**, "Harald Cramér and the distribution of prime numbers", Scand. Actuarial J. (1995).
    - Cramér-model heuristics. Not about Ω-generating functions.
    - **memory — unverified**.
22. **J.-C. Schlage-Puchta** (ω(n)=ω(n+1) infinitely often) and **C. Pinner** (1997, d(x)=d(x+n) infinitely often for every fixed n).
    - Attributions per GGPY.
    - **memory — unverified**.

## (a) What part of the joint law is known

The law is known only at the Gaussian scale, and mostly for shift h = 1 with logarithmic averaging or for almost all scales.

- **Distribution level.**
  - Bivariate Erdős–Kac for (ω(n), ω(n+a)): LeVeque, qualitatively; Mangerel, with a rate on squarefree n.
  - Independence of a(Ω(n)) and b(Ω(n+1)) for bounded a, b, log-averaged: Charamaras–Richter.
  - Local laws with additive error (log₂x)^{-1-c}, for almost all x: Tao–Teräväinen Thm 1.7 on the diagonal; Andreevski for all (m₀, m₁).
- **Characteristic-function level.**
  - On |z| = |w| = 1 these results correspond to: the averaged correlation is o(x), or O(x·ℒ^{-c}) at almost all scales, for z or w away from 1 (Tao 2016; Tao–Teräväinen Thm 3.1).
  - Near z = w = 1, at frequencies ≲ 1/√(log₂x), there is a main-term asymptotic: the product of the two one-variable Selberg–Delange laws, to leading order.
- **Our main term is not reached anywhere.** No result anywhere gives the main term x(log x)^{z+w−2}F(z,w;h), nor the local factor 𝔖(z,w;h), for any (z,w) ≠ (1,1).
- **Real z, w.** Only upper bounds of the expected order are available (Nair–Tenenbaum / Henriot, with modifications). We found no lower bounds or asymptotics.

## (b) Nearest proved result to the value at the origin

At z = w = 0 the law encodes twin primes (Hardy–Littlewood). None of the correlation results above reaches it:

- The local laws (Tao–Teräväinen, Andreevski) carry error (log₂x)^{-1-c}, while the truth at Ω = 1 is ≍ (log x)^{-2}.
- The nearest statements about the joint law at small fixed values are GGPY: Ω(x)=Ω(x+1)=A for A≥4 and Ω(x)=Ω(x+2)=B for B≥5, infinitely often, as existence results without counts.
- The sieve results (Chen, upper-bound sieves for twin primes) are classical and were not opened this round.

At z = w = −1, the binary-Chowla specialisation:

- Best known for h = 1 with logarithmic averaging: Σλ(n)λ(n+1)/n = O((log x)^{1−c}) (Pilatte).
- Without logarithmic averaging: ≪ x(log N)^{-c} only for almost all scales (Tao–Teräväinen citing Pilatte).
- Averaged over h: o(Hx) (Matomäki–Radziwiłł–Tao).
- Since 1/Γ(−1) = 0, the conjecture at (−1,−1) predicts Σ_{n≤x}λ(n)λ(n+h) ≪ x(log x)^{-4}. That is far beyond anything proved.

## (c) Statements we should not make

- Do not say "Tao proved the joint law on the unit circle" or "the joint Selberg–Delange law is known for |z| = |w| = 1". Tao, Charamaras–Richter and Tao–Teräväinen give only o(1) or log-power savings relative to x. The conjectured main term has size x(log x)^{Re z+Re w−2}, which is far smaller.
- Do not say Charamaras–Richter "give the asymptotic of Σ z^{Ω(n)}w^{Ω(n+1)}/n". For |z| = 1, z ≠ 1, both sides are o(log N), so their theorem is consistent with our law but carries no main-term information.
- Do not cite Halberstam or Kubilius as having proved a bivariate Erdős–Kac for (Ω(n), Ω(n+h)). The documented attribution is LeVeque (1949) for ω, via Mangerel, with Kubilius Ch. VII as a general reference. Neither was opened.
- Do not claim a Sathe–Selberg formula for #{Ω(n)=k, Ω(n+h)=l} outside the central range. None exists in what we saw.
- Do not claim that e^{iθΩ} has been shown in print to satisfy Tao's hypothesis (1.8) for all θ ∉ 2πℤ. It is very likely true by the Vinogradov–Korobov argument, but we have not seen it stated. The cases stated in print are α irrational (Charamaras–Richter) and the high-frequency range for e(αΩ_{>w}) (Tao–Teräväinen §4).
- Do not quote "Helfgott–Radziwiłł 2021" as the current rate. Pilatte's O((log x)^{1−c}) supersedes it.
- Do not present the Tao–Teräväinen covariance formulas −Cov ∼ Σ1/(p−1)² as theorems. In the paper they are heuristics.
- Do not cite Andreevski (Oct 2026) as established without noting that it is a recent preprint.
