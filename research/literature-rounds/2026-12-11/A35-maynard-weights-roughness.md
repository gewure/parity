# A35: Roughness ("almost-primality") for Maynard's weights, for Theorem B of paper-pintz-maynard

Literature note, 2026-12-11. Written by a session subagent (Claude) that had no part in writing the paper. Only
models have read it; no human specialist has. It addresses gap G1 of
`research/reviews/2026-12-11-paper-pintz-maynard-adversarial.md`. The only file written is this one.

## 0. Result in brief

- **A citable source exists for Maynard's own weights.** J. Pintz, *Patterns of primes in arithmetic progressions*,
  arXiv:1509.01564v2. Crossref gives the published version as *Number Theory – Diophantine Problems, Uniform
  Distribution and Applications*, Springer 2017, pp. 369–379, doi:10.1007/978-3-319-55357-3_19.
  - Lemma 1, (2.13), and Lemma 2, (3.1), state the roughness bound for Maynard's 2015 weights
    w_n = (Σ λ_{d_1..d_k})², with y_r = F(log r_1/log R, …), F supported on R_k.
  - The loss is **O_{F,k,H}(c / (θ/2))**.
  - F does not have to be symmetric.
  - Caveats (§1.1): Pintz states the lemma in a paper where F = F_k is Maynard's fixed choice. His proof uses of F
    only a Lipschitz bound. One step, (3.10), is asserted rather than derived.
- **Fully proved alternative: the Polymath framework.** Run Theorem B with weights
  ν = (Σ_j c_j Π_i λ_{f_{i,j}}(n+h_i))². Then [Pol14, Prop. 4.2 (49)] applies term by term after one Cauchy–Schwarz,
  and [Pol14, Remark 4.3] states the conclusion for weights of this form (§3). This costs a rewrite of Theorem B's
  framework.
- **Maynard, Dense clusters, Prop. 6.1(4) = Prop. 9.5, does not apply as cited.** It is a roughness bound with loss
  ≪ ρ²k⁴(log k)², but only for Maynard's specific F of (7.10) (§1.2).
- **(b) Lemma 2's converse is compatible with the roughness step.** F = G(t_{−j})φ(t_j), with G smooth on
  (1−η)R_{k−1}, is smooth, supported in R_k, and has every J^{(m)} ≠ 0, so Pintz's lemma applies. The constant
  depends on F and grows as η → 0, so c must be chosen small in terms of η. This is legitimate, because c is chosen
  after F.

## 1. Sources opened

All texts are arXiv PDFs, extracted with `pdftotext`. Equation and theorem numbers below are **arXiv** numbers.
Journal numbering was not checked in any case.

### 1.1 Pintz, arXiv:1509.01564v2 (*Patterns of primes in arithmetic progressions*): read in full, §§2–3

**Setup, quoted (§2).**
- The weights are those of Maynard 2015: (2.3) w_n = (Σ_{d_i|n+h_i} λ_{d_1,…,d_k})².
- (2.4) λ is given in terms of y_r, and (2.5) y_{r_1,…,r_k} = F(log r_1/log R, …, log r_k/log R), "where F will be
  real valued, supported on (2.6) R_k". It is "piecewise differentiable" in Prop. 2′.
- R = N^{θ/2−ε}. There is **no symmetry assumption** (the word does not occur in the paper).
- W = Π_{p≤D_0} p with D_0 = C*(k), a constant. Pintz notes that Maynard takes D_0 = log log log N and that "the
  proof runs similarly in this case".

**Lemma 1, quoted (2.13).**

  S_1^− = Σ_{N≤n<2N, n≡ν_0 (W), P^−(Π_{i=1}^k (n+h_i)) < n^{c_1(k)}} w_n ≪_{k,H} (c_1(k) log N / log R) · S_1.

Pintz adds: "Since R = N^{θ/2−ε}, S_1^−/S_1 will be arbitrarily small if c_1(k) is chosen sufficiently small."

