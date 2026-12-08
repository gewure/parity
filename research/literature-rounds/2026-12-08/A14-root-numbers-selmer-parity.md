# A14 — M4: root numbers, Selmer-rank parity, and the parity problem

Literature round 2026-12-08. I fetched sources from arXiv with curl, converted them with pdftotext, and read or grepped the relevant passages. Line references are to the pdftotext output of the arXiv version named.

Status marks:
- **read**: I opened the text and saw the statement myself.
- **read (cited)**: I saw the statement as a citation inside a source I opened, not in the primary source.
- **memory, unverified**: knowledge I did not check against a source in this round.
- **our analysis**: an argument made here, with no source found.

Notation:
- E/Q(T) is a one-parameter family, and E(t) is its fibre.
- W is the global root number.
- M_E is the homogeneous polynomial whose irreducible factors are the places of Q(T) where E has multiplicative reduction.
- B_E is the same for places of "quite bad" reduction, i.e. places where every quadratic twist has bad reduction.
- "Strong zero average" means zero average in every arithmetic progression (over Z), or in every sector ∩ lattice coset (over Z² / Q). This is Helfgott's §2.1.2.

---

## Short answers

**Q1. Helfgott's formula and the direction of implication.**
- **Formula.** Helfgott, arXiv:math/0408141, Thm 6.6 (read). Let K be any global field of characteristic ≠ 2, 3. For x, y ∈ O_{K,V} with x/y outside a finite set:

  **W(E(x/y)) = g(x,y) · h(x,y) · λ(M_E(x,y)).**

  - g is a finite product of g_v over v ∈ S. Each g_v is locally constant on K_v², outside finitely many lines through the origin.
  - h = ∏_{p∉S} h_p, where each h_p is locally constant outside finitely many lines, and **h_p(x,y) = 1 unless p² | B_E(x,y)**.
- **Where λ comes from** (§6.1, read):
  - A prime of multiplicative reduction has local root number −(−c₆/p).
  - The product of these over p | M_E(x,y) equals λ(M_E(x,y)) · (−c₆/M_E(x,y)).
  - The Jacobi symbol factor is "dull", by reciprocity (§5).
- **Families covered:** every elliptic curve over K(T). If M_E is constant (no multiplicative place), there is no λ factor, and the average is a convergent product that can be non-zero (§7.4).
- **Chowla ⟹ average root number** (Main Thms 1, 2, read). Hypotheses:
  - A1(B_E) or A2(B_E): a square-free sieve for the polynomial B_E.
  - B1(M_E) or B2(M_E): Chowla for λ at M_E, in the strong-average sense.

  Under these, W(E(t)) has strong zero average over Z (resp. over Q).
- **Converse: yes, in the same paper.** Prop 7.15 (A1(B_E)) and Prop 7.16 (A2(B_E)), read. If W(E(t)) has strong zero average over Z, then λ(M_E(x,1)) has strong zero average over Z. The same holds over Q / Z². The proof is one line: divide (6.19) by g·h.
  - The introduction states the equivalence: "the fact that the first family has average root number 0 over every arithmetic progression is equivalent to the fact that the Liouville function λ … averages to zero over every arithmetic progression" (l. 96–99).
  - §7.6 adds that if the root-number results "were proven unconditionally for some more cases, then one of the harder conjectures (B1 or B2) would follow in a case in which it is not yet known" (l. 4031–4034).
  - So the converse is a formal equivalence. No paper I found proves the root-number side independently, by any method.
- **Conrad–Conrad–Helfgott** (math/0408153, read). They give the function-field analogue W = (local) · μ(f) (eq. 3.9, Remark 3.3).
  - Over κ[u], Pellet's formula μ(P) = (−1)^{deg P} χ(disc P) (Lemma 3.4) makes λ at polynomial values non-random.
  - The κ[u]-analogue of Chowla is false (App. B). They use this to build non-isotrivial families with M_E ≠ 1 and constant root number, hence elevated rank under the parity conjecture.

