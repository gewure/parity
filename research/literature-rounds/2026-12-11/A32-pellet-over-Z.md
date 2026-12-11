# A32: Where Pellet enters Sawin–Shusterman, what plays Murty–Vatwani's role, and whether "Pellet over ℤ" can exist

Literature round 2026-12-11. Task set by the parent session; programme direction is Reichardt's. Nobody outside this
session has read this report.

Labels. **Q** = quotation or close paraphrase of a text I opened (location given). **INF** = my inference, not in the
source. **OURS** = an argument made here, proved on paper by the writer of this report only and **read by nobody**
(it owes a `research/lean/STATUS.md` entry; see §6). **MEM** = from memory, not checked this round.

What I opened (full text, pdftotext of the arXiv versions, grepped and read in the stated sections):
- [SS22] W. Sawin, M. Shusterman, *On the Chowla and twin primes conjectures over F_q[T]*, arXiv:1808.04001v2
  (7 Sep 2019). Published Ann. of Math. (2) 196 (2022), no. 2, 457–506, DOI 10.4007/annals.2022.196.2.1 (Crossref,
  checked today). **Read: §1 in full (pp. 1–8); §2 Thm 2.1 statement, opening of proof, Cor 2.7 and proof (pp. 8–14);
  §3 in full (Lemmas 3.1, 3.2, Rem 3.3, pp. 15–16); §4 Props 4.1–4.3 statements and the start of the proof of 4.3,
  Thm 4.5 and proof, Cors 4.6–4.7 (pp. 17–23); §5 in full (Thm 5.1 statement, Prop 5.2, Cor 5.3 with proof, pp. 24–26);
  §6 in full (Cor 6.1 with proof, Prop 6.2 statement, Thm 6.3 with proof, pp. 27–31). Appendix A: grep only (Vaughan,
  Type I/II, Kℓ₂, monodromy SL₂, Deligne).** Page numbers are those of the arXiv PDF; I did not compare with the Annals
  version.
- [SS22b] W. Sawin, M. Shusterman, *Möbius cancellation on polynomial sequences and the quadratic Bateman–Horn
  conjecture over function fields*, arXiv:2008.09905v1. Published Invent. Math. 229 (2022), no. 2, 751–927,
  DOI 10.1007/s00222-022-01115-y (Crossref, checked today). **Read: §1.1–1.3 (pp. 1–7), the paragraph before Thm 1.10
  (p. 11), §4.1.2 opening, Cor 4.11 and its proof (pp. 66–67).**
- Earlier in this repository (not re-opened): A11 (`literature-rounds/2026-12-08/A11-char-p-mechanism.md`) read
  Conrad 2005, B. Conrad–K. Conrad, Kowalski's Bourbaki exposé 1193, Afshar arXiv:2001.05641, Keating–Rudnick. I rely
  on A11's quotations of those and mark them "(per A11)".
- Abstract only, today: Afshar arXiv:2001.05641 (metadata re-checked), Borger arXiv:0906.3146 (metadata),
  Fouvry–Shparlinski–Xi arXiv:2610.28822 (20 Oct 2026, abstract).
- Bibliographic data only (Crossref, today): Swan, Pacific J. Math. 12 (1962) 1099–1106, DOI 10.2140/pjm.1962.12.1099;
  Murty–Vatwani, J. Number Theory 180 (2017) 643–659, DOI 10.1016/j.jnt.2017.05.011; Conrad, in *Number Fields and
  Function Fields — Two Parallel Worlds*, Progr. Math. 239 (2005) 71–85, DOI 10.1007/0-8176-4447-4_5;
  Mauduit–Rivat, Ann. of Math. 171 (2010) 1591–1646, DOI 10.4007/annals.2010.171.1591.

Numbers. The only computed figures below (the levels 0.4934 and 0.5066 and the check of the constant 685090) come from
the one-line computation recorded in §7, from SS22's ω in (6.27). Everything else is quoted.

---

## Short answers

1. **The integer-side "missing input" in SS22 is Murty–Vatwani's, not Friedlander–Iwaniec's (B).** The twin theorem
   (Thm 6.3, p. 30) is a hyperbola split of Λ(f)Λ(f+a) = −Σ_k k Σ_{M|f, deg M=k} μ(M)Λ(f+a). Small M (deg M ≤ d/(2−ω))
   uses **primes in progressions** to level 1/(2−ω) ≈ 0.5066 (Cor 5.3). Large M uses **Cor 6.1 with n = 1**:
   Σ_{g∈M_k} Λ(a+gN)μ(g) ≪ q^{k(1−β(1−α)/2p)} for every fixed N with deg N ≤ αk, α = 1−ω. That is twisted Λ·μ in the
   progression "≡ a mod N" to level (1−ω)/(2−ω) ≈ 0.4934, **for each modulus individually with a power saving**, not
   on average over moduli. The two levels add up to exactly 1. So it is MV's mechanism, used directly rather than through
   a Bombieri-type average, and with no sieve and no fundamental lemma. There is no bilinear condition (B) anywhere in
   the twin chain. Bilinear (Type I/II) sums appear only inside the Fouvry–Michel analogue (Thm 5.1, Appendix A), whose
   integer version is unconditional (Fouvry–Michel 1998, as SS22 and SS22b p. 6 say).
   - Level statement for μ: yes. Thm 1.7 (p. 5) gives μ in APs to level 1−η (deg M ≤ (1−η)·deg f) for
     q > p²e²(2/η−1)². The general form is Thm 4.5 (p. 22): Σ_{g∈M_d} Π_i μ(a_i+gM_i) ≪ q^{d(1−β/p)} whenever
     d ≥ ε·deg M_i and d ≥ δ·deg a_i. These are k-point Möbius correlations of linear forms with moduli up to
     (1/ε)·(length).
   - How it enters: Cor 6.1 is itself proved by a second hyperbola split of Λ(a+gM) at z = (d+m)/2 (p. 27). This turns
     it into Thm 4.5 with n = 1 (μ in a progression mod B·M, the small-divisor range) and n = 2 (μ((a+LM)/C + hM)·μ(L+hC),
     a **two-point** Möbius correlation of linear forms in progressions, the large-divisor range). The parity break is
     used a second time inside Cor 5.3: the middle range of the primes-in-APs proof is Thm 4.5 with n = 1 (pp. 25–26).
