# A15 — Selmer moments are parity-blind; Selmer statistics in non-isotrivial families

Literature round 2026-12-08, the follow-up to A14 (which is not redone here). I fetched sources from arXiv with curl, converted them with `pdftotext -layout`, and read or grepped the relevant passages. Line numbers refer to that output for the arXiv version named. Nobody outside this session has read this file.

Status marks:
- **read**: I opened the text and saw the statement myself.
- **read (cited)**: I saw the statement as a citation inside a source I opened, not in the primary source.
- **memory, unverified**: not checked against a source in this round.
- **our analysis**: an argument made here, with no source found.

**Corrections to the brief:**
- arXiv:1009.0204 is a physics paper (quantum point contacts).
- The Poonen–Rains model paper is **arXiv:1009.0287**, "Random maximal isotropic subspaces and Selmer groups" (JAMS 25, 2012; cited as [PR12] by others).
- "Self cup products and the theta characteristic torsor" is **arXiv:1104.2105**. It contains no moment or parity remark: it only proves the identity ⟨x,x⟩ = ⟨x,c_T⟩ that the model paper uses.
- Heath-Brown 1994 (Invent. 118) and Swinnerton-Dyer 2008 (Math. Proc. Camb. 145) are not on arXiv. Springer returned a bot challenge. **Neither was opened.** Everything said about them below is read (cited) or memory.

---

## Short answers

**Q1. Is the parity-blindness of Selmer moments in the literature? Yes. It is stated explicitly, as a proposition, in the model paper itself.**

- **Poonen–Rains, arXiv:1009.0287, Prop. 2.22 (l. 569–590), read.** X_{Sel_p} is the model random variable (Def. 2.9: Prob(X_{Sel_p} = d) = a_d). Fix a prime p and m ∈ Z≥0.
  - (a) "E(p^{m X_{Sel_p}}) = ∏_{i=1}^m (p^i + 1)."
  - (b) "Prob(X_{Sel_p} is even) = 1/2."
  - (c) "**If we condition on the event that X_{Sel_p} has a prescribed parity, the moments in (a) remain the same.** The same holds for the mth moment of p^{X_n} if m < n."
  - Proof of (c): "Substitute z = −p^m in Proposition 2.6(d)." The generating function there (l. 255–262) is Σ_d a_d z^d = ∏_{i≥0} (1 + p^{−i} z)/(1 + p^{−i}). It vanishes at z = −p^m.
  - **This is our observation exactly.** It holds for every prime p, not only p = 2, and also at finite level n (for m < n).
  - Translation (our analysis): our c_j is 2a_j with p = 2, and our C is 2c in their Prop 2.6(f). So Σ_j (−1)^j c_j x^j = 2 Σ_j a_j (−x)^j = C·(x; 1/2)_∞. Their z = −x.
  - Their (b) is the evaluation at z = −1. This matches our phrase "parity is the evaluation at x = −1".
- **Sawin–Wood, arXiv:2210.06279v2, after Lemma 6.9 (l. 2679–2686), read.** This is the Z_p-module form of the same fact, stated as a failure of uniqueness in the moment problem:
  > "Lemma 6.9 is almost sharp because, if we set M_N = |N||∧²(N)| = Sym²(N) then the moments are attained for two distinct measures µ: The probability distribution the quotient of R̂^n by the columns of a Haar random n×n skew-symmetric matrix converges as n → ∞ for n even to one measure, and as n → ∞ for n odd to a different measure, which both have the same moments Sym²(N). (See [CKL+15, Theorems 10 and 11] … and see [BKL+15, Theorems 3.9 and 3.11] for the limiting distributions in the case R̂ = Z_p.) So if we allow ε = 0 then M_N ≤ c|N||∧²(N)| are not necessarily well-behaved since the conclusion of Theorem 1.7 is not necessarily true."
  - The even and odd n are the rank-0 and rank-1 (parity) classes of the BKLPR alternating-matrix model (BKLPR Thm 1.10, l. 150–160, read).
  - So Sawin–Wood state that **Selmer-type moments do not determine the distribution: two measures, one per parity class, share them.**
  - They do not phrase this as "root numbers" or "parity".