**Q2. Dokchitser–Dokchitser p-parity.**
- Annals 172 (2010), arXiv:math/0610290, Thm 1.4 = Thm 4.19 (read): **for every elliptic curve E/Q and every prime p, rk_p(E/Q) ≡ ord_{s=1} L(E,s) mod 2**. Equivalently, (−1)^{rk_p} = w(E/Q), where rk_p is the Z_p-corank of the p^∞-Selmer group.
  - There are no hypotheses beyond E/Q.
  - p = 2 is due to Monsky.
  - For odd p the proof goes through: an imaginary quadratic M₀ (BFH / MM / Waldspurger), Kolyvagin, the anticyclotomic tower, Cornut–Vatsal, and Tian–Zhang or Nekovář.
- Crelle 658 (2011), arXiv:0906.1815 (read):
  - Thm 1.2: over any number field K, finiteness of the 2- and 3-primary parts of Ш(E/K(E[2])) implies (−1)^{rk} = w.
  - Thm 1.3 is a local formula for w via BSD fudge factors.
  - p-parity is proved there only in special cases: 2-parity over quadratic extensions, p-isogeny for p = 2, 3, and Brauer-relation cases.

**Q3. Statistics of Selmer parity and root numbers in families.**
- **Quadratic twists: the parity is character-like.**
  - KMR Annals 2013 (arXiv:1111.2321, read), Thm A: the proportion of twists E^χ/K with odd 2-Selmer rank is (1 − δ(E/K))/2. Here δ is an explicit finite product of local factors.
  - δ = 0 whenever K has a real place, so it is ½ for K = Q (Monsky plus root numbers).
  - Proof mechanism: the parity of dim Sel₂(E^χ) "depends only on the restrictions of χ to the decomposition groups at places dividing 2Δ_E∞". It factors through a finite quotient.
  - Kane (arXiv:1009.1365, read), Lemma 1: the parity depends only on the class of b in (Z/D)*/squares, and exactly half the classes give even rank. Kane and Swinnerton-Dyer then get the full rank distribution through Legendre symbols among the prime factors of b. Swinnerton-Dyer's paper: read (cited) in Kane.
  - KMR Compositio 2014 (arXiv:1303.6507, read): Markov model, with a non-standard ordering.
  - **No Liouville function appears anywhere in these families.**
- **All curves by height.** Bhargava–Shankar (arXiv:1312.7859, read; 5-Selmer paper):
  - "no cancellation in the root numbers of elliptic curves has been established". They state that it is unknown whether Σ μ(−4A³−27B²) over height < X is o(X^{5/6}). The cubes are lost in the pdftotext output; the polynomial is the discriminant.
  - Their Thm 6 gets a family of density > 55.01% with root numbers equidistributed. It **sidesteps λ entirely**: they pair E with its −1 twist and impose congruence conditions that force w(E)w(E^{−1}) = −1.
  - They cite Helfgott for one-parameter families.
  - Helfgott App. C (read) agrees: averaging W over y² = x³+ax+b "seems to necessitate solving an open case of the parity problem".
- **Liouville-like (non-isotrivial, M_E ≠ 1) families with unconditional zero average.**
  - **Over Q (two-variable homogeneous Chowla): yes, for deg M_E ≤ 3, including irreducible cubic M_E.** Helfgott §7.7 (read) lists explicit examples with deg M_E ≤ 3 and deg B_E ≤ 6, e.g. M_E = 10x³ − 63x²y + 102xy² + y³ and M_E = (2x+7y)(x²+4xy+y²).
    - The input is Helfgott's own proof of B2 for cubic forms (parity-breaking à la Friedlander–Iwaniec / Heath-Brown).
    - The thesis (math/0305435, Thm 1.3′, read) gives rates, e.g. ≪ (log log N)⁵ log log log N / log N for irreducible cubic M_E.
    - Products of linear forms are also covered (Green–Tao–Ziegler: read (cited) in Helfgott §2.2 and in Teräväinen 2010.07924).
    - Also y² = x(x+a)(x+b) over (a,b) (Prop C.2, read).
  - **Over Z (one variable, deg M_E(t,1) ≥ 2): no.** Only deg M_E(t,1) = 1 is unconditional (thesis Thm 1.1′, read). Helfgott (l. 4025–4028) says B1 for degree ≥ 2 has "the same difficulty as proving the twin prime number conjecture".
  - Every one of these unconditional results was supplied by analytic number theory, never by Selmer theory.
