Adversarial reading by a fresh Claude agent of research/paper-map/main.tex at commit 18f6b19

Reader: Claude (fresh agent, no session context), 2026-12-10. Instructions: prompts/02-adversarial-reading.md.
Material read: research/paper-map/main.tex (all 1109 lines), main.pdf (27 pp.; pages 3, 9, 11, 14, 15, 16 rendered
and inspected), data/numbers.tex, data/refs_pdf.tex, data/footratio.dat, fork.dat, selmer.dat, zeros_fake.dat.
Nothing else in the repository was read. No source paper was opened: every remark below about what a cited source
says is flagged as unverified where it matters.

Line numbers refer to main.tex; figure numbers to the PDF.

---

## A. Fatal (a statement, as printed, is false or mislabelled in a way that changes its status)

**F1. The "Chen disjunction" is trivially true; Chen's theorem is not needed for it.**
Location: §6.4 l.760–762 ("What is known is ... a disjunction: Chen's theorem gives Ω(p+2) ≤ 2 for infinitely many p,
so K0 or K0′ holds, without deciding which [lit][Lean]"); Fig. 16 green box ("Chen (theorem) ... ⇒ K0 *or* K0′; which
one is open"; caption "the green box is Chen's theorem, which gives the disjunction (also proved in Lean from Chen's
statement)"); App. B `chen_imp_K0_or_K0'` (`hyp_chen`).
Why wrong: there are infinitely many primes and λ(p+2) ∈ {±1} for each, so by pigeonhole one sign occurs infinitely
often. K0 ∨ K0′ follows from Euclid alone. Presenting it as the content of Chen's theorem, and formalising it with
`hyp_chen` as a hypothesis, tells the reader that a nontrivial known result sits on the ladder when none does. Frontier
item 2 (l.988, "Prove K0 or K0′") then reads as asking for a proof of a triviality.
Confidence: certain.
Fix: Replace the green box by what Chen actually adds: "Chen: p+2 is prime or a product of two primes for ≫ x/(log x)²
primes p ≤ x, so either twins (λ = −1, Ω = 1) or Chen pairs (λ = +1, Ω = 2) occur infinitely often; which is open."
State explicitly that K0 ∨ K0′ is trivial (pigeonhole). Prove the trivial disjunction in Lean without `hyp_chen` (or
drop the theorem) and, if kept, state the Chen version with the Ω ≤ 2 restriction. Reword frontier 2 to "Prove K0, or
prove K0′ (each sign individually)".

**F2. Fig. 15: the solid arrow "Selmer parity balanced over E_{p+1}" → "K1" is not a theorem, and the "=" is not an
identity.**
Location: Fig. 15 box SEL (l.711) and caption (l.721: "Every solid arrow is a theorem ([lit], or [Lean] where marked)").
Why wrong: (i) The only support in the paper is §7.1 (l.834–841): Helfgott's root-number formula W(E_t) = g·h·λ(M_E(t)),
cited from an arXiv preprint [He] (2004, listed as "preprint" in the bibliography), plus Dokchitser–Dokchitser. No step
turns "Selmer parity balanced over the prime-indexed family" into Σ_p λ(p+2) = o(π(x)); the factors g, h ("characters
and the square factors") are exactly what can correlate with p, and l.837 says the local factors give μ of a squarefree
part twisted by quadratic characters, i.e. not λ(p+2). (ii) The family E_{p+1} is never defined; the reader has to
guess M_E(t) = t² − 1 (from l.745). The arrow is at best an outline [here] and is not marked as such.
Confidence: high on the labelling, medium on the mathematics (it may be repairable for a well-chosen family).
Fix: Define the family and M_E. Make the arrow dashed with the label [here, outline], and replace "(= cancellation of
Σ_p λ(p+2))" by "(⇔ cancellation of Σ_p λ(p+2)·(local factor), up to the corrections of [He])", or state the exact
lemma needed and its status.

