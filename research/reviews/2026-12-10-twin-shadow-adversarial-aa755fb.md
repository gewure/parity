adversarial reading by a fresh Claude agent of research/explore/twin-shadow/note.md at commit aa755fb

Reader: a fresh Claude agent (Opus), no session context. The reader read only `prompts/02-adversarial-reading.md`, the note, and
`research/paper-joint-barrier/main.tex` (§1–§5: Lemmas 1–2, Theorem A and its proof, Theorem A′ with its Hooley step,
Proposition B and its remark). The reader ran no computations. The web search is described in §6.
The label is "read by an AI instance", not "read by a human specialist".

## 0. Verdict in one paragraph

On my re-derivation, the mathematical content of the Claim (non-negativity, vanishing on large primes, the size bound,
Type I data with g(d) = 1/φ(d) at every level ν < 1, and global Möbius cancellation) is **true**. The proof as
written has one real gap. In the Type I step the cut-off m ≤ √x does not give the claimed saving when ν ≥ 1/2, or for
the lower blocks; the repair is short. There are several smaller gaps. I found no fatal error in the Claim itself. One
sentence in the note is false: it says the companion paper shows that Möbius information "must reach a fixed level
x^α". That sentence is about the interpretation, not about the construction. The comparison with Murty–Vatwani could
not be checked against their paper (§6). The construction is a direct transfer of Theorem A, with Theorem A's constant
weight 1 replaced by a multiplicative weight b_n. The note should say so.

## 1. Statements against each other

- **S1 (drift, expository).** The header says "Proof on paper, sketch level". "Status" says "Proof written at the level
  of the Ford paper's proofs". The proof sketch ends with "The proof is now at the level of Theorem A's proof". Pick
  one. In my view the text is a sketch. Gaps G1–G4 below are steps that Theorem A's proof writes out and this note
  does not.
- **S2 (expository, but needed).** The Claim says that the sequence "has the Type I data of the shifted primes {p+2} at
  every level x^ν, ν < 1". The shifted primes are only *known* to have this data for ν < 1/2 (Bombieri–Vinogradov).
  At ν < 1 the data is what Elliott–Halberstam predicts. The model is therefore given *more* than is known for p + 2.
  This makes the counterexample stronger, not weaker, but the sentence should read "the Type I data that EH predicts
  for the shifted primes".
- **S3 (expository).** The Claim defines g(d) only for odd squarefree d and for even d. The sum in R(ν), as in the
  companion paper and in Ford, runs over **all** d ≤ x^ν. The non-squarefree odd d are left unspecified. They are in
  fact fine: see §2.1. The statement should say g(d) = 1/φ(d) for all odd d.
- **S4 (expository).** "X ≍ x". The construction gives exactly X = (x/2)·Σ_m h(m)/m = x/(2C₂). Here
  C₂ = Π_{p≥3} p(p−2)/(p−1)² is the twin prime constant: 1 + h(p)/p = (p−1)²/(p(p−2)). Say so. In the natural
  Bombieri normalisation of the twin problem, a_n = Λ(n−2), we have A_d(x) ~ x/φ(d) for odd d. The model matches it
  after multiplying a_n by 2C₂. The sentence "Up to the normalisation X = li(x) versus x" is the wrong comparison
  (see §5).
- **S5 (expository).** The Möbius bullet calls Σ a_nμ(n) ≪ X(log x)^{−B} "the analogue of Σ_{p≤x} μ(p+2) = o(π(x))".
  The faithful analogue in the Λ-normalisation is Σ_{n≤x} Λ(n−2)μ(n) ≪ x(log x)^{−B}. That is stronger than o(π(x))
  (after partial summation, a power-of-log saving rather than o(1)). The model satisfies the stronger form, which is
  harmless for a counterexample, but the two should not be called the same thing.
