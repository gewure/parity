adversarial reading by a fresh Claude agent of research/paper-S2/main.tex at commit 2ce0680

Reader: a Claude agent with no session context. It read only `prompts/02-adversarial-reading.md`, `research/paper-S2/main.tex` and `research/paper-S2/data/table.tex`. The label for this report is "read by an AI instance". It is not a human specialist's reading.
Scratch scripts are in the reader's scratchpad and are not part of the repository: a symbolic/numeric check of Lemma 1, the Taylor coefficients of Phi_2, a direct computation of M_2(H) at (0.5,0.5), and the pole-series tails. They ran in under 5 s each.

## Verdict in one paragraph

The main theorem looks correct, and I re-derived the proof at every step. I found no false statement that the theorem depends on. There are three problems. (i) One displayed inequality is false: the Hankel truncation constant is off by a factor of up to 2. It is copied from a secondary quotation and does not affect the O(e^{-X/2}) conclusion. (ii) One statement in step (b), the list of singularities in Re s > -1/2, is unproved as written; it amounts to a zero-free statement of RH strength. It is not used. (iii) A few minor gaps and inaccuracies, listed below. The numerical table agrees with my own independent recomputation for (0.5,0.5). However, the remainder column does not test the error exponent of the theorem, and the |m| <= 30 truncation of the pole series has no error estimate.

## 1. Statements against each other

- Abstract, Theorem 2 and Remark 3 agree on the object: Sg = prod_p f_p(v_p(h)), with |z|,|w| < 2 and zw not in {2,3}. They also agree on the pole set: p in {2,3}, p <= |zw|.
- Abstract: "on the lines z=1 and w=1 it is identically 1". Checked. At z=1, kappa = 0, so alpha_1 = 0 and alpha_0 = 1. In that case the theorem gives M_r = H/(r+1) - 1/2 + O((log H)^{-J-1}), because 1/Gamma(1-j) = 0 for j >= 1 and E(0) = 1. This agrees with the elementary sum of (1-h/H)^r, which is H/(r+1) - 1/2 + O(1/H).
- Abstract: "explicit sum of oscillating terms H^s". When zw is real and positive, the m = 0 term is real and does not oscillate, and it is the dominant term: at (1.8,1.8) it is -6843.86 at H = 10^6. This is expository (E2).
- §5 Context: "Sg(z,w;h) is the main-term constant one would conjecture for sum_{n<=x} z^{Omega(n)} w^{Omega(n+h)}". This is not accurate. The conjectured main term is x(log x)^{z+w-2} times Selberg–Delange constants times Sg. Sg is the *ratio* of the correlation to the product of the two single means. At z = w = 0 the sum is trivially 0 (it is 1_{n=1}·1_{n+h=1}), while Sg(0,0;h) is the Hardy–Littlewood series. This is expository (E1).

## 2. Re-derivations

**Lemma 1 (local factor).**
- I re-derived E_p(z,w;h) by cases on v_p(n) versus k = v_p(h):
  - a < k gives (1-q)(qzw)^a;
  - a > k gives (1-q)w^k (qz)^{k+1}/(1-qz);
  - a = k: the unit u+v is non-zero mod p with probability (p-2)/(p-1), and with probability 1/(p-1) it has v_p = b >= 1 with conditional law (1-q)q^{b-1}. This gives beta = (1-2q)/(1-q) + qw/(1-qw).
- The bracket is correct. Writing w^k(qz)^{k+1} = (qzw)^k·qz shows that f_p(k) = alpha_0 + alpha_1 (zw/p)^k.
- I checked alpha_0, alpha_1 and the mean identity alpha_0 + alpha_1(1-q)/(1-zwq^2) = 1 numerically at random complex (z,w) and p = 2, 3, 7, k = 0..5. The residuals were <= 1.3e-14.
- I checked the closed form against brute-force enumeration mod 3^9 at (z,w) = (0.7+0.4i, -1.3+0.2i). It agrees to 3e-4, which is consistent with truncation at K = 9.
- f_p(0) = 1 - kappa/p^2 + O(p^{-3}): numerically (f_p(0)-1)p^2 → -0.2500 at kappa = 0.25.
- I did not check the Lean files; that was out of scope.

