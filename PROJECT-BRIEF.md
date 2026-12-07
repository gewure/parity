# Project brief

> **DRAFT, written by Claude on 7 Dec 2026 from Reichardt's opening request and the record of ulamnd,
> lnd4 and leancoop, in a session directed by Reichardt.** The template says the author writes this file
> by hand, because it is the one place allowed to hold beliefs rather than results. Everything below is
> quoted from the request, taken from a recorded document (source named), or marked **[author]**. Once
> Reichardt has confirmed it, delete this box and date the confirmation at the bottom.

---

## 1. The question

From the opening request (Reichardt to Astra; `research/inputs/2026-12-07-opening.md`): "Since the
Twin-Prime Conjecture rests on the sieve-theory problem of overcoming the parity barriere.. and there is
a close analogy in quantum science.. and both are kind of centering about functions … that rely on
return -1 or +1 … i wondered if there is any way to completely avoid this binary +/- pardigm at all."

And to this repository: "we want to work on somethin big. The parity barriere."

Goal, as stated by Reichardt on 7 Dec 2026 after reading the first README: "the goal of this program is
in fact to break the parity barriere." The first draft of this brief and of the README had reframed it
as a study of the barrier (KNOWLEDGE F4); corrected.

The first question on the way, in the roadmap's words: what is the generating-function view of the prime-factor spectrum
(Σ z^{Ω(n)} w^{Ω(n+2)}) worth for the parity barrier, and where exactly would an input that breaks parity
have to enter?

**[author]** Rewrite in your own words, after reading `research/ROADMAP.md` §0.

## 2. The claims

As understood from the request; the numbering is ours.

1. Dropping the binary ±1 representation can help overcome the parity barrier.
2. The richer object (phases, the joint spectrum, its generating function) offers analytic structure
   that a parity-based approach does not exploit (Astra's formulation, §4 of the reflection).
3. The quantum analogy carries usable mathematical content.
4. **[author]** Further claims.

## 3. What would refute each claim

1. Refuted if the representation carries no information beyond the counts and Selberg's example
   survives translation into it. **Refuted on 7 Dec** (claim T2; Lean `selbergGen_eq`; KNOWLEDGE F1).
2. Refuted for a given use if the structure it exploits is only available on the right half-plane of z
   (P1). Partly confirmed, partly refuted on 7 Dec: in one variable the structure is the Euler product
   (Selberg–Delange), and it works; for shifted pairs no Euler product exists. Open as a question of
   *which other input* (ROADMAP §2.5).
3. Refuted if every row of the dictionary is either standard (primon gas) or breaks where the problem
   lives (additive shifts; information versus cost). Largely refuted on 7 Dec (ROADMAP §2.6); kept as a
   dictionary, not a mechanism.

## 4. What exists already

- ulamnd at b65dd36: papers [Re1–Re5] on pair singular series, the template, `PairSingularSeries`.
- lnd4 at 018dcc6: the Landau-4 scoping round, whose route C (the parity barrier as a formal theorem) is
  this programme's route P, and whose finding (all singular-series work is parity-blind) applies here.
- leancoop at 833f212: the second-moment programme, including the twin-pair series (P6 there).
- Literature round 1 of 7 Dec (`research/LITERATURE.md`).

## 5. What the author can and cannot check himself

Reichardt (ulamnd `researchtemplate/README.md`): "a software engineer with no training in the field".
Can check: **[author]** (presumably: that Lean builds, what a Lean statement says at the level of its
definitions, that scripts reproduce numbers).
Cannot check: **[author]** (presumably: analytic proofs, the hypotheses of borrowed theorems, whether a
route is promising, novelty).
Has access to a specialist reader: **[author]**.

## 6. Resources and constraints

- Compute: a laptop. Python 3.14, standard library only for the suite (numpy, mpmath not installed).
- Lean 4 / Mathlib v4.35.0-rc3 via elan (installed; packages shared with ulamnd); tectonic for TeX.
- **[author]** Time, budget, and a date at which the programme is reviewed against its claims.

## 7. The do-not-claim list

Kept in `research/KNOWLEDGE.md` §0b, which is the authoritative copy. **[author]** Confirm it.

## 8. Output

**[author]** Proposed in the roadmap: (a) a Lean development stating the parity barrier in the z-plane
(route P), with Selberg–Delange as a named hypothesis; (b) the spectral singular series and its average
over shifts (route S), the one place where the ulamnd machinery applies; (c) an expository note: "what
the prime-factor spectrum can and cannot see", every statement labelled.

## 9. Standing preferences

Carried over from ulamnd and lnd4: explain at the level where the author can decide; effort estimates
with a range and a confidence; correct or leave open; vagueness is a signal that more literature is
needed; Lean as the ledger, numerics where they make sense. From the opening request: "please be very
creative", which the roadmap reads as: creative in what is tried, strict in what is claimed.

**[author]** Confirm, or replace.

Added 7 Dec 2026 (Reichardt, in conversation): "you do formalize in lean, if feaseable, along the way,
right?": formalisation proceeds alongside the mathematics wherever feasible; what is not formalised is
listed with its reason in the ledger of `research/lean/STATUS.md`.

---

## Initialization record

- Initialized on: 7 Dec 2026, in a session directed by Reichardt.
- Lean: 16 theorems proved, 4 hypotheses named (`research/lean/STATUS.md`).
- Claims registered as tests: T0–T6 (`research/experiments/`).
- Refuted by the first session: claim 1 (by T2 and Lean), claim 3 largely (by round A3).
- Literature round: done, by model instances with web access; every source carries its status.
- Confirmed by the author: **[pending: Reichardt]**.
