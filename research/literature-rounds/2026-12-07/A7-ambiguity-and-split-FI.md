# A7: How large the parity ambiguity is at a given level (route D), and a "split" Friedlander–Iwaniec problem (route N3)

Literature round of 2026-12-07, part A7.

Status marks:
- **read (model) p./§**: I opened the PDF or HTML and read the cited passage myself.
- **read† (via summariser)**: a web-search summariser read it, not me.
- **abstract only**: I saw only the abstract.
- **memory: unverified**: from memory, not checked against a source.

Statements in this file marked **[our inference]** are deductions of ours from the sources. No source states them.

**Notation clash.** The task writes Type I level x^θ. Ford–Maynard (FM) write the Type I level as x^γ, and use θ for the *start* of the Type II range [θ, θ+ν]. Below, "level γ" always means the FM γ, which is the task's θ.

---

## Short answers

### Part 1 (route D)

**D1. What do Type I bounds to level x^γ alone allow?**
FM build compatible sequences as w_n = f(v(n)), where v(n) = (log p_1/log n, …, log p_k/log n) (FM §3, p. 9; Def. 6.2 and Thm 6.3, p. 28).
- By the fragmentation relation (Thm 6.4, pp. 28–29), (6.2) is equivalent to (6.3). So *f can be defined arbitrarily on vectors whose components all lie in [η, 1−γ)*. The rest of f, including the prime value f(1), is then forced by (6.3), and the integral Type I relations (6.2) hold automatically. FM's words: "one can define f arbitrarily on vectors with all components < 1 − γ, use (6.3) to define f for other vectors, and then f will automatically satisfy (6.2)" (p. 29).
- The free data is therefore a function on a union of simplices: bounded and piecewise Lipschitz. It is subject only to positivity, f ≥ −1 when b_n = 1.
- The prime weight f(1) is one linear functional of that data.
- FM's §3 outline (p. 9) states the same thing with Type II included: specify w_n where v(n) ∈ R, set w_n = 0 where v(n) has a subsum in the Type II interval, and "there is an essentially unique way of extending" w_n so that (I) and (II) hold.

**Caveat.** FM claim this class (w_n = f(v(n))) is *enough to build examples*. They only *conjecture* that it determines C^± (p. 28: "We conjecture that this class of sequences is sufficient to determine C^±(P)"). So "the set of all compatible sequences" is at least this family. FM do not claim it is exactly this family.

**D2. Is the ambiguity finite- or infinite-dimensional?**
- **Below level 1, it is not one-parameter.** Tao's Bombieri notes, Remark 4: with distribution only up to x^{1−c}, sums such as (5) and (9) "are not determined by a single scalar parameter δ_x, but can also vary in other ways as well". Tao credits this to constructions of Ford.
- Ford 2004, Thm 1 (p. 3): for any fixed level ν < 1, there are sequences for which S_k ~ kHA(x)(log x)^{k−1} fails for *every* k ≥ 1, in any prescribed direction.
- **[our inference]** From FM Thm 6.4, the ambiguity at fixed γ < 1 is infinite-dimensional. The free data are functions on the simplices {u : Σu_i = 1, η ≤ u_i < 1−γ}, which need k ≥ ⌊1/(1−γ)⌋ + 1 components. For γ ∈ (1/2, 1) this means k ≥ 3, so each simplex piece is a region of dimension at least 2.
- Bombieri's single parameter δ only appears in the limit level → 1 (level x^{1−ε} for every ε). Tao's Bombieri notes, (7)–(8) and Remark 4; Tao 254A Notes 4, Remark 51.

**D3. FM's achievable prime densities, stated precisely.**
FM define C^−(γ,θ,ν) and C^+(γ,θ,ν) as the extreme constants with (C^− + o(1)) Σ_p b_p ≤ Σ_p a_p ≤ (C^+ + o(1)) Σ_p b_p, over all a_n ≥ 0 satisfying (I) and (II) (p. 2). The hypotheses are 0 < γ < 1, 0 ≤ θ < 1/2, 0 < ν ≤ 1−θ.
- **Thm 2.1 (p. 3).** For every γ < 1 there is ν_0(γ) > 0 such that ν ≤ ν_0 gives C^− = 0, via a bounded a_n with a_p = 0 on all primes.
  - With no Type II at all: Selberg's example a_n = 1 + λ(n) satisfies (I) for every γ < 1 (p. 2). The FM setup formally requires ν > 0; ν = 0 is covered by Selberg and by Thm 2.1.
