"""The checkable statements of the programme, as tests.

In this repository the ledger of what is PROVED is Lean (`research/lean/`). This suite has three
narrower jobs, and a claim says which one it does:

  [explore]  try to refute a statement cheaply BEFORE anyone spends a day formalising it;
  [attack]   try to refute a named hypothesis `hyp_*` (a theorem under a false hypothesis is vacuous);
  [number]   produce a constant a document quotes, by two routes.

    python3 research/experiments/run.py           # fast (seconds)
    python3 research/experiments/run.py --full    # larger ranges (under a minute)

A test passing here is an exact check of finitely many cases or numerical support. It never moves a
statement to PROVED on the status board, and no finite computation says anything about
"infinitely many" (RULES-INHERITED R1). In particular nothing here is evidence for the twin prime
conjecture, and nothing here is evidence that the parity barrier can or cannot be broken.
"""

from __future__ import annotations

import cmath
import math
import sys
from dataclasses import dataclass, field
from pathlib import Path
from typing import Any, Callable

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))

from lib.spectrum import (eval_joint, eval_single, exact_local_pair, is_prime, joint_table,  # noqa: E402
                          local_pair_closed, local_pair_enum, local_single, omega_table,
                          omega_trial, primes_upto, sd_const, sd_euler, single_table,
                          spectral_singular_series, spectral_ss_range, shift_average_constant, shift_average_b,
                          shift_average_coefficients, shift_average_poles, shift_average_coefficients_all,
                          cgamma, twin_constant_closed)

SEED = 20261207  # set once, at the construction of this repository; never per run

SUPPORTED = "SUPPORTED"
REFUTED = "REFUTED"
INCONCLUSIVE = "INCONCLUSIVE"
DATA = "DATA"          # reported without a verdict: no error budget could be derived (leancoop F2)


@dataclass
class Verdict:
    verdict: str
    summary: str
    numbers: dict[str, Any] = field(default_factory=dict)
    notes: str = ""


@dataclass
class Claim:
    key: str
    statement: str
    refuted_if: str
    fn: Callable[[bool], Verdict]
    runtime: str


CLAIMS: dict[str, Claim] = {}


def claim(key: str, statement: str, refuted_if: str, runtime: str = "seconds"):
    def wrap(fn: Callable[[bool], Verdict]) -> Callable[[bool], Verdict]:
        if not refuted_if.strip():
            raise ValueError(f"{key}: refuted_if is empty")
        if key in CLAIMS:
            raise ValueError(f"{key}: registered twice")
        CLAIMS[key] = Claim(key, statement.strip(), refuted_if.strip(), fn, runtime)
        return fn
    return wrap


def c(z: complex) -> list[float]:
    return [round(z.real, 6), round(z.imag, 6)]


# ------------------------------------------------------------------------------------------------

@claim("T0", "[harness] The suite can refute: the sieve for Omega(n) and trial division agree on every "
             "n in a range, and Omega(n) = 1 exactly for the primes there (Miller-Rabin).",
       "omega_table and omega_trial differ for any n in the range, or Omega(n) = 1 differs from "
       "is_prime(n) for any n (exact).")
def t0(full: bool) -> Verdict:
    M = 200000 if full else 20000
    om = omega_table(M)
    bad = [n for n in range(1, M + 1) if om[n] != omega_trial(n)]
    badp = [n for n in range(1, M + 1) if (om[n] == 1) != is_prime(n)]
    return Verdict(SUPPORTED if not bad and not badp else REFUTED,
                   f"n <= {M}: {len(bad)} Omega mismatches, {len(badp)} prime mismatches",
                   {"M": M, "first_bad": bad[:5], "first_badp": badp[:5]})


@claim("T1", "[number, DATA] The joint prime-factor spectrum of (n, n+2): the table "
             "#{n <= N : Omega(n) = a, Omega(n+2) = b} for small a, b. Cell (1,1) is the twin count "
             "(Lean: jointCount_one_one), cross-checked here by direct primality tests.",
       "cell (1,1) differs from #{n <= N : n, n+2 prime} counted by Miller-Rabin (exact). The rest of "
       "the table is DATA.")
def t1(full: bool) -> Verdict:
    N = 2 * 10 ** 6 if full else 10 ** 5
    om = omega_table(N + 2)
    T = joint_table(N, 2, om)
    twins = sum(1 for n in range(1, N + 1) if om[n] == 1 and is_prime(n + 2) and is_prime(n))
    cell = T.get((1, 1), 0)
    rows = {f"Omega(n)={a}": {f"{b}": T.get((a, b), 0) for b in range(1, 6)} for a in range(1, 6)}
    return Verdict(SUPPORTED if cell == twins else REFUTED,
                   f"N = {N}: cell (1,1) = {cell}, direct twin count {twins}; table is DATA",
                   {"N": N, "cell_11": cell, "twins_direct": twins, "table_a1-5_b1-5": rows,
                    "max_Omega": max(a for a, _ in T)},
                   "The table is a finite count. It is the object of the opening idea; it is not evidence "
                   "for anything about infinitely many n.")


@claim("T2", "[explore] The phase family is lossless and nothing more: the joint spectrum table is "
             "recovered exactly from the transform G_N(z, w) sampled at K x K roots of unity "
             "(K > max Omega), with G_N evaluated directly from n, not from the table.",
       "after rounding, any cell of the reconstructed table differs from the directly counted table. "
       "Budget: floating error <= N * K^2 * 1e-15, which is < 0.5 for the sizes used, so rounding is exact.",
       runtime="seconds; full about 20 s")
