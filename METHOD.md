# The method

Carried over from `github.com/gewure/ulamnd` (September–November 2026) through `leancoop` and `lnd4`,
where every guardrail below was learned, mostly by getting something wrong first. Rows marked
**(leancoop)** were added there; rows marked **(lnd4)** were added in the Landau-4 scoping round, whose
method this repository takes over unchanged; rows marked **(parity)** are specific to this repository and
say why.

The shift, inherited from lnd4: in ulamnd the workhorse was the numerical claim suite, because the
objects were constants and asymptotics that a laptop can see. The parity barrier is a statement about
what a *class of methods* cannot do, and the twin prime conjecture is about "infinitely many"; no
computation sees either. The programme's intermediate results are exact identities, reductions
("if H then …") and obstructions, whose value lies entirely in their being exactly right. So the proof
assistant carries the weight, and the suite is a scout: it kills statements before they are formalised,
attacks hypotheses, and shows the size of things at accessible scales without being evidence for them.

## The guardrails

| guardrail | what it does | why it exists |
|---|---|---|
| **Declare a research programme in the first prompt**: test-driven, methods and paths enumerated and rated, a knowledge file that collects findings | Sets the register for everything after. In the source author's view the single most important step | The first prompt shaped nine days of work |
| **Knowledge base** (`KNOWLEDGE.md`): one-paragraph summary, "where things stand and what to do next", status board, timeline, dead ends | Forces each session to start from the recorded state rather than the model's memory of it. Compacted notes a new session can pick up without re-deriving | Sessions end; context is lost; the agent's account of its own past work is unreliable |
| **Fallacy list** (`KNOWLEDGE.md` §3, and `RULES-INHERITED.md`) | Every error written down with its fix and the general rule that follows. Read before work, not after | 49 entries in the source. Several errors were repeats of an entry nobody had read |
| **Project-wide errata, never deleted** (`ERRATA.md`) | Corrections are additive and dated; the history of what was wrong stays visible | A correction that is silently applied cannot be audited, and gets re-broken |
| **Same-day rule** | An erratum to a statement in an abstract, theorem or conjecture is applied the same day, or the document is marked *do not circulate* | An erratum recorded as "worth a line next time" sat for a day while the notes claimed the paper was submitted |
| **Every number from a script in the repository** | Nothing typed by hand, nothing quoted from the model's head. The paper's numbers are regenerated, not remembered | The one discipline that caught the most errors |
| **Two independent routes for every constant** | Product vs. closed form; partial sum plus tail vs. exact evaluation | A truncated product that looked fine drifted by 7% at the scale that mattered |
| **State the thesis as tests before believing it** | Claims are registered in a harness and run; the answer is recorded whichever way it comes out | Three of the source's four opening claims were refuted the first evening. That was the good outcome |
| **Hostile outside review, compressed and returned** | Another vendor's model, instructed to attack. Findings are compressed, annotated with context, handed to the working agent, and the response is discussed with the reviewer again | Closest available thing to peer review. The largest single instance produced three findings, all of which stood |
| **Adversarial reading by a fresh instance with no session context** | Separates generator from checker. The reader gets the document and nothing else | A fresh reader found seven real defects in a paper that two in-session passes had approved |
| **Archive every assessment with the revision hash** | Review and text stay paired; you can tell what was actually read | Otherwise "it was reviewed" decays into folklore |
| **Correct or leave open — never a weaker claim about a different object** | Decides in advance what a repair may do | Repairs under pressure drift toward a true statement about something nobody asked about |
| **Press on effort estimates, in both directions** | Demand the attempt when the agent says "weeks"; record it when the agent says "a day" and is wrong | Both happened. One repair estimated at two weeks took a day; one remainder estimated at a day is still open |
| **A written stopping criterion, set before you need it** | Ends open-ended polishing | Without it the agent always has a "next up", and rigour inflates until sessions run out of context |
| **A do-not-claim list** | Sentences the agent may not write, whatever the results | Honest framing is easier to keep than to restore |
| **Canonical manuscript is immutable (leancoop)** | The reviewed text is fixed by its SHA-256; new versions are new files; findings go to the errata and to the author, never into the file | A review is only meaningful against a fixed text. The 28 Oct draft existed only as a PDF and had to be identified by a hash after the fact |
| **Two authors, written ownership (leancoop)** | The theorem is Piattelli's; the note is joint; each Lean development has an owner; every session records which author directed it | Attribution decided in writing before the note is written, as in the letter of 29 Oct ("the theorem is yours and the attribution should say so") |
| **Tolerances from an error budget, set before the run (leancoop)** | Every refutation condition states where its tolerance comes from; a tolerance changed after a run is recorded as an error | The first run of this repository's suite "refuted" a true identity because a tolerance ignored the known error of an input (KNOWLEDGE F1) |
| **Lean statements read against the paper (leancoop)** | A formal proof verifies the statement as formalised; a second person checks the Lean statement says what the paper says, definitions first | In ulamnd the formalisation found an error in the paper (ERRATA 43) precisely because the general Lean statement differed from the printed one; the converse drift is just as possible |
| **Provenance of every reading (from ulamnd F38)** | Each reading records who read, with what context, at which revision: human or model, fresh or long-running, told the expected verdict or not | "Read by a fresh instance" was once written for a reader with weeks of context; overstating a reader's independence is the review analogue of overstating a theorem |
| **Lean is the ledger (lnd4)** | "Proved" means: a Lean theorem without `sorry` on the standard axioms, statement checked by a second reader; or a published theorem read in the source; or a paper proof with its readers named and a formalisation entry | In ulamnd the formalisation found an error in a paper that the author, the model and an outside assessment had all passed (ERRATA 43). For a famous open problem, anything less than a checked statement is noise |
| **Statement first (lnd4)** | A claim is stated in Lean, as a theorem or a `hyp_*`, before it is worked on | Most of the cost of a wrong route is paid before anyone notices the statement was never precise. Uniformity ranges, the term at 0, ℕ subtraction: Lean asks at once |
| **Hypotheses are named, never axioms; each is attacked (lnd4)** | Open inputs are `def hyp_* : Prop` taken as arguments. Each has a status, a logical position relative to the goal, a numerical attack where one exists, and an adversarial reading | A conditional theorem is only as good as its hypothesis. Three failure modes: the hypothesis is false (vacuous theorem), it contains the goal (circular), or it is uniform in a parameter it cannot be uniform in (ulamnd F53, found by a human with a CRT construction after five model readings passed it) |
| **Numerics scout, they do not certify (lnd4)** | The suite refutes cheaply before formalisation, attacks hypotheses, and produces constants. It is never the evidence for something Lean can check, and never evidence for "infinitely many" | Keeps the instrument that caught most errors in ulamnd, in the role where it still can |
| **The crank check (lnd4)** | An apparent proof of the conjecture is treated as an error to be located; every route to primes states where it breaks parity; routes are abandoned in writing | The base rate. Honest framing is easier to keep than to restore |
| **The left half-plane question (parity)** | Every route that claims primes names the estimate it uses on {Re z ≤ 0} of the Ω-generating variable and its source (roadmap §2.3) | It turns "where does it break parity?" from a slogan into a check with one right answer per route |
| **Analogies are checked like hypotheses (parity)** | A physical analogy enters a document only with its mathematical object, its testable consequence and its known limit (`prompts/11`) | The programme began from a quantum analogy. An analogy that is not pinned to an object produces sentences that cannot be wrong, which is the failure this method exists to prevent |
| **Inputs from other AI assistants are sources, not reviews (parity)** | A text written by another model in another conversation is archived verbatim, checked claim by claim, and its errors recorded in ERRATA Part A | The opening reflection was persuasive and mostly right; its one factual error (the prime-power caveat) and its one large omission (Selberg–Delange) would have propagated if it had been taken as an assessment |
| **Sources are pinned (lnd4, from leancoop's immutable manuscript)** | [P] by SHA-256, ulamnd and leancoop by commit; `audit.py` checks them; nothing is copied without regeneration | Both sources are still moving, and both have been read only by AI instances |

## The stopping criterion

Write your own version into `KNOWLEDGE.md` §0b **before** the first document is finished. The source
programme's, set when the author asked "are we not over-rigoring?":

> A document is internally done when every statement in it is either (a) proved and read adversarially at
> least once by a reader with no session context, or (b) explicitly labelled open or conjectural; every
> number in it is reproducible from the repository; the knowledge base and errata are current; and the
> open problem is stated exactly, with its known obstructions. What remains after that is research, or
> external review — not polishing.

Keep the demanded rigour at a human scale. In the source programme the fourth paper demanded more
verification than the situation warranted, sessions ran out of context and work had to be restarted.

## The register

The human's turns in the source programme contain no mathematics. They are decisions, constraints and
routing. The working image the author used, and recommends:

> an absolute pro mathematician who never budges to my requests, but patiently works with me through the
> problems and explains them in a way that I, as a software engineer, can build a research framework
> around — or tell it when I think we should hold, do more tests, do a review.

Two rules of thumb from the same source: *asking stupid questions gets stupid answers*, and *a few verbose
words at the right time can make a big difference*. A vague prompt is fine if it is anchored; the anchor
points must be valid.

When you understand nothing of a passage, do not nod. Ask for it to be simplified to the level where you
can make the next decision — which route, whether more literature is needed, whether to stop. Vagueness in
the answer is a signal that the ground is not solid and that a literature round is due.

## What this process does not catch

Say this in your papers. It is the honest part, and it is where the method ends.

- **Hostile model review reliably catches**: algebra, convergence, internal inconsistency, arithmetic, and
  misreadings of the document's own definitions — in quantity.
- **It catches unreliably**: a borrowed theorem invoked outside its hypotheses. This is caught only when
  the theorem is famous enough that the reader knows it cold; otherwise the citation is read as an
  authority rather than as a statement with conditions. Several of the source programme's worst errors
  were of exactly this kind, and the ones that were caught were caught by a *human* reading the original.
- **It does not catch at all**: whether the question is worth asking, whether the object you defined is the
  object the field cares about, and whether an unstated convention in your field makes your statement mean
  something other than what you think it means.
- **No finite computation** distinguishes a bounded quantity from one growing like log log. Numerical
  confirmation to 10⁷ is exactly what several false claims looked like.

A specialist's reading is a different instrument from everything in this template. Budget for it, and do
not describe model review as a substitute in anything you publish.

## What this means for this repository in particular

- The method is strong on algebra, bookkeeping and exact identities, and Lean makes it stronger there.
  The central statements of this programme (Proposition P1, the spectral singular series) are of exactly
  that kind, or reduce to one borrowed theorem (Selberg–Delange) stated as a named hypothesis.
- It is weak on borrowed theorems used outside their hypotheses. Here the dangerous borrowings are
  Selberg–Delange (range of z, uniformity, the form of the error), Tao's two-point theorem (its
  non-pretentiousness hypothesis), and Bombieri–Vinogradov for λ. Each is to be read in the source.
- It is weak on novelty. The parity barrier has been studied for seventy years by the best people in the
  field; a clean reformulation found in one afternoon is presumed known until a literature check by a
  person says otherwise.
- It cannot tell us whether a route is promising. A human specialist is the instrument for that; budget
  for one before any route is pursued for more than a few weeks.
- The honest prior is that this programme will not prove the twin prime conjecture or break the parity
  barrier. It is run so that what it does produce is true, stated exactly, and useful to whoever does.
