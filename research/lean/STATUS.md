# Lean — status

*Dated entries at the bottom, append-only. The tables are kept current.*

Project `research/lean/Parity`. Lean `v4.35.0-rc3`, Mathlib `v4.35.0-rc3` (same packages as ulamnd).

Status values: PROVED (no `sorry`, standard axioms) / PROVED UNDER `hyp_*` (named) / IN PROGRESS / TODO.
The last column stays "pending" until a reader other than the formaliser has done the check
(`prompts/08-lean-statement-check.md`).

## Theorems

| informal statement | Lean name | file | status | statement checked |
|---|---|---|---|---|
| The conjecture ⟺ beyond every N there is a twin pair | `twinPrimeConjecture_iff_forall_exists` | `Statement.lean` | PROVED | faithful (fresh model reader, 7 Dec; `reviews/2026-12-07-lean-statement-check-pre-a1223cf.md`) |
| The twin count is monotone in N | `twinCount_mono` | `Statement.lean` | PROVED | faithful (fresh model reader, 7 Dec; `reviews/2026-12-07-lean-statement-check-pre-a1223cf.md`) |
| The conjecture ⟺ the twin count is unbounded | `twinPrimeConjecture_iff_countUnbounded` | `Statement.lean` | PROVED | faithful (fresh model reader, 7 Dec; `reviews/2026-12-07-lean-statement-check-pre-a1223cf.md`) |
| The (1,1) cell of the joint Ω-spectrum of (n, n+2) is exactly the twin count | `jointCount_one_one` | `Spectrum.lean` | PROVED | faithful (fresh model reader, 7 Dec; `reviews/2026-12-07-lean-statement-check-pre-a1223cf.md`) |
| G_N(1, 1) = N | `jointGen_one_one` | `Spectrum.lean` | PROVED | faithful (fresh model reader, 7 Dec; `reviews/2026-12-07-lean-statement-check-pre-a1223cf.md`) |
| G_N(−1, −1) = Σ λ(n)λ(n+2) | `jointGen_neg_one` | `Spectrum.lean` | PROVED | faithful (fresh model reader, 7 Dec; `reviews/2026-12-07-lean-statement-check-pre-a1223cf.md`) |
| (1 + λ(n)) z^Ω(n) = z^Ω(n) + (−z)^Ω(n) for n ≠ 0, any commutative ring | `selberg_weight_mul_pow` | `Spectrum.lean` | PROVED | faithful (fresh model reader, 7 Dec; `reviews/2026-12-07-lean-statement-check-pre-a1223cf.md`) |
| Σ (1 + λ(n)) z^Ω(n) = gen(z) + gen(−z): Selberg's ambiguity is the reflection z ↦ −z | `selbergGen_eq` | `Spectrum.lean` | PROVED | faithful (fresh model reader, 7 Dec; `reviews/2026-12-07-lean-statement-check-pre-a1223cf.md`) |
| 1 + λ(p) = 0 for p prime | `selberg_weight_prime` | `Spectrum.lean` | PROVED | faithful (fresh model reader, 7 Dec; `reviews/2026-12-07-lean-statement-check-pre-a1223cf.md`) |
| 1 + λ(n) ≥ 0 | `selberg_weight_nonneg` | `Spectrum.lean` | PROVED | faithful (fresh model reader, 7 Dec; `reviews/2026-12-07-lean-statement-check-pre-a1223cf.md`) |
| #{n ≤ N : Ω(n) = 1} = #{primes ≤ N} (the z¹ coefficient of gen is π(N)) | `gen_coeff_one` | `Spectrum.lean` | PROVED | faithful (fresh model reader, 7 Dec; `reviews/2026-12-07-lean-statement-check-pre-a1223cf.md`) |
| Σ_{n ≤ N, Ω(n) = 1} (1 + λ(n)) = 0 (the z¹ coefficient of Selberg's transform is 0) | `selberg_coeff_one` | `Spectrum.lean` | PROVED | faithful (fresh model reader, 7 Dec; `reviews/2026-12-07-lean-statement-check-pre-a1223cf.md`) |
| Re z = 0 ⟹ gen_N(−z) = conj gen_N(z) | `gen_neg_eq_conj_of_re_eq_zero` | `Spectrum.lean` | PROVED | faithful (fresh model reader, 7 Dec; `reviews/2026-12-07-lean-statement-check-pre-a1223cf.md`) |
| Re z = 0 ⟹ ‖gen_N(−z)‖ = ‖gen_N(z)‖ (P1(a)) | `norm_gen_neg_of_re_eq_zero` | `Spectrum.lean` | PROVED | faithful (fresh model reader, 7 Dec; `reviews/2026-12-07-lean-statement-check-pre-a1223cf.md`) |
| Re z = 0 ⟹ ‖selbergGen_N(z) − gen_N(z)‖ = ‖gen_N(z)‖ | `norm_selbergGen_sub_of_re_eq_zero` | `Spectrum.lean` | PROVED | faithful (fresh model reader, 7 Dec; `reviews/2026-12-07-lean-statement-check-pre-a1223cf.md`) |
| for n ≠ 0: (1 − λ(n)λ(n+2)) z^Ω(n) w^Ω(n+2) = z^Ω w^Ω' − (−z)^Ω (−w)^Ω': the gap-2 weight is the joint reflection | `gap2_weight_mul_pow` | `Spectrum.lean` | PROVED | faithful; STATUS row lacked n ≠ 0 (fixed) |
| 1 − λ(p)λ(p+2) = 0 for twin pairs | `gap2_weight_twin` | `Spectrum.lean` | PROVED | faithful (fresh model reader, 7 Dec; `reviews/2026-12-07-lean-statement-check-pre-a1223cf.md`) |
| Re z = Re w = 0 ⟹ G_N(−z, −w) = conj G_N(z, w) | `jointGen_neg_eq_conj` | `Spectrum.lean` | PROVED | faithful (fresh model reader, 7 Dec; `reviews/2026-12-07-lean-statement-check-pre-a1223cf.md`) |
| Re z = Re w = 0 ⟹ ‖G_N(−z, −w)‖ = ‖G_N(z, w)‖ | `norm_jointGen_neg_of_re_eq_zero` | `Spectrum.lean` | PROVED | faithful (fresh model reader, 7 Dec; `reviews/2026-12-07-lean-statement-check-pre-a1223cf.md`) |
| the (2,0) and (0,2) cells of the joint spectrum are empty | `jointCount_two_zero`, `jointCount_zero_two` | `Spectrum.lean` | PROVED | faithful (fresh model reader, 7 Dec; `reviews/2026-12-07-lean-statement-check-pre-a1223cf.md`) |
| [z²] G_N(z, −z) = −(twin count) (boundary-line identity, §2.9) | `boundary_coeff_two` | `Spectrum.lean` | PROVED | faithful (fresh model reader, 7 Dec; `reviews/2026-12-07-lean-statement-check-pre-a1223cf.md`) |
| a prime q > 2N has FI weight 0 (twins with p+2 > 2N contribute nothing to (B); those with p+2 ∈ (N,2N] contribute ≈ −1 each) | `fiWeight_prime` | `FIConditions.lean` | PROVED | faithful; gloss corrected; hypothesis 1 ≤ N unnecessary |
| **P1(b)**: under Selberg–Delange, with ‖c(z)‖ ≥ c > 0 and ‖c(−z)‖ ≤ C on K ⊂ {Re z ≥ σ₀ > 0, ‖z‖ ≤ R < 2}: ∀ε ∃x₀ ∀x ≥ x₀ ∀z ∈ K, ‖gen x (−z)‖ ≤ ε‖gen x z‖ | `selberg_ambiguity_negligible` | `HalfPlane.lean` | PROVED UNDER `hyp_selbergDelange` + explicit bounds on `sdConst` | faithful (fresh model reader, 7 Dec; `reviews/2026-12-07-lean-statement-check-pre-a1223cf.md`) |
| **P1(c)**: the same on {Re z ≤ −σ₀}, roles exchanged | `selberg_ambiguity_dominant` | `HalfPlane.lean` | PROVED UNDER `hyp_selbergDelange` + explicit bounds | faithful (fresh model reader, 7 Dec; `reviews/2026-12-07-lean-statement-check-pre-a1223cf.md`) |
| on compact K with Re z ≥ σ₀ > 0: ‖1/Γ(z)‖ ≥ g > 0 and ‖1/Γ(−z)‖ ≤ G | `invGamma_bounds` | `HalfPlane.lean` | PROVED | pending |
| P1(b) for compact K with only the Euler product H(z) as hypothesis (lower bound at z, upper at −z) | `selberg_ambiguity_negligible_of_eulerH` | `HalfPlane.lean` | PROVED UNDER `hyp_selbergDelange` + bounds on `eulerH` | pending |
| **Barrier, primes** (superseded): no Type-I-invariant property decides unbounded prime mass of nonnegative sequences | `parity_barrier_primes` | `Barrier.lean` | PROVED, but TRIVIALLY TRUE (sparse weights; hypothesis idle) — statement check 2026-12-08, B28 | MISMATCH |
| **Barrier, primes (dense)**: no Type-I-invariant property decides, for 0 ≤ a ≤ 2, prime mass ≫ x/log x | `parity_barrier_primes_dense` | `BarrierDense.lean` | PROVED UNDER `1/2 ≤ θ`, `hyp_liouville_typeI`, `hyp_chebyshev` (known theorems) | checked 2026-12-08: MATCHES WITH CAVEAT (λ idle below θ = 1/2, hence the bound; necessity not proved) |
| **Barrier, twins** (superseded) | `parity_barrier_twins`, `twin_detector_refutes` | `Barrier.lean` | PROVED, but trivially true; `hyp_chowla_typeI` false for θ ≥ 1/2 (separate moduli) — B28 | MISMATCH |
| **Barrier, twins (dense)**: under binary Chowla in progressions (d₁d₂ ≤ x^θ) and twin density ≫ x/log²x, no pair-Type-I-invariant property decides twin mass ≫ x/log²x for 0 ≤ a ≤ 2 | `parity_barrier_twins_dense`, `twin_detector_refutes_dense` | `BarrierDense.lean` | PROVED UNDER `1/2 ≤ θ`, `hyp_chowla_typeI'`, `hyp_twinsDense` (open) | checked 2026-12-08: MATCHES WITH CAVEAT (below θ = 1/2 the Chowla hypothesis is idle, hence the θ bound; necessity for 1/2 ≤ θ < 1 not proved) |
| gap-2 transform: gap2Gen = G(z,w) − G(−z,−w), odd under (z,w) ↦ (−z,−w) | `gap2Gen_eq`, `gap2Gen_odd'` | `BarrierDense.lean` | PROVED | pending (the earlier `gap2Gen_odd` is a tautology, B28) |
| selbergGen even | `selbergGen_even` | `Spectrum.lean` | PROVED | checked 2026-12-08 (MATCHES) |
| λ on multiples of d: Σ_{n ≤ x, d ∣ n} λ(n) = λ(d)·Σ_{m ≤ x/d} λ(m) (paper §1 box) | `sum_liouville_multiples` | `Multiples.lean` | PROVED (no hypotheses) | fresh AI reader 2026-12-09 (reviews/2026-12-09-lean-statement-check-pending-871fb91.md): SAME / SAME WITH NOTES; not a human check |
| K0 ∨ K0′ (TRIVIAL: infinitely many primes, λ(p+2) = ±1; B37) — and Chen's content: Ω(p+2) = 1 i.o. or Ω(p+2) = 2 i.o. under `hyp_chen` | `K0_or_K0'`, `chen_imp_prime_or_semiprime` (old `chen_imp_K0_or_K0'` kept, marked) | `Cracks.lean` | PROVED (no hypotheses / under `hyp_chen`) | pending (new statements) |
| ladder of cracks: twins ⇒ K0; μ(p+2) = ∓1 i.o. ⇒ K0 / K0′; K1 (Σ_p λ(p+2) = o(π(x))) ⇒ K0 ∧ K0′; dilated twins with Ω(a) = K even ⇒ K0 (ROADMAP §2.32–§2.33) | `twin_imp_K0`, `muSign_neg_imp_K0`, `muSign_pos_imp_K0'`, `K1_imp_K0_and_K0'`, `dilatedTwins_even_imp_K0` | `Cracks.lean` | PROVED (no hypotheses) | fresh AI reader 2026-12-09 (reviews/2026-12-09-lean-statement-check-pending-871fb91.md): SAME / SAME WITH NOTES; not a human check |
| two-scale weight (paper-joint-barrier/note.md): 0 ≤ w ≤ 2; w(p) = 0 for p > y₁; Σ wλ = Σλ + R₁ − α(R₂ − R₁); Σ wμ = Σμ + Q₁ − α(Q₂ − Q₁) (Q = squarefree rough counts); μλ = 1_squarefree; sieve data of λ·[rough y] on multiples of d (0, or λ(d)·Φ_λ(x/d, y)). The analytic inputs (fundamental lemma, PNT for λ, μ) are NOT formalised: not planned, Mathlib lacks the fundamental lemma | `twoScale_bounds`, `twoScale_prime`, `twoScale_sign_sum`, `twoScale_moebius_sum`, `moebius_mul_liouville`, `twoScale_eq_one_of_small_prime_dvd`, `sum_rough_multiples_of_not_rough`, `sum_rough_multiples_of_rough` | `TwoScale.lean` | PROVED (no hypotheses) | fresh AI reader 2026-12-09 (reviews/2026-12-09-lean-statement-check-pending-871fb91.md): SAME / SAME WITH NOTES; not a human check |
| Pintz–Maynard: admissibility of {0,2,6,8,12} (decided); general deduction criterion(H, r) ⇒ some d ∈ (H−H)⁺ ∪ (r−H) with λ(p+d) = −1 for infinitely many primes; Theorem A (even 0<\|d\|≤12), A″ (even 0<d≤14), A′ (d ∈ {4,2,−2,−4,−8} or infinitely many prime gaps ≤ 12) | `Hpm_admissible`, `exists_shift_of_hyp`, `theoremA_of_hyp`, `theoremA''_of_hyp`, `theoremA'_of_hyp` (hypothesis `hyp_pintzMaynard H r`) | `PintzMaynard.lean` | PROVED UNDER `hyp_pintzMaynard` (the analytic criterion; proved on paper, refereed once by an AI reader) | pending |
| Pintz–Maynard Theorem B deduction: admissibility of {0,4,6,10,12,16} (decided); criterion hyp_pintzMaynardB (H6, hj = 6, predicate G = 'rough with bounded Ω') ⇒ some 0 < \|d\| ≤ 16 with infinitely many primes p having G(p+d) and λ(p+d) = −1 | `H6_admissible`, `theoremB_of_hyp`, `theoremB_printed_of_hyp` (even d, fixed odd b ≤ C, pigeonhole), `theoremB'_of_hyp` (dichotomy) (hypothesis `hyp_pintzMaynardB`) | `PintzMaynard.lean` | PROVED UNDER `hyp_pintzMaynardB` | fresh AI reader 2026-12-11 (`reviews/2026-12-11-lean-statement-check-PintzMaynard-f279c52.md`): old theoremB_of_hyp NOT THE SAME as printed B → fixed by `theoremB_printed_of_hyp`, `theoremB'_of_hyp`; G is a one-variable predicate (the N^c → m^{c/2} step is on paper) |
| Conditional |d| ≤ 8: admissibility of {0,2,6,8}; criterion for (H4, r=4) ⇒ some even 0 < \|d\| ≤ 8 with λ(p+d) = −1 for infinitely many primes. The criterion itself needs BV for λ at level ≈ x^{0.5525} (unproved; a case of EH for λ) plus Polymath's M_{4,0.168} > 2.0056 (A36) | `H4_admissible`, `theoremA8_of_hyp` (hypothesis `hyp_pintzMaynard H4 4`) | `PintzMaynard.lean` | PROVED UNDER `hyp_pintzMaynard H4 4` (OPEN: needs EH-type input for λ) | pending |
| Pintz–Maynard Step 1 formalised: the pointwise inequality f(n) ≤ 0 outside the criterion set (both forms), and 'positive weighted sum over (N, 2N] for all large N ⇒ criterion'; hence Theorems A and B from the single analytic hypothesis of weighted positivity (the output of Maynard's sieve) | `pmF_nonpos`, `hyp_of_weightedPositive`, `theoremA_of_weightedPositive`, `pmFB_nonpos`, `hypB_of_weightedPositive`, `theoremB_of_weightedPositive` (hypotheses `hyp_weightedPositive`, `hyp_weightedPositiveB`) | `PintzMaynard.lean` | PROVED UNDER the weighted-positivity hypotheses (Steps 2–4 of the paper: Maynard's asymptotics, BV, M₅ > 2, roughness lemma; on paper) | pending |
| No Pellet-type encoding: K perfect, φ : ℕ → K[X] with φ(1)′ = 0 and (φ(n+2))′ = (φ n)′ on odd n ⇒ no φ(n) (n odd) irreducible | `no_pellet_encoding` | `Derivations.lean` | PROVED (no hypotheses) | pending |
| No shift-compatible multiplicative encoding (A32 no-go (B)): φ on odd n into a domain, φ(n+2) = φ(n) + c, multiplicative on coprime odd arguments ⇒ φ ≡ 0 on odd n, or c = 0, or c = 2 (φ(n) = n) | `no_shift_multiplicative` | `Derivations.lean` | PROVED (no hypotheses) | pending |
| Derivations over ℤ: additive + Leibniz ⇒ 0; Buium's δ_p product rule; δ_p(a+b) = δ_p a + δ_p b − carry polynomial; δ₂(n+2) − δ₂(n) = −2n − 1 (map §4.1, Table non-sieve) | `leibniz_additive_eq_zero`, `buium_product`, `buium_add`, `buium_two_shift` | `Derivations.lean` | PROVED (no hypotheses) | pending |
| Theorem C (explore/complementary-level), exact steps: μ(n)²μ(n/m) = μ(m)μ(n) for m ∣ n; the hyperbola split μ(n)²Λ(n) = −Σ_{d∣n,d≤U} μ(n)²μ(d)log d − Σ_{m∣n, n/m>U} μ(m)μ(n)log(n/m). The analytic steps (R(ν), H, partial summation) are not formalised | `moebius_sq_mul_div`, `hyperbola_pointwise` | `TwoScale.lean` | PROVED (no hypotheses) | pending |
| Twin-shadow model (explore/twin-shadow): h(p) = 1/(p−2) gives local density (1/p)(1+h)/(1+h/p) = 1/(p−1) | `twin_density_ratio` | `TwinShadow.lean` | PROVED (no hypotheses) | pending |
| twin mass of the constant weight is unbounded ⟺ the twin prime conjecture | `detectsTwins_one_iff` | `Barrier.lean` | PROVED | pending |
| the local factor of 𝔖: f_p(k) = α₀ + α₁(zwq)^k for all k (rational identity over ℂ, q = 1/p) | `localRatio_eq` | `LocalFactor.lean` | PROVED | pending |
| local mean value α₀ + α₁(1 − q)/(1 − zwq²) = 1 | `local_mean_one` | `LocalFactor.lean` | PROVED | pending |
| alternating bilinear form over any field (char 2 included), finite dim: dim ker B ≡ dim V (mod 2) (ROADMAP §2.26: Selmer parity = number of local places) | `alt_finrank_ker_mod_two`, `alt_finrank_ker_mod_two'` | `Alternating.lean` | PROVED | fresh AI reader 2026-12-09 (reviews/2026-12-09-lean-statement-check-pending-871fb91.md): SAME / SAME WITH NOTES; not a human check |
| Selberg's fake on the imaginary axis is 2 Re gen(iy) (real); a sign change of Re gen(iy) on [a, b] gives a zero of the fake on the axis (§2.27 LY) | `selbergGen_imAxis`, `selbergGen_zero_of_sign_change` | `LeeYang.lean` | PROVED | fresh AI reader 2026-12-09 (reviews/2026-12-09-lean-statement-check-pending-871fb91.md): SAME / SAME WITH NOTES; not a human check |
| on the unit circle 1/Γ vanishes only at −1; among all k-th roots of unity only at −1 (why parity, not trinity; §2.29) | `inv_Gamma_eq_zero_of_norm_one`, `inv_Gamma_root_of_unity` | `Trinity.lean` | PROVED | fresh AI reader 2026-12-09 (reviews/2026-12-09-lean-statement-check-pending-871fb91.md): SAME / SAME WITH NOTES; not a human check |
| base-b digit polynomial: f_n(b) = n; no carry ⇒ f_{n+2} = f_n + 2 and equal derivatives (§2.30) | `digitPoly_eval`, `digitPoly_add_two`, `derivative_digitPoly_add_two` | `DigitPoly.lean` | PROVED | fresh AI reader 2026-12-09 (reviews/2026-12-09-lean-statement-check-pending-871fb91.md): SAME / SAME WITH NOTES; not a human check |
| carry identity: (T − b) divides f_m f_n − f_{mn} | `digitPoly_mul_sub_dvd` | `DigitPoly.lean` | PROVED | fresh AI reader 2026-12-09 (reviews/2026-12-09-lean-statement-check-pending-871fb91.md): SAME / SAME WITH NOTES; not a human check |
| Euler product of the Selberg–Delange constant: ∀R<2 ∃B, e^{−B} ≤ ‖H(z)‖ ≤ e^{B} for ‖z‖ ≤ R (per-prime log bound (R + R²/(2−R))/p², first-order terms cancel) | `eulerH_bounds` | `HalfPlane.lean` | PROVED | pending |
| **P1(b), P1(c) on compact sets, under Selberg–Delange alone** | `selberg_ambiguity_negligible_compact`, `selberg_ambiguity_dominant_compact` | `HalfPlane.lean` | PROVED UNDER `hyp_selbergDelange` | pending |
| Hardy–Littlewood (any positive constant) ⟹ the conjecture (R1) | `twinPrimeConjecture_of_twinAsymp` | `Reductions.lean` | PROVED | faithful (fresh model reader, 7 Dec; `reviews/2026-12-07-lean-statement-check-pre-a1223cf.md`) |

Ranges: "n ≤ N" means 1 ≤ n ≤ N (`Finset.Icc 1 N`) throughout. Ω(0) = 0 and λ(0) = 0 in Mathlib; n = 0
never occurs in the sums.

## Named hypotheses (`hyp_*`)

| name | stands for | status | position relative to `TwinPrimeConjecture` | attack (prompt 09 / claim) |
|---|---|---|---|---|
| `hyp_twinCountUnbounded` | the twin count is unbounded | open | equivalent (proved) | it is the goal |
| `hyp_twinAsymp` | twinCount(x)·(log x)²/x → C > 0, C unspecified | open; Hardy–Littlewood (1923), constant left free | stronger (proved: R1) | none yet |
| `hyp_selbergDelange` | Σ_{n≤x} z^Ω(n) = x (log x)^{z−1} sdConst z + O(x (log x)^{Re z − 2}), uniformly for ‖z‖ ≤ R < 2 | **known theorem** (Selberg 1954, Delange; Tenenbaum Part II ch. 5–6) — **source not yet read here**; until it is, the row is "as recalled" | independent of the goal (it is about all n) | T3 compares its leading term with data (DATA); statement check pending, with the source open |
| `hyp_jointSelbergDelange` | the joint law for (n, n+2) with a free main-term function F | open, ours as a formulation | stronger *together with* ∂z∂w F(0,0) > 0 (not forced by the hypothesis; true for the conjectured F, = 𝔖(0,0;2)); target R2 | T5 (DATA); prompt 09 pending |

| `hyp_FI_B_shiftedPrimes D Δ δ K` | FI's (B) for a_k = 1[k−2 prime]: Σ_m \|Σ_n γ(n,C)μ(mn)a_mn\| ≤ A(x)(log x)^{−K}, Δ, δ functions of x ≥ 2, K > 0 (corrected 7 Dec, ERRATA B1) | open | half of FI's sufficient condition | statement re-checked against the rendered p. 1043 by the statement check; none in FI's window known (§2.15) |
| `hyp_FI_R_shiftedPrimes D K` | FI's basic (R), all t ≤ x, squarefree moduli (corrected, ERRATA B2) | open, EH-type | **not sufficient here**: the sequence is not squarefree-supported | — |
| `hyp_FI_R3_shiftedPrimes D K` | FI §9 (R3): cubefree moduli up to D·L², L = (log x)^{2²⁴}, all t ≤ x (as reported by the statement check; not read with the source open by a second reader) | open, EH-type | with (B), FI's (9.1), (9.2) and FI's Theorem 2 (none stated here) ⟹ twin primes | none |

| `hyp_liouville_typeI θ` | weights 1 and 1 + λ have Type-I-equivalent data to level x^θ, any log saving | known theorem (PNT for λ with classical error, θ < 1); not formalised | independent of the goal | — |
| `hyp_chowla_typeI θ` | weights 1 and 1 − λ(n)λ(n+2) have pair-Type-I-equivalent data | OPEN (binary Chowla in progressions with arbitrary log saving) | independent; its role is to make the twin barrier unconditional on the method side | — |
| `hyp_chowla_typeI' θ` | as above with combined moduli d₁d₂ ≤ x^θ (BarrierDense) | OPEN (binary Chowla in progressions, log saving); trivially true θ < 0, false θ ≥ 1 | independent of the goal (a hypothesis of the barrier) | none; plausible for 0 < θ < 1 (square-root heuristic) |
| `hyp_chebyshev` | prime mass of 1 ≫ x/log x | known theorem (Chebyshev); not formalised; Mathlib not checked | independent | — |
| `hyp_twinsDense` | twin mass of 1 ≫ x/log²x | OPEN (quantitative TPC; implied by Hardy–Littlewood) | stronger than the goal | none |
| `hyp_RH` | Mathlib's `RiemannHypothesis` | ASSUMPTION at the author's direction (claimed proof by Alpöge, not verified here) | not used by any theorem yet | — |

**Definitional traps to check** (recorded in `Hypotheses.lean`): `tprod` is 1 on non-multipliable
families; `Complex.Gamma` is 0 at 0, −1, −2, … so `(Gamma z)⁻¹` agrees with 1/Γ; `cpow` with a positive
real base; the error term is stated with `Real.rpow`. `hyp_jointSelbergDelange` lets F depend on nothing
but (z, w) and does not fix it; a reader should check that this does not make the hypothesis weaker than
intended (F is determined by the asymptotic wherever the main term dominates the error).

## Targets (ordered; see `research/ROADMAP.md` §3)

| id | target | builds on | difficulty |
|---|---|---|---|
| P1b | `hyp_selbergDelange` ⟹ gen(−z)/gen(z) → 0 uniformly on compacts of {Re z > 0, ‖z‖ < 2} | H(z) ≠ 0, `Complex.Gamma_ne_zero`, compactness | medium |
| P1c | the same with z, −z exchanged on {Re z < 0} | P1b | medium |
| P1T | the weights 1 and 1 + λ have the same Type-I data to level x^{1−ε}, under a named PNT-for-λ hypothesis | `liouville_apply_mul` | easy–medium |
| S1 | 𝔖(z, w; h): local factor closed form, convergence for ‖z‖, ‖w‖ < 2, special values | ulamnd's summability lemma | medium |
| S2 | Σ_{h≤H}(1 − h/H) 𝔖(z, w; h) = H/2 − E(0)(log H)^κ/(2Γ(1+κ)) + O((log H)^{κ−1}): state first; proof needs a Selberg–Delange contour (not in Mathlib) — state the exact parts (local averages = 1, f_p(1), f_p(∞)) | S1 | exact parts easy–medium; asymptotic hard |
| R2 | `hyp_jointSelbergDelange` with F = sd·sd·𝔖 ⟹ `hyp_twinAsymp` with C = 𝔖(0,0;2) | Cauchy's integral formula in two variables | hard |
| L1 | `TwinPrimeConjecture` equals formal-conjectures' statement | their definitions | easy |

## 2026-12-07 — project created

Lake project on ulamnd's toolchain (packages symlinked). First build clean: 16 theorems, standard axioms
only (the axioms printout lists 15; `twinCount_mono` is a helper and is not printed). Four hypotheses
defined. No statement check has been done: every "pending" above is a real debt. Order of work in this
session was Lean before scout for the exact identities (they were cheap to prove); the claim suite
does not duplicate them, by AGENTS rule 5.

## 2026-12-07 (third block) — the gap-2 weight

Four theorems added (`gap2_weight_mul_pow`, `gap2_weight_twin`, `jointGen_neg_eq_conj`,
`norm_jointGen_neg_of_re_eq_zero`); 20 theorems now printed in `Axioms.lean`, all on the standard axioms.
The build took over ten minutes for this file; which tactic is slow was not investigated (debt: find it
before the file grows).

## 2026-12-07 (ninth block) — formalisation ledger

Proved here: 24 theorems (all exact/finite or a reduction). **Not formalised, with reason** (AGENTS rule 1
debts):

| statement | where | status | why not yet / plan |
|---|---|---|---|
| P1(b), P1(c) | ROADMAP §2.3 | **formalised 7 Dec (tenth block)** under `hyp_selbergDelange` and explicit bounds on `sdConst` | remaining debt: the bounds themselves (next row) |
| bounds on `sdConst` on compacts of {Re z > 0, ‖z‖ < 2} | `HalfPlane.lean` | **both halves proved** (`invGamma_bounds` 7 Dec; `eulerH_bounds` 8 Dec): P1 now rests on `hyp_selbergDelange` alone | remaining: ‖H(z)‖ ≥ h₀ on K and ‖H(−z)‖ ≤ C on K; route: `cexp_tsum_eq_tprod` (H = exp Σ_p log factor_p), \|log factor_p(z)\| ≤ c(R)/p² for p ≥ 3 uniformly on ‖z‖ ≤ R < 2, the p = 2 factor separately; days |
| closed form of the local factor E_p(z, w; h) | §2.4 | derived; checked by T4 | finite exact computation; days (geometric series over valuations) |
| exact parts of S2: Σ_k P(v_p(h)=k) f_p(k) = 1; f_p(1), f_p(∞); E′(0) = 0 at the origin | §2.7 | derived; checked numerically | days each |
| S2 asymptotic (the (log H)^κ term with a, b) | §2.7 | conjecture, numerically supported | needs a Selberg–Delange contour in h; not in Mathlib; months; not planned before a paper proof exists |
| the joint law, its consequences at the origin (R2) | §2.4 | open hypothesis | R2 needs Cauchy's formula in two variables; medium–hard |
| FI's theorem as `hyp_*` | §2.14 | known theorem | only after its side conditions are read with the source open (a partial statement could be false) |
| the half-space picture for the gap-2 weight | §2.9 | conditional on the joint law | the exact parts are proved; the asymptotic part follows P1(b) once that is done |

## 2026-12-07 (tenth block) — P1 formal

`HalfPlane.lean`: P1(b) `selberg_ambiguity_negligible` and P1(c) `selberg_ambiguity_dominant`, built on the
standard axioms, under `hyp_selbergDelange` and explicit hypotheses bounding `sdConst` on the set K. With
the exact parts (a), (d) proved earlier, all four parts of P1 are now Lean statements. 26 theorems printed.
Statement check (prompts/08) and adversarial reading (prompts/02) launched with fresh readers.

## 2026-12-07 (eleventh block) — first statement check

A fresh model reader (no session context, told not to read proofs) checked every statement, with
Selberg–Delange compared against Cellarosi's quotation of Selberg and FI's (R), (B) against an image of
FI98 p. 1043. Verdicts: two NOT THE SAME (`hyp_FI_B_shiftedPrimes`: absolute value outside instead of inside
the m-sum, and missing guards on Δ, δ, K; `hyp_FI_R_shiftedPrimes`: only t = x, and FI's basic theorem
assumes squarefree support, which the shifted primes lack, so (R3) + Theorem 2 are the relevant form).
Both fixed the same day (ERRATA B1, B2); `hyp_FI_R3_shiftedPrimes` added. Everything else faithful,
with the notes recorded in the table. P1(b), P1(c) are non-vacuous (K = {1}, resp. {−1}, satisfy the
bounds, using Mathlib's sdConst(−1) = 0). Not checked by the reader: Selberg 1954, Delange, Tenenbaum
themselves; FI's side conditions in detail.

## 2026-12-08 — P1 on Selberg–Delange alone

`eulerH_bounds` (H(z) = exp Σ_p g_p(z), ‖g_p‖ ≤ (R + R²/(2−R))/p² via `Complex.norm_log_one_add_sub_self_le`,
`HasSum.cexp`, `Nat.Primes.summable_rpow`); with `invGamma_bounds` this discharges the constant bounds:
`selberg_ambiguity_negligible_compact`, `selberg_ambiguity_dominant_compact`. 39 theorems printed, standard axioms.


## Named target not yet in Lean (2026-12-11)

`hyp_lambda_coherent(θ_λ)` (A37): Bombieri–Vinogradov-type equidistribution of λ in the CRT-coherent residue classes
determined by Π(m − (r − h_i)), modulo products of one-dimensional sieve moduli, up to x^{θ_λ} with θ_λ ≈ 0.5525.
Together with Polymath's M_{4,0.168} > 2.0056 it would give the criterion for H = {0,2,6,8}, r = 4, hence |d| ≤ 8
(`theoremA8_of_hyp`). Status: open, ours; implied by EH for λ with uniform residues. Missing definition: the product
sieve weights. A statement in Lean needs them first (rule 2).
