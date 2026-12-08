# A13 — J2: shifted-convolution sums of Λ as a family in the shift h

Literature round 2026-12-08. I fetched sources from arXiv with curl, converted them with pdftotext, and read or grepped the relevant passages. Line references are to the pdftotext output of the arXiv version named.
Status marks: **read** = I opened the text and saw the statement myself. **read (cited)** = I saw the statement as a citation inside a source I opened, not in the primary source. **memory — unverified** = bibliographic or mathematical knowledge I did not check against a source in this round. **our analysis** = an argument made here, with no source found.

Notation: S_h(x) = Σ_{n≤x} Λ(n)Λ(n+h), L_h(s) = Σ_n Λ(n)Λ(n+h) n^{−s}, 𝔖(h) = the Hardy–Littlewood singular series.

---

## Short answers

**Q1. Double Dirichlet series in (s, w).**
- **Automorphic coefficients: yes, fully developed.** Hoffstein–Hulse (arXiv:1110.4868) continue D(s;h) = Σ_m a(m+h)b̄(m) m^{−(s+k−1)} meromorphically to all of ℂ. Its rightmost poles are at s = ½ ± it_j, where the t_j are the Maass spectrum. They also continue the double series Z(s,w) = Σ_h D(s;h) h^{−(w+(k−1)/2)} to Re w > 1. That series has the same poles in s, plus "emergent polar lines" w + 2s + k/2 − 5/2 ∈ ℤ_{≤0}. Blomer–Harcos (math/0703246) give the spectral decomposition of the single-h series, uniformly in h. Status: read.
- **For Λ or μ: I found no study of Z(s,w)**, and no meromorphic continuation of L_h(s) past Re s = 1 for any h. The closest Λ objects in print are different:
  - **(a) The Goldbach generating series** Φ₂(s) = Σ_n (Σ_{k+m=n} Λ(k)Λ(m)) n^{−s}. This is the additive-sum analogue, not the difference analogue. Under RH it continues meromorphically to Re s > 1, with infinitely many poles on Re s = 3/2. Under RH plus a linear-independence hypothesis on zeta zeros ("(A)"), **Re s = 1 is a natural boundary** (Egami–Matsumoto; Bhowmik–Schlage-Puchta). Status: read (cited), in the Bhowmik survey arXiv:1001.1869, Thms 7–9, and in Egami–Matsumoto arXiv:2302.02549 §1.
  - **(b) The Conrey–Keating conjecture** (arXiv:1604.06124 §4) that L_h(s) minus an explicit main term is analytic in σ > σ₀ for some σ₀ < 1. They write Λ = −∂_α I_{α,γ}, with I_{α,γ} = μ-twisted divisor functions. Their main term is a Ramanujan-sum series in h. They state that proving it "would be as difficult as proving the Twin Prime conjecture." Status: read.
- Analogy with (a) suggests the Λ⊗Λ series in the shift variable may have natural boundaries rather than a spectral continuation (our analysis; there is no theorem for the difference/shift series).

**Q2. Spectral decomposition in h.**
- **For d(n)d(n+h): yes.** The h-dependence of the off-diagonal term is carried by the Hecke eigenvalues λ_τ(h) (equivalently the Fourier coefficients ρ_j(h)) of all Maass forms and Eisenstein series for SL₂(ℤ). This is Motohashi's binary additive divisor problem (Ann. ENS 1994; memory — not on arXiv, I did not read it). The cusp-form version, Σ_{m±n=h} λ₁(m)λ₂(n)W = ∫ λ_τ(h) h^{−1/2} W_τ(h/Y) dτ, is Blomer–Harcos Thm 1 (read). Motohashi's own diagnosis (arXiv:1203.2694, §14, read) is that it works because "the divisor function has an inner-structure Σ_{a|n} 1 which can be effectively and readily exploited."
- **For Λ(n)Λ(n+h): no spectral decomposition exists, even conjecturally.** The only conjectural h-structure I found is the Ramanujan-sum (δ-method / circle-method) expansion: Conrey–Keating's Conjecture 1 in arXiv:1604.06124, generalised in arXiv:1611.09198, and Coppola–Murty's "shift-Ramanujan expansion" (arXiv:1709.06445). In it, h enters only through Ramanujan sums r_q(h). That is the singular series, i.e. the main term only. The error term has no conjectured structure in h; Conrey–Keating posit only O(x^φ), φ < 1.
- Motohashi's expository essay on the twin prime conjecture (arXiv:1401.6614) contains no spectral approach to Λ(n)Λ(n+2). It covers sieve, GPY, Motohashi–Pintz and Zhang only. Status: read.

