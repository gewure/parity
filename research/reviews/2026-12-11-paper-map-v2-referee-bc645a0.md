adversarial reading by a fresh Claude agent of research/paper-map/main.tex at commit bc645a0

Reader: a fresh Claude agent with no session context, following `prompts/02-adversarial-reading.md`.
Files read: `research/paper-map/main.tex`, `main.pdf` (29 pages, rendered with pdftoppm and inspected, pp. 9-20 at
90 dpi), `data/refs_pdf.tex`, `data/numbers.tex`, `data/refs-verification.md`, `STATUS.md` (paper-map). Nothing else in
the repository was opened; no Lean source, no companion preprint, no cited paper. This is an AI reading, not a
specialist's.

Focus, as asked: the additions since the last public version (§4.1 derivation no-go and transport no-go; the
Sawin–Shusterman level structure; §6.2 complementary-level / hyperbola paragraph; §6.4 "Why global cancellation is not
enough"; §7.3 "Non-sieve observables" and Table 1; the Pintz–Maynard |d| ≤ 12 improvement and its limit), and their
consistency with the rest.

---

## FATAL (a statement in the paper is false as written)

### F1. Frontier item 5: the F_q[T]-encoding no-go is false without a normalisation of φ(1)

Location: §8, item 5 (main.tex l. 1070–1073), labelled [Lean].

Claim: "a map from ℤ to F_q[T] sending primes to irreducibles with (φ(n+2))' = (φ(n))' does not exist: the derivative
would be constant along 1,3,5,…, hence 0, and over a finite field an irreducible polynomial has nonzero derivative."

Why it is wrong: shift invariance gives φ(n)' = φ(1)' =: D for every odd n. Nothing in the stated hypotheses makes
D = 0. Counterexample: φ(n) = T + n̄ (n̄ the residue of n mod p, so a constant of F_q). Every φ(p) has degree 1 and is
therefore irreducible. Every derivative is 1. So all the stated hypotheses hold, and the map exists. The step "hence 0"
needs φ(1)' = 0, for example φ(1) = 1 (automatic if φ is multiplicative) or φ(1) constant. The second half of the
argument is correct: over a perfect field, f' = 0 forces f = g(T)^p, which is reducible when deg f > 0.

Confidence: high that the sentence is false as written. I could not check whether the Lean theorem carries the missing
hypothesis. If it does, only the prose is wrong. If it does not, the Lean statement is not the statement the prose
describes, and a statement check (rule 15) is due either way.

Fix: "a map … with φ(1) = 1 (as for any multiplicative map), sending primes to irreducibles, with (φ(n+2))' = (φ(n))',
does not exist: the derivative would be constant along 1,3,5,…, equal to φ(1)' = 0, …". Give the Lean name in
Appendix B. Also add a clause saying that the no-go is near-trivial once φ(1) is fixed. It rules out the literal
encoding, not a function-field-type argument.

### F2. §6.2, last paragraph: wrong cross-reference turns the argument upside down

Location: l. 703–705: "twisted information at such levels cannot force primes even in Bombieri's setting (third bullet
above)."

Why it is wrong: the third bullet says that a fixed power x^α *is* enough. The statement needed is the *second*
bullet, that moduli up to x^{1/(7 log log x)} are not enough. (log x)^A lies below x^{1/(7 log log x)} for large x, so
the second bullet applies. Read literally, the sentence cites a theorem that says the opposite.

Fix: "(second bullet above)".

### F3. Table 1, row 1: "furthest rung: K0 or K0′" is the trivial statement

Location: Table 1 (l. 986), last column.

Why it is wrong: the paper stresses twice (§6.4 l. 798, Figure 16, Lean `K0_or_K0'`) that "K0 or K0′" is trivial. A
table that offers it as the furthest reach of an observable says either nothing or something that was not meant.
Figure 15 gives the same Selmer/root-number family the rung "K1, hence K0 and K0′". Table 1 and Figure 15 disagree.

Fix: "K0 and K0′ (via K1) if balance is shown; one of K0/K0′, specified, if one sign is shown infinitely often", or
just "K1 (hence K0 and K0′)" to agree with Fig. 15.

---

