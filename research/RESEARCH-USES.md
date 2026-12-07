# Routes, rated

The short table. The argument for each row is in `ROADMAP.md` §3; this file is where ratings change, with
dates. **Everything here is a route, not a result.**

| stars | meaning |
|---|---|
| ★★★★★ | concrete, tools in hand; do it next |
| ★★★★ | concrete; one identified piece missing |
| ★★★ | plausible, open-ended |
| ★★ | speculative |
| ★ | no route from here |
| ☆ | do not claim; listed to prevent the claim |

"TP" is the same scale applied to one question only: does this step bring the twin prime conjecture
closer?

| route | what | object it is about | rating (7 Dec 2026) | TP | would have to be true | cheapest first test | effort [confidence] |
|---|---|---|---|---|---|---|---|
| A | average over the shift h ≤ H, then collapse to h = 2; main term from §2.7, variance in h as the measure of the collapse | primes (on average over h), then the goal | ★★★★ | ★★ | the averaged joint law holds for small H₀(x) and for (z, w) on the left half-plane | round A4; numerical variance over h of G(z, w; h) | 2–4 weeks for the first steps [medium]; beyond unknown |
| P | the parity half-plane (P1) in Lean, under Selberg–Delange as a named known theorem; Type-I indistinguishability of 1 and 1 + λ | the logic of the parity barrier | ★★★★★ | ★ | Selberg–Delange as recalled (range, error); P1's proof survives an outside reading | read Tenenbaum II.5–6; adversarial reading of ROADMAP §2.3 | 1–2 weeks [medium] |
| S | spectral singular series 𝔖(z, w; h); S2: its Cesàro mean over h = H/2 − E(0)(log H)^κ/(2Γ(1+κ)), κ = (1−z)(1−w) (predicted, T7 within 2.5%) | singular series | ★★★★★ (7 Dec, raised) | ★ | the Selberg–Delange contour in h goes through; not already in the literature (A4) | write the proof of §2.7 | 1–3 weeks [medium] |
| H | Bombieri's asymptotic sieve translated to the z-plane: under EH, sieve data fix gen(z) up to c·gen(−z), hence on the right half-plane | the logic of the parity barrier | ★★★ (a translation; probably classical, A1) | ★ | the translation holds with stated hypotheses | read Tao 2016 notes and Opera de Cribro ch. 16 | 1 week [high] |
| J | what is proved about the joint law: joint Erdős–Kac, shifted convolutions of z^Ω for real z, w | the joint distribution of (Ω(n), Ω(n+h)) | ★★★ | ★ | — | round A2 | a week after A2 [medium] |
| T | Tao's two-point theorem for g = e^{iθΩ}: o(log x) for the logarithmic average off the axes; its rate vs the (log x)^{−2} that extraction needs | logarithmic correlations | ★★ | ★★ | the non-pretentiousness hypothesis holds for e^{iθΩ}, θ ∉ 2πℤ | read Tao 2016 | 2–3 days [high] |
| U | G_{f,N}(z, w) for polynomials f; 𝔖_f(z, w; h) with ulamnd's S_f(h) at the origin | singular series of polynomials | ★★ | ★ | route S works for f(t) = t first | — | parked |

**7 Dec, seventh block:** N3 (thin structured gap family as a Friedlander–Iwaniec second variable) lowered to
★ by ROADMAP §2.13: in any ring encoding a prime pair is an even-Ω object; Λ₂-counting needs a family of
size x^{1−ε}. Pending confirmation by literature round A7.

## What is NOT a route ☆

- ☆ Analytic continuation from the right half-plane to the (1, 1) coefficient (P1(b)+(d)).
- ☆ A new representation without a new input (T2, F1).
- ☆ Quantum measurement or quantum computing as a mechanism; "the parity barrier is a sign problem"
  (ROADMAP §2.6).
- ☆ Numerical evidence for twin primes, for Chowla, or for the joint law (T5, T6 are DATA).

## Parked

- U (see table).
