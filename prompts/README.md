# The prompts

The method, as text you paste. 01–07 are ulamnd's template; 08 is leancoop's; 00, 09 and 10 are lnd4's,
adapted; 11 is this repository's.

| prompt | when |
|---|---|
| `00-onboarding.md` | a new agent, a collaborator, or the author after a long gap |
| `01-session-start.md` | at the beginning of every working session |
| `02-adversarial-reading.md` | when a proof or document is finished, in a **new** session with no context |
| `03-outside-review.md` | for anything we cannot check ourselves: a different vendor's model, instructed to attack |
| `04-paper-pass.md` | writing up, and every revision |
| `05-stopping-check.md` | when there is always a "next up" and it is unclear whether that is progress |
| `06-literature-round.md` | before any novelty claim, before any route is rated, whenever answers turn vague |
| `07-error-entry.md` | the moment something turns out to be wrong, before fixing it |
| `08-lean-statement-check.md` | for every main Lean theorem and every `hyp_*`: a second reader checks the statement |
| `09-hypothesis-attack.md` | for every open `hyp_*`, before a theorem that uses it is advertised |
| `10-new-route.md` | when an idea for a route comes up: statement, parity (the left half-plane question), literature, scout, rating |
| `11-analogy-check.md` | when an analogy (physics or other) is proposed: dictionary, prediction, literature, parity, verdict |

Three habits matter more than the wording:

- **The generator is never the checker.** 02, 03, 08, 09 and 11 run in sessions that have not seen the work.
- **Write the error down before you fix it.**
- **State it in Lean before you believe it.**
