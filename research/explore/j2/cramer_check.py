"""Control for the J2 residual spread: a Cramér-type random 'prime' set with the right local structure
(n coprime to 30 kept with probability ~ (30/phi(30)) / log n), pair counts across even h, same residual statistic
(with the empirical mean over h as reference, since the model's singular series differs from S(h) at p > 5)."""
import sys, math, random
sys.path.insert(0, 'research')
def run(x, H, seed):
    rng = random.Random(seed)
    bits = bytearray((x >> 3) + 1)
    for n in range(7, x + 1):
        if math.gcd(n, 30) == 1 and rng.random() < (30 / 8) / math.log(n):
            bits[n >> 3] |= 1 << (n & 7)
    P = int.from_bytes(bytes(bits), 'little')
    C = {h: (P & (P >> h)).bit_count() for h in range(2, H + 1, 2)}
    # local singular series of the model: only p = 2, 3, 5 matter
    def Sm(h):
        f = 1.0
        for p in (2, 3, 5):
            f *= (p / (p - 1)) ** 2 * ((p - 1 if h % p == 0 else p - 2) / p)
        return f
    ratio = [C[h] / Sm(h) for h in C]
    m = sum(ratio) / len(ratio)
    r = [v / m - 1 for v in ratio]
    std = math.sqrt(sum(v * v for v in r) / (len(r) - 1))
    pois = math.sqrt(sum(1 / C[h] for h in C) / len(C))
    return std, pois
for x in (10**6, 10**7):
    std, pois = run(x, 2000, 20261208)
    print(f"Cramér model x={x}: residual std {std:.5f}, Poisson std {pois:.5f}, ratio {std/pois:.3f}")
