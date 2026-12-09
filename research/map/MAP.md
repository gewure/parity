# Where the parity barrier sits: a map, method by method

*J. Reichardt's parity programme, 7–8 December 2026. Written by Claude (claude-opus-5-5) in sessions directed by Reichardt.
Every statement carries its status: **[Lean]** formally verified in Lean 4/Mathlib in `research/lean/Parity` (statements
checked by a fresh reader where noted), **[proved here]** proved on paper and read adversarially by AI instances,
**[lit]** from the literature (read by an AI reader unless marked otherwise), **[num]** numerical, finite, not evidence for
anything asymptotic, **[heur]** heuristic. Nothing here has been read by a human specialist. Nothing here proves, or makes
progress on, the twin prime conjecture; this document maps why.*

---

## 0. The map in one page

**The goal.** Infinitely many primes p with p + 2 prime. Equivalent to Σ_{n≤x} Λ(n)Λ(n+2) → ∞; conjecturally
~ 2C₂ x (Hardy–Littlewood).

**The barrier.** Sieve methods see a sequence only through its distribution in progressions ("Type I data"). Selberg's
weights 1 + λ(n) (λ = Liouville) have the same Type I data as the constant 1 but vanish on every prime; for pairs, the weights
1 − λ(n)λ(n+2) vanish on every twin pair (Polymath8b). So no argument that uses only such data can count primes or twins
**[Lean: `parity_barrier_primes_dense`, `parity_barrier_twins_dense`; the earlier `parity_barrier_primes/_twins` were trivially true, B28]**.

**The coordinate system.** Encode Ω(n) (number of prime factors with multiplicity) as G(z, w) = Σ_{n≤x} z^{Ω(n)}w^{Ω(n+2)}.
Twins are the coefficient of zw **[Lean: `jointCount_one_one`]**. In these coordinates every method has a *visible region*,
and the barrier is a statement about where those regions are.

**What every known method sees** (§3):

| kind of information | sees | blind to |
|---|---|---|
| sieve (Type I) | the even part in z near 0; the right half-plane for the λ-fake | the odd part (primes), the left half-plane |
| one variable at a time (Euler products, Selberg–Delange, RH/GRH, primes in progressions) | everything about n alone | correlations between n and n + 2 |
| averages over the shift h (circle method, dispersion, Matomäki–Radziwiłł–Tao, Gowers norms, inverse theorems, entropy decrement) | prime pairs for almost all h ≤ H, H ≥ x^{8/33+ε} (MRT); for Goldbach, under GRH, windows (log N)^{6+ε} (KPP) | any single h: a floor near log x, and a single-shift deviation is O(1/x) in every Gowers norm |
| bilinear (Type II) sums for p + 2 | would break parity | nothing is known in the critical window near √x |
| a formula for μ that needs no factoring | in F_q[T]: everything (twin primes are a theorem there) | over ℤ: no such formula; its integer avatar (a Siegel zero) is excluded by GRH |