2. **Pellet enters at exactly one place, Lemma 3.2 (pp. 15–16).** μ(a+gM) = S·χ(w+g), with χ a real character mod
   E = rad(D)/gcd(M, rad D), D = M²(g′+(a/M)′), and S, w, χ depending only on (a, M, g′). The derivative enters through
   Disc = ±Res(f, f′) (eq. 3.8). On a fibre g = r + s^p (Prop 4.3, eq. 4.9), g′ = r′ is fixed, so every factor
   μ(a_i+gM_i) becomes a shifted Dirichlet character in s with a modulus fixed on the fibre. That is the
   shift-invariance: the moduli of μ(f) and μ(f+a) are both functions of the common derivative. What Pellet converts the
   problem into is short sums of a single non-principal Dirichlet character: length q^{d/p}, conductor of degree ≍ d.
   These lie below the Burgess range. Prop 4.1 (derivative classes equidistributed mod M) and Prop 4.2 (few g with
   a+gM = λAB²) make the product character non-principal for most fibres.
   - The large-q input is **Deligne's Weil II applied to a character sheaf, with a vanishing-cycles computation**
     (Thm 2.1, Cor 2.7): |Σ_{deg h<t} χ(f+h)| ≤ (q^{1/2}+1)·C(m−1, t)·q^{t/2}. This beats the trivial bound q^t only when
     q ≳ (e·m/t)², and t/m ≈ 1/p on the Pellet fibres. That is where q > p²·const comes from (Remark 1.5).
   - It is **not** Katz-type equidistribution or monodromy and not the q → ∞ limit (q is fixed, deg → ∞). Monodromy
     (Kℓ₂, SL₂) appears only in Appendix A, for Thm 5.1, which holds for every odd q.
3. **Integer analogues in the literature.**
   - The explicit statements I know of say there is no integer counterpart for the Möbius formula: Conrad 2005 §4 and
     Kowalski, Bourbaki 1193 §§4–5 (per A11).
   - Afshar's number-field "Proto-Pellet" includes ℤ, but its polynomials are built from the factorisation (per A11:
     tautological for analysis).
   - Stickelberger (number fields: (d_K/p) = (−1)^{n−g} for p unramified; sign d_K = (−1)^{r₂}) and Swan
     (characteristic 2) are the same Galois-sign theorem as Pellet, but for a **fixed** field at **varying** primes.
     Over ℤ they compute the parity of the factorisation of a polynomial modulo a prime, never of an integer n.
   - Buium's p-derivations and Borger's Λ-rings supply "derivative-like" or "Frobenius-like" structure one prime at a
     time. I found no paper that builds a Pellet formula from them, and the repository's Lean file proves the
     elementary obstructions (no additive Leibniz map on ℤ; δ_p is not additive).
   - The newest related item, Fouvry–Shparlinski–Xi 2026 (abstract only), uses Stickelberger over the prime fields F_p
     with p → ∞. That is still function-field Möbius.
   - What fails over ℤ: there is no constant field whose Frobenius permutes the prime factors of n.
4. **Inference.**
   - (a) For SS's mechanism to reach MV's twisted hypothesis at level ≥ 1/2, an integer "Pellet-type" statement must
     supply two things. (i) A family of **fibres**, compatible with progressions to level ≥ 1/2, on which μ(n) **and**
     μ(n+2) are simultaneously shifted Dirichlet characters of the fibre parameter, with fixed moduli. (ii) Fibres
     long enough relative to the conductor that the resulting shifted character sums can be bounded. Over ℤ that means
     length ≥ conductor^{1/4+δ} (Burgess). SS22 p. 4: the exponent 1/4 "has not yet been improved (even
     conditionally)". (§5.1 makes this precise.)
   - (b) Three exact no-go statements, OURS, read by nobody, all elementary:
     - **Fibres respecting addition are progressions.** A fixed-modulus Pellet identity μ(r+sd) = S·χ(w+s) on a
       progression fails as soon as the progression is longer than a polylog of dE: the zero set of μ (p² | n) is not
       the zero set of any χ, because over ℤ no fixed modulus detects p² | n the way gcd(f, f′) does.
     - **No multiplicative encoding of the odd integers into an integral domain** turns the shift n ↦ n+2 into a
       constant translation, except the canonical map n ↦ n·1. So Stickelberger/Pellet cannot be imported through any
       such encoding.
     - (The existing Lean theorem) no nonzero additive Leibniz map ℤ → ℤ.
   - What these leave open is (§5.3) a **multiplicative encoding φ of ℤ into F_q[T] that sends primes to irreducibles
     and turns +2 into a translation by ker(d/dT) = F_q[T^p]**. Nothing excludes it, but by the zero-set argument it
     would have to be very far from additive. For squarefree n only, the relaxed "λ is locally a character on
     progressions" is the repository's J1′ (relaxed), refuted at accessible scale (T14) and asymptotically the
     Siegel-zero scenario.
   - Stickelberger's sign of d_K (the archimedean case, complex conjugation) and the splitting law at p are relevant to
     μ(n) only through such an encoding. On their own they say nothing about μ(n).

