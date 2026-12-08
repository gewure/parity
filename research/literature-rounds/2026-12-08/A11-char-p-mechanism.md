# A11 — Which ingredients make twin-prime-type theorems provable over F_q[T], and what corresponds over ℤ

Literature round 2026-12-08. I fetched sources with curl, converted them with pdftotext, and grepped them. Page numbers are those of the file I read (arXiv version unless stated otherwise).
Status marks: **read** = I opened the text and saw the statement myself. **read (survey)** = I saw the statement in an expository source I opened, not in the primary source. **memory — unverified** = bibliographic or mathematical knowledge I did not check against a source in this round. **our analysis** = an argument made here, with no source found.

---

## Short answers

**Q1. Sawin–Shusterman twin primes: statement and logical chain.**
*Statement* (arXiv:1808.04001v2, Thm 1.1, p. 2; restated with power saving as Thm 6.3, p. 30). Take p an odd prime and q a power of p with **q > 685090·p²**. Then for every nonzero h ∈ F_q[T],
#{f : |f| = X, f and f+h prime} ∼ 𝔖_q(h)·X/log_q²(X) as X → ∞ through powers of q, with a power saving that depends on q.
- **q is fixed and the degree → ∞.** This is not the large-q limit.
- The condition is "q large relative to p²". Prime fields q = p are never covered, and neither is characteristic 2.
- Status: read. I did not compare with the Annals version (Ann. of Math. 196 (2022) 457–506), so the constant 685090 is the arXiv v2 constant.

