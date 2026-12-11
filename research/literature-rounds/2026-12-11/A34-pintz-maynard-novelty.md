# A34: Novelty check (rule 12) for explore/pintz-maynard, Theorems A, A″, B

Literature note, 2026-12-11. Session agent (Claude, a subagent with no part in writing the note). Read by models only;
no human specialist has read it.

**What was checked.** The results in `research/explore/pintz-maynard/note.md`, all for infinitely many primes p:
- **(A)** λ(p+d) = −1 for some even d with 0<|d|≤12 (Pintz: 16);
- **(A″)** the same for some even d with 0<d≤14 (Pintz: 18);
- **(B)** for some odd b, P⁻(p+d) > p^c and Ω(p+d) = b, with 0<|d|≤26 (Pintz: 30).

The question is whether any of them, or anything stronger with bounded d, is already stated in the literature.

**Method.**
- Full texts are arXiv PDFs, extracted with `pdftotext` into the session scratchpad. Each was grepped for
  "Liouville", "λ(", "parity", "Pintz", "odd number of prime" and "Ω(", and read around every hit.
- Citations of Pintz's paper were listed through OpenAlex (`filter=cites:W2165557725`: 12 works) and Semantic
  Scholar (`arXiv:1004.1065/citations`: 10 works).
- Pintz's arXiv listing came from the arXiv API (`au:Pintz`).
- Web searches are listed at the end.

## Sources

| Source | What was opened | Liouville/parity content | Implies A, A″ or B? |
|---|---|---|---|
| Pintz, arXiv:1004.1065 (published Indag. Math. 26 (2015)) | arXiv full text searched. The published PDF is refused (ScienceDirect 403). Its Crossref reference list has 10 items: Bombieri, Chen ×2, GPY 2009, Greaves, Halberstam–Richert, Hildebrand, Iwaniec, Pintz 2010, Vaughan. | The source being improved on. Neither the arXiv text nor the published reference list mentions Maynard, Zhang or Polymath. | — (baseline: 16 / 18 / 30) |
| Polymath, arXiv:1407.4897v4 | full text searched | §8 "The parity problem" uses λ only in Selberg-type weights ω(n) = (1 − λ(n)λ(n+2))(…) to show that H₁ ≤ 6 is the sieve limit. No statement about λ at a shift of a prime. Pintz 1004.1065 is not cited; Pintz refs [44]–[47] are other papers. | No |
| Maynard, arXiv:1311.4600v3 | full text searched | "λ" occurs only as a Lagrange multiplier; parity is not discussed. | No |
| Maynard, arXiv:1405.2593v2 (dense clusters) | full text searched | No Liouville, no parity. Its general framework (subsets of primes, linear forms) contains no λ-twisted criterion. | No |
| Banks–Freiberg–Maynard, arXiv:1404.5094v2 | full text searched | "λ" is Lebesgue measure; parity is not discussed. | No |
| Granville–Kane–Koukoulopoulos–Lemke Oliver, *Best possible densities of Dickson m-tuples…*, **arXiv:1410.8198** (not 1608.x) | full text searched | Cites Pintz only for Polignac numbers; no λ. | No |
| Goldston–Graham–Pintz–Yıldırım, arXiv:0803.2636 | full text searched | Parity is discussed at length. The results concern ω/Ω/d(x) = ω/Ω/d(x+n) for almost primes. The paper states that the parity of Ω(p+2) cannot be specified. No λ at a shift of a prime. | No |
| Goldston–Graham–Panidapu–Pintz–Schettler–Yıldırım, arXiv:2003.03661 | full text searched | Defines λ only to list exponent-pattern functions; the results are equal exponent patterns of x and x+n. | No |
| Pintz post-2013 arXiv: 1305.6289, 1406.2658, 1407.2213, 1504.06860, 1509.01564, 1510.04577, 2505.07630 (Magyar–Pintz), 2504.14424 | full text searched | No hits for Liouville, parity or 1004.1065 (in 2505.07630, "λ(p)" is a gap-size function). 1306.1497 was withdrawn in 2013, before Maynard ("became irrelevant due to … Polymath"). | No |
| Murty–Vatwani, *Twin primes and the parity problem*, J. Number Theory 180 (2017) 643–659 (cites Pintz) | full text (published PDF, via the Wayback copy of mast.queensu.ca/~murty/TwinPrimes-Parity.pdf) | Conditional: EH for Λ together with a new EH-type conjecture for μ(n+h) gives twin primes. Pintz is cited only for "results in this direction" on Σμ(p+h). No Maynard-weight version of Pintz's theorem. | No |
| Tao–Teräväinen, arXiv:2109.06291 (cites Pintz) | full text searched | Σ_{p≤x} λ(p+h) = o(π(x)) **assuming Siegel zeros exist** (and only for infinitely many x). | Not unconditionally. Under the Siegel-zero hypothesis it gives d = 2, which is stronger. |
| Lichtman–Teräväinen, arXiv:2111.08912 (cites Pintz) | full text searched | Σ_{p≤X} μ(p+h) = o(π(X)) for all but o(H) values h ≤ H, with H ≥ (log X)^{1+ε} (Cor. 1.4); λ works as well. | No: the shift is not bounded. It grows with X, so no fixed d ≤ 12 follows. |
| Huang–Li, arXiv:2005.03811 (cites Pintz) | full text searched | Goldbach/EH connection; Maynard is mentioned only for gaps. | No |
| Carella, arXiv:2206.12956 (cites Pintz; math.GM) | full text searched | Claims Σλ(p+a) = O(x(log x)^{−c}) unconditionally. math.GM, single-author, not refereed; not treated as a source (R11). | Would imply A with d = 2 if true; not credible as a citation. |
| **Lü–Wang–Wu, arXiv:2610.20242v2 (Nov 2026; cites Pintz)** | full text searched (abstract and §1) | **Claims an unconditional proof of Σ_{p≤x} μ(p+2) = o(π(x))**, with density ½ for each of μ(p+2) = ±1 among squarefree p+2. | **Yes, if correct.** μ(p+2) = −1 implies λ(p+2) = −1, so A holds with d = 2, and A″ too. B: μ(p+2) = −1 gives odd Ω(p+2) but not the roughness P⁻ > p^c; whether B follows was not checked. Fresh preprint, not refereed: not "known" (rule 11). |
| Cantarini, arXiv:2607.09110 (cites Pintz) | full text searched for Pintz/Maynard | Pintz appears only in the bibliography. | No |
| Li–Pan, arXiv:1403.4527; B. Chen, arXiv:2402.00748 | full text searched | Maynard–Tao with p_j + 2 almost prime (bounded Ω). Parity is not specified. | No (closest to B in method, but no odd Ω) |
| Balasubramanian–Srivastav, Acta Arith. 179 (2017), *On Selberg's approximation to the twin prime problem* | full text (impan.pl PDF) | Selberg's λ-weighted sum on n(n+2). Does not cite Pintz 1004.1065. | No |
| Soundararajan, *The work of James Maynard*, arXiv:2207.03463 | full text searched | Parity is discussed in general (Chen, Iwaniec). No λ-shift result. | No |
| Merikoski thesis (2021) | see A33 | §4.3 says λ(p+2) taking both signs is "unsolved" and parity-blocked. | No |

