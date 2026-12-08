# A19 — Carries in multiplication, digit polynomials and factorisation (context: ROADMAP §2.30)

Literature round, 2026-12-08. The format follows `prompts/06-literature-round.md`. The session agent set the task;
the programme is Reichardt's. Written by Claude (claude-opus-5-5). **Nobody outside this session has read this report.**

**Object.** ROADMAP §2.30 A2 says ℤ is "F_b[T] with carries": the base-b digit polynomial f_n (f_n(b) = n) is an
approximate ring homomorphism, exact up to carries. Transferring Sawin–Shusterman would need control of carries **in
multiplication**. This round asks what the literature says about (Q1) multiplicative carries, (Q2) irreducibility of f_n
versus primality of n, and (Q3) transfers from F_q[T] to ℤ through digits. Q4 asks for our own analysis: the cleanest
statement of why multiplicative carries should destroy Pellet-type information.

**Method.**
- PDFs were fetched with curl from arxiv.org (or the publisher where stated) and converted with `pdftotext -layout`.
  Each was opened and the passages cited below were read on screen.
- The first 16 hex digits of each file's sha256 are given in the source table, so the copy that was read can be
  identified.
- The copies live in the session scratchpad and are **not** in the repository.
- Two identities in Q4 were also checked with a throwaway script (scratchpad `carry_check.py`, not in the repo). It
  checks the carry identity (4.1) for 8000 random pairs in bases 2, 3, 10 and 16, and the unit-group claim for p = 3,
  k = 3. Q4 quotes no number from it. Both statements have a proof of a few lines below; the script is a sanity check,
  not the evidence.

**Status marks.**
- **read**: I opened the text and saw the statement myself. "Read" is not "checked": I verified no proof.
- **read (cited)**: I saw the statement quoted in a source I opened, but did not open the original.
- **abstract only / snippet**: I saw only an abstract or a search-engine excerpt.
- **memory, unverified**: not checked in this round. It may not be cited.
- **our analysis**: an argument made here, with no source found. It is not a theorem until read by someone else.

**Correction to the task statement.** The arXiv number given for Rudnick's survey, 1501.01802, is a paper by Fournier
and Hauray on the Landau equation. The survey is **arXiv:1501.01769** (Rudnick, ICM 2014 lecture).

---

## Headline (read this first)

1. **Multiplicative carries: almost nothing is known (read).** The only treatment found is **Diaconis–Fulman 2009,
   §5.2**, which covers multiplying a *random* number by a *fixed* k.
   - The carries form a Markov chain on {0, …, k−1}.
   - Its transition matrix is doubly stochastic and a generalised circulant, with K_{ab} = K_a K_b.
   - The stationary law is uniform, and the distance from it after r steps is at most k/(2bʳ).
   - Nothing was found on the product of **two** random numbers, or on how carries affect factorisation statistics.
   Additive carries, by contrast, have a large literature:
   - Holte's chain and its link to riffle shuffles (Diaconis–Fulman);
   - carries as a 2-cocycle (Isaksen, read (cited); Diaconis–Shao–Soundararajan, read);
   - the "carry property" of Mauduit–Rivat (read), the analytic tool for primes and Möbius against digital functions.
2. **Exact form of "ℤ = F_b[T] with carries" (our analysis, elementary, proof below).** For all m, n ≥ 1,
   f_m(T) f_n(T) = f_{mn}(T) − (T − b) K_{m,n}(T), where K_{m,n} = Σ_k κ_{k+1} T^k and κ_k ≥ 0 are the schoolbook
   carries. The same identity holds for addition, with carries in {0, 1}.
   - So the "carry polynomial" is the carries process of Holte and Diaconis–Fulman, written as a polynomial.
   - Controlling multiplicative carries means controlling K_{m,n} mod ℓ.
3. **Q4, exact obstruction (our analysis, proved below).** Take any function Φ on F_ℓ[T], for example Möbius, the
   factorisation type, or Pellet's χ(disc). Suppose Φ(F mod ℓ) depends only on the integer F(b), for every F ∈ ℤ[T].
   Then Φ is a function of F(b) mod ℓ alone.
   - Reason: the only common quotient of ℤ[T] → ℤ (T ↦ b) and ℤ[T] → F_ℓ[T] is ℤ[T]/(ℓ, T − b) = F_ℓ.
   - So no Pellet-type statistic of *any* polynomial representative of n is an invariant of n beyond n mod ℓ. This holds
     for every choice of digits, not only the standard one.
   - It is a statement about **exact** invariance. It says nothing against *statistical* correlation between λ(n) and
     ν_ℓ(n). That is C-Q3, and the numerics of §2.30 see none.