def t2(full: bool) -> Verdict:
    N = 30000 if full else 4000
    om = omega_table(N + 2)
    K = max(om[1:N + 3]) + 1
    roots = [cmath.exp(2j * math.pi * j / K) for j in range(K)]
    # direct evaluation, per n, at every grid point
    G = [[0j] * K for _ in range(K)]
    pw = [[r ** a for a in range(K)] for r in roots]
    for n in range(1, N + 1):
        a, b = om[n], om[n + 2]
        for j in range(K):
            za = pw[j][a]
            row = G[j]
            for k in range(K):
                row[k] += za * pw[k][b]
    # inverse DFT
    T = joint_table(N, 2, om)
    bad = 0
    maxdev = 0.0
    for a in range(K):
        for b in range(K):
            s = sum(G[j][k] * roots[j] ** (-a) * roots[k] ** (-b) for j in range(K) for k in range(K)) / K ** 2
            dev = abs(s - T.get((a, b), 0))
            maxdev = max(maxdev, dev)
            bad += round(s.real) != T.get((a, b), 0)
    budget = N * K * K * 1e-15
    return Verdict(SUPPORTED if bad == 0 and budget < 0.5 else REFUTED,
                   f"N = {N}, K = {K}: {bad} cells wrong; max deviation {maxdev:.2e} (budget {budget:.1e})",
                   {"N": N, "K": K, "cells_wrong": bad, "max_deviation": maxdev, "budget": budget},
                   "This is Fourier inversion on a finite polynomial and cannot fail unless the code is wrong. "
                   "It is registered to make one point exactly: the phase family carries the same information "
                   "as the table, no more. Changing the representation does not add information.")


@claim("T3", "[explore + number] The parity half-plane (one variable). On |z| = 1, z = e^{i theta}: "
             "(a) |gen(-z)| = |gen(z)| exactly at theta = pi/2 (Lean: norm_gen_neg_of_re_eq_zero); "
             "(b) the Selberg ambiguity ratio |gen(-z)|/|gen(z)| is < 1 for |theta| < pi/2 and > 1 for "
             "|theta| > pi/2 at the sampled angles; (c) the ratio is compared with the Selberg-Delange "
             "leading-term prediction (log x)^{-2 cos theta} |sd(-z)/sd(z)| as DATA.",
       "(a) fails beyond floating error N * 1e-12; or (b) the sign of log(ratio) is wrong at any sampled "
       "angle outside 80..100 degrees. (b) is an asymptotic statement checked at one x; the window "
       "80..100 degrees is excluded in advance because the asymptotic separation there is less than the "
       "O(1/log x) relative corrections of Selberg-Delange. (c) gets no verdict.")
def t3(full: bool) -> Verdict:
    N = 2 * 10 ** 6 if full else 2 * 10 ** 5
    om = omega_table(N)
    T = single_table(N, om)
    pr = primes_upto(10 ** 6 if full else 10 ** 5)
    L = math.log(N)
    rows = {}
    bad_b = []
    z90 = 1j
    a90 = abs(eval_single(T, z90))
    b90 = abs(eval_single(T, -z90))
    ok_a = abs(a90 - b90) <= N * 1e-12
    for deg in [0, 20, 45, 60, 75, 85, 90, 95, 105, 120, 135, 160, 180]:
        th = math.radians(deg)
        z = cmath.exp(1j * th)
        A, B = eval_single(T, z), eval_single(T, -z)
        ratio = abs(B) / abs(A) if abs(A) else math.inf
        pa = L ** (z - 1) * sd_const(z, pr)
        pb = L ** (-z - 1) * sd_const(-z, pr)
        pred = abs(pb) / abs(pa) if abs(pa) > 1e-300 else math.inf
        rows[str(deg)] = {"ratio": round(ratio, 5), "SD_prediction": (round(pred, 5) if pred < 1e12 else "inf"),
                          "|gen(z)|/N": round(abs(A) / N, 6)}
        if not (80 <= deg <= 100):
            if (deg < 90 and ratio >= 1) or (deg > 90 and ratio <= 1):
                bad_b.append(deg)
    ok = ok_a and not bad_b
    return Verdict(SUPPORTED if ok else REFUTED,
                   f"N = {N}: |gen(-i)| - |gen(i)| = {abs(a90 - b90):.1e}; sign pattern wrong at {bad_b or 'no'} "
                   f"angle; ratio at 60/120 deg = {rows['60']['ratio']}/{rows['120']['ratio']} "
                   f"(SD {rows['60']['SD_prediction']}/{rows['120']['SD_prediction']})",
                   {"N": N, "rows_by_degree": rows},
                   "NOTE (adversarial reading, 7 Dec; Lean norm_gen_neg_conj): R(pi - theta) = 1/R(theta) exactly, so "
                   "the angles > 90 deg repeat the angles < 90 deg; only theta in [0, 90) is independent evidence, and "
                   "the deviation from the leading-term prediction (up to ~29%) has no error budget. "
                   "gen(-z) is exactly the difference between the transform of Selberg's weights 1 + lambda(n) "
                   "and the true transform (Lean: selbergGen_eq). A sieve cannot tell those two sequences apart. "
                   "So the ratio measures how much of the signal at phase theta is invisible to sieve "
                   "information. At 180 deg the leading term vanishes (1/Gamma(-1) = 0) and the prediction is "
                   "infinite; the data show Sum lambda(n) small, as they must.")


@claim("T4", "[number] The spectral singular series S(z, w; h) = prod_p E_p(z,w;h)/(E_p(z)E_p(w)): "
             "(a) the closed-form local factor E_p(z, w; h) agrees with enumeration mod p^K within its "
             "budget, for |z|, |w| <= 1; (b) the exact densities at (a, b) = (0, 0) are rational and match "
             "the closed form at z = w = 0; (c) S(0, 0; h) equals the Hardy-Littlewood singular series "
             "computed from its classical closed form (independent route), for h = 2, 4, 6, 30, and "
             "S(0, 0; h) = 0 for odd h; (d) S(z, 1; h) = S(1, w; h) = 1.",
       "(a) |closed - enum| > 4 p^{-K} for any tested (p, h, z, w); (b) any mismatch beyond 1e-12; "
       "(c) the two routes for S(0,0;h) differ by more than the sum of their truncation bounds "
       "(both truncated at the same P; per-factor agreement is exact, so the bound used is 1e-9 relative); "
       "(d) |S - 1| > 1e-9.")
