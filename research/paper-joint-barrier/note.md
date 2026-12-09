# Global Möbius cancellation does not break parity; Möbius cancellation at level x^α does

**SUPERSEDED by `main.tex` (revision 4, 2026-12-09)**, which applies the second adversarial reading
(`research/reviews/2026-12-09-joint-barrier-note-s6-adversarial-5735b5b.md`, erratum B32). This file is kept as the
record of revisions 1–3. Do not cite it. In particular, its §6.2 credit paragraph quotes a false equivalence, and its
§6.3 overstates the threshold.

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

## 6. Möbius cancellation in progressions: a threshold

After his question, Ford [F, pp. 3–4] proposes a stronger hypothesis, attributed to Hooley, that the parity bias should
be small in arithmetic progressions on average. We use it in the following form, with absolute values inside, for a
level D = D(x) and an error bound η(x):

  **H(D, η)**: Σ_{d≤D} | Σ_{n≤x, d|n} μ(n) a_n | ≤ η(x) for all large x.

(In the text extraction of [F] the absolute values are not visible. The reading with absolute values is the one under
which Ford's later remark about his Theorem 1 sequences is contested in the unrefereed text [A]. Here everything is
stated for the version with absolute values, which is the stronger one. For d = 1, H includes (1.6).)

The sequence of §2 fails H(D, ·) already at D = 2. The multiples of 2 are all non-rough, so for d = 2 the inner sum
is ≈ −β(6/π²)x/3, which is ≍ x(log log x)²/log x. The next two results locate the threshold.

### 6.1 Theorem A′: no primes even with Hooley's condition up to x^{1/(6 (log log x)²)}

Modify §2 by adding a second scale. For j ≥ j₀ put:
- y₁(j) = X_j^{1/ℓ_j²} and y₂(j) = X_j^{1/(3ℓ_j²)};
- α_j = V(y₁)/(V(y₂) − V(y₁)).

On I_j, set

  a′_n = 1 + λ(n)·( 1[n is y₁-rough] − α_j·1[n is y₂-rough but not y₁-rough] ),

and a′_n = 1 for n ≤ X_{j₀}. By Mertens, V(y₂)/V(y₁) → 3. Choose j₀ so that this ratio is ≥ 2, which gives
0 < α_j ≤ 1.

**Theorem A′.** (a′_n) satisfies (i)–(iv) of §3, and also H(D, x(log x)^{−B}) for every B, with
D(x) = x^{1/(6(log log x)²)}.

*Proof.*

(i), (ii): as in §5. The two indicators are disjoint, and a′_p = 0 for p > X_{j₀}.

(iii): as in §5, with (5.1) replaced by a′_n − 1 = λ(n)((1+α_j)1_{R₁} − α_j 1_{R₂}). Lemma 1 applies to both R₁ and
R₂. For y₂, Lemma 2(c) needs σ = log T/(2 log y₂(j)) ≥ (ε/3)·3(log log x)², which is even larger than in §5.

(iv): as in §5, with F_j(t) = (1+α_j)Q(t,y₁) − α_jQ(t,y₂). Its main term is t[(1+α_j)V₁ − α_jV₂] = 0. The errors are
≪ t(e^{−σ₁} + α_jV₂e^{−σ₂}) + √t + t/y₂, and these are ≪_B X_j(log x)^{−B} for X_j > √x. This is revision 1's
computation.

Hooley's condition. Let 1 < d ≤ D, and let q ≤ d be a prime factor of d.
- Take a block with X_j > √x. Then ℓ_j ≤ log log x, so y₂(j) = X_j^{1/(3ℓ_j²)} > x^{1/(6(log log x)²)} = D ≥ q.
- Every multiple n of d is therefore not y₂(j)-rough. Since the two indicators vanish, a′_n = 1 on every multiple of d
  in every such block.
