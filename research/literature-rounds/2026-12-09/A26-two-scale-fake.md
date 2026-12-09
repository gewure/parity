# A26: the two-scale fake weight (outside reader's proposal), its analytic input, novelty and arithmetic

Literature round, 2026-12-09. The format follows `prompts/06-literature-round.md`. The session agent set the task
for J. Reichardt's programme. Written by Claude (claude-opus-5-5). **Nobody outside this session has read this
report.** It edits nothing else in this repository. No heavy computation was run; the two thresholds in §3.1 come
from a one-line `python3`/`scipy.brentq` command (quoted there). That command is not a repository script, so the
figures are DATA (rule 6) and may not be quoted in a document until a script exists.

**Object (as proposed).** Let L = log x, ℓ = log log x, y₂ = exp(L^{2/3}), y₁ = x^{1/ℓ²}, and
Φ(x,y) = #{n ≤ x : P⁻(n) > y}, with P⁻(1) = ∞. Define
w(n) = 1 + λ(n)·1[P⁻(n) > y₁] − α_x·λ(n)·1[y₂ < P⁻(n) ≤ y₁], with α_x = Φ(x,y₁)/(Φ(x,y₂) − Φ(x,y₁)).
Write Φ_λ(u,y) = Σ_{m≤u, P⁻(m)>y} λ(m).

**Short answer.**
- **Q1.** No source opened in this round states the needed bound on Φ_λ in the needed range. The claim is
  nonetheless routine: apply the fundamental lemma of the sieve to the sequences (1 ± λ)/2 and use the prime number
  theorem for λ (§1.3). One correction is needed. The reader's first form, |Φ_λ| ≪ u·exp(−c s log s) uniformly in y,
  is **false** for small y. A floor term coming from the zeros of ζ is required. The weaker form (≪_A u(log u)^{−A})
  holds in the range needed.
- **Q2.** The ingredients are known. Rough localisation of Selberg's example plus the fundamental lemma for Type I
  appears in Ford–Maynard §6.3, and μ·1_R appears in Tao's Bombieri notes. I found no two-scale compensation in the
  sources opened. The packaging matters for one reason: the integer weight, glued over scales, *appears* to answer
  the k = 1 case of a question Ford left open in 2005 (§2.2). It is a candidate only. It needs a check of the
  literature citing Ford 2005, and a fresh reader.
- **Q3.** The values of α_x and Σ|w − 1| are right, and Σ|w − 1| = 2Φ(x,y₁) holds *exactly*. The construction only
  makes sense for log x > 2.4·10⁷ (DATA). The reader's Murty–Vatwani figure x ℓ³/L² is right under unweighted prime
  counting over prime moduli q ∈ (y₂, y₁]. With MV's own Λ-weighting it is x ℓ³/L. With all moduli q ≤ x^η it is
  ≍ x ℓ² (heuristic). The verdict "fails MV (1.4)" stands in every reading.

---

## 0. Sources and status marks

- **read**: I opened the text in this round and saw the statement. "Read" is not "checked"; no proof was verified.
- **read (cited)**: seen only as quoted inside a source I opened, or in an earlier round's report.
- **memory, unverified**: not checked; may not be cited.
- **our analysis**: an argument made here. No source; not a theorem; not read by anyone else.