- **S6 (fatal for that sentence; peripheral to the Claim).** The note says: "the threshold result (paper-joint-barrier
  §5) says that it must reach a fixed level x^α". The companion paper does not say this.
  - What it proves: level x^α *suffices* (Proposition B), and level x^{1/(7 log log x)} does *not* suffice
    (Theorem A′, A″).
  - Proposition B′ and its following remark say explicitly that a sequence-independent threshold is not known.
  - All of it is for g(d) = 1/d and 0 ≤ a_n ≤ 2. The paper's last paragraph of §5 says that the analogues of the
    "no" rows for twin densities have not been proved.

  So "must reach x^α" is false as a description, and its transfer to the twin setting is unproved. Replace it with:
  "fixed level x^α suffices (Proposition B, for g = 1/d); level x^{1/(7 log log x)} does not (Theorem A′, for
  g = 1/d); the twin analogue of Theorem A′ is not proved here."

## 2. Re-derivations

### 2.1 Local densities of b_n (item 1)

h is multiplicative, supported on odd squarefree m, with h(p) = 1/(p−2) for p ≥ 3. Let d be odd, not necessarily
squarefree.

    Σ_{n≤x, d|n} b_n = Σ_m h(m)·#{n ≤ x odd : [d,m] | n},   #{…} = x/(2[d,m]) + θ,  |θ| ≤ 1.

The main term is (x/2)Σ_m h(m)/[d,m]. Work locally at a prime p with p^k ‖ d, k ≥ 1. The m-factor at p is either 1 or
p, since m is squarefree. Since [p^k, 1] = [p^k, p] = p^k, the local factor is (1 + h(p))/p^k. At p ∤ d the local
factor is 1 + h(p)/p. Hence

    A_d^b(x) = (x/2)·C·Π_{p^k‖d} (1+h(p))/(p^k(1+h(p)/p)),   C = Π_{p≥3}(1+h(p)/p) = 1/C₂,

and (1+h(p))/(1+h(p)/p) = [(p−1)/(p−2)]·[p(p−2)/(p−1)²] = p/(p−1). So the local factor is
1/(p^{k−1}(p−1)) = 1/φ(p^k), and **g(d) = 1/φ(d) for every odd d, squarefree or not.** This confirms the note's
computation of g(p) and extends it (S3). For even d, b_n = 0 on even n, so A_d^b = 0 exactly. The same holds for a_n,
which is a multiple of b_n. So g(d) = 0 with r_d = 0.

**Remainder.** |θ| ≤ 1 holds also when [d,m] > x: the count is 0 and the main term is < 1/2. So
|r_d^b| ≤ Σ_m h(m)·min(1, x/[d,m]). This is not "Σ_{m≤x} h(m)", because the main term includes m > x. It is still
≪ Σ_{m≤x} h(m) + x·Σ_{m>x} h(m)/m ≪ log x. Here Σ_{m≤T} h(m) ≤ Π_{3≤p≤T}(1+1/(p−2)) ≪ log T, and
Σ_{m>T} h(m)/m ≪ (log T)/T. Summed over d ≤ x^ν this is ≪ x^ν log x. **Correct, with a one-line repair to the
justification ("for m > x there are no multiples" omits the main-term tail).** Expository.

**Size.** b_n ≤ Π_{p|n}(1+h(p)) = Π_{p|n, p≥3}(p−1)/(p−2) ≪ (n/φ(n))² ≪ (log log n)². The claimed b_n ≪ log log n
needs the sharper Π_{p|n}(1+1/(p−2)) ≤ Π_{p|n}(1+1/p)(1+O(1/p²)) ≪ n/φ(n) ≪ log log n. That is true, so **the size
bound is correct**.

### 2.2 Type I for b_nλ(n) (item 2a)

The identity Σ_{n≤x odd, k|n} λ(n) = λ(k)(L(x/k) − λ(2)L(x/(2k))) for odd k is correct. Here k = [d,m], λ is
completely multiplicative, and the even n are split off.

**G1 (gap, real but repairable).** The note uses (PNT) for m ≤ √x and claims that, after summing over d ≤ x^ν, the
result is ≪ x exp(−c′√log x).
- *Why this fails as written.* With d ≤ x^ν and m ≤ √x we have [d,m] up to x^{ν+1/2}. For ν ≥ 1/2, x/[d,m] can be
  bounded, and then (x/[d,m])exp(−c√log(x/[d,m])) gives no saving. The factor exp(−c√log(x/[d,m])) is not uniformly
  ≪ exp(−c′√log x).
