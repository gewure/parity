# Möbius cancellation and level of distribution 1 − ε do not force primes

*Draft, 2026-12-09, revision 2. This revision applies the adversarial reading in
`research/reviews/2026-12-09-joint-barrier-note-adversarial-ec6f7d7.md`, whose findings G1–G4 and expository items were
re-derived before being applied. Revision 1 used two scales y₂ < y₁. The second scale is unnecessary (G2), and the
one-scale sequence below replaces it.*

## 1. The question

Let (a_n) be a sequence of non-negative reals, and write A_d(x) = Σ_{n≤x, d|n} a_n. We use the normalisation
A(x) = x, g(d) = 1/d. By Ford [F, p. 2], the conditions on A and g required by Bombieri's theorem are "trivially
satisfied" in this case. Consider:

- **R(ν)**, for a fixed ν: Σ_{d≤x^ν} |A_d(x) − x/d| ≪_{ν,B} x(log x)^{−B} for every B > 0. The sum runs over all
  d ≤ x^ν.
- **(1.6)**: P(x) := Σ_{n≤x} a_n μ(n) ≪_B x(log x)^{−B} for every B > 0.
- **(1.3)**: S_k(x) := Σ_{n≤x} a_n Λ_k(n) ∼ k x (log x)^{k−1}, where Λ_k = μ ∗ log^k. For k = 1 this is the prime
  sum S₁(x) ∼ x.

Ford [F, p. 3] asked whether, for each ν < 1, there are sequences satisfying R(ν) and (1.6) but failing (1.3). For
every ν < 1 he constructed sequences satisfying R(ν) and (1.6) that fail (1.3) for all k ≥ 2 [F, Theorem 2]. He noted
that "these sequences do satisfy (1.3) for k = 1", and wrote: "We cannot as yet answer this question entirely."

The theorem below gives a single sequence that satisfies R(ν) for every ν < 1 at once and satisfies (1.6), yet
vanishes on all large primes.

## 2. Notation and construction

Notation:
- p always denotes a prime. λ is the Liouville function and μ the Möbius function.
- L(v) = Σ_{k≤v} λ(k) and M(v) = Σ_{k≤v} μ(k).
- For y ≥ 2, n is **y-rough** if every prime factor of n exceeds y. In particular 1 is y-rough.
- V(y) = Π_{p≤y}(1 − 1/p).
- Φ(t,y) = #{n ≤ t : n is y-rough}.
- Φ_λ(t,y) = Σ_{n≤t, n y-rough} λ(n).
- Q(t,y) = #{n ≤ t : n squarefree and y-rough}.
- Q(t) = #{n ≤ t : n squarefree}.

**Construction.** For an integer j ≥ 1 put:
- X_j = 2^j and I_j = (X_j, 2X_j];
- L_j = log X_j and ℓ_j = log log X_j;
- y_j = exp(L_j/ℓ_j²);
- β_j = V(y_j) / (6/π² − V(y_j)).

Fix j₀ such that, for j ≥ j₀: ℓ_j > 1 (so y_j < X_j), y_j ≥ 2, and V(y_j) ≤ 3/π² (so 0 < β_j ≤ 1). Define:
- a_n = 1 for n ≤ X_{j₀};
- for n ∈ I_j with j ≥ j₀,

  a_n = 1 + λ(n)·( 1[n is y_j-rough] − β_j·1[n is not y_j-rough] ).   (2.1)

Lemma 2 below needs log X_j/log y_j = ℓ_j² to exceed an absolute constant, so j₀ is enlarged if necessary. The
construction is asymptotic: nothing in it is meant to be computed.

## 3. Theorem

**Theorem.** The sequence (a_n) satisfies the following.

(i) 0 ≤ a_n ≤ 2 for all n.

(ii) a_p = 0 for every prime p > X_{j₀}. Hence S₁(x) ≪ √x, and (1.3) fails for k = 1.

