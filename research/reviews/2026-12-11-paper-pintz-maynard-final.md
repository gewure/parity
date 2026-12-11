final pre-publication adversarial reading by a fresh Claude agent of research/paper-pintz-maynard/main.tex, 2026-12-11

Revision read: `main.tex` as on disk (362 lines, sha256 prefix `49a15a495b2d364b`, working tree clean at commit
`40d8065`), with `main.pdf` (6 pages, sha256 prefix `c4516296133b8339`). The PDF was recompiled from the tex with
tectonic in the scratchpad, and its text matches the shipped PDF. All six pages were rendered and inspected.

Repository files read: `prompts/02-adversarial-reading.md`, the paper, and the five earlier reports
(`2026-12-11-paper-pintz-maynard-{adversarial-de38314,round2-b3673ba,round3-appendix-a7404cb}.md`,
`2026-12-11-pintz-maynard-{adversarial-36a1b18,theoremB-adversarial-60a6e67}.md`). Nothing else was read: not the
Lean file, not the scripts, not `data/`, not `STATUS.md`, not `LITERATURE.md`.

Sources consulted:
- Pintz arXiv:1004.1065v1, downloaded and read for Theorems 1–2′, 5–8, (2.2), Lemma 3 with the sentence after it, and
  the bibliography.
- Crossref metadata for the five DOIs in the bibliography.
- I did not re-open Maynard 1311.4600, Pintz 1509.01564 or Polymath 1407.4897. Statements about them below come from
  the earlier reports.

This reading is by an AI instance. It is not a reading by a human specialist.

---

## 1. Fixes requested in the earlier reports

Statuses: **done**, **not done**, **partly**.

### Round 1 (de38314)

| Item | Request | Status |
|---|---|---|
| G1 | Roughness for Maynard's weights: cite a valid result or prove it | **done**: Appendix Lemma 4, read in round 3 |
| G2 | Slicing converse: G supported in (1−η)ℛ, loss factor 1−η | **done** (l. 200–204) |
| G3 | BV for λ: acknowledge it or supply it | **done**: Lemma 1 (see §2 for the attribution) |
| G4 | M_k as an L² supremum | **done** (l. 82–83) |
| E1 | Lean claim covers Theorem B | **done** (§4 lists B, with an abstract predicate) |
| E2 | M_k pointer → [May15, Prop 4.2] | **done** |
| E3 | Roughness pointer → [Pin15, Lemma 5] | **done** (l. 243, now "cf.") |
| E5 | Odd-r variant of A′ | **done** (l. 216–218; shifts {5,3,−1,−3,−7} re-checked) |
| E6 | λ-term at position j: N/D length, uniformity in D | **done** (l. 227–230) |
| E7 | Degree behind 2.00402; "independent" | **partly**. Degree 5 is now stated, and the wording is now "differ in how they evaluate the integrals". The scripts are not named in the paper, and I could not check whether `data/` is still empty |
| E8 | "k = 5 does not suffice **for this criterion**" | **done** |
| E9 | "ineffective" → "not computed" | **done** |
| minor | Mirsky named for the LWW26 implication | **partly**: named, but not in the bibliography |
| minor | λ named in the ϑ > 0.584 sentence | **done** |
| minor | Remark: "at most" → "supremum exactly" | **not done**. Harmless, because the upper bound is what the remark uses. But the Bessel bound has no citation (§4) |

### Round 2 (b3673ba)

| Item | Request | Status |
|---|---|---|
| G1′ | Corrected kernel computation in place of attribution to Pintz | **done** (appendix) |
| G5 | Polymath route either written out or declared not a proof | **done** ("which we do not write out") |
| — | η quantified in Lemma 3; J^{(m)} ≠ 0 stated | **done** |
| — | D₀ defined | **done**, but D₀ is used (l. 238) two sentences before it is defined (l. 241) |
| — | Order "G₀, then η" | **done** (l. 246) |
| — | "progression" → "range/interval of length N/D" | **done** |
| — | Notation clashes in the Polymath sentence (J, c_l, f_{i,l}, and λ_f against Liouville λ) | **not done** (minor) |

