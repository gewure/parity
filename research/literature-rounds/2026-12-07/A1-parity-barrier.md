# A1 — The parity barrier in sieve theory vs. the "left half-plane of z^Ω" observation

Literature round 2026-12-07. Sources were opened with curl + pdftotext (arXiv) or by downloading the HTML of Tao's blog and grepping it. Status marks:
**read (model)** = I opened the text and saw the statement myself; **read† (via summariser)** = seen only through a summarising fetch; **abstract only**; **memory — unverified**.

---

## Short answers

**Q1. Is the observation already in the literature?**
I found no source that states it in the z-plane form ("G_B(z) = G_A(z) + G_A(−z); the two pieces are of equal size on Re z = 0; the barrier lives in Re z ≤ 0"). I did open and grep for Selberg–Delange, Sathe, z^Ω and generating functions in: Tao's 2007 post, his 2014 "general parity problem obstruction" post, his 2014 Goldbach post, his 2016 notes on Bombieri's asymptotic sieve, 254A Notes 4 and Supplement 4, Heath-Brown's *Lectures on sieves*, Friedlander–Iwaniec's *Asymptotic sieve for primes* (1998), Ford's *On Bombieri's asymptotic sieve*, Ford–Maynard (2024), Granville–Soundararajan, and Granville–Koukoulopoulos. None of them contains it. Two extended web searches found nothing either.
**But the content of the observation is already known in substance.** It is the classical Selberg example combined with the Sathe–Selberg/Selberg–Delange asymptotic. The structural point, that the sieve leaves exactly a one-parameter parity ambiguity which "even/odd number of prime factors" weights detect, is Bombieri's asymptotic sieve. Tao (2016 notes) puts it this way: on EH, the sums Σ_{n=p_1⋯p_r} g_r(…)Λ(n+2) equal δ_x·∫g_r for r odd and (2−δ_x)·∫g_r for r even. One unknown scalar δ_x∈[0,2] multiplies the odd part, and its complement multiplies the even part. In generating-function language that is exactly "G_A(z) + c·G_A(−z) with unknown c". So the z-plane picture is at best a **new packaging** of Selberg, Bombieri and Sathe–Selberg. It is not a new phenomenon. The literature does contain the observable side of it: Bombieri says the sieve determines Σ a_n f(n) exactly when f gives equal weight to odd and even numbers of prime factors.
Opera de Cribro, Tenenbaum's book and Koukoulopoulos' book: **I could not open any of them** (AMS pages returned 403, and they are not freely available). Their content is not verified here.

**Q2. Selberg–Delange for z^{Ω(n)}.** Selberg's form, as quoted in Cellarosi (arXiv:1304.6610, which I read), is:
Σ_{n≤x} z^{Ω(n)} = H(z)·x(log x)^{z−1} + O(x(log x)^{Re z−2}), for |z| < 2, uniformly on compact sets, with
H(z) = (1/Γ(z)) ∏_p (1 − z/p)^{−1}(1 − 1/p)^z.
The original is A. Selberg, "Note on a paper by L. G. Sathe", J. Indian Math. Soc. 18 (1954) 83–87. I did not open it.
- **Why |z| < 2.** Σ z^{Ω(n)} n^{−s} = ∏_p (1 − z p^{−s})^{−1} = ζ(s)^z·G(s,z). The p = 2 Euler factor has a pole where 2^s = z, and that pole reaches Re s ≥ 1 once |z| ≥ 2. This is my own reasoning. Cellarosi states that |z|<2 "can not be relaxed", since at z = 2, Σ 2^{Ω(n)} ~ A x log²x (Grosswald) has a different shape.
- **General theorem.** Tenenbaum, *Introduction to Analytic and Probabilistic Number Theory*, 3rd ed. (AMS GSM 163, 2015), Theorem II.5.2 (p. 281). It gives the full expansion x Σ_{j<J} c̃_j (log x)^{z−j−1}/Γ(z−j) + O(x(log x)^{Re z−J−1}). I have this theorem number and page only from Granville–Koukoulopoulos (arXiv:1710.01389), which I read. Alladi–Molnar (arXiv:1803.08964, read) cite "Chapter II.6.1" of Tenenbaum for the generalisation of Selberg's method to π_k(x). **I did not open Tenenbaum.**
- The ratio claim needs care. H(−z)/Γ(−z) vanishes at z = 1 because 1/Γ(−1) = 0: Σλ(n) is o(x(log x)^{−A}). Likewise H(z)/Γ(z) vanishes at z = −1. So |G_A(−z)/G_A(z)| ≍ (log x)^{−2Re z} holds only for z bounded away from {−1, 0, 1}. Near those points only "≪" survives. See the "statements we should NOT make" list.

