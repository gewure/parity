# Knowledge base: a programme on the parity barrier

Compact, chronological, with the dead ends. Written so that a session with no context, or the author
after a gap, can pick up the work without reading transcripts. Ratings ★ … ★★★★★ are dated.

*This file is the first thing every session reads and the last thing every session writes. Keep the
section numbering; `scripts/audit.py` checks it.*

## 0. One-paragraph summary

The goal of the programme (Reichardt) is to break the parity barrier of sieve theory; the test case is
the twin prime conjecture (`Parity.TwinPrimeConjecture` in Lean). The opening idea (Reichardt,
7 Dec 2026): leave the binary ±1 of λ(n) = (−1)^{Ω(n)} behind and work with the full prime-factor
spectrum, e.g. through G_x(z, w) = Σ z^{Ω(n)} w^{Ω(n+2)}. The first session found: (i) the representation
alone adds no information (the phase family *is* the count table); (ii) in one variable the idea is the
classical Selberg–Delange method and does break parity, through the Euler product of Σ z^{Ω(n)} n^{−s};
(iii) Selberg's parity example becomes the reflection z ↦ −z, which is invisible on the right half-plane
and dominant on the left, with the imaginary axis as exact boundary (Proposition P1, half in Lean), so
coefficient extraction always needs left-half-plane information that a sieve cannot have; (iv) for twin
primes the Euler product is missing, and the natural joint law, with a "spectral singular series"
𝔖(z, w; h) as constant, contains the Hardy–Littlewood conjecture. Details: `ROADMAP.md`.

**What this repository does NOT show:** anything about infinitely many twin primes; any way round the
parity barrier; that the half-plane formulation is new.

## 0b. WHERE THINGS STAND, AND WHAT TO DO NEXT (updated 7 December 2026)

**STATE.**
- **Framework**: set up 7 Dec 2026 from ulamnd's template as adapted by leancoop and lnd4 (`AGENTS.md`,
  `METHOD.md`, prompts 00–11). The brief is a draft with open **[author]** items.
- **Lean** (`research/lean/Parity`): builds; 16 theorems, standard axioms; 4 named hypotheses. No
  statement check yet (`research/lean/STATUS.md`).
- **Numerics** (`research/experiments/`): T0–T4 SUPPORTED, T5–T6 DATA, fast and full. `CONCLUSIONS.md`.
- **Literature**: round 1 (A1–A3) by model sub-agents, 7 Dec; reports in `literature-rounds/2026-12-07/`,
  index in `LITERATURE.md`. Nothing read by a person. Several key books (Tenenbaum, *Opera de Cribro*)
  and Murty–Vatwani could not be opened.
- **Roadmap**: first version; read by nobody outside the session.

**WHEN PICKING UP AGAIN, IN ORDER** (revised in the second block of 7 Dec, after the goal was restated
as breaking the barrier, F4; route A is now the goal route):
00. **Target (§2.14):** Friedlander–Iwaniec's (R) and (B) for the sequence {p + 2}. Next: state both in Lean
   as `hyp_*` with FI's theorem as a named known-theorem hypothesis (the reduction to the goal checked
   formally, the conditions attacked with prompts/09); read the 2026 Type II sums against FI's window (B).
   Routes N3 (ring) and D are closed; route A (averaging) remains the one mechanism known to break parity
   on average.
   Route C26 is closed for now (audit done). Superseded item kept for the record: Route C26 (ROADMAP §3) with the question sharpened by §2.11: do the 2026 statements have the form
   that Bombieri's asymptotic sieve consumes under EH (λ or μ; plain, sieve-weighted or in progressions)?
   Then **route D**: the dimension of the ambiguity at level θ < 1. Also audit the 2026 shifted-prime claims; state them as `hyp_*`; compute the
   distance to the twin coefficient (exponent ½ → 1, one point → a circle, main terms).
0. **Route A**, now with the precise target of §2.9: the component of G(z, −z) even (corrected 8 Dec from "odd": the twin cell has a + b = 2; B27) under the joint
   reflection, near z = 0, with error o(x(log x)^{−2}); what saving σ(H) the h-average gives for it.
   First theorem = route S2, the h-average of 𝔖(z, w; h) (§2.7, predicted and
   scouted; sharply only at κ = 0.25, 0.5, see T7 and F6); a derivation of the next coefficient b, so
   that two terms are imposed and not fitted, is the cheapest stronger test; then the cross-check with the short-interval variance of z^Ω and
   Gorodetsky–Rodgers; then the z-plane picture of the gap-2 blocking weight 1 − λ(n)λ(n+2), i.e. the
   joint reflection (z, w) ↦ (−z, −w) (route A step 5).
1. **Reichardt reads `ROADMAP.md` §0 and §2.3** and decides whether the programme goes ahead as in §4.
   Fill in `PROJECT-BRIEF.md` (the **[author]** items, a review date).
