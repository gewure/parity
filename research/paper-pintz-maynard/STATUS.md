# paper-pintz-maynard — status

*A short research paper (Reichardt, 11 Dec 2026: "This will be a new Paper"). Dated entries, append-only.*

| statement | status |
|---|---|
| Proposition (Pintz's criterion with Maynard weights, k-tuple, M_k > 1/θ) | proved on paper; read by one fresh AI referee (no fatal error; gaps closed in note rev. 2) |
| Theorem A (even 0<\|d\|≤12), A′, A″ | proved on paper from the Proposition; deduction in Lean (`PintzMaynard.lean`) |
| Theorem B (odd Ω, rough, \|d\|≤26), B′ | sketch; referee running |
| certified M_k lower bounds | `scripts/maynard_Mk.py`, exact rational; M₅ cross-checked against Maynard's published value by the referee |
| novelty | not claimed. Checked: Pintz's 12 citing works (OpenAlex), Merikoski's thesis (A33). A34 running (Polymath 8b, BFM, GKKL, Pintz after 2013) |

## 2026-12-11 — created

## 2026-12-11 — novelty checks

- A33: Merikoski's thesis does not contain it.
- A34: not found in Polymath 8b, Maynard (1311.4600, 1405.2593), BFM (1404.5094), GKKL (1410.8198), GGPY and its
  sequel, eight Pintz arXiv papers after 2013, Li–Pan, B. Chen, or the citing works (Murty–Vatwani,
  Tao–Teräväinen, Lichtman–Teräväinen, Huang–Li, Cantarini).
- Caveats, stated in the paper:
  - LWW26 (unrefereed) would supersede A and A″, not obviously B;
  - folklore risk.
- Not checked: Google Scholar, MathSciNet/zbMATH, Pintz's survey chapters, Polymath blog threads. Asking an expert
  (Pintz, Teräväinen) is Reichardt's decision.

## 2026-12-11 — Theorem B referee; B improved to |d| ≤ 16

Reading: `reviews/2026-12-11-pintz-maynard-theoremB-adversarial-60a6e67.md`. No fatal error.
- The roughness citation was wrong: it is now Polymath 8b Prop. 4.2, with Pintz's Lemma 4 for GPY weights.
- The λ term is written out (length N/D, BV in its all-residue form).
- Lemma 6.3 of Maynard is cited for the individual S₂^{(m)}.

**V1 (the referee's derivation, checked by the session):** Σ_{i≠j} J^{(i)} ≤ M_{k−1} I (slicing), attained in the
limit F = G·φ(t_j) with φ supported in [0, η]. So the criterion is M_{k−1} > 2, and k = 6 suffices.

Theorem B is now |d| ≤ 16, with B′ "|d| ≤ 10 or gaps ≤ 16", the unconditional versions of Pintz's Theorems 8, 8′ at
ϑ > 0.584. The old |d| ≤ 26 is superseded.

Scripts: `mk_independent.py` (the referee's closed-moment route) and `admissible_search.py`, copied from its
scratchpad. A fresh reading of the whole paper is next.