- *The block structure.* The same problem occurs more sharply there. The note says "the blocks are summed as there",
  i.e. as in Theorem A. Theorem A keeps the blocks with 2X_j > x^{ν+ε}, so the argument X_j/[d,m] can be as small as
  x^{ε}/(2m). Theorem A needs T > x^ε/2 to get σ ≥ (ε/3)(log log x)², and that requires m ≪ x^{ε/2}.
- *Repair.* Cut at m ≤ M := x^{ε/2} with ε = (1−ν)/2, not at √x. For m ≤ M every argument is T ≥ x^{ε/2}/2, and both
  (PNT) and Lemma 2(c) give the saving. The tail m > M is bounded trivially. Use
  Σ_{d≤x^ν}(x/[d,m] + 1_{[d,m]≤x}) ≤ (x/m)·Σ_{e|m} e·Σ_{d≤x^ν, e|d} 1/d + x^ν ≤ (x/m)τ(m)(1 + log x) + x^ν.
  Then Σ_{m>M} h(m)τ(m)/m ≪ M^{−1+o(1)}, so the tail is ≪ x^{1−ε/2+o(1)} + x^ν log x.
- *The main range.* Σ_{d≤x^ν}Σ_{m≤M} h(m)·x/[d,m] ≤ x(1+log x)·Σ_m h(m)τ(m)/m ≪ x log x. The series converges,
  since h(p)τ(p)/p = 2/(p(p−2)). So the saving survives.

The claim is true; the proof needs this cut-off. The note's "τ(d)-type factors" should be τ(m); the bound
Σ_m h(m)(d,m)/m ≪ (log log d)² works too, but the m-side bound is cleaner.

### 2.3 Type I for b_nλ(n)1_R(n) (item 2b)

n = [d,m]k is y-rough if and only if [d,m] and k are, which requires d and m to be rough. A y-rough k with y ≥ 2 is
odd, so the "odd" restriction is automatic. λ([d,m]k) = λ([d,m])λ(k). So the sum is
1_{d∈R}·Σ_{m∈R} h(m)λ([d,m])Φ_λ(T, y) with T = x/[d,m] (or block endpoints). This is **correct**. The note's
"Φ_λ^{odd}" is just Φ_λ.

Lemma 2(c) applies only with σ = log T/(2 log y_j) ≥ σ₀ and large. This again needs the m ≤ x^{ε/2} cut-off of G1.
With it, σ ≥ (ε/6)(log log x)² + O(1), and the remaining sums are as in §2.2. The note says that Lemma 2(c) "applies,
unchanged". That is true only after the cut-off is imposed (**part of G1**).

### 2.4 Möbius sum, unweighted part (item 3)

Σ_{n≤x} μ(n)b_n = Σ_m h(m)μ(m)Σ_{k≤x/m, (k,2m)=1} μ(k): **correct**, since μ(mk) = μ(m)μ(k)1_{(m,k)=1}. I
re-derived Theorem A′'s bound for Σ_{k≤T,(k,q)=1} μ(k) from Σ_{(k,q)=1} μ(k)k^{−s} = ζ(s)^{−1}Σ_{j|q^∞} j^{−s},
split at j = √T. It gives ≪ T e^{−c√log T}(q/φ(q)) + T^{3/4}Π_{p|q}(1−p^{−1/2})^{−1}.
- The note drops the second (Rankin) term. For m ≤ √x it sums to ≪ x^{3/4}Σ h(m)m^{−3/4}q^{o(1)} ≪ x^{3/4+o(1)}, so
  it is harmless (expository).
- The tail m > √x is ≪ x·Σ_{m>√x} h(m)/m ≪ √x log x.

Correct.

### 2.5 Weighted counts Q_b, D_R, D_tot, β_j (item 3)

- For squarefree odd n, b_n = Π_{p|n}(1+h(p)). The decomposition Q_b(S;t) = Σ_{m∈S} h(m)N_S(t/m;m) is correct:
  mk is squarefree if and only if m and k are squarefree and coprime, and mk ∈ R if and only if m, k ∈ R.
- **N_R(T;m).** The expected density, V(y)·Π_{p>y}(1−p^{−2})·Π_{p|m} p/(p+1), is correct. The coprimality condition
  replaces 1 − p^{−2} by 1 − p^{−1} at the primes p | m, all of which exceed y.