### Round 3 (a7404cb)

| Item | Request | Status |
|---|---|---|
| §2/§4 | Replace the lemma statement by the corrected (a)/(b) + "Consequently" | **done**, essentially verbatim |
| A1 | Prefactor N/(pW) | **done** |
| A2 | "y = F exactly, [May15, (6.3)]" | **done**, in both the statement and the proof |
| A3/A4 | Box volume ∏β_l; constant C_k depending only on k | **done** in the lemma; **not done** in the paragraph after the proof (l. 342–344), which again writes "≪_F … max‖∂_iF‖²". That reintroduces the A4 inconsistency: the explicit F-dependence becomes decorative, so "c ∝ η" does not follow from that line as written. The proof of Theorem B (l. 240) correctly says O_{G₀,φ₀}(c²/η²) |
| A5 | G₀ smooth with compact support inside ℛ_{k−1} | **done** (l. 200) |
| A6 | Lemmas 6.1, 6.2 | **done** |
| A7 | c < 1/4 in the lemma; residue-class error term | **done** |
| — | "case k = 1" | **done** |
| — | 1/p³ | **done** |
| — | "+ o_F(1)" in the summed bound | **done** |

### Note reports (36a1b18, 60a6e67), as far as they apply to the paper

All of these are reflected in the paper:
- Theorem A is called the unconditional version of Pintz's Theorems 5/7, and Theorem B that of 8/8′.
- Maynard's exact M₅ ≥ 1417255/708216 is the load-bearing bound.
- θ < ½.
- LWW26 is cited by its arXiv number.
- The gcd g > 1 case of Step 3 is handled.
- Lemma 6.3 is used per position.
- The roughness restriction is subtracted after the unrestricted sums are evaluated.
- c is halved; C = ⌈2/c⌉, which is valid and slightly generous.
- M₄ ≤ 1.85 is cited from Polymath, not inferred from a lower bound.
- The "Teräväinen's thesis should be checked by hand" item is not visible in the paper. See §4.

**Conclusion of §1:** every mathematical fix is in. The leftovers are expository: the post-appendix paragraph (A4),
the Remark's uncited Bessel bound, Mirsky's missing reference, the Polymath notation, and D₀ being used before it is
defined.

## 2. Lemma 1 (BV for λ via λ = μ ∗ 1_□), line by line

**Identity.** Σλ(n)n^{−s} = ζ(2s)/ζ(s) = ζ(2s)·ζ(s)^{−1}, so λ(n) = Σ_{d²m=n} μ(m). Correct.

**Reduction to coprime classes.** If (a, q) = 1 and d²m ≡ a (mod q), then (d, q) = 1 and m ≡ a·d̄² (mod q), which is
coprime to q. Correct. The class depends on d. The proof handles this by bounding each d-term by max over b with
(b, q) = 1, which is legitimate because max_a |Σ_d …| ≤ Σ_d max_b |…|. That step is implicit but sound.

**Small d (d ≤ D = (log x)^{A+1}).**
- For each d, the inner sum is a μ-sum over m ≤ y/d² ≤ x/d² in a coprime class mod q.
- Applying BV for μ at length X_d = x/d² needs Q ≤ X_d^{1/2}(log X_d)^{−B_μ}.
- Q = x^{1/2}(log x)^{−B} = (x/D²)^{1/2}·D·(log x)^{−B} = (x/D²)^{1/2}(log x)^{−B+A+1}. This is the paper's line,
  re-derived. Since log X_d ≍ log x, it suffices that B − A − 1 ≥ B_μ(A′) + 1.