**Q3. How individual h is obtained, and why it fails for Λ.**
- **d(n)d(n+h).** For each fixed h, D_{2,2}(x,h) = x·P_h(log x) + O(x^{2/3+ε}) uniformly for h ≪ x^{2/3} [Deshouillers–Iwaniec 1982; Motohashi 1994]. Status: read (cited), Drappeau–Topacogullari arXiv:1807.09569 p. 3. The mechanism comes from the cusp-form analogue, Blomer–Harcos eq. (5), read:
  - The exact spectral identity has the right-hand side ∫ λ_τ(h)·(smooth weight) dτ.
  - Combined with Kim–Sarnak |λ_τ(h)| ≤ d(h)h^{7/64}, this bounds the sum by ≪ h^θ Y^{1/2+ε} **uniformly in h**.
  - So an individual h is controlled because the family is decomposed into eigenfunctions, and each eigenfunction's h-th coefficient is bounded pointwise. No averaging over h is needed.
- **Why the decomposition exists.** a(n)b̄(n+h) is the h-th Fourier coefficient of a product of two automorphic forms, a function on Γ\H. For d this is |E(z,½)|² after regularisation (Motohashi, memory). That function can be spectrally expanded (our summary of Hoffstein–Hulse §2 / Blomer–Harcos §1, read).
- **Why it fails for Λ.** No automorphic form has Fourier coefficients Λ(n), so there is no function on Γ\H to decompose (our analysis; standard).
  - Writing Λ = −μ*log puts μ(d) on the divisor variable, and μ destroys the "Σ_{a|n} 1" inner structure Motohashi names.
  - Drappeau–Topacogullari (p. 1, read): "only very few unconditional results are known … all of them requiring at least one of the involved functions to be very close – in the convolution sense – to the constant function 1, the divisor function τ(n) or to Fourier coefficients of GL₂-automorphic forms."
  - Λ(n)τ(n+h) (Titchmarsh) works because one factor is τ. τ_k·τ_ℓ is open for k, ℓ ≥ 3 (ibid. p. 4).
- **Function fields, large q.** An individual shift is proved by Galois-group (monodromy) computation plus Lang–Weil, for each fixed tuple (Bary-Soroker arXiv:1206.3930, read). The family there is over the coefficients of f, **not over the shift**. The leading term is independent of K, and the correlations sit in the error term E(K,n,q).
  - Keating–Roditty-Gershon (arXiv:1505.01970, read) sum E(K,n,q) over all K of degree h. That sum equals a short-interval variance, which is known by Katz equidistribution, so they get Σ_{deg K = h} E(K,n,q) = −1/(q−1) + O(q^{−3/2}).
  - The sum over shifts *is* a monodromy statement, but it yields an individual shift only in the degenerate case deg K = n − 1 (Cor 1.5), where the family has a single member.
- **Function fields, fixed q.** Sawin–Shusterman get an individual h from Pellet's formula, not from any family over h (see A11).

