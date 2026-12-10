adversarial reading by a fresh Claude agent of research/paper-map/main.tex at commit 754e8b3

Reader: a fresh Claude agent with no session context. This is an AI reading, not a human specialist's.
Read: `research/paper-map/main.tex` (all 1171 lines), `main.pdf` (29 pages; pages 9, 11, 15, 17 and 20 rendered
and looked at), `data/refs_pdf.tex`, `data/numbers.tex`, `data/selmer.dat`. Instructions: `prompts/02` (between
the `---` lines). Nothing else in the repository was opened (not RJB, not STATUS.md, not the Lean sources).

## Summary

I found no false mathematical statement in the paper's own derivations. Everything I recomputed checks out
(list at the end). The problems are about status, and most of them sit in §6.2 and nearby:

- **Necessity stated where only sufficiency is proved.** The text says the twisted level "would have to be"
  about √x, and that small moduli "cannot by itself reach twins". What is proved is only that ν+α>1 is
  sufficient; necessity is the converse, which the paper itself lists as open.
- **Preprints written up as established.** The claimed global cancellation of μ(p+2) is called "known"
  (l.692). Ford–Maynard is labelled [lit] in three places and [preprint] in one.
- **An uncited bibliography entry.** [Aq26] appears to address the very converse the paper calls open.
- **The first abstract observation has no written proof.** It rests on a "transfer to twin densities" that is
  written up neither in the paper nor (by the paper's own account) in [RJB].
- **Labels that contradict each other** for the same statement in different places.
- **An incomplete AI disclosure.** Gemini supplied an argument, but §9 names only Claude.

None of this needs new mathematics. All of it can be fixed by editing the text.

---

## FATAL (a statement in the paper is false as written)

**F1. "known global cancellation of μ(p+2)" (l.692).** The paper says: "Extending the *known* global
cancellation of μ(p+2) to small moduli …". That cancellation is only claimed, in unrefereed 2026 preprints
(LWW26, Lic26, §6.4, labelled [preprint] there). This is a preprint treated as established, the paper's own
first sin. Confidence: high.
*Fix:* replace "known" with "claimed (2026, [preprint])".

**F2. Necessity claimed where only sufficiency is proved (l.690–693; Table 1, row 4; Fig. 11, row 10).**
- l.691–692: "the twisted level *would have to be* about √x as well, which is of Type II strength". l.693:
  "… climbs the ladder … but *cannot* by itself reach twins".
- Table 1, row 4: "twisted level about √x *needed* unconditionally".

Only the direction ν+α>1 ⇒ primes is argued (hyperbola, [here]). The paper says so itself: l.690 calls the
converse open, and so does Frontier item 6. Theorem A′ (no primes below x^{1/(7 log log x)}) is proved only in
Bombieri's setting, for the primes. It is not transferred to the twin densities; §6.4 transfers only Theorem A.
So for twins nothing shows that a twisted level below √x fails. This is a heuristic phrased as a necessity, and
it contradicts §8 item 6. Confidence: high.
*Fix:* "the hyperbola argument needs the twisted level beyond √x when the primes are known to level √x;
whether less can suffice is the open converse (§8, item 6)". Change "cannot by itself reach twins" to "is not
known to reach twins". Change the Table 1 entry to "twisted level beyond √x needed by the known argument".

**F3. Mismatched Lean label on the twin barrier sentence (l.230–232).** The prose paraphrases a *refutation*:
a detector "would … refute the quantitative twin prime conjecture". That is `twin_detector_refutes_dense`,
whose conclusion is ¬`hyp_twinsDense`. The label, however, lists "twin density ≫ x/(log x)²" among the
*assumptions*. Those are the hypotheses of `parity_barrier_twins_dense`, a different theorem. As printed, the
label assumes the very thing the sentence says is refuted. Confidence: high.
*Fix:* either label the sentence \LeanH{binary Chowla in progressions; sieve level ≥ √x} and cite
`twin_detector_refutes_dense`, or rephrase it as "no such procedure exists, assuming Chowla in progressions and
twin density ≫ x/(log x)²" (`parity_barrier_twins_dense`).

**F4. "Behind all of these stand the Matomäki–Radziwiłł theorem" (l.551).** "These" includes
Kaczorowski–Perelli–Pintz (1993, under GRH), which cannot rest on MR16. Confidence: high.
*Fix:* "Behind the unconditional results …".

**F5. "Over ℤ no map respects both addition and multiplication exactly" (§8 item 5, l.1052).** As written this
is false: the identity is a ring endomorphism. §4.1 has a similar sentence, softened by quotation marks
(l.462). What is meant, and what Lean proves (l.455), is that no *nonzero additive map satisfying the Leibniz
rule* exists. Confidence: high (wording, but it is a false sentence that readers will quote).
*Fix:* "no nonzero map ℤ→ℤ is both additive and obeys the Leibniz rule".

**F6. Typo that garbles a [lit] statement (l.549–550).** It reads "once $H$ is a $H\ge(\log x)^{1+\varepsilon}$".
*Fix:* "once $H\ge(\log x)^{1+\varepsilon}$". See also G8: check the exponent against LT22.

---

## GAP (may be true, but not established at the status claimed)

**G1. The abstract's first "observation of ours" has no written proof.** The abstract says, "proved on paper":
global cancellation of μ(p+2), even with sieve data at every level, cannot give twins. Frontier item 3 repeats
it as fact. The only support is l.843–850: "the construction of [RJB], transferred to the twin densities
… [here]". Per §6.2, RJB treats Bombieri's setting for the *primes*. The transfer needs:
- a model b_n with the local densities of Λ(n−2);
- Type I data for λ·b_n·1_{rough} at every level x^{1−ε};
- nonnegativity of 1−βλ;
- a normalisation such that the μ-sum is ≪ x(log x)^{−B} relative to the sparse total.

None of these is written down. "Proved on paper, not refereed" therefore overstates the status unless the
transfer is in RJB. Confidence: medium-high (I could not open RJB).
*Fix:* either point to the section of RJB where the twin version is proved, or downgrade the abstract and §8.3
to "argued here in outline".

**G2. [Aq26] is printed but never cited, and its title suggests it addresses the open converse.** The entry is
W. Aquila, "The least cap for removing primes below the square-root twisted level", hexagonmath.org, 2026,
unrefereed. Its title reads like a construction of prime-free sequences when the twisted level is below √x.
That is exactly the "complementary-level converse" that l.690 and §8 item 6 call open. A reader who finds it
in the bibliography will conclude either that the paper hides a relevant result or that the "open" claim is
stale. Confidence: high that the inconsistency is visible; I cannot judge the content.
*Fix:* read it. Then either cite it in §6.2 and §8.6, with [preprint] and a statement of what it claims, or
delete the bibitem. The other uncited bibitems, FIw97 and Mer23, should also be removed or cited.

**G3. The hyperbola sketch in §6.2 skips a coprimality step (l.683–687).** The hypothesis is stated as "μ(n)a_n
cancels on the multiples of d" (l.664, l.684). The large-divisor part of Λ=μ*log, however, is
Σ_{m≤x^{1−θ}} log m Σ_{d>x^θ} μ(d) a_{dm}. That is the Möbius function of the *cofactor*, not of n. The two
agree only up to the factor μ(m), and only on (d,m)=1. The terms with (d,m)=g>1 cannot be bounded trivially:
summing |a_{dm}| gives about x(log x)² against a main term of about x. The repair is to remove the coprimality
with moduli mg, use the slack 1−θ<α for g≤x^ε, and bound g>x^ε trivially. It works, but it is not "the
hyperbola method" in one line. Two further points need stating:
- "log-power saving" must be relative to the total mass A(x), not to x, when a_n is sparse, as in the twin
  application.
- The twisted hypothesis is needed for all partial ranges y≤x, because of the truncation d>x^θ.

Confidence: medium (the statement is very likely true).
*Fix:* say which Möbius (of n or of the cofactor) the hypothesis uses, add one sentence on the coprimality and
on the two points above, and write "sketch" rather than "The proof is".

**G4. Ford–Maynard [FM24] is labelled [preprint] in §6.1 (l.658) but treated as [lit] elsewhere.**
- Fig. 4 caption: "\cite{Bom76,FM24,TaoB} \lit".
- The takeaway at l.238–239 and the takeaway at l.310–312: unlabelled, stated as fact.
- Table 2, row "add finitely many extra sign facts": "dead \lit … (Ford–Maynard)".

The bibliography lists it as an arXiv preprint. Confidence: high.
*Fix:* mark every FM24-dependent statement [preprint]. In Fig. 4 split the labels: Bombieri's one parameter
under EH is [lit], the infinite-dimensional family below EH is [preprint]. Table 2's verdict becomes
"dead [preprint]".

**G5. Helfgott [He] is labelled [preprint] at l.863 but [lit] in Table 1, row 1.** The root-number formula is
Helfgott's. Make the labels consistent; [preprint] or [preprint]+[lit] for DD.

**G6. Inconsistent labels and thresholds for the twisted-level criterion.**
- §6.2 says ν+α>1, [here].
- Table 1, row 4: "primes once the ordinary and twisted levels sum to 1 \heur".
- Fig. 11, row 10: "would suffice when ordinary + twisted level reach 1".

"Sum to / reach 1" is the borderline case, which the argument does not cover. *Fix:* "exceed 1 [here]" in both.

**G7. Chen in Lean, label convention (l.788).** "\lit\ \Lean" for the disjunction. The Lean theorem
`chen_imp_prime_or_semiprime` takes `hyp_chen` as an argument. The paper's own rule (l.94) is that the label
then names the hypothesis. *Fix:* \lit\ \LeanH{Chen's theorem}. The Chen statement itself is correct: Ω(p+2)≤2
infinitely often, which gives Ω=1 infinitely often or Ω=2 infinitely often, with q₁=q₂ allowed.

**G8. Borrowed statements I could not verify, which should be checked against the source before release.**
- KPP93: windows (log N)^{6+ε} and O(H^{1/2}(log N)³) exceptions (l.547).
- LT22: H≥(log x)^{1+ε}, and whether the paper treats Λ(n)μ(n+h) or Λ(n)λ(n+h) (l.549).
- Pintz: "λ(p+d)=−1 infinitely often for some even |d|≤16" (l.788).
- The FI98 quotation "we have no idea how to prove … (B)": is it said about p+2, or about a general sequence?
  (l.651)
- Sawin–Shusterman's constant 685090·p².
- "In the refereed literature both signs are open", cited to papers from 2010 and 2015.

**G9. Table 2 labels claim more than Lean shows.**
- "keep all of Ω … dead \Lean": Lean proves the coefficient identity, not the verdict "no new information".
- "a trinity instead of a parity: answered \Lean": the reduction is [here], as the §2 takeaway correctly says.

*Fix:* [Lean]+[here] for both, or [here].

**G10. Non-sieve observables: the text contradicts the table (§7.3, l.960–961 vs Table 1).** The text says
"None of them separates Ω(p+2)=1 from 3,5,…; at best they reach a rung of the ladder". Rows 3–4 give "twins"
as the furthest rung. The caption says "Furthest rung" assumes the obstruction is overcome, so the text needs
the same qualifier. *Fix:* "As they stand, none of them separates …; rows 3–4 would reach twins only if their
obstruction (a Type II estimate at level about √x) were overcome."

**G11. The AI disclosure is incomplete.** l.687 says the hyperbola argument "was suggested by Gemini (Google)";
Table 1 is "from an outside discussion". The title footnote and §9 name only Anthropic Claude. *Fix:* add
Gemini (and whatever produced Table 1) to §9 and the footnote.

**G12. The definition of [here] (l.99) says "not published elsewhere".** Several [here] results are deposited
in [RJB] on Zenodo. *Fix:* "our own argument; not refereed, not machine-checked; some written out in [RJB]".

**G13. A priority claim that undercuts itself (l.688–689).** "it answers the prime case of the case α+ν>1 that
Ford left open, and it is very likely known to experts." Also, in Bombieri's setting (sieve level x^{1−ε} for
every ε) the hyperbola argument already gives the third bullet ("fixed x^α suffices"), so that bullet is a
corollary of the short argument and does not need Bombieri's parametrisation. *Fix:* say both. Drop "answers"
in favour of "a short argument, very likely known, gives …", and note that bullet 3 follows from it.

**G14. "Every box is open" (Fig. 15 caption).** The green box "K1, hence K0 and K0′; not twins" is not a
hypothesis box in the same sense. Minor. *Fix:* "every hypothesis box is open".

**G15. §7.3, last sentence.** "Λ(n)λ(n+2) … is exactly Murty–Vatwani's hypothesis in its progression-uniform
form". Murty–Vatwani's hypothesis is stated for μ, not λ. *Fix:* "a λ-analogue of Murty–Vatwani's hypothesis",
or switch to μ.

---

## EXPOSITORY

**E1. The ambiguous construction in §6.2 bullet 1 and §6.4: "a small correction −βλ(n) on the others".** The
construction only works if those integers get weight **1−βλ(n)**. That keeps a_n≥0, and the μ-sum cancels
because λμ=μ². Read literally as "−βλ(n)", the weights would be negative. Write "weight 1−βλ(n)".

**E2. Frontier item 1, "to some fixed level x^α".** This undersells what is needed. With the primes known only
to x^{1/2}, α must exceed about 1/2. Smaller α needs the primes to level x^{1−α}, beyond Bombieri–Vinogradov.
Say so in the item.

**E3. "Nor is any continuous ±1-valued character … equal to −1 on all primes" (l.463).** Make it "on all
unramified primes", or better, "on almost all primes".

**E4. Results named but not cited.** Mirsky (used in a proof step, l.830), Davenport, Green–Tao (Möbius and
nilsequences), Buium, Titchmarsh, Hooley, Jentzsch–Szegő, Cassels–Tate. Cite at least Mirsky, Buium and
Green–Tao (2012).

**E5. Bibliography format.**
- GGPY08 has no volume, year or pages. It is IMRN 2011, no. 7, 1439–1450; check against Crossref.
- The keys Pin10 and GGPY08 do not match the publication years (2015, 2011). This is invisible in print, so
  harmless.
- The Aq26 venue (hexagonmath.org, "hexagon:2611.01251v1") looks unusual; see G2.
- GMPP26 (arXiv:2610.41356) and Lic26 (arXiv:2611.28392) have five-digit arXiv numbers. Re-verify both IDs
  before release.

**E6. Table 1 layout.** Fully justified p{}-columns produce gaps like "central val- ues" and "higher-rank spec-
tral methods" (p.20). Use `>{\raggedright\arraybackslash}p{..}`, as Table 2 does.

**E7. Paper metadata.** The date line says "Draft, 10 December 2026". The paper is 29 pages, not 28.

**E8. The glossary's root number / Selmer entry.** The parity statement concerns the 2^∞-Selmer rank, not the
rank of "a computable group" (the 2-Selmer group also contains E[2] and Sha[2]). Say "2^∞-Selmer rank".

**E9. The derivation "no-go triangle" named in the brief is not in this revision.** The nearest material is
the two-item list in §4.1. If a figure was planned, it is missing; if it was cut, nothing refers to it (no
dangling \ref: all \ref and \cite keys resolve).

---

## Best cuts for readability (ranked)

1. **Murty–Vatwani is stated five times**: §6.2 ¶1, Fig. 15 box and caption, §6.3 item 2, §6.4 "Where it
   stops", §8 item 1. State it once, in §6.3, and refer back. Saves about half a page and removes the place
   where F2 crept in.
2. **§7.2 (zeros) with its three-panel Fig. 18 and takeaway.** The paper itself says it is "not yet a method".
   Cut to one paragraph plus the left panel, or move it to an appendix. Saves about 1.3 pages.
3. **§7.3 "Neutrality against external fields" paragraph** (heuristic, not needed by anything later): cut.
4. **Figs. 2 and 3 (Selberg strip, multiples of d)**: merge into one figure, or drop Fig. 3's right panel. The
   boxed identity already carries the point.
5. **Table 2**: drop the rows whose verdict is "no object" or "no method" [heur] (L-functions indexed by h,
   physical analogies, Fermat at the shift). They add length, not walls.
6. **§5.5 precision budget versus the last paragraph of §6.3**: they say the same thing. Keep one.
7. **Fig. 17 (Selmer moments)**: one sentence suffices. The figure is correct (I recomputed it; see below), but
   it is a side road.

---

## What I checked, and how

Re-derived on paper:
- λ multiplicativity and the multiples identity.
- [z²]G(z,−z) = T(2,0)−T(1,1)+T(0,2) = −#twins. Both side cells are empty, since n+2=1 is impossible and
  n=1 gives Ω(3)=1.
- Fact 1(a), using real coefficients and conj(iy)=−iy. Fact 1(b), using H nonzero for |z|<2 and 1/Γ nonzero
  for Re z>0. Fact 1(c).
- The fake equals 2 Re gen(iy) on the imaginary axis.
- f₃: nonnegative, zero on primes, mean 1+o(1) since Re ω=−½. The single-modulus error x(log x)^{−3/2}; the
  summed footprint about x(log x)^{−1/2} ≫ π(x).
- Every Selberg–Delange term vanishes at z=−1, since 1/Γ(−1−k)=0.
- The precision budget: r²x(log x)^{−2} against r²x(log x)^{2r−2}, a ratio of (log x)^{−2r}, which is O(1) at
  r≍1/log log x.
- The Buium product rule, expanded fully. δ₂(n+2)−δ₂(n)=−2n−1. The additivity defect is *minus* the carry
  polynomial (sign only).
- Additive and Leibniz on ℤ implies zero.
- The ladder implications: K1⇒K0∧K0′, μ-signs ⇒ K0/K0′, dilated twins with Ω(a) even ⇒ λ(p+2)=−1. Chen's
  disjunction.
- The Selmer box: λ(t²−1)=−λ(p+2) at t=p+1.
- The edge zero of the dial at d=−0.9: −0.1·8169/(1.9·21780) = −0.01974, which matches the quoted −0.0198 and
  −0.0197.
- The zero at −1/π(10⁷) = −1.505e−6.
- (log x)^{−1/2} = 0.27 and (log x)^{−3/2} = 0.0195 at log x = 13.8.
- Primes and twins with a factor in [10,1000]: 164/78498 = 0.0021, 33/8169 = 0.0040.
- The Poonen–Rains moments. I recomputed the limiting even and odd laws: both have E[2^s]=3, E[4^s]=15,
  E[8^s]=135. Their growth rules out Carleman's condition.
- The requirement matrix, row by row, against the text. Each entry is consistent except the "reach 1"
  wording (G6).
- The hyperbola range: 1−α<θ<ν is nonempty iff ν+α>1. The hidden step is in G3.

Checked mechanically: all \cite keys resolve (three bibitems are uncited: Aq26, FIw97, Mer23). All \ref
labels resolve. No "??" in the PDF.

Not verifiable without sources: everything in G8, RJB's Theorems A and A′ and the twin transfer (G1), Aq26's
content (G2), the 43-result catalogue, and the Lean statements themselves (I saw only the appendix's
paraphrase and one quoted signature).
