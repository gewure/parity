Adversarial reading by a fresh Claude agent of research/paper-joint-barrier/note.md at commit 5735b5b, §6–§7.

*Reader: a Claude agent with no session context, following `prompts/02-adversarial-reading.md`. Files read in
this repository: that prompt and the note only. External sources consulted: Ford, arXiv:math/0401215 (PDF
downloaded; pp. 3–4 rendered as an image and read); Tao, "Notes on the Bombieri asymptotic sieve" (17 July
2016; HTML downloaded and the introduction and §2 "Weierstrass approximation" read in the source text).
Murty–Vatwani (the copy on Murty's Queen's page returned HTML, not a PDF) and [A] (no hit on any search) could
not be accessed. This is a reading by an AI instance, not by a human specialist. No computation was run.*

---

## 0. Summary of verdict

Theorem A′ is correct as stated: I re-derived every step, including the Hooley step and the coprime-Möbius bound.
The proof of Proposition B is correct in substance, given Tao's §2 form of Bombieri's theorem. It has two
repairable gaps (the sandwich at the faces of the ordered simplex, and WLOG α < 1). The problems are in what
surrounds the results:

- the credit paragraph restates an equivalence attributed to Tao that is false as written;
- §6.3 states a threshold "x^{o(1)}" that the note does not prove;
- the twin-prime paragraph moves from the class g(d) = 1/d, 0 ≤ a_n ≤ 2 to shifted primes without proof;
- §7.1 probably misidentifies what the ill-posed condition restates;
- the note leaves out Ford's own Hooley remark (his Theorem 1 sequences, levels α < 1 − ν), which is the closest
  prior result to both rows of the table.

---

## 1. Statements against each other

1.1 **Title / §6.3 vs Theorem A′.** The title is "Möbius cancellation at level x^α does [break parity]". §6.3 says:
"The parity information has to reach moduli of size x^α. Below x^{o(1)} it is invisible." Theorem A′ proves
invisibility only up to D = x^{1/(6(log log x)²)}. Levels such as x^{1/log log x} or x^{1/√log log x} are x^{o(1)}
and are not covered. The next sentence of the note concedes this ("The window between … and x^α is not settled
here"). So "has to reach x^α" (a necessity claim) and "below x^{o(1)} it is invisible" are not proved. The window
sentence also drops the constant: it writes x^{1/(log log x)²}, while the theorem has x^{1/(6(log log x)²)}.
**Gap (overclaim); high confidence.**

1.2 **§6.3 twin paragraph vs the class of the theorems.** Theorem A′ and Proposition B concern 0 ≤ a_n ≤ 2 with
A(x) = x and g(d) = 1/d. The twin sequence a_n = Λ(n−2) has neither property:
- it is unbounded (≪ log n), which Proposition B's Step 2/3 bounds use (|a_n − 1| ≤ 1, the O(x/y) non-squarefree
  term, the O(x^{1−η′}) term);
- its local densities are not 1/d: g(2) = 0, and g(p) = p/(p−1) for odd p.

