# Third adversarial reading: `research/paper-map/main.tex` ("Where the parity barrier sits")

*Reader: a fresh model instance (Claude) working from `prompts/02`. It is not a person. Date: 8 Dec 2026.*

**Revision read:** `e3e3934` (B28). The reading began on `9b24b2c`/`1a2910d`. Commit `e3e3934` landed during the
reading and changed 20 lines of `main.tex`: the §1 "Twin primes" paragraph and App. B. Those lines and
`BarrierDense.lean` were then read in full. HEAD was rebuilt into a scratch directory with tectonic: 23 pages, no
errors, `git status` clean afterwards. Line numbers below refer to `e3e3934`.

I formed my verdict before opening the two earlier readings. §4 checks whether their FATAL and SERIOUS items are fixed.

Classification: **FATAL** (false as printed, or a do-not-claim violation), **SERIOUS** (mislabelled or overstated
status, or a hypothesis missing from a label), **MINOR** (imprecision, layout, stale numbers).

## 0. Verdict

- **FATAL:** none found. Every mathematical identity I re-derived holds. Every Lean name cited exists and says what
  the text says, with the caveats below. Every caption number I checked matches its data file. No item on the
  do-not-claim list is violated.
- **SERIOUS:** three. Each one misstates the status of a statement, and the third was reintroduced by the B28 repair.
- **Readiness:** not ready to hand to a human expert yet. It is close. After S1–S3 and the cheap MINOR items it is
  ready.

## 1. SERIOUS

**S1. The reading status of the 43-result catalogue is misstated** (abstract l. 54; §5 l. 594).

- *What the paper says:* "read by an AI reader, several only in their introductions" (abstract) and "model readings,
  several only of introductions" (§5).
- *What the record says:* A17 (`literature-rounds/2026-12-08/A17-catalogue-of-parity-breaks.md`; ROADMAP §2.28)
  read 11 sources in full sections. About 20 were read as **abstract only**. Several are **"read (cited)"**: they
  were seen only as quoted inside another source, for example Fouvry–Iwaniec (#5), Duke–Friedlander–Iwaniec (#23) and
  Piatetski-Shapiro (#21).
- *A second problem:* not all 43 are parity-breaking prime results. #25, Merikoski/Pascadi P⁺(n²+1), "detects a large
  prime *factor*, not prime values". #13 is a spin statement. Yet §5 cites Merikoski [Mer23], the P⁺(n²+1) paper, not
  opened, as a source of parity-breaking bilinear information.
- *History:* the wording came from the first reading's suggested fix (C6). It was never checked against A17.
- *Replacement, abstract:* "a catalogue of 43 results we collected that bear on parity (an AI reader read 11 of them in
  part, about 20 only in their abstracts, and the rest only as cited by other sources)".
- *Replacement, §5:* "We collected 43 such results (an AI reader read 11 in sections, about 20 only in their
  abstracts, the rest as cited elsewhere; Appendix~\ref{app:bib})".
- *Replacement, l. 598:* replace `Merikoski \cite{DFI95,Mer23}` by `Merikoski \cite{DFI95,Mer25}`, adding the `Mer25`
  bibitem from `refs-verification.md` (the Gaussian-primes paper, read §1). Otherwise drop Merikoski from the
  parity-breaking list.

**S2. The Siegel-zero route is stated with the wrong hypothesis, and it rests on a source not opened** (Fig. 15 box
l. 647; Fig. 14 caption l. 620; glossary l. 826; Fig. 9 row 9).

- *What the paper says:* "a Siegel zero … would imply twin primes" (glossary), and "a Siegel zero" in the Fig. 15 box,
  which has a solid "theorem" arrow.
- *What Heath-Brown proved:* a single exceptional zero gives nothing about infinitude. Heath-Brown 1983 assumes an
  infinite sequence of exceptional characters, i.e. Siegel zeros approaching 1.
- *Status:* `refs-verification.md` marks HB83 "not opened (LITERATURE: memory)". The second reading's S4 asked to
  "open HB83 or downgrade its arrow" before submission. Neither has been done.
- *Replacement, glossary:* "… a hypothetical real zero very close to $1$ that GRH excludes (an infinite sequence of
  such zeros would imply twin primes, Heath-Brown \cite{HB83}; source not opened)".
- *Replacement, Fig. 15 box:* "infinitely many Siegel zeros (exceptional characters)".
- *Replacement, Fig. 14 caption:* "Only Siegel zeros \cite{HB83} (an infinite sequence; excluded by GRH)".
- *Recommended:* open HB83 and record the statement in LITERATURE.md.

