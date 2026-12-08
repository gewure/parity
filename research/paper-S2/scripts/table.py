"""Generates data/table.tex for main.tex: the remainder of Theorem S2 (r = 2) at the test points, nothing fitted.
python3 research/paper-S2/scripts/table.py   (about 3 minutes; H up to 1e6)"""
import sys, math, os
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '..', '..'))
from lib.spectrum import (primes_upto, spectral_ss_range, shift_average_poles, shift_average_coefficients_all)
H = 10 ** 6
pr = primes_upto(10 ** 6); prc = primes_upto(10 ** 5)
Hs = [10 ** 4, 10 ** 5, 10 ** 6]
pts = [(0.5, 0.5, 3), (1.5, 1.5, 1), (1.2, 1.9, 1), (1.8, 1.8, 1), (2 ** 0.5, -(2 ** 0.5), 0)]
lines = []
def tex_sci(v):
    m, e = f"{v:.2e}".split("e")
    return f"{m}\\cdot 10^{{{int(e)}}}"
def tex_num(v, d):
    return f"{v:.{d}g}"

for z, w, J in pts:
    kap, c, rho = shift_average_coefficients_all(z, w, prc, riesz=2, J=J)
    S = spectral_ss_range(z, w, H, pr)
    s0 = s1 = s2 = 0j; vals = {}
    for h in range(1, H + 1):
        v = S[h]; s0 += v; s1 += h * v; s2 += h * h * v
        if h in Hs: vals[h] = s0 - 2 * s1 / h + s2 / (h * h) - h / 3
    cells = []
    for h in Hs:
        L = math.log(h)
        logs = sum(c[j] * L ** (kap - j) for j in range(J + 1))
        pole = shift_average_poles(z, w, h, pr, M=30, riesz=2)
        rem = (vals[h] - pole - logs).real
        cells.append(f"${tex_num(vals[h].real, 4)}$ & ${tex_sci(rem)}$")
    zs = r"\sqrt2" if abs(z - 2 ** 0.5) < 1e-9 else f"{z:g}"
    ws = r"-\sqrt2" if abs(w + 2 ** 0.5) < 1e-9 else f"{w:g}"
    lines.append(f"$({zs}, {ws})$ & ${kap.real:.3g}$ & {J} & " + " & ".join(cells) + r" \\")
os.makedirs(os.path.join(HERE, '..', 'data'), exist_ok=True)
with open(os.path.join(HERE, '..', 'data', 'table.tex'), 'w') as f:
    f.write("\n".join(lines) + "\n")
print("\n".join(lines))