**Q3. Selberg's parity example.**
- **Origin.** Selberg, "On elementary problems in prime number-theory and their limitations", 11th Scand. Math. Congress, Trondheim 1949, pp. 13–22. I know this only from a search-result citation and did not open it. Ford's paper cites the example instead to Selberg, "The general sieve method and its place in prime-number theory", Proc. ICM 1950, vol. 1, 286–292 (seen in Ford's reference list). That the example also appears in Selberg's *Lectures on sieves*, Collected Papers vol. II (Springer 1991), is memory — unverified.
- **Cleanest modern statements, all read:**
  - Heath-Brown, *Lectures on sieves*, §4 "The parity phenomenon and limitations to sieve methods". A± = {n ≤ x : λ(n) = ∓1}, X = x/2, ω(d) = 1, |A±_d| = [x/d]/2 ∓ λ(d)L(x/d)/2 = X/d + O(x/d · exp(−c√log(x/d))) for d ≤ x, where L(y) = Σ_{n≤y}λ(n). He concludes that A± "produce the same information input for the sieve".
  - Ford (Trans. AMS 2005 / arXiv math/0401215), Introduction. With a_n = 1+λ(n), A(x) = x and g(d) = 1/d, the condition R(ν) holds for every ν < 1, where R(ν) means Σ_{d≤x^ν}|r_d| ≪_B x/log^B x for all B. Yet a_n = 0 on primes.
  - Ford–Maynard (arXiv:2407.14368): with ν = 0 (no Type II), a_n = 1+λ(n) and b_n = 1 satisfy (I) for any γ < 1.
- **What is shared, exactly.** The congruence sums Σ_{n≤x, d|n} a_n agree up to (x/d)·exp(−c√log(x/d)) for all d ≤ x, unconditionally by the PNT for λ. Summed over d ≤ x^ν, the total error is ≪_B x/log^B x for every fixed ν < 1, i.e. level of distribution 1−ε. Level 1 itself fails: for d ≍ x the sums are O(1) and need not agree. Type II (bilinear) sums do distinguish the two sequences (Tao 254A Notes 4, item (iii)).

**Q4. Tao's abstract parity barrier, and Murty–Vatwani.**
- Tao, "254A, Notes 4: Some sieve theory" (blog, 21 Jan 2015), §5 "The parity problem", **Proposition 47 (Abstract parity barrier), stated as "(Informal)"**. Read (model); see the source entry for the statement.
- Tao–Brady, "A general parity problem obstruction" (blog, 21 Nov 2014), **Claim 1**. If the convex hull of the Liouville sign patterns that a property P forbids contains the origin, sieve methods (in a stated sense) cannot produce n with P(L_1(n),…,L_k(n)). This assumes Liouville pseudorandomness and is explicitly "not precisely a theorem". Read (model).
- Murty–Vatwani, "Twin primes and the parity problem", J. Number Theory 180 (2017) 643–659, DOI 10.1016/j.jnt.2017.05.011. **I could not open it.** Murty's PDF link now redirects, ScienceDirect returned 403, and Crossref has no abstract. From Huang–Li (arXiv:2005.03811, read): they formulate a conjecture on the equidistribution of μ over shifted primes in arithmetic progressions (their (1.4)). Together with EH, for a fixed even h ≠ 0, it gives infinitely many pairs (p, p+h). Huang–Li prove the Goldbach analogue: EH at level θ plus a Möbius-twisted EH at level θ′ with θ+θ′ > 1. **I do not have Murty–Vatwani's exact hypotheses or levels.**

