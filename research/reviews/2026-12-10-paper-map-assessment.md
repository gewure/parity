Assessment by a fresh Claude agent of research/paper-map/main.tex as of 2026-12-10.

Reviewer: a Claude agent (Anthropic) with no session context. It read only `research/paper-map/` (`main.tex`,
`main.pdf` of 9 Dec 2026 19:23, 24 pages, and `data/*`, including `data/refs_pdf.tex` and
`data/refs-verification.md`), and viewed the rendered figures. It opened no source paper. Every judgement below
about the literature comes from the reviewer's own knowledge and carries a confidence level. This is an AI
reading. It is not a specialist's reading and does not replace one.

Page numbers are those of `main.pdf`. Figure numbers are as printed: Fig. 1 sieve, 2 strip, 3 multiples,
4 fork, 5 ruler, 6 footprints, 7 half-plane, 8 checkerboard, 9 requirement matrix, 10 bars, 11 edge/bulk,
12 twisted level, 13 digits, 14 Selmer, 15 cell grid, 16 routes, 17 ladder, 18 zeros; Table 1 ideas tested.

---

## 0. Overall verdict

The paper's best material is its first third (§1–§2, pp. 1–7). It explains clearly and correctly why sieve
information is blind to parity, and the figures help: the fork (Fig. 4), the strip (Fig. 2) and the
multiples identity (Fig. 3). The "why parity and not trinity" section (§2) is a nice piece of exposition, and
it is correctly hedged. The Type II section (§4.5) and the Murty–Vatwani/twisted-level discussion (§4.6) contain
the material a specialist would most want.

The paper weakens from §4 on, in three ways:

1. **Synthesis claims are stated above their earned level.** These are "the empty cell", "the core, under
   three names", "isolates the problems of degree two", the matrix verdicts, "dead"/"impossible" in Table 1,
   and the "pattern" paragraph. Several are internally inconsistent: the Selmer route in Fig. 16 contradicts
   the ladder in Fig. 17, and the grid in Fig. 15 does not encode the invariant its caption invokes. One is
   mathematically wrong: the "pattern" paragraph contradicts §4.5.
2. **Hypothesis strength is understated in the barrier statements.** "Binary Chowla in progressions" at
   level ≥ √x is much stronger than binary Chowla. A "PNT for λ in sieve form" at level θ > 1/2 is EH for λ,
   not a classical theorem. Fig. 5 says the barrier "holds at every level" without this condition.
3. **The status labels do not cover the most important statements.** The main structural claims of §5–§7
   have no label, or a mismatched one, while trivial facts carry [Lean]. The [lit] label is applied
   uniformly, but `data/refs-verification.md` records many of those sources as "not opened", "memory" or
   "AI reading". Several unrefereed preprints are used as if established, and so is one of the author's own.

None of this is fatal. The material supports an honest paper titled roughly "A map of the parity barrier
around the twin prime conjecture, with experiments and formal checks". It requires the synthesis to be
reduced to the level actually earned, and it requires one careful pass against the sources by a specialist.

---

## 1. Status discipline

### 1.1 Places where the wording implies more than is established