**Q4. Statements we should not make.** See the end of this file. In short:
- no "spectral expansion / Kuznetsov formula for Λ(n)Λ(n+h)";
- no "Hoffstein–Hulse-type Z(s,w) for Λ is known to continue";
- no "L_h(s) continues to Re s = 1" (by Wiener–Ikehara this would already give S_h(x) ~ 𝔖(h)x);
- no "the Ramanujan expansion in h proves Hardy–Littlewood";
- no "function-field twin primes come from a family over shifts".

---

## Sources

### S1. Hoffstein–Hulse, "Multiple Dirichlet series and shifted convolutions", arXiv:1110.4868v6 (J. Number Theory 2016)
- **Setting.** f, g are holomorphic cusp forms of weight k (level N₀, ℓ₁, ℓ₂ squarefree). D(s;h,ℓ₁,ℓ₂) is the shifted series with the shift **not** tied to the denominator. Their p. 5 argument: Selberg's Σ a(m)b̄(m+h)(2m+h)^{−s} "ties together h and m".
- **Statement.**
  - D(s;h) has meromorphic continuation to ℂ, with rightmost poles at ½ ± it_j (Prop. 5.1). It has a spectral expansion that converges for Re s < ½ − k/2 and a Dirichlet series for Re s > 1. The "critical strip" between them holds the information.
  - Z(s,w) = Σ_h D(s;h) h^{−w−(k−1)/2} continues to Re w > 1, with additional polar lines w + 2s + k/2 − 5/2 ∈ ℤ_{≤0}.
  - Application (Thm 1.3): bounds for double shifted sums S_Q(x,y), and a Burgess-type subconvexity bound.
- **Status:** read (pp. 1–7).
- Relevance: the template for J2's Z(s,w). Every ingredient (Poincaré series, inner product with f·ḡ) needs automorphy of the coefficients.

### S2. Blomer–Harcos, "The spectral decomposition of shifted convolution sums", arXiv:math/0703246v2 (Duke 2008)
- **Statement.**
  - **Thm 1:** for cuspidal π₁, π₂ on PGL₂(ℤ)\PGL₂(ℝ) and all h > 0, Y > 0,
    Σ_{m+n=h} λ₁(|m|)λ₂(|n|)|mn|^{−1/2} W₁(m/Y)W₂(n/Y) = ∫_{τ≠τ₀} λ_τ(h) h^{−1/2} W_τ(h/Y) dτ,
    with W_τ independent of h and integrable bounds. Eq. (5): with Kim–Sarnak, the sum is ≪ h^{7/64} Y^{1/2}(hY)^ε **uniformly in h**.
  - **Thm 2:** the Dirichlet series Σ_{m−n=h} λ₁(m)λ₂(n)(mn)^{(k−1)/2}(m+n)^{−s−k+1} = h^{1/2−s} ∫ λ_τ(h) F_{k,τ}(s) dτ for Re s > 1, holomorphic in ½ < Re s < 3/2 with polynomial growth.
- **Status:** read (pp. 1–3).
- Relevance: this is exactly "the spectral decomposition in h" and the mechanism for individual h. The variable h appears only through Hecke eigenvalues λ_τ(h).

### S3. Motohashi, "Spectral analysis of the zeta and L-functions", arXiv:1203.2694 (survey talk)
- **Statement.**
  - §12: Z₂(ζ²,g) = M(g) + Σ_V |ϱ_V(1)|² H_V(½)³ Θ(ν_V,g) + continuous part. This is the spectral fourth-moment formula, originally via Bruggeman–Kuznetsov.
  - §14: the additive divisor sum Σ d(n)d(n+m)W(n/m) "has an essential relation with the Ramanujan conjecture"; one needs "the spectral theory of sums of Kloosterman sums or … Poincaré series. Here the key-point is that the divisor function has an inner-structure Σ_{a|n} 1".
  - §14–16: even for cusp-form coefficients (no inner structure) this route is "by no means ready-made".
- **Status:** read.

