# A17 — A catalogue of known parity breaks, and the claim of MAP §3.4

Literature round, 2026-12-08. Format follows `prompts/06-literature-round.md`. Directed by J. Reichardt (task set
by the session agent); written by Claude (claude-opus-5-5). Nobody outside this session has read this report.

Method:
- arXiv searched with the export API (author and title queries). PDFs fetched with curl, converted with
  `pdftotext -layout`. Line numbers ("l.") refer to that output, for the arXiv version named.
- Papers not on arXiv (Heath-Brown 2001, Heath-Brown–Moroz, Mauduit–Rivat 2010, Fouvry–Iwaniec 1997, Chen,
  Vinogradov, Piatetski-Shapiro 1953) were **not** opened; where a statement about them is given, it is quoted
  from a source that was opened, and marked **read (cited)**.
- Densities marked *(our arithmetic)* are computed here from the stated variable ranges, not quoted.

Status marks:
- **read**: I opened the text and saw the statement myself.
- **read (cited)**: I saw the statement quoted or cited inside a source I opened, not in the primary source.
- **abstract only**: I read only the arXiv abstract.
- **memory, unverified**: not checked against a source in this round. It may not be cited.
- **our analysis**: an argument made here, with no source found. It is not a theorem.

What counts as a "parity break" here (our working definition, following Ford–Maynard): a theorem giving an
asymptotic or a correct-order lower bound for Σ_p a_p over a sequence (a_n) for which Type I information alone
(any level < 1) provably cannot give one, because Selberg-type fakes (1 + λ(n))·(model) have the same Type I
data. By Ford–Maynard Thm 2.1 (**read**, 2407.14368 l. 160–168): for every γ < 1 a positive Type II range ν > ν₀(γ)
is *necessary*. So: every entry below has a non-trivial Type II (bilinear) estimate, or an input that replaces one;
the question per entry is where it comes from.

---

## Headline (read this first)

1. **MAP §3.4's claim is false as stated.** It says "only two kinds of method are both edge and sign: the Euler
   product (one variable) and a second variable with ring structure". The catalogue contains at least four further
   sources of Type II information that are neither: (a) additive Fourier structure of the set (digits:
   Mauduit–Rivat, Bourgain, Maynard; Beatty/Piatetski-Shapiro/Jia via exponential sums); (b) spectral theory of
   GL(2) automorphic forms (Duke–Friedlander–Iwaniec; Merikoski and Pascadi on P⁺(n²+1); Grimmelt–Merikoski–
   Pandey–Pascadi 2026); (c) averaging over a free shift (MRT; GMPP 2026); (d) Gowers-norm technology as a Type II
   engine (Green–Sawhney 2024). Plus the conditional exceptional character. **Proposed repair** (needs Reichardt,
   since it edits the map): "Every known *unconditional* parity break over ℤ takes its Type II information from one
   of: an Euler product / multiplicative structure of the set; a norm-form (ring) structure; additive Fourier
   structure of the set; GL(2) spectral theory after Cauchy–Schwarz; or an average over a second free variable. None
   of them applies to a single fixed shift of the primes." The weaker conclusion the map actually uses (nothing
   known reaches (p, p+2)) survives. Details: §C.
2. **New 2026 parity break, bearing directly on the map's core name 3.** Grimmelt–Merikoski–Pandey–Pascadi,
   arXiv:2610.41356 (30 Oct 2026; **read** §1): asymptotic for primes n² + h for almost all h ≤ X^{1/2−o(1)},
   correct-order lower bound for almost all h ≤ X^{2/5}, and Σ_h Σ_n μ(n²+h) = o(HX^{1/2}). They call it "the first
   time that primes have been detected in a thin polynomial sequence which does not factor over number fields"
   (l. 99–103). Mechanism: GL(2) spectral theory + Voronoi, *with the average over h used inside the Type II
   estimate*. h > 0 only; the twin case k² − 1 (h = −1, reducible) is not covered. Fresh, unrefereed, with an AI
   statement: **not "known"** under AGENTS rule 11.
3. **Q1 answer: no.** In the sources read, no unconditional result over ℤ counts primes in a configuration with
   **one free integer variable and two prime conditions** (p, p+2), nor one free variable and one prime condition on
   a polynomial of degree ≥ 2 (n² + 1). Every known break has either a single prime condition on a structured set,
   or a second free variable (polynomial variable, shift h, common difference, or the variables of a norm form).
   Exceptions only outside the setting: Siegel zeros (conditional; Heath-Brown 1983, Matomäki–Merikoski 2021) and
   F_q[T] (Sawin–Shusterman; A11).
