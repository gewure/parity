# A3 — Physics analogies for the parity barrier, checked for mathematical content

Literature round 2026-12-07. Sources were opened with web search and fetch. Most were read through a summariser that answers questions about a page. Status marks are defined at the bottom. Anything marked "memory — unverified" is my own recollection and has not been checked against the source.

## Short answers

**Q1. Primon gas.** The definitions are elementary and exact. They give no new theorems.
- **Bosonic gas.** There is one bosonic mode for each prime p, with energy E_p = ε₀ log p. The Fock states are labelled by n = ∏ p^{k_p}, and E_n = ε₀ log n. So Z_B(s) = Σ n^{-s} = ζ(s), with s = βε₀. The pole at s = 1 is the "Hagedorn temperature". (Julia 1990; Wikipedia; Schumayer–Hutchinson 2011.)
- **Particle number.** The particle-number operator is N|n⟩ = Ω(n)|n⟩. Putting a fugacity z on each particle gives Σ z^{Ω(n)} n^{-s} = ∏_p (1 − z p^{-s})^{-1}.
  - At z = −1 this is the bosonic gas twisted by (−1)^N, so λ(n) = (−1)^{Ω(n)}. Its partition function is Σ λ(n) n^{-s} = ζ(2s)/ζ(s). Schumayer–Hutchinson state it as "boson gas with fugacity −1: Z′_B = ζ(2s)/ζ(s)", without naming λ.
- **Fermionic gas.** The fermionic gas has the same modes with Pauli exclusion. Its states are the squarefree n, and Z_F = ζ(s)/ζ(2s) (Schumayer–Hutchinson). Spector's abstract states that "the Möbius inversion function … can be interpreted as the operator (−1)^F". Twisting the fermionic gas by (−1)^F gives Σ μ(n) n^{-s} = 1/ζ(s), a Witten-index-type trace. Spector's abstract says supersymmetry and the Witten index "play a central role". It also says the paper gives "a physical understanding" of Möbius inversion and of "a result equivalent to the prime number theorem", which is presumably Σ μ(n)/n = 0.
- **What I could not check.** I could not obtain the full text of Spector (Project Euclid returned HTML and Scispace returned an empty page). So I have not seen his exact equations or how he states the Witten-index claim. The identity Tr (−1)^F e^{−βH} = 1/ζ(s) is elementary and certainly correct, but I cannot confirm that Spector writes it in that form.
- **Rigour.** The PNT-equivalent statement is a physical interpretation, not a proof. Schumayer–Hutchinson note that physics-based zero-free claims in this area (LeClair) "do not constitute a proof".

**Q2. Bost–Connes.** This is a C*-dynamical system (Hecke algebra of the inclusion ℤ ⊂ ℚ, time evolution σ_t) whose partition function is ζ(β). For 0 < β ≤ 1 there is a unique KMS_β state. For β > 1 the extremal KMS states are permuted by the symmetry group Ẑ^* ≅ Gal(ℚ^ab/ℚ), a phase transition with spontaneous symmetry breaking at β = 1. At β = ∞, the values of ground states on an arithmetic subalgebra generate ℚ^ab, with Galois action matching the symmetry action (explicit class field theory for ℚ). The theory has been extended to imaginary quadratic fields (Connes–Marcolli–Ramachandran), function fields, and other number fields.
- **No use for additive problems.** I found no use of Bost–Connes for any statement about primes in additive patterns (twin primes, Goldbach, Chowla). Searches returned only class-field-theory, KMS-classification and generalisation papers. To the best of my search it has never produced one. Its content is multiplicative and Galois-theoretic.