**Lemma 2 (Euler product).**
- The factorisation F_p = alpha_0/(1-X) + alpha_1/(1-cX) is correct, and dividing out zeta(s)zeta(s+1)^kappa is consistent.
- The expansion F_p(1-X) = (alpha_0+alpha_1) - alpha_1 X(1-c)/(1-cX) holds. With alpha_1 = -(kappa/p)(1+O(1/p)) and (1-X/p)^kappa = 1 - kappa X/p + O(|X|^2/p^2), the cross terms cancel and e_p - 1 = O((1+|X|+|X|^2)/p^2). This is O(p^{-2+2max(0,-Re s)}), and so O(p^{-1-2eps}) for Re s >= -1/2+eps. Correct.
- Poles: |zw| p^{-1-Re s} < 4/p^{1/2} < 1 for p >= 17, so the poles lie only at p <= 13. Correct.
- The branches (1-p^{-1-s})^kappa only have singularities at Re s = -1. Correct.
- E(0): e_p(0) = alpha_0 (1-q)^kappa = (1-q)^{kappa-1}(1-z/p)(1-w/p)/(1-zw/p). The first-order terms cancel because kappa = 1-z-w+zw. Correct, and this matches the theorem.

**(a) Mellin.**
- The bound on Sg is correct. For the p = 2 and p = 3 factors, the maximum of (|zw|/2)^a(|zw|/3)^b subject to 2^a 3^b <= h is attained at p = 2, giving h^{log_2|zw|-1}. Since this exponent is < 1, c = 2 is right of the abscissa of absolute convergence.
- The Riesz/Perron kernel Gamma(r+1)Gamma(s)/Gamma(s+r+1) = K_r(s) is correct. For r > 0 the formula follows directly from (1/2πi)∫ y^s K_r(s) ds = (1-1/y)^r_+.
- I did not see Hardy–Riesz Thm 40 / Lemma 11 (see §3).

**(b) Constants.**
- c_0 <= c_1/5 puts Gamma inside the region of MV Thm 6.7. This needs 2 log(|t|+4) <= 5 log(|t|+2): at t = 0, 2.77 <= 3.47, and the gap only grows with |t|. Correct.
- c_0 <= delta log 2/2 gives |s_0| <= delta/2. Correct.
- delta < c_1/log 5 makes zeta(1+s) non-zero on |s| < delta. Correct.
- The constraints on delta are finitely many strict upper bounds, so the admissible set is non-empty.
- Poles of different primes cannot coincide: that would force Re s = -1. Correct.
- No pole lies at 0 because zw ≠ p. Correct.
- Poles with sigma_p < 0 satisfy |sigma_p| > delta >= 2|s_0|, so they lie left of Gamma and off the slit [s_0, 0]. When zw is real and positive they lie *on the real axis*: at (1.5,1.5), s_{3,0} = -0.262. This is exactly why the condition delta < |sigma_p| is needed, and it is present.
- Gap G1: the sentence "In Re s > -1/2, DK_r has [only] the pole s=1, the poles s_{p,m} …, and the branch point at 0" is not proved. Any zero rho of zeta with Re rho > 1/2 would give a further branch point of zeta(s+1)^kappa at rho - 1. The proof only needs the region to the right of C, which lies inside the zero-free region, so the sentence should be restricted to that region.