| source | what was opened | mark |
|---|---|---|
| K. Ford, *On Bombieri's asymptotic sieve*, arXiv:math/0401215v1 (Trans. AMS 357 (2005)) | PDF fetched today, sha256 `4af579db…b86b3`; pp. 1–4 (intro, Thms 1–2, (1.4)–(1.6), Hooley's condition, §2 setup (2.1)–(2.6)) | read |
| K. Ford, J. Maynard, *On the theory of prime-producing sieves*, arXiv:2407.14368 | PDF fetched today, sha256 `3ca80785…d2301`; §1 conditions (I), (II); remark after (II) on Selberg/Bombieri; Thm 2.1; §6.3 (text p. 34, "Heuristic justification…") | read |
| Y. Alamoudi, K. Alladi, *Asymptotic estimates for sifted sums involving the Möbius function and the number of prime factors*, arXiv:2611.41891v1 (30 Nov 2026) | PDF fetched today, sha256 `35962430…f4519`; abstract, §1, Thm 1.1, Thm 2.1 statement, references | read. Fresh, unrefereed preprint: by rule 11 not "known" |
| K. Alladi, *Asymptotic estimates of sums involving the Moebius function*, J. Number Theory 14 (1982) 86–98 | **not opened** (paywalled; no abstract found). Its result reaches us only via Alamoudi–Alladi §1 | read (cited) |
| K. Ford, *Sieve methods lecture notes*, Spring 2023 (ford126.web.illinois.edu/sieve2023.pdf; text from an earlier session's scratch copy) | §1.7.4 (Selberg's examples); Theorem 3.6 (Fundamental Lemma) | read |
| T. Tao, *Notes on the Bombieri asymptotic sieve* (blog, 17 Jul 2016) | the paragraph on μ·1_R and parity-violating weights | read |
| T. Tao, 254A Notes 4 (blog, 2015) | Exercise 18 (FL error e^{−(1−ε)s log s}); Prop. 47 (informal) | read |
| T. Tao, *The parity problem obstruction for the binary Goldbach problem with bounded error* (blog, 2014) | the weight ω(n) = ∏(1+λλ)∏(1−λλ) construction | read |
| Murty–Vatwani, J. Number Theory 180 (2017), hypotheses (1.3), (1.4) | not reopened; statement from A7 §D6 | read (cited, A7) |
| de Bruijn (Φ(x,y)); Hildebrand; Tenenbaum, *Introduction…*, Part III (rough numbers); Friedlander–Iwaniec, *Opera de Cribro* (Fundamental Lemma 6.3, ch. on parity) | **not opened** | memory, unverified |

---

## 1. Q1: the analytic input, sums of λ (or μ) over rough numbers

### 1.1 What the reduction needs (our analysis, checked)

w − 1 = λ(n)·[1_{P⁻(n)>y₁} − α·1_{y₂<P⁻(n)≤y₁}]. If d | n, then P⁻(n) = min(P⁻(d), P⁻(n/d)), and λ is completely
multiplicative. Hence, with u = x/d:

- if P⁻(d) > y₁: Σ_{n≤x, d|n}(w−1) = λ(d)[(1+α)Φ_λ(u,y₁) − αΦ_λ(u,y₂)];
- if y₂ < P⁻(d) ≤ y₁: Σ_{n≤x, d|n}(w−1) = −αλ(d)Φ_λ(u,y₂);
- if P⁻(d) ≤ y₂: the sum is 0.

So the Type I claim at level x^θ follows from

**(R)** |Φ_λ(u,y)| ≪_A u(log u)^{−A} for u ≥ x^{1−θ} and y ∈ {y₁, y₂}.

For y₁ this means s = log u/log y ≥ (1−θ)ℓ², and for y₂ it means s ≥ (1−θ)L^{1/3}. The reduction in the proposal is
correct.

### 1.2 What the sources state

- **Alladi 1982, as quoted by Alamoudi–Alladi §1** (read (cited)): for fixed α = log x/log y > 1,
  M(x,y) := Σ_{n≤x, p₁(n)>y} μ(n) ~ xρ′(α)/log y.
- **Alamoudi–Alladi Thm 1.1** (read), uniformly for 1.9 ≤ y ≤ x:
  M(x,y) = xρ′(α)/log y + y/log y + r(x,y), with |r| ≤ C·x/(log y)².
  A second bound on r has a log log x factor; its exponent is garbled in the text extraction ("p3", probably a cube
  root of (log x)²) and must not be quoted. Two consequences follow.
  1. The main term decays like ρ′(u), i.e. like exp(−u log u (1+o(1))) (memory, unverified, for ρ′). This is the
     "exp(−s log s)" shape the reader expected, for μ.
  2. The error terms save only powers of log y, and nothing in s. They do **not** give (R): at y = y₁,
     x/(log y₁)² = xℓ⁴/L². Neither paper treats λ.
- **Tao 254A Notes 4, Exercise 18** (read) mentions "asymptotics for rough numbers (Exercise 28 of Supplement 4)"
  only to show that the FL error is sharp. It is not a bound for Φ_λ.