| Where | Wording | Problem | Earned level / fix |
|---|---|---|---|
| Abstract, p. 1 | "a sorting … which **isolates** the problems of degree two in one free variable" | This is an empirical observation about a self-selected catalogue of 43 results, and the catalogue is not in the paper. "Isolates" reads like a theorem. | "…in which every result we collected avoids problems of the shape 'one free variable, two prime conditions' [here, observation]". Put the catalogue in an appendix. |
| §1 p. 4, "Twins" paragraph; Fig. 8 caption; Appendix B | "binary Chowla's conjecture in progressions, which is believed but not proved" | The Lean hypothesis is used with sieve level θ ≥ 1/2. Chowla "in progressions" summed over moduli d ≤ x^θ is a **Bombieri–Vinogradov-type (θ=1/2) or Elliott–Halberstam-type (θ>1/2) strengthening of binary Chowla**. It is much stronger than binary Chowla and nowhere near known (binary Chowla itself is open). "Nobody expects Chowla to fail" understates what is assumed. | Name the hypothesis with its level: "binary Chowla with level of distribution θ (an EH-type strengthening of Chowla)". Print its definition. |
| Appendix B, p. ~21 | "Classical theorems taken as hypotheses: … `hyp_liouville_typeI` (the prime number theorem for λ in sieve form)" | If this hypothesis is instantiated at the same θ ≥ 1/2 as the barrier theorem, then for θ > 1/2 it is **Elliott–Halberstam for λ**, an open conjecture, not a classical theorem. For θ = 1/2 exactly, the endpoint matters: BV gives x^{1/2}(log x)^{−B}, not x^{1/2}. I cannot see the definition. Either way the status must be checked. | Print the Lean definition. State for which θ it is a theorem (BV for λ) and for which it is conjectural. If it is conjectural above 1/2, relabel it. |
| Fig. 5 (p. 5), caption and wall takeaway | "The parity barrier holds at every level" | Above level 1/2, Selberg's fake has the same sieve data as the integers only if **λ itself has that level** (EH for λ). This is the standard convention, but it is a hypothesis. | "…holds at every level θ at which λ is also equidistributed (unconditionally θ ≤ 1/2; above that, conditionally on EH for λ)". |
| Fig. 5 | "a whole function space of fakes (Ford–Maynard)" across all of [0,1) | Attribution and exact content are uncertain (see §2). The sharp results about Bombieri's sieve below level 1 are, to my knowledge, Ford 2005 [Fo05]. FM24 studies which Type I/Type II combinations produce primes. | Check FM24 and Fo05. State exactly which statement is used. FM24 is a preprint (refs list it as such), so mark it. |
| §2 takeaway, p. 6 | "**only** those built from λ are invisible" | This is fine as scoped ("among fakes built from Ω mod k"), and it is labelled [Lean]+[here]. Keep it. But "invisible" means "has the integers' sieve data", which is a different property from "fools a prime-detecting sieve". | Keep, but define "invisible" once. |
| Fact 1 "Reading", p. 7 | "a method that cannot distinguish z from −z sees gen where the fake is negligible and loses it where the fake dominates" | This is labelled [heur], which is correct. But the reader is not told that gen_x(z) is **fully known on the whole disc** \|z\|<2 by Selberg–Delange. The half-plane is a picture of where Selberg's fake differs from the truth. It does not show where any method has or lacks information. | Add one sentence saying so. Otherwise readers will think the left half-plane is "unknown". |
| §3 "Checkerboard", Fig. 8 caption | "sieve information cannot tell the two tables apart" | Sieve information acts on weight sequences, not on these tables. | "…cannot tell the two weight sequences apart". |
| §4.3, p. 10 | "the most powerful recent methods … see the sign of λ at a fixed shift" | Tao 2016, Tao–Teräväinen and Helfgott–Radziwiłł give **logarithmically averaged** statements, or statements "at almost all scales". The non-logarithmic binary Chowla conjecture is open. The text omits this here, and the matrix (Fig. 9) gives a bare ✓. | Add "(logarithmically averaged)" every time these results are invoked, including the matrix. |
| Fig. 11 caption | "Every twin prime lies in these methods' exceptional set" | This is true but tautological (p+2 prime has no prime factor in [10,1000] once p+2 > 1000). The substantive point is **precision**: these methods have error o(x), or o(log x) after log-averaging, while twins have mass x/(log x)². | Lead with the precision statement and keep the exceptional-set picture as illustration. |
| §4.5, p. 11 | "for the shifted primes {p+2}, however, no Type II estimate is known in any range that these frameworks can use; that, not the level, is the gap" | This is broadly right as expert consensus, and it is the best sentence in the paper. Label it [lit] (survey consensus) or [heur], and cite FI10 and FM24 for it. | Add a label. |
| §4.6, p. 12 | "This answers the case k=1 of a question Ford left open in 2005 [here]" | This is a novelty and priority claim resting on the author's own **unrefereed companion preprint** [RJB], and the paper does not say who has read it. | State Ford's question verbatim and state Theorem A precisely. Label it "[here; companion preprint, not refereed; read by …]". Prefer "we believe this answers…". |
| §4.6, third bullet | "Moduli up to a fixed power x^α are enough … the mechanism of Murty and Vatwani [lit]" | MV17 is about twins under EH. The statement "in Bombieri's setting, twisted level x^α suffices for every α > 0" is presumably RJB's adaptation. | Label it [here] (or [lit] only if MV or Bombieri state it in this form). |
| §4.7, p. 12 | "the parity-breaking step is Pellet's formula" | This is a simplification. Pellet's formula plus the shift-invariance of f′ is the Carmon–Rudnick / Bary-Soroker large-q mechanism. Sawin–Shusterman's fixed-q proof also needs substantial cohomological input. | "A key ingredient is…" [lit]. |
| §4.7 last line | "no continuous ±1-valued character of Gal(Q̄/Q) is −1 on all primes (Chebotarev) [here]" | This is correct and trivial, but it answers a question nobody asked. The relevant point is that λ is not pretentious to any character (Granville–Soundararajan). That is also where Siegel zeros enter. | Replace it with the pretentious formulation [lit]. |
| §4.8 and §6 item 3 | "**equivalently**, Selmer parity over a prime-indexed family" | This is unproved, and it contradicts "no implication between them is proved". Helfgott's formula carries extra local factors g·h. "At the edge" is not a Selmer-statistical condition at all. | Remove "equivalently". Say what is actually proved (Helfgott: root number = λ(M_E(t)) up to local factors, [lit] if read). |
| §5 (pp. 13–14) | "the parity barrier has been broken, many times … They take their bilinear information from **five** places" | Completeness is implied, but the list omits at least the mean-value/large-values theory of Dirichlet polynomials (primes in short intervals, Baker–Harman–Pintz) and Vinogradov-type exponential-sum bilinear forms (ternary Goldbach, Piatetski-Shapiro). See §3. | "…from (at least) these places". Restructure along two axes (see §3 below). |
| Fig. 15 caption | "The cell … is **empty**"; "the same wall: one free variable, total degree 2" | See §4 below: the grid does not encode the invariant, and the "1 free variable, 3+ conditions" cell is empty as well. | See §4. |
| Fig. 15 / §5 | "n²+h, h averaged†" with the dagger pointing to an unrefereed 2026 preprint | Averaged results for n²+h are **classical**: Baier–Zhao, "Primes in quadratic progressions on average", Math. Ann. 2007, and follow-ups. Confidence about the date is medium; confidence that averaged results predate 2026 is high. The preprint presumably improves the range of h. The dagger suggests the whole cell depends on a 2026 claim. | Cite the classical result for the cell and the preprint for the improvement. |
| §5 last paragraph | "a reading of its proof shows that the method needs at least X^{1/3} values of h [here]" | This states a necessity about another group's method from the authors' own reading. | "as written, the argument uses an average over ≥ X^{1/3} values of h; we see no way to reduce this to one h [here]". |
| §6 heading and text | "What would suffice … and **the core**"; "Removing what is classical leaves **one missing idea**" | This is a belief, labelled [heur], but the heading and the closing paragraph ("the missing idea must supply…") present it as a finding. Item 3 is literally the twin prime conjecture restated: Ω((k−1)(k+1)) = 2 essentially means that k±1 are both prime. | See §4 below. |
| §7, p. 15 | "Prescribing the member would need a sieve level above 1, beyond even EH [here]" | This is an impossibility claim about all methods, made on a [here] basis. | "Pintz's argument, run with a prescribed member, would need level > 1". |
| §7, p. 16 | "Two 2026 preprints, unrefereed **and prepared with AI assistance**" | This is a factual claim about other authors' papers. Unless those papers state it themselves, it should not be made, and if they do it should be cited. "Without proof in the current version" also needs a version number. | Remove it, or quote the papers' own statements with version numbers. |
| §7 / Fig. 17 | The MU box: "μ(p+2)=±1 each for half of the primes with p+2 squarefree" vs text: "they restrict to p+2 having a few prime factors in a medium window" | These are two different statements. The first, over all p, would be a far bigger result: a Type II statement for shifted primes, and close to the very thing §4.5 calls "the gap". If the preprint claims the unrestricted form, the paper's own map predicts it should be met with great scepticism. | State exactly what each preprint claims (with arXiv version) and whether the restriction is in the hypothesis or only in the proof. If unrestricted, say explicitly that the claim would contradict the map's expectations and is therefore doubly unverified. |
| §8 takeaway, p. 17 | "The picture is exact; it is not yet a method" | Only the imaginary-axis zeros of the fake are exact ([Lean]). The rest of Fig. 18 is [num] at x ≤ 10⁷. | "The fake's zeros on the axis are exact; the absence of true zeros near the axis is observed up to 10⁷". |
| §8, p. 17 | "Jentzsch–Szegő-type accumulation", "the gas condenses into its cheapest particle", "the first-order root forced by the vanishing constant coefficient" | These carry no label. The first two are heuristics or analogies. | Add [heur] (or prove the third, which is elementary). |
| Table 1 | verdicts "dead", "impossible", "refuted" | "Dead" here means "did not work as we tried it", not a theorem. "Impossible" (symmetry) has no stated class of maps. "Refuted [num]" (λ like a character mod 163) refutes something that is a theorem. | Use a fixed vocabulary: *disproved* [Lean/lit], *reduces to X* [here], *no progress* [num/heur]. Give one status label per row. Define the symmetry class. |
| §9 "A pattern" | "aggregated and linear in the weights … then some fake shares it" | **This is wrong as stated.** Type II sums Σα_mβ_n a_{mn} are linear in (a_n) for fixed α, β, and they do break parity (§4.5, FI98, Harman). What matters is that bilinear information is a family of functionals indexed by arbitrary coefficients, equivalently a norm bound, and that it is quadratic after Cauchy–Schwarz (dispersion). The closing claim that "the only estimable nonlinear statistics we know, the Gowers norms, average over shifts" ignores the dispersion method. | Rewrite or delete. A correct version: "Type I statistics are linear functionals indexed by moduli, and a fake shares any such finite family; Type II statistics are norm bounds over arbitrary coefficient sequences, and no fake is known to share them; per-integer tests (Fermat, Wilson) are not estimable". |
| §11 and Appendix B | "Each statement has been checked against its informal reading" | By whom? The paper's own label legend does not distinguish human from AI checks. | Name the checker (person or AI instance) per theorem. |
| Appendix B | "The barrier theorems carry the side condition θ ≥ 1/2 … It is not used in the proofs; it is a semantic guard" | A hypothesis that is unused in the proof yet needed "semantically" signals that the formal notion of sieve equivalence (`PairTypeIEquiv'`) may not capture what a sieve uses. The admitted earlier formalisation, "true for a trivial reason", is a second such signal. | Print the definitions of `PairTypeIEquiv'`, `DetectsTwinsDensely`, `hyp_chowla_typeI'` and `hyp_liouville_typeI` in the appendix, in Lean and in words. Have them read by a specialist. Without the definitions the reader cannot evaluate the single non-trivial Lean theorem in the paper. |