**Q3. Sign problem.** The physics is standard and well documented.
- **Reweighting.** By de Forcrand's review (§2–3), the fermion determinant at real μ is complex, because det(μ) = det(−μ*)*. Reweighting from a positive ensemble has an average sign ⟨f/g⟩ = Z_f/Z_g = exp(−(V/T)Δf). So the statistics needed grow as exp(+2(V/T)Δf).
- **Imaginary μ.** At imaginary μ = iμ_I the determinant is real, so it can be simulated. Results are fitted and analytically continued to real μ (§5). The Taylor coefficients are measured at μ = 0 (§4).
- **Roberge–Weiss.** Z(iμ_I) is periodic in μ_I/T with period 2π/3. At high T there are first-order transitions at μ/T = iπ/3 (mod 2π/3). Source: Roberge–Weiss, Nucl. Phys. B275 (1986), and de Forcrand §7.1. The period is from the Kratochvila–de Forcrand papers via the summariser; I did not see it in de Forcrand's text.
- **Canonical projection.** Z_C(Q) = (1/2π)∫ dθ e^{−iQθ} Z_GC(μ = iθT) (Kratochvila–de Forcrand, hep-lat/0409072). This is exactly coefficient extraction from a fugacity generating function on the unit circle. The Fourier integrand oscillates, so the sign problem comes back in the Fourier step.
- **NP-hardness.** Troyer–Wiese (PRL 94, 170201, 2005) prove the sign problem NP-hard for a specific class of models (a spin glass mapped to QMC). A generic polynomial-time cure would therefore give NP ⊆ P. This is a worst-case statement, not a statement about every model.
- **Has anyone written down "parity barrier ≈ sign problem"?** I found no paper or blog post that does, across several searches including extended mode. The closest are:
  - Spector and later fringe preprints (e.g. arXiv:2503.09644) that read μ as fermion parity. None of them discuss sieves or Monte Carlo.
  - Tao's parity-problem posts, which describe the barrier in terms of sign patterns of λ but never invoke the physics sign problem.
- **Treat the analogy as our own.** See the final section for where it holds and where it breaks.

**Q4. Quantum computing and quantum information.** There is little, and nothing on sieves or the parity problem.
- **Love (arXiv:1412.3817).** Claimed an efficient quantum algorithm for μ(n) without factoring. It was withdrawn in 2016 because "the algorithm … has an exponentially small probability of success". Shor's algorithm already computes μ(n) in quantum polynomial time by factoring (memory — unverified that anyone states this in print; it is immediate).
- **Latorre–Sierra.** "Quantum computation of prime number functions" (arXiv:1302.6245) and "There is entanglement in the primes" (arXiv:1403.4765, QIC 15 (2015)) define a "Prime state" and twin-prime and Goldbach states, and compute their entanglement. These are proposals and numerics. They give no theorems about primes. arXiv:2005.02422 extends the work to square-free "quantum relatives".
- **Complexity side (rigorous, classical).** Green, "On (not) computing the Möbius function using bounded depth circuits" (CPC 2012; arXiv:1103.4991), proves that μ (and λ) are asymptotically uncorrelated with AC⁰ functions of the binary digits. Kalai, Kumar and Volk (arXiv:2611.21201, Nov 2026) prove Möbius pseudorandomness for restricted algebraic circuits, the determinant and the permanent. Kalai's blog (Dec 2024) poses complexity-class Möbius-randomness conjectures (ACC, TC⁰). None of this involves quantum circuits. The question "is μ orthogonal to BQP-computable or polynomial-time functions?" is open as far as I found. Over P it is Sarnak's question.
- **Ramos (arXiv:1801.02459).** Quantum circuits, entanglement and Möbius in connection with RH. It is speculative, posted in physics.gen-ph, and arXiv flags text overlap.

**Q5. Hilbert–Pólya / Berry–Keating, for calibration.**
- **What it produced.** Over a century the programme has produced:
  - a precise, numerically confirmed heuristic: Montgomery–Odlyzko, the GUE statistics of zeros;
  - the Berry–Keating semiclassical counting from H = xp, which reproduces the smooth part of N(T) with ad hoc cutoffs;
  - a rich source of conjectures: random-matrix moment conjectures for ζ and L-functions (Keating–Snaith; memory — unverified here);
  - Connes's trace-formula reformulation of RH as a positivity statement (memory — unverified here).
