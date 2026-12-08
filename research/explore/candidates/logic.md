# Candidate ideas through the lens of logic, model theory and computability (8 Dec 2026)

*Idea-generation pass by Claude (claude-opus-5-5), a sub-agent with no session history. It was briefed to read
`research/map/MAP.md` and ROADMAP §2.21 and §2.27–§2.30. **Nobody else has read this. It is not a result.** Labels:
**[proved here]** = a short argument written in this file, read by nobody; **[lit, abstract fetched]** = arXiv abstract
fetched with curl on 8 Dec and read, body not read; **[memory]** = from training, unverified, must not be quoted before a
literature round. There are no numbers in this file, so no scripts are needed (rule 6).*

**Verdict first.** None of the five ideas supplies an edge, a sign or a single fixed shift. Logic mostly **re-describes**
the walls. Two ideas produce something the programme does not yet have:
**(L1)** a *fake-finder*, which makes checklist item 1 automatic and complete at finite x;
**(L2)** a computability no-go that closes the whole "Pellet / formula for λ" family. It is unconditional for AC⁰ and
conditional on a named conjecture (Sarnak–Kalai pseudorandomness for small circuits) beyond that.
L3 is an organising picture with one cheap Lean theorem. L4 and L5 are the requested directions (ultraproducts,
nonstandard models and independence), and both are killed below with sharper reasons than §2.21 J5 gives.

---

## L1. The fake-finder: Farkas duality as "completeness" for sieve information (★★ as an instrument; ☆ toward the goal)

**(a) Object.** Fix x. Encode an information class 𝒞 as finitely many linear constraints on a weight w ∈ ℝ^{[1,x]}, w ≥ 0:
- pair Type I to level D: |Σ_{n≤x, d₁|n, d₂|n+2} (w_n − 1)| ≤ ε_{d₁d₂};
- (B)-type bilinear constraints with μ in a range [N₁, N₂], for finitely many sampled coefficient vectors β. In the
  Friedlander–Iwaniec framing, w lives on k = p + 2, and the constraint is Σ_m |Σ_n β_n μ(mn) w_{mn}| ≤ B. A sum of absolute
  values bounded above is LP-representable with auxiliary variables t_m;
- any other *linear* information a new idea proposes (digit constraints, congruence data at a single shift, and so on).

Then solve **min τ(w)**, the twin mass of w, over the polytope. LP duality (Farkas) gives exactly one of two outputs:
- a **certificate**: a combination of the constraints that bounds τ from below. This is the shape of a proof, namely
  sieve weights;
- an **optimal fake**: a feasible w with small τ. This is the countermodel.

This is the Gödel-completeness pattern (unprovable ⟺ there is a countermodel) in its linear, quantitative form.

Note an honest triviality. At the level of `Barrier.lean`, "an invariant procedure exists ⟺ DetectsTwins is constant on
equivalence classes" is a tautology [proved here, one line]. The content is in the *quantitative* duality and in computing
the extreme fakes.

**(b) What it supplies.** A precise characterisation, not an ingredient. Checklist item 1 currently translates *Selberg's*
fake only. An idea can kill that fake and still be blind because of another one: below level 1 the fakes form a function
space (Ford–Maynard, map §3.1). The LP finds the *worst* fake for the stated information. As a side measurement: does the
optimal fake correlate with 1 − λ(n)λ(n+2)? If it does, Selberg's fake is "the" finite-x barrier. If it does not, the LP
has found other fakes.

**(c) Checklist.** (1) The λ-fake is a feasible point whenever ε is at least its actual Type I discrepancy, which can be
measured. So with Type I constraints alone the LP must return a small τ (sanity check). (2) Information kinds: any *linear*
kind. One-variable information (Euler products) is not linear in w and does not fit. Neither do averages over the shift
taken with the true Λ, because those are facts about Λ and not constraints on a free weight. (3)–(5) are inherited from
the constraints fed in. (7) It supplies none of the core names. It tells you which constraint families, at finite x,
would be enough.

**(d) Wall.** Finite-x artefacts. At x ≈ 10⁶, √x ≈ 10³ and log x ≈ 14, so asymptotic precision (log-power savings)
cannot be represented, and a "fake" may be a small-number effect. Large d forces w_d ≈ 1 trivially (an artefact of D near
x). The duality is exact only for finite constraint sets. Sampling β in the (B) constraints under-represents (B).

