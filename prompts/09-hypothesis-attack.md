# Hypothesis attack (before any theorem that uses a `hyp_*` is advertised)

*A conditional theorem is only as good as its hypothesis. Run this in a session with no context of the
work. Give the reader the Lean definition of the hypothesis, the definitions it uses, the informal
statement, and the source if the hypothesis stands in for a published theorem. Do not give it the theorem
that uses the hypothesis, and do not say what you hope.*

---

Below is a hypothesis, stated in Lean 4 / Mathlib and informally. It is used as an assumption in a
research programme on the parity barrier and twin primes. I want you to try to destroy it. Work through these in
order and report on each.

1. **Is it false?** Look for a counterexample: small cases, the boundary of every range (the term at 0
   and 1, empty sums, a modulus equal to the length), and constructions by the Chinese remainder theorem
   that make one parameter hostile while the others are fixed. A statement "uniformly in k" is a claim in
   every corner of the range of k: test the opposite corner (length fixed, parameter large).
2. **Is it inconsistent with a known theorem?** Lower bounds, Ω-results, the parity phenomenon (a
   statement that Type-I/sieve information alone would imply cannot produce primes), known limits of the
   methods it resembles.
3. **Does it contain the goal?** Does it trivially imply, or is it equivalent to, the twin prime
   conjecture, or a standard conjecture stronger than it (Hardy–Littlewood for prime pairs, binary
   Chowla with a rate, Elliott–Halberstam together with a parity-breaking input)? Say where it sits:
   weaker than, equivalent to, or stronger than each. If it is evaluated or used anywhere on
   {Re z ≤ 0} of the Ω-generating variable, say whether it is sieve information there (roadmap §2.3).
4. **Does the Lean statement say what the informal one says?** Definitions first: types, truncated
   subtraction, division by zero, quantifier order, the dependence of constants.
5. **Is it the right strength?** What is the best *proved* result in its direction, and how far is the
   hypothesis from it? Name the source and say whether you have read it or are recalling it.
6. **What computation would probe it?** Name the observable, the scale, and what would count as a
   refutation, with a tolerance that has an error budget.

Verdict: *refuted* (give the counterexample) / *vacuous or circular* (say why) / *survives this attack*
(and say what you could not check). "Survives" is not "true".

---

## Handling the result

Record the verdict, the reader and the date in the hypothesis table of `research/lean/STATUS.md`. A
refutation is a `KNOWLEDGE.md` §3 entry and, if a document used the hypothesis, an `ERRATA.md` item the
same day. A proposed computation becomes a claim in `research/experiments/claims.py` tagged `[attack]`.