- **Thm 2.2 (p. 4).** For (γ,θ,ν) ∈ Q, let M = ⌊1/(1−γ)⌋. Then C^− = C^+ = 1 if and only if both (A1) and (A2) hold:
  - (A1): for every n ≥ M+1 there is an a ∈ ℕ with a/n ∈ [θ, θ+ν].
  - (A2): for some h ∈ ℕ, h(1−γ) ∈ [θ, θ+ν] ∪ [1−θ−ν, 1−θ].
  - Otherwise there is a δ > 0 with C^− ≤ 1−δ < 1+δ ≤ C^+.
  - Equivalently, the region R(γ,θ,ν) is empty (§3, p. 9). R is the set of vectors with components in (0, 1−γ), summing to 1, with no proper subsum in [θ, θ+ν] (Def. 4.3, p. 12).
- **Thm 2.3 (p. 5).** Discontinuity of C^± on the boundary when θ > 0 and condition (B) fails.
- **Thms 2.4–2.5 (p. 6).** At γ = 1/2: C^−(P_ε) = 0 on A*_2. For divisor-bounded w_n, the bounded-variant constants C^±_bd(P_ε; ϱ) are 1 + O_ϱ(ε).
- **Thm 2.6 (p. 7).** Exact value of C^−(1−θ, θ, 1−3θ) for 1/4 < θ ≤ 2/7. For example, C^−(5/7, 2/7, 1/7) = 0.9214823…
- **Thm 2.7 (p. 8).** Family (1/2, 0, ν):
  - C^− = 0.362… at ν = 1/5;
  - C^− = 0 at ν = 0.1616;
  - C^− > 0 for ν ≥ 0.1663.
- **No Type II.** FM say only that "when ν = 0 the value of C^+ is closely related to the upper bound function of the linear sieve" (p. 5). They give no formula there.

**D4. How many independent parity-type parameters must extra sign information fix (γ ∈ (1/2, 1))?**
- **No source gives a finite number.**
- **[our inference]** From FM Thm 6.4, the answer is "infinitely many" for any *generic* finite set of linear (sign or mean-value) statements. f(1) is a fixed linear functional on an infinite-dimensional space of free data. Finitely many other linear constraints pin it down only if f(1) lies in their span. That is not "parity" information in any natural sense; it is essentially the prime count itself.

**D5. Does any source say finitely many sign statements suffice below level 1?**
**No.** The closest evidence points the other way:
- **Ford 2004, Thm 2 (p. 3).** For every level ν < 1 there are sequences satisfying R(ν) and the single global sign condition P(x) = Σ_{n≤x} a_n μ(n) ≪ x(log x)^{−B}, yet (1.3) fails for every k ≥ 2. (These particular sequences do satisfy (1.3) for k = 1.)
- **Ford 2004, p. 3–4.** Hooley's stronger condition, small parity bias averaged over progressions d ≤ x^α, is satisfied by the Thm 1 sequences whenever α < 1 − ν. The case α + ν > 1 is "open".
- **Friedlander–Iwaniec, Asymptotic sieve.** Hypothesis (B) is a whole family of Möbius-twisted bilinear bounds over a range of N, not a sign statement (pp. 1043–1044).

