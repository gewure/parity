# Four "physical separation" vectors (Gemini brief, 10 Dec): assessment

*Exploration note, 2026-12-10. Written by the session agent (Claude) on Reichardt's request. The brief is archived
in `research/inputs/2026-12-10-gemini-physics-vectors.md`. Labels: [Lean] = proved in `Parity/Derivations.lean`;
[lit] = standard; [heur] = reading; [ours] = argued here, unrefereed.*

## Summary

None of the four vectors is a new route to twin primes, and the brief does not claim that any is. Each comes with a
precise obstruction. Two of the brief's obstruction statements are imprecise, and one statement is wrong (§4 below).

Two outcomes are worth keeping:
- an exact **no-go triangle for derivations over ℤ** [Lean];
- the **complementary-level principle** as the organising frame for the MV/Hooley route. It points at the one
  concrete open problem in the brief that we could attack.

## 1. Destructive interference: central L-values L(E_p, 1/2)

**What is right.**
- In a family E_t with M_E(t) = t² − 1, Helfgott's formula gives W(E_t) = (locally constant)·λ(M_E(t)) [lit, a 2004
  preprint].
- The functional equation forces L(E_t, 1/2) = 0 when W = −1 [lit].
- So a nonvanishing central value certifies W = +1, i.e. a sign condition on λ(p)λ(p+2) = −λ(p+2) at t = p + 1, up to
  the local factors.
- Infinitely many p with L(E_{p+1}, 1/2) ≠ 0 would therefore give one K-rung (K0 or K0′, depending on the local
  factors).

**What it cannot do.**
- It sees the root number, i.e. a sign of λ(p+2). It never sees Ω(p+2) = 1 versus Ω(p+2) = 3, 5, …. So it reaches the
  cancellation/sign branch of the ladder, not twins. This is the same conclusion as for Selmer parity (map §7) [ours].
- The K-rungs are already claimed by the 2026 preprints [preprint]. Proved independently, this would be valuable as a
  rung, but not as a twin route.

**Obstruction (agreed with the brief).** The conductor of E_{p+1} is at least about p² (bad reduction at p, p + 2 and
the fixed primes). The family has about x/log x members. Proving nonvanishing for infinitely many members of a
prime-indexed family of conductor ≍ p² is far beyond current moment methods: the prime index removes the smooth
variable, and the family is thin relative to its conductor [heur].

**Verdict.** It is correctly obstructed, and even unobstructed it would climb only to a K-rung. It is a map entry, not
a programme.

## 2. Melting the crystal: Buium p-derivations, Λ-rings

**What is right.** The twisted product rule δ(mn) = m^pδ(n) + n^pδ(m) + pδ(m)δ(n) [Lean: `buium_product`].

**What the brief misses, and the precise obstruction.**
- δ_p is not additive: δ(a+b) = δ(a) + δ(b) − ((a+b)^p − a^p − b^p)/p [Lean: `buium_add`]. For p = 2 the shift by 2
  changes δ₂ by −2n − 1 [Lean: `buium_two_shift`].
- "Pushing carries into addition" therefore puts them exactly where the twin problem lives: the shift +2.
- Over 𝔽_q[T] the derivative is additive (so (f+2)′ = f′) and Leibniz at once. Over ℤ, every additive Leibniz map is
  zero [Lean: `leibniz_additive_eq_zero`].
- **No-go triangle:** over ℤ a "derivative" can respect multiplication exactly (δ_p), or addition exactly (digit
  polynomials, `DigitPoly`), but not both. The function-field mechanism needs both [ours, exact parts in Lean].
- The brief's "local-to-global gap" is a second, independent obstruction: each δ_p sees one prime.

**Verdict.** This is the most interesting entry for the map, because it turns "no derivative over ℤ" into a precise
three-cornered statement. It is not a route. A Λ-ring / 𝔽₁ "arithmetic Pellet formula" would have to evade the
triangle (by not being a map ℤ → ℤ at all). That is the moonshot, and it stays one.

## 3. Resonant shaking: higher-rank spectral reciprocity into Harman / Ford–Maynard

This is the map's existing Type II row (§6.1) under another name. Heath-Brown's identity leads to the quadric
ab − mn = −2, and Harman / Ford–Maynard need only a narrow Type II range for a lower bound.

**Correction to the brief.** "Arbitrary Type II coefficients are not automorphic, so spectral methods do not apply"
overstates the case. Deshouillers–Iwaniec's bounds for bilinear forms in Kloosterman sums allow arbitrary
coefficients in some variables, provided other variables are smooth or well-factorable. That is how
Bombieri–Friedlander–Iwaniec pass level ½ for well-factorable weights [lit]. The real obstruction, as the map already
says, is that the critical piece has **no smooth variable at all** [ours, §6.1].

