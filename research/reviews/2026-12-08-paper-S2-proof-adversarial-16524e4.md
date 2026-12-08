# Adversarial referee report: paper-S2, §4A "Proof (written out, 8 Dec 2026)"

Reader: Claude (claude-opus-5-5), subagent, 8 Dec 2026. Source read: `research/paper-S2/main.md` only (§2, §3, §4, §4A in full; §5–§7 skimmed for context).
Scripts: `/tmp/claude-1000/s/969581083879/scratchpad/referee4/chk.py` (scratch, not durable).

**Verdict: proof has gaps (F1–F3 must be repaired; F4–F9 are citation/exposition).** I found no fatal error: every gap below has a standard repair, and the repaired argument gives exactly the statement of §2. As written, though, step (e) contains a false estimate (F1), and the choice of δ in (b) misses a case for which there is a concrete counterexample (F2).

## Findings, ranked

### F1. (e) Hankel loop: with a loop of fixed radius, the R_J bound is false. GAP (an estimate is wrong as written; the repair is standard). Confidence: high.
- Claim: "(the bound for R_J: ∫_ℋ |s|^{J+1−Re κ−1} H^{Re s}|ds| ≪ (log H)^{Re κ−J−1})". Here ℋ is the loop of (c) (circle of radius δ/2), and in (e) it is the "loop of radius ρ log H" in u = s log H, i.e. radius ρ in s. Either way the radius is fixed and does not depend on H.
- Why it is wrong: on a circle |s| = ρ₀ with ρ₀ fixed, Re s reaches +ρ₀, so ∫_{|s|=ρ₀} |s|^{J−Re κ} H^{Re s}|ds| ≍ ρ₀^{J−Re κ+1}·H^{ρ₀}(ρ₀ log H)^{−1/2}. That is a power of H, not (log H)^{Re κ−J−1}. Only the two banks of the cut give (log H)^{Re κ−J−1}.
- The same issue breaks a second sentence. "The parts of ℋ outside |s| ≤ ρ … contribute O(H^{−ρ/2})" is false if the circle has radius δ/2 > ρ: the whole circle then lies outside |s| ≤ ρ and reaches Re s = δ/2 > 0.
- (c) and (e) also give two different radii (δ/2 versus ρ) without saying that the loop is deformed from one to the other.
- Repair (this is what Selberg–Delange does; Tenenbaum Part II ch. 5, proof of Thm 5.2):
  - Shrink the circle to radius 1/log H. This is allowed because Φ_r(s)s^{−κ−1}H^s is holomorphic on the slit disc |s| < 2ρ minus the cut, provided F2 is repaired.
  - On that circle, H^{Re s} ≤ e and |s|^{J−Re κ}·length ≍ (log H)^{Re κ−J−1}.
  - On the banks, ∫_{1/log H}^{ρ} t^{J−Re κ}H^{−t}dt ≪ (log H)^{Re κ−J−1} for every J. This also covers J < Re κ − 1, where a bank integral starting at 0 would diverge.
  - The polynomial part does not depend on the radius (Cauchy), so the truncated Hankel computation stands.
  - Banks with ρ ≤ |s| ≤ δ give O(H^{−ρ}). The segments Re s = −δ give O(H^{−δ}).

### F2. (b)/(c): δ is not chosen small enough. A pole of E with 0 ≤ Re s < δ/2 can sit inside the Hankel circle. GAP. Confidence: high (concrete example below).
- Claim (b): δ < |σ_p| for every p with σ_p < 0. Claim (c): "Between Re s = 2 and C the only singularities are s = 1 and the poles s_{p,m} with σ_p ≥ 0".
- Why it is wrong: (b) puts no condition on poles to the right of 0, but the circle of ℋ (radius δ/2) reaches Re s = δ/2.
  - Example (1.8, 1.8): zw = 3.24 and s_{3,0} = log₃3.24 − 1 = 0.0700. The negative σ_p are σ₅ = −0.270, σ₇ = −0.396, σ₁₁ = −0.510, σ₁₃ = −0.542, so (b) allows δ up to 0.27. With δ = 0.25 the circle has radius 0.125 and encloses s_{3,0}.
  - That pole is then not "between Re s = 2 and C", so its residue (the dominant m = 0 term of P_r, 99.99% of the signal per §5) is missing from (d).
  - The same happens when |zw| = p and arg(zw) is small. The pole i·arg(zw)/log p on Re s = 0 is then within δ/2 of 0.
  - (e) guards Φ_r's holomorphy through ρ, but nothing ties the loop radius δ/2 to ρ.