**Remark before Lemma 1, quoted.** "In the proof Maynard will use for every k an explicitly given function F = F_k
… Therefore the additional dependence on F will be actually a dependence on k."

**Lemma 2, quoted (3.1).** For any prime D_0 < p < N^{c_1} and all i ∈ [1, k]:

  S*_{1,p} := Σ_{N≤n<2N, n≡ν_0 (W), p | n+h_i} w_n ≪_{F,H,k} (log p / (p log R)) · S_1.

Lemma 1 follows by summing over p and i, since Σ_{p<N^{c_1}} log p / p ~ c_1 log N.

**Proof of Lemma 2, as written (3.2)–(3.12).**
- (3.3) is the GGPY identity in dimension 1:
  Σ_{d,e} λ_dλ_e / ([d,e,p]/p) = Σ_{p∤r} μ²(r)/φ(r) · (y_r − y_{rp})².
- (3.9) gives the main term of S_{1,p} with error O(R^{2+ε}).
- (3.10) is asserted "similarly to (3.3) … using additionally the argument of Section 5 of [May 2015]":
  T_{p,1} = Σ_u Π μ²(u_i)/φ(u_i) · (y_u − y_{u_1p, u_2, …})².
- (3.11) gives (y_u − y_{u_1p,…})² ≪_F (log p / log R)², "since F depends only on k".
- (3.12) concludes T_{p,1} ≪ (log p / (p log R)) S_1 "by Proposition (4.1) of [May 2015]".

**Inference (mine).**
1. **The proof uses F only through (3.11)**, that is, the Lipschitz bound
   |F(t + s e_i) − F(t)| ≤ s‖∂_iF‖_∞, together with S_1 ≍_F (main term) from Maynard's Prop. 4.1, which needs
   I_k(F) ≠ 0. Nothing in the proof uses symmetry or the specific F_k. Since D_0 → ∞ only shrinks error terms, the
   lemma holds for every fixed smooth F supported in R_k, including non-symmetric F and including D_0 = log log log N.
   This is an inference from the proof, not Pintz's statement. The paper must say so (§4).
2. **(3.10) as an exact identity looks incomplete.**
   - For i ≠ 1 the n-sum forces p ∤ d_ie_i, because p | n+h_1 and p > D_0 > |h_i − h_1|.
   - Redoing Maynard's §5 change of variables under that restriction turns coordinate i into
     y_u + y_{u·p e_i}/(p−1). The difference in (3.10) then picks up an extra term Σ_{i≥2} y_{u·pe_i}/(p−1) = O_F(1/p).
   - Its square and its cross term with the main difference contribute O_F(S_1 · Σ_{p>D_0} p^{−2}) = O_F(S_1/D_0) in
     total, after summing over p. So Lemma 1 and (3.12) are unaffected.
   - Only I have checked this; nobody has read it.
   - A scout check of the one-dimensional identity (3.3) in exact rational arithmetic (script in §5) confirms it for
     (R, p) = (60, 3), (80, 5), (100, 7), (90, 2). This is a scout, not evidence for the lemma.
3. **The square is not needed, but it is available.** Keeping the factor (log p / log R)² from (3.11) gives a loss
   O_F((c/(θ/2))²), quadratic in c, instead of Pintz's stated linear bound. Either suffices.

### 1.2 Maynard, arXiv:1405.2593v2 (*Dense clusters of primes in subsets*, Compos. Math. 152 (2016)): read §§6, 7, 9 (Prop. 9.5 in full)

**Theorem 3.1, quoted.** Its conclusion counts n with #({L_1(n),…,L_k(n)} ∩ P) ≥ C^{−1}δ log k. The statement contains
**no** roughness condition. Roughness enters only in its proof (6.2): S = Σ_n (Σ_i 1_P(L_i(n)) − m − k Σ_i Σ_{p|L_i(n),
p<x^ρ, p∤B} 1) w_n. The proof remarks that the bracket is positive only if "none of the L_i(n) have any prime factors
p ∤ B less than x^ρ".

