# A12 — Standard results used in §4A of paper-S2: sources and hypothesis check

*8 Dec 2026. Checked by Claude (claude-opus-5-5), a subagent. The only repository file read was
`research/paper-S2/main.md` (§4A, lines 135–212). The sources were opened on the web. Status marks:
"read (model)" means I opened the page and read it myself (page images or text layer); "read†" means via a
summariser; "memory — unverified" means not opened.*

Sources opened:
- **[MV]** H. L. Montgomery, R. C. Vaughan, *Multiplicative Number Theory I. Classical Theory*, CUP 2007,
  ch. 6 (pp. 168–198). This is the chapter PDF on R. C. Vaughan's own page:
  `https://personal.science.psu.edu/rcv4/personal/Publications/MNTI/10.0_pp_168_198_The_Prime_Number_Theorem.pdf`.
- **[T30]** E. C. Titchmarsh, *The Zeta-Function of Riemann*, Cambridge Tract 26, 1930 (archive.org item
  `zetafunctionofri032076mbp`, page images). This is not the 1951/1986 *Theory of the Riemann Zeta-Function*, but
  the numbered statements below are in it.
- **[HR]** G. H. Hardy, M. Riesz, *The General Theory of Dirichlet's Series*, Cambridge Tract 18, 1915
  (archive.org `cu31924060184441`, page images).
- **[WW]** Whittaker–Watson, *A Course of Modern Analysis*, 3rd ed. 1920 (archive.org `cu31924001549660`, OCR text).
- **[Meng]** X. Meng, arXiv:1606.04877, Lemma 17 (p. 32). It quotes Y.-K. Lau, J. Wu, Acta Arith. 101 (2002),
  Lemma 5.
- **[BCDP]** arXiv:2401.04817, appendix p. 34. It cites Tenenbaum Thm II.0.17.
- **[MT]** Mossinghoff–Trudgian, arXiv:1410.3926 (abstract).

---

## 1. Perron formula for Riesz means

**Statement ([HR] Theorem 40, p. 51; Lemma 11, p. 52).** Suppose Σ a_n l_n^{−s} is summable (l, κ) at s = β. Let
κ ≥ 0, c > 0 and c > β. Then

  w^{−κ} Σ_{l_n < w} a_n (w − l_n)^κ = (1/2πi) ∫_{c−i∞}^{c+i∞} f(s) Γ(κ+1)Γ(s)/Γ(κ+1+s) · w^s ds.

Lemma 11 (p. 52) gives the kernel identity: for c > 0, (1/2πi)∫_{(c)} Γ(κ+1)Γ(s)/Γ(κ+1+s) v^s ds equals (1 − 1/v)^κ for
v ≥ 1 and 0 for v ≤ 1. The footnote on p. 51 says the Γ-quotient reduces to the κ-th difference of 1/s when κ is an
integer. With l_n = n, w = H and κ = r ∈ ℕ, the Γ-quotient is r!/(s(s+1)⋯(s+r)) = K_r(s). This is exactly the
formula in §4A(a). Absolute convergence at some β < c is a special case of summability (l, κ) at β.

**Status:** read (model), [HR] pp. 51–52 (page images).

**Check against §4A(a)** ("for c = 2, M_r(H) = (1/2πi)∫_{(c)} D(s) K_r(s) H^s ds (Riesz-mean Perron formula …)"):
- c = 2 > 0 holds.
- §4A asserts 𝔖(h) ≪ h^{θ+ε} with θ = max(0, log₂|zw| − 1) < 1 (since |zw| < 4). So D converges absolutely for
  Re s > 1 + θ, and some β ∈ (1 + θ, 2) is available. The hypotheses hold.
- [HR] sums over l_n < w, while M_r sums over h ≤ H. They differ only by the term h = H, whose weight (1 − h/H)^r is 0
  for r ≥ 1.
- The bound 𝔖(h) ≪ h^{θ+ε} is the paper's own claim, not a standard result. It was confirmed by an earlier
  reader.

**Verdict: used within hypotheses.** Recommend citing [HR] Thm 40 (or MV §5.1, memory — unverified) instead of
"Riesz-mean Perron formula" without a source.

---

## 2. Classical zero-free region

