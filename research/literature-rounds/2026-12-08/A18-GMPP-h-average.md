# A18 — Grimmelt–Merikoski–Pandey–Pascadi: where the h-average enters, and how much of it is needed

Literature round, 2026-12-08. The format follows `prompts/06-literature-round.md`. Directed by J. Reichardt (the session
agent set the task). Written by Claude (claude-opus-5-5). **Nobody outside this session has read this report.**

**Object.** L. Grimmelt, J. Merikoski, M. Pandey, A. Pascadi, "Primes and the Möbius function over quadratic
polynomials", arXiv:2610.41356 v1 (30 Oct 2026), 61 pp. ("GMPP" below). It is a fresh, unrefereed preprint with an AI-use
statement (l. 190–193). By AGENTS rule 11 it is **not "known"** in this repository. Nothing below makes it known. A
model reading the paper is not a verification of it.

**Method.**
- The PDF was fetched with curl from `https://arxiv.org/pdf/2610.41356` (sha256 `a5bbd01a8fa3e6a8…f921fddf54c`) and
  converted with `pdftotext -layout`. "l. n" means line n of that output, which has 3880 lines.
- A17's line numbers come from a different extraction and differ from these. A17 has "hard barrier at 1/3" at l. 105;
  here it is l. 91.
- Exponent bookkeeping marked *(our arithmetic)* was done here by hand. No script was used, because no constant is
  quoted. The bookkeeping repeats the paper's own size estimates with the averaging set changed. It is not a proof.

**What was read.**
- §1, the whole of §2 (including both proof sketches), §3, §4, §5.1–5.2 and the statement of §6.
- From §7: Definition 2, Lemma 7.1, Lemma 7.5 (statement and first line), Lemmas 7.7 and 7.8.
- The **whole of §8** (the Type II proof).
- From §9: Lemma 9.1. From §10 and §11: the opening propositions. §12 in full.
- **Not read:** §5.3 to the end of §5 (the quadratic-reciprocity computation, l. 999–1640), Lemmas 7.2–7.4 and 7.6
  (proofs), and the sieve constructions in §10.1–10.3 and §11.1–11.3.

**Status marks.**
- **read**: I opened the text and saw the statement myself. "Read" is not "checked": I did not verify any proof.
- **read (cited)**: I saw the statement quoted inside a source I opened.
- **memory, unverified**: not checked in this round. It may not be cited.
- **our analysis**: an argument made here, with no source found. It is not a theorem.

---

## Headline (read this first)

1. **Where the average enters (read).** GMPP state every arithmetic proposition for an arbitrary weight γ_h on
   h ≤ H (l. 236–252). "Almost all h" is that weighted bound, dualised.
   - The h-average is used **structurally** in two places: the Type II estimate (Prop 2.4, §8) and the factorable
     Type I estimate (Prop 2.2, §5, needed only for the asymptotic, Thm 1.1).
   - In both, the step is the same. A Cauchy–Schwarz with h outside replaces γ_h by a **smooth** weight in h, and the
     smooth h-sum is then summed exactly (§8.3–8.4) or by Poisson summation (§5.2).
   - Type I (Prop 2.1) and Type I₂ (Prop 2.3) are "essentially pointwise in h" (l. 151). They use the average only to
     compare an h-independent model with the singular series S_h. That use is an artefact of the model.
2. **Correction to A17, ROADMAP §2.28 and LITERATURE.md's GMPP26 row (read).** GMPP's **Type II estimate uses no
   spectral theory**: no Kuznetsov formula, no Kloosterman sums, no eigenvalue bound. It uses:
   - "Voronoi summation" proved by Poisson summation in the two square-root variables (Lemma 7.1, l. 1859–1862);
   - the classical additive large sieve (Lemma 3.2);
   - complete Gauss-type sums (Lemma 7.5);
   - lattice-point and unit-group counting (Lemmas 7.6, 7.7).

   The binary quadratic form is "morally like a Fourier coefficient of a GL(2) modular form" (l. 163–164, l. 441–445).
   That is the authors' heuristic, not a tool they apply. GL(2) spectral input (Selberg's 3/16 bound) appears only in
   the Type I₂ estimate (§6, l. 1648). In A17's catalogue GMPP belongs under "an average over a second free variable,
   plus Poisson/Voronoi for quadratic forms", not under "GL(2) spectral theory after Cauchy–Schwarz".
3. **Where 1/3 comes from (our analysis of §8; read in substance).** The Type II range X^{1/2}/H < N < H^{1/2} has an
   end at each side, and **each end is the diagonal of a Cauchy–Schwarz step**:
   - the lower end is the diagonal n₁ = n₂ of the first Cauchy–Schwarz (over m);
   - the upper end is the diagonal u₁ = u₁′ of the third Cauchy–Schwarz, which separates u₁ and u₂ (l. 2663).

   Both ends depend on the averaging set only through its **size** s: the range is X^{1/2}/s < N < s^{1/2}, so it is
   non-empty only if s > X^{1/3}. The second Cauchy–Schwarz (over h) is what makes the argument possible. It costs a
   factor (box size)/s, so the averaging set must fill an interval or a progression almost completely, up to a factor
   X^{−η/200}.