- **G2 (minor gap).** The note's error O(T/y + √T) is not what the stated method gives. The fundamental lemma sifts
  only the primes ≤ y. Coprimality to m (whose primes exceed y) costs ≤ Σ_{p|m} T/p ≤ Tω(m)/y, and
  ω(m) ≤ log t/log y = ℓ_j². So the error is O(Tℓ²/y + √T). Summed with weights h(m)/m this is still ≪ tℓ²/y_j
  ≪_B t(log x)^{−B}, so nothing breaks.
- The "standard squarefree correction" c_y and the factor Π p/(p+1) are both 1 + O(ℓ²/y). The note does not need
  them; one may take D_R := V(y)·Σ_{m∈R} h(m)/m, or even D_R := V(y), and absorb the rest into the O(t/y) error.
  Their exact form is unproved in the note, but it is not needed.
- With σ = log T/(2 log y_j) ≥ log t/(4 log y_j) ≥ ℓ_j²/4 for m ≤ √t, t ≥ X_j: correct.
- The errors Σ_{m≤√t} h(m)√(t/m) ≪ √t: correct, since h(m) ≤ m^{−1+o(1)}, so Σ h(m)m^{−1/2} converges.
- The tails m > √t, in both the count and the main term: ≪ √t log t. Correct.
- **D_tot.** I computed it explicitly. Σ_{n odd squarefree} b_n n^{−s} = ζ(s)G(s), where
  G(s) = (1−2^{−s})Π_{p≥3}(1 + h(p)p^{−s} − (1+h(p))p^{−2s}). G converges absolutely for Re s > 1/2. So
  Q_b(all;t) = tG(1) + O(t^{1/2+ε}) with

      D_tot = G(1) = (1/2)·Π_{p≥3}(1 + 1/(p²(p−2))) > 0,

  since 1 + 1/(p(p−2)) − (p−1)/(p²(p−2)) = 1 + 1/(p²(p−2)). **Correct.** The note should state this formula.
- D_R(y) = V(y)(1 + O(1/y)) → 0, so β_j = D_R/(D_tot − D_R) → 0, and β_j ≤ 1 for large j. Correct.
- **Cancellation at every t in the block.** D_R(y_j) and D_tot do not depend on t. So
  F_j(t) = (1+β_j)Q_b(R;t) − β_jQ_b(all;t) = t·0 + O(tV(y_j)e^{−ℓ_j²/4} + tℓ_j²/y_j + t^{1/2+ε}) for every
  t ∈ [X_j, 2X_j]. Blocks with X_j ≤ √x contribute ≪ x^{1/2+o(1)} trivially. **Correct.**
- The identity μ(n)a_n = μ(n)b_n + μ(n)²b_n((1+β)1_R − β) on blocks uses μλ = μ². Correct.

### 2.6 a_n ≥ 0, a_n = 0 on large primes, size (item 4)

- On R the factor is 1 + λ ∈ {0, 2}. Off R it is 1 − βλ ∈ [1−β, 1+β] ⊂ [0, 2] for β ≤ 1. So 0 ≤ a_n ≤ 2b_n.
  Correct.
- A prime n ∈ I_j has n > X_j > y_j (which needs ℓ_j > 1), so n ∈ R, λ(n) = −1 and a_n = 0. Correct.
- **G3 (gap, expository).** a_n is not defined for n ≤ X_{j0}, and j₀ is not specified. The proof needs a_n := b_n
  there, and j₀ with ℓ_j > 1, β_j ≤ 1 and ℓ_j²/4 ≥ σ₀ for j ≥ j₀. Then "a_n = 0 for every sufficiently large prime"
  holds exactly as stated.
- The size bound a_n ≪ log log n follows from §2.1.

## 3. Citations and their hypotheses

- **(FL) and Lemma 2(a)–(c) of the companion paper.** They are applied to the constant sequence on y-rough k, as in
  Lemma 2, with σ ≥ σ₀. Their hypotheses are met after the cut-off of G1.
- **The coprimality and squarefree corrections of N_R.** These are *not* covered by Lemma 2(b) as stated, which has no
  coprimality condition; see G2. The fix is elementary.