**F3. Fig. 9 caption: "Only Siegel zeros ... or the function-field setting reach the cell."**
Location: l.433–434.
Why wrong: §6.3 and Fig. 15 list four more hypotheses that reach the cell just as conditionally (Hardy–Littlewood,
Friedlander–Iwaniec (B), Murty–Vatwani, the joint law). As printed the sentence is false and contradicts §6.3.
Confidence: high.
Fix: "Apart from the open hypotheses of §6.3, which assume the parity-breaking input outright, only a hypothesis
believed false (infinitely many Siegel zeros [HB83]) or a different ring (F_q[T]) reaches the cell."

**F4. §6.2 bullet 3 is labelled [lit], but the abstract and the bibliography call it the author's own result.**
Location: l.666–667 ("Moduli up to a fixed power x^α are enough ... This is Bombieri's parametrisation together with the
fundamental lemma, the mechanism of Murty and Vatwani [MV17] [lit]"); abstract l.56–59 ("Two observations of ours ... in
Bombieri's setting, Möbius-twisted sieve information forces primes at a fixed level x^α but not at x^{1/(7 log log x)}");
[RJB] title ("... cancellation at level x^α does"); Fig. 14 caption ("The companion results are in a preprint by the
author [RJB] [preprint]").
Why wrong: MV17 is about Λ(n)μ(n+2) for the actual primes. The statement in Bombieri's idealised setting (an abstract
sequence with plain sieve information at every level below x) is a transfer, and the paper's own abstract and its
companion preprint claim it. It cannot be both [lit] and "ours". The two halves of the threshold also carry three
different labels: [here] (body), [preprint] (Fig. 14 caption), [lit] (bullet 3).
Confidence: high.
Fix: Label bullet 3 "[here], following the mechanism of [MV17]; in [RJB]". Pick one label for the author's companion
preprint, and use it everywhere: [here] fits the paper's own definition, since [preprint] is described as others'
unrefereed claims. In the abstract, write "the positive half adapts Murty–Vatwani".

**F5. "the divisor threshold σ(m) − m − 1 < √m that characterises primes" (l.973) is false at m = 1**
(σ(1) − 2 = −1 < 1). Correct for m ≥ 2 (a composite m has a divisor d ≤ √m with d + m/d ≥ √m, and equality holds only
at m = p², where the strict inequality fails, as it should). Confidence: certain; trivial fix: "for m ≥ 2".

---

## B. Gaps (may be true; not established at the strength printed)

**G1. The abstract states two [here] outlines as facts.** l.56–59: "global cancellation of μ(p+2), even with sieve data at
every level, cannot give twins by sieve reasoning". In the body this is an outline [here] (l.821). Its transfer from
[RJB] to twin densities is asserted in one parenthesis ("the construction of [RJB], transferred to the twin densities",
l.819), and [RJB] is an unrefereed Zenodo preprint by the author. Fix: in the abstract, "we argue (in outline, with a
companion preprint) that ...". In §6.4, say whether the transfer is written out anywhere. If it is not, label it
[here, sketch] and list it in the open questions.

**G2. The λ-version of the global-cancellation obstruction is claimed without an argument.** Frontier 3 (l.990–991):
"A cancellation statement for μ(p+2) or λ(p+2) alone cannot reach twins by sieve reasoning (§6.4; the λ-version is not
written out)." A statement that is not written out cannot be "cannot". Fix: "for μ(p+2) we argue this (§6.4); the
λ-version is expected but not written out."

