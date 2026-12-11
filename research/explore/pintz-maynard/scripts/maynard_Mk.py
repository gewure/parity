"""Lower bound for Maynard's M_k = sup k*J_k(F)/I_k(F) over F supported on the simplex
R_k = {t_i >= 0, sum t_i <= 1}, with F(t) = sum_{b,c} a_{bc} (1 - P1)^b * P2^c (P1 = sum t_i, P2 = sum t_i^2),
which is Maynard's own ansatz (Small gaps between primes, Ann. Math. 2015, Sec. 8).

I_k(F) = int_{R_k} F^2,  J_k(F) = int_{R_{k-1}} ( int_0^{1-sum_{i<k} t_i} F dt_k )^2.
All integrals are computed EXACTLY in rational arithmetic (sympy), using
  int_{R_k} prod t_i^{a_i} * (1-P1)^b = prod a_i! * b! / (k + sum a_i + b)!.
The maximum of the Rayleigh quotient is the largest generalised eigenvalue of (B, A); any rational vector a gives a
certified lower bound k J/I, which we evaluate exactly.
"""
import sys
from fractions import Fraction
from itertools import product
import sympy as sp

def simplex_monomial(exps, b, k):
    # int over {t>=0, sum t <=1} in k variables of prod t_i^{e_i} (1-sum t)^b
    num = sp.factorial(b)
    for e in exps: num *= sp.factorial(e)
    return sp.Rational(num, sp.factorial(k + sum(exps) + b))

def integrate_simplex(poly, ts, k):
    # poly in ts (k vars), expanded; returns exact integral over R_k
    P = sp.Poly(sp.expand(poly), *ts)
    tot = sp.Integer(0)
    for mon, coeff in P.terms():
        tot += coeff * simplex_monomial(mon, 0, k)
    return tot

def main(k=5, deg=3):
    ts = sp.symbols(f't1:{k+1}')
    P1 = sum(ts); P2 = sum(t**2 for t in ts)
    basis = [(b, c) for b in range(deg + 1) for c in range(deg + 1) if b + 2*c <= deg]
    funcs = [(1 - P1)**b * P2**c for (b, c) in basis]
    n = len(funcs)
    # I matrix
    A = sp.zeros(n, n)
    for i in range(n):
        for j in range(i, n):
            A[i, j] = A[j, i] = integrate_simplex(funcs[i]*funcs[j], ts, k)
    # J matrix: inner integral over t_k from 0 to 1 - sum_{i<k} t_i
    tk = ts[-1]; rest = ts[:-1]; S = 1 - sum(rest)
    inner = [sp.expand(sp.integrate(f, (tk, 0, S))) for f in funcs]
    B = sp.zeros(n, n)
    for i in range(n):
        for j in range(i, n):
            B[i, j] = B[j, i] = integrate_simplex(inner[i]*inner[j], rest, k - 1)
    # numerical generalised eigenvector, then exact certification with a rationalised vector
    import numpy as np, scipy.linalg as la
    An = np.array(A.evalf(30).tolist(), dtype=float); Bn = np.array(B.evalf(30).tolist(), dtype=float)
    w, v = la.eigh(k * Bn, An)
    vec = v[:, -1]
    vec = vec / max(abs(vec))
    a = sp.Matrix([sp.Rational(Fraction(x).limit_denominator(10**8)) for x in vec])
    lower = sp.Rational(k) * (a.T * B * a)[0] / (a.T * A * a)[0]
    print(f"k={k} deg={deg} basis={n} numeric max={w[-1]:.6f} certified lower bound M_k >= {sp.N(lower, 12)}")
    return lower

if __name__ == "__main__":
    k = int(sys.argv[1]) if len(sys.argv) > 1 else 5
    deg = int(sys.argv[2]) if len(sys.argv) > 2 else 3
    main(k, deg)