- The contribution is ≤ D·x(log x)^{−A′}, which is x(log x)^{−A} with A′ = 2A + 1, as stated.
- Two remarks:
  - The detour through length x/d² is unnecessary. Since y/d² ≤ x, one can use the μ-bound with max over y′ ≤ x at
    the same Q.
  - The factor D is wasteful: Σ_d x/d² converges. Both points are harmless.

**Large d (d > D).**
- The trivial bound for the inner sum is x/(d²q) + 1, with d ≤ √x implicit because d² ≤ y.
- Σ_{q≤Q} Σ_{D<d≤√x} (x/(d²q) + 1) ≪ x log Q/D + Q√x. This is x(log x)^{−A}·O(1) + x(log x)^{−B}.
- Both are ≪ x(log x)^{−A} for B ≥ A. Correct.

**Parameter bookkeeping.** B(A) ≥ max(A, A + 2 + B_μ(2A+1)) works, so the admissible set is non-empty. **Lemma 1 is
correct.** The writing is slightly loose: "at most D times the bound for μ at length x/d²". The reasoning is fine.

**Use of Lemma 1.**
- In Step 3, after removing g, the modulus is q/g ≤ N^{θ−δ}, the length is about N/g, and the class is coprime. The
  lemma applies.
- In Theorem B the modulus is q/D = W∏_{i≠j}[d_i, e_i] and the length is about N/D. The lemma at x ≍ N/D needs
  N^{θ−δ}/D ≤ (N/D)^{1/2}(log N)^{−B}. This holds because D ≥ 1 and θ < ½, and x ≥ N^{1−θ} keeps the log-power
  saving. Summing over D with divisor weights loses only a power of log N. Correct.
- The bridging paragraph (l. 118–120) says "after a **fixed** factor g (resp. D)". D is not fixed: it varies with
  (d, e). The word should be dropped for D.

**Attribution: "proved by Vaughan's method ([7, Theorem 4], as cited in [2, Lemma 3])".** Checked against Pintz
arXiv:1004.1065v1, p. 6:

> "Lemma 3. Relation (2.2) is true for ϑ = 1/2. Its proof runs completely analogously to Theorem 4 of Vaughan [Vau]
> which is the analogous assertion for the Möbius function µ(n) in place of Liouville's function λ(n)."

Three points:
1. **"as cited in [2, Lemma 3]" is accurate** for the claim that Vaughan's Theorem 4 is the μ-version.
2. **"proved by Vaughan's method" is not in the source.** Pintz says only that Vaughan's Theorem 4 *is* the μ-assertion.
   He says nothing about its method. The phrase also invites confusion with Vaughan's identity, which is later (1977).
   This is an embellishment and should be dropped.
3. **Pintz's arXiv v1 has no bibliography entry for [Vau].** Its reference list contains no Vaughan item at all. So the
   identification of [Vau] with *Mean value theorems in prime number theory*, J. London Math. Soc. (2) 10 (1975)
   153–162, is the author's own. Crossref confirms that this paper exists with exactly these data. I could not check
   that its Theorem 4 is BV for μ, nor whether the Indag. Math. version of Pintz lists it.

Honest wording would be something like: "The same estimate for μ is due to Vaughan; Pintz [2, after Lemma 3] refers to
it as Theorem 4 of Vaughan, which we take to be [7]; we have not consulted [7]." Better still, cite a source that has
been read and that states BV for μ, for instance a textbook treatment of BV for sequences satisfying Siegel–Walfisz
with a bilinear decomposition. Since Lemma 1 itself is now proved here, the only thing that rests on hearsay is the μ
input. The status label should then read "BV for μ: cited, source not read".

## 3. Numbers, labels, cross-references, bibliography

**Re-computed in this reading:**
- 1417255/708216 = 2.0011620… > 2.0011.
- (4/3) log 4 = 1.84839 ≤ 1.85.
- 4k(k−1)/j²_{k−2} = 1.96529 (k = 5) and 2.08395 (k = 6).
- Admissibility of {0,2,6,8,12} (misses 1, 1, 4 mod 2, 3, 5) and of {0,4,6,10,12,16}.
- Differences {2,…,12}.
- Shifts r − H for r = 4, 5, 14, 13: {4,2,−2,−4,−8}, {5,3,−1,−3,−7}, {14,12,8,6,2}, {13,11,7,5,1}.
- 6 − (H₆ ∖ {6}) = {6,2,−4,−6,−10}; diameter of H₆ = 16.