**Proposition 6.1(4), quoted.**

  Σ_{n∈A(x)} Σ_{p|L(n), p<x^ρ, p∤B} w_n ≪ ρ² k⁴ (log k)² (B^k/φ(B)^k) S_B(L) #A(x) (log R)^k I_k,

for L ∈ L, with k(log log x)²/log x ≤ ρ ≤ θ/10. The weights are "for a smooth function F = F_k depending only on
k". They are defined in §7: (7.6) w_n = (Σ λ_d)²; (7.9) y_r includes the singular-series normalisation S_{WB}(L)
and φ_ω; and **(7.10) fixes F = ψ(Σ t_i) Π ψ(t_i/U_k)/(1 + T_k t_i)**.

**Proposition 9.5** is the same bound, "Let w_n be as described in Section 7". Its proof (9.71)–(9.82) has the same
structure as Pintz's:
- substitute y_r = y_u + (y_r − y_u), where u is r with p removed;
- the y_u part cancels exactly, (9.74);
- (9.75): (y_r − y_u)(y_s − y_v) ≪ Y_uY_v T_k²(log p)²/(log R)², by Lemma 8.2;
- the rest is bounded by Lemma 8.4 and by Lemma 8.6, I_k(F_2) ≪ k² I_k(F).

**Inference.** The statement applies only to the F of (7.10), so it does **not** apply as stated to the F of
Theorem B. Its proof would adapt, with Lemma 8.2 replaced by the Lipschitz bound and Lemmas 8.4 and 8.6 replaced by
fixed-k trivialities, but that would be our adaptation. It is a good secondary reference ("cf.") because it shows
the ρ² dependence.

### 1.3 Polymath 8b, arXiv:1407.4897v4 (Res. Math. Sci. 1 (2014), Art. 12): read §3 (eqs. (16)–(27), Thms. 3.5, 3.6, 3.8), §4.4 (Prop. 4.2 and its proof's last step, Remark 4.3), the start of §4.5, and §5.1 in full

**Definitions, quoted.**
- (16) λ_F(n) = Σ_{d|n} μ(d)F(log_x d), for F : [0,∞) → R fixed, smooth and compactly supported.
- (18) ν(n) = (Σ_{j=1}^J c_j λ_{F_{j,1}}(n+h_1) ⋯ λ_{F_{j,k}}(n+h_k))².

**Prop. 4.2, quoted.**
- Setup: k fixed, h admissible, b (mod W) with b+h_i coprime to W, F_1,…,F_k fixed smooth compactly supported,
  m_j ≥ 0 and a_j ≥ 1 fixed.
- (49): Σ_{x≤n≤2x, n≡b (W)} Π_j |λ_{F_j}(n+h_j)|^{a_j} τ(n+h_j)^{m_j} 1_{p(n+h_{j_0}) ≤ x^ε} ≪ ε B^{−k} x/W,
  where p(n) is the least prime factor of n.

**Remark 4.3, quoted.** "one can use Proposition 4.2 … to conclude that whenever the hypotheses of Lemma 3.4 are
obeyed for some ν of the form (18), then there exists a fixed ε > 0 such that … there are ≫ x/log^k x elements n of
[x,2x] such that n+h_1,…,n+h_k have no prime factor less than x^ε, and that at least m of [them] are prime."

**§4.5, quoted.** "From (49) and Cauchy–Schwarz one has
Σ (Π_i λ_{F_i}λ_{G_i}(n+h_i)) 1_{p(n+h_k)≤x^ε} = O(εB^{−k} x/W) with the implied constant uniform in ε." This is
exactly the cross-term step.

**§5.1 (proof of Thm. 3.8), quoted in substance.**
- F is a general square-integrable function on R_k; (33) defines M_k as a sup over all such F, not only symmetric
  ones.
- F is rescaled to (ϑ/2−δ_1)R_k, translated, mollified, and integrated to f_3 with F_3 = (−1)^k ∂^k f_3.
- Stone–Weierstrass (81)–(82) then gives f_4 = Σ_{j≤J} c_j f_{1,j}(t_1)⋯f_{k,j}(t_k), with
  Σ_i S(f_{i,j}) < ϑ/2 (84).
