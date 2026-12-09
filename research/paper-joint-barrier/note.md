# Möbius cancellation and level of distribution 1 − ε do not force primes

*Draft, 2026-12-09.*

## 1. The question

Let (a_n) be a sequence of non-negative reals and A_d(x) = Σ_{n≤x, d|n} a_n. In the simplest normalisation
(A(x) = x, g(d) = 1/d), consider the following conditions:

- **R(ν)**, for fixed ν: for every B > 0, Σ_{d≤x^ν} |A_d(x) − x/d| ≪_{ν,B} x(log x)^{−B}. The sum runs over all
  d ≤ x^ν.
- **(1.6)**: for every B > 0, P(x) := Σ_{n≤x} a_n μ(n) ≪_B x(log x)^{−B}.
- **(1.3) for k = 1**: S₁(x) := Σ_{n≤x} a_n Λ(n) ∼ x.

K. Ford [F, p. 3] asked whether, for each ν < 1, there are sequences satisfying R(ν) and (1.6) but failing (1.3). He
constructed such sequences for (1.3) with k ≥ 2 [F, Theorem 2]. He noted that those sequences do satisfy (1.3) for
k = 1, and wrote "We cannot as yet answer this question entirely".

The theorem below gives a single sequence that satisfies R(ν) for every ν < 1 at once and also satisfies (1.6), yet
contains essentially no primes.

## 2. Notation

- p always denotes a prime.
- λ is the Liouville function, μ the Möbius function.
- L(v) = Σ_{k≤v} λ(k), and M(v) = Σ_{k≤v} μ(k).
- For y ≥ 2, n is **y-rough** if every prime factor of n exceeds y. The number 1 is y-rough.
- V(y) = Π_{p≤y}(1 − 1/p).
- Φ(t,y) = #{n ≤ t : n y-rough}, Φ_λ(t,y) = Σ_{n≤t, n y-rough} λ(n), and Q(t,y) = #{n ≤ t : n squarefree and
  y-rough}.

**Construction.** For an integer j ≥ 1 put:

- X_j = 2^j, the block I_j = (X_j, 2X_j];
- L_j = log X_j and ℓ_j = log log X_j;
- y₁(j) = exp(L_j/ℓ_j²) and y₂(j) = exp(L_j^{2/3});
- α_j = V(y₁(j)) / (V(y₂(j)) − V(y₁(j))).

Fix j₀ so large that for j ≥ j₀ we have y₂(j) < y₁(j) and V(y₂(j)) ≥ 2V(y₁(j)). Then 0 < α_j ≤ 1. (Mertens gives
V(y) ≍ 1/log y, and log y₁/log y₂ = L_j^{1/3}/ℓ_j² → ∞.)

The sequence is:

- a_n = 1 for n ≤ X_{j₀};
- for n ∈ I_j with j ≥ j₀:

  a_n = 1 + λ(n)·( 1[n is y₁(j)-rough] − α_j·1[n is y₂(j)-rough but not y₁(j)-rough] ).

## 3. Theorem

**Theorem.** The sequence (a_n) satisfies:

(i) 0 ≤ a_n ≤ 2 for all n.

(ii) a_p = 0 for every prime p > X_{j₀}. Hence S₁(x) ≪ √x, and (1.3) fails for k = 1.

(iii) For every ν < 1 and every B > 0: Σ_{d≤x^ν} |A_d(x) − x/d| ≪_{ν,B} x(log x)^{−B}. That is, R(ν) holds for every
ν < 1.

(iv) For every B > 0: P(x) = Σ_{n≤x} a_nμ(n) ≪_B x(log x)^{−B}.

So R(ν) for each ν < 1, together with (1.6) and with 0 ≤ a_n ≤ 2, does not imply (1.3) for k = 1. This answers the
k = 1 case of Ford's question (in the normalisation A(x) = x, g(d) = 1/d).

## 4. Tools

**(FL) Fundamental lemma (dimension 1).** Let (b_m)_{m≤t} be non-negative, with Σ_{m≤t, d|m} b_m = Y/d + r_d.
Take 2 ≤ y and D ≥ y^{s₀}, and put s = log D/log y. Then

  Σ_{m≤t, m y-rough} b_m = Y·V(y)·(1 + O(e^{−s})) + O(Σ_{d≤D, d|P(y)} |r_d|).

Here s₀ and the implied constants are absolute, and P(y) = Π_{p≤y} p.

Sources:
- Friedlander–Iwaniec, *Opera de Cribro*, Lemma 6.3 / Cor. 6.10 (not opened in this round);
- Ford's sieve lecture notes (2023), Theorem 3.6(b), read. That theorem gives the stronger error
  e^{−s log s + O(s log log s)}.

The only multiplicative density used is g(d) = 1/d, for which every dimension-1 condition holds.