**Verdict.** This is the credible long-term path for degree-2 one-variable problems (n² + 1 first). The map should
say so in one sentence and cite DI/BFI, Merikoski and Pascadi as the track record. Nothing in it is actionable here.

## 4. Renormalisation: the progression-level dial (our Theorems A, A′, Proposition B)

**Correction (an error in the brief).** "Or x^{1/2+ε} unconditionally with Bombieri–Vinogradov via Murty–Vatwani" is
wrong. Murty–Vatwani need the primes equidistributed to level x^θ(log x)^C **and** Λ(n)μ(n+2) equidistributed to
level x^{1−θ}. Nothing about the second is unconditional. With BV (θ ≈ ½) the twisted level needed is about √x: a
Type II–strength statement, not a "bulk" one.

**The frame that matters: complementary levels** [heur, with evidence]. In every result known to us, primes are forced
exactly when the ordinary level and the twisted level together reach 1:
- Murty–Vatwani: ordinary x^θ plus twisted x^{1−θ} [lit].
- Our Proposition B: ordinary level 1 − ε for every ε, plus twisted level x^α [here, Zenodo].
- Ford's open case is α + ν > 1, and his Theorem 1 remark is that α + ν < 1 is not enough [lit; the remark is
  contested].
- Aquila's Theorem 6 (claim): ordinary up to γ, signed up to 1 − γ − h, prime deficit ≪ (h/r)^κ [preprint].
- Our Theorem A″ (ordinary level → 1, twisted level x^{1/u} with u log u ≫ log log x) sits on the "sum < 1" side in
  the limit [here].

**Consequence for "lifting bulk methods up the dial".** Extending entropy-decrement or divisibility-graph cancellation
of μ(p+2) from d = 1 to progressions d ≤ D(x) is a reasonable K-ladder project. But by the complementary-level frame
it cannot reach twins: twins need twisted level 1 − θ with θ the proved level for primes. Unconditionally θ ≈ ½, so
the twisted level must be about √x. Slowly growing D(x), or even D = x^α with small α, does not suffice without EH.
The brief's "near-term bet" is a near-term bet for the ladder, not for twins.

**The open problem worth attacking (ours to try).** The converse in Ford's fixed-level setting: for fixed ν < 1 and
α < 1 − ν, is there a sequence with 0 ≤ a_n ≤ 2, R(ν), Hooley's condition H(x^α) including d = 1, and no primes?
- Ford's Theorem 1 remark claims something like this, but it is contested at d = 1.
- Aquila's partial converse removes only a fraction h/2 of the primes.
- A complete-removal construction would make the complementary-level threshold a theorem on one side.
- Our two-scale method needs level → 1 (its Type I errors are E(σ) with σ ≍ u). A fixed-level version needs a
  different counterweight. This is the candidate for new work.

## 5. "Dual neutrality" (the brief's synthesis)

As an organising picture it is fine, but its parts are statements of very different status:
- **Multiplicative neutrality.** λ does not pretend to be any χ(n)n^{it}. This is unconditional (the PNT for
  Dirichlet L-functions on Re s = 1), not GRH [lit]. The Siegel-zero scenario is λ pretending to be χ **in a finite
  range**, which is compatible with that.
- **Additive neutrality.** λ is orthogonal to e(αn) (Davenport) and to nilsequences (Green–Tao) [lit]. In general it
  is Sarnak's conjecture [open].
- **Neither is what twins need.** Twins need λ against **its own shift on the primes**: the coupling of Λ(n) with
  λ(n+2). That is a "self-field", not an external one. Chowla is neutrality against λ's own translates, and its
  prime-weighted, progression-uniform form is Murty–Vatwani.

So the picture should read "neutrality against external fields is (mostly) known; the barrier is neutrality against
the sequence's own shift, on a sparse set" [heur].

## Decisions

- **Map:** in "What we tested", add a short subsection "Non-sieve observables" with a four-row table
  (vector / what it detects / obstruction / furthest rung), the derivation no-go triangle [Lean], and the corrected
  dual-neutrality paragraph [heur]. In §6, state the complementary-level frame as [heur]. Add a frontier item: the
  fixed-level converse.
- **Lean:** `Derivations.lean` (done).
- **New paper:** not yet. If the fixed-level converse can be proved, that is a paper (a sequel to the Zenodo paper).
  Otherwise the material belongs in the map.
