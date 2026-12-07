# Analogy check (before a physical or other analogy enters a document)

*This programme began from a quantum-mechanics analogy ("undecided until observed", leaving ±1 behind).
Analogies are how ideas arrive; they are also how sentences that cannot be wrong get into documents. This
prompt pins an analogy to mathematics or labels it as a heuristic. Run it in a session that did not
propose the analogy.*

---

Here is an analogy proposed for the parity problem / twin primes: <the analogy, in whatever words>.

Do the following, in order.

1. **The dictionary.** Write the analogy as a table: physical object → mathematical object, with the
   mathematical object *defined* (a function, an operator, a generating function, a measure). Any row
   whose right-hand side cannot be defined is marked "no counterpart".
2. **What it predicts.** State one consequence of the analogy that is a mathematical statement about the
   integers, precise enough to be false. If none can be stated, the analogy is a heuristic and is labelled
   so wherever it appears; stop here.
3. **Is the prediction known, true, false, or open?** Literature first (`prompts/06`): has the analogy
   been written down (primon gas, Bost–Connes, Hilbert–Pólya, random matrices, sign problem, …), and what
   has it actually produced for number theory?
4. **Parity.** If the prediction concerns primes: which estimate on {Re z ≤ 0} of the Ω-generating
   variable does it supply, and from where (roadmap §2.3)? An analogy that supplies none does not bear on
   the parity barrier, whatever its language.
5. **Scout.** If a computation can test the prediction at accessible scales, register it in
   `research/experiments/claims.py` with its refutation condition and run it. DATA if no budget exists.
6. **Verdict:** *mathematical content* (name the statement and its status) / *heuristic only* (say what
   it suggests and what it cannot do) / *misleading* (say where it points the wrong way).

Record the result in `research/ROADMAP.md` §2.6 or a successor document, with the date.