- **Tenenbaum Part III, de Bruijn, Hildebrand, Opera**: not opened. I do not know whether one of them contains
  (R) for λ or μ. A referee would expect a citation of Tenenbaum III.6 or Opera §6 for the fundamental lemma, and of
  Alladi 1982 for M(x,y).

**Verdict on coverage.** Nothing opened states (R). It follows from standard tools (§1.3), so a citation is not
needed. Only the fundamental lemma and the PNT for λ are cited.

### 1.3 A proof of (R) (our analysis; routine; read by nobody else)

**Tools.**
- Ford's notes, Theorem 3.6(b) (read). For a sieve problem with A_d = Xg(d) + r_d and dimension condition (Ω),
  and 2 ≤ z ≤ D^{1/2}:
  S(A,z) = XV(z)(1 + O(e^{−s log s + s log₃ s + O(s)})) + O(Σ_{d≤D, d|P(z)} |r_d|), with s = max(100, log D/log z).
- PNT for λ (memory, unverified; Ford's notes §1.7.4 quote the de la Vallée Poussin form, read):
  L(v) = Σ_{k≤v} λ(k) ≪ v·exp(−c√log v).

**Argument.** Take a_m = (1 ± λ(m))/2 on m ≤ u, with X = u/2 and g(d) = 1/d. By complete multiplicativity,
A_d = ⌊u/d⌋/2 ± λ(d)L(u/d)/2, so r_d = O(1) + O(|L(u/d)|). Take z = y and D = u^{1/2}, so s_FL = s/2. Then
Σ_{d≤√u}|r_d| ≪ √u + u(log u)·exp(−c√(½ log u)). Subtracting the two sifted sums gives, for y ≤ u^{1/200}
(s_FL ≥ 100):

  |Φ_λ(u,y)| ≪ (u/log y)·exp(−(s/2)log(s/2)(1+o(1))) + u(log u)·exp(−c′√log u).

The off-by-one between "no prime factor < y" and "P⁻ > y" is absorbed.

**The range needed.** At y₁, s ≥ (1−θ)ℓ², so the first term is ≤ u·(log x)^{−c(1−θ)ℓ log ℓ}. The second term is
≪_A u(log u)^{−A}, so (R) holds. Summing over d ≤ x^θ with the factor 1+α costs one log x. **The Type I claim holds
for every fixed θ < 1, and holds simultaneously for all θ.**

**Correction to the reader.** The floor term u·exp(−c√log u) cannot be removed. The form
"|Φ_λ(u,y)| ≪ u·exp(−c s log s) uniformly" is false. At y = 2 it would give super-polynomial decay of
Σ_{m≤u, m odd} λ(m). Its Dirichlet series is (1+2^{−s})ζ(2s)/ζ(s), which has poles at the zeros of ζ. Hence the
sum is Ω(u^{1/2−ε}) (standard Landau-type argument; memory, unverified). The bound with the floor is the correct
statement, and it is all that is needed.

**The Perron route** (outline, our analysis). The series is ∏_{p>y}(1+p^{−s})^{−1} = (ζ(2s)/ζ(s))·∏_{p≤y}(1+p^{−s}).
It vanishes at s = 1, so there is no main term. On Re s = σ, |∏_{p≤y}(1+p^{−s})| ≤ exp(Σ_{p≤y}p^{−σ}). This stays
bounded by (log y)^{O(1)} only if 1 − σ ≪ 1/log y. So shift to σ = 1 − c/log y with height T = y. The classical
zero-free region allows this, since c/log y ≤ c/log T. The result is |Φ_λ| ≪ u(log u)^{O(1)}(e^{−cs} + 1/y).

This is weaker than the fundamental lemma route: it decays like e^{−cs}, not e^{−s log s}. It still suffices,
because s ≥ (1−θ)ℓ² gives (log x)^{−c(1−θ)ℓ}. **This is where the choice y₁ = x^{1/ℓ²} matters.** With
y₁ = x^{1/(Cℓ)}, s ≍ Cℓ and e^{−cs} = (log x)^{−cC}: only a fixed power saving, not ≪_A. The fundamental lemma
route would still work there, because s log s ≍ ℓ log ℓ.

---

## 2. Q2: novelty

### 2.1 What the sources contain

- **Selberg's example** (Ford 2005 p. 2; FM §1; Ford's notes §1.7.4; all read): a_n = 1 + λ(n) satisfies R(ν) for
  all ν < 1 and vanishes on primes. Ford's notes quote the mechanism, #{n ∈ A^± : d|n} = x/(2d) + O((x/d)e^{−c√log(x/d)}).
  This is our §1.3 with y = 1.