(iii) For every ν < 1 and every B > 0: Σ_{d≤x^ν} |A_d(x) − x/d| ≪_{ν,B} x(log x)^{−B}. That is, R(ν) holds for every
ν < 1.

(iv) For every B > 0: P(x) ≪_B x(log x)^{−B}.

Consequently, even for a bounded sequence, R(ν) for each ν < 1 together with (1.6) does not imply (1.3) for k = 1.

**Corollary (the question in its strongest reading).** For each ν < 1 there is a sequence with 0 ≤ a_n ≤ 2 that
satisfies R(ν) and (1.6) and fails (1.3) for every k ≥ 1.

*Proof.* Let (b_n) be Ford's Theorem 2 sequence for ν [F]. Ford states that it satisfies R(ν), (1.6) and
0 ≤ b_n ≤ 2, fails (1.3) for every k ≥ 2, and satisfies (1.3) for k = 1. Let (a_n) be the sequence of the theorem,
and put c_n = (a_n + b_n)/2. Then:
- R(ν) and (1.6) are preserved by averaging, by the triangle inequality and linearity, and 0 ≤ c_n ≤ 2.
- For k = 1: S₁^c(x) = (S₁^b(x) + O(√x))/2 ∼ x/2, so (1.3) fails.
- For k ≥ 2: S_k^c = (S_k^a + S_k^b)/2. Here S_k^a obeys (1.3) by Bombieri's theorem, since (a_n) satisfies R(ν) for
  every ν < 1, as stated in [F, p. 1–2]. Because S_k^b does not obey (1.3), neither does S_k^c.

This corollary relies on Ford's Theorem 2 and on Bombieri's theorem as Ford states them. It has not been checked
beyond that. ∎

## 4. Tools

**(FL) Fundamental lemma, dimension 1.** Let (b_m)_{m≤t} be non-negative with Σ_{m≤t, d|m} b_m = Y/d + r_d. Let
2 ≤ y ≤ D^{1/2} and s = log D/log y ≥ s₀. Then

  Σ_{m≤t, m y-rough} b_m = Y·V(y)·(1 + O(e^{−s})) + O(Σ_{d≤D, d|P(y)} |r_d|),

where P(y) = Π_{p≤y} p, and s₀ and the implied constants are absolute.

Source: K. Ford, *Sieve methods* lecture notes (2023), Theorem 3.6(b), which gives the stronger error
e^{−s log s + O(s log log s)} (read). Any standard dimension-1 fundamental lemma will do.

**(PNT)** L(v) ≪ v·exp(−c√log v) and M(v) ≪ v·exp(−c√log v).

**Lemma 1 (multiples).** For d ≥ 1, t > 0 and y ≥ 2:
- if d is y-rough, then Σ_{n≤t, d|n, n y-rough} λ(n) = λ(d)·Φ_λ(t/d, y);
- otherwise the sum is 0.

*Proof.* Write n = dm. Then n is y-rough if and only if both d and m are, and λ(dm) = λ(d)λ(m). ∎

**Lemma 2.** There are absolute constants σ₀ and c > 0 such that the following hold whenever t ≥ 2, y ≥ 2 and
σ := log t/(2 log y) ≥ σ₀:

(a) Φ(t,y) = t·V(y)·(1 + O(e^{−σ})) + O(√t);

(b) Q(t,y) = Φ(t,y) + O(t/y);

(c) Φ_λ(t,y) ≪ t·e^{−σ} + t·exp(−c√log t).

*Proof.*

(a) Apply (FL) to b_m = 1 with Y = t, r_d = O(1) and D = √t.

(b) A y-rough n ≤ t that is not squarefree is divisible by p² for some p > y. There are at most
Σ_{p>y} t/p² ≪ t/y of these.

(c) Apply (FL) to each of the non-negative sequences b_m^± = (1 ± λ(m))/2. By complete multiplicativity,
Σ_{m≤t, d|m} b_m^± = ⌊t/d⌋/2 ± λ(d)L(t/d)/2. So Y = t/2 and r_d = O(1 + |L(t/d)|). Take D = √t. Then (PNT) gives

  Σ_{d≤√t} |r_d| ≪ √t + t·log t·exp(−c√(½ log t)).

