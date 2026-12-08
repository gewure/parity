# Candidate ideas through the lens of ergodic theory and dynamics

*8 Dec 2026. Written by Claude (claude-opus-5-5) as an idea generator, in a session directed by Reichardt. **Nobody
outside the session has read this document.** It contains no numbers: none were computed, and rule 6 would forbid
quoting them without a script in the repository. Literature is marked **[mem]** (from memory, unverified),
**[abs]** (abstract fetched and read) or **[search]** (search snippet only). The paper arguments here are **ours,
unread**. Nothing here is about twin primes except where it says so.*

Read first: `research/map/MAP.md` (§6 ideas already rejected, §8 checklist) and `ROADMAP.md` §2.27–§2.30. Nothing in
§6 is repeated here. Closest earlier entries: I3 (tilted entropy decrement), J4 (Gowers invisibility), N6
(diffraction), T2/F1 (the phase family).

Ranking: **E1** survives, but for a weaker target. E2–E4 are dead, each for a recorded reason, and each leaves one
precise lemma or test. E5 is recorded in one line.

---

## E1. The Palm measure of the primes is, up to 1/θ − 1, a Selberg-weighted Furstenberg measure (the "Palm squeeze")

**(a) Object and statement.** Let X = {±1}^ℤ with the shift S, and let x_λ = (λ(n))_n.
- The *Furstenberg system of λ along the primes*: ν_P = limit along a subsequence of x of
  (1/π(x)) Σ_{p≤x} δ_{S^p x_λ}. In point-process language this is the **Palm measure** of the primes, marked by the
  λ-field: the law of λ as seen from a typical prime. It is not shift-invariant. Its coordinate 0 is −1 almost surely;
  its coordinate 2 has mean lim Σ_p λ(p+2)/π(x), the map's core name 2 at w = −1.
- For a level θ ∈ (0, 1), take D = x^{θ/2} and Selberg-type weights (the Barban–Vehov choice will do)
  λ_d = μ(d) log(D/d)/log D for d ≤ D, so λ_1 = 1 and |λ_d| ≤ 1. Put ν_θ(n) = (Σ_{d|n, d≤D} λ_d)² ≥ 0 and
  **A_θ(n) = ν_θ(n)(1 − λ(n))/2**. Let ν_{A_θ} be the A_θ-weighted Furstenberg measure, (ΣA_θ)^{-1} Σ A_θ(n) δ_{S^n x_λ}.

**Lemma E1.1 (unconditional, apart from the standard mean-value asymptotic for ν_θ, [mem: Graham]; ours, unread).**
For every fixed θ < 1: d_TV(ν_P, ν_{A_θ}) ≤ 1/θ − 1 + o(1).

*Proof sketch.*
1. For a prime p > D, only d = 1 divides p, so ν_θ(p) = 1 and A_θ(p) = 1. Hence 1_P ≤ A_θ off a set of O(D) integers.
2. Σ_{n≤x} ν_θ(n) = x/log D · (1 + o(1)). The error is O(D²) = O(x^θ), so no level-of-distribution input is needed:
   the sieve runs on the integers themselves.
3. Σ ν_θ(n)λ(n) = Σ_{d,e} λ_dλ_e λ([d,e]) Σ_{m≤x/[d,e]} λ(m) = o(x/log x). This uses **complete multiplicativity** of
   λ, so no progressions appear, together with the PNT for λ in the range x/[d,e] ≥ x^{1−θ}.
4. Steps 2 and 3 give ΣA_θ = x/(θ log x)(1 + o(1)) = π(x)/θ · (1 + o(1)). Since 1_P ≤ A_θ, the normalised measures
   satisfy ν_P ≤ (1/θ + o(1)) ν_{A_θ}, and so d_TV ≤ 1/θ − 1 + o(1). ∎

In words: unconditionally, the primes are the λ = −1 half of the Selberg majorant, up to a fraction 1 − θ. The
statistics of λ along primes can be computed from Type I sums of λ-patterns, with an error that vanishes as θ → 1.

**Corollary E1.2 (conditional; ours, unread).** Write E_q(f) for |Σ_{n≤x, q|n} f(n)|. Assume, at a level θ,
- (H1) Σ_{q≤x^θ} τ₃(q) E_q(λ(·+2)) = o(x/log x). This is Elliott–Halberstam-type for λ at the fixed residue −2, with
  the Selberg weights.