- **Rough localisation plus the fundamental lemma, Ford–Maynard §6.3** (read, text p. 34): "w_n^{(1)} = w_n 1_{P⁻(n)⩾z}
  for z = x^{1/(log log x)}. Since 1_{P⁻(n)⩾z} is multiplicative, (w_n^{(1)}) satisfies (II) since (w_n) does. By the
  fundamental lemma of sieve theory, 1_{P⁻(n)⩾z} ≈ Σ_{d|n} λ_d for suitable sieve weights λ_d supported on d ⩽ x^{1/log log x}.
  Thus w_n^{(1)} will satisfy (I) with γ replaced by γ − 1/log log x." This is the reader's Type I mechanism, with
  z = x^{1/ℓ} where the reader has y₁ = x^{1/ℓ²}. FM call it a heuristic step.
- **μ·1_R, Tao's Bombieri notes** (read): "μ(n)1_R(n)Λ(n+2) = o(x/log x) where R is the set of numbers that are rough
  … no prime factors less than x^α … (the function μ1_R clearly correlates with μ and so must violate the parity
  condition)". This is rough-localised parity-violating weights, used for equivalences under EH, not for fakes.
- **"Global parity bias" as extra information, Ford 2005 pp. 3–4** (read). Ford defines (1.5)
  P(x) = Σ_{n≤x} a_nμ(n) and asks "whether or not, for each ν < 1, there are sequences (a_n) satisfying R(ν) and also
  (1.6) P(x) ≪_B x(log x)^{−B} (∀B > 0), but failing (1.3). We cannot as yet answer this question entirely, but for
  all ν < 1, we can construct sequences satisfying R(ν) and (1.6), but failing (1.3) for all k ≥ 2. These sequences
  do satisfy (1.3) for k = 1." (Theorem 2.) He then states Hooley's stronger condition
  Σ_{d≤x^α}|Σ_{d|n} μ(n)a_n| ≪ x(log x)^{−B}. His Theorem 1 sequences satisfy it for α < 1 − ν, and "the case
  α + ν > 1 remains open". **This is the "joint barrier" question (sieve data plus global sign cancellation),
  posed in print.**
- **Ford–Maynard Thm 2.1** (read): for each γ < 1 there is ν₀(γ) > 0 such that, for ν ≤ ν₀ and each large x, some
  bounded non-negative a_n with w_n = a_n − 1 satisfies (I) and (II) and has a_p = 0. FM call these "the first examples
  (at least with γ ⩾ 1/2 and ν > 0)". FM's (II) is bilinear over m ∈ ((x/2)^θ, x^{θ+ν}]. It neither implies nor is
  implied by Ford's (1.6).
- **Tao, Goldbach post** (read): fakes built as ∏(1 ± λλ), i.e. products of translates of λ. There is no rough
  localisation.

### 2.2 What the proposal adds (our analysis; needs a fresh reader)

The integer weight satisfies:
- 0 ≤ w ≤ 2;
- R(ν) for every ν < 1 (§1.3);
- w(p) = 0 for p > y₁, so S₁(x) = Σ wΛ = O(√x log x);
- Σ_{n≤x} wμ = M(x) + O((1+α)x/y₂) ≪_B x(log x)^{−B}, because Σ_{n≤x} wλ = Σλ exactly and μ² = 1 except on a set of
  y₂-rough non-squarefree n of size ≪ x/(y₂ log y₂).

So, for each x, it has Ford's (1.6), the full sieve data, and no primes. That is the k = 1 case Ford left open, in
the per-x form.