**Statement ([MV] Theorem 6.6, p. 172).** There is an absolute constant c > 0 such that ζ(s) ≠ 0 for
σ ≥ 1 − c/log τ, where τ = |t| + 4. This holds for **all** t because of the +4 in τ.

Also:
- [T30] Thm 8, p. 15: ζ(s) ≠ 0 for σ ≥ 1 − A₂/log t, t > t₀ (large t only).
- Explicit constant, [MT] abstract: ζ(σ+it) ≠ 0 for σ ≥ 1 − 1/(5.573412 log|t|), |t| ≥ 2.

**Status:** read (model), [MV] p. 172 and [T30] pp. 15–17. [MT]: abstract only.

**Check against §4A(b)** ("Fix c > 0 such that ζ(σ + it) ≠ 0 for σ ≥ 1 − c/log(|t| + 2), **all** t"):
- The draft normalises with log(|t|+2) rather than log(|t|+4). Since log(|t|+4) ≤ 2 log(|t|+2) for all t, [MV]
  Thm 6.6 gives the draft's statement with c = c_MV/2. So the statement is true and covers all t.
- It is used to say that no zero of ζ(1+s) lies between Re s = 2 and Γ. That holds because Γ satisfies
  Re(1+s) = 1 − c₀/log(|t|+2) with c₀ ≤ c/3.

**Verdict: used within hypotheses.** Recommend stating the normalisation explicitly (see item 3).

---

## 3. Bounds for log ζ, ζ and 1/ζ in the zero-free region; relation between the constants

**Statement ([MV] Theorem 6.7, p. 174).** Let c be the constant in Theorem 6.6. If σ > 1 − c/(2 log τ) and |t| ≥ 7/8,
then:

  (ζ′/ζ)(s) ≪ log τ,  |log ζ(s)| ≤ log log τ + O(1),  1/ζ(s) ≪ log τ.

If 1 − c/(2 log τ) < σ ≤ 2 and |t| ≤ 7/8, then (ζ′/ζ)(s) = −1/(s−1) + O(1), log(ζ(s)(s−1)) ≪ 1, and
1/ζ(s) ≪ |s − 1|.

How the proof (p. 174–175) defines and bounds log ζ:
- For σ > 1, log ζ is the Dirichlet series Σ Λ(n)/(log n) n^{−s}, and |log ζ(s)| ≤ log ζ(σ).
- Elsewhere it is continued along the horizontal segment from s₁ = 1 + 1/log τ + it, using the ζ′/ζ bound over a
  segment of length ≪ 1/log τ.
- The same bound also gives |ζ(s)| ≤ exp|log ζ(s)| ≪ log τ.

**Relation of the constants.** [MV] proves the log-bound in the region c′ = c/2 (with τ = |t|+4). [T30] Thm 9 and
§1.45, pp. 17–18, work with c′ = A₂/8: ζ′/ζ ≪ log t and 1/ζ ≪ log t for σ ≥ 1 − A₂/(8 log t). [T30] proves the
one-sided bound log|1/ζ| < log log t + A there, which is p. 18, last display; the two-sided |log ζ| bound is in
[MV] only. In both books the proof works for any admissible zero-free constant c, at the cost of a fixed fraction.

**Status:** [MV] read (model), pp. 174–175 (text layer). [T30] read (model), pp. 17–18 (page images).
Tenenbaum Part II ch. 3: memory — unverified, not opened.

**Check against §4A(b), (c), (d):**
- §4A(b) puts "c₀ = min(c/3, δ log 2/2), with c at most the constant of the zero-free region for which
  |log ζ(1 + s)| ≪ log log(|t| + 3) is proved".
- §4A(c) says "On C: … |log ζ(1 + s)| ≪ log log(|t| + 3) (zero-free region; the branch … continued from Re s > 0
  along C), so |ζ(1 + s)^κ| ≪ (log(|t| + 3))^{C₁}".

(i) **Constant (needs adjustment, wording only).** "c at most the constant … for which the log bound is proved" mixes
two normalisations, log(|t|+2) and MV's log(|t|+4). Whether c₀ = c/3 lies inside MV's region σ > 1 − c_MV/(2 log τ)
depends on which c is meant. If the draft's c is c_MV/2 (the conversion of item 2), it does: c₀/log(|t|+2) ≤
(c_MV/6)·2/log τ < c_MV/(2 log τ). If c is some other zero-free constant, it holds only for large t (and bounded t
then needs compactness). Suggested replacement:

> "Let c₁ be the constant of [MV, Thm 6.6] (τ = |t| + 4) and put c₀ = min(c₁/5, δ log 2/2)."

Since log τ ≤ 2 log(|t|+2), every point 1 + s, s ∈ Γ, then satisfies
c₀/log(|t|+2) ≤ 2c₁/(5 log τ) < c₁/(2 log τ). So Γ + 1 lies strictly inside the region of [MV] Thm 6.7 for all t,
and the region to the right of Γ + 1 is zero-free by Thm 6.6.

(ii) **|t| ≤ 7/8.** The log log bound of (6.7) is stated only for |t| ≥ 7/8. For |t| ≤ 7/8, [MV] gives
log(ζ(1+s)·s) ≪ 1. On Γ, |s| ≥ c₀/log 3, so |log ζ(1+s)| ≪ 1 there. The draft's claim on Γ holds; cite both parts of
Thm 6.7.

(iii) **"On C" should read "on Γ".** On the circle and banks of ℋ_H, ζ(1+s) has its pole at s = 0 nearby, so
|log ζ(1+s)| ≈ log log H, not O(1). The draft treats ℋ_H separately in (e) via Φ_r, and the next sentence already
restricts to Γ. So this is a wording fix only.

(iv) **Branch.** [MV]'s log ζ is the Dirichlet series for σ > 1, continued horizontally. Off the cut [s₀, 0], it
agrees with the draft's branch "continued from Re s > 0 along C". |ζ(1+s)^κ| = exp Re(κ log ζ) ≤
exp(|κ| |log ζ|) ≪ (log τ)^{|κ|}, so one may take C₁ = |κ|.

(v) **Horizontal segments in (d).** Re(1+s) ranges from 1 − c₀/log(T+2) to 3. This is inside MV's region
(σ > 1 − c/(2 log τ), with σ unbounded above), so the same bound applies.

(vi) **Gap in (e), needs adjustment.** (e) says ζ(1 + s) has no zero in |s| < δ "by the choice of δ". The choice of
δ in (b) (δ < 1/2, δ below |σ_p| and |s_{p,m}|) does not involve zeros of ζ. The claim is true: ζ has no zeros with
|Im| < 1/2 in 1/2 < σ < 1. But as written it is not justified. Fix: add to the choice of δ in (b) the condition
δ < c₁/log 5. Then |s| < δ implies Re(1+s) > 1 − c₁/log τ, which is zero-free by [MV] 6.6. This creates no
circularity, since c₁ is absolute.

**Verdict:** used within hypotheses after two wording repairs: (i) explicit constant c₀ = min(c₁/5, δ log 2/2), and
(vi) δ < c₁/log 5 added to the choice of δ. (ii)–(v) are fine or cosmetic.

---

## 4. ζ near Re s = 0: functional equation, convexity

**Statements:**
- **[T30] Introduction (6), p. 2:** ζ(s) = 2^s π^{s−1} sin(½πs) Γ(1−s) ζ(1−s), for all s.
- **[T30] §1.51 eq. (1), p. 19:** for σ fixed and t > 0, |ζ(s)| = t^{1/2−σ} e^{O(1)} |ζ(1−s)|.
- **[T30] §1.52, p. 19:** μ(σ) = ½ − σ for σ < 0, and μ is convex (Lindelöf). Hence μ(σ) ≤ ½ − ½σ on 0 < σ < 1.
- **[T30] Theorem 11, p. 20:** ζ(s) = O(t^{(1−σ)/2} log t) uniformly in 0 ≤ σ ≤ 1. The proof uses Phragmén–Lindelöf
  in the general form quoted there.
- **[T30] Introduction (16), p. 4:** ζ(1+ε) < 1 + 1/ε.

**Status:** read (model), [T30] pp. 2, 4, 19–20 (page images). The version of |χ(σ+it)| ≍ |t|^{1/2−σ} that is
uniform for σ in a compact interval (Titchmarsh 1951/1986 §4.12, or MV App. C, Stirling) is memory — unverified.
[T30] states it "for σ fixed".