The sentences "the 'yes' row is Murty–Vatwani's hypothesis" and "The 'no' rows say that Möbius information on
shifted primes … cannot be enough by sieve-theoretic reasoning alone" therefore assert results about a different
object. No construction with the twin local densities is given, and none is proved for Proposition B with
general g and a_n ≪ log n. (Tao's axioms (ii) and (iv) allow both, but Steps 2–3 would have to be redone.) This is
exactly the "slide to a different object" that a referee would flag. The paragraph also repeats "x^{o(1)}"
(see 1.1). **Gap; high confidence.**

1.3 **Proposition B hypotheses.** "Σ_{n≤x} a_n ∼ x" follows from R(ν) with d = 1 and is redundant. **Expository.**

1.4 **H(D, η) vs Theorem A′.** H is defined with "≤ η(x)". Theorem A′ asserts H(D, x(log x)^{−B}) for every B, and
the proof gives "≪_B". This is harmless (apply with B+1), but say so or define H with ≪. **Expository.**

## 2. Re-derivations

### 2.1 Opening of §6: the §2 sequence fails H at d = 2

Every even n is non-y_j-rough, so on even n ∈ I_j we have μ(n)(a_n − 1) = −β_j μ(n)². The squarefree even n
have density (6/π²)·1/(p+1) with p = 2, that is (6/π²)/3. So the d = 2 inner sum is M-type o(x) plus
−Σ_j β_j·(6/π²)/3·|I_j ∩ [1,x]|. Since β_j ≍ ℓ_j²/L_j, this is ≍ x(log log x)²/log x.

Correct. "≈ −β(6/π²)x/3" ignores that β depends on the block. **Expository.**

### 2.2 Theorem A′, construction

- y₁ = y_j of §2 and y₂ = y₁^{1/3}, so R₁ ⊂ R₂.
- By Mertens, V(y₂)/V(y₁) → 3 and α_j → 1/2.
- a′_n − 1 = λ(n)((1+α)1_{R₁} − α1_{R₂}) on I_j. This is correct because R₁ ⊂ R₂.
- Values: a′_n = 1 + λ(n) ∈ {0, 2} on R₁; 1 − αλ(n) ∈ [0, 2] on R₂ \ R₁; 1 elsewhere.
- Primes p ∈ I_j satisfy p > X_j > y₁, so p ∈ R₁ and a′_p = 0.

(i) and (ii) are verified.

### 2.3 Theorem A′ (iii)

E_{j,d} = λ(d)[(1+α)1[d∈R₁]ΔΦ_λ(·, y₁) − α1[d∈R₂]ΔΦ_λ(·, y₂)].

- The constant 4 in §5 becomes ≤ 6. Harmless.
- For y₂, σ is 3 times the y₁ value, so Lemma 2(c) applies with a better bound.

Verified.

### 2.4 Theorem A′ (iv)

The main term is t[(1+α)V₁ − αV₂] = t[V₁ − α(V₂ − V₁)] = 0. Verified.

Errors:
- tV₁e^{−σ₁} with σ₁ ≥ ℓ_j²/2;
- αtV₂e^{−σ₂} with σ₂ ≥ 3ℓ_j²/2;
- √t;
- t/y₂ = t·exp(−L_j/(3ℓ_j²)).

For X_j > √x: L_j > (log x)/2 and log log x − 1 ≤ ℓ_j ≤ log log x. So every term is ≪_B X_j(log x)^{−B}.

The text writes "t(e^{−σ₁} + …)" without V₁. This is an upper bound since V₁ ≤ 1. **Expository.**

### 2.5 Theorem A′, Hooley step (the point I was asked to check hardest)

- *Blocks with X_j > √x, including the partial last block (n ≤ x < 2X_j).* Since X_j < x, ℓ_j ≤ log log x. Since
  L_j > ½ log x, y₂(j) = exp(L_j/(3ℓ_j²)) > exp(log x/(6(log log x)²)) = D, strictly. Every d with 1 < d ≤ D has a
  prime factor q ≤ d ≤ D < y₂. Hence every multiple of d is not y₂-rough, and therefore not y₁-rough (R₁ ⊂ R₂).
  Both indicators vanish and a′_n = 1. **Verified, for every block with X_j > √x, partial or not.** The truncation
  n ≤ x does not interact with the argument.
- *Blocks with X_j ≤ √x.* These contain n up to 2X_j ≤ 2√x, not √x. The error term should read
  O(#{n ≤ 2√x : d | n}). Since |μ(n)(a′_n − 1)| ≤ 1, it is ≤ 2√x/d, and the sum over d ≤ D is O(√x log D). The
  conclusion is unchanged, and the text's later "O(√x log x)" is right. **Expository; high confidence.**
- *n ≤ X_{j₀}.* Here a′_n = 1. Fine.
- *Coprime Möbius.* Σ_{n≤x, d|n} μ(n) = μ(d)Σ_{m≤x/d, (m,d)=1} μ(m) is correct, since μ(dm) = 0 unless (m,d) = 1.
  - The identity Σ_{(m,d)=1} μ(m)m^{−s} = Π_{p∤d}(1−p^{−s}) = ζ(s)^{−1}Π_{p|d}(1−p^{−s})^{−1} = ζ(s)^{−1}Σ_{k|d^∞}k^{−s} is
    correct. It gives Σ_{m≤Y, (m,d)=1} μ(m) = Σ_{k|d^∞, k≤Y} M(Y/k) with Y = x/d.
  - k ≤ √Y: ≪ Y·exp(−c√(½ log Y))·Σ_{k|d^∞}1/k, and Σ_{k|d^∞}1/k = d/φ(d) ≪ log log 3d.
  - k > √Y: |M| ≤ Y/k, and Rankin gives Σ_{k>√Y, k|d^∞} 1/k ≤ Y^{−1/4}Π_{p|d}(1−p^{−1/2})^{−1} ≤ Y^{−1/4}·3.42^{ω(d)}.
  - Both bounds are as stated, using log Y ≍ log x for d ≤ x^{o(1)}.
  - Summing: Σ_{d≤D} (x/d)^{3/4}d^{o(1)} ≪ x^{3/4}D^{1/4+o(1)}, and the first term gives x·exp(−c√log x)·log x·log log x.
    Both are ≪_B x(log x)^{−B}. **Verified.**
- d = 1 is (iv). Verified.

Theorem A′ is **correct as stated**.

### 2.6 Proposition B, Step 2: the fundamental-lemma step for the signed sequence μ(n)a_n

The inequality

  |Σ μa·1_{rough} − Σ μa·S⁺| ≤ Σ a(S⁺ − 1_{rough}) ≤ Σ a(S⁺ − S⁻)

is valid. It uses only |μ(n)a_n| ≤ a_n and S⁻ ≤ 1_{rough} ≤ S⁺. **The signed sequence is handled correctly.**

- Σ a_n S^±(n) = xV^± + O(Σ_{e≤x^α}|r_e|).
- The weights must satisfy |λ^±_e| ≤ 1 (true for Rosser–Iwaniec β-sieve weights, which are μ(e) or 0) and
  V⁺ − V⁻ ≪ V(y)e^{−s}.

Two issues:

1. **(FL) as stated in §4 is a sifted-sum estimate, not the weight form used here.** Step 2 needs the existence
   of upper and lower weights λ^±_e, supported on e | P(y) with e ≤ D, with |λ^±_e| ≤ 1 and
   Σλ⁺_e/e − Σλ⁻_e/e ≪ V(y)e^{−s}. Cite that form, for example the β-sieve. **Gap (citation form); high confidence,
   easily repaired.**
2. **R(α) requires α < 1**, since R(ν) is assumed only for ν < 1, and the a ≡ 1 computation at level x^α also
   needs α < 1. Proposition B allows any fixed α > 0. Since H(x^α) implies H(x^{α′}) for α′ < α, one can replace
   α by min(α, 1/2). This must be said. **Gap (trivially repaired).**

(6.1) is then correct: V(y) ≍ s/(α log x), and the subtracted term is ≤ Σ_{e≤x^α}|Σ_{e|n}μa| ≤ η(x).

The a ≡ 1 case: "its H-sum is ≪ x exp(−c√log x), by the computation in 6.1". The computation in 6.1 was done for
d ≤ x^{o(1)}. At level x^α it still works, because (x/d)^{3/4}d^{o(1)} sums to x^{(3+α)/4+o(1)} and log(x/d) ≥ (1−α) log x.
It needs α < 1 again. **Expository.**

### 2.7 Proposition B, Step 1: the quotation of Tao

Checked against the post's source text.

- Tao's axioms are (i) a_n ≥ 0, (ii) a_n ≪ τ(n)^{O(1)}log^{O(1)}n, (iii) Σa_n = (C+o(1))x, and (iv) an EH-type
  bound at level x^{1−ε} for every ε, A, with g multiplicative and g(p^j) = 1 + O(1/p). These hold with C = 1,
  g ≡ 1, G(1) = 1, given 0 ≤ a ≤ 2 and R(ν) for all ν < 1. Correct.
- The δ_x form for general a_n is in Tao's §2 ("Weierstrass approximation"). δ_x is defined by
  Σ Λ(n)a_n = (δ_x G(1) + o(1))Cx, with comparison sequence b_n = CG(1)(1 + (1−δ_x)μ(n)). The conclusion holds for
  continuous g_r compactly supported in the interior of Δ_r. "[T, §2, after Theorem 1]" is accurate. (The
  introduction states the same form only for Λ(n+2).)
- The quotation omits two things that matter for Step 3:
  - (a) Tao's Δ_r is the **ordered** simplex {Σt_i = 1, 0 ≤ t_1 ≤ … ≤ t_r}, the sum is over p_1 < … < p_r, and the
    integral is against **dt_1⋯dt_{r−1}/(t_1⋯t_r)** (Dirac at r = 1). "∫_{Δ_r} g_r" and I_r(u) without a measure are
    undefined as written.
  - (b) The conclusion is in the variables log p_i/log n, not log p_i/log x.

  **Expository (a); (b) is handled implicitly in Step 3, see 2.8.**

### 2.8 Proposition B, Step 3

- y = x^{1/u}. A y-rough n ≤ x has r < u prime factors, because y^r < n ≤ x. The non-squarefree part is O(x/y).
- n ≤ x^{1−η′} contributes O(x^{1−η′}).
- For n > x^{1−η′}, the condition p_i > x^{1/u} lies between t_i > 1/(u(1−η′)) and t_i > 1/u in the log n
  coordinates. So the sandwich over two fixed regions is legitimate, with a loss that → 0 as η′ → 0, before x → ∞.
- Only finitely many r < u occur, so uniformity in r is not an issue.
- (−1)^r(c_r − 1) = 1 − δ_x for every r. Verified.
- Θ(u) = Σ_r I_r(u) = uω(u) (Buchstab) ≍ u. Verified.
- The final inequality: (6.1) for a minus (6.1) for 1 gives |1 − δ_x|Θ(u) ≪ ue^{−αu} + o_u(1), with s = αu. The
  order of limits (limsup in x first, then u → ∞) is correct.

**Gap (sandwich at the diagonal faces).** In Tao's ordered simplex, the faces t_i = t_{i+1} are part of the
boundary. A function compactly supported in the interior must vanish near them, so it cannot majorise the
indicator of {t_1 > 1/u} ∩ Δ_r. The upper half of the sandwich is therefore not available from the theorem *as
Tao states it*. There are two repairs:

- (1) Tao's Weierstrass argument actually yields the asymptotic for any g_r continuous on the closed ordered
  simplex that vanishes near t_1 = 0, because the polynomials there need only vanish on the hyperplanes t_i = 0.
  This must be argued, not quoted.
- (2) Use lower bounds only, and recover the upper bounds from the total Σ_{rough} a_n = xV(y)(1 + O(e^{−s})) +
  o(x/log x), which (FL) and R(α) give.

The note itself says the sandwich is "sketched". **Medium–high confidence that the literal quotation does not
suffice; high confidence that the gap is repairable.**

### 2.9 The credit paragraph: Tao's equivalence

The note says: 'Tao [T] states the equivalence "S₁ asymptotic ⟺ Σ μ1_R(n)a_n = o(x/log x)" for x^α-rough R'.

The note's version for general a_n is **false**. Take a_n ≡ 1, which satisfies every hypothesis and has S₁ ∼ x,
and any fixed α > 1/2. The x^α-rough n ≤ x are 1 and the primes in (x^α, x], so

  Σ_{n≤x} μ(n)1_R(n) = 1 − π(x) + π(x^α) ∼ −x/log x ≠ o(x/log x).

For general fixed α, the same computation through Bombieri's form gives

  Σ_R μ a = [Σ_r(−1)^r I_r(1/α) + (1−δ_x)Θ(1/α)]·x/log x + o(x/log x).

So "= o(x/log x)" is equivalent to δ_x = 1 + Σ(−1)^r I_r/Θ, not to δ_x = 1. For α > 1/2 it is equivalent to δ_x = 0.

The note's own Step 3 avoids this correctly: it subtracts the a ≡ 1 term and sends u → ∞. The source sentence in
Tao's post (introduction, paragraph "Because the obstruction to the parity problem is only one-dimensional") reads
literally "(1) is equivalent to Σ_{n≤x} μ(n)1_R(n)Λ(n+2) = o(x/log x)" with R the x^α-rough numbers. Applied to the
twin sequence with α > 1/2, it has the same defect: the left side ≈ −Σ_{twin p≤x} log p. So the misstatement
appears to originate in the source. It should be quoted, if at all, with the correction: the comparison term for
a ≡ 1 must be subtracted, or α → 0 taken.

**Fatal for the sentence (a false mathematical statement in the document). It is not load-bearing for
Proposition B. High confidence: the counterexample is elementary.**

### 2.10 §7.1: "the condition restates S₁(x) ∼ x"

For δ > 1/2, the x^δ-rough n ≤ x are 1 and the primes in (x^δ, x], and this part is correct. Then
Σ_{n≤x} μ(n)1_R(n)a_n = a_1 − Σ_{x^δ<p≤x} a_p. If the revision 2 condition was cancellation (= o(x/log x)), it says
Σ_{x^δ<p≤x} a_p = o(x/log x), roughly S₁(x) = o(x). That is "no primes", not S₁ ∼ x. If the condition was instead a
comparison with a ≡ 1, then it does restate S₁ ∼ x. I have not seen revision 2, so I cannot tell which. The word
"cancellation" points to the first reading. **Fatal or expository depending on the revision 2 wording; medium
confidence.** In either case the remark's conclusion that the condition was ill-posed stands.

## 3. Citations and hypotheses

3.1 **Ford pp. 3–4, in the PDF.** The printed condition is

  Σ_{d≤x^α} | Σ_{n≤x, d|n} μ(n)a_n | ≪_B x(log x)^{−B}  (∀B > 0),

with **the absolute value bars printed around the inner sum**. The parenthetical in §6 ("In the text extraction of
[F] the absolute values are not visible … the stronger one") should be replaced by a direct statement: the printed
condition has absolute values inside, so H with absolute values is Ford's condition, not a stronger reading of it.
**Expository; high confidence (checked on the rendered page).**

3.2 **Ford's remark the note does not quote** (p. 4, top): "The sequences we construct for the proof of Theorem 1
do satisfy this condition with arbitrary but fixed α < 1 − ν. The case α + ν > 1 remains open."

This bears directly on §6:
- (a) It is a "no" data point at level x^α, much above A′'s level, but with R(ν) for one fixed ν only. The §6.3 table
  should show it as a row, so the reader sees that A′'s contribution is "R(ν) for all ν < 1 at once", not the
  level.
- (b) Proposition B answers a special case of Ford's open case α + ν > 1: R(ν) for every ν < 1, k = 1, error
  o(x/log x). It does not answer the case of one fixed ν with α + ν > 1. The note should say this explicitly.
- (c) The note mentions this remark only through [A] ("contested in the unrefereed text [A]"), and [A] is
  unverifiable (see 3.4).

**Gap (missing nearest prior result); high confidence.**

3.3 **Novelty.** Proposition B is the transfer "H at x^α ⇒ (6.1) ⇒ δ_x = 1" via Tao §2 (b_n comparison). It is
presented as not new, which is appropriate. I could not verify the Murty–Vatwani attribution (source not
accessible), including the "p. 646" reference and the description "Möbius-twisted equidistribution at level
x^ε". **Unverified.**

For Theorem A′ I know of no prior statement with R(ν) for all ν < 1 together with Hooley's condition at level
x^{o(1)} and a_p = 0. Ford's Theorem 1 sequences differ: they have one fixed ν but a larger level. I did not run a
literature search beyond Ford and Tao, so I make no claim of novelty either way.

3.4 **[A]** ("Hooley's twisted cancellation below level 4/15 does not force primes", hexagonmath.org). No search
found it. Its title claims that a level below x^{4/15} does not force primes. The note does not say which
hypotheses [A] assumes. If [A] assumed R(ν) for every ν < 1, it would contradict Proposition B. If it assumes
R(ν) for one ν (Ford's regime), it is consistent. The note should state which, or drop the citation.
**Gap; cannot be verified with available resources.**

## 4. Parameters

- A′: j₀ must give V(y₂)/V(y₁) ≥ 2, y₂ ≥ 2, σ ≥ σ₀ in Lemma 2, and a prime in (y₂, y₁]. These are all satisfied for
  large j. The admissible set is non-empty.
- Proposition B: s ≥ max(s₀, 2) (y ≤ D^{1/2}), u = s/α, η′ → 0 before x → ∞, then u → ∞. Consistent, given α < 1
  (2.6).
- **§6.3: "pushed toward x^{c log log log x/log log x} using the stronger fundamental-lemma error."** With
  log y₂ ≈ c(log x)(log log log x)/(log log x) and error e^{−σ log σ}, one gets σ log σ ≈ (log log x)/(2c). The
  saving is then (log x)^{−1/(2c)}, a fixed power. The same happens in Lemma 2(c) for R(ν), with
  (log x)^{−ε/(2c)}. So a construction at that level with fixed c does **not** satisfy R(ν) as defined (every B)
  or H with x(log x)^{−B} for every B. It works only with c = c(x) → 0, i.e. at levels x^{o(log log log x/log log x)}.
  The claim is unproved and, as phrased, too strong. **Gap; medium–high confidence.**

## 5. Consistency checks I made

- Theorem A′ must fail H(x^α, o(x/log x)), or Proposition B would contradict it. Check: for primes q ∈ (y₂, y₁] of
  the top block, the inner sum is ≈ −α·Σ_{q|n} μ(n)² over R₂ \ R₁, about x·V/q. Summed over q this gives
  ≍ x(log log x)²/log x. So A′ fails H at level ≈ x^{1/(3(log log x)²)}. Consistent.
- The §2 sequence fails H at d = 2 at size x(log log x)²/log x, which is not o(x/log x). Consistent with
  Proposition B.
- Tao's Remark 4 confirms that Bombieri's parametrisation needs level 1 − ε for every ε. This is consistent with
  Proposition B requiring R(ν) for all ν, and with Ford's Theorem 1 regime being outside it.

## 6. What I checked and what I did not

**Checked:**
- §6 and §7 line by line, including every estimate of Theorem A′ and every step of Proposition B, and §6.3 against
  both;
- that §6 uses Lemma 1, Lemma 2(a)–(c), (5.1) and the block decomposition of §5 correctly;
- Ford's Hooley condition in the rendered PDF;
- Tao's axioms, §2 statement, simplex, measure and the "one-dimensional" paragraph, in the post's source text.

**Not checked:**
- §§1–5 beyond their use in §6;
- Ford's notes Theorem 3.6(b) (FL);
- Ford's claim about his Theorem 1 sequences;
- Murty–Vatwani;
- [A];
- the Lean file named in "Formalisation".

---

## Ranked summary

**Fatal** (a statement in the document is false; none of them affects Theorem A′ or the proof of Proposition B):

1. Credit paragraph after Proposition B: the equivalence "S₁ asymptotic ⟺ Σ μ1_R a_n = o(x/log x)" for x^α-rough
   R is false (a ≡ 1, α > 1/2 gives ∼ −x/log x). The defect is already in Tao's sentence. Quote it corrected or
   not at all. High confidence.
2. §7.1: "the condition restates S₁(x) ∼ x". If revision 2's condition was plain cancellation, it restates
   S₁(x) = o(x), the opposite. Medium confidence, since revision 2 was not seen.

**Gap:**

3. §6.3 "has to reach moduli of size x^α" and "Below x^{o(1)} it is invisible": not proved. A′ reaches only
   x^{1/(6(log log x)²)}, and the note itself says the window is open.
4. §6.3 twin paragraph: the "yes"/"no" rows are transferred to a_n = Λ(n−2) (unbounded, g ≠ 1/d) without proof.
   The Murty–Vatwani identification is unverified.
5. Ford p. 4's remark (Theorem 1 sequences satisfy Hooley for α < 1 − ν; the case α + ν > 1 is open) is the nearest
   prior result and is not stated. The table should include it, and the note should say that Proposition B settles
   only the all-ν, k = 1 special case of Ford's open case.
6. Proposition B Step 3: an upper sandwich by functions compactly supported in the interior of Tao's ordered
   simplex is impossible at the faces t_i = t_{i+1}. This is repairable (Tao's argument gives more, or bound from
   above via the total rough mass).
7. "Pushed toward x^{c log log log x/log log x}": with fixed c only a fixed power of log is saved, so R(ν) and H
   "for every B" fail. Unproved as phrased.
8. [A]: unverifiable. Its relation to Proposition B (single ν or all ν) must be stated, or the citation dropped.
9. Proposition B Step 2: (FL) is quoted in sifted-sum form but used in weight form (|λ^±_e| ≤ 1,
   V⁺ − V⁻ ≪ Ve^{−s}). WLOG α < 1 is needed and not stated.

**Expository:**

10. §6 parenthetical: Ford's printed condition visibly has absolute values around the inner sum (checked in the PDF).
11. Hooley step: small blocks reach 2√x, not √x. The conclusion is unchanged.
12. Window constant: x^{1/(log log x)²} vs the theorem's x^{1/(6(log log x)²)}.
13. Step 1 / I_r(u): state the ordered simplex, the sum over p_1 < … < p_r, and the measure dt_1⋯dt_{r−1}/(t_1⋯t_r).
14. "By the computation in 6.1" for a ≡ 1 at level x^α (that computation was for d ≤ x^{o(1)}; it extends for α < 1).
15. H defined with "≤ η" but used with "≪_B". "Σa_n ∼ x" is redundant in Proposition B. The d = 2 value "≈ −β(6/π²)x/3"
    ignores the block dependence of β. The (iv) error term omits V₁.

Theorem A′: correct as stated. Proposition B: correct in substance, with gaps 6 and 9 to be written out.
