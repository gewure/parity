# Pinned sources

What this programme starts from, fixed by hash. Nothing here is edited from this repository (AGENTS rule
17), and nothing is quoted from a later state of a source without updating this file.
`scripts/audit.py` checks the pins against the local clones when they are present.

| key | what | where | pin | status at the pin |
|---|---|---|---|---|
| [ulamnd] | Reichardt's papers [Re1–Re5] on pair singular series; the research template; Lean `PairSingularSeries` | `github.com/gewure/ulamnd` | commit `b65dd36dcd962cc0a23b3d8bf69adef439e1620f` | [Re1] Thms 1, 5 Lean-verified (asymptotic under E1–E3); the rest read by AI instances, one outside human finding |
| [lnd4] | the Landau-4 scoping round: method in its Lean-ledger form, roadmap whose route C is this programme's route P | `/home/jasp/lnd4` (local) | commit `018dcc604b9683f760235f00badd627601a44403` | closed record (4 Dec 2026) |
| [leancoop] | joint repository with Piattelli; current home of the second-moment programme | `github.com/gewure/leancoop`, branch `second-moment-programme` | commit `833f21227ff7917834ffbae58bba5f1435b91f40` | as recorded there |

The method files of this repository (AGENTS, METHOD, prompts, `RULES-INHERITED.md`, `lib/check.py`,
`experiments/run.py`, `scripts/audit.py`) were taken from [lnd4] at the pin above and adapted.
