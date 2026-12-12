"""Levels in Sawin--Shusterman's twin-prime proof (SS22, (6.27), Cor 5.3, Cor 6.1 with n = 1).

omega = (103 - sqrt(30803/3))/64 is SS22's (6.27). The prime level of Cor 5.3 is 1/(2-omega); the level of the
twisted sum Lambda(a+gN)mu(g) of Cor 6.1 (n = 1, alpha = 1-omega) is (1-omega)/(2-omega). Two routes: float and
exact sympy. Used in paper-map/main.tex, Sec. "Function fields". Literature round A32 records the reading.
"""
import math
import sympy as sp

w = (103 - math.sqrt(30803 / 3)) / 64
W = (103 - sp.sqrt(sp.Rational(30803, 3))) / 64
for name, f in [("omega", lambda x: x), ("prime level 1/(2-w)", lambda x: 1 / (2 - x)),
                ("twisted level (1-w)/(2-w)", lambda x: (1 - x) / (2 - x))]:
    a, b = f(w), sp.N(f(W), 30)
    assert abs(a - float(b)) < 1e-12
    print(f"{name:28s} {a:.6f}   (sympy {b:.12f})")
print("sum of levels:", sp.simplify(1 / (2 - W) + (1 - W) / (2 - W)))
