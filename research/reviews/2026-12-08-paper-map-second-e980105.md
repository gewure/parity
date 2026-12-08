# Second fresh reading of `research/paper-map/` ("Where the parity barrier sits"), HEAD e980105

*Reader: a fresh model instance (Claude) with no session context, briefed by the session that wrote the paper; a
model, not a person. `research/paper-map/` is byte-identical at fc58591 and e980105. Standards: `prompts/02`, `prompts/04`.
I formed the verdict below before opening the first reading (`2026-12-08-paper-map-didactic-64f0bae.md`) and used that
reading only for the check in §5.*

Classification: **FATAL** (false as printed, or a do-not-claim violation), **SERIOUS** (mislabelled, overstated,
unsupported, or a citation used for something it does not say), **MINOR**, **DIDACTIC**.

**Verdict:** not ready. The revision fixed most first-round items, but it brought in three false statements
(Maynard–Tao k unrestricted; "all fake zeros on the axis"; the joint law arrow drawn as a theorem). On top of that, every
takeaway box, including the label legend, is missing from the PDF.

---

## 0. Build

`tectonic main.tex` compiles to 21 pages (STATUS says 17), with no errors. `pdftoppm` renders every page, and I looked at
all 16 figures and Table 1.

## 1. FATAL

**F1. Every `takeaway` box is missing from the PDF.** This holds for the committed `main.pdf` and for a fresh build.
`pdftotext main.pdf | grep "Machine-checked"` finds nothing. Seven boxes are lost: "What is known about twin primes",
"Why λ cancels on the multiples of every d", "The wall in one sentence", "How sure is each statement? Five labels", the
trinity takeaway, and "What the zeros say". The pages show a blank gap where each box should be. The reader therefore
never sees what [Lean], [lit], [here], [num] and [heur] mean, and every label in the paper loses its meaning. The cause
is l. 33: `\colorbox{soft}\bgroup … \egroup` passes the single token `\bgroup` as the argument of `\colorbox`, and
the content is silently dropped. The log shows no error.
**Replacement (tested in a scratch copy: all seven boxes render, shaded):**
```latex
\newsavebox{\takebox}
\newenvironment{takeaway}{\par\smallskip\noindent\begin{lrbox}{\takebox}\begin{minipage}{.97\linewidth}\smallskip\small}%
  {\smallskip\end{minipage}\end{lrbox}\colorbox{soft}{\usebox{\takebox}}\par\smallskip}
```
Any earlier reading made from the PDF, rather than the source, has missed these boxes.

**F2. The Maynard–Tao statement is false (§1 box, l. 69–70).** "among any admissible k shifts, at least two give primes
infinitely often". With k = 2 and the admissible pair {0, 2}, this is the twin prime conjecture. The result holds only
for k large enough; Polymath8b's k = 50 is what gives the gap 246.
**Replacement:** "for every sufficiently large k (k = 50 suffices, which gives the gap 246), every admissible set of k
shifts contains at least two that are simultaneously prime infinitely often."
Fig. 14 caption ("two primes among k shifts without saying which") should also say "for large k".

**F3. "The fake's zeros (orange) all lie on the imaginary axis at x = 10⁷ [num]" is false (Fig. 16 caption; §7
"The fake's zeros lie on the imaginary axis").** `data/zeros_fake.dat` has 22 zeros. Six are on the axis, at ±0.00072i,
±1.260i and ±2.014i. The other 16 are off it, at ±0.537 ± 1.911i, ±1.110 ± 1.685i, ±1.617 ± 1.305i and
±1.989 ± 0.759i (moduli 1.98 to 2.13). The figure itself shows them on the ring. An independent check at x = 10⁶ (roots
in u = z² of the even part) gives the same structure: the three smallest u-roots are real and negative, and the rest are
complex. The first reading's C8 ("all 22 orange zeros have |Re| < 10⁻³⁶") was wrong. The revision applied it, and so
introduced this error.
A related claim, "The true functions have no zeros near that line [num]" (§7), fails at |z| ≈ 2: gen₇ has a zero at
0.116 ± 1.978i.
**Replacement:** "Inside |z| < 1.95 all of the fake's zeros lie on the imaginary axis at x = 10⁷ [num]; further out
they join the ring near |z| = 2. On the axis the fake is a real function, so every sign change is a zero [Lean]."
In §7: "Inside |z| < 1.95 the fake's zeros lie on the imaginary axis … the true functions have no zeros near that
segment [num]."