2. **Adversarial reading of Proposition P1 and §2.4** (`prompts/02` with a fresh instance, `prompts/03`
   with another vendor's model). P1 was written and checked in one session; its first draft already
   had a defect (F2).
3. **Read the sources P1 rests on**: Selberg–Delange in Tenenbaum (range of z, error term) and Selberg's
   example (exact Type-I statement). Until then `hyp_selbergDelange` is "as recalled".
4. **Statement checks** (`prompts/08`) for the 16 theorems and 4 hypotheses; the traps are listed in
   `lean/STATUS.md`.
5. **Route P**: P1(b), P1(c) in Lean under `hyp_selbergDelange`.
6. **Route S**: the literature check for 𝔖(z, w; h) (round A2), then its h-average.
7. **Route H**: Bombieri's asymptotic sieve, as A1 found it (Tao 2016 notes, Ford), appears to *be* the
   right-half-plane converse in another variable. Read it and *Opera de Cribro* ch. 16 and write the
   translation; expect it to be classical.
8. **A human specialist** before any route is pursued for more than a few weeks, and before anything
   here is described as new.

**STOPPING CRITERION** (set now; adapt per document when one is started):
> A document is internally done when every statement in it is (a) a Lean theorem without `sorry` whose
> statement a second reader has checked, or (b) proved on paper and read adversarially by a reader with
> no session context, or (c) a cited theorem from a source marked read, or (d) explicitly labelled
> conditional (hypothesis named, attacked) or open; every number is reproducible from this repository;
> KNOWLEDGE and ERRATA are current. What remains after that is research or external review.
>
> A route is stopped when its stop condition in `ROADMAP.md` §4 is met, in writing.

**DO NOT, WITHOUT NEW EVIDENCE** (items are added freely and removed only by the author):
- No statement that anything here proves, partially proves, or makes progress on the twin prime
  conjecture, Hardy–Littlewood, Chowla, or "the parity problem".
- No "breaks the parity barrier", "overcomes parity", "parity-free", or "avoids the parity problem" for
  any result of ours.
- No novelty claim for the half-plane formulation (P1) or for 𝔖(z, w; h) without a recorded literature
  check by a person; none on the basis of model web searches alone. The content of P1 is classical
  (Selberg's example, Bombieri's asymptotic sieve); at most "the z-plane formulation was not found in
  [sources checked]".
- No "|gen(−z)/gen(z)| ≍ (log x)^{−2 Re z} uniformly": only away from z = 0, ±1; elsewhere "≪" (A1).
- No "Selberg–Delange is sieve information" (it uses the zero-free region of ζ); no "the two models share
  Type-I data to level 1" (level x^{1−ε}); no "uniform for |z| < 2" (only |z| ≤ R < 2).
- No citation of Tao's abstract parity barrier as a theorem (it is an informal proposition on his blog);
  no citation of Murty–Vatwani's hypotheses until the paper is read; no theorem or chapter numbers from
  Tenenbaum, *Opera de Cribro* or Koukoulopoulos as verified.
- No "Tao's theorem applies to e^{iθΩ}" as a cited fact: plausible, not found in print (A2).
- No citation of the 2026 parity-type claims (Lü–Wang–Wu arXiv:2610.20242, Lichtman arXiv:2611.28392,
  the OpenAI release, Walsh arXiv:2610.40439, Hu–Lü–Wang–Wu arXiv:2611.12756) as established; they are
  unrefereed and several are AI-assisted. They may be stated as `hyp_*` with status "claimed in a preprint".
- No "bilinear in the modulus" as parity-breaking (F7).
- No "route Q reduces twin primes to (B)" or "the Type II × Type II pieces are treatable by Kuznetsov" (A10, B14); no
  "66/107 is the record" (Pascadi 5/8).
- No "finitely many sign facts suffice below level 1" (route D closed, §2.14).
- No "EH implies twin primes" via the 2026 claims, and no "one number suffices under EH" outside the
  idealised family (F8).
- No "the parity barrier is a sign problem", "is NP-hard", "is computational"; no claim that quantum
  computing or quantum measurement helps with sieves or parity; no claim that the primon gas or
  Bost–Connes bears on additive patterns (A3).
- No numerical evidence offered for the twin prime conjecture, for Chowla, or for the joint law.
- No "formally verified" for a statement whose Lean statement has not been checked by a second reader.
- No "P1 is a theorem" until it has been read by someone outside the session (today: "proved on paper
  in the setup session, unread"); (a) and (d) alone may be called Lean theorems.
- No use of Astra's reflection as an authority; it is an input (R38).
- No result stated as unconditional if it uses `hyp_RH`; RH is an assumption here at the author's direction, its proof
  not verified by this repository. No "RH is refereed / peer-reviewed" (machine-checked and Lean-FRO-certified, per
  A8; no paper); no "ERH" or GRH beyond Dirichlet L-functions from it; no twin-prime consequence of RH or GRH.
- No "first formalised parity barrier" as a claim: A8 found none, which is a model search.
- The 2026 OpenAI manuscripts (github.com/openai/math) are unrefereed AI output, and are cited only as [preprint]:
  - ordinary two-point Chowla (family 007);
  - μ(p − 1) = 1 i.o. (011);
  - uniform exclusion of Landau–Siegel zeros, with human accounts by Banks arXiv:2610.15483 and Kerr arXiv:2610.21099;
  - a zero-free half-plane Re s > 11/12.
  Never "known". None claims twins, Goldbach or a parity break at the fixed shift 2 (A29, and the session's search of
  CONTENTS.md, 10 Dec). If the Siegel-zero claim stands, Heath-Brown's route to twins is empty.
- No novelty claim for Theorem A / A′ of paper-joint-barrier until A27's gaps are closed: Opera de Cribro's chapter on
  the asymptotic sieve, Friedlander 2006 (LNM 1891), a MathSciNet cited-by list, Ramaré 2010. No "sharp threshold" for
  Hooley's level: only x^{1/(7 log log x)} (no) and fixed x^α (yes) are proved. No transfer of the "no" rows to
  a_n = Λ(n − 2) (unbounded, other local densities).
- No "Pellet has no integer analogue" in absolute terms: say "no known formula for λ(n) that avoids factoring"; no
  crediting the char-p parity break to Deligne or monodromy; no Sawin–Shusterman statement without "p odd, q > 685090p²,
  q fixed" (A11).
- No "under GRH, almost all h ≤ (log x)^{6+ε}" for prime pairs (KPP is Goldbach only; Wolke's twin version unlocated);
  no "GRH + pair correlation ⟹ EH" as established (KLM, abstract only).
- No "the twin prime conjecture is unprovable / independent"; what is proved is impossibility for Type-I-invariant
  procedures (`Barrier.lean`), the twin version conditional on binary Chowla in progressions.
- No number copied from ulamnd, lnd4, leancoop, an input or a sub-agent report into a document.
- No "ulamnd's band u ≈ H^{1/3} and GMPP's X^{1/3} barrier are one obstruction" (A25: different sums and failing
  inequalities; shared Grimmelt–Merikoski input and an exponent coincidence only).

## 0c. OUTSIDE ASSESSMENTS (record)

- **7 Dec 2026, Lean statement check** (fresh model reader, `reviews/2026-12-07-lean-statement-check-pre-a1223cf.md`):
  two Friedlander–Iwaniec hypotheses NOT THE SAME as the source (absolute value placement; squarefree-support
  version), four wording notes; all accepted (ERRATA B1–B4); everything else faithful; P1(b), (c) non-vacuous.
  First outside reading of anything here; it is a model, not a person.

- **7 Dec 2026, adversarial reading of P1 and S2** (fresh model reader, standalone extract,
  `reviews/2026-12-07-P1-S2-adversarial-pre-a1223cf.md`): one fatal error in S2 (false for |zw| ≥ 2, ERRATA B9),
  one fatal-as-printed (multiplicative error terms, B5), three gaps (half-plane overclaim B6, Bombieri
  translation B7, S2 "standard" only for |zw| < 2), expository points (B8, B10), a novelty correction (B11).
  Verified correct by the reader: the reflection identity, P1(a)–(d), the local factor, D(s), E(0), a, b,
  E′(0) = 0 at the origin, the κ = 0 lines, and the T7 numbers. All findings accepted.

Before that: none. Nobody outside the setup session had read anything in this repository. The three sub-agent reports
of 7 Dec are inputs, briefed by the session that wrote the roadmap (R38). Astra's reflection is an input
from another conversation, not an assessment of this repository.

## 1. Timeline

- **7 Dec 2026** (session directed by Reichardt; Claude, model claude-opus-5-5). Programme set up.
  - Framework carried over from ulamnd's `researchtemplate`, leancoop and lnd4 (AGENTS, METHOD, R1–R40,
    prompts 00–10, audit, harness) and adapted: parity barrier as object, the left half-plane question in
    the crank check, analogies as hypotheses (new prompt 11), inputs from other assistants as sources.
  - Opening request and Astra's reflection archived verbatim (`inputs/2026-12-07-opening.md`), checked
    claim by claim (ROADMAP §1). One factual error in the reflection (ERRATA A1), one large omission
    (Selberg–Delange).
  - Lean project `Parity` created on ulamnd's toolchain; 16 theorems, 4 hypotheses. The exact half of
    Proposition P1 is formal: `selbergGen_eq`, `norm_selbergGen_sub_of_re_eq_zero`, `selberg_coeff_one`.
  - Claim suite T0–T6; nothing refuted. Full run under 10 s.
  - Roadmap written. Its finding: the representation alone does nothing (T2); the barrier is located on
    the imaginary axis of the Ω-generating variable (P1); in two variables the missing ingredient is an
    estimate on the left half-plane, for which no Euler product exists.
  - Literature round 1 launched: A1 (parity barrier and the novelty of P1), A2 (correlations of z^Ω),
    A3 (physics analogies). A3 returned: no-one has written the parity/sign-problem analogy down, and it
    breaks (information, not cost); roadmap §2.6 rewritten accordingly.
  - Errors of this session recorded: F2, F3.
  - **Second block (same day).** Reichardt: "the goal of this program is in fact to break the parity
    barriere" — the setup had reframed the goal (F4); corrected in README, AGENTS, KNOWLEDGE, BRIEF.
    Brainstorm of six routes (in the conversation; ROADMAP §3 keeps A and the circle-method analysis).
    New mathematics: (i) §2.7, the Cesàro mean over h of 𝔖(z, w; h) has second-order term
    −E(0)(log H)^κ/(2Γ(1+κ)), κ = (1−z)(1−w): derivation sketch, T7 within 1.5–2.5% for κ ∈ [0.25, 2.25],
    reduces to the classical −½ log H at the origin; (ii) §2.8, the trivial circle method loses
    (log x)^{(|z−1|²+|w−1|²)/2}, one log at the origin, T8 consistent. Route A (average, then collapse)
    added as the goal route; route S raised to ★★★★★. Round A4 launched.
  - A4 returned: averaged Hardy–Littlewood for pairs needs H ≥ x^{8/33+ε} (MRT I), still the record; no
    collapse mechanism from almost all h to a fixed h; gap 2 blocked for sieves by 1 − λ(n)λ(n+2); the
    twin case of §2.7 confirmed in print with its constant; nothing found for general κ. The published
    constant exposed a truncation bias in our numerics (F5); fixed.
  - Reichardt challenged the recap's "1.5%" (F6). Measured: §2.7 is sharply tested only at κ = 0.25, 0.5
    (exponent resolved, coefficient within 0.1%); weakly at κ ≈ 1; not at all at κ = 2.25, −0.4. T7
    rewritten to report resolution and window spread.
  - **Third block.** Reichardt: "try" (the two items that would make this worth showing a specialist).
    (1) The second coefficient b of §2.7 derived; at the origin it reproduces the published
    ½(1 − γ − log 2π) exactly (E′(0) = 0 there, checked by hand); with a and b both imposed and nothing
    fitted, the remainder levels off at all seven points including κ = 2.25, while b ×1.2 drifts
    (spread ratio ≤ 0.18). T7 rewritten. (2) Finding 6 written out (§2.9): of the three ambiguity weights
    for pairs, Maynard-type information removes the single reflections and leaves 1 − λ(n)λ(n+2), whose
    transform is the joint reflection (Lean), blind on Re z + Re w ≤ 0 under the joint law; T9 sees the
    sign pattern at all grid points at x = 2·10⁶. Observation: [z²]G(z, −z) = −(twin count) exactly, and
    the line w = −z lies entirely on the boundary hyperplane: gap 2 is a boundary case, where the
    ambiguity erases the component odd under the joint reflection rather than swamping the signal.
  - **Fourth block.** Reichardt: orient on the goal, find a new source of information. Catalogue
    §2.10 (N1–N7) with one filter. Measured: the exchange rate (log x)^{−2r} between precision and radius
    on the boundary line (T11, scaling within 2%), giving a figure of merit for any method; the slice
    reduction to one-variable parity for {p + 2} (T10, exact parts). Structural: Tao's collapse engine
    (dilation) has transmission zw, lossless on the torus and r² at the twin corner (N4); characteristic p
    has a non-multiplicative transfer (N5). Dead end: number-field gradings (N6). Round A5 launched
    (shifted-prime Selberg–Delange range; thin shift families; relative entropy decrement; Type II for
    {p+2}).
  - A5 returned: several unrefereed, partly AI-assisted 2026 preprints claim parity-type results on the
    shifted-prime slice (Σ_p μ(p+2) = o(π(x)); with saving (log x)^{−1/2+ε}). Measured with the figure of
    merit: if correct, half of the needed exponent at one point of the circle, no main terms elsewhere.
    New route C26 (audit), first in order. Error F7 recorded (Type II misdescribed as bilinear in the
    modulus). No Selberg–Delange for shifted primes on any open set of w; nothing for thin square gaps
    below x^{1−δ}; no relative-error two-point results for z^Ω, 0 < |z| < 1.
  - **Fifth block.** Slice law S(w) = Σ_p w^{Ω(p+2)} ≈ x(log x)^{w−2}c(w)𝔖(0,w;2) holds within 3–8% at
    0°–135° (T12). Twin count by arcs: right +142%, band around ±i −38%, left −3%. Key reconciliation
    (§2.11): under EH, Bombieri's asymptotic sieve leaves one parameter c (fakes 1 + cλ(p+2)), so one
    o(1) fact at w = −1 pins it: Murty–Vatwani's mechanism; the uniform-circle requirement of N2′ is the
    no-EH regime. New route D: dimension of the parity ambiguity at level θ < 1. Audit A6 running; its
    first question is whether the 2026 claims have the form the asymptotic sieve consumes.
  - **Sixth block.** Audit A6 returned: Lü–Wang–Wu's Theorem 1 (Σ_p μ(p+2) = o(π(x)), plain sum, no rate)
    is stated precisely but rests on an inaccessible OpenAI preprint; Lichtman's shifted-prime theorems are
    stated but not proved in the paper; neither is in Murty–Vatwani's progression form; no main terms;
    neither mentions twin primes. F8 recorded (the "one number" overstatement). New synthesis (§2.12): the
    edge–bulk dichotomy: sieves reach the edge without sign, entropy/divisibility-graph methods see sign
    only in the bulk (twin primes lie in their exceptional set); known edge-and-sign methods need an Euler
    product or a second variable with ring structure. Route C26 closed for now.
  - **Seventh block.** N3 examined (§2.13, reasoning, unread): the split analogue of Friedlander–Iwaniec
    fails because a prime pair is a product of two prime elements in every ring encoding (even-Ω), and
    the even-Ω route via Λ₂ needs Type-I level x^{2−ε} for a sequence of x·|ℋ| elements, i.e. |ℋ| ≈ x.
    N3 lowered to ★. Round A7 launched (route D: dimension of the ambiguity at level θ < 1, Ford–Maynard;
    split-form literature).
  - **Eighth block.** A7 returned. Route D closed: the ambiguity is a function space below level 1 (Ford–
    Maynard Thm 6.4; Ford 2004). Murty–Vatwani read: their hypothesis is equidistribution in progressions of
    Λ(n)μ(n+h) relative to its mean; the plain-sum size is not needed. N3: square-discriminant exclusion in
    print (Xiao); existence of prime pairs with thin square gaps known (Tao–Ziegler, abstract only). New
    §2.14: the goal in Friedlander–Iwaniec form, (R) beyond level 2/3 and (B) bilinear with Möbius in FI's
    window, for the sequence {p + 2}.
  - **Ninth block.** Reichardt: "narrowing down is already something, do you agree?" Answer recorded in
    the conversation: our search narrowed; the problem did not; the endpoint (FI (R)+(B), Bombieri, MV)
    is where the field stands. §2.15: the 2026 weighted estimate has FI's shape μ(p+2)W(p+2) and enough
    saving, but at divisor scale exp((log x)^{0.2}) instead of x^{1/2}. Lean: FI's (B), (R) for {p+2} as
    `hyp_*` (FI's theorem deliberately not stated); `boundary_coeff_two`, `fiWeight_prime`; 24 theorems.
    Formalisation ledger written in `lean/STATUS.md`. Reichardt asked that formalisation proceed along
    the way where feasible: recorded as a standing preference (PROJECT-BRIEF §9).
  - **Tenth block.** P1(b), P1(c) formalised (`HalfPlane.lean`), under `hyp_selbergDelange` and explicit
    bounds on `sdConst`; P1 now formal in all four parts. Fresh-reader statement check (prompts/08) of the
    Lean library and adversarial reading (prompts/02) of ROADMAP §2.3 and §2.7 launched.
  - **Eleventh and twelfth blocks.** Statement check (ERRATA B1–B4) and adversarial reading (B5–B11; S2 false for
    |zw| ≥ 2) processed; F10–F13 recorded (F13: ROADMAP.md truncated by a script, recovered from a snapshot).
  - **Git.** At Reichardt's request the repository was put under git; first commit a1223cf (state at the end of
    7 Dec). The two reviews renamed `…-pre-a1223cf.md` (they read the working state before that commit). From
    now on: a commit after every block.
  - **Thirteenth block.** S2 completed on the whole domain |z|, |w| < 2: f_p(k) = α₀ + α₁(zw/p)^k exactly, so the
    p-factor of D(s) has explicit poles for |zw| > p, giving oscillating terms H^{s_m}; with these and the
    analytically continued a, b the remainder is ≤ 3·10⁻³ of the signal at four points including zw = 3.24
    (T13, Riesz weights). The fatal finding B9 is thereby turned into the complete formula (derived, not read
    by anyone else).
  - **Fourteenth block.** Reichardt: assume RH (Alpöge's proof, said to be Lean-checked; not verifiable here, taken as
    a named assumption `hyp_RH`); find ideas, or prove that it cannot be proven. Answer (§2.16): RH is one-variable
    information and does not break parity; it sharpens S2's remainder to H^{−1/2+ε} and, via Goldston–Montgomery,
    names the next missing information (pair correlation of zeros for α ≥ 1 ⟺ averaged prime-pair statistics).
    "Cannot be proven": independence from the axioms is not a viable route; impossibility for a class of methods is,
    and is now a Lean theorem [corrected 8 Dec, B28: these versions are trivially true; see `BarrierDense.lean`]: `parity_barrier_primes` (no Type-I-invariant procedure detects primes, given the PNT
    for λ) and `parity_barrier_twins` / `twin_detector_refutes` (the same for twins, under binary Chowla in
    progressions). Second adversarial reading of the complete S2: B12 (poles on Re s = 0 when |zw| = p), B13, F14;
    α₁ = −κ(p² − zw)/((p−1)²(p − zw)). Round A8 (RH claim, RH consequences, barrier literature) running.
  - A8 returned: RH and GRH for Dirichlet L-functions machine-checked (Alpöge with Claude; Sernau et al.),
    certified by the Lean FRO for Mathlib's statement, no paper, not refereed; nothing proved under RH/GRH for a fixed
    h or for almost all h ≤ H, H < x^{8/33}; MRT remark that GRH would "do much better" and defer it. New route A′
    (averaged Hardy–Littlewood under GRH, small H), round A9 launched. No other formalised parity barrier found;
    `Barrier.lean` appears to be the first.
  - **Fifteenth block.** A9 returned: under GRH, Goldbach for almost all even numbers in windows (log N)^{6+ε}
    (Kaczorowski–Perelli–Pintz 1993); prime-pair version attributed to Wolke, unlocated; MRT: averaging arguments
    cannot go below H ≈ log x even under GRH/GLH/EH. Route A and A′ lowered (§2.17): the averaging route has a floor,
    the collapse needs another mechanism. KLM (abstract only): GRH + pair correlation for Dirichlet L-zeros ⟹ EH, so the
    level half of FI's target may reduce to zero statistics; the parity-sensitive half ((B), or MV's (1.4)) does not.
    Synthesis: zero statistics can deliver the level, not the parity.
  - **Sixteenth block.** Reichardt: continue the paper, and brainstorm new ideas ourselves. Paper: Lemma 2
    (factorisation; the p^{−1−s} terms cancel; checked numerically at nine (z, w, s)) and contour growth estimates
    written. Brainstorm (§2.18): eight ideas filtered; live: I1 (FI's (B) through the split quadric ab − mn = −2:
    a level part, μ-convolutions in one progression beyond ½, and a spectral part, quadrilinear Kloosterman forms),
    new route Q; recorded as genuinely different but without a starting object: I2 (complex-rank shifted
    convolutions), I6 (a Stickelberger-type encoding); dead with reasons: I3 (tilted entropy), I4 (bulk middle),
    I5 (dilated gap families).
  - **Seventeenth block.** A10 returned: route Q's machinery is standard (dispersion, BFI/Maynard/Pascadi); the open core
    is Type II × Type II over ab − mn = −2 with no smooth variable, a window [θ_I/2, 1 − θ_I/2] that never closes below
    level 1, "at least as difficult as twin primes" (Tao); plus (R3) needs EH with absolute values. Route Q closed as a
    reduction (§2.19), its table kept as the map of the wall; ERRATA B14. I9 (Hecke T₂ form of the core) recorded; I6
    sharpened: the missing object is a Galois-type structure X_n, defined without factoring n, with
    sign(Frob | X_n) = λ(n).
  - **Eighteenth block (8 Dec).** Lean: `localRatio_eq`, `local_mean_one` (paper-S2 §3's algebra; 36 theorems). Paper:
    horizontal-segment argument and Hankel remainder sketched. I6 closed (§2.20): permutation signs without factoring
    exist (Zolotarev–Frobenius) but any sign from a fixed Galois object is Frobenian and, by Chebotarev, +1 on a positive
    density of primes; λ is −1 on every prime; char p escapes only because its Galois set is f's own roots.
  - **Nineteenth block.** Third adversarial reading of paper-S2: nothing fatal, expansion confirmed independently, Lemma 2
    confirmed; Selberg–Delange's theorem does not apply as is, so the contour argument is to be proved by hand; ERRATA
    B15–B18 (tail bounds, RH remark, (z, w)-dependent cut and uniformity, a false sentence about zeros of e_p). T13 is
    an inaccurate test (omitted terms dominate its remainder); recorded.
  - **Twentieth block (8 Dec; Reichardt: "all of them").** (1) T13 made accurate (Cauchy-integral coefficients, optimal
    truncation, |m| ≤ 30): remainder/signal 10⁻⁵ at (1.8, 1.8), 3·10⁻⁴ at (0.5, 0.5), ≈10⁻³ where a pole of E is near 0;
    the readers' (√2, −√2) discrepancy resolved (both right at their H). (2) Lean: `eulerH_bounds`; P1(b), (c) on compact
    sets now rest on `hyp_selbergDelange` alone; 39 theorems. (3) Contour argument written by hand (paper §4A); fourth
    reading: no fatal finding, three gaps repaired (ERRATA B19). paper-S2 is now a theorem with a written proof, read
    by AI instances only; next a re-read of the repaired proof, the two cited estimates read in the source, a person.
  - **Twenty-first block.** Reichardt: "Ideas". ROADMAP §2.21: the characteristic-p proof dissected ingredient by
    ingredient (table from memory, being checked: round A11); ideas J1 (an integer "reversal" map), J2 (L-function
    families parametrised by the shift), J4 (a dichotomy through inverse theorems, needing an edge inverse theorem)
    recorded as the ones naming a specific missing object or method; J3 reformulation; J5, J6 dead. I6 closed in all
    Galois forms (continuous characters are Frobenian).
  - A11 returned: Sawin–Shusterman's parity break is Pellet + the derivative trick only (monodromy not in the main chain);
    Keating–Rudnick's reversal exists additively over ℤ (digit reversal) but not multiplicatively (carries). The integer
    avatar of the mechanism is the Siegel-zero scenario (λ ≈ real character; Heath-Brown ⟹ twins), which GRH excludes:
    under the author's assumption the only known integer form of the char-p mechanism cannot occur.
  - J4 dead (Reichardt asked what "avoid the difference 2" means): missing twins = a deviation ≈ 2C₂x of the shift-2
    correlation of Λ′, which changes ‖Λ′‖_{U²}⁴ (an average over all shifts) by O(1/x); invisible to every Gowers norm and
    inverse theorem. Synthesis: every known method sees one variable at a time or averages over the shift; a fixed shift
    is invisible to both; char p escapes through a non-factoring formula for μ whose integer avatar GRH excludes.
  - J1 developed (Reichardt: "develope J1"): reversal exchanges intervals and progressions, not shifts; a twin pair maps
    to another binary pair (B20, F15). The real char-p mechanism for a fixed shift is a derivative invariant under the
    shift ((f+2)′ = f′, so μ(f), μ(f+2) are characters modulo the same f′); Der(ℤ) = 0, and the integer candidates
    (arithmetic derivative, Buium's p-derivations) are not shift-invariant. Open: J1′ (a shift-invariant family D_n
    making λ a character) and J2.
  - J1′ closed (§2.23): strict form impossible (no additive Frobenius on ℤ; Fermat quotients give only characters);
    relaxed form is "λ locally character-like", refuted at accessible scale (T14), its one trace Heegner's 163
    ((p/163) = −1 for p < 41), asymptotically the Siegel-zero scenario that GRH excludes. Last open direction: J2.
    Fifth reading of the repaired paper proof: "proof complete modulo cited standard results"; G1 (Euler product when
    f_p(0) = 0), G2 (c₀ = c/3) fixed, ERRATA B21. paper-S2 status: theorem with a written proof, read by five AI
    instances, standard results cited from memory, no human reading; SPECIALIST-SUMMARY.md ready for Reichardt.
  - **Twenty-second block (8 Dec; "finish the paper and start to explore J2").** Paper: A12 checked all five cited standard
    results in the sources (used within hypotheses; fixes B22); main.tex written with a script-generated table, compiles.
    J2: numerics show the sub-Poisson rigidity of pair counts across h is local sieve structure (sieved random models
    reproduce it); A13: no family structure in h known for Λ, d(n)'s individual-h mechanism needs automorphy, Goldbach
    series has a natural boundary under RH + LI. J2 closed as an exploration; the catalogue §2.18–§2.24 has no live
    direction left.
  - **Twenty-third block.** Reichardt's mirror / −0 question as inspiration (§2.25): M1 (exact, Lean `selbergGen_even`,
    `gap2Gen_odd`): the sieve sees only the even part of the generating function near 0, it cannot tell +0 from −0;
    M2: −1 is a rotation by π in ℂ, the mirror is conjugation, the parity boundary is where they coincide; M3 chirality
    (dead, quantified); M4: root numbers = parity, Helfgott + Dokchitser make twin parity equivalent to Selmer parity
    equidistribution in a family with M_E = x² − y² (A14: known bridge, no independent Selmer input; the cleanest target
    for new information); M5 Thue–Morse analogy.
  - **Twenty-fourth block.** `research/map/MAP.md`: the comprehensive map (one-page map, formal statements, coordinates,
    the eight kinds of information and where each stops, conditional routes, irreducible core, ideas tested, Lean content,
    checklist for new ideas). A synthesis of recorded material; no new claims; read by nobody outside the session.
  - **Twenty-fifth block.** Selmer side of M4 attacked (ROADMAP §2.26): Lean `alt_finrank_ker_mod_two` (alternating forms have
    even rank in every characteristic: Selmer parity = parity of the number of places); T15 SUPPORTED (Selmer moments are
    parity-blind in the alternating-matrix model; A15: this is Poonen–Rains Prop 2.22(c), known); Markov chains read parity off
    a count of primes in one Frobenius class. Verdict: both Selmer-statistics techniques reduce to the sieve's walls. Paper S2:
    sixth reading (of main.tex), S1–S4 found. Commit c914b8b was made after a failed edit (F17).
  - **Twenty-sixth block.** Reichardt: explore the unknown; nature as inspiration. F18 (M4 mis-aimed: Selmer equidistribution =
    binary Chowla, the barrier's own hypothesis). ROADMAP §2.27: ten nature ideas (N1–N10) tested against the map; every
    physical way of computing a ℤ/2 maps to an Euler product, a continuous family/Frobenius (function fields) or positivity.
    LY (Lee–Yang zeros) explored: Lean `selbergGen_imAxis`, `selbergGen_zero_of_sign_change`; numerics to 10⁷; reformulation
    "zero-free strip ⇒ twins" within the one-parameter family, crank-checked (same exchange rate); open question LY-Q1.
    A16 returned: no prior study of these zeros; the one-parameter family is a model, not the exact ambiguity (Ford);
    `hyp_chowla_typeI` docstring corrected (log-averaged forms with saving are known); an unrefereed AI-authored preprint
    (OpenAI, Sep 2026) claims unweighted binary Chowla for fixed forms — recorded as a claim, not known.
  - **Twenty-seventh block.** LY-Q1 answered negatively: the contractible (product) part of G is the CRT/fundamental-lemma
    part, i.e. Type I; parity sits in one global site (the rough parts' prime-factor counts). LY closed as a reformulation.
    A17 (catalogue of every known parity break) started.
  - A17 returned (ROADMAP §2.28): five unconditional sources of Type II information; MAP §3.4 "only two kinds" false (F19,
    corrected in map and page); no known result in the cell (one free variable, two prime conditions); nearest mechanism the
    dispersion/spectral line, GMPP 2026 (n² + h, almost all h; cancellation; open question C-Q1 (almost-all dilations).
  - **Twenty-eighth block.** Reichardt's trinity question (ROADMAP §2.29): the barrier is a parity because −1 is the only root
    of unity at which 1/Γ vanishes (Lean `inv_Gamma_root_of_unity`); the trinity fake is visible to sieve data (numerics
    10⁷); the "hidden layer of numbers" is the ring mechanism of Friedlander–Iwaniec, which fails for pairs because norms
    are multiplicative. A18 (how GMPP's h-average enters their Type II estimate) running.
  - A18 returned (ROADMAP §2.28): GMPP's Type II is Voronoi/Poisson + large sieve after a Cauchy–Schwarz over (h₁, h₂), not
    spectral (map, page, LITERATURE corrected); any averaging set needs > X^{1/3} shifts; at a single h the method is out of
    range (density barrier N > X^{1/2}). Step (a) closed for this method; C-Q2 registered (at best X^{1/4}, still an average).
  - **Twenty-ninth block** (Reichardt: "do both"). ROADMAP §2.30: "one object" structures closed (CRT split algebra;
    composition algebras; non-UFD irreducibles bring class-group information only); additive substitute: the digit polynomial
    has a shift-invariant derivative away from carries (Lean `digitPoly_add_two`), ℤ = "F_b[T] with carries"; digital Möbius
    uncorrelated with λ (numerics); C-Q3 registered. Reichardt asked whether the map should be an exploratory paper: yes;
    `research/paper-map/` started.
  - **Thirtieth block** (Reichardt: readable paper with many graphics, then keep searching). paper-map first draft (15 pp.,
    13 script-generated figures + routes diagram); didactic review running. A19: no literature on multiplicative carries;
    Q4-A no-go for exact digit transfer; Lean `digitPoly_mul_sub_dvd`; C-Q3′ registered.
  - **Thirty-first block.** paper-map revised after the didactic review (4 FATAL fixed; B25; 17 pp., 17 figures). Candidate
    round with three fresh lenses (ROADMAP §2.31): 15 ideas, none for twins; by-products: fake-finder LP (L1, needs a solver),
    pseudorandomness no-go for formula-type mechanisms (L2), q → 1 no-go (AG3), Palm squeeze (E1, conditional, weaker target).
  - **Joint-barrier block, 9 Dec** (Reichardt: Gemini's two-scale proposal goes in a new paper; "close to folklore does
    not sound good"; "yes" to writing it up and to attacking the sharper question).
    - A26, A27: Ford 2005 posed the k = 1 case as open; no answer was found in the checked literature.
    - `paper-joint-barrier/main.tex` (8 pp.), revisions 1–5, read by three fresh AI referees:
      - **Theorem A** answers Ford's k = 1 question;
      - **Theorem A′**: no primes even with Hooley's condition up to x^{1/(7 log log x)};
      - **Proposition B**: Hooley at a fixed level x^α forces primes, in Bombieri's regime; credited to Bombieri/Tao
        and the Murty–Vatwani mechanism; not claimed as new.
    - Errata B31, B32 and fallacy F21.
    - Lean: `twoScale_moebius_sum`, `moebius_mul_liouville`, `twoScale_eq_one_of_small_prime_dvd`.
    - ROADMAP §2.37.
    - External: Reichardt sent rev. 6 (871fb91) to K. Ford (confirmed by him in session, 9 Dec).
    - Publication prep (10 Dec, directed by Reichardt):
      - LICENSE (MIT for code and Lean, CC BY 4.0 for text), CITATION.cff with the DOIs still to fill, a new README;
      - absolute local paths redacted;
      - author identity rewritten on all commits to Jasper Reichardt <gewure@users.noreply.github.com>; the
        old→new hash table is in `HISTORY-REWRITE.md`, and documents keep citing old hashes;
      - planned hosting: GitHub with Zenodo release DOIs.
    - External (10 Dec): the paper is published on Zenodo (Reichardt). It is frozen: maintenance only.
      Astra's ticket on the map paper is archived in `inputs/2026-12-10-astra-map-ticket.md`; Reichardt says it holds
      suggestions only, and the goal of breaking parity stands.
  - A2 returned: nothing in print reaches the joint law's main term at any (z, w) ≠ (1, 1); Tao's theorem
    for e^{iθΩ} is plausible but not in print; best log-averaged Chowla rate (log x)^{1−c} (Pilatte).
    Roadmap §2.4–2.5 updated.
  - A1 returned: the content of P1 is classical (Selberg's example as in Heath-Brown §4 and Ford;
    Bombieri's asymptotic sieve fixes everything but one even/odd parameter); the z-plane packaging was not
    found in the sources opened. Caveats on "≍" near the zeros of 1/Γ, on level x^{1−ε}, and on
    Selberg–Delange not being sieve information, all adopted. Route H re-scoped as a translation of
    Bombieri; roadmap §0, §1, §2.2, §2.3 updated; do-not-claim list extended.
  - Not done: no git repository initialised, no commit (the author's decision); no statement check; no
    person has read anything.

## 2. What is proved, conjectured, refuted (status board)

A document may not claim more than this board does.

**FORMALLY VERIFIED** (Lean, no `sorry`, standard axioms; statement checks all pending):
- The goal's equivalent forms; twin count unbounded ⟺ conjecture; Hardy–Littlewood ⟹ conjecture.
- The (1,1) cell of the joint Ω-spectrum is exactly the twin count.
- Selberg's transform is gen(z) + gen(−z); its z¹ coefficient is 0, gen's is π(N); 1 + λ ≥ 0, vanishing
  on primes.
- P1(b), P1(c) under `hyp_selbergDelange` and explicit bounds on the Selberg–Delange constant; on compact sets under
  `hyp_selbergDelange` alone (8 Dec).
- On Re z = 0: ‖gen_N(−z)‖ = ‖gen_N(z)‖ for every N (P1(a)).

**PROVED ON PAPER HERE, UNREAD:** P1(b), P1(c), from Selberg–Delange (ROADMAP §2.3). The closed form of
the local factor E_p(z, w; h) (ROADMAP §2.4; also checked by T4).

**PROOF WRITTEN (paper-S2 §4A), "complete modulo cited standard results" per the fifth model reading; no human
reading** (earlier label, kept for the record: DERIVED, EXPANSION CONFIRMED BY AN ADVERSARIAL READER, UNPROVED; FALSE FOR |zw| ≥ 2): the h-average of
𝔖(z, w; h) = H/2 + a(log H)^κ + b(log H)^{κ−1} + … for |zw| < 2 (§2.7, T7, ERRATA B9); b reproduces the
classical constant at the origin exactly; non-integer secondary terms of this kind are known in another
case (David–Devin–Nam–Schlitt, κ = ½).
**CONDITIONAL ON THE JOINT LAW, DATA AT ONE x:** the gap-2 blind half-space Re z + Re w ≤ 0 (§2.9, T9).
**EXACT (Lean, plus T9(a)):** the gap-2 weight is the joint reflection; [z²]G(z, −z) = −(twin count). the circle-method loss exponent (§2.8, T8).

**PROVED IN THE LITERATURE, NOT YET READ HERE:** Selberg–Delange; Selberg's parity example; Tao's
two-point log-averaged theorem. Status in `LITERATURE.md`.

**EXACT CHECK, FINITELY MANY CASES:** T0 (Ω sieve, Ω = 1 ⟺ prime), T1 (cell (1,1) = twin count), T2
(lossless inversion), T4 (local factors, special values of 𝔖).

**NUMERICAL ONLY:** T3 (half-plane sign pattern at x = 2·10⁶; ratios vs Selberg–Delange: DATA part);
T5, T6 (DATA).

**OPEN HYPOTHESES (named in Lean):** `hyp_twinCountUnbounded` (the goal), `hyp_twinAsymp`
(Hardy–Littlewood, constant free), `hyp_jointSelbergDelange` (ours, stronger than the goal).
**KNOWN THEOREM, as a hypothesis:** `hyp_selbergDelange` (source not yet read).

**STATED INFORMALLY ONLY, NOT YET IN LEAN** (a debt under AGENTS rule 2): P1(b), (c); the Type-I
indistinguishability of 1 and 1 + λ; the conjectured value of F; 𝔖(z, w; h); route H's question.

**REFUTED:** the premise that changing the representation (±1 → phases or spectra) can by itself affect
the parity barrier (F1; T2 and `selbergGen_eq`).

## 3. Known fallacies (things we got wrong, and the fix) — read before repeating them

> **F1.** "i wondered if there is any way to completely avoid this binary +/- pardigm at all" (opening
> request, 7 Dec 2026), read as: the parity barrier is caused by the binary values of λ. The barrier is a
> property of the *information* a method uses, not of the function used to express it: the phase family
> e^{iθΩ(n)} carries exactly the information of the counts #{Ω(n) = a, Ω(n+2) = b} (T2), and Selberg's
> sieve-indistinguishable weights remain indistinguishable in every representation; in the z-plane the
> ambiguity is the reflection z ↦ −z (`selbergGen_eq`). Found by Astra's reflection (in substance) and made
> exact in the first session. Recorded as a fallacy of the premise, not of any document. **RULE:** before
> a reformulation is pursued as a way round an obstruction, write the obstruction's known
> counterexample (here Selberg's example) in the new language. If it survives the translation, the
> reformulation does not touch the obstruction, and the question becomes which new *input* it makes
> natural. `[transferable]`

> **F2.** ROADMAP §2.3, first draft (7 Dec, this session): P1(c) was stated "on compacts on which
> 1/Γ(−z) ≠ 0", with a parenthetical explaining that the exclusion was vacuous "but kept so that the
> statement survives a careless extension". The condition is automatically satisfied on Re z < 0, the
> explanation was confused, and the statement as a quotient |gen^B/gen| → ∞ silently divided by
> gen_x(z), which may vanish. Found by re-reading the proof sketch before moving on. Replaced by
> |gen_x(z)|/|gen_x(−z)| → 0 with a proof sketch that names which lower bound is used where. **RULE:** in
> an asymptotic comparison, write the quotient so that the denominator is the term you have a lower
> bound for, and say which bound is used on each side; a hypothesis whose purpose you cannot state in
> one clause is a sign the proof is not understood yet. `[transferable]`

> **F3.** ROADMAP §2.4, first version (7 Dec, this session): "at (−1, −1): Σ λ(n)λ(n+h) = O(x (log x)^{−3})".
> With the error term as stated in the same section and in `hyp_jointSelbergDelange`,
> O(x (log x)^{Re z + Re w − 3}), the main term vanishes at (−1, −1) and the bound is O(x (log x)^{−5}).
> The −3 was written from the shape of the one-variable error, not computed from the stated one. Found
> when sub-agent A2 reported a third value (−4) for the same quantity; neither report was taken as the
> answer, the exponent was recomputed from the Lean statement. **RULE:** a consequence of a hypothesis is
> read off the hypothesis *as stated* (preferably the Lean statement), by substituting, never from memory
> of the shape of a similar statement; when two sources disagree about such a number, recompute rather
> than choose. `[transferable]`

> **F4.** README, AGENTS, KNOWLEDGE §0, PROJECT-BRIEF (setup session, 7 Dec): the programme's goal was
> written as "a programme on the parity barrier", whose "job is to find out, honestly, what that view is
> worth", with twin primes as "motivating problem". The author's goal is to *break* the barrier. The
> session replaced the author's goal by a more defensible one, because the status (nothing breaks it)
> and the prior (low) were allowed to rewrite the goal. Framing is the author's decision (AGENTS, "Who
> decides what"); it was made without him. Found by Reichardt on reading the README. **RULE:** state the
> author's goal in the author's words; put status and prior in separate, labelled sentences next to it.
> Caution belongs in the status line and the do-not-claim list, never in the goal. `[transferable]`

> **F5.** `lib/spectrum.py:spectral_ss_range` (7 Dec, second block): the constant A = ∏_{p>2} f_p(0) was
> truncated at P = 10⁶ without completing the tail, and the Cesàro mean of 𝔖 over h ≤ H = 10⁶ was then
> compared against H/2. The truncation error is relative 1/(P log P) ≈ 7·10⁻⁸, which, multiplied by
> H/2 = 5·10⁵, shifts M(H) by ≈ 0.035: visible against a second-order term of size 1–7. The first T7 run
> reported 1.5–2.5% agreement and an "ill-conditioned" κ < 0 row; after completing the tail
> (`ratio_tail`, f_p(0) = 1 − κ/p² + …) the agreement is 0.985–1.001 including κ < 0. Found when the
> published constant ½(1 − γ − log 2π) (from round A4) was checked at H = 10⁶ and drifted. **RULE:** this
> is R23 again: a truncated product multiplying a growing quantity needs its tail completed; before
> comparing a lower-order term, write down how the truncation error scales with the *largest* quantity
> it multiplies. And: when a fit is "ill-conditioned" in one corner, check the inputs before blaming the
> fit. `[transferable]`

> **F6.** Conversation recap, 7 Dec (second block): "the shift-average formula now matches the data to
> within 1.5%", from T7's "fitted/predicted 0.985–1.001 for κ from −0.4 to 2.25". The figure compared a
> coefficient from a 3-parameter fit with the prediction, over log H ∈ [4.6, 13.8], where the three basis
> functions are nearly collinear; no error bar, no test of whether a wrong exponent fits as well.
> Measured afterwards: the exponent is resolved only at κ = 0.25 and 0.5; at κ = 2.25 and −0.4 the data
> do not distinguish the predicted exponent from κ ± 0.1 (a shift that moves the fitted coefficient by
> 30–50%), so agreement there was near-coincidence. Found by Reichardt: "1.5% what does that mean in
> comparison to what?". T7 now reports exponent resolution and window spread per point. **RULE:** this is
> R25 for fits: an agreement from a fit with free nuisance terms is reported only with (i) the spread over
> fitting windows and (ii) the fit quality when the tested quantity is deliberately set wrong; a
> percentage without those is not a result. And a recap may not be stronger than the weakest row it
> summarises. `[transferable]`

> **F7.** ROADMAP §2.10 N2, first version (7 Dec, fourth block): "the minimal missing information is a Type II
> estimate for A, i.e. bilinear equidistribution of primes in the single residue class −2 to moduli
> mn ≈ x^{1/2}·x^{1/2} with arbitrary α_m, β_n". That is bilinear in the modulus: level-of-distribution
> (Type I) information, which by the parity principle cannot break parity. Type II is bilinear in the
> sequence variable: Σ α_m β_n 1[mn − 2 prime]. Found by sub-agent A5, which flagged the distinction while
> reporting Maynard's bilinear-modulus theorem. **RULE:** "Type II" names a sum over factorisations of the
> elements of the sequence, never a sum over moduli; before writing "Type II", write the sum. `[transferable]`

> **F8.** ROADMAP §2.11, first version, and the conversation recap of the fifth block (7 Dec): "Under EH the
> parity-breaking input needed is one number with o(1) precision", "a single fact … forces c = o(1), and with
> it the twin asymptotic". True only inside the idealised family 1 + cλ(p+2); Bombieri's theorem applies to
> sums against suitably smooth functions of the prime-factor configuration, λ needs extra work, and
> Murty–Vatwani's hypothesis is in progressions. Found by the audit A6 (both 2026 papers state plain sums,
> not the progression form) and on re-reading A1's description of Bombieri's theorem. **RULE:** when a
> theorem is used through a model of its conclusion (here "one parameter δ"), say which functions the
> theorem actually applies to before plugging in the one you need; a reduction that passes through an
> idealisation is labelled "within the idealisation". This is F6's rule (a recap may not be stronger than
> its weakest row) again. `[transferable]`

> **F9.** ROADMAP §2.13, first version (7 Dec, seventh block): "the encoding with a second variable (the
> family of gaps) makes the target even", offered as a general principle. False as stated: averaging over
> gaps (MRT, x^{8/33+ε}) does break parity, by decoupling the pair into two one-prime (odd) problems, not by
> counting an even target. The correct statement is limited to *ring* encodings. Found by checking the new
> principle against the one known positive result it should be consistent with, before reporting.
> **RULE:** a new "no-go principle" is checked against every known positive result in its scope before it is
> written down; if one contradicts it, the principle's scope is wrong. `[transferable]`

> **F10.** `FIConditions.lean` and ROADMAP §2.14 (7 Dec, ninth block): Friedlander–Iwaniec's (B) transcribed with
> the absolute value outside the m-sum, and (R) used in its squarefree-support form for a sequence that is not
> squarefree-supported. Both came through sub-agent A7, which read FI from extracted PDF text; the bars and the
> §9 variant are exactly what text extraction and a three-page reading miss. Found by the fresh statement check
> (prompts/08), which read the rendered page. **RULE:** a borrowed hypothesis is transcribed from the rendered
> source (image or typeset PDF), never from extracted text, and with the paper's standing assumptions on the
> sequence (support, density, dimension) read before its conditions; the Lean statement check is run before a
> borrowed hypothesis is called "the target". `[transferable]`

> **F11.** ROADMAP §2.7 (second and third blocks): the S2 formula stated without a domain, tested at seven
> points none of which had |zw| ≥ 2, and recapped as "confirmed" with two coefficients imposed. For |zw| ≥ 2 it
> is false (p = 2 Euler factor poles; ERRATA B9). Found by the first adversarial reading. **RULE:** every
> asymptotic formula states its domain, derived from where each local factor's series converges, and the
> numerical test includes points near and beyond the edge of that domain; a test grid chosen where the
> derivation is comfortable confirms the derivation's comfort, not the formula (R33 in a new costume).
> `[transferable]`

> **F12.** ROADMAP §0, §2.3 (first block): "the parity barrier lives in the left half-plane, beginning exactly at the
> imaginary axis", "whatever the representation". The λ-pair shows the left half-plane is blind; it does not show
> the right half-plane is visible, and with a weak Type-I criterion other fakes blur it. Found by the adversarial
> reading (G1). **RULE:** an obstruction proved by one counterexample bounds the visible region from one side
> only; never state the boundary of a region from a single example, and state the strength of the criterion
> (here: o(x/d) versus (log x)^{−A}) every time "invisible to a sieve" is written. `[transferable]`

> **F13.** Errata script of the twelfth block (7 Dec): the line `open(R,'w').write(open(R).read())` truncated
> `ROADMAP.md` to zero bytes (the write-mode open runs before the read). The repository has no git, so nothing
> versioned held the file. Recovered from Claude Code's file-history snapshot of 14:56 (v9), and the three later
> batches of edits (tenth, eleventh, twelfth blocks) re-applied from the session's own scripts, each anchored by
> an assertion; result checked by section list and erratum references. Found immediately, when a follow-up grep
> returned nothing. **RULE:** never open a file for writing in the same expression that reads it; write through a
> temporary file and rename; and a research repository whose record matters is under version control, committed
> after every block (asked of the author, 7 Dec). `[transferable]`

> **F14.** T13 and its recap (7 Dec, thirteenth block): "remainder ≤ 3·10⁻³ of the signal", where the signal was
> 99.99% one term of the formula (the m = 0 pole) and the claim was about all of it. Same family as F6: an agreement
> figure quoted without saying *which part* of the prediction it tests. Found by the second adversarial reading.
> **RULE:** when a prediction is a sum of terms of very different sizes, report the remainder against each term it is
> meant to test (here: against the log terms and the m ≠ 0 terms separately), and include a test point where the
> dominant term vanishes (the reader's (√2, −√2), where a = b = 0, is the model). `[transferable]`

> **F15.** ROADMAP §2.21 J1 (8 Dec): the reversal of Keating–Rudnick offered as a way to turn twins into a progression
> problem, from the memory that it "relates shifts and progressions". Computing its effect on a twin pair shows it
> relates *intervals* and progressions and maps the pair to another binary pair (ERRATA B20). Found by Claude on
> developing J1. **RULE:** before proposing that a transformation helps with an object, apply it to that exact object
> (here: the pair (n, n+2)) and write the image; an analogy remembered at the level of "it connects X and Y" is not a
> computation. `[transferable]`

> **F16.** Commit e4ddd7c (8 Dec): two scripts in one command; the first (paper edits) stopped at a mismatched anchor before
> writing (by design), the second (ERRATA B21 "Applied: yes", KNOWLEDGE, review index) ran anyway, and the commit recorded an
> erratum as applied that was not. Found immediately from the traceback. Fixed in the next commit. **RULE:** chain dependent
> bookkeeping on the success of the edit it records (`&&`, or one script that writes everything only after every anchor
> has matched); never commit after a command whose output contains a traceback. `[transferable]`

> **F17.** Commit c914b8b (8 Dec): the same error as F16 one day later. A heredoc Python script asserted an anchor in KNOWLEDGE.md
> and failed after writing ROADMAP and lean/STATUS; the audit and commit were on the next line, outside the `&&` chain, and ran.
> The timeline entry was missing from the commit. Found from the traceback; fixed in the next commit. **RULE (sharpened):** a
> commit in the same command as an edit script must be joined to that script by `&&` on one logical line, and every edit
> script checks all anchors before writing any file (as `scripts` in the scratchpad now do). `[transferable]`

> **F18.** ROADMAP §2.25 M4 and the report to Reichardt (8 Dec) presented equidistribution of Selmer parity in the family
> M_E = t² − 1 as "the cleanest target for new information" for twin primes, and the next block attacked it. That statement
> is binary Chowla for λ(t−1)λ(t+1): believed true, the hypothesis of the twin barrier itself (`parity_barrier_twins`), and
> in log-averaged form plausibly a theorem (Tao). Proving it gives no twin prime. Found by the author of this entry while
> re-reading the map's edge/bulk section for §2.27. The §2.26 analysis (moments blind, Markov chains need prime counts)
> stands, but its target was the wrong one. **RULE:** before attacking an equivalent form, check which way it points:
> does it *break* the barrier (an edge statement involving Λ) or *assume* it (a statement about λ alone, Chowla-type)?
> `[transferable]`

> **F19.** MAP §3.4 (written 8 Dec) said "only two kinds of method are both edge and sign: the Euler product and a second
> variable with ring structure". False: digit/Fourier methods, GL(2) spectral methods and averages over a second variable
> also break parity (A17, 43 entries). It was written from the roadmap's own earlier survey without a catalogue. Found by
> A17. Corrected in MAP and page the same day; the conclusion the map uses (nothing known reaches (p, p+2)) survives.
> **RULE:** a sentence of the form "only k kinds of X exist" is a literature claim and needs a catalogue behind it
> (leancoop F5: "no method does X" is a literature claim). `[transferable]`

> **F20.** ROADMAP §2.32 and the report to Reichardt (8 Dec) said λ(p+2) = +1 infinitely often "should follow from Chen's
> lower bound against the twin upper bound". It does not: the best lower bound for #{p : Ω(p+2) ≤ 2} (1.104·Π(x), Wu) is
> smaller than the best twin upper bound (3.3996·Π(x)), and both signs are open (Pintz; GGPY). Found by A21. **RULE:** a
> claim "X follows from known bounds" needs the two constants side by side before it is written. `[transferable]`

> **F21.** (9 Dec) The note on the joint barrier (rev. 3) quoted "S₁ ∼ x ⟺ Σ_{n x^α-rough} μ(n)a_n = o(x/log x)",
> taking the shape of a sentence in Tao's 2016 notes. It is false: for a ≡ 1 and α > ½ the sum is ∼ −x/log x. The
> correct criterion compares with the model sequence, Σ μ(n)(a_n − 1). The same session also posed a "refined
> question" (Möbius cancellation on x^δ-rough integers) which, for δ > ½, is a statement about primes alone. Found by
> the second adversarial reader (B32) and by the session. **RULE:** a parity criterion is always a comparison with the
> model sequence (1 or the expected density). Before writing one, evaluate it on a ≡ 1. `[transferable]`

> **F22.** (10 Dec) The sentence "Möbius-twisted information must reach a fixed power of x" was removed from the Ford
> paper on 9 Dec (B34). It came back the next day in the map paper's new abstract, its §twisted, a figure title and
> §crack. It had been copied from the session's own summary, not from the corrected paper. Found by the session on
> re-reading. **RULE:** when a result is carried into another document, copy its statement from the corrected source
> (the paper's theorem and threshold table), never from memory or a chat summary. Then grep the target for the known
> overclaim phrasing ("must reach", "has to see", "only", "cannot go further"). `[transferable]`

> **F23.** (10 Dec; standing since 8 Dec) "Chen gives K0 or K0′" was presented as a nontrivial known result, in the
> ladder figure, in a Lean theorem and in the frontier list. It is trivial: infinitely many primes, each with
> λ(p+2) = ±1. Three AI readers and a Lean statement check passed over it, because the Lean statement matched the
> informal one. Both were vacuous in content. Found by a fresh referee on 10 Dec. **RULE:** for every implication
> "known theorem ⇒ statement", first ask whether the statement follows with the hypothesis deleted. A statement check
> must ask "is the hypothesis used?" as well as "does it match?". `[transferable]`

> **F24.** (11 Dec) While adding Pan 1982 to the map bibliography, the session typed a title and a proceedings volume
> ("A new mean value theorem and its applications", Academic Press 1981) from memory. A31 had recorded only the
> journal reference, "title only". It was caught before the commit and replaced by what A31 recorded. **RULE:**
> bibliographic data come from a verified source (Crossref, the paper, a reading report), never from memory. If only
> a citation in another paper is available, say "as cited in". `[transferable]`

Rules: never delete an entry, never soften one. Errors found by outside readers are marked as such. See
also `RULES-INHERITED.md` (R1–R40), which apply here verbatim, and leancoop's F1–F5: tolerances from a
budget before the run; no verdict where no budget exists; never `pkill -f` a pattern in the issuing
command; never truncate a conditionally convergent product; "no method does X" is a literature claim.

## 4. Paths and their ratings (7 Dec 2026)

Detailed in `ROADMAP.md` §3 and `RESEARCH-USES.md`. ★★★★★ P (parity half-plane in Lean). ★★★★ S
(spectral singular series and its h-average). ★★★ H (does sieve information determine the right
half-plane?), J (what is known of the joint law). ★★ T (the torus off the axes), U (polynomial version).
As steps towards the twin prime conjecture itself, no route is rated above ★★.

**Dead ends (do not propose again without new evidence):**
- Gradings of Ω by splitting type in a number field (ROADMAP §2.10 N6): for odd n the ℤ[i]-Liouville
  function is χ₄(n); every such grading separates a known character from the same parity problem.
- Quantum measurement / sign problem as a mechanism (§2.6); a new representation without new input (F1).
- Analytic continuation from the sieve-visible region (§2.3).

## 5. Second opinions

None yet.

## 6. How to verify things here (checklist)

- **Any statement**: is it in Lean? If not, what definition is missing (AGENTS rule 2)?
- **Any Lean theorem**: `lake build` clean; its line in `Axioms.lean` shows the three standard axioms; a
  second reader has compared the statement with the informal one, definitions first: `Finset.Icc 1 N`,
  Ω(0), `tprod` of a non-multipliable family, Γ at the poles, `cpow`.
- **Any `hyp_*`**: a row in `lean/STATUS.md`; position relative to the goal; `prompts/09` run; a claim
  tagged `[attack]` where a computation can probe it.
- **Any route to primes**: which estimate on {Re z ≤ 0} does it use, from where? If none, it is wrong or
  circular (P1).
- **Any reformulation**: translate Selberg's example into it first (F1).
- **Any analogy**: `prompts/11`.
- **Any "uniformly in z"**: name the region; R < 2 for Ω because of the pole of the p = 2 factor at z = 2;
  test the boundary.
- **Any constant**: two independent routes; absolutely convergent expressions only; every tolerance from
  a budget set before the run.
- **Any borrowed theorem**: hypotheses listed and checked against the object; the source marked read,
  by whom (R12, R38).
- **Any logarithmic-average result quoted for natural density, any almost-all-h result quoted for h = 2**:
  it is a different statement (AGENTS rule 9).
- **Any agreement quoted as confirmation**: an error from two methods, and the agreement in units of it
  (R25).

Files: `ERRATA.md`; `reviews/`; `LITERATURE.md` and `literature-rounds/`; `ROADMAP.md`; `lean/STATUS.md`;
`sources/SOURCES.md`; `explore/STATE.md`; `inputs/`.