**Q5. Parity formulated spectrally or through a complex generating function in z.** I found nothing. The nearest items:
- **Bombieri's one-parameter δ_x** (the even/odd split; see Tao 2016).
- **Selberg's saddle-point radius.** In extracting π_k(x) from Σ z^{Ω}, Selberg integrates over |z| = r = (k−1)/log log x. That radius degenerates to 0 for k = 1, which is the primes. The fact is in Alladi–Molnar (read); the parity reading of it is our own remark.
- **Granville–Soundararajan's sieve Erdős–Kac (Proposition 3).** Type-I data alone determine the distribution of ω_P(a) for sets P of small primes. That is the "Re z > 0 / small-prime" side, which sieve data do control.
- A 2026 arXiv paper (Das, 2606.14804, math.GM) claims a new "intrinsic" formulation of the parity obstruction, as residual mass of a Bernstein measure. It is speculative, machine-generated conjectures. It is not about z^Ω.

---

## Source entries

1. **T. Tao, "Open question: The parity problem in sieve theory"**, blog, 5 June 2007. https://terrytao.wordpress.com/2007/06/05/open-question-the-parity-problem-in-sieve-theory/
   - Bold "Parity problem" statement. If every element of A has an odd number of prime factors (or every element has an even number), then "(without injecting additional ingredients) sieve theory is unable to provide non-trivial lower bounds on the size of A", and upper bounds are off by a factor ≥ 2.
   - The argument multiplies a divisor-sum lower bound 1_A(n) ≥ Σ_{d≤R} c_d 1_{d|n} by the weight 1+λ(n).
   - There is no mention of z^Ω, Selberg–Delange or generating functions. I grepped the full page, including the comments.
   - **read (model)**

2. **T. Tao, "254A, Notes 4: Some sieve theory"**, blog, 21 Jan 2015, §5 "The parity problem". https://terrytao.wordpress.com/2015/01/21/254a-notes-4-some-sieve-theory/
   - **Proposition 47 (Abstract parity barrier), (Informal).** Take a_n ≥ 0 with Σ_{n∈E_d} a_n ≈ X_d for d ∈ 𝒟. Suppose a parity function ω: ℤ→{−1,0,1} equals −1 on the sifted support and has Σ_{n∈E_d} a_n ω(n) ≈ 0 for all d ∈ 𝒟. Then lower bounds cannot exceed ≈ 0, and upper bounds cannot be much smaller than 2·(sifted sum). The non-rigorous proof uses b_n = a_n(1±ω(n)).
   - Corollary 48 is the "very informal" parity barrier for twin primes.
   - Items (i)–(iv) list the ways around the barrier, including Type II sums.
   - Remark 51 refers to Bombieri's analysis and to "Chapter 16 of Friedlander–Iwaniec".
   - No Selberg–Delange, z^Ω or generating functions (grepped).
   - **read (model)**

3. **T. Tao (with Z. Brady), "A general parity problem obstruction"**, blog, 21 Nov 2014. https://terrytao.wordpress.com/2014/11/21/a-general-parity-problem-obstruction/
   - **Claim 1.** If the convex hull of the forbidden Liouville sign patterns of P contains 0, the sieve approach cannot find n with P(L_1(n),…,L_k(n)). The proof uses the weight w(n) = 1+Q(λ(L_1(n)),…,λ(L_k(n))) and assumes Liouville pseudorandomness.
   - The post also gives a converse heuristic via Hahn–Banach.
   - **read (model)**

4. **T. Tao, "The parity problem obstruction for the binary Goldbach problem with bounded error"**, blog, 9 July 2014. https://terrytao.wordpress.com/2014/07/09/the-parity-problem-obstruction-for-the-binary-goldbach-problem-with-bounded-error/
   - The weight ω(n) = ∏(1+λ(n)λ(n+i))·∏(1−λ(n)λ(N−n−j)) defeats sieve proofs of Goldbach with bounded error.
   - **read (model)** (main text skimmed)

