# A37: Can the λ-term be made negligible at level ≈ x^{0.5525}?

Date: 2026-12-11. Agent: Claude (subagent), directed by the parent session for Reichardt. Context read:
`research/paper-pintz-maynard/main.tex` (Prop. `prop:crit`, Step 3; the remark on Polymath product weights in the
proof of Theorem B), `literature-rounds/2026-12-11/A36` (whole), `A31` (§0–1). This file is the only file written
in the repository.

**Status of this file.** A literature-scouting report by an AI agent. No human specialist has read it, and **no
proof was checked**.
- **Q** marks a quotation or close paraphrase of a stated result, with its location.
- **INF** marks my own inference. An inference is not a result.
- Nothing here is "read" in the sense of rule 11. The full texts were converted with `pdftotext` and the cited
  passages read. The proofs were not read.

---

## 0. Verdict

**(c) Beyond current methods.** This is not a matter of constants. The target fails on two independent counts.
Each is a recognised open problem, already for the primes.

**Restating the target.** Put m = n + r. The λ-term is
Σ_q c_q Σ_{m ≡ a_q (q)} λ(m). Here q = ∏_i [d_i, e_i], and a_q mod q is the CRT class with a_q ≡ r − h_i mod every
prime p | [d_i, e_i]. So a_q is a root mod q of P(m) = ∏_i (m − (r − h_i)).

That is **exactly Zhang's residue structure** ("a_q roots of a polynomial P", [Pol8a, p. 3]). So (Λ-term) is a
Zhang/MPZ-type estimate for λ:
- at level x^{0.5525};
- signed, with the product-Selberg coefficients c_q;
- with **non-smooth** moduli.

**Obstruction O1: residues.** Every method that reaches levels ≥ 0.53 for non-smooth moduli uses Kloosterman-sum
bounds from spectral theory (Deshouillers–Iwaniec). That includes BFI 4/7, Maynard 3/5, Grimmelt–Teräväinen 3/5 for
μ, Lichtman, and Pascadi 5/8. These methods need **one fixed integer residue a** for all moduli.

Maynard says this is "the key reason that these works were not applicable to the work of Goldston–Pintz–Yıldırım"
([May3, p. 2], Q). The methods that are uniform in CRT/polynomial-root residues use Weil/Deligne bounds instead.
Their reach is:
- Pol8a: 1/2 + 7/300 ≈ 0.5233 with Deligne, 1/2 + 1/84 ≈ 0.512 with Weil alone;
- Stadlmann: 1/2 + 1/40 = 0.525 (abstract only);
- Maynard III: 1/2 + δ with δ < 1/1000.

All of these are below 0.5525, and all are stated for Λ only.

**Obstruction O2: factorability.** The coefficients c_q come from Selberg/GPY-type weights μ(d)F(log d/log x).
- "Standard sieve weights are not well-factorable (and so not triply well factorable)" ([May2, p. 3], Q).
- The spectral results above need well-factorable or triply well-factorable c_q.
- The Weil/Deligne results need smooth or densely divisible moduli. Imposing that on the Maynard sieve is the
  truncation that caps M_4 below 2 (A36 §3.2a).

**Smaller targets fail too (INF).** Even level 1/2 + η, for every η > 0, with coherent residues and these general
moduli, would be new. The 0.5525 target would exceed the best known coherent-residue level for the primes, which is
proved only for smooth moduli, by a factor of more than 2 in the excess over 1/2 (0.0525 against 0.025).

**Key obstacle in one sentence.** The modulus q = ∏[d_i, e_i] carries a different fixed residue r − h_i on each
coprime factor. That makes the residue mod q depend on how q factors, and the only known way past x^{1/2} with
non-smooth moduli (spectral Kloosterman bounds) needs a single fixed residue.

---

## 1. Sources opened