---

## 1. The logical chain of SS22, precisely (Q unless marked)

### 1.1 Statements used in the twin theorem
- **Thm 6.3** (p. 30). For p odd and q a power of p with q > 685090p², there is λ > 0 such that for d > ℓ and a ∈ M_ℓ,
  Σ_{f∈M_d} Λ(f)Λ(f+a) = 𝔖_q(a)q^d + O(q^{(1−λ)d}). (M_d = monic polynomials of degree d.)
- **Proof of Thm 6.3** (pp. 30–31). Use (5.7), Λ(f) = −Σ_k k Σ_{AB=f, deg A=k} μ(A), to write the sum as
  −Σ_{k=0}^d k Σ_{M∈M_k} μ(M) Σ_{N∈M_{d−k}} Λ(a+NM) (6.19). Then:
  - "The appearance of the factor μ(M) allows us to consider only squarefree M, so by Corollary 5.3, the contribution of
    the range 0 ≤ k ≤ d/(2−ω) is" the singular-series main term (6.20). That main term is evaluated by Prop 6.2, the
    analogue of Goldston–Yıldırım's Lemma 2.1 (p. 28).
  - "In the other range, we need to prove a power savings bound for Σ_{k>d/(2−ω)} k Σ_{N∈M_{d−k}} Σ_{M∈M_k} Λ(a+MN)μ(M)
    and this is done by applying Corollary 6.1 to the innermost sum with n = 1, ε̃ = ∞, δ̃ = ∞, α = 1−ω > (d−k)/k"
    (6.22–6.23).
  - ω = (103 − √(30803/3))/64 = 0.0261… (6.27), which balances the q-conditions of Cor 6.1 and Cor 5.3 (6.24–6.26).
- **Cor 5.3** (p. 25). For 0 < ω < 1/32 and q > p²e²(1+50/(1−32ω))²: for squarefree M ∈ M_m, d ≥ (1−ω)m and (a, M) = 1,
  Σ_{g∈M_d} Λ(a+gM) = q^{d+m}/φ(M) + (power saving). That is, primes in APs mod M with deg M ≤ (deg f)/(2−ω).
- **Cor 6.1** (p. 27). Under a q-condition, for m ≤ αd, M ∈ M_m, a ∈ M_k (k < m+d), and pairs (a_i, M_i):
  Σ_{g∈M_d} Λ(a+gM) Π_{i=1}^n μ(a_i+gM_i) ≪ |M_d|^{1−β(1−α)/2p}.
  In Thm 6.3 it is used with n = 1, (a₁, M₁) = (0, 1), so the product is μ(g).

### 1.2 Reading Cor 6.1 (n = 1) as Murty–Vatwani's hypothesis (INF, checked against the text above)
- Put N := the fixed cofactor (deg N = d−k) and n := gN, with g running over M_k. The sum Σ_g Λ(a+gN)μ(g) is
  Σ_{n ≡ 0 (N)} Λ(n+a)μ(n/N), over n of degree d.
- For squarefree n, μ(n/N) = μ(N)μ(n). So up to the sign μ(N) and the non-squarefree terms, this is the sum of
  Λ(n+a)μ(n) over the progression n ≡ 0 mod N. That is exactly the single residue class n ≡ −h mod e that Murty–Vatwani
  say suffices (MV17 p. 647, as recorded in A31 §2.5), with the roles of n and n+h relabelled.
- **Level, in degrees.** deg N ≤ αk with α = 1−ω, and deg n = d = k + deg N. So deg N/deg n ≤ α/(1+α) = (1−ω)/(2−ω)
  ≈ 0.4934 (§7). The prime level in Cor 5.3 is 1/(2−ω) ≈ 0.5066. The sum is exactly 1, because the split point
  k = d/(2−ω) is shared.