- **Kane, arXiv:1009.1365v4, §5, read.** This is the cleanest statement that **moments plus parity** determine the law.
  - Lemma 19 (l. 1398–1445) proves the limit generating function agrees with F(x) "for x = −1 or x equals a power of 2". On x = −1 he writes: "For x = −1 the argument is similar but comes from the equidistribution of parity rather than expectation of size" (l. 1444–1445).
  - Lemma 20 (l. 1448–1451) is the uniqueness statement: "Suppose that G(x) = Σ β_n x^n … has infinite radius of convergence … β_n ∈ [0,1] … G(x) = F(x) for x equal to −1 or a power of 2 … β_0 = β_1 = 0. Then β_n = α_n for all n."
  - The proof is a Jensen zero count. It counts "the contributions from ρ = −1 and ρ = 2^j for j < k". **The zero at −1 is one of the inputs.**
  - Proposition 18 (l. 1015–1036) supplies both inputs. The moments come from character sums. Parity comes separately from Lemma 1, a local root-number / Kramer computation (l. 1036–1048).
  - **Our analysis:** this lemma is sharp in the sense that dropping x = −1 fails. C(x; 1/2)_∞ is entire, of order 0, vanishes at every 2^m, and is non-zero at −1, which is exactly the obstruction. **Moments determine the law on each parity class:** if the support is one parity class, G(−1) = ±G(1) is known, so Lemma 20 applies.
- **Heath-Brown 1994: not opened.**
  - Read (cited):
    - PR12 l. 41: "In [HB94], it was reconstructed from the moments of 2^{s(E)}."
    - Kane l. 132–150: HB "compute[s] the average sizes of moments of |S2(Eb)| and use[s] these to get at the ranks … uses some techniques from linear algebra to show that the moment bounds imply the correct densities of ranks".
    - Bortolussi (arXiv:2611.11432, eq. (1.4), l. 100–105) quotes HB's first moment separately in each class D ≡ b mod 8. His Remark 1.3 (l. 114–117) says: "the same bias is not present for the average 2-Selmer cardinality. To spot modulo 8 biases, one needs to look at the distribution of the 2-Selmer ranks [HB94]."
    - Wood (arXiv:1504.04391, l. 169–178) notes these moments are "too big" for Carleman (order p^{k²/2}) and cites HB94 as a precedent for tailor-made uniqueness.
  - Memory, unverified: HB works within fixed classes of n mod 8. There the root number of the congruent-number twist, and hence the Selmer parity, is constant, so his "distribution from moments" is really "distribution from moments on one parity class". This is consistent with PR 2.22(c) and Kane Lemma 20, but **I did not see it in HB94.**
- **Swinnerton-Dyer 2008: not opened.**
  - Read (cited) in Kane l. 69–73: "if, in addition, the class of b in ∏_{ν∈S} Q*_ν/(Q*_ν)² is fixed, then the analogous π_d(n) either converge to 2α_d for d even and 0 for d odd, or to 2α_d for d odd and 0 for d even."
  - That is, SD's theorem is the **parity-conditioned law**. The parity is fixed by local data at S.
- **BKLPR, arXiv:1304.3971, read.**
  - Theorem 5.10 (l. 958–980): the average of I_m(Z ∩ W) tends to q^{m(m+1)/2}.
  - Remark 5.13 (l. 991–994) identifies this with PR12 Prop 2.22(a).
  - l. 955–958: averages of I_m for all m are equivalent to all moments of #G.
  - Parity enters as a separate, geometric fact. Prop 4.5 (l. 641–650): OGr_n has two components, and "Z ∈ OGr_n^even ⟺ dim(Z ∩ W_k) is even". Prop 5.6 (l. 800–805): "OGr^even_n and OGr^odd_n are isomorphic … so the parity of rk(Z ∩ W) is equidistributed."
  - No remark that moments miss parity, but the model treats parity as an independent input.
- **Wood, "Random integral matrices and the Cohen–Lenstra heuristics", arXiv:1504.04391, read (grep plus intro).** No parity statement. That paper is about symmetric/sandpile and Cohen–Lenstra cokernels, not alternating ones.
- **Verdict on novelty: the observation is known.** Cite PR12 Prop 2.22(c) for the identity, Sawin–Wood (after Lemma 6.9) for the non-uniqueness of the moment problem, and Kane Lemmas 19–20 for "moments + the value at −1 determine the law". Our numerical check (k = 60 vs 61) is a check of PR12 Prop 2.22(c) at finite level. That matches PR's own "The same holds for the mth moment of p^{X_n} if m < n".