4. **Q2: Cohn's direction is one-way and has a quantitative form (read).**
   - Cohn / Brillhart–Filaseta–Odlyzko (read (cited)): n prime ⇒ f_n irreducible over ℤ.
   - Murty, Girstmair and Singh's Theorem 1 (read in Singh 2024): if m ≥ H_f + d + 1, d ‖ f(m) and |f(m)/d| > 1, then
     f has at most Ω(f(m)/d) irreducible factors.
   - Applied to digit polynomials with leading digit ≥ 2 and b ≥ 3 (our application): f_n has at most Ω(n) irreducible
     factors over ℤ.
   - Converse direction (read): Bary-Soroker–Koukoulopoulos–Kozma, Theorem 1(a), as applied here (our analysis): for b ≥ 35,
     almost all n with leading digit 1 and b ∤ n have f_n irreducible. Since primes have density zero, **almost every
     n with f_n irreducible is composite**. For 2 ≤ b ≤ 34 a positive proportion of f_n are irreducible (Theorem 1(b)).
   - Consequence: factorisation over ℤ is a **degenerate** statistic for λ, because f_n is almost always irreducible.
     The only non-degenerate digit statistic is factorisation mod ℓ (the ν_ℓ of §2.30).
   - No source connecting μ(n) or λ(n) with the factorisation of f_n over ℤ or over F_ℓ was found.
5. **Q3: no transfer from F_q[T] to ℤ through digits was found.**
   - Every transfer found goes the other way, from integer digit problems to F_q[T]: Porritt (read), Moses (read (cited)),
     and Bary-Soroker–Koukoulopoulos–Kozma (read), which explicitly frames random polynomials with restricted coefficients
     as the analogue of integers with restricted digits.
   - Porritt says outright that the function-field version is simpler because "we don't have to deal with … digits
     'carried'".
   - Rudnick's ICM survey (read, searched in full) contains the words "carry" and "digit" nowhere.

---

## Q1. Carries in multiplication

### Sources

**DF09: Diaconis–Fulman, "Carries, shuffling, and an amazing matrix", arXiv:0806.3583 (Amer. Math. Monthly 116 (2009)
788–803; the journal reference is from memory; the arXiv v1 was read).** **Read**, §1 and §5.2 (l. 670–735 of the extraction).
- Addition: the number of carries when n random base-b integers are added is a Markov chain (Holte) with the same
  transition matrix as the descent process of repeated b-riffle shuffles.
- §5.2, "Carries for multiplication": a random number (uniform digits) is multiplied by a fixed k > 0, which need not
  be a single digit. The carries κ_i satisfy κ_{i+1} = ⌊(κ_i + k·a_i)/b⌋ and form a Markov chain on {0, …, k−1}.
- Properties stated:
  - K is doubly stochastic;
  - K is a "generalised circulant" (each column is the previous one shifted by b mod k);
  - K_{ab} = K_a K_b.
- Proposition 5.1: started at 0, the total-variation distance to uniform after r steps is ≤ k/(2bʳ).
  "Convergence rate lower bounds depend on the number theoretic relation of k and b in a complicated way."
- **What it does not contain:** the product of two random numbers, and any link to factorisation. In this chain the
  multiplier k is fixed and the carries are bounded by k. In a product of two n-digit numbers the carries grow like n·b.

**DSS14: Diaconis–Shao–Soundararajan, "Carries, group theory, and additive combinatorics", arXiv:1309.0434 (Amer. Math.
Monthly 2014, journal from memory).** **Read**, introduction.
- Carries are cocycles: they describe ℤ/b² as an extension of ℤ/b by ℤ/b.
- Balanced digits minimise the proportion of carries.
- For a finite-index normal subgroup H ⊂ G: if coset representatives can be chosen with a proportion of carries
  < 2/9, then the extension splits (a choice with no carries exists). For ℤ/b², which does not split, every choice of
  digits therefore has a carry proportion ≥ 2/9 *(our reading of the contrapositive)*.
- Additive only.

**Isa02: D. C. Isaksen, "A cohomological viewpoint on elementary school arithmetic", Amer. Math. Monthly 109 (2002)
796–805.** **Read (cited)**: cited as [21] in DSS14 for "the carries are cocycles". Not opened, because the JSTOR copy is
behind a paywall. The nLab "carrying" page and a blog by Baez credit the idea to J. Dolan (**snippet only**). Additive only.

**Holte97: J. Holte, "Carries, combinatorics, and an amazing matrix", Amer. Math. Monthly 104 (1997).** **Read
(cited)** in DF09 (ref. [23]). Not opened.

**Nakano–Sadahiro.** **Snippet only.** Fujita–Nakano–Sadahiro (DMTCS 2014) and Nakano–Sadahiro generalise the addition
carries process (eigenvectors, correlations, generalised riffle shuffles). The search found nothing on multiplication.
Not opened.

**Izsak–Pippenger(?), "Carry propagation in multiplication by constants", arXiv:0801.4040.** **Read**, abstract and
first page.
- Subject: the longest carry-propagation chain when an n-bit random number is multiplied by an odd constant using
  carry-save adders.