- Repair: require δ/2 < min_{p,m} |s_{p,m}| over all poles of E. Together with F1 (radius 1/log H) this fixes everything. Note: this is the right-hand counterpart of the third reading's G-3 (real pole on the cut).

### F3. (b)/(c): the definitions of δ and T₀ are circular. Two side conditions are also missing. GAP (minor; easy to repair). Confidence: high.
- The circularity:
  - (b) chooses δ so that ζ(1+s) ≠ 0 on |Re s| ≤ δ, |Im s| ≤ T₀.
  - (c) then defines T₀ by c₀/log(T₀+2) = δ, so T₀ = e^{c₀/δ} − 2. Shrinking δ makes T₀ grow exponentially.
- Missing condition 1: δ < c₀/log 2. Otherwise T₀ < 0.
- Missing condition 2: c₀ must be strictly smaller than the zero-free constant c (e.g. c₀ = c/2). That margin is what the bound |log ζ(1+s)| ≤ log log|t| + O(1) needs.
- Repair: take a zero-free region valid for all t, ζ(σ+it) ≠ 0 for σ ≥ 1 − c/log(|t|+2) (e.g. Montgomery–Vaughan, Thm 6.6), and take c₀ ≤ c/2. Then the rectangle condition in (b) holds automatically and the circularity disappears.

### F4. (c): the contour pieces do not meet. EXPOSITORY. Confidence: high.
The banks of ℋ end at −δ ± i0, but the vertical segments start at −δ ± iδ/2. Add Re s = −δ for 0 < |Im s| < δ/2; nothing singular lies there. Separately, the bound |D K_r H^s| ≪ H^{Re s}(|t|+2)^{−1/2−r+ε} "on C" holds only for |t| ≥ δ/2, not on ℋ.

### F5. (c): "convexity" is the wrong name for the bound used left of Re s = 0. EXPOSITORY / citation. Confidence: high.
- On Re s = −c₀/log(|t|+2) < 0, the bound comes from the functional equation ζ(s) = χ(s)ζ(1−s), with |χ(σ+it)| ≍ |t|^{1/2−σ}. This gives |ζ(s)| ≪ e^{c₀}|t|^{1/2}log|t|. It is not the convexity bound for 0 ≤ σ ≤ 1.
- Equivalently, use Phragmén–Lindelöf on [−η, 1+η]. Tenenbaum Part II ch. 3 covers this, as do Titchmarsh ch. 5 and Montgomery–Vaughan §10.1.

### F6. (c)/(f): the bound |log ζ(1+s)| ≪ log log|t| is asserted but not cited precisely. CITATION. Confidence: high that the bound is true.
- The bound holds in σ ≥ 1 − c₀/log τ with c₀ < c, for the branch continued from σ > 1. I believe the reference is Montgomery–Vaughan, *Multiplicative Number Theory I*, Thm 6.7, which gives ζ′/ζ ≪ log τ, 1/ζ ≪ log τ and |log ζ| ≤ log log τ + O(1) there. The equivalent in Tenenbaum is Part II ch. 3, in the section that derives consequences of the zero-free region. I did not verify the theorem numbers.
- The hypotheses hold here once F3 is repaired. The branch issue is fine: the region between Re s = 2 and C, minus the cut, is simply connected and contains no zero or pole of ζ(1+s). So the continued branch is the one from Re s > 0, and it matches the branch used in D^{(p)}(s_{p,m}).

### F7. (e): wrong chapter cited for the Hankel formula. CITATION. Confidence: medium (numbering from memory).
The status note cites "Tenenbaum Part II ch. 5 Thm 0.17". Hankel's formula and its truncated form are in Part II, Chapter 0 (the Gamma-function chapter): Theorem II.0.17 and the truncated Corollary II.0.18 in the 3rd edition, to my recollection. The O(e^{−X/2}) shape that (e) quotes matches that corollary. The hypotheses (any complex exponent, X ≥ 1) hold.