## GAPS (may be true, not established here, or labelled more strongly than supported)

### G1. Pintz–Maynard: "Within that method 12 is optimal" carries no label and no argument

Location: §6.4, l. 803.

The sentence is a flat assertion with no label. The reason given after it (λ beyond level 1/2) is [heur]. In the
Maynard-sieve setting, optimality is a statement about the supremum of a variational quantity M_k over *all*
admissible weights and tuples. Computations with polynomial trial functions give lower bounds for M_k, not upper
bounds, so they cannot show that 10 fails. An upper bound needs a dual argument.

Fix: either "with the sieve weights we tested, |d| ≤ 10 is not reached [num]", or give the upper-bound argument and
label it [here]. The same applies to "(about x^{0.55})". The number has no script or derivation, against the paper's
own "every number from a script" (§8). Name the script and say what quantity was computed (which k, which M_k
threshold).

### G2. Pintz–Maynard limit: the "CRT-coherent" sentence is muddled and compared against the wrong benchmark

Location: l. 804–806.

The text reads "in residue classes that vary with the factorisation of the modulus — the same CRT-coherent structure
that limits Zhang-type estimates for the primes — and no current method reaches that". Zhang/Polymath estimates do not
fail because of CRT-coherent classes. They *require* such classes (and smooth moduli), and *succeed* for them: Polymath
8a obtains a level of 1/2 + 7/300 ≈ 0.523 for primes, for smooth moduli and coherent classes. That figure is from my
memory, not from a source opened here. If the requirement is λ at about x^{0.55}, the honest obstruction is that 0.55
lies beyond any known Zhang-type level (and that the Type I/II machinery for λ in place of Λ would have to be redone),
not the coherence.

Fix: say precisely which estimate is needed: λ in progressions a_q mod q, for which moduli (all, or smooth), at level
0.55, with what kind of residue classes. Compare it with the best known Zhang/Polymath level, cited from a source
read.

### G3. Sawin–Shusterman level structure: numbers and structure cannot be checked; label mixes [heur] and [lit]

Location: §4.1, l. 466–469.

- The levels "about 0.507" and "about 0.493" (in degree), "summing to 1", "both for individual moduli with power
  savings", and "a Murty–Vatwani-type deduction" are all attributed to [SS22] with [lit]. `data/refs-verification.md`
  records SS22 as "AI reading (A11)". None of these figures can be verified without the paper. Two "about"s that sum
  to exactly 1 suggest that one was defined from the other. That is fine, but say so.