def t4(full: bool) -> Verdict:
    pts = [(0, 0), (0.5, -0.3j), (1j, -1), (0.7 + 0.2j, 0.9), (-0.6, 0.6j)]
    cases = [(2, 1), (2, 2), (2, 6), (3, 2), (3, 6), (3, 9), (5, 2), (5, 50), (7, 14)]
    worst = 0.0
    fails_a = []
    for p, h in cases:
        K = 9 if p == 2 else 6 if p == 3 else 4
        for z, w in pts:
            a = local_pair_closed(z, w, p, h)
            b, e = local_pair_enum(z, w, p, h, K)
            worst = max(worst, abs(a - b) / e)
            if abs(a - b) > e:
                fails_a.append((p, h, str(z), str(w)))
    fails_b = []
    for p, h in [(2, 2), (3, 2), (3, 3), (5, 10)]:
        d = float(exact_local_pair(p, h, 0, 0, 3))
        if abs(d - local_pair_closed(0, 0, p, h).real) > 1e-12:
            fails_b.append((p, h))
    P = 10 ** 6 if full else 10 ** 5
    pr = primes_upto(P)
    rows_c = {}
    fails_c = []
    for h in [2, 4, 6, 30]:
        s1 = spectral_singular_series(0, 0, h, pr).real
        s2 = twin_constant_closed(h, pr)
        rows_c[str(h)] = {"S(0,0;h)": s1, "HL closed form": s2}
        if abs(s1 - s2) > 1e-9 * s2:
            fails_c.append(h)
    odd = [h for h in [1, 3, 15] if spectral_singular_series(0, 0, h, pr) != 0]
    fails_d = []
    for z in [0.3, -0.5 + 0.5j, 1.5, 1j]:
        for h in [1, 2, 6]:
            if abs(spectral_singular_series(z, 1, h, pr) - 1) > 1e-9 or abs(spectral_singular_series(1, z, h, pr) - 1) > 1e-9:
                fails_d.append((str(z), h))
    ok = not (fails_a or fails_b or fails_c or odd or fails_d)
    return Verdict(SUPPORTED if ok else REFUTED,
                   f"(a) worst |closed-enum|/budget = {worst:.3f}; (b) {len(fails_b)} fails; "
                   f"(c) S(0,0;2) = {rows_c['2']['S(0,0;h)']:.12f} vs closed form {rows_c['2']['HL closed form']:.12f} "
                   f"(P = {P}); (d) {len(fails_d)} fails",
                   {"a_fails": fails_a, "a_worst_over_budget": worst, "b_fails": fails_b, "c": rows_c,
                    "c_odd_h_nonzero": odd, "d_fails": fails_d, "P": P},
                   "(c) shows the truncated products agree, not the infinite ones: both are truncated at the "
                   "same P and their common tail is bounded by sum_{p>P} 1/(p-1)^2 < 1/(P-2) in log. That tail "
                   "bound is what must accompany S(0,0;2) if it is quoted.")


@claim("T5", "[explore, DATA] The joint Selberg-Delange law (hyp_jointSelbergDelange) with the conjectured "
             "constant F(z,w) = sd(z) sd(w) S(z,w;2): ratios of jointGen_N(z,w) to "
             "N (log N)^{z+w-2} F(z,w) at real z, w in {0.25, 0.5, 1, 1.5}.",
       "No verdict: the conjectured law has relative corrections of order 1/log N (about 7% at N = 2e6) "
       "with unknown constants, so no tolerance can be derived. Reported as DATA (leancoop F2). "
       "The z = 1 or w = 1 rows are Selberg-Delange itself (S = 1), a calibration of the size of the "
       "lower-order terms.")
def t5(full: bool) -> Verdict:
    N = 2 * 10 ** 6 if full else 2 * 10 ** 5
    om = omega_table(N + 2)
    T = joint_table(N, 2, om)
    pr = primes_upto(10 ** 5)
    L = math.log(N)
    vals = [0.25, 0.5, 1.0, 1.5]
    rows = {}
    for z in vals:
        for w in vals:
            G = eval_joint(T, z, w).real
            F = (sd_const(z, pr) * sd_const(w, pr) * spectral_singular_series(z, w, 2, pr)).real
            pred = N * L ** (z + w - 2) * F
            rows[f"z={z},w={w}"] = round(G / pred, 4)
    return Verdict(DATA, f"N = {N}: ratio data/conjecture ranges over "
                         f"[{min(rows.values())}, {max(rows.values())}]; (1,1) calibration "
                         f"{rows['z=1.0,w=1.0']}",
                   {"N": N, "ratio_by_point": rows},
                   "The smaller z and w, the more the sum is dominated by n with few prime factors, and the "
                   "closer the law comes to the Hardy-Littlewood twin asymptotic, which sits at the origin. "
                   "Agreement at a finite N is not evidence for the law at the origin (R1).")


@claim("T6", "[explore, DATA] The phase torus: |C_N(theta, phi)|/N for C_N = jointGen_N(e^{i theta}, e^{i phi}), "
             "on a grid, against the modulus (log N)^{cos theta + cos phi - 2} |F| of the conjectured law. "
             "Also the logarithmically averaged version sum_n z^Omega(n) w^Omega(n+2) / n.",
       "No verdict (DATA): see T5 for why no tolerance exists. Recorded for the qualitative picture: "
       "where on the torus the correlation is large and where it cancels.")
def t6(full: bool) -> Verdict:
    N = 2 * 10 ** 6 if full else 2 * 10 ** 5
    om = omega_table(N + 2)
    T = joint_table(N, 2, om)
    pr = primes_upto(10 ** 5)
    L = math.log(N)
    degs = [0, 45, 90, 135, 180]
    rows = {}
    for a in degs:
        for b in degs:
            z, w = cmath.exp(1j * math.radians(a)), cmath.exp(1j * math.radians(b))
            Cn = eval_joint(T, z, w)
            F = sd_const(z, pr) * sd_const(w, pr) * spectral_singular_series(z, w, 2, pr)
            pred = abs(L ** (z + w - 2) * F)
            rows[f"({a},{b})"] = {"|C|/N": round(abs(Cn) / N, 6), "|law|": round(pred, 6)}
    logavg = {}
    for a, b in [(180, 180), (90, 90), (180, 0), (135, 135)]:
        z, w = cmath.exp(1j * math.radians(a)), cmath.exp(1j * math.radians(b))
        s = sum(z ** om[n] * w ** om[n + 2] / n for n in range(1, N + 1))
        logavg[f"({a},{b})"] = round(abs(s) / math.log(N), 6)
    return Verdict(DATA, f"N = {N}: |C|/N at (180,180) = {rows['(180,180)']['|C|/N']} "
                         f"(binary Chowla sum / N), at (90,90) = {rows['(90,90)']['|C|/N']}",
                   {"N": N, "grid": rows, "log_averaged_|C|/logN": logavg},
                   "(180,180) is sum lambda(n) lambda(n+2) / N: binary Chowla, open; the logarithmic average of it "
                   "is o(log N) by Tao (2016) as recalled, NOT yet read here (LITERATURE.md). Small numbers at "
                   "N = 2e6 say nothing about the limit.")