4. **Q2 answer, in short.**
   - (a) A short interval [h₀, h₀ + H′] should work exactly when H′ ≥ X^{1/3+ε}, at any height h₀ ≤ X^{1/2}. This is
     inference, not checked against Lemma 7.1's archimedean conditions in detail.
   - (b) Sparse sets fail at the second Cauchy–Schwarz by the factor (box)/|S|. Progressions are like intervals of
     length H/q. The family h = h₀m² gives the norm form x² + h₀y², where primes are classical (Hecke), so it carries
     no new information.
   - (c) A weighting concentrated near one h fails by the factor (box)·‖γ‖₂²/‖γ‖₁².
5. **Q3 and Q5 (read).** The paper says nothing about a single h. It states no condition that would suffice: no Type II
   range, no spectral hypothesis, nothing under GRH or Selberg's conjecture. It has **no conditional result** that
   reaches smaller H. Two unverified side remarks in the paper concern only the exponent 2/5 and the size of the
   exceptional set (Q5).
   - At a single h the Type II range is **empty for a structural reason** (our analysis): the first-Cauchy–Schwarz
     diagonal needs N > X^{1/2}, which is the density barrier of l. 85–90. Every lemma of §7 assumes N < X^{1/2}
     (Lemma 7.8, l. 2325–2327).
6. **Q4 (read and our analysis).** A17's claims about GMPP check out against the text (§D below), with the correction in
   item 2. GMPP compare with the reducible case themselves (l. 117–125). On average over h, the twin analogue n(n + h)
   is *easier*: MRT reach H ≥ X^{8/33+ε} for Λ(n)Λ(n+h), and H growing arbitrarily slowly for μ(n)μ(n+h). In the authors'
   words, the irreducible case "appears to be significantly harder" (l. 124). Nothing in GMPP carries over to a fixed
   shift of the primes.
7. **Most promising weakening (our analysis, §F).** GMPP prove the off-diagonal bound (8.2) for N < H^{1/2}. Extending it
   to N < H^θ with θ > 1/2 would push the threshold to H > X^{1/(2(1+θ))}, and θ → 1 gives X^{1/4}.
   - The paper's route **cannot** do this. Its third Cauchy–Schwarz has a diagonal of size ≍ N⁴H, which exceeds the
     target N²H² once N > H^{1/2}.
   - What would be needed is a bilinear treatment of Σ_{u₁ ≡ θu₂ (Δ)} Q₁(u₁)Q₂(u₂): a correlation of two
     quadratic-form representation functions along a lattice. Candidate tools: Voronoi on both sides, after which the
     sum over a mod Δ becomes a complete sum; the delta method for the resulting quaternary congruence; or spectral
     averaging over the matrices (n₁ n₂; n₃ n₄) of determinant Δ.
   - Even θ = 1 stops at X^{1/4}. It remains an h-average and stays in A17's cell (two variables, one prime condition).

---

## A. Q1 — Exactly where and how the h-average enters

### A.1 The set-up (read)

- **Sequences.** a_n^{(γ)} = Σ_{k+h=n} γ_h σ₁(k), where σ₁(k) = f(k/X)·1[k = □] is the smoothed indicator of squares.
  The model is b^{(γ)} with σ₀, the major-arc model of the squares with moduli r ≤ R = X^{η/100}. Their difference is
  w^{(γ)} (Definition 1, l. 221–252). The weight γ_h is divisor-bounded and supported on h ≤ H.
- **Prop 2.4 (Type II), l. 286–293.** Assume ν ≤ 1/6 − 2η, H = X^{1/2−ν}, X^{ν+η} < N < X^{1/4−ν/2−η} = H^{1/2}X^{−η},
  and MN = X. Then Σ_{m∼M} Σ_n α_m β_n w_{mn}^{(γ)} ≺≺ H X^{1/2} R^{−1/4}. The range is non-empty for H > X^{1/3+2η}
  (l. 284).
- **"Almost all h".** Theorems 1.1 and 1.2 are deduced from bounds of the form Σ_h γ_h(…) (Props 10.1, 11.1,
  l. 3255–3270 and l. 3491–3517), with an exceptional set ≪ H/(log X)^C. The logarithmic power comes from Siegel–Walfisz
  in the comparison with the model (Lemma 9.1, l. 3022–3060), not from the Type II estimate.

### A.2 The three Cauchy–Schwarz steps of §8 (read; summarised in the authors' sketch, §2.5, l. 420–533)