### S4. Motohashi, "The binary additive divisor problem", Ann. Sci. ÉNS 27 (1994) 529–572 — not on arXiv
- Statement (memory — unverified): Σ_n d(n)d(n+f)W(n/f) has an explicit formula. Its off-diagonal part is a sum over Maass forms of ρ_j(f)·H_j(½)²·(transform of W), plus Eisenstein and holomorphic parts. This gives the spectral expansion in the shift f.
- Bibliographic data: read (cited) in Drappeau–Topacogullari's bibliography [Mot94].

### S5. Deshouillers–Iwaniec, "An additive divisor problem", J. LMS 26 (1982)
- Statement (read (cited), Drappeau–Topacogullari arXiv:1807.09569 p. 3): D_{2,2}(x,h) = x·P_{2,h}(log x) + O(x^{2/3+ε}) for h ≪ x^{2/3}, attributed to [DI82a, Mot94]. Meurman [Meu01] gives a larger h-range.

### S6. Drappeau–Topacogullari, "Combinatorial identities and Titchmarsh's divisor problem for multiplicative functions", arXiv:1807.09569v2
- **Statement.**
  - Thm 1.1: full asymptotic expansion of Σ f(n)τ(n−h) for multiplicative f that is periodic on primes. Siegel–Walfisz error (log x)^{−N}; O(x^{1−δ}) under GRH.
  - p. 1 survey sentence (quoted in Q3) on which correlations are provable.
  - p. 3–4 table: D_{k,2}(x,h) is known with power saving for every k (θ₂ = 2/3 [DI82a, Mot94]; θ₃ = 8/9 [FI85, Top16]; k ≥ 4 [Lin63, FT85, Top17b]). "For k, ℓ ≥ 3 the problem remains completely open."
  - The Titchmarsh divisor problem Σ Λ(n)τ(n−h) has an asymptotic expansion [Fou85, BFI86], but no power saving is known (p. 2 remark on Pitt).
- **Status:** read.
- Relevance: this locates the boundary. One τ = 1*1 factor is enough, even against Λ; none is not enough.

### S7. Conrey–Keating, "Pair correlation and twin primes revisited", arXiv:1604.06124v2 (Proc. R. Soc. A 472, 2016)
- **Statement.**
  - I_{α,γ}(n) = Σ_{de=n} μ(e) d^{−α} e^{−γ}, the coefficients of ζ(s+α)/ζ(s+γ), and Λ(n) = −∂_α I_{α,γ}(n)|_{α=γ=0}.
  - Heuristic via the δ-method: ⟨I_{α,γ}(m)I_{β,δ}(m+h)⟩ ∼ Σ_q r_q(h)⟨I e(·/q)⟩⟨I e(·/q)⟩. They note "to actually prove this formula would be as difficult as proving the Twin Prime conjecture."
  - **Conjecture 1 (§4):** Σ_{n≤x} I_{α,γ}(n)I_{β,δ}(n+h) = m(x,h) + O(x^φ), uniformly for h ≪ x^ψ, with m(x,h) = [ζ(1+γ−α)ζ(1+δ−β)]^{−1} Σ_q r_q(h)F_{α,γ}(q)F_{β,δ}(q)q^{−2} · x^{1−α−β}/(1−α−β). Equivalently, the Dirichlet series in n, minus ζ(s+α+β)·(Ramanujan series), is analytic in σ > σ₀ for some σ₀ < 1.
  - **Thm 2:** this conjecture (uniform version) and the 2-over-2 ratios conjecture give the same mean value of truncated ratios.
- **Status:** read.
- Relevance: this is the "decomposition of Λ into divisor-type pieces" asked for in Q2. It is conjectural, it structures h only through r_q(h), and it is a consistency check with random matrix theory, not a mechanism.