- **Stronger than MV's form in two respects.** It holds for each modulus individually (a "pointwise EH"), and the
  saving is a power, not a log-power. (MV's EH_{μ_h} is an average over q ≤ x^{1−θ} of the maximal deviation.) Because
  both estimates are pointwise with power savings and the two ranges are complementary, SS need no ε of overlap: no
  strict "θ + θ′ > 1", and no sieve.
- So the integer-side analogue of what SS prove is: **EH-type for Λ to level > 1/2 at individual moduli, together with
  pointwise twisted EH for Λ(n+2)μ(n) to the complementary level just below 1/2.**
  - The first half is not known over ℤ even under GRH. SS22 (1.13): GRH gives level 1/2. Kowalski Rem 1.4(2), per A11:
    level 3/4 for individual APs is unknown even under GRH.
  - The second half is completely open over ℤ: A31 §3.2 gives the structural reason no BV-type theorem exists for it.

### 1.3 How Cor 6.1 is proved: the parity break is "Möbius level close to 1" plus "two-point Chowla for linear forms in progressions"
- **Proof of Cor 6.1** (pp. 27–28). Set z = (d+m)/2 and split Λ(a+gM) via (5.7) into a small-divisor sum over B | a+gM
  (deg B ≤ z) and a large-divisor sum over C | a+gM (deg C ≤ d+m−z−1).
  - B-range: write g = N + hB with h ∈ M_{d−b}. This gives Σ_B μ(B) Σ_h Π_i μ(a_i + NM_i + hBM_i) (6.4), and "we can
    apply Theorem 4.5 to the innermost sum". With n = 1 and M₁ = 1 this is **μ in a progression modulo B**, of length
    q^{d−b} with deg B up to ≈ (d+m)/2: Möbius at level close to 1.
  - C-range: g = L + hC. The innermost sum is Σ_h μ((a+LM)/C + hM)·Π_i μ(a_i + LM_i + hCM_i) (p. 28). For n = 1 it is
    a **two-point product of μ at two linear forms in h with moduli M and C**, again bounded by Thm 4.5.
- **Thm 4.5** (p. 22). Σ_{g∈M_d} Π_{i=1}^n μ(a_i+gM_i) ≪ |M_d|^{1−β/p}, for q > (pne/min{ε/(ε+2), εδ/(ε+δ)})^{2/(1−2β)},
  d ≥ max{ε m_i, δ k_i}, and a_i/M_i distinct. It reduces to **Prop 4.3** (distinct derivatives (a_i/M_i)′) by splitting
  g modulo an auxiliary prime P of degree o(d) (pp. 22).
- **Integer translation of what is needed** (INF). For the integer analogue of Cor 6.1 one would need:
  - (i) Σ_{n ≡ c (bN), n ≤ x} μ(n) = o(x/(bN)) for bN up to x^{1−ω}, with the weights μ(b) (Möbius EH to level
    ≈ 1, at least on average over b);
  - (ii) Σ_{m ≤ x/(cN), m ≡ ℓ (N)} μ(m)μ(cm−2) = o(x/(cN)) uniformly for c ≤ √x, N ≤ x^{1/2−ω}: two-point Chowla for
    the linear forms m and cm−2, in progressions, at lengths down to x^{ω}.
  - Both are far beyond current integer technology. (ii) is a fixed-shift two-point correlation, so it is parity-hard.
    (i) goes beyond GRH (level 1/2).

### 1.4 What is *not* in the chain
- No bilinear condition (B) of Friedlander–Iwaniec type for the sequence f+a. Vaughan's identity and Type I/II sums occur
  only in Appendix A, in the proof of Thm 5.1 (Σ μ(g)ψ(ḡ), "inverse additive characters"), which feeds Cor 5.3.
- SS22b p. 6, on SS22: "in [SS19] the third range did not present substantial difficulties, because a similar problem
  has already been handled by Fouvry–Michel over Z." So the bilinear part of SS22 has an integer counterpart. The
  parity part (Thm 4.5) does not.
- INF: In FI language, SS do not verify (B) for the twins. They make the "Type II" problem disappear: on Pellet fibres
  μ is linear-algebraic (a character), so correlations of μ at linear forms reduce to one-variable character sums.

---

## 2. Where Pellet and the derivative are used, and what they convert the problem into (Q unless marked)

### 2.1 The one use
- **Lemma 3.2** (pp. 15–16). For k ≠ d+m, M ∈ M_m, g ∈ M_d and a ∈ M_k coprime to M, set D = M²(g + a/M)′,
  E = rad(D)/gcd(M, rad D) and E₁ = rad₁(D)/gcd(M, rad₁ D). Then μ(a+gM) = S·χ(w+g), where w = w_{a,M,g′},
  χ = χ_{a,M,g′} is a real character mod E with conductor E₁, and S = S_{d,a,M,g′} ∈ {0, ±1}, with S = 0 iff D = 0.
- **Proof.**
  - "Pellet's formula (see [Con05, Lemma 4.1]) gives μ(a+gM) = (−1)^{d(a+gM)} ψ(Disc(a+gM))" (3.7).
  - Then ψ(Res(a+gM, a′+g′M+gM′)) (3.8).
  - Lemma 3.1 turns ψ of a resultant into a Jacobi symbol. Two applications of quadratic reciprocity and CRT give the
    character (3.9–3.13).
  - ψ is the quadratic character of F_q^×, so p must be odd. Remark 1.10: characteristic 2 is open.
- **Lemma 3.1** (p. 15): (f/g) = ψ(a_n)^{max(d(f),0)}·ψ(Res(g, f)), proved through Frobenius on a root θ of g.
- **Intro** (pp. 3–4): μ(r+s^p) "essentially equals χ_{D_r}(s+c_r)". The mechanism is "the connection between the parity
  of the number of prime factors of a squarefree f ∈ F_q[T], and the sign (inside the symmetric group) of the Frobenius
  automorphism acting on the roots of f … In characteristic p, the derivative of f = r+s^p is equal to the derivative of
  r." Also (p. 6): "we view F_q[T] as a rank p lattice over its subring F_q[T^p]. Restricting the Möbius function to any
  line in this lattice gives a Dirichlet character whose modulus varies with the line."

### 2.2 What it converts the problem into
- **Prop 4.3** (p. 18 ff.). Call g₁, g₂ equivalent if g₁′ = g₂′. With R a set of representatives, g = r + s^p with
  deg s < d/p (4.9). By Lemma 3.2 the sum becomes Σ_r Π_i S_r^{(i)} Σ_s Π_i χ_r^{(i)}(w_r^{(i)} + s^p) (4.10).
  - The s^p are "extracted" to s (cf. (4.11): p-th roots exist modulo squarefree moduli in characteristic p).
  - The product of characters with almost coprime moduli is one character to modulus Π E^{(i)}.
  - Prop 4.1 (derivatives equidistributed mod M) and Prop 4.2 (principal-character cases a+gM = λAB² are rare) control
    the bad fibres.
- So the result is a **short sum of one shifted Dirichlet character**: length q^{d/p}, modulus degree ≍ d+2m. The
  exponent η ≈ 1/p is far below Burgess's 1/4.
- **Thm 2.1** (p. 8). For squarefree g ∈ M_m, a nontrivial χ mod g and t ≤ m:
  |Σ_{deg h<t, (f+h,g)=1} χ(f+h)| ≤ (q^{1/2}+1)·C(m−1, t)·q^{t/2}.
  The proof uses the character sheaf L_χ from the Lang isogeny on the torus of units mod g, and Rπ_* j_! L_χ on
  P^t × A². The stalk computation (Lemma 2.3) and SNC away from a bad locus (Lemmas 2.4–2.5) make the vanishing cycles
  vanish, so cohomology is concentrated in degrees t, t+1. "By Deligne's theorem, the absolute values of the
  eigenvalues of Frobenius on the i-th cohomology group are at most q^{i/2}" (p. 13).
- **Cor 2.7** (p. 13). For q ≥ (e/η)^{2/(1−2β)}, a nonprincipal χ mod squarefree g and t ≥ η·deg g:
  Σ_{deg h<t} χ(f+h) ≪ q^{(1−β)t}.
- **The large-q mechanism** (INF from (2.26)–(2.31)). The Betti number C(m−1, t) ≈ (em/t)^t must be beaten by
  q^{t/2}. With t/m ≈ 1/p on Pellet fibres this needs q ≳ (ep)², which is Remark 1.5: "The relation between Möbius and
  multiplicative characters is less powerful the larger p is … our geometric character sum bounds become stronger as q
  grows. Thus … we need q to be sufficiently large with respect to p."

### 2.3 Which ingredient is which
| ingredient | where | role | large q? |
|---|---|---|---|
| Pellet: μ(f) = (−1)^{deg f}ψ(Disc f) | L3.2, (3.7) | μ becomes a quadratic character of an algebraic invariant | no (any odd q) |
| derivative fixed on fibres g = r + s^p | P4.3, (4.9) | **shift-invariance**: all μ(a_i+gM_i) become characters with moduli fixed on the fibre; the shift a enters only through the fixed a′ | no; uses characteristic p (Frobenius is additive) |
| derivative classes equidistributed; few square values | P4.1, P4.2 | product character non-principal on most fibres | no |
| vanishing cycles + Deligne (Weil II) | T2.1, C2.7 | short character sums below Burgess | **yes**: q > (e/η)², η ≈ 1/p |
| Fouvry–Michel analogue (Vaughan, Kℓ₂, monodromy SL₂, Deligne) | T5.1, App. A | Λ in APs beyond 1/2 (with Thm 4.5) | no ("fix an odd prime power q") |
| hyperbola splits Λ = −1 ∗ (μ·deg) | (5.7), C5.3, C6.1, T6.3 | reduce Λ·Λ to μ-correlations and Λ in APs | no |
- **INF.** There is no Katz-type equidistribution (q → ∞ with degree fixed) in SS22. The deg → ∞ limit with q fixed is
  the integer-like regime. The large-q condition buys only "Betti numbers ≤ q^{1/2·(…)}" for character sheaves on the
  Pellet fibres.
- SS22b (Invent.) has the same architecture, with nonlinear W(s): Pellet on fixed-derivative subsums (p. 5; Cor 4.11
  pp. 66–67: "Using the Leibniz derivative product rule, the chain rule, and the fact that derivatives of p-th powers
  vanish"). Vanishing cycles no longer suffice (p. 6); they use quantitative Hilbert irreducibility (Cohen;
  Bary-Soroker–Entin) and new short trace-function sums (Thm 1.10).
  - p. 11: "Over the integers, bounds for short sums of trace functions are in general not available beyond the
    Pólya–Vinogradov range X ≥ |g|^{1/2}."
  - p. 3: the inseparable F ∈ F_q[u][T^p] are "a family of polynomials that does not have a counterpart over Z".

---

## 3. Integer analogues in the literature: what is known, what fails, why

### 3.1 Explicit statements that ℤ lacks the formula (per A11, which opened them)
- Conrad 2005, §4 before Lemma 4.1: "In both Z and κ[u], the definition of the Möbius function is useless for effective
  computations. But unlike the case over Z, there is another formula for the Möbius function in κ[u], and this does not
  require factoring." Remark 4.2 names Stickelberger as the nearest ℤ-statement.
- Kowalski, Bourbaki 1193, §5: the algebraic expression of μ via multiplicative characters is "the most fundamental
  input … and that which explains the difference with the case of integers". §4 end: the escaping steps are the Möbius
  formula and Deligne's RH.
- The repository's do-not-claim list (KNOWLEDGE §0b) already restricts us to "no known formula for λ(n) that avoids
  factoring", never "Pellet has no integer analogue" in absolute terms. This report keeps to that. The no-go statements
  of §5 are about specific shapes, not about all conceivable formulas.

### 3.2 Number-field "Pellet": Stickelberger, Swan, Afshar
- **Stickelberger** (1897; JFM 29.0172.03, not opened, per the map's refs):
  - for a number field K of degree n and p unramified with g prime factors, (d_K/p) = (−1)^{n−g} (per A11, Conrad
    Rem 4.2);
  - MEM: sign d_K = (−1)^{r₂}, and d_K ≡ 0, 1 mod 4.
  - INF: both are the statement "the sign of a Frobenius element in S_n is the quadratic character of the
    discriminant". At a finite unramified p the Frobenius has g cycles. At ∞ complex conjugation has r₂ transpositions.
    Pellet is the same theorem for the étale algebra F_q[T]/(f) over F_q, whose Frobenius has #(prime factors of f)
    cycles.
  - The variable is the **prime** (or the place), for a **fixed** field. In F_q[T] there is one fixed Frobenius (of the
    constant field) and the polynomial f varies. Over ℤ there is no constant field, so the roles cannot be exchanged.
- **Swan 1962** (bibliographic data only): the characteristic-2 version, via a lift to the Witt vectors (per A11:
  B. Conrad–K. Conrad §2, "an easy extension of Stickelberger's congruence modulo 4").
- **Afshar** arXiv:2001.05641 (abstract re-read today; body per A11). Abstract: an analogous "Proto-Pellet's Formula"
  "for a number field (including the usual Möbius function on the integers)". Per A11 the auxiliary polynomials are
  chosen prime by prime from the factorisation of the ideal, so the formula is exact but needs the factorisation.
- **Fouvry–Shparlinski–Xi**, arXiv:2610.28822 (abstract only). Möbius over F_p(X) with coefficients in short intervals
  below p^{1/2}: "A classical result of L. Stickelberger (1898) reduces this question to bounding character sums with
  polynomial discriminants", plus Burgess-type methods "with non-linear shifts à la carte". INF: this is the prime-field
  (q = p → ∞, fixed degree) regime, which SS22 cannot reach. It still concerns μ of polynomials, not μ(n). Worth a full
  reading in a later round, because its analytic side (Burgess over ℤ/p) is the most integer-like part of the
  function-field story.

### 3.3 Arithmetic derivatives and 𝔽₁
- Repository, `Parity/Derivations.lean` (Lean, builds per the map):
  - `leibniz_additive_eq_zero`: every additive Leibniz map ℤ → ℤ is zero;
  - Buium's δ_p obeys an exact twisted product rule (`buium_product`) but is not additive (`buium_add`);
  - for p = 2 the shift by 2 changes δ₂ by −2n−1 (`buium_two_shift`).
- `explore/candidates/arithmetic-geometry.md`, Idea 2 (OURS, numerics only): for odd squarefree n and any Leibniz map D
  with D(p) a non-residue mod every p | n, λ(n) = (−1)^{k(k−1)/2}(D(n)/n), where k = #{p | n : p ≡ 3 mod 4}. The natural
  Leibniz maps on ℤ (p′ = 1; Buium δ_p(p) ≡ 1 mod p) give squares, hence only the reciprocity sign. Idea 5: the 𝔽₁
  dichotomy (monoid geometries see λ but not +2; Λ-ring geometries see +2 but have ψ_p = id on ℤ). Both are marked
  there with MEM inputs to be read (Borger 0906.3146, Connes–Consani).
- Literature: I found no paper that builds a Pellet-type formula for μ(n) from Buium's p-derivations, Borger's Λ-rings,
  or Connes–Consani. A11's search found none either. This is a negative search result, not a proof of absence.
- MEM, standard: Frobenius–Zolotarev, (a/n) = sign of x ↦ ax on ℤ/n for odd n. This is the one integer setting where a
  Jacobi symbol *is* the sign of a permutation. It gives (a/n), a character in a, not μ(n). Getting μ(n) from it needs a
  common non-residue for all p | n, which is Idea 2 again.

### 3.4 Why it fails, in one sentence (INF)
In F_q[T] the prime factors of f are the orbits of a single Frobenius (that of F_q) on the roots of f. Pellet reads the
parity of the number of orbits off one quadratic character. The derivative, being F_q[T^p]-linear, keeps the
discriminant's modulus fixed along additive cosets. Over ℤ the residue fields F_p of the prime factors share no common
Frobenius, and the only additive cosets are progressions, on which no fixed modulus can carry μ (§5.1).

---

## 4. Murty–Vatwani versus Friedlander–Iwaniec: the verdict (INF, from §1)
- The function-field proof follows the MV route (Fig. "routes" in the map, box MV). The analogue of
  "EH_{μ_h}(x^{1−θ}) + EH_Λ(x^θ)" is proved there with θ = 1/(2−ω), pointwise in the modulus.
- The FI route (level > 2/3 plus (B)) is not used. FI's level 2/3 is also SS22's stated ceiling for their Λ-level method
  ("a level of distribution of 2/3 = 1/2 + 1/6 … is a natural limit of our techniques", pp. 6–7).
- Consequence for the map (a suggestion, the decision is the parent's): §4.1 could add one sentence. "In Sawin–Shusterman
  the twin count is Murty–Vatwani's deduction, with both inputs proved pointwise (Cor 5.3 and Cor 6.1); Pellet supplies
  the twisted half and also the middle range of the untwisted half." This sharpens "the parity-breaking step is Pellet"
  without changing its label.

---

## 5. Pellet-type statements over ℤ: the weakest shape that would work, and three no-go results

### 5.1 The shape SS's mechanism needs (INF)
Call a **Pellet fibration of level ϑ** for the shift 2 a family of sets F (fibres) with parametrisations s ↦ n_F(s),
s < L_F, such that:
- (F0) for every e ≤ x^ϑ and every class c mod e, the n ≤ x in that class are, up to o(x/e), a disjoint union of
  fibres;
- (F1) on each fibre, μ(n_F(s)) = S_F·χ_F(w_F + s) and μ(n_F(s)+2) = S′_F·χ′_F(w′_F + s), with S_F, S′_F constant and
  χ_F, χ′_F Dirichlet characters to moduli E_F, E′_F fixed on F;
- (F2) χ_Fχ′_F (after aligning shifts) is non-principal for all but o(x/e) of the n in each class;
- (F3) the shifted sums Σ_{s<L} χ(w+s) admit a power saving at the lengths L_F relative to the conductors.

INF: (F0)–(F3) at ϑ = 1−ε give two-point Chowla Σ μ(n)μ(n+2) in progressions to level 1−ε. Together with the analogous
fibration for μ alone and the two hyperbola splits of §1.3, they give the integer Cor 6.1, i.e. MV's twisted hypothesis
pointwise at level just below 1/2. MV's θ-half (primes to level > 1/2) would still be needed. In SS it too comes from
(F1)–(F3), through Thm 4.5 in the middle range of Cor 5.3.
- Over ℤ, (F3) is unconditional only for L_F ≥ E_F^{1/4+δ} (Burgess). SS22 p. 4: "the exponent 1/4 has not yet been
  improved (even conditionally)".
- So, as an inference, **the weakest Pellet-type statement over ℤ of this shape is (F0)–(F2) with fibres of length
  ≥ conductor^{1/4+δ}**, or (F0)–(F2) plus a sub-Burgess bound for the specific characters arising. In SS22 the fibres
  have length ≈ conductor^{1/p}, so both relaxations are needed at once only over ℤ.
- Weaker versions that would still suffice: (F1) for squarefree n only (λ in place of μ; the zeros handled by sieve), or
  (F1) for most fibres with an error. These are the relaxations to which §5.2(A) does not apply.

### 5.2 Three no-go statements (OURS, proved on paper here, read by nobody)
**(A) No exact Pellet identity on long progressions.**
- Claim. Let d ≥ 1, r ∈ ℤ, E ≥ 1, χ a Dirichlet character mod E, w ∈ ℤ and S ∈ {0, ±1}, with μ(r+sd) = S·χ(w+s) for all
  0 ≤ s < L (and r+sd ≥ 1). Let p be the least prime with p ∤ dE, and J(E) the Jacobsthal function (the maximal gap
  between integers coprime to E). If L ≥ p²(J(E)+1), then μ(r+sd) = 0 for all s < L.
- Proof.
  - Since p ∤ d, there is s₀ mod p² with p² | r+s₀d. On the class s ≡ s₀ (mod p²), μ(r+sd) = 0.
  - Since (p², E) = 1, the map s ↦ s+p²j permutes residues mod E. So among p²(J(E)+1) consecutive s ≡ s₀ there is one
    with (w+s, E) = 1, hence χ(w+s) ≠ 0. At that s, 0 = S·χ(w+s) forces S = 0, and then μ ≡ 0 on the progression.
  - p ≪ log(dE) and J(E) ≪ (log E)^{2+ε} (MEM: Iwaniec's bound on the Jacobsthal function). So exact identities live
    only on progressions of polylogarithmic length.
- INF. Additive cosets in ℤ are progressions (every subgroup of ℤ is dℤ). In SS the fibres are additive cosets of
  F_q[T^p], and the analogous step succeeds because f is squarefree iff gcd(f, f′) = 1, with f′ fixed on the fibre. The
  zero set of μ on the fibre is then the zero set of a character to that fixed modulus. Over ℤ, "p² | n" along a
  progression is a congruence modulo p² for every p, and no fixed modulus captures it. This is a second, independent
  face of "Der(ℤ) = 0".
- (A) says nothing about the λ-version restricted to squarefree n. That version is J1′-relaxed (KNOWLEDGE §1: refuted
  at accessible scale by T14; asymptotically the Siegel-zero scenario). It is not ruled out by a proof.

**(B) No shift-compatible multiplicative encoding into a domain.**
- Claim. Let R be an integral domain and φ: {odd n ≥ 1} → R with φ(mn) = φ(m)φ(n) for coprime odd m, n. Suppose there is
  c ∈ R with φ(n+2) = φ(n) + c for all odd n. Then either φ ≡ 0, or c = 0 and φ ≡ 1, or c = 2 and φ(n) = n·1_R.
- Proof.
  - φ(1) = φ(1)², so φ(1) ∈ {0, 1}. If φ(1) = 0 then φ(n) = φ(n)φ(1) = 0 for all n. Otherwise φ(n) = 1 + ((n−1)/2)c.
  - Comparing φ(15) = φ(3)φ(5) gives 1+7c = (1+c)(1+2c), i.e. 2c(c−2) = 0.
  - If char R ≠ 2, then c ∈ {0, 2}.
  - If char R = 2, then φ(21) = φ(3)φ(7) gives 1 + 10c = (1+c)(1+3c). With 2 = 0 this reads 1 = 1 + c², so c = 0.
- INF. So no factorisation-preserving encoding n ↦ F_n ∈ F_p[x] (or ℤ[x]) carries n+2 to F_n + const. Through such an
  encoding Stickelberger/Pellet would only ever see μ_R of a constant.

**(C) (Lean, existing.)** Every additive Leibniz map ℤ → ℤ is zero (`Parity.leibniz_additive_eq_zero`).

### 5.3 What the no-go statements leave open (INF; a sharpened version of ROADMAP I6 / N5)
SS need less than (B) excludes. They need only that the **derivative** of the encoded n+2 equals that of the encoded n,
i.e. φ(n+2) − φ(n) ∈ ker(d/dT) = F_q[T^p], which is a subring and not a translation by a constant. The precise open
question is:

> Is there a map φ: ℕ_{≥1} → F_q[T] that is multiplicative, sends primes to irreducibles (so μ(φ(n)) = μ(n)), and
> satisfies (φ(n+2) − φ(n))′ = 0 for all n, or for all n outside a sparse set?

- Facts that constrain it (INF).
  - φ cannot take values in F_q[T^p]: those are p-th powers, so μ = 0.
  - By (A)'s mechanism, μ(φ(n)) being a character modulo φ(n)′ on the classes {φ(n) : φ(n)′ fixed} forces the
    squarefree structure of n to be visible from a fixed modulus. So φ cannot be close to additive on any long
    progression.
  - I know of no construction and no proof of impossibility. Any construction would have to be "carry-like" (the
    digit polynomials of the map's Fig. "digits" satisfy the derivative condition exactly but break multiplicativity).
- **Stickelberger's discriminant-parity formula and μ(n)** (INF). Its sign part (sign d_K = (−1)^{r₂}) and its
  splitting part ((d_K/p) = (−1)^{n−g}) are relevant to μ(n) only through an encoding of the above kind, with
  "n ↦ (field or polynomial whose Frobenius-cycle count is ω(n))". On its own, for fixed K and varying p, it computes
  the splitting of p in K, i.e. a Frobenian function of p. Frobenian ±1 functions are ruled out as λ on primes by
  Chebotarev (map §4.1; A11 Q4). Its finite-range version is the Siegel-zero scenario.

---

## 6. Ledger consequences (for the parent; nothing edited)
- (A) and (B) are paper proofs by this report's writer, read by nobody. Under rule 1 they owe `research/lean/STATUS.md`
  entries. Both are small and in reach in Lean:
  - (B): a short ring computation with φ(15), φ(21);
  - (A): needs CRT and a Jacobsthal-type existence. The cheap version takes L ≥ p²·E instead of p²(J(E)+1), which
    avoids Iwaniec's bound entirely.
  - A fresh statement check is required before either is quoted (rule 15).
- Rule 12: no novelty is claimed for (A) or (B). Both are elementary and probably folklore. No literature check was done.
- The map's §4.1 sentence "the parity-breaking step is, in our reading, Pellet's formula [heur]" is consistent with
  §§1–2. The more precise version is in §4 above. Kowalski and SS22 itself describe it the same way (SS22 p. 2: "The
  main ingredient in the proof of Theorem 1.1 is the removal of the 'parity barrier'"; pp. 3–4 for the mechanism).
- Do-not-claim: nothing here supports "Pellet has no integer analogue" in absolute terms. (A), (B), (C) exclude three
  specific shapes. §5.3 is open.

## 7. Script
The levels and the constant check, from SS22 (6.27):
```
python3 -c "from math import sqrt,e; w=(103-sqrt(30803/3))/64; print(w,(1-w)/(2-w),1/(2-w),e**2*(1+50/(1-32*w))**2)"
# 0.026101632166236843 0.49338830392902094 0.506611696070979 685089.2242791667
```
The last number reproduces SS22's q > 685090p² (the binding condition is Cor 5.3's p²e²(1+50/(1−32ω))², eq. (6.25)).
Run once, 11 Dec 2026, by the writer of this report. Second route: by hand, (1−ω)/(2−ω) + 1/(2−ω) = 1 identically.