Φ_λ is the difference of the two sifted sums, and the main terms cancel. Use V(y) ≤ 1 and shrink c to absorb the
factor log t and the term √t. ∎

## 5. Proof of the theorem

For j ≥ j₀ let R = R(j) be the set of y_j-rough integers, and write β = β_j. For n ∈ I_j, (2.1) reads

  a_n − 1 = λ(n)·((1+β)·1_R(n) − β).   (5.1)

**(i)** By (2.1), a_n ∈ {1, 1 ± 1, 1 ∓ β} ⊂ [0, 2], since 0 < β ≤ 1.

**(ii)** Let p ∈ I_j with j ≥ j₀. Then p > X_j > y_j, so p ∈ R, and λ(p) = −1. Hence a_p = 0. Therefore

  S₁(x) ≤ 2Σ_{p≤X_{j₀}} log p + 2Σ_{p^k≤x, k≥2} log p ≪ √x.

**(iii)** Fix ν with 0 < ν < 1; for ν ≤ 0 only finitely many d occur. Put ε = (1 − ν)/2 and let x be large. Write

  A_d(x) − x/d = (⌊x/d⌋ − x/d) + Σ_{n≤x, d|n} (a_n − 1).

- The first bracket contributes at most x^ν in total over d ≤ x^ν.
- In the second, the terms with n ≤ X_{j₀} vanish. The rest splits into block pieces
  E_{j,d} := Σ_{n∈I_j, n≤x, d|n} (a_n − 1), for j ≥ j₀ with X_j < x.

*Small blocks* (2X_j ≤ x^{ν+ε}). By (i), Σ_{small j} |E_{j,d}| ≤ x^{ν+ε}/d. Summed over d ≤ x^ν this gives
≪ x^{1−ε} log x.

*Large blocks* (2X_j > x^{ν+ε}). Put t_j = min(2X_j, x). By (5.1), Lemma 1, and λ(dm) = λ(d)λ(m),

  E_{j,d} = λ(d)·[ (1+β)·1[d∈R]·(Φ_λ(t_j/d, y_j) − Φ_λ(X_j/d, y_j)) − β·(L(t_j/d) − L(X_j/d)) ].

Hence |E_{j,d}| ≤ 4·max_T |Φ_λ(T, y_j)| + 2·max_T |L(T)|, with T ranging over {X_j/d, t_j/d}. For these T:
- x^ε/2 < X_j/d ≤ T ≤ 2X_j/d;
- log y_j = L_j/ℓ_j² ≤ log x/ℓ_j², and ℓ_j ≥ log log(x^{ν+ε}/2) = log log x + O_ν(1);
- so σ = log T/(2 log y_j) ≥ (ε log x − 1)·ℓ_j²/(2 log x) ≥ (ε/3)(log log x)² for large x.

Lemma 2(c) and (PNT) then give

  |Φ_λ(T, y_j)| + |L(T)| ≪ T·[ exp(−(ε/3)(log log x)²) + exp(−c√(ε log x/2)) ] ≪_{ν,B} T·(log x)^{−B−1}.

Sum over the large blocks, using T ≤ 2X_j/d and Σ_{X_j<x} X_j < 2x, and then over d ≤ x^ν. The total is
≪ Σ_{d≤x^ν} (x/d)(log x)^{−B−1} ≪ x(log x)^{−B}.

**(iv)** We have P(x) = M(x) + Σ_{j≥j₀, X_j<x} Σ_{n∈I_j, n≤x} μ(n)(a_n − 1). Since μ(n)λ(n) = μ(n)², (5.1) gives,
for each block,

  Σ_{n∈I_j, n≤x} μ(n)(a_n − 1) = F_j(t_j) − F_j(X_j),  where F_j(t) := (1+β)·Q(t, y_j) − β·Q(t).

