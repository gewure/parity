"""Lee-Yang portrait of the parity barrier (ROADMAP 2.27, idea LY). Exploration script: DATA, no verdicts.

Polynomials in a fugacity variable, coefficients counted exactly:
  gen_x(z)  = sum_{n<=x} z^{Omega(n)}                      (the primon gas cut at x)
  fake_x(z) = gen_x(z) + gen_x(-z)                          (Selberg's fake 1 + lambda; even: an Ising-type Z2 symmetry)
  P_x(w)    = sum_{p<=x} w^{Omega(p+2)}                      (shifted-prime slice; [w^1] = twin count)
  P_d(w)    = P_x(w) - d P_x(-w)                             (weights 1 + d lambda(p)lambda(p+2); d = -1 is the gap-2 fake)
Pre-registered expectations (written before the first run):
  (a) every zero of fake_x off the real axis is purely imaginary up to root-finder error (exact: fake(iy) = 2 Re gen(iy));
  (b) gen_x has no zero in the strip |Re z| < 0.25, 0.2 < |Im z| < 1.8 (Selberg-Delange main term dominates there);
  (c) P_x(w)/w has no zero in |Re w| < 0.25, |Im w| < 1.8 (heuristic joint law; NOT a theorem);
  (d) for -1 < d < 1 the zeros of P_d leave the imaginary axis, to Re w ~ log|d| / (2 log log x) + O(1/log log x).
Usage: python3 research/explore/ly/lee_yang.py [x]
"""
import cmath, math, sys, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..'))
from lib.spectrum import omega_table


def roots(c):
    """Zeros of sum c[k] z^k (c[-1] != 0) by Aberth-Ehrlich, double precision, then Newton polish."""
    while c and c[-1] == 0:
        c = c[:-1]
    n = len(c) - 1
    a = [ck / c[-1] for ck in c]
    R = max(1.0, max(abs(x) for x in a[:-1])) ** (1 / 1)
    rad = 1 + max(abs(x) for x in a[:-1]) ** (1 / n) if n else 0
    zs = [rad * 0.5 * cmath.exp(2j * math.pi * (k + 0.25) / n) for k in range(n)]
    def pv(z):
        p, d = 0j, 0j
        for ck in reversed(a):
            d = d * z + p
            p = p * z + ck
        return p, d
    for _ in range(500):
        mx = 0
        new = []
        for i, z in enumerate(zs):
            p, d = pv(z)
            if p == 0:
                new.append(z); continue
            ratio = p / d if d != 0 else 1e-3
            s = sum(1 / (z - w) for j, w in enumerate(zs) if j != i)
            step = ratio / (1 - ratio * s)
            new.append(z - step)
            mx = max(mx, abs(step) / max(1, abs(z)))
        zs = new
        if mx < 1e-15:
            break
    return sorted(zs, key=lambda z: (abs(z), z.imag))


def main(x):
    om = omega_table(x + 2)
    K = max(om) + 1
    gen = [0] * K
    for n in range(1, x + 1):
        gen[om[n]] += 1
    P = [0] * K
    for p in range(2, x + 1):
        if om[p] == 1:
            P[om[p + 2]] += 1
    fake = [gen[k] * (2 if k % 2 == 0 else 0) for k in range(K)]
    L = math.log(math.log(x))
    out = [f"x = {x}, log log x = {L:.4f}, twins N_1 = {P[1]}, N_2 = {P[2]}, pi(x) = {gen[1]}"]
    def report(name, c, strip):
        zs = roots(c)
        out.append(f"\n{name}: degree {len(c) - 1}, zeros (sorted by modulus):")
        for z in zs:
            out.append(f"   {z.real:+.6f} {z.imag:+.6f}i   |z| = {abs(z):.4f}")
        if strip:
            a, lo, hi = strip
            ins = [z for z in zs if abs(z.real) < a and lo < abs(z.imag) < hi]
            out.append(f"   zeros in |Re| < {a}, {lo} < |Im| < {hi}: {len(ins)}")
        return zs
    report("gen_x(z)", gen, (0.25, 0.2, 1.8))
    zf = report("fake_x(z) = gen(z) + gen(-z)", fake, (0.25, 0.0, 1.8))
    offaxis = [z for z in zf if abs(z.imag) > 1e-9 and abs(z.real) > 1e-6 * abs(z)]
    out.append(f"   non-real zeros of the fake with |Re| > 1e-6|z|: {len(offaxis)} (expectation (a): those must come in quartets off both axes or not exist in the strip)")
    # sign changes of Re gen(iy) on (0, Y)
    def gv(z):
        return sum(ck * z ** k for k, ck in enumerate(gen))
    Y, N = 1.8, 3600
    sc = sum(1 for i in range(N) if (gv(1j * Y * i / N).real > 0) != (gv(1j * Y * (i + 1) / N).real > 0))
    out.append(f"   sign changes of Re gen(iy), 0 < y < {Y}: {sc};  (2Y/pi) log log x / 2 per half-axis = {Y * L / math.pi:.2f}")
    report("P_x(w)/w (shifted-prime slice)", P[1:], (0.25, 0.0, 1.8))
    for d in (-1.0, -0.9, -0.5, 0.0, 0.5):
        c = [P[k] * (1 - d * (-1) ** k) for k in range(K)]
        while c and c[0] == 0:
            c = c[1:]
        zs = roots(c)
        near = sorted((z for z in zs if abs(z.imag) < 1.8 and abs(z) < 2), key=lambda z: abs(z.real))
        pred = math.log(abs(d)) / (2 * L) if d not in (0.0, -1.0) else float('nan')
        out.append(f"\nP_d, d = {d:+.1f} (twins weighted 1+d): zeros with |Im| < 1.8, |w| < 2, nearest the imaginary axis first; "
                   f"log|d|/(2 log log x) = {pred:+.3f}")
        for z in near[:6]:
            out.append(f"   {z.real:+.6f} {z.imag:+.6f}i")
    return "\n".join(out)


if __name__ == "__main__":
    x = int(float(sys.argv[1])) if len(sys.argv) > 1 else 10 ** 6
    print(main(x))