- **Weaker "variation" results** (both signs occur infinitely often):
  - Desjardins, rational t (1610.07440, Thms 1.2, 1.3, read): conditional on Chowla / square-free, and unconditional when deg M_E ≤ 3 or M_E is a product of linear forms.
  - Desjardins, integer t (1810.12787, Thm 1.1, Cor 1.2, read): unconditional when deg M_E ≤ 1.
- **Non-zero averages occur only without multiplicative places**: Bettin–David–Delaunay (1612.03095), Chinis (1801.02283) and Helfgott App. B (read). Diao 2026 (2608.10702, read abstract and intro) treats isotrivial j = 0, 1728 families, so it is again not Liouville-like.

**Q4. Converse direction (arithmetic geometry ⟹ Chowla).**
- **Formally it exists:** Helfgott Props 7.15 / 7.16.
- **Substantively, nobody has used it.** I found no paper that derives a Chowla-type statement for λ from Selmer, Galois-cohomological or geometric input, and no paper that links Selmer parity to sieve parity or twin primes beyond Helfgott's root-number framing.
  - arXiv searches returned no hits: abs "Selmer" ∧ "Liouville"; "parity problem" ∧ "elliptic"; "root number" ∧ "Liouville".
  - Helfgott's thesis title is "Root numbers and the parity problem". It calls B1/B2 "the parity problem in its purest form" (l. 910–911) and notes B1(x(x+1)) is "roughly as hard as the Twin Prime Number conjecture" (l. 900).