- (H2) Σ_{q≤x^θ} τ₃(q) E_q(λ(·)λ(·+2)) = o(x/log x). This is binary Chowla in progressions to level θ. It is implied
  by the repository's `hyp_chowla_typeI θ` (Barrier.lean) after one Cauchy–Schwarz to remove τ₃.

Then **limsup |Σ_{p≤x} λ(p+2)| / π(x) ≤ 1/θ − 1.**

*Proof.* Lemma E1.1 gives Σ_p λ(p+2) = ΣA_θ(n)λ(n+2) + O((1/θ − 1 + o(1))π(x)). Then
ΣA_θ(n)λ(n+2) = ½Σν_θ(n)λ(n+2) − ½Σν_θ(n)λ(n)λ(n+2), and each of these two is a sum over q = [d,e] ≤ x^θ. ∎

Consequences:
- The statement is **nontrivial exactly when θ > 1/2**. At θ = 1/2, which is the Bombieri–Vinogradov level and the
  level GRH gives, the bound is the trivial one, 1.
- If the hypotheses hold for every θ < 1, then Σ_p λ(p+2) = o(π(x)). That is the Lichtman-type statement (core
  name 2 at w = −1), derived from hypotheses about λ alone.
- Two exact identities, up to the O(1 − θ) error, are worth recording. Let F be the "fake" part
  Σν_θ(1 + λ)/2 · λ(n+2), and let P be Σ_p λ(p+2). Then (H1) says F + P ≈ 0 and (H2) says F − P ≈ 0. So the content of
  (H2) is: **λ(n+2) behaves the same along the primes as along the Selberg-weighted almost-primes with λ = +1.** That
  is the parity symmetry, stated as a level-of-distribution statement about λ.

**(b) Requirement matrix.**
- *Single fixed shift:* native. Ergodic and Palm objects are single-shift correlations, so the shift is never averaged.
- *Sign:* supplied by (H2), a bulk sign statement within each progression.
- *Edge:* **converted into level.** The squeeze uses the PNT together with the sharpness of the Selberg sieve, the
  factor 2 that *is* the parity phenomenon, to turn "λ along primes" into "λλ in progressions to level θ > 1/2".
  This conversion is the only new thing here.

**(c) Checklist §8.**
1. *Selberg's fake and the gap-2 fake.*
   - For the target Σ_p λ(p+2) = o(π(x)): no fake survives the hypotheses, because the corollary is a proof. The
     hypotheses are not Type I data of the prime sequence. They are data about λ, and `parity_barrier_twins` *assumes*
     (H2). So there is no contradiction with the barrier.
   - **For twins the gap-2 fake survives.** Applied to g(n+2) = 1_P(n+2), the squeeze carries an error of order
     (1 − θ)π(x), against a target of order x/log² x. Reaching it would need 1 − θ ≈ 1/log x, that is, progressions of
     bounded length. This is the map's §3.5 precision budget, met again exactly. **E1 is dead for twins at item 1.** It
     lives only for the weaker object, Σ_p λ(p+2) at w = −1, which the map already says does not give twins (§3.5).
2. *Kind of information:* Type I weights, plus one-variable information (the PNT for λ, via complete
   multiplicativity), plus a sign hypothesis at level θ. The wall it would pass is the edge wall of §3.4. It passes it
   by converting edge into level, not by beating it.
3. *z-plane:* the point w = −1 on the shifted-prime slice. It does not reach the twin coefficient.
4. *Edge or bulk:* the hypotheses are bulk within each progression. The edge enters only through the size of the
   moduli, up to x^θ with θ > 1/2.
5. Not applicable: there is no average over shifts.
6. Not applicable: no analogy is used.
7. *Core names:* a variant of name 2, without progressions. Name 2 is Murty–Vatwani's condition and needs Λ(n)λ(n+2)
   in progressions to level 1. Restricting the squeeze to n ≡ a (mod q) costs log q/log x of the level, so E1 gives
   only moduli x^{o(1)}. **It does not supply Murty–Vatwani**, which is consistent with the barrier.

**(d) Wall, and what partial result is possible.**
- The wall is (H2) at a level above 1/2: a bilinear (Type II) problem for λ(n)λ(n+2) in progressions. Even level 0,
  that is q = 1 unweighted, is open; Tao proved only the logarithmically averaged case for a fixed modulus [mem]. In
  dynamical language, (H2) is a **quantitative log-Sarnak statement for λλ against the profinite odometer, at
  complexity x^θ with θ > 1/2**. Known Sarnak and Frantzikinakis–Host results are for systems of fixed complexity
  [mem].
