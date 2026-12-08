"""Parity versus trinity (ROADMAP 2.29). DATA, no verdict.

Two non-negative weights that vanish on every prime and have mean ~ 1:
  parity fake  f2(n) = 1 + lambda(n)                          (Selberg)
  trinity fake f3(n) = 1 - cos(2 pi (Omega(n) - 1) / 3)        (zero when Omega = 1 mod 3; mean 1 + O((log x)^{-3/2}))
Type I data: R_f(d) = sum_{n <= x, d | n} f(n) - x/d. A sieve cannot tell f from 1 if sum_{d <= D} |R_f(d)| is small
compared with the prime count pi(x) ~ x/log x (in fact sieve axioms ask for any power of log x saving).
Prediction (before the run): f2's deviations are O(x exp(-c sqrt(log x))) (PNT for lambda in progressions), f3's are
of size x (log x)^{-3/2} |H(omega)/Gamma(omega)| per unit of 1/d, i.e. visible.
"""
import cmath, math, sys, os
sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', '..'))
from lib.spectrum import omega_table

x = int(float(sys.argv[1])) if len(sys.argv) > 1 else 10 ** 7
om = omega_table(x)
c3 = [1 - math.cos(2 * math.pi * (k - 1) / 3) for k in range(64)]
f2 = [0.0] + [1.0 + (-1) ** om[n] for n in range(1, x + 1)]
f3 = [0.0] + [c3[om[n]] for n in range(1, x + 1)]
pi_x = sum(1 for n in range(2, x + 1) if om[n] == 1)
w = cmath.exp(2j * math.pi / 3)
S3 = sum(w ** om[n] for n in range(1, x + 1))
L = math.log(x)
print(f"x = {x}, pi(x) = {pi_x}, x/log x = {x / L:.0f}")
print(f"sum lambda(n) = {sum((-1) ** om[n] for n in range(1, x + 1))};  |sum omega^Omega(n)| = {abs(S3):.0f}; x (log x)^(-3/2) = {x * L ** -1.5:.0f}")
for D in (10, 100, 1000):
    t2 = sum(abs(sum(f2[d::d]) - x / d) for d in range(1, D + 1))
    t3 = sum(abs(sum(f3[d::d]) - x / d) for d in range(1, D + 1))
    print(f"D = {D:5d}: sum_d |R(d)|  parity fake {t2:12.0f}   trinity fake {t3:12.0f}   (pi(x) = {pi_x})")