- "the derivative supplies the second" is the same reading that two sentences earlier is labelled [heur] ("in our
  reading, Pellet's formula [heur]"). The same claim then carries two labels.
- Murty–Vatwani (2017) as the template for SS (arXiv 2018) is an interpretation. Whether SS cite MV, or use a
  different combination (for example Fouvry/BFI-type), is not stated.

Fix: give theorem numbers from [SS22] for each level, state exactly what each theorem asserts (individual moduli or on
average; which q-range), and move "the derivative supplies the second" and "MV-type deduction" under [heur].
Confidence that something here is wrong: low. Confidence that it is unverifiable as written: high.

### G4. §6.4 "Why global cancellation is not enough" (an abstract headline) rests on a construction that is not in the paper or in a citable preprint

Location: §6.4, l. 860–867, and the abstract.

The construction is "transferred to the twin densities; written out in the accompanying repository". [RJB] covers the
Bombieri setting for the primes, with b_n = 1. The transfer is not obvious. For b_n = 1, the λ-cancellation on
multiples of d up to level x^{1−ε} reduces by complete multiplicativity to the PNT for λ on [1, x/d]. For a model b_n
with the local densities of Λ(n−2) (for example κ·n/φ(n) on odd n, or a periodic-mod-W model), one needs
Σ_{n≤x, d|n} λ(n) b_n ≪ (x/d)(log x)^{−B} uniformly for d up to x^{1−ε}. That holds for a well-chosen multiplicative
b. It fails, or is unknown, for a periodic model with W > (log x)^{B+1}, because λ in progressions to such moduli is
not known. The one estimate that makes the transfer work is not shown. Note also that Σ a_n μ(n) ≈ 0 requires β to
balance Σ_rough μ² b against Σ_nonrough μ² b. That is fine, but it belongs in the text.

Fix: in the paper, give b_n explicitly (one line), the choice of β, and the uniform λ-cancellation estimate the
construction uses, with its source. Alternatively, cite a dated document that contains the proof. Until then the
abstract's "proved on paper" should read "argued in the accompanying repository".

### G5. §6.2 hyperbola theorem: novelty and "Ford left open" framing in tension with the attribution

Location: l. 689–699.

The paragraph says that the argument is "the abstract form of a mechanism known for specific sequences — Pan (1982),
Murty–Vatwani, Huang–Li", and also that it "would answer the prime case of the case α+ν>1 that Ford left open".

- If Pan's 1982 mechanism is the same hyperbola split, a reader will ask why Ford (2005) regarded the abstract case as
  open. Either Ford's setting differs in a way that matters (say how), or the case was answerable before 2005, and
  "Ford left open" overstates the novelty.
- The abstract also presents "forces primes at a fixed level x^α" as one of "two observations of ours". By §6.2 that
  half is Bombieri plus the fundamental lemma, "following MV". What the paper itself adds is the negative half (D = 1,
  and up to x^{1/(7 log log x)}).
- "it would answer the prime case of the case α+ν>1" is ungrammatical. Write "it would settle the prime case (k = 1)
  of Ford's question for α+ν>1".
- The sketch omits one point: the main term from the small-divisor part equals the expected prime count only if the
  density function g satisfies a PNT-type estimate (Σ_{m≤M} μ(m)g(m)log(x/m) → the singular series). State this
  hypothesis on g.

Fix: drop "observation of ours" for the positive half in the abstract, and rephrase the Ford sentence as "we do not
know whether the general statement was recorded; in the cases [Pan82, MV17, HL20] it is the mechanism", with the
check recorded in LITERATURE.md (rule 12).

### G6. Citations for the new attribution are not read or not labelled

- [Pan82] has no title and is "as cited in [HL20]". That is a citation of a source not read, against the paper's own
  rule ("Cite only what has been read"). Either read it and give the full entry, or write "Pan (as reported in
  [HL20])" in the text.
- [HL20] is an arXiv preprint (2020) with no published version given. It is cited in §6.2 with no label. Under the
  paper's legend it needs [preprint] if it is unpublished.
- Appendix C claims that bibliographic data "were checked against Crossref, zbMATH Open and arXiv records", but
  `data/refs-verification.md` (8 Dec) does not cover the later additions: Pan82, HL20, Bui97, RPM, RJB, Aq26, Mir49,
  Dav37, GT12, Fo05, LWW26, Lic26, Ker26 and others. Either extend the verification table or narrow the sentence.
- [RPM] and [RJB] are Zenodo DOIs. Paper-map STATUS (10 Dec) says "Zenodo release DOIs are still to come". Confirm
  that both DOIs resolve before release. A dead DOI in a public version is an erratum.
- [Aq26] (hexagonmath.org, "hexagon:2611.01251v1") is an unusual venue for a claimed partial converse. It is labelled
  [preprint], which is correct, but give an author affiliation or a stable URL.

### G7. Appendix B does not list the new Lean claims; "each statement has been checked" is not supported

Location: Appendix B (l. 1146–1184).

The following [Lean] statements in the text have no Lean name in Appendix B:
- additive + Leibniz ⇒ 0 (§4.1, §8 item 5);
- δ_2(n+2) − δ_2(n) = −2n−1 (§4.1);
- the exact product rule for δ_p (Table 1);
- the transport no-go "0, 1 or n" (§4.1);
- the F_q[T] encoding no-go (§8 item 5);
- "irreducible over a finite field ⇒ nonzero derivative".