**Check against §4A:**
- **(c):** "|ζ(s)| ≪ (|t| + 2)^{1/2+ε} (for −1/2 < Re s ≤ 0 from the functional equation, not convexity)."
  - On Γ, Re s ∈ [−c₀/log 2, 0), and Re(1−s) = 1 + c₀/log(|t|+2).
  - By (16), |ζ(1−s)| ≤ 1 + log(|t|+2)/c₀.
  - So |ζ(s)| ≪ |t|^{1/2 + c₀/log(|t|+2)} log(|t|+2) ≪ |t|^{1/2} log(|t|+2). This is stronger than claimed.
  - The use is correct, but it needs Stirling uniform for σ in [−c₀/log 2, 0]. That interval is compact, so the
    uniform version applies; cite it in that form rather than [T30]'s "σ fixed".
- **(d), and the m-series in (d) and §2:** "|D^{(p)}(s_{p,m})| ≪ |m|^{(1−σ_p)/2+ε}(log|m|)^{C₁}" and the
  horizontal segments ≪ T^{1/2+ε}.
  - σ_p ∈ [0, 1), so [T30] Thm 11 gives exactly |ζ(s_{p,m})| ≪ |m|^{(1−σ_p)/2} log|m|.
  - On the horizontal segments (−c₀/log 2 ≤ σ ≤ 2), combine Thm 11 (0 ≤ σ ≤ 1), the functional equation (σ < 0) and
    ζ ≪ log t (σ ≥ 1, [T30] Thm 6 p. 12 or [MV] 6.7). This gives ≪ T^{1/2} log T.

**Verdict: used within hypotheses.** The citation should be the uniform-in-σ form of |χ(s)| ≍ |t|^{1/2−σ}, not
"convexity" alone. The claim (|t|+2)^{1/2+ε} is weaker than what the argument gives, so there is room to spare.

---

## 5. Hankel's formula and its truncation

**Statements:**
- **Hankel ([WW] §12.22, pp. 244–245).** For every z ∈ ℂ, 1/Γ(z) = (1/2πi) ∫_{−∞}^{(0+)} e^u u^{−z} du. Here the
  contour comes from −∞ along the lower bank, circles 0 counter-clockwise and returns along the upper bank, with
  the principal branch (|arg u| ≤ π). [WW] proves Γ(z) = −(1/(2i sin πz)) ∫_C (−t)^{z−1} e^{−t} dt and derives the
  1/Γ form through the reflection formula. I followed the derivation in the OCR text; the final displayed formula
  is garbled in the OCR. The radius of the circle is irrelevant by Cauchy's theorem.
- **Truncated version ([Meng] Lemma 17, p. 32, quoting Lau–Wu 2002 Lemma 5), case j = 0.** Let H(0, X) be the
  Hankel contour truncated at −X, with circle radius r. For X > 1 and z ∈ ℂ,

  (1/2πi) ∫_{H(0,X)} w^{−z} e^w dw = 1/Γ(z) + E_{0,z}(X),  |E_{0,z}(X)| ≤ (e^{π|Im z|}/2π) ∫_X^∞ t^{−Re z} e^{−t} dt.

- **Tenenbaum, Part II, Thm 0.17 (Hankel) / Cor 0.18 (truncation).** Thm II.0.17 is confirmed only through the
  citation in [BCDP] p. 34 ("standard Hankel integral [Tenenbaum, Theorem II.0.17]"). Cor II.0.18 and its error term:
  memory — unverified.