| Source | What was read |
|---|---|
| Grimmelt–Teräväinen, *The exceptional set in Goldbach's problem with almost twin primes*, arXiv:2207.08805 [GT] | §1.1 (Thm 1.3 and the remark after it), Defs 3.4, 3.5, Def 4.1 with the preceding paragraph and Remark 4.2, §9 opening (Prop 9.1, Lemmas 9.2, 9.3, start of the proof of Prop 9.1). |
| Maynard, *Primes in APs to large moduli II*, arXiv:2006.07088 [May2] | Thm 1.1 and the two paragraphs after it (pp. 2–3). |
| Maynard, *… III: uniform residue classes*, arXiv:2006.08250 [May3] | §1 (pp. 1–4: the discussion of residues, Thms 1.1–1.3, Cor 1.4), §2 outline, first display. |
| Polymath, *New equidistribution estimates of Zhang type*, arXiv:1402.0811 [Pol8a] | Thm 1.1 and pp. 3–4 (Zhang's version; the BFI fixed-residue remark), Thm 2.4, Def. of dense divisibility (§2), p. 40 (smooth moduli as "essentially well-factorable"). |
| Pascadi, *On the exponents of distribution of primes and smooth numbers*, arXiv:2505.00653v2 [Pas] | Abstract, Thm 1.3, Thm 1.5, the remark on large residues (§2), the paragraph on linear-sieve weights (§2.3). |
| Lichtman, arXiv:2109.02851 | Abstract only. |
| Z. Yang, arXiv:2608.13299 (Sept 2026, unrefereed) | Abstract only: fixed-residue, well-factorable, primes. |
| A36 (this round) | For Pol8b Thm 3.12(i), Thm 3.10, §4.3, M_{4,ε} data, Granville–Shao, Maynard I, Lichtman 2309.08522. |
| Web searches (two): Maynard–Tao sieve with well-factorable weights; μ/λ with polynomial-root residues beyond 1/2 | Nothing beyond the above. This is a negative search, not a proof of absence. |

**Not opened:**
- Drappeau, *Théorèmes de type Fouvry–Iwaniec pour les entiers friables* (Compositio 2015), known here only via
  [Pas §1];
- Drappeau, *Sums of Kloosterman sums in arithmetic progressions, and the error term in the dispersion method*
  (PLMS 2017);
- Fouvry's Titchmarsh-divisor papers;
- BFI I–III;
- Stadlmann (abstract only, via A36).

---

## 2. Question 1: the fixed-residue results for μ, exactly

### 2.1 Grimmelt–Teräväinen, Theorem 1.3 (Q, [GT, §1.1])

**Statement.**
- Let k ≥ 1, a ∈ ℤ∖{0}, A ≥ 1, ε > 0 be **fixed**, with ε sufficiently small.
- Let N ≥ 2 and P ≤ N^ε.
- Let |λ_d| ≤ τ_k(d) be any triply well-factorable sequence.

Then

  |Σ_{d ≤ N^{3/5−ε}, d⁻ > P, (d,a)=1} λ_d (Σ_{n≤N, n≡a (d)} μ(n) − (1/φ(d)) Σ_{n≤N} μ(n))|
   ≤ C_ε · min{ C_A N(log N)^{−A}, N P^{−1/200} },

where d⁻ is the least prime factor of d.

**The four features asked about.**
- **Triply well-factorable** (Def. 3.5, Q): λ is defined on [D], |λ_d| ≤ τ_k(d), and for **every** R, S, T ≥ 1
  with RST = D there are |α|, |β|, |γ| ≤ τ_k supported on [1, R], [1, S], [1, T] with λ = α⋆β⋆γ. Well-factorable
  (Def. 3.4) is the same with two factors.
- **Residue.** One integer a ≠ 0, the same for every modulus d, fixed (the constants depend on a). Only (d, a) = 1
  is required.
- **Form.** A signed, weighted sum: no absolute values, no sup over residues.
- **Saving.** Arbitrary (log N)^{−A}, ineffective (Siegel). Alternatively, N P^{−1/200} when the moduli are
  P-rough.

**Proof route (Q, §9).**
- Prop 9.1 is the same estimate with u_P (characters of conductor > P removed).
- The proof is "Heath-Brown's identity as in [May2, proof of Thm 1.1]" plus Lemmas 9.2 and 9.3.
- Lemma 9.2 uses triple well-factorability with Q = R·Q₁·Q₂, R = N X^{−ε}, Q₁ = Q X^{−2/5+ε}, Q₂ = N^{−1}X^{2/5}.
  The split is chosen as a function of the Type II length N, which is why **every** split RST must be available.

**GT on factorability of sieves (Q, §4, before Def. 4.1).** "While the aforementioned linear sieve is suitable for
sieving for rough numbers and enjoys good factorisation properties, … if one sieves for numbers with few prime
factors … one can no longer expect well-factorable behaviour." Their Def. 4.1 therefore allows only partially
factorable sieves, and only at level N^{1/2−ε}.

### 2.2 The same framework for Λ, and its successors (all fixed a)

- **[May2, Thm 1.1] (Q).** Λ, triply well-factorable, Q ≤ x^{3/5−ε}, a ∈ ℤ fixed.
  - "Standard sieve weights are not well-factorable." Iwaniec's factorable variant of the upper-bound β-sieve is a
    combination of well-factorable sequences for β ≥ 1, and of triply well-factorable ones for β ≥ 2.
- **[Pas, Thm 1.3] (Q).** Λ, a ∈ ℤ∖{0} fixed:
  - (i) level x^{5/8−ε} with triply well-factorable weights;
  - (ii) x^{3/5−ε} with the well-factorable linear-sieve weights.
  - Pascadi's remark (Q, §2): residues up to a ≪ x^{1+ε} are possible at some cost (Ramanujan–Petersson at primes
    dividing a). That is still **one integer a for all q**.