- **The only place geometry/algebra produces λ-information at polynomial values is function fields** (Pellet's formula, CCH). There it produces **bias, not cancellation**.

---

## Source entries

1. **H. A. Helfgott, "On the behaviour of root numbers in families of elliptic curves", arXiv:math/0408141v3 (2009).** Read.
   - Abstract; §1–2; Thm 6.6 (l. 2318–2376); §6.1 heuristic (l. 1640–1704); Main Thms 1, 2 and Props 7.15, 7.16 (l. 3944–3990); §7.6–7.7 (l. 4025–4085); App. C (l. 5231–5470).
   - Hypotheses A1/A2 (square-free sieve) are known for irreducible factors of degree ≤ 3 (one variable) or ≤ 6 (two variables). The abc conjecture implies them in general (l. 289).
   - B2 is known for deg ≤ 2 (classical), deg 3 (Helfgott), and products of linear forms.
   - Caveat: the printed statement of Prop 7.16 omits the hypothesis "W has strong zero average over Q". The proof clearly uses it, so this is a typo.
   - Also: the generic-rank lower bound rank E(t) ≥ rank E(Q(T)) + ½(1 − W(E(t))(−1)^{rank}) holds under BSD (§1.1).
2. **H. A. Helfgott, "Root numbers and the parity problem", PhD thesis, arXiv:math/0305435 (2003).** Read: abstract; §1.6–1.7 (l. 864–1010).
   - Contains the conditional "white noise" theorem (Thm 1.7.2): W(E(t)) has zero autocorrelations, given B1(M_E(t)·M_E(t+k)) for all k ≠ 0. **This is the exact twin-prime-type correlation version of the equivalence.**
   - Also contains the explicit rates (Thms 1.1′, 1.3′).
3. **B. Conrad, K. Conrad, H. Helfgott, "Root numbers and ranks in positive characteristic", arXiv:math/0408153 (Adv. Math. 2005).** Read: intro; eq. (3.9); Remark 3.3; Lemma 3.4 (Pellet); App. A, B.
   - App. A: parity + density + square-free + Chowla conjectures together imply that every elevated-rank family over Q(T) is isotrivial.
4. **H. A. Helfgott, "On the square-free sieve", arXiv:math/0309109 (Acta Arith. 2004).** Downloaded; I read only the opening. It concerns hypotheses A1/A2, not λ.
5. **T. & V. Dokchitser, "On the Birch–Swinnerton-Dyer quotients modulo squares", Annals 172 (2010), arXiv:math/0610290.** Read: abstract, Conj 1.1–1.2, Thms 1.3–1.4, proof of Thm 4.19.
6. **T. & V. Dokchitser, "Root numbers and parity of ranks of elliptic curves", Crelle 658 (2011), arXiv:0906.1815.** Read: abstract, §1.
   - Related, not used further: "Regulator constants and the parity conjecture", Invent. 2009 (0709.2852, abstract read); "Notes on the parity conjecture" (1009.5389, downloaded); Cowland Kellock–V. Dokchitser handbook (2303.07883, grep only).
7. **Klagsbrun–Mazur–Rubin, "Disparity in Selmer ranks of quadratic twists", Annals 178 (2013), arXiv:1111.2321.** Read: abstract, intro, Thm A.
   - Same authors, "A Markov model for Selmer ranks in families of twists", Compositio 150 (2014), arXiv:1303.6507. Read: abstract, intro.
8. **D. Kane, "On the ranks of the 2-Selmer groups of twists of a given elliptic curve", ANT 7 (2013), arXiv:1009.1365.** Read: §1, Lemma 1, Thm 2.
   - Swinnerton-Dyer, "The effect of twisting on the 2-Selmer group" (Math. Proc. Camb. 2008): read (cited) in Kane. Not opened.
9. **Bhargava–Shankar, "The average size of the 5-Selmer group … is 6, and the average rank is less than 1", arXiv:1312.7859.** Read: intro (l. 160–190); §5 opening (l. 2132–2162).
   - The 2-Selmer average of 3 (Ann. Math. 2015) is read (cited) there.
   - Bhargava–Kane–Lenstra–Poonen–Rains (1304.3971, grep): the model posits parity equidistribution; it proves nothing about root numbers.
10. **J. Desjardins, arXiv:1610.07440 (rational t) and arXiv:1810.12787 (integer t).** Read: abstracts, Thms 1.1–1.3, Cor 1.2/1.4.
11. **Bettin–David–Delaunay, arXiv:1612.03095.** Read: intro.
    - **Chinis, arXiv:1801.02283.** Read: abstract.
    - **Y. Diao, arXiv:2608.10702 (Aug 2026).** Read: abstract, Thm 1.1 head.
12. **J. Teräväinen, "On the Liouville function at polynomial arguments", arXiv:2010.07924 (Amer. J. Math. 2024).** Read: abstract, Thm 2.12, and the remarks after it.
    - Sign changes of λ(P(n)) for products of linear factors, for reducible cubics, and for almost all P.
    - Thm 2.12(ii): λ(am² + bn^k) = v infinitely often for 1 ≤ a,b ≤ 100. With a = 27, b = 4, k = 3, this covers the discriminant shape 27m² + 4n³. That is sign information only, not mean zero (our observation).
    - The paper does not mention root numbers.
13. **Memory, unverified:**
    - Monsky 1996 (2-parity over Q).
    - Nekovář (p-parity, odd p, under hypotheses).
    - Tao 2016 and Tao–Teräväinen: logarithmically averaged two-point and odd-order Chowla.
    - Stickelberger: the parity of the number of irreducible factors of f mod p is given by (disc f / p). This is the Z-side shadow of Pellet's formula, and concerns f mod p, not λ(f(n)).
    - **Plausible but not found in print:** Tao's log-averaged result should give a log-averaged zero root-number average over Z for families with M_E(t,1) = t(t+1)-type. I did not find this stated.

---

## Statements we should not make

- **Not** "Helfgott proved root numbers behave like λ(P(t)) only on average." Thm 6.6 is a **pointwise identity** for all but finitely many t, with locally constant weights g and h. The hypotheses enter only when averaging.
- **Not** "Chowla ⟹ zero average root number" stated as one-way. Helfgott proves the **equivalence**, given the easier square-free sieve A1/A2 for B_E. Strong averages over all progressions or sectors are needed in both directions.
- **Not** "Dokchitser–Dokchitser proved the parity conjecture." They proved **p-parity for Selmer ranks over Q, for all p**, and parity for Mordell–Weil ranks only modulo Ш-finiteness (Crelle Thm 1.2, over number fields).
- **Not** "KMR / Kane / Swinnerton-Dyer establish Selmer-parity statistics in general families." All of these are **quadratic-twist (isotrivial)** families, where the parity factors through finitely many local classes. Over Q the disparity is 0 trivially.
- **Not** "the average root number over all elliptic curves is known to be 0." As of Bhargava–Shankar (2013) it was explicitly open. They obtain only a > 55% subfamily with equidistribution, via −1-twist pairing. I did not search for post-2013 improvements beyond the arXiv queries listed above.
- **Not** "zero average root number is known for a family with deg M_E(t,1) ≥ 2 over integer t." Over Q (two-variable forms), deg M_E = 3 is known, including irreducible cubics.
- **Not** "Selmer theory gives information on λ that sieves lack." No such result exists. Every Selmer-parity theorem is a local-to-global identity that reproduces the same product of local root numbers.
- **Not** "function-field Chowla holds." It fails (CCH App. B), and this is exactly what lets root numbers be constant there.

---

## Verdict: does M4 supply information a sieve lacks, and at which scale?

**No. M4 is an exact reformulation, not a new source of parity information (our analysis, built on the read sources).**

1. **The dictionary is exact.** Thm 6.6 plus Dokchitser Thm 1.4 give, for all but finitely many t:

   (−1)^{rk_{p^∞}Sel(E(t))} = W(E(t)) = g·h·λ(M_E(t)).

   **Twin-prime parity can be planted directly** (our analysis). The §7.7 recipe constructs E with M_E(x,y) = x² − y². Then the Selmer-parity statistics of that family over integer t, in all progressions, are equivalent (Prop 7.15) to Chowla for λ(t² − 1) = λ(t−1)λ(t+1).

2. **Arithmetic geometry does not evaluate the right-hand side.** Every known Selmer-parity result computes parity as a sum of local terms (Monsky, Kramer–Tunnell, Dokchitser regulator constants, KMR metabolic structures).
   - Summed over the primes p | M_E(t) of multiplicative reduction, those local terms **are** λ(M_E(t)) up to dull factors. The global cancellation of that product is exactly what is missing.
   - Selmer statistics succeed where the parameter enters through **characters**, as in quadratic twists. There the parity is periodic in the parameter, and λ never appears.
   - Bhargava-type counts control Selmer **sizes** (parity-blind averages). They avoid the root number entirely (the −1-twist trick).
   - The only setting where algebra controls λ at polynomial values is F_q[u] (Pellet). There it yields bias, not cancellation, and that is why CCH get constant root numbers.

3. **Scale.**
   - **Bulk average.** Helfgott's equivalence lives here. It is qualitative (o(1)) and needs every progression and sector. Unconditional cases come only from analytic NT: deg M_E ≤ 3 over Q, and deg 1 over Z, with log-power rates in the thesis. M4 supplies no bulk cancellation that sieves or analytic methods lack.
   - **Edge (individual t, short ranges, rates).** The identity is pointwise, but tautological: it trades λ(M_E(t)) for a Selmer parity that nobody can compute for an individual t except through the same local product. Correlations ("white noise", thesis Thm 1.7.2) need B1 for M_E(t)M_E(t+k), so they are no easier.
   - **Progressions.** These are built into the equivalence: strong zero average means every a + mZ, and the local factors g, h are locally constant. M4 converts "λ in progressions" into "root number in progressions" and back. Nothing is gained.

**Bottom line:** M4 gives a clean, citable equivalence: twin-prime-type Chowla ⟺ equidistribution of Selmer parity in an explicit non-isotrivial family. It gives no lever. A proof of the Selmer side by non-analytic means would be a new idea with no precedent in the literature. The one known "geometric" mechanism, the function-field Pellet formula, pushes the opposite way.