**D6. Murty–Vatwani, now read in full (via Wayback copy of Murty's PDF).**
- **EH_Λ(x^θ) (1.3).** For every A > 0,
  Σ_{q≤x^θ} max_{y≤x} max_{(a,q)=1} |Σ_{n≤y, n≡a (q)} Λ(n) − y/φ(q)| ≪ x/(log x)^A.
- **EH_{μ_h}(x^η) (1.4), "Shifted Möbius Elliott–Halberstam".** For every A > 0,
  Σ_{q≤x^η} max_{y≤x} max_{(a,q)=1} |Σ_{n≤y, n≡a (q)} Λ(n)μ(n+h) − (1/φ(q)) Σ_{n≤y} Λ(n)μ(n+h)| ≪ x/(log x)^A.
  - The main term is the *mean of Λ·μ_h itself*. The hypothesis does **not** assume that this mean is small.
- **Thm 1.1 (p. 646).** Fix h ≠ 0 even. Assume EH_Λ(x^θ (log x)^C) and EH_{μ_h}(x^{1−θ}) for some fixed θ < 1. Then:
  - (a) Σ ΛΛ_h ~ 𝔖(h)x is equivalent to Σ Λ(n)μ(n+h) = o(x);
  - (b) Σ_{n≤x} Λ(n)Λ(n+h) ≥ (1−o(1)) 𝔖(h)(1−A_h)x, where A_h = Π_{p∤h, p>2} (1 − 1/(p(p−1))).
- **§5 (p. 657).** The proof gives Σ ΛΛ_h = (𝔖(h)+o(1))(x − Σ_{n≤x} Λ(n)μ(n+h)), and (b) then follows from |Σ Λμ_h| ≤ Σ Λμ_h² ~ A_h x.
- **[our inference]** Under these two level hypotheses (Type I levels θ and 1−θ, summing to 1), the twin count is a one-parameter function of the single number Σ Λ(n)μ(n+h). That is a Bombieri-type one-parameter structure obtained at "total level 1".
- **p. 646.** Under full EH (θ = 1−ε), EH_{μ_2}(x^ε) suffices.

### Part 2 (route N3)

**N3(i). Prime pairs (x−y², x+y²), i.e. (p, p+2y²).**
- **Qualitative and asymptotic results exist**, from higher-order Fourier analysis, not from FI bilinear methods. Tao–Ziegler, "Polynomial patterns in the primes" (arXiv:1603.07817):
  - **Thm 1.4 (p. 4)** gives the asymptotic E_{n≤N} E_{m≤M} Λ(n+P_1(m))Λ(n+P_2(m)) = Π_p β_p + o(1). It needs the top-degree parts to be distinct (here P_{1,2} = ∓m², top coefficients −1 and +1). It also needs M = o(N^{1/d}) and M ≥ ω(N)N^{1/d}, so M ≈ N^{1/2}. That is **not thin**.
  - **Thin range: qualitative only.** The earlier Tao–Ziegler result (Acta 2008; abstract of arXiv:math/0610050, **abstract only**) gives infinitely many x, m with 1 ≤ m ≤ x^ε and x+P_1(m), x+P_2(m) both prime, for every ε > 0. TZ 2016 (p. 2) recalls later improvements to m = O(log^{O(1)} n).
  - **Thin range: asymptotics.** TZ 2016 (p. 4) say smaller M would follow from local Gowers uniformity of a W-tricked Λ at scale M^d, which they do not prove.
- **Existence with unrestricted y** also follows from Furstenberg–Sárközy bounds. Green–Sawhney (arXiv:2411.17448, Thm 1.1, p. 1): a square-difference-free set in [X] has size ≪ X exp(−c√log X).
  - **[our inference]** Apply this to {(p−1)/2 : p prime}, which has size ≈ X/log X. It gives primes p < q with q − p = 2y², but y is not thin.
- **I found no paper** that attacks (p, p+2y²) with y ≤ x^δ by FI or Heath-Brown bilinear (Type I/II) methods. I also found none that explains why such methods fail for split forms.
- **FI-type papers state irreducibility as a hypothesis:**
  - Maynard (arXiv:1507.05080): f monic irreducible, K a field (Thm 1.1, p. 2).
  - Heath-Brown, x³+2y³ (Acta 2001): speaks of extending to "irreducible binary cubic forms" (p. 3).
  - Heath-Brown–Moroz (PLMS 2002): f irreducible over ℚ (**read† abstract only**).
  - Xiao (arXiv:2111.04136): f irreducible binary quadratic, **including indefinite forms** (Thms 1.1–1.3, p. 3).
- **One concrete place where the split case is excluded.** Xiao's Type I step rests on a large sieve for roots of quadratic congruences, Prop. 5.2 = Balog–Blomer–Dartyge–Tenenbaum Prop. 3 (§5, ≈ p. 17). It is stated only for forms "whose discriminant is not a perfect square".
  - Xiao: "It is the fact that such a strong large sieve inequality is possible for roots of quadratic congruences … that enables such powerful results to be proved about thin variables as in [2], [3], and [9]."
  - x² − y⁴ corresponds to the form a² − b² (b = y²), whose discriminant 4 is a square.
  - **[our inference]** The roots ν ≡ ±1 (mod d) are then not well spaced at all.
- **Reducible-form results that do exist:**
  - Fouvry–Iwaniec, y(x²+y²) with exactly two prime factors, and Heath-Brown–Li, y(x²+y⁴) semi-prime. Both are cited in Xiao p. 2 (**I have not read the originals**).
  - Xiao Cor. 1.4 (p. 3–4): L·Q reducible cubic with Q irreducible quadratic takes values with exactly two prime factors.
  - Xiao p. 4: "the totally reducible case was settled by B. J. Green's work on 3-term arithmetic progressions in the primes".
  - Helfgott (arXiv:math/0408142): Chowla (Liouville) equidistribution for reducible cubic forms, not primes.

**N3(ii). Role of the compact torus.**
- **FI write a_{mn} via Gaussian integers w, z** (5.2), normalised by units to primary z (5.3) (pp. 966–967).
- **They localise z to narrow sectors** φ < arg z ≤ φ + 2πθ by a smooth partition of unity, "without any residual contribution because there is no boundary" (5.12) (p. 968–969).
- **In §16 (pp. 1004–1006)** they expand a kernel u(α) in the angle difference into a **Fourier series** Σ_k û(k)e^{ikα} (16.8–16.9). This leads to sums Σ_z β_z χ(z)(z/|z|)^k, which are handled by Hecke L-functions with Grössencharacters ψ(z) = χ(z)(z/|z|)^m (16.14–16.17).
  - FI p. 949: here "we require what is in essence an equidistribution result on Gaussian primes in sectors and residue classes", with Siegel–Walfisz via Goldfeld.
- **For real quadratic fields** the same role is played by the hyperbolic angle α(z) = ½ log|z/z^σ|. It is taken modulo the regulator R_d through the characters ξ^ℓ(z) = e(ℓα(z)/R_d), which are well defined because ε_d^σ = 1/ε_d. Merikoski (arXiv:2503.05396) §2.1, ≈ pp. 6–7.
- **Maynard** uses torsion-free Hecke characters built from the unit lattice. Linear independence comes "from the non-vanishing of the regulator" (Lemma 9.1, pp. 45–46).
- **No source found** stating that a non-compact (split) torus breaks the FI argument.
- **[our inference]** In the split algebra ℚ×ℚ the unit group is finite. The "angle" ½ log(v/u) lives on ℝ, not on a circle, so Fourier series would become Fourier/Mellin integrals over pairs of Dirichlet L-functions L(s+it, χ_1)L(s−it, χ_2). This is a change of tool, not obviously a barrier. The established obstructions are elsewhere: the square-discriminant failure above, and D-N3 below.

**N3(iii). Divisors close together and prime pairs with square gaps.**
- **No source found** connecting them, after one targeted search plus my own knowledge (unverified).
- **[our inference]** If n = x² − y⁴ = uv with v − u = 2y² and y ≤ x^δ, then n has two complementary divisors within ≈ n^δ of √n. That is an extreme "close divisor" event in the sense of Hooley's Δ and Ford's H(x, y, 2y). I know of no paper that uses this.

**D-N3 (structural point, [our inference], no source).**
- **The split analogue of "x + iy² is a Gaussian prime" is degenerate.** In ℤ×ℤ a prime element has one coordinate equal to ±1. So the literal analogue of FI is "2y² ± 1 prime", a one-variable Bunyakovsky problem.
- **"Both factors prime" is a different problem.** It asks that n = x² − y⁴ have exactly Ω(n) = 2 with a prescribed factorisation. That makes it a parity-*even* target, unlike FI's primes (Ω = 1).

---

## Source entries

1. **K. Ford, J. Maynard, "On the theory of prime-producing sieves", arXiv:2407.14368v1 (2024).** **read (model)** pp. 1–10, 12, 14, 28–29.
   - Hypotheses (1.1), (I) and (II): p. 2. Selberg example: p. 2.
   - Thms 2.1–2.7: pp. 3–8. Table 1 (FI x²+y⁴ = (3/4, 1/4, 1/2)): p. 3.
   - Outline, R(P) and the "essentially unique" extension: p. 9.
   - Remark that Selberg/Bombieri sequences satisfy (I) for all γ < 1 with a_p = 0: p. 14.
   - Def. 6.2, Thm 6.3: p. 28. Thm 6.4 and the "define f arbitrarily" sentence: pp. 28–29.
   - Not read: §§7–11 proofs.
2. **J. Friedlander, H. Iwaniec, "Asymptotic sieve for primes", Ann. of Math. 148 (1998) 1041–1065, arXiv:math/9811186.** **read (model)** pp. 1041–1045.
   - (R): Σ_{d≤D} μ²(d)|r_d(t)| ≤ A(x)(log x)^{−2^{22}} for t ≤ x, with x^{2/3} < D(x) < x (R1).
   - (B): |Σ_m Σ_{N<n≤2N} γ(n,C)μ(mn)a_{mn}| ≤ A(x)(log x)^{−2^{22}}, for Δ^{−1}√D < N < δ^{−1}√x (B1), γ(n,C) = Σ_{d|n, d≤C} μ(d) (B2), and 1 ≤ C ≤ xD^{−1} (B3).
   - Thm 1: Σ_{p≤x} a_p log p = HA(x)(1 + O(log δ/log Δ)).
   - Remarks:
     - (R) alone cannot capture primes "even for D(x) = x^{1−ε}";
     - narrowing (B1) to N > √D "would not be able to break the parity problem";
     - (B) is realistic only if D is "somewhat larger than x^{2/3+ε}";
     - Selberg's ½(1+λ) satisfies (R) with D = x^{1−ε} but fails (B).
3. **T. Tao, "Notes on the Bombieri asymptotic sieve", blog, 17 July 2016.** **read (model)**: intro (7), (8), the parity condition; Thm 1; Remark 4 (Ford's constructions; at level x^{1−c} the answer is not one scalar).
4. **T. Tao, 254A Notes 4 (21 Jan 2015), §5 "The parity problem".** **read (model)**: Prop. 47 (abstract parity barrier, informal; upper bound ≥ 2×, lower bound ≈ 0); Remark 51 (on EH, binary problems, one parameter δ ∈ [0,2], "see Chapter 16 of Friedlander–Iwaniec"); Remark 52.
5. **K. Ford, "On Bombieri's asymptotic sieve", Trans. AMS 357 (2005), arXiv:math/0401215.** **read (model)** pp. 1–4: Thm 1, Thm 2, the Hooley-condition remark, the restatement of the FI (1.4) condition.
6. **M. R. Murty, A. Vatwani, "Twin primes and the parity problem", J. Number Theory 180 (2017) 643–659.** **read (model)** pp. 643–647, 657–658, from the Wayback snapshot (2025-08-08) of mast.queensu.ca/~murty/TwinPrimes-Parity.pdf. The live link redirects to a homepage. Hypotheses (1.3), (1.4); Thm 1.1; Lemma 4.4; §5 proof.
7. **J. Friedlander, H. Iwaniec, "The polynomial X²+Y⁴ captures its primes", Ann. of Math. 148 (1998) 945–1040, arXiv:math/9811185.** **read (model)** pp. 946–950 (intro), 966–969 ((5.2), (5.3), (5.12)), 1004–1006 (§16, (16.4)–(16.17)). The rest was not read.
8. **J. Maynard, "Primes represented by incomplete norm forms", arXiv:1507.05080v2.** **read (model)** pp. 1–2 (Thm 1.1, f monic irreducible); Lemma 9.1, pp. 45–46. Grep found no discussion of reducible or split forms.
9. **D. R. Heath-Brown, "Primes represented by x³+2y³", Acta Math. 186 (2001) 1–84** (Tsinghua archive PDF). **read (model)** pp. 2–4: hopes for "arbitrary irreducible binary cubic forms"; remark on Grössencharacters. The OCR text "irreducible over Q and factor completely over Q" (p. 3) looks garbled; do not quote it.
10. **D. R. Heath-Brown, B. Z. Moroz, "Primes represented by binary cubic forms", PLMS 84 (2002) 257–288.** **read† (via summariser), abstract only**: f irreducible over ℚ.
11. **S. Y. Xiao, "Prime values of f(a,b²) and f(a,p²), f quadratic", arXiv:2111.04136.** **read (model)** pp. 2–4 (intro, Cor. 1.4, the reducible-case remarks) and §5 Prop. 5.2 (≈ p. 17; the non-square-discriminant hypothesis, quoted from Balog–Blomer–Dartyge–Tenenbaum, CMH 87 (2012)).
12. **J. Merikoski, "On primes represented by aX²+bY³", arXiv:2503.05396.** **read (model)** §2.1 (hyperbolic coordinates, Hecke characters e(ℓα/R_d)). Conditional on a Hecke-eigenvalue conjecture (abstract).
13. **T. Tao, T. Ziegler, "Polynomial patterns in the primes", Forum Math. Pi 6 (2018), arXiv:1603.07817.** **read (model)** pp. 1–5 (Thms 1.2–1.4, Cor. 1.5, remarks on M).
14. **T. Tao, T. Ziegler, "The primes contain arbitrarily long polynomial progressions", Acta Math. 201 (2008), arXiv:math/0610050.** **abstract only** (m ≤ x^ε).
15. **B. Green, M. Sawhney, "New bounds for the Furstenberg–Sárközy theorem", arXiv:2411.17448.** **read (model)** p. 1 (Thm 1.1 and history).
16. **H. A. Helfgott, "The parity problem for reducible cubic forms", J. LMS 73 (2006), arXiv:math/0408142.** **read (model)** abstract and §1 only.
17. **Matthiesen–Teräväinen–Wang (arXiv:2405.12190), "Quantitative asymptotics for polynomial patterns in the primes".** **abstract only**: a Siegel–Walfisz-quality error term for Tao–Ziegler patterns. I did not check whether it covers thin m.
18. **J. Merikoski, "Averaged form of the Hardy–Littlewood conjecture", arXiv:1605.04757.** **abstract only**: averages of π_{2k} over 2k ≤ x^θ with θ > 7/12. These are averages over intervals, not over squares.
19. **Huang–Li, arXiv:2005.03811.** Read in round A1; see A1. Superseded here by reading Murty–Vatwani directly.
20. **Hooley's Δ, Ford's H(x,y,z), Ford–Tenenbaum.** **memory: unverified / search snippets only**. No connection to square-gap prime pairs found.

---

## Statements we should not make

1. **Do not say** "at Type I level x^θ < x the ambiguity is a single parity parameter δ". Ford 2004 Thm 1 and Tao's Bombieri notes, Remark 4, say it is not. The one-parameter picture needs level x^{1−ε} for every ε (Bombieri), or a complementary-level hypothesis like Murty–Vatwani's.
2. **Do not say FM prove** that the compatible set is *exactly* {w_n = f(v(n))}. They construct within this class and *conjecture* it determines C^± (p. 28).
3. **Do not quote an FM value for C^+** with Type II absent (ν = 0). FM only say it is "closely related to the upper bound function of the linear sieve" (p. 5). Formally their setup has ν > 0.
4. **Do not claim any source says** that finitely many sign statements determine the prime count below level 1.
   - Ford 2004 Thm 2 shows that one global Möbius-orthogonality statement does not determine the Λ_k sums for k ≥ 2.
   - Hooley's AP-averaged version is open for α + ν > 1.
5. **Do not describe Murty–Vatwani's hypothesis** as "Σ Λ(n)μ(n+h) is small". It is an Elliott–Halberstam-type *equidistribution of Λ·μ_h in progressions relative to its own mean*, at level x^{1−θ}. Twin primes follow from it together with EH_Λ(x^θ) via the trivial bound |Σ Λμ_h| ≤ A_h x.
6. **Do not say** "the FI method fails for split forms because the torus is non-compact". No source says this. The documented exclusion is the non-square-discriminant hypothesis in the large sieve for roots of quadratic congruences (Xiao Prop. 5.2 / BBDT Prop. 3). Irreducibility is a standing hypothesis everywhere else (Maynard, Heath-Brown, Heath-Brown–Moroz).
7. **Do not say** "prime pairs (x−y², x+y²) are unknown/open".
   - Tao–Ziegler give infinitely many with y ≤ x^ε (2008, abstract), and an asymptotic for y ≈ x^{1/2} (2016, Thm 1.4).
   - What is open, as far as I found, is an *asymptotic* in the thin range y ≤ x^δ with fixed δ < 1/2, and any *FI-style bilinear* treatment.
8. **Do not attribute to anyone** the "divisors close together ↔ square-gap prime pairs" link, or the "Ω = 2 parity-even" reformulation. Both are ours.
9. **Do not quote the Heath-Brown Acta p. 3 phrase** "irreducible over Q and factor completely over Q". The OCR looks corrupted.