- **What it has not produced.** No self-adjoint operator with the zeros as spectrum is known. Berry–Keating's model is only semiclassical; nobody knows how to quantise xp to get the zeros exactly. Bender–Brody–Müller's 2017 PRL operator was disputed by Bellissard (arXiv:1704.02644), and they admit they cannot prove the eigenvalues are real.
- **Unconditional theorems.** The programme has proved no unconditional theorem about primes. The flow of rigorous results has gone the other way: random-matrix theory has supplied conjectures and heuristics.
- **Calibration.** The best-developed physics→primes programme yields excellent predictions and reformulations, not proofs. We should expect the same, or less, from parity analogies.

## Sources

1. **B. Julia**, "Statistical theory of numbers", in *Number Theory and Physics* (Les Houches 1989), eds. J.-M. Luck, P. Moussa, M. Waldschmidt, Springer Proc. Phys. 47 (1990) 276–293. Index page: https://empslocal.ex.ac.uk/people/staff/mrwatkin/zeta/Julia.htm
   - Introduces the free "Riemann gas": prime modes with energies log p and partition function ζ(s), with a Hagedorn point at s = 1.
   - Status: abstract only (citation confirmed; the content comes from secondary sources 3–4).

2. **D. Spector**, "Supersymmetry and the Möbius inversion function", Comm. Math. Phys. 127 (1990) 239–252, doi:10.1007/BF02096755. https://projecteuclid.org/journals/communications-in-mathematical-physics/volume-127/issue-2/Supersymmetry-and-the-M%c3%b6bius-inversion-function/cmp/1104180135.pdf ; abstract at https://empslocal.ex.ac.uk/people/staff/mrwatkin/zeta/spector1.htm
   - Identifies μ with (−1)^F in a fermionic arithmetic QFT.
   - Gives physical interpretations of Möbius inversion and of a PNT-equivalent statement, using supersymmetry and the Witten index.
   - Status: abstract only (full text not retrievable).

3. **Wikipedia**, "Primon gas". https://en.wikipedia.org/wiki/Primon_gas
   - E_n = E log n, Z = ζ(s), Hagedorn temperature.
   - In the fermionic version, μ(n) realises (−1)^F and is 0 on states forbidden by Pauli.
   - Cites Bakas–Bowick, J. Math. Phys. 32 (1991) 1881, and Spector, J. Math. Phys. 39 (1998) 1919.
   - Status: read† (via summariser).

4. **D. Schumayer, D. A. W. Hutchinson**, "Physics of the Riemann Hypothesis", Rev. Mod. Phys. 83 (2011) 307–330, arXiv:1101.3116.
   - Formulas: Z_B = ζ(s); Z_F = ζ(s)/ζ(2s); boson gas at fugacity −1 gives ζ(2s)/ζ(s); parafermions give ζ(s)/ζ(κs).
   - μ "reappears in supersymmetric QFT as a possible representation of" (−1)^F.
   - Physics-derived zero-free claims are described as not proofs.
   - Status: read† (via summariser).

5. **J. Baez**, "This Week's Finds in Mathematical Physics, Week 199". http://math.ucr.edu/home/baez/week199.html
   - Expository account of the primon gas: second quantisation, Z = ζ, Hagedorn temperature. Points to Spector for the fermionic version.
   - Status: read† (via summariser).

6. **I. Bakas, M. J. Bowick**, "Curiosities of arithmetic gases", J. Math. Phys. 32 (1991) 1881.
   - Parafermionic and mixed arithmetic gases.
   - Status: memory — unverified (citation only, from source 3).

7. **J.-B. Bost, A. Connes**, "Hecke algebras, type III factors and phase transitions with spontaneous symmetry breaking in number theory", Selecta Math. (N.S.) 1 (1995) 411–457 (IHES/M/95/38). https://cds.cern.ch/record/283504
   - Partition function ζ(β).
   - Unique KMS state for β ≤ 1; for β > 1, symmetry breaking with Gal(ℚ^ab/ℚ) acting on the extremal states.
   - At zero temperature, ground states evaluated on an arithmetic subalgebra recover explicit class field theory for ℚ.
   - Status: abstract only (bibliographic record plus secondary descriptions; the zero-temperature class field theory statement is partly memory).

8. **A. Connes, M. Marcolli**, "From physics to number theory via noncommutative geometry, Part I: Quantum statistical mechanics of ℚ-lattices", arXiv:math/0404128.
   - Rank-2 generalisation of Bost–Connes: multiple phase transitions, zero-temperature states on a Shimura variety, Galois action via the modular field.
   - Status: abstract only.