The other works citing Pintz in OpenAlex were not opened: two Zenodo deposits (2026), Pintz 2012 (pre-Maynard) and
an IEEE TSP signal-processing paper. Their titles show no Maynard-sieve content.

**Web searches** (none found a Maynard-weight version of Pintz's theorem):
- "Liouville function shifted primes λ(p+h) Maynard sieve parity Pintz improvement bounded shift" (extended mode);
- "odd number of prime factors" "p+d" Maynard Tao "Liouville";
- "An approximation to the twin prime conjecture and the parity phenomenon" Maynard improvement 12;
- Pintz survey, bounded gaps, Maynard–Tao, parity, Liouville.

Google Scholar "cited by" was not accessed.

## Verdict

**Not found in the sources checked.** In the refereed literature and the standard Maynard/Polymath papers, no source
states A (|d| ≤ 12), A″ (0 < d ≤ 14) or B (|d| ≤ 26), or any unconditional bounded-shift improvement of Pintz's 16/18/30.
- None of the 12 OpenAlex citers of Pintz's paper applies Maynard weights to his criterion. This includes the
  ones by Maynard-method experts: Tao–Teräväinen, Lichtman–Teräväinen and Merikoski.
- Polymath 8b's parity section does not touch it.
- Pintz's own post-2013 arXiv papers do not touch it either.

**Two caveats** must be kept next to any claim of novelty:
1. **Lü–Wang–Wu, arXiv:2610.20242 (2026, unrefereed)** claims Σμ(p+2) = o(π(x)) unconditionally. If it is correct,
   A and A″ are superseded by d = 2 (and by "both signs"). Theorem A may be called an improvement only on the
   refereed record, and must say so. Carella 2206.12956 claims something stronger still, but is not a credible
   source.
2. **Routine-application risk.** Pintz's conditional Theorems 5/7 already give |d| ≤ 12 at level ϑ > 0.515. The
   argument is a direct substitution of Maynard weights into Pintz's criterion, so experts may regard A as folklore.
   Absence from print is all that was established. Not checked: Google Scholar, MathSciNet/zbMATH reviews,
   Pintz's non-arXiv survey chapters 2014–2020, and talks or blog comments (e.g. Tao's blog Polymath threads).
   A query to an expert (e.g. Pintz or Teräväinen) would settle the folklore question. Under rule 16, only Reichardt
   can decide on that external action.