- Result: its limiting distribution is the same as for adding two random numbers.
- Computer arithmetic, fixed multiplier, nothing on factorisation. (The second author's name was not checked; cite by
  arXiv number.)

**Witt vectors / Teichmüller digits.**
- Wikipedia "Witt vector": **read** (fetched page, statements quoted).
  - W(F_p) ≅ ℤ_p.
  - Writing arithmetic in ordinary p-adic digits "faces the problem of carrying between digits".
  - The Teichmüller character ω: F_p^× → ℤ_p^× is a multiplicative homomorphism and "is *not* additive".
- Rabinoff, "The theory of Witt vectors", arXiv:1409.7445: **snippet only**.
- Consequence *(our reading)*: in Teichmüller digits, a product of two **single** digits has no carry and a sum does.
  In ordinary digits {0, …, p−1} both carry. The carry cocycle can be moved between + and ×, but not removed from both
  (see Q4-C).

**Hesselholt (big de Rham–Witt complex); Kapranov–Smirnov.**
- Kapranov–Smirnov, "Cohomology determinants and reciprocity laws: number field case", 1995: **unpublished; not
  found.** Several papers cite it.
- A. L. Smirnov, "Absolute determinants and Hilbert symbol", MPIM preprint 1994/72: **snippet only.** According to the
  snippet it reads the power-residue symbol as a determinant of multiplication "over F_1" and the reciprocity law as an
  analogue of the symmetry of the resultant.
  - This is the closest thing found to a ℤ-analogue of the **resultant side** of Pellet (μ(f) = ±χ(Res(f, f′))).
  - **It should be read before anyone claims a ℤ-version of Pellet is unknown.**
- Hesselholt: not looked at in this round.

### Answer to Q1

- **Carries in addition** are well understood, in three ways: probabilistically (Holte, Diaconis–Fulman, Nakano–Sadahiro),
  cohomologically (Isaksen, DSS) and analytically (the Mauduit–Rivat carry property; see Q3).
- **Carries in multiplication** appear only for a fixed small multiplier (DF09 §5.2; 0801.4040).
- **No source was found on the effect of carries on factorisation statistics.** The searches used: "carries"
  "multiplication" "digits" "random"; carries/Witt/Teichmüller; F_1 and carries; "digit polynomial" factorisation mod p.
  This is an absence in the search results, not a proof that the literature is absent.

---

## Q2. Irreducibility of the digit polynomial versus primality

### Sources

**Cohn's criterion.**
- Base 10: Pólya–Szegő, *Aufgaben und Lehrsätze* II. Read (cited) in Singh 2024 and in Kumar–Singh 2023. Statement:
  p prime with decimal digits a_i ⇒ Σ a_i x^i is irreducible in ℤ[x].
- Any base b ≥ 2: **BFO81**, Brillhart–Filaseta–Odlyzko, "On an irreducibility theorem of A. Cohn", Canad. J. Math. 33
  (1981) 1055–1059. **Read (cited)** (Kumar–Singh, Singh, Wikipedia). The original was not opened.
- The *proof* rests on a root-location lemma for digit polynomials. Its exact statement is **memory, unverified**.
  Kumar–Singh quote the general principle (**read (cited)**, Panaitopol–Ştefănescu, their Thm 40): if
  m > 1 + max Re θ_i over the zeros θ_i of f, and f(m) is prime, then f is irreducible.

**Mur02: M. Ram Murty, "Prime numbers and irreducible polynomials", Amer. Math. Monthly 109 (2002) 452–458.**
**Read (cited).** The author's PDF now redirects to a homepage, and JSTOR is paywalled.
- Statement (as quoted in both Singh 2024 Thm A and Kumar–Singh Thm 15): with H_f = max_{i<n} |a_i|/|a_n|, if f(m) is
  prime for some integer m ≥ H_f + 2, then f is irreducible.
- Murty's theorem does **not** contain Cohn: for a digit polynomial with leading digit 1, H_f can be b − 1 > b − 2.
  The search snippet of the paper says the same.
- Wikipedia (read) also attributes to Murty an analogue for function fields over finite fields.

**Girstmair 2005 (Amer. Math. Monthly).** **Read (cited)** (Singh Thm B). Statement: f primitive, m ≥ H_f + d + 1,
f(m) = ±d·p with p ∤ d ⇒ f is irreducible.

**Sin24: J. Singh, "Prime numbers and factorization of polynomials", arXiv:2411.18366.** **Read**, §1 (Theorem 1 and
the theorems quoted before it).
- *Theorem 1:* let f ∈ ℤ[x] have degree n. Suppose there are positive integers m, d with m ≥ H_f + d + 1, d a unitary
  divisor of f(m), and |f(m)/d| > 1. Then f is a product of at most ν_m irreducible factors in ℤ[x], where
  ν_m = Ω(|f(m)/d|).
- The remark says the bound is attained.
- Whether constants count as "irreducible factors" was not checked in the proof. The application below counts
  nonconstant factors and is labelled our analysis.