Paper-map STATUS records the Lean statement check of the cited theorems as pending ("still pending for all 41+
theorems", and "Remaining … the Lean statement check" in later entries), while Appendix B asserts "Each statement has
been checked against its informal reading". F1 shows the check did not cover item 5.

Fix: add the names. Replace the sentence with the actual status, for example "statements checked by … for the items
marked; the rest pending".

### G8. Label inconsistencies carried over (consistency with the rest)

- FM24 (arXiv, unrefereed) is [preprint] in §6.1, but it sits under [lit] in the Fig. 3 caption ("\cite{Bom76,FM24,TaoB}
  \lit", which also covers a blog post). The §1 takeaway cites it unlabelled.
- §4.1 "Nor is any continuous ±1-valued character … (Chebotarev) [here]" is a standard consequence of Chebotarev. [lit]
  or no label would fit better. It is also a non sequitur where it stands (see E3).
- Table 1, row 2, "not additive … [Lean]": the Lean result is stated only for p = 2 (§4.1). Either say "(p = 2 in
  Lean)" or note that the general case is the one-line identity δ_p(n+2) − δ_p(n) = (2 − (n+2)^p + n^p)/p.
- §6.2 "savings of at most about (log x)^{−1/2}" against §6.4 "Lichtman … binary Chowla with saving (log x)^{1−ε}". These
  are different sums (μ(p+2) against λ(n)λ(n+1)), but a reader will see a contradiction. Say which sum each refers to.

---

## EXPOSITORY

### E1. Version line

The date line still reads "Version 1, 11 December 2026" (l. 43). This revision follows the public version 1 (STATUS
entry "final referee applied; version 1", tag map-v1). It must read "Version 2" with its own date, and a short "changes
since version 1" note would help readers of v1.

### E2. Murty–Vatwani is stated five times; global cancellation four times

- MV appears in §6.2 (l. 672–674, 701–702), Fig. 14, Fig. 15, §6.3 "Two formulations" item 2, §6.4 "Where it stops"
  (l. 853–856), §7.3 "Neutrality" (l. 1000–1001), and §8 item 1. Version 1's referee already deferred "stating MV once
  only".
- "Global cancellation is not enough" appears in the abstract, §6.2 bullet 1, §6.2's last paragraph, §6.4's new
  paragraph, and §8 item 3.

Suggested cut: state MV once, precisely, in §6.3 item 2 (with θ, the log power, and p. 647), and refer back to it
elsewhere ("MV's hypothesis, §6.3"). Merge §6.2's last paragraph (2026 methods at log-power levels) into the new §6.4
paragraph, which is its natural home, and keep §6.2 about the abstract threshold only.

### E3. §4.1 is now overloaded and out of order

The subsection runs: SS theorem → Pellet reading → Leibniz no-go → Buium/digits → "not both" → transport no-go → SS
level structure → Chebotarev. The SS level sentence interrupts the derivation argument, and the Chebotarev sentence
has no connection to its neighbours.

Suggested order: (i) the SS theorem *and* its level structure; (ii) the Pellet reading [heur]; (iii) the derivation
triangle (Leibniz, Buium, digits) as one itemised block; (iv) the transport no-go; then the digits figure. Cut the
Chebotarev sentence, or move it to §7.3's "neutrality" paragraph, where real characters are discussed. Also fix "Nor
can the factorisation be transported to a setting where it can": "it can" has no clear antecedent.

### E4. Table 1 duplicates material

- Row 2 (p-derivations) repeats §4.1.
- Row 4 (twisted dial) repeats §6.2 and the matrix row of Fig. 11.
- Row 3 overlaps Table 2's "spectral expansion over GL(2)".
- The provenance "(from an outside discussion; assessed here)" is vague. By STATUS it is Gemini's physics-vectors
  input. Name it, consistent with the disclosure in §9.
- The §7.3 lead-in "The first two do not separate Ω(p+2)=1 from 3,5,…" does not fit row 2, which is not about the
  parity of Ω(p+2) at all.

Suggestion: keep rows 1 and 3, fold them into Table 2, and drop the separate table. Otherwise add \addlinespace between
rows; the rendered table (p. 20) runs rows together.

### E5. AI disclosure inconsistent

The title footnote says "outside reviews and one argument from Google Gemini". §9 says "Outside reviews came from
Google Gemini and OpenAI systems". Make them agree.

### E6. Smaller points

- Fig. 14 caption, "passes every test": say "passes all sieve tests and all twisted tests up to that level".
- §6.2: "the sequence has the expected primes" should say what is expected: Σ a_nΛ(n) ∼ (singular series)·X, under
  the density hypotheses.
- Appendix B (`app:lean`) is never referenced from the text. A pointer next to the first [Lean] label, or in the label
  legend, would let readers find the names.
- §4.1, Buium: the additivity defect is *minus* the carry polynomial: δ(a+b) − δ(a) − δ(b) = −((a+b)^p − a^p − b^p)/p.
  The sign is immaterial to the argument; write "up to sign".
- [GGPY08] lacks volume and year; [Mir49] has key 1949 and year 1948.
- Glossary: add "Murty–Vatwani hypothesis", "Bombieri's setting", "twisted level", and "K0/K0′/K1". All are used across
  several sections.

---

## What I checked

- **Leibniz no-go.** An additive f: ℤ→ℤ is n ↦ cn. Leibniz gives c·mn = 2c·mn, so c = 0. Correct. Additivity is
  needed: the arithmetic derivative obeys Leibniz and is nonzero.
- **Buium p-derivation.** The product rule was verified by expansion. The additivity defect is as stated up to sign.
  δ_2(n+2) − δ_2(n) = −2n−1 was verified.
- **Transport no-go** (odd integers → integral domain, multiplicative on coprime arguments, f(n+2) = f(n)+c). The value
  is f(1+2k) = f(1) + kc, and f(1) ∈ {0,1}.
  - f(1) = 0: f(3)f(5) = f(15) and f(3)f(7) = f(21) give c = 0 (if c ≠ 0 they force 1 = 0).
  - f(1) = 1: f(3)f(5) = f(15) gives c(2c−4) = 0, hence f ≡ 1 or f(n) = n. In characteristic 2 the relation
    f(3)f(7) = f(21) gives c² = 0.

  The statement is correct in all characteristics.
- **F_q[T] encoding no-go:** false as stated (F1). It is correct with φ(1)' = 0.
- **Digit polynomials:** 17·18 = 306 with carries 5 and 2, and 1234 ↦ T³+2T²+3T+4, both verified.
- **Hyperbola argument:** checked as a sketch. Λ(n) = Σ_{mk=n} μ(m)log k. Divisors m ≤ x^θ go to sieve data, which
  needs θ < ν. For m > x^θ, k < x^{1−θ} and μ(m) = μ(n)μ(k) on squarefree n go to twisted data, which needs 1−θ < α.
  The admissible θ form a non-empty set iff ν+α > 1. The main-term hypothesis on g is missing (G5).
- **§6.4 construction:** the structure was checked (weights in [0,2] for β ≤ 1; primes beyond y get weight 0; β
  balances the μ² mass). The transfer estimate is missing (G4).
- **Comparisons:** (log x)^A < x^{1/(7 log log x)} for large x (basis of F2). MV level bookkeeping is consistent across
  §6.2, §6.3, Fig. 14, Fig. 15 and §8 item 1.
- **References and citations:** all \cite keys resolve to \bibitem and no \bibitem is uncited. All \ref targets exist
  and the PDF has no "??". The new passages are present in the compiled PDF (dated 11 Dec 23:29, same as main.tex).
- **Figures:** pp. 9–20 rendered, with Figs. 10, 11, 14, 15, 16 and Table 1 inspected. No overlaps or clipping. Table 1
  is cramped.

## What I did not check, or could not without resources I do not have

- Sawin–Shusterman's levels 0.507/0.493, the claim that both hold for individual moduli, and the q > 685090 p²
  threshold. Without [SS22], I can say only that these are unverified (G3).
- Pintz's |d| ≤ 16, the |d| ≤ 12 computation in [RPM], the x^{0.55} requirement, and the optimality claim. No script
  or preprint was opened.
- The content of Pan 1982, HL20 and MV p. 647, and whether Ford 2005 states the α+ν > 1 question in the form claimed.
- Any Lean statement. The [Lean] labels were taken at face value except where the prose itself is false (F1).
- The accompanying-repository proofs of the §6.4 transfer and of the hyperbola theorem.
- Whether the Zenodo DOIs resolve.
- §§1–3, 5 and 7.1–7.2 were read for consistency only, not re-refereed.
