# Lean statement check (a reader other than the formaliser, no session context)

*A formal proof certifies the statement as formalised. This prompt checks that the formalised statement
is the printed one. Give the reader the Lean file(s), the definitions they import, and the informal
statement (from the paper, the roadmap or the cited source). Do not give it the proof, and do not tell it what you expect.*

---

Below are a theorem statement from a mathematical manuscript and a Lean 4 / Mathlib formalisation of it.
I do not want to know whether the Lean proof is correct; the compiler checks that. I want to know whether
the Lean **statement** says what the manuscript says.

1. **Definitions first.** For every object in the Lean statement, find its definition, and write down in
   ordinary mathematics what it is. Compare with the manuscript's definition: domain, normalisation,
   summation ranges and their endpoints, the boundary terms (q = 1, d = 0, H = 1), the type (ℕ / ℤ / ℝ,
   truncated subtraction, division by zero conventions), and what happens off the support.
2. **Hypotheses.** List every hypothesis of the Lean theorem. For each, say whether the manuscript has it,
   whether it is weaker or stronger, and whether it is satisfiable for the manuscript's objects (a theorem
   under false hypotheses is vacuous). For every `hyp_*` that stands in for a cited theorem, compare it
   with that theorem's actual statement.
3. **Quantifiers and uniformity.** Where the manuscript says "uniformly in k" or "for H ≥ H₀", check that
   the Lean statement has the same quantifier order and the same dependence of constants.
4. **Conclusion.** Is the Lean conclusion the manuscript's conclusion, or a special case, a variant, or an
   intermediate step?
5. **Verdict per statement:** *faithful* / *faithful with stated differences* (list them) / *not the same
   statement* (say how).

Report what you checked and what you could not check.

---

## Handling the result

Record the verdict and the reader (who, with what context, date) in the last column of
`research/lean/STATUS.md`. A difference that changes a statement goes into `ERRATA.md`, against
the document or the formalisation, whichever is wrong. For a `hyp_*` that stands in for a published
theorem, the reader needs the source open: a hypothesis compared only with our paraphrase is unchecked.