9. **Bost–Connes generalisations** (search check for additive applications): Laca–van Frankenhuijsen arXiv:math/0410305; Connes–Marcolli–Ramachandran arXiv:math/0501424; Jacob arXiv:math/0602554.
   - All concern KMS classification, Dedekind zeta partition functions and Galois symmetry. None addresses additive prime patterns.
   - Status: abstract only.

10. **Ph. de Forcrand**, "Simulating QCD at finite density", PoS LAT2009 (2009) 010, arXiv:1005.0539.
    - Sign problem from the complex determinant (§2).
    - Reweighting: average sign exp(−(V/T)Δf) (§3.1).
    - Taylor expansion (§4).
    - Imaginary μ and analytic continuation (§5).
    - Roberge–Weiss line at μ/T = iπ/3 (§7.1).
    - Canonical methods need the exact determinant (§8).
    - Status: read† (via summariser).

11. **S. Kratochvila, Ph. de Forcrand**, "QCD at small baryon number", arXiv:hep-lat/0409072, and "The canonical approach to finite density QCD", arXiv:hep-lat/0509143 (memory for the second id).
    - Z_C(Q) = (1/2π)∫ d(μ_I/T) e^{−iQμ_I/T} Z_GC(iμ_I).
    - Z_C(Q) vanishes unless 3 | Q.
    - The Fourier step reintroduces the oscillation.
    - Status: read† (via summariser of search snippets) for hep-lat/0409072; memory — unverified for hep-lat/0509143.

12. **A. Roberge, N. Weiss**, "Gauge theories with imaginary chemical potential and the phases of QCD", Nucl. Phys. B275 (1986) 734–745, doi:10.1016/0550-3213(86)90582-1.
    - Z(iμ_I) has period 2πT/3 in μ_I (from the Z(3) centre).
    - First-order transitions at high T.
    - Status: abstract only (bibliographic record and citing papers).

13. **M. Troyer, U.-J. Wiese**, "Computational complexity and fundamental limitations to fermionic quantum Monte Carlo simulations", Phys. Rev. Lett. 94 (2005) 170201, arXiv:cond-mat/0408370.
    - The sign problem is NP-hard: a generic polynomial-time solution would solve all NP problems in polynomial time.
    - Shown by an explicit spin-glass instance.
    - Status: abstract only.

14. **T. Tao**, "Open question: The parity problem in sieve theory" (2007), https://terrytao.wordpress.com/2007/06/05/open-question-the-parity-problem-in-sieve-theory/ ; "A general parity problem obstruction" (2014), https://terrytao.wordpress.com/2014/11/21/a-general-parity-problem-obstruction/
    - Defines the barrier through λ.
    - Sieve information is insensitive to multiplying by (1 ± λ).
    - The 2014 post gives an obstruction in terms of the convex hull of sign patterns of λ.
    - Status: read† (via summariser, search-level).

15. **P. J. Love**, "An efficient quantum algorithm for the Moebius function", arXiv:1412.3817.
    - Withdrawn (v2, 2016): "exponentially small probability of success".
    - Status: abstract only.

16. **J. I. Latorre, G. Sierra**, "Quantum computation of prime number functions", arXiv:1302.6245; "There is entanglement in the primes", Quantum Inf. Comput. 15 (2015), arXiv:1403.4765. Also **"The Prime state and its quantum relatives"**, arXiv:2005.02422 (García-Martín, Ribas, Carrazza, Latorre, Sierra — author list memory).
    - Grover/Miller–Rabin preparation of the Prime state.
    - Entanglement of the Prime and Twin-Prime states (numerics).
    - Square-free states.
    - Status: abstract only.

17. **B. Green**, "On (not) computing the Möbius function using bounded depth circuits", Combin. Probab. Comput. 21 (2012), arXiv:1103.4991.
    - For depth-d, size-n^d circuits F on n bits: E_{x<2^n} μ(x)F(x) = O(exp(d log n − c n^{1/(6d)})).
    - The same holds for λ.
    - The question came from Kalai.
    - Status: read† (via summariser).