**Against Pintz v1:**
- Theorem 1: 16 and {2,4,8}/16. Theorem 1″: even ≤ 18, with the integer ≤ 17 remark. The paper's A″ integer ≤ 13 is the
  analogue.
- Theorem 2: |d| ≤ 30. Theorem 2′: even |d| ≤ 18, or gaps ≤ 30.
- C₁(0.515) = 5, C₃(0.515) = 12.
- C₅(0.584) = 16, C₆(0.584) = 10.

All quoted correctly in the abstract and introduction. Pintz's Theorem 2 does not say d is even, and the paper's
Theorem B does. That is stronger and true, since H₆ is all even. Fine.

**Abstract against the theorems.** The abstract gives 16 → 12, 18 → 14, {±2,±4,±8}/16 → {±2,±4,−8}/12, and 30 → 16.
These match Theorem A, A′, A″ and Theorem B. "Both proofs need only M₅ > 2" is correct: B uses M_{k−1} with k = 6.
The abstract leaves out B's dichotomy (|d| ≤ 10 or gaps ≤ 16), which is acceptable.

**Labels.**
- Lemma 1 = BV for λ, Lemma 2 = M₅, Lemma 3 = slicing, Lemma 4 = appendix. Proposition 1; Remark 1; Theorems A and B.
- Every `\ref` resolves. The recompile produced no undefined references.
- The §4 bullet "Theorem A (A), (A′), (A″)" uses a label "(A)" that the statement never assigns. Write "Theorem A and
  (A′), (A″)".

**Bibliography.**
- All seven entries are cited: May15, Pin15, LWW26, Pin17, May16 ("cf."), Pol14, Vau75.
- Crossref confirms every DOI given: Pintz Indag. Math. 26(5) 883–896; Pintz 2017, Springer, pp. 369–379; Maynard
  Compos. Math. 152(7) 1517–1554; Polymath RMS 1, Art. 12; Vaughan JLMS s2-10(2) 153–162.
- Maynard, Ann. of Math. 181 (2015) 383–413 has no DOI in the entry and was not checked by Crossref. The data are
  plausible.
- LWW26 was not re-checked. Round 1 saw its abstract page.
- **Named but not in the bibliography:** Goldston–Pintz–Yıldırım (abstract and introduction), Chen (introduction),
  Mirsky (introduction). A journal would require all three.

**Layout.** Six pages, clean, with two flaws:
- **Proposition 1's proof is headed only "Proof."** It follows Lemma 1, Lemma 1's proof, and a bridging paragraph
  (p. 2). A reader cannot tell which statement it proves. Use `\begin{proof}[Proof of Proposition~\ref{prop:crit}]`,
  or move Lemma 1 before Proposition 1.
- Line 281–283 is 39 pt overfull: `Parity/PintzMaynard.lean` runs into the right margin on p. 5.

Smaller overfull boxes (2.6 pt, 10 pt) are invisible.

## 4. What a referee would still flag

### Must fix before posting (all are one-line edits)

1. **Status statement in the paper itself.** The stated status is "proofs on paper, read by AI referees; combinatorial
   part in Lean". The paper does not say it. The disclosure says AI was used in drafting, computation and the formal
   proofs, but nothing about who has checked the proofs. Add a sentence, for example: "The proofs have been read by
   several independent AI instances and by no human specialist; only the combinatorial deductions are formally
   verified." Without it, the preprint implicitly presents itself as checked in the usual sense.
2. **Lemma 1 attribution** (§2). Drop "proved by Vaughan's method". Say that the μ-estimate is taken from Vaughan as
   referred to by Pintz, and that [7] has not been read, or replace it with a read source.