**(PNT)** L(v) ≪ v·exp(−c√log v) and M(v) ≪ v·exp(−c√log v) (de la Vallée Poussin).

**Lemma 1 (multiples).** Let d ≥ 1, t > 0 and y ≥ 2.
- If d is y-rough, then Σ_{n≤t, d|n, n y-rough} λ(n) = λ(d)·Φ_λ(t/d, y).
- Otherwise the sum is 0.

*Proof.* Write n = dm. Then n is y-rough iff d and m both are, and λ(dm) = λ(d)λ(m). ∎

(Lean: `sum_rough_multiples_of_rough`, `sum_rough_multiples_of_not_rough` in `Parity/TwoScale.lean`.)

**Lemma 2.** There are absolute constants s₁ and c > 0 such that the following holds whenever t ≥ 2 and 2 ≤ y with
s := log t/(2 log y) ≥ s₁:

(a) Φ(t,y) = t·V(y)·(1 + O(e^{−s})) + O(√t);

(b) Q(t,y) = Φ(t,y) + O(t/y);

(c) Φ_λ(t,y) ≪ t·e^{−s} + t·exp(−c√log t).

*Proof.*

(a) Apply (FL) to b_m = 1 with Y = t, so r_d = O(1), and with D = √t.

(b) A y-rough n ≤ t that is not squarefree is divisible by p² for some p > y. So the difference is at most
Σ_{p>y} t/p² ≪ t/y.

(c) Apply (FL) separately to b_m^± = (1 ± λ(m))/2. Both are non-negative.
- Their divisor sums are Σ_{m≤t, d|m} b_m^± = ⌊t/d⌋/2 ± λ(d)L(t/d)/2. So Y = t/2 and r_d = O(1) + O(|L(t/d)|).
- With D = √t and (PNT):
  Σ_{d≤√t} |r_d| ≪ √t + Σ_{d≤√t} (t/d)·exp(−c√log(t/d)) ≪ √t + t·log t·exp(−c√(½ log t)).
- Φ_λ is the difference of the two sifted sums. The main terms cancel, leaving
  Φ_λ(t,y) ≪ t·V(y)·e^{−s} + √t + t·log t·exp(−c√(½ log t)).
- Finally, V(y) ≤ 1, and √t together with the log t factor is absorbed by shrinking c. ∎

## 5. Proof of the theorem

Write R₁ = R₁(j) for the set of y₁(j)-rough integers and R₂ = R₂(j) for the set of y₂(j)-rough integers.
Since y₂ < y₁, R₁ ⊂ R₂. For n ∈ I_j, j ≥ j₀:

  a_n − 1 = λ(n)·(1_{R₁}(n) − α_j·1_{R₂∖R₁}(n)) = λ(n)·((1+α_j)·1_{R₁}(n) − α_j·1_{R₂}(n)).   (5.1)

**(i)** The two indicators in (5.1) are disjoint. So a_n ∈ {1, 1 ± 1, 1 ∓ α_j} ⊂ [0, 2], using 0 < α_j ≤ 1.

**(ii)** Let p ∈ I_j with j ≥ j₀. Then p > X_j > y₁(j), so p ∈ R₁, and λ(p) = −1. Hence a_p = 1 − 1 = 0. Therefore

  S₁(x) ≤ 2Σ_{p≤X_{j₀}} log p + 2Σ_{p^k≤x, k≥2} log p ≪ √x.

**(iii)** Fix 0 < ν < 1. For ν ≤ 0 the claim reduces to finitely many d. Put ε = (1 − ν)/2 and let x be large.

- *Splitting.* A_d(x) − x/d = (⌊x/d⌋ − x/d) + Σ_{n≤x, d|n} (a_n − 1).
  - The first bracket contributes at most x^ν in total.
  - In the second, the terms with n ≤ X_{j₀} vanish.
  - The rest splits into the block pieces E_{j,d} := Σ_{n∈I_j, n≤x, d|n} (a_n − 1), for j₀ ≤ j with X_j < x.
- *Small blocks* (2X_j ≤ x^{ν+ε}). By (i), Σ_{small j} |E_{j,d}| ≤ #{n ≤ x^{ν+ε} : d | n} ≤ x^{ν+ε}/d. Summed over
  d ≤ x^ν this is ≪ x^{ν+ε} log x = x^{1−ε} log x.