**1. First Cauchy–Schwarz, over m (l. 2367–2380).** This gives U(N) = Σ_{n₁,n₂} β β Σ_m w_{mn₁} w_{mn₂}. The target is
U(N) ≺≺ N H² R^{−1/2} (8.1).
- **Diagonal n₁ = n₂ (l. 2395–2416).** U₀ ≺≺ H X^{1/2} + H²R². The term H X^{1/2} comes from h₁ = h₂, x₁ = x₂. It is below
  the target iff N > X^{1/2}/H, which is the **lower end** of the Type II range (l. 445–447).
- **Off-diagonal (l. 2421–2450).** Write n₀ = (n₁, n₂). Eliminating m gives **n₂k₁ − n₁k₂ = n₁h₂ − n₂h₁** with k_i = x_i²,
  i.e. a representation of u = n₁h₂ − n₂h₁ by the indefinite binary quadratic form n₂x₁² − n₁x₂², with x_i ≍ X^{1/2}.
  The count is Q(u; n, κ) (Definition 2, l. 1764–1775).
- **Pseudo-diagonals n₀ > R³** are bounded trivially (Lemma 8.1, l. 2453–2505). This uses H > N (l. 2483).

**2. Second Cauchy–Schwarz, over (h₁, h₂) (l. 2507–2541).** This is the step the question is about.
- A smooth weight ψ((n₁h₂ − n₂h₁)/U) is inserted, with U = HN/n₀. Cauchy–Schwarz with (h₁, h₂) outside gives
  U₁(N, n₀, κ) ≺≺ (H/n₀^{1/2}) V^{1/2}.
- In V, **γ has disappeared**. Before the square is expanded, (h₁, h₂) is extended to all of ℤ² with a smooth majorant
  ψ(h₁/(UR^{−4})), and the congruence h₁ ≡ −κ (mod n₀) is dropped (l. 2539–2541).
- After this, h₁ and h₂ are free integer variables in a smooth box.
- **Diagonal n₁n₄ = n₂n₃ (V₀, l. 2547–2572):** V₀ ≺≺ N²H²/(n₀³R²), using the L² bound of Lemma 7.8 for Q.
- **Off-diagonal (§8.4, l. 2573–2700).** The change of variables (u₁, u₂) = (n₁h₂ − n₂h₁, n₃h₂ − n₄h₁) has
  determinant Δ = n₁n₄ − n₂n₃. Integrality of (h₁, h₂) becomes **the single congruence u₁ ≡ θ_n u₂ (mod |Δ|)** with
  (θ_n, Δ) = 1 (l. 2586–2599). **This is where the smoothness in h is used:** because h₁ and h₂ run over all integers
  with smooth weights, the sum over (h₁, h₂) becomes an exact sum over the lattice {u₁ ≡ θu₂ (Δ)}.
- The archimedean weight on h₁ is removed by Fourier inversion (l. 2614–2625), and the congruence is expanded in
  additive characters a mod Δ (l. 2632–2640).

**3. Third Cauchy–Schwarz, separating u₁ and u₂ (l. 2663–2700).** This gives |V₁| ≺≺ (Σ₁,₂ Σ₃,₄)^{1/2}, where
Σ₁,₂ = Σ_n |Δ|^{−1} Σ_{a mod Δ} |Σ_u ψ(u/U) e(ξu) Q(u) e_d(bu)|², grouped by the conductor d | Δ. The target is
Σ₁,₂ ≺≺ N²H²/(n₀³R) (8.6). It is then bounded in two regimes:
- **Large conductors d > D = X^{η/16}N/n₀ (§8.5, l. 2774–2804).** The additive large sieve with the L² bound of Lemma 7.8
  gives Σ_{>D} ≺≺ R²N⁴H/n₀⁵ + (small). The first term is admissible **iff N² < H** up to X^{O(η)}. This is the **upper
  end** of the Type II range: "by the Type II range assumption N ⩽ X^{1/4−ν/2−η}" (l. 2803).
- **Small conductors d ≤ D (§8.6, l. 2806–2934).**
  - Voronoi (Lemma 7.1) is applied to Σ_{u ≡ a (d)} ψ(u/U)Q(u). Its main terms cancel against the model σ₀ (Lemma 7.4,
    l. 2866–2880).
  - The dual frequencies (t₁, t₂) satisfy |n₁t₁² − n₂t₂²| ≤ M ≍ T²d²n₀N/H (l. 2885–2898). They are counted by Lemma 7.6,
    and the complete sums are bounded by Lemma 7.5 (square-root size).
  - The result is Σ_dual ≺≺ X^{2ε+η/16} HN⁴/n₀³, admissible "since N²/H < X^{−2η}" (l. 2933). This is again **N² < H**.