**G3. Novelty claim without a recorded literature check.** l.663: "This answers the case k = 1 of a question Ford left open
in 2005 [here]." Nothing says how literature after 2005 was checked, and the paper never says what k is. Fix: define k
(Ford's question in Fo05). Write "We have not found this case answered after [Fo05] (search: ...)", or drop "answers".

**G4. The requirement matrix (Fig. 11), row 7, says "Type II for p+2 (+ level ≥ x^{1/2}) ... would suffice" without the
Type II ranges.** §6.1 says that level 1/2 suffices only "provided Type II estimates are available in suitable ranges"
(Harman), and that FI's asymptotic route needs level > x^{2/3}. Fig. 15 has no Harman/lower-bound route at all, so the
matrix's "would suffice at level 1/2" has no counterpart in the routes figure. Fix: rename row 7 "Type II for p+2 in the
ranges of Harman's sieve [Har]". Either add that route to Fig. 15, or change the annotation to "would suffice with Type
II in the required ranges (§6.1)".

**G5. Preprints and non-refereed sources carry [lit].** [FM24] (arXiv 2024, "preprint" in the bibliography) is used as
[lit] in Fig. 5's caption, in the §1 takeaway, in the §2 takeaway and in Table 1 ("Ford–Maynard"); l.645 says they "map
*exactly*" which combinations produce primes. [HR] (arXiv 2021 preprint) is used as an established method (l.602). "Helfgott
showed" (l.835) cites an arXiv preprint [He]. [TaoB] (a blog post) carries [lit] in the Fig. 5 caption. The paper's own
definition of [lit] is "refereed publication or long-standing standard reference". Fix: check publication status, give
the published versions where they exist, and otherwise mark [preprint]. Drop "exactly".

**G6. Contradictory labels on the Heath-Brown-identity reduction of (B).** l.639–640: "turns (B) into sums over the
quadric ab − mn = −2; the part that stays open has no smooth variable at all [here]". l.735–736 restates it in §6.3,
item 1, under [lit]. Fix: [here] in both places.

**G7. "Where it stops" (§6.4, l.808–813) turns heuristics into necessities.**
(a) "the integers p+2 with no prime factor in the window ... have density at least of order 1/log x". For windows that
reach near √x or x, a lower bound of that order for primes p is itself a twin/Chen-type statement and is not known.
Label it [heur] or restrict the windows.
(b) "such a statement must carry sign information on a set of density 1/log x — the edge [here]". "Must" is a
heuristic about how the sum splits, not a theorem. Label it [heur].
(c) The description of the 2026 mechanism (l.803–805, "the forced factor a acts as a second variable") is the author's
reading of unrefereed papers. It is unlabelled here but labelled [here] at l.443. Add [here].

**G8. Pintz (l.763–765): "Prescribing the member would need a sieve level above 1, beyond even Elliott–Halberstam [here]."**
As written this is a necessity claim about every method. It is at most a statement about Pintz's positivity argument.
Fix: "Within that argument, prescribing the member would need ...".

**G9. Averaging results I cannot match to their sources, and a garbled sentence.**
l.536–537: "Λ(n)μ(n+h) ... cancels for almost all h ≤ H once H is a H ≥ (log x)^{1+ε} (Lichtman–Teräväinen [LT22])". The
sentence is garbled. Check against LT22 whether its result is for μ or λ, and whether the range is (log x)^{1+ε} or
(log x)^{ψ(x)}.
l.561–562: "Below windows of length about log x the averaging arguments fail even under GRH (the h = 0 term dominates;
MRT19) [lit]". I could not check that MRT19 states this. If it is the author's reading, label it [here].
l.638: the quotation "we have no idea how to prove ... (B)". Give the page, and check that it refers to a sequence like
p+2 and not to a different one.
Confidence that something is wrong: low to medium. These need the sources.

**G10. Lichtman's "rate for Σ μ(p+2)" gives K0 and K0′ only with an extra input.** l.802: "either claim would give K0 and
K0′". A sum o(π(x)) for μ(p+2) gives both signs only together with a positive density of primes with p+2 squarefree
(Mirsky). That is a known theorem, but it is not stated, and it is not among the Lean ladder hypotheses. Fix: name it.

**G11. Statement-check provenance.** App. B (l.1065): "Each statement has been checked against its informal reading."
It does not say by whom. Under the paper's own method, a reader other than the formaliser must check it. Also, §3
l.325 and l.403 put [Lean] on "coefficient of z¹w¹" and "coefficient of z² in G(z,−z)", while App. B says that the
coefficient identification "holds by definition" and that the Lean theorems are about cell counts. Fix: name the
checker. In §3, say "[Lean] for the cell count; the coefficient reading is by definition".

**G12. The verdicts in Table 1 have no status labels.** "dead", "impossible", "no saving", "no object" are mostly the
author's outlines or heuristics. One example: "spectral expansion over GL(2) | no saving | even GRH for every
L-function loses the size of the family" has no argument at all in the paper. Fix: add a label column ([here]/[heur]/
[num]). Change "dead" to "failed in our attempt" where no impossibility argument exists. For "a symmetry flipping λ that
commutes with +2", add the one line that makes it impossible: λ would be periodic, which contradicts Dirichlet.

