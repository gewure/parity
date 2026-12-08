# parity — a programme to break the parity barrier

**The problem.** Sieve methods cannot tell numbers with an even number of prime factors from numbers
with an odd number (the *parity barrier*), and that is what stands between them and the twin prime
conjecture: infinitely many p with p + 2 prime. Open.

**The goal** (Reichardt, 7 Dec 2026): to break the parity barrier, i.e. to find an input that a sieve
does not have and that suffices to separate even from odd Ω where it matters, with twin primes as the
test case.

**Status, in one line:** not reached. Nothing here yet breaks the parity barrier or proves anything
about twin primes.
The repository holds a method, a formal statement of the goal, a reformulation of the barrier as
geometry in the complex plane, its exact half in Lean, a scouting suite, and a rated map of routes.

**Where it starts.** Reichardt's question: can we leave the binary ±1 of the Liouville function behind?
An AI assistant's reflection on it ("Astra", archived in `research/inputs/`) proposed the phase family
e^{iθΩ(n)} and the joint generating function Σ z^{Ω(n)} w^{Ω(n+2)}. The first session's answer
(`research/ROADMAP.md` §0), in short:

- Changing the representation adds no information (the phases *are* the counts).
- In one variable the generating function does break parity: that is the Selberg–Delange method, and
  the reason is the Euler product.
- Selberg's parity example becomes the reflection z ↦ −z. It is invisible on the right half-plane,
  dominant on the left, and exactly as large as the signal on the imaginary axis. Any contour that
  extracts a prime count must cross into the left half-plane. The content is classical (Selberg,
  Bombieri); the picture is a reformulation.
- For twin primes the Euler product is missing, and every known non-sieve input (bilinear sums, averages
  over shifts, logarithmic averages) is far from what extraction needs.

## Where to start

1. `AGENTS.md`: the standing rules.
2. `research/KNOWLEDGE.md` §0b: where things stand, the next steps, the do-not-claim list.
3. `research/ROADMAP.md`: the mathematics and the routes.
4. `research/lean/STATUS.md`: what is formally verified, and every hypothesis by name.
5. `research/LITERATURE.md`: the sources, each with who read it.

First session of someone new: paste `prompts/00-onboarding.md`. Every later session:
`prompts/01-session-start.md`.

## The method

ulamnd's research method (`METHOD.md`, rules R1–R40 in `research/RULES-INHERITED.md`), in the form lnd4
gave it, so that **Lean is the ledger and numerics are the scout**:

- a claim is stated in Lean before it is worked on, as a theorem or as a named hypothesis `hyp_*`;
- no `axiom`, no `sorry`; every hypothesis has a status, a position relative to the goal, and is attacked;
- the claim suite refutes cheaply, attacks hypotheses, produces constants by two routes, and reports
  what it cannot judge as DATA;
- every error is written down with its rule; the generator is never the checker;
- here in addition: every route to primes names its estimate on the left half-plane, and every analogy
  goes through `prompts/11-analogy-check.md`.

## Layout

| path | what |
|---|---|
| `PROJECT-BRIEF.md` | the brief; drafted from the request, awaiting the author |
| `research/KNOWLEDGE.md` | state, timeline, status board, fallacies, checklist |
| `research/ROADMAP.md` | the mathematics and the routes |
| `research/map/MAP.md` | the map: where the parity barrier sits, what each kind of information reaches, ideas tested |
| `research/RESEARCH-USES.md` | the routes as a rated table |
| `research/LITERATURE.md`, `research/literature-rounds/` | sources with verification status; raw round reports |
| `research/inputs/` | the opening request and Astra's reflection, verbatim |
| `research/lean/` | the Lean project `Parity`, its rules and status |
| `research/experiments/` | the claim suite (`claims.py`, `run.py`, generated `REPORT*.md`, `CONCLUSIONS.md`) |
| `research/lib/`, `research/tests/` | Ω, spectra, Γ, local factors, the spectral singular series; unit tests |
| `research/sources/` | pinned sources (ulamnd, lnd4, leancoop) |
| `research/reviews/` | every outside reading, with the revision read |
| `research/explore/` | scratch work in progress |
| `prompts/` | the reusable prompts, 00–11 |
| `scripts/audit.py` | mechanical checks: bookkeeping, `sorry`/`axiom`, hypotheses listed, source pins |

## Commands

```
cd research/lean/Parity && ~/.elan/bin/lake build   # the ledger; prints the axioms of each main theorem
python3 research/experiments/run.py                 # claim suite, fast (about 2 s); writes REPORT.md
python3 research/experiments/run.py --full          # larger ranges (about 10 s)
python3 -m unittest discover -s research/tests      # unit tests
python3 scripts/audit.py                            # bookkeeping
```

## Honest limits

- The honest prior is low: the barrier has resisted the field for seventy years. It is stated so that
  partial results stay true, not to lower the goal. Every known way round it needs an input of a kind (bilinear, analytic, averaged) that no
  representation supplies by itself.
- Model review is strong on algebra and bookkeeping and weak on borrowed theorems used outside their
  hypotheses, and on novelty. Lean closes the first gap, not the others.
- No computation bears on "infinitely many".
- The work is produced with AI systems (Anthropic Claude; the opening reflection by another assistant);
  every document says so.