- ν is (85). Expanding the square and applying Thm. 3.6(i) gives Σν = (Ĩ(f_4)+o(1)) B^{−k} x/W, and Thm. 3.5(i) gives
  Σ ν θ(n+h_i) = (J̃_i(f_4) + o(1)) B^{1−k} x/φ(W) **for each i separately** (β_i = J̃_i(f_4)).

Thm. 2.3: EH[ϑ] holds for every 0 < ϑ < 1/2 (Bombieri–Vinogradov).

**Answer to task item 3.** Yes, the Stone–Weierstrass route applies. The argument is written out in §3. The only
non-quoted steps are:
1. a pointwise Cauchy–Schwarz;
2. the observation that each J̃_i is approximated separately, so that a sum over i ≠ j works as well as Σ_i;
3. the λ-term.

### 1.4 Pintz, arXiv:1004.1065v1 (= [Pin15]): Lemma 5, (4.1)–(4.2)

**Quoted.**

  Σ_{n∼N, (P_H(n), P(R^η))>1} Λ_R(n;H,l)² ≪ η Σ_{n∼N} Λ_R(n;H,l)²,

for N^{C_0} < R ≤ N^{1/(2+η)}(log N)^{−C}, "cf. Lemma 4 of [Pin]".

This is for **one-dimensional GPY weights** Λ_R(n;H,l) = (1/(k+l)!) Σ_{d≤R, d|P_H(n)} μ(d)(log R/d)^{k+l}. (4.2)
extends it to products with different l by Cauchy's inequality.

So the paper's "[Pin15, Lemma 4]" should read **Lemma 5** (arXiv v1), as the referee says (E3).

### 1.5 Pintz, arXiv:1305.6289 (Polignac numbers …, 2013): §3

It has the same GPY-weight statements: Lemma 1 (3.10), with loss log p/(p log R), and Lemma 2 (3.11). It predates
Maynard. It does not apply to Maynard's weights.

### 1.6 Opened and searched by grep only (no applicable statement found; not read in full)

| arXiv | Paper |
|---|---|
| 1406.2658 | Pintz, ratio of consecutive gaps |
| 1407.2213 | Pintz, distribution of gaps |
| 1504.06860 | Pintz, Erdős–Pólya–Turán |
| 1510.04577 | Pintz, normalized gaps |
| 1404.5094 | Banks–Freiberg–Maynard |
| 1410.8198 | Granville–Kane–Koukoulopoulos–Lemke Oliver |
| 1403.4527 | Li–Pan |
| 2402.00748 | B. Chen, almost-twin primes |
| 1806.09034 | Lewulis, almost primes in various settings |

Lewulis works with Maynard-type weights and divisibility by δ, in his Lemmas 2.2–2.8. These were not read, and they
may contain a usable variant.

**Not opened:** Baker–Irving, and Thorner (Chebotarev). Neither was needed.

## 2. (a) The cleanest correct route for Theorem B, with the dependence on F and η