18. **G. Kalai, M. Kumar, B. L. Volk**, "Möbius-pseudorandomness for algebraic circuits", arXiv:2611.21201 (Nov 2026).
    - Proves Möbius pseudorandomness for algebraic circuits with few multiplication gates, for polynomials whose space of partial derivatives is small, and for the determinant and permanent.
    - Conjectures it for all polynomial-size algebraic circuits.
    - Status: abstract only.

19. **G. Kalai**, "Peter Sarnak is Coming to Town – … Möbius Randomness, Computational Complexity, and AI", blog post, 15 Dec 2024 (gilkalai.wordpress.com).
    - Complexity-theoretic Möbius-randomness conjectures (ACC(p), TC⁰), going back to MathOverflow 2011.
    - Status: abstract only (mirrors and search snippets; blog page not opened).

20. **R. V. Ramos**, "Quantum physics, algorithmic information theory and the Riemann hypothesis", arXiv:1801.02459 (physics.gen-ph).
    - Speculative. Includes Möbius bit-sequences and entanglement.
    - Status: abstract only.

21. **arXiv:2503.09644**, "A Majorana relativistic quantum spectral approach to the Riemann Hypothesis in (1+1)-dimensional Rindler spacetimes".
    - Restates μ as fermion parity, following Spector.
    - Speculative.
    - Status: abstract only (search snippet).

22. **M. V. Berry, J. P. Keating**, "The Riemann zeros and eigenvalue asymptotics", SIAM Review 41 (1999) 236–266; also "H = xp and the Riemann zeros", in *Supersymmetry and Trace Formulas* (Plenum 1999) 355–367.
    - Compares the zero-counting function with semiclassical level counting.
    - Proposes the classical H = xp with cutoffs.
    - Status: abstract only.

23. **C. M. Bender, D. C. Brody, M. P. Müller**, "Hamiltonian for the zeros of the Riemann zeta function", PRL 118 (2017) 130201, arXiv:1608.03679. Comment by **J. Bellissard**, arXiv:1704.02644; reply arXiv:1705.06767.
    - Proposes a non-Hermitian (PT-type) operator; the authors cannot prove its eigenvalues are real.
    - Bellissard disputes the analysis: p is not self-adjoint on the half-line, and Hurwitz ζ is not L².
    - Status: read† (via summariser, search-level).

24. **Montgomery (1973) pair correlation; Odlyzko numerics; Keating–Snaith (2000) moments; A. Connes**, "Trace formula in noncommutative geometry and the zeros of the Riemann zeta function", Selecta Math. 5 (1999) 29–106.
    - Status: memory — unverified (calibration only).

25. **Selberg–Delange method / Sathe–Selberg theorem.**
    - Σ_{n≤x} z^{Ω(n)} = x (log x)^{z−1} (G(z)/Γ(z) + O(1/log x)), uniformly for |z| ≤ R < 2.
    - Hence π_k(x) by Cauchy's formula on a circle in z.
    - Standard references: Tenenbaum, *Introduction to Analytic and Probabilistic Number Theory*, Ch. II.5–II.6; Selberg, J. Indian Math. Soc. 18 (1954).
    - Status: memory — unverified (not fetched this round; should be checked before it is quoted).

## Assessment

### Analogies that carry mathematical content usable for the parity problem

- **The fugacity/twist dictionary (exact, elementary, rigorous).**
  - The generating function Σ z^{Ω(n)} n^{-s} = ∏_p (1 − z p^{−s})^{−1} is the grand-canonical partition function of the primon gas. z = 1 gives ζ; z = −1 gives Σ λ n^{-s} = ζ(2s)/ζ(s), which is the (−1)^N-twisted trace.
  - The fermionic gas twisted by (−1)^F gives 1/ζ = Σ μ n^{-s}.
  - These are identities, not insights. They let us use physics language precisely: λ and μ are "number-parity twisted traces".
