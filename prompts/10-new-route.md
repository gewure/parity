# New route (statement first)

*Paste when an idea for a route to the goal, or to a partial result, comes up. It turns the idea into
something that can be wrong before any time is spent on it.*

---

I have an idea: <the idea, in whatever words>.

Do not develop it yet. Do the following, in order, and stop after step 6.

1. **State it.** Write the route as: an unconditional theorem T, or a hypothesis H and a reduction
   "H implies X". Say exactly what X is. If X is not `Parity.TwinPrimeConjecture`, name the object it is
   about (the generating function, the spectral singular series, logarithmic averages, almost all
   shifts, almost-primes, sieve weights) and do not use the words *twin primes* or *parity* for it.
2. **Put the statements in Lean**: `def hyp_… : Prop` in `Parity/Hypotheses.lean`, the reduction as a
   theorem statement (it may be left on a branch with `sorry` at this stage). If a definition is missing,
   that is the finding: say which.
3. **Parity.** If X is about primes: say in one sentence which estimate on the left half-plane
   {Re z ≤ 0} of the Ω-generating variable the route uses, and where it comes from (an Euler product, a
   bilinear estimate, an average over shifts, an entropy argument, an exceptional character). If it
   does not use one, the route cannot reach primes (roadmap §2.3, Proposition P1): say what it reaches
   instead.
4. **Literature** (`prompts/06-literature-round.md`): is H known, refuted, or a named conjecture? What is
   the best proved result towards it? Record every source with its status.
5. **Scout.** The cheapest computation that could refute H or T. Register it in `claims.py` with its
   refutation condition, run it, report it.
6. **Rate it** in `research/ROADMAP.md`: what would have to be true, the first step, effort range with
   confidence, and what we would have in hand if it fails halfway.

Then wait for my decision.
