# A36: Can Theorem A of paper-pintz-maynard get below |d| ≤ 12?

Date: 2026-12-11. Agent: Claude (subagent), directed by the parent session for Reichardt. Context read:
`research/paper-pintz-maynard/main.tex` (lines 1–170: Theorem A, Proposition `prop:crit`, Step 3 "the λ-term is
negligible"), `literature-rounds/2026-12-11/A31`, `A35` (for format), `LITERATURE.md` (rows P8b, May1, GT).
This file is the only file written in the repository.

**Status of this file.** This is a literature-scouting report by an AI agent. No human specialist has read it and
**no proof was checked**. In what follows:
- **Q** means a quotation or close paraphrase of a stated result, with its location.
- **INF** means my own inference. It is not a result.
- **DATA** means a number from one of my scratch scripts (Appendix), with no verdict attached.
- Under rule 6 these scripts have to be copied into `paper-pintz-maynard/scripts/` before any of their numbers is
  quoted in a document. Nothing here is "read" in the sense of rule 11.

---

## 0. Answer

1. **|d| ≤ 8 is not reachable with known results, and neither is |d| ≤ 10.**
   - |d| ≤ 10 is no easier than |d| ≤ 8. Every admissible 5-tuple has diameter ≥ 12 (the paper's
     `admissible_search.py`). So any improvement on 12 needs k = 4, and k = 4 already gives 8.
2. **The prime side is not the obstruction.** With Bombieri–Vinogradov alone, Polymath's ε-enlarged simplex
   gives M_{4,0.168} > 2.00558 [Pol8b, Thm 3.13(xii′), §7.3]. Under Polymath Thm 3.12(i) (EH[ϑ] for ϑ < 1/2,
   i.e. BV, with 1+ε < 1/ϑ), this is exactly what our criterion needs on the prime side, (θ/2)·M > 1/2.
3. **The obstruction is the λ-term.** With enlarged support, its moduli q = W∏[d_i,e_i] run up to
   x^{θ(1+ε)}, beyond 1/2.
4. **The single missing input.** It is a Bombieri–Vinogradov estimate for the Liouville function (equivalently,
   for μ) at a level θ_λ > 1/2:

   > Σ_{q ≤ x^{θ_λ}} sup_{(a,q)=1} |Σ_{n≤x, n≡a (q)} λ(n)| ≪_A x (log x)^{−A}

   It has to hold with the following properties:
   - **Moduli:** general moduli. Products of the Selberg-sieve moduli [d_i,e_i]; neither smooth nor
     well-factorable.
   - **Residues:** uniform in the residue class. It suffices to have the CRT-coherent classes
     n+r ≡ r−h_i (mod p) for p | [d_i,e_i], averaged as in [Pol8b, §4.3]. A fixed residue a is not enough.
   - **Level, with BV for the primes** (DATA): θ_λ ≈ 0.553. The certified-by-computation crossing in the
     family I tried is ε ≈ 0.105, which gives θ_λ = (1+ε)/2 ≤ 0.5525.
   - **Level, if the primes also had level θ:** θ_λ = θ > 1/M_4. Here 1/M_4 ∈ [0.5410, 0.5419]
     ([Pol8b, Cor. 6.4, Table 3]).
   - **Floor:** in any variant where the λ-term sees the full support, θ_λ ≥ 1/M_4 ≥ 0.5410 is needed.
5. **What exists for μ beyond 1/2 is far from this.**
   - Grimmelt–Teräväinen, Thm 1.3: level 3/5, but for a **fixed** residue a and **triply well-factorable**
     weights.
   - Granville–Shao, Thm 1.8: level 20/39 ≈ 0.513, **fixed** a, saving only (log x)^{1−ε}.
   - Zhang/Polymath-type estimates (smooth moduli, coherent residues) are stated only for Λ. INF: the Polymath 8a
     proof very likely transfers to μ. But its level 1/2 + 7/300 (Stadlmann: 1/2 + 1/40) is below 0.541, and
     smooth moduli are incompatible with k = 4 anyway (§3.2).
   - So even a plausible but unproved "MPZ for μ" leaves Theorem A at |d| ≤ 12.

---

## 1. Sources opened

| Source | What I opened |
|---|---|
| Polymath, *Variants of the Selberg sieve, and bounded intervals containing many primes*, arXiv:1407.4897 [Pol8b] | Full text (pdftotext) of §2 (Claims 2.2, 2.4, 2.6; Thms 2.3, 2.5, 2.8; Prop. 2.7), §3 whole (Lemma 3.4, Thms 3.2, 3.5, 3.6, 3.8–3.15, Table 1), §4.3 (the MPZ case, residue averaging), §5.3 (proof of Thm 3.12) up to the J₁/J₂ split, Cor. 6.4, Table 3, §7.2–7.3, Remarks 7.3, 7.4. **Not read:** §5.4 (proof of Thm 3.14), §7.4 beyond its first lines. |
| Polymath, *New equidistribution estimates of Zhang type*, arXiv:1402.0811 [Pol8a] | Thm 1.1 and §1 intro; Lemma 3.3 (Heath-Brown identity) and the reduction (3.5)–(3.13), Lemma 3.4. Grep for "Möbius/Liouville": μ appears only as a component (μ_≤) of the HB identity for Λ. **No statement for μ.** |
| Maynard, *Primes in APs to large moduli I*, arXiv:2006.06572v2 [May1] | Abstract, §1 (Thm 1.1, Cors 1.2–1.4, Theorems A, B, C quoted from BFI/Polymath), §3.1–3.3, start of §8 (Props 8.1–8.3, Lemma 8.4). The proof uses a **Buchstab/Harman-type sieve decomposition of the primes** (§7, "numbers with 4, 5 or 6 prime factors"). |
| Maynard, *… II: well-factorable estimates*, arXiv:2006.07088 [May2] | Thm 1.1 and the paragraph after it. |
| Maynard, *… III: uniform residue classes*, arXiv:2006.08250 [May3] | Abstract, §1 (Thms 1.1–1.3, Cor 1.4, remarks), §2 outline, §8 (proof of Thm 1.2) in full, start of §9. |
| Grimmelt–Teräväinen, *The exceptional set in Goldbach's problem with almost twin primes*, arXiv:2207.08805 [GT] | §1.1 (Thm 1.3, the μ result) and Defs 3.4, 3.5. §9 (its proof) not read. |
| Granville–Shao, *Bombieri–Vinogradov for multiplicative functions, and beyond the x^{1/2}-barrier*, arXiv:1703.06865v2 (Adv. Math. 2019 per search result, not checked) [GS] | Abstract, §1 to Cor 1.1, §1.4 (Thms 1.8, 1.9 and the text on Green's result). |
| Drappeau–Granville–Shao, arXiv:1704.04831 | Abstract and first page only. |
| Lichtman, arXiv:2211.09641 and arXiv:2309.08522 | Abstract and Thm 1.1 of the first; Thm 1.7 of the second. Both are for **primes**, fixed a. |
| Stadlmann, arXiv:2309.00425v3 | **Abstract only** (arXiv API). |
| Pintz, arXiv:1004.1065 [Pin] | §2: (2.1), (2.2), Theorems 5–8′. |
| Web search (two queries) for an MPZ/Zhang-type or BV-beyond-1/2 theorem for μ or λ with uniform residues | Nothing found beyond the above. A negative search, not a proof of absence. |

Not opened: Green, *A note on multiplicative functions on progressions to large moduli* (known only through GS §1.4),
BFI I–III, Fouvry–Radziwiłł, Drappeau's papers, Mangerel (μ², not μ).

---

## 2. Question 1: Polymath 8b's variants, their hypotheses and the numbers for k = 3, 4

Normalisation (Q, [Pol8b, (16), (22)]): λ_F(n) = Σ_{d|n} μ(d) F(log_x d), and S(F) is the right end of supp F.
Polymath's criterion for DHL[k, m+1] is Σβ_i/α > m (Lemma 3.4). Our criterion
Σ_n w(n)(Σ_i 1_P(n+h_i) − ½ − ½λ(n+r)) > 0 is the case **m = ½** of the same bookkeeping, plus the λ-term. So
Polymath's "M > 2m/ϑ" becomes our "M > 1/θ". That matches the paper's Prop. `prop:crit`.

### 2.1 The variants

| Polymath theorem | Support of F | Hypothesis on primes | Non-prime sum Σν | Criterion |
|---|---|---|---|---|
| 3.8 (standard simplex, = Maynard) | R_k | EH[ϑ] (ϑ<½: BV, Thm 2.3) | Thm 3.6(i), trivial (total support < 1) | M_k > 2m/ϑ |
| 3.10 (truncated simplex) | R_k ∩ [0, δ/(¼+ϖ)]^k | MPZ[ϖ,δ] (smooth moduli, coherent residues) | trivial | M_k^{[δ/(¼+ϖ)]} > m/(¼+ϖ) |
| 3.12(i) (ε-enlarged) | (1+ε)R_k, J over (1−ε)R_{k−1} | **EH[ϑ] and 1+ε < 1/ϑ** | trivial: total support (1+ε)ϑ < 1 (Q, §5.3) | M_{k,ε} > 2m/ϑ |
| 3.12(ii) (ε-enlarged) | same | GEH[ϑ], ε < 1/(k−1) | Thm 3.6(ii) (GEH, one coordinate unrestricted) | M_{k,ε} > 2m/ϑ |
| 3.14 (beyond ε; vanishing marginals (35)) | (k/(k−1))R_k | GEH[ϑ], ε < 1/(k−1) | Thm 3.6(ii) | Σ J_{i,1−ε}/I > 2m/ϑ |

- **Q, Pol8b p.15:** "there is also a version corresponding to part (i), but we will not give it here". So a
  BV/EH version of Thm 3.14 is asserted but not stated.
- **How 3.12(i) handles the prime sums (Q, §5.3).** The sum Σν(n)θ(n+h_k) is only needed as a **lower bound**.
  With ν ≥ (Σ_{J₁} + 2Σ_{J₂})·Σ_{J₁}, every surviving product has (k−1)-coordinate support < ϑ, so EH[ϑ] (BV)
  suffices. This is why the prime side never needs moduli beyond ϑ, even though F lives on (1+ε)R_k.

### 2.2 Numbers

All are Q from [Pol8b] unless marked DATA.

| Quantity | Value | Source |
|---|---|---|
| M_4 upper bound | ≤ (4/3) log 4 = 1.84839… | Cor. 6.4 (DATA recomputed: 1.84839) |
| M_4 lower bound | ≥ 1.84540 | Table 3 |
| M_3 | 1.64644 ≤ M_3 ≤ 1.64792 | Table 3 |
| M_{4,0.168} | > 2.00558, F = (1 − 0.784 s)·1_{s ≤ 1.168}, s = Σt_i | Thm 3.13(xii′), §7.3; **DATA**: recomputed exactly, I = 0.00728001347, J = 0.00365016067, 4J/I = 2.0055790721 |
| M_{4,5/21} | ≥ 2.05411 (cubic symmetric polynomial) | Remark 7.4 |
| M_{3,ε} | best found 1.91726 at ε = 56/113 | Remark 7.4 |
| M_{4,ε} versus ε, family Σ a_{bc}(1+ε−P₁)^b P₂^c, deg ≤ 3 | ε = 0: 1.84353; 0.05: 1.93048; 0.10: 1.99498; 0.11: 2.00456; 0.12: 2.01305; 0.14: 2.02700; 0.168: 2.04053; 5/21: 2.05282 | **DATA** (`m4eps_p2.py`) |
| same family, deg ≤ 5 | ε = 0: 1.84395; 0.09: 1.98493; 0.10: 1.99588; **0.105: 2.00097** | **DATA** |

Consistency checks on the DATA:
- At ε = 0 my family gives 1.84395 ≤ 1.84540 (Table 3).
- At ε = 5/21 it gives 2.05282 ≤ 2.05411 (Remark 7.4).
- Both lie below the published values, as they must, since my family is smaller.
- The crossing of 2 lies at some ε* ≤ 0.105 for the true M_{4,ε}. The best I can exhibit is 0.105.

### 2.3 Is the enlargement usable in our criterion?

**Prime side: yes, with BV alone (INF, a direct reading of Thm 3.12(i)).**
- Our criterion needs M_{4,ε} > 1/ϑ for some ϑ < ½ with 1 + ε < 1/ϑ.
- M_{4,0.168} > 2.00558 gives this with ϑ > 1/2.00558 = 0.4986, and 1.168 < 2.
- The non-prime sum Σw is trivial: total support (1+ε)ϑ ≈ 0.584 < 1.
- The prime sums S₂ need only a lower bound. The paper's prime sums enter with a positive sign, so Polymath's
  J₁/J₂ trick applies verbatim.
- So for H = {0,2,6,8}, k = 4 needs no new input on the primes.

**λ-term: no.**
- Expanding w = (Σλ_d)² gives Σ_{d,e} λ_dλ_e Σ_{n ≡ ·(W∏[d_i,e_i])} λ(n+r).
- With F on (1+ε)(ϑ/2)R_4, the moduli reach x^{(1+ε)ϑ} = x^{0.584} at ε = 0.168, ϑ → ½.
- The λ-term enters the criterion as −½Σ w λ(n+r). Its size must be o(Σw), so it needs **cancellation**; a
  lower bound does not help. The J₁/J₂ lower-bound trick therefore has no counterpart.
- (Coincidence noted, not interpreted: 0.584 also appears among Pintz's ϑ values, C₂(0.584), C₅(0.584).)

**Is there a vanishing-marginal analogue for the λ-term? No (INF).**
- Polymath's (35) makes the **prime** sums computable when the other k−1 coordinates have large support. It is
  used together with GEH for the non-prime sum, where one coordinate i₀ is absorbed into a Dirichlet convolution
  α⋆β.
- In the λ-term there is no prime factor to absorb a coordinate. λ(n+r) sits at a new shift r ∉ H.
- The function n ↦ λ(n+r)·λ_{F_{i₀}}(n+h_{i₀})² is not a Dirichlet convolution in one variable, so GEH-type
  inputs do not apply. The λ-term sees all k coordinates, exactly like Σw, but needs cancellation where Σw needs
  only a main term.

**The cheapest substitute, a Cauchy–Schwarz split, fails (DATA).**
- Write w = (a+b)², with a from F|_{R_4} and b from F|_{(1+ε)R_4 \ R_4}.
- Treat Σa²λ by BV and bound the rest trivially: |Σ(2ab+b²)λ| ≤ 2√(I₁I₂) + I₂.
- The criterion at ϑ = ½ becomes 4J/(I + 2√(I₁I₂) + I₂) > 2.
- With f piecewise polynomial (deg ≤ 2 on each of [0,1] and (1, 1+ε]), the maximum decreases monotonically in ε:
  1.8199 (ε = 0.005), 1.8156 (0.1), 1.8001 (0.168), 1.7571 (0.25) (`split2.py`).
- The √ term costs more than the enlargement gains. Not a proof that no split works, but the obvious one does not.

**k = 3** (H = {0,2,6}, r = 4, would give |d| ≤ 6):
- M_{3,ε} ≤ 2 in every computation Polymath reports (best 1.91726), and M_3 ≤ 1.648.
- So k = 3 needs prime level ϑ > 1/1.91726 = 0.5216 in the EH sense, which is unknown.
- It also needs λ level ≈ 0.5216·(1 + 56/113) ≈ 0.78 (INF arithmetic). Out of reach.

---

## 3. Question 2: BV beyond ½ for μ or λ, what is actually proved

### 3.1 Proved statements for μ or λ (all with a **fixed** residue class)

- **[GT, Thm 1.3] (Q).** Let k ≥ 1, a ∈ ℤ∖{0}, A ≥ 1, ε > 0 be fixed, N ≥ 2, P ≤ N^ε, and |λ_d| ≤ τ_k(d)
  triply well-factorable. Then
  |Σ_{d ≤ N^{3/5−ε}, d⁻>P, (d,a)=1} λ_d (Σ_{n≤N, n≡a(d)} μ(n) − (1/φ(d))Σ_{n≤N} μ(n))| ≤ C_ε min{C_A N(log N)^{−A}, N P^{−1/200}}.
  - "Extends [Maynard II, Thm 1.1] by replacing Λ by μ."
  - These are signed, weighted sums (no absolute values). The residue a is the same for all d.
  - The weights must be triply well-factorable (Def. 3.5: for every R S T = D, λ = α⋆β⋆γ with supports of those
    sizes).
- **[GS, Thm 1.8] (Q).** For f multiplicative with |Λ_f| ≤ Λ (class C, contains λ and μ), satisfying the 1-Siegel–
  Walfisz criterion, and for 1 ≤ |a| ≪ Q ≤ x^{20/39−δ}:
  Σ_{q∼Q, (a,q)=1} |Δ(f, x; q, a)| ≪ x/(log x)^{1−ε}.
  - Fixed a, absolute values, all moduli.
  - Saving only (log x)^{1−ε}. GS Prop. 1.4 shows this is essentially optimal for the class C, although for λ
    itself better is expected.
  - GS attribute the method to Green (prime moduli, x^{20/39−ε}, saving (log x)²/log log x). Secondhand.
- **[DGS 1704.04831] (Q, abstract).** Level x^{3/5−ε} for **smooth-supported** multiplicative functions, fixed
  a₁a₂⁻¹. This does not cover μ or λ.

### 3.2 Statements only for Λ

**(a) Zhang/Polymath, smooth or densely divisible moduli, coherent residues.**
- [Pol8a, Thm 1.1] (Q): level 1/2 + 7/300 for Λ, x^δ-smooth squarefree q. Uniform in coherent residues
  a_q ≡ a_p (p | q).
- Stadlmann (Q, abstract): 1/2 + 1/40 for smooth moduli. [Pol8b] Thm 2.5 (Q): MPZ[ϖ,δ] for 600ϖ + 180δ < 7.
- Does the Pol8a proof apply verbatim to μ? **INF: very probably yes, but it is not stated anywhere I found.**
  - The proof (Q, Lemma 3.3 and (3.13)) reduces everything via the Heath-Brown identity to convolutions
    α₁⋆…⋆α_{2j}, each α_i of the form ψ_N μ_≤, ψ_N or ψ′_N.
  - It uses the Siegel–Walfisz property of μ_≤ for the components (Q, Lemma 3.4(iii)).
  - The HB identity for μ, μ = Σ_{j=1}^K (−1)^{j−1} C(K,j) μ_≤^{⋆j} ⋆ 1^{⋆(j−1)} on [x,2x], derives the same
    way and produces a subset of the same component types.
  - The main term of μ in a reduced class is negligible by Siegel–Walfisz. λ follows from μ via
    λ = μ ⋆ 1_{squares}.
  - This would make "MPZ for μ/λ" at level ½ + 7/300 (or ½ + 1/40) a plausible and routine claim. It is still a
    claim, not a citation (rule 11).
- **Why it does not help k = 4 (INF).** Applying MPZ inside the Maynard sieve needs smooth moduli. Polymath gets
  them by forcing every coordinate below δ/(¼+ϖ) (Thm 3.10; [Pol8b, (25)]). With δ < 7/180, that is ≲ 0.15 per
  coordinate. In any case M_k^{[α]} ≤ M_4 ≤ 1.8484 < 1/(½ + 2ϖ):
  - 1.9108 for ϖ = 7/600 (DATA arithmetic);
  - 1.9048 for ϖ = 1/80 (DATA arithmetic).
- So MPZ-type inputs, for the primes **or** for λ, cannot give k = 4.

**(b) Well-factorable weights, fixed residue.**
- BFI Thm 10, as quoted in [May1, Theorem B]: level 4/7, Λ.
- [May2, Thm 1.1] (Q): level 3/5, Λ, triply well-factorable λ_q, fixed a.
- Lichtman [2309.08522, Thm 1.7] (Q): level (5−4θ)/(8−6θ) − ε for |a| < x^ε, with θ the Selberg-eigenvalue
  exponent. That is ≈ 0.621 at θ = 7/64 (INF arithmetic).
- Lichtman [2211.09641] (Q, abstract): x^{17/32} for quadrilinear forms, fixed a.
- [May1, Thm 1.1/Cor 1.4] (Q): absolute values, fixed a, moduli with a convenient factor, up to x^{11/21}.
- The proof of May1 decomposes the primes by Buchstab/Harman. INF: that step does not transfer to μ without
  change. GT needed extra work for μ even in the May2 setting (their remark after Thm 1.3).

**(c) Uniform residues beyond ½.**
- [May3, Thm 1.2] (Q): Λ, q = q₁q₂q₃ with Q₁Q₂Q₃ = x^{1/2+δ}, **δ < 1/1000**, and constraints on Q₂, Q₃. The residue
  a mod q₁q₂ must not depend on q₃.
- Its proof (Q, §8) is entirely via the Heath-Brown identity, with no sieve positivity. So INF: it plausibly
  transfers to μ.
- But level ½ + 1/1000 is useless here.
- [May3, Thm 1.3] is for a **minorant** of the primes, a notion with no analogue for a sign-changing λ.

### 3.3 Why the known μ results do not fit the λ-term (INF)

The λ-term is Σ_q c_q Σ_{n ≡ a_q (q)} λ(n+r) with c_q = Σ_{W∏[d_i,e_i]=q} λ_dλ_e. Mod p | [d_i,e_i], the residue is
a_q ≡ r − h_i.

1. **The residue is not fixed.** No single integer a satisfies a ≡ r−h_i (mod [d_i,e_i]) for all i once k ≥ 2.
   So GT, GS, May1, May2 and Lichtman (all fixed-a, because Kloosterman/spectral inputs need it, cf. [May3 §1]) do
   not apply.
2. **The weights are not well-factorable.** c_q comes from multidimensional Selberg weights. I know of no result
   that they are (triply) well-factorable, and in general Selberg-sieve weights are not (May1 makes the contrast
   for Theorem B).
3. **Smoothness:** see §3.2(a).

---

## 4. Question 3: what |d| is reachable

| Inputs | Best |d| from this method | Reason |
|---|---|---|
| (a) Known results only (BV for primes, BV for λ at ½) | **12** (Theorem A as published) | k = 4 needs λ beyond ½ (§2.3); no fitting μ/λ result (§3.3) |
| (a′) Known results, plus Polymath enlargement on the prime side | 12 | Prime side fine (M_{4,0.168} > 2.0056 > 2); λ-term needs level ≈ 0.55 |
| (b) Plausible "MPZ for μ/λ" (smooth moduli, coherent residues, level ½+2ϖ, ϖ ≤ 1/80) | **12** | ½ + 2ϖ ≤ 0.525 < 0.5410 ≤ 1/M_4; and the smoothness truncation is fatal for k = 4 (§3.2a) |
| (c) "EH-type BV for λ, uniform residues, general moduli" at level θ_λ, with BV for primes | 8 iff θ_λ > (1+ε*)/2, ε* ≤ 0.105 (DATA: θ_λ ≈ 0.5525 suffices) | Thm 3.12(i) on the prime side, λ-term at full support |
| (d) Same, if primes **and** λ have level θ | 8 iff θ > 1/M_4, i.e. θ ≥ 0.5419 suffices, θ ≤ 0.5410 fails | simplex, [Pol8b, Table 3, Cor 6.4]; improves Pintz's C₃(0.554) = 8 [Pin, Thm 7] slightly |
| |d| ≤ 10 | same as 8 | no admissible 5-tuple of diameter < 12; k = 4 gives 8 directly |
| k = 3, |d| ≤ 6 | needs prime level > 0.5216 (EH-type) and λ level ≈ 0.78 | [Pol8b, Remark 7.4] |

Arithmetic used (DATA, `m4eps.py`): 1/1.84540 = 0.54189; 1/1.84840 = 0.54101; ½ + 2·7/600 = 0.52333 (1/θ = 1.91083);
½ + 2/80 = 0.525 (1/θ = 1.90476). Neither MPZ level reaches 0.541.

---

## 5. The missing input, stated precisely

> **hyp_BV_lambda_beyond_half(θ_λ).** For every A > 0:
> Σ_{q ≤ x^{θ_λ}} τ(q)^{O(1)} sup_{(a,q)=1} |Σ_{x<n≤2x, n≡a (mod q)} λ(n)| ≪_A x(log x)^{−A},
> with θ_λ ≥ 0.5525 (with BV for primes, via Pol8b Thm 3.12(i) and ε = 0.105), or θ_λ = θ_P > 1/M_4 (0.5419 suffices)
> if the primes also have EH-level θ_P.

A weaker form suffices: the sup over the CRT-coherent family a_q ≡ r − h_i (mod p | [d_i,e_i]), averaged as in
[Pol8b §4.3], or even a signed sum with the specific Selberg coefficients c_q. But each weaker form still needs
**non-smooth moduli beyond x^{0.541} with non-fixed residues**. No such statement is known for μ or λ, and none is
known for Λ either. For Λ, at any level above ½ for general moduli, this is the open problem of going beyond
Bombieri–Vinogradov with uniform residues.

**Logical position (INF).** The hypothesis is implied by GEH[θ_λ]: [Pol8b, Prop 2.7] for Λ, and the same
Vaughan-identity sketch for μ. It is a standard-conjecture-type statement (EH for λ), not ours. Its status would be
*open, a standard conjecture (EH for the Liouville function)*.

---

## Appendix: scratch scripts

In `/tmp/claude-1000/s/969581083879/scratchpad/a36s/`; to be moved into the repo before any number is quoted.

- **`m4eps.py`**
  - Checks Polymath (128) exactly (sympy): ε = 0.168, α = 0.784 gives 4J/I = 2.0055790721.
  - Computes the reciprocal thresholds.
  - Computes M_{4,ε} lower bounds over F = f(Σt_i), deg ≤ 1 and ≤ 3.
- **`m4eps_p2.py`**
  - Second family: Polymath/Maynard ansatz Σ a_{bc}(1+ε−P₁)^b P₂^c on (1+ε)R₄, J over (1−ε)R₃.
  - Exact monomial integrals ∫_{cR_k} t^a = c^{k+|a|}∏a_i!/(k+|a|)!, then the largest generalised eigenvalue at
    50 digits.
  - Runs: `python3 m4eps_p2.py 3` and `python3 m4eps_p2.py 5 0 9/100 1/10 21/200` (about 1 min).
  - It agrees with Pol8b Table 3 at ε = 0 and with Remark 7.4 at ε = 5/21 (both below, as required).
  - The eigenvalue is floating-point. A certified bound would evaluate the Rayleigh quotient at a rational
    eigenvector, as `maynard_Mk.py` does.
- **`split.py`, `split2.py`:** the Cauchy–Schwarz split test of §2.3 (scipy, Nelder–Mead; DATA only, no tolerance
  budget).