5. **T. Tao, "Notes on the Bombieri asymptotic sieve"**, blog, 17 July 2016. https://terrytao.wordpress.com/2016/07/17/notes-on-the-bombieri-asymptotic-sieve/
   - On EH, Σ Λ_k(n)Λ(n+2) ~ 2Π_2 k x log^{k−1}x for k ≥ 2.
   - Sums over n = p_1⋯p_r with weight g_r are (δ_x+o(1))∫g_r for r odd and (2−δ_x+o(1))∫g_r for r even, with a single unknown δ_x ∈ [0,2].
   - These sums are determined exactly when f satisfies the parity condition Σ_{r odd}∫g_r = Σ_{r even}∫g_r.
   - Theorem 1 of the post proves the Λ_{(k_1,…,k_r)} asymptotics for tuples ≠ (1,…,1).
   - **This is the closest existing statement to our observation.**
   - **read (model)**

6. **T. Tao, "254A, Supplement 4: Probabilistic models and heuristics for the primes"**, blog, 4 Jan 2015. https://terrytao.wordpress.com/2015/01/04/254a-supplement-4-probabilistic-models-and-heuristics-for-the-primes-optional/
   - Source of the "Liouville pseudorandomness principle" that Notes 4 relies on.
   - No Selberg–Delange or z^Ω (grepped).
   - **read (model)** (grep-level only)

7. **D. R. Heath-Brown, *Lectures on sieves*** (notes by B. Moroz, MPI Bonn 2002), arXiv:math/0209360, §4 "The parity phenomenon and limitations to sieve methods".
   - A± = {n≤x: λ(n)=∓1}, with X = x/2, ω(d)=1, R_d ≪ (x/d)exp(−c√log(x/d)) for d ≤ x.
   - The Selberg sieve upper bound is attained by A+, and the zero lower bound is optimal because of A−.
   - The two sequences "produce the same information input for the sieve".
   - A± are shown to be extremal for all z, not only for z > x^{1/2}.
   - **read (model)**

8. **K. Ford, "On Bombieri's asymptotic sieve"**, Trans. AMS 357 (2005) [journal details from memory]; arXiv:math/0401215.
   - Selberg's example: a_n = 1+λ(n), with R(ν) for all ν<1.
   - Bombieri: R(ν) for all ν<1 implies an asymptotic for Σ a_n f(n) "if and only if f gives 'equal weight'" to even and odd Ω. Λ_k for k≥2 and their convolutions form "a kind of basis".
   - Ford's Thm 1: for any fixed ν<1 there are sequences satisfying R(ν) for which (1.3) fails for every k≥1.
   - Thm 2: the same failure occurs for all k≥2 even with no global parity bias.
   - **read (model)**

9. **K. Ford, J. Maynard, "On the theory of prime-producing sieves"**, arXiv:2407.14368 (2024).
   - Optimal upper and lower bounds for Σ_p a_p under Type I level γ and a Type II range [θ, θ+ν].
   - With ν = 0, Selberg's a_n = 1+λ(n) satisfies (I) for every γ < 1.
   - Their extremal sequences use modified Liouville functions.
   - The paper uses generating functions only for combinatorial coefficients M_{ℓ,k}, not z^Ω.
   - **read (model)** (introduction and grep)
   - Ford's RHB70 slides (https://ford126.web.illinois.edu/prime_sieves_RHB70.pdf) summarise this and Bombieri's "parity-balanced" theorem: **read (model)**.

10. **J. Friedlander, H. Iwaniec, "Asymptotic sieve for primes"**, Ann. of Math. 148 (1998) 1041–1065, arXiv:math/9811186.
    - Hypotheses: (R) Σ_{d≤D} μ²(d)|r_d| ≤ A(x)(log x)^{−2²²} with x^{2/3} < D < x, plus the bilinear (B) with γ(n,C) = Σ_{d|n,d≤C} μ(d).
    - Under these, Σ_{p≤x} a_p log p = HA(x)(1+O(log δ/log ∆)).
    - Main text: "with (R) alone one cannot capture the primes, even for D(x)=x^{1−ε}, which is the case treated by Bombieri".
    - **read (model)**

11. **J. Friedlander, H. Iwaniec, *Opera de Cribro***, AMS Colloquium Publ. 57 (2010).
    - Tao points to its "Chapter 16" for Bombieri's parity analysis; I saw that only through Tao.
    - Chapter titles, the location of Selberg's example and any z^Ω content: **not accessed** (AMS pages 403).
    - Any chapter title I might give would be **memory — unverified**.

