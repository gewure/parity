# The global shadow Σ_p μ(p+2) is not enough: an abstract twin analogue of Theorem A

*Exploration note, 2026-12-10. Written by the session agent (Claude) and read by nobody else. Proof on paper, sketch
level, to be refereed before it enters any document. Context: ROADMAP §2.37; paper-joint-barrier (frozen) Theorem A.*

## Claim

There is a non-negative sequence (a_n) with the following properties.
- **Sieve data.** It has the Type I data of the shifted primes {p + 2} at every level x^ν, ν < 1. Concretely,
  A_d(x) = g(d)·X + r_d with Σ_{d≤x^ν}|r_d| ≪_B X(log x)^{−B}, where g(d) = 1/φ(d) for odd squarefree d, g(d) = 0
  for even d, and X ≍ x. Up to the normalisation X = li(x) versus x, this is the local density of p + 2.
- **Global Möbius cancellation.** Σ_{n≤x} a_nμ(n) ≪_B X(log x)^{−B}. This is the analogue of Σ_{p≤x} μ(p+2) = o(π(x)).
- **No primes.** a_n = 0 for every sufficiently large prime n. In the model, "n prime" stands for "p + 2 prime".
- **Size.** a_n ≪ log log n.

So, by sieve-theoretic reasoning (Type I data at every level < 1, plus the global Möbius sum), the cancellation of
Σ_p μ(p + 2) does not imply twin primes. Murty–Vatwani need μ-twisted *equidistribution in progressions*, and the
threshold result (paper-joint-barrier §5) says that it must reach a fixed level x^α.

## Construction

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
    it is ≪ (x/[d,m])·exp(−c√log(x/[d,m])). Use this for m ≤ √x and the trivial bound for m > √x
    (Σ_{m>√x} h(m)x/m ≪ x^{1/2+ε}). Summing over d ≤ x^ν with Σ_m h(m)(d,m)/m ≪ τ(d)-type factors gives
    ≪ x·exp(−c′√log x).
  - Sums of b_nλ(n)1_R(n) over multiples of d:
    Σ_m h(m)·Σ_{[d,m]|n, n∈R} λ(n) = Σ_{m rough} h(m)·λ([d,m])·Φ_λ^{odd}(x/[d,m], y).
    Here Φ_λ^{odd} counts odd y-rough m′; for y ≥ 2 rough already means odd. So Lemma 2(c) of the Ford paper applies,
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
    N_R(T; m) = T·V(y)·c_y·Π_{p|m} p/(p+1)·(1 + O(e^{−σ})) + O(T/y + √T),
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
