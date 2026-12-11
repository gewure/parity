# Roadmap: the parity barrier, seen through the prime-factor spectrum

*First version, 7 Dec 2026, written by Claude (claude-opus-5-5) in a session directed by Reichardt, from
the opening request and Astra's reflection (`inputs/2026-12-07-opening.md`), the record of ulamnd, lnd4
and leancoop, and the claim suite and Lean project of this repository. Nobody outside the session has
read it. Everything here is a route, not a result, except where a statement is marked as a Lean theorem
or a claim of the suite.*

*Notation. Ω(n) is the number of prime factors of n counted with multiplicity, λ(n) = (−1)^{Ω(n)}. For
complex z, w:*

  *gen_x(z) = Σ_{n≤x} z^{Ω(n)},   G_x(z, w; h) = Σ_{n≤x} z^{Ω(n)} w^{Ω(n+h)},   h = 2 unless said otherwise.*

*On the unit circle z = e^{iθ} these are Astra's phase sums: G_x(e^{iθ}, e^{iφ}) = C_x(θ, φ). "Type-I
information" or "sieve information" means the counts #{n ≤ x : d | n} (and, for pairs, d | n, e | n + h)
with their errors, to some level D.*

---

## 0. The answer of the first session, in eight sentences

1. **Dropping ±1 does not help by itself, and this can now be said exactly.** The phase family
   e^{iθΩ(n)} and the joint spectrum carry the same information as the table of counts
   #{Ω(n) = a, Ω(n+2) = b}, no more and no less (claim T2; Lean `jointCount_one_one`).
2. **But the idea is not naive, because in one variable it is a known way of breaking parity.** The
   Selberg–Delange method studies exactly gen_x(z) for complex z, and extracting its z¹ coefficient by a
   contour integral *is* a proof of the prime number theorem. Astra's reflection misses this. The
   mechanism is the Euler product: Σ z^{Ω(n)} n^{−s} = ζ(s)^z × (holomorphic), and ζ has no zeros near
   s = 1. That is analytic information, not sieve information.
3. **Selberg's ambiguity has an exact location in the z-plane: the imaginary axis** (for the λ-pair; the full
   sieve-blind region is larger and not known, ERRATA B6). Selberg's weights
   1 + λ(n) cannot be told apart from the weight 1 by a sieve, and their transform is
   gen_x(z) + gen_x(−z) (Lean `selbergGen_eq`). Relative to the signal the extra term gen_x(−z) is
   ≪ (log x)^{−2 Re z}: negligible on the right half-plane, dominant on the left half-plane, and
   *exactly* the same size on the imaginary axis for every x (Lean `norm_selbergGen_sub_of_re_eq_zero`;
   data: claim T3).
4. **On Astra's phase circle this splits the phases in two.** For |θ| < π/2, Selberg's model and the
   truth agree to leading order. For |θ| > π/2 they disagree at leading order. θ = π/2 (Astra's
   "four cyclic states" i^{Ω(n)}) is the exact boundary, and θ = π (the Liouville function) is the point
   deepest inside the parity-blind region.
5. **Any contour around z = 0 must cross that axis**, so coefficient extraction (the step that turns the
   generating function into a count of primes) always needs information from the region where
   sieve-indistinguishable sequences differ. That is the parity barrier, restated as geometry. It is a
   reformulation, not a new obstruction. Its content is classical: Selberg's example plus Bombieri's
   asymptotic sieve, which says that sieve data fix everything except one even/odd parameter (round A1).
   Only the z-plane packaging was not found in the sources A1 opened, and that is no novelty claim.
6. **For twin primes the one-variable mechanism is missing.** The function n ↦ z^{Ω(n)} w^{Ω(n+2)} has no
   Euler product. The natural conjecture, a joint Selberg–Delange law with a "spectral singular series"
   𝔖(z, w; h), contains the Hardy–Littlewood twin asymptotic at the origin and a quantitative binary
   Chowla conjecture at (−1, −1). So it is stronger than the goal (`hyp_jointSelbergDelange`).
7. **So the honest research question is not "how do we avoid ±1"**, but: what input other than an Euler
   product can control G_x(z, w) on the left half-plane? The known kinds of input are bilinear (Type II)
   sums, averages over the shift h, and the entropy-decrement method for logarithmic averages. Each has
   a known limit (§2.5).
8. **What the programme can produce honestly:** a formal (Lean) statement of the parity barrier in the
   z-plane; the spectral singular series 𝔖(z, w; h) and its average over h, which is where the ulamnd
   machinery applies; a precise account of which regions of the (z, w) domain are proved, which are
   conjectured, and which are blocked by parity. None of this is a step towards the twin prime
   conjecture that we may advertise as such (do-not-claim list).

---

## 1. Astra's reflection, checked

Claim by claim. "Correct" means checked here, by a Lean theorem, a claim of the suite, or a standard
fact whose source is listed in `LITERATURE.md` with its reading status.

| § | Astra's claim | verdict | how checked |
|---|---|---|---|
| 1 | Sieves cannot distinguish even from odd Ω; this is the obstruction | correct, standard | Selberg's example; Lean `selberg_coeff_one`, `selberg_weight_nonneg` |
| 1 | "a sieve … cannot generally establish that it has exactly two rather than one" | correct in substance | Chen-type results give P₂, not primes |
| 2 | QM does not mean properties are undecided until observed; superposition ≠ probability | correct, and a needed correction to the opening request | — |
| 3 | e^{iθΩ(n)} is a continuous family of multiplicative functions; θ = π gives λ | correct (completely multiplicative, g(p) = e^{iθ}) | — |
| 3 | "it preserves more information about the prime factor count" | **misleading.** The whole family carries exactly the information of the distribution of Ω; it preserves more than λ alone, but nothing that was not in the counts | T2 |
| 3 | "the full circle of phases can recover the distribution of Ω … doesn't make it easier" | correct; this is the key caveat | T2 |
| 4 | coefficient of z¹w¹ counts twin primes "apart from the usual issue of prime powers" | **the caveat is wrong.** Ω(n) = 1 if and only if n is prime; no prime power has Ω = 1. The caveat applies to ω or to Λ-weights, not to Ω | Lean `jointCount_one_one`; ERRATA A1 |
| 4 | the parity barrier hasn't disappeared by embedding in a larger space | correct, and now located: §2.3 | T3, Lean |
| 4 | "perhaps the larger space offers analytic structure that a direct parity-based approach fails to exploit" | **correct, and it is the known Selberg–Delange method** in one variable (§2.2); missing in two (§2.4) | — |
| 5A | Tao's log-averaged Chowla work overcomes parity-type obstructions in certain correlation problems | correct as recalled; to be read (A2) | `LITERATURE.md` |
| 5B | Murty–Vatwani (2017): a conjecture on Möbius over shifted primes + EH resolves the parity barrier for a fixed even gap | consistent with Huang–Li's description (read); the paper itself could not be opened (A1). Do not cite its hypotheses yet | `LITERATURE.md` |
| 5C | Tao's abstract parity barrier: the obstruction is not caused by the choice of Liouville function | correct in substance; it is Proposition 47 of Tao's 254A Notes 4 (blog, 2015), labelled "(Informal)" by Tao, not a theorem (A1) | `LITERATURE.md` |
| 6 | Q1: nontrivial bounds for C_N(θ, φ) on a substantial region? | **partly known**: for the logarithmic average, Tao's two-point theorem gives o(log x) off the axes, *if* e^{iθΩ} satisfies his non-pretentiousness hypothesis (plausible for θ ∉ 2πℤ; not found in print, A2). The size needed is far smaller (§2.5) | A2 |
| 6 | Q2: spectral structure changing towards (π, π)? | **yes, and it changes at the imaginary axis, not near (π, π)** | §2.3, T3, T6 |
| 6 | Q3: analytic continuation / contour integration to recover the (1, 1) coefficient? | **not from sieve-accessible data**: two sequences with the same Type-I data have transforms that agree on the right half-plane and differ in their z¹ coefficient by π(x) | §2.3; route C below is "not a route" |
| 6 | Q4: combine correlations with distribution in arithmetic progressions | that is Type-I information, the very kind that cannot do it alone (§2.3); it must be combined with a non-sieve input | — |
| 6 | "requires substantially more than … the unit circle"; danger of re-encoding the barrier | correct; §2.3 says how much more and where | — |
| 7 | the polynomial version G_{f,N} connects to ulamnd; keep the programmes separate | agreed; the bridge is the spectral singular series (§2.4, route S) | — |
| 8 | the strict criterion: an estimate genuinely stronger than conventional sieve weights | adopted as the programme's crank check (AGENTS) | — |

**What the reflection misses**, and what this roadmap adds: (i) the one-variable success (Selberg–Delange)
and the reason for it; (ii) the exact location of the barrier in the z-plane; (iii) the spectral singular
series as the conjectural main term in two variables; (iv) a quantitative statement of how far the known
correlation theorems are from what coefficient extraction needs.

---

## 2. The mathematics

### 2.1 The dictionary (exact, finite, Lean-checked)

| object | definition | what it is | Lean |
|---|---|---|---|
| joint spectrum | T(a, b) = #{n ≤ x : Ω(n) = a, Ω(n+2) = b} | a finite table; a ≤ log₂ x | `jointCount` |
| twin count | T(1, 1) | exactly the twin pairs up to x | `jointCount_one_one` |
| generating function | G_x(z, w) = Σ_{a,b} T(a, b) z^a w^b | a polynomial of degree ≤ log₂(x+2) in each variable | `jointGen` |
| phase correlation | C_x(θ, φ) = G_x(e^{iθ}, e^{iφ}) | its values on the torus | — |
| trivial phase | G_x(1, 1) = x | — | `jointGen_one_one` |
| binary Chowla | G_x(−1, −1) = Σ λ(n)λ(n+2) | — | `jointGen_neg_one` |
| coefficient extraction | T(a, b) = (1/K²) Σ_{j,k} G_x(ζ^j, ζ^k) ζ^{−ja−kb}, ζ = e^{2πi/K}, K > max Ω | the table from K² phases, exactly | T2 |

So the phase picture, the spectrum and the counts are three spellings of one finite object. Any
statement about one is a statement about the others, with the same difficulty. What changes is which
*approximations* are natural, and that is where the content is.

### 2.2 One variable: the generating function does break parity, and why

