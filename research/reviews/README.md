# Outside assessments

Every reading of this work by anyone who was not in the session, archived verbatim, with the revision it
read.

**Filename:** `YYYY-MM-DD-<what-was-read>-<short-hash>.{pdf,txt,md}` — the hash is the commit the reader
actually had. Without it, "it was reviewed" decays into folklore within a week.

**What goes in here:** hostile assessments from other vendors' models, adversarial readings by fresh agent
instances, referee reports, and any substantive comment from a human reader (with their permission). The
report is archived **unedited**, including the parts that turned out to be wrong.

**What happens to a report** (see `../../prompts/02-adversarial-reading.md` and `03-outside-review.md`):

1. Every finding is re-derived independently before it is applied.
2. Accepted findings become `ERRATA.md` items the same day, and `KNOWLEDGE.md` §3 rules where they could
   recur.
3. Rejected findings are recorded in `ERRATA.md` too, with the reason for rejection.
4. `KNOWLEDGE.md` §0c gets the summary: who read what, at which revision, what was found, what it changed.

**The index below is maintained by hand.**

Every row states the reader's provenance (R38): human or model, fresh or with context, told the expected
verdict or not.

| date | what was read | revision | reader (provenance) | findings | stood |
|---|---|---|---|---|---|

| 2026-12-07 | the Lean library's statements (6 files) against STATUS's informal statements; Selberg–Delange vs Cellarosi; FI (R), (B) vs FI98 p. 1043 (image) | pre-a1223cf (working state before the first commit; fixes in a1223cf) | model (Claude sub-agent), fresh: no session context, told not to read proofs, not told the expected verdicts | 2 NOT THE SAME (FI (B), FI (R)), 4 wording notes | all accepted, ERRATA B1–B4 |
| 2026-12-07 | standalone extract of ROADMAP §2.2–§2.4, §2.7 (P1 and S2) | pre-a1223cf (working state before the first commit; fixes in a1223cf) | model (Claude sub-agent), fresh: no session context, extract only, not told the expected verdict | 1 fatal (S2 false for \|zw\| ≥ 2), 1 fatal-as-printed (multiplicative errors), 3 gaps, expository, novelty | all accepted, ERRATA B5–B11 |
| 2026-12-07 | standalone extract of ROADMAP §2.4, §2.7 (the complete S2 formula with p-adic terms) | 269466e | model (Claude sub-agent), fresh, extract only, own scripts | 1 fatal (poles on Re s = 0 when \|zw\| = p), 6 gaps (uniformity, divergence of the log expansion near a pole, untested m ≠ 0 terms, reporting), expository | all accepted, ERRATA B12–B13, F14; α₁ closed form adopted |
| 2026-12-08 | paper-S2/main.md (statement, Lemma 2, contour outline, numerics) | 8c2ed4b | model (Claude sub-agent), fresh, draft only, own scripts, web sources for Selberg–Delange | nothing fatal; 5 gaps (tail bounds, RH remark, cut, unboundedness, uniformity), 1 false sentence, numerics notes; verdict: Selberg–Delange theorem not applicable as is | all accepted, ERRATA B15–B18 |
| 2026-12-08 | paper-S2 §4A (the written proof) with §2–§4 as context | 16524e4 | model (Claude sub-agent), fresh, draft only, own scripts | no fatal; 3 gaps (Hankel radius, δ vs small poles, circular δ/T₀), 7 expository/citation | all accepted, ERRATA B19 |
| 2026-12-08 | paper-S2 §4A after the fourth reading's repairs | 437c8eb | model (Claude sub-agent), fresh, draft only | no fatal, no mathematical gap; 2 justifications (G1, G2), expository; verdict "complete modulo cited standard results" | all accepted, ERRATA B21 |