- *Large blocks* (2X_j > x^{ν+ε}). Put t_j = min(2X_j, x). By (5.1) and Lemma 1,

    E_{j,d} = λ(d)·[ (1+α_j)·1[d∈R₁]·(Φ_λ(t_j/d, y₁) − Φ_λ(X_j/d, y₁)) − α_j·1[d∈R₂]·(Φ_λ(t_j/d, y₂) − Φ_λ(X_j/d, y₂)) ],

  with y_i = y_i(j). So |E_{j,d}| ≤ 2·max |Φ_λ(T, y_i(j))|, the maximum over i ∈ {1, 2} and T ∈ {X_j/d, t_j/d}. Here:
  - T ≥ X_j/d > x^{ν+ε}/(2x^ν) = x^ε/2, and T ≤ x;
  - log y₁(j) = L_j/ℓ_j² ≤ log x/ℓ_j², and ℓ_j ≥ log log(x^{ν+ε}/2) = log log x + O_ν(1);
  - so s = log T/(2 log y₁(j)) ≥ (ε log x − 1)·ℓ_j²/(2 log x) ≥ (ε/3)·(log log x)² for large x;
  - for y₂(j) the same computation gives s ≥ (ε/3)·(log x)^{1/3}.

  So Lemma 2(c) applies, and

    |Φ_λ(T, y_i)| ≪ T·[ exp(−(ε/3)(log log x)²) + exp(−c√(ε log x/2)) ] ≪_{ν,B} T·(log x)^{−B−1}.

  Since T ≤ 2X_j/d, summing over the large blocks (Σ_j X_j ≤ x) and over d ≤ x^ν gives
  ≪ Σ_{d≤x^ν} (x/d)(log x)^{−B−1} ≪ x(log x)^{−B}.

**(iv)** P(x) = M(x) + Σ_{j₀≤j, X_j<x} Σ_{n∈I_j, n≤x} μ(n)(a_n − 1). Since μ(n)λ(n) = μ(n)², (5.1) gives the
following for each block, with t_j as above:

  Σ_{n∈I_j, n≤x} μ(n)(a_n − 1) = F_j(t_j) − F_j(X_j),  where F_j(t) := (1+α_j)·Q(t, y₁(j)) − α_j·Q(t, y₂(j)).

Take t ∈ [X_j, 2X_j] and write V_i = V(y_i(j)). Then s_i := log t/(2 log y_i(j)) ≥ ℓ_j²/2 for i = 1, and
s_i ≥ L_j^{1/3}/2 for i = 2. By Lemma 2(a),(b):

  F_j(t) = t·[(1+α_j)V₁ − α_jV₂] + O( (1+α_j)·t·V₁·e^{−ℓ_j²/2} + α_j·t·V₂·e^{−L_j^{1/3}/2} + √t + t/y₂(j) ).

By the choice of α_j, (1+α_j)V₁ − α_jV₂ = V₁ − α_j(V₂ − V₁) = 0. Also α_jV₂ = V₁V₂/(V₂ − V₁) ≤ 2V₁ ≤ 2. Hence

  |F_j(t)| ≪ X_j·( e^{−ℓ_j²/2} + e^{−L_j^{1/3}/2} + X_j^{−1/2} + exp(−L_j^{2/3}) ).

Now sum over the blocks with X_j < x:
- the blocks with X_j ≤ √x contribute ≪ √x;
- for the others, ℓ_j ≥ log log x − 1, and the bracket is ≪_B (log x)^{−B}.

Since Σ X_j ≤ x, the total is ≪_B x(log x)^{−B}. Finally M(x) ≪_B x(log x)^{−B} by (PNT). ∎

## 6. Remarks

1. **Where the parity defect hides.** The sequence gives up primes (a_p = 0) and keeps Möbius cancellation. It does
   this by placing a compensating bias on the integers whose least prime factor lies in (y₂, y₁] =
   (exp((log x)^{2/3}), x^{1/(log log x)²}], a range of size x^{o(1)}. On x^δ-rough integers, for a fixed δ > 0,
   the sequence is Selberg's example: for large n in such a set, n ∈ R₁ and a_n = 1 + λ(n). So the Möbius sum
   restricted to x^δ-rough integers is Σ (μ(n) + μ(n)²), exactly as for 1 + λ, and carries the full parity bias.

   This suggests a refined question: does R(ν) for all ν < 1, together with Möbius cancellation *on x^δ-rough
   integers for every fixed δ > 0*, force (1.3) for k = 1? (Not attempted here; heuristic.)
2. **k ≥ 2.** The sequence satisfies R(ν) for all ν < 1 simultaneously. So Bombieri's asymptotic sieve, as stated
   by Ford [F, p. 1], should give (1.3) for every k ≥ 2. If it does, the sequence separates exactly the case k = 1.
   This depends on the regularity conditions in Bombieri's theorem, which have not been checked here.
3. **Relation to known examples.** The ingredients are standard:
   - Selberg's example 1 + λ(n);
   - localising it to rough numbers, with the fundamental lemma for the Type I data (as in Ford–Maynard,
     arXiv:2407.14368, §6.3, there as a heuristic step).

   The two-scale compensation, which restores Möbius cancellation exactly at the level of the main terms, is the
   only new step.

## References

[F] K. Ford, *On Bombieri's asymptotic sieve*, Trans. Amer. Math. Soc. 357 (2005), 1663–1674; arXiv:math/0401215.
