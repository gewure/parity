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
