# Lean: the ledger

`Parity/` is the formal development of this programme (Lean 4, Mathlib; versions pinned in
`lean-toolchain` and `lake-manifest.json`, the same as ulamnd's `PairSingularSeries` and lnd4's
`Landau4`, so the libraries can be combined).

```
cd research/lean/Parity
lake exe cache get      # once, on a fresh clone
lake build              # also prints the axioms of every main theorem (Parity/Axioms.lean)
```
On Reichardt's machine `.lake/packages/*` are symlinks to ulamnd's already-built packages (as in leancoop
and lnd4). Elan has no default toolchain there; the pinned one is picked up from `lean-toolchain`
(`~/.elan/bin/lake build`).

## Layout

| file | what |
|---|---|
| `Statement.lean` | the motivating problem `Parity.TwinPrimeConjecture`, the twin count, equivalent forms |
| `Spectrum.lean` | Ω, the joint spectrum, the generating functions, Selberg's weights in the z-plane: the exact half of Proposition P1 |
| `Hypotheses.lean` | every open input and borrowed theorem, as a named `def hyp_* : Prop` |
| `Reductions.lean` | checked implications between hypotheses and towards the goal |
| `Axioms.lean` | `#print axioms` for every main theorem |

## Rules (AGENTS rules 1–4, 15; R39)

1. Nothing is "formally verified" with a `sorry`. No `axiom`. Main theorems rest on `propext`,
   `Classical.choice`, `Quot.sound` only.
2. Every hypothesis is a named `hyp_*`, with a row in `STATUS.md`: citation or "open", logical position
   relative to the goal, attack status.
3. The statement of every main theorem and hypothesis is checked against the informal statement by
   someone other than the formaliser (`prompts/08`), definitions first.
4. A reduction `hyp_X → TwinPrimeConjecture` says nothing about whether `hyp_X` is true. No sentence
   anywhere may be built from a reduction alone.
5. An apparent proof of `TwinPrimeConjecture`, or of anything that breaks parity, is an error until shown
   otherwise (AGENTS, "The crank check").

## How a statement moves

`idea` → stated in Lean (theorem with `sorry` on a branch, or `hyp_*`) → scouted numerically where
possible → proved, or kept as a hypothesis with a status → statement checked by a second reader →
listed on the status board (`KNOWLEDGE.md` §2).

## Related libraries (read-only here)

- Mathlib: `ArithmeticFunction.cardFactors` (Ω, notation in `ArithmeticFunction.Omega`),
  `cardFactors_eq_one_iff_prime`, `ArithmeticFunction.liouville` (λ), `Complex.Gamma`.
- ulamnd `PairSingularSeries`: CRT counting, root counts, summability of squarefree-supported
  multiplicative functions, Abel-summation tails (for route S).
- lnd4 `Landau4`: the statement of Landau's fourth problem; its route C ("the parity barrier as a formal
  theorem") is this programme's route P.
- PrimeNumberTheoremAnd (Kontorovich–Tao): PNT, PNT in progressions, Selberg sieve; the source for any
  future discharge of the PNT-type hypotheses.
- google-deepmind/formal-conjectures: states the twin prime conjecture; ours should be proved equal to
  theirs (target L1).
