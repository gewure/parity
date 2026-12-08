"""Stronger control: random set sieved by all primes <= y (Granville-type model): n with no prime factor <= y,
kept with probability prod_{p<=y}(1 - 1/p)^{-1} / log n; pair counts across even h, residual against the model's
own exact local singular series (product over p <= y)."""
import sys, math, random
sys.path.insert(0, 'research')
from lib.spectrum import primes_upto
def run(x, H, y, seed):
    rng = random.Random(seed)
    ps = primes_upto(y)
    alive = bytearray([1]) * (x + 1)
    alive[0] = alive[1] = 0
    for p in ps:
        alive[p::p] = bytearray(len(range(p, x + 1, p)))
    boost = 1.0
    for p in ps: boost /= (1 - 1 / p)
    bits = bytearray((x >> 3) + 1)
    for n in range(y + 1, x + 1):
        if alive[n] and rng.random() < boost / math.log(n):
            bits[n >> 3] |= 1 << (n & 7)
    P = int.from_bytes(bytes(bits), 'little')
    def Sm(h):
        f = 1.0
        for p in ps:
            f *= (p / (p - 1)) ** 2 * ((p - 1 if h % p == 0 else p - 2) / p)
        return f
    C = {h: (P & (P >> h)).bit_count() for h in range(2, H + 1, 2)}
    ratio = [C[h] / Sm(h) for h in C]
    m = sum(ratio) / len(ratio)
    r = [v / m - 1 for v in ratio]
    std = math.sqrt(sum(v * v for v in r) / (len(r) - 1))
    pois = math.sqrt(sum(1 / C[h] for h in C) / len(C))
    return std, pois
for y in (5, 100, 1000):
    std, pois = run(10**7, 2000, y, 20261208)
    print(f"sieved model x=1e7, y={y}: residual std {std:.5f}, Poisson std {pois:.5f}, ratio {std/pois:.3f}")