### S8. Conrey–Keating, "Averages of ratios of the Riemann zeta-function and correlations of divisor sums", arXiv:1611.09198
- Statement: generalises S7 to products of several ζ's over several ζ's. It defines C_{A,B,C,D}(s), a double sum over q and h of r_q(h)h^{−(s+2−w−z)} times additively twisted series. **Thm 1 (assuming GRH):** C_{A,B,C,D}(s) = Σ_{|U|=|V|=1} B_{A−U+V⁻, B−V+U⁻, C, D}(s+1).
- **Status:** read (pp. 1–5).
- Relevance: the only Z(s,w)-like object with μ inside that I found. Its h-sum is a Ramanujan-sum (main-term) series, with no off-diagonal spectral part.

### S9. Conrey–Keating, "Moments of zeta and correlations of divisor-sums" I–V: arXiv:1506.06842, 1506.06843, 1506.06844, 1603.06893, 1701.06651
- Statement:
  - The series recovers the CFKRS moment conjectures heuristically from divisor correlations Σ τ_k(n)τ_k(n+h), using a "multi-dimensional Hardy–Littlewood circle method" (Bogomolny–Keating type I and type II off-diagonal terms).
  - III: "Our treatment is not rigorous; in particular we conjecture the shape of the fundamental shifted convolution at a critical juncture."
  - None of I–V treats Λ; Λ appears in S7 and S8.
- **Status:** read (abstracts and introductions only).

### S10. Motohashi, "The twin prime conjecture", arXiv:1401.6614v2 (expository, 2014)
- Statement: the essay covers sieve detection, Selberg Λ², GPY, Motohashi–Pintz smoothing, Zhang, Maynard–Tao. It contains no spectral, automorphic or shift-family approach to π₂(x). §11 mentions only that the author was "playing with automorphic L-functions" in the meantime.
- **Status:** read (full grep for spectral/Kloosterman/automorphic).

### S11. Bhowmik, "Analytic continuation of some zeta functions", arXiv:1001.1869 (survey), reporting Egami–Matsumoto (2007) and Bhowmik–Schlage-Puchta (2010)
- **Statement.** Φ_r(s) = Σ Λ(k₁)…Λ(k_r)(k₁+…+k_r)^{−s}.
  - Thm 6 (RH): Φ_r is determined by Φ₂.
  - Thm 7 (RH): Φ₂ continues meromorphically to Re s > 1, with infinitely many poles on Re s = 3/2. Under RH + an effective linear-independence conjecture on zero ordinates, Re s = 1 is the natural boundary.
  - Thm 9 (RH): there is a singularity at 2ρ₁.
  - Under RH + Conjecture 2 (γ₁+γ₂ = γ₃+γ₄ ⇒ trivial), the natural boundary also holds (BSP).
- **Status:** read (cited) in a survey; I did not open the primary papers.
- Relevance: this is the only analytic-continuation result for a "Λ⊗Λ additive-convolution" Dirichlet series. Its answer is a natural boundary driven by sums of pairs of zeta zeros, not spectral poles.

### S12. Egami–Matsumoto, "A function-field analogue of the Goldbach counting function and the associated Dirichlet series", arXiv:2302.02549
- Statement: §1 restates Conjecture 1.1 (Re s = 1 is a natural boundary of Φ₂) and its conditional proofs. The function-field analogue Φ₂^{FF} (adding norms from two function fields of characteristics p₁, p₂) continues to all of ℂ if p₁ = p₂ (Thm 2.2), and has Re s = 2 as natural boundary if p₁ ≠ p₂ (Thm 2.3).
- **Status:** read (pp. 1–3).
- Relevance: low. The construction adds norms, not polynomials, so it is not a shift family in F_q[T].

### S13. Bary-Soroker, "Hardy–Littlewood tuple conjecture over large finite fields", arXiv:1206.3930v3
- Statement: Thm 1.1. For q odd, n and r fixed, and distinct a_i of degree < n, π(q,n;a) ∼ q^n/n^r as q → ∞. The proof takes F with generic coefficients, shows Gal(∏(F+a_i)) ≅ S_n^r via square-independence of discriminants (Carmon–Rudnick), then applies Lang–Weil (Prop. 2.1).
- **Status:** read.
- Relevance: an individual shift for each tuple, with no shift family. The monodromy is over the coefficients of f.