**G13. "The parity-breaking step is Pellet's formula" [lit] (l.449–450) is an interpretation of [SS22].** As I read
SS22's abstract, the twin-prime part uses a level of distribution beyond 1/2 for irreducibles together with the Möbius
results; I did not open it. Mark the attribution [heur], or cite the section of SS22. I also could not verify the
constant q > 685090 p².

**G14. Uncited names.** §7.1 l.843 (Swinnerton-Dyer, Kane, Klagsbrun–Mazur–Rubin), l.914 (Jentzsch–Szegő), l.652
(Hooley, only via Ford), l.516 (Titchmarsh). Either cite them or drop the names. The Jentzsch–Szegő explanation is also
unlabelled; it is [heur], because gen_x is not a sequence of partial sums of one fixed power series.

**G15. [OAIpm1] statement vs title.** l.760 says "μ(p−1) = +1 infinitely often". The cited title is "Prime predecessors
with an *even number of prime factors*", which reads as λ(p−1) = +1. Check which one is claimed; they differ.

**G16. The Lean label at l.210 omits one hypothesis.** `\LeanH{binary Chowla in progressions, sieve level at least √x}`
leaves out `hyp_twinsDense`, which the barrier theorem `parity_barrier_twins_dense` also takes. The parenthesis repairs
this, but the label convention says the label names the hypotheses. Fix: put it in the label, or point the label at
`twin_detector_refutes_dense`, whose conclusion is ¬hyp_twinsDense.

---

## C. Expository

**E1. Labels are used before they are defined.** [lit], [Lean], [num] appear from l.80; the label box is at l.248. The
roadmap ("What this paper is") comes only after five figures. Move the roadmap and the label box to directly after the
first takeaway.

**E2. Repetition after the restructure. This is the main thing to cut.**
- The global-cancellation counterexample appears six times: abstract; §6.2 bullet 1; §6.3 "First caution" (l.742–744);
  §6.4 "Why global cancellation is not enough"; frontier 3; and the Fig. 14 caption.
- The Murty–Vatwani hypothesis appears six times: §6.2 (l.653–655), Fig. 14 caption, Fig. 15 box and caption, §6.3
  item 2, §6.4 "Where it stops", frontier 1.
- The x^α vs x^{1/(7 log log x)} threshold appears five times: abstract, §6.2, Fig. 14, the end of §6.4, frontier 4.
Proposal: state the primes version once in §6.2 and the twins transfer once in §6.4, and state MV once, in §6.3 item 2.
Everywhere else, keep a single cross-reference. The "Two cautions" paragraph of §6.3 can go: both cautions are restated
in §6.4.

**E3. Forward references after the restructure.** l.442 (§4) uses "the 2026 claims of §6.4" before the reader knows
them; one clause defining them would remove the forward dependence. The Fig. 7 caption points to §7.2; that is fine.
The §7 opener says "Each of the following ideas was tested against the two fakes of §1", but §7.2 (zeros) is not a test
against the fakes. Reword.

**E4. l.204–212: hard to parse.** "would, assuming binary Chowla in progressions, refute the quantitative twin prime
conjecture" is hard to parse. Say directly: "no procedure that depends only on sieve data can certify ≫ x/(log x)² twins
for every bounded weight that has them." The history ("An earlier formalisation ... was replaced") belongs in
the repository's errata, not in the paper. Also, at l.206, level √x for λ(n)λ(n+2) is a Bombieri–Vinogradov-type
statement, not an "Elliott–Halberstam-type" one.

**E5. Fig. 15 caption and §7.1 l.840.** "over the whole family it is binary Chowla, which the barrier itself assumes".
The barrier assumes binary Chowla *in progressions*, which is stronger. Say "which is implied by the hypothesis the
barrier assumes". Also note that ordinary binary Chowla is now claimed in [OAI007, Lic26]; l.840 still says only
"believed true".

**E6. §6.2 bullet 1 does not say what the weight on non-rough integers is.** Say "1 − βλ(n), with β chosen so that
Σ a_n μ(n) = 0 at the given x". Say what "small prime factors" means (the threshold y). Note that the sequence depends on
x.

**E7. The §2 takeaway (l.307–309) speaks of "multiplicative fakes".** f₃ is not multiplicative; it is a combination of
the completely multiplicative functions ζ^{Ω}. Say that.

