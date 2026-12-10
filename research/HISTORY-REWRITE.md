# History rewrite of 10 December 2026

On 10 Dec 2026, before the repository was made public, the author identity on all 103 commits was changed from the
local login (`jasp <jasp@fedora.local>`) to `Jasper Reichardt <gewure@users.noreply.github.com>`. Reichardt decided
this in session. Nothing else changed: trees, messages and dates are identical. Every commit hash changed.

The documents in this repository cite commits by their **old** hashes: reviews, errata, status files, and the
revision sent to K. Ford (old `871fb91`). The table maps each old hash to the new one. A backup bundle of the
original history is kept privately by the author.

| old | new | subject |
|---|---|---|
| `a1223cf` | `dfa3d57` | Programme on the parity barrier: state at the end of 7 Dec 2026 |
| `aa72623` | `919d5d2` | Reviews named by the revision they read; reports regenerated under git; KNOWLEDGE: git sta |
| `269466e` | `6010106` | S2 completed on /z/,/w/ < 2: exact local factor f_p(k) = a0 + a1 (zw/p)^k, p-adic pole ter |
| `4f43a9c` | `a6385ff` | Lean: Gamma half of P1's constant bounds proved; P1(b) for compact K now rests on Selberg- |
| `ba4c65d` | `37e194c` | paper-S2: working draft with statement and proof outline (not a proof) |
| `c08d563` | `364c3b6` | RH as a named assumption; parity barrier as Lean theorems about procedures; second review  |
| `fc45688` | `167cabe` | A8 folded in: status of the machine-checked RH/GRH proof; route A' (averaged Hardy-Littlew |
| `4e1ed9d` | `290791a` | A9 folded in: averaging has a floor near log x even under GRH; level half of FI's target m |
| `9319d94` | `8c39209` | paper-S2: Lemma 2 (factorisation, with proof) and growth estimates on the contour |
| `070cd93` | `b19cd46` | ROADMAP 2.18: eight new ideas for the goal, filtered; route Q (FI's (B) through the split  |
| `5a63223` | `b2a30b9` | A10 folded in: route Q's open core is the problem itself (Type II x Type II over ab - mn = |
| `8c2ed4b` | `4ec5846` | Lean: local factor decomposition and local mean value (paper-S2 section 3); paper: horizon |
| `a7d25fe` | `fc1942a` | Third adversarial reading of paper-S2 applied: nothing fatal; Selberg-Delange not applicab |
| `7f23770` | `d5474e4` | T13 accurate: log coefficients by Cauchy integrals, optimal truncation, pole sums /m/ <= 3 |
| `bb44640` | `623badc` | Lean: Euler-product bounds; P1(b), P1(c) on compact sets now rest on Selberg-Delange alone |
| `16524e4` | `42e6768` | paper-S2 4A: the proof written out by hand; residue at s = 1 via the Lean theorem local_me |
| `2e7f78e` | `66cb3bc` | paper-S2: fourth reading applied (no fatal; Hankel radius, choice of delta, non-circular c |
| `73d3fe7` | `143a2ca` | ROADMAP 2.21: ideas from the characteristic-p proof (table pending A11) |
| `e9fab1f` | `b88f4f4` | A11 folded in: char-p parity break is Pellet + derivative trick; its integer avatar is the |
| `4319285` | `afc1a6c` | ROADMAP 2.21: J4 dead (fixed-shift deviations are invisible to every Gowers norm); synthes |
| `437c8eb` | `90dfcce` | ROADMAP 2.22: J1 developed (reversal does not touch twins; the mechanism is a shift-invari |
| `1a0c5c3` | `2a0d16f` | ROADMAP 2.23 + claim T14: J1' closed (no additive Frobenius on Z; locally character-like l |
| `15bc764` | `60b6ae3` | paper-S2: specialist-facing summary drafted (not for circulation yet) |
| `e4ddd7c` | `6ae1e04` | paper-S2: fifth reading applied (verdict: proof complete modulo cited standard results; ER |
| `bcad7bb` | `49ebaf0` | paper-S2: apply the fifth reading's corrections to the text (e4ddd7c had recorded B21 befo |
| `102c285` | `fb72748` | paper-S2: standard results checked in sources (B22), main.tex with generated table; J2 exp |
| `af9fa26` | `f2cd12a` | ROADMAP 2.25: mirror ideas (M1 exact in Lean: the sieve cannot tell +0 from -0; M4: root n |
| `7ea58c4` | `3ed2bbd` | research/map/MAP.md: comprehensive map of where the parity barrier sits; linked from READM |
| `16afa5f` | `8ca5f38` | research/map/page: HTML rendering of MAP.md, published as a private page |
| `c914b8b` | `f2920f3` | ROADMAP 2.26: Selmer side of M4 attacked; Lean alt_finrank_ker_mod_two; claim T15 (Selmer  |
| `9da72d3` | `3c79eca` | KNOWLEDGE timeline + F17 (commit after failed edit); ROADMAP 2.26 updated with A15 (S-2 kn |
| `6575808` | `175779b` | paper-S2: sixth reading applied (ERRATA B23: exact prime-zeta tail, table regenerated; ref |
| `8888dd9` | `e1a3048` | MAP: Selmer statistics row (ROADMAP 2.26) |
| `9c2029d` | `bc513e4` | ROADMAP 2.27: nature ideas N1-N10; Lee-Yang exploration (Lean selbergGen_imAxis, selbergGe |
| `9079d0a` | `7e4ae04` | MAP and page: F18 correction (Selmer target), Lee-Yang picture, nature ideas rows |
| `86326c3` | `6c5f186` | A16 applied: LY caveats (Ford: one-parameter family is a model), hyp_chowla_typeI docstrin |
| `7e8d20c` | `ff557b6` | ROADMAP 2.27: LY-Q1 answered (product part = Type I; parity in one global site); LY closed |
| `632c548` | `686219c` | A17 applied: ROADMAP 2.28 (catalogue of parity breaks; nearest mechanism; C-Q1); F19 (map  |
| `be279e0` | `45ed9e5` | ROADMAP 2.29: parity vs trinity (Lean inv_Gamma_root_of_unity; numerics); STATUS, KNOWLEDG |
| `e8c6212` | `e3e89fe` | A18 applied: GMPP Type II is not spectral (map, page, literature corrected); step (a) clos |
| `aecbbdf` | `fe0e268` | ROADMAP 2.30: one-object structures closed; digit polynomial shift-invariant derivative (L |
| `d3552cb` | `e2a201a` | research/paper-map: status ledger and plan for the exploratory paper on the map |
| `64f0bae` | `039a701` | paper-map: first draft (15 pp., 13 script-generated figures) |
| `37f1c98` | `c51d911` | A19 applied (carries: no literature; Q4-A no-go; Lean digitPoly_mul_sub_dvd); paper-map: r |
| `b83162c` | `8300502` | C-Q3' tested: digital Moebius forgets multiplication (independence within pre-set budget); |
| `a5f7054` | `f07b12c` | paper-map revised after didactic review (C1-C30, D1-D9, N1-N4): conditional twin barrier,  |
| `241d986` | `d790bf5` | ROADMAP 2.31: candidate round (ergodic, logic, arithmetic geometry): 15 ideas, none for tw |
| `f2d7150` | `9c4fc38` | paper-map: plain-language legend for the five reliability labels |
| `fc58591` | `7176b1f` | paper-map: verified bibliography (60 entries, Crossref/zbMATH/arXiv) cited throughout; LIT |
| `e980105` | `f1475ea` | A20: E1 Palm squeeze is folklore-type, conditional on hypotheses open at every level; reco |
| `9b24b2c` | `4729262` | paper-map: second reading applied (F1 boxes now render; F2 Maynard-Tao statement; F3 zeros |
| `1a2910d` | `e042e9f` | Fake-finder (L1): small run only; result as predicted (other fakes always exist); heavy lo |
| `e3e3934` | `a5b532b` | B28: barrier theorems repaired (BarrierDense.lean: density detection, bounded weights, com |
| `d596133` | `a10fafe` | paper-map: third reading applied (S1 catalogue reading status, S2 Siegel zeros as infinite |
| `ffa7bde` | `b831424` | BarrierDense: theorems take 1/2 <= theta (statement check: hypotheses idle below); STATUS  |
| `62946ec` | `fd8e4d6` | ROADMAP 2.32: norm-difference varieties reduce to the core quadric; ladder of cracks K0-K2 |
| `efede50` | `6a8b0c5` | A21: both signs of lambda(p+2) open; Pintz /d/<=16 unconditional, /d/<=2 at level 0.729; n |
| `246c66c` | `2cbdf8e` | paper-map: outside review applied (trinity scope, Harman/Ford-Maynard, small-r budget, ele |
| `8e8502e` | `c4608d0` | A22: Pintz mechanism read (why d cannot be prescribed: one position needs level > 1); pape |
| `2d9f385` | `2bda0de` | ROADMAP 2.33: the bridge between the cancellation branch and twins is Murty-Vatwani at the |
| `8ccc88e` | `ac6591f` | paper-map: outside review round 2 cleanup (leftover sentences, glossary punctuation, Harma |
| `3340d1c` | `770f639` | A23: K0 claimed (LWW Thm 2, unrefereed; Thm 1 plausible with gaps); forced medium factor = |
| `ac0dd82` | `f4269eb` | Lean Cracks.lean: the ladder of cracks as verified implications (twins => K0; mu-signs =>  |
| `88fd846` | `74d0ff1` | A24: a->1 is structural (no window has exceptional density o(1/log x)); B30 corrects 2.33  |
| `ed3c4f1` | `c3a8c59` | paper-map: section on the smallest crack (ladder figure with Lean-verified implications; 2 |
| `1e53a84` | `5c5110e` | ROADMAP 2.34: three edge-sign candidates closed (divisor-sum detectors, inclusion-exclusio |
| `8678c93` | `5415d95` | Lean Multiples.lean: sum of lambda over multiples of d equals lambda(d) times the sum to x |
| `810ba74` | `bc5857a` | Lean chen_imp_K0_or_K0'; paper: outside review round 3 (dilation box fixed K, Chen disjunc |
| `9a4f9b9` | `b4fdc12` | ROADMAP 2.35: two fresh candidate rounds (specialist, unconstrained): nothing weaker than  |
| `9871da0` | `ddb0755` | MAP + paper: the aggregated-vs-pointwise pattern [heur] and newly tested ideas (approved b |
| `07e2943` | `c58e3e5` | A25: ulamnd's u~H^1/3 band and GMPP's X^1/3 barrier are different obstructions (shared Gri |
| `cd2fbf8` | `2a19699` | KNOWLEDGE: move the A25 do-not-claim item into the do-not-claim list (was inserted inside  |
| `132c7f8` | `68e8929` | paper-joint-barrier: created (two-scale joint barrier); Lean TwoScale.lean: bounds, prime- |
| `ec6f7d7` | `1cdeaa2` | Ford 2005 k=1 question: A26, A27 literature rounds; glued two-scale theorem drafted (note. |
| `c676eb2` | `c447754` | Joint-barrier note rev. 2: apply adversarial reading (B31) — one-scale sequence, corollary |
| `d379a4d` | `74c36c6` | Review filename with the revision it read (ec6f7d7) |
| `5735b5b` | `cca15df` | Joint-barrier note rev. 3: Hooley threshold — Theorem A' (two-scale, Hooley up to x^{1/(6  |
| `8bc590d` | `cf67404` | paper-joint-barrier: main.tex rev. 4 (amsart) applying second adversarial reading (B32): c |
| `5ffad6d` | `a9f4f8b` | paper-joint-barrier: scripts/ placeholder (no computed numbers) |
| `7513f3e` | `bbe44dc` | paper-joint-barrier rev. 5: Theorem A' upgraded to Hooley level x^{1/(7 loglog x)} via For |
| `d57a86a` | `43ee202` | Record the joint-barrier results in ROADMAP §2.37, KNOWLEDGE (timeline, do-not-claim, F21) |
| `2b2fe44` | `5c13cfa` | paper-S2: Gemini review points applied (uniform segment bound, other factors at s_{p,m}, a |
| `871fb91` | `719efe3` | paper-joint-barrier rev. 6: third adversarial reading + Gemini review applied (B33); Aquil |
| `81a66f2` | `aecabc1` | Map: Möbius-twisted information threshold (paper-map §4.6 + figure, MAP §3.7a, page republ |
| `2ce0680` | `db23897` | paper-joint-barrier rev. 7: Theorem A'' (Hooley level x^{1/(7u)}, u log u/lglg -> inf), Pr |
| `7ca15a1` | `252d6d1` | paper-joint-barrier rev. 8: window referee applied (B34): Theorem A''/Prop B' named, integ |
| `7ad0022` | `1b72b20` | paper-S2: adversarial reading at 2ce0680 applied (B35): Hankel constant, singularity regio |
| `b710ec2` | `b7460e5` | Record Zenodo publication of the Ford paper (frozen, maintenance only); archive Astra's ma |
| `aa755fb` | `3ec43ce` | explore/twin-shadow: abstract twin analogue of Theorem A (shifted-prime Type I data at eve |
| `8c6cd5d` | `66a1a7d` | twin-shadow rev. 2: referee applied (Type I cut at x^{(1-nu)/4}, normalisation via Lambda( |
| `4b3d5d9` | `1dbb021` | ROADMAP §2.38: K1 remark stated at its level |
| `292c76c` | `bb34a29` | paper-map step 1 (B36): correctness fixes from assessment + A29: [preprint] label, routes  |
| `7c73a2a` | `da6dc2f` | Record OpenAI-collection novelty spot-check for the Ford paper (no overlap); KNOWLEDGE do- |
| `3e6d0a4` | `627a631` | paper-map step 2a: missing literature (MR16, MRT15, Lichtman-Teräväinen, Tao-Teräväinen, M |
| `e85fb9c` | `c92baf9` | paper-map step 3a: empty-cell figure on faithful axes (free variables x total degree; one- |
| `c5dda4e` | `208009d` | paper-map step 3b: restructure along problem -> mechanism -> landscape -> boundary -> what |
| `29118ec` | `f72005e` | paper-map: remove 'must reach a fixed power' overclaims (B34 recurrence) in abstract, §twi |
| `4d6cd1c` | `350da82` | F22 (overclaim recurrence) and paper-map STATUS for steps 3a-3b; assessor item 6 declined  |
| `18f6b19` | `0e81bff` | paper-map: A30 constants check applied (MV level x^theta(log x)^C and equidistribution wor |
| `aa86d75` | `d44b167` | Ford paper maintenance note (MV level wording, not material) |
| `bb4597f` | `0a08046` | twin-shadow addendum: λ-version (K1 alone not enough, sieve-theoretically); sketch for μ a |
| `801264c` | `c3d66bd` | paper-map: fresh referee at 18f6b19 applied (B37: Chen disjunction trivial; Selmer arrow d |
| `3efca6d` | `ab9cbee` | Prepare for publication: LICENSE (MIT for code/Lean, CC BY 4.0 for text), CITATION.cff (DO |
