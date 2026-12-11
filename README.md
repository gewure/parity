# parity: a research programme on the parity barrier

**The problem.** Sieve methods cannot tell integers with an even number of prime factors from integers with an odd
number. This is the *parity barrier* (Selberg), and it is what stands between sieves and the twin prime conjecture:
infinitely many primes p with p + 2 prime. The conjecture is open.

**The goal** (set by the author, Jasper Reichardt): to break the parity barrier, with twin primes as the test case.
**Status:** not reached. Nothing here proves the twin prime conjecture or breaks the barrier at the shift 2. What the
repository does contain is verified mathematics produced along the way, together with a full record of how it was
checked, including every error that was made.

## What is here

| result | where | status |
|---|---|---|
| **Ford's 2005 question, case k = 1.** A non-negative sequence with sieve data at every level below 1 and strong global Möbius cancellation can contain no primes. A two-scale version also passes Hooley's condition up to x^{1/(7 log log x)}. At a fixed level x^α, the condition forces primes (Bombieri regime). | `research/paper-joint-barrier/` | published on Zenodo, [doi:10.5281/zenodo.25068921](https://doi.org/10.5281/zenodo.25068921); proofs on paper; the exact identities in Lean |
| **A map of the parity barrier.** The mechanism; what is known; where each kind of information stops; what would suffice, including the unrefereed 2026 claims, which are labelled as such; what we tested; open questions. | `research/paper-map/` (paper), `research/map/` (Markdown map and web page) | draft, revised after several referee readings; versioned |
| **Averages over the shift of a two-parameter singular series.** | `research/paper-S2/` | draft note |
| **Pintz's parity theorem via Maynard's sieve.** λ(p+d) = −1 for infinitely many primes p for some even 0 < \|d\| ≤ 12 (Pintz 2015: 16). An almost prime p+d with an odd number of large prime factors for some 0 < \|d\| ≤ 16 (Pintz: 30). | `research/paper-pintz-maynard/` | published on Zenodo, [doi:10.5281/zenodo.25103829](https://doi.org/10.5281/zenodo.25103829); proofs on paper (not peer-reviewed); combinatorial part in Lean |
| **An abstract twin analogue.** Global cancellation of μ(p+2), even with sieve data at every level, does not give twins by sieve reasoning. | `research/explore/twin-shadow/` | proved on paper; read by one AI referee |

## How to check it

**Lean** (Lean 4 + Mathlib, pinned in `research/lean/Parity/lean-toolchain` and `lake-manifest.json`):

```
cd research/lean/Parity && lake build
```

The build prints `#print axioms` for every main theorem (`Parity/Axioms.lean`); each should show only `propext`,
`Classical.choice` and `Quot.sound`. Any unproved input is a named hypothesis `hyp_*` passed as an argument, never
an `axiom`. `research/lean/STATUS.md` lists every main theorem with its informal statement and its status, and says
who checked that the Lean statement says what the text says.

**Numerics and figures** (Python 3; numpy/scipy for some scripts):

```
python3 research/experiments/run.py                 # claim suite (seconds); writes REPORT.md
python3 research/paper-map/scripts/make_figures.py  # data files and numbers for the map paper
python3 -m unittest discover -s research/tests      # unit tests
python3 scripts/audit.py                            # bookkeeping: sorry/axiom, hypotheses listed, source pins
```

The papers build with `tectonic main.tex` in their directories.

## How to read the repository

The labels and the error record are deliberate. They are the method.

- **Status labels.** Every statement carries exactly one label: *proved in Lean*; *published* (cited); *preprint*
  (unrefereed claim, never used as a theorem); *argued here* (our own proof on paper, with its readers named);
  *numerical* (finite evidence, never support for an asymptotic claim); *heuristic*.
- **Errors are recorded, never deleted.**
  - `research/ERRATA.md`: every mistake found, dated, with how it was found and how it was fixed.
  - `research/KNOWLEDGE.md` §3: the fallacies, with a rule for each.
- **Every outside reading is archived** with the revision it read, in `research/reviews/`. Most are adversarial
  readings by fresh AI instances with no context; some are reviews by other AI systems; reviews by specialists will be
  added as they arrive.
- **Literature.** `research/LITERATURE.md` and `research/literature-rounds/` list what was read, at what depth, and
  by whom.
- **Commit hashes.** Documents cite commits by their hashes from before a one-time author-identity rewrite (10 Dec 2026).
  `research/HISTORY-REWRITE.md` maps old hashes to new ones.
- **State.** `research/KNOWLEDGE.md` §0b gives where things stand and the do-not-claim list. `research/ROADMAP.md`
  holds the mathematics and the routes.

## How it was made

The work was done with extensive use of AI systems, chiefly Anthropic's Claude. The AI did derivations, code,
numerics, Lean proofs, literature searches, drafting and adversarial readings, with outside reviews from other AI
systems. The author directed the work and is responsible for it. Inputs from AI assistants are archived verbatim in
`research/inputs/`. The method (`METHOD.md`, `research/RULES-INHERITED.md`, `prompts/`, `AGENTS.md`) comes from the
author's earlier projects (see `research/sources/SOURCES.md`). Its core is: **Lean is the ledger, numerics are the
scout, the generator is not the checker.**

## Layout

| path | what |
|---|---|
| `AGENTS.md`, `METHOD.md`, `prompts/` | the standing rules and the reusable prompts |
| `research/KNOWLEDGE.md`, `research/ROADMAP.md` | state, timeline, fallacies; the mathematics and the routes |
| `research/ERRATA.md` | every error, dated |
| `research/paper-*/` | the papers (each with `STATUS.md`, `scripts/`, `data/`, `main.tex`) |
| `research/map/` | the map in Markdown, and the web page |
| `research/lean/` | the Lean project `Parity` and its status ledger |
| `research/experiments/`, `research/lib/`, `research/tests/` | the claim suite, its library, unit tests |
| `research/literature-rounds/`, `research/LITERATURE.md` | literature reports and the source table |
| `research/reviews/` | every outside reading, with the revision read |
| `research/explore/` | explorations in progress |
| `research/inputs/` | archived inputs, verbatim |

## Licence and citation

Code and Lean are under the MIT licence; text, figures and data under CC BY 4.0 (see `LICENSE`). To cite the
repository or the paper, see `CITATION.cff`.
