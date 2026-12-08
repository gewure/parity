# Referee report: paper-S2, §4A "Proof", repaired form (fifth reading, 8 Dec 2026)

Reader: Claude (claude-opus-5-5), fresh instance. Read only `research/paper-S2/main.md` (245 lines). One web search was used for citation numbering. No scripts were needed. Every estimate below was re-derived by hand.

## Verdict

**The proof is complete modulo cited standard results.** No finding is fatal and no finding is a mathematical gap. Two items are justification gaps (G1, G2). The remaining items are expository or citation issues.

## Findings (ranked)

### G1 (gap, minor; confidence high). (d), Euler product justification (F8 repair)
- **Claim.** D = ∏_p F_p "is justified because 𝔖(h) = ∏_{p|h} f_p(v_p(h)) · ∏_{p∤h} f_p(0)", where the second product is called absolutely convergent.
- **Problem.** The factor ∏_{p∤h} f_p(0) depends on h, so this sentence does not give the Euler product. The usual route is to factor out C = ∏_p f_p(0) and use the multiplicative function ∏_{p|h} f_p(v_p(h))/f_p(0). That route fails when f_p(0) = 0 for some small p, which happens on a curve in (z, w): f_p(0) ∝ β_p(w) + qz/(1 − qz).
- **Fix (two lines).** Write 𝔖(h) = ∏_p f_p(v_p(h)). For y finite, ∏_{p≤y} F_p(s) = Σ_{P⁺(h)≤y} ∏_{p≤y} f_p(v_p(h)) h^{−s}. Let y → ∞ with dominated convergence at Re s = 2, using the uniform bound |∏_{p≤y} f_p(v_p(h))| ≪ h^{log₂max(|zw|,1)−1+ε}·O(1), which is the same estimate as in (a).
- **Effect.** The identity is true. Only its justification is wrong as written.

### G2 (gap, minor; confidence medium-high). (c)/(f), the bound for log ζ(1+s) at the boundary of the cited region, and normalisation of c
- **Issue 1.** The paper takes c₀ = min(c/2, …), so Γ can lie exactly on σ = 1 − c/(2 log(|t|+2)). The cited bound |log ζ(1+s)| ≤ log log τ + O(1) (Montgomery–Vaughan Thm 6.7, from memory) is stated with τ = |t| + 4 (as I recall), for σ > 1 − c/(2 log τ) and |t| ≥ 7/8, where c is MV's own constant from Thm 6.6.
- **Issue 2.** The paper's c belongs to a different normalisation, log(|t| + 2).
- **Fix.** Take c₀ = min(c/3, δ log 2/2) with c ≤ c_MV. Then for |t| ≥ 7/8, Γ lies strictly inside MV's region, because log(|t|+2) ≍ log(|t|+4). For |t| ≤ 1, Γ is a compact arc at distance ≥ c₀/log 3 from s = 0 and from all zeros, so it is bounded by continuity.
- **Effect.** This is cosmetic, but as written the hypotheses do not match the citation verbatim.

### E1 (expository; confidence high). (c), last line
"|D K_r H^s| ≪ H^{Re s}(|t|+2)^{−1/2−r+ε} on C" is false on the Hankel part ℋ_H, where the integrand is ≍ |s|^{−Re κ−1}. It should say "on Γ". The Hankel part is handled separately in (e), so nothing breaks.

### E2 (expository). (e), first line
"no singularity of … ζ(1+s)^{±1}" is false: ζ(1+s) has a pole at 0. What is intended, and correct, is that sζ(1+s) is holomorphic and non-vanishing on |s| < δ (since δ < 1/2, so |s| < δ is far from any zero of ζ(1+s)). The section's next clause says this.

### E3 (expository). (f)
- "(log|t|)^{C₁+1}" should be (log(|t|+3))^{C₁+1}, since it is used at t near 0.
- "away from s₀" is unnecessary: the integrand is bounded on the compact arc |t| ≤ 1 of Γ.

### E4 (expository). The integrand is discontinuous on Γ at s₀
The cut of ζ(1+s)^κ · s^{−κ−1} leaves the region through Γ at s₀. The boundary values on Γ as t → 0⁺ and t → 0⁻ therefore differ by the monodromy factor (a bounded jump). This is harmless for integration but should be stated: "values on C are boundary values from the region R to the right of C".

R = {Re s > −c₀/log(|t|+2)} ∖ (closed Hankel loop) is simply connected, because the slit [s₀, 0] reaches ∂R at s₀. Hence log ζ(1+s) is single-valued on R. Its branch agrees with MV's horizontal continuation for |t| ≥ 1, and with log s + log(sζ(1+s)) near 0. I checked both: they agree up to 2πik, and k = 0 by reality on (0, δ).