- **(PNT) for L and M.** This is classical. It is applied with arguments ≥ x^{ε/2}, after G1.
- **Theorem A′'s Hooley step.** It is used for q = 2m with m ≤ √x, whereas Theorem A′ uses d ≤ x^{o(1)}. I re-derived
  it for this range (§2.4), and it holds.
- **Murty–Vatwani, Thm 1.1(a).** I could not read it (§6). The companion paper's own description (its Remark after
  Proposition B) is: EH for primes at level x^θ, plus a Möbius-twisted analogue for Λ(n)μ(n+h) at level x^{1−θ};
  then the twin asymptotic reduces to one global sum. The note's paraphrase "EH + EH_μ ⇒ (twins ⇔ global sum
  small)" is consistent with that description, but it is **unverified against the source**. It should be marked
  "as described in paper-joint-barrier, source not read here" until it is read.

## 4. Conditions on variables

- The rewriting of Σ_{d|n} b_n via [d,m]: correct for all odd d (§2.1). Even d are trivial.
- The rewriting of the rough sum: it needs d ∈ R, otherwise the sum is 0. The note's formula omits the factor
  1_{d∈R} (expository).
- The rewriting of Q_b: squarefreeness of mk and coprimality are both kept (§2.5).
- The partial last block and the endpoints t_j, X_j: handled as in Theorem A. The note writes "x/[d,m]" where block
  endpoints are meant (expository).

## 5. Interpretation and normalisation (item 5)

- **The normalisation.** The right comparison is with the log-weighted sequence a_n = Λ(n−2), for which
  A_d(x) ~ x/φ(d) for odd d. This is Bombieri's normalisation. The model reproduces it up to the factor 2C₂ (S4).
  - The phrase "X = li(x) versus x" suggests comparing with the 0/1 indicator of {p+2}. That would need errors
    ≪ li(x)(log x)^{−B}, and it would make the sequence sparse.
  - The model is dense (its support is essentially all odd n) and has size ≪ log log n, whereas Λ(n−2) has size
    log n on a sparse support.
  - Sieve-theoretically only Type I data and the size class matter, and the model sits in the same Bombieri
    framework (multiplicative g of dimension one, with g(2) = 0). So the conclusion "the axioms {Type I at every level
    < 1, global μ-cancellation} do not force primes in the sequence" is stated at the right level once it is phrased
    in the Λ-normalisation.
  - With this normalisation, Bombieri's prediction for Σ a_nΛ(n) when a_n = b_n is X·2Π_{p≥3}(1−1/(p−1))/(1−1/p)
    = 2C₂X = x. So b_n is a correct "pseudo-twin" model. This is a useful sanity check that the note could add.
- **What the conclusion is about.** It is a statement about an axiom system, not about primes. The note does say "by
  sieve-theoretic reasoning", which is right. It should also say explicitly that the model has none of the other
  properties of p + 2:
  - support on n − 2 prime;
  - distribution in residue classes other than 0 mod d;
  - bilinear structure.
- **Fairness of the comparison with Murty–Vatwani.**
  - I checked that the model fails the μ-twisted condition at the first nontrivial modulus. Unlike Theorem A, d = 2
    is now trivial, because a_n = 0 on even n. But at d = 3 every multiple of 3 is non-rough, so
    Σ_{n≤x, 3|n} μ(n)a_n = Σ_{3|n} μ(n)b_n − Σ_j β_j·(Σ_{n∈I_j, 3|n} μ²(n)b_n). The first sum is ≪ x e^{−c√log x}
    (as in §2.4). The second is ≍ x·V(y) ≍ x(log log x)²/log x, which is not o(x/log x). So the model sits exactly
    where it should: global sum small, twisted sum at modulus 3 large. The statement "EH_μ cannot be dropped in favour
    of the d = 1 term alone" is therefore fair.
  - MV's twisted hypothesis, as the companion paper describes it, concerns Λ(n)μ(n+h) in progressions of n, i.e.
    possibly all residue classes. That is stronger than the condition on 0 mod d used here. This does not affect the
    conclusion, since the model already fails the weaker condition, but the note should not identify the two.
  - The sentence about the "threshold result" is wrong (S6).