- **Coefficient extraction on the circle (rigorous; our own observation).**
  - Fixing Ω = k is a canonical-ensemble projection, (1/2πi)∮ z^{−k−1} Σ_n z^{Ω(n)} dz. This is the same Fourier-over-imaginary-chemical-potential formula as Kratochvila–de Forcrand's Z_C(Q).
  - In the Selberg–Delange main term, G(z)/Γ(z), the factor 1/Γ(z) vanishes at z = −1 (and at 0, −2, …; memory). So the "λ-ensemble" is exactly where the smooth main term cancels and only the oscillating remainder survives. This is the precise point at which "the sign problem" sits.
- **Where the analogy breaks (important).**
  - **For all integers there is no exponential hardness.** Σ λ(n) = o(x) follows from analytic continuation of ζ (zero-free region). So, unlike QMC, the "sign problem" over the integers is solved by analytic continuation. This is the opposite of QCD, where continuation from imaginary μ is the bottleneck.
  - **The parity barrier lives elsewhere.** It is about sieved sets and correlations, for example Σ λ(n)λ(n+2) and lower bounds for primes in A, where only Type I / level-of-distribution data are available. The obstruction there is information-theoretic (Selberg's example: weights (1 ± λ) are invisible to sieve axioms), not computational cost.
  - **A precise version, which we have not seen in print.** Sieve axioms constrain only "sign-free" (non-negative, smooth) observables, and the λ-twisted sector is orthogonal to all of them. This rephrases Tao's 2014 obstruction (convex hull of λ sign patterns containing the origin), with no new content unless one adds a new class of observables.
- **Complexity-theoretic Möbius randomness (rigorous).**
  - Green's AC⁰ theorem and Kalai–Kumar–Volk's results are genuine theorems in the "μ is uncorrelated with low-complexity observers" direction.
  - This is the real mathematical form of "can a computational or quantum device see parity?". The open case of BQP- or P-computable observers is Sarnak's conjecture territory, and nobody has studied the quantum case.

### Analogies that are only heuristic

- **Spector's supersymmetry and Witten index.** It gives physical readings of Möbius inversion and of Σ μ(n)/n = 0 (PNT-equivalent). It produced no new theorem, and the analytic input (no zeros on Re s = 1) has to be supplied from number theory.
- **Bost–Connes.** It is deep and rigorous, but only for class field theory and KMS structure. It has no known bearing on additive patterns or parity.
- **Hilbert–Pólya, Berry–Keating, random-matrix theory.** These give excellent predictions. They have no operator and no unconditional prime theorem.
- **"Undecided until observed" / superposition intuition, Prime and Twin-Prime states, entanglement of primes.** These give numerics and state preparation only. Measuring a Twin-Prime state presupposes the twin primes. Nothing here bypasses parity.
- **Troyer–Wiese NP-hardness.** It is a worst-case complexity theorem about QMC Hamiltonians. Moving it to number theory would need a reduction, and none exists.

### Statements we should NOT make

- That the primon gas, Spector's Witten index or Bost–Connes has proved, or gives a route to, any parity-sensitive statement (twin primes, Chowla, Goldbach). No source does this.
- That "the parity problem is NP-hard" or "is a sign problem in the Troyer–Wiese sense". Nobody has written this, and no reduction exists. At most say "is structurally analogous to canonical projection under a sign problem (our observation)".
- That quantum computers can compute or sum μ efficiently in a way relevant to sieves. Love's algorithm is withdrawn. Shor gives μ(n) pointwise, but sums over x numbers stay at cost about x, and pointwise access to μ never was the obstacle.
- That the entanglement of the "Prime state" encodes new information about twin primes. It is computed from known primes.
- That Spector's paper contains the formula Tr(−1)^F e^{−βH} = 1/ζ(s) verbatim, or that it uses λ. I have not seen its full text. The identity itself is elementary and true.
- That Hilbert–Pólya has produced unconditional results about primes.
- Any quotation of the Selberg–Delange constants or ranges, or of the "1/Γ(z) vanishes at z = −1" mechanism, until it has been checked in Tenenbaum. It is marked memory above.

---
Status marks: "read (model)" = I read the primary text directly (none achieved this round); "read†" = content obtained via the fetch summariser; "abstract only" = abstract, bibliographic record or search snippet; "memory — unverified" = not checked this round.