### 1.2 Misuse or missing use of the labels

- **[lit] conflates three reading levels.** `data/refs-verification.md` records, for example, HB83 as "memory",
  MR10 as "memory", Bom76, FI98a, HB01, BFI86, HL23 and Mon73 as "not opened", and MV17, FM24, Fo05,
  SS22, GS24 and GMPP26 as "AI reading". The paper's [lit] promises "someone else proved it; we cite where".
  For a paper whose selling point is status discipline, the reader needs to know which [lit] statements were
  checked against the source. Recommendation: a "read" column in the bibliography (human / AI / not opened),
  and no [lit] for a specific numerical claim (8/33, (log N)^{6+ε}, √H, 685090p², |d| ≤ 16, 2/3) unless the
  source was opened.
- **No label for preprints.** FM24, GS24, HR, He (Helfgott 2004, arXiv only), GMPP26, LWW26, Lic26 and RJB are
  all preprints. GS24 and FM24 sit inside [lit] claims (Fig. 15, Fig. 5). Add a **[pre]** marker, or "[lit,
  preprint]", and never let a preprint carry a cell or arrow in a figure without it.
- **[Lean] on trivia.** Fact 1(a) is complex conjugation, Fact 1(c) holds by definition, and the alternating-form
  parity, the digit identities and the K-ladder implications are elementary. Formalising them is fine, but
  the labels make them look as weighty as the barrier theorem. One sentence in §1 ("most [Lean] items are
  elementary; their role is to pin down definitions") would make the calibration honest.
- **Missing labels on main claims.** Fig. 9 (the whole matrix: each cell is a claim), Fig. 15 (the empty-cell
  observation; only the caption's last sentence carries [lit], which is the wrong label, since "not found
  among 43 results" is [here]), Fig. 16 boxes (each hypothesis should name its status: standard conjecture,
  ours), §4.2 "dilation … at a cost of the factor zw [here]" (fine), §4.7 Pellet paragraph, §8 most
  sentences, and Table 1 rows.
- **[num] used to "refute" a theorem**: Table 1, "λ locally like a character". That λ is not locally a
  character is classical. The mod-163 coincidence is Euler's n² + n + 41 / Rabinowitsch phenomenon: χ₋₁₆₃(p) =
  −1 for all p < 41. Use [lit] and turn it into the entry point for the Siegel-zero/pretentious discussion
  (§3 below).
- **Consistency across documents.** The date line says "Draft, 8 December 2026", while the PDF and the Pilatte JAMS
  reference are from 9 Dec or later. The bibliography contains Mer23 (largest prime factor of n² + 1), which is
  never cited: either cite it in the n² + 1 discussion or drop it.

### 1.3 Classification of the paper's statements by kind (for the authors' checklist)

- **Published theorems used** (need [lit], ideally read): Chen; Zhang/Maynard/Polymath; MRT19; BV; Selberg–Delange;
  Bombieri 1976; FI98, FI98a; HB01; HB83; Harman; Fo05; MV17; SS22; DD10; PR12; Tao16; Pilatte; KPP93;
  GM87; Pintz 2010 (arXiv only: check whether it was published); GGPY.
- **Known conditional results**: HB83 (Siegel zeros ⇒ twins); FI98 (level + (B) ⇒ primes); MV17; HL ⇒ twins; GRH-
  conditional statements of KPP93.
- **Conjectures**: EH, Chowla (and its level-θ form), HL, GRH, the hypothesis in MV17.
- **Heuristics/analogies**: half-plane reading; precision budget; Lee–Yang/primon gas; "core under three names";
  "dilation costs everything at the twin corner".
- **Numerics**: Figs. 1 (bottom), 3, 4, 6, 7, 8, 10, 11, 13 (digital Möbius), 14 (finite sizes), 18.
- **Authors' own observations or arguments**: the trinity reduction; the U² O(1/x) statement; Theorem A/A′ of RJB;
  the empty-cell sorting; the GMPP26 reading; Pintz "would need level > 1"; "where it stops" (§7).
- **Recent preprints treated as established**: FM24 (Fig. 5, Table 1 row 3, §4.5), GS24 (Fig. 15), HR (§4.3),
  GMPP26 (Fig. 15 dagger, partially flagged), RJB (§4.6, Fig. 12 "Theorem A, A′"). LWW26 and Lic26 are
  correctly flagged as claims.

---

## 2. Mathematical correctness of statements about the literature

Confidence: H = high, M = medium, L = low. A doubt marked "check" means "open the source before the next draft".

| Item | Assessment |
|---|---|
| Chen 1973; Zhang; Maynard; Polymath 246, k = 50 (p. 2) | Correct (H). |
| MRT19: almost all h ≤ H, H ≥ x^{8/33+ε} (p. 9) | Correct as I recall it (M–H). |
| KPP93: GRH, windows (log N)^{6+ε} for Goldbach (p. 9) | Plausible (M). Check. |
| "The floor … below windows of length about log x the averaging arguments fail even under GRH (the h = 0 term dominates; MRT)" | The attribution to MRT is doubtful (L–M). This looks like a folklore heuristic, not a stated result of MRT19. Check, or label [heur]. |
| "The collapse … known methods leave about √H exceptions" | Plausible for the Goldbach-in-short-intervals literature (M). Check. |
| Green–Tao finite complexity; (n, n+2) has infinite complexity | Correct (H): the two affine forms have parallel linear parts. |
| Selberg–Delange for Ω requires \|z\| < 2 because of the factor (1 − z/2)^{−1} | Correct (H). |
| Trinity: Σ ω^{Ω(n)} ≍ x(log x)^{−3/2} | Correct (H): Re ω − 1 = −3/2, 1/Γ(ω) ≠ 0, H(ω) ≠ 0. |
| Footprint asymptotics (Fig. 6) | Consistent with theory (H): the trinity footprint ≍ x(log x)^{−1/2} ≫ π(x); the parity footprint = o(π(x)) up to D ≤ √x by PNT plus a summation over d. Saying so in the caption would make the figure informative. |
| Fact 1(b) | Correct (H). The formulation at zeros (\|gen(z)\| ≤ ε\|gen(−z)\|) is sensible. |
| Precision budget (§4.4) | The arithmetic is right. The "trivial bound" Σ r^{Ω(n)+Ω(n+2)} ≪ x(log x)^{2r−2} is actually a theorem (Nair–Tenenbaum / Henriot type bounds for products of multiplicative functions at shifted arguments), not only a heuristic. Cite it and the step becomes [lit]. |
| FI98 asymptotic sieve: "level beyond x^{2/3}" | **Check (L–M).** I cannot confirm the exponent 2/3 from memory. The x²+y⁴ application has a level well above 1/2. Make sure the exponent and the "side conditions" match the theorem as stated in FI98 (or Opera de Cribro, ch. on the asymptotic sieve for primes). Also verify the quote "we have no idea how to prove … (B)" verbatim with a page number. |
| Harman's sieve: "breaks parity for lower bounds with sieve information only at level x^{1/2}, provided Type II estimates…" | Correct in spirit (M–H). |
| Ford–Maynard: "map exactly which combinations … produce primes, with discontinuities" | Matches my recollection of the abstract (M). But Fig. 5's "whole function space of fakes (Ford–Maynard)" below EH level may belong to Fo05 or Bombieri, or be FM24's but stated differently. Check. FM24 is a preprint as far as the bibliography knows. |
| Bombieri's asymptotic sieve: one parameter under EH (level x^{1−ε}) | Correct (H), and standard (also Tao's blog, FI10). |
| Murty–Vatwani | **The paper states their theorem in three incompatible ways.** Fig. 12 caption and the Fig. 16 box say it "needs EH". §6 item 2 says "level x^{1−θ} for Λ(n)μ(n+2) together with EH for the primes at level x^θ". §7 says "with Bombieri–Vinogradov for the primes this asks for level slightly above √x". At most one of these can be the theorem. The third makes the EH requirement disappear, which changes the route figure. Read MV17 (marked "AI reading" only) and state it once, precisely, with its exact level hypothesis. (H that there is an inconsistency, L about which version is right.) |
| Sawin–Shusterman: q > 685090 p², q a power of an odd prime | I cannot confirm the constant (L). Check. The broad statement (twins with HL asymptotic in F_q[T] for fixed large q, degree → ∞) is correct (H). |
| Pellet's formula: μ(f) is a character of disc(f), and (f+2)′ = f′ | Correct (H). This is the Carmon–Rudnick/Bary-Soroker mechanism. |
| Helfgott root numbers: W(E_t) = g·h·λ(M_E(t)) | Correct in spirit (M–H). Note that Helfgott's results on averages are conditional on squarefree-sieve hypotheses for degree > 3. The paper should not suggest the formula is unconditional in all families without checking. |
| DD10: parity of the 2^∞-Selmer rank = root number | The 2-parity over Q is due to **Monsky (1996)**. DD10 prove p-parity for all p over Q (H). Cite Monsky for p = 2. |
| Poonen–Rains: even and odd laws share the moments Π(2^i + 1) | 3, 15, 135 match Π_{i≤m}(2^i + 1) (H). That the moments agree after conditioning on parity, in the limit, is consistent with PR (M). The indeterminacy remark is fine: an explicit pair of distinct laws with equal moments is itself the instance. |
| "Moments of Selmer sizes cannot see parity" | Correct as a remark about the Bhargava–Shankar-type method (M–H). |
| Markov-chain methods (Swinnerton-Dyer, Kane, Klagsbrun–Mazur–Rubin) "obtain parity by counting prime factors mod 2" | Plausible (M). These are works the reviewer has not seen read. |
| Heath-Brown 1983: infinitely many Siegel zeros ⇒ twins | Correct (H). Bibliography status "memory", so open it. |
| K0 (λ(p+2) = −1 i.o.) open in the refereed literature; Pintz: some even \|d\| ≤ 16 | I believe K0 is open (M). The value 16 I cannot confirm (L). Pin10 is cited as arXiv 2010: check whether and where it was published, and whether the value of d was later improved. |
| Chen ⇒ K0 or K0′ | Correct (H). |
| Lee–Yang 1952 | Correct (H). A real-axis zero signals a transition only as a limit of complex zeros pinching the axis. Minor. |
| "Selberg–Delange does break parity in one variable" | This is a confusing phrase: there is no parity barrier for one-variable analytic methods. Rephrase as "one-variable analytic information (zero-free regions) is not subject to the parity barrier". |
| Montgomery / Goldston–Montgomery | Correct (H). |
| GMPP26, LWW26, Lic26 (2026 arXiv) | Outside the reviewer's knowledge. Cannot be confirmed. Treat only as reported claims, and quote their abstracts. |

