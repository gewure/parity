# paper-joint-barrier — status

*A short research note, separate from the map paper (Reichardt, 9 Dec 2026: "this would best be a new paper, not the map
paper"). Origin: a construction proposed by an outside reader (Gemini) after reading the map paper. Dated entries,
append-only. Nobody outside the session has checked anything here.*

## The candidate statement

**Proposition (two-scale joint parity barrier; to be proved).** For x large let y₂ = exp((log x)^{2/3}),
y₁ = x^{1/(log log x)²}, and w(n) = 1 + λ(n)[P⁻(n) > y₁] − α_x λ(n)[y₂ < P⁻(n) ≤ y₁] with
α_x = Φ(x,y₁)/(Φ(x,y₂) − Φ(x,y₁)). Then (i) 0 ≤ w ≤ 2; (ii) w(p) = 0 for primes p > y₁; (iii) Σ_{n≤x} w(n)λ(n) = Σ_{n≤x} λ(n)
exactly; (iv) w = 1 on every integer with a prime factor ≤ y₂, and Σ|w − 1| ≪ x(log log x)²/log x; (v) for every fixed
θ < 1, A > 0: Σ_{d≤x^θ} |Σ_{n≤x, d|n}(w(n) − 1)| ≪_A x(log x)^{−A}. So sieve data to any level θ < 1, exact global sign
cancellation and bulk (small-prime-factor) information together cannot detect primes. Shifted-prime version: conditional
on a rough-shifted-prime Chowla hypothesis; it is broken by Murty–Vatwani's hypothesis on moduli q ∈ (y₂, y₁].

## Ledger

| item | status |
|---|---|
| (i), (ii), (iii) and the exact reduction of (v) to Φ_λ(u, y) = Σ_{m≤u, P⁻(m)>y} λ(m) | **Lean** (`TwoScale.lean`: `twoScale_bounds`, `twoScale_prime`, `twoScale_sign_sum`, `sum_rough_multiples_of_not_rough`, `sum_rough_multiples_of_rough`), standard axioms |
| decay of Φ_λ(u, y) in the needed ranges | analytic input; reference/proof sought (A26) |
| α_x asymptotics, (iv) | elementary (Buchstab / Φ(x,y) ~ x ω(s)/log y); to be written |
| shifted-prime version; Murty–Vatwani discrepancy on (y₂, y₁] | outside reader's computation; to be checked (A26) |
| numerics | impossible at computable x: y₂ < y₁ needs (log x)^{1/3} > (log log x)², i.e. log x in the tens of thousands |
| novelty | A27 (2026-12-09): Ford 2005 posed the k = 1 case as open; no answer found in the checked citing literature (gaps: Opera de Cribro asymptotic-sieve chapter, Friedlander 2006 LNM notes, MathSciNet cited-by, Ramaré 2010 full text). No novelty claim (rule 12) until those are closed. |
| glued sequence answering Ford's k = 1 question (R(ν) ∀ν<1, (1.6), a_p = 0) | **proved on paper, read by nobody yet** — `note.md`; adversarial reading by a fresh agent commissioned 2026-12-09 |

## 2026-12-09 — created

## 2026-12-09 — A27 and the glued theorem

A27 (`literature-rounds/2026-12-09/A27-ford-question-citations.md`): Ford's question (arXiv:math/0401215 p. 3) is for
a single fixed sequence, non-negative, with R(ν) over all d ≤ x^ν, A(x) = x, g = 1/d; k = 1 left open by Ford. Not
answered in the literature checked. `note.md` written: dyadic blocks, α_j = V(y₁)/(V(y₂) − V(y₁)) (independent of
the position inside the block, so (1.6) holds at every x, not only at block ends), full proof modulo the fundamental
lemma and the PNT for λ, μ. The per-x proposition above is superseded by the theorem in `note.md` §3.

## 2026-12-09 — adversarial reading and revision 2

A fresh agent (prompts/02) read note.md rev. 1 (`reviews/2026-12-09-joint-barrier-note-adversarial-ec6f7d7.md`). Its verdict:
no fatal error; (i)–(iv) were re-derived and hold given FL + PNT; the statement matches Ford's question (A = x,
g = 1/d, where Ford says the regularity conditions are trivial).
- **Accepted, re-derived:**
  - G1: averaging with Ford's Theorem 2 sequence answers the question in its strongest reading (fails (1.3) for
    every k). Added as a Corollary, which depends on Ford's Theorem 2 and on Bombieri's theorem as Ford states them.
  - G2: the second scale is unnecessary. Rev. 2 is one-scale (B31).
  - G3: Hooley's condition fails (≍ xℓ³/log x from prime moduli p ≤ y). Recorded in Remark 2 as a main-term
    computation.
  - G4: the FL citation is replaced by Ford's notes Thm 3.6(b) (read).
  - All expository items.