**E8. "A wave ... starting from AI-generated manuscripts ... [OAI007, OAIpm1] claims the cancellation branch" (l.794).**
OAIpm1 concerns the shift −1, not the ladder at shift 2. Drop it here or say so.

**E9. Fig. 18.** It mixes x = 10⁷ (fake zeros) and x = 10⁶ (dial). State x for each panel.

**E10. The colorbar label in Fig. 7** typesets as log₁₀|gen(−z)| / |gen(z)|. Bracket the ratio.

**E11. Bibliography.** [FIw97] and [Mer23] are printed but never cited. Either cite Mer23 next to P⁺(n²+1) or remove both.
The title-page date still reads "Draft, 8 December 2026".

**E12. Placement.** The digit-polynomial figure and the paragraph on carries (§4.1) are a tested idea (Table 1, row
"digit polynomials"), not "what is known". Move them to §7. That would also shorten §4, which is meant to be the survey.

**E13. The requirement matrix has no row for Möbius-twisted sieve information.** §6.2 calls it "a third kind of input".
Add a row: edge ?, sign ✓, shift ✓ at level x^α, with the threshold note. Otherwise the matrix and §6 disagree on which
kinds of information exist.

---

## What I checked and found correct

- Numbers against data/numbers.tex and the data files. 22 Legendre survivors and fake sum 2 (re-derived). Twin counts
  8169 and 58980. The Hardy–Littlewood prediction 8247 (re-derived ≈ 2C₂∫dt/log²t ≈ 8248). (log 10⁶)^{−1/2} = 0.27 and
  (log 10⁶)^{−3/2} = 0.019. Mean Ω 3.63 = log log x + 1.00, consistent with the Mertens-type constant ≈ 1.035. The
  footprint "about a third" (0.350 at x = 10⁷). Fork agreement within 0.3% at s ≥ 8.6. The Selmer moments 3 for both
  parities (re-summed from selmer.dat). The four inner fake zeros, including ±7.25·10⁻⁴ i ≈ ±i/√#{Ω=2}. The dial zero
  −0.0197 ≈ −c₁(1+d)/(c₂(1−d)) with c₂ = 21780.
- The Poonen–Rains claim (Fig. 17). With E[t^s] = ∏_{j≥0}(1+t2^{−j})/(1+2^{−j}), the value at t = −2^m vanishes, so the
  even and odd conditional laws have equal moments E[2^{ms}]. The moments are ∏_{i≤m}(1+2^i) ~ 2^{m²/2}, and the
  Carleman series Σ2^{−m/4} converges. Correct.
- Selberg–Delange statements: the z = ω size x(log x)^{−3/2}, the visibility criterion Re ζ > −1 ⇔ ζ ≠ −1 for roots of
  unity, Fact 1(a)–(c), the rotation identities for both fakes, [z²]G(z,−z) = −#twins (the cell (0,2) is empty since
  Ω(3) = 1), the dilation cost zw, the precision-budget exponents, and the 1/Γ(r)² ≈ r² factor.
- Digit polynomials: 1234 → T³+2T²+3T+4; (T+7)(T+8) = T²+15T+56 with carries giving 306; divisibility by T − 10.
- Ladder implications other than F1: K1 ⇒ K0 ∧ K0′; μ-sign ⇒ λ-sign; dilated twins with Ω(a) even ⇒ K0.
- The logic of the Lean barrier statement in App. B (take a = 1 and b = 1 − λλ′).
- Plausibility of the D = 1 construction for primes: rough part 1+λ, the rest 1 − βλ, β tuned. It keeps Type I data if
  the roughness threshold is x^{o(1)} with u → ∞. I did not check the x^{1/(7 log log x)} two-scale version.
- Citation keys: every \cite has a \bibitem. No "??" in the PDF.

## Not checked (sources needed)
LT22's range and function, MRT19's GRH floor, KPP93's constants, FI98's level and quote, MV17 p. 647, Pintz's |d| ≤ 16,
SS22's 685090 p² and the role of Pellet, Pas26's exponent 1.3, Ford's 2005 question, everything in [RJB], and the
content of all 2026 preprints.