---

## 3. Taxonomy

### 3.1 Missing results and approaches (by importance for this map)

1. **Matomäki–Radziwiłł (2016) and Matomäki–Radziwiłł–Tao (averaged Chowla, 2015).** These are the foundation
   of every "bulk" method in §4.3, and they are absent. Without them the edge/bulk dichotomy has no anchor.
2. **Tao–Teräväinen** (odd-order log-Chowla; "Chowla at almost all scales"). This is needed to state the bulk
   row of the matrix correctly: log-averaged, odd order, almost all scales.
3. **Granville–Soundararajan, the "pretentious" view; Friedlander–Iwaniec, "The illusory sieve"**. This explains
   *why* a Siegel zero breaks parity: λ pretends to be χ, so λ becomes "structured". It turns the Siegel row of
   Fig. 9 and the "λ like a character mod 163" row of Table 1 into one coherent story. This is the single most
   useful conceptual addition.
4. **Sources of Type II information missing from the "five places"** (§5):
   - mean values and large values of Dirichlet polynomials (Huxley; Heath-Brown; **Baker–Harman–Pintz**,
     primes in short intervals; Harman's book is cited but not for this);
   - Vinogradov/Vaughan bilinear exponential sums (ternary Goldbach; Piatetski-Shapiro, which sits in Fig. 15
     without its source of Type II);
   - Kloosterman-sum / spectral bounds (Deshouillers–Iwaniec) underlying **Bombieri–Friedlander–Iwaniec**
     (cited only for the "dispersion" row) and the Fouvry–Iwaniec and Merikoski results;
   - Deligne/étale cohomology (Sawin–Shusterman, function fields; Fouvry–Kowalski–Michel trace functions).
5. **Classical results on n² + 1 and the Landau cell**: Iwaniec (n² + 1 = P₂, 1978) and **Merikoski (largest prime
   factor of n² + 1)**, which is already in the bibliography (Mer23) and uncited. Also Baier–Zhao (n² + h on
   average), which the dagger should point to.
6. **Heath-Brown, "Almost-prime k-tuples" (1997)** and the GGPY line on λ at consecutive values. These are the
   natural neighbours of the K0 ladder.
7. **Maynard's incomplete norm forms** (one prime condition, many variables, polynomial structure). This fits the
   "number ring" source and shows the cell structure is about algebraic factorisation, not just counting
   variables.
8. **Lichtman's refereed work** (e.g. on primes in progressions to large moduli and shifted primes), and Pascadi
   (large sieve / level for smooth moduli). These are the natural citations if the paper wants to say what
   current level-of-distribution technology for shifted primes is.
9. **Heath-Brown on Siegel zeros and twin primes** is present. **Bombieri's asymptotic sieve** is present.
   **Ford–Maynard**, **Harman**, **Chen**, **MRT**, **Green–Sawhney**, **Pilatte** and **Sawin–Shusterman** are present.
   **Grimmelt–Merikoski** and **Pascadi** appear only via the 2026 preprint.

### 3.2 Consistency of the classification

The paper uses three classifications that do not line up:

- Fig. 9 rows: kinds of information (sieve, one-variable, shift-averages, bulk sign, Gowers, dispersion,
  hypothetical Type II, function fields, Siegel zero).
- §5 "five places": an Euler product, number rings, digit Fourier structure, GL(2) spectral/dispersion, a
  second variable.
- Fig. 15 cells: free variables × prime conditions.

The five places mix **where the bilinear structure comes from** (factorisation in a larger ring, a second
free variable, dilation) with **which analytic engine estimates it** (Fourier analysis, spectral theory,
Dirichlet polynomials, Gowers norms, cohomology). "An Euler product" is not Type II information at all: it
is the analytic input that makes Type I and Type II unnecessary in one variable. The matrix rows are
partly settings (function fields), partly hypotheses (Siegel zero, Type II for p+2) and partly method
families.

**Recommendation: a single two-axis table** replaces the "five places" sentence and organises Fig. 15.

- Axis A, the **source of the bilinear structure**: (A1) the sequence itself is multiplicative (primes, λ:
  Vaughan/Heath-Brown identities); (A2) factorisation in a number ring or function field (FI x²+y⁴, HB
  x³+2y³, Maynard norm forms, Fouvry–Iwaniec); (A3) a second free variable (MRT shift-averages, Green–Tao,
  Green–Sawhney, Baier–Zhao); (A4) digit or Fourier structure of the set (Mauduit–Rivat, Maynard); (A5) a
  manufactured variable, a factor forced into a window (the 2026 claims; bulk methods).
- Axis B, the **analytic engine**: exponential sums; Dirichlet-polynomial mean values; Kloosterman/spectral;
  Gowers/transference; étale cohomology.

The twin problem then sits where A1 is unavailable (p+2 is not multiplicative in p), A2 is unavailable
(no ring in which n(n+2) factors usefully: the "hidden layer" row of Table 1 says exactly this, and should
move here), A3 is excluded by definition (fixed h), and A5 loses the twins themselves (§7). That is the
honest content of "the empty cell", and it is more convincing than the grid.

### 3.3 Is the Type II distinction clear?

Partly. §4.5 is good, but three distinctions should be explicit:

1. Type II information **for the primes** (as the sequence being summed, e.g. Σ α_m β_n Λ(mn)), which is
   classical and comes from multiplicativity, versus Type II information **for the sequence in which primes are
   sought** (a_n = 1[n−2 prime]), which is what twins need and which is unknown.
2. Type II **ranges**: which (M, N) windows are needed, a point Harman and FM24 make central. The paper says
   "in any range these frameworks can use" but never draws the range picture. A small figure of the Type I /
   Type II exponent plane, with what is known for Λ and what is needed for 1[n−2 prime], would replace much text.
3. **Möbius-twisted Type I** (§4.6, Hooley/Ford/MV) as a third kind, which the paper introduces well. Say
   explicitly whether it is formally weaker than, stronger than or incomparable to Type II.

---

## 4. The "empty cell" and "the core under three names"

### 4.1 The empty cell (Fig. 15, §5)

As presented, the argument is **not compelling**, for four reasons.

1. **The grid does not encode the claimed invariant.** Landau's n² + 1 is one free variable and *one* prime
   condition, so on the grid's own axes it belongs in the lower-left cell, next to PNT, Maynard's digits and
   Piatetski-Shapiro, a non-empty cell. The caption rescues it with a different invariant (total degree two of
   the product of prime conditions) that is not an axis. The figure therefore shows one classification and
   argues from another.
2. **The cell is not unique.** "One free variable, three or more prime conditions" (prime triplets, k-tuples) is
   also empty. It is drawn as "—", which looks like "not applicable".
3. **"Degree two" is not the boundary.** n³ + 2 (degree 3, one variable, one condition) and n(n+2)(n+6) (degree 3)
   are equally out of reach. The natural invariant is "a polynomial of degree ≥ 2 in a single free variable",
   which is Schinzel's Hypothesis H in one variable. That is a classical framing (Bateman–Horn), not a new
   one. Alternatively, use the classical "thinness" exponent: number of values up to X. FI x²+y⁴ has X^{3/4},
   HB x³+2y³ has X^{2/3}, Piatetski-Shapiro has X^{1/c}, Maynard's digits have X^{1−δ}, and Landau has X^{1/2}.
   Twins, however, are not thin; they are a two-condition problem on a dense set. The paper is joining two
   different obstructions: **sparsity** (Landau) and **simultaneity at a fixed shift** (twins). Both are
   parity-bound, but for different structural reasons. Merging them under "degree two" hides that.
4. **The evidence base is invisible.** "43 results, catalogue in the repository", selected by the authors, is
   not reproducible from the paper. The sentence "this is 'not found among 43 results', not a theorem" is
   honest, but it carries [lit], which is the wrong label: it is [here].

**How to present it at the earned level.** Replace the grid with the two-axis table of §3.2 and say:
"Every unconditional parity-breaking result we know (catalogue in Appendix C) obtains its bilinear structure
from one of A1–A5. For twins at a fixed shift, A1–A4 are unavailable for stated reasons, and A5 loses
exactly the twins (§7). This is an observation about known methods, not a theorem [here]." Keep a small grid
if wanted, but with the **density/thinness** axis or a "degree in the single variable" axis. Show both
empty cells, and put n² + 1 where the axes place it.

### 4.2 The core under three names (§6)

The [heur] label and "no implication between them is proved" are correct. Everything around them overstates.

- Item 1 (FI condition (B) for p+2) and item 2 (MV twisted equidistribution plus a level for the primes) are
  both **known sufficient conditions** in the literature. It is fair to say they are two formulations of "the
  missing parity-sensitive input for shifted primes". Whether they are equivalent, or one implies the other,
  is an interesting open question, and §4.6's twisted-vs-Type II remark is the place to ask it.
- Item 3 is not a third formulation of an input. "λ along k² − 1 at the edge" is the twin prime conjecture in
  different notation: Ω((k−1)(k+1)) = 2 essentially forces k ± 1 both prime. The "equivalently, Selmer
  parity over a prime-indexed family" is unproved and, by the paper's own ladder, cannot work as stated.
  A balanced-parity (cancellation) statement over a family is a K1-type statement, and Fig. 17 shows that
  cancellation statements give K0/K0′, not twins.
- **Fig. 16 contradicts Fig. 17.** Fig. 16 draws a (dashed) arrow from "Selmer parity balanced over a
  prime-indexed family" to "infinitely many twin primes". By the paper's own ladder, cancellation gives
  K0 and K0′, not twins. The arrow should go to K1/K0, or be removed.
- The closing paragraph of §6 ("the missing idea must supply the part of G(z,−z) that is even under the double
  rotation, near z = 0, with error smaller than x(log x)^{−2} …") is a restatement of the problem (count twins
  with error smaller than their number) in the z-coordinates. It is fine as a summary, but it is not a constraint
  derived from the map.

**Earned presentation**: "Two known sufficient conditions isolate the missing input in different languages:
(B) and the MV hypothesis. We do not know whether either implies the other. The Selmer reformulation
expresses parity questions about polynomial values; for twins it reaches only the cancellation branch
(K1 ⇒ K0, K0′) unless restricted to the edge, where it is the twin conjecture again." Drop the word "core".

---

## 5. Value of the generating-function view, the zeros section, analogies and "ideas we tested"

**The z-plane (§3).** It is useful as **notation**: it unifies Selberg's fake (an even function), the gap-2 fake
(odd under the double rotation), the twin count as the z¹w¹ (or z²-on-w = −z) coefficient, and the
trinity question. Fig. 7 is attractive and correct. But the section must state plainly that (i) gen_x(z) is
completely known on \|z\| < 2 (Selberg–Delange), so the half-plane is a picture of where the fake *differs*, not
where information is *missing*; and (ii) for G(z,w), the two-variable object that matters, nothing is known
anywhere except on the torus \|z\| = \|w\| = 1 in log-averaged form. The informative picture would be a
**(\|z\|,\|w\|) or (z,w)-real-slice diagram of where any asymptotic for G is known** (Tao/Tao–Teräväinen on
the torus, log-averaged; Selberg–Delange on the axes w = 1 or z = 1; nothing near the origin, where the twins
are). That would make the z-plane earn its place as a coordinate system for *information*, not only for
the fake. "Astra's criterion" in spirit: say explicitly that the coordinates give no new estimate.

**Precision budget (§4.4).** This is valuable. Merge it with edge/bulk (§4.3). Both say "the methods that see the sign
have error o(x), and the twins are x/(log x)²". The trivial bound is a theorem (cite Nair–Tenenbaum or
Henriot) and the budget step can then be [lit] + [here].