Ford's question concerns a **fixed** sequence. The weight must be glued over dyadic blocks (X, 2X], with
(y₁, y₂, α) taken at scale X and α_X tuned so each full block preserves Σλ. The block-by-block Type I argument then
works except where X/d < x^ε. Those blocks contribute ≪ Σ_{d≤x^ν} x^ε ≤ x^{ν+ε}, which is negligible. The partial
last block needs Φ(x,y) = xV(y)(1 + O(e^{−s/2})) + O(xe^{−c√log x}), the same fundamental lemma argument with a_m = 1.
I have not written this out in full. **Status: plausible, unverified.**

It does **not** meet Hooley's stronger condition. Moduli d ∈ (y₂, y₁] already give
Σ_d|Σ_{d|n} μ(n)w(n)| ≫ xℓ³/L, by the same count as §3.3. So Ford's Hooley-type question is untouched.

**Verdict.**
- Rough localisation of Selberg's example, with the fundamental lemma for Type I: **known** (FM §6.3; Tao).
- The exact two-scale compensation preserving Σλ: **not found** in the sources opened. **Apparently new as
  packaging.**
- As an answer to Ford 2005's k = 1 question with (1.6): a **candidate**, at high risk of being known or easy. Before
  any claim:
  1. the "cited by" list of Ford 2005 and FM's later versions;
  2. Friedlander–Iwaniec *Opera* ch. on the asymptotic sieve;
  3. a fresh reader (`prompts/08`) on §1.3 and §2.2.

  No novelty claim may be made until then (rule 12).

**Crank check.** This is a barrier, a fake with no primes. It is not a route to primes, so P1 is not engaged. The
shifted version moves the needed input into an open hypothesis that is itself parity-sensitive (§3.4). That is the
barrier restated, not crossed.

---

## 3. Q3: checking the arithmetic

### 3.1 Range of validity (DATA)

w ≥ 0 needs α ≤ 1, and y₂ < y₁ needs L^{1/3} > ℓ².

Command: `python3 -c` with `scipy.optimize.brentq` on e^{t/3} − t² and on e^{t/3} − 2t², where t = log L.

- y₂ < y₁ only for log x > 2.41·10⁷.
- α ≈ r/(1−r) with r = log y₂/log y₁ = ℓ²/L^{1/3}, so α ≤ 1 needs r ≲ 1/2, i.e. log x ≳ 5.2·10⁸.

"x large" therefore means x > 10^{10⁷} at least. No numerical scouting of this object is possible at its own
parameters. Any numerics must change the scales.

### 3.2 α_x and Σ|w − 1|

- **α_x.** With Φ(x,y) = xV(y)(1 + O(e^{−s/2})) (§2.2) and V(y) ~ e^{−γ}/log y (Mertens; memory):
  α_x = r/(1−r)·(1+o(1)), so **α_x ~ (log log x)²/(log x)^{1/3}**. Correct.
- **Σ_{n≤x}|w−1|** = Φ(x,y₁) + α(Φ(x,y₂) − Φ(x,y₁)) = **2Φ(x,y₁) exactly**, which is ~ 2e^{−γ}x(log log x)²/log x.
  The claimed order ≍ x(log log x)²/log x is correct. Any weight vanishing on primes > y₁ has
  Σ|w−1| ≥ π(x) − π(y₁) ~ x/log x. So the construction is within a factor ≍ ℓ² of the minimum possible deviation.
- **Other claims.** 0 ≤ w ≤ 2, w(p) = 0 for p > y₁, Σwλ = Σλ exactly (since λ² = 1 and n = 1 is counted consistently),
  and w = 1 off y₂-rough n: all correct in the range of §3.1.

### 3.3 The Murty–Vatwani discrepancy

MV (1.4), from A7: Σ_{q≤x^η} max_y max_{(a,q)=1}|Σ_{n≤y, n≡a(q)} Λ(n)μ(n+h) − (1/φ(q))Σ_{n≤y}Λ(n)μ(n+h)| ≪ x(log x)^{−A}.

I take the fake analogue to be Λ(n)·w(n+2)μ(n+2). I have not seen the reader's exact formulation. Since
μ(n+2)λ(n+2) = μ²(n+2), the fake adds the **unsigned** term Λ(n)μ²(n+2)[1_{y₁-rough} − α·1_{(y₂,y₁]}](n+2).