- **Rejected:** none.

Status of the theorem: **proved on paper; read by one fresh AI reader (Claude agent, 2026-12-09); not read by a
human specialist.** Novelty: not claimed (rule 12). The gaps are those of A27: Opera de Cribro ch. on the asymptotic
sieve, Friedlander 2006 LNM, MathSciNet cited-by, Ramaré 2010. The reviewer also names Bombieri's memoir and Tao's
2016 notes.

## 2026-12-09 — rev. 3 (§6 threshold), second adversarial reading, rev. 4 = main.tex

- **Rev. 3** added the Hooley threshold: Theorem A′ (two scales; Hooley's condition up to x^{1/(6(log log x)²)},
  no primes) and Proposition B (Hooley at a fixed level x^α forces primes in Bombieri's regime).
- **Second reading** (`reviews/2026-12-09-joint-barrier-note-s6-adversarial-5735b5b.md`). Verdict: A′ correct; B
  correct in substance; a false quoted equivalence, overclaims, and Ford's p. 4 remark missing. All findings were
  accepted after re-derivation (B32). None was rejected.
- **`main.tex`** (amsart, 7 pp.) is now canonical, and `note.md` is superseded.

| statement | status |
|---|---|
| Theorem A, Corollary 1 (averaging with Ford Thm 2; uses Bombieri's theorem as Ford states it) | proved on paper, read by two fresh AI readers; not read by a human specialist |
| Theorem A′ | proved on paper, read by one fresh AI reader; not read by a human specialist |
| Proposition B | consequence of Bombieri's theorem, read here only in Tao's exposition, transferred by a routine argument; Step 3 sandwich written out in rev. 4 but not yet re-read; credited to the Murty–Vatwani mechanism; **not claimed as new** |
| novelty of A, A′ | not claimed (rule 12); A27's gaps remain open |
| Murty–Vatwani p. 646 attribution | from A7 (read by a model from an archived PDF); the second reader could not access the PDF |

## 2026-12-09 — third adversarial reading, Gemini review, Aquila preprints → rev. 6

Third reading (`reviews/2026-12-09-joint-barrier-paper-adversarial-7513f3e.md`): no fatal error. Theorem A, A′ and
Proposition B (including Step 3 and the order of limits) were re-derived. Gaps G1–G8 and E1–E7 were accepted (B33);
none was rejected.

Gemini's outside review (pasted by Reichardt, 9 Dec) was checked point by point:
- Ford (2.3) does cover Theorem 2 (bound 0 ≤ b_n ≤ 2);
- the polish items were applied;
- its "Θ ≥ u" referred to a misreading;
- its suggestion to strengthen Theorem A′ had already been made in rev. 5.

A28: Aquila's second preprint claims (Thm 6) a stronger statement at a fixed ordinary level that implies a variant of
Proposition B. It is now cited, and B is marked as not new. Neither preprint addresses Theorem A or Theorem A′.

| statement | readers |
|---|---|
| Theorem A, Corollary 1 | three fresh AI readers + Gemini; no human |
| Theorem A′ (x^{1/(7 log log x)}) | one fresh AI reader for this version (two for the earlier x^{1/(6ℓ²)} version) + Gemini; no human |
| Proposition B | two fresh AI readers + Gemini; not claimed as new |

Outreach to Ford or another expert is Reichardt's decision. It is not recorded as done (rule 16).

## 2026-12-09 — sent to K. Ford (external action, confirmed by Reichardt)

Reichardt sent the paper (rev. 6, commit 871fb91) to Professor Kevin Ford. He confirmed this in session on
9 Dec 2026 ("ive sent it to Professor Ford"). Any reply will be archived in `research/reviews/` with the revision it
assessed.

## 2026-12-09 — rev. 7 (window) and its adversarial reading → rev. 8

- Rev. 7 added Theorem A″ (Hooley level x^{1/(7u)}, u regular with u log u/log log x → ∞) and Proposition B′
  (a sequence-dependent u_a → ∞).
- Reading (`reviews/2026-12-09-joint-barrier-window-adversarial-2ce0680.md`): A″ correct as stated, every hypothesis
  on u used and sufficient; B′ correct after the repairs P1 and P2; two unproved interpretive claims (B34). All
  findings were accepted; none was rejected. Rev. 8 applies them.
- Ford received rev. 6. Rev. 7–8 add the window results; they change nothing in Theorems A, A′, Proposition B.

## 2026-12-10 — published on Zenodo (external action, confirmed by Reichardt)

Reichardt reports that the paper is deposited on Zenodo ("the ford-paper is published on zenodo"). The DOI and the
deposited revision are not yet recorded here: ask him. From now on the paper is **frozen**, in maintenance only. It is
reopened only for a fatal proof issue, a substantial gap, a novelty problem or a material problem with the published
claims (Reichardt, and Astra's ticket `inputs/2026-12-10-astra-map-ticket.md`). Revisions 7–8 (Theorem A″,
Proposition B′) are in the repository. Whether they are in the deposit depends on the revision deposited.

## 2026-12-10 — novelty spot-check against the OpenAI manuscript collection (maintenance)

github.com/openai/math CONTENTS.md (sha256 360b1182…, 373 result-family headers) was searched for "asymptotic sieve",
"Bombieri", "Ford", "Hooley", "parity problem", "sieve" and "Möbius cancellation". No family addresses Ford's
question, Hooley's condition or Bombieri's asymptotic sieve. Nearest are family 007 (ordinary two-point Chowla) and
family 011 (μ(p − 1) = 1 i.o.), which do not touch it. No change to the published paper.

## 2026-12-10 — maintenance note (not material)

A30 (Murty–Vatwani read in the JNT version via the Wayback copy of Murty's PDF): their Thm 1.1 assumes EH for the
primes at level x^θ(log x)^C, and the twisted hypothesis is equidistribution relative to the mean, over classes a
coprime to q. The paper's Remark "Status and credit" says "at level x^θ" and "a Möbius-twisted analogue". That is
imprecise, but it does not affect any statement of the paper. No change to the published version. Fix it if there is
ever a v2.

## 2026-12-11 — Zenodo identifiers (from Reichardt)

Record: https://zenodo.org/records/25068922 ; DOI: https://doi.org/10.5281/zenodo.25068921 (as given; 25068921 is
presumably the concept DOI and 25068922 the version record). Entered in CITATION.cff, the README and the map paper's
bibliography.

## 2026-12-11 — MATERIAL: one published sentence superseded (Theorem C)

Theorem C (`explore/complementary-level/theoremC.md` rev. 2; read by one fresh AI referee, no fatal error): bounded
sequences with R(ν) and Hooley's condition at x^α, with ν + α > 1 and fixed ν, satisfy S₁ ∼ x. The argument was
suggested by Gemini, written out and checked here.

Consequences for the published paper (Zenodo v1):
- The "Status and credit" remark says that "with R(ν) for one fixed ν only, Bombieri's parametrisation is not
  available, and the question remains open". That is now superseded for k = 1.
- Theorems A, A′ and Proposition B are unaffected. Proposition B is contained in Theorem C, up to Theorem C's
  stronger error assumption (log-power savings against Proposition B's o(x/log x)).

Reported to Reichardt, who decides on a Zenodo v2.

## 2026-12-11 — decision: no v2 (Reichardt)

Reichardt: leave the paper alone; material corrections only. The remark "remains open" describes the state of the
literature and is still accurate: Theorem C is unpublished and has been read only by an AI referee. So no correction
is needed. Theorem C stays in the repository and the map. Its natural home is a sequel paper, together with the
converse (ROADMAP §2.39), if that work succeeds. Revisit only if an expert asks for it, or if the remark is shown to
mislead.