### E5 (expository). (e), Cauchy constants
- "|a_j| ≤ M(δ/2)^{−j}, |R_J| ≤ M′|s|^{J+1}" is correct with the circle |s| = δ/2 itself. Reason: R_J/s^{J+1} is holomorphic on the closed disc, and by the maximum principle it is bounded by (J+2)M(δ/2)^{−J−1}.
- A sentence saying so would forestall the objection that a larger circle is needed. Φ_r is holomorphic on |s| < δ, so it is continuous on |s| ≤ δ/2.

### C1 (citation). Hankel's formula with truncation
- **What I could confirm.** Thm II.0.17 is the Hankel formula in Tenenbaum's 3rd edition: arXiv:2401.04817 (appendix) cites "[Tenenbaum], Theorem II.0.17" for exactly this identity.
- **What I could not confirm.** The truncated version with error ≪_z e^{−X/2} (Cor. II.0.18?) was not verified, and neither was the radius of its loop. In the first edition the material sits in §II.5.
- **Why the radius does not matter.** By Cauchy, any radius < X gives the same integral.
- **A truncation estimate that needs no citation.** For fixed j and X = |s₀| log H, the difference from the full Hankel contour is
  (1/π) e^{π|Im κ|} ∫_X^∞ x^{j − Re κ − 1} e^{−x} dx ≪_{j,κ} X^{j−Re κ−1} e^{−X} ≪ e^{−X/2}.
  The paper could state this one line and drop the citation.
- **Alternative source.** Montgomery–Vaughan Thm C.3 is reported (in the same search) for the untruncated formula.

### C2 (citation). Results cited without a reference
1. Riesz-mean Perron formula (a): (1/2πi)∫_{(c)} y^s r!/(s(s+1)⋯(s+r)) ds = (1 − 1/y)^r for y ≥ 1, and 0 for y < 1. This is elementary (residues) and should be cited (e.g. MV §5.1) or proved in one line.
2. Classical zero-free region (b): de la Vallée Poussin; MV Thm 6.6.
3. Convexity bound and the functional-equation bound for ζ in −1/2 < σ ≤ 0 (c), e.g. Titchmarsh ch. V / MV Cor. 10.5. My check: |ζ(σ+it)| ≍ |t|^{1/2−σ}|ζ(1−σ−it)|, which on Γ gives ≪ e^{c₀}|t|^{1/2} log|t|.
4. |log ζ| ≪ log log τ: MV Thm 6.7, from memory (see G2).
5. The choice of T_j with all small-prime factors ≥ η is argued in §4 step 4. It applies equally to −T_j: the density argument does not use symmetry. Adequate.

### E6 (expository). Status lines are inconsistent
§2 calls the result a "Theorem", but the top-of-file status still says "proof OUTLINE, not a proof", and §7 (i)–(ii) still lists as missing items that §4A now does. These should be reconciled before submission.

## What I checked and found correct

### 1. Contour encloses exactly the claimed singularities
- **Poles with σ_p < 0.** They satisfy Re s = σ_p < −δ (δ < |σ_p|). Γ satisfies Re s ≥ −c₀/log 2 ≥ −δ/2, because c₀ ≤ δ log 2/2. So these poles lie strictly left of C.
- **Primes p ≥ 17.** No poles in Re s > −1/2, since |p^{1+s}| > √17 > 4 > |zw|. For p = 13, σ = −0.46, so the claim "p ≤ 13" is correct.
- **Poles with σ_p ≥ 0 (p ≤ |zw|, so p ∈ {2, 3}).** σ_p < 1, since log₂4 − 1 = 1. These poles lie in 0 ≤ Re s < 1, right of Γ (Re Γ < 0) and left of Re s = 2. They lie outside the circle |s| = 1/log H, because |s_{p,m}| > δ > 2|s₀| > 1/log H. They are not on the cut [s₀, 0] ⊂ {|s| ≤ δ/2}. The minimum over m of |s_{p,m}| is positive: if σ_p > 0 it is ≥ σ_p; if σ_p = 0 then zw ≠ p gives arg zw ≢ 0.
- **s = 1.** It is not a pole of E, since s_{p,m} = 1 would need zw = p². It is not a zero of (1 − p^{−s}) at s_{p,m}, since that would need zw = p.
- **Γ inside the zero-free region.** −c₀/log(|t|+2) > −c/log(|t|+2) for every t.
- **Small t.** No real zeros in (0, 1), and no zeros with |t| < 14.
- **ζ(1+s) on |s| < δ.** No zeros, since δ < 1/2.
- **Other singularities.** K_r has poles only at 0, −1, …, −r. The factor (1 − p^{−1−s})^κ has branch points only at Re s = −1. Zeros of E are irrelevant.
- **Lemma 2.** Re-derived; correct. The domain Re s ≥ −1/2 + ε covers C (Re s ≥ −1/4).