**KS23: S. Kumar, J. Singh, "A study of some recent irreducibility criteria…", arXiv:2310.02860.** **Read**, §4.
- Quotes Murty and Girstmair, and the Singh–Kumar extensions (Thms 17, 18, with a derivative condition p ∤ f′(m)).
- **Bonciocat et al. (Thm 14), read (cited):** suppose pᴺ (N ≥ 2) has base-b digits a_i and p ∤ Σ k a_k b^{k−1}
  (that is, p ∤ f′(b)). Then the digit polynomial is irreducible.
  - Note: **the derivative of the digit polynomial at b** appears here as the hypothesis that separates prime powers.
    This is a Hensel-type role, not Pellet's. It is the only place in the irreducibility literature found where f_n′
    enters.

**Filaseta–Gross 2014 (JNT 137) and Cole–Dunn–Filaseta 2016 (Acta Arith. 175).** **Read (cited)** (Wikipedia).
- Base 10: Cohn's conclusion holds for coefficients up to 49598666989151226098104244512918, and this bound is sharp.
- (The constant is quoted from Wikipedia and is not used anywhere. It is recorded only as what the source says.)

**BK20: Bary-Soroker–Kozma, "Irreducible polynomials of bounded height", arXiv:1710.05165 (Duke 2020).** **Read**,
abstract and §1.
- Thm 1: monic, with other coefficients i.i.d. uniform in {1, …, L}, and L divisible by ≥ 4 distinct primes ⇒
  P(irreducible) → 1 as the degree → ∞.
- Konyagin (read (cited)): for 0/1 coefficients, P(irreducible) ≥ c/log n.

**BKK23: Bary-Soroker–Koukoulopoulos–Kozma, "Irreducibility of random polynomials: general measures", arXiv:2007.14567
v3 (2023).** **Read**, abstract, §1, and §2.4 (l. 590–640).
- Thm 1: let N be a set of N consecutive integers in [−H, H], and let A be uniform among monic polynomials of degree n
  with coefficients in N and a₀ ≠ 0, with n ≥ max{n₀, (log H)³}.
  - (a) If N ≥ 35, A is irreducible with probability ≥ 1 − n^{−c}.
  - (b) If 2 ≤ N ≤ 34, A is irreducible with probability ≥ δ.
- Breuillard–Varjú (read (cited)): under RH for Dedekind zeta functions, a precise asymptotic for every N ≥ 2.
- §2.4 draws the analogy with integers whose base-g digits lie in a set D (Erdős–Mauduit–Sárközy, Dartyge–Mauduit,
  Konyagin, Maynard). It says the arguments "should transfer to our setting" and that Moses and Porritt already carried
  Maynard's argument to F_q.

**Hit15: M. Hittmeir, "Digit polynomials and their application to integer factorization", arXiv:1501.03078.** **Read**,
abstract and §1–2 opening.
- The standard name: the **"b-adic digit polynomial"** P_b of N.
- Uses zeros of digit polynomials mod primes in an O(N^{1/4+ε}) deterministic factoring algorithm.
- Algorithmic; no statistics on μ or λ.

**Wikipedia, "Cohn's irreducibility criterion".** **Read** (fetched).
- Converse: whether every irreducible f with gcd of coefficients 1 and nonnegative coefficients is the digit
  polynomial of a prime in some base is "Bunyakovsky", stated as open.

### Answer to Q2

- **Implications that are known:**
  - n prime ⇒ f_n irreducible over ℤ (Cohn, BFO; read (cited)).
  - Murty, Girstmair and Singh's quantitative form gives Ω_{ℤ[T]}(f) ≤ Ω(f(m)/d) when m ≥ H_f + d + 1 (read).
- **Application to f_n (our analysis):**
  - For b ≥ 3, f_n has leading digit a_top ≥ 2 and H_{f_n} ≤ (b−1)/2. Then b ≥ H_f + 2, and Singh's Theorem 1 with
    d = 1 gives: f_n has at most Ω(n) irreducible factors in ℤ[T].
  - For leading digit 1 this route fails (H_f can be b − 1), and one needs BFO's root lemma (memory, unverified).
  - The general mechanism behind both, which is our reconstruction and is not proved here: each nonconstant factor g of
    f_n has |g(b)| ≥ 2, because all zeros θ satisfy |b − θ| > 1. The factors' values at b then multiply to a divisor of n.
- **Quantitative converse (read; the application is ours):** applying BKK23 Thm 1(a) with N = {0, …, b−1}, b ≥ 35:
  - among k-digit n with leading digit 1 and b ∤ n, f_n is irreducible with probability ≥ 1 − k^{−c};
  - a proportion ~ 1/(k log b) of them are prime;
  - **so almost every n with f_n irreducible is composite.**
  - Caveats: BKK's model is monic, so it covers leading digit 1 only; it requires a₀ ≠ 0; and it needs
    k ≥ max{n₀, (log b)³}. The other leading digits were not checked.