def _solve3(A, b):
    M = [row[:] + [b[i]] for i, row in enumerate(A)]
    n = 3
    for i in range(n):
        piv = max(range(i, n), key=lambda r: abs(M[r][i]))
        M[i], M[piv] = M[piv], M[i]
        for r in range(n):
            if r != i:
                f = M[r][i] / M[i][i]
                for c in range(i, n + 1):
                    M[r][c] -= f * M[i][c]
    return [M[i][n] / M[i][i] for i in range(n)]


@claim("T7", "[explore, DATA] Route S2 / route A main term (domain |zw| < 2: ERRATA B9), with TWO predicted "
             "coefficients imposed and none fitted. M(H) = sum_{h<=H} (1-h/H) S(z,w;h) = H/2 + a (log H)^k + b (log H)^(k-1) + O((log H)^(k-2)), "
             "k = (1-z)(1-w), a = -E(0)/(2 Gamma(1+k)), b = -(E(0)/(2 Gamma(k))) [log 2pi + k gamma - 1 + E'(0)/E(0)] "
             "(ROADMAP 2.7). Observable: R(H) (log H)^(2-k) with R = M - H/2 - a L^k - b L^(k-1), at H = 1e3..1e6; "
             "it should level off. Null comparison: the same with b replaced by 1.2 b. Also: b at (0,0) equals "
             "the published constant (1 - gamma - log 2pi)/2.",
       "(i) b(0,0) differs from (1 - gamma - log 2 pi)/2 by more than 1e-9 (exact identity, E'(0) = 0 there): "
       "REFUTED. (ii) The flatness comparison has no derived budget and is DATA: per point, the spread of "
       "R L^(2-k) over the H range against the spread with 1.2 b (KNOWLEDGE F6: never a bare ratio).",
       runtime="seconds; full about 1 minute")
def t7(full: bool) -> Verdict:
    H = 10 ** 6 if full else 10 ** 5
    prA = primes_upto(10 ** 7 if full else 10 ** 6)   # A and E(0): truncation bias ~H/(P log^2 P), F5
    prB = primes_upto(10 ** 5)                          # E'(0): terms O(log p / p^2)
    euler_gamma = 0.5772156649015329
    pts = [(0, 0), (0.5, 0.5), (0, 0.5), (0.3, -0.4), (-0.8, 0.4), (-0.5, -0.5), (1.5, 0.2)]
    cps = [10 ** 3, 10 ** 4, 10 ** 5] + ([3 * 10 ** 5, 10 ** 6] if full else [])
    rows = {}
    b00 = None
    for z, w in pts:
        kap = ((1 - z) * (1 - w)).real if isinstance((1 - z) * (1 - w), complex) else (1 - z) * (1 - w)
        _, b, dl = shift_average_b(z, w, prB)
        _, E0b = shift_average_constant(z, w, prB)
        _, E0 = shift_average_constant(z, w, prA)
        a = (-E0 / 2 * (1 / math.gamma(1 + kap))).real
        b = (b * E0 / E0b).real
        if (z, w) == (0, 0):
            b00 = b
        S = spectral_ss_range(z, w, H, prA)
        s0 = s1 = 0.0
        good, bad, mean_b = [], [], []
        cp = set(cps)
        for h in range(1, H + 1):
            v = S[h].real
            s0 += v
            s1 += h * v
            if h in cp:
                L = math.log(h)
                D = s0 - s1 / h - h / 2
                good.append((D - a * L ** kap - b * L ** (kap - 1)) * L ** (2 - kap))
                bad.append((D - a * L ** kap - 1.2 * b * L ** (kap - 1)) * L ** (2 - kap))
                mean_b.append((D - a * L ** kap) / L ** (kap - 1))
        rows[f"z={z},w={w}"] = {"kappa": round(kap, 4), "a": round(a, 5), "b": round(b, 5),
                                "R*L^(2-k)": [round(x, 4) for x in good],
                                "spread": round(max(good) - min(good), 4),
                                "with_1.2b": [round(x, 4) for x in bad],
                                "spread_1.2b": round(max(bad) - min(bad), 4),
                                "(D-aL^k)/L^(k-1) -> b": [round(x, 4) for x in mean_b]}
    published = (1 - euler_gamma - math.log(2 * math.pi)) / 2
    ok_i = abs(b00 - published) < 1e-9
    worst = max(r["spread"] / r["spread_1.2b"] for r in rows.values())
    return Verdict(SUPPORTED if ok_i else REFUTED,
                   f"(i) b(0,0) = {b00:.9f} vs published {published:.9f}; (ii) DATA, H = {H}: spread of the "
                   f"remainder / spread with 1.2 b is at most {worst:.2f} over the 7 points",
                   {"H": H, "rows": rows, "b00": b00, "published": published},
                   "(i) is an exact identity checked to 1e-9 (each Euler factor of E has zero log-derivative at 0 "
                   "when z = w = 0); it checks the derivation of b, not the numerics. (ii) is DATA. At kappa = -0.4 "
                   "the remainder is ~1e-4, at the floor of the truncation bias. Singular series, not primes.")


@claim("T8", "[explore, DATA] Route 3, the circle-method obstruction in the z-plane. Cauchy-Schwarz with "
             "Parseval bounds |G_x(z,w;2)| by sqrt(sum |z|^(2 Omega(n)) * sum |w|^(2 Omega(n))) "
             "(exact inequality). With Selberg-Delange sizes this bound exceeds the conjectured main term by "
             "(log x)^((|z-1|^2 + |w-1|^2)/2). Reported: the measured log(bound/|G|) / log log x against that "
             "exponent.",
       "The inequality itself is exact (checked: bound >= |G| everywhere; a violation would be a code error). "
       "The exponent comparison is DATA: log log x = 2.67 at x = 2e6, constants are of the same order.")
