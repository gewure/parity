# Adversarial reading: paper-S2, `main.tex` as it would be sent out, with its cover note

*8 Dec 2026. Reader: Claude (claude-opus-5-5), a fresh subagent with no session context, following
`prompts/02-adversarial-reading.md`. Revision read: HEAD `16afa5f` (`research/paper-S2/main.tex`, `data/table.tex`,
`scripts/table.py`, `SPECIALIST-SUMMARY.md`). I formed the verdict before opening earlier reviews. Afterwards I
grepped them only to see whether these findings had come up before. They had not. Read by an AI instance only.*

## Verdict

No fatal finding in the theorem or the proof. Checked line by line, the proof is correct apart from the cited
standard results. The paper is **not ready to send**, for four reasons:
- two references in the bibliography are wrong;
- the H = 10⁶ column of the numerical table is dominated by a systematic error in the script itself;
- the cover note contradicts main.tex in three places;
- several smaller statement and citation points remain.

## Findings

### SERIOUS

**S1. Table (§4): at the two best-conditioned points, the H = 10⁶ remainders come from the script, not the
theorem.**

*Where:* `scripts/table.py` calls `lib/spectrum.py: spectral_ss_range`. That function completes ∏_{p>P} f_p(0)
with `ratio_tail`, which approximates Σ_{p>P} p^{−2} by 1/(P log P) with P = 10⁶. That approximation is too large by
a relative 1/log P.
- I recomputed the sum exactly over primes up to 5·10⁷ and added the integral tail:
  Σ_{p>10⁶} p^{−2} = 6.777·10⁻⁸. The script uses 7.238·10⁻⁸, which is 6.4 % high.
- Since f_p(0) = 1 − κ/p² + O(p⁻³) (I confirmed numerically that c₂ = −κ), M₂(H) is biased by about
  (H/3)·(−κ)·4.61·10⁻⁹.

Predicted bias against the remainder printed in the table:

| point | H | predicted bias | table remainder |
|---|---|---|---|
| (0.5, 0.5) | 10⁵ | −3.84·10⁻⁵ | −5.78·10⁻⁵ |
| (0.5, 0.5) | 10⁶ | −3.84·10⁻⁴ | −3.85·10⁻⁴ |
| (√2, −√2) | 10⁶ | +1.54·10⁻³ | +1.71·10⁻³ |

At (0.5, 0.5) the table therefore shows the remainder **growing** by a factor of 7 from 10⁵ to 10⁶. A referee will
read that as evidence against the error term O((log H)^{κ−4}). In fact it is the script's own bias, and the true
remainder at 10⁶ is about 10⁻⁶.

The table has no error budget, and the text gives no numerical error sources: prime truncation and its
completion, |m| ≤ 30, and coefficients from a product truncated at 10⁵. That breaks rule 7 and point 6 of the
reading prompt.

*Fix:*
- In `ratio_tail`, replace 1/(P log P) by an exact sum up to ~10⁸ plus ∫ dt/(t² log t), or at least by
  (1/(P log P))(1 − 1/log P).
- Regenerate the table.
- Add a column with the error budget, set before the run.
- Note in the paper that M₂ uses a tail-completed 𝔖.

My scratch script is `/tmp/claude-1000/s/969581083879/scratchpad/tail.py`.

**S2. [DDNS] carries a wrong title.**

arXiv:2105.05048 (David, Devin, Nam, Schlitt) is "*Lemke Oliver and Soundararajan bias for consecutive sums of two
squares*"; I checked this on the arXiv abstract page. The bibliography gives "*Lower order terms for expected value
of traces of Frobenius of a family of cyclic covers*", which is a different paper.

A related point: according to an earlier reader's notes, DDNS Thm 1.2 is stated for the exponential weight
e^{−h/H}, not for Riesz means. The Remark's wording ("occurs for singular series of sums of two squares") is
compatible with that. Saying "with exponential weights" would be more accurate.

*Fix:* correct the title. Say which weight DDNS use.

**S3. [Goldston] points to the wrong paper. One more cited source was not opened.**

The bibliography cites Goldston, *On Bombieri and Davenport's theorem…*, Mathematika 39 (1992). The repository's
literature round A4 says something different. It traces the Cesàro formula Σ(H−h)𝔖(h) = H²/2 − ½H log H + … to
Montgomery–Soundararajan eq. (47), and MS attribute it to Goldston, **Glasgow Math. J. 32 (1990) 285–297**.

