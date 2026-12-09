# paper-S2 — status

*Dated entries, append-only.*

| item | status |
|---|---|
| statement | written (main.md §2), domain |z|, |w| < 2, zw ∉ {2, 3}, with p-adic terms |
| local factor (§3) | exact; checked by enumeration (T4) and unit test |
| proof (§4) | OUTLINE: steps 2, 4, 5 not written out; Selberg–Delange source not read |
| numerics | T7 (|zw| < 2, two coefficients imposed), T13 (complete formula, Riesz weights) |
| readings | one adversarial reading of the earlier version (domain error found, repaired); second reading of the complete formula pending |
| Lean | none yet (§3 and the α-decomposition are formalisable) |
| novelty | not claimed; κ = 1 classical, κ = ½ analogue known (DDNS) |

## 2026-12-07 — created

Draft with statement and proof outline. Not for circulation.

## 2026-12-07 (sixteenth block)

Step 2 written out (Lemma 2 with proof: the p^{−1−s} terms cancel, e_p = 1 + O(p^{−2+2max(0,−σ)})). Step 4 growth
estimates sketched (convexity for ζ near Re s = 0, log ζ(s+1) in the zero-free region, kernel decay, residue series
convergence, horizontal segments between pole lines). Second review applied (B12, B13). Remaining: horizontal-segment
bound, Hankel remainder, reading Tenenbaum's hypotheses, a third reading.

## 2026-12-08

Lean: `localRatio_eq`, `local_mean_one` (§3's algebra). Proof outline: horizontal-segment argument and Hankel remainder
sketched (step 4, 5′). Remaining: explicit constants, Tenenbaum's hypotheses read, a third adversarial reading.

## 2026-12-08 (third reading)

Nothing fatal; expansion confirmed against an independent brute force at nine point/weight pairs; Lemma 2 confirmed.
Selberg–Delange's theorem does not apply as is: the contour argument is to be proved by hand (list in §4 step 5′).
ERRATA B15–B18 applied. T13 noted as an inaccurate test (omitted terms dominate its remainder).

## 2026-12-08 (proof written)

§4A: the proof written out by hand (Mellin; singularities and the (z, w)-dependent cut; contour along the zero-free
region; shifting with horizontal segments; residue at s = 1 equal to H/(r+1) via the Lean theorem `local_mean_one`;
pole residues; Hankel loop with Cauchy bounds; the far contour, exp(−c′√log H)). Not yet read; four weak points listed.

## 2026-12-08 (fourth reading)

Proof read: no fatal finding; F1–F3 repaired (Hankel radius 1/log H; δ < min|s_{p,m}|; non-circular c₀ from a zero-free
region valid for all t); F4–F10 applied. Status: theorem with a written proof, read by AI instances only. Next: a re-read
of the repaired §4A, the two citations read in the source, a person.

## 2026-12-08 (specialist summary)

`SPECIALIST-SUMMARY.md` drafted: statement, checks, unchecked points, four questions for a specialist. Not for circulation
until the fifth reading is processed and Reichardt has read it.

## 2026-12-08 (fifth reading)

Verdict: proof complete modulo cited standard results. G1 (Euler-product justification when some f_p(0) = 0) and G2
(c₀ = c/3) fixed; expository points applied (in the commit after e4ddd7c, which had recorded B21 before the text was changed:
KNOWLEDGE F16). Remaining: the cited standard results read in the sources; a human reading.


## 2026-12-08 (A12: standard results)

All five cited results read in sources and used within hypotheses (Hardy–Riesz Thm 40; MV Thm 6.6, 6.7; Titchmarsh 1930
Thm 11; Whittaker–Watson §12.22; Lau–Wu Lemma 5 as quoted). Fixes: c₀ = min(c₁/5, δ log 2/2) in MV's normalisation;
δ < c₁/log 5 added. main.tex written (table from scripts/table.py), compiled with tectonic.

## 2026-12-08 (sixth reading, of main.tex)

No fatal finding. S1 (table biased by the Euler-product tail; ERRATA B23) fixed in `lib/spectrum.py` and the table
regenerated; S2–S3 references corrected (DDNS title; Goldston 1990 as cited in MS; Friedlander–Goldston and Vaughan
marked "as reported in" Goldston–Suriajaya); S4 cover note rewritten; M1–M7 and E1–E3 applied (Titchmarsh citation replaced
by an inline functional-equation argument; the uniform Stirling bound is flagged as not checked in a source). Remaining
before sending: Reichardt reads the cover note and the paper; the Lean statement check of `localRatio_eq`/`local_mean_one`.

## 2026-12-09 — Gemini review (outside, informal) applied

Gemini reviewed a compiled PDF (an earlier build). Its "missing factor X in Lemma 4" was already fixed in the source
(line 81), so no change. Applied after checking:
- Step (d): the bound holds uniformly in Re s on the horizontal segments, and the other small-prime factors are
  bounded at s_{p,m} uniformly in m (|zw| > 1, q ≠ p);
- a_j → a_{r,j};
- step (f) wording.

Following Reichardt's disclosure policy (8 Dec, for paper-map), the reading-status sentences were removed from the PDF
(date line; §"Status of the argument" became "Formal verification"). They are kept here:

> The rest has been read by six independent AI instances in adversarial mode, which found and led to the correction of
> ten errors in earlier versions. The standard results used in (a)–(f) are cited, not re-proved; their statements
> were checked against the sources (Hardy–Riesz, Montgomery–Vaughan, Whittaker–Watson; Lau–Wu only as quoted) by an AI
> reader. The uniform Stirling bound in step (c) is standard but was not checked in a source. No human specialist has
> read this text. The check of the Lean statements by an independent reader is pending.

## 2026-12-09 — adversarial reading at 2ce0680, applied

Reading: `reviews/2026-12-09-paper-S2-adversarial-2ce0680.md`, by a fresh AI agent. It found no error that the
theorem depends on. Accepted and applied:
- **F1.** The Hankel-truncation constant was 1/(2π)·e^{π|Im z|}, taken from a secondary quotation of Lau–Wu. The exact
  tail is (sin πz/π)∫t^{−z}e^{−t}, so the constant is 1/π. The conclusion O(e^{−X/2}) is unchanged.
- **G1.** The singularity statement is now restricted to the region right of the contour. As written, it needed
  RH-strength input.
- **G2.** The branch is now defined by continuation from s = 0.
- **N1, N2.** The table caveats are now stated: pole truncation at |m| ≤ 30 without an error estimate; the
  Euler-constant accuracy; (1.8,1.8) outside the asymptotic regime; a consistency check only. The reader's own
  estimates of the omitted terms come from a scratch script. They are not quoted (rule 6).
- **Expository.** "Main-term constant" became "ratio"; E ≪ log²; C₁ = |κ| named; the e^{π|Im κ|} factor stated.

Still open:
- a script-backed bound for the pole-series truncation (table.py);
- reading Hardy–Riesz Thm 40, Montgomery–Vaughan 6.6/6.7 and Lau–Wu Lemma 5 in the original;
- the Lean statement check of `localRatio_eq` and `local_mean_one`.
