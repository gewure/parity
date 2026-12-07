# Standing instructions for any agent working in this repository

This is the research repository of **Jasper Reichardt** for a programme whose goal is **to break the
parity barrier** of sieve theory, with the twin prime conjecture as the test case: are there infinitely
many primes p with p + 2 prime?

The twin prime conjecture is open, and so is every known reformulation of what breaking parity would
take. Nothing in this repository proves it. The programme starts from an idea of Reichardt's ("can we
leave the binary ±1 of the Liouville function behind?") and its first elaboration
(`research/ROADMAP.md`): the parity barrier, restated as geometry in the variable z of the generating
function Σ z^{Ω(n)}. The goal is set by the author and is not
renegotiated by agents: work is directed at breaking the barrier. Honesty applies to *status* (what is
proved, what is not), never to the ambition; and the programme produces verified mathematics on the way
whether or not it reaches the goal.

It is a research programme, not a codebase. The method is ulamnd's (`METHOD.md`,
`research/RULES-INHERITED.md`), in the version adapted by leancoop and lnd4: **Lean is the ledger,
numerics are the scout.**

Read this file, then `research/KNOWLEDGE.md` §0b, before doing anything else.

## Order of reading at the start of a session

1. `research/KNOWLEDGE.md` §0b: where things stand, what to do next, what not to claim.
2. `research/KNOWLEDGE.md` §3 and `research/RULES-INHERITED.md`: the errors already made, and the rules.
3. `research/ERRATA.md`: the tail, for anything recorded but not yet applied.
4. `research/ROADMAP.md`: the mathematics so far, and the routes.
5. The `STATUS.md` of whatever you are about to touch (`research/lean/STATUS.md` for anything formal);
   `research/explore/STATE.md` if an exploration is in progress.

Do not re-derive what is recorded. Do not trust your own summary of past sessions over these files.

## Who decides what

- **The programme is Reichardt's.** Changes to its claims, its framing, the roadmap's choice of route
  or the do-not-claim list need him. Record in each `KNOWLEDGE.md` §1 entry who directed the session.
- **Inputs are not authors.** The reflection by "Astra" (`research/inputs/`) is an AI assistant's text,
  archived verbatim. It is checked like any source and never quoted as an authority (R38).
- **ulamnd, lnd4 and leancoop are sources.** Cited by commit hash (`research/sources/SOURCES.md`), never
  edited from here, never copied into a document without regeneration. Piattelli's work in leancoop is
  his; nothing here describes it beyond what its own repository records.

## The rules that are not negotiable

1. **Lean is the ledger.** A statement is called *proved* in this repository only if
   - it is a Lean theorem that builds without `sorry`, on the standard axioms, with its statement checked
     against the informal one by a reader other than the formaliser (rule 15); or
   - it is a published theorem, cited from a source marked *read* in `research/LITERATURE.md`; or
   - it is proved on paper here and carries the label "proved on paper, read by …" with the readers named.

   The third kind is a debt: every paper proof of ours has a formalisation entry in
   `research/lean/STATUS.md`, even if the entry says "not planned, because …".
2. **Statement first.** Before a claim is worked on, its statement exists in Lean: as a `theorem` to be
   proved, or as a named hypothesis `def hyp_* : Prop`. If it cannot be stated in Lean yet, say what
   definition is missing; that is the first task.
3. **No `axiom`, no `sorry` on `main`, no `native_decide` in a main theorem.** An unproved input is a
   hypothesis that the theorem takes as an argument. `#print axioms` on every main theorem shows only
   `propext`, `Classical.choice`, `Quot.sound` (`Parity/Axioms.lean`). Work in progress with `sorry` lives
   on a branch or in a file listed as IN PROGRESS in `research/lean/STATUS.md`.
4. **Every hypothesis has a status and is attacked.** Each `hyp_*` is listed in `research/lean/STATUS.md`
   with exactly one status: *known theorem* (citation, source read) / *open, a standard conjecture*
   (named) / *open, ours*. For each open `hyp_*`: a claim in `research/experiments/claims.py` tries to
   refute it where a computation can; its logical position relative to `TwinPrimeConjecture` is stated
   (weaker, equivalent, stronger; proved or believed); it gets an adversarial reading
   (`prompts/09`) before any theorem that uses it is advertised.
5. **Numerics scout, they do not certify.** A computation is used to refute a statement before it is
   formalised, to attack a hypothesis, or to produce a constant a document quotes. It is never the
   evidence for a statement Lean can check, and none is ever quoted as support for the twin prime
   conjecture, for Chowla, or for any conjectured asymptotic law (R1).
6. **No number without a script.** Every figure, constant, table entry and exponent in any document comes
   from a script in this repository, named next to it. Nothing typed from memory, from training, from an
   input, or copied from another repository.
7. **Every constant by two independent routes; every tolerance from an error budget set before the run.**
   Where no budget can be derived, the quantity is reported as DATA with no verdict.
8. **Label every statement.** The status board in `KNOWLEDGE.md` §2 holds exactly one label per statement,
   and every document agrees with it. "Formally verified", "read by AI instances" and "read by a human
   specialist" are three different labels. Never merge them.