### F8. §4 step 1, used silently in §4A: the Euler product D = ∏F_p needs a line of justification. EXPOSITORY. Confidence: high.
- 𝔖(·) is not multiplicative, because f_p(0) = 1 − κ/p² + … ≠ 1.
- D(s) = ∏_p F_p(s) still holds for Re s > 1. Two facts give it: Σ_p |f_p(0) − 1| < ∞, and Σ_p Σ_{k≥1} |f_p(k)|p^{−kσ} < ∞. Equivalently, write 𝔖 = C·g with g multiplicative and C = ∏f_p(0).
- Also, if some f_p(0) were 0 the argument would need the second formulation. Say so in one sentence.

### F9. (d): the residue at s = 1 cites the wrong object. EXPOSITORY. Confidence: high.
- "the product converges absolutely (Lemma 2 at s = 1)": Lemma 2 is about e_p, but the product in the formula is ∏(1−p^{−s})F_p(s).
- What is needed is (1−p^{−s})F_p(s) = 1 + κp^{−1−s} + O(p^{−2}), so that this product converges absolutely and uniformly near s = 1. Alternatively write it as ζ(s+1)^κE(s).
- The value 1 per factor is correct. I checked α₀ + α₁(1−q)/(1−zwq²) = 1 numerically to 10⁻¹⁵ at three (z, w) points for p = 2, 3, 5, 7.

### F10. Stale framing in §2 and the header. EXPOSITORY.
- §2 still says "Conjecture-theorem S2 (outline of proof in §4)" and "both are steps of the proof (§7)". The header says "Status: proof OUTLINE".
- §2 writes O_J while §4A writes O_{J,z,w,r}. State the dependence on (z, w, r) in §2 itself.

## Step-by-step: what I checked and found correct

- **(a) Perron formula.**
  - The kernel identity (1/2πi)∫_{(c)} y^s K_r(s) ds = (1 − 1/y)^r for y ≥ 1, and 0 for y < 1, is correct. I checked it by residues at 0, −1, …, −r. Cite Montgomery–Vaughan §5.1 (Riesz means), or give the one-line residue computation.
  - 𝔖(h) ≪ h^ε for |zw| < 2: |f_p(k)| ≤ |α₀| + |α₁| = O(1) for p > |zw|, so ∏_{p|h} ≤ C^{ω(h)} = h^{o(1)}. Uniform boundedness is enough; 1 + O(1/p) is not needed. ∏_{p∤h}|f_p(0)| converges.
  - For |zw| ≥ 2: |f_p(k)| ≪ (|zw|/p)^k for p ∈ {2, 3}, and 2^{aσ₂}3^{bσ₃} ≤ h^{σ₂}. The claim is correct, and Σ|𝔖|h^{−2} < ∞ since σ₂ < 1.
- **(b) Singularities.**
  - p^{1+s} = q^{1+s} ⇒ Re s = −1: correct.
  - No pole at s = 0 iff zw ≠ p, and with |zw| < 4 only p ∈ {2, 3} matter: correct.
  - p ≤ 13 (σ_p < −1/2 iff |zw| < √p, and √17 > 4): correct. It is context only; the contour argument needs only the poles in Re s > −δ.
  - min over {p : σ_p < 0} of |σ_p| is attained, since |σ_p| increases with p. If |zw| ≤ 1, all σ_p ≤ −1.
  - Each pole is simple, with residue α₁/log p: correct.
  - Missing case: F2.
- **(c) Contour.**
  - E is bounded on C away from the pole lines. The small-prime factors are periodic in t; Lemma 2 handles the large primes.
  - Lemma 2 itself: I re-derived e_p = 1 + O((1+|X|)²/p²). The κX/p terms cancel as claimed.
  - When σ_p = 0 and zw ≠ p: |1 − c_p p^{−s}| ≥ |1 − p^{−σ}| ≍ 1/log|t|, so E ≪ log|t|. Correct.
  - The integrand is ≪ |t|^{−1/2−r+ε}(log|t|)^C, which is integrable for r ≥ 1. Correct.
  - (1 − 2^{−1−s})^κ with the principal branch is fine for Re s > −1.
  - Branch consistency: D K_r = Φ_r s^{−κ−1}, with (sζ(s+1))^κ principal near 0 and s^{−κ} principal. These agree on s > 0 and stay consistent on the cut [−δ, 0), where sζ(1+s) > 0 (s < 0 and ζ(1+s) < 0).
