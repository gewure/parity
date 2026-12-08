# Fresh reading of `research/paper-map/` ("Where the parity barrier sits"), revision 64f0bae

*Reader: a fresh Claude instance (claude-opus-5-5) with no session context, briefed by the session to apply
`prompts/02` and `prompts/04`, with the goal stated as didactic (a literate non-specialist should follow it, an expert
should find enough depth, many visualisations, no false claims). This is a model reading. No person has read it.
Inputs read: `main.tex`, the compiled `main.pdf` (all 15 pages rendered at 80 dpi), `scripts/make_figures.py`, every
file in `data/`, `STATUS.md`; checked against `research/map/MAP.md`, `ROADMAP.md` §2.14–2.19 and §2.29–2.30,
`KNOWLEDGE.md` §0b (do-not-claim list), `LITERATURE.md`, `lean/STATUS.md`, and the Lean sources (theorem names and the
hypotheses of `selberg_ambiguity_negligible_compact`).*

Classification: **FATAL** (false as printed, or on the do-not-claim list), **SERIOUS** (mislabelled, overstated, or a
caption that misdescribes its data), **MINOR**, **DIDACTIC**.

---

## 1. Correctness

### FATAL

**C1. Prime pairs "under GRH even in windows of length (log x)^6" (§5.2, l. 381).** This sentence is on the
do-not-claim list: *"No 'under GRH, almost all h ≤ (log x)^{6+ε}' for prime pairs (KPP is Goldbach only; Wolke's twin
version unlocated)"*. `MAP.md` §3.3 has it correctly (Goldbach, Kaczorowski–Perelli–Pintz), but the MAP §0 table carries
the forbidden version, and the paper copied the table. **Fix:** "prime pairs (p, p+h) have the predicted frequency for
almost all h ≤ H once H ≥ x^{8/33+ε} (Matomäki–Radziwiłł–Tao) [lit]; for the analogous Goldbach problem, under GRH,
windows of length (log N)^{6+ε} suffice (Kaczorowski–Perelli–Pintz) [lit]." Also fix MAP §0.

**C2. Sawin–Shusterman stated without its hypotheses (§5.6, l. 445; also implicitly Fig. 7 and Fig. 12).** "Over
polynomials with coefficients in a finite field, twin primes are a theorem." The do-not-claim list requires "p odd,
q > 685090p², q fixed". **Fix:** "Over F_q[T], for q a power of an odd prime p with q > 685090 p² (q fixed, degree
growing), the twin prime conjecture is a theorem, with the Hardy–Littlewood asymptotic (Sawin–Shusterman) [lit]."

**C3. "[Lean] (formally verified …)" in the label legend (l. 135) while every statement check is pending.** The
do-not-claim list: *"No 'formally verified' for a statement whose Lean statement has not been checked by a second
reader."* The appendix itself says the check is pending; `lean/STATUS.md` lists every row as "pending". **Fix:**
"[Lean] (a Lean 4/Mathlib theorem that builds without `sorry` on the standard axioms; whether each Lean statement says
what the text says has not yet been checked by a second reader)".

**C4. The twin barrier is stated unconditionally (§1, l. 121–122; Fig. 4 caption "Sieve information cannot tell the two
tables apart"; Appendix A "Barrier").** For primes the fake 1+λ has the same divisibility data as 1 because of the PNT
for λ. For twins, the fake 1−λ(n)λ(n+2) has the same pair-sieve data as 1 only if λ(n)λ(n+2) cancels in the classes
d | n(n+2), which is binary Chowla in progressions: open. `parity_barrier_twins` is "PROVED UNDER `hyp_chowla_typeI`
(open)" (`lean/STATUS.md`), and the do-not-claim list says "the twin version conditional on binary Chowla in
progressions". The paper's central statement in §1 therefore says more than the theorem. **Fix (l. 121):** "For twin
primes the analogous weights are 1−λ(n)λ(n+2), which vanish whenever n and n+2 are both prime (Polymath8b). They fool a
sieve *provided* λ(n)λ(n+2) cancels in every progression, which is binary Chowla's conjecture in progressions: believed,
not proved. So for twins the barrier is a theorem under Chowla [Lean, under that hypothesis], and nobody expects Chowla
to fail. That is enough to rule out sieve-only proofs in practice, but it is a conditional statement." Fig. 4 caption:
"… If binary Chowla holds in progressions, sieve information cannot tell the two tables apart." Appendix: list
`parity_barrier_twins (hyp_chowla_typeI)`.

### SERIOUS

**C5. Fig. 12 (the empty cell) puts known results in the wrong cells, and treats an unrefereed preprint as known.**
- Green–Tao (primes in arithmetic progressions a, a+d, …): **two** free variables (a, d), k ≥ 3 prime conditions. It
  belongs in "two free variables / three or more", which the figure shows as empty ("—").
- Green–Sawhney (arXiv:2410.04189, primes p² + nq² with p, q prime): two free variables, three prime conditions. Same cell
  as Green–Tao, not "three or more variables".
- Fouvry–Iwaniec (primes x² + y² with x prime): two free variables, two prime conditions, next to Heath-Brown–Li. Also,
  Fouvry–Iwaniec does not appear in `LITERATURE.md` at all (rule 11).
- "n² + h, h averaged" is GMPP26 (arXiv:2610.41356, Oct 2026, unrefereed, AI statement). `LITERATURE.md` says "not known
  (rule 11)". It cannot sit in a grid captioned "every known unconditional result".
**Fix:** move the three entries, and mark GMPP26 visibly (hatched cell or dagger: "claimed in an unrefereed preprint").
This does not change the empty cell, but the figure is the paper's main exhibit and an expert will spot these.

**C6. The abstract says "a catalogue of the 43 known results that do break parity".** The catalogue is round A17: model
readings, mostly §1 or abstract only (`LITERATURE.md`, `STATUS.md`: "partly abstract only"). "The 43 known results"
reads as the complete list. **Fix:** "a catalogue of 43 parity-breaking results we collected (read by an AI reader,
several only in their introductions), and the one cell they leave empty". Fig. 12's label "[lit]" should be "[lit,
model reading]".

