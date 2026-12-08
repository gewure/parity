"""Exact and numerical machinery for the prime-factor spectrum Ω(n), Ω(n+h).

Standard library only. Everything a number in a document depends on lives here and has a unit test
in `research/tests/test_lib.py`.

Conventions (match `research/lean/Parity/Parity/Spectrum.lean`):
  Ω(n)   number of prime factors with multiplicity; Ω(1) = 0.
  λ(n)   (-1)^Ω(n).
  gen(z) = Σ_{1≤n≤N} z^Ω(n);   jointGen(z, w; h) = Σ_{1≤n≤N} z^Ω(n) w^Ω(n+h).
"""

from __future__ import annotations

import cmath
import math
from fractions import Fraction


# ---------------------------------------------------------------- Ω by sieve, and by trial division

def omega_table(M: int) -> list[int]:
    """Ω(n) for 0 ≤ n ≤ M (entry 0 is 0 by convention), via a smallest-prime-factor sieve."""
    spf = list(range(M + 1))
    r = int(M ** 0.5)
    for p in range(2, r + 1):
        if spf[p] == p:
            for m in range(p * p, M + 1, p):
                if spf[m] == m:
                    spf[m] = p
    om = [0] * (M + 1)
    for n in range(2, M + 1):
        om[n] = om[n // spf[n]] + 1
    return om


def omega_trial(n: int) -> int:
    """Ω(n) by trial division. Independent of `omega_table`; used by the harness claim T0."""
    if n < 1:
        raise ValueError("n >= 1")
    k, d = 0, 2
    while d * d <= n:
        while n % d == 0:
            n //= d
            k += 1
        d += 1
    return k + (1 if n > 1 else 0)


def primes_upto(P: int) -> list[int]:
    if P < 2:
        return []
    s = bytearray([1]) * (P + 1)
    s[0] = s[1] = 0
    for p in range(2, int(P ** 0.5) + 1):
        if s[p]:
            s[p * p::p] = bytearray(len(range(p * p, P + 1, p)))
    return [i for i in range(P + 1) if s[i]]


def is_prime(n: int) -> bool:
    """Deterministic Miller–Rabin for n < 3.3·10^24."""
    if n < 2:
        return False
    small = (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37)
    for p in small:
        if n % p == 0:
            return n == p
    d, s = n - 1, 0
    while d % 2 == 0:
        d //= 2
        s += 1
    for a in small:
        x = pow(a, d, n)
        if x in (1, n - 1):
            continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1:
                break
        else:
            return False
    return True


# ---------------------------------------------------------------- spectra (count tables)

def joint_table(N: int, h: int = 2, om: list[int] | None = None) -> dict[tuple[int, int], int]:
    """T[(a, b)] = #{1 ≤ n ≤ N : Ω(n) = a, Ω(n+h) = b}."""
    om = om if om is not None else omega_table(N + h)
    T: dict[tuple[int, int], int] = {}
    for n in range(1, N + 1):
        key = (om[n], om[n + h])
        T[key] = T.get(key, 0) + 1
    return T


def single_table(N: int, om: list[int] | None = None) -> dict[int, int]:
    """T[a] = #{1 ≤ n ≤ N : Ω(n) = a}."""
    om = om if om is not None else omega_table(N)
    T: dict[int, int] = {}
    for n in range(1, N + 1):
        T[om[n]] = T.get(om[n], 0) + 1
    return T


def eval_single(T: dict[int, int], z: complex) -> complex:
    return sum(c * z ** a for a, c in T.items())


def eval_joint(T: dict[tuple[int, int], int], z: complex, w: complex) -> complex:
    return sum(c * z ** a * w ** b for (a, b), c in T.items())


# ---------------------------------------------------------------- complex Gamma (Lanczos, g = 7)

_LANCZOS = [0.99999999999980993, 676.5203681218851, -1259.1392167224028, 771.32342877765313,
            -176.61502916214059, 12.507343278686905, -0.13857109526572012,
            9.9843695780195716e-6, 1.5056327351493116e-7]


def cgamma(z: complex) -> complex:
    """Γ(z) for complex z (Lanczos, about 15 digits; reflection for Re z < 1/2).
    Raises at the poles 0, -1, -2, …; use `rgamma` for 1/Γ, which is entire."""
    z = complex(z)
    if z.real < 0.5:
        return math.pi / (cmath.sin(math.pi * z) * cgamma(1 - z))
    z -= 1
    x = _LANCZOS[0]
    for i in range(1, 9):
        x += _LANCZOS[i] / (z + i)
    t = z + 7.5
    return math.sqrt(2 * math.pi) * t ** (z + 0.5) * cmath.exp(-t) * x


def rgamma(z: complex) -> complex:
    """1/Γ(z), entire; exactly 0 at z = 0, -1, -2, …"""
    z = complex(z)
    if z.imag == 0 and z.real <= 0 and z.real == int(z.real):
        return 0j
    return 1 / cgamma(z)


# ---------------------------------------------------------------- Selberg–Delange constant

def sd_euler(z: complex, primes: list[int]) -> tuple[complex, float]:
    """∏_{p ∈ primes} (1 - 1/p)^z (1 - z/p)^{-1}, and a bound for the log of the omitted tail.

    log of the factor = z log(1-1/p) - log(1-z/p) = Σ_{k≥2} (z^k - z)/(k p^k), so for |z| ≤ r < 2
    and p > P ≥ 3 its modulus is at most (r + r²)/(p(p - r)) ≤ (r + r²)/((p-1)(p-2)) and the tail
    over p > P is at most (r + r²)/(P - 2)."""
    s = 0j
    for p in primes:
        s += z * math.log1p(-1 / p) - cmath.log(1 - z / p)
    r = abs(z)
    P = primes[-1]
    return cmath.exp(s), (r + r * r) / (P - 2)


def sd_const(z: complex, primes: list[int]) -> complex:
    """The Selberg–Delange constant H(z)/Γ(z) for Σ z^Ω(n), truncated at primes[-1]."""
    return sd_euler(z, primes)[0] * rgamma(z)


# ---------------------------------------------------------------- local factors of the pair

def vp(n: int, p: int) -> int:
    if n == 0:
        raise ValueError("v_p(0)")
    k = 0
    while n % p == 0:
        n //= p
        k += 1
    return k


def local_single(z: complex, p: int) -> complex:
    """E_p(z) = mean of z^{v_p(n)} = (1 - 1/p)/(1 - z/p)."""
    return (1 - 1 / p) / (1 - z / p)


def local_pair_closed(z: complex, w: complex, p: int, h: int) -> complex:
    """E_p(z, w; h) = mean over n of z^{v_p(n)} w^{v_p(n+h)}, closed form (route 2).

    With q = 1/p and k = v_p(h):
      (1-q) [ Σ_{a<k} (qzw)^a + (qzw)^k ((p-2)/(p-1) + (1-q)/(p-1) · w/(1 - w/p))
              + w^k (qz)^{k+1}/(1 - qz) ].
    Derivation in `research/ROADMAP.md` §3.2."""
    q = 1 / p
    k = vp(h, p)
    s = sum((q * z * w) ** a for a in range(k))
    s += (q * z * w) ** k * ((p - 2) / (p - 1) + (1 - q) / (p - 1) * w / (1 - w / p))
    s += w ** k * (q * z) ** (k + 1) / (1 - q * z)
    return (1 - q) * s


def local_pair_enum(z: complex, w: complex, p: int, h: int, K: int) -> tuple[complex, float]:
    """E_p(z, w; h) by enumerating n mod p^K (route 1), with valuations capped at K.

    Error budget, for |z|, |w| ≤ 1: the capped valuations differ from the true ones only on the
    residue classes n ≡ 0 or n ≡ -h (mod p^K), of total density ≤ 2 p^{-K}; there the weight changes
    by at most 2. So |error| ≤ 4 p^{-K}."""
    if abs(z) > 1 or abs(w) > 1:
        raise ValueError("the error budget is derived for |z|, |w| <= 1 only")
    m = p ** K
    tot = 0j
    for n in range(m):
        a = K if n == 0 else min(vp(n, p), K)
        nh = (n + h) % m
        b = K if nh == 0 else min(vp(nh, p), K)
        tot += z ** a * w ** b
    return tot / m, 4 * p ** (-K)


def spectral_singular_series(z: complex, w: complex, h: int, primes: list[int]) -> complex:
    """𝔖(z, w; h) = ∏_p E_p(z, w; h) / (E_p(z) E_p(w)), truncated at primes[-1].
    For p ∤ h the factor is 1 + O(|z w|/p²), so the product converges absolutely for fixed z, w."""
    s = 0j
    for p in primes:
        f = local_pair_closed(z, w, p, h) / (local_single(z, p) * local_single(w, p))
        if f == 0:
            return 0j          # e.g. (0, 0; h) for odd h: one of n, n+h is always even
        s += cmath.log(f)
    return cmath.exp(s)


def twin_constant_closed(h: int, primes: list[int]) -> float:
    """Hardy–Littlewood singular series for (n, n+h), h even, from the classical closed form
    2 ∏_{p>2} (1 - 1/(p-1)²) ∏_{p | h, p > 2} (p-1)/(p-2) (route 2 for 𝔖(0, 0; h))."""
    if h % 2:
        return 0.0
    s = 0.0
    for p in primes:
        if p == 2:
            continue
        s += math.log1p(-1 / (p - 1) ** 2)
        if h % p == 0:
            s += math.log((p - 1) / (p - 2))
    return 2 * math.exp(s)


def exact_local_pair(p: int, h: int, a: int, b: int, K: int) -> Fraction:
    """Density of {n : v_p(n) = a, v_p(n+h) = b}, exactly, by counting n mod p^K (K > max(a, b))."""
    if K <= max(a, b):
        raise ValueError("K must exceed a and b")
    m = p ** K
    c = 0
    for n in range(m):
        va = K if n == 0 else vp(n, p)
        nh = (n + h) % m
        vb = K if nh == 0 else vp(nh, p)
        c += (va == a and vb == b)
    return Fraction(c, m)


# ---------------------------------------------------------------- averages over the shift h

def spf_table(H: int) -> list[int]:
    spf = list(range(H + 1))
    for p in range(2, int(H ** 0.5) + 1):
        if spf[p] == p:
            for m in range(p * p, H + 1, p):
                if spf[m] == m:
                    spf[m] = p
    return spf


def local_ratio(z: complex, w: complex, p: int, k: int) -> complex:
    """f_p(k) = E_p(z, w; h)/(E_p(z)E_p(w)) for v_p(h) = k (k = 0: p ∤ h)."""
    return local_pair_closed(z, w, p, p ** k) / (local_single(z, p) * local_single(w, p))


def ratio_tail(z: complex, w: complex, P: int) -> complex:
    """Analytic completion of Σ_{p > P} log f_p(0) (RULES R23).

    For p ∤ h, f_p(0) = 1 + c₂/p² + O(1/p³) with c₂ = c₂(z, w), read off exactly from the closed form at
    two large primes by Richardson extrapolation; Σ_{p > P} 1/p² exactly, from the prime zeta function
    (`prime_zeta_tail`; before 8 Dec the PNT approximation 1/(P log P), 6.4% too large at 10⁶: ERRATA B23). Without this term the Cesàro mean of 𝔖 over h ≤ H is biased by about
    (H/2)·c₂/(P log P), which is visible at H = P = 10⁶ (KNOWLEDGE F5)."""
    q1, q2 = 10 ** 6 + 3, 2 * 10 ** 6 + 3          # primes
    e1 = (local_ratio(z, w, q1, 0) - 1) * q1 * q1
    e2 = (local_ratio(z, w, q2, 0) - 1) * q2 * q2
    c2 = 2 * e2 - e1                                 # removes the O(1/p) correction to p²(f_p - 1)
    return c2 * prime_zeta_tail(2.0, P)


def prime_zeta(s: float) -> float:
    """P(s) = Σ_p p^{-s} = Σ_{k≥1} μ(k)/k · log ζ(ks), real s > 1 (Möbius inversion of log ζ = Σ_k P(ks)/k).
    Terms with 2^{-ks} below 1e-18 are dropped."""
    def mu(k: int) -> int:
        r, m, d = 1, k, 2
        while d * d <= m:
            if m % d == 0:
                m //= d
                if m % d == 0:
                    return 0
                r = -r
            d += 1
        return -r if m > 1 else r
    K = int(60 / s) + 2
    return sum(mu(k) / k * math.log(zeta_em(k * s).real) for k in range(1, K + 1) if mu(k))


_PZ_CACHE: dict[tuple[float, int], float] = {}


def prime_zeta_tail(s: float, P: int) -> float:
    """Σ_{p > P} p^{-s} = P(s) - Σ_{p ≤ P} p^{-s}. Replaces the PNT approximation 1/(P log P) used for s = 2 before
    8 Dec (6.4% too large at P = 10⁶; sixth reading of paper-S2, finding S1; ERRATA B23)."""
    key = (s, P)
    if key not in _PZ_CACHE:
        _PZ_CACHE[key] = prime_zeta(s) - math.fsum(q ** (-s) for q in primes_upto(P))
    return _PZ_CACHE[key]


def spectral_ss_range(z: complex, w: complex, H: int, primes: list[int]) -> list[complex]:
    """[𝔖(z, w; h) for h = 1..H] (index 0 unused), with the product over p ∤ h truncated at primes[-1].

    𝔖(h) = A · f_2(v_2(h)) · ∏_{p | h, p > 2} f_p(v_p(h))/f_p(0),   A = ∏_{p > 2} f_p(0).
    (p = 2 is kept separate because f_2(0) can vanish, e.g. at z = w = 0.)"""
    A = cmath.exp(sum(cmath.log(local_ratio(z, w, p, 0)) for p in primes if p > 2)
                  + ratio_tail(z, w, primes[-1]))
    spf = spf_table(H)
    cache: dict[tuple[int, int], complex] = {}
    out = [0j] * (H + 1)
    for h in range(1, H + 1):
        m, v = h, 0
        while m % 2 == 0:
            m //= 2
            v += 1
        val = A * local_ratio(z, w, 2, v)
        while m > 1:
            p, k = spf[m], 0
            while m % p == 0:
                m //= p
                k += 1
            if (p, k) not in cache:
                cache[(p, k)] = local_ratio(z, w, p, k) / local_ratio(z, w, p, 0)
            val *= cache[(p, k)]
        out[h] = val
    return out


def shift_average_constant(z: complex, w: complex, primes: list[int]) -> tuple[complex, complex]:
    """(κ, E(0)) of the conjectured second-order term of Σ_{h≤H}(1 - h/H) 𝔖(z, w; h):
    κ = (1-z)(1-w),  E(0) = ∏_p (1-1/p)^{κ-1} (1-z/p)(1-w/p)/(1-zw/p).
    The factor is 1 + O(1/p²), so the product converges absolutely. Derivation: ROADMAP §2.7."""
    kap = (1 - z) * (1 - w)
    s = 0j
    for p in primes:
        s += (kap - 1) * math.log1p(-1 / p) + cmath.log((1 - z / p) * (1 - w / p) / (1 - z * w / p))
    return kap, cmath.exp(s)


def shift_average_b(z: complex, w: complex, primes: list[int], kmax: int = 60) -> tuple[complex, complex, complex]:
    """(a, b, E'(0)/E(0)) of the predicted expansion
        Σ_{h≤H}(1 - h/H) 𝔖(z, w; h) = H/2 + a (log H)^κ + b (log H)^{κ-1} + O((log H)^{κ-2}),
    a = Φ(0)/Γ(κ+1), b = Φ'(0)/Γ(κ), Φ(s) = ζ(s) (s ζ(s+1))^κ E(s)/(s+1), so
    b = -(E(0)/(2Γ(κ))) [log 2π + κγ - 1 + E'(0)/E(0)]   (ROADMAP §2.7).
    E'(0)/E(0) = Σ_p log p [ κ/(p-1) - Σ_{k≥0} (f_∞ - f_k)/f_∞ ],  f_k = f_p(k), f_∞ = lim f_p(k);
    each term is O(log p / p²). 1/Γ(κ) is taken as 0 at κ = 0, -1, … (rgamma)."""
    kap, E0 = shift_average_constant(z, w, primes)
    dlog = 0j
    for p in primes:
        finf = (1 - z / p) * (1 - w / p) / ((1 - 1 / p) * (1 - z * w / p))
        s = 0j
        for k in range(kmax):
            d = finf - local_ratio(z, w, p, k)
            s += d
            if k > 0 and abs(d) < 1e-18:
                break
        dlog += math.log(p) * (kap / (p - 1) - s / finf)
    euler_gamma = 0.5772156649015329
    a = -E0 * rgamma(1 + kap) / 2
    b = -E0 * rgamma(kap) / 2 * (math.log(2 * math.pi) + kap * euler_gamma - 1 + dlog)
    return a, b, dlog


# ---------------------------------------------------------------- the complete h-average (ROADMAP §2.7, B9)

_B2K = [1 / 6, -1 / 30, 1 / 42, -1 / 30, 5 / 66, -691 / 2730, 7 / 6, -3617 / 510, 43867 / 798, -174611 / 330]


def zeta_em(s: complex) -> complex:
    """ζ(s) by Euler–Maclaurin (s ≠ 1), N chosen ≥ |Im s| + 60; accurate to ~1e-12 for |s| up to a few hundred.
    Tested against ζ(2) = π²/6, ζ(4) = π⁴/90, ζ(0) = -1/2, ζ(-1) = -1/12."""
    s = complex(s)
    N = max(60, int(abs(s.imag)) + 60)
    t = sum(n ** (-s) for n in range(1, N)) + N ** (1 - s) / (s - 1) + N ** (-s) / 2
    poch = s
    for k in range(1, 11):
        t += _B2K[k - 1] / math.factorial(2 * k) * poch * N ** (-s - 2 * k + 1)
        poch *= (s + 2 * k - 1) * (s + 2 * k)
    return t


def local_alphas(z: complex, w: complex, p: int) -> tuple[complex, complex]:
    """f_p(k) = α₀ + α₁ (zw/p)^k for every k ≥ 0 (exact, from the closed form of E_p)."""
    q = 1 / p
    beta = (p - 2) / (p - 1) + (1 - q) / (p - 1) * w / (1 - w / p)
    den = local_single(z, p) * local_single(w, p)
    a0 = (1 - q) / (1 - q * z * w) / den
    a1 = (1 - q) * (beta - 1 / (1 - q * z * w) + q * z / (1 - q * z)) / den
    return a0, a1


def shift_average_coefficients(z: complex, w: complex, primes: list[int], riesz: int = 1) -> tuple[complex, complex]:
    """(a, b) of the (log H)^κ and (log H)^{κ-1} terms of Σ_{h≤H} (1 - h/H)^r 𝔖(z, w; h), r = riesz ∈ {1, 2},
    with E(0) and E'(0)/E(0) from the closed forms (analytic continuation; valid for all |z|, |w| < 2 except
    zw ∈ {2, 3}). Kernel K(s) = r!/((s+1)…(s+r)), K'(0)/K(0) = -1 (r = 1), -3/2 (r = 2)."""
    kap = (1 - z) * (1 - w)
    lE = 0j
    dl = 0j
    for p in primes:
        a0, a1 = local_alphas(z, w, p)
        lE += cmath.log(a0 * (1 - 1 / p) ** kap)
        dl += math.log(p) * (kap / (p - 1) + a1 / (a0 * (1 - z * w / p)))
    E0 = cmath.exp(lE)
    kprime = {1: -1.0, 2: -1.5}[riesz]
    a = -E0 * rgamma(1 + kap) / 2
    b = -E0 * rgamma(kap) / 2 * (math.log(2 * math.pi) + kap * 0.5772156649015329 + kprime + dl)
    return a, b


def shift_average_poles(z: complex, w: complex, H: float, primes: list[int], M: int = 10,
                        riesz: int = 1) -> complex:
    """The p-adic terms of Σ_{h≤H}(1 - h/H)^r 𝔖(z, w; h): for each prime p ≤ |zw| with zw ≠ p, the poles of
    F_p(s) = α₀/(1 - p^{-s}) + α₁/(1 - (zw/p) p^{-s}) at s_m = log_p(zw) - 1 + 2πi m/log p, |m| ≤ M, with residue
    α₁/log p times D without its p-factor, D^{(p)}(s) = ζ(s)(1 - p^{-s}) ζ(s+1)^κ (1 - p^{-1-s})^κ E^{(p)}(s)."""
    kap = (1 - z) * (1 - w)
    kern = (lambda s: 1 / (s * (s + 1))) if riesz == 1 else (lambda s: 2 / (s * (s + 1) * (s + 2)))
    tot = 0j
    for p in (2, 3):
        # poles with Re s_m >= 0: |zw| >= p; zw = p itself (double pole at s = 0) is excluded by hypothesis.
        # (First version used |zw| > p and missed the poles on Re s = 0 when |zw| = p, zw != p: ERRATA B12.)
        if abs(z * w) < p or abs(z * w - p) < 1e-12:
            continue
        a0, a1 = local_alphas(z, w, p)
        for m in range(-M, M + 1):
            s = cmath.log(z * w) / math.log(p) - 1 + 2j * math.pi * m / math.log(p)
            le = 0j
            for q_ in primes:
                if q_ == p:
                    continue
                b0, b1 = local_alphas(z, w, q_)
                le += cmath.log((b0 + b1 * (1 - q_ ** (-s)) / (1 - z * w / q_ * q_ ** (-s)))
                                * (1 - q_ ** (-1 - s)) ** kap)
            Dp = (zeta_em(s) * (1 - p ** (-s)) * cmath.exp(kap * cmath.log(zeta_em(s + 1)))
                  * (1 - p ** (-1 - s)) ** kap * cmath.exp(le))
            tot += a1 / math.log(p) * Dp * H ** s * kern(s)
    return tot


def shift_average_coefficients_all(z: complex, w: complex, primes: list[int], riesz: int = 2, J: int = 3,
                                   K: int = 64) -> tuple[complex, list[complex], float]:
    """(κ, [c_{r,0}, …, c_{r,J}], ρ): all coefficients of the log expansion, c_{r,j} = a_j / Γ(κ + 1 - j), a_j the Taylor
    coefficients at 0 of Φ_r(s) = ζ(s) (s ζ(s+1))^κ E(s) · s K_r(s), computed by a Cauchy integral on |s| = ρ, ρ below
    half the distance to the nearest small-prime pole of E (ROADMAP §2.7; third reading, 8 Dec). The expansion is
    asymptotic, not convergent: when a pole of E is close to 0 the coefficients grow quickly; truncate early.
    Checked: c_0, c_1 agree with `shift_average_coefficients` to 6 digits."""
    kap = (1 - z) * (1 - w)
    dists = [abs(cmath.log(z * w) / math.log(p) - 1) for p in (2, 3, 5, 7, 11, 13)]
    rho = min(0.25, 0.5 * min(dists))

    def E_of_s(s):
        t = 0j
        for p in primes:
            a0, a1 = local_alphas(z, w, p)
            X = p ** (-s)
            t += cmath.log((a0 + a1 * (1 - X) / (1 - z * w / p * X)) * (1 - X / p) ** kap)
        return cmath.exp(t)

    def Phi(s):
        sK = 1 / (s + 1) if riesz == 1 else 2 / ((s + 1) * (s + 2))
        return zeta_em(s) * cmath.exp(kap * cmath.log(s * zeta_em(s + 1))) * E_of_s(s) * sK

    vals = [Phi(rho * cmath.exp(2j * math.pi * k / K)) for k in range(K)]
    a = [sum(vals[k] * cmath.exp(-2j * math.pi * k * j / K) for k in range(K)) / K / rho ** j for j in range(J + 1)]
    return kap, [a[j] * rgamma(kap + 1 - j) for j in range(J + 1)], rho