**Q2. Selmer statistics in one-parameter, non-isotrivial families.**

**Short answer.**
- **Sizes: yes, there are now results, but only orders of magnitude.**
  - Yu 2005: read (cited).
  - Koymans–Smith 2026: read.
  - Both treat y² = x(x−1)(x−u) and y² = x(x−b)(x−u) over integer u.
- **Parity: none.** I found no result controlling Selmer parity or root numbers in any non-isotrivial one-parameter family beyond Helfgott's equivalence (A14).

| Source | Family | Isotrivial? | What is controlled | Parity / root number |
|---|---|---|---|---|
| Heath-Brown 93/94; SD 08; Kane 13; KMR 13/14; Smith 2503.17619 (abstract read) | quadratic twists E^d | yes | full distribution of dim Sel₂ (Smith: 2^∞-Selmer corank 0/1 at 50% each) | yes: periodic in d (Q4) |
| Koymans–Pagano–Sofos, arXiv:2409.02080 (read: abstract, Thm 1.1) | P(t)·y² = (x−r₁)(x−r₂)(x−r₃), any n ≥ 1 | yes (twist by P(t)) | order of magnitude of Σ κ^{rk E(t)} | not discussed |
| Bortolussi, arXiv:2611.11432 (Nov 2026; read: §1) | y² = x³ − P(t)²x, random P of degree d, t ≤ X ≤ (log H)^δ | yes ("(isotrivial)", l. 30) | average 2^{s} = 3 on P(m) ≡ b mod 8, for 100% of P | rank statements only "assuming the parity conjecture" (l. 73); parity is by class mod 8 |
| Bhargava–Ho, arXiv:2207.03309 (read: Thms 1.1–1.3) | F₁, F₁(2), F₁(3), F₂: curves with marked points, 2–5 coefficients, ordered by height | no, but multi-parameter and "large" (congruence-defined at almost all p); not thin | average sizes/bounds of Sel₂, Sel₃ | none; no grep hit for parity or root number |
| Park–Phillips, arXiv:2504.01965 (abstract) | same F₁ | no (multi-parameter) | 100% positive rank | none |
| Bhargava–Elkies–Shnidman (read (cited) in Koymans–Smith l. 140) | y² = x³ + u | yes (sextic twists) | 3-isogeny Selmer | not checked |
| **Yu 2005** (read (cited) in Koymans–Smith l. 92–99, Ex. 7.3) | y² = x(x−1)(x−u), integer u | **no** | average #Sel₂ ≍ √(log H) (unbounded) | none |
| **Koymans–Smith, arXiv:2606.31649** (Jun 2026; read: §1, Thm 1.3, Exs. 7.2–7.4) | any geometric family whose ℓ-torsion is constant over L(u₁,…,u_n); includes **y² = x(x−b)(x−u)**, one parameter, I₂ at (u) and (u−b) (Table 3, l. 3820–3826) | **no** | Conjecture 1 (l. 129–137): Σ(#Sel_ℓ)^κ/#A ≍ (log H)^{β(κ)}; proved under constant ℓ-torsion (Thm 1.3, l. 173–176); explicit β for Ex. 7.3 (l. 3845–3852) | none; no grep hit for "pari", "root num", "isotriv" |

- **The decisive example (our analysis).** In Koymans–Smith Ex. 7.3 the multiplicative places of y² = x(x−b)(x−u) over Q(u) are (u) and (u−b). By Helfgott Thm 6.6 (A14), the root number is W(E(u)) = g·h·λ(u(u−b)) up to the dull Jacobi factor.
  - For b = 2 this is **λ(u)λ(u−2)**, the twin-prime Chowla correlation.
  - For Yu's b = 1 it is the two-point Chowla correlation λ(u)λ(u−1).
  - So the literature now has a non-isotrivial one-parameter family where **Selmer moments are controlled up to constants, and Selmer parity is, by A14, equivalent to the twin-prime Chowla problem.**
  - This instantiates Q1 concretely: the moment method works in this family precisely because it never sees parity.
  - Caveats:
    - These moment results are orders of magnitude (≍), obtained by ignoring the largest bad primes (Koymans–Smith l. 180–190). They are not exact moments.
    - Even exact moments would not see parity (PR12 2.22(c)).

**Q3. Is there a global (non-local-product) handle on Selmer parity, or a link from Selmer parity statistics to Chowla beyond Helfgott? No to both.**

- **The only "global" description I found:** Selmer parity records which component of the orthogonal Grassmannian the global Lagrangian lies in, relative to the local one.
  - BKLPR Prop 4.5(c) (l. 647–649), read: "two points Z, Z′ ∈ OGr_n(k) belong to the same component … if and only if dim(Z ∩ Z′) ≡ n (mod 2)".
  - KMR Annals Prop 2.4 / Cor 2.5 (l. 215–228), read: for three Lagrangians, ‖X∩Y‖ + ‖Y∩Z‖ + ‖X∩Z‖ ≡ ½‖V‖ mod 2.
  - Every use of this I saw compares the Selmer structure with a reference one that differs at finitely many places. KMR Thm 3.9 (l. 335–350), read: dim H¹_S − dim H¹_{S′} ≡ Σ_{v∈Σ_S∪Σ_{S′}} dim H¹_S(K_v)/(H¹_S(K_v) ∩ H¹_{S′}(K_v)) mod 2.
  - That is a **sum of local terms** again (Kramer, Monsky, Dokchitser: A14).
- **Our analysis.** In a non-isotrivial family the local conditions change at every prime of multiplicative reduction p | M_E(t). That is an unbounded set, with no finite reference, so the comparison reproduces ∏_{p | M_E(t)} (local term). That is λ(M_E(t)) up to dull factors: Helfgott's product.
- Searches for a link to Chowla or Liouville returned nothing new (arXiv API, 2026-12-08). Queries:
  - abs "Selmer" ∧ "Chowla"
  - abs "Selmer" ∧ "Liouville"
  - abs "Liouville" ∧ "root number"
  - abs "Selmer parity"
  - abs "Selmer" ∧ "moments" ∧ "parity"
  - abs "Selmer" ∧ "one-parameter" / "elliptic surface" / "non-isotrivial" / "marked point"
- The only root-number paper in the hits not already in A14 is **Chu–Desjardins, arXiv:2011.02386** (abstract read). It gives non-isotrivial families with **constant** root number on integer fibres, generalising Rizzo's W(y² = x³ + tx² − (t+3)x + 1) = −1 for all t ∈ Z. This concerns root numbers, not Selmer. It is the integer-fibre analogue of the "no-λ" cases (Bettin–David–Delaunay, A14). I did not check its M_E.

**Q4. Markov chains: does adding a prime change the Selmer parity by a locally determined amount? Yes. But the count that appears is not ω(n) mod 2. It is the number of prime factors in one Chebotarev class, and reciprocity turns its parity into a quadratic character. So the parity is periodic, and λ never appears.**

- **KMR Compositio, arXiv:1303.6507, Prop 7.1 (l. 962–990), read.** For q ∉ Σ with q ∤ d, let t(q) = dim locq(Sel(T, ω̄)).
  - (ii) If q ∈ P₁, then "rk(ω) = rk(ω̄) − 1 if t(q) = 1, rk(ω̄) + 1 if t(q) = 0". The **parity flips**.
  - (iii) If q ∈ P₂, the rank changes by −2, 0 or +2. The **parity is preserved**.
  - Lemma 5.9 (l. 820–827): q ∈ P₂ ⟺ Frob_q = 1 in Gal(K(T)/K), and q ∈ P₁ ⟺ Frob_q has order exactly p.
  - So whether q flips the parity is a **Frobenius (local) condition at q**.
- **KMR Annals, arXiv:1111.2321.**
  - Thm 4.11 (l. 536–540), read: "dim Sel(T,γ) − dim Sel(T,γ′) ≡ Σ_{v∈Σ} h_v(γ_v, γ′_v) + w(d) (mod 2)". Here w(d) is the number of prime factors of d in P₁ (Def. 5.8 in the Compositio paper; "width").
  - Proof of Prop 7.2 (l. 1022–1050), read: by Lemma 6.5(ii), χ_q(Δ) = −1 exactly for ramified q ∈ P₁. Hence "∏_{q∉Σ} χ_q(Δ) = (−1)^{|{q : q ∈ P₁ and q | d}|} = (−1)^{w(d)}". Then "Global class field theory shows that ∏_v χ_v(Δ) = 1".
  - So (−1)^{w(d)} = ∏_{v∈Σ} χ_v(Δ), and the parity of r(χ) "depends only on η(χ)", a finite set of local classes (l. 1072).
- **Kane, Lemma 1 proof (l. 1038–1046), read.** For full 2-torsion: "dim(S2(E_bd)) ≡ dim(S2(E)) (mod 2) if and only if (−1)^x χ_bd(−N) = 1 where x = ω(d)". Here d | D is the bad part, so the ω-term involves only the fixed finite set S. The dependence on b is through the character χ_bd.
- **Our analysis (the contrast with Helfgott).**
  - In a twist family, each new prime q | d contributes (Δ/q), a quadratic character of q. So the total contribution is a Jacobi symbol, and reciprocity collapses it.
  - In a non-isotrivial family, each prime of multiplicative reduction contributes −(−c₆/p) (Helfgott §6.1, A14). The extra **constant −1 per prime** is not a character of p, and its product is λ.
  - The Markov-chain mechanism therefore needs the per-prime sign to be a character. In exactly the families relevant to us it is not.
  - So the user's paraphrase "ω(n) mod 2 plus local data" is accurate only after the correction: (i) it is ω restricted to a Chebotarev set; (ii) that parity equals a character value. This is why these families never meet the parity problem.

---

## Source entries

1. **B. Poonen, E. Rains, "Random maximal isotropic subspaces and Selmer groups", arXiv:1009.0287v2 (JAMS 25 (2012)).** Read:
   - abstract and §1 (l. 1–160);
   - Prop 2.6 with proof (l. 241–330);
   - Def 2.9;
   - Prop 2.22 with proof (l. 567–590);
   - Example 4.17 (l. 998–1009: "The rest of Conjecture 1.1, concerning moments, is plausible given Proposition 2.22(a)").
2. **B. Poonen, E. Rains, "Self cup products and the theta characteristic torsor", arXiv:1104.2105.** Read: abstract and §1. No moment or parity content.
3. **Bhargava–Kane–Lenstra–Poonen–Rains, arXiv:1304.3971v2 (Camb. J. Math. 2015).** Read:
   - intro (l. 100–175);
   - Prop 4.5 and Cor 4.7 (l. 641–666);
   - Prop 5.6 (l. 797–805);
   - Thm 5.10 and Remarks 5.12–5.13 (l. 951–994).
4. **W. Sawin, M. M. Wood, "The moment problem for random objects in a category", arXiv:2210.06279v2.** Read:
   - §1.3 (l. 269–276: Selmer groups of congruent number curves [Hea94] among the problems that needed their own moment theorems);
   - Lemma 6.9 and the remark after it (l. 2669–2686).
5. **M. M. Wood, "Random integral matrices and the Cohen–Lenstra heuristics", arXiv:1504.04391.** Read: l. 165–178 and a grep. No parity content.
6. **D. Kane, arXiv:1009.1365v4 (ANT 7 (2013)).** Read: §1 (l. 25–190); Prop 18 (l. 1015–1046); Lemmas 19–20 with proofs (l. 1398–1520).
7. **Klagsbrun–Mazur–Rubin, arXiv:1111.2321v4 (Annals 2013).** Read: intro (l. 70–110); Prop 2.4 / Cor 2.5; Thm 3.9; Thm 4.11; Lemma 6.5; Prop 7.2; Thm 7.6.
   - **KMR, arXiv:1303.6507 (Compositio 2014).** Read: abstract; intro, Thm A (l. 60–100); Def 5.8; Lemma 5.9; Prop 7.1.
8. **G. Bortolussi, "Ranks of fibers in random elliptic surfaces", arXiv:2611.11432 (Nov 2026).** Read: §1 (l. 1–135) and references. This is a fresh preprint and not refereed.
9. **P. Koymans, A. Smith, "Tamagawa ratios and unbounded Selmer moments", arXiv:2606.31649 (Jun 2026).** Read: abstract; §1.1–1.2 (l. 30–190); Examples 7.2–7.4 (l. 3780–3870). This is a fresh preprint.
10. **Koymans–Pagano–Sofos, arXiv:2409.02080.** Read: abstract, Thm 1.1, grep.
    - **Bhargava–Ho, arXiv:2207.03309.** Read: Thms 1.1–1.3 (l. 39–110).
    - **Park–Phillips, arXiv:2504.01965.** Abstract only.
    - **A. Smith, arXiv:2503.17619.** Abstract only.
    - **Chu–Desjardins, arXiv:2011.02386.** Abstract only.
    - **Shankar–Shankar–Wang, arXiv:1904.13063.** Abstract only; all curves ordered by conductor, not one-parameter.
    - **Alpöge–Ho, arXiv:1807.03761.** Abstract only; integral points, using Selmer averages; no parity.
11. **Not opened:** Heath-Brown, Invent. 111 (1993) and 118 (1994); Swinnerton-Dyer, Math. Proc. Camb. 145 (2008); G. Yu (2005/2006). All are read (cited) only, as stated above.
12. **Memory, unverified:** HB94 works on fixed classes n mod 8 on which the parity is constant.

---

## Statements we should not make

- **Not** "we observed that Selmer moments do not see parity" as a new result. It is PR12 Prop 2.22(c), proved by the same substitution (z = −p^m in the generating function), for all p. Sawin–Wood state the corresponding non-uniqueness for the Z_p-model. Cite them.
- **Not** "Heath-Brown recovered the Selmer distribution from moments alone." PR12 words it that way, but:
  - Kane's uniqueness lemma uses x = −1 (parity) explicitly as a second input;
  - SD's theorem is the parity-conditioned law;
  - HB94 was not read here.
- **Not** "moments determine the distribution of Selmer ranks." They determine it only on a fixed parity class, or together with the parity bias (Kane Lemma 20, our reading). Mixtures of the two parity laws share all moments.
- **Not** "nothing is known about Selmer groups in non-isotrivial one-parameter families." Yu (y² = x(x−1)(x−u)) and Koymans–Smith Ex. 7.3 (y² = x(x−b)(x−u)) give orders of magnitude of moments. **What is unknown is the parity.**
- **Not** "Koymans–Smith / Bhargava–Ho / Bortolussi say something about root numbers." None of them does. Bortolussi assumes the parity conjecture for his rank statements.
- **Not** "in the Markov models the parity is ω(n) mod 2." It is w(d), the number of prime factors in one Frobenius class. By reciprocity, (−1)^{w(d)} is a product of finitely many local characters (KMR Prop 7.2). This is the opposite of λ.
- **Not** "Bhargava–Ho families are thin/one-parameter." They are multi-parameter "large" families.
- **Not** citing "Poonen–Rains, arXiv:1009.0204". The model paper is 1009.0287.

---

## Verdict

1. **Q1: known.** Parity-blindness of Selmer-size moments is explicit in Poonen–Rains (2012) Prop 2.22(c). The moment-problem consequence (two measures, one per parity class, with the same moments) is explicit in Sawin–Wood (2022/24) for the alternating Z_p-model. Kane's uniqueness theorem needs parity (x = −1) as an extra input. Our identity Σ(−1)^j c_j x^j = C(x; 1/2)_∞ is their generating function at z = −x. **Our observation is a correct rederivation, not a novelty.**
2. **Q2: sizes, yes; parity, no.** In non-isotrivial one-parameter families the literature controls Selmer moments only up to constants (Yu; Koymans–Smith 2026). Our analysis: Koymans–Smith Ex. 7.3 with b = 2 is a family whose root number is (by Helfgott, A14) λ(u)λ(u−2) up to locally constant factors. **Twin-prime Chowla and controlled Selmer moments therefore live side by side in one published family, and by (1) the second says nothing about the first.**
3. **Q3: no global handle.** Selmer parity is a Lagrangian-component invariant. Every known evaluation is a sum of local differences against a reference structure. In a non-isotrivial family this is Helfgott's product, i.e. λ. No paper beyond Helfgott links Selmer statistics to Chowla.
4. **Q4: confirmed, with a correction.** Adding a prime changes the parity by a Frobenius-determined amount: P₁ flips it, P₂ preserves it. Reciprocity makes the cumulative sign a character. This explains why twist families are tractable, and why the method cannot reach λ, where each prime contributes a constant −1 that is not a character.

**Bottom line for M4 (A14):** two independent obstructions now stand on read sources.
- Moments (geometry-of-numbers, Heath-Brown, Koymans–Smith) are provably blind to parity: PR12 2.22(c).
- Local-to-global parity formulas only reproduce λ.

A Selmer-theoretic route to twin-prime parity would need a statistic that evaluates the generating function at x = −1 without passing through local root numbers. No such statistic exists in the literature.