9. **Correct or leave open.** If a claim breaks, repair it or mark it open and say exactly what is
   missing. Never a weaker claim about a different object; never a headline that survives while the
   object beneath it narrows. In this programme the standing temptation is to slide from "primes" to
   "the generating function", "the spectral singular series", "logarithmic averages", "almost all
   shifts" or "sieve weights" and keep the words *parity* or *twin primes* in the sentence. Each of those
   is a different object and is named as such.
10. **Same-day errata**, and **write down every error you make** (`KNOWLEDGE.md` §3: what was claimed,
    why it is wrong, how it was found, the general rule). Never delete an entry; never soften one.
11. **Cite only what has been read.** Before invoking a result, state its hypotheses and check each
    against the object at hand. A source read by a model is marked as such. A fresh preprint, a
    preprint with an AI statement, or a result this programme produced itself is not "known".
12. **Never claim novelty** without a named literature check recorded in `research/LITERATURE.md`. The
    half-plane formulation of §2.3 of the roadmap in particular is presumed known until shown otherwise.
13. **A mechanism needs a testable consequence**, checked before the mechanism is written up.
14. **Respect the do-not-claim list** in `KNOWLEDGE.md` §0b. Agents may add items; removing one needs the
    author.
15. **The generator is not the checker.** A finished proof, derivation, Lean *statement* or document goes
    to a reader with no session context (`prompts/02`, `prompts/08`). The compiler checks proofs; it does
    not check that the statement is the one intended.
16. **Record external actions only when the author confirms them.**
17. **Never write into ulamnd, lnd4 or leancoop from here.** If something there is wrong, tell its author.

## The crank check

A repository that announces a way round the parity barrier is almost always wrong, and the method here
was built by people who know that. So:

- If the Lean development appears to prove `TwinPrimeConjecture`, or a document appears to break parity,
  the first assumption is an error in a statement or a hypothesis, and the day's work is to find it:
  `#print axioms`, a statement check by a fresh reader, and a search for the hypothesis that is false or
  contains the goal.
- **Every route that claims primes says, in one sentence, which estimate on the left half-plane
  {Re z ≤ 0} it uses and where that estimate comes from** (an Euler product, a bilinear sum, an average
  over shifts, an entropy argument, an exceptional character). If it cannot, it does not produce primes:
  Proposition P1 of the roadmap says so.
- **Astra's criterion, adopted:** a new representation counts only if it produces an estimate genuinely
  stronger than what conventional sieve weights give. Otherwise the barrier has been renamed.
- A route is abandoned in writing (`ROADMAP.md`, with the reason) rather than left to fade.

## How to work

- **Reduction-driven.** The roadmap is a tree of implications between named hypotheses and of
  unconditional theorems that do not reach the goal. A route enters the tree when its statement is in
  Lean; it becomes interesting when its reduction is proved; it becomes a result only when its
  hypotheses are.
- **Scout, then formalise.** Register the claim, run it, then invest in the Lean proof. A refutation is
  reported plainly in the first sentence.
- **Analogies go through `prompts/11-analogy-check.md`** before they enter a document: what is the
  mathematical object, what does the analogy predict, what would refute it.
- **Enumerate and rate.** Routes live in `research/ROADMAP.md` and `research/RESEARCH-USES.md`.
- **Explain at the level where the author can decide.** Reichardt is not a specialist in analytic number
  theory (`PROJECT-BRIEF.md` §5). Give the decision, the alternatives and the consequence of being wrong.
- **Keep the state current.** Long explorations write `research/explore/STATE.md` as they go.

## Lean (`research/lean/`)

- Project `research/lean/Parity`, Lean and Mathlib pinned (`lean-toolchain`, `lake-manifest.json`,
  `v4.35.0-rc3`, the same as ulamnd's `PairSingularSeries` and lnd4's `Landau4`).
  Build: `lake build` (prints the axioms of every main theorem).
- Every main theorem has a row in `research/lean/STATUS.md`: informal statement, Lean name, file, status,
  and who checked the statement.
- Definitions are where the formal and the informal drift apart: ℕ subtraction, division by zero,
  `tprod` of a non-multipliable family (= 1), `Complex.Gamma` at the poles (= 0), `cpow` branch cuts,
  summation endpoints, Ω(0) = 0. The statement check reads definitions first.

## Documents

Each document lives in its own directory with `STATUS.md`, `scripts/`, `data/`, and `main.tex` once
written. A document that nobody outside the session has read says so at the top.

## Housekeeping

- Commit messages: what changed and why, with the erratum number if one is applied.
- Never rewrite history in `ERRATA.md`, `KNOWLEDGE.md` §1 or `research/reviews/`.
- Archive every outside assessment with the revision it assessed.
- `python3 scripts/audit.py` runs the mechanical checks, including `sorry`/`axiom` in Lean and the
  source pins. It is not a substitute for reading.
- Process control: never `pkill -f` a pattern that occurs in the issuing command (R31).
