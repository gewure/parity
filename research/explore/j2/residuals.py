"""J2 exploration: residuals of prime-pair counts against Hardy–Littlewood, as a family in the shift h.
r(h) = C(h) / (S(h) * Li2(x - h)) - 1,  C(h) = #{p <= x - h : p, p + h prime},  h even <= H.
DATA only. python3 research/explore/j2/residuals.py [x] [H]"""
import sys, math
sys.path.insert(0, 'research'); sys.path.insert(0, '.')
from lib.spectrum import primes_upto, twin_constant_closed

def li2(y):
    # integral_2^y dt / log^2 t, Simpson on a log grid
    a, b, N = math.log(2), math.log(y), 20000
    hh = (b - a) / N
    return sum((1 if i in (0, N) else 4 if i % 2 else 2) * math.exp(a + i * hh) / (a + i * hh) ** 2
               for i in range(N + 1)) * hh / 3

def main(x=10**7, H=2000):
    pr = primes_upto(x)
    P = 0
    bits = bytearray((x >> 3) + 1)
    for p in pr:
        bits[p >> 3] |= 1 << (p & 7)
    P = int.from_bytes(bytes(bits), 'little')
    prs = primes_upto(10**5)
    L = {}
    rows = []
    for h in range(2, H + 1, 2):
        C = (P & (P >> h)).bit_count()          # p and p + h both prime, p + h <= x
        S = twin_constant_closed(h, prs)
        if h not in L:
            L[h] = li2(x - h)
        E = S * L[h]
        rows.append((h, C, E, C / E - 1, math.sqrt(C) / E))
    return rows

if __name__ == '__main__':
    x = int(sys.argv[1]) if len(sys.argv) > 1 else 10**7
    H = int(sys.argv[2]) if len(sys.argv) > 2 else 2000
    rows = main(x, H)
    r = [t[3] for t in rows]; noise = [t[4] for t in rows]
    n = len(r); mean = sum(r) / n
    var = sum((v - mean) ** 2 for v in r) / (n - 1)
    pois = sum(s * s for s in noise) / n
    def corr(a, b):
        ma, mb = sum(a) / len(a), sum(b) / len(b)
        sa = math.sqrt(sum((u - ma) ** 2 for u in a)); sb = math.sqrt(sum((u - mb) ** 2 for u in b))
        return sum((u - ma) * (v - mb) for u, v in zip(a, b)) / (sa * sb)
    hs = [t[0] for t in rows]
    om = [sum(1 for p in primes_upto(h) if h % p == 0) for h in hs]
    resid = [v - mean for v in r]
    print(f"x={x} H={H}: {n} even shifts; mean residual {mean:+.5f}; std {math.sqrt(var):.5f}; "
          f"Poisson-noise std {math.sqrt(pois):.5f}; ratio {math.sqrt(var / pois):.3f}")
    print(f"corr(residual, log h) {corr(resid, [math.log(h) for h in hs]):+.3f}; corr(residual, omega(h)) {corr(resid, om):+.3f}; "
          f"lag-1 autocorr {corr(resid[:-1], resid[1:]):+.3f}; corr with h mod 3 == 0 {corr(resid, [1 if h % 3 == 0 else 0 for h in hs]):+.3f}")
    print("first rows (h, count, expected, residual):", [(t[0], t[1], round(t[2]), round(t[3], 4)) for t in rows[:5]])