### 2. Hankel computation
- **Substitution.** u = s log H gives s^{j−κ−1}H^s ds = (log H)^{κ−j} u^{j−κ−1}e^u du. The principal branch is consistent, since log H > 0.
- **Orientation.** Lower bank (arg −π) → circle counterclockwise → upper bank (arg +π). This matches the upward orientation of C and the standard Hankel orientation, giving 1/Γ(κ+1−j).
- **Truncation.** As in C1.
- **Remainder.** |R_J(s) s^{−κ−1}H^s| ≤ M′ e^{π|Im κ|} |s|^{J−Re κ} H^{Re s}.
  - Circle: (log H)^{Re κ−J} · e · 2π/log H.
  - Banks: (log H)^{Re κ−J−1} ∫_1^{X} y^{J−Re κ} e^{−y} dy ≤ (log H)^{Re κ−J−1} Γ(J−Re κ+1, 1).
  - The incomplete Γ is finite for every real exponent, because the lower limit is 1. So the bound holds whatever the sign of Re κ − J − 1.
- **κ near a non-positive integer.** 1/Γ is entire, so nothing degenerates. When κ+1−j ∈ ℤ_{≤0} the term vanishes, and the bound is merely weaker than the truth: for integer κ the loop is a residue and the expansion terminates.
- **κ = 0.** Gives c_{r,0} = −1/2. This matches Σ(1−h/H) = (H−1)/2 for 𝔖 ≡ 1.

### 3. Step (f) with the new contour
- The small-|t| part of Γ, near s₀, contributes ≪ H^{−c₀/log 2}. This is a power saving: of H^{s₀} type, but with negative exponent. It is negligible against every main term (P_r terms are ≍ H^{σ_p} with σ_p ≥ 0, plus the log powers) and against (log H)^{Re κ−J−1}.
- The split at T = exp(√log H):
  - lower part ≪ exp(−c₀√log H) ∫(|t|+2)^{−3/2+ε}(log)^{C} dt;
  - upper part ≪ T^{1/2−r+2ε} (r ≥ 1).
- E on Γ when |zw| = p: ≪ 1/(p^{η} − 1) ≍ log(|t|+2) at η = c₀/log(|t|+2), which is included in the log factor.

### 4. Residues and conclusion
- **Perron kernel.** Gives (1 − h/H)^r.
- **(a).** Σ|𝔖(h)|h^{−2} < ∞, since the exponent log₂|zw| − 1 < 1.
- **Res at s = 1.** Equals H/(r+1). The factor identity (1 − 1/p)F_p(1) = α₀ + α₁(1−q)/(1−zwq²) = 1 is what `local_mean_one` states.
- **Res at s_{p,m}.** Equals (α₁/log p) D^{(p)} K_r H^{s_{p,m}}, with D/F_p = D^{(p)} checked.
  - The pole is simple: 1 − c p^{−s} ≈ (s − s*) log p.
  - D^{(p)} is holomorphic at s_{p,m}. The other p ∈ {2, 3} has a distinct line, since σ₂ ≠ σ₃ for |zw| > 1. The zero-free line Re = 1 handles ζ(1+s)^κ.
- **m-series.** Converges absolutely: terms ≪ |m|^{(1−σ_p)/2+ε−1−r}(log)^C, which is ≤ |m|^{−3/2+ε} for r = 1. So the partial sums up to T_j converge.
- **Horizontal segments.** ≪ H² T^{−1/2−r+ε}(log T)^C → 0 for fixed H.
- **Coefficients.** c_{r,j} = a_j/Γ(κ+1−j) = Φ_r^{(j)}(0)/(j!Γ(κ+1−j)), as in §2.
  - c_{r,0} = −E(0)/(2Γ(1+κ)).
  - c_{r,1}: ζ′/ζ(0) = log 2π; (log sζ(1+s))′(0) = γ; (log sK_r)′(0) = −H_r, giving −1 and −3/2.
  - E′(0)/E(0) re-derived termwise; the sum converges (terms O(log p/p²)).
  - Twin case: −½ log H + ½(1 − γ − log 2π). ✓
- **Constants and range.** Constants depend on (z, w, r) via δ, c₀, M, the T_j and η. J is arbitrary. The O-term is O_{J,z,w,r}, matching §2.

## What I could not check
- The exact text, numbering and hypotheses of Tenenbaum Cor. II.0.18 and MV Thm 6.7 (not read; both are cited from memory by the paper too).
- Whether f_p(0) actually vanishes for some admissible (z, w). This only matters for the wording of G1.
- Numerical values: no computation was rerun. Earlier readings report the expansion agrees with brute force.

## Sources
- [arXiv:2401.04817, appendix (cites Tenenbaum Thm II.0.17 for Hankel's formula)](https://arxiv.org/pdf/2401.04817)