- **μ(n) or λ(n) against the factorisation of f_n:** **no source found.** Over ℤ the statistic is degenerate:
  (−1)^{#factors of f_n} = −1 for almost all n (b ≥ 35), so it cannot correlate with λ beyond λ's mean. The
  non-degenerate digit statistic is the factorisation **mod ℓ**: ν_ℓ(n) = μ_{F_ℓ[T]}(f_n mod ℓ), as in §2.30.
- **Memory, unverified (Stickelberger 1897; Swan 1962, Pacific J. Math.):** for monic F ∈ ℤ[T] squarefree mod an odd
  ℓ, (disc F / ℓ) = (−1)^{deg F − r_ℓ(F)}, where r_ℓ(F) is the number of irreducible factors of F mod ℓ.
  - If true, then for each ℓ not dividing the leading digit, all ν_ℓ(n) are Legendre symbols of **one integer**
    D(n) = disc(f_n).
  - **It should be read** (Swan) before being used. It would make C-Q3 a question about λ(n) against Kronecker
    symbols (D(n)/ℓ).

---

## Q3. Transfers from F_q[T] to ℤ via digits or "carry control"

### Sources

**Rud14: Z. Rudnick, "Some problems in analytic number theory for polynomials over a finite field", arXiv:1501.01769
(ICM 2014).** **Read**: §1–2 opening and §4.1–4.2 (Chowla and twin primes). The whole text was searched.
- Its dictionary: units, monic ↔ positive, irreducible ↔ prime, norm |f| = q^{deg f}, and X ↔ qⁿ.
- Thm 4.1 (Carmon–Rudnick): |Σ_{F∈M_n} μ(F+α₁)^{ε₁}⋯| ≪ q^{n−1/2}, for q odd and n > 1, so (4.3) holds as q → ∞. Its
  proof starts from Pellet, μ(F) = (−1)^{deg F} χ₂(disc F).
- §4.2: Bary-Soroker's q → ∞ Hardy–Littlewood.
- The words "carry" and "digit" do not occur anywhere in the survey (grep of the full extraction). It says nothing
  about transfer through digits.

**SS22: Sawin–Shusterman, arXiv:1808.04001.** **Read**, §1.3 (l. 236–345); the parity mechanism was read earlier in A11.
- What is new in this round: the key step in the progression theorem (Lemma 3.2, as described in §1.3) is that
  s ↦ μ(a + sᵖM) is "essentially proportional to an additive shift of a (quadratic) Dirichlet character in s".
- In their words: view F_q[T] as a rank-p lattice over F_q[Tᵖ]; restricted to a line, μ is a Dirichlet character whose
  modulus varies with the line.
- This uses (sᵖM)′ = sᵖM′, that is, d/dT kills p-th powers. **That is characteristic p in the coefficient ring, and
  digits do not supply it:** f_n has integer coefficients, and the reduction mod ℓ that makes f_n′ an F_ℓ-object is
  not compatible with multiplication in ℤ (Q4-A).
- The integers are mentioned only as the analogy and as the record to compare with (l. 73–75).

**Por17: S. Porritt, "Irreducible polynomials over a finite field with restricted coefficients", arXiv:1711.06243.**
**Read**, §1.
- Proves the F_q[t] analogue of Maynard's restricted-digit theorem, with fewer than √q/2 forbidden coefficients.
- Quoted: "we don't have to deal with any technicalities which arise from the fact that sometimes digits are 'carried'
  when rational integers are added. This doesn't happen with polynomials over a finite field."
- Direction: ℤ → F_q[T].

**Moses.** **Read (cited)** in BKK23 §2.4: carried out Maynard's argument in F_q independently of Porritt. Not opened.

**May15: J. Maynard, "Primes and polynomials with restricted digits", arXiv:1510.07711 (IMRN).** **Read**, l. 235–250.
- The "polynomials" in the title are polynomial *values* at integers, not F_q[T].
- Maynard notes that earlier work relied on the Mauduit–Rivat "carry property", which "often allowed one to simplify
  bilinear expressions so the Fourier transform only relied on the lower-order digits. This feature is not present in
  our work."
- Maynard 2019 ("Primes with restricted digits", Invent.) and the survey arXiv:1910.13402 were read partly in A17.

**MR15: C. Mauduit, J. Rivat, "Prime numbers along Rudin–Shapiro sequences", J. Eur. Math. Soc. 17 (2015) 2595–2642.**
**Read**, §1 (EMS PDF).
- *Definition 1 (carry property):* f: ℕ → U has the carry property if, uniformly in ρ < λ, the number of
  0 ≤ ℓ < q^λ for which some k₁, k₂ < q^κ give f(ℓq^κ + k₁ + k₂) f̄(ℓq^κ + k₁) ≠ f_{κ+ρ}(…) f̄_{κ+ρ}(…) is
  O(q^{λ−ρ}). Here f_λ is the q^λ-periodic truncation.
  - In words: the *correlation* f(n + k)f̄(n) depends only on the lowest κ + ρ digits, except for a q^{−ρ}
    proportion of the high parts.
- *Definition 2:* uniformly small discrete Fourier transform, the class F_{γ,c}.
- *Theorems 1–2:* for f with the carry property and in F_{γ,c} with c ≥ 10 and γ growing fast enough (condition (9)),
  Σ Λ(n)f(n)e(ϑn) and Σ μ(n)f(n) are o(x) with explicit savings.
- **This is the literature's formal notion of "carry control"**, for additive shifts. It is a *locality* condition.

**Poz26: A. Pozdnyakov, "On (not) learning the Möbius function", arXiv:2604.23427 (April 2026).** **Read**, §1.2–1.3.
- **A fresh, unrefereed preprint: not "known" here** (rule 11).
- Thm 1.8: for a fixed prime p, max over digital characters χ_a of (ℤ/p)^d of |Σ_{x<p^d} μ(x)χ_a(x)| < p^{d − d^{1/10}}.
  It generalises Green (2012) and Bourgain (2013) for p = 2, and uses the Mauduit–Rivat carry structure in the Type II
  analysis.
- Relevance here: ν_ℓ is a function on the digit vector. Its expansion in digital characters, combined with Thm 1.8,
  gives |Σ μ ν_ℓ| ≤ ‖ν̂_ℓ‖₁ · p^{d − d^{1/10}}. Parseval only gives ‖ν̂_ℓ‖₁ ≤ p^{d/2}, so this route **does not
  decide** C-Q3 unless ν_ℓ has very concentrated Fourier mass *(our analysis)*.

### Answer to Q3

- **No source was found that transfers a function-field result (Bank–Bary-Soroker–Rosenzweig, Sawin–Shusterman,
  Keating–Rudnick, Carmon–Rudnick) to ℤ through digit expansions.**
- Every transfer found runs ℤ → F_q[T] (Porritt, Moses, BKK23). Those papers name carries as the thing the function
  field lets them skip.
- The ℤ-side machinery that handles carries (Mauduit–Rivat, Maynard, Pozdnyakov) is about functions that are **local
  in the digits**: additive shifts that touch low digits, and digital characters.
- **Our analysis (not checked numerically):** ν_ℓ is the opposite of local. By Pellet, ν_ℓ(n + k)ν_ℓ(n) is a quadratic
  character of a resultant built from *all* the digits, as in SS's "character in s with modulus varying with the
  line". So ν_ℓ should *fail* the Mauduit–Rivat carry property.
  - This can be scouted: measure, for random high parts, how often ν_ℓ(n + k)ν_ℓ(n) differs from its truncation to the
    lowest κ + ρ digits.
  - If confirmed, the existing digit machinery does not apply to C-Q3 as it stands.
- **Not looked at:**
  - Bank–Bary-Soroker–Rosenzweig (no mention of digits expected; not opened);
  - Granville's ℤ/F_q[T]/permutations surveys;
  - Dietmann–Elsholtz–Shparlinski (cited by Porritt for digit problems over F_q).

---

## Q4. Our analysis: why multiplicative carries should destroy Pellet-type information

All of this section is **our analysis**, proved on paper here and **read by nobody else**. Under AGENTS rule 1 it is a
debt: none of it is called "proved" in any other document until a reader is named or it is in Lean. (4.1) and Q4-A are
short enough for `DigitPoly.lean`. Formalisation is a suggestion only; this round edits nothing.

**(4.1) The carry identity.** Let c_k = Σ_{i+j=k} a_i a′_j be the coefficients of f_m f_n. Schoolbook multiplication
sets κ_0 = 0, d_k = (c_k + κ_k) mod b and κ_{k+1} = ⌊(c_k + κ_k)/b⌋, where d_k are the digits of mn. Then
c_k − d_k = bκ_{k+1} − κ_k, so
  **f_m(T) f_n(T) = f_{mn}(T) − (T − b) K_{m,n}(T),  K_{m,n}(T) = Σ_{k≥0} κ_{k+1} T^k,  κ_k ∈ ℤ_{≥0}.**
- The same computation with c_k = a_k + a′_k gives f_m + f_n = f_{m+n} − (T − b)K⁺, with κ ∈ {0, 1}.
- `digitPoly_add_two` is the case K⁺ = 0.
- K_{m,n} = 0 if and only if every c_k ≤ b − 1. For example, all digits of m and n are ≤ √(b−1) and the numbers are
  short enough.
- K is the Holte / Diaconis–Fulman carries process written as a polynomial.

**Q4-A (exact; no descent of Pellet information).** Let ℓ be prime and Φ: F_ℓ[T] → ℂ any function. Suppose
Φ(F mod ℓ) = Φ(G mod ℓ) whenever F, G ∈ ℤ[T] have F(b) = G(b). Then Φ(F mod ℓ) depends only on F(b) mod ℓ.
- *Proof.* Take F̄ − Ḡ = (T − b̄)H̄ in F_ℓ[T]. Lift F and H to ℤ[T] and put G′ = F − (T − b)H. Then G′ ≡ Ḡ (mod ℓ) and
  G′(b) = F(b), so Φ(F̄) = Φ(Ḡ). Hence Φ is constant on cosets of (T − b̄), and F_ℓ[T]/(T − b̄) ≅ F_ℓ, F̄ ↦ F̄(b̄). ∎
- *Meaning.* μ_{F_ℓ[T]} is not constant on these cosets: the coset of 0 contains both T − b̄ (μ = −1) and (T − b̄)²
  (μ = 0). So **no Möbius or Pellet statistic of a polynomial representative of n is a function of n**, for any choice
  of representatives (any digit set, any section ℤ → ℤ[T]), except through n mod ℓ.
- The same argument over ℤ[T] without reduction shows that the ℤ-factorisation of a representative is not an
  invariant of n. Cohn, Murty and Singh survive only as *inequalities*, and only for the small-coefficient section.

**Q4-B (exact; what multiplication preserves mod ℓ).** By (4.1), f_{mn} ≡ f_m f_n mod (T − b) in ℤ[T]. Mod ℓ:
- f_{mn} mod ℓ is the single element f_m f_n + (T − b̄)K̄_{m,n} of the residue class of f_m f_n mod (T − b̄) in F_ℓ[T].
- If K̄_{m,n} = 0 and f_m, f_n are coprime mod ℓ with no drop in degree, then ν_ℓ(mn) = ν_ℓ(m)ν_ℓ(n) exactly, because
  μ is multiplicative in F_ℓ[T].
- Derivatives: f_{mn}′ = (f_m f_n)′ + K + (T − b)K′. The shift-invariant modulus of SS (the derivative) is perturbed by
  the carry polynomial and its derivative.

**Q4-C (exact, elementary; carries cannot be removed from both operations).** Let p be odd and k ≥ 3.
- (ℤ/p^k)^× is cyclic. In F_p[T]/(T^k), the group 1 + T·F_p[T] mod T^k has exponent p^{⌈log_p k⌉} < p^{k−1}, so it is not
  cyclic. For k = 3 it is (ℤ/p)².
- So the unit groups differ, and **no bijection ℤ/p^k → F_p[T]/(T^k) is multiplicative**. No bijection is additive
  either (cyclic versus elementary abelian additive groups).
- Teichmüller digits make single-digit products exact and sums carry. Ordinary digits make both carry. No digit system
  makes either operation carry-free on all of ℤ/p^k.
- (For k = 2 the unit groups are both cyclic of order p(p − 1), and this argument says nothing.)

**Q4-D (the statistical form, conjecture: ours, and open).** Q4-A rules out an *exact* transfer. What would matter for
C-Q3 is a statistical statement:
- *Conjecture (ours, open).* For m, n uniform among k-digit integers, the pair (ν_ℓ(mn), ν_ℓ(m)ν_ℓ(n)) becomes
  asymptotically independent as k → ∞. Equivalently, K̄_{m,n} is "generic" in the residue class allowed by Q4-B.
- *Why it is expected:* for a fixed residue class A mod (T − b̄), the sum Σ_{F monic, deg d, F ≡ A} μ(F) is
  O_d(ℓ^{d/2}) by the Riemann hypothesis for curves (Weil). This is a standard fact, **memory, unverified** in this round.
  So a carry polynomial equidistributed mod ℓ would make ν_ℓ(mn) independent of everything except mn mod ℓ.
- *Status:* no source states or proves anything of this kind. It is **open**.
- It is cheap to scout: register it as a claim next to C-Q3, with an error budget set before the run (rule 7).
- *Consequence if true.* Multiplicative carries erase the multiplicative structure of ν_ℓ. Then no Pellet-type
  identity transported by digits can carry λ's multiplicativity, and Direction 2 of §2.30 is closed for that reason
  rather than for lack of a correlation.
- *Consequence if false.* A non-trivial correlation would be a genuinely new link between λ and digit polynomials. It
  would be a reason to read Smirnov 1994 and Swan 1962 first.

**Crank check (AGENTS).** Nothing here produces primes. The only left-half-plane input in sight would be the
Weil-type cancellation of μ in F_ℓ[T]. That concerns digit polynomials, not integers (rule 9), and Q4-A says it does not
descend.

---

## Standard names (translation)

| our name (§2.30) | literature name | source |
|---|---|---|
| digit polynomial f_n | "b-adic digit polynomial" P_b of N | Hittmeir (read) |
| carries in addition | carries process / carries chain (Holte); a 2-cocycle | DF09, DSS14 (read) |
| carries in multiplication by fixed k | "carries for multiplication" chain on {0, …, k−1} | DF09 §5.2 (read) |
| "carry control" for shifts | "carry property" (propriété de retenue) | MR15 Def. 1 (read) |
| prime ⇒ f_n irreducible | Cohn's irreducibility criterion (base b: Brillhart–Filaseta–Odlyzko) | read (cited) |
| quantitative Cohn | Murty / Girstmair / Singh–Kumar criteria; Ω-bound on the number of factors | Singh 2024 (read) |
| random f_n | "restricted coefficients model" / "bounded height model" | BK20, BKK23 (read) |
| ν_ℓ(n) and disc(f_n) | Pellet / Stickelberger / Swan | Rud14 for Pellet (read); Swan memory |
| carry polynomial K_{m,n} | no standard name found | (ours) |

## What a referee would ask that we have not looked at

1. Smirnov 1994 (MPIM 94-72) and the unpublished Kapranov–Smirnov: a resultant-based reciprocity "over F_1" is the
   nearest known object to a ℤ-Pellet formula.
2. Swan 1962 / Stickelberger: the exact form of "disc mod ℓ determines the parity of the number of factors mod ℓ" for
   non-monic polynomials (leading digit ≢ 1).
3. Fontaine–Wintenberger / perfectoid tilting, and Ax–Kochen–Ershov (memory, unverified). These are the known
   rigorous ways in which characteristic 0 and characteristic p are compared "up to carries", in the tilt and as
   p → ∞ respectively. Both are local, and neither is known to us to say anything about μ.
4. Breuillard–Varjú (GRH, every base): read the original for the exact asymptotic, to replace "b ≥ 35" in Q2.
5. The BFO root lemma, stated with its exact constants.
6. Drmota–Mauduit–Rivat and Müllner (Möbius against automatic sequences): is ν_ℓ automatic or of zero entropy? Our
   expectation is no: the number of distinct blocks should grow exponentially, so Sarnak-type results do not apply.
   This is unchecked.

## Novelty claims touched, and what was checked

| claim (where) | checked against | verdict |
|---|---|---|
| "multiplicative carries are the unexplored part" (§2.30 verdict) | DF09 §5.2, 0801.4040, the searches above | **holds as a search result**: only fixed-multiplier chains found. Wording should be "no literature found by A19", not "unexplored". |
| "additive carries are understood (Mauduit–Rivat, Maynard … Diaconis–Fulman, memory)" (§2.30) | MR15, May15, DF09 (now read) | moves from memory to read |
| "Primality of n implies irreducibility of f_n … not conversely (Cohn; BFO; memory)" (§2.30) | Singh 2024, KS23, Wikipedia (read (cited)); BKK23 (read) | moves to read (cited). "Not conversely" is now quantitative: almost all f_n are irreducible (b ≥ 35, leading digit 1) |
| identity (4.1), Q4-A, Q4-B, Q4-C (this file) | none found | ours. Elementary, almost surely known in some form (rule 12: presumed known). Not to be called new. |
| Q4-D conjecture | none found | open, ours |

## Sources opened (sha256 prefix of the copy read)

| key | reference | sha256[:16] | status |
|---|---|---|---|
| DF09 | arXiv:0806.3583v1 | 348abf1bc7b06a15 | read §1, §5.2 |
| Rud14 | arXiv:1501.01769v1 | cc59f8c97d24f043 | read §1–2, §4.1–4.2; full text searched |
| BK20 | arXiv:1710.05165v2 | 30e999fd06601abc | read abstract, §1 |
| BKK23 | arXiv:2007.14567v3 | adb1359df46f92d6 | read abstract, §1, §2.4 |
| Sin24 | arXiv:2411.18366v1 | 78f5e418cfbd0421 | read §1 |
| KS23 | arXiv:2310.02860v1 | 346fa93d1ecacc8d | read §4 |
| Por17 | arXiv:1711.06243 | c82755de84aed8c3 | read §1 |
| May15 | arXiv:1510.07711v1 | e549120e511748b3 | read l. 235–250 |
| MR15 | JEMS 17 (2015), EMS PDF | d9db84b1f9baf169 | read §1 |
| DSS14 | arXiv:1309.0434v1 | e29787ab4c9e937d | read intro |
| Poz26 | arXiv:2604.23427v1 | 51476ff057eb6547 | read §1.2–1.3 (fresh preprint, not "known") |
| SS22 | arXiv:1808.04001 | 5b762a0888363d2d | read §1.3 |
| Hit15 | arXiv:1501.03078v4 | 4be771dd4d656271 | read abstract, §1–2 opening |
| — | arXiv:0801.4040 | (not hashed) | read abstract |
| — | Wikipedia: Cohn's criterion; Witt vector | — | read (fetched) |

Not opened: Murty 2002, BFO 1981, Isaksen 2002, Holte 1997, Girstmair 2005, Filaseta–Gross, Breuillard–Varjú, Moses,
Nakano–Sadahiro, Smirnov 1994, Kapranov–Smirnov (unpublished), Swan 1962, Rabinoff, Hesselholt.