**(c) Contour bounds.**
- zeta on Gamma: |chi(s)| ≍ (|t|+2)^{1/2-sigma}, and (|t|+2)^{-Re s} <= e^{c_0}. On Re(1-s) = 1 + c_0/log(|t|+2), zeta(1-s) ≪ log(|t|+2), which is in fact trivial there. Correct.
- zeta(1+s)^kappa ≪ (log)^{|kappa|}, from |log zeta| <= log log + O(1). So C_1 = |kappa|, which the paper does not name (expository).
- E on Gamma, sigma_p >= 0: |cX| = (|zw|/p) p^{c_0/log(|t|+2)} >= p^{c_0/log(|t|+2)}, so |1-cX| >= c_0 log p / log(|t|+2). Correct.
- E on Gamma, sigma_p < 0: |cX| <= p^{sigma_p + c_0/log 2} <= p^{-delta/2}. Correct.
- But when |zw| >= 3, both p = 2 and p = 3 have sigma_p >= 0, so E ≪ (log)^2, not log. This is harmless because it is absorbed into eps (E3).
- Primes 13 < p <= p_0 give factors bounded away from 0 and ∞, since |cX| <= 4·17^{-3/4} ≈ 0.48.
- K_r ≪ |t|^{-1-r}, so the integrand is ≪ H^{Re s}|t|^{-1/2-r+eps}, which is integrable for r >= 1. Correct, and this explains why r = 0 is excluded.

**(d) Shifting the contour and the residues.**
- Horizontal segments:
  - |1 - rho e^{i theta}| >= min(1, |sin theta|) for every rho >= 0, so the bound is uniform in sigma. Correct.
  - Each prime's bad set of heights has density 2eta/π, and only p = 2, 3 matter, so suitable T_j exist.
  - The integrand on a segment is ≪ H^2 T^{1/2+eps-1-r} → 0.
- Residue at s = 1: zeta(2)^kappa E(1) = prod_p (1-1/p)F_p(1) = 1, where both products converge absolutely. K_r(1) = 1/(r+1). Correct. Also F_p(1) is finite because |zw| < 4 <= p^2.
- Residue at s_{p,m}:
  - d/ds(1 - c p^{-s}) = log p at the root, so the residue is alpha_1/log p and the pole is simple. alpha_1 = 0 only if kappa = 0, in which case there is no pole and P_r = 0 consistently.
  - For q ≠ p, |zw| q^{-log_p|zw|} = 1 only if |zw| = 1, and |zw| >= p > 1. Correct.
  - D^{(p)} = zeta zeta(1+s)^kappa E^{(p)} (1-p^{-s})(1-p^{-1-s})^kappa, and zeta at Re s = sigma_p in [0,1) is ≪ |m|^{(1-sigma_p)/2+eps}. So the series converges absolutely for r >= 1. Correct.
  - When |zw| = p (for example zw = -2), the poles lie on Re s = 0 to the right of Gamma, and zeta(1+s) ≠ 0 there. Correct.

**(e) The Hankel loop.**
- The two branches agree: on the slit disc, zeta(1+s)^kappa (continued from Re s > 0) equals (s zeta(1+s))^kappa s^{-kappa}, since both are real-positive on (0, delta).
- The integrand is Phi_r(s) s^{-kappa-1} H^s. With s = u/log H, the j-th term gives (log H)^{kappa-j}/Gamma(kappa+1-j). The orientation is counter-clockwise, as Hankel's formula requires. Correct.
- c_{r,0} = zeta(0)E(0)·1/Gamma(1+kappa) = -E(0)/(2Gamma(1+kappa)). Correct.
- Remainder: the banks give (log H)^{Re kappa-J-1} ∫_1^∞ u^{J-Re kappa} e^{-u} du for every J, and the circle gives e·2π(log H)^{Re kappa-J-1}. Correct.
  - The bound omits the factor |s^{-kappa}| <= |s|^{-Re kappa} e^{π|Im kappa|} (E4).