def t8(full: bool) -> Verdict:
    N = 2 * 10 ** 6 if full else 2 * 10 ** 5
    om = omega_table(N + 2)
    T = joint_table(N, 2, om)
    S1 = single_table(N + 2, om)
    LL = math.log(math.log(N))
    rows = {}
    viol = 0
    for z, w in [(0.2, 0.2), (0.5, 0.5), (1j * 0.5, -1j * 0.5), (cmath.exp(2j), cmath.exp(-2j)), (-0.5, -0.5), (0.9, 0.9)]:
            G = abs(eval_joint(T, z, w))
            pz = sum(cnt * abs(z) ** (2 * a) for a, cnt in S1.items())
            pw = sum(cnt * abs(w) ** (2 * a) for a, cnt in S1.items())
            bound = math.sqrt(pz * pw)
            viol += bound < G
            pred = (abs(z - 1) ** 2 + abs(w - 1) ** 2) / 2
            rows[f"z={z:.3g},w={w:.3g}"] = {"measured_exponent": round(math.log(bound / G) / LL, 3) if G else "inf",
                                           "predicted_exponent": round(pred, 3)}
    return Verdict(REFUTED if viol else DATA, f"N = {N}: Cauchy-Schwarz violations {viol}; exponents measured vs "
                                              f"predicted: " + "; ".join(f"{k}: {v['measured_exponent']}/{v['predicted_exponent']}" for k, v in rows.items()),
                   {"N": N, "rows": rows},
                   "This is the TRIVIAL minor-arc treatment (no saving on minor arcs). Real circle-method arguments "
                   "save on minor arcs; the exponent says how much they must save, as a function of (z, w).")


@claim("T9", "[explore + DATA] The gap-2 obstruction in the z-plane (ROADMAP 2.9). (a) [z^2] G_N(z, -z) = "
             "-#{twins <= N} exactly; (b) on the purely imaginary 2-plane |G(-z,-w)| = |G(z,w)| (Lean "
             "norm_jointGen_neg_of_re_eq_zero); (c) on the unit torus, the sign of log|G(-z,-w)/G(z,w)| is the sign "
             "of -(Re z + Re w) at every grid point off the hyperplane Re z + Re w = 0.",
       "(a) any mismatch (exact integer); (b) beyond floating error N * 1e-12; (c) a wrong sign at any grid point "
       "with |Re z + Re w| >= 0.1 (a finite-x check of a conditional asymptotic statement; the margin 0.1 is set "
       "in advance because (log x)^(0.2) = 1.2 at x = 2e6 is the smallest separation trusted). Values on the "
       "hyperplane are DATA.")
def t9(full: bool) -> Verdict:
    N = 2 * 10 ** 6 if full else 2 * 10 ** 5
    om = omega_table(N + 2)
    T = joint_table(N, 2, om)
    coeff2 = sum(c * (-1) ** b for (a, b), c in T.items() if a + b == 2)
    twins = T.get((1, 1), 0)
    ok_a = coeff2 == -twins
    z, w = 0.7j, -1.3j
    ok_b = abs(abs(eval_joint(T, -z, -w)) - abs(eval_joint(T, z, w))) <= N * 1e-12
    wrong, on_plane, rows = [], {}, {}
    for a_ in range(0, 181, 30):
        for b_ in range(0, 181, 30):
            zz, ww = cmath.exp(1j * math.radians(a_)), cmath.exp(1j * math.radians(b_))
            r = abs(eval_joint(T, -zz, -ww)) / abs(eval_joint(T, zz, ww))
            sgn = math.cos(math.radians(a_)) + math.cos(math.radians(b_))
            rows[f"({a_},{b_})"] = {"Re z+Re w": round(sgn, 3), "ratio": float(f"{r:.4g}")}
            if abs(sgn) < 1e-9:
                on_plane[f"({a_},{b_})"] = round(r, 4)
            elif abs(sgn) >= 0.1 and ((sgn > 0) != (r < 1)):
                wrong.append((a_, b_))
    ok = ok_a and ok_b and not wrong
    return Verdict(SUPPORTED if ok else REFUTED,
                   f"N = {N}: (a) [z^2]G(z,-z) = {coeff2}, twins {twins}; (b) {'ok' if ok_b else 'FAIL'}; "
                   f"(c) wrong signs: {len(wrong)} of {len(rows) - len(on_plane)}; on the hyperplane ratios "
                   f"{min(on_plane.values())}..{max(on_plane.values())}",
                   {"N": N, "grid": rows, "on_hyperplane": on_plane, "wrong": wrong},
                   "(c) is a finite-x check of a statement that is asymptotic AND conditional on the joint law; it "
                   "is not evidence for the law. What it shows is that at accessible x the half-space picture is "
                   "already the visible structure.")


@claim("T10", "[explore + DATA] The slice reduction (ROADMAP 2.10, N2): f(w) = sum_{p<=x} w^Omega(p+2) has [w^1] f = "
              "twin count exactly, and Selberg's weight on the shifted primes, 1 + lambda(p+2), adds f(-w). So the "
              "twin problem is one-variable parity for the sequence {p+2}: |f(-w)/f(w)| should be < 1 for Re w > 0, "
              "= 1 at Re w = 0 (real coefficients, exact), > 1 for Re w < 0.",
       "[w^1] f differs from the twin count (exact); |f(-i)| != |f(i)| beyond N*1e-12 (exact); a wrong sign of "
       "log|f(-w)/f(w)| at sampled angles outside 80..100 degrees (finite-x check of an asymptotic statement; "
       "window set in advance as in T3).")