- (H1) at a level above 1/2 is the analogue, for μ or λ, of Bombieri–Friedlander–Iwaniec and Maynard for primes, with
  a fixed residue and well-factorable weights. It is plausibly within reach of known methods, but that is unchecked.
- New partial results available:
  - **Lemma E1.1 itself**: an unconditional statement that Furstenberg systems of λ along the primes are Type-I-weighted
    Furstenberg systems conditioned on x₀ = −1, up to 1 − θ, for every θ < 1. Novelty is presumed known (rule 12). It
    is very likely folklore; the "parity is the only obstruction" heuristic is of this form.
  - The **threshold θ = 1/2** for any nontrivial bound on the proportion of primes p with λ(p+2) = +1, from λ-only
    hypotheses.
  - The **k-point version**: Chowla in progressions to level θ ⇒ |Σ_p λ(p+h₁)…λ(p+h_k)| ≤ (1/θ − 1 + o(1))π(x). This
    is a transfer theorem from bulk Chowla to Chowla along primes. Its weaker relatives are recorded:
    - an averaged dynamical Chowla along primes, Wang, arXiv:2608.16108 [abs], withdrawn and merged into
      arXiv:2609.14492, which was not read;
    - Klurman–Mangerel–Teräväinen, for sets of primes of relative density 0 [search];
    - Lichtman, arXiv:2009.08969 [abs]: μ on shifted primes, on average over h ≤ H.
  - A claimed unconditional result for Σ_p λ(p+a)λ(p+b) is arXiv:2206.12956 [search]. It is filed in math.GM and should
    be treated as unreliable until read.

**(e) First tests.**
1. *Statement first (rule 2).*
   - In Lean, define `selbergWeight θ`, `palmSqueezeWeight θ = ν_θ · (1 − λ)/2` and `hyp_EH_liouville_shift θ` (H1).
   - State `palm_squeeze` (Corollary E1.2) with the PNT for λ and the mean value of ν_θ as named hypotheses.
   - The inequality A_θ(p) = 1 for p > D, together with the algebra of step 4, is provable now.
   - Check whether `hyp_chowla_typeI θ` (pairTypeIDiff with d₁ | n, d₂ | n+2, d₂ = 1) implies (H2) with the τ₃ weights.
2. *Numerical scout (refutes Lemma E1.1 if it fails).*
   - x = 10⁷, θ ∈ {0.55, 0.6, 0.7, 0.8, 0.9}, Barban–Vehov weights.
   - Prediction: ‖A_θ − 1_P‖₁/π(x) = 1/θ − 1 + O(1/log D). Fix the budget before the run, e.g. from the secondary term
     of Graham's asymptotic.
   - Also report as DATA, with no verdict: ½Σν_θλ(n+2), ½Σν_θλλ and Σ_p λ(p+2), and check
     |P − (S₁ − S₂)/2| ≤ ‖A_θ − 1_P‖₁. This holds by construction, so it checks the code.
   - About 30 lines of numpy, with cost about x log D.
3. *Literature check (rule 12; may demote the idea to "known").*
   - Tao's blog post on the parity problem in sieve theory (2007).
   - *Opera de Cribro*, the chapters on the parity principle and on Bombieri's asymptotic sieve.
   - Murty–Vatwani 2017.
   - The introduction of Lichtman 2009.08969.
   - The question for each: is "1_P ≈ ν(1 − λ)/2 in ℓ¹ up to 1 − θ" stated, and is "Chowla in progressions to level
     > 1/2 ⇒ Chowla along primes" stated?

---

## E2. Disjointness: K-systems against zero-entropy systems, and Sarnak's conjecture for the primes. **Dead (edge wall, item 1).**

**(a) Object.** Furstenberg's theorem [mem]: K-systems are disjoint from zero-entropy systems. If λ's Furstenberg system
is Bernoulli (that is Chowla) and the primes formed a zero-entropy system, every joining would be the product, and
Σ Λ(n)λ(n+2) would factor.

**Lemma E2.1 (elementary; ours, unread).** The orbit closure of 1_P in {0,1}^ℤ has topological entropy 0,
unconditionally.
- Outside finitely many orbit points, every block is *admissible*: its support misses some residue class modulo each
  prime q.
- An admissible block of length k with q ≤ Q avoids one class for each q ≤ Q, so it lies in a set of size about
  k Π_{q≤Q}(1 − 1/q).
- Hence the entropy is ≤ (log 2)·Π_{q≤Q}(1 − 1/q) for every Q, and so it is 0.
- Moreover the shift on this orbit closure has the unique invariant measure δ_{0^ℤ}, because primes have density 0.

