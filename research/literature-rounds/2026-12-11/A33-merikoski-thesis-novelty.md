# A33: Merikoski's thesis, checked for prior Maynard-sieve versions of Pintz's λ(p+d) theorem

Literature note, 2026-12-11. Session agent (Claude).

- **Source.** J. Merikoski, *Approximations to Landau's problems on prime numbers*, doctoral thesis, University of
  Turku 2021, Annales Universitatis Turkuensis Ser. AI 644. Reichardt downloaded it to
  `~/leancoop/externalpapers/AnnalesAI644Merikoski.pdf` (read only; sha256 `2a5876f5…1a93`).
- **How read.** Full text extracted with pdftotext and searched for "Pintz", "Liouville", "parity", "λ(p",
  "odd number of prime". §4.1–4.3 were read around the hits.
- **Findings.**
  - Pintz is cited as [52], *A note on the distribution of normalized prime gaps*, Acta Arith. 184 (2018), and for
    the limit-point problem (§4.1). The 2010/2015 λ(p+d) paper is not discussed.
  - §4.3, "Parity barrier for the limit point problem" (p. 51). Showing that λ(p+2) takes both values infinitely
    often "is unsolved, and clearly subject to a parity problem similar to the twin prime conjecture". The thesis
    claims it is "morally equivalent" to showing that L = [0, ∞], where L is the set of limit points of normalized
    prime gaps. The argument uses the linear forms L_a(n) = an − 2 with prescribed parity of Ω(a).
- **Verdict for explore/pintz-maynard.** There is no Maynard-sieve version of Pintz's |d| ≤ 16 here. The note's
  Theorems A and B are not anticipated by the thesis. §4.3 should be cited as context.
- **Still to check:** Polymath 8b; Banks–Freiberg–Maynard; Granville–Kane–Koukoulopoulos–Lemke Oliver; Pintz's
  papers after 2013.