def t10(full: bool) -> Verdict:
    N = 2 * 10 ** 6 if full else 2 * 10 ** 5
    om = omega_table(N + 2)
    F = {}
    for n in range(2, N + 1):
        if om[n] == 1:
            F[om[n + 2]] = F.get(om[n + 2], 0) + 1
    f = lambda w: sum(c * w ** a for a, c in F.items())
    twins = sum(1 for n in range(1, N + 1) if om[n] == 1 and om[n + 2] == 1)
    ok_a = F.get(1, 0) == twins
    ok_b = abs(abs(f(-1j)) - abs(f(1j))) <= N * 1e-12
    rows, wrong = {}, []
    for d in (0, 30, 60, 75, 90, 105, 120, 150, 180):
        w = cmath.exp(1j * math.radians(d))
        r = abs(f(-w)) / abs(f(w))
        rows[str(d)] = float(f"{r:.4g}")
        if not (80 <= d <= 100) and ((d < 90) != (r < 1)):
            wrong.append(d)
    ok = ok_a and ok_b and not wrong
    return Verdict(SUPPORTED if ok else REFUTED,
                   f"N = {N}: [w^1] = {F.get(1, 0)} = twins {twins}; ratio at 0/90/180 deg: {rows['0']}/{rows['90']}/"
                   f"{rows['180']}; wrong signs {wrong or 'none'}",
                   {"N": N, "ratio_by_degree": rows},
                   "Classical in substance (Chen's theorem works on exactly this sequence); recorded because it "
                   "makes the minimal parity-breaking information a one-variable statement about {p+2}.")


@claim("T11", "[explore + DATA] The radius trade-off on the boundary line w = -z (ROADMAP 2.10, N1). The signal "
              "G(z,-z) has twin size x (log x)^(-2) for every |z| = r, while the trivial bound (mass) is "
              "sum r^(Omega(n)+Omega(n+2)) ~ x (log x)^(2r-2). So signal/mass should scale like (log x)^(-2r). "
              "Test of the scaling (not of constants): the ratio of signal/mass between N1 = 2e5 and N2 = 2e6, "
              "against (log N2/log N1)^(-2r).",
       "No verdict: constants unknown, log N changes by 19% only. DATA: measured and predicted scaling factors "
       "per r. A measured factor on the wrong side of 1 at r >= 0.5 would be a reason to recheck.")
def t11(full: bool) -> Verdict:
    Ns = (2 * 10 ** 5, 2 * 10 ** 6) if full else (2 * 10 ** 4, 2 * 10 ** 5)
    res = {}
    for N in Ns:
        om = omega_table(N + 2)
        T = joint_table(N, 2, om)
        for r in (0.1, 0.25, 0.5, 0.75, 1.0):
            mass = sum(c * r ** (a + b) for (a, b), c in T.items())
            vals = [abs(eval_joint(T, r * cmath.exp(2j * math.pi * k / 64), -r * cmath.exp(2j * math.pi * k / 64)))
                    for k in range(64)]
            res[(N, r)] = sum(vals) / 64 / mass
    rows = {}
    for r in (0.1, 0.25, 0.5, 0.75, 1.0):
        meas = res[(Ns[1], r)] / res[(Ns[0], r)]
        pred = (math.log(Ns[1]) / math.log(Ns[0])) ** (-2 * r)
        rows[f"r={r}"] = {"signal/mass at N1": round(res[(Ns[0], r)], 5), "at N2": round(res[(Ns[1], r)], 5),
                          "measured factor": round(meas, 4), "predicted (logN2/logN1)^(-2r)": round(pred, 4)}
    return Verdict(DATA, "; ".join(f"{k}: {v['measured factor']} vs {v['predicted (logN2/logN1)^(-2r)']}"
                                   for k, v in rows.items()),
                   {"N": Ns, "rows": rows},
                   "The exchange rate between precision and radius. On the line w = -z every point is as hard as the "
                   "twin problem in absolute terms (x (log x)^-2); the radius only moves where the mass sits.")


@claim("T12", "[explore, DATA] The shifted-prime slice law and where the twin count lives. (a) S(w) = sum_{p<=x} "
              "w^Omega(p+2) against P(w) = x (log x)^(w-2) c(w) S(0,w;2), the [z^1]-coefficient of the joint law, at "
              "angles 0..135 deg; (b) the twin count = (1/2pi) integral S(e^{i phi}) e^{-i phi} d phi split into arcs "
              "|phi| < 60, 60..120, > 120 deg; (c) Bombieri's one-parameter family of fakes 1 + c lambda(p+2): "
              "check exactly that its twin count is (1 - c) * twins and its value at w = -1 is S(-1) + c pi(x).",
       "(c) is exact algebra on the data (mismatch beyond 1e-6 relative = code error -> REFUTED). (a), (b) are DATA: "
       "the law has O(1/log x) corrections and no budget.")
def t12(full: bool) -> Verdict:
    N = 2 * 10 ** 6 if full else 2 * 10 ** 5
    om = omega_table(N + 2)
    pr = primes_upto(10 ** 5)
    L = math.log(N)
    F = {}
    lam_sum = 0
    for n in range(2, N + 1):
        if om[n] == 1:
            F[om[n + 2]] = F.get(om[n + 2], 0) + 1
    S = lambda w: sum(c_ * w ** a for a, c_ in F.items())
    pi_x = sum(F.values())
    twins = F.get(1, 0)
    law = {}
    for d in (0, 45, 90, 135):
        w = cmath.exp(1j * math.radians(d))
        P = N * L ** (w - 2) * sd_const(w, pr) * spectral_singular_series(0, w, 2, pr)
        r = S(w) / P
        law[str(d)] = [round(r.real, 4), round(r.imag, 4)]
    K = 720
    arcs = {"right": 0.0, "band": 0.0, "left": 0.0}
    for j in range(K):
        phi = 2 * math.pi * j / K
        term = (S(cmath.exp(1j * phi)) * cmath.exp(-1j * phi)).real / K
        a = abs(math.degrees(phi if phi <= math.pi else phi - 2 * math.pi))
        arcs["right" if a < 60 else ("band" if a <= 120 else "left")] += term
    ok_c = True
    for c_ in (0.3, -0.5, 1.0):
        # weights 1 + c*lambda(p+2): twin count and value at w = -1
        tw = sum(cnt * (1 + c_ * (-1) ** a) for a, cnt in F.items() if a == 1)
        at_m1 = sum(cnt * (1 + c_ * (-1) ** a) * (-1) ** a for a, cnt in F.items())
        ok_c &= abs(tw - (1 - c_) * twins) <= 1e-6 * twins and abs(at_m1 - (S(-1).real + c_ * pi_x)) <= 1e-6 * pi_x
    return Verdict(SUPPORTED if ok_c else REFUTED,
                   f"N = {N}: S/P at 0/45/90/135 deg = {law['0']}/{law['45']}/{law['90']}/{law['135']}; twin count from "
                   f"arcs right/band/left = {arcs['right'] / twins:.2f}/{arcs['band'] / twins:.2f}/{arcs['left'] / twins:.2f}; "
                   f"|S(-1)|/(pi/log x) = {abs(S(-1)) / (pi_x / L):.3f}; (c) {'exact' if ok_c else 'FAIL'}",
                   {"N": N, "S_over_P": law, "arc_shares": {k: round(v / twins, 4) for k, v in arcs.items()},
                    "S(-1)": S(-1).real, "pi": pi_x, "twins": twins},
                   "(c) makes the point of ROADMAP 2.11: within Bombieri's family of fakes, one o(pi(x)) fact at w = -1 "
                   "pins c and hence the twin count. Whether that family is the only ambiguity is Bombieri's theorem "
                   "UNDER EH; unconditionally it is not.")