- **Drappeau / Fouvry–Tenenbaum (Q, via [Pas §1]).** Smooth (friable) numbers at level 3/5, later 5/8, with
  absolute values. Here the flexibility comes from factorisations of **n**, which friable n have. μ has no such
  support, so INF: this does not transfer.
- **[May1] (via A36).** Absolute values, fixed a, moduli with a convenient factor, up to x^{11/21}. The proof uses a
  Buchstab decomposition specific to primes.
- **Granville–Shao Thm 1.8 (via A36).** μ and λ, all moduli, level 20/39 ≈ 0.513, fixed a, saving only
  (log x)^{1−ε}.

**Why fixed a (Q, [May3, p. 2]).** "Any method exploiting bounds for sums of Kloosterman sums via the spectral
theory of automorphic forms necessarily introduces a dependence on the residue class appearing, and this
essentially restricts one to only considering the same residue class a ≪ x^ε for all moduli q."

[Pol8a, p. 3] says the same about BFI/Fouvry–Iwaniec (level up to 1/2 + 1/14 "with the restriction that the residue
classes a_p are obtained by reduction modulo p of a fixed integer a").

---

## 3. Question 2: can (Λ-term) be reduced to a single fixed residue?

### 3.1 The residue structure

After expanding the square and putting m = n + r, a term (d, e) has q_i = [d_i, e_i], pairwise coprime (otherwise
the term vanishes), q = W∏q_i. The condition is m ≡ a_i (mod q_i) with a_i = r − h_i ∈ {4, 2, −2, −4}.

- By CRT, a_q = Σ_i a_i (q/q_i) \overline{(q/q_i)}^{(q_i)} mod q.
- This depends on how q splits into q_i, and the split varies with (d, e).
- A given prime p carries residue 4 in one term and −2 in another.

### 3.2 Attempts at a fixed residue, and where each fails (INF)

**(a) Fix all but one coordinate.** Write the λ-term as Σ_{q₁} c_{q₁} Σ_{m ≡ 4 (q₁)} λ(m)·B(m). Here B(m) collects
the other coordinates' sieve weights, a divisor-type function of m.
- The q₁-sum then has a fixed residue.
- But λ·B is not μ or λ. The q₁-modulus is ≤ x^{0.28}, below 1/2, so the level problem moves into B, whose moduli
  carry the remaining x^{0.27}.
- Bounding B's sum with absolute values brings back BV over the product modulus, which is stuck at 1/2.

**(b) Change variable.** Put m − a₁ = q₁k. The second condition becomes q₁k ≡ a₂ − a₁ (mod q₂), so a fixed
numerator a₂ − a₁ = 2 appears.
- But then k ≡ 2·\bar{q₁} (mod q₂), which depends on q₁.
- And λ(q₁k + a₁) is no longer a multiplicative sequence in k.

**(c) Reciprocity in the dispersion phase.** After Cauchy–Schwarz and completion, the phase is e(h a_q \bar n / q)
([May3 §2] displays exactly this with a_{q,r}).
- It splits as ∏_i e(h a_i \overline{n(q/q_i)}/q_i).
- Applying reciprocity to one factor gives a modulus n·q₁ whose residue is again a CRT mixture (−a₂ mod n,
  a₁ − a₂ mod q₁).
- The dependence moves; it does not go away. Kuznetsov (Deshouillers–Iwaniec) needs a numerator independent of the
  modulus being averaged.

**(d) Concentrate the excess level in one coordinate.** If only coordinate i₀ had modulus beyond x^{η}, the other
coordinates would form a small modulus q′ and the residue mod q_{i₀} would be fixed.
- Then one could hope for GT applied to μ twisted by 1_{m ≡ b (q′)}.
- But the terms with q > x^{1/2} fill the region Σ(t_i + s_i) > 1 of the enlarged simplex, which involves all
  coordinates.
- Forcing them into one coordinate makes F essentially one-dimensional and destroys the gain M_{4,ε} > 2. That gain
  is the whole point.

**(e) Put λ at a position in H** (as in Theorem B). The residue there is 0 and pulls out by complete
multiplicativity. The other coordinates keep residues h_j − h_i, so the mixture remains.

### 3.3 Known techniques for "several fixed residues on coprime factors"

**Uniform-residue methods** (Weil/Deligne, no spectral theory) cover exactly this structure:
- **[Pol8a, Thm 1.1] (Q).** Uniform over an arbitrary assignment p ↦ a_p, with a_q the CRT lift. Moduli must be
  x^δ-smooth (or densely divisible). Level 1/2 + 7/300. Λ only.
- **Zhang's original version (Q, [Pol8a, p. 3]).** a_q are roots of P(n) = ∏(n + h_j − h_i). This is our case.
- **Mixtures over coordinate assignments.** These are handled by averaging over the lifts mod P_I ([Pol8b §4.3],
  read in A36).
- **[May3, Thm 1.2] (Q).** q = q₁q₂q₃, residue mod q₁q₂ independent of q₃, otherwise uniform. Level x^{1/2+δ} with
  δ < 1/1000, and the moduli need factors in prescribed ranges (x^{40δ} < Q₂ < x^{1/20−7δ}, …).
  - INF: our residues fit this pattern if q₃ is taken inside one coordinate.
  - But the level is useless here: ε ≈ 0.002, and M_{4,ε} stays near 1.85 (A36 table).
  - And moduli that are products of a few large primes ~x^{0.14} have no factor in the required ranges.

**Titchmarsh-type divisor problems.**
- With **one** shift, Σ μ(n)τ(n − a): INF, it follows from BV for μ via the divisor-switching hyperbola argument;
  no source opened.
- The power-saving Λ-versions (Fouvry, BFI, Drappeau 2017) use the fixed shift, i.e. a fixed residue; not opened.
- With **two or more shifts**, Σ_m μ(m) ∏_i τ_{≤D_i}(m − a_i) with ∏D_i > x^{1/2}: I found **no result**, for μ or
  for Λ. This multi-shift truncated-divisor correlation is exactly the shape of (Λ-term).

**Answer to Q2: no.** (Λ-term) does not reduce to sums Σ γ_q(Σ_{m≡a(q)} μ(m) − …) with a single fixed a. It is
inherently a coherent-residue (Zhang-type) sum. The known techniques for coherent residues stop at 0.525 for smooth
moduli and at 0.501 for factorable ones, and are stated only for Λ.

---

## 4. Question 3: are the weights well-factorable?

**One factor (Q + INF).**
- λ_F(m) = Σ_{d|m} μ(d)F(log d/log x), with F smooth on [0, θ_i], is a Selberg/GPY-type weight.
- [May2] (Q): standard sieve weights are not well-factorable.
- INF, concretely: for a split D = RS with R, S ≤ D x^{−η}, a prime d ∈ (max(R, S), D] cannot be written as
  d₁d₂ with d₁ ≤ R, d₂ ≤ S. The coefficient μ(d)F at such primes is of size 1, so no α⋆β of those supports
  equals λ_F.
- The Mellin representation F(log d/log x) = ∫ F̂(t) d^{−(1+it)/log x} dt makes the coefficient multiplicative but
  removes the truncation, which is what the level argument needs.

**Products over coordinates (INF).**
- The coefficient of q in the λ-term is c_q = ∏_i (Σ_{[d_i,e_i]=q_i} μ(d_i)μ(e_i)F_i(d_i)G_i(e_i)). It is a
  convolution of 8 Möbius-weighted pieces, each up to x^{0.28}.
- This gives some natural splits, e.g. q ≈ (∏d_i)(∏e_i/gcd) with both halves ≤ x^{0.2763}. It does not give
  **every** split R·S·T, which is what Def. 3.5 requires and what [GT, Lemma 9.2] uses (S and T depend on the
  Type II length).
- Greedy regrouping works only if every piece is ≤ x^{η}, i.e. smooth moduli.

**Replacements in the literature.**
- **Iwaniec's factorable β-sieve** (Q, May2): an upper/lower-bound combinatorial sieve, not a square.
  - INF: Maynard's sieve needs the Selberg quadratic-form structure to produce the ratio J/I.
  - I know of no Maynard–Tao sieve with Iwaniec-factorable weights, and none turned up in the search.
  - Lichtman 2109.02851 and Pascadi improve linear-sieve levels (twin-prime **upper** bounds). This is a different
    object.
- **Polymath's densely divisible moduli** ([Pol8a] Def. 2.1; "the restriction to smooth moduli is essentially a
  well-factorable weight", Q, p. 40).
  - Inside the Maynard sieve this costs the truncation to [0, δ/(1/4 + ϖ)] per coordinate ([Pol8b Thm 3.10], via
    A36).
  - That caps the ratio at M_4^{[α]} ≤ M_4 ≤ 1.8484 < 1.9.

**Answer to Q3.** The Polymath product weights are not well-factorable, and not a bounded sum of well-factorable
pieces, in the sense the GT/Maynard theorems need. The known factorable substitutes either are not Selberg-type,
or cost the k = 4 gain.

---

## 5. Question 4: verdict, and what an adaptation would have to do

**Verdict: (c).** (Λ-term) at level 0.5525 is not known, and there is no named argument whose adaptation plausibly
reaches it. In each case below, the step that breaks is a step that breaks for Λ too.

| Step | Input | Status for (Λ-term) | Level it reaches |
|---|---|---|---|
| 1. Combinatorial decomposition | Heath-Brown identity for μ: μ = Σ_j (−1)^{j−1}C(K, j) μ_≤^{⋆j} ⋆ 1^{⋆(j−1)} | Routine (INF; GT do this for μ) | any |
| 2a. Type I/II, dispersion plus spectral (DI) | Kloosterman sums averaged over the modulus | **Breaks:** needs a_q = a fixed; ours is a CRT mixture (§3.2c) | 3/5 (GT, μ), 5/8 (Pas, Λ), but only for fixed a |
| 2b. Type I/II/III, dispersion plus Weil/Deligne | Pointwise exponential-sum bounds mod q; q must factor flexibly | Uniform in a_q ✓; **breaks:** needs smooth or densely divisible q | 0.5233 (Deligne), 0.512 (Weil), 0.525 (Stadlmann); Λ only, transfer to μ plausible (A36) |
| 2c. May3-type transference | Repeated Cauchy–Schwarz | Residue pattern fits ✓; needs a convenient factor | 0.501 |
| 3. Weights | (Triply) well-factorable c_q (for 2a) or smooth q (for 2b) | **Breaks** for Selberg weights (§4) | — |

Even granting step 2b for μ with densely divisible moduli, two things fail:
- the level 0.525 is below the needed (1 + ε*)/2 with ε* ≤ 0.105 (A36 DATA);
- the moduli restriction is incompatible with k = 4.

The excess over 1/2 needed for k = 4 is not known (A36 gives only ε* ≤ 0.105). If ε* were ≈ 0.05, level 0.525
would just suffice on paper, but the moduli obstruction remains.

**What a new theorem would have to be** (for the ledger, rule 2). A candidate named hypothesis, narrower than A36's
`hyp_BV_lambda_beyond_half`:

> **hyp_lambda_coherent(θ_λ):** for every admissible H, r ∉ H, and Polymath product weights with Σ support
> ≤ θ_λ/2 per side, Σ_{N<n≤2N} ν(n)λ(n+r) = o(Σ_n ν(n)).

Its logical position (INF):
- It is implied by EH for λ with uniform residues. The route is GEH-type, [Pol8b Prop 2.7] for Λ; the μ/λ analogue
  is unchecked.
- It is not implied by anything proved.
- It is not known to imply anything about twin primes beyond Theorem A at |d| ≤ 8.
- Proposed status: *open, ours* (a specific case of EH for λ).

**Aside (INF).** Completely multiplicative tricks (λ at a point of H, or λ(∏(n + h_i))) either leave the CRT mixture
in place or turn the problem into a Chowla-type correlation, which is harder.

---

## 6. One-line summary for KNOWLEDGE.md

The λ-term at level 0.5525 is a Zhang-type (polynomial-root, CRT-coherent residue) estimate for λ with non-smooth
Selberg moduli. Spectral methods (GT 3/5 for μ) need a fixed residue and triply well-factorable weights. Uniform
methods (Polymath 8a and successors) need smooth moduli and stop at ≤ 0.525, for Λ only. Verdict: **beyond current
methods**, and |d| ≤ 8 stays out of reach on this route.