- Hence Σ_{n≤x, d|n} μ(n)a′_n = Σ_{n≤x, d|n} μ(n) + O(#{n ≤ √x : d | n}).
- The first sum is μ(d)·Σ_{m≤x/d, (m,d)=1} μ(m). Use the identity Σ_{(m,d)=1} μ(m)m^{−s} = ζ(s)^{−1}·Σ_{k|d^∞} k^{−s}
  and split at k = √(x/d). Then (PNT) and Rankin's trick give ≪ (x/d)·exp(−c√log x)·(log log 3d) + (x/d)^{3/4}·e^{O(ω(d))}.
- Summing over d ≤ D ≤ x^{o(1)}, and adding the O(√x log x) from the small blocks, gives ≪_B x(log x)^{−B}.

For d = 1 the claim is (iv). ∎

### 6.2 Proposition B: Hooley's condition at a fixed level x^α forces primes (Bombieri regime)

**Proposition B.** Let 0 ≤ a_n ≤ 2 satisfy:
- Σ_{n≤x} a_n ∼ x;
- R(ν) for every ν < 1 (A(x) = x, g(d) = 1/d);
- for some fixed α > 0, H(x^α, η) with η(x) = o(x/log x).

Then S₁(x) ∼ x.

*Proof.*

*Step 1 (Bombieri's parametrisation).* Bombieri's asymptotic sieve applies under these hypotheses. We use it in the
form written out by Tao [T, §2, after Theorem 1], whose axioms (i)–(iv) hold here with C = 1, g ≡ 1. Define δ_x by
S₁(x) = (δ_x + o(1))x. Then for each fixed r ≥ 1 and each continuous g_r compactly supported in the interior of the
simplex Δ_r,

  Σ_{n=p₁⋯p_r≤x} a_n g_r(log p₁/log n, …) = (c_r(δ_x)·∫_{Δ_r} g_r + o(1))·x/log x,

where c_r = δ_x for r odd and c_r = 2 − δ_x for r even. For the sequence a_n ≡ 1 the same holds with c_r = 1.

*Step 2 (from H to Möbius on rough numbers).* Let s ≥ s₀ be fixed, put y = x^{α/s}, and let λ^±_e (e | P(y),
e ≤ x^α) be the dimension-1 fundamental-lemma weights at level x^α. Write S^±(n) = Σ_{e|(n,P(y))} λ^±_e, so that
S^− ≤ 1_{(n,P(y))=1} ≤ S^+. Since a_n ≥ 0 and |μ| ≤ 1,

  | Σ_{n≤x, y-rough} μ(n)a_n − Σ_e λ^+_e Σ_{n≤x, e|n} μ(n)a_n | ≤ Σ_n a_n(S^+(n) − S^−(n)).

By R(α) and (FL), the right-hand side is x(V^+ − V^−) + o(x/log x) ≪ x·V(y)·e^{−s} + o(x/log x). Since |λ^+_e| ≤ 1,
the subtracted term is at most η(x). Hence

  Σ_{n≤x, y-rough} μ(n)a_n ≪ x·(s/(α log x))·e^{−s} + o(x/log x).   (6.1)

The sequence a_n ≡ 1 satisfies the hypotheses: its H-sum is ≪ x exp(−c√log x), by the computation in 6.1. So (6.1)
also holds for a_n ≡ 1.

*Step 3.* Put u = s/α. Up to O(x/y) from non-squarefree n, the y-rough n ≤ x are the products p₁⋯p_r with r < u and
all p_i > x^{1/u}, and μ(n) = (−1)^r. Apply Step 1 to a and to 1, sandwiching the indicator of {all p_i > x^{1/u}}
between continuous functions (legitimate because a_n ≥ 0 and 1 ≥ 0). The contribution of n ≤ x^{1−η′} is
O(x^{1−η′}). Then

  Σ_{n≤x, y-rough} μ(n)(a_n − 1) = Σ_{r<u} (−1)^r (c_r(δ_x) − 1)·I_r(u)·x/log x + o_u(x/log x)
                                 = (1 − δ_x)·Θ(u)·x/log x + o_u(x/log x),

where I_r(u) = ∫_{Δ_r ∩ {t_i > 1/u}} and Θ(u) = Σ_r I_r(u) ≍ u. Here (−1)^r(c_r − 1) = 1 − δ_x for every r.

Combining this with (6.1) for a and for 1 gives |1 − δ_x|·u ≪ u·e^{−αu} + o_u(1). Let x → ∞ and then u → ∞:
δ_x → 1, that is, S₁(x) ∼ x. ∎

**Status and credit.** Step 1 is Bombieri's theorem, which has been read here only in Tao's exposition [T]. Steps 2 and
3 are a routine transfer, and the mechanism is that of Murty–Vatwani [MV, p. 646]: under full EH, a Möbius-twisted
equidistribution hypothesis at level x^ε reduces the twin prime asymptotic to one global sum. Tao [T] states the
equivalence "S₁ asymptotic ⟺ Σ μ1_R(n)a_n = o(x/log x)" for x^α-rough R. **Proposition B is presented as a
consequence of known results, not as new.** The sandwich step in Step 3 is sketched, not written out.

### 6.3 The threshold

With R(ν) for all ν < 1 and 0 ≤ a_n ≤ 2:

| Möbius information | primes forced? |
|---|---|
| global only, (1.6) | **no** (Theorem, §3) |
| in progressions 0 mod d, d ≤ x^{1/(6(log log x)²)} | **no** (Theorem A′) |
| in progressions 0 mod d, d ≤ x^α, any fixed α > 0, error o(x/log x) | **yes** (Proposition B) |

The parity information has to reach moduli of size x^α. Below x^{o(1)} it is invisible. The window between
x^{1/(log log x)^{2}} and x^{α} is not settled here. The construction of A′ can be pushed toward
x^{c log log log x/log log x} using the stronger fundamental-lemma error. Proposition B needs a fixed α because
Bombieri's parametrisation is for a bounded number of prime factors.

For the twin problem (a_n = Λ(n − 2)), the "yes" row is Murty–Vatwani's hypothesis and needs full EH. The "no" rows
say that Möbius information on shifted primes that is global, or confined to moduli x^{o(1)}, cannot be enough by
sieve-theoretic reasoning alone, even together with level 1 − ε.

## 7. Remarks

1. **Where the parity defect sits.** In §2 the compensation lives on integers with a prime factor ≤ y_j. In A′ it is
   pushed up to integers with least prime factor in (y₂, y₁], which is what makes it invisible to moduli below y₂.
   Revision 2 of this note called the second scale unnecessary. That is true for §3. It is exactly what buys
   Theorem A′. A "refined question" in revision 2 (Möbius cancellation on x^δ-rough integers) was ill-posed: for
   δ > 1/2 the x^δ-rough integers up to x are 1 and the primes, so the condition restates S₁(x) ∼ x. It is replaced by
   §6.
2. **What is new.** The ingredients are standard: Selberg's example, rough localisation with the fundamental lemma
   (Ford–Maynard, arXiv:2407.14368, §6.3, as a heuristic step), and Bombieri's parametrisation.
   - The compensation by −βλ(n) on non-rough integers answers Ford's k = 1 question.
   - Its two-scale version gives the lower side of the threshold in §6.3.
   - Both steps are elementary once seen.

## Formalisation

The exact identities behind (i), (ii), (5.1) and the Möbius block identity are proved in Lean 4 / Mathlib in
`research/lean/Parity/Parity/TwoScale.lean`. The one-scale weight here is `twoScale y 0 β`, because every n ≥ 1 is
0-rough. The relevant results are `twoScale_bounds`, `twoScale_prime`, `twoScale_moebius_sum`,
`moebius_mul_liouville`, `twoScale_eq_one_of_small_prime_dvd` (the Hooley step of Theorem A′) and the two `sum_rough_multiples_*`. The analytic inputs (FL) and (PNT) are not formalised.

## References

[A] W. Aquila, *Hooley's twisted cancellation below level 4/15 does not force primes*, hexagonmath.org (2026); unrefereed.
[F] K. Ford, *On Bombieri's asymptotic sieve*, Trans. Amer. Math. Soc. 357 (2005), 1663–1674; arXiv:math/0401215.
[MV] M. R. Murty, A. Vatwani, *Twin primes and the parity problem*, J. Number Theory 180 (2017), 643–659.
[T] T. Tao, *Notes on the Bombieri asymptotic sieve*, blog post, 17 July 2016.