3. **Lean pointer.** "file Parity/PintzMaynard.lean of the accompanying repository" gives no URL and no commit. A
   formal-verification claim in a public preprint needs both, plus the Lean and Mathlib versions, so that it can be
   reproduced. (I did not read the Lean file and cannot confirm the axiom claim or that its statements match §4.)
4. **Proposition 1's proof heading** (§3).

### Could improve

- Add bibliography entries for GPY, Chen and Mirsky. Strictly, a journal would insist; for an arXiv preprint this is
  strongly recommended.
- Remark 1: the one-variable optimum 4k(k−1)/j²_{k−2} is stated without citation or proof. It is true (re-computed),
  and the remark is not load-bearing. Cite a read source or say "one computes".
- Line 342–344: replace "≪_F" with the k-only constant, to match Lemma 4(b) (A4). Also O_F(c) at l. 244 versus
  O_{G₀,φ₀}(c²/η²) at l. 240: say "O(c²/η²) ≤ O_F(c)" or use one form.
- "after a fixed factor g (resp. D)": D is not fixed.
- D₀ is used at l. 238 before its definition at l. 241.
- Polymath sentence: rename J, c_l and f_{i,l}, and avoid λ_f next to Liouville λ.
- Lemma 2: name the two scripts (repository path and commit) so that "certify M₅ ≥ 2.00402" is reproducible. Archive
  their output.
- Novelty paragraph: "Maynard's papers" and "Pintz's later papers" are broad. Name what was checked. The earlier
  report asked specifically for Teräväinen's thesis (*Approximations to Landau's problems on prime numbers*); if it has
  been checked, say so. The hedge "may be known to experts" is appropriately modest.
- LWW26 sentence: "…forces λ(p+2) = −1; which supersedes…" is ungrammatical.
- Lemma 3 proof: "Let η → 0" is superfluous now that the statement carries the factor (1−η). "then η" is a remnant,
  since G₀ does not depend on η.
- Step 3: "λ_max ≪ (log R)^k" should be ≪_F (y_max(log R)^k).
- The proof of Lemma 1 can be shortened. The μ-bound at length x serves every d, and Σ1/d² removes the factor D.

### Not found

No fatal error. No statement in the paper is false as far as I can determine. No new gap: the only argument new
since round 3, Lemma 1, is correct.

## 5. Verdict

**Ready to post as a preprint once the four one-line must-fixes of §4 are made.** They are: the status sentence, the
Lemma 1 attribution, the Lean URL/commit, and the Proposition 1 proof heading. None of them touches the mathematics.

The label "proofs on paper, read by AI referees (not by a human specialist); combinatorial part formally verified in
Lean" is supported by the record:
- Theorem A: rounds 1–2 and the note reports.
- Theorem B: rounds 1–3. The round-3 edits are applied as requested.
- Lemma 1: checked here.

Two caveats belong with that label:
- (a) The BV-for-μ input is a citation whose source has not been read, and the paper should say so.
- (b) The Lean claim was not checked in this reading.

A further full adversarial round is not needed for the edits listed here, unless the proofs are expanded.

## What was checked and what was not

**Checked:**
- every earlier report item against the current text;
- Lemma 1 in full, including its parameters and its two uses;
- Pintz v1's Lemma 3 wording and bibliography;
- all numbers, shift sets and tuples (re-computed);
- every Pintz bound quoted;
- abstract against theorems against proofs;
- every `\ref`;
- the bibliography metadata via Crossref;
- the PDF against the source (recompiled), and the layout of all six pages.

**Not checked:**
- the Lean development;
- the scripts and `data/`;
- Vaughan 1975 itself;
- the journal version of Pintz 2015;
- LWW26 beyond round 1;
- the literature search;
- Maynard, Pintz 2017 and Polymath, which were not re-read here; their use relies on rounds 1–3.