Possible partial result: a finite-x "parity profile" of each information class, and an automatic refutation tool for
other candidate files. Ideas that do not move min τ off the λ-fake at accessible x are dead at that scale. That is
DATA, not proof.

**Literature.** Ford–Maynard, *On the theory of prime producing sieves*, arXiv:2407.14368 **[lit, abstract fetched]**.
For *primes* with Type I + Type II, it gives optimal lower bounds, constructs extremal sequences ("in many cases" best
possible), and finds discontinuities in the ranges. This is the asymptotic version of L1 for one prime condition. The
repository's route B (formalise their Thm 2.1 for shifted primes) is the same direction. L1 adds three things: the pair
setting, finite x, and arbitrary linear side information from other lenses. Selberg's LP view of sieves **[memory]**.

**(e) First test.**
1. Literature: does Ford–Maynard's framework cover sequences 𝒜 = {p + 2} or pairs, and has anyone run a finite-x LP for
   twin mass? (Search: "linear programming" sieve twin; Selberg *Lectures on sieves*.)
2. Lean, about one day. State and prove the finite-x duality with Mathlib's Farkas lemma
   (`ProperCone.hyperplane_separation_point`, `Mathlib/Analysis/Convex/Cone/Dual.lean`, present in the pinned Mathlib).
   For a finite constraint matrix C and target vector t on ℝ^x: either there is y with Cᵀy ≤ t and a positive bound, or
   there is a feasible w ≥ 0 with t·w below it.
3. Scout, after registering a claim in `claims.py` with the error budget set first. Use scipy/HiGHS at x = 10⁵, with pair
   Type I constraints to D = x^{1/2}, in two variants: tolerance = the truth's measured discrepancy, and tolerance 0
   (the oracle variant). Expect min τ ≈ 0 (the barrier). Then add sampled (B) constraints and watch min τ as the range
   moves toward √x.

---

## L2. Pseudorandomness dichotomy: every "formula for λ" is a small-circuit correlator (★★ as a no-go; ☆ toward the goal)

**(a) Object.** Two statements, one in each direction.
- **Blindness schema [proved here, trivial; Lean-able by generalising `Barrier.lean`].** Let 𝒯 be any class of test
  functions g, and let a ~_𝒯 b mean |Σ_{n≤x}(a_n − b_n) g(n)| = o(x) for all g ∈ 𝒯. If λ is 𝒯-pseudorandom, then no
  ~_𝒯-invariant procedure detects primes. For twins, the same holds if λ(n)λ(n+2) is 𝒯-pseudorandom.
  Unconditional instances for primes:
  - Type I, from the PNT for λ (as now);
  - AC⁰ functions of the binary digits (Green 2012, per A8);
  - nilsequences (Green–Tao **[memory]**);
  - algebraic-circuit classes in Kalai–Kumar–Volk (arXiv:2611.21201, per A8).

  For twins every instance is conditional. Even 𝒯 = {constants} is binary Chowla, which is open in unweighted form.
- **The Pellet mechanism in this language [proved here, sketch].** Over F_q[T], μ(f) = (−1)^{deg f}·χ(disc f), with
  disc f = ±Res(f, f′) = ± a Sylvester determinant, and χ(y) = y^{(q−1)/2}. So **μ is computed by a polynomial-size
  algebraic circuit in the coefficients of f** (the determinant is in VP, and the quadratic character is a power). The
  twin proof exploits exactly this low-complexity formula, with a shift-invariant input f′.

  Over ℤ, any *approximate* avatar ("λ agrees with ψ∘C on a constant fraction, with C a small circuit in the digits") is a
  correlation between λ and a small circuit. Sarnak's conjecture in Kalai's non-uniform circuit form **[lit per A8:
  conjecture stated by Kalai and KKV]** forbids that. The one known avatar fits this pattern: a Siegel zero makes λ ≈ (·/D)
  on a range of scales, and the Jacobi symbol is polynomial-time given D as advice (P/poly). So **"λ is P/poly-pseudorandom"
  excludes strong Siegel zeros as well as every other Pellet avatar.** The 163-trace (T14) is the finite-scale shadow.

