# The global shadow Σ_p μ(p+2) is not enough: an abstract twin analogue of Theorem A

*Exploration note, 2026-12-10, revision 2. Written by the session agent (Claude). The proof is on paper and is a direct
transfer of Theorem A of the companion paper. Read by one fresh AI referee
(`reviews/2026-12-10-twin-shadow-adversarial-aa755fb.md`), whose findings are applied here. Context: ROADMAP §2.37; paper-joint-barrier (frozen) Theorem A.*

## Claim

There is a non-negative sequence (a_n) with the following properties.
- **Sieve data.** It has the Type I data of the shifted primes {p + 2} at every level x^ν, ν < 1. Concretely,
  A_d(x) = g(d)·X + r_d with Σ_{d≤x^ν}|r_d| ≪_B X(log x)^{−B}, where g(d) = 1/φ(d) for odd squarefree d, g(d) = 0
  for even d (all odd d, not only squarefree ones), and X = x/(2C₂) with C₂ the twin prime constant. This is the
  Type I data that the Elliott–Halberstam conjecture *predicts* for the log-weighted sequence Λ(n − 2) (not known
  for it). With this normalisation b_n is a pseudo-twin model: Bombieri's prediction for its prime sum is x.
- **Global Möbius cancellation.** Σ_{n≤x} a_nμ(n) ≪_B X(log x)^{−B}. In the model this is a strong form of Σ_{p≤x} μ(p+2)log p = o(x), with a power-of-log saving. It is stronger than
  that global statement, so the claim applies a fortiori to it.
- **No primes.** a_n = 0 for every sufficiently large prime n. In the model, "n prime" stands for "p + 2 prime".
- **Size.** a_n ≪ log log n.

So, by sieve-theoretic reasoning (Type I data at every level < 1, plus the global Möbius sum), the cancellation of
Σ_p μ(p + 2) does not imply twin primes. Murty–Vatwani need μ-twisted *equidistribution in progressions*, and the
companion paper (for g = 1/d and bounded sequences only) shows that level x^α suffices, that x^{1/(7 log log x)}
does not, and that no fixed threshold is known. The twin versions of those statements are not proved. Note also that
Murty–Vatwani's twisted hypothesis is over residue classes of the prime, as recorded in A7, and may be stronger than
the 0 mod d form. Their Thm 1.1 has not been read in the original here (the PDF link is dead).

## Construction

Start: a_n = b_n for n ≤ X_{j₀}, with j₀ as in Theorem A (ℓ_j > 1, β_j ≤ 1, ℓ_j² ≥ 2σ₀).

1. **Model of the local densities.** Let h be multiplicative, supported on odd squarefree m, with h(p) = 1/(p − 2) for
   p ≥ 3; so h(3) = 1. Put b_n = Σ_{m|n} h(m) for odd n, and b_n = 0 for even n.
   - Then 0 ≤ b_n ≪ Π_{p|n}(1 + 1/(p−2)) ≪ log log n.
   - Σ_{n≤x, d|n} b_n = Σ_m h(m)·#{n ≤ x odd : [d,m] | n}. For odd squarefree d its main term is
     (x/2)·Σ_m h(m)/[d,m] = (x/2d)·Σ_m h(m)(d,m)/m.
   - By multiplicativity this equals (x/2)·C·g(d), with C = Σ_m h(m)/m and, for each p | d,
     g(p) = (1/p)(1 + h(p))/(1 + h(p)/p) = 1/(p − 1). Check: (1 + 1/(p−2))/(1 + 1/(p(p−2))) = p(p−1)/((p−1)²) = p/(p−1).
   - The error is Σ_m h(m)·O(1) restricted to m ≤ x, which is ≪ Σ_{m≤x} h(m) ≪ log x per d. Summed over d ≤ x^ν this
     is ≪ x^ν log x. For m > x there are no multiples.
