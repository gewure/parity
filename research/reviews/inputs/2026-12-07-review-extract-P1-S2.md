# Two claims for review

*Extract prepared for an independent reading. Notation: Ω(n) = number of prime factors with multiplicity, λ(n) = (−1)^{Ω(n)}, gen_x(z) = Σ_{n≤x} z^{Ω(n)}.*

### 2.2 One variable: the generating function does break parity, and why

The Selberg–Delange theorem (Selberg 1954, read by a model as quoted in Cellarosi, arXiv:1304.6610;
the general form is Tenenbaum's Theorem II.5.2, known here only second-hand; A1):
for every R < 2, uniformly for |z| ≤ R,

  gen_x(z) = x (log x)^{z−1} · H(z)/Γ(z) · (1 + O(1/log x)),   H(z) = ∏_p (1 − 1/p)^z (1 − z/p)^{−1}.

(R < 2 because the factor at p = 2 has a pole at z = 2.) Stated in Lean as the *known theorem*
`hyp_selbergDelange`, with leading term only and absolute error O(x (log x)^{Re z − 2}).

Three consequences, each of which is a parity statement:

- **Coefficient z¹: the prime number theorem.** 1/Γ(z) = z + O(z²) near 0, so the Cauchy integral of
  gen_x(z)/z² around a small circle gives #{n ≤ x : Ω(n) = 1} ~ x/log x. The Sathe–Selberg formula for
  #{Ω(n) = k} comes out the same way.
- **The point z = −1: Σ λ(n) = o(x).** The main term vanishes because 1/Γ(−1) = 0.
- **Where it comes from.** Σ_n z^{Ω(n)} n^{−s} = ∏_p (1 − z p^{−s})^{−1} = ζ(s)^z · (holomorphic for
  Re s > 1/2, |z| < 2), and ζ(s)^z continues to a region left of s = 1 because ζ has no zeros near the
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

**Proposition P1** (status, 7 Dec tenth block: (a), (d) Lean theorems; (b), (c) Lean theorems under
`hyp_selbergDelange` and explicit bounds on the constant, `HalfPlane.lean`; statement check pending).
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
cannot determine gen_x(z) to leading order at any point with Re z ≤ 0. But every closed contour that
winds around z = 0, which is what coefficient extraction needs, passes through Re z ≤ 0. So the
coefficient that counts primes is out of reach of such a method *whatever the representation*, and the
geometry shows where: the left half-plane, beginning exactly at the imaginary axis.

On the unit circle z = e^{iθ}, Re z = cos θ: away from the zeros of 1/Γ at z = 0, −1 (and of 1/Γ(−z) at
z = 1), the ambiguity has relative size of order (log x)^{−2 cos θ}. Near those points only the upper
bound survives (A1, statement 2): at θ = 0 the ambiguity is Σλ(n)/x, far smaller than (log x)^{−2}.

  | θ | 0 | 45° | 60° | 90° | 120° | 135° | 180° |
  |---|---|---|---|---|---|---|---|
  | relative size of the parity ambiguity | o((log x)^{−A}) (1/Γ(−1) = 0) | (log x)^{−1.41} | (log x)^{−1} | 1, exactly | (log x)^{+1} | (log x)^{+1.41} | the signal itself vanishes to leading order |

Claim T3 measures the ratio at x = 2·10⁶ (full run): 0.111 at 60° and 9.00 at 120°, against the
Selberg–Delange leading-term predictions 0.105 and 9.49; exactly 1 at 90°; the sign pattern (below 1
for |θ| < 90°, above 1 for |θ| > 90°) holds at every sampled angle (`experiments/REPORT-full.md`).

**What P1 does not say.** (i) P1's size comparisons use Selberg–Delange, which rests on the zero-free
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
essentially Bombieri's theorem in another variable; what remains is to check the translation. A1 found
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
1 + O(|z w|/p²), so the product converges absolutely for |z|, |w| < 2. Its values:

- 𝔖(z, 1; h) = 𝔖(1, w; h) = 1 (setting w = 1 forgets n + h); T4(d).
- 𝔖(0, 0; h) is the Hardy–Littlewood singular series of the pair (n, n + h): 2C₂ ∏_{p|h, p>2}(p−1)/(p−2)
  for even h, 0 for odd h. T4(c) checks this against the classical closed form for h = 2, 4, 6, 30
  (two routes, identical truncation; quote only with the tail bound 1/(P − 2) in log).
- In general it interpolates, as a function of (z, w), between "no correlation" (on the lines z = 1,
  w = 1) and the prime-pair constant (at the origin).

**The joint Selberg–Delange law** (open; `hyp_jointSelbergDelange` in Lean with F left free):

  G_x(z, w; h) = x (log x)^{z+w−2} · [H(z)/Γ(z)] [H(w)/Γ(w)] · 𝔖(z, w; h) · (1 + O(1/log x)),
  uniformly for |z|, |w| ≤ R < 2.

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

  **M(H) = H/2 − E(0)/(2Γ(1 + κ)) · (log H)^κ + O((log H)^{κ−1}),   κ = (1 − z)(1 − w).**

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

**Novelty** (round A4, a model search, not a novelty check): no source found with a (log H)^κ secondary
term for non-integer κ, nor the constant E(0), nor 𝔖(z, w; h). Closest: Conrey–Keating (moments of ζ and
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