*Where the parity breaking comes from.* It comes from **(i) + (ii) together**, the "fixed-derivative Pellet trick". **(iii)** is then needed to make the resulting character sums small. **(iv)**, big monodromy, does not enter the main chain. It appears only through the SL₂ monodromy of Kℓ₂ in the appendix, in the Fouvry–Michel-type bound (pp. 35–36). The authors' own description is on pp. 3–4 and in §3, Lemma 3.2, p. 15–16:
1. Pellet's formula: μ(f) = (−1)^{deg f} ψ(disc f), with ψ the quadratic character of F_q^× (p odd). Proof: sign(Frob_q on the roots of f) = (−1)^{deg f − #factors}, and that sign is ψ(disc f).
2. disc f = ±Res(f, f′). Lemma 3.1 turns ψ(Res(g, f)) into a Jacobi symbol (f/g).
3. In characteristic p, (r + s^p)′ = r′. So on the "line" {r + s^p}, μ(r + s^p) = ±(r + s^p / r′) up to sign. This is a quadratic Dirichlet character in s with a fixed modulus built from r′, after a shift (Lemma 3.2: μ(a+gM) = S·χ(w+g) with χ real mod E, and S, w, χ depending only on a, M, g′).
4. Split every sum over f by the value of f′ (F_q[T] is a rank-p lattice over F_q[T^p]). Möbius sums and Chowla sums become **short sums of products of shifted Dirichlet characters**. The length is about q^{deg/p} and the modulus about q^{deg} (Prop. 4.3, eqs. 4.9–4.12).
5. The moduli of the different factors are almost coprime (Prop. 4.1 counts derivatives in residue classes; a divisor bound handles gcds), so one gets a single non-principal character sum.
6. Short character sums below the Burgess range are bounded geometrically (Thm 1.4 / Thm 2.1). The proof uses a sheaf on affine space, vanishing cycles (SGA 7, following Katz's appendix to Hooley 1991 and Katz 1989), and the observation that the singular locus is SNC away from isolated points. Cohomology then vanishes except in degrees t and t+1, and **Deligne's Weil II** gives |Σχ(f+h)| ≤ (√q+1)·C(m−1, t)·q^{t/2}.
7. Result: Chowla (Thm 1.3, q > p²k²e²) and Möbius in APs at level close to 1 (Thm 1.7). The saving is about 1/p, which is why q ≫ p² is needed (Remark 1.5).
8. A function-field Fouvry–Michel bound (Thm 1.8 / Thm 5.1, Appendix A: Vaughan's identity plus Kloosterman-sheaf sums via Deligne) combines with step 7 to give level of distribution 1/2 + δ, δ < 1/126, for Λ (Thm 1.9 / Cor 5.3).
9. Cor 6.1 gives Chowla over primes: Σ Λ(a+gM)·∏μ(a_i+gM_i) has a power saving.
10. Write Λ(f)Λ(f+a) = −Σ_k k Σ_{M | f, deg M=k} μ(M)·Λ(f+a), using Λ = −Σ deg·μ * 1 (eq. 5.7). Small M is handled by step 8 (level > 1/2), which gives the singular series via Prop. 6.2. Large M is handled by step 9. This is Thm 6.3 (pp. 30–31).

So the parity input is item 3. It is the only point where μ (a parity object) is replaced by something with additive or algebraic structure.

**Q2. Keating–Rudnick involution.** f*(T) := T^{deg f}·f(1/T), the reversed polynomial. On polynomials with f(0) ≠ 0 it is an involution, it is multiplicative ((fg)* = f*g*), and it preserves Λ (Lemma 4.1).
- **Lemma 4.2** (arXiv:1204.0708v3, §4.1–4.2, p. 11): for B of degree n−h−1, ν(T^{h+1}B; h) = Ψ̃(n; T^{n−h}, B*). Equivalently, f ∈ I(T^{h+1}B; h) ⇔ f* ≡ B* mod T^{n−h}. So **short intervals of "length" q^{h+1} around degree n become arithmetic progressions modulo T^{n−h}**, and the averaged variance in intervals becomes a variance over residues mod T^{n−h}. Status: read.
- The modulus is always a **power of the single prime T**.
- KR do **not** comment on an integer analogue. Rudnick's ICM-2014 survey (arXiv:1501.01769, §6.2, p. 15) restates the map θ_n, again without such a comment.
- Why it has no integer analogue (our analysis, standard heuristic): the map is the automorphism T ↦ 1/T of P¹, which swaps the degree-1 places ∞ and 0. "Short interval" means a congruence condition at ∞, and an AP mod T^k is a congruence condition at 0. Over ℚ the archimedean place is not interchangeable with any finite place, since Spec ℤ has no such automorphism. Sawin–Shusterman use the same fact (arXiv p. 7, remark after Thm 1.11): "T ↦ 1/T allows one to think of short intervals as arithmetic progressions".

**Q3. Explicit discussions of integer analogues.**
- **Yes, for the Pellet ingredient.** K. Conrad, "Irreducible values of polynomials: a non-analogy" (2005), §4, just before Lemma 4.1: *"In both Z and κ[u], the definition of the Möbius function is useless for effective computations. But unlike the case over Z, there is another formula for the Möbius function in κ[u], and this does not require factoring."* He calls the Conrad–Conrad–Gross Möbius periodicity "a new global obstruction that has no known counterpart in characteristic 0" (§3, end). His Remark 4.2 names the closest ℤ-statement: Stickelberger's (Δ/p) = (−1)^{n−r} for a number field of degree n in which p is unramified with r prime factors. That is a statement about how a *fixed* field splits at varying primes, not about factoring a varying integer n.
- Kowalski's Bourbaki exposé no. 1193 (2022), §4 end and §5 opening: the steps "that now escape from the common features of integers and polynomials" are "the existence of an algebraic formula for the Möbius function for a polynomial over a finite field, and the use of Deligne's Riemann Hypothesis". The Möbius formula is "the most fundamental input … and that which explains the difference with the case of integers". He also notes that the large-q limit has "no analogue … for integers" (§3). Remark 1.2(2) says new ideas seem needed even for the prime field k = k₀.
- Afshar (arXiv:2001.05641) builds a "Proto-Pellet" formula for number fields, including ℤ: μ(n) = (−1)^{ν(n)}·sign(σ_ν | f_{n,ν}). But the polynomials f_{p,ν} are built prime-by-prime from the factorisation, so it is tautological and carries no computational or analytic content (our assessment).
- **The derivative trick (ii):** I found no explicit source that discusses its integer analogue. Sawin–Shusterman (arXiv:2008.09905, p. 3) note that inseparable F ∈ F_q[u][T^p] form "a family of polynomials that does not have a counterpart over Z".
- **F₁ / Connes–Consani / Borger / Buium:** I found no source that connects these to the Sawin–Shusterman mechanism. The natural candidate for "d/dT over ℤ" is Buium's p-derivation δ_p(x) = (x − x^p)/p (memory — unverified; not opened). It is a p-adic, one-prime-at-a-time operator and does not give a global "fixed-derivative fibration" of ℤ. Borger's λ-ring view of F₁ likewise works through Frobenius lifts at each p (memory — unverified).

**Q4. "Every continuous character Gal(ℚ̄/ℚ) → {±1} is Frobenian, so λ is not such a character."**
- The fact is elementary and standard (our analysis). A nontrivial continuous χ factors through Gal(K/ℚ) for a quadratic field K = ℚ(√d). For p ∤ d, χ(Frob_p) = (d/p), the Kronecker symbol. By Dirichlet/Chebotarev this is +1 on a set of primes of density 1/2 (density 1 if χ is trivial). Since λ(p) = −1 for every p, the map p ↦ λ(p) is not p ↦ χ(Frob_p) for any such χ.
- I did not find this sentence verbatim in a source in this round. The relevant standard framework is Serre's "Frobenian functions" (Lectures on N_X(p), 2012, ch. 3; memory — unverified).
- **Caveat that matters.** The *finite-range* version, "λ(p) = χ(p) for most p ≤ x for some real χ of conductor ≤ x^c", is precisely the Siegel/exceptional-zero scenario. It is **not** ruled out by this argument. In pretentious language, λ being close to a real character up to height x is the Landau–Siegel problem (Granville–Soundararajan; Iwaniec, "Conversations on the exceptional character", LNM 1891, 2006; memory — unverified).
- Note also that over F_q[T] Pellet *does* make μ "Frobenian" in a different sense. μ(f)·(−1)^{deg f} is the sign of the **constant-field Frobenius** acting on the roots of the varying f. It is not a Frobenius at varying primes. The ℤ-side has no constant field.

**Q5. Statements we should not make.** See the dedicated section at the end.

---

## Source entries

### S1. W. Sawin, M. Shusterman, "On the Chowla and twin primes conjectures over F_q[T]", arXiv:1808.04001v2 (7 Sep 2019); Ann. of Math. 196 (2022) 457–506. **read**
- Thm 1.1 (p. 2): stated in Q1. Examples include F_{3^15}, F_{5^11}, F_{7^9}, F_{11^8}, F_{685093^3}.
- p. 2: "The main ingredient in the proof of Theorem 1.1 is the removal of the 'parity barrier'", via Chowla over F_q[T].
- Thm 1.3 (p. 3): k-point Chowla for q > p²k²e², p odd. Shifts can be as large as a fixed power of X. The saving is about 1/p.
- pp. 3–4, quoted in substance: "for any fixed polynomial r, the function μ(r+s^p) essentially equals χ_{D_r}(s+c_r)". This comes from "the connection between the parity of the number of prime factors … and the sign … of the Frobenius automorphism acting on the roots of f. In odd characteristic, this sign is determined by the quadratic character … on the discriminant … In characteristic p, the derivative of f = r+s^p is equal to the derivative of r." The paper links this to [CCG08, Thm 4.8], quasi-periodicity.
- Thm 1.4 (p. 4): for q > e²/η², short sums of a nonprincipal χ mod squarefree M of length ≥ |M|^η are o(length). This goes **below Burgess's 1/4 exponent**, using vanishing cycles plus Deligne.
- Remark 1.5 (p. 5): "The relation between Möbius and multiplicative characters is less powerful the larger p is … our geometric character sum bounds become stronger as q grows. Thus … we need q to be sufficiently large with respect to p."
- Thm 1.7 (p. 5): μ in APs at level 1−η, for q > p²e²(2/η − 1)².
- Thm 1.8 (p. 6): Fouvry–Michel analogue, Σμ(f)ψ(f̄) ≪ |M|^{3/16+ε}X^{25/32}.
- Thm 1.9 (p. 6): Λ in APs at level 1/2+δ, δ < 1/126. The method cannot exceed 1/6 even with square-root cancellation.
- Remark 1.10 (p. 7): characteristic 2 is open.
- p. 7, after Thm 1.11: "T ↦ 1/T allows one to think of short intervals as arithmetic progressions".
- §2, Thm 2.1 and proof (pp. 8–13):
  - Lang-isogeny character sheaf; Lemma 2.3 computes the special fibre via a Künneth/S_t-invariants (wedge power) argument.
  - Lemma 2.4: SNC away from a bad locus. Lemma 2.5: vanishing cycles vanish.
  - "By Deligne's theorem, the absolute values of the eigenvalues of Frobenius on the i-th cohomology group are at most q^{i/2}" (p. 13). Grothendieck–Lefschetz trace formula.
- §3, Lemma 3.1 (p. 15): Jacobi symbol (f/g) = ψ(a_n)^{deg f}·ψ(Res(g, f)).
- Lemma 3.2 (pp. 15–16): μ(a+gM) = S·χ(w+g). Here χ is real mod E = rad(D)/gcd(M, rad D), D = M²(g′ + (a/M)′), and S, w, χ depend only on (a, M, g′). Proof: "Pellet's formula (see [Con05, Lemma 4.1]) gives μ(a+gM) = (−1)^{d(a+gM)} ψ(Disc(a+gM))", then resultants, then quadratic reciprocity twice.
- Prop. 4.1 (p. 17): the derivatives g′ are spread across residue classes mod M.
- Prop. 4.3 (p. 18): decomposition g = r + s^p with r over representatives of the derivative classes, eqs. (4.9)–(4.12).
- Eq. (5.7) (p. 25): Λ(f) = −Σ_k k Σ_{AB=f, deg A=k} μ(A).
- Cor 5.3 (p. 25): for 0 < ω < 1/32 and q > p²e²(1 + 50/(1−32ω))², Σ_{g∈M_d} Λ(a+gM) = q^{d+m}/φ(M) + power saving, whenever d ≥ (1−ω)m. So the modulus has degree up to (deg f)/(2−ω), which is level 1/(2−ω) > 1/2.
- Cor 6.1 (p. 27): Λ times a product of μ's, with a power saving.
- Thm 6.3 (pp. 30–31): Λ(f)Λ(f+a) = 𝔖_q(a)q^d + O(q^{(1−λ)d}) for q > 685090p². The constant comes from optimising ω = 0.0261….
- Appendix A (pp. 32–): Vaughan's identity; Type I and II bounds; Kℓ₂ with geometric monodromy SL₂; Deligne. This is the only "monodromy" input.

### S2. W. Sawin, M. Shusterman, "Möbius cancellation on polynomial sequences and the quadratic Bateman–Horn conjecture over function fields", arXiv:2008.09905v1 (Aug 2020); published in Invent. Math. (publication venue: memory — unverified). **read (intro §1–1.4.2)**
- Thm 1.2 (p. 4): quadratic Bateman–Horn over F_q[u] for q > 2^{10}3²e²p⁴, p odd.
- Thm 1.3 (pp. 4–5): Σμ(F(f)) = o(X) for separable F of T-degree k, q > 4e²k²p².
- p. 3: inseparable F (polynomials in T^p) are "a family of polynomials that does not have a counterpart over Z". CCG showed that Chowla fails for some of them.
- p. 5: the strategy again restricts "to subsums over polynomials f ∈ F_q[u] sharing the same derivative, and applying Pellet's formula". The resulting sums are short sums of Jacobi symbols (W(s)/M) with W nonlinear.
- p. 6: vanishing cycles are insufficient for nonlinear W. They instead use quantitative Hilbert irreducibility (Cohen; Bary-Soroker–Entin) and new bounds for short sums of trace functions (Thm 1.10).
- p. 11: "Over the integers, bounds for short sums of trace functions are in general not available beyond the Pólya–Vinogradov range X ≥ |g|^{1/2}."
- pp. 6–7: the third range (a prime factor slightly larger than the square root of f²+D) "has not yet been resolved over Z" (cf. Merikoski).

### S3. W. Sawin, "New results on prime polynomials (joint work with Mark Shusterman)", talk slides, UC Davis, 12 Nov 2020. **read**
- Slide 17: proof of μ(r+s^p) = (−1)^d χ₂(Res(dr/dT, r+s^p)). Pellet's formula is called "proof: Galois theory". The key step is d(r+s^p)/dT = dr/dT.
- Slide 19: over ℤ the analogue of the s-sum is Σ_{s<Y} χ(W(s)), and "in our case the interval is too short to apply these tools [Pólya–Vinogradov, Burgess]". Instead they use étale cohomology, Grothendieck–Lefschetz and Deligne's Weil II.
- Slide 15: ranges are handled by Euler products for small divisors, by Chowla for large ones, and by "a trick based on Fouvry–Michel" for the middle range in the twin-prime case.

### S4. E. Kowalski, "Binary additive problems for polynomials over finite fields [d'après W. Sawin et M. Shusterman]", Séminaire Bourbaki no. 1193, April 2022. **read**
- Remark 1.2(2) (p. 1193-03): the results need |k| large compared with the characteristic; "new ideas seem to be necessary to handle the case when k = k₀".
- Remark 1.4(2) (p. 1193-03): level of distribution 3/4 for primes in individual APs is unknown over ℚ even under GRH.
- §3 (p. 1193-08): the large-finite-field question has "no analogue … for integers". This refers to the q → ∞ limit, **not** to the derivative.
- §4 end (p. 1193-10): the steps that "escape from the common features of integers and polynomials" are the algebraic Möbius formula and Deligne's RH.
- §5 (pp. 1193-11 to -13): "the most fundamental input … and that which explains the difference with the case of integers, is the fact that the Möbius function … has an algebraic expression in terms of multiplicative characters". Prop. 5.1 (Pellet) with Galois-theoretic proof. Prop. 5.4: μ(f) = (−1)^{deg f}(f′/f). Cor. 5.5: μ(gq+a) = εχ(g+s) for g′ = δ fixed. "Given a fixed g₀ with g′ = δ … g = g₀ + h(X^{|k₀|})".
- §6 (p. 1193-16): three cohomological methods are used across the papers: vanishing cycles (twin primes), comparison of cohomology with and without supports (Bateman–Horn), and Beilinson–Saito characteristic cycle (Sawin's level of distribution). Each proves H^j_c = 0 except j ∈ {d, d+1}.
- Footnote (5) (p. 1193-07) is only about normalising derivatives of Dirichlet series. **Do not cite it as "no integer analogue of the derivative".** A web-search summary conflated the two.

### S5. J.P. Keating, Z. Rudnick, "The variance of the number of prime polynomials in short intervals and in residue classes", arXiv:1204.0708v3; IMRN 2014. **read (§§1–2, 4.1–4.4)**
- Thm 2.1 (p. 5): lim_{q→∞} Var ν(·; h)/q^{h+1} = n−h−2 for h < n−3. This is the **large-q limit**.
- Thm 2.2 (p. 5): variance in APs.
- §4.1 (p. 11): the involution f* and Lemma 4.1 (Λ(f*) = Λ(f)). Lemma 4.2 is given in Q2. §4.3 (p. 12): B ↦ B* is a bijection from M_{n−h−1} onto the invertible residues mod T^{n−h} with constant term 1.
- The key analytic input is Katz's equidistribution of unitarized Frobenii of even characters mod T^{N+2} in PU(N) (abstract; §3–5). This is a **monodromy** input, in contrast to S1.

### S6. Z. Rudnick, "Some problems in analytic number theory for polynomials over a finite field", ICM 2014 proceedings, arXiv:1501.01769. **read (§6.1–6.2)**
- §6.2 (p. 15): θ_n(f) = x^n f(1/x) maps I(T^{h+1}B; h) bijectively onto {g : g ≡ θ_{n−h−1}(B) mod x^{n−h}}. Katz's equidistribution in PU(N) is stated just before. No comment on ℤ.

### S7. K. Conrad, "Irreducible values of polynomials: a non-analogy", in *Number Fields and Function Fields — Two Parallel Worlds*, Progr. Math. 239 (2005) 71–85. This is [Con05] in S1. **read** (author's preprint, kconrad.math.uconn.edu/articles/texel.pdf; I counted volume pages from 71)
- §3 end (≈ p. 75): "a new global obstruction that has no known counterpart in characteristic 0".
- §4 (≈ p. 77), before Lemma 4.1: "In both Z and κ[u], the definition of the Möbius function is useless for effective computations. But unlike the case over Z, there is another formula for the Möbius function in κ[u], and this does not require factoring." Lemma 4.1 is Pellet.
- Remark 4.2: Pellet (1878), and Stickelberger's (Δ/p) = (−1)^{n−r} for number fields.
- Characteristic 2: Swan's Witt-vector formula; Stickelberger 1897 for F₂.
- Thm 4.4: μ(f(g)) is periodic in g when f ∈ κ[u][T^p]. The proof sketch says "this derivative calculation indicates why f being a polynomial in κ[u, T^p] is useful".

### S8. B. Conrad, K. Conrad, "The Möbius function and the residue theorem", J. Number Theory (2005). **read (§2)**
- Swan's formula μ(h) = (−1)^{deg h}χ(disc_W H) via a lift to W(κ)[u], with χ on W^×/(1+8W) in characteristic 2. "By an easy extension of Stickelberger's congruence modulo 4 for discriminants over Z".

### S9. A. Afshar, "A 'Proto-Pellet's formula' for the Möbius function", arXiv:2001.05641. **read**
- Thm 2 (Proto-Pellet): μ(f) = (−1)^{deg f} sign(Frob_q | f).
- Thm 3 / Thm 3.2: for number fields, μ_A(I) = (−1)^{ν(I)}·sign(σ_ν | f_{I,ν}). Here f_{p,ν} is a cyclic-degree-ν(p) polynomial chosen per prime ideal, and f_{I,ν} = ∏_{p|I} f_{p,ν}. This needs the factorisation of I, so it is tautological as a computational or analytic tool (our assessment; the paper makes no claim of analytic use).

### S10. Quanta Magazine, 26 Sep 2019, "Big question about primes proved in small number systems". **read (survey, via summarising fetch)**
- Popular. Shusterman: geometry is "the thing that's special to finite fields". Rudnick: "the first work that gives a quantitative analogue …". It gives no technical reason for non-transfer. Not citable for mechanism.

### S11. Zenodo preprints 23733715 and 23734041 ("Why expansion methods for Chowla do not reach twin primes …", 2026). **abstract only (search snippet)**
- Not peer-reviewed. The snippet claims "Z has no nonzero derivation, local substitutes give periodic functions orthogonal to λ" and that the Pellet mechanism "has no known integer analogue". **Do not cite as an authority**; vet before any use. (I found no reference to these in the repo.)

### Not opened in this round (memory — unverified)
- Conrad–Conrad–Gross, "Prime specialization in genus 0", Trans. AMS 360 (2008) 2867–2908 [CCG08]. The direct link returned HTML, not a PDF.
- Swan, Pacific J. Math. 12 (1962).
- Buium, *Arithmetic Differential Equations*, AMS 2005 (p-derivations).
- Borger, "Λ-rings and the field with one element" (arXiv:0906.3146).
- Connes–Consani (various).
- Serre, *Lectures on N_X(p)*.
- Iwaniec, "Conversations on the exceptional character".
- Sawin's vanishing-cycles survey cited by Kowalski [31].

---

## Comparison table: ingredient over F_q[T] → role → integer analogue

| # | Ingredient over F_q[T] | Role in the proof | Integer analogue | Status of analogue |
|---|---|---|---|---|
| 1 | **Pellet**: μ(f) = (−1)^{deg f}ψ(disc f) (S1 L3.2; S4 Prop 5.1; S7 L4.1) | Turns the parity function μ into a quadratic character of an *algebraic* invariant of f, computable without factoring | Stickelberger (Δ_K/p) = (−1)^{n−r}: same Galois-sign mechanism, but for a fixed K at varying p (S7 Rem 4.2). No formula for λ(n) through a character of an invariant of n (S7 §4: "unlike the case over Z"). Afshar's version is tautological (S9). | **none** (for varying n); **partial** (fixed field, varying p) |
| 2 | Constant-field Frobenius (sign of Frob_q on the roots of f) | The reason Pellet holds: factorisation type of f = cycle type of one Frobenius | Gal(ℚ̄/ℚ) acts on roots of a fixed polynomial and gives Frob_p at varying p (Chebotarev). There is no "constant field" / Frobenius acting on "the roots of n". F₁ programmes (Connes–Consani, Borger) aim at such an object but give no usable sign (memory — unverified). | **none** |
| 3 | Resultant/Jacobi reciprocity: ψ(Res(f, f′)) = ±(f′/f) (S1 L3.1) | Makes μ(f) a Jacobi symbol in f with modulus f′ | Jacobi reciprocity exists over ℤ, but n has no "derivative modulus" | **partial** (reciprocity yes, f′ no) |
| 4 | **Derivative invariance** (r+s^p)′ = r′ (S1 pp. 3–4; S4 Cor 5.5) | Fibres F_q[T] into lines on which μ is a fixed shifted Dirichlet character, which breaks parity | ℤ has no nonzero derivation. Buium's p-derivation δ_p (memory — unverified) is local at one p. No global fibration of ℤ with μ constant-character on fibres. S2 p. 3: inseparable families have "no counterpart over Z". | **none** |
| 5 | Short character sums below Burgess (S1 Thm 1.4 / 2.1) | Makes the fibre sums (length ≈ |modulus|^{1/p}) small | Burgess exponent 1/4 never improved, "even conditionally" per S1 p. 4 (for the unconditional-method sense). GRH-type bounds for short character sums of length M^η exist conditionally in the literature (memory — unverified). But over ℤ the ingredient is useless without ingredient 4, because there are no fibres to sum over. | **partial** (conditional only) |
| 6 | Vanishing cycles plus Deligne's Weil II (S1 §2; S4 §6) | Proves ingredient 5: cohomology concentrated in degrees t, t+1 with controlled Betti numbers | No cohomological interpretation of sums over integer intervals. Deligne applies to sums over F_p of algebraic functions (Kloosterman etc.), which is used over ℤ in FKM-type work. "Intervals as affine spaces over F_q" has no ℤ analogue. | **partial** (for complete sums mod p) / **none** (for intervals) |
| 7 | Fouvry–Michel μ × inverse-additive-character bound (S1 Thm 1.8, App. A) | Level of distribution > 1/2 for Λ | Fouvry–Michel 1998 exist over ℤ for prime moduli. S1 extends to squarefree moduli in F_q[T]. | **exists** (prime moduli) |
| 8 | Level 1/2+δ for Λ in **individual** APs (S1 Thm 1.9) | Main term (singular series) in twin-prime count | Unknown over ℤ even on GRH (S4 Rem 1.4(2), for 3/4; GRH gives 1/2). Only on-average results (BFI, Zhang, Maynard) beyond 1/2. | **none** (individual) / **partial** (averaged) |
| 9 | Vaughan/convolution Λ = −Σ deg·μ*1 (S1 eq. 5.7, App. A) | Reduces twin primes to Chowla-type and AP sums | Identical over ℤ | **exists** |
| 10 | Keating–Rudnick involution f ↦ T^{deg f}f(1/T) (S5 L4.2) | Short intervals ↔ APs mod T^{n−h} | Comes from Aut(P¹) swapping ∞ and 0. No automorphism of Spec ℤ / ℚ swaps ∞ with a finite place (our analysis). The integer analogy short interval ↔ AP is only heuristic (Fourier/L-function duality). | **none** |
| 11 | Katz equidistribution / big monodromy (S5; S1 App. A Kℓ₂ only) | Variance results (KR, large q); Kloosterman bound (S1 appendix) | Random-matrix *conjectures* (Montgomery, Katz–Sarnak) and Deligne–Katz for complete sums mod p | **partial** (complete sums) / conjectural |
| 12 | Freedom to take q ≫ p² | Balances the 1/p loss in ingredient 4 against the gain in ingredient 6 | ℤ has "q = p = 1" in effect. Kowalski: even k = prime field needs new ideas (S4 Rem 1.2(2)) | **none** |

---

## Statements we should not make

1. **"Sawin–Shusterman proved twin primes over F_q[T]" without qualification.** They need p odd and q > 685090p² (arXiv v2), with q fixed and degree → ∞. Prime fields and characteristic 2 are not covered. Kowalski says new ideas are needed for k = k₀.
2. **"The parity breaking comes from Deligne / étale cohomology."** No. The parity break is Pellet plus the derivative trick (S1 pp. 3–4, Lemma 3.2; S4 §5). Deligne bounds the resulting non-parity character sums.
3. **"Big monodromy / Katz equidistribution is the key in Sawin–Shusterman."** No. In S1, monodromy appears only via Kℓ₂ (SL₂) in the Fouvry–Michel appendix. Katz equidistribution is the key in Keating–Rudnick, and that is a large-q variance result, not a fixed-q parity result.
4. **"Kowalski says the derivative has no integer analogue."** His "no analogue for integers" sentence concerns the large-finite-field limit (§3). His footnote on derivatives concerns Dirichlet-series normalisation. What he does say is that the Möbius formula plus Deligne "escape from the common features of integers and polynomials".
5. **"Pellet's formula has no analogue over ℤ"** as an absolute statement. Stickelberger's discriminant theorem is the classical ℤ-counterpart for splitting of primes in a fixed field, and Afshar gives a formal (tautological) number-field version. The defensible claim, with source S7 §4: over ℤ there is no known formula for μ(n) that avoids factoring.
6. **"The Keating–Rudnick involution maps short intervals to arbitrary arithmetic progressions."** It maps them to progressions modulo powers of T only, on polynomials with f(0) ≠ 0.
7. **"KR (or Rudnick) explain why the involution has no integer analogue."** They do not. That explanation (∞ ↔ 0 via Aut P¹) is ours.
8. **"λ is not a Galois character, hence λ cannot correlate with a quadratic character."** The Chebotarev argument only excludes exact equality on all primes. Approximate agreement on primes up to x with a real character of conductor ≤ x^c is the Siegel-zero scenario, which is open.
9. **"The F_q[T] Chowla result shows Chowla is 'easy' modulo analytic input."** It depends on the char-p structure (ingredients 1, 2, 4, 12). S1 stresses that it uses "special properties of the Möbius function (in positive characteristic)", unlike Matomäki–Radziwiłł–Tao, which work for general non-pretentious multiplicative functions (S1 p. 3).
10. **Do not quote the Annals constants** without checking. All constants here are from arXiv v2.
11. **Do not cite the Zenodo preprints (S11) or the Quanta article as technical authority.**