2. **Rough Selberg piece with compensation.** As in Theorem A, take blocks I_j, y_j = X_j^{1/ℓ_j²} and R = the y_j-rough
   integers. On I_j put

     a_n = b_n·(1 + λ(n)(1_R(n) − β_j·1_{R^c}(n))),   β_j = D_R(y_j)/(D_tot − D_R(y_j)) (densities defined below),

   Then 0 ≤ a_n ≤ 2b_n once β_j ≤ 1. At a
   prime n > y_j: λ(n) = −1 and n ∈ R, so a_n = 0.

## Proof sketch

- **Type I.** a_n − b_n = b_nλ(n)((1+β)1_R − β). Two kinds of sums appear.
  - Sums of b_nλ(n) over multiples of d:
    Σ_{n≤x, d|n} b_nλ(n) = Σ_m h(m)·Σ_{n≤x odd, [d,m]|n} λ(n).
    For odd [d,m], the inner sum is λ([d,m])·(L(x/[d,m]) − L(x/(2[d,m]))·λ(2)), by splitting off the even n. By (PNT)
    it is ≪ (x/[d,m])·exp(−c√log(x/[d,m])). Use this for m ≤ x^{(1−ν)/4}, where x/[d,m] ≥ x^{(1−ν)/4}. Bound the tail m > x^{(1−ν)/4} trivially: its contribution
    to Σ_{d≤x^ν} is ≪ x·Σ_{m>x^{(1−ν)/4}} h(m)τ(m)/m·log x, which is ≪ x^{1−c(ν)} because Σ h(m)τ(m)m^{−1+δ} < ∞ for
    small δ (this replaces the cut at √x, which fails for ν ≥ 1/2 and in the lower blocks). Summing over d ≤ x^ν with Σ_m h(m)(d,m)/m ≪ τ(d)-type factors gives
    ≪ x·exp(−c′√log x).
  - Sums of b_nλ(n)1_R(n) over multiples of d:
    Σ_m h(m)·Σ_{[d,m]|n, n∈R} λ(n) = Σ_{m rough} h(m)·λ([d,m])·Φ_λ^{odd}(x/[d,m], y).
    Here Φ_λ^{odd} counts odd y-rough m′; for y ≥ 2 rough already means odd. With the same cut m ≤ x^{(1−ν)/4} the argument T = x/[d,m] is ≥ x^{(1−ν)/4}, so Lemma 2(c) of the Ford paper applies,
    unchanged.
- **Möbius sum.** μ(n)a_n = μ(n)b_n + μ(n)²b_n·((1+β)1_R − β).
  - *Unweighted part.* Σ_{n≤x} μ(n)b_n = Σ_m h(m)·Σ_{n≤x odd, m|n} μ(n). For each m (odd) this is
    μ(m)·Σ_{k≤x/m, (k,2m)=1} μ(k). It is ≪ (x/m)·exp(−c√log(x/m))·log log m for m ≤ √x, by the Dirichlet-series
    identity Σ_{(k,q)=1} μ(k)k^{−s} = ζ(s)^{−1}Σ_{j|q^∞} j^{−s} and Rankin, as in Theorem A′. The m > √x part is
    trivially ≪ x^{1/2+ε}. So the total is ≪ x·exp(−c′√log x).
  - *Weighted counts.* For squarefree odd n we have b_n = Σ_{m|n} h(m) = Π_{p|n}(1 + h(p)). Hence, for S ∈ {R, all},
    Q_b(S; t) := Σ_{n≤t, n∈S, μ(n)²=1, n odd} b_n = Σ_{m∈S} h(m)·N_S(t/m; m),
    where N_S(T; m) counts squarefree odd k ≤ T in S with (k, m) = 1. For S = R, the fundamental lemma (sifting by the
    primes ≤ y, at level √T) and the standard squarefree correction give
    N_R(T; m) = T·V(y)·c_y·Π_{p|m} p/(p+1)·(1 + O(e^{−σ})) + O(T ℓ²/y + √T),
    with c_y = Π_{p>y}(1 − p^{−2}) and σ = log T/(2 log y). For m ≤ √t, T = t/m ≥ √t keeps σ ≥ ℓ²/4. The terms
    m > √t contribute ≪ t^{1/2+ε}. So
    Q_b(R; t) = t·D_R(y)·(1 + O(e^{−ℓ²/4})) + O(t/y + t^{1/2+ε}),
    with D_R(y) = V(y)·c_y·Σ_{m∈R} h(m)Π_{p|m}(1/(p+1)) = V(y)(1 + O(1/y)).
    Likewise Q_b(all; t) = t·D_tot + O(t^{1/2+ε}), with a constant D_tot > 0.
  - *Choice of β.* Put β_j = D_R(y_j)/(D_tot − D_R(y_j)). This depends only on y_j, not on the position inside the
    block, and β_j ≤ 1 for large j. Then (1+β)Q_b(R; t) − βQ_b(all; t) = t·[(1+β)D_R − βD_tot] + small = small, as in
    Theorem A(iv). The blocks are summed as there.