**Zeros (§8).** This is the weakest section relative to its length (1.5 pages, a three-panel figure). Most
observed features are explained as elementary (the Jentzsch ring, n = 1, the vanishing constant term), the one
exact fact is trivial (a real function changes sign ⇒ zero), and the proposed "theorem keeping zeros away from
the imaginary axis" has no stated route to a twin count: there is no Jensen/Hadamard-type argument
extracting a coefficient from a zero-free strip of polynomials of degree ≍ log x. Recommendation: cut to a
half-page subsection in "What we tested", with one panel (left), and state the open question precisely:
"Does a zero-free strip |Re z| < c for P_x(w) − P_x(−w)-type polynomials imply any bound on the twin
coefficient?" If no implication can be sketched, say the zeros give a picture, not a method.

**Analogies.** The Lee–Yang/primon-gas framing, the "polynomial ring with carries" and the Selmer section are
interesting but cost a lot of space for a map whose stated audience includes specialists. The Selmer
material contains a genuine and nice observation (moments cannot see parity: Fig. 14) that parallels
Selberg's fake well. Keep that, and cut the "equivalently" claims. The digits section (§4.7 second half,
Fig. 13) is a dead end by the paper's own account ("no multiplicative information survived"). Move it to
"What we tested".

**Ideas tested (§9, Table 1).** This is valuable and distinctive: few papers record failures. Tighten it:
(i) one status label per row; (ii) uniform verdict vocabulary; (iii) for each row, the *general rule* the
failure teaches, in the map's own terms (which column of the matrix, which axis of §3.2); (iv) remove or
rewrite "A pattern" (wrong, see §1.1); (v) fix the mod-163 row (classical); (vi) give the symmetry row a
precise class of maps. Rows that duplicate main-text material (trinity, Selmer, Lee–Yang, digit
polynomials, dilations) should just point back.