12. **A. Selberg, "Note on a paper by L. G. Sathe"**, J. Indian Math. Soc. (N.S.) 18 (1954) 83–87.
    - The z^Ω asymptotic (Q2) with |z|<2, and the extraction of π_k(x) by integrating over a circle of radius r = (k−1)/log log x.
    - **not opened.** The formula and radius were read in Cellarosi (arXiv:1304.6610, eqs. (8)–(11)) and Alladi–Molnar (arXiv:1803.08964, remarks after their Theorem 10): **read (model)** in those secondary sources.

13. **H. Delange, "Sur des formules de Atle Selberg"**, Acta Arith. 19 (1971) 105–146.
    - Generalisation to (f additive, χ multiplicative); stated as Theorem 2.1 in Cellarosi.
    - **not opened** (seen via Cellarosi).

14. **G. Tenenbaum, *Introduction to Analytic and Probabilistic Number Theory***, 3rd ed., AMS GSM 163 (2015).
    - Theorem II.5.2 is the general Selberg–Delange expansion (theorem number and page 281 per Granville–Koukoulopoulos). Chapter II.6.1 extends Selberg's π_k method (per Alladi–Molnar). de la Bretèche–Tenenbaum cite th. II.5.2 and II.5.4.
    - **Book not opened.** Whether it discusses Σλ(n)z^{Ω(n)} or parity is unknown to me.

15. **R. de la Bretèche, G. Tenenbaum, "Remarks on the Selberg–Delange method"**, Acta Arith. (2021), arXiv:2010.12929.
    - History: Sathe 1953–54, then Selberg 1954, then Delange. Hypotheses are put on G in F = ζ^ϱ G.
    - No parity or Liouville content (grepped).
    - **read (model)** (introduction)

16. **A. Granville, D. Koukoulopoulos, "Beyond the LSD method for the partial sums of multiplicative functions"**, Ramanujan J. (2019), arXiv:1710.01389.
    - Thm 1: suppose |f| ≤ τ_k and Σ_{p≤x} f(p)log p = αx + O(x/(log x)^A). Then Σ_{n≤x} f(n) = x Σ_{j≤J} c̃_j (log x)^{α−j−1}/Γ(α−j) + O(x(log x)^{k−1−A}(log log x)^{1_{A=J+1}}).
    - The error is essentially sharp (their Corollary 8).
    - No parity, sieve or Liouville content (grepped).
    - **read (model)**

17. **A. Granville, K. Soundararajan, "Sieving and the Erdős–Kac theorem"**, in *Equidistribution in Number Theory* (NATO Sci. Ser. 237, 2007), arXiv:math/0606039.
    - Proposition 3: suppose A_d = (h(d)/d)x + r_d. Then the moments of ω_P(a) − μ_P are Gaussian up to Σ_{d∈D_k(P)}|r_d|.
    - So Type-I data determine the small-prime factor statistics.
    - No parity discussion (grepped "parity": 0 hits).
    - **read (model)**

18. **F. Cellarosi, "Smooth sums over smooth k-free numbers and statistical mechanics"**, arXiv:1304.6610.
    - Quotes Selberg's formulas (8)–(11), including the |z|<2 condition for z^Ω and why it cannot be relaxed.
    - **read (model)**

19. **K. Alladi, T. Molnar, "The local distribution of the number of small prime factors…"**, arXiv:1803.08964.
    - Remarks on Selberg's circle radius r = (k−1)/log log x and the role of 1/Γ(z) in absorbing the factor 1/z.
    - **read (model)** (the passage only)

20. **M. R. Murty, A. Vatwani, "Twin primes and the parity problem"**, J. Number Theory 180 (2017) 643–659, DOI 10.1016/j.jnt.2017.05.011.
    - **Not accessed.** Description from Huang–Li, arXiv:2005.03811 (**read (model)**): EH plus a conjectured equidistribution of μ over shifted primes in arithmetic progressions (their (1.4)) gives infinitely many pairs (p, p+h). Huang–Li call their own Lemma 2 a quantitative refinement of Murty–Vatwani Props. 3.2–3.3.
    - Exact hypotheses: **unverified**.