**S3. The twin-barrier label again omits half of its Lean hypotheses, and the repaired statements have had no
statement check** (l. 200–204; App. B l. 850–854).

- *What the label says:* "\LeanH{binary Chowla in progressions}".
- *What the theorem needs:* the theorem now cited is `parity_barrier_twins_dense` (`BarrierDense.lean`). It takes
  `hyp_chowla_typeI' θ`, which is open and uses combined moduli d₁d₂ ≤ x^θ. It **also** takes `hyp_twinsDense`, which
  is open and *stronger than the twin prime conjecture*. The parenthetical sentence mentions the second hypothesis;
  the label does not. This is the second reading's S1 again, reintroduced by the B28 repair.
- *Statement check:* `BarrierDense.lean` was written after the 8 Dec statement check (`2026-12-08-lean-statement-check-1a2910d.md`), and
  no reader has checked its statements. The previous version passed the compiler and was found to be trivially true
  (B28).
- *What I checked:* I read the new statements. The sparse counterexample (weights 1/p, 1/twinCount) is excluded: the
  weights are now bounded in [0, 2] and detection is at density x/log x (resp. x/log² x). The proofs do use Selberg's
  weight (resp. the gap-2 weight).
- *What I did not settle:* whether some other cheap pair of weights proves the conclusion without the λ/Chowla
  hypothesis. B28 itself says that necessity is not proved. For θ < 0 both theorems hold trivially (empty sum), which
  is harmless.
- *Replacement, l. 200:* "… So for twins the barrier is a theorem \emph{under Chowla}: a procedure that sees only sieve
  data and recognised twin pairs at their true density would, assuming binary Chowla in progressions, refute the
  quantitative twin prime conjecture \LeanH{binary Chowla in progressions; statement check pending}. (Stated as a
  barrier, the Lean theorem also assumes that twins have density $\gg x/(\log x)^2$, which is open.) …"
- *Required:* run `prompts/08` on `BarrierDense.lean` before this sentence carries a [Lean] label to an expert.

## 2. MINOR

- **M1. Fig. 1 layout** (l. 88–108). The sieve grid and the plot render one above the other (p. 3), but the caption
  says "Left … Right". Replace "Left:" with "Top:" and "Right:" with "Bottom:". Alternatively, shrink the plot and put
  the legend inside it so that the two panels fit side by side.
- **M2. Stale count** (l. 801). `\nErrata` is 26, but ERRATA.md now has B1–B28. Regenerate `numbers.tex` (only the
  counting lines are needed), or write "28 errata entries as of 8 Dec 2026".
- **M3. App. B intro** (l. 841). "The check … by a second reader is pending" is no longer true. Replacement: "The
  statements were checked against their informal readings by a fresh AI reader on 8 Dec 2026
  (`reviews/2026-12-08-lean-statement-check-1a2910d.md`), except the `*_dense` barrier theorems and `gap2Gen_*`, which
  were added after that check; no person has checked any statement." Update the [Lean] legend (l. 239) to match.
- **M4. Digit polynomials** (l. 548–549). "differ by a multiple of $T-10$ whose coefficients are the carries \Lean":
  Lean proves only the divisibility (`digitPoly_mul_sub_dvd`). Replacement: "differ by a multiple of $T-10$ \Lean{}
  (its coefficients are the carries, as the example shows)".
- **M5. Precision budget** (l. 501). "(checked numerically, claim T11)" overstates. T11 is DATA with no verdict: it
  compares the scaling exponent between 2·10⁵ and 2·10⁶, and the constants are not tested. Replacement: "(the scaling
  in $r$ compared with data, no verdict: claim T11)".
- **M6. Murty–Vatwani** (l. 670). θ is undefined. Replacement: "… to level $x^{1-\theta}$, together with
  Elliott--Halberstam for the primes at level $x^{\theta}$."
- **M7. Takeaway** (l. 208–209). "persists at every level short of Elliott–Halberstam's" suggests that it stops at EH.
  Fig. 5 says the barrier holds at every level. Replacement: "More level alone is not enough: below
  Elliott--Halberstam's level the ambiguity is a whole function space, and even under EH one unknown parameter remains
  \cite{Fo05,FM24,Bom76}."
- **M8. Glossary, Type II** (l. 815–816). "what breaks parity" is too strong; compare the do-not-claim item F7.
  Replacement: "the kind of information that can break parity (\S\ref{sec:typeII} …)".