**Route P (keep Maynard's weights; recommended for minimal change).**
- Setting: Maynard's weights with a fixed smooth F supported in R_k, not necessarily symmetric, with every
  J^{(m)}(F) ≠ 0.
- Since n ≡ ν_0 (mod W), each n+h_i is coprime to W, so only primes D_0 < p < N^c matter.
- Apply [Pin17, Lemma 2], via its proof as noted in §1.1, then sum over p < N^c and i ≤ k as in [Pin17, Lemma 1]:

  Σ_{n: P^−(Π(n+h_i)) < N^c} w(n) ≤ K(F) · (c / (θ/2 − δ)) · Σ_n w(n),

  where K(F) depends on k, H and F.
- **Dependence on F (my reading of the proof).** K(F) ≪_k max_i ‖∂_iF‖²_∞ / I_k(F).
  - In (3.12) the bound on T_{p,1} has ‖∂_iF‖²_∞ times Σ_u Π μ²/φ(u_i) ≪ (φ(W) log R / W)^k.
  - S_1 is that scale times I_k(F).
  - Keeping the square gives the quadratic form: loss ≤ K(F)(c/(θ/2−δ))².

**Dependence on η.** Take Lemma 2's F = G(t_{−j}) φ(t_j), with φ(t) = φ_0(t/η) and φ_0 a fixed smooth bump on [0,1].
- ‖∂_jF‖_∞ = ‖G‖_∞ ‖φ_0′‖_∞/η.
- I_k(F) = η ‖φ_0‖²₂ I_{k−1}(G).
- So K(F) ≍ ‖G‖²_∞ / (η³ I_{k−1}(G)) from the j-th coordinate, plus O(‖∇G‖²_∞ / (η I(G))) from the others.

This sup-norm bound is crude. The referee's heuristic, an L² version, gives a loss ≈ (c/η)². In every version, the
admissible c is a positive function of (k, H, G, η, margin):
- with m(F) := (θ/2−δ) Σ_{i≠j} J^{(i)}(F)/I_k(F) − 1/2 > 0, and |f| ≤ k−1, it suffices that
  (k−1) K(F) c/(θ/2−δ) ≤ m(F)/2 (linear form), or the analogue with c².

**Order of choices:**
1. θ < 1/2 and δ.
2. G (Maynard's polynomial for M_{k−1}, smoothed on a slightly shrunk simplex).
3. η > 0, small enough that m(F) > 0.
4. Then c.
5. Then N → ∞.

The constants are effective in principle, given effective K(F). Any ineffectivity sits in the BV thresholds
(referee E9).

**Route T (Polymath's framework; fully proved sources, more rewriting).** See §3. Here c is chosen after J, c_j and
f_{i,j}, which are all fixed by F. The dependence on η is the same in kind, but it is not explicit in (49).

## 3. The tensor-product argument, written out (task item 3)

Let F be the function of Lemma 2's converse (square-integrable on R_k, not symmetric). Run [Pol14, §5.1] on it with
ϑ < 1/2, which gives EH[ϑ] by [Pol14, Thm 2.3]. This yields f_4 = Σ_{l≤J} c_l Π_i f_{i,l}, with fixed smooth compactly
supported f_{i,l} and Σ_i S(f_{i,l}) < ϑ/2, and the weight ν of (85).

1. **Main terms.**
   - By [Pol14, §5.1] (Thms. 3.6(i) and 3.5(i)): Σν = (Ĩ(f_4)+o(1)) B^{−k}x/W, and
     Σ ν θ(n+h_i) = (J̃_i(f_4)+o(1)) B^{1−k}x/φ(W) for each i.
   - Hence Σ ν 1_P(n+h_i)/Σ ν → J̃_i(f_4)/Ĩ(f_4) (B = φ(W) log x / W).
   - Every step of §5.1 (rescaling, translation, mollification, Stone–Weierstrass, smoothing) converges for each J̃_i
     separately, since J_i is L²-continuous on functions with support in a fixed compact set.
   - So Σ_{i≠j} J̃_i(f_4)/Ĩ(f_4) can be brought within any ε of (ϑ/2) Σ_{i≠j} J_i(F)/I(F).
   - This is an inference: Polymath state (83) only for the full sum Σ_i.
2. **λ-term.** Σ ν(n)λ(n+h_j) = o(B^{−k}x/W).
   - Expand the square and the divisor sums. The n-sum runs over a progression with modulus
     q = W Π_i [d_i, d_i′] < x^{ϑ} (from (84)).
   - The coefficients are bounded by Π‖f_{i,l}‖_∞, and each q arises from τ(q)^{O(1)} tuples.
   - The all-residues BV for λ, [Pin15, (2.2)], then gives o(…). This is the paper's Step 3 verbatim, with bounded
     coefficients in place of λ_max ≪ (log R)^k. It inherits gap G3.
3. **Roughness.**
   - Pointwise, by Cauchy–Schwarz: ν(n) ≤ J Σ_l c_l² Π_i λ_{f_{i,l}}(n+h_i)².
   - By (49) with a_i = 2, m_i = 0, for each i_0 and l: Σ_n Π_i λ_{f_{i,l}}(n+h_i)² 1_{p(n+h_{i_0}) ≤ x^ε} ≪ ε B^{−k}x/W.
   - Hence Σ_n ν(n) 1_{∃i_0: p(n+h_{i_0}) ≤ x^ε} ≤ K_T ε B^{−k}x/W, where K_T depends on J, c_l and f_{i,l}, all fixed
     by F.
   - This is the content of [Pol14, Remark 4.3] and of the display in §4.5.
4. **Conclusion.** Σ_{n rough} ν f ≥ Σ ν f − (k−1) K_T ε B^{−k}x/W > 0, for ε small in terms of F.

## 4. (b) Compatibility with Lemma 2's converse

Take Lemma 2 as the referee corrects it (G2): F = G(t_{−j}) φ(t_j), with G smooth and supported in (1−η)R_{k−1}
(G = G_0(u/(1−η)), with G_0 a smoothed near-optimiser for M_{k−1}), and φ a smooth bump on [0, η].
- supp F ⊂ {Σ_{i≠j} t_i ≤ 1−η, t_j ≤ η} ⊂ R_k.
- F is smooth and Lipschitz.
- J^{(j)}(F) = (∫φ)² ∫G² ≠ 0, and J^{(i)}(F) = ‖φ‖₂² J^{(i)}(G) ≠ 0 for i ≠ j.

So Maynard's Prop. 4.1 and Lemma 6.3 apply, and so does Pintz's Lemma 2 through its proof. Its constant is K(F), with
the η-dependence of §2. For Route T, F only needs to be square-integrable on R_k, which it is.

**The answer is yes: they are compatible.** The only price is that c must be small in terms of η (and G). This is
allowed because η is fixed when F is, before c. Roughness at position j, where the sieve has level only R^η, is
covered: Lemma 2 of [Pin17] holds for every coordinate i, including i = j, with ‖∂_jF‖_∞ ≍ 1/η in the constant.

## 5. (c) Proposed replacement text

The text below replaces the paragraph of the proof of Theorem B that begins "To make every n+h_i free of prime
factors below n^c" and ends "are ineffective.":

```latex
To make every $n+h_i$ free of prime factors below $N^{c}$, evaluate the sums first and then subtract the
contribution of the $n$ for which some $n+h_i$ has such a factor. Since $n\equiv\nu_0\pmod W$, every $n+h_i$ is
coprime to $W$, so only primes $D_0<p<N^c$ matter. For Maynard's weights Pintz \cite[Lemma~2]{Pin17} shows
\[
\sum_{\substack{N\le n<2N,\ n\equiv\nu_0\,(W)\\ p\mid n+h_i}}w(n)\ \ll_{F,k,H}\ \frac{\log p}{p\log R}\sum_{\substack{N\le n<2N\\ n\equiv\nu_0\,(W)}}w(n)
\qquad(D_0<p<N^{c},\ 1\le i\le k),
\]
and, summing over $p$ and $i$ \cite[Lemma~1]{Pin17}, that the $n$ with $P^-\bigl(\prod_i(n+h_i)\bigr)<N^{c}$ carry
at most a proportion $O_F\bigl(c/(\tfrac\theta2-\delta)\bigr)$ of the total weight. Pintz states this for
Maynard's function $F=F_k$; his proof uses of $F$ only that it is fixed, supported in $\mathcal R_k$, and satisfies
$|F(\mathbf t+s\mathbf e_i)-F(\mathbf t)|\le s\,\|\partial_iF\|_\infty$, so it applies to the non-symmetric $F$ of
Lemma~\ref{lem:slice}, at every position $i$ including $i=j$. (Cf.\ \cite[Proposition~6.1(4)]{May16} for Maynard's
own variant, and \cite[Lemma~5]{Pin15} for the one-dimensional weights.) Since $|f|\le k-1$, restricting to the
remaining $n$ changes $\sum_nw(n)f(n)$ by $O_F(c)\sum_nw(n)$. The implied constant depends on $F$, and through $F$
on $\eta$: it grows as $\eta\to0$, because $\|\partial_jF\|_\infty\asymp\eta^{-1}$. This is harmless, because
$\theta$, $\delta$, $G$ and $\eta$, hence $F$ and the positive margin
$(\frac\theta2-\delta)\sum_{i\ne j}J^{(i)}(F)/I_k(F)-\frac12$, are fixed before $c$ is chosen. The constants $c$ and
$C=\lceil 2/c\rceil$ are not computed here.

Alternatively, the whole argument can be run with the weights
$\nu=(\sum_lc_l\prod_i\lambda_{f_{i,l}}(n+h_i))^2$ of \cite[(18), \S5.1]{Pol14}. There the roughness
restriction is \cite[Proposition~4.2, (49), and Remark~4.3]{Pol14}, applied after the pointwise bound
$\nu(n)\le J\sum_lc_l^2\prod_i\lambda_{f_{i,l}}(n+h_i)^2$.
```

**Bibliography additions:**

```latex
\bibitem{Pin17} J. Pintz, Patterns of primes in arithmetic progressions, in: Number Theory -- Diophantine
Problems, Uniform Distribution and Applications, Springer, Cham, 2017, 369--379,
doi:10.1007/978-3-319-55357-3_19, arXiv:1509.01564.
\bibitem{May16} J. Maynard, Dense clusters of primes in subsets, Compos.\ Math.\ 152 (2016), 1517--1554,
doi:10.1112/S0010437X16007296, arXiv:1405.2593.
```

The bibliographic data for [Pin17] and [May16] (volume, pages, DOI) were checked against Crossref on 2026-12-11.

**Notes for whoever applies the text:**
- Lemma numbers are those of arXiv:1509.01564v2 and arXiv:1004.1065v1. The Springer and Indag. Math. numbering was
  not checked.
- The sentence "his proof uses of F only …" is our reading. It should go to the paper's next adversarial reader
  together with §1.1, point 2 above (the (3.10) correction terms).
- If the author prefers to cite only fully written proofs, use the "Alternatively" paragraph as the main route. In
  that case Theorem B's Steps 2–3 must be restated for Polymath's weights, as in §3 of this note.
- This text does not address G2 (the support of G in Lemma 2), G3 (BV for λ), E6 or E9, beyond the one sentence on
  effectivity.

## 6. Scout script (not archived in the repository; this note is the only file written)

The one-dimensional identity (3.3) of arXiv:1509.01564 was checked in exact rational arithmetic. Output:
`60 3 True`, `80 5 True`, `100 7 True`, `90 2 True`. The script is at
`/tmp/claude-1000/s/969581083879/scratchpad/a35/ggpy_identity.py`. That path is temporary; copy the script below
into the repository if the result is to be cited.

```python
from fractions import Fraction
from math import gcd
import random
from sympy import factorint, totient
def sqfree(n): return all(e==1 for e in factorint(n).values())
def mu(n):
    f=factorint(n); return 0 if any(e>1 for e in f.values()) else (-1)**len(f)
def lcm(a,b): return a*b//gcd(a,b)
random.seed(1)
for R,p in [(60,3),(80,5),(100,7),(90,2)]:
    Y={r:Fraction(random.randint(-9,9)) for r in range(1,R) if sqfree(r)}
    y=lambda r: Y.get(r,Fraction(0))
    lam={d: mu(d)*d*sum(y(r)/totient(r) for r in range(d,R,d)) for d in range(1,R) if sqfree(d)}
    lhs=sum(lam[d]*lam[e]/Fraction(lcm(lcm(d,e),p),p) for d in lam for e in lam)
    rhs=sum(Fraction(1,totient(r))*(y(r)-y(r*p))**2 for r in range(1,R) if sqfree(r) and r%p)
    print(R,p,lhs==rhs)
```