## 6. Is it known? (item 6)

- **Searched.** Web searches for Murty–Vatwani Thm 1.1, and for counterexamples of the kind "Bombieri asymptotic sieve,
  global Möbius cancellation, does not force primes".
- **Murty–Vatwani.** Murty's PDF link (mast.queensu.ca/~murty/TwinPrimes-Parity.pdf) now redirects to a staff page, and
  no arXiv version was found, so **Thm 1.1 was not read**. A 2026 preprint (Cantarini, arXiv:2607.09110) describes MV
  only as "connecting EH and the equidistribution of μ on shifted primes".
- **Other hits.** Ford, arXiv:math/0401215 (abstract only, k ≥ 2) and Friedlander–Iwaniec, *Asymptotic sieve for
  primes*. Neither contains a twin-density version of Theorem A.
- **Not checked.** Tao's 2016 notes were not re-read for a twin variant. Friedlander–Iwaniec, *Opera de Cribro*
  (parity examples with general g) was not accessible.
- **Assessment.** Relative to Theorem A, the note is a routine transfer. Replace 1 by a multiplicative model b_n of
  the local densities; the twin analogue of Selberg's example, b_n(1+λ(n)), is folklore in spirit. Then repeat the
  compensation of Theorem A. Its novelty is therefore exactly as good as Theorem A's novelty, plus a small amount.
  The note should say "corollary-level transfer of Theorem A", not present it as an independent result. The
  companion paper itself (end of §5) says that the twin "no" rows are not proved. The note supplies the analogue of
  the first row only, and with a sequence of size log log n rather than a bounded one.

## 7. What was not checked

- Murty–Vatwani's actual statement.
- The literature beyond the searches above.
- Constants in (FL).
- Whether D_R needs the exact c_y form. I argued that it does not.

No numerics were run.

## Ranked summary

**Fatal**
1. S6 (§1): "the threshold result … says that it must reach a fixed level x^α" is a false description of the companion
   paper. The paper shows sufficiency at x^α and insufficiency at x^{1/(7 log log x)}, for g = 1/d and bounded
   sequences only. It does not affect the Claim's mathematics. Confidence high.

**Gap**
1. G1 (§2.2–2.3): the Type I cut-off m ≤ √x gives no saving when ν ≥ 1/2, or in the lower blocks, because x/[d,m] (or
   X_j/[d,m]) can be O(1). The repair is to cut at m ≤ x^{(1−ν)/4} and bound the tail using Σ h(m)τ(m)/m < ∞.
   Confidence high that the gap exists, and high that the repair works.
2. G2 (§2.5): coprimality to m in N_R(T;m) costs O(Tω(m)/y) = O(Tℓ²/y), not O(T/y). The exact "squarefree
   correction" form is asserted, not proved, and is not needed. Harmless. Confidence high.
3. G3 (§2.6): a_n for n ≤ X_{j0}, and the conditions on j₀, are not given. They are needed for "a_n = 0 for every
   large prime" and for β_j ≤ 1.
4. The MV Thm 1.1(a) paraphrase has not been verified against the source (§3, §6).

**Expository**
1. S1: the status labels are inconsistent (sketch level, Ford-level, Theorem-A-level).
2. S3: g(d) = 1/φ(d) holds for all odd d, including non-squarefree d (§2.1). State it, since R(ν) sums over all d.
3. S4 and §5: X = x/(2C₂) exactly. The right comparison is Λ(n−2) (A_d ~ x/φ(d)), not li(x).
4. S2: "Type I data of the shifted primes at every level < 1" is EH-level data. Say "the data EH predicts".
5. S5: the model's Möbius condition is the power-of-log version for Λ(n−2)μ(n), which is stronger than
   Σ μ(p+2) = o(π(x)).
6. State D_tot = (1/2)Π_{p≥3}(1+1/(p²(p−2))). Note 1_{d∈R} in the rough Type I sum. Note the dropped Rankin term in
   §2.4. Note the remainder justification "for m > x there are no multiples" (§2.1).
7. Novelty: present the note as a direct transfer of Theorem A. Note that the model fails the twisted condition at
   d = 3 (and trivially satisfies it at d = 2), which places it correctly relative to MV.