---

## 6. Figures

| Fig. | Faithful? | Implies more than proved? | Suggestion |
|---|---|---|---|
| 1 (sieve grid + relative differences) | Yes. | The caption "that they tend to 0 is the PNT" is right for fixed d. | Fine. Consider dropping the Eratosthenes grid (textbook) to save space. |
| 2 (strip) | Yes. | No. | Fine. |
| 3 (multiples) | Yes. | No. | Fine, possibly merge with Fig. 2. |
| 4 (fork) | Yes, and the best figure. | No. | Add the theoretical curve (Buchstab/fundamental-lemma prediction) as a line, which upgrades it from [num] to [num] matching [lit]. |
| 5 (ruler) | Partly. | "Holds at every level" without the λ-level condition; the "Ford–Maynard" attribution; the FI 2/3 marker (check). | Make the barrier band conditional above 1/2 (hatched: "if λ has this level"). Add a second axis, or inset, for Type II ranges. That is the information the paper says is missing. |
| 6 (footprints) | Yes. | The caption is honest ("only the trend separates them"). | Plot the normalised footprint against log x with the theoretical slopes (log x)^{1/2} and → 0. Then it shows the asymptotic, not just the finite trend. |
| 7 (half-plane) | Yes (\|gen(−z)/gen(z)\| at x = 10⁶). | It could suggest the left half-plane is "unknown". | Add a caption sentence: "gen is known on the whole disc; the colour shows where the *fake* differs". |
| 8 (checkerboard) | Yes. | "Sieve information cannot tell the two tables apart" should read "weight sequences". | Fine. Strong figure. |
| 9 (requirement matrix) | **Questionable.** | Every cell is an unlabelled claim. The bulk row ✓ at fixed shift omits log-averaging. The dispersion row "sign ×" is unclear (BFI handles Λ, so the sign is supplied by the primes). Type II "+ level ≥ x^{1/2}" conflicts with "beyond x^{2/3}" in §4.5. Hypothetical rows and a different *setting* (function fields) are mixed with method rows. | Split into (a) methods (rows aligned with §3.2's axes) and (b) hypotheses/settings below a rule. Add a fourth column, "precision" (error ≪ x/(log x)² ?), and a footnote marker for "log-averaged". Give each ✓ a citation key. |
| 10 (bars) | Yes. | It is labelled "not evidence". Good. | Fine. |
| 11 (edge/bulk) | Yes, but the right panel is tautological for twins. | No. | Replace the right panel with the **precision** picture: error sizes of bulk methods vs the twin mass. |
| 12 (twisted level) | Faithful to RJB as described. | It presents "Theorem A, A′" (an unrefereed preprint by the author) as established. The caption says "needs EH" (see the MV inconsistency). | Label "[here, companion preprint]". Fix the MV statement. |
| 13 (digits) | Yes. | No. | Move to "What we tested". |
| 14 (Selmer) | Yes. | Fine as labelled. | Keep, shortened. It is the best analogy figure. |
| 15 (cell grid) | **Not faithful to its own caption.** | "Empty" is presented as unique; the invariant is not on the axes; a preprint carries a cell. | Redo per §4.1. Include the catalogue as Appendix C with each result's cell and bilinear source. |
| 16 (routes) | **Inconsistent.** | The Selmer arrow contradicts Fig. 17. The MV box says EH, but §7 says BV suffices. The "joint Selberg–Delange law" route is the authors' own [here] formulation, and its arrow is "dashed: not proved". | Remove the Selmer arrow (or redirect it to K0). Give each box its status (standard conjecture / ours) and the theorem behind each arrow (HB83, FI98, MV17). Move the joint-law box to a footnote unless its implication is proved. |
| 17 (ladder) | Mostly. | The MU box statement does not match the text's description of what the preprints restrict to. | Fix the MU box to the preprints' exact claim, with arXiv version. Add Pintz (some d ≤ 16) as a side node; it is the strongest known result on the ladder. |
| 18 (zeros) | Yes as numerics. | The takeaway "the picture is exact" overclaims. | Cut to one panel (or move to an appendix). |
| Table 1 | — | See §5. | — |

Overall, the figures carry real information and could carry more with less text. Concretely: give
Fig. 4 and Fig. 6 theoretical overlays; give Fig. 5 a Type II inset; give Fig. 9 a precision column and
citations; redo Fig. 15 as the two-axis table. Then §4.1–§4.5 can shrink by about a third.

---

## 7. Proposed architecture

Current order: wall → trinity → z-plane → kinds of information (8 subsections, including digits and Selmer) →
known ways/empty cell → routes/core → smallest crack → zeros → ideas tested → checklist → disclosure.
The problem: exploratory material (z-plane, digits, Selmer, zeros) is interleaved with the literature map,
so a specialist cannot tell where the map ends and the programme begins.

Proposed:

1. **The problem** (≈1 p.). Twin primes; what is known (Chen, Maynard–Tao, MRT, function fields: one box);
   the reader's contract (labels, including [pre] and the reading-level convention). Current §1 opening.
2. **The mechanism** (≈3 pp.). Sieve information; Selberg's fake; the multiples identity; the worked example
   and fork (Fig. 4); the gap-2 fake *with the hypothesis stated at its true strength*; the Lean barrier
   theorem with its definitions in words; level vs parity (Fig. 5, conditional above 1/2); Bombieri's
   one-parameter result. Then "why parity, not trinity" (current §2) as the closing subsection, with the z-notation
   introduced minimally (gen, G, the fake as z ↦ −z). Move Fact 1 and Fig. 7 here as a single "coordinates"
   subsection, stating that it is notation, not information.
3. **The landscape of what is known** (≈3 pp.). (a) Unconditional parity-breaking results via the two-axis table
   (source of bilinear structure × analytic engine), with the catalogue in Appendix C; (b) results near twins,
   sorted by what they lack: Chen (edge without sign), MRT (shift-average), Tao/Tao–Teräväinen/HR/Pilatte
   (sign without edge, log-averaged), Pintz (K0 for some d), function fields (Pellet); (c) one-variable
   analytic information and RH/GRH (current §4.1).
4. **The boundary** (≈2.5 pp.). The requirement matrix (revised); the three averaging obstructions (floor,
   collapse, invisibility); edge/bulk merged with the precision budget; the earned version of the "empty cell"
   (§4.1 above).
5. **Sufficient conditions and routes** (≈2.5 pp.). Fig. 16 corrected; FI (B); Harman/Ford–Maynard ranges with a
   Type I/Type II exponent figure; MV stated once and correctly; the twisted-level threshold (RJB, flagged); the
   ladder K0/K0′/K1 as intermediate targets, with the 2026 preprints in a clearly marked "claims" box; "where it
   stops" (§7 current). The "two formulations of the missing input" replaces "the core under three names".
6. **What we tested** (≈2.5 pp.). Table 1 revised; short subsections for the exploratory lenses (z-plane zeros,
   digit polynomials, Selmer moments, Lee–Yang), each stating its testable consequence and its verdict; the
   corrected "pattern" (Type I = linear functionals indexed by moduli; Type II = norm bounds; per-integer
   tests not estimable).
7. **Open frontier** (≈1 p.). A numbered list of *precise* open questions the map exposes: (i) any Type II
   range for 1[n−2 prime]; (ii) the twisted-level gap x^{1/(7 log log x)} < D < x^α; (iii) K0 at d = 2; (iv)
   whether (B) and the MV hypothesis are comparable; (v) the Selmer prime-indexed balance as a K1-type target;
   (vi) any implication from zero-free strips to coefficients. Then the checklist (current §10), which is good.
- Appendices: A glossary; B Lean statements *with definitions* and a named checker per theorem; C the 43-result
  catalogue; D AI disclosure and the reading level of each source (from `data/refs-verification.md`).

What to merge: §4.3 + §4.4; §2 into §2-mechanism; §3 (z-plane) reduced into mechanism. What to move: §4.7
(digits half), §4.8 (Selmer), §8 (zeros) into "What we tested"; §4.7 function-field half into the landscape.
What to cut: the "earlier formalisation" sentence on p. 4 (repository history, belongs in errata); the
Chebotarev sentence; "A pattern" (unless rewritten); two of the three Fig. 18 panels. What to add: the two-axis
Type II table, the Type I/II exponent figure, Matomäki–Radziwiłł / Tao–Teräväinen / Granville–Soundararajan,
the catalogue, the Lean definitions.

Target length: about 18–20 pages including appendices (currently 24), with more information per page.

---

## 8. Prioritised improvements (by real value)

1. **Fix the internal contradictions in the route/ladder/core material.** Remove the Fig. 16 arrow "Selmer
   parity balanced → twins", or redirect it to K0/K1. Delete "equivalently" in §4.8/§6 item 3. Acknowledge that
   item 3 is the twin conjecture restated. Retitle §6 "Two formulations of the missing input" and drop
   "the core".
2. **State the hypotheses of the barrier theorems at their true strength.** Print in Appendix B, in Lean and in
   words, the definitions of `PairTypeIEquiv'`, `DetectsTwinsDensely`, `hyp_chowla_typeI'` and
   `hyp_liouville_typeI`. Relabel `hyp_liouville_typeI` as conjectural for θ > 1/2 if it is used there. Call
   the Chowla hypothesis "binary Chowla at level θ (EH-type)". Make Fig. 5's "holds at every level" conditional
   above 1/2. Explain why the unused guard θ ≥ 1/2 is needed, and have a specialist read the definitions.
3. **Make Murty–Vatwani consistent.** Open MV17. State its theorem once with its exact level hypotheses, and make
   Fig. 12, Fig. 16, §6 item 2 and §7 all agree. This decides whether the MV route needs EH.
4. **Redo the "empty cell" at its earned level.** Use the two-axis classification (source of bilinear structure ×
   analytic engine). Show both empty cells. Separate the sparsity obstruction (Landau) from the
   fixed-shift-simultaneity obstruction (twins). Label the observation [here]. Publish the 43-result catalogue
   as an appendix.
5. **Delete or rewrite "A pattern" (§9).** As written it contradicts §4.5: bilinear sums are linear in the
   weights and do break parity, and dispersion is a non-Gowers quadratic method.
6. **Split [lit] by reading level and add a preprint marker.** Use `data/refs-verification.md` for a read column
   in the bibliography. Mark FM24, GS24, HR, He, GMPP26, LWW26, Lic26 and RJB as preprints wherever they carry a
   figure element or a [lit] claim. Do not put a precise constant (2/3, 8/33, 6+ε, √H, 685090p², 16) under [lit]
   until its source has been opened.
7. **Verify the flagged literature statements** (§2): the FI98 level 2/3 and the (B) quote with its page; the
   Ford–Maynard vs Ford 2005 attribution for the fake family below EH; the "floor" attribution to MRT; the KPP
   √H exceptions; the Sawin–Shusterman constant; Pintz's |d| ≤ 16 and the publication status of Pin10; Monsky for
   2-parity; Baier–Zhao for n² + h averaged.
8. **Revise the requirement matrix (Fig. 9).** Add log-averaging qualifiers and a precision column. Separate
   methods from hypotheses and settings. Give each ✓ a citation. Fix the dispersion row's meaning, and make the
   Type II row's level consistent with §4.5.
9. **Add the missing anchors of the taxonomy**: Matomäki–Radziwiłł, MRT-averaged Chowla, Tao–Teräväinen,
   Granville–Soundararajan (pretentious) with the FI illusory sieve (to explain the Siegel row and the mod-163
   observation), Baker–Harman–Pintz/Dirichlet polynomials and Vinogradov bilinear forms as Type II sources,
   Iwaniec and Merikoski on n² + 1 (Mer23 is already in the bibliography, uncited), Heath-Brown on almost-prime
   k-tuples.
10. **Treat the 2026 preprints and the companion preprint correctly.** Quote exactly what LWW26 and Lic26 claim
    (version numbers). Resolve the MU-box vs "restrict to a window" mismatch. Remove the unsourced "prepared
    with AI assistance". State Ford's question and Theorem A precisely, with a reader named, before claiming
    "answers a question Ford left open". Rephrase the GMPP26 "needs at least X^{1/3}" and the Pintz "would need
    level > 1" as statements about the arguments, not about all methods.
11. **Restructure along problem → mechanism → landscape → boundary → routes → tested → frontier** (§7 above).
    Move the digits, Selmer and zeros material into "What we tested", and merge edge/bulk with the precision
    budget.
12. **Clean up Table 1.** One status label per row, a fixed verdict vocabulary, the mod-163 row recast as
    classical [lit], a precise class for the "symmetry" row, and a general lesson per row tied to the map's axes.
13. **Upgrade the figures' information density.** Theoretical overlays on Figs. 4 and 6; a Type I/Type II
    exponent inset or figure; a "where is G(z,w) known" diagram to justify the z-plane; a precision panel
    replacing the tautological right panel of Fig. 11; cut Fig. 18 to one panel.
14. **Say what the z-plane is and is not.** It is a coordinate system for the *fake*, while gen_x is known on the whole
    disc and G is known nowhere near the twin corner. Fact 1(a)/(c) are elementary. Cite the
    Nair–Tenenbaum/Henriot bound to make the precision budget's trivial bound [lit].
15. **Calibrate [Lean] and name the checkers.** Add a sentence that most [Lean] items are elementary and pin down
    definitions. Name, per main theorem, who checked the statement against the informal one (human or AI).
    Drop the repository-history sentence on p. 4 about the earlier trivially-true formalisation; it belongs in
    the errata, not the paper.

Lower priority (cosmetic or minor): the date line; "Selberg–Delange does break parity in one variable"
rephrased; Polymath8b is not the origin of the gap-2 fake (credit Bombieri/Selberg, or say "as in"); define
"invisible" once; "a zero on the real axis signals a phase transition" should say "zeros pinching the real
axis".
