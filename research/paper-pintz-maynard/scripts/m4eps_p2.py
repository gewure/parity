"""A36, second route/family: Polymath/Maynard ansatz F = sum a_{bc} (1+eps-P1)^b P2^c on (1+eps)R_4,
J over (1-eps)R_3 (Thm 3.12 of arXiv:1407.4897). Exact monomial integrals:
int_{cR_k} prod t_i^{a_i} = c^{k+|a|} prod a_i! / (k+|a|)!.  Max generalised eigenvalue of (4J, I)."""
import sys
import sympy as sp
from math import factorial
import mpmath as mp
t = sp.symbols('t1:5')
def simp_int(poly, vars_, c):
    P = sp.Poly(sp.expand(poly), *vars_); k = len(vars_); tot = 0
    for mon, co in P.terms():
        m = sum(mon); num = 1
        for a in mon: num *= factorial(a)
        tot += co * c**(k + m) * sp.Rational(num, factorial(k + m))
    return tot
def run(eps, deg):
    eps = sp.Rational(eps); a = 1 + eps
    P1 = sum(t); P2 = sum(x**2 for x in t)
    basis = [(a - P1)**b * P2**c for b in range(deg + 1) for c in range(deg + 1) if b + 2*c <= deg]
    n = len(basis)
    S3 = t[0] + t[1] + t[2]
    inner = [sp.expand(sp.integrate(f, (t[3], 0, a - S3))) for f in basis]
    I = sp.zeros(n); J = sp.zeros(n)
    for i in range(n):
        for j in range(i, n):
            I[i, j] = I[j, i] = simp_int(basis[i] * basis[j], t, a)
            J[i, j] = J[j, i] = simp_int(inner[i] * inner[j], t[:3], 1 - eps)
    mp.mp.dps = 50
    A = mp.matrix((4 * J).evalf(50).tolist()); B = mp.matrix(I.evalf(50).tolist())
    L = mp.cholesky(B); Li = mp.inverse(L)
    return max(mp.eigsy(Li * A * Li.T)[0])
deg = int(sys.argv[1]) if len(sys.argv) > 1 else 3
for eps in sys.argv[2:] or ['0', '1/20', '1/10', '11/100', '3/25', '13/100', '7/50', '21/125', '5/21']:
    print('deg=%d eps=%-7s lambda-level=%.4f  M_4,eps >= %.5f' % (deg, eps, float((1 + sp.Rational(eps)) / 2), float(run(eps, deg))), flush=True)