@claim("T13", "[explore, DATA] The COMPLETE h-average of the spectral singular series on |z|, |w| < 2, ACCURATE version "
              "(8 Dec, after the third reading): R2(H) = sum_{h<=H} (1-h/H)^2 S(z,w;h) = H/3 + P_2(H) + sum_{j<=J} c_{2,j} "
              "(log H)^(kappa-j) + remainder, with P_2 summed over p <= |zw|, zw != p, |m| <= 30, and c_{2,j} from Cauchy "
              "integrals (J chosen per point: the expansion is asymptotic and diverges early when a pole of E is near 0). "
              "Points: (0.5,0.5) J=3 (no poles); (1.5,1.5), (1.2,1.9) J=1 (2-adic pole near 0); (1.8,1.8) J=1 (2- and "
              "3-adic); (sqrt2, -sqrt2) (kappa = -1: every c_j = 0, the remainder is P_2 alone, poles on Re s = 0).",
       "No verdict (DATA): the remainder has no derived budget. Reported per point: remainder and remainder/|R2 - H/3|, "
       "and for (sqrt2, -sqrt2) the size of the oscillation the pole terms must reproduce.",
       runtime="about 10 s; full about 3 minutes")
def t13(full: bool) -> Verdict:
    H = 10 ** 6 if full else 10 ** 5
    pr = primes_upto(10 ** 6 if full else 10 ** 5)
    prc = primes_upto(10 ** 5)
    Hs = [10 ** 4, 10 ** 5] + ([10 ** 6] if full else [])
    rows = {}
    for z, w, J in [(0.5, 0.5, 3), (1.5, 1.5, 1), (1.2, 1.9, 1), (1.8, 1.8, 1), (2 ** 0.5, -(2 ** 0.5), 0)]:
        kap, c, rho = shift_average_coefficients_all(z, w, prc, riesz=2, J=J)
        S = spectral_ss_range(z, w, H, pr)
        s0 = s1 = s2 = 0j
        vals = {}
        for h in range(1, H + 1):
            v = S[h]
            s0 += v
            s1 += h * v
            s2 += h * h * v
            if h in Hs:
                vals[h] = s0 - 2 * s1 / h + s2 / (h * h) - h / 3
        rem = {}
        for h in Hs:
            L = math.log(h)
            logs = sum(c[j] * L ** (kap - j) for j in range(J + 1))
            pole = shift_average_poles(z, w, h, pr, M=30, riesz=2)
            r = (vals[h] - pole - logs).real
            rem[str(h)] = {"R2-H/3": round(vals[h].real, 4), "remainder": float(f"{r:.3e}"),
                           "rel": float(f"{abs(r) / max(abs(vals[h].real), 1e-300):.1e}")}
        rows[f"z={z:.3f},w={w:.3f}"] = {"kappa": round(kap.real, 3), "J": J, "rho": round(rho, 3), "by_H": rem}
    top = str(Hs[-1])
    return Verdict(DATA, f"H = {H}: remainder/signal at the top H: " + "; ".join(
        f"{k}: {v['by_H'][top]['rel']}" for k, v in rows.items()), {"H": H, "rows": rows},
                   "Asymptotic, not convergent: where a pole of E is within ~0.2 of s = 0 the log expansion cannot be "
                   "pushed further and the remainder (~1e-3) is the size of the first omitted terms; an exact Hankel "
                   "integral would be needed. Singular series, not primes.")


@claim("T14", "[explore] J1' candidates (ROADMAP 2.23). A shift-invariant structure on Z must be scale-like (block index "
              "floor(n/B)), so J1' would require lambda to be LOCALLY character-like: on each block of length B, lambda(n) "
              "close to a real character chi_q(n) with q depending on the block. C1: the block-wise maximal correlation "
              "max_q |sum_{n in block} lambda(n) chi_q(n)| / B over real characters of modulus q <= 200; C4: the same for the "
              "twin-parity sequence lambda(k^2 - 1) = lambda(k-1) lambda(k+1). Compared with random +-1 signs.",
       "Pre-registered: a candidate is REFUTED (as a J1' structure) if the fraction of blocks with max correlation > 0.5 "
       "is not above that for random signs (with a margin of 3 standard errors of the random fraction); SUPPORTED as a "
       "structure otherwise. (A Siegel-zero-like lambda would give values near 1 on most blocks.)")