**(b)–(c).**
- Sarnak's conjecture does apply to this system. It gives Σ λ(n)F(S^n 1_P) = o(x), which is vacuous: the twin count is
  O(x/log² x) trivially.
- Every rescaling that keeps the primes at positive density destroys invariance. The resulting objects are Palm
  measures, which is E1, where disjointness theorems do not apply.
- For K against zero-entropy disjointness to apply to shrinking targets (the primes as visits to a set of measure about
  1/log x), it would need convergence to the joining that is uniform over shrinking sets. That is the edge wall,
  restated as an interchange of limits.
- **Item 1: the gap-2 fake survives**, since every statement is o(x), far above the twin scale.

**(d)** Edge wall; no partial result. **(e)** Nothing left to test. Lemma E2.1 could be a sentence in the map: "the
prime subshift is deterministic, so Sarnak covers it, vacuously".

---

## E3. Bergelson–Richter dynamics on Ω for pairs. **Dead (phase family and bulk; item 1).**

**(a) Object.** The dynamical PNT of Bergelson–Richter [mem; cited as motivation by Wang 2608.16108, abs] says
(1/x)Σ f(T^{Ω(n)}a) → ∫f for uniquely ergodic (Y, T). The pair version would be
(1/x)Σ f(T^{Ω(n)}a) g(T'^{Ω(n+2)}b), a "dynamical Chowla" for (Ω(n), Ω(n+2)).

**(c)**
- For rotations it is the joint transform G(z, w) on the torus: the phase family, dead (T2, F1).
- For a general uniquely ergodic system, a continuous observable sees only the law of (Ω(n), Ω(n+2)) in the Erdős–Kac
  bulk. The twin cell Ω = 1 = Ω′ has density 0 and changes no limit.
- The gap-2 weight 1 − λλ is the observable of the rotation by ½. Its average carries the same Type I data as the
  constant observable; the fake survives.

**(d)** Bulk wall. **(e)** No test needed.

---

## E4. Strong stationarity and "ergodicity ⇒ Chowla" (Frantzikinakis), moved to the weighted measures of E1, in order to supply (H2). **Dead (I3 in sieve-weight form).**

**(a) Object.**
- Tao's identity λ(qn) = −λ(n) makes λ's logarithmic Furstenberg measures dilation-invariant, that is, strongly
  stationary [mem].
- Frantzikinakis showed that ergodicity of these measures gives logarithmic Chowla; Frantzikinakis–Host gave the
  structure theory [mem].
- To supply E1's input one would need the same structure for ν_{A_θ}.

**(c)–(d) Why it dies.**
- Dilation does not preserve the edge weights. With the Barban–Vehov weights, for a prime p > D and a small prime q,
  Σ_{d|qp} λ_d = 1 + λ_q = log q/log D. So **ν_θ(qp) = (log q/log D)² while ν_θ(p) = 1.**
- Dilation therefore moves the primes onto integers of vanishing weight, and A_θ-measures are not quasi-invariant under
  dilation. This is the r² loss of the tilted entropy decrement (I3, map §6), now as an exact formula.
- Item 1: the fake is untouched; nothing new.

**(e)** One line of algebra, done above. It could be added to I3's entry as a second derivation.

---

## E5. (One line.) Spectral measure and rigidity at a single Fourier coefficient

A single shift is one Fourier coefficient of a spectral measure. Its atomic (Kronecker, rational) part is the singular
series, and the twin content is in the continuous part. This is the circle method, the same as N6. Dead.

---

## Summary

The ergodic lens is native to the **single fixed shift**, and that is its one asset: Furstenberg and Palm
correlations never average over h. Every ergodic theorem is a density statement and is blind at the edge. The only way
found to bring the edge in is E1's squeeze. It converts "along primes" into "in progressions to level θ" at a cost of
1 − θ, which:
- reaches Σ_p λ(p+2) (w = −1) from λ-only hypotheses at a level above 1/2;
- never reaches twins (precision budget, §3.5);
- does not reach Murty–Vatwani, which needs moduli up to x^{1−ε} and loses log q/log x of the level.

Recommended next step: E1 tests 3 (literature, to settle "known?"), then 2 (numerics), then 1 (Lean statement), in
that order.

**Sources fetched.**
- [arXiv:2608.16108, abstract](https://arxiv.org/abs/2608.16108)
- [arXiv:2009.08969, abstract](https://arxiv.org/abs/2009.08969)
- One web search; snippets mentioning arXiv:2206.12956 and arXiv:2312.06012, not opened.