### S14. Keating–Roditty-Gershon, "Arithmetic correlations over large finite fields", arXiv:1505.01970
- **Statement.** q^{−n} Σ_{f∈M_n} Λ(f)Λ(f+K) = 1 + E(K,n,q), with E = O(q^{−1/2}).
  - Thm 1.3: (q−1)Σ_{K∈M_h} E(K,n,q) = −1 + O(q^{−1/2}), for h < n−3. This is derived from the Keating–Rudnick short-interval variance (Katz equidistribution) by expanding the variance as a sum over shifts (eqs. 26–35).
  - Cor 1.5: E(Q,n,q) = −1/(q−1) + O(q^{−3/2}) for deg Q = n−1.
  - Consequence: E cannot be O(q^{−n/2}).
- **Status:** read.
- Relevance: the only place I found where a monodromy statement about a family *over shifts* gives shift-level information. It yields an individual shift only when the family has one member.

### S15. Sawin–Shusterman, arXiv:1808.04001 — see A11
- Individual h at fixed q > 685090·p², obtained via Pellet's formula and the derivative trick. There is no family over h. Status: read in A11 (not re-read here).

### S16. Coppola, "An elementary property of correlations", arXiv:1709.06445 (and Coppola–Murty)
- Statement: C_{f,g}(N,a) = Σ_ℓ Ĉ(N,ℓ)c_ℓ(a), the "shift-Ramanujan expansion". Under the "Delange hypothesis" (DH) Σ_d 2^{ω(d)}|C′_{f,g}(N,d)|/d < ∞ applied to f = g = Λ, "Hardy–Littlewood heuristic … is a Theorem" (line 430).
- **Status:** read.
- Assessment (our analysis): (DH) for Λ is an unproved hypothesis on the shift-function itself, of the same depth as the conclusion. This is a reformulation, not a route.

### S17. Hulse–Kuan–Lowry-Duda–Walker, "A shifted sum for the congruent number problem", arXiv:1804.02570
- Statement: Thm 1. For squarefree t, S_t(X) = Σ_{m,n≤X} τ(m+n)τ(m−n)τ(m)τ(tn) (τ = square indicator) satisfies S_t(X) = C_t X^{1/2} + O_t((log X)^{r/2}), where C_t ≠ 0 iff t is congruent. The authors say a spectral study via shifted multiple Dirichlet series "should be possible" and is "unstudied".
- **Status:** read.
- Relevance: a cautionary parallel. An individual-parameter problem can be encoded as a fixed-parameter shifted sum. Encoding alone gives nothing; the theorem is proved by elliptic-curve input, not by the family.

### Not found / not read
- Goldfeld–Hoffstein–Lieman and Bump–Friedberg–Hoffstein. Their multiple Dirichlet series are Σ_d L(s,χ_d)d^{−w}, a family over twists (memory — unverified). I found no Λ- or μ-shift version in arXiv search.
- Blomer, "Shifted convolution sums and subconvexity bounds for automorphic L-functions" (IMRN 2004). Not on arXiv; not read.
- A paper by Hulse et al. with "Lowry-Duda" as author did not show up in arXiv API search; S17 was found by title.
- arXiv:2006.04547 ("The Hardy–Littlewood conjectures on the twin primes and the binary Goldbach problem are true") and arXiv:2511.14810: the PDF download failed or was not attempted, so not read. They are listed only as titles that turned up in search. Treat them as unrefereed claims.

---

## Statements we should not make