Let t ∈ [X_j, 2X_j] and V = V(y_j). Then σ = log t/(2 log y_j) ≥ ℓ_j²/2. Lemma 2(a),(b) and Q(t) = 6t/π² + O(√t)
give

  F_j(t) = t·[(1+β)V − 6β/π²] + O( t·e^{−ℓ_j²/2} + √t + t/y_j ).

By the choice of β, (1+β)V − 6β/π² = V − β(6/π² − V) = 0. Hence

  |F_j(t)| ≪ X_j·( e^{−ℓ_j²/2} + X_j^{−1/2} + exp(−L_j/ℓ_j²) ).

Now sum over the blocks with X_j < x:
- blocks with X_j ≤ √x contribute ≪ √x;
- for the others, ℓ_j ≥ log log x − 1, so the bracket is ≪_B (log x)^{−B}.

The total is therefore ≪_B x(log x)^{−B}. Finally, M(x) ≪_B x(log x)^{−B} by (PNT). ∎

## 6. Remarks

1. **Where the parity defect sits.** Restricted to x^δ-rough integers, for any fixed δ > 0, the sequence is
   Selberg's example. For large n in such a set, n ∈ R and a_n = 1 + λ(n). So the Möbius sum over x^δ-rough integers
   is Σ (μ(n) + μ(n)²), the full parity bias. The compensation −β_jλ(n) lives on the integers that have a prime
   factor ≤ y_j = X_j^{1/ℓ_j²}. This suggests a refined question:

   > Does R(ν) for all ν < 1, together with Möbius cancellation on x^δ-rough integers for every fixed δ > 0, force
   > (1.3) for k = 1?

   This is not attempted here and is a heuristic only.
2. **Hooley's condition.** Right after his question, Ford [F, pp. 3–4] states a stronger condition:
   Σ_{d≤x^α} |Σ_{n≤x, d|n} μ(n)a_n| ≪ x(log x)^{−B}. The sequence here **fails** it for every fixed α > 0. Take a
   prime modulus p ≤ y (with y = y_j at scale x). Every multiple of p is non-rough, so a_n = 1 − βλ(n) on multiples
   of p, and the inner sum is Σ_{n≤x, p|n} μ(n) − β·#{n ≤ x squarefree : p | n}. This is ≈ −β(6/π²)·x/(p+1).
   Summing over p ≤ y gives ≍ β·x·log log y ≍ x(log log x)³/log x, which is ≫ x/log x. (This is a main-term
   computation, done by the adversarial reader and re-done in the session, and not written out in full. Errors are
   uniform within each block.) The
   refined question in Remark 1 and Hooley's condition are two ways of asking Möbius cancellation to see more than
   the global sum.
3. **What is new.** The ingredients are standard:
   - Selberg's example 1 + λ(n);
   - its localisation to rough numbers, with the fundamental lemma for the Type I data (Ford–Maynard,
     arXiv:2407.14368, §6.3, as a heuristic step).

   The added step is to compensate on the non-rough integers with −βλ(n). This keeps the Type I data, because λ has
   small sums in progressions 0 mod d, and it cancels the Möbius main term exactly. (Compensating with −μ instead
   would restore the primes.) The step is elementary once seen.

## Formalisation

The exact identities behind (i), (ii), (5.1) and the Möbius block identity are proved in Lean 4 / Mathlib in
`research/lean/Parity/Parity/TwoScale.lean`. The one-scale weight here is `twoScale y 0 β`, because every n ≥ 1 is
0-rough. The relevant results are `twoScale_bounds`, `twoScale_prime`, `twoScale_moebius_sum`,
`moebius_mul_liouville` and the two `sum_rough_multiples_*`. The analytic inputs (FL) and (PNT) are not formalised.

## References

[F] K. Ford, *On Bombieri's asymptotic sieve*, Trans. Amer. Math. Soc. 357 (2005), 1663–1674; arXiv:math/0401215.