- **M9. Zeros of gen** (Fig. 16 caption l. 717; text l. 730–731). The caption says "the rest roughly around $|z|=2$".
  `zeros_gen.dat` (x = 10⁷) shows that 10 of the other 21 zeros lie at 1.60 ≤ |z| ≤ 1.86, all in the left half-plane.
  The text says "no zeros near that line", with no threshold. The script uses |Re z| < 0.25, and the nearest true zero
  inside |z| < 1.95 is −0.391 ± 1.820i.
  - Caption replacement: "the rest at $1.6\lesssim|z|\lesssim2.2$, first in the left half-plane".
  - Text replacement: "none within $0.25$ of the axis (the nearest is at $\operatorname{Re}z\approx-0.39$) \num".
- **M10. Selmer paragraph** (l. 565–570). This is M3 of the second reading, not applied:
  - 2-parity over ℚ is Monsky (1996); DD10 proves p-parity for all p.
  - "Markov-chain methods …" has no citation.
  - "Selmer parity is the size of an alternating matrix mod 2" is a statement about the random model (or about
    2-descent via Cassels–Tate). Prefix it "In the random-matrix model," or label it \heur.
- **M11. Fig. 10 legend** (l. 446). The bars show as dashed lines in the legend. Add `area legend` to the two ybar
  plots, or use `legend image post style`. This is D6 of the second reading, not applied.
- **M12. Fig. 15 layout.**
  - The status text under the joint-law box overlaps the dashed arrow (p. 14). Use `anchor=north` with
    `yshift=-2pt`, or place it above the box.
  - "a face of core name 3" points forward to a list the reader has not yet seen. Write "the Selmer form of the
    polynomial core (§6)".
- **M13. Pinpoint citation from an unopened source** (l. 458). "[MRT19, footnote 4]": MRT19 is "via report", and
  LITERATURE records the footnote "per A9". Replacement: "(the $h=0$ term dominates; Matomäki–Radziwiłł–Tao, as reported
  in our reading A9 \cite{MRT19})", or open MRT and keep the pinpoint.
- **M14. FI box in Fig. 15** (l. 645). STATUS.md says FI's basic (R) does not apply to {p+2}, because the sequence is
  not squarefree-supported. FI's Theorem 2 with (R3) and (9.1)–(9.2) is needed. The box omits this.
  Replacement: "Friedlander--Iwaniec: level $>x^{2/3}$ \emph{and} bilinear condition (B) for $p+2$ (with FI's side
  conditions)".
- **M15. Fact 1(b)** (l. 346–347). The left-half-plane clause lacks the qualifier carried by the Lean theorem.
  Replacement: "… on any compact set of the open left half-plane inside $|z|<2$ the ratio tends to $\infty$ (in the
  form $|\mathrm{gen}_x(z)|\le\varepsilon|\mathrm{gen}_x(-z)|$ eventually)".
- **M16. Trinity** (l. 265–266). "the average of $\omega^{\Omega(n)}$ is of size $x(\log x)^{-3/2}$" is the size of
  the *sum*. Write "the sum of $\omega^{\Omega(n)}$ over $n\le x$". The same slip appears for λ in the preceding
  clause.
- **M17. Bibliography statuses disagree with LITERATURE/A17.**
  - FI98a: the bib says "not opened"; A17 #1 read l. 100–195.
  - FI98: the bib says "via report"; LITERATURE row FI98-p1046 says "per A10 (read)", and the paper quotes p. 1046
    verbatim.
  - Spe90 has "[abstract only]", a status the App. C legend does not define.
  - Align the statuses, and add "abstract only" to the legend.
- **M18. Zeros takeaway** (l. 735). "A breakthrough … would be a theorem keeping zeros away from the imaginary axis"
  reads as sufficiency, which is not shown. Replacement: "could take the form of a theorem …".

## 3. What was re-derived or checked and found correct

**Identities and arithmetic (re-derived):**
- Legendre example: 22 and 2.
- f₃: non-negative, zero at primes, mean 1 + O((log x)^{−3/2}).
- Every Selberg–Delange coefficient vanishes at z = −1, because of the 1/Γ(z−k) factors.
- The sizes 13.8^{−1/2} = 0.27 and 13.8^{−3/2} = 0.019.
- Reflection identities: Selberg's fake is even; the gap-2 fake is odd; the twin cell lies in the even part on
  w = −z.