**F4. Fig. 15 draws "joint Selberg–Delange law ⟹ HL" as a solid arrow, and the caption says "Every solid arrow is a
theorem ([lit], or [Lean] where marked)".** It is not a theorem. The Lean docstring of `hyp_jointSelbergDelange`
(`Hypotheses.lean`) says the law gives Hardy–Littlewood only "provided additionally ∂z∂w F(0,0) > 0, which the hypothesis
as stated does not force", and "Reduction to hyp_twinAsymp: target R2, not yet proved" (`lean/STATUS.md` R2: "hard").
**Replacement:** make the arrow dashed, with the label "would imply HL if ∂z∂wF(0,0) > 0; reduction not yet proved".
Caption: "Solid arrows are theorems ([lit], or [Lean] where marked). Dashed arrows are not proved here: the joint law
needs an extra positivity condition, and the Selmer arrow is the Selmer form of the core."

## 2. SERIOUS

**S1. The twin barrier is labelled with only half of its Lean hypotheses (§1 "Twin primes", l. 197; App. B l. 832).**
`parity_barrier_twins` takes `hyp_chowla_typeI θ` **and** `hT : TwinPrimeConjecture` (`Barrier.lean` l. 155). Without
TPC the constant weight does not "detect twins", and the statement is vacuous. The paper writes "[Lean, assuming binary
Chowla in progressions]". Two ways to fix it:
- cite `twin_detector_refutes` (Chowla only: "a Type-I-invariant twin detector, together with binary Chowla in
  progressions, would refute the twin prime conjecture"); or
- write "[Lean, assuming binary Chowla in progressions and that twin primes exist]".

App. B: "`parity_barrier_twins` (`hyp_chowla_typeI`, and the twin prime conjecture itself): if twins exist, no
pair-sieve-invariant procedure detects them; `twin_detector_refutes` (`hyp_chowla_typeI`): such a detector would refute
the conjecture."

**S2. "The core, under three names … three equivalent faces" (§6, l. 649–658) is an unproved and unlabelled
equivalence.** Nothing in the repository proves that FI's (B) for p+2, Murty–Vatwani's condition and λ on k²−1 at the
edge are equivalent. MAP.md asserts it, with no derivation. Rule 8 requires a label.
**Replacement:** "Removing what is classical from these routes leaves, in our reading, one missing idea that appears
under three names [heur]; we do not prove any implication between them:". Fig. 15's dashed arrow, "equivalent to core
name 3", needs "[heur]" or the words "a form of".

**S3. Murty–Vatwani is misstated (§6 item 2; Fig. 15 box).** "Λ(n)μ(n+2) balanced in arithmetic progressions, i.e.
Σ_p λ(p+2) cancels, uniformly in progressions." `LITERATURE.md` (MV, read by a model from the archived PDF) records
something else. MV's hypothesis (1.4) is that Λ(n)μ(n+h) is equidistributed in APs *relative to its mean*, at level
x^{1−θ}. Combined with EH at x^θ, this gives ΣΛΛ ~ 𝔖(h)(x − ΣΛ(n)μ(n+h)), and twins follow using only the *trivial*
bound on the last sum (Thm 1.1(b)). So the hypothesis is about distribution in APs, not cancellation of the sum. The
"i.e." also swaps μ for λ, which rule 9 treats as a different object.
**Replacement:** "Distributional: Λ(n)μ(n+2) equidistributed in arithmetic progressions to level x^{1−θ}, relative
to its mean (Murty–Vatwani's (1.4)); with Elliott–Halberstam at level x^θ this gives twin primes [lit]." Fig. 15 box:
"Elliott–Halberstam *and* Λ(n)μ(n+2) equidistributed in progressions (Murty–Vatwani)".

**S4. The [lit] legend no longer matches the bibliography.** The legend (l. 234) says "Our reading of the source was
done by an AI reader". About half of the bibliography is marked "not opened". That includes sources used for central
statements:
- HB83 (Siegel zero ⟹ twins: a solid "theorem" arrow in Fig. 15, from "memory" per refs-verification);
- Chen73, Bom65, Vin65, EH70, HL23, BFI86, LY52, Mon73, FIw97, GT08, Pel78/Sti97;
- FI98 itself, which is "via report".

AGENTS rule 11 ("cite only what has been read") is met only through this transparency.
**Replacement for the legend:** "[lit] From the published literature. Someone else proved it; we cite where. Where we
opened the source, the reading was done by an AI reader, not a person; some standard results are cited without the
source having been opened. The status of each source is in Appendix C."
Before submission, either open HB83 or downgrade its arrow.

**S5. The level ruler (Fig. 5) and its takeaway overstate and blur the level.** "Only at full level does it shrink to
one unknown parameter (Bombieri)". The dot is at 1. Tao's notes (TaoB, per `LITERATURE.md`) say this happens *under
EH*, that is, at level x^{1−ε} for every ε. The do-not-claim list forbids "Type-I data to level 1".
**Replacement:** "and only under Elliott–Halberstam (level x^{1−ε} for every ε > 0) does it shrink to one unknown
parameter". Move the dot to "1⁻" or label it "EH".
The takeaway "More level does not help" contradicts the caption ("More level is valuable") and FI's sieve.
**Replacement:** "More level alone does not remove it".

**S6. Fig. 9 says "no integer version (§4.6)".** The do-not-claim list forbids "Pellet has no integer analogue" in
absolute terms.
**Replacement:** "holds there; no known integer analogue (§4.6)".

**S7. The averaging floor and collapse are labelled [lit] with no citation (§4.2 items 1–2).** MAP.md attributes the
floor to MRT ("the h = 0 term dominates"). The "√H exceptions" has no source in the paper or in MAP.md.
**Fix:** item 1: "… even under GRH (the h = 0 term dominates; Matomäki–Radziwiłł–Tao [MRT19]) [lit]". For item 2, cite
the source, or relabel it [here] or [heur].

**S8. The precision budget slides to logarithmic averages (§4.4).** "Entropy methods save a small power of log x, and
only on the unit circle." The known savings (Tao; Helfgott–Radziwiłł; Pilatte) are for *logarithmically averaged*
correlations, not for the natural average G_x. Rule 9 names "logarithmic averages" as a different object.
**Replacement:** "entropy methods save a small power of log x for logarithmically averaged sums, and only on the unit
circle [lit]."

**S9. An expository referee will ask where the standard expositions of parity are.** None is cited or discussed.
*Opera de Cribro* [FI10] is in the bibliography but never cited. There is no mention of Tao's "parity problem in sieve
theory" exposition or of Harman's *Prime-detecting sieves*. The paper needs a "Relation to existing accounts" paragraph,
or at least the FI10 citation at §1 and §4.5. Five bibliography entries are uncited: FI10, Mer25, DF09b, Gr12, CK15.
Cite them or delete them.

## 3. MINOR

- **M1.** The fake's zeros "on the boundary of Fig. 7": see F3. Also, §7's "much weaker than the Lee–Yang theorem" is
  right, but "magnets with an up/down symmetry" should be "ferromagnets". Antiferromagnets have the symmetry, and the
  circle theorem fails for them.
- **M2.** Fig. 13: "*identical* moments E[2^{ms}] for every m". At size 60/61 they are not identical. My exact
  computation with the script's `law` gives a relative difference of 3·10⁻¹⁹ at m = 1, 3·10⁻¹⁰ at m = 30 and 3·10⁻⁷ at
  m = 40. At size 6/7 they differ visibly (2.969 vs 2.984).
  **Replacement:** "identical moments in the limit (Poonen–Rains [lit]); at size 60/61 the first three agree to 10⁻¹⁸
  [num]."
- **M3.** §4.7: the 2-parity over ℚ is Monsky (1996); DD10 proves p-parity for all p. Citing DD10 alone is acceptable,
  but "Dokchitser–Dokchitser proved …" for 2^∞ misattributes it. "Markov-chain methods obtain parity by counting prime
  factors mod 2" has no citation. "Selmer parity is the size of an alternating matrix mod 2" is a statement about the
  model and should say so.
- **M4.** §4.6 / Fig. 12 text: "a model literature search found no treatment of carries in multiplication and
  factorisation [DF09]". DF09 is about carries in *addition*. The citation is attached to a negative finding it does not
  support.
  **Replacement:** "Carries in addition are well studied (Diaconis–Fulman [DF09]); a model literature search found no
  treatment of carries in multiplication and factorisation."
- **M5.** "forgets multiplication entirely [num]" (Fig. 12) and "carries erase all multiplicative information [num]"
  (Table 1) are too strong for a finite experiment. Use "no correlation detected up to … [num]".
- **M6.** Abstract: "several only in their introductions". §5: "many only of introductions". Pick one, the true one.
- **M7.** Fig. 4 caption: "all three agree to within 0.3%" holds only for s ≥ 8.6 (`fork.dat`; at s = 6 it is 1%). The
  number is typed, not generated (rule 6).
  **Replacement:** "agree to within 1% for s ≥ 6 and 0.3% at s = 10", with the numbers generated as macros. The same
  applies to "nineteen … twenty-four" in §10 (ERRATA has B1–B26 without B24, and not all are from outside readings):
  generate the counts or date them.
- **M8.** §2: "the average of λ cancels beyond every power of log x" because "1/Γ vanishes at −1". Strictly, this needs
  every coefficient of the Selberg–Delange expansion to vanish at z = −1 (1/Γ(z−k) at −1−k). Say so in a clause, or say
  "this is the prime number theorem with classical error term".
- **M9.** Fact 1(c) has no label. Add [Lean] (`selbergGen_even`).
- **M10.** In refs, "Radziwiłł" prints as "Radziwi". The ł glyph is missing in ec-lmr10 under tectonic (refs.tex l. 5
  and 40). Use `Radziwi{\l}{\l}`.
- **M11.** STATUS says 17 pages; the build has 21.
- **M12.** Table 1: "a symmetry flipping λ that commutes with +2 … λ(n+c) = −λ(n)". c is undefined, and the argument
  assumes the symmetry is a translation. Say so.
- **M13.** §4.3: "an exceptional set of density at least (log x)^{−1+o(1)}, and every twin prime is in it [lit]". The
  density bound is trivial, because the primes are in the set. Drop the [lit], or state the actual density
  (≈ log(lower end)/log(upper end) of the window).
- **M14.** Repo-internal (not in the paper): KNOWLEDGE §0b item 0 says "the component of G(z, −z) *odd* under the joint
  reflection". The paper (§6) and MAP say *even*. The paper is right. The twin cell (1,1) has a+b = 2, so it lies in the
  even part, which the gap-2 fake erases. KNOWLEDGE should be corrected.

## 4. DIDACTIC (non-specialist reader) and layout

- **D1.** §2 (trinity) uses z^{Ω(n)}, Selberg–Delange and 1/Γ before §3 introduces the generating function. Either move
  §2 after §3, or open §2 with one sentence: "(The tool, made precise in §3, is the average of z^{Ω(n)}.)"
- **D2.** P_x(w) (Fig. 16, "twin slice") is never defined. Add to §3: "P_x(w) = Σ_{p ≤ x} w^{Ω(p+2)}, the
  shifted-prime slice; its w¹ coefficient is the twin count."
- **D3.** Fig. 6 shows that at x = 10⁷ the *parity* footprint is still about 35% of π(x). A reader will ask how this
  can be "invisible". Add to the caption: "At these sizes both footprints are comparable to π(x); only the trend
  separates them, and the separation is logarithmically slow."
- **D4.** Table 1 cites "the project roadmap §2.3–§2.30". A journal reader cannot follow that. Give one reference per
  row, or move the rows that need repository context (Hückel, Bose–Einstein, bootstrap, diffraction) to an online
  supplement. "keep all of Ω … no new information" is opaque, because the table of Fig. 8 *does* contain the twin
  count. Say what was dead: "the phases e^{iθΩ} carry exactly the table of Fig. 8, and estimating them needs the same
  inputs."
- **D5.** Fig. 14: define "prime condition" as a *prescribed* condition. Otherwise Maynard–Tao (one variable, two primes
  among k unspecified shifts) visibly sits in the "empty" cell. The "also empty: … degree 2 (Landau)" note sits under a
  non-empty cell and reads as a contradiction. Make it a separate footnote.
- **D6.** Layout:
  - Fig. 1 (right): the legend covers data points.
  - Fig. 4: the y-label overlaps the tick labels, and the legend covers the curves at s ≈ 5–10.
  - Fig. 10: the legend shows dashed and solid *lines* for bars (use `area legend` for the ybar plots).
  - Fig. 11 (left): the "primes" label sits on the k = 2 bar.
  - Fig. 15: the label "equivalent to core name 3" is unreadable behind the Selmer box, and "implies HL" overlaps the
    arrow.
  - Fig. 9: the side notes of rows 8 and 9 collide.
  - Overfull boxes at l. 127, 798 and 800.
- **D7.** Fig. 3 is correct but carries one identity; the right panel adds nothing beyond "mirror image". It could be
  folded into the multiples box once F1 is fixed.

## 5. Check against the first reading (64f0bae)

| first reading | status now |
|---|---|
| C1 KPP for pairs | fixed (Goldbach only) |
| C2 Sawin–Shusterman hypotheses | fixed |
| C3 "formally verified" | fixed (but the legend is invisible, F1) |
| C4 twin barrier unconditional | fixed in the text; the Lean label omits the hypothesis hT : TPC (S1) |
| C5 cell placements, GMPP26 | fixed (dagger); Fouvry–Iwaniec still "not opened" |
| C6 "the 43 known" | fixed; "several" vs "many" (M6) |
| C7 [lit] legend | revised, but now claims AI reading for sources marked "not opened" (S4) |
| C8 fake zeros [Lean]→[num] | applied, but its premise ("all 22 on the axis") was false; now F3 |
| C9 Fact 1 | fixed (matches `selberg_ambiguity_*_compact`); (c) unlabelled (M9) |
| C10 Fig. 5 dial | fixed (now Fig. 16) |
| C11 FI/Type II | fixed |
| C12 trinity | fixed (footprint/π(x) at three x; Γ fact vs reduction labelled) |
| C13 RH/GRH | fixed |
| C14 Gowers invisibility | fixed |
| C15 Lean appendix hypotheses | partly; twins missing TPC (S1) |
| C16 unlabelled heuristics | fixed, except the new "three equivalent faces" (S2) |

New in this revision, and wrong: F2 (the Maynard–Tao box), F4 (the joint-law arrow), S3 (Murty–Vatwani reading), S5
(the dot "at full level"), and F1 (the box environment, which hides all of the new boxes).

## 6. What I checked and what I did not

**Checked:**
- Re-derived:
  - the reflection identities (Selberg fake even; gap-2 fake odd; twin cell in the even part on w = −z);
  - Fact 1 against the Lean statements and `hyp_selbergDelange`;
  - the sizes 13.8^{−1/2} = 0.27 and 13.8^{−3/2} = 0.019;
  - the worked example (22 and 2);
  - f₃ (non-negative, zero at primes, mean 1, exponent −3/2);
  - the precision-budget exponents;
  - the digit example (17·18, carries 5 and 2, quotient −(2T+5));
  - Pellet's same-modulus remark;
  - the edge-zero prediction (−0.0197);
  - the window fractions (0.0021 = 164/78498, 0.0040 = 33/8169);
  - the Selmer moments 3, 15, 135 and their finite-size discrepancy;
  - the fake zeros (data and an independent recomputation at 10⁶).
- Every Lean name in App. B exists.
- Read the hypotheses of the barrier and half-plane theorems.
- Compared against KNOWLEDGE §0b, LITERATURE.md (FI98, MV, FM, TaoB) and refs-verification.md.
- Looked at every figure.

**Not checked:**
- I opened no primary source. MRT's exponent 8/33, KPP's 6+ε, FI's quote and the Ford–Maynard function-space claim are
  checked only against LITERATURE.md.
- I did not rerun `make_figures.py` in full.
- I did not build the Lean project.
- I did not check the 43-entry catalogue.