**C7. The legend for [lit] (l. 136) says "a published result, read in its source".** Per `LITERATURE.md` almost all
sources were read by model sub-agents, some only "per A4's report" (Polymath8b, MRT, Helfgott–Radziwiłł), and some
cited items are unrefereed preprints. `MAP.md` gets this right ("read by an AI reader unless marked otherwise"); the
paper should copy that. §9 also says every literature statement says "whether its source was read, and by whom", and
the paper does not. **Fix:** "[lit] (a published result; its source was read by an AI reader, not a person; details in
Appendix B)". Then add a "read: model / per report / abstract" column to the bibliography.

**C8. "The fake's zeros lie exactly on the imaginary axis [Lean]" (Fig. 5 caption; §3 l. 266).** Lean proves that
the fake is real on the axis and that a sign change there gives a zero (`selbergGen_imAxis`,
`selbergGen_zero_of_sign_change`). It does **not** prove that every zero lies on the axis. That claim would need the even
polynomial R(u) = Σ_k 2N_{2k}u^k to have only real negative roots. It is true in the data (all 22 orange zeros have
|Re| < 10⁻³⁶) but it is [num], not [Lean]. **Fix:** "Orange: the fake's zeros, all on the imaginary axis at x = 10⁷ [num].
On that axis the fake is a real function, so every sign change is a zero [Lean]."