def t14(full: bool) -> Verdict:
    import random
    N = 2 * 10 ** 6 if full else 2 * 10 ** 5
    B = 1000
    om = omega_table(N + 2)
    lam = [0] + [(-1) ** om[n] for n in range(1, N + 2)]
    rng = random.Random(SEED)
    qs = [q for q in primes_upto(200) if q > 2]
    def chis(q):
        return [0] + [(1 if pow(n % q, (q - 1) // 2, q) == 1 else -1) if n % q else 0 for n in range(1, N + 1)]
    chi4 = [0] + [0 if n % 2 == 0 else (1 if n % 4 == 1 else -1) for n in range(1, N + 1)]
    chars = [chis(q) for q in qs] + [chi4]
    seqs = {
        "C1 lambda(n)": [0] + [lam[n] for n in range(1, N + 1)],
        "C4 lambda(k^2-1)": [0, 0] + [lam[k - 1] * lam[k + 1] for k in range(2, N + 1)],
        "random signs": [0] + [rng.choice((-1, 1)) for _ in range(N)],
    }
    out = {}
    for name, a in seqs.items():
        frac = 0
        maxes = []
        nb = 0
        for start in range(B, N - B, B):
            best = 0.0
            for c in chars:
                v = abs(sum(a[n] * c[n] for n in range(start, start + B))) / B
                if v > best:
                    best = v
            maxes.append(best)
            nb += 1
            frac += best > 0.5
        maxes.sort()
        out[name] = {"blocks": nb, "frac_max_corr_gt_0.5": frac / nb,
                     "median_max_corr": round(maxes[nb // 2], 4), "largest": round(maxes[-1], 4)}
    rf = out["random signs"]["frac_max_corr_gt_0.5"]
    se = math.sqrt(max(rf * (1 - rf), 1 / out["random signs"]["blocks"]) / out["random signs"]["blocks"])
    refuted = [k for k in ("C1 lambda(n)", "C4 lambda(k^2-1)") if out[k]["frac_max_corr_gt_0.5"] <= rf + 3 * se]
    return Verdict(REFUTED if len(refuted) == 2 else SUPPORTED,
                   f"N = {N}, B = {B}: median block-max correlation lambda {out['C1 lambda(n)']['median_max_corr']}, "
                   f"lambda(k^2-1) {out['C4 lambda(k^2-1)']['median_max_corr']}, random {out['random signs']['median_max_corr']}; "
                   f"largest {out['C1 lambda(n)']['largest']} / {out['C4 lambda(k^2-1)']['largest']} / "
                   f"{out['random signs']['largest']}; candidates refuted: {refuted}",
                   {"N": N, "B": B, "moduli": "odd primes <= 200 and 4", "rows": out},
                   "REFUTED here means: the J1' candidate (lambda locally character-like at block scale) is refuted at "
                   "this scale; it is the expected outcome (Matomaki-Radziwill-type cancellation of twisted sums in short "
                   "intervals; such theorems not read here). A finite computation cannot refute J1' in general.")


@claim("T15", "[number] Selmer moments are parity-blind in the alternating-matrix model (ROADMAP 2.26). For the uniform "
              "random alternating k x k matrix over F_q (q = 2, 3), s = dim ker: the moments E[q^{ms}], m = 0..5, of the "
              "k-even and k-odd laws converge to the same limit prod_{i=1}^m (1 + q^i), while E[(-1)^s] = (-1)^k exactly. "
              "Equivalently the limiting signed difference has generating function C (x; 1/q)_inf, zero at x = q^m. "
              "Exact rational arithmetic (MacWilliams' count of alternating matrices of given rank, checked against brute "
              "force for k <= 6, q = 2).",
       "Pre-registered error budget: the finite-k moments differ from the limit by at most q^{2m(m+1)} q^{-k} (the first "
       "omitted rank class); REFUTED if, for k = 60 and 61, any |E_k[q^{ms}] - prod(1 + q^i)| / prod(1+q^i) exceeds "
       "q^{2m(m+1) - k}, or if E[(-1)^s] != (-1)^k, or if the formula disagrees with brute force (exact).")
def t15(full: bool) -> Verdict:
    from fractions import Fraction
    from itertools import product as iproduct

    def law(k, q):
        tot = q ** (k * (k - 1) // 2)
        out = {}
        for r in range(k // 2 + 1):
            num = 1
            for i in range(2 * r):
                num *= q ** (k - i) - 1
            den = 1
            for i in range(1, r + 1):
                den *= q ** (2 * i) - 1
            out[k - 2 * r] = Fraction(num * q ** (r * (r - 1)), den * tot)
        return out

    def brute(k):
        pairs = [(i, j) for i in range(k) for j in range(i + 1, k)]
        d = {}
        for bits in iproduct((0, 1), repeat=len(pairs)):
            rows = [0] * k
            for b, (i, j) in zip(bits, pairs):
                if b:
                    rows[i] |= 1 << j
                    rows[j] |= 1 << i
            r, rs = 0, rows[:]
            for col in range(k):
                piv = next((i for i in range(r, k) if rs[i] >> col & 1), None)
                if piv is None:
                    continue
                rs[r], rs[piv] = rs[piv], rs[r]
                for i in range(k):
                    if i != r and rs[i] >> col & 1:
                        rs[i] ^= rs[r]
                r += 1
            d[k - r] = d.get(k - r, 0) + 1
        return {s: Fraction(c, 2 ** len(pairs)) for s, c in d.items()}

    bad = [k for k in range(1, 7) if law(k, 2) != brute(k)]
    rows, worst = {}, 0.0
    for q in (2, 3):
        for k in (60, 61):
            L = law(k, q)
            sign = sum(p * (-1) ** s for s, p in L.items())
            if sign != (-1) ** k:
                bad.append(("sign", q, k))
            for m in range(6):
                lim = 1
                for i in range(1, m + 1):
                    lim *= 1 + q ** i
                mom = sum(p * q ** (m * s) for s, p in L.items())
                rel = abs(float((mom - lim) / lim))
                budget = float(q) ** (2 * m * (m + 1) - k)
                rows[f"q={q},k={k},m={m}"] = {"moment": float(mom), "limit": lim, "rel_dev": rel, "budget": budget}
                worst = max(worst, rel / budget)
                if rel > budget:
                    bad.append((q, k, m))
    return Verdict(REFUTED if bad else SUPPORTED,
                   f"formula = brute force for k <= 6; for q = 2, 3 and k = 60, 61 all moments m <= 5 within budget "
                   f"(worst deviation/budget {worst:.2e}); E[(-1)^s] = (-1)^k exactly" if not bad else f"failures: {bad[:5]}",
                   {"rows": rows},
                   "A statement about a random-matrix MODEL of Selmer groups (Poonen-Rains; Heath-Brown, Swinnerton-Dyer, "
                   "Kane), not about any family of elliptic curves. Its content: a method that determines only moments of "
                   "Selmer sizes cannot determine the root-number (parity) distribution of a family.")