- Gap G2 (minor): "principal branch of (s zeta(s+1))^kappa". The paper's constraints on delta do not guarantee that s zeta(1+s) avoids (-∞,0] on |s| < delta. What is needed is the logarithm continued from 0, which exists because s zeta(1+s) ≠ 0 on the disc. Either say that, or add delta small enough that |s zeta(1+s) - 1| < 1.
- **False statement F1.** The displayed Hankel truncation bound (1/(2π)) e^{π|Im z|} ∫_X^∞ t^{-Re z} e^{-t} dt is false.
  - Direct computation: the two discarded banks give exactly E = -(sin πz/π) ∫_X^∞ t^{-z} e^{-t} dt.
  - At z = 1/2 this is (1/π)∫…, twice the stated bound. Sanity check: as X → 0 this recovers 1/Gamma(1/2) = 1/√π.
  - The correct constant is |sin πz|/π <= cosh(π Im z)/π.
  - The paper's constant is the one in Lemma 17 of arXiv:1606.04877, which I fetched and read: there it is e^{π|Im z|}/(2π), attributed to Lau–Wu Lemma 5. So the error is in that secondary quotation, or in Lau–Wu itself; I did not see the original.
  - The conclusion O(e^{-X/2}) is unaffected. Fix: replace 2π by π (or state the O only), and do not cite a secondary quotation for a constant.