**(b) What it supplies.** A precise requirement. A parity break cannot come from an *external* formula for λ, meaning a
low-complexity test that λ fails. It must come from a *self-referential* test, one that is polynomial in λ itself at
multiplicatively linked points:
- the Euler product uses λ(mn)λ(m)λ(n) = 1 (degree 3);
- (B) uses μ·λ = μ² after Cauchy–Schwarz (degree 2).

For (n, n + 2) the twist λ(n)λ(n+2) = λ(n(n+2)) is a character only along the values of x(x + 2). The self-referential link
is therefore forced onto the quadratic, which is core name 3, **derived** here rather than observed. This closes in one
stroke the family J1′, the §2.30 digit route, "Proto-Pellet" and any "statistical Pellet over ℤ". The family is not
refuted outright: closing it means refuting a standard pseudorandomness conjecture, and for AC⁰ it is impossible
unconditionally.

**(c) Checklist.** (1) By construction the λ-fake survives exactly those 𝒯 for which the twist is 𝒯-pseudorandom. The
no-go is the statement that the fake survives every low-complexity external test class. (2) The information is
"external correlations". (5) It does not apply to shift-averaged methods. (7) Core name 3, as the place self-reference must
live.

**(d) Wall.** It is a no-go, and only as strong as the conjecture it uses. Quantitatively, Sarnak-type statements give
o(1) correlation. A *weak* avatar with correlation ≈ (log x)^{−1} would not be excluded unless pseudorandomness holds with
(log x)^{−A} savings; the precision budget §3.5 asks for (log x)^{−1}. So there is a gap, and it must be stated: "no
avatar with correlation ≥ δ" (conditional), and "none with correlation ≥ (log x)^{−1}" only under quantitative Sarnak–Kalai.

**Natural proofs, stated honestly.** Razborov–Rudich needs a *family* that is pseudorandom against the proof's property.
λ is one fixed computable function, so no direct analogue exists. λ is computable and therefore never Martin-Löf random:
every randomness statement about λ is relative to a test class. Moreover primality is in P (AKS), and every finite
instance "∃ twin in [x, 2x]" has a polynomial-size proof (the pair plus Pratt certificates, **[memory]**). So **no
resource-bounded (computational) barrier for twins can exist. The barrier is informational**, which is how
`Barrier.lean` is already designed. This matches map §6, "information barrier, not computational cost".

**(e) First test.**
1. Literature (one round): is "Siegel zeros contradict non-uniform Sarnak" stated anywhere (Kalai's blog, KKV §1,
   Sarnak's lectures)? Has μ been shown uncorrelated with (−1)^{P(bits)} for low-degree F₂-polynomials P (Bourgain,
   "Möbius–Walsh", 2013 **[memory]**: Walsh characters)? If Bourgain or KKV already cover "character ∘ low-degree
   polynomial in the digits", the no-go becomes unconditional for that class. Pellet is exactly such an object (degree
   2n − 2).
2. Lean: generalise `parity_barrier_primes` to an arbitrary test class (a `Set ((ℕ → ℝ))`), with
   `hyp_liouville_pseudorandom 𝒯` as the hypothesis. Instances are hypotheses with status "known theorem" (Green; read
   first). About half a day.

---

## L3. The bridge axis: "re-glued integers", and the barrier as *partial distributivity* (★ organising; ☆ toward the goal)

**(a) Object [proved here, elementary].** Take any bijection e : ℕ → ℕ with e(0) = 0, e(1) = 1, e(primes) = P″,
e(composites) = the rest. Define m ⊙ k := e(e⁻¹m · e⁻¹k). Then:
- (ℕ, ⊙) ≅ (ℕ, ·), so the complete theory of Skolem arithmetic holds;
- (ℕ, +) is standard, so the complete theory of Presburger arithmetic holds;
- the ⊙-primes are P″.