Also, LITERATURE.md marks Friedlander–Goldston 1995 as read only through Goldston–Suriajaya's account; the
original was not opened. The Remark cites it as a direct source, which conflicts with rule 11.

*Fix:*
- Cite Goldston, Glasgow Math. J. 32 (1990), after checking its title.
- Either open FG 1995 or cite the formula as MS eq. (47) together with Goldston 1990.
- Consider adding Vaughan (2001) and Goldston–Suriajaya (arXiv:2007.14616) for the best known error and for the
  Ω-result.

**S4. The cover note (`SPECIALIST-SUMMARY.md`) is out of date and contradicts main.tex.**

(a) **"Two cited estimates, from memory only"** (question 2): this is no longer true.
`literature-rounds/2026-12-08/A12-standard-results-S2.md` records both as read in the sources, by a model:
- the |log ζ| bound: MV Thm 6.7, p. 174;
- Hankel: WW §12.22;
- the truncation: Lau–Wu Lemma 5, read via arXiv:1606.04877 Lemma 17, with verdict "used within hypotheses".

main.tex §6 already says that the statements were checked against the sources. Question 2 should be reworded.
What is actually still open is:
- the Stirling bound uniform in σ, which A12 marks memory-unverified;
- Lau–Wu, read only as quoted by Meng.

(b) **"to H = 10⁶ at seven points (κ from −0.4 to 2.25…); remainder/signal down to 10⁻⁵"**: main.tex has **five**
points with κ from **−1 to 0.64**. The cover's numbers name no script (rule 6) and do not match the paper being
sent.

(c) **"The contour argument (§4A of the draft)"** refers to main.md. In main.tex it is §3.

(d) **"ERRATA B9, B12–B19"** leaves out B21 and B22, which STATUS.md records as applied.

*Fix:* regenerate the cover note against main.tex.

### MINOR

**M1. The abstract drops a hypothesis.**
- "We prove an asymptotic expansion" is stated for |z|, |w| < 2 without zw ∉ {2, 3}.
- In "when |zw| ≥ p", the p is not bound, and the condition zw ≠ p is missing.

*Fix:* add "zw ∉ {2, 3}", and write "for p ∈ {2, 3} with p ≤ |zw|, zw ≠ p".

**M2. Lemma 1 is stated "for every k ≥ 0" without zw ≠ p.**
- α₀ has the factor (1 − qzw) in its denominator and α₁ has (p − zw), so both are undefined at zw = p.
- The Lean theorems carry the hypothesis `hzw : 1 − q·z·w ≠ 0`.
- f_p(k) itself is finite at zw = p, so 𝔖 is well defined there. Saying so would explain why the theorem, and not
  the definition, excludes {2, 3}.

**M3. §6 says the local algebra "is formally verified", but the formal statement has not been checked by a second
reader.**
- `research/lean/STATUS.md` rows 44–45 show the statement check as **pending** (rule 15).
- The Lean file states that it does not prove that `EPair` is the local density; that is checked only by
  enumeration.

The proof of Lemma 1 does say this. Still, §6 and the Lemma 1 proof together read as if the lemma were fully
machine-checked.

*Fix:* write "the two rational identities are formally verified (statement check pending); the closed form is
derived above".

**M4. The ζ bound on Γ in step (c) is cited to Titchmarsh Thm 11 ("convexity"), which does not cover it.**
- Thm 11 covers 0 ≤ σ ≤ 1. Γ lies in σ < 0, so the bound needs the functional equation with Stirling uniform for
  σ in a compact interval.
- A12 lists that uniform form as memory-unverified.
- §6's "statements were checked against the sources" therefore slightly overstates.

*Fix:* cite the functional equation plus uniform Stirling, for example MV App. C after reading it, and adjust §6.

**M5. §4 names the wrong points as having a pole near 0.**
- The text names (1.5, 1.5) and (1.2, 1.9), whose poles s_{2,0} are at about 0.170 and 0.189.
- At (1.8, 1.8) the nearest pole is s_{3,0} = log₃3.24 − 1 ≈ 0.070. This point also has the largest stalled
  remainder (9·10⁻²) and is not mentioned.

*Fix:* include (1.8, 1.8).