- Precision-budget exponents.
- The digit example: 17·18 = 306, quotient −(2T+5).
- The edge-zero prediction: −8169·0.1/(21780·1.9) = −0.0197.
- Window fractions: 164/78498 and 33/8169.
- Twin counts: 8169 by both conventions (p ≤ 10⁶, and p + 2 ≤ 10⁶), recomputed.

**Selmer moments:** in the Poonen–Rains limit law, conditional on even and on odd parity, E[2^{ms}] = ∏(1+2^i) for
m = 1…6 (computed). Both conditional laws in `selmer.dat` sum to 1 and give 3 and 15.

**Data against captions:**
- `footratio.dat`: parity footprint 0.73 → 0.53 → 0.35, trinity 2.71 → 3.08 → 3.39.
- `fork.dat`: 0.30% at s ≥ 8.6.
- `ratio.dat`: cut at |z| = 1.848.
- `zeros_fake.dat`: exactly 4 zeros with |z| < 1.95, all on the axis (±0.00072i, ±1.260i).
- `zeros_slice.dat`: none near the axis.
- `typeIrel.dat` and `numbers.tex`.
- The script lines that generate the zero counts, the fork threshold and the footprints.

**Lean:**
- Every name in App. B exists.
- Read Spectrum, Barrier, BarrierDense, HalfPlane (P1 compact theorems), Hypotheses (`hyp_selbergDelange`, `sdConst`),
  Trinity, Alternating, DigitPoly and LeeYang.
- The paper's sentences match them, except the items in S3, M4 and M15.

**Do-not-claim list (KNOWLEDGE §0b):**
- Sawin–Shusterman carries its hypotheses.
- KPP is stated for Goldbach only.
- "no known integer analogue" is used, not an absolute claim.
- Selberg–Delange is stated for |z| ≤ R < 2.
- There is no novelty claim for P1.
- There is no numerical evidence for TPC (Fig. 10 says "illustration, not evidence").
- RH and GRH are not used.
- Tao's theorem is not applied to e^{iθΩ}.

**Rendering:** viewed pages 3–16 at 70 dpi. All takeaway boxes render.

## 4. Check against the earlier readings

| earlier item | status at e3e3934 |
|---|---|
| 2nd F1 boxes missing | fixed |
| 2nd F2 Maynard–Tao | fixed (box and Fig. 14) |
| 2nd F3 fake zeros | fixed (restricted to \|z\| < 1.95; 4 zeros, all on the axis); the companion "true functions" sentence is still vague (M9) |
| 2nd F4 joint-law arrow | fixed (dashed, caption) |
| 2nd S1 twin-barrier hypotheses | fixed at 9b24b2c; **regressed at e3e3934** (S3 above) |
| 2nd S2 "equivalent faces" | fixed ([heur], "no implication … proved") |
| 2nd S3 Murty–Vatwani | fixed in substance; θ undefined (M6) |
| 2nd S4 [lit] legend / HB83 | legend fixed; HB83 still "memory" behind a solid arrow (S2 above) |
| 2nd S5 level ruler | fixed in the figure; takeaway still blurred (M7) |
| 2nd S6 "no integer version" | fixed |
| 2nd S7 floor/collapse citations | fixed (MRT fn. 4, KPP); fn. 4 from a source not opened (M13) |
| 2nd S8 log averages | fixed |
| 2nd S9 expositions, uncited bib | fixed (FI10, Sel91, Ten15 cited; no uncited items) |
| 2nd M3 Selmer attributions | not applied (M10) |
| 2nd D6 layout (Fig. 10 legend, Fig. 15 overlap) | not applied (M11, M12) |
| 1st C1–C5, C7–C16 | fixed, as recorded by the second reading; C6's replacement text is itself inaccurate (S1 above) |

**New in the revisions since the second reading, and wrong:** S3, from the B28 repair. Also the stale `\nErrata` (M2),
which predates B27/B28.

## 5. What I did not check

- I opened no primary source. MRT's 8/33, KPP's (log N)^{6+ε} and √H, FI's quote and conditions, Ford–Maynard's
  function-space claim, Helfgott's formula, the Poonen–Rains alternating-matrix model and HB83 were checked only
  against LITERATURE.md, refs-verification.md and the A-round reports.
- I did not rerun `make_figures.py` or `lake build`.
- I did not try to prove the `*_dense` barrier theorems without their λ/Chowla hypotheses. The question whether they
  are non-trivial is still open (S3).
- I did not look at pages 17–23 as images; I read them as text.