Take P″ = {p prime : p + 2 not prime}, which is twin-free, and take e order-preserving on primes and on composites
separately. Then, because twins are relatively sparse (Brun's upper bound):
- e(n) = n(1 + o(1));
- ⊙-sizes are approximately multiplicative;
- Σ_{m≤x} z^{Ω_⊙(m)} obeys Selberg–Delange to relative o(1);
- P″ has the progression statistics of the primes to relative precision (log x)^{−1+ε}, and its finite-complexity
  linear-pattern counts (Green–Tao–Ziegler) agree to relative o(1);
- **there are no ⊙-twin primes**.

What fails is the **bridge**, "d ⊙| m ⟺ m ≡ 0 mod d", that is, distributivity. It fails at constant density.

**Reading.** This gives a hierarchy of countermodels along one axis, the amount of distributivity between + and ·:
- no bridge: re-glued integers;
- a statistical bridge to level x^θ (Type I): weight fakes (Selberg, Polymath8b);
- a bridge for products in size ranges (Type II): Ford–Maynard's extremal sequences;
- a full bridge: ℕ itself, which is categorical.

Also, λ is **not first-order definable in (ℕ, ·)** [proved here, sketch, via Feferman–Vaught for weak direct powers:
definable sets see coordinate counts only up to thresholds, never mod 2]. This is the logical form of "parity = PARITY ∉
AC⁰ = FO". Selberg–Delange is the analytic substitute for a mod-2 counting quantifier.

**(b) What it supplies.** Only a characterisation: what a breakthrough must supply is *bridge information* (+/·
interaction) at the single shift 2, beyond small-modulus and size-range bridges. That is the core (§5) in new words.
Unconditional by-product: **twin primes are independent of Th(ℕ,+) ∪ Th(ℕ,·) together with all one-variable and averaged
statistics at precision (log x)^{−1+ε}.** With *log-power* precision, the re-glued fake needs P″'s progression counts to
match to (log x)^{−A}. The removed twins shift the counts by a relative (log x)^{−1}, so a compensating set Q is needed,
and that requires knowing the distribution of twins in progressions. So the threshold sits exactly at the §3.5 precision
budget: a consistency check, not news.

**(c) Checklist.** (1) This *is* a fake, killed only by the bridge. (3) It acts at precision (log x)^{−1}, the exchange rate
of §3.5. (5) For averages over the shift: unconditionally, P″ satisfies Hardy–Littlewood for every h ≠ 2 to relative o(1)
if the true primes do. So **"Hardy–Littlewood for all h ≠ 2" does not imply h = 2 by any argument that treats the primes
as a predicate**. This is the collapse wall (§3.3(2)) as an independence statement, and the same construction kills any
finite set of shifts independently. (7) None of the core names.

**(d) Wall.** Re-identification. Its one honest use is as a *stress test*: any proposed axiom that holds in the re-glued
integers cannot decide twins.

**(e) First test.** Lean, about one day: transport a monoid structure along an `Equiv` (Mathlib `Equiv.monoid`-style).
Prove that there is a monoid structure on ℕ isomorphic to (ℕ, ·), with standard +, whose irreducibles are
{4k + 1 : k ≥ 1}, so with no twin pairs. This is the cheapest formal "independence from both reducts". The statistical
version (P″ above) needs Brun's upper bound, which is not in Mathlib: register it as `hyp_brun_upper` (known theorem).

---

## L4. Ultraproducts of F_q[T]: both regimes examined (dead; sharper than J5)

**(a) Objects.**
- **Regime 1** (q → ∞, degree n fixed). Twin "primes" of degree n hold by Chebotarev and Lang–Weil with Galois group
  S_n × S_n (Bary-Soroker and others **[memory]**). The ultraproduct is K[T]_{≤n}, with K a pseudofinite field of
  characteristic 0.
- **Regime 2** (q = p^k, p → ∞, k ≥ 3, so that q > 685090p² eventually; degree → ∞). Sawin–Shusterman hold in each
  factor (p odd, q > 685090p², q fixed per factor). Łoś then gives a characteristic-0 ring R* = ∏_U F_q[T] with an
  internal degree sort, in which **internally** there are unboundedly many twin pairs. R* also has Pellet's formula
  (χ = the quadratic class of K*) and an *internal* additive Frobenius x ↦ x^p.

**(b)–(c) Why both are dead.**
- *Regime 1 has no parity barrier at all.* The constant field becomes infinite, and the error is a power of q, so it is
  the wrong model. The fake does not even exist there (checklist 1, vacuously). Over ℤ the residue fields stay finite.
- *Regime 2.* Every ring homomorphism ℤ → R* lands in the constants, which are units, so the primes of ℤ become units.
  Łoś transfers only to members of the ultraproduct family, and ℤ is not one. The first-order sentence used in
  Sawin–Shusterman's step, "an additive endomorphism fixing a subring of index … exists" (Frobenius), is false in ℤ. This
  is §2.23 and Q4-A again.
- *Sharpening of J5 [proved here, informal].* Ax–Kochen-type transfers move statements about ℚ_p ≈ F_p((t)) for almost all
  p. Those are **local** statements, products of local densities, which is precisely singular-series / Type I information.
  So **any transfer principle of Ax–Kochen type lands inside the sieve-visible region**. Global primality ("no p ≤ √n
  divides n") ties every finite place to the archimedean size, and no local-field transfer sees that. The model theory of
  the adeles **[memory: Derakhshan–Macintyre; decidable]** cannot define ℤ ⊂ 𝔸_ℚ, for the same reason.

**(d)–(e).** No first test is warranted. If a check is wanted: confirm the regime-1 theorem's statement (Bary-Soroker,
"Hardy–Littlewood tuple conjecture over large finite fields") in one literature item.

---

## L5. Nonstandard twin primes, weak arithmetic, (ℤ, +, P), proof theory (dead; reasons recorded so nobody repeats them)

- **Twin-free nonstandard models = unprovability [proved here].** Let T contain true Π₁ arithmetic and IΣ₁. Then
  T ⊢ TPC as soon as TPC holds with *any* primitive-recursive gap bound F, because "∀x ∃ twin in (x, F(x)]" is a true
  Π₁ sentence. So a twin-free model of such T exists only if twin gaps are not primitive-recursively bounded, which
  nobody believes. Independence is the wrong lens (consistent with §2.16 reading 1).
- **Weak theories (IOpen, IΔ₀).** Twin-free models, if they exist **[memory: Shepherdson-type models; literature on
  cofinal primes in normal IOpen models, Berarducci–Otero, Smith]**, fail for *local* or induction reasons. For example,
  all nonstandard primes ≡ 1 mod 3 would kill twins through a wrong distribution in progressions mod 3. They are local
  fakes, not parity fakes, and these theories do not carry the analytic one-variable information anyway. Polynomial-like
  models tend to have *more* twins (Hilbert irreducibility), the "infinite constant field" effect of L4 regime 1.
- **(ℤ, +, P).** Kaplan–Shelah, arXiv:1601.07099 **[lit, abstract fetched]**: *under Dickson's conjecture*,
  Th(ℤ,+,1,0,Pr) is decidable, unstable and supersimple. With < the theory is undecidable (Bateman–Jockusch–Woods). Logic
  here runs *from* prime patterns *to* tameness. The converse fails for a structural reason: finite sets are tame, so
  tameness is compatible with finitely many twins. The unconditional fragment (finite-complexity patterns,
  Green–Tao–Ziegler) is shared by P and by the twin-free P″ of L3. Dead.
- **Reverse mathematics / proof mining.** Chen and Maynard–Tao are presumably provable in EFA (Friedman's grand
  conjecture, **[memory]**). An EFA proof of TPC would give an elementary gap bound, which is no constraint. Mining an MRT
  argument for the *structure* of the exceptional h: the set is whatever Bessel's inequality leaves, namely
  {h : |(|S|²·1_minor)^(h)| large}. That is tautological, and at h = 2 it is J6 (circular).
- **o-minimality of the fake.** The main terms are definable in ℝ_{an,exp} on bounded domains **[memory]**, which gives
  finiteness of zero counts. This adds nothing to §2.27 (Lee–Yang).

---

## Ranking by promise

1. **L1 fake-finder.** A reusable instrument: it automates and completes checklist item 1 and turns a dual LP solution
   into candidate sieve weights. Needs a literature check against Ford–Maynard first.
2. **L2 pseudorandomness dichotomy.** Closes the recurring "formula for λ / Pellet avatar" family through one named
   conjecture (unconditionally for AC⁰), and derives core name 3 as the necessary home of self-referential tests. It also
   settles "natural proofs": no computational barrier can exist, because the barrier is informational.
3. **L3 bridge axis.** An organising countermodel hierarchy, an unconditional "HL for all h ≠ 2 ⇏ twins" for
   predicate-only arguments, and a one-day Lean theorem. Re-identification otherwise.
4. **L4 ultraproducts.** Dead. Regime 1 has no barrier; regime 2 sends ℤ's primes to units; Ax–Kochen transfers only
   local (= Type I) statements.
5. **L5 nonstandard / weak arithmetic / tameness / proof theory.** Dead, for the reasons listed above.
