# A28: the two Aquila preprints on hexagonmath.org, compared with paper-joint-barrier

Literature note, 2026-12-09, written in the session agent's own words (Claude). Prompted by an outside review (Gemini)
that pointed to the second preprint.

**Provenance and status.** hexagonmath.org; author "Wren Aquila". Both texts are unrefereed and of unknown provenance.
A27 found that the identifier "2611.00798" belongs to an unrelated arXiv paper. Rule 11: these are claims, not
known results.

Files were fetched with curl into the session scratchpad:
- 2611.00798v1, sha256 `9d55e798…8f307` (the same file as A27);
- 2611.01251v1, sha256 `db2c3622…a5e`.

How each was read:
- 2611.00798: abstract and §1.1, read.
- 2611.01251: abstract, Theorem 6, and its §"supercomplementary" paragraph with the partial converse, read. The proofs
  were not read.

## 2611.00798, "Hooley's twisted cancellation below level 4/15 does not force primes" (21 Nov 2026)

- **Framework:** Ford–Maynard. Type I information at level 1/2, Type II information for factors up to x^ν, and
  Hooley's condition at level x^α.
- **Constructions:** prime-free sequences for ν < 1/30 and α < 4/15, with further corners up to (1/20, 1/5). They are
  computer-assisted certificates.
- **Converse:** for ν ≥ 0.116, global parity balance forces a positive proportion of primes.
- **Ford's question:** the text states it and says that it "involves no Type II information". It does not answer the
  k = 1 case.

**Relation to us:** a different regime (Type I level only 1/2, Type II added). No overlap with Theorems A or A′.

## 2611.01251, "The least cap for removing primes below the square-root twisted level" (28 Nov 2026)

- **Theorem 6.** Fix 1/2 < γ < 1. Assume ordinary divisor data at every exponent below γ and signed (Möbius-twisted,
  0 mod q) data at every exponent below 1 − γ − h. Both are taken in an interval-maximal, τ(q)^B-weighted form, (4).
  Then the prime deficit is ≪ (h/r)^κ, uniformly in the cap. The text adds that taking h ↓ 0 gives
  Σ a_nΛ_k ∼ kx(log x)^{k−1} for each fixed k ≥ 1, "for one bounded flat sequence satisfying the ordinary and signed
  data through all powers strictly below γ and 1 − γ". It also says: "The strict supercomplementary question appears
  in Ford [4], who attributes the signed condition to Hooley."
- **Partial converse:** a_n = 1 + (h/2)λ(n)(1 − M(n)), where M is a smooth sum over prime factors of log-size in
  (α, 1 − γ). Its prime deficit is ≥ h/2 at the levels of Theorem 6.

**Relation to us.**
- **Proposition B.** If Theorem 6 is correct, it implies a form of Proposition B (take γ = 1 − α/2 and let h ↓ 0),
  under its stronger interval-maximal, divisor-weighted hypotheses, and at a *fixed* ordinary level γ < 1. Our
  Proposition B uses only plain Hooley sums at the endpoint x, but needs every ν < 1. Proposition B is already
  presented as not new. The paper must cite this text as related unrefereed work, which claims a stronger statement in
  a neighbouring formulation.
- **Theorem A.** Not addressed. Ford's (1.6)-only question with every ν < 1 does not appear as answered.
- **Theorem A′.** Not addressed. The partial converse works at fixed levels and removes only a fraction h/2 of the
  primes. A′ removes all of them, keeps every ordinary level, and has signed level x^{1/(7 log log x)}.
- If Theorem 6 holds, then in the Bombieri regime the open window of our §5.3 (1 ≪ u ≪ log log x/log log log x) is
  also untouched by it: it needs a fixed signed exponent.

**Verdict.** Related work, which must be cited, with its status stated. It does not answer Ford's k = 1 question, and
it does not contain Theorem A′. Proposition B should be presented as the Bombieri-regime case of a statement claimed
in this unrefereed preprint, and of the Murty–Vatwani mechanism.