Take a prime q ∈ (y₂, y₁] and the class a ≡ −2 (mod q), which is coprime to q. In that class P⁻(n+2) ≤ q ≤ y₁, so the
y₁-rough part vanishes. The remaining part is −α·Σ_{p≡−2(q), (p+2)/q y₂-rough} log p ≍ −αx/(q log y₂). This uses
BV-on-average plus a dimension-1 lower-bound sieve; heuristic, not proved here. If α is tuned on shifted primes, the
mean term is ≈ 0.

- Per modulus: ≍ αx/(qL^{2/3}) = xℓ²/(qL).
- Summing over primes q ∈ (y₂, y₁]: Σ1/q = log(log y₁/log y₂) ~ ℓ/3, so the total is **≍ xℓ³/(3L)** with MV's
  Λ-weights.
- The reader's **xℓ³/L²** is the same count with unweighted primes (1_p in place of Λ). It is correct in that
  normalisation and off by a factor log x in MV's.
- Over all q ≤ x^η: almost all q (weighted by 1/φ(q)) have a prime factor in (y₂, y₁], since the proportion without
  one is ≈ log y₂/log y₁ → 0. The total is then ≍ αxL^{1/3} ≍ xℓ² (heuristic).

**Verdict.** "Fails MV (1.4)" is correct in every reading, and the failure already occurs at moduli q ≤ y₁ = x^{o(1)}.
The quoted size is right only for 1_p-counting over prime moduli in (y₂, y₁]. A document should state the
normalisation, or quote the Λ-weighted xℓ³/L, or both. The failure is also expected on structural grounds: a fake
without twins must violate one of MV's two inputs. EH_Λ concerns Λ(n) alone and is untouched, so (1.4) must break.

### 3.4 The shifted-prime version

The Type I sums become Σ_{d≤D}|Σ_{p≤x, d|p+2} λ(p+2)·[1_{y₁-rough} − α·1_{(y₂,y₁]}](p+2)|. This is an
Elliott–Halberstam-type statement for λ(p+2) restricted to rough shifts. It contains, at d = 1, a parity-sensitive
correlation of λ at shifted primes. It is **open**, and the reader is right that it is needed. It is not implied by
any result opened here. As a hypothesis it carries the parity problem inside it (crank check: it does not break the
barrier).

---

## 4. For LITERATURE.md (not edited here; the session agent decides)

| key | source | statement used | mark |
|---|---|---|---|
| Ford05-Q | Ford, arXiv:math/0401215, pp. 3–4 | (1.5)–(1.6) question; Thm 2 (k ≥ 2 only); Hooley condition, case α + ν > 1 open | read (A26) |
| FMy-6.3 | Ford–Maynard, arXiv:2407.14368, §6.3 | w·1_{P⁻≥x^{1/log log x}} keeps (I) with γ − 1/log log x via FL (heuristic) | read (A26) |
| AA26 | Alamoudi–Alladi, arXiv:2611.41891, Thm 1.1 | M(x,y) = xρ′(α)/log y + y/log y + O(x/(log y)²), 1.9 ≤ y ≤ x | read (A26); fresh preprint |
| Al82 | Alladi, JNT 14 (1982) | M(x,y) ~ xρ′(α)/log y for fixed α > 1 | read (cited, via AA26) |
| FordN-3.6 | Ford, sieve notes 2023, Thm 3.6 | fundamental lemma with error e^{−s log s + s log₃ s + O(s)} | read (A26); lecture notes |

## 5. What a referee would ask that this round did not answer

1. Has Ford's 2005 (1.6) question at k = 1 been answered (papers citing Ford 2005; FM's discussion; *Opera*)?
2. Is the fixed-sequence gluing (§2.2) complete?
3. What is the exact fake analogue of MV (1.4)?
4. Is there a Tenenbaum III.6 statement for Σ z^{Ω(n)} over y-rough n with z = −1 and an error uniform in s?
5. Why use λ rather than μ? (For μ, exactness of Σwμ fails by O(x/y₂), which is harmless.)