**M6. References.**
- Conrey–Keating is named in the cover note as the closest method but is not cited in main.tex.
- Goldston–Suriajaya and Vaughan are missing (see S3).
- `\bibitem{Tenenbaum}` is never cited.

**M7. The theorem leaves two definitions implicit.**
- It should state that (sζ(s+1))^κ in Φ_r is the principal branch, equal to 1 at s = 0.
- It should state that D^{(p)}(s_{p,m}) means the analytic continuation of D/F_p.

### EXPOSITORY

- **E1.** §4: at (√2, −√2) "the remainder is P₂ alone" should read "the prediction is P₂ alone".
- **E2.** Two steps are asserted without a reason; each needs one line:
  - 𝔖 ≪ h^{θ+ε} in step (a): for p | h, (|zw|/p)^k ≤ h^{log_p|zw|−1}, and C^{ω(h)} ≪ h^ε.
  - E(s) ≪ log(|t|+2) on Γ in step (c): Γ approaches the poles on Re s = 0 at distance ≍ 1/log|t|.
- **E3.** The proof of Lemma 1 says the closed form "was checked by enumeration". Numerics are not certification.
  The geometric-series derivation is the proof, and it is correct (I re-derived it).

## What I checked

- **Lemma 1.** I re-derived E_p(z, w; h) by cases v_p(n) < k, = k, > k. Numerically, for three random (z, w) with
  |z|, |w| < 2, p ∈ {2, 3, 7} and k ≤ 3:
  - f_p(k) = α₀ + α₁(zw/p)^k holds to 10⁻¹⁵;
  - the mean-one identity holds to 10⁻¹⁵;
  - f_p(0) = 1 − κ/p² + O(p⁻³), checked at p ≈ 10⁴ and 10⁵.

  The Lean α₁, written in q, equals the paper's α₁.
- **Lemma 2.** I checked the expansion F_p(1 − X)(1 − X/p)^κ = 1 + O(p⁻²(1 + |X|)²), and the bound p ≤ 13 for poles
  in Re s > −1/2 (from |zw| < 4 and |zw| > √p).
- **Residue at s = 1** gives H/(r+1).
- **Residue at s_{p,m}** gives α₁/log p · D^{(p)}.
- **c_{r,0}** is −E(0)/(2Γ(1+κ)), and the E(0) formula holds.
- **The Remark at (0, 0).** E′(0) = 0, checked numerically for each e_p. The constant is ½(1 − γ − log 2π).
- **κ = 0 (z = 1).** The expansion gives the exact constant −½, and α₁ = 0, so P_r = 0.
- **Hankel step.** The substitution exponents check, and so does the Taylor remainder integral
  ≍ (log H)^{Re κ−J−1}, for all signs of J − Re κ + 1.
- **Contour and constants.**
  - c₀ ≤ c₁/5 < c₁/4, which is needed because log(|t|+2)/log(|t|+4) ≥ ½. So Γ + 1 lies inside MV 6.7.
  - With δ < c₁/log 5, ζ(1+s) has no zero in |s| < δ.
  - The pole bookkeeping is complete: no pole lies between Γ and the cut, no pole is inside the loop, and poles of
    distinct primes on distinct vertical lines stay a positive distance apart in D^{(p)}.
  - Horizontal segments: OK.
  - Step (f): with the split at exp(√log H), both parts are O(exp(−c′√log H)).
  - The m-series converges absolutely for r ≥ 1.
- **Table.** `scripts/table.py` reruns, using a copy that writes only to the scratchpad, and reproduces
  `data/table.tex` **byte-identically**. Every number in §4 traces to the script.
- **Compile.** `tectonic main.tex` compiles with no warnings.
- **Cover note.** Checked against main.tex, A12 and STATUS.md.
- **Bibliography.** DDNS checked against arXiv; Goldston checked against A4.

## What I did not check

- The cited books themselves (MV, Titchmarsh, Hardy–Riesz, Whittaker–Watson, Lau–Wu). I relied on A12's record of
  them.
- The content of DDNS Thm 1.2.
- The exact title of Goldston 1990.
- The Lean build. I read the statements of `localRatio_eq` and `local_mean_one` only.

**One-line verdict:** the theorem and proof hold up (no fatal or proof-level finding), but the paper is not ready
to send until the two wrong references (S2, S3), the script artefact in the H = 10⁶ column (S1) and the
out-of-date cover note (S4) are fixed.