**The irreducible core** (§5): three equivalent names for the missing idea:
1. Friedlander–Iwaniec's condition (B) for p + 2: bilinear sums Σ_m |Σ_{n~N} γ(n)μ(mn)1[mn − 2 prime]| small for N near √x;
2. Murty–Vatwani's condition: Λ(n)μ(n+2) equidistributed in progressions (with Elliott–Halberstam);
3. control of λ at the values of the quadratic k² − 1 = (k−1)(k+1) at the edge (numbers with few prime factors) — equivalently
   (Helfgott) of Selmer parity over the prime-indexed subfamily E_{p+1} of a suitable family of elliptic curves. (Over the
   whole family it is binary Chowla, the barrier's own hypothesis: F18.)

---

## 1. The problem and the formal statements

- `Parity.TwinPrimeConjecture := Set.Infinite {p | p.Prime ∧ (p+2).Prime}`; equivalent to the twin count being unbounded
  **[Lean: `twinPrimeConjecture_iff_countUnbounded`]**; implied by Hardy–Littlewood with any positive constant **[Lean:
  `twinPrimeConjecture_of_twinAsymp`]**.
- Status of the problem **[lit]**: open. Known: bounded gaps (Zhang; Maynard–Tao: gaps ≤ 246; ≤ 6 under the generalised
  Elliott–Halberstam conjecture, and 6 is optimal for sieve methods, Polymath8b); Chen: p + 2 has at most two prime
  factors infinitely often; prime pairs (p, p + h) for almost all h ≤ H, H ≥ x^{8/33+ε} (Matomäki–Radziwiłł–Tao).
- The working assumption of the programme (at Reichardt's direction): RH and GRH for Dirichlet L-functions, of which a
  machine-checked proof was announced in Nov 2026 (Alpöge with Claude; certified by the Lean FRO for Mathlib's statement;
  no paper; not refereed) **[lit]**. Every use is labelled.

## 2. The coordinate system (the z-plane)

| object | definition | fact |
|---|---|---|
| joint spectrum | T(a, b) = #{n ≤ x : Ω(n) = a, Ω(n+2) = b} | T(1,1) = twin count **[Lean]** |
| joint transform | G(z, w) = Σ_{a,b} T(a,b) z^a w^b | the phase family e^{iθΩ} carries exactly this information **[num T2]** |
| one-variable transform | gen(z) = Σ_{n≤x} z^{Ω(n)} | Selberg–Delange: x(log x)^{z−1}H(z)/Γ(z) + O(x(log x)^{Re z−2}), \|z\| ≤ R < 2 **[lit]** |
| Selberg's fake | Σ(1+λ(n))z^{Ω(n)} = gen(z) + gen(−z) | **even** in z **[Lean: `selbergGen_eq`, `selbergGen_even`]** |
| gap-2 fake | Σ(1−λ(n)λ(n+2))z^{Ω(n)}w^{Ω(n+2)} = G(z,w) − G(−z,−w) | odd under (z,w) ↦ (−z,−w) **[Lean: `gap2_weight_mul_pow`, `gap2Gen_eq`, `gap2Gen_odd'`]** |
| boundary line | w = −z | [z²]G(z, −z) = −(twin count), exactly **[Lean: `boundary_coeff_two`]** |

**Reading the plane.** z ↦ −z is a *rotation* by π in ℂ, not a mirror (the mirror is z ↦ z̄). Selberg's ambiguity is that
rotation. On the imaginary axis the rotation equals the mirror, and the fake is exactly as large as the signal for every x
**[Lean: `norm_selbergGen_sub_of_re_eq_zero`]**; on the right half-plane it is negligible, on the left dominant
**[Lean: `selberg_ambiguity_negligible_compact`, `selberg_ambiguity_dominant_compact`, under Selberg–Delange alone]**. The
prime count is the *odd* part at 0, the derivative, obtained by comparing +0 and −0: the sieve cannot tell +0 from −0.

**The Lee–Yang picture** (ROADMAP §2.27). Selberg's fake is even in z, like an Ising model in its field; on the imaginary
axis it is real-valued, so its zeros sit on that axis **[Lean: `selbergGen_imAxis`, `selbergGen_zero_of_sign_change`]**,
the boundary line of P1. The true transforms have no zeros near the axis **[num to 10⁷]**: gen_x has zeros at −1/π(x),
near −1 (its distance measures Σλ(n)), and on a ring near |z| = 2 (condensation into the prime 2); the shifted-prime
slice P_x(w) = Σ_p w^{Ω(p+2)} has a zero near −1 whose distance measures Σ_p λ(p+2) (core name 2). Weighting twins by
1 + d moves a real zero into the origin and a line of zeros onto the imaginary axis as d → −1. In this language a
breakthrough is a *structural zero-free theorem* for P_x near the imaginary axis; proving it by the argument principle
costs the same as the precision budget (§3.5).

## 3. Kinds of information, and what each reaches

### 3.1 Type I (sieve) information
- **Reaches:** upper bounds of the right order; almost-primes (Chen's P₂); bounded gaps when combined with one-variable
  information (Maynard–Tao).
- **Stops:** cannot count primes or twins **[Lean barrier theorems; Selberg; Bombieri's asymptotic sieve]**. With level
  x^{1−ε} (Elliott–Halberstam) the ambiguity is one parameter (Bombieri) **[lit]**; below level 1 it is a function space
  (Ford–Maynard Thm 6.4; Ford 2004) **[lit]**, so no finite set of sign facts can replace EH.
- **Exact location:** sieve data determine the even part of gen near 0, not the odd part (§2). The full sieve-visible region
  is not known; the λ-fake shows it excludes the closed left half-plane; other fakes enlarge the blind region under weak
  criteria **[proved here; third reading]**.

### 3.2 One variable at a time
- **Reaches:** everything about Λ(n) alone: PNT, primes in progressions, primes in short intervals; under RH errors x^{1/2+ε}.
  In the z-plane: Selberg–Delange, which *does* break parity in one variable, because Σ z^{Ω(n)}n^{−s} = ζ(s)^z·(holomorphic)
  and ζ's zero-free region is analytic, not sieve, information **[lit]**.
- **Stops:** the shifted pair has no Euler product: n ↦ z^{Ω(n)}w^{Ω(n+2)} is not multiplicative **[elementary]**.
- **RH/GRH** (assumed): improve level and error terms but give no twin statement; zero statistics (pair correlation beyond
  |α| = 1, Goldston–Montgomery) are equivalent to averaged prime-pair statistics, never a fixed gap; GRH + pair correlation for
  Dirichlet L-functions may give Elliott–Halberstam (Kandhil–Languasco–Moree 2026, abstract only). **Zero statistics deliver
  the level, not the parity.**

### 3.3 Averages over the shift
- **Reaches:** Hardy–Littlewood for almost all h ≤ H with H ≥ x^{8/33+ε} (MRT); Goldbach for almost all even numbers in
  windows (log N)^{6+ε} under GRH (Kaczorowski–Perelli–Pintz); Chowla on average over slowly growing shift windows (MRT 2015).
- **Stops, three ways:**
  1. *The floor.* MRT: averaging arguments fail below H ≈ log x even under GRH/GLH/EH (the h = 0 term dominates) **[lit]**.
  2. *The collapse.* From almost all h to h = 2 needs an exceptional set smaller than one; known methods leave ≈ H^{1/2}
     **[lit, KPP]**. The only exact relation between different shifts that respects Ω is dilation, Σ_{p|n}z^Ω w^Ω(·;2p) =
     zw·G_{x/p}(·;2), with transmission factor zw: lossless on |z| = |w| = 1 (why entropy decrement reaches Chowla) and r² at
     the twin corner **[proved here, §2.10 N4]**.
  3. *Invisibility.* ‖f‖_{U²}⁴ ∝ N^{−3}Σ_h|Σ_n f(n)f̄(n+h)|²: a deviation of size x at a single h changes it by O(1/x); a
     total absence of twins is invisible to every Gowers norm and inverse theorem **[proved here, §2.21 J4]**.
- **Numerics:** prime-pair counts across h ≤ 2000 are about half as dispersed as Poisson; random models sieved to depth y
  reproduce this as y grows: it is local structure, already in the singular series **[num, §2.24]**.

### 3.4 The edge versus the bulk
- Entropy-decrement and divisibility-graph methods (Tao; Helfgott–Radziwiłł; Pilatte; the 2026 preprints of Lü–Wang–Wu and
  Lichtman) see the sign of λ, but only on integers with many prime factors in prescribed ranges; integers without them form an
  exceptional set bounded trivially, of density ≥ (log x)^{−1+o(1)}, and **every twin prime is in it** **[lit, A6]**.
- Sieves are the opposite: they reach integers with few prime factors but not the sign.
- *Corrected 8 Dec (F19, A17):* an earlier version said only two kinds of method are both edge and sign. The catalogue of
  known parity breaks (A17, 43 entries) shows more. Every known unconditional parity break over ℤ takes its Type II
  information from one of: an Euler product / multiplicative structure of the set; a norm-form (ring) structure
  (Friedlander–Iwaniec x² + y⁴, Heath-Brown x³ + 2y³); additive Fourier structure of the set (digits: Mauduit–Rivat,
  Bourgain, Maynard; Piatetski-Shapiro, Beatty); GL(2) spectral theory after Cauchy–Schwarz (Duke–Friedlander–Iwaniec,
  Merikoski); dispersion with Poisson/Voronoi in a smooth variable plus an average over a shift (Grimmelt–Merikoski–
  Pandey–Pascadi 2026, unrefereed: their Type II is not spectral, A18); or an average over a second free variable (MRT, Green–Sawhney).
  **None reaches one free variable with two prime conditions, such as (p, p + 2)** **[lit A17; "not found", not proved]**.
  For the ring mechanism and pairs, a prime
  pair is always a product of *two* prime elements in any ring encoding, an even target **[proved here, §2.13]**, and the
  thin-variable large sieve needs a non-square discriminant (Xiao) **[lit]**.

### 3.5 A precision budget (the exchange rate)
On the line w = −z the twin signal has size x(log x)^{−2} at every radius r = |z|, while the trivial bound is
x(log x)^{2r−2}: a method must beat the trivial bound by (log x)^{−2r} at some r **[num T11: scaling within 2%]**. Sieves:
no saving; entropy methods: (log x)^{−c} at r = 1 only. On the slice of shifted primes, Σ_p w^{Ω(p+2)}, the twin
coefficient needs (log x)^{−1} against π(x) uniformly on a circle, with main terms; the 2026 claim (Lichtman, stated but not
proved in the paper) would give (log x)^{−1/2} at w = −1 only **[lit A6; num T12]**.

### 3.6 A formula for μ that does not factor (characteristic p)
- **Over F_q[T]** twin primes are a theorem (Sawin–Shusterman, p odd, q > 685090p², q fixed) **[lit]**. The only parity-
  breaking step: Pellet, μ(f) = (−1)^{deg f}χ(disc f), with disc f = ±Res(f, f′); since (f + 2)′ = f′, μ(f) and μ(f+2) are
  characters modulo the *same* f′, and the fixed-shift correlation becomes one character sum **[lit A11; §2.22]**.
- **Over ℤ:** no derivation (Der(ℤ) = 0), no additive Frobenius (the only ring endomorphism of ℤ is the identity), so no
  shift-invariant derivative **[elementary]**; every continuous character of Gal(ℚ̄/ℚ) into ±1 is Frobenian and, by
  Chebotarev, +1 on a positive density of primes, while λ = −1 on all primes **[elementary]**. The approximate version
  (λ ≈ a real character on the primes up to x) is the Siegel-zero scenario, which implies twin primes (Heath-Brown) and is
  excluded by GRH. Its finite-scale trace: λ(n) = (n/163) on 37-smooth n (ℚ(√−163) has class number 1), visible as a
  correlation 0.27 on [1000, 2000) that fades **[num T14]**.
- Keating–Rudnick's reversal f ↦ T^{deg f}f(1/T) exchanges short intervals with progressions, not shifts; a twin pair maps to
  another binary pair **[§2.22]**.

### 3.7 Bilinear (Type II) information for p + 2
- Friedlander–Iwaniec's asymptotic sieve: (R3) (level > x^{2/3}, absolute values, cubefree moduli) + (B) + side conditions
  ⟹ primes in the sequence; for a_k = 1[k − 2 prime] this is twin primes **[lit; statements in Lean as `hyp_FI_*`]**.
  FI: "we have no idea how to prove … (B)".
- Decomposing p by Heath-Brown's identity turns (B) into sums over the quadric ab − mn = −2 **[§2.18–2.19]**: covered pieces
  (Type I in a up to x^{1/2}); open: level beyond 1/2 for μ-convolutions in one progression, Type III, and the
  Type II × Type II pieces with no smooth variable, a window a ∈ [θ/2, 1 − θ/2] at Type I level x^θ that never closes for
  θ < 1 **[lit A10]**.
- The 2026 weighted estimates have (B)'s shape and enough saving, but at divisor scale exp((log x)^{0.2}) instead of x^{1/2}
  **[lit A6; §2.15]**.

### 3.7a Möbius-twisted sieve information (Hooley's condition), in Bombieri's setting
- Global cancellation Σ a_nμ(n) ≪ x(log x)^{−B}, together with sieve data at every level below 1, does not force primes.
  This answers Ford 2005's open k = 1 case **[here: paper-joint-barrier, Thm A; AI-read only]**.
- Cancellation on the multiples of every d ≤ x^{1/(7 log log x)} does not force primes either **[here: Thm A′]**.
- Cancellation at a fixed level x^α forces primes **[lit: Bombieri via Tao 2016, Murty–Vatwani mechanism; Prop. B]**.
- Open: levels x^{1/u} with u → ∞ and u < 7 log log x.

### 3.8 Arithmetic geometry (root numbers)
Root numbers are signs of functional equations (the mirror s ↔ 1 − s). Helfgott: in a one-parameter family,
W(E_t) = g·h·λ(M_E(t)); Dokchitser–Dokchitser: p^∞-Selmer parity = root number. With M_E = x² − y², binary Chowla for
λ(t−1)λ(t+1) is equivalent to equidistribution of Selmer parity in progressions **[lit A14]**; that is the barrier's own
hypothesis, not a way through it (F18). The parity-breaking version is the prime-indexed subfamily E_{p+1}, i.e.
Σ_p λ(p + 2). Both Selmer-statistics techniques reduce to the walls: moments of Selmer sizes are parity-blind
(Poonen–Rains), Markov chains need prime counts mod 2 **[ROADMAP §2.26]**. No independent control of Selmer parity is
known outside quadratic-twist families (where it is character-like); even the average root number over all curves is open.

## 4. Conditional routes to twin primes

| hypothesis | implies | status of the hypothesis | reference |
|---|---|---|---|
| Hardy–Littlewood (any constant) | twin primes | open | **[Lean R1]** |
| joint Selberg–Delange law + ∂z∂wF(0,0) > 0 | Hardy–Littlewood | open, ours as a formulation | §2.4 |
| Siegel zeros | twin primes | excluded by GRH | Heath-Brown 1983 |
| EH + Λ(n)μ(n+h) equidistributed in progressions | twin primes | open | Murty–Vatwani 2017 |
| (R3) + (B) + FI side conditions | twin primes | open | Friedlander–Iwaniec 1998 §9 |
| GRH + pair correlation of Dirichlet L-zeros | EH (level half only) | open; abstract only | Kandhil–Languasco–Moree 2026 |
| Selmer parity equidistribution in a family with M_E = x² − y² | Chowla for λ(t² − 1) (equivalent; the barrier's hypothesis, no twin) | open | Helfgott; A14; F18 |

In every chain the parity-breaking content sits in the last open hypothesis, and none of them is a statement about zeros.

## 5. The irreducible core

Three names, one missing idea:
1. **(B) for p + 2 in Friedlander–Iwaniec's window**: the Type II × Type II correlation over ab − mn = −2 with no smooth
   variable.
2. **Murty–Vatwani's condition**: Λ(n)μ(n+2) equidistributed in progressions.
3. **λ along the values of a quadratic polynomial at the edge**: twin parity is λ(k² − 1), Landau's problem is λ(k² + 1);
   equivalently Selmer parity over a prime-indexed subfamily (Helfgott; F18).

What the missing idea must do, in this map's coordinates: supply the part of G(z, −z) that is even under the double mirror,
near z = 0, with error o(x(log x)^{−2}), by information that is neither Type I, nor one-variable, nor an average over the
shift, and say how it reaches the single shift h = 2.

## 6. Ideas tested and rejected (with the reason)

| idea | verdict | reason | where |
|---|---|---|---|
| leave ±1 behind (phases, spectra) | dead | the phase family is the count table | T2, F1 |
| analytic continuation from the sieve-visible region | dead | the two models agree there and differ in the coefficient | §2.3 |
| quantum measurement / superposition | dead | no mathematical mechanism; every n has a definite Ω | §2.6 |
| "parity barrier = sign problem" | misleading | information barrier, not computational cost | §2.6 |
| splitting-type gradings (ℤ[i]) | dead | the ℤ[i]-Liouville function is χ₄ | §2.10 N6 |
| thin structured gap families as a FI second variable | dead | a prime pair is an even target; Λ₂-counting needs a family of size x^{1−ε} | §2.13 |
| finitely many sign facts below level 1 | dead | the ambiguity is a function space | §2.14 |
| shrinking the averaging window under GRH | dead | floor near log x; exceptional set ≈ H^{1/2} | §2.17 |
| tilted entropy decrement | dead | O(1) dilation scales at the twin radius, each losing r² | §2.18 I3 |
| the bulk middle k = p + 1 | dead | the fake does not depend on k | §2.18 I4 |
| dilated gap families {2p} | dead | the link reaches semiprime pairs only | §2.18 I5 |
| route Q (FI's (B) via the split quadric) | a re-identification | the open core is the problem itself | §2.19 |
| a Galois object with sign λ(n) | dead | Chebotarev; char p uses f's own roots | §2.20 |
| integer "reversal" | dead for twins | it exchanges intervals and progressions, not shifts | §2.22 |
| shift-invariant derivative (J1′) | dead | Der(ℤ) = 0; no additive Frobenius; relaxed form = Siegel zeros | §2.23, T14 |
| L-function families over the shift (J2) | no starting object | no family structure for Λ; Goldbach series has a natural boundary under RH + LI | §2.24 |
| inverse theorems / dichotomy (J4) | dead | a single shift is O(1/x) in every Gowers norm | §2.21 |
| Ax–Kochen transfer from F_q[T] | dead | transfers relate ℚ_p and F_p((t)), not ℤ and F_q[T] | §2.21 |
| chirality / chiral seeds | dead | seeds ≤ 2(log q)² under GRH; amplification only over smooth numbers | §2.25 M3 |
| root numbers / Selmer parity | exact bridge, no independent input | known equivalence (Helfgott) | §2.25 M4 |
| Selmer statistics (moments, Markov chains) for that family | dead | moments of Selmer sizes are parity-blind (Poonen–Rains 2.22(c); fake (x; 1/2)_∞); Markov chains need the prime count mod 2; alternating forms make parity = number of places (Lean) | §2.26, T15 |
| Thue–Morse analogy (Mauduit–Rivat) | open as an analogy | needs λ Fourier-small at the edge | §2.25 M5 |
| complex-rank automorphic objects (I2) | no starting object | none known | §2.18 |
| nature's ways to compute a ℤ/2 (topological index, SUSY localization, bootstrap, diffraction, Hückel, BEC, RG; N2–N10) | dead or interpretation | each maps to an Euler product, a continuous family / Frobenius (function fields only), or positivity | §2.27 |
| Lee–Yang zeros (N1) | reformulation, closed | a zero-free strip forces twins within the one-parameter family, but proving it costs the precision budget; the only product (Asano-contractible) structure is the CRT part, i.e. Type I, and parity sits in one global site (the large prime factors) | §2.27 |

**A pattern across the tested ideas [heur] (ROADMAP §2.34–§2.35, added 9 Dec with Reichardt's approval).** Every
statistic tried is either *aggregated and linear in the weight* (sums, moments, correlations, sieve counts) — then some
fake shares it and checklist item 1 fails — or *exact per element* (Fermat's test (p+2) | 2^{p+1} − 1, Wilson, the divisor
threshold σ(m) − m − 1 < √m) — then the fake fails it, but nothing about it can be estimated without factoring. A crack
needs a statistic that is **nonlinear in the weight and still estimable** at a fixed shift. The only estimable nonlinear
statistics known (Gowers norms) average over shifts.

Further rows for the table above: Fermat detector at the shift (passes item 1; inestimable: modulus moves with p);
divisor-sum detectors (atom invisible to moments); Chen switching (gains level, not parity); quaternion encoding of twins
(three variables, fake survives by L-fibre); spectral expansion over GL(2) families (even GRH loses the family's ℓ²
size; needs a smooth variable); inclusion–exclusion over the 2026 medium factor (reintroduces the parity of the large
prime factors). The sharpest form of the missing estimate (§2.35): a Type II bound for μ(mk+2) on integers without small
prime factors, both variables rough and balanced near √x, saving beyond 1/log x — equal in strength to FI's (B).

## 7. Formal content (Lean 4 / Mathlib, `research/lean/Parity`, 41 theorems on the standard axioms)

- The goal and its equivalent forms; Hardy–Littlewood ⟹ twin primes.
- The joint spectrum and the twin cell; the boundary-line identity; the reflection identities and evenness/oddness of the fakes.
- P1, the parity half-plane: exact on the imaginary axis; on compact sets of the right/left half-plane under Selberg–Delange
  alone (with the Euler-product and Γ bounds proved).
- **Barrier theorems:** no Type-I-invariant procedure detects primes (given the PNT for λ); for twins, under binary Chowla in
  progressions.
- Friedlander–Iwaniec's (B), (R), (R3) for the shifted primes as named hypotheses (FI's theorem itself deliberately not
  stated: its side conditions are not transcribed).
- The local algebra of the spectral singular series (paper-S2).
- RH as a named assumption (`hyp_RH := RiemannHypothesis`).

## 8. A checklist for any new idea

1. Translate Selberg's example (and the gap-2 fake) into the idea's language. If they survive, the idea does not touch the
   barrier (F1).
2. Which kind of information from §3 does it use? If one already listed, which wall in §3 does it pass, and how?
3. Where does it act in the z-plane: the odd part at 0, the left half-plane, the line w = −z near the origin?
4. Edge or bulk? Twin primes are in every bulk method's exceptional set.
5. If it averages over shifts: how does it reach the single shift h = 2 (the floor, the collapse, Gowers invisibility)?
6. If it uses an analogy (physics, characteristic p): apply it to the exact object (the pair (n, n+2)), not to "shifts in
   general" (F15).
7. Which of the three names of the core (§5) does it supply?

## 9. What this map is not

Not a proof of anything about twin primes; not a survey by a specialist; not checked by a human. Its value is the precise
location of each wall, the formal statements, and the record of what was tried. Sources, readings and errors:
`research/LITERATURE.md`, `research/literature-rounds/`, `research/reviews/`, `research/ERRATA.md`, `research/KNOWLEDGE.md`
§3 (errors F1–F16). The candidate theorem produced on the way (averages of the spectral singular series) is in
`research/paper-S2/`.