**(f) The rest of Gamma.**
- Split at T_0 = exp(√log H).
- For |t| <= T_0: H^{Re s} <= exp(-c_0 √log H (1+o(1))).
- For |t| > T_0: the tail is ≪ T_0^{1/2-r+eps}.
- Both are O(exp(-c' √log H)). Correct.

**Main theorem constants.** All are consistent with the above. The error term O((log H)^{Re kappa - J - 1}) dominates the other errors: exp(-c' √log H), H^{-|s_0|/2}, and the horizontal segments, which vanish.

**Remark 3 (z = w = 0).**
- kappa = 1 and E(0) = 1.
- E'(0) = 0: I checked this by hand. d/dX[(alpha_0+alpha_1(1-X))(1-X/p)] at X = 1 equals 1/(p-1) - 1/(p-1) = 0.
- a_{1,1} = -(1/2)(log 2π + gamma - 1). This gives H/2 - (1/2) log H + (1/2)(1-gamma-log 2π).
- I fetched and read Montgomery–Soundararajan (arXiv math/0409258). Their (47) is 2 sum_{m<=h}(h-m)S({0,m}) = h^2 - h log h + Bh + O(h^{1/2+eps}), with B = 1 - C_0 - log 2π, attributed to Goldston, Glasgow Math. J. 32. Dividing by 2h gives exactly the Remark's formula. Their S({0,m}) is the same local product as f_p at z = w = 0. Citation verified.

## 3. Citations: hypotheses against use

- **Hardy–Riesz Thm 40 / Lemma 11:** not seen. The formula used is standard for r > 0 and c > max(0, sigma_a), and both hold here (c = 2 > 1 + theta). I cannot confirm the theorem number.
- **Montgomery–Vaughan Thms 6.6 and 6.7:** not seen in this reading. The statements used match my recollection of MV: a zero-free region with log(|t|+4); and for sigma > 1 - c/(2 log τ), |t| >= 7/8, |log zeta| <= log log τ + O(1) and 1/zeta ≪ log τ; and log((s-1)zeta(s)) ≪ 1 for |t| <= 7/8. The hypotheses are checked in §2(b). Confirm against the book.
- **Whittaker–Watson §12.22:** Hankel's integral. The 1/Gamma form with e^u u^{-z} is a standard consequence; the section number was not checked.
- **Lau–Wu Lemma 5:** seen only through the arXiv:1606.04877 quotation. The constant there is wrong by up to a factor 2 (F1).
- **Stirling:** used correctly. Only an upper bound for |chi| is needed near small |t|, and Gamma stays away from s = 0.
- **Goldston via MS (47):** verified (see Remark 3 above).
- **DDNS, Conrey–Keating, Friedlander–Goldston, Vaughan, Goldston–Suriajaya:** context only, not checked.

## 4. The numbers

1. **Independent recomputation at (0.5,0.5).**
   - Method: Sg(h) = C_0 prod_{p|h} f_p(k)/f_p(0); C_0 over p <= 2·10^6 with the tail exp(-kappa sum_{p>X} p^{-2}); sum_{p>X} p^{-2} from ∫ dt/(t^2 log t).
   - My M_2(H) - H/3 is -1.088112, -1.150171, -1.203473 at H = 10^4, 10^5, 10^6. Table: -1.088, -1.15, -1.203. Agrees.
   - My Taylor coefficients of Phi_2, from a Cauchy integral at radius 0.1, are: a_0 = -0.564495 (= -E(0)/2, E(0) = 1.128990), a_1 = -0.099473, a_2 = -0.529219, a_3 = -0.212219, a_4 = -0.329401.
   - My remainders after J = 3 are -5.33e-5, -1.96e-5 and -4.0e-6 ± 3e-6. The ±3e-6 comes from my tail treatment: a relative error eps in C_0 shifts M_2 by eps·H/3. The table's -5.33e-5, -1.94e-5, -1.20e-6 agree within that.
   - Expository: the value column has 3–4 significant digits, so the remainder column (quoted to 1e-6) cannot be reconstructed from the table. It would help to print the prediction or more digits.
   - At H = 10^6 the remainder is sensitive to C_0 at relative accuracy ~4e-12. The paper's tail treatment plausibly achieves this (the O(p^{-3}) tail is ~1e-14), but it should be stated as an error budget.
2. **The remainders do not test the error exponent (gap N1, about the interpretation only).**
   - At (0.5,0.5) the next terms of the expansion are j=4: +7.9e-5, +3.4e-5, +1.7e-5 and j=5: -5.3e-5, -1.8e-5, -7.7e-6.
   - The observed remainder has the *opposite sign* to the j = 4 term, and adding that term makes the H = 10^4 residual worse.
   - The sizes are consistent with O(L^{kappa-4}). But the expansion is already near its optimal truncation (a_j grows like ~2^j and 1/Gamma(kappa+1-j) like j!), and power-saving contributions (~H^{-1/2}) are comparable.
   - The paper correctly says "data, no budget". It should also not be read, or presented, as confirming the exponent Re kappa - J - 1.
3. **Pole-series truncation at |m| <= 30 has no error estimate, and it grows like H^{sigma_p} (gap N2).**
   - I computed the omitted terms for 31 <= |m| <= 120.
   - At (1.8,1.8), p = 2 (sigma_2 = 0.696), H = 10^6: the sum is 2.8e-3 and the sum of absolute values is 2.2e-2. The tabulated remainder is 6.6e-2, so this is ~4%, and it grows with H.
   - At (√2,-√2): ~1.0e-5 against a remainder of 1.7e-4.
   - As a sanity check, the m = 0 term at (1.8,1.8), H = 10^6, is -6843.86 against the tabulated value -6844, and the decade ratios of the values (4.96, 4.98) match 10^{0.696} = 4.97.
4. **(1.8,1.8): not in the asymptotic regime.**
   - With s_{3,0} = 0.0701 (I confirmed the paper's "about 0.07"), the Taylor radius of Phi is 0.07, so the expansion needs log H ≫ 14. At H <= 10^6, log H <= 13.8.
   - The paper says this qualitatively. The row is therefore not evidence for the theorem, and it should say so.
   - Similarly, at (1.5,1.5) and (1.2,1.9) the real poles at -0.262 and -0.25 contribute ~H^{-0.26}, which is of the order of the tabulated remainders.
5. **Kappa values:** 0.25, 0.25, 0.18, 0.64, -1 are all correct. At (√2,-√2), every c_{2,j} vanishes because 1/Gamma(-j) = 0. Correct.

## 5. What is not said

- The constant C_1 and the factor e^{π|Im kappa|} are not named.
- "E ≪ log" should be (log)^2.
- The theorem's O-constant depends on delta, which goes to 0 as |zw| → p from below and as zw → p. The Remark's non-uniformity statement is correct.
- The Lean verification of the two identities was not checked here.

## Ranked summary

**Fatal** (a statement is false):
1. F1 — (e), the Hankel truncation inequality with 1/(2π)·e^{π|Im z|}. It is false: the exact tail is (sin πz/π)∫…, which at z = 1/2 is twice the bound. It is copied from the quotation of Lau–Wu Lemma 5 in arXiv:1606.04877 (Lemma 17), so the defect may lie in that source. **No consequence for the theorem**, since O(e^{-X/2}) still holds. Confidence: high.

No false statement was found that the main theorem depends on.

**Gap:**
1. G1 — (b), "In Re s > -1/2, DK_r has [only] …". Unproved unconditionally: zeros of zeta with Re rho > 1/2 would add branch points. Restrict the sentence to the region to the right of C. Not used. Confidence: high.
2. N2 — the |m| <= 30 truncation of P_2 in the table has no error estimate. At (1.8,1.8), H = 10^6, it is ≈ 3e-3 (absolute-value bound 2e-2) against a remainder of 6.6e-2, and it grows like H^{0.696}. Confidence: medium-high.
3. N1 — the remainder column is consistent with the theorem but does not test its error exponent: at (0.5,0.5) the sign is opposite to the next term. The (1.8,1.8) row is outside the asymptotic regime (log H < 1/0.07). The C_0 accuracy needed at H = 10^6 (~4e-12) is not budgeted. Confidence: high.
4. G2 — "principal branch" of (s zeta(s+1))^kappa on |s| < delta is not guaranteed by the stated constraints. Use the logarithm continued from 0. Confidence: medium.
5. Citations not verified from the source in this reading: Hardy–Riesz Thm 40/Lemma 11; MV Thms 6.6/6.7 (content consistent with my recollection); WW §12.22 section number; Lau–Wu original.

**Expository:**
1. E1 — §5 Context: Sg is the *normalised ratio* of the conjectured correlation main term to the product of single means, not "the main-term constant". At z = w = 0 the sum over z^Omega w^Omega is trivial.
2. E2 — "oscillating terms": the m = 0 term is real and non-oscillating when zw > 0, and it dominates.
3. E3 — E ≪ (log)^2 when |zw| >= 3, not log (absorbed into eps).
4. E4 — the Hankel remainder bound omits e^{π|Im kappa|}, and C_1 (= |kappa|) is unnamed.
5. E5 — the table's value column is too coarse to reproduce the remainder column. Print the prediction.

## What I checked and what I did not

- **Checked:**
  - All of Lemma 1, symbolically by hand and numerically (identity and brute-force density).
  - Lemma 2's asymptotics and pole locations.
  - Each step (a)–(f): the constraints on c_0 and delta, the bounds on Gamma, the horizontal segments, the residues at s = 1 and s_{p,m} and their convergence, the Hankel branch matching, orientation, truncation and remainder, and the Gamma tail.
  - c_{r,0} and E(0).
  - The z = w = 0 specialisation against MS (47), read.
  - The table's kappa values.
  - An independent recomputation of the (0.5,0.5) row.
  - The size of the m-truncation for two rows and the m = 0 term for (1.8,1.8).
- **Not checked:**
  - The Lean files.
  - The repository's scripts/table.py.
  - The rows (1.5,1.5), (1.2,1.9) and (√2,-√2) in full: only magnitudes and the pole tail for the last.
  - Hardy–Riesz, Whittaker–Watson and the MV book, which I did not open.
  - Lau–Wu's original Lemma 5, which I saw only in its arXiv:1606.04877 quotation.
