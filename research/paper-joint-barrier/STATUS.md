# paper-joint-barrier — status

*A short research note, separate from the map paper (Reichardt, 9 Dec 2026: "this would best be a new paper, not the map
paper"). Origin: a construction proposed by an outside reader (Gemini) after reading the map paper. Dated entries,
append-only. Nobody outside the session has checked anything here.*

## The candidate statement

**Proposition (two-scale joint parity barrier; to be proved).** For x large let y₂ = exp((log x)^{2/3}),
y₁ = x^{1/(log log x)²}, and w(n) = 1 + λ(n)[P⁻(n) > y₁] − α_x λ(n)[y₂ < P⁻(n) ≤ y₁] with
α_x = Φ(x,y₁)/(Φ(x,y₂) − Φ(x,y₁)). Then (i) 0 ≤ w ≤ 2; (ii) w(p) = 0 for primes p > y₁; (iii) Σ_{n≤x} w(n)λ(n) = Σ_{n≤x} λ(n)
exactly; (iv) w = 1 on every integer with a prime factor ≤ y₂, and Σ|w − 1| ≪ x(log log x)²/log x; (v) for every fixed
θ < 1, A > 0: Σ_{d≤x^θ} |Σ_{n≤x, d|n}(w(n) − 1)| ≪_A x(log x)^{−A}. So sieve data to any level θ < 1, exact global sign
cancellation and bulk (small-prime-factor) information together cannot detect primes. Shifted-prime version: conditional
on a rough-shifted-prime Chowla hypothesis; it is broken by Murty–Vatwani's hypothesis on moduli q ∈ (y₂, y₁].

## Ledger

| item | status |
|---|---|
| (i), (ii), (iii) and the exact reduction of (v) to Φ_λ(u, y) = Σ_{m≤u, P⁻(m)>y} λ(m) | **Lean** (`TwoScale.lean`: `twoScale_bounds`, `twoScale_prime`, `twoScale_sign_sum`, `sum_rough_multiples_of_not_rough`, `sum_rough_multiples_of_rough`), standard axioms |
| decay of Φ_λ(u, y) in the needed ranges | analytic input; reference/proof sought (A26) |
| α_x asymptotics, (iv) | elementary (Buchstab / Φ(x,y) ~ x ω(s)/log y); to be written |
| shifted-prime version; Murty–Vatwani discrepancy on (y₂, y₁] | outside reader's computation; to be checked (A26) |
| numerics | impossible at computable x: y₂ < y₁ needs (log x)^{1/3} > (log log x)², i.e. log x in the tens of thousands |
| novelty | presumed folklore until A26 (rough-number Selberg examples are standard; the two-scale compensation may be new as packaging) |

## 2026-12-09 — created