- **(d) Heights T_j (the weak point the draft itself flags).** The argument is sound.
  - For each p ∈ {2, 3} with σ_p ≥ 0, write φ = arg c_p − T log p. Then min_{σ>0}|1 − c_p p^{−σ−iT}| ≥ min(1, |sin φ|), uniformly in σ.
  - So the bad set has density O(η) in T for each prime, and the union over two primes has density O(η) < 1.
  - Primes with σ_p < 0 satisfy |1 − c_p p^{−s}| ≥ 1 − p^{σ_p+δ} on Re s ≥ −δ.
  - Hence good heights exist in every interval of bounded length, for ±T. The horizontal integrals are ≪ H²T^{−1/2−r+ε}(log T)^C → 0.
  - Residue at s = 1: correct, and the coefficient is H/(r+1). Residue at s_{p,m}: correct, D = F_p·D^{(p)}, with D^{(p)} holomorphic at s_{p,m}. Other primes' pole lines have different real parts. ζ(s) has no pole there. ζ(1+s)^κ is fine for Re(1+s) ≥ 1, s ≠ 0.
  - m-series: the exponent is (1−σ_p)/2 + ε − 1 − r ≤ −3/2 for r ≥ 1. It converges absolutely, and partial sums in |m| are recovered by T_j → ∞.
- **(e) Hankel loop.**
  - Φ_r is holomorphic near 0: sζ(s+1) = 1 + γs + …, sK_r(s) = r!/((s+1)…(s+r)), ζ(0) = −1/2, and E has no pole at 0.
  - The Cauchy bounds and the Taylor remainder bound on |s| ≤ ρ are fine.
  - The Hankel substitution s = u/log H gives (log H)^{κ−j}/Γ(κ+1−j). Correct.
  - Coefficients: c_{r,0} = −E(0)/(2Γ(1+κ)) and c_{r,1}, with ζ′(0)/ζ(0) = log 2π, (log sζ(s+1))′(0) = γ, and (sK_r)′(0) = −H_r (−1 for r = 1, −3/2 for r = 2). All agree with §2.
  - Sanity check κ = 0 (w = 1): E ≡ 1 and c_{r,0} = −1/2, matching Σ(1−h/H)^r = H/(r+1) − 1/2 + o(1).
  - Errors: F1, F2.
- **(f) Far contour.**
  - Split at exp(√log H). The lower part is ≤ H^{−c₀/(√log H + O(1))}·∫(integrable weight) ≪ exp(−c₀√log H). The upper part is ≪ exp(−(r − 1/2 − ε)√log H)(log H)^{C}. The total is O(exp(−c′√log H)). Correct.
  - |ds| ≤ (1 + o(1))|dt| on the curve.
  - Poles of E with σ_p < 0 stay to the left of the curve, since −c₀/log(|t|+2) ≥ −δ > σ_p.
- **Conclusion versus §2.** The domain, the main term H/(r+1), P_r (with p ∈ {2, 3} and p ≤ |zw|, including |zw| = p, zw ≠ p), c_{r,j}, and the error O((log H)^{Re κ−J−1}) for every J all match. The constants depend on (z, w, r, J), as §4A states. Poles of E in −1/2 < Re s < −δ lie left of C and are absorbed, consistent with the non-uniformity caveat in §2.

## Not checked / could not check
- The Lean file (`LocalFactor.lean`). By instruction I did not open it; I checked numerically the identities it is said to prove.
- Exact theorem numbers in Tenenbaum (3rd ed.) and Montgomery–Vaughan (from memory; marked above).
- I did not numerically test the full expansion. I relied on §5's account of earlier readers' tests.
- The closed form for E_p(z, w; h) in §3, beyond a brute-force check mod p⁷ at (0.6, −0.9) for p = 2, 3 and k ≤ 2 (agreement to the expected truncation error ~10⁻³), and an α-decomposition check to 10⁻¹⁵ at three (z, w), p ≤ 7.