So the Möbius sum is ≪_B x(log x)^{−B}. The proof is now at the level of Theorem A's proof. It still needs a fresh
reader.

## Status and questions

- **Status.** Proof written at the level of the Ford paper's proofs (2026-12-10). Not read by anyone else.
- **Is it known?** The twin analogue is the natural corollary of Ford's question for the twin sequence. Murty–Vatwani
  Thm 1.1(a) gives "EH + EH_μ ⇒ (twins ⇔ global sum small)". The statement here says that EH_μ cannot be dropped in
  favour of the global sum, by sieve reasoning alone. Not found in the sources read so far (A7, A26–A28); not searched
  specifically.
- **For the map.** The map currently says the "simplest shadow" of Murty–Vatwani's hypothesis is the cancellation of
  Σ_{p≤x} μ(p+2). This note would sharpen that: the shadow is necessary for the route, not sufficient.

## Addendum (2026-12-10): the λ-version, and both at once

**λ-version.** Choose β from λ-densities instead of μ-densities. Since λ(n)² = 1 for every n,

  Σ_{n∈I_j} λ(n)(a_n − b_n) = (1+β)·B(R; ·) − β·B(all; ·),

where B(S; t) = Σ_{n≤t, n∈S, n odd} b_n now runs over *all* odd n, squarefree or not. As before,
- B(R; t) = t·E_R(y) + small, with E_R(y) = V(y)·(1 + O(1/y))·Σ_{m∈R} h(m)/m-type factor (no squarefree restriction);
- B(all; t) = t·E_tot + O(t^{1/2+ε}).

With β = E_R/(E_tot − E_R) the main terms cancel. The unweighted part Σ b_nλ(n) is small, by the Type I computation
with d = 1. So the sequence has Σ a_nλ(n) ≪ x(log x)^{−B}, the model form of K1 (Σ_p λ(p+2) = o(π(x))). It keeps the
Type I data and a_p = 0. Hence **K1 alone, even with EH-level Type I data, does not give twins by sieve reasoning.**

**Both sums at once.** To cancel the μ-sum and the λ-sum together, use two compensation parameters on two disjoint
non-rough pieces. For example, put β₁ on the n with P⁻(n) ≤ y′ and β₂ on the n with y′ < P⁻(n) ≤ y. This gives two
linear equations in (β₁, β₂). Their matrix is the 2 × 2 matrix of μ²-weighted and unweighted b-densities of the two
pieces. It is non-singular when the squarefree proportions of the two pieces differ, which holds for fixed small y′
(e.g. y′ = 3, where P⁻(n) ≤ 3 forces 3 | n since n is odd). Bounds 0 ≤ a_n ≤ 2b_n need |β_i| ≤ 1. **Status:** sketch;
the sizes of β₁, β₂ are not checked.

Status of the addendum: the λ-version is a one-line change of the proof above (a level as the main note). The
"both at once" paragraph is a sketch. Neither has been read by anyone else.