**Which tool is applied (read).**
- Voronoi for binary quadratic forms is "underneath, Poisson twice" (l. 503; Lemma 7.1, proof l. 1859–1862: "Applying
  the Poisson summation formula to the sums over k₁, k₂"). It is valid only because the square roots x₁, x₂ carry the
  smooth weight f.
- The additive large sieve (Lemma 3.2, l. 557–561).
- Elementary complete sums (Lemma 7.5).
- The ℓ^∞ bound for Q comes from unit counting in ℚ(√(n₁n₂)) (Lemma 7.7, l. 2297–2323). This is the only place the
  ring structure of the form appears, and it gives only an upper bound.
- **No Kuznetsov formula, no Kloosterman sums, no exceptional-eigenvalue large sieve** appear in §7–§8. A grep of the
  whole text for "Kuznetsov" and "Kloosterman" finds nothing.
- Selberg's 3/16 bound is used in §6 only (Type I₂, via Grimmelt–Merikoski [7, Thm 1.4] with θ = 1/4, l. 1648).

**Where "H ≥ X^{1/3}" comes from (read).** The lower end N > X^{1/2}/H (first Cauchy–Schwarz diagonal) and the upper end
N < H^{1/2} (large sieve and small conductors) together need X^{1/2}/H < H^{1/2}, i.e. H > X^{1/3} (l. 284, l. 168).
"We face a hard barrier at 1/3" (l. 91).

### A.3 The upper end is a Cauchy–Schwarz diagonal, not a weakness of the large sieve (our analysis)

Parseval over a mod Δ gives Σ_{a mod Δ} |Σ_u c_u e(au/Δ)|² = |Δ| Σ_{u ≡ u′ (Δ)} c_u c̄_{u′} ≥ |Δ| Σ_u |c_u|² on the
diagonal u = u′. The off-diagonal of this Parseval sum is not sign-definite, so this "≥" is the diagonal heuristic, not a
proof.

Q is a smoothed representation count with about U/N = H/n₀ representations in |u| ≤ U, so Σ_u |Q(u)|² ≳ H/n₀
heuristically. The σ♭ = σ₁ − σ₀ cancellation leaves the L² size of the σ₁σ₁ part, which is of this order (Lemma 7.8 gives
the matching upper bound).

Summing over (n₁, n₂, n₃, n₄) with weight 1/|Δ| (each n's sum is ≍ (N/n₀)⁴):

  Σ₁,₂ ≳ (N/n₀)⁴ · H/n₀,  against the target N²H²/(n₀³R),

which is admissible only for N² ≲ H. So at the upper end the large-sieve bound is **sharp**. The barrier N < H^{1/2} is
the diagonal of the third Cauchy–Schwarz itself, and a better large sieve cannot move it. Any extension must avoid
separating u₁ and u₂.

### A.4 The h-average in the factorable Type I estimate (read; needed only for Theorem 1.1)

- Prop 2.2 (l. 262–270) needs D₁ ≤ X^{1/2−ν−η}, D₂ ≤ X^{3/8−3ν/4−η} and D₁^{5/2}D₂³ ≤ X^{2−η}.
- The proof (Lemma 5.2, l. 787–996) applies Cauchy–Schwarz "with d₁, h outside and d₂, t inside". It then inserts
  ψ₀(h/H) and, "moving the sum over h to the end", applies Poisson summation in h modulo d₁gbb′ (l. 941–955). The dual
  variable has ℓ ≤ X^ε D₁D₂²/(gH).
- The sketch (l. 317–330) says the same: "moving the smooth sum over h inside … We apply Poisson summation again in the
  h-variable". The condition D₂ < H^{3/4} (l. 408–416) measures how much h-average this step needs.
- Theorem 1.2 (the lower bound) does not use Prop 2.2 (l. 3517).

### A.5 The pointwise estimates (read)

- **Prop 2.1** (l. 654–691). The Poisson step is pointwise in h. γ enters only through Σ_{R<r≤D} r^{−1}|Σ_h γ_h(−h/r)|,
  which is bounded by Heath-Brown's quadratic large sieve. This is the cost of an h-independent model σ₀.
- **Prop 2.3** (l. 1666–1756) uses Theorem 6.1 for each h, with the sum over h outside the absolute value (Σ₁,
  l. 1676–1683).
- **Lemma 9.1** (l. 2970–3096) again uses the h-average only for the model comparison: the quadratic large sieve, and
  Cauchy–Schwarz over h for medium moduli.

---

## B. Q2 — How small can the averaging set be?

All of B is **our analysis**: the exponent bookkeeping of §8 redone with the averaging set changed. The paper does not
discuss any of these variants.

**The general rule.** Replace γ by a weight supported on a set S of size s inside a box (interval) of length B. In the
paper, S = [1, H] and s = B = H. Then:

| step | requirement | source in §8 |
|---|---|---|
| 1st CS diagonal (n₁ = n₂, h₁ = h₂) | s·X^{1/2} < N s² R^{−1/2}, i.e. **N > X^{1/2}/s** | l. 2395–2416 |
| 2nd CS (over h) | U₁ ≲ s·V^{1/2} with V ≥ V₀ ≍ N²B²/R² (V does not see S), against the target N s² R^{−1/2}: **s ≳ B R^{−1/2}** | l. 2526–2572 |
| 3rd CS diagonal (u₁ = u₁′) | N⁴·s ≲ N² s², i.e. **N < s^{1/2}** | l. 2663, 2774–2804, 2933 |
| Lemma 8.1, Lemma 7.1 size hypotheses | N < s (pseudo-diagonal count S(u) ≪ H/N; dual-frequency ranges) | l. 2483, l. 2826–2835 |

So a "box-like" set of size s > X^{1/3+ε} is necessary and, by this bookkeeping, plausibly sufficient. A set that does
not fill its box loses B/s at the second Cauchy–Schwarz. R^{1/2} = X^{η/200} is tiny, so this means density
≥ X^{−o(1)}.

**(a) A short interval [h₀, h₀ + H′].**
- After the second Cauchy–Schwarz the h-box has side H′.
- u₁ = n₁h₂ − n₂h₁ lies in a window of length ≍ H′N centred at h₀(n₁ − n₂). That calls for a bump of width H′N at height
  h₀N, i.e. T ≍ h₀/H′ in Lemma 7.1. The condition X^ε T d N R < U = h₀N then needs d < H′X^{−ε}R^{−1}, which holds in
  §8.6 (d ≤ D ≍ X^{η/16}N with N < H′^{1/2}).
- The L² mass of Q over the window is ≍ H′ if the representations equidistribute in short windows. That is plausible,
  but Lemma 7.8 is stated only for |u| ≤ U centred at 0, so it is **unchecked**.
- Then the three conditions read X^{1/2}/H′ < N < H′^{1/2}, giving **H′ > X^{1/3+ε}**, the same barrier.
- In words: at the level of exponents, the height of the interval does not matter, only its length. Whether
  Lemmas 7.1 and 7.8 go through for an off-centre window, and for h₀ up to X^{1/2}, is not checked.

**(b) Sparse sets.**
- *A progression h ≡ a (mod q), size H/q.* The paper already handles one congruence h₁ ≡ −κ (mod n₀), but drops it by
  positivity at a cost of n₀ (l. 2539–2541), which is affordable only for n₀ ≤ R³.
  - Keeping the congruence instead puts u in a progression mod q: Voronoi with modulus qd, and dual ranges larger by
    about q².
  - The diagonal bookkeeping then reads s = H/q, so **H/q > X^{1/3+ε}**. Lemma 7.1's X^{1/2} > X^ε d n₀ becomes
    roughly qN < X^{1/2}. Unchecked.
- *Squares or h = h₀m², m ≤ M.* There is no smoothing in h. The second Cauchy–Schwarz loses B/s = H/M ≥ H^{1/2}, which
  is fatal. The union over m of {n² + h₀m²} is the norm form x² + h₀y² of ℤ[√−h₀], whose primes are counted by Hecke
  L-functions (**memory, unverified**: classical). So this family would add nothing new even if the argument worked.
- *Unstructured sparse S.* It fails at the second Cauchy–Schwarz by the factor B/s, unless a Poisson or Voronoi formula
  exists for h ∈ S. That is available only when S is an interval or progression, or the value set of a polynomial
  (which brings in another quadratic form).

**(c) A weight concentrated near a single h₀.**
- What matters is the "participation number" s_eff = ‖γ‖₁²/‖γ‖₂² and the box B containing the support. The second
  Cauchy–Schwarz costs B/s_eff.
- A smooth bump of width H′ around h₀ is case (a): H′ > X^{1/3+ε}.
- A weight with a spike at h₀ plus a flat background on [1, H] proves nothing about h₀. The Type II estimate bounds the
  weighted sum by H X^{1/2}R^{−1/4} whatever the weight is (Prop 2.4). So the exceptional set is ≫ H R^{−1/4}, and the
  spike is lost.

**Smallest averaging set the argument structurally needs:** an interval, or a progression of small modulus, containing
s ≥ X^{1/3+ε} values of h, filled to density ≥ X^{−O(η)}. The paper proves the theorem only for initial intervals
[1, H] with H ≤ X^{1/2+o(1)}, and for H up to X/2 in Theorem 1.2. Cases (a) and (b) above are inferences.

---

## C. Q3 — What at a single fixed h (e.g. Landau's n² + 1)?

**Read.** Nothing.
- Every theorem is "for all but ≪ H/(log X)^C values of h ≤ H", or a sum over h (Thm 1.3, l. 108–116).
- The paper states no hypothesis under which its method would give a fixed h: no Type II range, no Selberg eigenvalue
  conjecture, no Kloosterman-sum bound.
- The only single-h content is that Type I and Type I₂ are pointwise (l. 151), with levels X^{1/2−η} (Prop 2.1) and
  D₂ = X^{1/4−η} for the τ-weighted sum (Prop 2.3). By the parity barrier (Ford–Maynard Thm 2.1, as in A17), this kind
  of information alone gives no asymptotic and no lower bound for primes.

**Our analysis: what a single h would need.**
1. **The density barrier.** With s = 1 the first-Cauchy–Schwarz diagonal needs N > X^{1/2+η}: the inner variable must be
   longer than 1/density of {n² + h ≤ X}. The paper names this obstacle: "the density barrier has been overcome only for
   factorizing polynomials such as X² + Y⁴ … and X³ + 2Y³" (l. 85–90). So a single-h Type II sum must have
   M < X^{1/2} < N.
2. **What the off-diagonal becomes.** Σ_{n₁≠n₂∼N} β_{n₁}β_{n₂} r_{n₁,n₂}(h(n₁ − n₂)), where r counts representations by
   n₂x₁² − n₁x₂² with x_i ≍ X^{1/2}.
   - The discriminant 4n₁n₂ ≥ 4X exceeds the square of the variable range. Each r is typically 0 or 1, and there is
     no free shift to smooth over.
   - Every lemma of §7 assumes N < X^{1/2} (Lemma 7.8, l. 2325–2327; Lemma 7.1 needs X^{1/2} > X^ε d n₀).
   - So the §7–§8 machinery is **out of range**, not merely weaker.
3. **Conclusion.** Removing the h-average is not a weakening of GMPP's argument. It is the density-barrier problem of
   Friedlander–Iwaniec for X² + Y⁴, in a setting where the sequence has no norm-form structure. A17's phrase "at a
   single h the method gives nothing" is correct, and the reason is the first diagonal, before any harmonic analysis.

---

## D. Q4 — k² − 1, the shifted primes, and A17's claims checked against the paper

**The reducible case in the paper (read).** The paper compares itself only on average over h: "replacing n² + h by
n(n + h)", the analogue of (1.1) holds for H ≥ X^{8/33+ε}, and the analogue of Thm 1.3 for H growing arbitrarily slowly
(MRT [16, 17]), "thus … the irreducible case n² + h appears to be significantly harder" (l. 117–125). h = −1 and
negative h are not treated. γ is supported on 1 ≤ h ≤ H.

**k² − 1 (our analysis).**
- A result averaged over negative h ∈ [−H, −1] would contain the ≍ H^{1/2} reducible members h = −m² inside its
  exceptional set, and so would say nothing about any one of them.
- For h = −1 the prime question is empty: k² − 1 is prime only for k = 2. The parity question is
  λ(k − 1)λ(k + 1), i.e. two-point Chowla, which is the territory of Tao and MRT, not of GMPP.

**The shifted primes (our analysis).** Run GMPP's first Cauchy–Schwarz on a_k = Λ(k − 2), k = mn. The inner sum is
Σ_m Λ(mn₁ − 2)Λ(mn₂ − 2). That counts primes (p₁, p₂) with **n₂p₁ − n₁p₂ = 2(n₁ − n₂)**: a binary linear prime-pair
problem whose shift is fixed by (n₁, n₂).
- In GMPP the right-hand side n₁h₂ − n₂h₁ carries free h's, which the second Cauchy–Schwarz smooths. Here there is
  nothing to smooth.
- In GMPP the left-hand variables are smooth square roots, to which Poisson applies (Lemma 7.1). Here they are primes.
- So both of GMPP's smooth structures are missing.
- With a free shift, Λ(k − h) averaged over h, the h-average is restored, but that is the MRT setting, where much
  smaller H is already known (read (cited), l. 117–122).

**A17's claims, line by line.**

| A17 claim (§D 2(a)–(c), headline 2 and 4) | verdict |
|---|---|
| Type II range X^{ν+η} < N < X^{−η}H^{1/2} | **confirmed**, l. 286–291, l. 427 |
| r in r² + h is smooth; after Cauchy–Schwarz the off-diagonal is a representation count of n₁r₂² − n₂r₁² | **confirmed**, l. 162–163, l. 435–444, l. 2437–2441 |
| "automorphic, hence Voronoi/Kuznetsov apply" | **partly wrong.** Voronoi is proved by Poisson in the square roots (l. 503, l. 1859–1862). Kuznetsov is not used. "Automorphic" is the authors' heuristic ("morally", l. 163, l. 441). |
| headline: "GL(2) spectral theory + Voronoi" as GMPP's mechanism; LITERATURE.md: "spectral Type II" | **wrong for the Type II estimate.** Spectral input (Selberg 3/16) is used only in Type I₂ (§6, l. 1648). |
| the second Cauchy–Schwarz is over h and creates the smooth sums | **confirmed**, l. 163–165, l. 2526–2541. It is the second of three; the third (l. 2663) gives the upper end of the range. |
| Type II non-trivial only for H ≥ X^{1/3+ε}; hard barrier at 1/3 | **confirmed**, l. 91, l. 168, l. 284 (A17 cites "l. 105" from another extraction) |
| at a single h the method gives nothing | **confirmed** (no single-h statement). Reason: the first-Cauchy–Schwarz diagonal, §C. |
| Type II range ends at H^{1/2}X^{−η} ≤ X^{1/4} | **confirmed**, l. 290 |
| h > 0 only; k² − 1 not covered | **confirmed** |
| for k = p + 2 the off-diagonal is Σ_m Λ(n₁m − 2)Λ(n₂m − 2): no smooth variable after Cauchy–Schwarz | **consistent with the paper** (an analogy, not in the paper). Refinement: GMPP use two smooth structures, the square roots (Poisson) and h (the second Cauchy–Schwarz). The twin analogue lacks both. |

**Proposed correction** (for the session agent; this report edits nothing else). In A17 headline 1(b) and 2, in ROADMAP
§2.28 "GL(2) spectral theory after Cauchy–Schwarz", and in the LITERATURE.md GMPP26 row, replace "spectral Type II" by
"Type II from the h-average plus Poisson/Voronoi for binary quadratic forms; spectral input (Selberg 3/16) only in
Type I₂". Duke–Friedlander–Iwaniec and Merikoski may well use spectral theory, but that was not checked here.

---

## E. Q5 — Conditional results, and remarks reaching smaller H

**Read.**
- **The paper has no conditional theorem.** There is no GRH, no Selberg eigenvalue conjecture and no hypothesis on
  Kloosterman sums.
- Remarks that change exponents or ranges:
  1. l. 115–116, footnote: "A quick check with ChatGPT 6 Pro indicates (unverified) that the exponent 2/5 can be improved
     to 0.391, replacing the lower bound 0.098 by 0.0001953." This is unverified by the authors' own statement and
     stays above 1/3.
  2. l. 168–170: for E_k-numbers (k ≥ 2) and X^ε-smooth numbers, "the analogue of Theorem 1.2 in the extended range
     H ≥ X^{1/3+ε}". No proof is given. The floor is still 1/3, because only Type II is used.
  3. l. 170–172: "it should be possible to obtain a power saving bound for the exceptional set using the new OpenAI
     breakthrough on Landau-Siegel zeros". No source for that breakthrough was opened here (**not read**), and the
     remark concerns the exceptional set, not H.
  4. Thm 1.4 (τ₃ over n² + h, ν < 1/18, l. 128–134): "the proof is omitted as the details are standard but laborious".
- Within the argument, Selberg's eigenvalue conjecture (θ = 0 instead of 1/4 in Theorem 6.1) would only improve the
  pointwise Type I₂ level. It would not touch the h-average. That is inference from Theorem 6.1's shape (l. 1656–1664),
  not stated by the authors.

---

## F. Our analysis — the most promising weakening of the h-average

**Everything in this section is our analysis. None of it is a theorem, and none of it has been read by a specialist.**

### F.1 The hypothesis

Let H = X^{1/2−ν}, 0 < ν < 1/4, η small and R = X^{η/100}. Let n₀ ≤ R³ and κ mod n₀, and let β be divisor-bounded and
supported on square-free integers. Let V₁(H, N, n₀, κ) be the off-diagonal (Δ_n ≠ 0) part of the second-Cauchy–Schwarz
sum V of GMPP §8.3–8.4 (l. 2526–2537, l. 2600–2612).

> **hyp_GMPP_offdiag(θ).** For all X^{ν+η} < N < H^θ X^{−η}:
> V₁(H, N, n₀, κ) ≺≺ N²H² / (n₀³ R)   (GMPP's (8.2), off-diagonal part).

- **GMPP prove θ = 1/2** (§8.5–8.6). They prove it through (8.6), which by §A.3 cannot hold for N > H^{1/2}.
- **Consequence (inference; to be re-checked).** Prop 2.4 would extend to X^{ν+η} < N < min(H^θ, H^{1−ε}). The extra cap
  H^{1−ε} is needed because Lemma 8.1 and Lemma 7.1 use N < H, and V₀ was checked only for N < H. The range is
  non-empty iff **H > X^{1/(2(1+θ))}**.
  - θ = 0.6 gives X^{0.3125}; θ = 1 gives X^{1/4}. *(our arithmetic)*
  - With the E_k remark (l. 168–170), the same logic would give E₂-numbers n² + h for almost all h in that range.
  - Primes need a wider Type II range for the sieve, so they come later, but the X^{2/5} of Theorem 1.2 would also drop.
- **What it does not give.** Any θ leaves the first-Cauchy–Schwarz floor N > X^{1/2}/s, and N < s then caps everything at
  s > X^{1/4}. Going below X^{1/4} needs N > H, where the h-box is shorter than the Type II variable and Lemma 8.1's
  count changes character. A single h stays behind the density barrier (§C). In A17's table the result stays in the cell
  (two free variables, one prime condition).

### F.2 Why it is a genuine problem, and what might prove it

- **The obstruction.** V₁ = Σ_n Σ_{u₁ ≡ θ_n u₂ (|Δ_n|)} ψψ Q₁(u₁)Q₂(u₂): a correlation of two representation functions of
  different binary forms along a lattice of index |Δ| ≍ N². GMPP separate Q₁ and Q₂ by Cauchy–Schwarz. For θ > 1/2 one
  must not. One must find cancellation in the bilinear sum over a mod Δ, or over the four n's.
- **Candidate 1: double Voronoi without separation.**
  - Apply Lemma 7.1 to both u₁ and u₂ inside Σ_{a mod Δ}.
  - Heuristically, the complete sums (Lemma 7.5 factorises them into Gauss sums S₁ × S₂) carry Jacobi symbols
    (a n_i / Δ) and phases e(ā·C/Δ). The four Jacobi symbols multiply to an a-independent factor.
  - The a-sum would then be a Ramanujan-type sum c_Δ(C(t, t′)), small unless Δ | C. The problem becomes counting dual
    frequencies on a quaternary quadratic congruence C(t₁, t₂, t₃, t₄) ≡ 0 (mod Δ) in boxes.
  - Tool: Heath-Brown's delta-method or Kloosterman refinement for quaternary forms (**memory, unverified**).
  - This sketch ignores the archimedean coupling and the conductor grouping. It is the first thing a specialist should
    check, and it may simply fail.
- **Candidate 2: averaging over the matrices.** The sum over (n₁, n₂, n₃, n₄) with det = Δ is a sum over integer
  matrices of determinant Δ in a box, i.e. over Hecke orbits. Equidistribution of such matrices is spectral (SL₂(ℤ)
  lattice-point counting) (**memory, unverified**). It is the one place where genuine GL(2) spectral theory, and
  Selberg's eigenvalue conjecture, could enter the Type II step.
- **Candidate 3: the arithmetic of √(n₁/n₂).**
  - Q counts pairs (x₁, x₂) ≍ X^{1/2} with |n₂x₁² − n₁x₂²| ≤ HN, i.e. rational approximations x₂/x₁ to √(n₂/n₁) with
    precision H/X *(our arithmetic)*.
  - Lemma 7.7's unit-group count is the ℓ^∞ shadow of this.
  - Equidistribution of such approximations across the pairs (n₁, n₂) and (n₃, n₄), linked by Δ, is a question about
    joint distribution of quadratic irrationals: Duke-type equidistribution of closed geodesics (**memory, unverified**).
- **Rating (our judgement).**
  - The hypothesis is a precise, checkable target.
  - It is the only weakening of the h-average found here that changes an exponent.
  - It cannot reach a single h.
  - For the twin-prime goal it gives no Type II information on a fixed shift. By the crank-check rule, the estimate on
    {Re z ≤ 0} that it would produce still comes from "an average over shifts".
  - Its value to the programme is a sharper map of what the harmonic-analysis line needs: an h-average of size X^{1/3},
    perhaps X^{1/4}, never 1.

---

## G. Proposed LITERATURE.md and STATUS entries (for the session agent; this report edits nothing else)

**LITERATURE.md, GMPP26 row.** Status "read: §1–§4, §5.1–5.2, §6, §7 (Def. 2, Lemmas 7.1, 7.5, 7.7, 7.8), §8 complete,
Lemma 9.1, §12. Proofs not checked. Fresh; AI statement; not known (rule 11)." Correct the content column from "spectral
Type II" to "Type II via the h-average and Poisson/Voronoi for binary quadratic forms (three Cauchy–Schwarz steps; the
1/3 barrier comes from the diagonals of the first and third); spectral input only in Type I₂".

**Open question C-Q2 (proposed).** hyp_GMPP_offdiag(θ) for some θ > 1/2 (§F.1). Its status would be *open, ours*,
assembled from a preprint. It cannot be stated in Lean yet: the representation functions Q_{i,j}, the model σ₀ and the
weights would all need definitions first.

**No novelty claims are made in this report.** §F's hypothesis is a reformulation of a step in GMPP §8, not a new
result. No literature check was run for whether it, or the "Cauchy–Schwarz diagonal" reading of the 1/3 barrier,
appears elsewhere. GMPP's own sketch (l. 445–447, l. 532–533) already attributes the two ends to "diagonal terms" and
"the large sieve".