1. "Σ Λ(n)Λ(n+h) has a spectral/Kuznetsov expansion in h" or "Motohashi's method extends to Λ". No such expansion exists even conjecturally (S3, S7, S10). Kloosterman-sum spectral theory enters prime problems only when a τ = 1*1 factor is present: Titchmarsh (S6), BFI.
2. "Hoffstein–Hulse/Blomer–Harcos double series exist for Λ" or "Z(s,w) for Λ continues meromorphically". Nothing is in print. The nearest Λ object (Goldbach Φ₂) has, conditionally, a **natural boundary** at Re s = 1 (S11).
3. "L_h(s) continues to (a neighbourhood of) Re s = 1 with a simple pole of residue 𝔖(h)". Λ(n)Λ(n+h) ≥ 0, so by Wiener–Ikehara a continuous extension of L_h(s) − 𝔖(h)/(s−1) to Re s ≥ 1 already implies S_h(x) ∼ 𝔖(h)x (standard Tauberian theorem, memory; application is our analysis). Any such statement for h = 2 *is* the quantitative twin prime conjecture. Conrey–Keating's Conjecture 1 is a conjecture of this strength (S7).
4. "The Ramanujan-sum expansion in h proves (or reduces) Hardy–Littlewood". It encodes the singular series. All the difficulty sits in the coefficients for large ℓ (S16).
5. "Function-field twin prime theorems come from monodromy of a family indexed by the shift". Large q: monodromy over f's coefficients, for each shift separately (S13). Fixed q: Pellet (S15). Shift-family monodromy (S14) gives individual shifts only in a degenerate one-element case.
6. "The individual-h asymptotic for d(n)d(n+h) comes from averaging over h". It comes from an exact spectral identity plus pointwise bounds on λ_τ(h) (S2 eq. 5; S5). Averaging plays no role.
7. Do not cite Motohashi 1994 or Deshouillers–Iwaniec 1982 with exponents or formulas beyond what S6 reports, unless someone reads the primary papers.

---

## What would a J2 starting object have to be

Our analysis, drawing on S1–S3 and S7.

The d(n) mechanism has three parts:
- (i) a function F on a homogeneous space Γ\G whose h-th Fourier coefficient is the shifted sum. For d this is |E(z,½)|², for cusp forms f·ḡ.
- (ii) a spectral decomposition of F whose basis vectors have **multiplicative, pointwise-bounded** h-coefficients λ_τ(h).
- (iii) bounds on the spectral weights uniform in the spectral parameter.

Individual h then follows from |λ_τ(h)| ≤ d(h)h^θ.

A J2 starting object for Λ would therefore have to be one of the following:
1. **An automorphic (or "spectrally decomposable") object whose coefficients are Λ(n), or Λ up to a sum of pieces each with automorphic structure.** No such object is known. Λ = −μ*log carries μ on the divisor variable. Each Conrey–Keating piece I_{α,γ} is the coefficient of ζ(s+α)/ζ(s+γ), and 1/ζ is not the Mellin transform of any automorphic object. The parity problem sits exactly in the μ-weighted divisors above √x.
2. **A family over h with its own "monodromy"/eigenbasis**, in which h ↦ S_h(x) − 𝔖(h)x expands in functions of h with pointwise control. The Ramanujan expansion (S7, S16) is the obvious basis. But its coefficients for q > x^{1/2} are the open problem, so the basis exists while the pointwise control does not.
3. **A double series Z(s,w) with proven continuation into a "critical strip" in w**, from which fixed-h information is extracted by residues in w. The Goldbach analogue (S11) warns that zero-sum singularities ρ₁+ρ₂ may produce natural boundaries rather than poles. Even then, extracting a single h from a w-continuation requires the poles in w to be isolated with residues separating individual h. No mechanism for this is known even in the automorphic case: Hoffstein–Hulse use Z(s,w) for h-*averaged* bounds, and individual h comes from the single-h D(s;h).

Conclusion: there is no candidate starting object in the literature. Any proposal must say which of (i)–(iii) it supplies for Λ, and how it gets past the μ-twisted divisor range above √x. That is where every route through divisor-type decompositions hits the parity barrier.
