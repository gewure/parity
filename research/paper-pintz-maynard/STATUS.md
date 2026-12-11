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

## 2026-12-11 — paper referee (de38314) and roughness gap G1 closed (A35)

Paper referee: `reviews/2026-12-11-paper-pintz-maynard-adversarial-de38314.md`. Nothing fatal. Gaps:
- G1: roughness for Theorem B used a wrong citation;
- G2: support of G in the converse of the slicing lemma;
- G3: BV for λ;
- G4: the definition of M_k.
G2–G4 and the expository items are applied (ced7f00).

G1 is closed by A35:
- [Pin17, Lemmas 1–2] (Pintz, *Patterns of primes in arithmetic progressions*, 2017) gives the roughness bound for
  Maynard's own weights. A35's reading is that the proof uses F only through a Lipschitz bound, so it covers the
  non-symmetric F; this needs the next reader. An unverified step (3.10) of Pintz was rederived by A35: the error is
  O_F(S₁/D₀).
- Fully proved alternative: Polymath's weights, with Prop. 4.2 (49) and Remark 4.3, after a pointwise Cauchy–Schwarz
  bound.

Both routes are now in the proof of Theorem B. Next: a second full reading of the paper, focused on Theorem B.

## 2026-12-11 — rounds 2 and 3; status of Theorem B

- Round 2 (`reviews/…-round2-b3673ba.md`): nothing fatal. G1′: Pintz's Lemma 2 is stated for i = 1 and
  Maynard's F only; his (3.10) and (3.11) are defective; the corrected computation belongs in the paper. G5: the
  Polymath route is only a sentence. Expository items.
  → Appendix Lemma A.1 written (a7404cb); the Polymath route is now labelled "not written out".
- Round 3 (`reviews/…-round3-appendix-a7404cb.md`): nothing fatal. The lemma statement needed restating (applied
  verbatim). The prefactor is N/(pW). y = F exactly by May15 (6.3). The citation is Lemmas 6.1–6.2. G₀ has compact
  support inside ℛ_{k−1}. Applied; the edits were checked by grep.

**Status labels now:**
- Theorem A, A′, A″: proved on paper, read by AI instances (three referee readings); deductions in Lean.
- Theorem B, B′: proved on paper, read by AI instances (three readings, the last on the appendix); deduction in Lean.
- Common caveat: Bombieri–Vinogradov for λ is a cited input (Pintz's Lemma 3, a reference to Vaughan's method).
- Not read by a human specialist. No novelty claim beyond "not found in the literature checked" (A33, A34).

## 2026-12-11 — final referee; ready to post

Final reading: `reviews/2026-12-11-paper-pintz-maynard-final-40d8065.md`. Nothing fatal, no new gap. Applied:
- the four must-fix edits:
  - a status sentence ("not yet peer-reviewed"; reading-status details stay in the repository, per Reichardt);
  - the Lemma 1 attribution (Pintz refers to Vaughan's Theorem 4; our matching to Vau75 is stated as such);
  - the Lean pointer (repository URL, tag pintz-maynard-v1, Lean v4.35.0-rc3, Mathlib c55e6e786f49);
  - the heading "Proof of Proposition 1";
- also: D₀ defined at first use; ≪_F made consistent; Chen, GPY and Mirsky added (Crossref / Pintz's bibliography);
  scripts named; the Bessel remark labelled a calculation.

Caveat that stands: the Bombieri–Vinogradov input for μ is taken from a source not read here (Vaughan 1975).

**Status: ready to post as a preprint.** Proofs on paper, read by AI referees; the combinatorial part in Lean.

## 2026-12-11 — published on Zenodo (external action, confirmed by Reichardt)

DOI 10.5281/zenodo.25103829 (from Reichardt). The paper is now frozen: maintenance only, as for the Ford paper.
Entered in CITATION.cff, the README and the map paper's bibliography (the ladder section cites it).