**C9. Fact 1 (P1) is labelled [Lean], but its sentence is not the Lean statement.** "Information that does not
distinguish z from −z can resolve gen_x only where the fake is negligible" is an informal principle. Lean proves:
(a) |gen(iy)| = |gen(−iy)| exactly; (b, c) on compact K in {Re z ≥ σ₀ > 0, |z| ≤ R < 2}, ‖gen(−z)‖ ≤ ε‖gen(z)‖
eventually (and the mirror statement), **under `hyp_selbergDelange`**, which KNOWLEDGE §0b item 3 still calls "as recalled".
The do-not-claim list allows "(a) and (d) alone may be called Lean theorems". "Comparing +0 with −0" is not mathematics
(0 = −0). **Proposed replacement:**
> **Fact 1 (the parity half-plane).** (a) On the imaginary axis the true term and the fake have exactly the same size:
> |gen_x(iy)| = |gen_x(−iy)| for every x and y [Lean]. (b) On any compact set of the open right half-plane (inside
> |z| < 2), gen_x(−z)/gen_x(z) → 0; on the left half-plane the ratio → ∞ [Lean, assuming the Selberg–Delange asymptotic
> as a hypothesis]. (c) The prime count is gen_x′(0), the slope at the origin. The fake gen_x(z) + gen_x(−z) is even, so
> its slope at 0 is zero whatever the primes do. *Reading:* a method that cannot distinguish z from −z sees gen_x
> where the fake is negligible and loses it where the fake dominates. The prime count sits on the boundary
> between the two regions, and it is odd under z ↦ −z, which is exactly the part such a method cannot see [heur].
> The content is classical (Selberg; Bombieri's asymptotic sieve); the half-plane packaging was not found in the sources
> we opened.

**C10. Fig. 5 (right) caption misdescribes the data.** The caption says "weighting twin pairs by 1+d". The script
(`make_figures.py`, "moving zeros") multiplies **every** coefficient P_k (primes p with Ω(p+2) = k) by 1 − d(−1)^k,
i.e. it weights each prime p by 1 − d·λ(p+2) and plots P(w) − dP(−w). Twins get weight 1+d, but so does every p with
Ω(p+2) odd, and those with Ω(p+2) even get 1−d. At d = −1 this is the fake P(w) + P(−w). **Fix:** "Weighting each prime
p by 1 − d·λ(p+2), i.e. plotting the zeros of P_x(w) − d P_x(−w)/w, as d runs from 0 (the true slice, blue) to −1 (the
fake, orange) …". The edge-zero prediction (−0.1P₁/(1.9P₂)) matches the script's d = −0.9.

**C11. Type II paragraph (§5.5) and Fig. 7: "For a_k = 1[k−2 prime] this is the twin prime conjecture"; "would
suffice".** FI's theorem needs (B) **and** (R3): Type I to level D with x^{2/3} < D < x, with absolute values and
cubefree moduli, which is beyond Bombieri–Vinogradov and open even under GRH (ROADMAP §2.14, §2.19 table). It also needs
FI's §9 version, because p+2 is not squarefree-supported (ERRATA B2), plus side conditions. "This is the TPC" turns a
sufficient condition into an equivalence and hides half of it. That is close to the forbidden "route Q reduces twin
primes to (B)". The window is Δ⁻¹√D < N < δ⁻¹√x, not "near √x". The quotation drops the ellipsis (source: "we have no
idea how to prove … (B)", p. 1046). **Proposed replacement:**
> What would suffice is known precisely. Friedlander and Iwaniec's asymptotic sieve finds primes in a sequence (a_k) if
> two things hold: Type I information to a level beyond x^{2/3}, and one *bilinear* (Type II) estimate, their condition
> (B). Roughly, (B) asks that the sequence, twisted by the Möbius function, show no correlation with any product
> structure mn whose factor n lies in a window around √x [lit]. For a_k = 1[k−2 prime], both conditions together (with
> FI's side conditions) would give infinitely many twin primes. Neither is known: the Type I level is beyond what even
> GRH gives, and of (B) the authors write "we have no idea how to prove … (B)". Decomposing p with Heath-Brown's identity
> turns (B) into sums over the quadric ab − mn = −2. The part that stays open has no smooth variable at all [here].

In Fig. 7, change the row to "bilinear (Type II) for p+2, with Type I beyond x^{2/3}" and the box text to "would
suffice together; neither known".

**C12. §4 (trinity): "A 'trinity barrier' does not exist" and the Fig. 6 caption.** (i) The argument covers fakes that
are functions of Ω(n) mod 3. Its true content is stronger and cleaner. A function of Ω mod k decomposes into
characters ζ^{Ω}, ζ^k = 1, and by the 1/Γ fact only ζ = ±1 have negligible mean. So every sieve-invisible fake that
depends only on Ω mod k is a + bλ: parity is the only barrier *of this form*. "Does not exist" in general is
unproved. (ii) Comparing the footprint with π(x) is a proxy. The sieve criterion is the axiom Σ_{d≤D}|r_d| ≪ x(log x)^{−A}
for every A, which the trinity fake violates (|r_d| ≍ (x/d)(log x)^{−3/2}) and the parity fake satisfies. (iii) The
caption's "far below the number of primes it hides (12703 at D = 100)" picks one point. At D = 1000 the parity
footprint is 41 995 ≈ 0.53 π(10⁶) (`footprint.dat`), and on the plot it climbs towards the π line. At x = 10⁶ the parity
fake's footprint is not "far below" at the level a sieve actually uses (D ≈ √x = 1000). **Fix:** say "at x = 10⁶ the
data cannot separate the two cleanly. The asymptotic distinction is the log-power test (ii)", and plot the ratio to
π(x) for x = 10⁵, 10⁶, 10⁷ (Section 3 below). Takeaway: "Among fakes built from Ω mod k, only those built from λ are
invisible to sieve data, because −1 is the only root of unity at which 1/Γ vanishes [Lean for the Γ fact; [here] for
the reduction]."

**C13. RH/GRH paragraph (§9, l. 606–608; §5.1 l. 357).** "Throughout we assumed RH and GRH, following the November 2026
announcement of a machine-checked proof of RH." (i) An RH announcement does not give GRH. MAP §1 says the announcement
covers GRH for Dirichlet L-functions, and the do-not-claim list forbids "GRH beyond Dirichlet L-functions". The paper
should say exactly which GRH. (ii) The announcement is uncited and unrefereed, and the do-not-claim list forbids
"refereed". "(not refereed)" is correct but insufficient: give the citation or remove it. (iii) If "nothing on the map
depends on it", the didactic text gains nothing from it and loses credibility with every specialist reader. **Fix:** "We
did not need RH or GRH anywhere. Where the map mentions them (the Siegel-zero row, the averaging floor), the statement
is the classical conditional one: 'GRH implies …'." Delete "Assuming RH and GRH (which we did throughout …)" in §5.1 and
write "Even under RH and GRH, …".

**C14. "Invisibility … A complete absence of twins changes them by O(1/x) [here]" (§5.2 item 3).** As written this is
ambiguous and, on the natural reading, false. Deleting the twin primes from the primes changes the function on a set of
size x/(log x)², and every correlation with it. The statement in MAP §3.3 / ROADMAP §2.21 J4 is that changing the
correlation at **one** shift h = 2 by its full size x changes ‖f‖⁴_{U²} ∝ N⁻³Σ_h|Σ_n f(n)f̄(n+h)|² by O(1/x). The
extension to "every Gowers norm" is a further claim, and `STATUS.md` says this item is "to be re-read for the paper".
**Fix:** "Gowers norms average correlations over all shifts. Changing the correlation at the single shift h = 2 from its
predicted size to zero changes the U² norm by a relative amount O(1/x) [here]. The higher norms behave the same way
[here, to be re-read]."

**C15. Appendix A lists theorems without their hypotheses.** `parity_barrier_twins` takes `hyp_chowla_typeI` (open).
`selberg_ambiguity_*_compact` take `hyp_selbergDelange`. `parity_barrier_primes` assumes the PNT for λ (MAP §7). A
reader of the appendix cannot see that. **Fix:** give each entry as "name (hypotheses): informal statement".

**C16. Unlabelled heuristics stated as facts.** (a) §7 "A pattern": "Whenever nature computes a ±1 … it does so in
one of four ways", a sweeping claim about physics. It needs [heur], "in the ten cases we examined (ROADMAP §2.27
N1–N10)", and the prompts/11 analogy check. (b) §3 takeaway: "proving the zero-free strip directly costs exactly as much
as the original problem" is [heur], and "exactly" is too strong. (c) §5.4 "a zero-free strip of width η costs a saving of
(log x)^{−2η}" is [heur]. (d) §3 l. 268: "Σλ(p+2) is literally the position of a zero": it is first-order perturbation
([heur]), and "literally" should go.

### MINOR

- **C17.** §1 l. 118–120: "Because λ cancels in every arithmetic progression (this is the PNT in progressions), the
  weighted set looks, to a sieve, *exactly* like the set of all integers." The sieve uses only the classes 0 mod d, and
  there the cancellation follows from the PNT for λ plus λ(dm) = λ(d)λ(m) (see the rewrite in D1). "Exactly" conflicts
  with the do-not-claim "no 'share Type-I data to level 1'": the data agree up to error terms, at every level up to
  x^{1−ε}.
- **C18.** §5.4 precision budget is labelled [num]. It is a heuristic scaling (joint Selberg–Delange assumed), checked
  numerically (T11). Label "[heur; num T11]". "Contributes x(log x)^{−2} at every radius" omits the r² factor.
- **C19.** §5.7: Helfgott's formula is W(E_t) = g·h·λ(M_E(t)), not "±λ of a polynomial". Dokchitser–Dokchitser is about
  p^∞-Selmer parity; Fig. 11 uses dim Sel₂, which also counts E[2](ℚ) and Sha[2]. Say "2^∞-Selmer rank" in the text, and
  in the figure say this is the random-matrix model's s.
- **C20.** §5.2: "The *only* exact link between different shifts that respects Ω is dilation" is not proved anywhere.
  Write "the one exact link we found".
- **C21.** §5.2: "entropy-decrement methods reach Chowla's conjecture on average" is ambiguous. Name it: Tao's
  logarithmically averaged two-point Chowla, and MRT's Chowla averaged over shifts. "Which is why" is [heur].
- **C22.** §5.6 / Fig. 10: "a problem we have not found treated anywhere [here]" is a literature claim (rule 12). Write
  "a model literature search (A19) found no treatment". Table 1 says "digit polynomials: open (carries)", while ROADMAP
  §2.30 says "closed at accessible scale" after the multiplicativity test. Pick one. The "Möbius function computed by
  Pellet" is ν_ℓ, Möbius of f_n reduced mod ℓ ∈ {3,5,7,11}. Say so, or "Möbius of f_n" means nothing for integer
  coefficients.
- **C23.** Fig. 8: the HL comparison needs "illustration, not evidence" (do-not-claim: no numerical evidence for TPC).
  The y-label "pairs p, p+h ≤ 10⁶" but the script counts p ≤ 10⁶. See also the rendering bug in Section 3 below.
- **C24.** Fig. 9 caption: "the average is 3.63 and grows like log log x (2.63 here)". The numbers differ by the Mertens
  constant ≈ 1.03 and the reader will think something is wrong. Write "grows like log log x + 1.03…". Note that this
  constant would also need a script (rule 6).
- **C25.** §9: "we made and corrected nineteen" errors. KNOWLEDGE §3 has F1–F19, and ERRATA has B1–B24 besides. Write
  "nineteen recorded errors of our own (F1–F19) and 24 errata from outside readings".
- **C26.** §2 l. 161: "Selberg–Delange … for |z| < 2". Do-not-claim: "no 'uniform for |z| < 2' (only |z| ≤ R < 2)".
  Write "for |z| ≤ R, any fixed R < 2".
- **C27.** §5.1: "statistics of zeros are equivalent to averaged prime-pair statistics, never to a fixed gap [lit]".
  "Never" is not a literature statement. Write "the known equivalences (Montgomery; Goldston–Montgomery, under RH)
  relate zeros to averaged pair statistics. None reaches a fixed gap."
- **C28.** §6: name the 2026 n²+h preprint (GMPP26), mark it unrefereed with an AI statement, and say who checked "needs
  at least X^{1/3} values of h" (model reading A18).
- **C29.** Fig. 5 caption: the "ring near |z| = 2" has moduli 1.60–2.14 in `zeros_gen.dat` ("roughly around |z| = 2"
  is fair). Only slice zeros with |w| < 2.6 are plotted (8 of them); say so.
- **C30.** Fig. 2: "a fraction of a percent" holds, but only just (max 0.94% at d = 10). "And they keep agreeing as x
  grows" is true (PNT for λ) but unlabelled; label it [lit].

---

## 2. Didactics

**Weakest section: §5.4 (precision budget), closely followed by §5.5 (Type II) and Table 1.** §5.4 is four sentences of
exponents with no definition of "trivial bound", "save" or "radius on the line w = −z", and no picture. A non-specialist
cannot reconstruct what is compared with what. Table 1 is a list of verdicts whose "why" column is mostly
unintelligible without the roadmap ("the phase family e^{iθΩ} carries exactly the count table", "no family structure for
Λ", "the one trace is Heegner's 163").

Undefined or under-explained terms, in order of appearance: **Type I** (defined, but the *level* D, the most
important parameter, is never mentioned); Chen / Zhang–Maynard–Tao (fine as names); **Selberg–Delange** (used as a black
box; needs one sentence: "the generalisation of the prime number theorem to Σ z^{Ω(n)}, proved by writing its Dirichlet
series as ζ(s)^z times a harmless factor"); **H(z)**; **Γ** (a reader needs "1/Γ vanishes at 0, −1, −2, …, and that is
all you need"); **Lee–Yang / fugacity / primon gas**; **singular series**; **GRH, RH**; **Gowers norms, inverse
theorems, U²**; **entropy decrement, divisibility graphs**; **exceptional set**; **Type II / bilinear**; **Heath-Brown's
identity**; **Möbius function μ** (used before λ is related to it); **Pellet's formula, discriminant**; **derivation**;
**Chebotarev, Gal(ℚ̄/ℚ), character**; **root number, functional equation, Selmer group, dim Sel₂, Markov chain
method**; **alternating form**; **Siegel zero**; **Elliott–Halberstam** (absent, but needed for C11); **Λ** (Table 1).

Concrete rewrites:

**D1. Add a box in §1, "Why λ cancels on multiples of d".** This is the missing gentle explanation, and it is one line:
> λ is *completely multiplicative*: λ(dm) = λ(d)λ(m), because the prime factors of dm are those of d together with those
> of m. So the multiples of d, read through λ, are just the sequence λ(1), λ(2), λ(3), … again, every sign multiplied
> by the fixed sign λ(d):
> Σ_{n ≤ x, d | n} λ(n) = λ(d) · Σ_{m ≤ x/d} λ(m).
> The prime number theorem is equivalent to Σ_{m≤y} λ(m) = o(y), so every such sum is o(x/d). The weights 1+λ have the
> same count of multiples of d as the constant 1, up to that small error, for every d. That is all a sieve looks at.

(This also replaces "this is the PNT in progressions", see C17.)

**D2. Add a worked mini-example of the fake fooling a sieve (§1, after Fig. 2).** Use Legendre's formula, which a reader
can verify by hand:
> Sieving the integers up to 100 by 2, 3, 5, 7 is inclusion–exclusion: S = Σ_{d | 210} μ(d)·A_d, where A_d counts
> multiples of d. With A_d = ⌊100/d⌋ this gives 22 survivors (1 and the 21 primes from 11 to 97). Do the same with the
> weights 1+λ: the survivors are again 1 and the primes 11…97, but now each prime has weight 0 and 1 has weight 2, so
> S = 2. The A_d of the two sequences differ by small amounts (Fig. 2), but inclusion–exclusion needs A_d for *every*
> d | 210, including d = 210, where A_d is 0 or 1 and an "error of a fraction of a percent" is meaningless. A sieve
> controls A_d only for d up to some level D < x. At that level the two sequences agree, and the survivors differ:
> 22 versus 2.

(Generate both numbers by script, per rule 6. The planned new figure N1 below is the asymptotic version.)

**D3. Explain "level of distribution" once, in §1.** "A sieve knows A_d = (density)·x/d + r_d with the errors r_d
small *on average over d ≤ D*. D is the *level*. Bombieri–Vinogradov gives D = x^{1/2} for the primes; the
Elliott–Halberstam conjecture would give x^{1−ε}. The parity barrier holds at every level below x [lit]. More level does
not help." Without this sentence, C11, Table 1 row 3 and "Type I to a high level" cannot be understood.

**D4. §2 "Where the fake hides": give the reader a concrete value.** "At x = 10⁶, log x ≈ 13.8. At z = 1/2 the true
term is about (13.8)^{−1/2} ≈ 0.27 of x and the fake term (z = −1/2) about (13.8)^{−3/2} ≈ 0.02 of x (ignoring the
Γ-factors)." Then the heat map reads as numbers, not colours. Generate these by script.

**D5. Rewrite §5.4 (precision budget) as a three-step explanation with a figure:**
> On the line w = −z, G(z, −z) = Σ_n z^{Ω(n)}(−z)^{Ω(n+2)}. Its z² coefficient is minus the twin count (Fig. 4: the cell
> (1,1)). Take |z| = r. If you knew G(z, −z) on that circle with an error smaller than the twin term r²·#twins ≈
> r²x(log x)^{−2}, you could read the twin count off. Bounding every term by its absolute value gives about
> x(log x)^{2r−2} (the "trivial bound"). So a method must beat the trivial bound by the factor (log x)^{−2r}. For small r
> that factor is close to 1: there the trivial bound is already of the size of the twin term. Then the difficulty is not
> size but sign. The answer must be an *asymptotic*, not a bound [heur; checked numerically, T11].

**D6. §3 (zeros): one sentence on why physicists care.** "A zero of a partition function on the real fugacity axis
signals a phase transition. Lee and Yang showed that for magnets with an up/down symmetry the zeros lie on a circle (a
line in our coordinates), forced there by that symmetry." Then add the caveat (C8, E-list): here the location on the
imaginary axis comes from a much weaker fact, that the fake is real there, not from a Lee–Yang theorem.

**D7. §5.7 (Selmer) is too dense for the target reader.** Either cut it to three sentences or open with a translation:
"Elliptic curves carry a sign, the root number, which conjecturally (and for the Selmer rank provably) decides whether
the number of independent rational solutions is even or odd. Helfgott showed that in a family of curves this sign is
λ of a polynomial, up to harmless factors. So twin-prime parity questions can be rephrased as 'is the rank of this
curve even or odd'. That rephrasing does not help, because the two tools for statistics of Selmer groups are themselves
parity-blind (Fig. 11)."

**D8. Table 1: add a plain-language column or rewrite the "why" cells.** For example: row 1 → "the complex phases
e^{iθΩ} contain exactly the table of Fig. 4, so they bring no new information"; row 3 → "below the full level the set
of sequences a sieve can't tell from the primes is infinite-dimensional (Ford–Maynard)"; row 8 → "λ looked like the
character mod 163 on smooth numbers below 2000, a coincidence of the class number one field ℚ(√−163), and it fades";
row 9 → "no family of L-functions whose members are indexed by the shift h is known".

**D9. Add a glossary (one page, appendix).** Two lines per term from the list above. Each entry should say
where in the map the term lives (row of Fig. 7, region of Fig. 3).

**D10. Fig. 7 needs a reading key.** Say what ✓ means ("this kind of information handles this requirement"), and say
that two rows are hypothetical or excluded.

---

## 3. Figures

| fig | teaches at a glance? | improvement |
|---|---|---|
| 1 strip | Yes, the best figure. | Add a third row: the constant 1 (all grey bars) for direct comparison. Mark one multiples-of-3 subsequence (see N2). |
| 2 sieve + Type I | Left yes. Right: no. On a log scale with grey and blue bars side by side, the reader learns only "they look the same", and that is true of almost any pair of sequences. | Plot the relative difference (fake − one)/(x/d) for d ≤ 1000, with the band ±√(x/d)/(x/d) and the line 0, at x = 10⁵, 10⁶, 10⁷: the differences shrink. Better still, replace with N1. |
| 3 half-plane | Yes. | Explain the darker spots (zeros of gen(z), orange side, and of gen(−z), blue side, which are the Lee–Yang zeros of Fig. 5); mark z = ±1, where 1/Γ(−z) or 1/Γ(z) vanishes; say the disc is cut at |z| = 1.85 because Selberg–Delange needs |z| < 2. |
| 4 checkerboard | Yes, very good. | Put the twin count in the (1,1) cell as a number; add "conditional on Chowla" (C4). Colour bar: say what white means ("weight 0"). |
| 5 zeros | Left: partially (three overlapping marker sets). Right: hard; the colour bar is mostly grey, the trajectories are short. | Left: split into two panels (true gen vs fake; slice), mark −1/π(x) with an inset. Right: plot the trajectories as connected lines, colour by d, and annotate the start and end points; fix the caption (C10). |
| 6 footprints | Misleading at the chosen point (C12). | Plot Σ_{d≤D}|R(d)| / π(x) for x = 10⁵, 10⁶, 10⁷, with D up to √x. The parity curves should fall with x at fixed D/√x and the trinity curves rise; that shows the asymptotic distinction honestly. |
| 7 matrix | Yes, conceptually strong. | Three cell states (known / conditional or hypothetical / no), a reading key, and the Type I level in the bilinear row (C11). |
| 8 one bar | Yes, but there is a rendering bug: the two `ybar` series are placed side by side, so every blue bar is shifted left of its h tick and the red twin bar sits beside, not on, h = 2. | Use `ybar` with `bar shift=0` for both, or draw the twin bar as an overlay; draw the HL prediction as short horizontal ticks per h instead of a zigzag. Add "illustration, not evidence". |
| 9 edge/bulk | Partially; histogram by Ω suggests "bulk = many factors", but the bulk methods' condition is a prime factor in prescribed ranges (C24 and E7). | See N4. |
| 10 digits | Yes, charming. | Show the carry explicitly: 17×18 → (T+7)(T+8) = T²+15T+56, then 15T → T²+5T carries 1 → 306. Say ν is computed mod ℓ. |
| 11 Selmer | Yes. | Add the moment values as small text in the plot; say "random alternating matrices of size 60/61 over F₂". |
| 12 empty cell | The main exhibit, with factual errors (C5). | Fix placements; mark conditional (Siegel zero) and function-field outside the grid as a side panel; mark preprints. |

### Proposed new visualisations (in order of value)

**N1. "Where the truth and the fake part ways": the sifting function.** For x = 10⁷, plot against s = log x / log y
(y = sieving limit, s from 1 to 10):
S₁(x, y) = #{n ≤ x : n has no prime factor < y} and S_{1±λ}(x, y) = Σ (1±λ(n)) over the same n, all divided by
x∏_{p<y}(1−1/p). For large s (sieving only by small primes) all three curves sit at 1: the fake is invisible. As y
grows towards √x (s → 2) they separate. The 1+λ curve drops towards 0 (the survivors are primes, which have weight 0),
and the 1−λ curve rises towards 2. The reader sees the parity barrier as a *fork*. My recollection is that the
standard linear-sieve upper and lower bound functions F(s), f(s) are attained by exactly these two weighted sequences
(Selberg's example as the sharpness of the linear sieve). If so, F and f can be overlaid, and the figure shows that
the sieve's best bounds *are* the fakes. **Check this in Opera de Cribro / Friedlander–Iwaniec before captioning**
(not opened in this repository). The data are one pass over n ≤ 10⁷ with the smallest prime factor.

**N2. "Why λ cancels on multiples of d": the strip, re-indexed.** Three rows of coloured squares: λ(m) for m ≤ 40;
λ(3m) for m ≤ 40 (the multiples of 3, re-indexed); λ(4m). Row 2 is row 1 with every colour flipped (λ(3) = −1). Row 3
is row 1 unchanged (λ(4) = +1). Beside it, the running sums Σ_{m≤y}λ(m), Σ_{m≤y}λ(3m), Σ_{m≤y}λ(4m) up to y = 10⁵,
all hugging zero. The reader learns D1 with no formula, and sees why the fake fools every divisibility count at once.

**N3. A level-of-distribution ruler.** A horizontal axis θ ∈ [0, 1] (level x^θ). Mark Bombieri–Vinogradov θ = 1/2 (GRH
gives the same), the factorable-weight records past 1/2 (sourced numbers only, avoiding "66/107 is the record"), EH at
θ → 1, and above the axis the FI requirement θ > 2/3. Below the axis, a single bar along the whole of [0, 1):
"parity barrier: ambiguity a function space (Ford–Maynard)", turning into "one parameter (Bombieri)" at θ = 1. The
reader learns that level and parity are different axes, the most common misconception about the barrier and the
one behind C11.

**N4 (optional). Edge and bulk, correctly.** For n ≤ 10⁶, the fraction of n having at least one prime factor in a
window [P, P^{c}] (say P = 10, c = 3), against the same fraction for primes (0) and for p+2 with p prime. A two-bar or
stacked chart: "most integers are in the bulk; no prime and no twin is". This replaces the Ω-histogram's suggestion
that the bulk means "many factors".

---

## 4. Structure

- **Order.** §3 (zeros) and §4 (trinity) interrupt the path from "the wall" to "kinds of information", the paper's core.
  I suggest: 1 the wall (with D1, D2, D3, N1, N2); 2 why a parity and not a trinity (it answers the question every
  reader asks right after §1); 3 the z-plane; 4 kinds of information (with N3); 5 the empty cell; 6 the wall seen
  through zeros (as a reformulation that is "exact but not a method"); 7 ideas tested; 8 checklist; 9 how made;
  appendices: glossary, Lean (with hypotheses), sources.
- **Missing:** (a) the gentle λ-cancellation box (D1); (b) the worked mini-example of the fake fooling a sieve (D2); (c)
  level of distribution (D3); (d) a short "what *is* known about twin primes" box (Chen's P₂, bounded gaps,
  MRT almost-all h, Maynard–Tao), each with its label, because a reader needs the frontier before the wall; (e)
  a glossary (D9); (f) the bibliography (Appendix B is a placeholder; the paper cannot circulate without it).
- **The intro's "limits" paragraph** is good. It could move above "What this paper is", per prompts/04 ("the limits are
  part of the claim").
- **Lean appendix**: add the informal statement and hypotheses per theorem (C15). Otherwise it is a list of identifiers.

---

## 5. What a sieve-theory expert would object to

- **E1.** The twin fake presented unconditionally (C4).
- **E2.** "Type I information" used without level. Also, in modern work "Type I/II" refers to pieces of a
  decomposition of Λ in bilinear-sum estimates (Zhang, Maynard), not to sieve axioms. The paper uses "Type I" for
  the second sense in §1 and the first in §5.5. Define both, or say "sieve (level-of-distribution) information".
- **E3.** FI's asymptotic sieve misreported as "(B) is the twin prime conjecture" (C11).
- **E4.** The trinity criterion (comparison with π(x) at one x) instead of the sieve axiom with arbitrary log-power
  saving (C12).
- **E5.** Fig. 12 placements (C5). An expert would also raise Maynard–Tao: for admissible k-tuples, at least two of
  n+h_i are prime infinitely often. That is "one variable, two prime conditions" with the positions unspecified. It and
  Chen's p+2 = P₂ should be mentioned as the nearest neighbours of the empty cell, with the reason they don't fill it.
- **E6.** Fig. 7: "GL(2) spectral / dispersion: fixed shift ✗" is contestable. The dispersion method handles fixed
  shifts (Titchmarsh divisor problem Σ_p τ(p+a), BFI for a fixed residue). What it lacks for twins is the sign at the
  edge in the bilinear window. The row needs a footnote, or the column needs a sharper definition.
- **E7.** "Bulk" ≠ "many prime factors". The entropy-decrement argument needs a prime factor in specified ranges. The
  exceptional set is the integers with none, of density ≍ the ratio of log-range endpoints, and primes are in it
  trivially (C24, N4).
- **E8.** "Lee–Yang zeros": the zeros of an even real polynomial restricted to iy are on the axis whenever it
  changes sign, which is far weaker than the Lee–Yang circle theorem (which needs ferromagnetic pair interactions). Calling
  them Lee–Yang zeros invites the reader to expect the theorem. Keep the analogy, but say the location here
  has an elementary reason (C8, D6).
- **E9.** Selmer: the parity of dim Sel₂ vs the 2^∞-Selmer rank, and Helfgott's g·h factors (C19).
- **E10.** "The only exact link … is dilation" and "Whenever nature computes a ±1 … four ways" (C16, C20): an expert
  reads these as unsupported generalisations and discounts the rest.
- **E11.** The RH/GRH announcement sentence (C13): many experts stop reading there. It is not needed.
- **E12.** Novelty hygiene is good (P1 packaging "not found in the sources we opened"). But "a problem we have not found
  treated anywhere" (digits) and the Lee–Yang reading need the same wording, with the literature check named.

---

## What I checked and what I did not

Checked: every figure's data file against its caption; `make_figures.py` for each figure (the ratio grid, the zeros
at 10⁷, the trajectory weights, the checkerboard rule, the footprint definition, the Selmer law and its moments: the
even and odd laws in `selmer.dat` give E[2^s] = 3.000/3.000 and E[4^s] ≈ 15.00/14.99 from the printed truncation).
Also: the identities in §2 (fake = gen(z)+gen(−z); [z²]G(z,−z) = −#twins; |gen(iy)| = |gen(−iy)|); the trinity fake's
properties and the size x(log x)^{−3/2}; the digit example (17·18 = 306 = f(10) for T²+15T+56); the edge-zero
prediction formula; the existence of every Lean name in the appendix, and the hypothesis of the P1(b) theorem; every
do-not-claim item against the text. Not checked: the Lean statements themselves (prompts/08); any primary source
(nothing opened; I relied on `LITERATURE.md` for reading status); the claimed MRT floor, the √H exceptional set, FI's
exact (B) formula beyond ROADMAP §2.14; my own recollection about F(s), f(s) in N1, which must be verified before use.