4. **Q3 answer:** the only mechanism known to give Σ Λ(n)Λ(n+2) is the exceptional character, and it is excluded by
   GRH (the programme's working assumption). Among unconditional mechanisms the nearest is the
   dispersion/spectral line (Linnik → Bredikhin → BFI → DFI → Merikoski → GMPP), which already handles the shifted
   primes Λ(k − 2) against divisor-type weights. What is missing is a Type II estimate with **no smooth variable**:
   in GMPP the Cauchy–Schwarz step produces a representation function of a binary quadratic form (automorphic, hence
   Voronoi/Kuznetsov apply); for k = p + 2 it produces prime-pair correlations again (§E).

---

## A. The catalogue

Columns: statement | density of the sequence among integers ≤ x | source of Type II / parity-breaking input |
number of prime conditions | free variables (and whether averaged) | status of my reading.

### A1. Ring / norm-form structure (Type II by factorisation in a number field)

| # | result | density | Type II from | prime conds | variables | status |
|---|---|---|---|---|---|---|
| 1 | Friedlander–Iwaniec 1998: Σ_{a²+b⁴≤x} Λ(a²+b⁴) = 4π⁻¹κ x^{3/4}(1+O(log log x/log x)) | x^{3/4} | ℤ[i]: a² + b⁴ = \|ℓm\|², bilinear forms reduce to lattice points in a "biquadratic ellipse"; equidistribution of the spin (s/r) over Gaussian primes; regularity of squares (l. 145–195) | 1 | 2 (a, b), none averaged | **read** (math/9811185 abstract and l. 100–195) |
| 2 | Heath-Brown 2001: primes x³ + 2y³ | x^{2/3} | ℤ[∛2] (cubic field, infinite unit group); in FM's normalisation γ = 2/3, Type II range [1/3, 2/3] | 1 | 2 | **read (cited)**: FM Table 1 (l. 128–131); GMPP l. 101 |
| 3 | Heath-Brown–Moroz: primes represented by binary cubic forms | x^{2/3} | as 2 | 1 | 2 | **read (cited)** in HB–Li l. 40 ("by Heath-Brown and Moroz [9]"); content **memory, unverified** |
| 4 | Heath-Brown–Li 2017: #{a² + p⁴ ≤ x prime} ~ 4Jνx^{3/4}/log²x | x^{3/4}/log x | as 1, plus a Barban–Davenport–Halberstam-type theorem for primes with moduli up to x²(log x)^{−B}, averaged over the residue (Cor. 1) | **2** (p, a² + p⁴) | 2 | **read** (1504.00531 l. 40–110) |
| 5 | Fouvry–Iwaniec 1997: primes x² + ℓ², ℓ prime | x/log x | ℤ[i] | 2 | 2 | **read (cited)**: Green–Sawhney 2410.04189 §1.1; LSX abstract |
| 6 | Lam–Schindler–Xiao 2019: F(ℓ,m), G(ℓ,m) both prime, F any positive definite binary quadratic form, G linear | x/log x | ring of the form's discriminant; "thin variable" large sieve | 2 | 2 | **abstract only** (1809.10755) |
| 7 | Maynard 2020: incomplete norm forms N(Σ_{i≤n−k} x_i ω^{i−1}) take the expected number of prime values if n ≥ 4k | x^{(n−k)/n} *(our arithmetic)* | number field K = ℚ(ω); geometry of numbers for skewed lattices | 1 | n − k | **abstract only** (1507.05080) |
| 8 | Merikoski 2022: primes X² + (Y²+1)², X² + (Y³+Z³)² (lower bounds, Harman's sieve); also X² + Y² with Y an incomplete norm form value | x^{3/4}; x^{5/6} *(our arithmetic)* | ℤ[i] + Weil bound (and Deligne-type bounds for hyper-Kloosterman correlations); Type II "too narrow for an asymptotic" | 1 | 2; 3 | **abstract only** (2112.03617); FM Table 1 gives (γ,θ,ν) = (3/4,1/4,1/12), (5/6,1/6,1/18) **read** |
| 9 | Merikoski 2023: primes a² + b² with b ∈ B, any B with \|B ∩ [1,Y]\| ≫ Y^{1−δ} | ≥ x^{1−δ/2} *(our arithmetic)* | ℤ[i]; Type I to level X^{1−δ−o(1)} so "only very little parity breaking Type II information" is needed (l. 268–273) | 1 | 2 | **read** (2302.11331 abstract, l. 255–285) |
| 10 | Pratt 2020: primes m² + ℓ², ℓ missing three fixed decimal digits | x^{0.92} *(our arithmetic: 1/2 + (1/2)log 7/log 10)* | ℤ[i] (FI) combined with Maynard's digit Fourier analysis | 1 | 2 | **abstract only** (1806.02699) |
| 11 | Green–Sawhney 2024: Σ Λ(x)Λ(y)Λ(x²+ny²)W ~ κ_n N², n ≡ 0, 4 mod 6; Friedlander–Iwaniec's "Gaussian primes conjecture" (n = 4) | x/log²x | ℚ(√−n) Type I/II; Type II via Gowers norms of Λ on the coordinates (concatenation theorems; quasipolynomial inverse theorem); Type I to X^{1/2−o(1)}, Type II to X^{1/3−o(1)} suffices (DFI §6 argument) | **3** | 2 | **read** (2410.04189 v3, Thm 1.1, §1.1–1.2) |
| 12 | Merikoski 2025 (conditional on a conjecture on Hecke eigenvalues along binary cubic forms): primes ax² + by³ | x^{5/6} *(our arithmetic)* | real quadratic fields + Weil + GL(2) spectral | 1 | 2 | **abstract only** (2503.05396) |
| 13 | Merikoski 2020: cubic spin equidistributed over primes of ℤ[ζ₁₂] (the FI spin analogue; towards a² + b⁶) | — (a spin statement, not a prime count in a thin set) | ring | 1 | — | **abstract only** (2012.05675) |

Note on Green–Sawhney's remark "for parity reasons one cannot hope to show ... x² + y² with both x and y prime" (§1.1):
this is parity in the **2-adic** sense (x, y odd ⟹ x² + y² even, forcing y = 2 and the one-variable problem x² + 4),
**not** Selberg's parity barrier. Do not quote it as evidence about the barrier.

### A2. Additive Fourier structure of the set (digits; Diophantine conditions)

Here the count is Σ_n Λ(n)1_A(n) = Σ_a Λ̂(a/q)1̂_A(−a/q)/q (Maynard 1910.13402 §6, **read**), and the parity-breaking
input is that 1̂_A is small or structured away from the rationals where Λ̂ is large; in Maynard's and Bourgain's work
this is converted into Type I/II estimates for Harman's sieve.

| # | result | density | Type II from | prime conds | variables | status |
|---|---|---|---|---|---|---|
| 14 | Mauduit–Rivat 2010 (Gelfond's problem): #{p < x : s_b(p) ≡ a mod m} ~ x/(m log x), (m, b−1) = 1 | positive (1/m) | Fourier transform of digit functions has product structure ("carries" handled) | 1 | 1 | **read (cited)**: Maynard survey Thm 2.1 (l. 86–94) |
| 15 | Bourgain 2013/2015: primes p < 2^n with r < cn prescribed binary digits, asymptotic | 2^{−r}, down to x^{1−c} | Fourier analysis of digit sets; (2013 version) zero-free regions for L-functions of powerful conductor (Gallagher, Iwaniec) | 1 | 1 | **abstract only** (1105.3895, 1307.0398); **read (cited)** Maynard survey Thm 2.2 |
| 16 | Maynard 2019: infinitely many primes missing a fixed decimal digit; c x^{log 9/log 10}/log x ≤ count ≤ C(...) for base ≥ 10 | x^{0.954} *(our arithmetic)* | circle method for a binary problem; Type I/II for Harman's sieve on minor arcs by "decorrelating Diophantine conditions … from digital conditions"; geometry of numbers, large sieve, Markov-process moments | 1 | 1 | **abstract only** (1604.01041); **read** survey Thm 2.3 and §6; FM Table 1 (γ,θ,ν) = (16/25, 9/25, 1/16) |
| 17 | Swaenepoel 2020: primes with a positive proportion of preassigned digits (base ≥ 2 general) | x^{1−c} | as 15 | 1 | 1 | **memory, unverified** (not found on arXiv in this round) |
| 18 | Leng–Sawhney 2024: every large odd N = p₁+p₂+p₃ with p_i missing a digit (large base) | x^{1−c} | digits + Vinogradov circle method | 3 | 2 (on the plane Σp_i = N) | **abstract only** (2409.06894) |
| 19 | Jia: primes with {αp} < p^{−9/28} | x^{19/28} | exponential sums (Vinogradov-type bilinear sums with e(αmn)) | 1 | 1 | **read (cited)**: FM Table 1 (γ,θ,ν) = (19/28, 9/28, 1/28) |
| 20 | Beatty primes ⌊αn + β⌋ (Vinogradov) | positive | exponential sums over primes | 1 | 1 | **memory, unverified** |
| 21 | Piatetski-Shapiro primes ⌊n^c⌋: asymptotic π_c(x) ~ x^{1/c}/log x for 1 < c < 12/11 (P-S), extended to 2817/2426 (Rivat–Sargos); lower bound to 13/11 (Jia) and beyond | x^{1/c} | exponential sums e(h n^{1/c}) (van der Corput) in Type I/II sums (Vaughan/Heath-Brown identities, Harman's sieve) | 1 | 1 | **read (cited)**: Guo–Guo–Lu 2505.10391 l. 1–90 (their own c < 1.1612, **abstract only**, fresh) |
| 22 | Shao–Sun 2026: finite-complexity linear equations in P-S primes (γ near 1) | x^{γ} | nilsequence discorrelation (Gowers) | ≥ 3 | ≥ 2 | **abstract only** (2605.18676) |

**Is Piatetski-Shapiro a parity break or within sieve reach?** *Our analysis*, using the FM framework: the set
{⌊n^c⌋} has Type I information to some level, and by FM Thm 2.1 a non-trivial Type II range is necessary for
every γ < 1, so a sieve with Type I data alone cannot produce P-S primes; it is a parity break in the formal sense.
But the Type II input is cheap: since 1_{P-S}(m) ≈ c-dependent smooth weight + Σ_h e(h m^{γ}) with γ = 1/c close to
1, the Type II sums reduce to bilinear exponential sums Σ α_m β_n e(h (mn)^γ), which van der Corput bounds without
any arithmetic of the sequence. The "parity-breaking information" is that a dense-ish Fourier-tame set cannot
correlate with the λ-fake. That is why the range is c < ~1.2 and not c < 2; near c = 2 (the n² + 1 analogue)
exponential sums give nothing (**our analysis**; the comparison with n² + 1 is made by Guo–Guo–Lu l. 22, **read**).

### A3. Spectral / automorphic input (GL(2), Kloosterman sums)

| # | result | density | Type II from | prime conds | variables | status |
|---|---|---|---|---|---|---|
| 23 | Duke–Friedlander–Iwaniec 1995: roots ν/p of x² ≡ a mod p equidistributed, p prime ("x/p in a short interval") | not a thin set of integers: primes weighted by a root statistic | Kloosterman sums / Poincaré series; (γ,θ,ν) = (1/2, 0, 1/3) | 1 | 1 | **read (cited)**: FM Table 1 l. 144 |
| 24 | Sarnak–Ubis 2015: horocycle flow at prime times | same as 23 | dynamics/representation theory of SL₂; (1/2, 0, 1/5) | 1 | 1 | **read (cited)**: FM Table 1; abstract seen in search list |
| 25 | Merikoski 2023 / Pascadi 2024 / Grimmelt–Merikoski 2025: P⁺(n²+1) > n^{1.279}, n^{1.3}; P⁺(n²+h) > n^{1.312} | — (largest prime factor, Harman's sieve) | Deshouillers–Iwaniec bounds for Kloosterman sums; large sieve for exceptional Maass forms | — (detects a large prime *factor*, not prime values) | 1 | **abstract only** (1908.08816, 2404.04239, 2505.00493) |
| 26 | **Grimmelt–Merikoski–Pandey–Pascadi 2026:** Σ_{n²+h≤X} Λ(n²+h) = (1+O(ν))S_h X^{1/2} for all but ≪ H/(log X)^C of h ≤ H = X^{1/2−ν}; ≥ 0.098 S_h(X−h)^{1/2} for almost all h with X^{2/5} ≤ H ≤ X/2; Σ_{h≤H}Σ_n μ(n²+h) ≪ νHX^{1/2} | per h: x^{1/2}; union over h: x^{1−o(1)} | Harman's sieve with Type I (d ≤ X^{1/2−η}), Type I₂ (quadratic divisor problem τ(r²+h), spectral, uniform in h and level), Type II for X^{ν+η} < N < X^{−η}H^{1/2}: Cauchy–Schwarz on m gives a binary quadratic form n₁r₂² − n₂r₁² whose representation function is "morally a GL(2) Fourier coefficient"; a **second Cauchy–Schwarz over the h-average** gives smooth sums for Voronoi (l. 160–175). Type II non-trivial for H ≥ X^{1/3+ε}; "hard barrier at 1/3" | 1 | 2 (n, h), **h averaged** | **read** (2610.41356 §1, l. 1–200). Fresh preprint; AI statement (LLMs used for write-up and checking routine details); footnote reports an unverified ChatGPT check |
| 27 | Baier–Zhao: (1.1) asymptotic for Λ(n²+h) for almost all h, X^{1/2+ε} < H < X/2 | — | large sieve for squares (intervals [n², n²+H] overlap; the method "fails completely past" X^{1/2}) | 1 | 2, h averaged | **read (cited)**: GMPP l. 40–60 |

GMPP's comparison (l. 125–131, **read**): for the twin analogue n(n+h), the analogue of Baier–Zhao holds for
H ≥ X^{8/33+ε} and of their Thm 1.3 for H growing arbitrarily slowly (MRT); "the irreducible case n² + h appears to be
significantly harder".

### A4. Euler products / multiplicative structure of the set (one variable)

| # | result | density | Type II from | prime conds | variables | status |
|---|---|---|---|---|---|---|
| 28 | Primes in short intervals: asymptotic for (x − x^α, x], α > 7/12 (Huxley; 7/12 − o(1) Heath-Brown); correct order for α = 0.525 (Baker–Harman–Pintz) | x^{α−1} relative | zero-density / mean values of Dirichlet polynomials (ζ) | 1 | 1 | **read (cited)**: MMT 2401.17570 l. 50–57 |
| 29 | Linnik's least prime in progressions (q^5, Xylouris) | — | zeros of L(s,χ), or (MMT) none | 1 | 1 | **read (cited)** MMT l. 25–35 |
| 30 | Matomäki–Merikoski–Teräväinen 2024: a sieve detecting primes in level sets {f(n) = a} of a multiplicative f: ℕ → G (G finite abelian), giving L-function-free Linnik (p ≤ q^{350}) and primes in (x − x^{39/40}, x] | — | multiplicative closure of the set + hypothesis (A4) "mass in index-2 cosets" for primes; Remark 1.5: (A4) "ensures that we do not claim to overcome the parity barrier, and the theorem would be false without" it (λ is the counterexample) | 1 | 1 | **read** (2401.17570 §1, Thm 1.4, Rem. 1.5) |
| 31 | Ramaré–Walker 2016: a product of exactly three primes ≤ x^{1/3} in every invertible class mod q ≤ x^{1/16} ("a footnote in parity breaking") | — | multiplicative (group) structure | — (E₃, not primes) | 1 | **abstract only** (1610.05804) |
| 32 | Gaussian primes in narrow sectors; primes x² + y² with |y| small (Kubilius, Coleman, Harman–Lewis) | thin | Hecke Größencharaktere of ℚ(i) (an Euler product of the ring: this class straddles A1 and A4) | 1 | 2 | **memory, unverified** |

### A5. Several prime conditions with a free averaged parameter

| # | result | prime conds | free parameter | status |
|---|---|---|---|---|
| 33 | Vinogradov: every large odd N = p₁+p₂+p₃ | 3 | 2-dim plane; circle method, Type II = Vinogradov's bilinear exponential sums | **memory, unverified** |
| 34 | Green–Tao 2008: arbitrarily long APs in primes | k | common difference d (and start); Szemerédi + transference into a pseudorandom majorant built from GY sieve weights | **abstract only** (math/0404188) |
| 35 | Green–Tao–Ziegler: asymptotics for finite-complexity systems of linear forms in primes; (n, n+2) is excluded (two affinely dependent forms in one variable = infinite complexity) | t | ≥ 2 free variables | **memory, unverified** |
| 36 | Matomäki–Radziwiłł–Tao: Hardy–Littlewood for Λ(n)Λ(n+h) for almost all h ≤ H, H ≥ X^{8/33+ε}; Chowla-type for slowly growing H | 2 | shift h | **read (cited)**: GMPP l. 125–131; MAP §3.3 |
| 37 | Tao 2016: logarithmic two-point Chowla, Σ λ(n)λ(n+h)/n = o(log x) — averaged over scales, about λ, not primes | (λ, not Λ) | logarithmic scale average | **read** in A16 |
| 38 | Teräväinen 2018: binary Goldbach for almost all even n with primes of the form x²+y²+1; ternary Goldbach; 3-APs | 2–3 | n averaged | **abstract only** (1611.08585) |
| 39 | Lichtman 2026: Σ_{p≤x} μ(p+2) ≪ π(x)(log x)^{−1/2+ε} | sign on shifted primes, no prime count | none (fixed shift), but a bulk statement | **abstract only** this round; A6: stated, not proved in the paper |

### A6. Conditional: exceptional characters

| # | result | status |
|---|---|---|
| 40 | Heath-Brown 1983: if L(s,χ) has β₀ = 1 − 1/(η log q), η ≥ 10, then Σ_{n≤X}Λ(n)Λ(n+h) = XS_h + O_h(X/log log η) for X ∈ [q^{250}, q^{500}] | **read (cited)**: Matomäki–Merikoski 2112.11412 l. 30–50 |
| 41 | Tao–Teräväinen 2021 (error X/log^{1/20}η); Matomäki–Merikoski 2021: uniform in h = O(X), with Goldbach consequences | **read** (2112.11412 l. 30–110) |
| 42 | Friedlander–Iwaniec "illusory sieve"; FI 2016 "Twin primes via exceptional characters" | **abstract only** (1607.03261) |
| 43 | Merikoski 2021: under infinitely many exceptional characters, infinitely many primes a² + b⁸ (lower-bound sieve needing less arithmetic information) | **abstract only** (2108.01355) |

This is the **only** mechanism in the catalogue that produces Λ(n)Λ(n+2) with h fixed. Its parity-breaking content
is that λ ≈ χ on the primes in a range, so λ becomes a character and the pair (n, n+2) becomes a Type I object;
see MAP §3.6.

### A7. Not parity breaks (and why)

- **Chen's theorem** (p + 2 = P₂ infinitely often; switching principle). **memory, unverified** for the statement
  details. *Our analysis* of why it is not a break: the target "p + 2 has at most two prime factors" contains both
  parities of Ω(p+2), so Selberg's fake (which only forbids distinguishing Ω odd from Ω even) does not obstruct a
  lower bound. The prime condition on p is supplied by one-variable information (Bombieri–Vinogradov); the switching
  step bounds #{p : p + 2 = p₁p₂p₃} from *above* by sieving the sequence {p₁p₂p₃ − 2}, whose Type I data comes again
  from Bombieri–Vinogradov for convolutions. Only upper bounds and a both-parities target: nothing parity-blocked
  is ever counted.
- **Bredikhin / Linnik** (p = a² + b² + 1, asymptotic for Σ_{p≤x, p≡3(8)} r(p−1)): **read** (FI 1807.06648, Thm 1).
  Shifted primes against a divisor-type weight r = 4(1∗χ); proved by "Dirichlet divisor switching" and
  Bombieri–Vinogradov. Type I in disguise; the count without multiplicity, ≍ x/(log x)^{3/2}, is a semi-linear sieve
  result (Iwaniec), again not parity-blocked. Same class: Nath–Xie 2025 (p−1 sum of two squares and p+2 = P_k;
  vector sieve; **abstract only**, 2501.16723); Dartyge–Rivat–Swaenepoel 2025 (reversed primes almost prime;
  **abstract only**). These matter for us: they are what *is* reachable on the sequence of shifted primes.
- **Zhang / Maynard–Tao / Polymath** (bounded gaps): **memory, unverified** (MAP §1 carries them as [lit]). *Our
  analysis*: the GPY/Maynard sum Σ_n w(n)Σ_i 1_P(n+h_i) is a sum of one-variable counts (primes in progressions to
  level x^{1/2} or beyond), weighted by Type I sieve weights; the conclusion "two of the n + h_i are prime" comes from
  a pigeonhole over k ≥ 3 shifts, never from detecting a prime at a prescribed shift. Parity forbids gap 2 for all
  such sieve arguments (gap 6 under GEH is optimal; MAP §1).
- **Level of distribution beyond 1/2** (BFI, Maynard, Lichtman 66/107, Pascadi 5/8): Type I information for fixed
  residue, well-factorable weights. Upper bounds for twins and Goldbach (Lichtman 2309.08522, **abstract only**).
  No parity content.
- **Goldston–Graham–Pintz–Yıldırım**: bounded gaps between E₂ numbers. *Our analysis*: E₂ numbers have
  one-variable distribution in progressions (they are convolutions of primes), so this is the GPY pigeonhole
  applied to E₂, not a break (**title only**, 0803.2636).

---

## B. Q1 — Is the dichotomy exhaustive? Any two-prime-condition, fixed-relation result?

**Tabulated by (free variables, prime conditions)** (*our analysis of the catalogue above*):

| (variables, prime conditions) | known unconditionally? | examples |
|---|---|---|
| (1, 1), linear, structured set | yes | PNT, short intervals, Linnik, Beatty, P-S, digits (14–21, 28–30) |
| (1, 1), polynomial of degree ≥ 2 | **no** | n² + 1 open; GMPP needs h averaged (= (2,1)) |
| (1, 2) or more | **no** | twins, Sophie Germain, (p, p² + 2): all open |
| (2, 1) | yes | FI, HB, HBM, Maynard norms, Merikoski, Pratt, GMPP (with h as the 2nd variable) |
| (2, 2) | yes | HB–Li, Fouvry–Iwaniec, LSX; MRT (n, h) for almost all h |
| (2, 3) | yes | Green–Sawhney, Vinogradov, 3-APs |
| (d, t), finite complexity | yes | Green–Tao–Ziegler |

1. **Is the dichotomy exhaustive?** As phrased ("single prime condition on a thin structured set" vs "several prime
   conditions with a free averaged parameter") it is *almost* exhaustive but mislabels one class: HB–Li,
   Fouvry–Iwaniec, LSX and Green–Sawhney have 2–3 prime conditions **and** no averaged parameter in the MRT sense;
   their extra freedom is the second variable of a norm form. A sharper statement that fits every entry read:
   *every known unconditional result has at least two free integer variables, unless it has exactly one prime
   condition, which is a linear form evaluated on a set with Euler-product, multiplicative-group or additive-Fourier
   structure.* Twin primes are (1, 2). So is Landau's n² + 1 in the sense that matters: one variable, a prime
   condition of degree 2.
2. **Any result with two prime conditions at a fixed relation in one variable (like p, p+2), in any thin set?**
   **None found** in this round, unconditionally, over ℤ. The nearest:
   - HB–Li (p and a² + p⁴): two prime conditions, but the relation has a free variable a;
   - Green–Sawhney: three conditions, two variables; their own remark shows that when the configuration degenerates
     to one variable (x² + 4 with x prime) they cannot do it (2-adic reason; see the note under A1);
   - Leng–Sawhney (digits + ternary Goldbach): fixed relation p₁+p₂+p₃ = N, but a 2-dimensional solution set;
   - Siegel zeros (conditional) and F_q[T] (A11): the only settings where (p, p+2) itself is reached.
   **Caveat**: this is "not found among ~45 sources searched", not a theorem that none exists.

---

## C. Q2 — The distinct mechanisms, and whether each applies to a_k = 1[k − 2 prime]

(Twin primes = primes in the sequence a_k = 1[k − 2 prime], of density 1/log x; FI's sieve needs (R3) and (B) for it,
MAP §3.7.) Each verdict below is **our analysis** unless a source is named.

| mechanism | used by | does it apply to a_k = 1[k−2 prime]? |
|---|---|---|
| M1 Euler product / L-functions (one variable) | short intervals, Linnik, Selberg–Delange, Hecke characters | No: n ↦ 1[n − 2 prime] is not multiplicative and has no Dirichlet series with an Euler product (MAP §3.2). |
| M2 Multiplicative-group structure of the set (MMT sieve) | MMT 2024, Ramaré–Walker | No: needs the set to be a level set of a multiplicative f: ℕ → G and an index-2-coset input (A4) about primes; {k : k − 2 prime} is not such a level set, and (A4) for the pair would itself be a twin-type statement. |
| M3 Norm form / ring structure | entries 1–13 | No: k − 2 prime is not a norm condition in any ring; encoding the pair as k² − 1 = (k−1)(k+1) uses the split algebra ℚ × ℚ, whose "Hecke characters" are pairs of Dirichlet characters (M1 again), and every ring encoding makes the prime pair an even target (MAP §2.13, proved here). |
| M4 Additive Fourier structure of the set | 14–22 | No: 1̂_A for A = P + 2 is a shift of the primes' own exponential sum, so the count is the binary integral ∫ \|Λ̂(α)\|² e(2α) dα, and the minor arcs are bounded only by Parseval, which is as large as the main term. Digits work because ‖1̂_A‖₁ is small and its large values sit at b-adic rationals; for P + 2 the large values sit at all rationals with small denominator, exactly where Λ̂ is large. |
| M5 GL(2) spectral theory after Cauchy–Schwarz | 23–27 (DFI, Merikoski, Pascadi, GMPP) | Not as it stands: the input is a smooth variable (r in r² + h) whose Cauchy–Schwarz square becomes a representation function of a binary quadratic form, an automorphic coefficient. For Σ α_m β_n Λ(mn − 2) there is no smooth variable; Cauchy–Schwarz over m returns Σ_m Λ(n₁m − 2)Λ(n₂m − 2), prime pairs again. The dispersion method does handle Λ(k − 2) against divisor-type weights (Linnik, Bredikhin, BFI), which is Type I. |
| M6 Average over a free shift / parameter | MRT, Baier–Zhao, GMPP, Teräväinen, Green–Tao | Applies to Λ(n)Λ(n+h) for almost all h ≤ H, H ≥ X^{8/33+ε}; no route from almost all h to h = 2 (floor, collapse, Gowers invisibility: MAP §3.3). |
| M7 Gowers-norm technology as a Type II engine | Green–Sawhney, Leng–Sawhney, Shao–Sun, GTZ | Only inside a structure with ≥ 2 free variables (finite complexity, or a norm form); (n, n+2) is infinite complexity, and a single-shift deviation is O(1/x) in every Gowers norm (MAP §2.21 J4). |
| M8 Exceptional character | HB 1983, FI, Tao–Teräväinen, Matomäki–Merikoski | **Yes**, directly gives Σ Λ(n)Λ(n+h) ~ XS_h (entries 40–41), but only in a range of X tied to a Siegel zero; excluded under GRH. |
| M9 Function-field discriminant (Pellet) | Sawin–Shusterman | Yes in F_q[T]; no integer avatar (A11; MAP §3.6). |

**Verdict on MAP §3.4.** The sentence "only two kinds of method are both edge and sign" is contradicted by M2, M4,
M5, M6 and M7 (all unconditional, all counting primes, i.e. edge and sign): it should be repaired (Headline 1). What
the map needs from §3.4 is that none of them reaches a fixed shift of the primes, and that holds for every mechanism
in the table except the conditional M8 and the characteristic-p M9.

---

## D. Q3 — Which mechanism looks closest, and what exactly is missing

Two candidates, two different gaps (**our analysis**):

1. **M8 (exceptional character)** is the only mechanism that actually yields twin primes. What is missing is the
   Siegel zero itself, and the programme works under GRH, which excludes it. Its unconditional trace is
   "λ ≈ a character on the primes of a range" (MAP §3.6, T14); no unconditional version is known.
2. **M5 (dispersion + spectral)** is the closest unconditional one, for three reasons: it already works on the
   shifted primes as a sequence (Linnik and Bredikhin's p − 1 against r = 4(1∗χ); BFI-type levels beyond 1/2 for the
   fixed residue −2, Type I); in GMPP 2026 it broke parity for the first time on a polynomial sequence that does not
   factor over a number field; and GMPP's sequence n² + h is the irreducible sibling of the map's core name 3,
   λ(k² − 1). What is missing, precisely:
   - (a) **A smooth variable inside the Type II sum.** GMPP's Type II reaches X^{ν+η} < N < X^{−η}H^{1/2} because r
     in r² + h is smooth; after Cauchy–Schwarz the off-diagonal is a representation count of n₁r₂² − n₂r₁², an
     automorphic object, so Voronoi applies. For k = p + 2 = mn both factors are rough, and the off-diagonal is
     Σ_m Λ(n₁m − 2)Λ(n₂m − 2): the twin problem along dilated forms, with no automorphic object in sight. This is
     the "Type II × Type II with no smooth variable" window of MAP §3.7.
   - (b) **The average over h.** GMPP's second Cauchy–Schwarz is over h; it is what creates smooth sums, and their
     Type II is non-trivial only for H ≥ X^{1/3+ε} ("hard barrier at 1/3", l. 105). At a single h the method gives
     nothing, the same collapse as M6.
   - (c) **The Type II range.** FI's (B) for shifted primes needs N up to about x^{1/2} (MAP §3.7); GMPP's range ends
     at H^{1/2}X^{−η} ≤ X^{1/4}.

   In short: GMPP is a parity break for (2 variables, 1 prime condition, h averaged); twins need (1 variable,
   2 prime conditions). The gap is two steps, not one: remove the h-average, then replace the smooth square r² by a
   prime.

---

## E. Items a referee would ask about that this round did not cover

- Iwaniec 1972 (primes φ(x, y) + A, quadratic in two variables) and Friedlander–Iwaniec's "Hyperbolic prime
  number theorem" (2009): not found on arXiv; not opened.
- Heath-Brown 2001 and Heath-Brown–Moroz 2002/2004 themselves (Acta; PLMS): not opened; only cited statements.
- Sawin–Shusterman for (1, 2) in F_q[T] is in A11; the Bateman–Horn analogues there should be cross-referenced.
- Whether an "almost all dilation pairs (n₁, n₂)" theorem for Σ_m Λ(n₁m − 2)Λ(n₂m − 2) exists (needed in D 2(a)):
  not searched. Averaging over multiplicative dilations is not the additive h-average of M6, and no read source
  treats it.
- Drappeau–Hanna (Thue–Morse and Rudin–Shapiro at primes in number fields, 2001.07017) and Forni–Kanigowski–
  Radziwiłł (horocycle at E₂, 2409.16687): titles only.

## F. Novelty claims checked

None made in this report. The tabulation by (variables, prime conditions) in §B is an observation about the sources
listed here, not a claim about the literature as a whole; no source stating it was found or searched for.

## G. Proposed LITERATURE.md entries (for the session agent to add; this report edits nothing else)

| key | source | status |
|---|---|---|
| GMPP26 | Grimmelt–Merikoski–Pandey–Pascadi, arXiv:2610.41356 v1 | read §1; fresh; AI statement |
| GS24 | Green–Sawhney, arXiv:2410.04189 v3 | read Thm 1.1, §1.1–1.2 |
| HBL15 | Heath-Brown–Li, arXiv:1504.00531 | read intro |
| FI98a | Friedlander–Iwaniec, math/9811185 | read abstract, pp. 945–948 |
| FMy table | Ford–Maynard 2407.14368 Table 1 | read |
| Mer23 | Merikoski, arXiv:2302.11331 | read abstract, §1 |
| MM21 | Matomäki–Merikoski, arXiv:2112.11412 | read §1 |
| MMT24 | Matomäki–Merikoski–Teräväinen, arXiv:2401.17570 | read §1 |
| May19s | Maynard, "Digits of primes", arXiv:1910.13402 | read §2, §6 |
| GGL25 | Guo–Guo–Lu, arXiv:2505.10391 | read intro (P-S history) |
| FI18 | Friedlander–Iwaniec, "On a theorem of Bredihin and Linnik", arXiv:1807.06648 | read Thm 1 |
| others | 1507.05080, 2112.03617, 1806.02699, 1809.10755, 1604.01041, 1105.3895, 1307.0398, 2409.06894, 2503.05396, 2108.01355, 2012.05675, 1607.03261, 1611.08585, 2501.16723, 2605.18676, 1610.05804, math/0404188, 1908.08816, 2404.04239, 2505.00493, 2309.08522 | abstract only |