**Status:** [Meng] Lemma 17 read (model), p. 32. [WW] §12.22 read (model, OCR text; final display garbled).
Tenenbaum: read† (via [BCDP]'s citation) for II.0.17; II.0.18 memory — unverified.

**Check against §4A(e):** "(1/2πi)∫ u^{j−κ−1}e^u du = 1/Γ(κ + 1 − j) + O_j(e^{−|s₀| log H/2})", over the loop of
radius 1 around [s₀ log H, 0].
- Take z = κ + 1 − j and X = |s₀| log H (> 1 for H large), with radius r = 1 < X.
- The Lau–Wu bound gives |E| ≤ (e^{π|Im κ|}/2π) Γ-tail ≪_{j,κ} X^{max(0, j−Re κ−1)} e^{−X} ≪ e^{−X/2}. So the
  draft's error is correct, and the "one-line" justification is exactly Lau–Wu's proof (|e^u| = e^{Re u} on the
  banks).
- The substitution s = u/log H gives ∫ s^{j−κ−1} H^s ds = (log H)^{κ−j} ∫ u^{j−κ−1} e^u du. The exponents check out.
- The branch must be the principal s^{−κ−1} on the banks (arg = ∓π). That is consistent with ζ(1+s)^κ =
  s^{−κ}(sζ(1+s))^κ, because sζ(1+s) > 0 on (s₀, 0): there ζ(σ) < 0 for real σ < 1.

**Verdict: used within hypotheses.** Recommend citing [WW] §12.22 or Tenenbaum II.0.17 for the formula, and Lau–Wu
2002 Lemma 5 (as quoted in arXiv:1606.04877, Lemma 17) for the truncation, instead of "Tenenbaum Cor. 0.18",
which is unverified.

---

## 6. Other standard facts in §4A (or reached through "which is §2") that a referee would want cited

| Fact | Where used | Source checked | Status |
|---|---|---|---|
| ζ(0) = −½ | c_{r,0} (§2, §4 step 6; §4A conclusion "which is §2") | [T30] Intro (5), p. 2 | read (model) |
| ζ′(0) = −½ log 2π, so ζ′(0)/ζ(0) = log 2π | c_{r,1} | [T30] Intro (13), p. 4 | read (model) |
| lim_{s→1}(ζ(s) − 1/(s−1)) = γ, so sζ(1+s) = 1 + γs + O(s²) | κγ in c_{r,1}; (e) "sζ(1+s) tends to 1" | [T30] Intro (12), p. 3 | read (model) |
| ζ(1+s) ≠ 0 for \|s\| < δ | (e) | not by "choice of δ" as written; fix in item 3(vi) | gap (wording) |
| Stirling uniform in vertical strips (\|χ(s)\| ≍ \|t\|^{1/2−σ}) | (c) | [T30] p. 19 gives σ fixed only | memory — unverified (uniform form) |
| ζ(1+ε) < 1 + 1/ε | bounding ζ(1−s) on Γ (implicit in (c)) | [T30] Intro (16), p. 4 | read (model) |
| Phragmén–Lindelöf / convexity | m-series, horizontal segments (d) | [T30] Thm 11, p. 20 | read (model) |
| Cauchy estimates; residue theorem on a limit of contours; dominated convergence (Euler product in (d)) | (d), (e) | textbook complex analysis; no citation needed, but (d)'s limit T_j → ∞ should state that the integral over Re s = 2 converges absolutely (it does: K_r ≪ \|s\|^{−1−r}) | — |

Not standard (the paper's own claims, outside the scope of this check, flagged for completeness):
- 𝔖(h) ≪ h^{θ+ε}
- Lemma 2
- E ≪ log on pole lines
- the density of good heights T_j

---

## Summary of verdicts

1. Riesz-mean Perron: **used within hypotheses**. Cite [HR] Thm 40, p. 51.
2. Zero-free region: **used within hypotheses**. [MV] Thm 6.6, p. 172 (τ = |t|+4) implies the draft's
   log(|t|+2) form with c = c_MV/2.
3. log ζ, 1/ζ, ζ bounds: **needs adjustment (wording)**.
   - Define c₀ = min(c₁/5, δ log 2/2) with c₁ from [MV] 6.6.
   - Cite both parts of [MV] Thm 6.7, p. 174 (|t| ≥ 7/8, and |t| ≤ 7/8).
   - Add δ < c₁/log 5 so that "ζ(1+s) ≠ 0 in |s| < δ" in (e) actually follows.
   - Write "on Γ", not "on C", in (c).
4. Functional equation and convexity: **used within hypotheses**. The bound holds with room to spare
   (|t|^{1/2} log|t| on Γ). Cite the uniform-in-σ Stirling form; [T30] p. 19 states σ fixed.
5. Hankel and truncation: **used within hypotheses**. Cite [WW] §12.22 or Tenenbaum II.0.17, and Lau–Wu Lemma 5
   (via arXiv:1606.04877 Lemma 17). Tenenbaum Cor. II.0.18 itself is unverified.
6. Extra citations needed: ζ(0), ζ′(0), the Laurent constant γ ([T30] Intro (5), (12), (13)), and ζ(1+ε) < 1 + 1/ε.