The Selberg–Delange theorem (Selberg 1954, read by a model as quoted in Cellarosi, arXiv:1304.6610;
the general form is Tenenbaum's Theorem II.5.2, known here only second-hand; A1):
for every R < 2, uniformly for |z| ≤ R,

  gen_x(z) = x (log x)^{z−1} · H(z)/Γ(z) + O(x (log x)^{Re z − 2}),   H(z) = ∏_p (1 − 1/p)^z (1 − z/p)^{−1}.

(Additive error: a multiplicative (1 + O(1/log x)) would be false where 1/Γ(z) = 0, e.g. at z = −1; ERRATA B5.)

(R < 2 because the factor at p = 2 has a pole at z = 2.) Stated in Lean as the *known theorem*
`hyp_selbergDelange`, with leading term only and absolute error O(x (log x)^{Re z − 2}).

Three consequences, each of which is a parity statement:

- **Coefficient z¹: the prime number theorem.** 1/Γ(z) = z + O(z²) near 0, so the Cauchy integral of
  gen_x(z)/z² around a small circle gives #{n ≤ x : Ω(n) = 1} ~ x/log x. The Sathe–Selberg formula for
  #{Ω(n) = k} comes out the same way.
- **The point z = −1: Σ λ(n) = o(x).** The main term vanishes because 1/Γ(−1) = 0.
- **Where it comes from.** Σ_n z^{Ω(n)} n^{−s} = ∏_p (1 − z p^{−s})^{−1} = ζ(s)^z · (holomorphic for
  Re s > max(1/2, log₂|z|), |z| < 2; the factor at p = 2 has a pole where 2^s = z, ERRATA B8), and ζ(s)^z continues to a region left of s = 1 because ζ has no zeros near the
  line Re s = 1. That is the information a sieve does not have: the method knows the generating function
  *as an analytic function of s* through the Euler product, not through divisor counts.

So the opening idea, "replace the binary λ by a richer object and extract primes from it", is in one
variable a classical and successful method. The question for twin primes is which part of that success
survives the shift n ↦ n + 2.

### 2.3 The parity half-plane (exact in part, asymptotic in part)

Selberg's example. The weights a_n = 1 and b_n = 1 + λ(n) ∈ {0, 2} have the same Type-I data: for every
d, Σ_{n≤x, d|n} b_n − Σ_{n≤x, d|n} a_n = λ(d) Σ_{m≤x/d} λ(m), which is o(x/d) uniformly for d ≤ x^{1−ε}
by the prime number theorem with error term. So no argument that uses only these counts can tell the two
sequences apart. Yet b_n vanishes on every prime (Lean `selberg_weight_prime`).

**In the z-plane.** Since (1 + λ(n)) z^{Ω(n)} = z^{Ω(n)} + (−z)^{Ω(n)},

  gen^B_x(z) = gen_x(z) + gen_x(−z)          (Lean `selbergGen_eq`, exact for every x).

The whole parity ambiguity is the reflection z ↦ −z. Now compare sizes.

**Proposition P1** (status, 8 Dec: all four parts Lean theorems; (b), (c) on compact sets under
`hyp_selbergDelange` ALONE (`selberg_ambiguity_*_compact`); earlier status, 7 Dec tenth block: (a), (d) Lean theorems; (b), (c) Lean theorems under
`hyp_selbergDelange` and explicit bounds on the constant, `HalfPlane.lean`; statements checked faithful by a
fresh reader, and the proof re-derived by an adversarial reader, 7 Dec).
(a) *Exact, every x:* if Re z = 0 then |gen_x(−z)| = |gen_x(z)|, hence |gen^B_x(z) − gen_x(z)| = |gen_x(z)|.
(Lean `norm_selbergGen_sub_of_re_eq_zero`: proved.)
(b) *Asymptotic:* for every compact K ⊂ {Re z > 0, |z| < 2}, gen^B_x(z)/gen_x(z) → 1 uniformly on K.
(c) *Asymptotic:* for every compact K ⊂ {Re z < 0, |z| < 2}, |gen_x(z)| / |gen_x(−z)| → 0 uniformly on K;
so gen^B_x(z) = gen_x(−z)(1 + o(1)) there, and the sieve-indistinguishable model is dominated by the
reflected term.
(d) *Exact:* the z¹ coefficient of gen_x is π(x); that of gen^B_x is 0. (Lean `gen_coeff_one`,
`selberg_coeff_one`.)

*Proof sketch of (b), (c).* Selberg–Delange gives gen_x(u) = x (log x)^{u−1} c(u) + O(x (log x)^{Re u − 2})
uniformly for |u| ≤ R, with c(u) = H(u)/Γ(u). H(u) ≠ 0 for |u| < 2 (a convergent product of non-zero
factors) and 1/Γ(u) ≠ 0 for Re u > 0. (b): for z ∈ K, |c(z)| is bounded below, so |gen_x(z)| ≫
x (log x)^{Re z − 1}, while |gen_x(−z)| ≪ x (log x)^{−Re z − 1}; the quotient is ≪ (log x)^{−2 Re z}
≤ (log x)^{−2 min_K Re z} → 0. (c): apply the same two bounds with the roles of z and −z exchanged
(Re(−z) > 0 on K). No lower bound on |c(z)| is needed in (c), so the zero of 1/Γ at z = −1 does no harm.
∎ (Proved on paper in the setup session; a debt under AGENTS rule 1 until read or formalised.)

**What P1 says.** A method whose only input is Type-I information cannot distinguish a from b, so it
cannot determine gen_x(z) to leading order at any point with Re z ≤ 0. Every closed contour that winds
around z = 0 passes through Re z ≤ 0, so coefficient extraction always meets this ambiguity. (The
impossibility of extracting primes from Type-I data alone already follows from P1(d); what P1(a)–(c) add
is *where* the λ-ambiguity sits.)

**Correction after the adversarial reading of 7 Dec (ERRATA B6).** The first version said "whatever the
representation … beginning exactly at the imaginary axis", suggesting that sieves see exactly the right
half-plane. That holds for the λ-pair only. Under the weak Type-I criterion stated above (o(x/d) to level
x^{1−ε}) other nonnegative fakes qualify, e.g. 1 + Re(η^{Ω(n)}) with |η| = 1, Re η < 0, whose ambiguity term
gen(ηz) dominates near the imaginary axis even for small Re z > 0 (z = e^{i85°}, η = e^{i162°}). Under the
*standard* criterion (savings (log x)^{−A} for every A, as in Ford's R(ν) and FI's (R)) these fail:
Σ_{m≤y} η^{Ω(m)} saves only (log y)^{Re η − 1}, while λ saves arbitrarily because 1/Γ(−1) = 0. So λ is
special, but the full space of fakes under the standard criterion is a function space (Ford–Maynard Thm 6.4,
§2.14), and their transforms may enlarge the blind region further. **The exact sieve-visible region is
open**; P1 proves only that it excludes the closed left half-plane.

On the unit circle z = e^{iθ}, Re z = cos θ: away from the zeros of 1/Γ at z = 0, −1 (and of 1/Γ(−z) at
z = 1), the ambiguity has relative size of order (log x)^{−2 cos θ}. Near those points only the upper
bound survives (A1, statement 2): at θ = 0 the ambiguity is Σλ(n)/x, far smaller than (log x)^{−2}.

  | θ | 0 | 45° | 60° | 90° | 120° | 135° | 180° |
  |---|---|---|---|---|---|---|---|
  | relative size of the parity ambiguity | o((log x)^{−A}) (1/Γ(−1) = 0) | (log x)^{−1.41} | (log x)^{−1} | 1, exactly | (log x)^{+1} | (log x)^{+1.41} | the signal itself vanishes to leading order |

Claim T3 measures the ratio at x = 2·10⁶ (full run): 0.111 at 60° and 9.00 at 120°, against the
Selberg–Delange leading-term predictions 0.105 and 9.49; exactly 1 at 90°; the sign pattern (below 1
for |θ| < 90°, above 1 for |θ| > 90°) holds at every sampled angle (`experiments/REPORT-full.md`).

**What P1 does not say.** (o) That the visible region is the right half-plane (see the correction above).
(i) P1's size comparisons use Selberg–Delange, which rests on the zero-free
region of ζ: PNT-strength input, not sieve information (A1, statement 3). P1 is a statement about one
explicit pair of sequences: a method that sees only their Type-I data treats them as the same, and P1
shows how differently their transforms behave. (ii) It does not say that Type-I information *does*
determine gen_x(z) on the right half-plane for a general sequence. For a sequence known only through
Type-I data there is no Selberg–Delange asymptotic at all.

**What is classical here** (round A1, `literature-rounds/2026-12-07/A1-parity-barrier.md`). Selberg's
example in the form used above is in Heath-Brown's *Lectures on sieves* §4 and in Ford (2005): the two
sequences agree on congruence sums to level x^{1−ε}, not level 1 (read by a model). Bombieri's asymptotic
sieve, in Tao's 2016 notes (read by a model): under Elliott–Halberstam the sieve data determine
Σ a_n f(n) up to one unknown δ_x ∈ [0, 2] that multiplies the odd-Ω part (2 − δ_x the even part). In the
z-plane that is "gen(z) + c·gen(−z) with c unknown", i.e. exactly the ambiguity of P1, with the extra
information that under EH *nothing else* is ambiguous. So the converse half (route H) is, under EH,
essentially Bombieri's theorem in another variable; what remains is to check the translation. Caveats from
the adversarial reading (ERRATA B7): the unknown is c = 1 − δ ∈ [−1, 1], not free; and Bombieri's statement
(Tao's 254A Notes 4, 2015, Remark 51, informal) covers functions of a bounded number of prime factors, which
z^{Ω} is not, so "nothing else is ambiguous" in the z-plane is not established. A1 found
the half-plane formulation itself in none of the sources it opened (list in the report); that is a
model search and supports no novelty claim.

**Analytic continuation is not a way round.** Both gen_x and gen^B_x are polynomials, entire in z. They
agree asymptotically on every compact subset of the right half-plane and differ by π(x) in their z¹
coefficient. So no continuation argument from approximate right-half-plane data can reach the
coefficient; it needs exact data or an additional input. This answers Astra's question 3 in the
negative for sieve-type inputs.

### 2.4 Two variables: the joint law and the spectral singular series

**The local factors.** For a prime p and h ≠ 0, let E_p(z, w; h) be the mean over n of
z^{v_p(n)} w^{v_p(n+h)}, and E_p(z) = (1 − 1/p)/(1 − z/p) the mean of z^{v_p(n)}. With q = 1/p and
k = v_p(h), counting the cases v_p(n) < k, = k, > k:

  E_p(z, w; h) = (1 − q) [ Σ_{a<k} (qzw)^a + (qzw)^k ( (p−2)/(p−1) + (1−q)/(p−1) · w/(1 − w/p) )
                           + w^k (qz)^{k+1}/(1 − qz) ].

(Derivation: for a = k ≥ 0 write n = p^k u, h = p^k v with p ∤ u, v; then v_p(u + v) = j ≥ 1 with
probability (1 − q)/(p^{j−1}(p − 1)) and = 0 with probability (p − 2)/(p − 1).) Checked against
enumeration mod p^K within its error budget (claim T4(a)); `lib/spectrum.py:local_pair_closed`.

**The spectral singular series.** 𝔖(z, w; h) = ∏_p E_p(z, w; h)/(E_p(z) E_p(w)). For p ∤ h the factor is
1 − κ/p² + O(p^{−3}), κ = (1 − z)(1 − w) (not 1 + O(|zw|/p²), which wrongly vanishes at the origin; ERRATA B8),
so the product converges absolutely for |z|, |w| < 2. Its values:

- 𝔖(z, 1; h) = 𝔖(1, w; h) = 1 (setting w = 1 forgets n + h); T4(d).
- 𝔖(0, 0; h) is the Hardy–Littlewood singular series of the pair (n, n + h): 2C₂ ∏_{p|h, p>2}(p−1)/(p−2)
  for even h, 0 for odd h. T4(c) checks this against the classical closed form for h = 2, 4, 6, 30
  (two routes, identical truncation; quote only with the tail bound 1/(P − 2) in log).
- In general it interpolates, as a function of (z, w), between "no correlation" (on the lines z = 1,
  w = 1) and the prime-pair constant (at the origin).

**The joint Selberg–Delange law** (open; `hyp_jointSelbergDelange` in Lean with F left free):

  G_x(z, w; h) = x (log x)^{z+w−2} · [H(z)/Γ(z)] [H(w)/Γ(w)] · 𝔖(z, w; h) + O(x (log x)^{Re z + Re w − 3}),
  uniformly for |z|, |w| ≤ R < 2 (additive error, as in the Lean statement; ERRATA B5).

The form of the constant is what an independence-plus-local-correction model predicts; it is a
conjecture of ours *as written*: round A2 found no paper that treats Σ z^{Ω(n)} w^{Ω(n+h)} as a
two-variable Selberg–Delange problem or obtains the twin singular series from such a law (the closest
is Mangerel's bivariate Kubilius model, for ω on squarefree n). That is a model search, not a novelty
check (AGENTS rule 12). Consequences, if true:
- at the origin (Cauchy's formula in both variables, 1/Γ(z)Γ(w) = zw + …): the Hardy–Littlewood
  asymptotic #{n ≤ x : n, n+h prime} ~ 𝔖(0, 0; h) x/(log x)². So the law is at least as strong as the
  twin prime conjecture (Lean target R2: `hyp_jointSelbergDelange → hyp_twinAsymp`, with the constant).
- at (−1, −1): the main term vanishes (1/Γ(−1) = 0 in both variables), so the stated error term gives
  Σ λ(n)λ(n+h) = O(x (log x)^{−5}), a quantitative binary Chowla conjecture. (The exponent is an artefact
  of how the error term is written; the law could be stated with any error o(main term) on the right
  half-plane, but as written in Lean it says −5. The best proved rate is for the *logarithmic* average
  only, O((log x)^{1−c}) relative to the trivial log x (Pilatte, arXiv:2310.19357, as reported by A2).)
- on the lines w = 1 or z = 1: Selberg–Delange itself (proved).

Claim T5 (DATA, no verdict possible): at x = 2·10⁶ the ratio of G_x to the conjectured main term lies in
[0.92, 1.09] for z, w ∈ {0.25, 0.5, 1, 1.5}, against [0.90, 1.11] at x = 2·10⁵. Consistent with
O(1/log x) corrections; not evidence for the law at the origin (R1).

**Why the one-variable mechanism fails.** The Dirichlet series Σ_n z^{Ω(n)} w^{Ω(n+h)} n^{−s} has no
Euler product, because n ↦ z^{Ω(n)} w^{Ω(n+h)} is not multiplicative. There is no ζ(s)^z to continue.
The local factors E_p still exist (they are the "Euler product" of the singular series 𝔖), but they
describe the main term, not the error; all the difficulty is in showing that the error is small.

**The parity half-plane for pairs** (conditional). With b_n = 1 + λ(n) as weight on n alone,
Σ b_n z^{Ω(n)} w^{Ω(n+h)} = G_x(z, w) + G_x(−z, w). The Type-I data of pairs (counts with d | n, e | n + h)
agree for a and b by the prime number theorem for λ in progressions (Bombieri–Vinogradov for λ
gives level x^{1/2−ε} on average; to be read). Under the joint law the ambiguity has relative size
(log x)^{−2 Re z}. Symmetrically in w. So the region where a sieve could in principle see G_x(z, w) to
leading order is contained in the quadrant {Re z > 0, Re w > 0}, and coefficient extraction at (0, 0)
must leave it in both variables.

### 2.5 How far the known non-sieve inputs are from what extraction needs

For the coefficient at (1, 1) by a contour |z| = |w| = r: the target is of size x/(log x)², and on the
contour the main term has modulus about x (log x)^{2r cos θ − 2} times bounded factors. The error on the
contour must be o(x/(log x)²) *uniformly, including the arcs with cos θ < 0*. (For r → 0 this becomes
the requirement that the error be smaller than the main term by (log x)^{−2r}·o(1) everywhere; for
r ≈ 1 it is a relative error o((log x)^{−2}) on the left arcs, where the main term itself is smallest.)

What is known that is not sieve information (round A2, `literature-rounds/2026-12-07/A2-correlations.md`;
statuses there):
- **Logarithmic averages, entropy decrement** (Tao 2016, read by a model in full text): Σ_{n≤x} g₁(n)g₂(n+h)/n
  = o(log x) for bounded multiplicative g₁ satisfying a uniform non-pretentiousness condition. That
  g = e^{iθΩ} satisfies it for every θ ∉ 2πℤ is our inference and A2's, **not found in print**. Rates for
  λ: Helfgott–Radziwiłł O(log x/√(log log x)); Pilatte (arXiv:2310.19357) O((log x)^{1−c}). The needed
  saving is (log x)^{−2} relative to the trivial bound on the whole contour, in natural density.
- **Independence of (Ω(n), Ω(n+1)) under log-averaging** (Charamaras–Richter, arXiv:2412.17583, via
  summariser): a(Ω(n)) and b(Ω(n+1)) are asymptotically independent for bounded a, b. The bulk of the joint
  distribution, shift 1, logarithmic density.
- **Local laws** (Tao–Teräväinen, arXiv:2512.01739, via summariser): P(Ω(n) = Ω(n+1)) ~ 1/(2√(π log log x))
  for almost all x. A Gaussian-scale statement; it does not reach the edge Ω = 1.
- **Nearest to the origin** (Goldston–Graham–Pintz–Yıldırım, memory/abstract): Ω(n) = Ω(n+2) = B
  infinitely often for some fixed B ≥ 5, with no counts. Nothing reaches x(log x)^{z+w−2}F(z, w) for any
  (z, w) ≠ (1, 1) (A2's conclusion).
- **Averages over the shift h** (Matomäki–Radziwiłł–Tao): Chowla/Elliott for almost all h ≤ H. This is
  the twin-prime analogue of what the h-average did for n² + h in lnd4 (arXiv:2610.41356): it supplies
  bilinear information that a single h lacks. It is also where the ulamnd machinery lives (averages of
  singular series over h).
- **Bilinear (Type II) sums**: the classical parity-breaking input (Friedlander–Iwaniec, Heath-Brown).
  For n(n+2) nothing of the needed strength is known.

The "first genuinely unproved estimate" Astra asked for is therefore: *an asymptotic for G_x(z, w; 2) at
a single point with Re z < 0 and w ≠ 1 (or symmetrically), with relative error o(1).* Under the joint law
with z = −r this is a Chowla-type cancellation weighted by w^{Ω(n+2)}. It is believed and unproved;
A2 found no asymptotic for G_x(z, w; h) at any (z, w) ≠ (1, 1), not even for real positive z, w (only upper
bounds of the right order, Nair–Tenenbaum type, whose function class needs adjusting for z^Ω). So, more
sharply: the first unproved estimate already occurs on the right half-plane. The joint law is open
everywhere except on the lines z = 1 and w = 1; P1 says that on the left half-plane it cannot be proved by
sieve methods, and route H asks whether on the right half-plane it can.

### 2.6 The quantum analogy, made exact where it can be

*Checked against round A3 (`literature-rounds/2026-12-07/A3-physics-analogies.md`; no source there reached
"read (model)": Spector's full text did not load, so his formulas are known here from his abstract and
from the standard derivation only).*

- **The dictionary (exact, elementary).** The integers with their factorisations are the Fock space of a
  free bosonic gas whose one-particle states are the primes (the "primon gas" or "Riemann gas"; Julia
  1990, Spector 1990). Ω(n) is the **particle-number operator**, z^{Ω} is a **fugacity** weight, ζ(s) is
  the partition function at inverse temperature s. Fugacity −1 gives Σ λ(n) n^{−s} = ζ(2s)/ζ(s), so
  λ = (−1)^N is the **parity operator**; in the fermionic gas μ(n) plays the role of (−1)^F and 1/ζ is a
  Witten-index-type sum (Spector's abstract confirms this reading; do not quote his exact formula until it
  is read). In this dictionary the opening idea is precise: "do not measure the parity (−1)^N; keep the
  full fugacity dependence z^N." The dictionary is standard; it is not ours.
- **Where the analogy is exact.** Coefficient extraction [z¹] is the **projection from the grand-canonical
  to the canonical ensemble** (fixed particle number): a Fourier integral over an imaginary chemical
  potential z = e^{iθ}. In lattice physics that projection is where the **sign problem** appears.
- **Where it breaks, and why that matters.** The sign problem is *computational*: the integrand oscillates
  and Monte Carlo needs exponentially many samples (Troyer–Wiese 2005). The parity barrier is not a cost:
  it is *missing information*. Over all integers there is no barrier at all, since the Euler product and
  the analytic continuation of ζ give Σ λ(n) = o(x) (§2.2). The barrier appears only for methods whose
  input is Type-I data, and P1 shows it is then an indistinguishability (two sequences, one set of data),
  not a hard integral. So "the parity barrier is a sign problem" is **misleading** and is on the
  do-not-claim list; "both are obstructions to projecting a generating function onto a fixed number
  sector" is accurate and is all we say. Round A3 found nobody who has written the analogy down.
- **What the analogy does not provide: additive structure.** n ↦ n + 2 is not an operator that respects
  the particle picture; it mixes all sectors. Twin primes are a question about how the multiplicative
  Fock space sits inside the additive line, and no free-gas model sees that. A3 found no use of the
  primon gas or of Bost–Connes for any additive pattern.
- **Quantum computing.** A3 found nothing that connects it to sieves or parity: one claimed quantum
  algorithm for μ was withdrawn by its author; the "prime state" proposals contain no theorems about
  primes. The rigorous nearby work is classical complexity (μ and λ uncorrelated with AC⁰ circuits,
  Green 2012), where the quantum analogue is unstudied.
- **"Undecided until observed".** In the arithmetic every n has a definite Ω(n); there is no
  superposition. What is "undecided" is the *information available to a method*: two sequences a sieve
  cannot distinguish are, to that method, one state. That is the honest form of the intuition, and P1 is
  its exact statement.
- **Calibration** (A3 §5). The best-known physics programme in number theory, Hilbert–Pólya /
  Berry–Keating, has produced accurate predictions (GUE statistics) and no unconditional theorem about
  primes. Expect the same of analogies here unless one supplies an estimate on the left half-plane.

### 2.7 Averages over the shift: the spectral singular series in the variable h

*Added 7 Dec 2026, second session block (after Reichardt restated the goal; KNOWLEDGE F4). Derivation
sketch by Claude, numerically scouted (claim T7); not read by anyone else.*

Route 1 below averages over the shift h, because that is where parity is already broken (Matomäki–
Radziwiłł–Tao; round A4). The main term of any averaged joint law is the Cesàro mean of 𝔖(z, w; h) over
h, so that comes first.

**Local facts** (from the closed form of §2.4; write f_p(k) = E_p(z, w; h)/(E_p(z)E_p(w)) for v_p(h) = k):
- Averaging over h makes n and n + h independent at p: Σ_k P(v_p(h) = k) f_p(k) = 1. Hence the mean value
  of 𝔖(z, w; h) over h is 1 (Gallagher's theorem at (0, 0)).
- f_p(1) = 1 + (1 − z)(1 − w)/p + O(1/p²), and every f_p(k), k ≥ 1, has the same first-order term.
- f_p(∞) := lim_k f_p(k) = (1 − z/p)(1 − w/p)/((1 − 1/p)(1 − zw/p)) (h divisible by a high power of p:
  then v_p(n + h) = v_p(n)).

**The Dirichlet series in h.** With κ = (1 − z)(1 − w),

  D(s) = Σ_h 𝔖(z, w; h) h^{−s} = ζ(s) ζ(s + 1)^κ E(s),

where E(s) has an Euler product that converges absolutely near s = 0 (after the factor (1 − p^{−s}) of
ζ(s) and (1 − p^{−1−s})^κ of ζ(s+1)^κ are taken out, the remaining terms are O(p^{−2+2|Re s|})), and

  E(0) = ∏_p (1 − 1/p)^{κ−1} (1 − z/p)(1 − w/p)/(1 − zw/p).

**The second-order term.** M(H) = Σ_{h≤H}(1 − h/H) 𝔖(z, w; h) = (1/2πi)∫ D(s) H^s ds/(s(s + 1)). The pole
at s = 1 gives H/2. At s = 0, ζ(0) = −½ and ζ(s+1)^κ ~ s^{−κ}, and the Hankel integral gives

  **M(H) = H/2 − E(0)/(2Γ(1 + κ)) · (log H)^κ + O((log H)^{κ−1}),   κ = (1 − z)(1 − w),   for |zw| < 2.**

**Domain (ERRATA B9; found by the adversarial reading).** For |zw| > p the local factor f_p(k) grows like
(zw/p)^k (gaps h divisible by a high power of p weight pairs by (zw)^{v_p(h)}); the p = 2 Euler factor of
D(s) then has poles at s = log₂(zw/2) + 2πim/log 2, which give M(H) − H/2 ≍ H^{log₂|zw| − 1}, and E(0) has
poles at zw = 2 and zw = 3. Checked here: at (1.8, 1.8) M − H/2 = −76, −371, −1855, −9313 for H = 10³…10⁶
(growth exponent 0.70 per decade against log₂ 3.24 − 1 = 0.696); at (1.5, 1.5) the predicted a has the
wrong sign; at (1.3, 1.3) (|zw| = 1.69) the formula holds. So the formula is a statement for |zw| < 2;
beyond, the 2-adic (and from |zw| = 3 the 3-adic) residue terms must be added. The reading confirmed the
full expansion (a, b, E(0), E′(0)/E(0), the error term) for |zw| < 2.

**The complete formula on |z|, |w| < 2 (7 Dec, thirteenth block, after B9).** The closed form gives, exactly for
every k ≥ 0, f_p(k) = α₀ + α₁·(zw/p)^k (`lib/spectrum.py: local_alphas`, unit-tested), so the p-part of D is
F_p(s) = α₀/(1 − p^{−s}) + α₁/(1 − (zw/p)p^{−s}). Hence, for Riesz weights of order r ∈ {1, 2},

  Σ_{h≤H}(1 − h/H)^r 𝔖(z, w; h) = H/(r+1) + Σ_{p ≤ |zw|, zw ≠ p} Σ_m (α₁/log p) D^{(p)}(s_m) K_r(s_m) H^{s_m}
                                   + a (log H)^κ + b_r (log H)^{κ−1} + O((log H)^{κ−2}),

with s_m = log_p(zw) − 1 + 2πim/log p (p ∈ {2, 3} since |zw| < 4), D^{(p)}(s) = ζ(s)(1 − p^{−s}) ζ(s+1)^κ
(1 − p^{−1−s})^κ E^{(p)}(s), K_1(s) = 1/(s(s+1)), K_2(s) = 2/(s(s+1)(s+2)); a as before, b_r with
K_r′(0)/K_r(0) = −1, −3/2 in place of "−1"; E(0) and E′(0)/E(0) by analytic continuation of the closed forms
(the earlier code summed a series that diverges for |zw| > 2). Poles with Re s_m < 0 (|zw| < p) contribute
H^{Re s_m} → 0 and are dropped; zw ∈ {2, 3} (double poles) is excluded. **Numerics (T13, r = 2, nothing
fitted, H ≤ 10⁶):** remainder/signal ≤ 3·10⁻³ at (1.8, 1.8) (zw = 3.24, 2- and 3-adic terms; remainder
0.01–0.08 against −6844), (1.5, 1.5), (1.2, 1.9), (0.5, 0.5), shrinking in H as the next term should. With
r = 1 the pole series converges too slowly (terms ~ m^{−1.5}) for a clean numerical test. Status: derived,
numerically supported, unproved. **Second adversarial reading (269466e):** the pole sum must include p = |zw| when
zw ≠ p (poles on Re s = 0; ERRATA B12); α₁ = −κ(p² − zw)/((p − 1)²(p − zw)); the quoted 3·10⁻³ tests mostly the m = 0
pole term (B13); the O-term is not uniform near |zw| = 2, 3. Working draft with proof outline: `paper-S2/`. Third reading (8 Dec): nothing fatal; the textbook
Selberg–Delange theorem does not apply as is, so the contour argument must be proved by hand (ERRATA B15–B18).

It is the Selberg–Delange method again, now in the shift variable h. Checks: at (z, w) = (0, 0), κ = 1 and
E(0) = 1, giving −½ log H, the classical second-order term of the Cesàro mean of the twin singular series
(confirmed by round A4: Σ_{k≤x}(x−k)𝔖(k) = ½x² − ½x log x + ½(1 − γ − log 2π)x + E(x), Goldston 1990,
Friedlander–Goldston 1995, Montgomery–Soundararajan 2004; seen by A4 partly second-hand). On the lines z = 1 or w = 1,
κ = 0 and 𝔖 ≡ 1, and the formula gives M(H) = H/2 − ½, which is exact up to O(1/H).

**Status.** Derivation sketch, unproved: the continuation of E(s) to the left of 0 and the
Selberg–Delange contour in h need writing out (standard, since 𝔖 is an explicit multiplicative function
of h up to the p = 2 factor; the zero-free region needed is that of ζ near Re s = 1, through ζ(s+1)).
**Numerics (T7, full, after the tail fix F5; read with F6):** for seven points (z, w), H up to 10⁶, a
3-term fit of M(H) − H/2 with free coefficients. What the data can and cannot say:
- the exponent κ is *resolved* (residual at least ×2.7 worse with κ ± 0.1) only at κ = 0.25 and κ = 0.5;
  there the fitted leading coefficient is within 0.1% of the prediction and stable to 0.3–0.6% across
  H-windows. That is the one sharp numerical test of §2.7;
- at κ ≈ 1 (including the known case at the origin) the fit cannot exclude κ + 0.1; at κ = 2.25 and
  κ = −0.4 it cannot resolve the exponent at all (window spread 5% and 9%), so the near-agreement of the
  coefficient there is not evidence;
- the size of the tested term is small: M(H) − H/2 runs from 0.07 (κ = −0.4) to 70 (κ = 2.25), while M
  itself is ~H/2. At the origin, where the formula is classical, the next term is also checked: M(H) − H/2 + ½ log H =
−0.7078 at H = 10⁵ against the published constant ½(1 − γ − log 2π) = −0.70755. (Before the fix, the
first version of this paragraph reported 1.5–2.5% agreement and an ill-conditioned κ < 0; both were
artefacts of an uncompleted tail, F5.)

**Novelty** (round A4 and the adversarial reading, model searches, not a novelty check): a non-integer
secondary term of this kind is **known**: David–Devin–Nam–Schlitt (arXiv:2105.05048, Thm 1.2, opened by the
reader) prove a √(log H) term (κ = ½) for averaged singular series attached to sums of two squares, by the
same method. Not found: the two-variable family 𝔖(z, w; h), its κ = (1−z)(1−w), the constant E(0). Closest: Conrey–Keating (moments of ζ and
divisor correlations), same Perron-in-h method for integer-k divisor singular series. A4's suggested
cross-check: §2.7 is the off-diagonal part of the short-interval variance of z^{Ω}, predicting a variance
∝ (log X)^κ − (log H)^κ, which should match Gorodetsky–Rodgers' conjecture for d_z (derived there from
function fields); not yet checked.

**The second coefficient, derived (7 Dec, third block).** Expanding the Hankel integral one step further,
with Φ(s) = ζ(s)(sζ(s+1))^κ E(s)/(s+1), ζ′(0)/ζ(0) = log 2π and sζ(s+1) = 1 + γs + …:

  M(H) = H/2 + a (log H)^κ + b (log H)^{κ−1} + O((log H)^{κ−2}),
  a = −E(0)/(2Γ(1+κ)),   b = −(E(0)/(2Γ(κ))) [log 2π + κγ − 1 + E′(0)/E(0)],
  E′(0)/E(0) = Σ_p log p [κ/(p − 1) − Σ_{k≥0}(f_p(∞) − f_p(k))/f_p(∞)]   (terms O(log p/p²)).

At the origin every Euler factor of E has log-derivative 0 at s = 0 (checked by hand: the factor is
[(p² − 2p) + p·p^{−s}](1 − p^{−1−s})/(p − 1)², and its log-derivative at 0 is −log p/(p−1) + log p/(p−1)),
so b = ½(1 − γ − log 2π): **exactly the published constant**. That checks the derivation, not the
numerics. **Test with both coefficients imposed** (T7, full, nothing fitted): the remainder
(M − H/2 − a L^κ − b L^{κ−1})·L^{2−κ}, L = log H, levels off over H = 10³…10⁶ at all seven points, e.g.
−0.600, −0.588, −0.602, −0.602, −0.601 at κ = 2.25 (untestable by the earlier fit), while the same with b
replaced by 1.2b drifts by a factor 5–30 more (spread ratio ≤ 0.18). At κ = −0.4 the remainder is
~10⁻⁴, at the floor of the truncation error: consistent, weak.

**What it is, and is not.** A statement about singular series: the main-term structure of the h-averaged
joint law. It is exactly the kind of theorem ulamnd and [P] proved for polynomials, and it is probably
provable in weeks. It does not break parity. Its role in route 1 is to make the *main term* of every
averaged statement exact, so that the error terms (where parity lives) can be measured against it.

### 2.8 The circle method in the z-plane: a second obstruction, of a different shape

*Same block; derivation by Claude; claim T8.*

G_x(z, w; h) = ∫₀¹ S_z(α) S_w(−α) e(−hα) dα with S_z(α) = Σ_{n≤x} z^{Ω(n)} e(nα) (summation ranges
adjusted). The major arcs produce the main term with 𝔖(z, w; h) (that is where singular series come
from). If the minor arcs are bounded trivially, by Cauchy–Schwarz and Parseval, the bound is
√(Σ|z|^{2Ω(n)} Σ|w|^{2Ω(n)}) ≈ x (log x)^{(|z|² + |w|²)/2 − 1}, while the main term has size
x (log x)^{Re z + Re w − 2}. The loss is

  **(log x)^{(|z − 1|² + |w − 1|²)/2}.**

- At the origin it is (log x)^1: the classical "binary problems lose one logarithm" (twin primes,
  Goldbach), here as a formula.
- It vanishes only at (1, 1). It is a *disc-shaped* obstruction around z = w = 1, unlike the sieve's
  half-plane.
- On a contour |z| = |w| = r around the origin, the mean over θ of |re^{iθ} − 1|² is 1 + r², so the
  loss exponent, averaged over the contour, is 1 + r² ≥ 1 *whatever the radius* (pointwise it ranges from
  (1 − r)² to (1 + r)²). No choice of contour removes the classical loss; a route must save on the minor
  arcs, most of all on the left arcs, where the exponent is largest.
- T8 (full, x = 2·10⁶): the measured exponent log(bound/|G|)/log log x tracks the predicted one, e.g. 2.21
  against 2.25 at (−0.5, −0.5) and 0.205 against 0.25 at (0.5, 0.5) (DATA; log log x = 2.67).

**The two obstructions together.** The sieve sees only the right half-plane, with no loss there; the
trivial circle method sees everything with a loss that grows away from (1, 1). A parity-breaking argument
must, on some contour around the origin, both reach the left half-plane (beyond the sieve) and save the
minor-arc loss there (beyond Cauchy–Schwarz). In the z-plane both requirements are explicit functions of
(z, w), which is what makes them comparable with any proposed input.

### 2.9 The gap-2 obstruction in the z-plane (finding 6, carefully)

*7 Dec, third block. Exact parts in Lean (`gap2_weight_mul_pow`, `gap2_weight_twin`,
`jointGen_neg_eq_conj`); data T9; the rest conditional or conjectural, labelled.*

**Three ambiguity weights for the pair (n, n+2)**, each nonnegative, each killing twin pairs:

| weight | transform | blind region under the joint law (§2.4) | what tells it apart from 1 |
|---|---|---|---|
| 1 + λ(n) | G(z, w) + G(−z, w) | Re z ≤ 0 | one-variable analytic information about n: PNT / Bombieri–Vinogradov for the primes among n (the model has none). Proved |
| 1 + λ(n+2) | G(z, w) + G(z, −w) | Re w ≤ 0 | the same for n + 2. Proved |
| 1 − λ(n)λ(n+2) | G(z, w) − G(−z, −w) (Lean) | **Re z + Re w ≤ 0** | nothing known at a fixed shift. Same Type-I data as 1 if λ(n)λ(n+2) is equidistributed in progressions (a Chowla-type hypothesis); Polymath8b: it blocks gap 2 for sieve methods even with GEH and BV (A4) |

So the information Maynard–Tao use (sieve data plus one-variable analytic data for each component)
removes the first two ambiguities and leaves the third. Under the joint law, |G(−z,−w)/G(z,w)| ≍
(log x)^{−2(Re z + Re w)} away from the zeros of the constants, so that information can at best see the
**half-space {Re z + Re w > 0}** (conjecture, the two-variable analogue of route H), and is blind on
{Re z + Re w ≤ 0}.

**Data (T9, x = 2·10⁶, unit torus, 7 × 7 grid).** The sign of log|G(−z,−w)/G(z,w)| agrees with the sign of
−(Re z + Re w) at all 42 grid points off the hyperplane; the ratio spans 4.7·10⁻⁴ (at (1,1)) to 2.1·10³ (at
(−1,−1)). On Re z + Re w = 0 it is 0.93–1.08. Exactly 1 on the purely imaginary 2-plane, for every N (Lean
`norm_jointGen_neg_of_re_eq_zero`); on the rest of the hyperplane ≈ 1 by the symmetry 𝔖(a, b; h) =
𝔖(b, a; h) of the main terms, not exactly (the shift direction differs).

**The observation: gap 2 sits exactly on the boundary.** The twin count is a coefficient along a single
complex line: G(z, −z) = Σ λ(n+2) z^{Ω(n)+Ω(n+2)}, and [z²] G(z, −z) = −#{twins ≤ N} exactly (a + b = 2 forces (a, b) = (1, 1), since Ω(n) = 0 only for
n = 1 and Ω(3) = 1; T9).
The line w = −z lies **entirely in the hyperplane Re z + Re w = 0**. Any other line w = tz, and any torus,
enters the blind half-space. So:
- extracting the twin count never *requires* the blind region, which is unlike primes in one variable,
  where every contour around 0 enters Re z < 0;
- but on the boundary the ambiguity is as large as the signal: G(z, −z) − G(−z, z) = Σ (λ(n+2) − λ(n))
  z^{Ω(n)+Ω(n+2)}, to which twin pairs contribute exactly 0.

The one-variable analogue is exact and instructive: on the imaginary axis, Selberg's transform
gen(iy) + gen(−iy) = 2 Re gen(iy) is real, and the odd-Ω information (primes) lives entirely in
Im gen(iy). On the boundary the ambiguity does not swamp the signal; it **erases one real component of
it**. For gap 2 the analogous statement on the line w = −z is: the weight 1 − λλ erases the part of
G(z, −z) that is odd under (z, w) ↦ (−z, −w), and twin pairs live in that part.

**What this gives route A, precisely.** To break gap-2 parity one needs, on (or arbitrarily near) the
line w = −z near the origin, the component of G that is odd under the joint reflection, with error
o(x (log x)^{−2}): equivalently Σ_n λ(n+2) z^{Ω(n)+Ω(n+2)} − Σ_n λ(n) z^{Ω(n)+Ω(n+2)} to that precision.
That is a one-complex-variable family of *twisted* binary correlations, not the full two-variable law.
Whether the h-average (route A) controls this odd component on the line, and with what saving σ(H), is
the precise question; the twin coefficient needs σ > 2.

**What this is not.** No new information has been produced; the boundary observation is a statement
about where the missing information must act, sharper than "somewhere in the left half". It is
conditional on the joint law for its asymptotic parts. Novelty: not checked.

### 2.10 Where could the extra information come from? A filtered catalogue

*7 Dec, fourth block, on Reichardt's instruction to orient on the goal: find a new source of information
that breaks parity. Each idea is put through one filter, written in the language of §2.9: **does it give
the component of G(z, −z) that is odd under (z, w) ↦ (−z, −w), near the origin, to absolute precision
o(x (log x)^{−2}), and how does that information reach the fixed shift h = 2?** Literature round A5
(running at the time of writing) checks N2–N4.*

**N1. The exchange rate (a figure of merit for any method).** On the line w = −z the signal is
x (log x)^{−2}·|c(z)c(−z)𝔖| for *every* radius r = |z|, because z + w = 0 there; the trivial bound is the
mass Σ r^{Ω(n)+Ω(n+2)} ≈ x (log x)^{2r−2}. So a method must beat the trivial bound by
(log x)^{−2r}·o(1). T11 confirms the scaling (measured 0.712 vs predicted 0.708 at r = 1, 0.826 vs 0.841 at
r = 0.5, between N = 2·10⁵ and 2·10⁶). Consequences:
- At r = 1 (the unit torus, where entropy-decrement methods live) the need is (log x)^{−2}; the best
  known log-averaged rate for λ is (log x)^{−c} with c tiny (Pilatte; A2).
- As r → 0 the needed *relative* saving tends to a constant, but the mass concentrates on n with
  boundedly many prime factors: at r ≈ 1/log log x the sum is dominated by near-twin almost-primes, and
  "beat the trivial bound by a constant factor" is the twin problem again.
- So the radius moves the requirement between *high precision on the bulk* and *low precision on the
  edge*, at an exchange rate (log x)^{−2r} that is now measured. **A method is parity-breaking for gap 2
  iff its achievable relative saving δ_method(r) beats (log x)^{−2r} at some r.** Sieve methods have
  δ = 1 (they bound the mass, not the sign). Entropy methods have δ(1) = (log x)^{−c}. Nothing is known
  for 0 < r < 1 (A2). Computing δ(r) for a proposed method is the one-line test it must pass.

**N2. The slice reduction.** Σ_{p≤x} w^{Ω(p+2)} has w¹-coefficient exactly the twin count (T10), and the
fake weight on the shifted primes is 1 + λ(p+2), i.e. w ↦ −w. So gap-2 parity is one-variable parity for
the sequence A = {p + 2}, whose Type-I data are known to level x^{1/2} (Bombieri–Vinogradov). This is
classical (Chen works on exactly A). What it buys: the minimal missing information is a **Type II
estimate for A**, i.e. a bilinear sum *in the sequence variable*: Σ_{m~M, n~N} α_m β_n 1[mn − 2 is prime]
with arbitrary α, β, for MN ≈ x and M, N in a range around x^{1/2}. (The first version of this paragraph
said "bilinear equidistribution of primes in the residue class −2 modulo mn"; that is bilinear in the
*modulus*, i.e. level-of-distribution information, which does not break parity: F7.) Bilinear-in-modulus
results exist up to x^{11/21} with arbitrary coefficients (Maynard I) and further with factorable ones;
Friedlander–Granville's limitations need large residues and do not bite at −2 (A5).

**N2′. The 2026 claims on this very slice (A5; unrefereed; audit before any use).** Lü–Wang–Wu
(arXiv:2610.20242) claim Σ_{p≤x} μ(p+2) = o(π(x)), with a Type II section of 46 pages for exactly this
sequence; Lichtman (arXiv:2611.28392) claims Σ_p μ(p+2) ≪ π(x)(log x)^{−1/2+ε} and binary Chowla with
saving (log x)^{−1+ε}; an OpenAI release (Sep 2026) claims more; several credit ChatGPT. lnd4 put the
OpenAI release on its do-not-use list, and so do we (KNOWLEDGE §0b). **Measured with N1's figure of
merit, the slice version:** on |w| = r, Σ_p w^{Ω(p+2)} has mass ≈ x (log x)^{r−2} and the twin
coefficient needs absolute error o(x (log x)^{−2}), i.e. relative saving (log x)^{−r}·o(1); at r = 1, a
saving (log x)^{−1−ε} against π(x), **uniformly in the angle, with known main terms**. Lichtman's claim, if
correct, is saving (log x)^{−1/2+ε} at the single angle w = −1 (and for μ, not λ), where the main term
vanishes. So: half of the exponent, at one point, and the main terms for other angles are not known on
any open set (A5 Q1: no Selberg–Delange for shifted primes on any open set of w). That is the most
concrete measure of the distance to gap-2 parity this programme has: **an exponent ½ → 1, a point → a
circle, and main terms that nobody has.**

**N3. A thin structured family of shifts as the "second variable".** Friedlander–Iwaniec broke parity
for x² + y⁴ because a second, *thin* variable y brought bilinear structure. For pairs, the second
variable is the shift: h = 2y², 2y⁴, …, a family much thinner than the intervals of route A
(MRT need |family| ≥ x^{8/33}). The figure of merit: the smaller the family, the closer to h = 2.
n(n + 2y²) = (n + y²)² − y⁴ is a norm from the *split* algebra ℚ × ℚ, where the factorisation is trivial
(a·b with b − a = 2y²); whether that triviality helps (the bilinear structure is free) or hurts (no
arithmetic in the second variable) is the first question. A5 Q2 checks the literature.

**N4. The collapse mechanism has transmission |zw|.** The only exact relation between different shifts
that respects Ω is dilation: restricting to p | n, Σ_{p|n} z^{Ω(n)} w^{Ω(n+2p)} = zw·G_{x/p}(z, w; 2),
because Ω(pm) = Ω(m) + 1. This is the engine of Tao's two-point log-Chowla theorem (it carries
information from a family of shifts {2p} to the fixed shift 2). Its transmission factor is zw: lossless on
the unit torus (|zw| = 1; for λ, λ(p)λ(p) = 1), and **r² → 0 at the twin corner**. This explains, in one
formula, why the entropy-decrement method reaches binary Chowla (on the torus) and not twin primes (at
the origin). Corollary for the search: a collapse at the twin corner needs a relation between shifts
that **is not multiplicative** and still respects the factorisation statistics. (Novelty: not checked; it
is close to the known remark that the method needs λ(pn) = −λ(n), A4.)

**N5. Characteristic p has exactly such a relation.** Over F_q[T], Sawin–Shusterman break parity using
f ↦ f + g^p: the derivative does not change, and μ(f + g^p) is controlled by a quadratic character of a
discriminant (Pellet's formula: μ(f) = (−1)^{deg f} χ(disc f)). That is a non-multiplicative,
factorisation-respecting transfer, the object N4 asks for. **The integer question it poses:** is there any
approximate integer analogue: a quantity D(n), varying controllably under n ↦ n + 2, with λ(n) (or μ(n))
equal to a character of D(n) times something structured? Over ℤ there is no Pellet formula known; this
is a reformulation of the gap, not a step across it. ★, but it is the most precise statement of what
"new information" would have to look like that this programme has produced.

**N6. Dead: finer gradings by splitting type.** Grading Ω by splitting in ℤ[i] (Ω = Ω₁ + Ω₃, primes ≡ 1,
3 mod 4) looked like extra room: a twin pair is always one split and one inert prime. But for odd n,
(−1)^{Ω_{ℤ[i]}(n)} = (−1)^{2Ω₁(n)+Ω₃(n)} = χ₄(n): the Gaussian Liouville function is a Dirichlet character,
and the remaining parity (−1)^{Ω₁} is the same problem for primes ≡ 1 mod 4. The same happens in any
abelian field: splitting-type gradings separate a known character from the same parity problem.
Recorded as a dead end (KNOWLEDGE §4) so that it is not proposed again.

**N7. Dead, already recorded:** quantum measurement, the sign-problem analogy (§2.6); a new
representation without new input (F1).

**What the catalogue says, in one paragraph.** The extra information has a definite shape: it must
control the joint-odd component on the line w = −z near the origin, at twin-size absolute precision
(N1); it is equivalent to a Type II estimate for the shifted primes (N2); and if it comes from averaging
over shifts it must be carried to h = 2 by a relation that is not a dilation, since dilations lose r²
(N4). Characteristic p has such a relation (N5); the integers, as far as we know, do not. The live
directions are N3 (a thin structured family, as the second variable) and the figure-of-merit question
N1 for any method that is not a sieve; and, since A5, **N2′: an adversarial audit of the 2026 claims on
the shifted-prime slice**, because if Lü–Wang–Wu's Type II estimate is right, it is the ingredient N2
names, and the remaining distance is quantitative (exponent, uniformity in w, main terms).

A5 on N3: Lyall–Rice (arXiv:1103.5030) give prime pairs with difference in f(ℕ) for any polynomial f by
the circle method, family as small as N^{1/k} but with shifts up to N; nothing for squares h = y² ≤ x^{1−δ};
no Friedlander–Iwaniec-type bilinear argument for prime pairs found. A5 on N1 at r < 1: relative-error
short-interval results exist (Matomäki–Radziwiłł II, Mangerel), but no relative-error *two-point*
correlation for z^{Ω} with 0 < |z| < 1; Walsh (arXiv:2610.40439, unrefereed) claims relative-error
asymptotics for d_k(n)d_l(n+h), i.e. positive integer z only.

### 2.11 The slice under the asymptotic sieve: one number instead of a circle

*7 Dec, fifth block. Data T12; Bombieri's theorem as read by a model in Tao's 2016 notes (A1); Murty–Vatwani
not read (A1); the 2026 claims under audit (A6, running).*

**The slice law holds at accessible x.** S(w) = Σ_{p≤x} w^{Ω(p+2)} against P(w) = x (log x)^{w−2} c(w)
𝔖(0, w; 2), the z¹-coefficient of the joint law: S/P = 1.08, 1.06, 1.03 − 0.14i, 1.06 − 0.21i at 0°, 45°,
90°, 135° (x = 2·10⁶), the excess being the usual O(1/log x). At w = −1, |S| = 0.057·π(x)/log x.

**Where the twin count lives on the circle.** Of the twin count (1/2π)∫S(e^{iφ})e^{−iφ}dφ, the arc
|φ| < 60° gives +141%, the band 60°–120° gives −38%, the arc |φ| > 120° gives −3%. The left arc, which
is where "Chowla over primes" lives, contributes almost nothing *directly*.

**And yet one number on the left decides, given the asymptotic sieve.** Under Elliott–Halberstam,
Bombieri's asymptotic sieve fixes every sum Σ a_n f(n) except for one unknown δ_x on the odd-Ω part
(A1). On the slice the fakes are the one-parameter family 1 + c·λ(p+2) (Selberg's example is c = 1), whose
twin count is (1 − c)·(true count) and whose value at w = −1 is S(−1) + c·π(x) (T12(c), exact). So a
single statement Σ_{p≤x} λ(p+2) = o(π(x)) forces c = o(1) *within that family*. **Correction (F8):** the
first version continued "Under EH the parity-breaking input needed is one number with o(1) precision". That
is only the idealised family. Bombieri's theorem determines sums Σ a_n F(…) for suitably smooth functions F
of the normalised prime-factor configuration; λ is not such a function without extra work (its tail on
numbers with many small prime factors), and Murty–Vatwani's hypothesis is equidistribution of μ over
shifted primes **in arithmetic progressions**, a family of statements, not one number. What survives: under
EH the ambiguity is one-dimensional, and it is pinned by a Murty–Vatwani-type statement; the
uniform-circle requirement of §2.10 N2′ is the no-EH regime.

**Murty–Vatwani, read (model, A7, from an archived copy of the PDF).** Their hypothesis (1.4): Λ(n)μ(n+h) is
equidistributed in progressions *relative to its own mean*, to level x^{1−θ}; together with EH for Λ at level
x^θ this gives Σ_{n≤x} Λ(n)Λ(n+h) ~ 𝔖(h)·(x − Σ_{n≤x} Λ(n)μ(n+h)), and their Theorem 1.1(b) obtains twin primes
using only the *trivial* bound on the remaining number. So the decisive input is equidistribution in
progressions, not the size of the plain sum: the 2026 plain-sum claims (§2.12) are not what this route needs. That is the mechanism of Murty–Vatwani (EH plus
equidistribution of μ over shifted primes, in progressions, as described by Huang–Li; their exact
hypotheses not read). It also corrects the reading of N2′: Lichtman's exponent ½ is irrelevant under EH;
what matters is whether the *form* of the 2026 statements (μ vs λ, plain sum vs sieve-weighted or in
progressions, the level at which they hold) is the form the asymptotic sieve consumes.

**The two regimes, side by side.**

| what you assume about Type I | ambiguity left on the slice | parity input needed |
|---|---|---|
| level x^{1/2} (Bombieri–Vinogradov, proved) | not a one-parameter family (Bombieri's theorem needs level 1); its size at level θ < 1 is a question we can pose (route D below) | unknown; at worst the uniform circle statement of N2′ |
| level x^{1−ε} (EH, conjecture) | one parameter c (Bombieri) | a Murty–Vatwani-type statement: μ (or λ) over shifted primes equidistributed in progressions, o(1); a plain sum suffices only in the idealised family (F8) |

**Crank check.** If the 2026 claims were exactly Murty–Vatwani's hypothesis, "EH implies twin primes" would
be a theorem; the authors would say so, and the field would know. The audit's first question is therefore
what they say about it (A6, item 5). Until then nothing here may be read as "conditional twin primes".

**A new question this poses (route D).** How large is the space of sieve-indistinguishable sequences at
level θ, as a function of θ? At θ = 1 it is one parameter (Bombieri). At θ = 1/2 it contains at least the
one-parameter family; in the z-plane each extra dimension is a further "odd" direction the parity input has
to pin. If the dimension stays finite below θ = 1, finitely many o(1) facts would suffice unconditionally.
Whether this is known (Friedlander–Iwaniec, *Opera de Cribro* ch. 16 on the asymptotic sieve with level
< 1) is the first thing to read; we have not.

### 2.12 The audit of the 2026 claims, and the edge–bulk dichotomy

*7 Dec, sixth block. Report A6 (`literature-rounds/2026-12-07/A6-audit-2026-claims.md`), a model reading
of the PDFs with page references; nothing here is read by a person.*

**What is claimed and proved.**
- Lü–Wang–Wu (arXiv:2610.20242, v1 and v2, 75 pp.): Theorem 1, Σ_{p≤x} μ(p+2) = o(π(x)) (p. 3): μ only,
  plain sum, no rate, natural density. The real estimate is a weighted bound (eq. 5.33, p. 70) whose
  weight is removed at the cost of the rate. The core minor-arc argument (§4, pp. 15–61) is adapted from an
  OpenAI preprint that is not on arXiv and was not accessible; "we omit the details" at pp. 16, 22, 46;
  ChatGPT credited for Appendix A and checking (pp. 74–75).
- Lichtman (arXiv:2611.28392, v1, 36 pp.): Theorem 1.1, binary Chowla for μ with saving (log X)^{−1+ε}, is
  proved. **Theorems 1.2–1.3, the shifted-prime statements, are stated but not proved in the paper** (§7
  completes only 1.1; no shifted-prime sum appears in the body). ChatGPT-6 drafted the "routine
  adaptations" (p. 3).
- Neither is in Murty–Vatwani's form (progressions); neither computes a main term for any g of nonzero
  mean; neither mentions twin primes or parity.

**Status here:** P1's Theorem 1 is a *claim in a preprint with an inaccessible dependency*; P2's
shifted-prime theorems are *stated without proof*. Route C26's "one number under EH" path is closed for
now: the claimed statement is not in the needed form, EH is unproved, and the claim itself is unverified.

**What the audit teaches: the edge–bulk dichotomy.** Both methods detect cancellation in μ(p+2) by finding
prime factors of p+2 in prescribed medium intervals (Type II sum μ(m)β_n μ(mn+2), then Cauchy–Schwarz and
a divisibility-graph/operator argument). Integers p+2 with too few prime factors in those intervals form an
exceptional set that is bounded trivially, of density at least (log x)^{−1+o(1)} (for P2's parameters
(log x)^{−1/2}, which is where its ½ comes from). **Every twin prime lies in the exceptional set**: p+2 prime
has no medium factors. In the language of §2.10 N1: these are *bulk* methods; their saving δ(r) is good at
r = 1, where the mass is on integers with ≈ log log x prime factors, and degrades to nothing as r → 0,
where the mass moves onto the exceptional set. Sieves are the opposite: *edge* methods (they reach
integers with few prime factors) without sign. So:

| method | reaches the edge (few prime factors) | sees the sign (λ, μ) |
|---|---|---|
| sieves | yes | no (parity) |
| entropy decrement; divisibility-graph / operator methods (Tao, Helfgott–Radziwiłł, Pilatte, 2026 claims) | no (exceptional set) | yes |
| Selberg–Delange (one variable) | yes | yes, through the Euler product |
| Friedlander–Iwaniec, Heath-Brown (x² + y⁴, x³ + 2y³) | yes | yes, through bilinear structure from a second variable in a number ring |
| for the pair (n, n+2) | — | nothing known that is both |

**The programme's target, stated as sharply as we can now:** an *edge method that sees the sign* for the
sequence {p + 2} (or for n(n+2)). The two known kinds of such method need an Euler product (absent for
pairs) or a second variable with ring structure (absent for a fixed shift; route N3 tries to supply one).
Any proposal must say which kind it is, or name a third kind.

### 2.13 N3 examined: why a second variable "with ring structure" does not transfer to pairs

*7 Dec, seventh block. Reasoning by Claude, not from a source; the literature check is round A7 (running);
labelled heuristic until a person has read it.*

**The split analogue of Friedlander–Iwaniec.** FI count x + iy² ∈ ℤ[i] that are *prime elements* (norm
x² + y⁴ prime). For gaps 2y² the analogue is the element (x − y², x + y²) of the split algebra ℤ × ℤ, norm
x² − y⁴, with both coordinates prime. But the prime elements of ℤ × ℤ are (p, ±1) and (±1, p); an element
with both coordinates prime is a product (p, 1)(1, q) of **two** prime elements. In no ring can a prime pair
be one prime element: a norm pq is never the norm of a prime (that is p or p²). So **a twin pair is an
even-Ω object in every ring encoding**, while FI-type Type II machinery detects odd ones (primes).

The same fact in the language of §2.9: the gap-2 fake weight is 1 − λ(n)λ(n+2) = 1 − λ(n(n+2)), i.e.
*Selberg's fake for the single sequence n(n+2)*, and twin pairs are its Ω = 2 elements (λ = +1, killed).

**Even targets need level beyond the length.** Bombieri's asymptotic sieve does reach Ω = 2 without parity
loss (sums with Λ₂ = μ * log² are determined, A1/A7). Σ_n Λ₂(n(n+2)) counts twin pairs with weight
2 log n log(n+2). But it needs Type-I level N^{1−ε} relative to the *size* N ≈ x² of the elements, i.e.
moduli up to x^{2−ε}, while the sequence has only x elements: counts with d > x are 0 or 1 and carry no
distribution information. With a family of gaps (n, n + h), h ∈ ℋ, the sequence has x·|ℋ| elements of size
≈ x², so the level can be at most ≈ x·|ℋ|, and Λ₂-counting needs |ℋ| ≈ x^{1−ε}: no thinness at all.

**Verdict on N3.** A thin family of gaps supplies a second variable, but not a ring in which the pair becomes
an odd (prime-like) object, and the even-Ω route through Λ₂ needs a family of size x^{1−ε}. Rating lowered
to ★ (as a route to gap-2 parity). What would be needed instead: an encoding in which the twin condition is
*one* prime condition on a sparse sequence with a second structured variable, e.g. "q = x² + y⁴ prime and
q − 2 prime", which is strictly harder than both FI and twins. Recorded so that it is not re-proposed.

**Literature (A7).** Consistent with the above: Xiao (arXiv:2111.04136, Prop. 5.2, citing
Balog–Blomer–Dartyge–Tenenbaum) excludes square discriminants from the large sieve for roots of quadratic
congruences that drives the thin-variable Type I step; x² − y⁴ is the square-discriminant case. Irreducibility
is a standing hypothesis in Heath-Brown, Heath-Brown–Moroz and Maynard (incomplete norm forms). No source
explains a split-torus obstruction; FI's angular Fourier series becomes a Fourier integral there, a change of
tool rather than a known obstruction. **Existence is known for thin square gaps**: infinitely many prime
pairs (x, x + 2y²) with y ≤ x^ε (Tao–Ziegler 2008, polynomial patterns; abstract only), and an asymptotic
with y ≈ x^{1/2} (Tao–Ziegler 2016, Thm 1.4). Open: an asymptotic for y ≤ x^δ. Like Maynard–Tao, existence
with a small family of gaps does not touch a fixed gap.

**What survives, stated narrowly.** The parity of the *target* depends on the encoding: on the slice
{p + 2} the target Ω(p + 2) = 1 is odd; in the product sequence n(n + 2), and in any ring encoding of the
pair, it is even (Ω = 2). A second variable used *as ring structure* therefore does not help pairs. A
second variable used *as an average* is a different mechanism and is not affected: Matomäki–Radziwiłł–Tao
break parity on average over gaps h ≤ x^{8/33+ε} (A4) because the h-average **decouples** the pair into two
one-prime problems (odd targets, each handled by the bilinear structure of Λ itself) and absorbs the
correlation in an L²-average. Route A lives there. (The first version of this paragraph claimed that "the
encoding with a second variable (the family of gaps) makes the target even" in general; that contradicts
MRT and was corrected before it left the session: KNOWLEDGE F9.)

### 2.14 Route D answered, and the target in Friedlander–Iwaniec form

*7 Dec, eighth block. Round A7 (Ford–Maynard arXiv:2407.14368 read by a model with page references;
Friedlander–Iwaniec arXiv:math/9811186; Ford 2004; Tao's notes). Naming: Ford–Maynard's Type-I level is γ.*

**Route D, answered negatively (as far as the literature goes).** Below level 1 the parity ambiguity is not
finite-dimensional. Ford–Maynard Thm 6.4 (pp. 28–29): a weight can be prescribed freely on all factorisation
patterns with parts below 1 − γ, and the rest, including the weight on primes, is then forced; that is a
function space, not a parameter (our reading; FM conjecture, p. 28, that this class gives the optimal
bounds). Ford 2004 Thm 2: the single global condition Σ a_n μ(n) = o(x) leaves the Λ_k sums undetermined at
every level below 1. FM Thm 2.1: for every γ < 1, a short enough Type II range still admits sequences with
no primes. So **no finite set of sign facts is known to replace EH**; route D is closed.

**The target, in the standard form.** Friedlander–Iwaniec's asymptotic sieve gives primes in a sequence
(a_n) from two conditions (A7):
- (R) Type I: remainders summed over d ≤ D with x^{2/3} < D < x;
- (B) Type II: Σ_m |Σ_{N<n≤2N, mn≤x} γ(n, C) μ(mn) a_{mn}| ≤ A(x)(log x)^{−2^{22}} (absolute value inside
  the m-sum: ERRATA B1), for N in the window Δ^{−1}√D < N < δ^{−1}√x, 1 ≤ C ≤ x/D.
They state that (R) alone fails even at D = x^{1−ε}, and that narrowing (B) to N > √D would not break parity.
**For a_n = 1[n = p + 2]** (not supported on squarefree numbers, so FI's §9 version applies: ERRATA B2), the
twin prime conjecture follows from (R3) (cubefree moduli up to D·L², L = (log x)^{2^{24}}), (B), FI's side
conditions (9.1), (9.2) and FI's Theorem 2:
- (R) is primes in progressions to level above x^{2/3}, beyond Bombieri–Vinogradov's x^{1/2}, in the form FI
  need (to be checked: absolute values or well-factorable weights);
- (B) is a bilinear sum over factorisations p + 2 = mn with Möbius on one factor, N near √x: exactly the
  "edge method with sign" of §2.12. The 2026 papers' Type II sums (μ(m)β_n μ(mn+2), m rough, §2.12) are of
  this shape in some range; whether in FI's window, and for which coefficients, is a precise question.

This is the most precise statement of the goal the programme can make: **(B) for the shifted primes, in
FI's window, plus (R) beyond level 2/3**. Every route in §3 is now a proposal for one of these two
conditions, and should say which.

### 2.15 The 2026 weighted estimates against Friedlander–Iwaniec's window

*7 Dec, ninth block. From A6 (P1 pp. 3–17, 70) and A7 (FI pp. 1041–1045), both model readings. Lean:
`Parity/FIConditions.lean` (FI's (B) and (R) for the shifted primes as `hyp_*`; FI's theorem deliberately
not stated, its side conditions are untranscribed).*

Written out for a_k = 1[k − 2 prime], FI's (B) is Σ_p μ(p+2)·W_FI(p+2) with
W_FI(k) = Σ_{n | k, N < n ≤ 2N} γ(n, C): **μ(p+2) twisted by a divisor weight**. Lü–Wang–Wu's real estimate
(eq. 5.33) is of the same shape, Σ_p (log p) μ(p+2) W(p+2) = O(x(log x)^{−A}) for every A, with
W(k) = ∏_{i≤K} ω_i(k) ρ^{ω_i(k)−1}/V_i counting k's prime factors in K prescribed intervals.

| | FI (B) for p + 2 | Lü–Wang–Wu (5.33) |
|---|---|---|
| scale of the factor carrying the structure | N ≈ x^{1/2} (between √D/Δ and √x/δ) | primes of size exp((log x)^{0.2}) (log Y ≍ (log x)^{≤0.2}) |
| saving | (log x)^{−2²²} | (log x)^{−A}, any A |
| twin primes contribute | 0 if p + 2 > 2N (Lean `fiWeight_prime`); ≈ −1 each if p + 2 ∈ (N, 2N] (ERRATA B3) | 0 (no small factors) |

The saving would be enough; the window is not. FI remark that (B) restricted to N > √D would not break
parity; Lü–Wang–Wu sit far below even that. Their counting step, the determinant equation
bmn − ars = 2(a − b) (P1 eq. 4.12), uses that a, b ~ Y are tiny next to m, n; in FI's window all four
variables are comparable and the problem becomes FI's own Type II difficulty. **Distance, as one number:**
the 2026 mechanism reaches auxiliary factors of size Y = exp((log x)^{0.2}); (B) needs Y ≈ x^{1/2}.
Whether their mechanism degrades gracefully as Y grows (say to exp((log x)^{c}), c → 1, or to x^ε) is a
precise question a specialist could answer from §4 of P1; we cannot.

### 2.16 Under RH, and "it cannot be proven": barrier theorems in Lean

*7 Dec, fourteenth block, on Reichardt's instruction: "assume that Alpöge's RH proof is correct … If we dont have
any ideas that could help yet, we need to find them. Or … prove that it cannot be proven." RH enters as the named
assumption `hyp_RH := RiemannHypothesis` (Mathlib's statement). **Status (round A8, model reading):** a
machine-checked Lean proof of RH and of GRH for Dirichlet L-functions (Alpöge with Claude, 20 Nov 2026; shorter
version by Sernau et al., Lean 4.35.0), certified by the Lean FRO / Mathlib Initiative for Mathlib's statement;
no paper, not refereed or read through by a mathematician; not ERH or GRH for other L-functions. This repository
has not checked it.*

**What RH does and does not do here.**
- It does **not** break parity: it is information about Λ(n) alone (one variable, through ζ's zeros). Twin primes are
  not known under GRH either; the conditional routes to bounded gaps run through Elliott–Halberstam, not RH. In the
  language of §2.12 RH strengthens the one-variable edge-and-sign method (the Euler product) that already works, and
  adds nothing for pairs.
- It **sharpens S2**, in the corrected form of ERRATA B16: the s = 0 contribution can be kept as an exact Hankel
  integral and the rest moved to Re s = −1/2 + ε, giving O_ε(H^{−1/2+ε}) after the pole terms and that integral (the
  first version spoke of "the full log expansion", which diverges).
- It **names the next missing information.** Under RH, Montgomery's pair correlation F(α) of the zeros is known for
  |α| < 1; Goldston–Montgomery: F(α) for α ≥ 1 is equivalent to the variance of primes in short intervals, i.e. to
  prime-pair statistics *averaged over the gap* (route A). So, with RH granted, the next information a proof needs has
  a name in the language of zeros: their pair correlation beyond |α| = 1. That is still about averages over h; the
  single gap h = 2 needs more (A8 checks what is known).

**What A8 found on RH and prime pairs.** Goldston–Montgomery (under RH): pair correlation F(α) ~ 1 on ranges
α ≥ 1 ⟺ the second moment of primes in short intervals. Montgomery–Soundararajan: implications run from prime
tuples to zero statistics; the converse reaches variances averaged over h, never an individual h. Nothing is proved
under RH or GRH for a fixed h or for almost all h ≤ H with H < x^{8/33}; MRT remark that GRH would "do much better"
and defer it, and A8 found no follow-up. **That is the most concrete lead under the author's assumption: route A′**
(averaged Hardy–Littlewood under GRH with small H; round A9 running).

**"It cannot be proven": three readings.**
1. *Independence from ZFC or PA*: the twin prime conjecture is a Π₂ statement; no technique is known for proving such a
   natural statement independent, it is believed harder than proving it, and independence would not decide its truth.
   Not pursued.
2. *Impossibility for a class of methods*: this is the parity barrier, and it is now a Lean theorem (`Barrier.lean`):
   - `parity_barrier_primes`: no property of weight sequences that is invariant under Type-I equivalence (congruence
     sums to level x^θ agreeing up to x(log x)^{−A} for every A) decides whether a nonnegative sequence puts unbounded
     weight on primes. Input: `hyp_liouville_typeI` (PNT for λ, a known theorem, not formalised).
   - `parity_barrier_twins`: under `hyp_chowla_typeI` (binary Chowla for λ(n)λ(n+2) in progressions with arbitrary
     log saving, OPEN), if the twin prime conjecture is true then no pair-Type-I-invariant property detects twin mass;
     `twin_detector_refutes` reads it the other way.
   These are statements about *procedures*: they say exactly which information any proof must contain beyond Type I.
   They do not cover bilinear (Type II) information, averages over shifts, or Euler products, which is where every
   known parity-breaking method lives (§2.12).
3. *Complexity barriers* ("natural proofs" for number theory): none known; Green's result that μ is uncorrelated with
   AC⁰ circuits is about computation, not proofs. A8 checks the literature.

**The useful next barrier theorem** (route B below): extend the procedure class to Type I + Type II in a range, i.e.
formalise Ford–Maynard's Theorem 2.1 for the shifted primes: for every level < 1 a short enough Type II range still
admits a sequence with no primes. That would make the remaining target (FI's window (B)) a theorem of the form "with
less than this, it cannot be proven".

### 2.17 Under GRH: the averaging route has a floor, and the level half reduces to zero statistics

*7 Dec, fifteenth block. Round A9 (`literature-rounds/2026-12-07/A9-averaged-HL-under-GRH.md`), model readings.*

**Route A′ is essentially known, and it has a floor.**
- Under GRH, the Goldbach asymptotic holds for all even 2n in [N, N + H] except O(H^{1/2}(log N)³) of them, as soon as
  H/(log N)⁶ → ∞ (Kaczorowski–Perelli–Pintz, Monatsh. Math. 116 (1993), read). A prime-pair analogue under GRH for
  H ≥ (log)^{27} is attributed by them to Wolke; A9 could not locate it. The KPP argument plausibly carries over to
  Σ Λ(n)Λ(n+h) line by line (A9's inference, not checked).
- MRT (footnote 4): their arguments cannot work for H below about log x **even under GRH, GLH or EH**, because the
  h = 0 term dominates.
- Consequence for route A: shrinking the window cannot reach a fixed gap. At H ≈ (log x)^{6+ε} the known method leaves
  ≈ H^{1/2} exceptional gaps; the collapse to h = 2 needs fewer than one, and at H ≲ log x no averaging argument of
  this kind applies at all. **Route A's "average, then shrink" strategy is blocked by a floor; the collapse needs a
  different mechanism** (consistent with §2.10 N4: dilation is the only known shift-to-shift transfer, and it loses r²).

**The level half of the target may reduce to zero statistics.** Kandhil–Languasco–Moree (2026; **abstract only, not
verified**): GRH plus a pair-correlation conjecture for zeros of Dirichlet L-functions implies Montgomery's conjecture
for primes in progressions, hence Elliott–Halberstam. If correct, then with GRH granted (machine-checked, A8),
FI's (R3) for the shifted primes (level D·L² < x^{1−ε}) would follow from that pair-correlation conjecture. And
Murty–Vatwani: EH + their (1.4) ⇒ twin primes. So the chain, every link but GRH open or unverified:

  GRH (machine-checked) + PC for Dirichlet L-zeros (open) ⟹ EH (KLM, unverified) ⟹ (R3);
  EH + Murty–Vatwani (1.4) (open) ⟹ twin primes;  EH-level (R3) + FI (B) (open) + FI Thm 2 ⟹ twin primes.

**Where the parity content sits now.** In both chains the parity-breaking information is in the *last* open
hypothesis: MV's (1.4) (Λ(n)μ(n+h) equidistributed in progressions relative to its mean) or FI's (B) (Möbius-twisted
bilinear sums of p + 2 in the window near √x). Neither is a statement about zeros of L-functions of the kind RH, GRH
or pair correlation supply. So, even granting all of analytic number theory's zero conjectures, the bilinear, parity-
sensitive input remains. That is the sharpest form of the barrier this programme has: **zero statistics can deliver the
level, not the parity.**

**Do not claim** (A9): "under GRH, almost all h ≤ (log x)^{6+ε}" with KPP as the citation (KPP is Goldbach only);
an MRT GRH version (announced, not done); Wolke's twin result (unlocated); KLM's implication (abstract only).

### 2.18 New ideas for the goal, generated and filtered (7 Dec, sixteenth block)

*On Reichardt's instruction: "No person has this idea yet … We need to come up with it ourselves." Each idea is put
through the filters this roadmap has built: (F-a) does it give information on Re z + Re w < 0 near the origin, i.e.
the component of G(z, −z) odd under (z, w) ↦ (−z, −w) (§2.9)? (F-b) edge or bulk (§2.12)? (F-c) does it supply FI's (B)
for p + 2 or MV's (1.4) (§2.14, §2.17)? (F-d) does it stop at the averaging floor or lose the transmission r² (§2.17,
§2.10 N4)? Ideas are ours as formulations; none is claimed new without a literature check, and most are likely
known in some form to specialists. Verdicts are dated and may be overturned.*

**I1. Decompose (B) through the prime itself: the split quadric ab − mn = −2.** FI's (B) for p + 2 is
Σ μ(m)·μ(n)γ(n, C)·1[mn = p + 2], with weights factorable for coprime m, n. Decompose 1[p prime] by Heath-Brown's
identity into pieces α(a)β(b) with ab = p. Then (B) becomes a sum of quadrilinear forms over the **split quadric
ab − mn = −2**, all variables ≈ x^{1/4}…x^{1/2}:
- pieces where b is long and smooth reduce to the distribution of the convolution μ * μ′ (μ′ = μ·γ(·, C)) in the single
  progression −2 mod a, for moduli a up to x^{1/2+}: a *Type I statement about a function on the left half-plane*
  (μ * μ = d_{−2}, z^{Ω}-type at z = −2), i.e. Bombieri–Vinogradov beyond level ½ for Möbius convolutions at a fixed
  residue: EH-type for μ, not known, but of the "level" kind that §2.17 says zero statistics might deliver;
- pieces with two arbitrary long variables on each side are quadrilinear Kloosterman-type forms on the quadric; the
  spectral theory of SL₂ (Deshouillers–Iwaniec) handles such forms when enough variables are smooth.
Filters: (F-a) yes, through μ; (F-b) both pieces are about composites with factors near √x, i.e. the right window;
(F-c) it *is* (B), restructured; (F-d) no averaging. **Verdict: live, ★★★.** It is very likely the standard
architecture (Chen's switching and Iwaniec's work have this shape); its value for us is that it splits (B) into a
"level" part, which §2.17 links to zero statistics under GRH, and a "spectral" part. **First step:** write the
decomposition with exact ranges and say, piece by piece, which known theorem covers which range (BFI, Maynard,
Deshouillers–Iwaniec, Drappeau). A literature round with exactly that question.

**I2. Interpolate in the rank: shifted convolutions of "rank-z" objects.** At positive integers k, l, the joint law
for d_k(n) d_l(n + 2) is a shifted convolution of coefficients of Eisenstein series on GL_k × GL_l, which spectral
theory controls (k = l = 2 classical; all k, l claimed with relative error by Walsh, arXiv:2610.40439, unrefereed). The
twin corner is "rank 0". Idea: a theory in which the spectral decomposition depends analytically on a complex rank z
and can be continued to z = 0. Filters: (F-a) at integer points the fake 1 − λλ is believed to satisfy the same
correlations (they are level-1 Type I information; §2.11, Bombieri leaves one parameter even at level 1), so integer-
rank data *alone* cannot pin the fake; continuation in the rank from Re z > 0 is exactly what P1 forbids **unless**
the rank-z structure carries information beyond its values (functional equations in z). (F-d) no averaging.
**Verdict: speculative, ★.** No object "Eisenstein series of complex rank" is known; recorded because it is the only
idea here that would use automorphy, not sieving.

**I3. Tilted entropy decrement.** Tao's argument at the edge: under the tilted measure r^{Ω(n)}, typical n has
≈ r log log x prime factors, so the dilation scales n ↦ n/p available to the entropy argument number ≈ r log log x,
and each transmits with |zw| = r². At r ≈ 1/log log x (where the twin mass sits, §2.10 N1) there are O(1) scales.
**Verdict: dead, with the reason quantified.** Recorded so it is not re-proposed.

**I4. Use the bulk middle: k = p + 1.** A twin pair (k − 1, k + 1) has a middle k that is a *bulk* number (even, typically
many small factors), so entropy/dilation methods work on k. But the fake 1 − λ(k−1)λ(k+1) does not depend on k's
factorisation, so no information about k can exclude it; and odd-order correlations λ(k−1)λ(k)λ(k+1), which are known
(Tao–Teräväinen, log-averaged), say nothing about the fake's twin count. **Verdict: dead** (F-a fails).

**I5. Gaps in a structured family, dilated: 2p and the identity Σ_{p|n} z^Ω w^Ω'(·; 2p) = zw G_{x/p}(·; 2).** Averaged
results over gaps {2p} (GRH, KPP-type) give prime pairs at gap 2p, but the dilation identity links gap 2p to gap 2 only
through pairs (pm, p(m + 2)), i.e. semiprimes, never primes. **Verdict: dead** (F-a: the link is at [z²w²], not [zw]).

**I6. Stickelberger instead of Pellet.** Characteristic p breaks parity because μ(f) is a character of disc f
(Pellet). Over ℤ the analogue, Stickelberger's theorem, gives the parity of the number of irreducible factors of a
*polynomial modulo p* as a Legendre symbol of its discriminant, i.e. parity of polynomials mod primes, not of integers.
To use it one would encode "p + 2 is prime" as a factorisation statement about a polynomial modulo primes. No such
encoding is apparent. **Verdict: ★ as a question, recorded:** is there a family of polynomials F_n with
λ(n) = (disc F_n / ·)-type expressions? (This is §2.10 N5 made concrete.)

**I7. Ring encodings and split forms** (§2.13): dead (even target; square discriminant).

**I8. Zero statistics beyond RH** (§2.16–§2.17): deliver the level, not the parity. Dead for the parity half.

**What survives.** I1 is the one idea with a concrete next step, and it keeps the problem where it belongs: (B) in
FI's window, split into a level part (μ-convolutions in a progression beyond ½, possibly reachable from zero statistics
under GRH) and a spectral part (quadrilinear forms on ab − mn = −2). If both parts had known theorems in all ranges,
twin primes would follow from FI's Theorem 2; they do not, and the first useful product is the exact table of which
ranges are covered. I2 and I6 are recorded as the two genuinely different directions (automorphy in a complex rank;
a Stickelberger-type encoding), both without a known starting object.

### 2.19 Route Q mapped: the core is the problem itself

*7 Dec, seventeenth block. Round A10 (`literature-rounds/2026-12-07/A10-route-Q.md`; ~15 PDFs read by a model, with
pages; Opera de Cribro, Iwaniec 1972/1980, BFI, Deshouillers–Iwaniec 1982 not opened).*

**Corrections to §2.18 I1 (ERRATA B14).** Because of the absolute value in (B), the variable m carries c_m μ(m) with
c_m arbitrary, so m is never smooth; the ranges are n ∈ (x^{1/3}, x^{1/2}), m ∈ (x^{1/2}, x^{2/3}); and the
Type II × Type II pieces are **not** "of Kloosterman type": every Kloosterman/spectral input in the literature
(Deshouillers–Iwaniec Thm 12, Drappeau, Lichtman, Pascadi's large sieve) needs two smooth variables, and these
pieces have none (A10's inference from the shape of those theorems).

**The coverage table** (A10's bookkeeping; Vaughan's identity from memory there):

| piece of (B) for p + 2 | status |
|---|---|
| p-side Type I, modulus a ≤ x^{1/2−ε} | covered (Bombieri–Vinogradov for convolutions) |
| piece (i): (c·μ) * μ′ in the class −2, moduli a > x^{1/2} | open (Fouvry–Radziwiłł reach 17/33 with absolute values but save only (log x)^{1−ε}; Maynard / Grimmelt–Teräväinen need triply well-factorable moduli) |
| Type III pieces | open |
| Type II × Type II, a ∈ [θ_I/2, 1 − θ_I/2] for Type-I level x^{θ_I} | **open, and the window never closes for θ_I < 1: the parity-carrying part** |
| (R3) at level > 2/3 with absolute values | open (EH would give it; GRH would not; record with factorable weights 5/8, Pascadi arXiv:2505.00653) |

FI (p. 1046): "we have no idea how to prove … (B)". Tao (2014 post, per A10): such correlations are at least as
difficult as twin primes. **So route Q does not reduce the problem; it re-identifies its core**: the correlation of
two arbitrary bilinear forms over the split quadric ab − mn = −2, in the window around x^{1/2}. Route Q is closed as
a reduction; its table stays as the map of the wall.

**A reformulation of the core, recorded (I9).** Solutions of ab − mn = −2 are the integer matrices
[[a, m], [n, b]] of determinant −2, i.e. three SL₂(ℤ)-cosets: the core is a sum over a Hecke correspondence (T₂)
of a product function α(a)β(b)γ(m)δ(n) of the four entries. Spectral theory needs that function to be smooth on
SL₂(ℝ); arithmetic coefficients are not. Likely classical; no route from it is visible. Recorded, not rated.

**I6 examined once more.** Pellet's formula works in F_q[T] because the Frobenius acts as a *permutation of the roots*
of f, and μ(f) is the sign of that permutation. For an integer n there is no Galois-type object whose "Frobenius sign"
is λ(n): the prime factors of n carry no permutation action. Quadratic reciprocity gives λ(n) = (p/n) only when p is a
non-residue modulo every prime factor of n, i.e. on sets defined by the factorisation already. **The precise missing
object for I6: a family of Galois-type structures X_n, defined without factoring n, with sign(Frob | X_n) = λ(n).**
None is known; recorded as the sharpest form of N5/I6.

### 2.20 I6 closed: Chebotarev forbids a fixed Galois object with sign λ

*8 Dec. Reasoning by Claude; the facts used are classical (Zolotarev–Frobenius, Chebotarev, Fried's theorem on Schur's
conjecture), the conclusion is ours as a formulation and not read by anyone else.*

There **are** permutation signs defined without factoring n: by Zolotarev–Frobenius the sign of x ↦ ax on ℤ/nℤ is the
Jacobi symbol (a/n). For odd n, the sign of any permutation of ℤ/nℤ compatible with the Chinese remainder theorem is
multiplicative over the prime factors (the sign of σ₁ × σ₂ on X₁ × X₂ is sign(σ₁)^{|X₂|} sign(σ₂)^{|X₁|}). So I6 asks
for a uniformly defined permutation that is **odd modulo every prime**; its sign on ℤ/nℤ would be (−1)^{ω(n)} = μ(n)
on odd squarefree n.

- Polynomial maps: a polynomial that permutes ℤ/pℤ for all large p is, by Fried's theorem (Schur's conjecture), a
  composition of linear maps, Dickson polynomials and powers; only the linear ones permute for *all* p, and their signs
  are Legendre symbols, which take the value +1 at half the primes.
- More generally, if the permutation modulo p is the action of Frobenius on a fixed finite Galois set (any construction
  "defined uniformly" from a fixed algebraic object), its sign is a Frobenian function of p, and by Chebotarev it takes
  the value +1 on a set of primes of positive density. λ takes the value −1 at **every** prime, so it is not Frobenian.
- Characteristic p escapes because the Galois set is the polynomial's *own roots*, which vary with f. Over ℤ the
  analogue of "n's own roots" is n's prime factorisation: the construction becomes circular.

**Verdict: I6 is dead in the form "a fixed Galois object"**; the remaining loophole is an object X_n that varies with
n in a non-Frobenian way without encoding the factorisation, for which no candidate is known. Recorded so that the
characteristic-p analogy is not re-proposed without saying how it escapes Chebotarev.

### 2.21 Ideas from the characteristic-p proof, ingredient by ingredient (8 Dec; table checked by A11, corrections below)

*On Reichardt's "Ideas". Method: list the ingredients of the one setting where a twin-prime theorem is proved
(F_q[T], Sawin–Shusterman; Keating–Rudnick) and ask, for each, what the integer analogue is. **The table is from
memory and is being checked against the papers (round A11); nothing here is to be quoted before that.***

| ingredient over F_q[T] | role | integer analogue |
|---|---|---|
| Pellet: μ(f) = (−1)^{deg f} χ(disc f) | parity becomes a character | none: every continuous character G_Q → {±1} is Frobenian, so by Chebotarev it is +1 on a positive density of primes, while λ = −1 on all primes (closes I6 in every Galois form) |
| f ↦ f + g^p keeps the derivative | a family in which μ is structured | none known |
| reversal f(T) ↦ Tⁿf(1/T) (Keating–Rudnick) | short intervals / shifts ↔ arithmetic progressions | none: no multiplicative involution of ℤ exchanging additive shifts with progressions |
| Deligne's RH for varieties over F_q | cancellation in families | RH for ζ and GRH for Dirichlet L-functions (machine-checked, an assumption here): single L-functions and the family of characters, not families varying with the shift |
| Katz-type big monodromy | (A11: not in the main chain of the parity break) | — |

**Checked against the papers (round A11, `literature-rounds/2026-12-08/A11-char-p-mechanism.md`, model readings with
page references to arXiv:1808.04001v2 and 1204.0708):**
- Sawin–Shusterman's twin-prime theorem holds for p odd, q > 685090·p², q fixed, degree → ∞, with a power saving.
  **The only parity-breaking step is Pellet + the derivative trick**: disc f = ±Res(f, f′), and on each line
  r + s^p (fixed derivative) μ(r + s^p) is a fixed shifted quadratic character in s (Lemmas 3.1–3.2). Deligne's
  Weil II then bounds short character sums (Thm 2.1); **big monodromy is not in the main chain** (the only monodromy
  input is Kℓ₂ in a Fouvry–Michel-type appendix). Correction to the table: row "Katz-type big monodromy" is not an
  ingredient of the parity break.
- Keating–Rudnick's f* = T^{deg f}f(1/T) is a multiplicative, Λ-preserving involution mapping short intervals onto
  progressions **modulo powers of T** (Lemma 4.2). Over ℤ the *additive* half exists: digit reversal in base b maps
  intervals to residue classes mod b^k; what fails is multiplicativity (carries). J1 sharpened accordingly.
- K. Conrad ("a non-analogy", 2005, §4) states that the function-field Möbius formula "does not require factoring"
  and has no integer counterpart; Kowalski (Bourbaki 1193, 2022, §§4–5) names the algebraic Möbius formula and Deligne's
  RH as the steps that escape the integer–polynomial analogy. Afshar's number-field "Proto-Pellet" is built from the
  factorisation (tautological).
- **The Chebotarev argument rules out exact equality only.** λ *approximately* equal to a real character χ on the primes
  up to x is the Siegel-zero scenario, and Heath-Brown proved that Siegel zeros imply twin primes (the "illusory
  sieve"). So the integer avatar of Pellet's mechanism exists in exactly one known form, the exceptional character,
  and **GRH for Dirichlet L-functions (machine-checked; the author's working assumption) excludes it.** Under the
  assumption, the only known integer form of the mechanism that proves twin primes in characteristic p cannot occur.

**Synthesis after J4 (8 Dec).** Every method in the catalogue sees either *one variable at a time* (Euler products,
Selberg–Delange, primes in progressions) or *averages over the shift* (circle method, dispersion, MRT, Gowers norms and
inverse theorems, entropy decrement via dilations). A fixed shift is invisible to both classes. Characteristic p escapes
through a third kind of information, a formula for μ that does not factor (Pellet + the derivative trick), whose only
known integer avatar (Siegel zeros) GRH excludes. What remains open in this catalogue: J1 (a multiplicative "reversal")
and J2 (L-function families indexed by the shift), both without a starting object.

**Ideas, filtered.**
- **J1, an integer "reversal"** (★; **dead for twins, §2.22 and ERRATA B20**: reversal exchanges intervals with
  progressions, not shifts): a map, multiplicative where it matters, exchanging n + 2 with a progression
  condition, would turn twins into a progression problem (controlled under GRH). Digit reversal in base b already
  exchanges intervals and residue classes mod b^k; the missing property is multiplicativity, destroyed by carries. The precise question: which weaker
  property (multiplicative on smooth parts? on rough parts? up to a bounded error?) would suffice, and is any such map
  possible. Most candidates are ruled out by multiplicativity plus additivity.
- **J2, L-function families parametrised by the shift** (★★): the next object after RH/GRH; shifted-convolution
  Dirichlet series Σ Λ(n)Λ(n+h)n^{−s} have no known family/monodromy structure. I2 seen through the char-p lens.
- **J3, zero language at fixed h** (reformulation): fixed h needs pair correlation of zeros against test functions of
  unbounded Fourier support; known for |α| < 1 (Montgomery), the h-average buys α ≥ 1 (Goldston–Montgomery). Not a
  route; sharpens §2.17.
- **J4, a dichotomy through inverse theorems** — **dead (8 Dec), with the reason computed.** "Λ would avoid the
  difference 2" means: with finitely many twins, Σ_{n≤x} Λ(n)Λ(n+2) = O(1) instead of ~ 2C₂x, i.e. the balanced function
  Λ′ = Λ − (model) has a shift-2 correlation that deviates from the prediction by ≈ 2C₂x. Inverse theorems are triggered
  by large Gowers norms, and ‖f‖_{U²}⁴ ∝ N^{−3} Σ_h |Σ_n f(n) f̄(n+h)|²: a deviation of size x at a *single* h changes it by
  O(x²/x³) = O(1/x). The same holds for every U^k (a fixed shift is a degenerate, infinite-complexity pattern). So even a
  total absence of twins is invisible to every inverse theorem: the averaging floor (§2.17) on the structure-theory side.
- **J5, Ax–Kochen transfer** (dead): transfer relates ℚ_p and F_p((t)), not ℤ and F_q[T].
- **J6, minor-arc equidistribution of |S(α)|² against e(2α)** (dead): circular (§2.8).

### 2.22 J1 developed: the reversal does not touch twins; the real mechanism is a shift-invariant derivative

*8 Dec, on Reichardt's "develope J1". Reasoning by Claude; the facts about F_q[T] are from A11's reading of
Sawin–Shusterman and Keating–Rudnick; the conclusions are ours, not read by anyone else.*

**1. What the reversal does (Keating–Rudnick, Lemma 4.2).** f* = T^{deg f}f(1/T) is multiplicative, (fg)* = f*g*, maps
irreducibles to irreducibles (f(0) ≠ 0), and turns "top coefficients fixed" (a short interval) into "bottom coefficients
fixed" (a progression mod T^k). It exchanges **short intervals** with **progressions**.

**2. What it does to a twin pair: nothing useful.** (f + 2)* = T^n(f(1/T) + 2) = f* + 2T^n: a twin pair becomes a pair of
primes differing by 2T^n (in the leading coefficient only), still a binary problem at a fixed difference. Over ℤ, base-b
digit reversal maps (n, n + 2) to (m, m + 2b^{D−1}) (absent carries) and does not preserve primality at all.
**Correction (ERRATA B20):** §2.21 described J1 as "a map exchanging n + 2 with a progression condition"; reversal
exchanges intervals with progressions, not shifts. **J1 is irrelevant to twin primes** (relevant only to primes in short
intervals, a one-variable problem controlled under RH).

**3. The fixed-shift mechanism in characteristic p.** Pellet: μ(f) = (−1)^{deg f}χ(disc f), and disc f = ±Res(f, f′) is
a Jacobi symbol with modulus f′ (Sawin–Shusterman Lemmas 3.1–3.2, per A11). Since (f + 2)′ = f′, **both μ(f) and μ(f + 2)
are characters modulo the same modulus f′**, so μ(f)μ(f + 2) is one character of f(f + 2) mod f′, and the fixed-shift
correlation becomes a character sum. The derivative trick r + s^p is the same phenomenon ((s^p)′ = 0). The essential
property: **a derivative invariant under the shift**.

**4. Over ℤ there is no such derivative.** Der(ℤ) = 0: an additive D with D(ab) = aD(b) + bD(a) has D(1) = D(1·1) = 2D(1),
so D(1) = 0 and D(n) = nD(1) = 0. The candidates that exist are not shift-invariant: the arithmetic derivative (p′ = 1,
Leibniz) is not additive; Buium's p-derivations δ_p(n) = (n − n^p)/p, the accepted integer analogue of derivations
(arithmetic differential equations), satisfy δ_p(n + 2) ≠ δ_p(n). The integer substitute for "λ is a character" is the
Siegel-zero scenario (§2.21), excluded by GRH.

**The question J1 turns into (J1′).** Is there any family of maps D_n on ℤ (not a derivation; possibly depending on the
size of n, a prime p, or a residue class) such that (a) λ(n), or λ on numbers with few prime factors, is a character
evaluated at something built from n and D_n, and (b) D_{n+2} = D_n? Condition (a) without (b) is the Siegel-zero
avatar; (b) without (a) is trivial (a constant D). Both together would be the integer form of the characteristic-p
mechanism. We know no candidate and no proof that none exists beyond Der(ℤ) = 0. ★ (a precise question, no starting
object). This closes J1 in its original form and leaves J1′ and J2 as the catalogue's two open directions.

### 2.23 J1′: the strict form is impossible (no additive Frobenius); the relaxed form is refuted numerically, and its one trace is Heegner's 163

*8 Dec, on Reichardt's "do both". Reasoning by Claude; claim T14.*

**Strict J1′ is impossible.** "D_{n+2} = D_n for all n" forces D to factor through n mod 2. Characteristic p escapes
because its derivative is invariant under a whole *subring* (constants and p-th powers), which exists because Frobenius
x ↦ x^p is additive there. The only ring endomorphism of ℤ is the identity, and x ↦ x^p is not additive (Buium's δ_p
measures exactly this defect). The Fermat quotient q_p(n) = (n^{p−1} − 1)/p mod p is a homomorphism (ℤ/p²)^× → ℤ/p, but
e(q_p(n)/p) is just a Dirichlet character mod p², so it adds nothing beyond characters.

**The relaxed form must be scale-like.** "D_{n+2} = D_n for most n" makes D a function of the block ⌊n/B⌋ (top digits).
Condition (a) then says λ is *locally* character-like: on each block, close to a real character with modulus depending
on the block. **T14** (N = 2·10⁶, B = 1000, 1998 blocks, real characters of modulus ≤ 200): median block-maximum of
|Σ λ(n)χ(n)|/B is 0.076 (λ), 0.076 (λ(k² − 1), the twin-parity sequence), 0.075 (random signs); no block exceeds 0.5.
Both candidates refuted at this scale (pre-registered criterion). Expected (cancellation of twisted sums in short
intervals, Matomäki–Radziwiłł type; not read here); a finite computation cannot refute J1′ in general.

**The one trace: Heegner's 163.** The largest λ-correlation, 0.274, is on [1000, 2000) with the character (·/163) (then
0.22, 0.21 on the next blocks). ℚ(√−163) has class number 1, which forces (p/163) = −1 for every prime p < 41 (the reason
x² + x + 41 is so often prime); so λ(n) = (n/163) on 37-smooth n, and λ looks like this character on blocks where such n
weigh. This is the integer avatar of Pellet's mechanism ("λ is a real character on the small primes") at finite scale; it
fades as larger primes enter. A Siegel zero would be the version that does not fade, which is why Siegel zeros imply
twin primes (Heath-Brown) and why GRH, which excludes them, closes this door.

**Verdict.** J1′ is closed: strict form impossible (no additive Frobenius on ℤ), relaxed form refuted at accessible scale
and, asymptotically, equivalent to the Siegel-zero scenario. The catalogue's last open direction is J2 (L-function
families indexed by the shift), without a starting object.

### 2.24 J2 explored: no family structure in the shift, numerically or in the literature

*8 Dec, on Reichardt's "start to explore J2". Numerics in `explore/j2/` (DATA); literature round A13
(`literature-rounds/2026-12-08/A13-J2-shift-families.md`, model readings).*

**Numerics.** Prime-pair counts C(h) for every even h ≤ 2000, x = 10⁶, 10⁷, 10⁸, against 𝔖(h)·Li₂(x − h): the residuals
are about half as dispersed as independent Poisson counts (std ratio 0.465, 0.494, 0.526) and show no dependence on
log h, ω(h) or neighbouring h (|correlations| ≤ 0.07 at x ≥ 10⁷). A random model sieved by the primes ≤ y reproduces the
effect as y grows (ratio 0.888, 0.757, 0.578 for y = 5, 100, 1000 at x = 10⁷): the rigidity is local sieve structure,
already encoded in 𝔖(h). **No family structure in h beyond the singular series is visible at this resolution.**

**Literature (A13).** No family structure in h is known for Λ: no study of a double series Z(s, w) built from Λ, no
continuation of L_h(s) = Σ Λ(n)Λ(n+h)n^{−s} beyond Re s = 1 for any h, no spectral expansion in h, even conjectural.
For d(n)d(n+h) individual h comes from spectral theory, not averaging: the shifted sum is a Fourier coefficient of a
product of automorphic forms, expanded over the SL₂(ℤ) spectrum with pointwise bounds on the spectral coefficients
(Blomer–Harcos; Deshouillers–Iwaniec; Motohashi). It fails for Λ because no automorphic form has coefficients Λ(n), and
Λ = −μ * log puts μ on the divisors above √x, where the parity barrier sits; every unconditional correlation result needs
one factor close to 1, τ or a GL₂ coefficient (Drappeau–Topacogullari). Warning sign: the Goldbach series
Σ_n (Σ_{k+m=n} Λ(k)Λ(m)) n^{−s} has Re s = 1 as a **natural boundary** under RH plus linear independence of the zeros
(cited in Bhowmik's survey), so double series built from Λ may not continue at all. In function fields an individual
shift comes from Pellet (Sawin–Shusterman) or a per-shift Galois computation (Bary-Soroker), not from a family over h.

**What a J2 starting object would have to supply** (A13): a function on Γ\G whose Fourier coefficients are the shifted
sums of Λ, a spectral basis with multiplicative, pointwise-bounded h-coefficients, and uniform bounds on the spectral
weights; and it would have to handle the μ-twisted divisors above √x. None is known. **J2 is closed as an exploration:
no starting object, and a natural-boundary warning.** With J1′ closed (§2.23), the catalogue of §2.18–§2.24 has no live
direction left.

### 2.25 Mirror ideas: +0 and −0, rotations versus reflections, chirality, root numbers, Thue–Morse (8 Dec)

*On Reichardt's question "how does a mirror work … what is the analogy of 0 … can we prove that no −0 exists?".
Lean: `selbergGen_even`, `gap2Gen_odd`. Literature: A14 (`literature-rounds/2026-12-08/A14-root-numbers-selmer-parity.md`).*

**−0.** In ℤ (in any group) −0 = 0: 0 + 0 = 0, so 0 is its own inverse, and inverses are unique. "+0 versus −0" exists only
where the *direction of approach* matters: floating point (1/(+0) = +∞, 1/(−0) = −∞) and the two banks of a branch cut.
paper-S2's (log H)^κ terms are exactly the jump of ζ(s+1)^κ between the banks "+0" and "−0" of its cut at s = 0.

**M1 (exact, Lean).** Selberg's fake transform gen(z) + gen(−z) is **even** in z (`selbergGen_even`): its odd
coefficients vanish, in particular the z¹-coefficient that counts primes (`selberg_coeff_one`). The prime count is the
derivative at 0, i.e. the odd part, detected by comparing z = +ε with z = −ε. **The sieve sees only the even part near 0:
it cannot tell +0 from −0.** For twins the roles exchange: the fake G(z,w) − G(−z,−w) is **odd** under the double mirror
(z,w) ↦ (−z,−w) (`gap2Gen_odd`), and twins sit in the even coefficient zw, which the fake has zero.

**M2 (exact).** On ℝ, −1 is a reflection; on ℂ, z ↦ −z is a **rotation by π**, and the mirror is conjugation z ↦ z̄. The parity
boundary (the imaginary axis, §2.3) is exactly where rotation by π equals the mirror (−z = z̄), which is why the fake equals
the signal there (`gen_neg_eq_conj_of_re_eq_zero`). Among rotations z ↦ e^{iφ}z only φ = π yields a perfect fake under the
standard sieve criterion, because 1/Γ vanishes at −1 (§2.3 correction, third reading).

**M3 (analogy, quantified, dead).** Sieve information is "achiral"; parity needs a chiral probe correlating with λ
without factoring: a real character with χ(p) = −1 on many small primes (a "chiral seed"). Heegner's 163 is one (p < 41;
T14's outlier). Multiplicativity amplifies a seed over smooth numbers only, so it fades; under GRH every real character mod q
has χ(p) = +1 for some p ≤ 2(log q)², capping the seed. The non-fading seed is a Siegel zero (excluded by GRH).

**M4 (a known exact bridge; reformulation).** The functional equation is a mirror s ↔ 1 − s and its sign, the root number,
is a parity. Helfgott (arXiv:math/0408141, Thm 6.6, read by A14): in a one-parameter family, W(E_t) = g·h·λ(M_E(t)) with
M_E the product of the multiplicative places; Dokchitser–Dokchitser (Annals 2010, Thm 1.4): the parity of the p^∞-Selmer
corank equals the root number, for every E/ℚ and p. So a family with M_E = x² − y² makes **Chowla for λ(t² − 1), i.e.
twin-prime parity, equivalent to equidistribution of p-Selmer parity in progressions** (A14's analysis via Helfgott §7.7;
Helfgott's thesis is titled "Root numbers and the parity problem"). No one has proved the Selmer side independently: all
Selmer-parity statistics are for quadratic-twist families (character-like parity); even the average root number over all
elliptic curves is open (Bhargava–Shankar). **The cleanest statement of where new information could come from:
arithmetic-geometric control of Selmer parity in one non-isotrivial family.** ★★ as a target, ☆ as a method today.
*Corrected 8 Dec (F18, §2.27): the family statement is binary Chowla, which the twin barrier assumes; the parity-breaking
target is the prime-indexed subfamily E_{p+1}, i.e. Σ_p λ(p + 2).*

**M5 (analogy).** Thue–Morse t(n) = (−1)^{s₂(n)} is the parity of *additive* digits, as λ is of *multiplicative* ones.
Mauduit–Rivat proved t balanced over the primes (Gelfond's problem), via the uniformly small Fourier transform of t. The
multiplicative analogue needs λ Fourier-small in short intervals at the edge (few prime factors); known only in the bulk. ★.

### 2.26 The Selmer side of M4, attacked: moments are parity-blind, Markov chains need ω (8 Dec)

*Directed by Reichardt ("if nobody proved Selmer parity is evenly distributed, maybe we can"). The question: can any
Selmer-theoretic method control Selmer parity in a non-isotrivial family with M_E = t² − 1 (where it is equivalent to
Chowla for λ(t−1)λ(t+1), §2.25 M4)? The two techniques that produce Selmer statistics at all were tested.*

**S-1 (exact; Lean for the algebra).** In 2-descent the 2-Selmer group of a curve with k bad places is the kernel of a
matrix of local (Legendre/Hilbert) symbols, and Cassels–Tate makes the relevant form alternating. An alternating form has
even rank over any field (`alt_finrank_ker_mod_two`, Lean, char 2 included). So the Selmer *parity* is the parity of the
matrix size, i.e. of the number of places, and none of the symbols (the arithmetic-geometric data) enters it. In the
family, the places are the primes of t² − 1: Selmer parity is (−1)^{ω(t−1)+ω(t+1)} times local characters, the same
λ-type quantity (with ω for Ω, a difference absorbed in Helfgott's h).

**S-2 (exact in the model; T15 SUPPORTED).** Moment methods (Heath-Brown's moments of #Sel₂, Bhargava's average sizes)
determine E[(#Sel)^m]. In the alternating-matrix model (Poonen–Rains; Heath-Brown, Swinnerton-Dyer, Kane), the laws of
s = dim Sel₂ conditioned on even and on odd parity have the same moments ∏_{i≤m}(1 + 2^i) for every m, while
E[(−1)^s] = ±1. The reason is the q-binomial theorem: the signed difference of the two laws has generating function
C·(x; 1/2)_∞, which vanishes at every moment point x = 2^m. **This is the parity barrier in Selmer form**: moment data are
evaluations at x = 2^m > 0 (the analogue of Type I data in the right half-plane), parity is the evaluation at x = −1, and
(x; 1/2)_∞ is the fake (the analogue of Selberg's 1 + λ; cf. 1/Γ vanishing at the non-positive integers). Joint moments
over several p (#Sel₂, #Sel₃, …) are blind for the same reason, since p-parity is the same for all p and each factor is.
**Known** (A15, read): Poonen–Rains (arXiv:1009.0287) Prop. 2.22(c): conditioning on a prescribed parity leaves the moments
unchanged, by substituting z = −p^m in their generating function (our C(x; 1/2)_∞ with z = −x), for every p; Sawin–Wood
(arXiv:2210.06279, remark after Lemma 6.9): the even and odd limits are distinct measures with the same moments; Kane's
uniqueness lemma needs the value at x = −1 separately. Our contribution is only the reading as a parity barrier.

**S-3 (known mechanism, A14/A15).** Markov-chain methods (Swinnerton-Dyer, Kane, Klagsbrun–Mazur–Rubin) add one prime
to the twisting parameter at a time; a prime in Frobenius class P₁ flips the 2-Selmer parity, one in P₂ does not (KMR
Compositio Prop 7.1; Annals Thm 4.11: parity = Σ_v h_v + w(d), w(d) the number of P₁ primes of d; A15 read). In twist
families reciprocity turns (−1)^{w(d)} into finitely many local characters, so the parity is periodic. In a non-isotrivial
family each multiplicative prime contributes a constant −1, not a character in p, and the product is λ-type (A15, our
analysis): for parameters t² − 1 that is Chowla.

**A published family on the target** (A15, read; fresh unrefereed preprint): Koymans–Smith (arXiv:2606.31649, Thm 1.3, Ex.
7.3) control the order of magnitude of Selmer moments for y² = x(x − b)(x − u); its multiplicative places are u and u − b,
so with b = 2 the root number is λ(u)λ(u − 2) up to locally constant factors (Helfgott; our analysis): twin-prime Chowla.
Selmer *sizes* are controlled there, parity is not, exactly as S-2 predicts.

**Verdict.** Both Selmer-statistics techniques reduce exactly to the sieve's two walls: moments are blind
(right half-plane / even data), and Markov chains need ω mod 2 at polynomial values (the open input). A proof of Selmer
parity equidistribution in the family would need information that is neither a moment of Selmer sizes nor a
local-to-global product: there is no such technique in the literature (A14), and the analysis here says why the existing
ones cannot be extended. M4 stays ★★ as a target, and as a method it is now ☆ with a reason. What remains open in this
direction: a *signed* global statistic of Selmer groups (something evaluating at x = −1), e.g. a global pairing or
a cohomological Euler characteristic whose sign is not a product of local signs. None is known; this is the precise
shape a new idea here would have to take.

### 2.27 Nature as a source: what physics uses to compute a ℤ/2, and the Lee–Yang picture (8 Dec)

*Directed by Reichardt: "explore what nobody has done … look for things that are unorthodox, creative and reasonably
complex … our main inspiration shall be nature." Each idea is stated as an object, a prediction and a refutation
(prompts/11), then tested against the map (`research/map/MAP.md` §8). The one with content, LY, was explored.*

**Correction first (F18).** §2.25 M4 called Selmer-parity equidistribution in the family M_E = t² − 1 "the cleanest
target for new information". It is aimed wrongly. That statement is equivalent to binary Chowla for λ(t−1)λ(t+1), which
is believed true, is the *hypothesis* under which the twin barrier is proved (`parity_barrier_twins` assumes binary Chowla
in progressions), and in log-averaged form is plausibly a theorem (Tao 2016; memory, being checked in A16). Proving it
would not produce one twin prime. The parity-breaking Selmer statement is the *edge* one: Selmer parity over the
prime-indexed subfamily E_{p+1}, i.e. Σ_p λ(p + 2) in progressions (Murty–Vatwani, the map's core name 2).

**The physics question.** In nature a ℤ/2 quantity (a parity, a sign, a topological invariant) is computed in four ways:
(i) a product of local signs; (ii) deformation invariance along a continuous family (spectral flow, homotopy);
(iii) localization to the fixed points of a symmetry (Witten index, Atiyah–Bott, Lefschetz); (iv) positivity
(Lee–Yang, de la Vallée Poussin's 3 + 4 cos θ + cos 2θ ≥ 0, cluster expansions). The ideas:

| # | idea (nature) | mathematical object | verdict, reason |
|---|---|---|---|
| N1 | Lee–Yang zeros (Ising model) | complex zeros of gen_x(z), P_x(w) = Σ_{p≤x} w^{Ω(p+2)} | **explored, below**: an exact portrait of the barrier and a reformulation; no new information source yet |
| N2 | thermodynamic stability (concave entropy) | log-concavity / Lorentzian property of the joint spectrum T(a, b) | every fake has parity-gapped support, so is never Lorentzian; but stability is a bulk property: at the edge (the cell (1,1) is a corner of the support) it is vacuous, and the bulk counts are not where twins are. Edge wall |
| N3 | topological insulators: bulk–boundary correspondence, mod-2 index | root number (product of local signs) = Selmer parity (zero modes mod 2) = Dokchitser–Dokchitser; `alt_finrank_ker_mod_two` is the mod-2 index | the third computation, spectral flow, needs a continuous family: that is the function-field case (Pellet, CCH constant root numbers); over ℤ, Der(ℤ) = 0 (§2.23). Dead, same wall |
| N4 | supersymmetry, Witten index, localization | Möbius inversion = SUSY pairing (Spector); localization needs a group action with fixed points | the action is Frobenius (function fields) or Connes' scaling (multiplicative, not additive). Dead, same wall |
| N5 | conformal bootstrap (positivity + crossing) | positive-definiteness of correlations + spectral (Kuznetsov) expansions | the fakes are genuine non-negative weights, so positivity cannot exclude them; crossing (spectral theory) gives level of distribution, not parity (§3.2 of the map). Dead |
| N6 | quasicrystal diffraction, hyperuniformity | Bragg peaks of the primes = singular series; continuous part | the fake has the same Bragg part; parity is in the continuous part: the circle method restated. Our J2 sub-Poisson finding is Bragg (local) structure. Dead |
| N7 | chemistry: Hückel, Coulson–Rushbrooke pairing theorem (bipartite spectra are mirror-symmetric) | λ is the bipartition of the divisibility graph (edges n ~ pn); additive edges n ~ n + 2 are the frustration | this is Helfgott–Radziwiłł's graph method: bulk. Edge wall |
| N8 | Bose–Einstein condensation | the primon gas at fugacity z = 2 condenses into the mode of the prime 2 | explains the ring of zeros near |z| = 2 (numerics below), the domain |z|, |w| < 2 of S2 and its p-adic pole terms for |zw| ≥ p (condensation into the modes 2 and 3). Interpretation only, not parity |
| N9 | BCS pairing | Selberg's fake is a "pair condensate" (Ω even only) | a picture of the fake, not a method |
| N10 | renormalization group + conformal symmetry | dilation h ↦ ph plus inversion on ℚ (SL₂(ℤ) acting on a/b) | averages over binary forms (a, a + 2b) are shift averages (Green–Tao–Ziegler). Shift-average wall |

**What the round says.** Every mechanism nature uses to compute a ℤ/2 maps to one of: an Euler product (i, iv), a
continuous family or a Frobenius (ii, iii: function fields only), or sieve positivity (iv). The integers lack an
*additive* continuity and an *additive* fixed-point symmetry; that absence is §2.23 (Der(ℤ) = 0) seen from physics. So the
round sharpens the requirement: a breakthrough needs a substitute for (ii) or (iii) that acts along n ↦ n + 2.

**LY, the Lee–Yang picture (explored; `explore/ly/lee_yang.py`, outputs `out_1e6.txt`, `out_1e7.txt`; Lean `LeeYang.lean`).**
- *Exact.* Selberg's fake gen(z) + gen(−z) is even (an Ising-type ℤ/2: λ is the spin flip, z the field). On the imaginary
  axis it equals 2 Re gen(iy), so every sign change of Re gen(iy) is a zero on the axis (Lean: `selbergGen_imAxis`,
  `selbergGen_zero_of_sign_change`). As in the Ising model, the fake's Lee–Yang zeros sit on the imaginary field axis,
  which is exactly the boundary line of P1. With Selberg–Delange, arg gen(iy) ≈ y log log x + O(1), giving about
  (Y/π) log log x zeros on 0 < y < Y (heuristic count; the sign changes need Selberg–Delange, not formalised).
- *Numerics, x = 10⁶ and 10⁷ (DATA).* gen_x has a zero at −1/π(x) (the primes), one near −1 (its distance from −1 measures
  Σ λ(n), so RH is a statement about it), a ring near |z| ≈ 1.6–2.1 (N8), and **no zero** in |Re z| < 0.25,
  0.2 < |Im z| < 1.8. The fake has zeros exactly on the imaginary axis (±0.0022i = ±i/√π₂(x), ±1.375i, ±1.833i at 10⁶).
  The shifted-prime slice P_x(w)/w has **no zero** in |Re w| < 0.25, |Im w| < 1.8 and a zero near −1 (−0.996 at 10⁶,
  −1.088 at 10⁷) whose distance from −1 measures Σ_p λ(p+2): **the map's core quantity 2 is the position of a Lee–Yang zero**.
- *The one-parameter family* P_d(w) = P(w) − d P(−w) (weights 1 + d λ(p)λ(p+2); d = −1 is the gap-2 fake). Two
  signatures of the parity parameter: (1) a real zero at ≈ −(1+d)N₁/((1−d)N₂) runs into the origin as d → −1 (−0.0198 at
  d = −0.9, 10⁶; predicted −0.0197); (2) the zeros near ±1.4i move onto the imaginary axis, from Re w ≈ log|d|/(2 log log x)
  + O(1/log log x) (−0.032 against −0.020 at d = −0.9; −0.21 against −0.13 at d = −0.5).
- *Reformulation (heuristic, our analysis).* Within the one-parameter family (A16: by Ford, the 1 + δλ model is fair only
  for the scalar prime count; at a fixed level ν < 1 even Λ_k, k ≥ 2, is undetermined, so the family is a model of the
  ambiguity, not its exact form; and the twin weight 1 − λ(n)λ(n+2) is a valid fake only under binary Chowla in
  progressions uniform in d ≤ x^θ, which is open), a zero-free strip |Re w| < η, |Im w| ≤ Y for P_x forces |d| ≤ (log x)^{−2η}, hence
  the twin asymptotic. **Crank check:** proving the strip by the argument principle needs P_x on its left edge
  Re w = −η, where the mirror term d·P(−w) must be smaller than P(w): that is |d| < (log x)^{−2η} again, the left
  half-plane, and the same exchange rate as the precision budget (map §3.5). So LY gives no new information; what it
  gives is the right *shape* for one: a structural zero-free theorem.
- *Which structural theorems exclude zeros, and what each would need here.* Lee–Yang/Asano contraction: a product
  structure (the singular series 𝔖(z, w) is one, the archimedean part is not: open question LY-Q1). Cluster expansion
  (Kotecký–Preiss): bounds on polymer weights, which here are correlations at the edge. Positivity of de la Vallée
  Poussin type: needs log G to have non-negative coefficients, i.e. an Euler product. **LY-Q1, the precise open
  question this round produces:** is there an Asano-type contraction (a zero-region-preserving product operation) that
  builds G_x(z, w), or a smoothing of it, from local factors at each prime *and* an archimedean factor? If yes, the
  zero-free strip would follow from the local zero-free regions; if no, LY is a reformulation and is closed.
- *LY-Q1, answered: no (our analysis, 8 Dec).* Write n = s(n)·r(n) with s the y-smooth and r the y-rough part. Then
  z^{Ω(n)}w^{Ω(n+2)} = [z^{Ω(s(n))}w^{Ω(s(n+2))}]·[z^{Ω(r(n))}w^{Ω(r(n+2))}]. For y = x^{o(1)}, the small-prime data
  (v_p(n), v_p(n+2))_{p≤y} of n uniform in a long interval are distributed, by the Chinese remainder theorem (fundamental
  lemma of the sieve), as a product over p of the local laws whose transforms are E_p(z, w; 2). That is the
  Asano-contractible part, a product of local pieces, and it is exactly Type I information. What is left is **one global
  "site"**: the pair (Ω(r(n)), Ω(r(n+2))), bounded by u = log x/log y, whose even/odd split is precisely what Bombieri's
  and Ford's analyses leave undetermined (A16). A contraction combines sites; it says nothing inside a single site. So the
  decomposition LY-Q1 asks for exists and is the sieve's own (Buchstab) decomposition: **LY is a reformulation, closed.**
  What it leaves is a picture worth keeping (map §2): the fake as an Ising model, its zeros on the P1 boundary, and the
  core quantity Σ_p λ(p+2) as the position of a zero.
- *A side observation (our analysis; the complexity claim is memory, unverified).* A Pellet-type formula over ℤ (λ(n) as
  a character value of a quantity computable from n without factoring) would compute λ(n) in polynomial time without
  factoring, for which no algorithm is known (nor a proof that none exists). So the J1′ impossibility (Der(ℤ) = 0) has a
  computational face. It does not rule out proof mechanisms that compute nothing: Friedlander–Iwaniec computes no λ(n).
- *A16 (literature):* no study of the zeros of Σ z^{Ω(n)} or Σ_p z^{Ω(p+h)} found; the closest technique is Sokal's
  theorem as used by Boyer–Goh for partition polynomials (zeros where two asymptotic regimes have equal size: here |z| = 2
  against the Selberg–Delange regime, matching the ring in the numerics). No proved zero-free region in a fugacity
  variable for any number-theoretic partition function was found. Novelty of LY not claimed (rule 12).
- *A16 on F18:* Tao's log-averaged binary Chowla (Thm 1.2, read) covers λ(t−1)λ(t+1), and progressions by n = qm + r; a
  log-averaged Selmer-parity result for M_E = t² − 1 would follow after redoing Helfgott's argument with 1/t weights
  (not in print). An unweighted binary Chowla bound is claimed in an unrefereed 2026 preprint (OpenAI); if it holds, the
  Cesàro Selmer statement follows too. Either way: no twin prime, as F18 says.

### 2.28 The catalogue of known parity breaks (A17), and the nearest mechanism (8 Dec)

*Literature round A17 (`literature-rounds/2026-12-08/A17-catalogue-of-parity-breaks.md`, 43 entries; 11 sources read in
full sections, ~20 abstract only).*

- **Five sources of parity-breaking (Type II) information over ℤ, unconditionally:** Euler products / multiplicative
  structure of the set; norm-form (ring) structure; additive Fourier structure of the set (digits; exponential sums for
  Piatetski-Shapiro and Beatty, where the information is cheap); GL(2) spectral theory after Cauchy–Schwarz; an average
  over a second free variable. Conditional: an exceptional character. The map's former claim "only two kinds" was false
  (F19, corrected).
- **The tabulation by (free variables, prime conditions)** (observation about these sources, not a literature claim):
  every known break has either one prime condition on a structured set, or a second free variable (polynomial variable,
  shift, common difference, or the variables of a norm form). **No unconditional result over ℤ has one free variable and
  two prime conditions** (p, p + 2), **nor one free variable and a prime condition of degree ≥ 2** (n² + 1). Twin primes and
  Landau's problem are both outside every known mechanism, in the same cell. Only Siegel zeros (conditional) and F_q[T]
  reach (p, p + 2).
- **The nearest unconditional mechanism** (A17's analysis, not published): dispersion + spectral theory, Linnik → Bredikhin
  → Bombieri–Friedlander–Iwaniec → Duke–Friedlander–Iwaniec → Merikoski → Grimmelt–Merikoski–Pandey–Pascadi (arXiv:2610.41356,
  Oct 2026; fresh, AI statement, not "known"): primes n² + h for almost all h ≤ X^{1/2−o(1)}, the first parity break on a thin
  polynomial sequence that does not factor over a number field. Their sequence is the irreducible sibling of the map's core
  name 3 (k² − 1 is h = −1, reducible, not covered). The gap to twins is two steps: (a) remove the h-average, which their
  Type II estimate uses (hard barrier at H = X^{1/3}); (b) replace the smooth variable r in r² + h by a prime: their
  Cauchy–Schwarz produces a representation count of a binary quadratic form (automorphic, so Voronoi/Kuznetsov apply); for
  k = p + 2 = mn it produces Σ_m Λ(n₁m − 2)Λ(n₂m − 2), prime pairs along dilated forms again. Plus (c): their Type II range
  ends at X^{1/4}, FI's (B) needs about x^{1/2}.
- **A question A17 raises and nobody has searched:** prime pairs (n₁m − 2, n₂m − 2) for almost all dilation pairs
  (n₁, n₂). Caution (our analysis, 8 Dec): even a full asymptotic for almost all pairs would not obviously give (B), because
  the main terms Σ γ'(n₁)γ'(n₂)𝔖(n₁, n₂) need not cancel for an arbitrary bounded γ; whether the μ in (B) forces the needed
  cancellation is the first thing to check. Registered as open question C-Q1.
- **A18 (8 Dec; `literature-rounds/2026-12-08/A18-GMPP-h-average.md`, GMPP §8 read in full, no proof checked).**
  *Correction to the bullet above:* GMPP's Type II estimate uses no spectral theory (no Kuznetsov, no Kloosterman sums):
  three Cauchy–Schwarz steps (over m; over (h₁, h₂), which removes the weights and turns the h-sum into a lattice sum; then
  separating u₁, u₂), Voronoi summation proved by Poisson in the square roots, and the additive large sieve. Spectral
  input (Selberg's 3/16) enters only their Type I₂ estimate. **Step (a) is closed for this method:** the Type II range is
  X^{1/2}/s < N < s^{1/2} for s values of h filling their box, so any averaging set needs s > X^{1/3+ε}; a short interval
  [h₀, h₀ + H′] has the same barrier, a sparse set or a concentrated weight loses its sparsity (h = h₀m² reduces to the
  norm form x² + h₀y², classical); at a single h the first diagonal needs N > X^{1/2}, the density barrier, where every
  lemma of their §7 is out of range. The upper end H^{1/2} cannot be moved by a better large sieve (the third step's
  diagonal ≈ N⁴H exceeds N²H² once N² > H). **C-Q2 (registered, open):** the off-diagonal bound (8.2) of GMPP for
  N < H^θ with θ > 1/2 would lower the threshold to H > X^{1/(2(1+θ))}, at best X^{1/4} (θ = 1); candidate tools (memory,
  unverified): Voronoi on both sides plus the delta method, or spectral averaging over the matrices of determinant Δ.
  It remains an average over h: **no route to a single shift through this method.** Not statable in Lean yet (needs the
  representation functions and the weights).
- **What this means for the goal.** The breakthrough cell is (one free variable, two prime conditions), shared with
  Landau's n² + 1. The most recent progress (2026) came from the spectral line and from averaging over a second variable;
  the honest frontier is step (a), a single-h version of GMPP for n² + h, which would already be the first prime result
  in the (one variable, degree-2 condition) cell. That is not twin primes, but it is the same cell, and nobody has it.

### 2.29 Parity or trinity? Why the barrier is a ℤ/2 and not a ℤ/3 (8 Dec)

*Reichardt's question: "instead of a parity, a trinity? a hidden layer of numbers we forget to look at?" Explored; it
has a precise answer.*

- **The question made exact.** A "k-ity" is the weight z^{Ω(n)} with z a k-th root of unity: parity is z = −1, trinity
  z = ω = e^{2πi/3}. The trinity fake f₃(n) = 1 − cos(2π(Ω(n) − 1)/3) is non-negative, vanishes on every prime (and on
  Ω ≡ 1 mod 3), and has mean 1 + o(1), just like Selberg's 1 + λ.
- **Why it is not a fake.** By Selberg–Delange, Σ_{n≤x} z^{Ω(n)} ≈ x(log x)^{z−1}H(z)/Γ(z). The mean of z^Ω is invisible
  to sieve data (smaller than every power of log x) exactly when 1/Γ(z) = 0, i.e. z ∈ {0, −1, −2, …}. **On the unit circle
  the only such point is −1** (Lean: `inv_Gamma_eq_zero_of_norm_one`, `inv_Gamma_root_of_unity`: among all k-th roots of
  unity, 1/Γ vanishes only at −1). At z = ω the mean is ≍ x(log x)^{−3/2}, which sieve axioms (any log-power saving)
  detect. Numerics (`explore/trinity/`, x = 10⁷, DATA): Σ_{d≤100}|R(d)| is 1.0·10⁶ for the trinity fake against
  π(x) = 6.6·10⁵, and 4.0·10⁴ for the parity fake. **The barrier is a parity because −1 is the only root of unity at
  which 1/Γ vanishes**, i.e. the only one sitting on a pole of Γ. A "trinity barrier" does not exist.
- **Does trinity information help?** For n alone, Ω mod 3 is already known (Selberg–Delange: one-variable information).
  For pairs, the joint law of ω^{Ω(n)}ω^{Ω(n+2)} is a correlation in the left half-plane (Re ω = −1/2): log-averaged
  in the bulk it is Tao's theorem (ω^Ω is non-pretentious), at the edge it is as open as parity. No gain.
- **The "hidden layer of numbers".** This intuition is in fact how parity has been broken: Friedlander–Iwaniec counted
  primes x² + y⁴ by working in the Gaussian integers ℤ[i] (units ±1, ±i), Heath-Brown x³ + 2y³ in ℤ[∛2]; the Eisenstein
  integers ℤ[ω] (six units, the natural home of a trinity) are the same kind of layer. For twin primes the layer fails
  for a structural reason (§2.13): a norm is multiplicative, so in any such ring the pair (p, p + 2) is a product of *two*
  prime elements, and the count of prime factors is again additive, so the parity comes back. A layer that helps twins
  would need a structure in which p(p + 2) behaves as *one* prime object; no number ring, quaternion order or matrix ring
  does (norms and determinants of prime elements are prime powers). Recorded as the precise form of the idea; no route.

### 2.30 "One object" structures, and an additive substitute for the derivative (8 Dec)

*Reichardt: "do both" (the two directions proposed after §2.28). Reasoning by Claude; Lean `DigitPoly.lean`; numerics
`explore/digits/` (DATA).*

**Direction 1: a structure in which p(p + 2) is one prime object.** Closed, four obstructions.
- *O1 (exact, CRT).* The pair is encoded by the reducible polynomial x(x + 2), and ℚ[x]/(x(x + 2)) ≅ ℚ × ℚ: every
  algebraic encoding of (n, n + 2) factors through a split algebra, where the pair is two objects. Landau's x² + 1 is
  irreducible, so n + i is one object in ℤ[i], and Landau's problem is still open (a one-variable family is thin):
  "one object" is necessary for a ring mechanism, not sufficient.
- *O2 (composition algebras; memory, unverified: Hurwitz quaternions, Conway–Smith octavians).* Norms are multiplicative
  and an element of norm pq factors into elements of norms p and q; the pair is again two objects.
- *O3 (non-UFD orders).* Irreducible elements of composite norm exist (in ℤ[√−5], 1 + √−5 has norm 6 and is irreducible), so
  "one object" holds at the level of elements; but ideals factor into two primes, and counting irreducibles is
  class-group (Hecke character) information, one-variable (memory: Narkiewicz). And k² − 1 as a norm needs the split
  form x² − y², back to O1.
- *O4.* Without a multiplicative norm the link between the structure's factorisation and primality is lost.

**Direction 2: an additive substitute for the derivative.**
- *A1 (exact).* A symmetry that flips λ and commutes with n ↦ n + 2 is impossible: it would give λ(n + c) = −λ(n) for all
  n; approximate versions are failures of Chowla. The function-field mechanism is not a symmetry but a *representation*
  (Pellet: μ(f) is a character of disc f = ±Res(f, f′)) with a shift-invariant modulus f′.
- *A2 (exact; Lean `digitPoly_add_two`, `derivative_digitPoly_add_two`, `digitPoly_eval`).* The base-b digit polynomial
  f_n (f_n(b) = n) satisfies f_{n+2} = f_n + 2 whenever adding 2 makes no carry (80% of n in base 10), so **its
  derivative is shift-invariant: the integers do carry the derivative of the function-field proof, in their digits.**
  What fails is multiplication: a ring homomorphism from ℤ lands in the constants, and the digit map is only an
  *approximate* ring homomorphism, exact up to carries. In this language ℤ is "F_b[T] with carries", and the
  requirement for transferring Sawin–Shusterman is control of carries in multiplication.
- *Numerics (C-Q3, x = 2·10⁵, bases 10 and 16, ℓ ∈ {3, 5, 7, 11}).* ν_ℓ(n) = Möbius of f_n in F_ℓ[T], computed by Pellet
  without factoring: corr(λ, ν) and corr(λλ′, νν′) are all within ~1.4 N^{−1/2} (noise). ν itself has a twin bias
  (mean ν(n)ν(n + 2) = +0.042 for b = 10, ℓ = 3): the function-field mechanism visible in the digits, about digit
  polynomials, not integers. Primality of n implies irreducibility of f_n over ℤ (Cohn; Brillhart–Filaseta–Odlyzko;
  memory, unverified), not conversely.
- **Verdict.** Direction 2 produces a precise requirement rather than a route: a carry-controlled transfer from F_b[T] to
  ℤ for *multiplicative* statistics. Additive carries are understood (Mauduit–Rivat, Maynard work through them;
  Diaconis–Fulman's carries chain); multiplicative carries: no literature found by A19. Registered as C-Q3:
  is there any statistic linking λ(n) to the factorisation of f_n beyond Cohn's one-way implication? The numerics say:
  not at the level of correlations.
- **A19 (literature, 8 Dec; `literature-rounds/2026-12-08/A19-carries-and-factorisation.md`).** No source links carries
  in multiplication to factorisation; the only multiplicative-carry result found is Diaconis–Fulman §5.2 (a random number
  times a *fixed* k). Every function-field/ℤ transfer found runs from ℤ to F_q[T] (Porritt says the function field spares
  him the carries). Cohn / Brillhart–Filaseta–Odlyzko: read (cited). The converse of Cohn fails massively: for b ≥ 35 and
  leading digit 1 almost all f_n are irreducible (Bary-Soroker–Koukoulopoulos–Kozma), so factorisation over ℤ carries no
  λ-information; only factorisation mod ℓ (ν_ℓ) could.
- **The carry identity (Lean `digitPoly_mul_sub_dvd`):** f_m f_n − f_{mn} is divisible by T − b; the quotient is the
  schoolbook carry polynomial.
- **Q4-A, a no-go for exact transfer (A19's analysis; elementary).** A function of F ∈ F_ℓ[T] that depends only on F(b)
  for all F ∈ ℤ[T] is a function of n mod ℓ. So no Möbius/Pellet statistic of *any* polynomial representative of n is an
  invariant of n, in any digit system: the representative matters, and with it the carries. This rules out exact transfer,
  not a statistical one. Unit groups also differ: (ℤ/p^k)^× is cyclic, (F_p[T]/(T^k))^× is not (k ≥ 3), so no bijection
  preserves multiplication (Q4-C).
- **Open (ours), C-Q3′:** ν_ℓ(mn) is asymptotically independent of ν_ℓ(m)ν_ℓ(n) for random m, n (heuristic; untested). If
  true, ν carries no multiplicative information about n at all, and the digit route closes.
  **Tested (8 Dec, `explore/digits/multiplicativity.py`, 40 000 random pairs m, n ≤ 10⁶, bases 10 and 16, ℓ ∈ {3, 5, 7},
  pre-set budget 3/√N = 0.015):** E[ν(mn)ν(m)ν(n)] − E[ν(mn)]E[ν(m)ν(n)] ∈ {−0.0008, +0.0031, +0.0030}: independence not
  refuted. For λ the same statistic is exactly 1. The digital Möbius forgets multiplication completely: carries erase it.
  **The digit route is closed at accessible scale** (a finite test cannot close it asymptotically).

### 2.31 Candidate round with three independent lenses: ergodic theory, logic, arithmetic geometry (8 Dec)

*Three idea generators with no session context, each told to apply MAP §8 to its own ideas (`explore/candidates/`:
`ergodic.md`, `logic.md`, `arithmetic-geometry.md`; scripts in `explore/candidates/scripts/`). 15 ideas; nothing below has
been read by a second reader. Verdict: no candidate for twin primes; four useful by-products.*

| id | idea | verdict | what it gives the map |
|---|---|---|---|
| E1 | "Palm squeeze": λ seen from a typical prime ≈ Selberg-weighted (1−λ)/2, within 1/θ − 1 in total variation | conditional, not twins | under λ(n+2), λ(n)λ(n+2) equidistributed against Selberg weights to level θ > 1/2: |Σ_p λ(p+2)| ≤ (1/θ − 1 + o(1))π(x). Converts the edge into *level*; the gap-2 fake survives (error (1−θ)π(x) against x/log²x). Presumed folklore until checked |
| E2–E5 | Sarnak for the primes; Bergelson–Richter dynamics on Ω; strong stationarity; spectral rigidity | dead | Sarnak gives o(x) (vacuous at the edge); E4 is tilted entropy decrement again, now exact: ν(qp) = (log q/log D)² vs ν(p) = 1 |
| L1 | a *fake-finder*: the LP "minimise twin mass of a non-negative weight subject to given linear information"; by Farkas either a proof shape or the worst fake | instrument (★★ as a tool) | would make checklist item 1 automatic and complete; Ford–Maynard 2407.14368 is its one-prime asymptotic version. Needs an LP solver (none in this environment: no numpy/scipy) |
| L2 | pseudorandomness dichotomy: over F_q[T] Pellet makes μ a small algebraic circuit; over ℤ any approximate version is a correlation of λ with a small circuit, forbidden by Sarnak-type statements (AC⁰: Green, unconditional); Siegel zeros are the one known instance | no-go (★★ as closure) | closes the whole "formula for λ" family (J1′, §2.30 digits, statistical Pellet) at the level o(1); caveat: the precision budget asks for (log x)^{−1}. No natural-proofs barrier: the barrier is informational |
| L3 | "re-glued integers": transport multiplication along a bijection; addition and multiplication each standard, distributivity broken | organising (★) | orders fakes by how much of the +/× link they respect (none, Type I, Type II, full); Hardy–Littlewood for every h ≠ 2 does not imply h = 2 for arguments treating the primes as a predicate |
| L4, L5 | ultraproducts of F_q[T]; nonstandard models, reverse mathematics, tameness of (ℤ, +, P) | dead | q → ∞ removes the barrier; p → ∞ contains twins internally but ℤ maps to constants (units); transfers move only local, i.e. Type I, statements |
| AG1 | twin Chowla over F_q[T] by topology (Grothendieck–Lefschetz + homological stability), without Pellet | function fields only (★) | data: C₂ = −q; C₃(q) = q(a_q² − 2q) for q ≡ 1 mod 3 (a_q from y² = x³ + 16), 0 for q ≡ 2 mod 3 (fitted q ≤ 43, confirmed 61–79; `chowla_q.py`); non-Tate cohomology. Wall: S_n grows, no stabilisation map known |
| AG2 | Pellet over ℤ dissected | reduces to J1′ | exact identity (checked on 81 053 odd squarefree n ≤ 2·10⁵, `jacobi_deriv.py`): if D obeys the product rule and every D(p) is a non-residue mod p, then λ(n) = (−1)^{k(k−1)/2}(D(n)/n), k = #{p | n, p ≡ 3 mod 4}; natural derivations (p′ = 1, Buium) give squares, hence only reciprocity signs |
| AG3 | the q → 1 (F₁) limit | no-go | an Euler characteristic is blind to a rank-one local system: at q = 1 the weight μ(f)μ(f+h) equals 1 and the fake survives exactly; from degree 3 the counts are not polynomials in q |
| AG4, AG5 | AKS/Borger; F₁ geometries | dead | primality has a formula without factoring (AKS), the sign does not; monoid-based F₁ sees λ but loses addition, Λ-rings keep addition with trivial Frobenius on ℤ: the barrier as that split |

**Corrections and notes for the map.** (i) Sawin–Shusterman need both Pellet moduli fixed on fibres g₀ + s^p, which covers
non-constant shifts; "shift-invariant derivative" (map §3.6) is the special case (§2.23 is right). (ii) Qualitative twin
primes over F_q[T] are elementary for every q ≥ 3 (Hall; Pollack, arXiv:2101.08038, abstract only); Sawin–Shusterman's
content is the asymptotic. (iii) L2 and AG3 together sharpen the "pattern" of §2.27: any mechanism that computes the sign
by a short formula is either function-field (Pellet), exceptional (Siegel zero), or excluded by pseudorandomness.

**A20 on E1 (literature, 8 Dec; `literature-rounds/2026-12-08/A20-palm-squeeze.md`).** The lemma is Selberg's (1 − λ)
example applied to the Selberg majorant (folklore); the corollary is not stated in any source read, but follows in a few
lines, so no novelty is claimed (rule 12). Constant: total variation exactly 1 − θ (the stated 1/θ − 1 is loose); the
bound |Σ_p λ(p+2) − Σ A_θ(n)λ(n+2)| ≤ (1/θ − 1 + o(1))π(x) holds (Graham's 2/θ mass, memory). **Its hypothesis (H2),
Σν(n)λ(n)λ(n+2) = o(x/log x), is open at every level, even θ = 0** (it contains binary Chowla with a log saving). So E1
is a reformulation of the edge as level plus Chowla-with-saving; it gives no unconditional improvement. Closest
literature: Murty–Vatwani 2017; Pintz arXiv:1004.1065 (some d ≤ C(θ), never a prescribed d). E1 closed as a route.

**L1 run (8 Dec, `explore/fakefinder/`, x = 10⁴, level 30, DATA).** Sieve data on pairs (tolerance at Polymath's fake
discrepancy, at a quarter of it, and exact), plus a Chowla constraint that excludes Polymath's fake, plus prime counts in
classes: in every variant the minimum twin mass is 0, and the optimal fake is uncorrelated with Polymath's (|corr| ≤ 0.02).
As predicted (Ford–Maynard: a function space of fakes). Larger runs were stopped at Reichardt's request: heavy local
computation whose outcome is predictable is not to be run; the tool stays available for single cheap checks.

**Next, for the goal.** The one instrument worth building is L1 (it turns every future idea's item-1 check into a
computation); it needs an LP solver. E1 is a candidate for a weaker, still-open statement (Σ_p λ(p + 2) bounds from level),
pending a literature check that it is not folklore.

### 2.32 Looking for the smallest crack (8 Dec)

*Reichardt: "lets continue with finding more ideas — find cracks in the wall and explore them." Reasoning by Claude, no
computation.*

**C1. Twin pairs as norm pairs in a cubic field (reduces to core name 1).** For α ∈ O_K and γ ∈ O_K, N(α+γ) − N(α) is a
polynomial of degree d − 1 in the coordinates of α (the top terms cancel). Requiring it to equal 2 defines a
"norm-difference variety" of dimension d − 1, on which (N(α), N(α)+2) are twin candidates with ring structure on *both*
members, apparently escaping the one-variable cell. Worked out for K = ℚ(∛D), α = a + bθ + cθ²: with γ = 2 the condition is
(a + 1)² = D·bc; with γ = θ (D = 2) it is b(b + 1) = ac; with γ = 1 every difference is odd (one member even). In each
case the integer points are parametrised by divisors (a quadric surface), i.e. the family is the divisor-sum structure of
the quadric ab − mn = −2 (§2.19, core name 1) again, and the §2.13 obstruction (a prime pair is two prime elements; even
target) applies. Recorded as a precise reduction; no route.

**The ladder of cracks (what "a crack" would mean at the fixed shift 2).**
- K0: λ(p+2) = −1 for infinitely many primes p (Ω(p+2) odd infinitely often). Open in refereed work; *claimed* in an
  unrefereed 2026 preprint (LWW Thm 2; A23); Pintz (arXiv:1004.1065, A20)
  remarks that even Elliott–Halberstam cannot give λ(p+d) = −1 for one prescribed d.
- K0′: λ(p+2) = +1 infinitely often — expected to follow from Chen's lower bound against the twin upper bound (p+2 a
  semiprime infinitely often); to be confirmed (A21).
- K1: Σ_{p≤x} λ(p+2) = o(π(x)) (claimed for μ in an unrefereed 2026 preprint; open for λ).
- K2: twin primes.
**A21 (literature, 8 Dec; `literature-rounds/2026-12-08/A21-weakest-cracks.md`, model reading).** Corrections and facts:
(i) **both** signs of λ(p+2) are open in refereed work (Pintz arXiv:1004.1065 p. 1; GGPY arXiv:0803.2636 p. 2); K0′ does
*not* follow from Chen: Wu's lower bound #{p : Ω(p+2) ≤ 2} ≥ 1.104·Π(x) is below the twin upper bound 3.3996·Π(x) (F20).
(ii) Unconditionally (Pintz): λ(p+d) = −1 infinitely often for some unspecified even |d| ≤ 16, and such d have lower density
≥ 2/273. (iii) Conditionally (Pintz Thm 7): if primes and λ have level of distribution > 0.729, then some |d| ≤ 2 works
(d = ±1 allowed): **the collapse wall in miniature, four shifts to one**. (iv) Pintz's EH sentence is a remark on the reach
of his method, not an impossibility theorem. (v) The Landau analogue is *known*: both signs of λ(n² + 1) occur infinitely
often (Teräväinen, Amer. J. Math. 2024; Srinivasan, Proc. AMS 2022), by an algebraic route (Pell equations, genus theory: a
product law on the values), not by sieves. (vi) The ladder forks: twins and Σ_p λ(p+2) = o(π(x)) do not imply each other;
they share only K0.

**A22 (Pintz's mechanism, 8 Dec; `literature-rounds/2026-12-08/A22-pintz-mechanism.md`; Pintz read in full, model
reading).** GPY weights on an admissible tuple n + H plus one extra position n + r: the weighted share of primes in the
tuple (Bombieri–Vinogradov) and the weighted share of λ(n+r) = −1 (exactly 1/2, by λ in progressions to level 1/2) are
known separately; if their sum exceeds 1, some n carries two events, so either two tuple members are prime or a prime p has
λ(p + r − h_i) = −1. Only *separate* averages are used, never the joint mass, hence a disjunction over positions. **Why d
cannot be prescribed, quantitatively:** a single position (k = 1) would need ϑ·M₁ > 1 with M₁ = 1, i.e. level above 1;
Elliott–Halberstam stops exactly at the parity boundary. Pintz's 0.729 comes from k = 2, H = {0, 2}, r = 1 (minimising his
(3.22) gives 0.7230; Maynard weights 0.7215 — ours, unchecked). Conditional corollary (ours, immediate): with r = 4,
λ(p+2) = −1 or λ(p+4) = −1 infinitely often. A GGPY-style variant (forms s_i m − 2, λ at m) yields only "K0 or two forms
prime", and the second branch is already a Maynard-type theorem, so it says nothing about K0. Under level ≈ 1 the
remaining obstruction is an upper bound for prime pairs (p, 9p + 16) below κ* ≈ 1.8 times the Hardy–Littlewood count,
while 2 is the sieve limit: a parity problem again. No improvement of Pintz's constants found in the literature.
**Verdict:** the smallest collapse (four shifts to one) is the parity barrier itself; K0 stays open, and the positivity
method can never prescribe the shift.

**The square-factor trick is circular (our analysis).** K0 holds if p + 2 = a s² with λ(a) = −1 (e.g. a prime) for
infinitely many primes p, and s ≥ 2 looks like a second free variable. But Σ_{a,s}(1 − λ(a))/2·Λ(a s² − 2) =
½ΣΛ(as² − 2) − ½Σ_p λ(p+2)·#{s : s² | p+2}: complete multiplicativity makes square factors invisible to λ, so the trick
only reweights the K1 sum. Likewise the Pell route that gives λ(n²+1) (and trivially λ(k²−1) = λ(D) along k² − Dy² = 1)
needs primality along exponentially sparse Pell sequences for K0, which is out of reach.

In E1's identity (§2.31), K0 failing would mean λ(n)λ(n+2) correlates strongly and negatively with Selberg sieve weights,
i.e. a massive failure of Chowla at the edge. K0 is therefore the smallest statement in the empty cell that is still a
parity statement; it is the proposed first target. Literature round A21 checks what is known on each rung (and on the
Landau analogue λ(n²+1)).

### 2.33 The bridge between the two branches, quantitatively (9 Dec)

*Reasoning by Claude; the Murty–Vatwani statement is as recorded in LITERATURE (MV, read pp. 643–647 by A20); not
checked by a second reader.*

The ladder forks (§2.32): the **cancellation branch** (K0, K1: the sign of λ or μ at p + 2) and the **twins branch**
(p + 2 prime). On the cancellation branch the sign is evaluated at p + 2, which is generically in the *bulk* (it has prime
factors in medium ranges), while the primes enter only through p, whose Λ is decomposed by Vaughan-type identities into
Type I sums (Bombieri–Vinogradov) and Type II sums Σα_mβ_n μ(mn + 2): μ along shifted products, a bulk object. That is
why entropy-decrement and divisibility-graph methods can work there (the 2026 claims; A23 checks them), and why every
twin lies in their exceptional set.

**The bridge is Murty–Vatwani.** Their theorem: if Λ(n)μ(n+2) is equidistributed in progressions (relative to its mean)
to level x^{1−θ}, and Λ to level x^θ, then there are infinitely many twin primes. At θ = ½ the second hypothesis is
essentially Bombieri–Vinogradov (strictly, EH for Λ at x^{1/2}(log x)^C, slightly beyond BV's x^{1/2}(log x)^{−B}: B30). So, up to that power of log x, *twin primes follow from a Bombieri–Vinogradov theorem for Λ(n)μ(n+2) at level x^{1/2}*,
a statement on the cancellation branch, uniform over moduli up to √x.

**Why bulk methods cannot cross it (our analysis).** The twins contribute −Σ_{twins} log p ≍ x/log x to
Σ_{n≤x} Λ(n)μ(n+2), a share (log x)^{−1} of the trivial size x. Equidistribution that sees them must therefore save more
than (log x)^{−1}. The exceptional set of every bulk method contains all twins and has density at least (log x)^{−1+o(1)};
its contribution is bounded trivially, so the method's error is at least x(log x)^{−1+o(1)}. **The cancellation branch
reaches twin primes exactly when its saving beats the density of the edge it cannot see**, which bulk methods cannot do by
construction. This is the precision budget (map §3.5) and the edge–bulk dichotomy (§2.12) in one inequality, and it
explains the fork: K1 = o(π(x)) is compatible with any exceptional set of density o(1), twins need one of density
o((log x)^{−1}) *handled with sign*.

**A23 (the K0 crack, 9 Dec; `literature-rounds/2026-12-09/A23-K0-crack.md`, model reading; LWW's 40-page core not
checked).** (i) **K0 is claimed in writing:** Lü–Wang–Wu (arXiv:2610.20242 v2) Thm 2: for each sign κ = ±1,
#{p ≤ x : μ(p+2) = κ} = (½∏_{p>2}(1 − 1/(p(p−1))) + o(1))π(x), giving K0 and K0′ for a positive proportion of primes;
the deduction from their Thm 1 (Σ_p μ(p+2) = o(π(x))) was re-derived and is correct, so everything rests on Thm 1:
*plausible with gaps* (omitted details p. 46, p. 22, p. 16; several "by calculation"; ineffective constants). Status: open
in refereed work, **claimed, unrefereed**. Lichtman arXiv:2611.28392 Thm 1.2 would also give it; still no proof (v1).
(ii) **How parity is broken there:** not by "seeing the sign of p+2" but by a Type II estimate for the sequence
*restricted to p+2 having K prime factors in a medium window*: the forced medium factor a acts as a second variable
(Friedlander–Iwaniec-like); Cauchy–Schwarz over the cofactor h discards μ(h); cancellation comes from μ of the prime-side
Vaughan variable (major arcs) and graph expansion (minor arcs). Type II ranges: LWW M, N ≥ x^{1/5} with Type I level x^{2/5};
Lichtman M, N ≥ x^δ with level x^{1/20}. Twins get weight 0. (iii) **The nearest point on the twins branch (our
inference, needs a specialist):** the Type II bound never uses the cofactor, so the method should also give an asymptotic
for p + 2 = a·q with a a product of K primes from the medium window and q prime: **"twins up to a medium dilation"**
(Ω(p+2) = K + 1 bounded, P⁺(p+2) ≥ p^{1−o(1)}). Registered as open question C-Q4 (`hyp_dilated_twins_medium`, not yet
in Lean). (iv) **Where it stops:** the method needs a ≠ 1 with prime factors in a fixed window whose top cannot exceed
exp((log x)^{1/2}) (Lichtman); twins are exactly a = 1, where the Cauchy–Schwarz gains nothing. Structural, not a matter of
constants. (v) A second, positivity-type route (OpenAI, "Prime predecessors with an even number of prime factors":
μ(p−1) = 1 infinitely often, a *fixed* shift, sign-selecting weight built from medium primes) exists; adapting it to K0
looks straightforward but is unwritten and rests on unproved statements of a companion paper.

**Consequence for the search (corrected 9 Dec, B30).** On the twins branch, a crack needs *sign information on a set of
density ≍ (log x)^{−1}* — the edge — uniform in progressions to level √x. (An earlier version asked for "an exceptional set
of density o((log x)^{−1})"; A24 shows no window can achieve that: the exceptional set always contains the twins and the
rough p + 2, of density ≥ c/log x.)

**A24 (the a → 1 limit, 9 Dec; `literature-rounds/2026-12-09/A24-window-to-a-equals-1.md`, model reading).** (i) The
window top in Lichtman/LWW comes only from the moment/Hölder graph-expansion step: (log Q)² ≲ log x; a method limit,
claimed necessary by nobody. The lower end needs only log P ≥ (log log x)^{2+ε}; K costs nothing in exponents.
(ii) The exceptional density is ≍ log P/log Q ≥ L^{−1/2+o(1)} for these methods (matching Lichtman's exponent ½); the gap
from ½ to 1 is technical, but **no window can push it beyond 1**: twins and Q-rough p + 2 always remain. (iii) With
Q = x^δ the remaining sign problem is FI's (B) at power scale (r ≥ 2 part) and FI's level (R3) or MV at √x (r = 1 part,
containing the twins). (iv) Cofactor-blindness holds in the text (LWW (4.6) pp. 15–16; Lichtman p. 19). **Red flag
(our inference):** if the dilated-twins asymptotic followed, it would give P⁺(p+2) ≥ p^{1−o(1)} for ≫ x/log²x primes,
against the refereed record ≈ 0.677 (Baker–Harman, known only from a search snippet). Either the inference fails (most
likely on the Type I side) or the claim needs scrutiny: a question for a specialist. (v) **Verdict: the a → 1 limit is
structural** — the parity barrier reappears exactly where the manufactured second variable disappears.

### 2.34 Sources of sign at the edge without a second variable: three candidates closed (9 Dec)

*Reasoning by Claude, no computation. The requirement (§2.33, corrected): sign information on a set of density ≍ 1/log x
(the edge), at the fixed shift 2, with no second variable.*

1. **Exact primality detectors through divisor sums.** m is prime iff σ(m) − m − 1 < √m (a composite has a divisor
   ≤ √m and its cofactor ≥ √m). Moments of σ(p+2) are divisor sums over shifted primes, plausibly accessible to Type I
   methods. But the twins form an atom at Y := σ(m)/m − 1 − 1/m = 0 that contributes nothing to any positive moment;
   isolating it needs #{p : p+2 composite} to precision x/log²x, i.e. parity. The fake 1 + λ(p+2) differs from the truth
   in these moments by Σ_p λ(p+2)(σ(p+2)/(p+2))^k, a cancellation-branch sum: if the bulk methods make it o(π(x)), the
   moments are fake-invariant. Closed: the fork (§2.32) again.
2. **Inclusion–exclusion over the manufactured variable.** With T(a) = #{p : p + 2 = a·q, q prime beyond the window, a
   window-smooth}, twins = T(1) = S − Σ_{a≠1} T(a), S = Σ_a T(a). But S counts p + 2 whose part beyond the window is a
   single prime: the parity of the large prime factors, the "one global site" of §2.27 (LY-Q1), parity-blocked. Closed.
3. **Approaching the origin from the right half-plane.** For fixed z > 0 the fake is negligible (P1); the twin coefficient
   needs radius ≲ 1/log log x, where the fake is a fixed fraction e^{−2c} of the truth (§3.5 corrected, the paper's
   precision trade-off); values on a real segment do not determine the coefficient stably. Closed.

All three land on the same point: at the edge the only parity-sensitive quantity is the parity of the number of large
prime factors, and every reformulation either computes something parity-even or reintroduces that parity.

### 2.35 Two fresh candidate rounds on the edge-sign requirement (9 Dec)

*Two idea generators without session context, given only the requirement of §2.33/§2.34 and the closed list
(`explore/candidates/specialist-edge-sign.md`, `creative-edge-sign.md`; script `explore/candidates/scripts/edge_tests.py`).
10 ideas, none survives. Unread by a second reader; lemmas below are the generators' own, unchecked.*

**Specialist round.** (i) Two closure lemmas. *L-index*: factorising the index (p, k = p + 1, a smooth part) adds prime
conditions under dispersion and never removes one, because the shift destroys factorisations of the values. *L-fibre*:
any encoding in which both primes are images of one integer under a fixed map is a one-variable problem with weights
r(n), so the gap-2 fake survives (folklore status unchecked, rule 12). (ii) **The sharpest form of what is missing:**
with the edge cut-off ρ_δ = 1[P⁻ > x^δ] made explicit, twins would follow from E(M, K):
Σα_mβ_k μ(mk+2)ρ_δ(mk+2) ≪ MK(log x)^{−1−ε} in the balanced window M ∈ [x^{1/2−η}, x^{1/2}], plus Type I level 1/2 + η at
the residue −2 for μ(·+2)ρ_δ(·+2): E kills the fake (α = β = λ gives binary Chowla at the edge) but equals (B) and
Murty–Vatwani in strength. (iii) Dead with reasons: Chen switching (gains level, not parity; route Q); the smooth middle
p + 1 (factorisation on the index; needs a Type II bound for the twin indicator itself, stronger than twins); a quaternion
norm encoding (twins ⇔ α in a rank-3 lattice with N(α) = a² + b² + 2c² and N(α + j + k) = N(α) + 2 both prime: three
variables, but L-fibre keeps the fake). (iv) **Spectral budget:** writing twins as Σ_f ω_f A(f)B̄(f) over a family of
conductor ≍ x, even GRH for every L(s, f) gives only x^{1+o(1)} after Cauchy–Schwarz against x/log²x needed: the square-root
saving is cancelled by the family's ℓ² size, which is why every spectral parity break needs a smooth variable.

**Unconstrained round.** (i) **Fermat detector at the shift**: twins ⇔ (p+2) | 2^{p+1} − 1 up to base-2 pseudoprimes, whose
count is negligible at twin precision (Pomerance, memory). The fake *fails* this identity (its Fermat count is
o(x/log²x)), so checklist item 1 passes — but the twin count sits in the nonzero frequencies of e(h·2^{p+1}/(p+2)), an
exponential with a modulus that moves with p; no method handles 2^{m−1} mod m without factoring m. DATA (0.9 s): p ≤ 10⁶:
Fermat count 8237 against 8169 twins (68 pseudoprimes). (ii) Pell orbits (λ(k²−1) constant on them: a re-identification;
orbits nearly trivial, 464 of 99 999 k ≤ 10⁵ share a class); Zagier's parity-of-count primality criterion (the phase
z = −1, T2; permutation signs are Jacobi symbols, needing a universal non-residue); digit transfer (one-way, §2.30);
algorithmic information (primes are computable): dead.

**The common pattern (both rounds; a candidate for MAP §6, needs Reichardt's approval).** Every statistic tried is either
*aggregated and linear in the weight* — then some fake shares it (checklist item 1 fails) — or *exact per element*
(Fermat, Wilson, σ-threshold detectors) — then the fake fails it, but nothing about it can be estimated without
factoring. A crack would need a statistic that is **not linear in the weight and still estimable**. Neither round found
one. (Nonlinear estimable statistics exist in additive combinatorics — Gowers norms are polynomial in the weight — but
they are averages over shifts, §2.21 J4.)

### 2.36 ulamnd's open band and GMPP's 1/3 barrier: two different obstructions (9 Dec)

*Reading A25 (`literature-rounds/2026-12-09/A25-ulamnd-third-vs-GMPP.md`; ulamnd read at b65dd36, read-only; GMPP §1,
§2.3, §2.5, §6 re-read, §8 via A18). Asked by Reichardt.*

In the common family aℓ² + h (root length L, values X = aL²): **ulamnd** (u²ℓ² + |D|, the dilation u averaged) fails at
u² ≈ Y = H/u on a kernel diagonal from below (Theorem S) and, from above, on Kloosterman fractions e(k r u*/d′) because u
enters as an inverse (Theorem M side; a six-fold reciprocal energy at m^{1/4} that does not exist). **GMPP** (ℓ² + h, h
averaged, arbitrary weights) fails in a Type II range X^{1/2}/H < N < H^{1/2} between a density diagonal and a
large-sieve diagonal; h enters linearly, so completion gives a lattice (Poisson in square roots), not Kloosterman sums.
**Verdict (our analysis): different obstructions**; they share one input (Grimmelt–Merikoski arXiv:2505.00493: ulamnd's
Theorem S, GMPP's Type I₂, neither at the barrier) and an exponent coincidence (a coefficient at X^{1/3} in the value
normalisation, with different root lengths). No transfer in either direction (Theorem S is not Type II information;
Theorem M acts on Kloosterman fractions absent from GMPP's Type II; GMPP's Cauchy–Schwarz-then-Poisson applied to u
reproduces paper III's dispersion, stopping at α = 1/2). No bearing on twins: D = 1 (k² − 1) is excluded by both, ulamnd
gives no prime estimate, GMPP's estimate is an average over shifts. **Connection:** Grimmelt, Merikoski and Pascadi —
three of GMPP's four authors — are cited in ulamnd paper III and used in paper V; ulamnd at b65dd36 does not cite GMPP.

---

### 2.37 The joint barrier: global and progression Möbius information (9 Dec)

*`paper-joint-barrier/main.tex` (rev. 5); A26, A27; three adversarial readings in `reviews/`. Directed by Reichardt.*

Setting: Ford's abstract asymptotic sieve with A(x) = x and g = 1/d. The question is which **Möbius-twisted Type I
information** must be added to level x^{1−ε} (every ν < 1) for the sieve to produce primes.

- **Global Möbius cancellation is not enough** (Theorem A, which answers Ford 2005's open k = 1 case). The sequence is
  Selberg's 1 + λ on x^{1/ℓ²}-rough integers, with a −βλ compensation on the rest.
- **Cancellation in the progressions 0 mod d, for d up to x^{1/(7 log log x)}, is not enough either** (Theorem A′).
  It uses two scales, with the compensation on least prime factors in (y₂, y₁].
- **Cancellation at a fixed level x^α is enough** (Proposition B). This is Bombieri's parametrisation plus the
  fundamental lemma, and is not new: it is the Murty–Vatwani mechanism.
- **Open window (rev. 7–8):** levels x^{1/u} with u → ∞ and u log u = O(log log x) along a subsequence.
  - Theorem A″: no primes forced for regular u with u log u/log log x → ∞.
  - Proposition B′: for each sequence there is u_a → ∞ below which primes are forced, but u_a depends on the sequence.
  - Whether a sequence-independent threshold exists is open. So is a version of Bombieri's theorem effective in the
    number of prime factors.

For the map: in this setting the parity information that sieve reasoning can use has to come from μ-twisted Type I
sums at levels x^{1/u} with u not too large. For twins this is Murty–Vatwani's hypothesis, which needs EH; the "no"
rows have not been proved for Λ(n − 2). A source of μ(p + 2) equidistribution in progressions at a fixed level x^α
would be a crack, but only together with EH.

### 2.38 The twin shadow: global cancellation of μ(p + 2) is not enough (10 Dec)

*`explore/twin-shadow/note.md` rev. 2; read by one fresh AI referee (`reviews/2026-12-10-twin-shadow-adversarial-aa755fb.md`).*

Theorem A transfers to the twin setting. Take a pseudo-twin model b_n with the local densities of Λ(n − 2) (g(d) =
1/φ(d) for odd d, 0 for even d) and Bombieri's predicted prime sum x. Put Selberg's weight on its rough part and a
compensation −βλ on the rest. The resulting a_n:
- has the Type I data that EH predicts for p + 2, at every level below 1;
- has Σ a_nμ(n) ≪ x(log x)^{−B}, a strong form of Σ_p μ(p+2)log p = o(x);
- vanishes on every large prime n, i.e. contains no "twins".

So by sieve reasoning alone the global shadow of the Murty–Vatwani hypothesis does not give twins. Its twisted part
(equidistribution in progressions) is essential. The model fails the twisted condition already at d = 3, by about
x(log log x)²/log x. **For the crack search:** a result controlling only the global sum Σ_p μ(p+2) cannot by itself be
turned into twins by sieve methods. The λ-version (K1 of §2.32, Σ_p λ(p+2) = o(π(x))) presumably behaves the same way
(choose β to cancel the λ-sum instead), but this is not written out. It has to come with
progression information to a fixed power level, or with an argument that is not sieve-theoretic.

### 2.39 Outside vectors and the complementary-level converse (10 Dec)

*`explore/candidates/physics-vectors.md`; Gemini brief in `inputs/`. Directed by Reichardt.*

Four "physical" vectors were assessed:
- central L-values, which reach at most a K-rung;
- p-derivations, which hit an exact no-go triangle [Lean `Derivations.lean`];
- spectral methods, which are the Type II row;
- the twisted-level dial, which is ours.

None is a twin route. The organising frame that survives is the **complementary-level pattern** [heur]: primes are
forced when the ordinary level and the twisted level sum to 1 (Murty–Vatwani, Proposition B, Ford's open case,
Aquila's claim). Unconditionally the primes have level ≈ ½, so a twisted estimate for μ(p+2) must reach about √x,
which is Type II strength.

**Update (11 Dec): the sufficiency side is a theorem.** Theorem C (`explore/complementary-level/theoremC.md`;
argument by Gemini; one AI referee) says: for bounded a_n, fixed ν, R(ν) + H(x^α) with ν + α > 1 imply S₁ ∼ x. The
proof is the hyperbola method. It answers Ford's open α + ν > 1 case for k = 1; k ≥ 2 is open, because of the
non-squarefree n.

**Scouting of the converse** (fixed ν < 1, α < 1 − ν: R(ν) + H(x^α) + no primes?), our analysis, sketch:
- The prime deficit lies on the fibre m = 1 of n = p·m.
- It must be compensated on n = p·m with m < x^{1−ν}. For ν > ½ every such m is itself a modulus d ≤ x^ν.
- Möbius inversion then forces the compensation F(m) to satisfy Σ_d τ(d)|S(d)| ≥ π(x), while Σ_d|S(d)| ≪ x(log x)^{−B}.
  So the compensation must sit on m with many divisors. This is possible in principle (Ford's Theorem 1 does
  something of the kind) but delicate.
- Our rough-Selberg counterweight does not work at a fixed level. Φ_λ(T, T^{1/v}) has size about T·e^{−v log v} with
  v fixed, which does not beat every power of log x.

**Update (11 Dec): converse closed for us** (`explore/complementary-level/converse.md`):
- The single-prime ansatz a = 1 + λ(1 − M) removes all primes at height 2 iff a knapsack LP has value ≥ 1. This holds
  whenever ν + α ≤ ½. Near the line it removes only a fraction.
- An unrefereed preprint [Aq26] claims stronger constructions (height < 2 for α < 0.13 at ν = ½) and the impossibility
  of complete removal near the line at bounded height.
- Nothing of ours is new here; no paper.

Earlier scouting (kept): so the converse needs a new construction. This is open, it is the natural sequel to the Zenodo paper, and it is not
started. Ford's own remark (Theorem 1 sequences satisfy Hooley's condition for α < 1 − ν) would give it if it held
at d = 1. It does not, as printed (A27/A28). Repairing that remark is the first thing to try.

### 2.40 The 2026 methods do not shorten the Murty–Vatwani route (11 Dec)

*A31 (`literature-rounds/2026-12-11/A31-2026-methods-level-in-progressions.md`). The papers were read in part; the
"reach" is the reader's inference.*

- None of LWW26, Lic26 or the OpenAI 007 and 011 manuscripts states any uniformity in the modulus. Internally they
  use moduli up to (log x)^B (Siegel–Walfisz, characters for μ, major arcs).
- The limiting step is the Type II estimate over the manufactured medium factor. Its major arcs need μ twisted by
  characters of conductor q·k, and its savings are powers of log x. A Bombieri–Vinogradov average over q is blocked,
  because μ(mn+2) does not split along the bilinear variables. The plausible reach is q ≤ (log x)^A.
- The best saving is about (log x)^{−1/2}. MV and Theorem C need better than (log x)^{−2} per modulus on average.
- **Consequence.** For twins, the 2026 wave fills a slot (global cancellation) that is neither sufficient (twin
  shadow) nor reachable at the needed level. The distance to MV runs from a power of log to a power of x. MV's lower
  bound (b) does not even use the global sum.
- **Theorem C** is the abstract form of the Pan (1982) / Murty–Vatwani / Huang–Li mechanism: not new.
- The "least-bad" target, per A31: one global correlation of μ(p+2) with a truncated divisor sum of p + 2 at level
  x^ϑ. Given EH it is as hard as the twin asymptotic, and no bilinear estimate for it is known. Not pursued.

### 2.41 What replaces Pellet over ℤ (11 Dec)

*A32 (`literature-rounds/2026-12-11/A32-pellet-over-Z.md`): Sawin–Shusterman read in full text (main sections).*

- **Sawin–Shusterman's twin count is the Murty–Vatwani deduction.** Primes in progressions to level ≈ 0.507
  (Cor. 5.3) and Λ(f)μ(f+a) to level ≈ 0.493 (Cor. 6.1); the levels sum to 1, both hold for individual moduli with
  power savings, with no Bombieri averaging and no sieve. The twisted half comes from Theorem 4.5 (k-point Möbius
  correlations in progressions to level 1 − η), and that comes from Pellet (Lemma 3.2: μ(a+gM) = S·χ(w+g) on fibres
  with g′ fixed) plus Weil II short character sums (Thm 2.1).
- **No-gos over ℤ:**
  - (B) [Lean `no_shift_multiplicative`]: no multiplicative map turns +2 into +const, except the trivial ones;
  - additive + Leibniz = 0 [Lean];
  - (A) [paper, unread]: no exact progression identity μ(r+sd) = Sχ(w+s) beyond polylogarithmic length.
- **Open shape — closed the same day** [Lean `no_pellet_encoding`]. A map φ: ℕ → K[X] (K perfect) with φ(1)′ = 0 and
  shift-invariant derivative on odd n has (φ(2k+1))′ = 0 for all k, so no odd value is irreducible. Multiplicativity
  is not needed. On paper, the eventual version (shift-invariance only for n ≥ N₀) also fails, using multiplicativity:
  the common derivative c₀ must vanish, or all large primes have the same image. So no polynomial encoding of ℤ
  carries Sawin–Shusterman's mechanism. What remains is a non-polynomial substitute, with no candidate.
- To read: Fouvry–Shparlinski–Xi arXiv:2610.28822 (Stickelberger with Burgess over F_p). Its analytic side is the most
  integer-like.

### 2.42 Pintz's parity theorem via Maynard's sieve (11 Dec; published, doi:10.5281/zenodo.25103829)

λ(p+d) = −1 infinitely often for some even 0 < |d| ≤ 12 (Pintz: 16). The almost-prime version gives 16 (Pintz: 30).
The proofs are on paper, read by AI referees; the combinatorial part is in Lean (`PintzMaynard.lean`).

**Limit of the method** (A36): 12 is optimal at the BV level. Every admissible 5-tuple has diameter ≥ 12, and k = 4
needs more. The prime side would allow k = 4 via Polymath's ε-enlarged simplex (M_{4,0.168} > 2.0056 with plain BV).
The λ-term does not: it needs **Bombieri–Vinogradov for λ (equivalently μ) beyond level ½ (≈ x^{0.5525}), for
general moduli**. This is unproved, a case of EH for λ. The known beyond-½ results for μ (Grimmelt–Teräväinen,
level 3/5, a fixed residue with triply well-factorable weights; Granville–Shao, 20/39) do not fit the λ-term's
residues and weights. "MPZ for μ" (level ≤ 0.525) would not suffice either.

Conditional on that estimate: |d| ≤ 8 (H = {0,2,6,8}), with the deduction in Lean (`theoremA8_of_hyp`).

**Feasibility of the λ-term beyond ½ (A37): beyond current methods.** With m = n + r, the λ-term is a Zhang-type
estimate for λ: the residues mod q = Π[d_i,e_i] are CRT-coherent roots of Π(m − (r − h_i)), at level 0.5525, with
non-smooth Selberg moduli. There are two independent obstructions, and the second applies to the primes as well:
- the spectral (Deshouillers–Iwaniec) methods that pass ≈ 0.53 need a single fixed residue (BFI 4/7, Maynard II 3/5,
  Grimmelt–Teräväinen 3/5 for μ, Pascadi 5/8); the methods that allow coherent residues stop at ≈ 0.525 (Polymath 8a,
  Stadlmann, Maynard III), and are stated only for primes;
- Selberg-type weights are not well-factorable (Maynard II).

Recorded as a named target, `hyp_lambda_coherent(θ_λ)`: λ equidistributed in CRT-coherent classes modulo product
sieve moduli up to x^{θ_λ}, θ_λ ≈ 0.5525. Status: open, ours; implied by EH for λ with uniform residues. Not in Lean
yet: the product sieve weights still have to be defined.

## 3. The routes

Rating: ★★★★★ do next … ★ no route from here; ☆ do not claim, listed to prevent the claim.
**TP** is the rating as a step towards the twin prime conjecture itself, on the same scale. Effort is for
the author working with agents; confidence in brackets.

### Route C26 — audit the 2026 claims on the shifted-prime slice   done (first pass, §2.12) · TP: ★ (not in the needed form; P2's shifted-prime theorem unproved)

**What.** Read Lü–Wang–Wu (arXiv:2610.20242) and Lichtman (arXiv:2611.28392) adversarially
(`prompts/02`, `prompts/09` on their main theorems as hypotheses), state each theorem in the language of
§2.9–§2.10 (which slice, which point or region of w, absolute or relative error, which saving), and
compute the gap to the twin coefficient with the figure of merit of N1/N2′.
**Why first.** If their Type II estimate for {p + 2} is correct, it is exactly the ingredient that every
other route lacks; the question becomes quantitative. If it is wrong, it is better to know before
anything is built on it.
**Rules.** Unrefereed, AI-assisted, weeks old: nothing here cites them as established (KNOWLEDGE §0b).
A model reading is not a verification; the statement of their theorem goes into Lean as a `hyp_*`
(status: open, claimed in a preprint) so that reductions can be checked without believing it.
**First step.** State `hyp_mu_shifted_primes_saving (σ)` in Lean: |Σ_{p≤x} μ(p+2)| ≤ C π(x)(log x)^{−σ}; then
the reduction question: what family of such statements (in w, uniform on a circle, with main terms)
implies `hyp_twinAsymp`, and how far is σ = ½ from it.
**Effort.** Reading and the statements: 1–2 weeks [medium]. Verification of a 46-page Type II argument:
not possible for us; that is a specialist's job and is said so.

### Route D — the dimension of the parity ambiguity at level θ   closed (§2.14: infinite-dimensional below level 1, Ford–Maynard, Ford 2004)

**Question.** For a sequence with the Type-I data of the shifted primes to level x^θ, which weightings are
indistinguishable, and how many independent "odd" directions do they span in the z-plane? Bombieri: one at
θ = 1. If finitely many at some θ < 1 reachable unconditionally, then finitely many o(1) statements of the
2026 kind would replace EH.
**First step.** Read *Opera de Cribro* ch. 16 and Bombieri's asymptotic sieve with this question; we have
read neither in the original. Then construct, at θ = 1/2, a second independent fake beyond 1 + cλ(p+2), or
show there is none in a natural class, numerically scouted on the slice.
**Effort.** Reading 1 week [high]; the construction unknown.

### Route A′ — averaged Hardy–Littlewood under GRH, small H   ★★ (largely known: KPP for Goldbach, (log)^{6+ε}; floor near log x, §2.17) · TP: ★ (cannot reach a fixed gap)

**Question.** Assuming GRH for Dirichlet L-functions (machine-checked per A8, an assumption here), for how small an
H(x) does Σ_{n≤x} Λ(n)Λ(n+h) = 𝔖(h)x + o(x) hold for all but o(H) even h ≤ H? Unconditional record x^{8/33+ε} (MRT);
MRT say GRH would do much better and defer it. Every step of H towards (log x)^C is the route-A measure of progress
towards a fixed gap; the collapse to h = 2 remains (§2.9: needs an exceptional set of size < 1).
**First step.** Round A9 (what is known under GRH, and where the unconditional argument loses: zero-density
estimates, minor-arc mean values in short intervals). Then, if nothing is known, the derivation: replace MRT's
zero-density input by GRH and see where the next bottleneck is.
**Effort.** Reading 1 week [high]; a derivation, if the gap is real, weeks to months [low]. A specialist is the right
reader here.

### Route Q — (B) for p + 2 through the split quadric ab − mn = −2   closed as a reduction (§2.19: the open core is the problem itself; the table stays as the map)

From §2.18 I1. First step: the decomposition with exact ranges, and a literature round asking, piece by piece, which
known theorem (Bombieri–Friedlander–Iwaniec, Maynard's large-moduli papers, Deshouillers–Iwaniec, Drappeau) covers which
range, and where the gap is. Output: a table "range of (A, B, M, N) → covered by / open". Effort: the table 1–2 weeks
[medium]; anything beyond it unknown.

### Route B — barrier theorems in Lean ("it cannot be proven by …")   ★★★★ · TP: ★ (the map, sharpened)

Done: the Type-I barrier for primes (unconditional modulo the PNT for λ) and for twins (under binary Chowla in
progressions), `Barrier.lean`. Next: Ford–Maynard Thm 2.1 for the shifted primes (Type I + short Type II still
admits a prime-free sequence), which needs their construction read with the source open; then the pair version.
Effort: the statement days [high]; the construction weeks [low].

### Route A — average over the shift, then collapse   ★★★ · TP: ★ (lowered 7 Dec, §2.17: averaging has a floor near log x even under GRH; the collapse needs a non-averaging mechanism)

**Idea** (Reichardt's "undecided until observed", in the form that has mathematical content): keep the gap
h undetermined, by averaging over h ≤ H, for as long as possible, because on average over h parity *is*
broken (bilinear structure in (n, h)); then "collapse" to h = 2. The averaging is where the
non-sieve input comes from; the collapse is where the barrier now sits.

**Statements.**
(A1) *The averaged joint law* (open as a statement in (z, w); at the origin with Λ-weights it is a
     theorem for H ≥ x^{8/33+ε}, Matomäki–Radziwiłł–Tao I, Thm 1.3(i), still the record for pairs in 2026
     per A4; much smaller H only for weaker problems: almost primes (log x)^{19+ε}, divisor correlations
     with o(·) error): Σ_{h≤H}(1 − h/H) G_x(z, w; h) = x (log x)^{z+w−2} c(z)c(w) M_H(z, w)
     (1 + o(1)), uniformly for |z|, |w| ≤ r, with M_H from §2.7, for H ≥ H₀(x).
(A2) *The variance form*: Σ_{h≤H} |G_x(z, w; h) − main(h)|² ≤ δ(x, H) · H · |main|², which gives the law
     for all but δ-proportion of h.
(A3) *The collapse*: a single h. From (A2) alone this needs δ < 1/H, i.e. no average at all. A4 found no
     method that passes from almost all h to a fixed h for Λ; Matomäki–Radziwiłł–Tao call a gain beyond
     1/log x "well beyond" their methods; Polymath8b shows gap 6 is optimal for sieve methods under GEH,
     with the weight 1 − λ(n)λ(n+2) blocking gap 2. In the z-plane: that weight is the two-variable
     Selberg example, (1 − λ(n)λ(n+2)) z^Ω w^{Ω'} ↔ G(z, w) − G(−z, −w).
**The question that decides the route.** How small can H₀(x) be in (A1)/(A2), and is the joint law
(all (z, w) near the origin, including the left half-plane) as accessible as the Λ-weighted one? The
smaller H₀, the closer to h = 2; H₀ bounded would be the twin prime conjecture for some bounded set of
gaps *with asymptotics*, which is beyond Maynard–Tao (they get existence, not asymptotics).
**What is ours.** The main term (§2.7, T7), the z-plane bookkeeping of both obstructions (§2.3, §2.8),
and the singular-series machinery of ulamnd/[P].
**Where the parity input comes from** (crank check): the average over h, i.e. bilinear sums in (n, h).
This is a genuine non-sieve input; the route is honest about needing it, and about the collapse.
**First steps.** (1) Round A4: done (H₀ = x^{8/33+ε} at the origin; nothing for complex
parameters; no collapse mechanism known). (2) Prove §2.7 (route S2; weeks). (3) Check §2.7 against the
short-interval variance of z^{Ω} and against Gorodetsky–Rodgers (a prediction, so a real test). (4) Only
then scout (A2) numerically, with the expected size of the lower-order terms derived first (R6).
(5) The question with the highest stakes: in the z-plane, the gap-2 blocking weight 1 − λ(n)λ(n+2) is
the reflection (z, w) ↦ (−z, −w); work out its half-plane picture (it is a *joint* reflection, so its
blind region is not a product of half-planes) and ask whether the h-average of route A sees through it.
**Effort.** Steps 1–3: 2–4 weeks [medium]. Beyond: unknown.
**If it fails halfway.** A theorem on the h-average of 𝔖(z, w; h) (S2), and a numerical map of the
variance in the z-plane.

### Route P — the parity half-plane, formally   ★★★★★ · TP: ★ (the map, not the road)

**Statement.** P1 (a)–(d) in Lean, with Selberg–Delange as the named known theorem `hyp_selbergDelange`,
plus the Type-I indistinguishability of the weights 1 and 1 + λ(n) with PNT-in-progressions as a named
hypothesis. Then the two-variable version, conditional on `hyp_jointSelbergDelange`.
**Why.** It turns the crank check into a theorem: any route that claims primes from right-half-plane
information is refuted by P1. It is lnd4's route C ("the parity barrier as a formal theorem") in its
cleanest form, and it can be finished. As far as round A7 of lnd4 found, nothing like it is in Lean.
**Done so far.** (a) and (d), and the exact identity, are Lean theorems (7 Dec).
**First step.** (b): from `hyp_selbergDelange`, the ratio bound on a compact subset of the right
half-plane. Needs: H(z) ≠ 0 for |z| < 2 (an Euler product of non-vanishing factors, convergent),
1/Γ(z) ≠ 0 for Re z > 0 (Mathlib: `Complex.Gamma_ne_zero`), and continuity on compacts.
**Effort.** (b), (c): 1–2 weeks [medium]. The Type-I statement: days, given a PNT-in-progressions
hypothesis. A proof of Selberg–Delange itself in Lean: not planned (months; it needs a Hankel contour).
**If it fails halfway.** The exact identities and the statement of Selberg–Delange in Lean, reusable.

### Route S — the spectral singular series   ★★★★★ · TP: ★ (raised 7 Dec: S2 has a precise predicted answer, §2.7)

**Statement.** For 𝔖(z, w; h): (S1) the closed form for all h, its domain of absolute convergence,
holomorphy in (z, w), the special values of §2.4, in Lean for the exact parts; (S2) its average over the
shift, Σ_{h≤H} (1 − h/H) 𝔖(z, w; h), as H → ∞, with second-order term, as a function of (z, w). At (0, 0)
this is the Gallagher / Montgomery–Soundararajan average of the twin singular series, which is known; the
two-variable family is, as far as we know, not (A2 checks).
**Why it is ours.** It is exactly what the ulamnd/leancoop machinery does: averages over h of
multiplicative singular-series-type functions, to constant-term precision. For (z, w) ≠ (0, 0) the local
factors are rational functions of z, w with poles at z, w = p; the averaging over h has the same shape
as for S(h).
**What it is not.** A statement about singular series. It is the conjectural *main term* of a law that
contains the twin prime conjecture; proving things about it proves nothing about primes.
**First step.** S1 numerically done (T4). Next: a literature check for 𝔖(z, w; h) (A2), then the
Cesàro mean at a few real (z, w) numerically and its expected shape.
**Effort.** S1: days [high]. S2: 1–3 weeks [medium].

### Route H — Bombieri's asymptotic sieve in the z-plane   ★★★ · TP: ★

**Question.** Under Elliott–Halberstam (or a stated level), does Bombieri's asymptotic sieve give, for
a sequence with the Type-I data of the integers, gen_x(z) = (true value) + c·gen_x(−z) + (error), with one
unknown c, and hence determine gen_x(z) to leading order on compacts of the right half-plane? Round A1
(7 Dec) found that Bombieri's theorem, as presented by Tao (2016) and Ford, says exactly that f is
determined when it weights even and odd Ω equally, with a single unknown parameter on the odd part. So
this route is now a translation, and probably classical; it is kept because, if the translation holds,
P1 becomes a two-sided statement ("sieve data see exactly the right half-plane, given EH"), which is the
cleanest form of the programme's main exhibit.
**First step.** Read Tao's 2016 notes on the Bombieri asymptotic sieve and Friedlander–Iwaniec, *Opera de
Cribro* ch. 16 (not yet opened), and write the translation with every hypothesis. Do not claim novelty.
**Effort.** 1 week [high]. Stop after the reading, whichever way it comes out.

### Route J — what is known of the joint law   ★★★ · TP: ★

Joint Erdős–Kac for (Ω(n), Ω(n+h)) (the bulk, z, w near 1), upper bounds for nonnegative shifted
convolutions (Nair–Tenenbaum), any asymptotics for real positive z, w. Literature (A2) first; then a
map of the (z, w) domain marked proved / conjectured / parity-blocked, as one figure with sources. Effort:
a week after A2 [medium].

### Route T — the torus off the axes   ★★ · TP: ★★

Is Tao's two-point log-averaged theorem applicable to g = e^{iθΩ} for all θ ∉ 2πℤ, and with what rate?
If yes, C_x^{log}(θ, φ) = o(log x) for θ ∉ 2πℤ, a theorem on almost all of Astra's torus. §2.5 says why
this is far from extraction (o(1) versus (log x)^{−2}, logarithmic versus natural density). Literature
only (A2); no new mathematics planned. It is the one route with two stars for the twin prime conjecture
because it is the one place where a non-sieve input already controls the left half-plane, weakly.

### Route U — the polynomial version   ★★ · TP: ★

Astra's G_{f,N}(z, w) = Σ z^{Ω(f(n))} w^{Ω(f(n+h))}. The spectral singular series generalises with
E_p built from the roots of f mod p^k, and at the origin gives ulamnd's S_f(h). Parked until route S is
done for f(t) = t; it is lnd4's territory and inherits lnd4's finding that parity is the wall.

### Not routes ☆

- ☆ **Analytic continuation from the right half-plane** to extract the (1, 1) coefficient. Refuted for
  sieve-type inputs by P1(b)+(d): the two models agree there and differ in the coefficient.
- ☆ **A new representation without a new input.** T2: the phase family is the table. Any proof of the
  twin prime conjecture through G_x must contain, somewhere, an estimate on Re z ≤ 0 that is not Type-I.
  A route that cannot say where that estimate comes from does not produce primes (AGENTS, crank check).
- ☆ **Quantum computation or quantum measurement as a mechanism.** No mathematical mechanism follows from
  the analogy (§2.6). The analogy is kept as a dictionary.
- ☆ **"The parity barrier is a sign problem"** (or NP-hard, or a computational barrier). It is an
  information barrier for a class of methods (§2.6).
- ☆ **Numerical evidence** for the joint law, for Chowla, or for twin primes. T5, T6 are DATA.

---

## 4. Recommended order

1. **Round A1–A4 readings**: A1–A3 done (7 Dec); A4 (averages over h; novelty of §2.7) running.
1b. **Route A** with **route S2** as its first theorem (Reichardt's goal is to break the barrier; route A
   is the one route whose non-sieve input is already known to exist, on average).
2. **An adversarial reading of §2.3 and §2.4** by a fresh instance (`prompts/02`) and by another vendor's
   model (`prompts/03`). P1 is the one mathematical claim of this roadmap; it was written and checked in
   the same session.
3. **Statement checks** (`prompts/08`) for the 15 Lean theorems and the four hypotheses, in particular
   the definitional traps recorded in `Hypotheses.lean` (tprod, 1/Γ at poles, cpow).
4. **Route P (b), (c)** in Lean.
5. **Route S1 → S2**, after the literature check.
6. Decide on H and J after the readings. T and U stay parked.

Stop conditions, written now: route P is finished when (a)–(d) and the Type-I statement are Lean
theorems under named known theorems; route S is abandoned if 𝔖(z, w; h) and its h-average are in the
literature; route H is closed after one reading of Bombieri's asymptotic sieve whichever way it comes out.
The programme as a whole is reviewed by the author at a date set in `PROJECT-BRIEF.md` §6.

## 5. What we may say, if it all works

"We formalise the parity barrier in the language of the generating function Σ z^{Ω(n)}: Selberg's
sieve-indistinguishable weights differ from the constant weight by the reflection z ↦ −z, which is
negligible on the right half-plane and dominant on the left, with the imaginary axis as exact boundary;
so coefficient extraction, which needs a contour around the origin, cannot be done with sieve
information. We define the spectral singular series 𝔖(z, w; h), the conjectured main term of the joint
distribution of (Ω(n), Ω(n+h)), which interpolates between independence and the Hardy–Littlewood
constant, and compute its average over h." Not one clause of that is about infinitely many twin primes,
and no clause may be read as progress on them.