21. **A. Selberg, "On elementary problems in prime number-theory and their limitations"**, C.R. 11e Congrès Math. Scand., Trondheim 1949, 13–22; and **"The general sieve method and its place in prime-number theory"**, Proc. ICM 1950, vol. 1, 286–292.
    - **Not opened.** Citations only, from a search snippet and Ford's reference list.

22. **A. Selberg, "Lectures on sieves"**, *Collected Papers* vol. II (Springer, 1991).
    - Content and pages: **memory — unverified**.

23. **D. Koukoulopoulos, *The Distribution of Prime Numbers***, AMS GSM 203 (2019).
    - **Not accessed.** The table of contents was only partially visible in search snippets. I cannot say where, or whether, it treats Selberg–Delange or parity.

24. **M. Das, "Mapping mathematical hardness: machine-assisted conjecture discovery…"**, arXiv:2606.14804 (math.GM, 2026).
    - Claims a "third independent formulation of the parity obstruction", as residual mass of a Bernstein measure.
    - Speculative and unrelated to z^Ω. Not a precedent; listed only because it came up in searches.
    - **read (model)** (grep)

Not accessed at all: Bombieri's own papers ("Le grand crible…", Astérisque 18; "The asymptotic sieve", Rend. Accad. Naz. XL, 1975/76), which Tao links; and Tao's 2024 post "Erdos problem #385, the parity problem, and Siegel zeroes" (seen only as a title in the tag list).

---

## Statements we should NOT make

1. **Do not claim the phenomenon is new.** The fact that sieve (Type-I) data fix everything except a single even/odd parity parameter is Selberg's example plus Bombieri's asymptotic sieve (Tao 2016 notes; Ford 2005; Opera de Cribro ch. 16 per Tao). At most we can say "we did not find the z-plane / half-plane formulation stated explicitly in [list of sources checked]".
2. **Do not write |G_A(−z)/G_A(z)| ≍ (log x)^{−2Re z} uniformly for |z| ≤ R < 2.** The main-term factor 1/Γ(−z) vanishes at z = 1, and 1/Γ(z) vanishes at z = −1. At z = 1, G_A(−1) = Σλ(n) = o(x/log^A x), so the ratio is far smaller than (log x)^{−2}. Near z = 0 both main terms vanish linearly. The ≍ holds only for z away from {−1, 0, 1}, and needs |z| ≫ 1/log x near 0. Otherwise write ≪.
3. **Do not call the Selberg–Delange asymptotic for G_A or G_B "sieve information".** It uses the zero-free region of ζ (PNT-strength input), and the same input gives Σλ = o(x). For a general sequence known only through Type-I data, there is no Selberg–Delange asymptotic for Σ a_n z^{Ω(n)} at all. The observation is therefore an illustration within one explicit pair of models, not a theorem about all sieve-admissible sequences.
4. **Do not say the two models share Type-I data "to level 1"** or "for all d ≤ x" without qualification. They agree up to (x/d)exp(−c√log(x/d)), which gives level x^{1−ε} (any ν<1, as in Ford's R(ν)). For d ≍ x the agreement is only O(1)-trivial.
5. **Do not attribute "abstract parity barrier" to a 2015 paper or a rigorous theorem.** It is Proposition 47 in Tao's 254A Notes 4 blog post (21 Jan 2015), explicitly labelled "(Informal)", with a "(Non-rigorous!)" proof. The 2014 Brady–Tao result is "Claim 1", "not precisely a theorem".
6. **Do not cite Murty–Vatwani's exact hypotheses or levels** until the paper is actually read. All we have is Huang–Li's description.
7. **Do not cite theorem or chapter numbers in Tenenbaum, Opera de Cribro or Koukoulopoulos as verified.** The only ones we have come second-hand: Tenenbaum Th. II.5.2, p. 281 (via Granville–Koukoulopoulos); Ch. II.6.1 (via Alladi–Molnar); FI Ch. 16 (via Tao).
8. **Do not state the |z| < 2 range as "uniform for |z| < 2".** It is uniform for |z| ≤ R with R < 2 fixed (compact subsets). At |z| = 2 the asymptotic changes form.
