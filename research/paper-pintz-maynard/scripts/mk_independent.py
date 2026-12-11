# Independent exact evaluation of I_k, J_k for F = sum a_{bc} (1-P1)^b P2^c on the simplex (Maynard's ansatz).
# Different route from maynard_Mk.py: no symbolic polynomial expansion; closed-form moment formulas.
import sys, itertools
from fractions import Fraction as Fr
from math import factorial as fa, comb
import numpy as np, scipy.linalg as la
from functools import lru_cache

@lru_cache(None)
def comps(m, k):  # all compositions of m into k nonneg parts
    if k == 1: return [(m,)]
    return [(i,)+r for i in range(m+1) for r in comps(m-i, k-1)]

@lru_cache(None)
def mom(m, B, k):
    # int over R_k of P2^m (1-P1)^B ; P2^m = sum_comp m!/prod m_i! prod t_i^{2m_i}
    tot = Fr(0)
    for c in comps(m, k):
        mult = fa(m)
        for x in c: mult //= fa(x)
        num = fa(B)
        for x in c: num *= fa(2*x)
        tot += Fr(mult*num, fa(k+2*m+B))
    return tot

def mats(k, deg):
    basis = [(b,c) for b in range(deg+1) for c in range(deg+1) if b+2*c <= deg]
    n = len(basis)
    A = [[mom(c1+c2, b1+b2, k) for (b2,c2) in basis] for (b1,c1) in basis]
    # inner integral of (1-s-t)^b (Q+t^2)^c dt over [0,1-s] = sum_l C(c,l) b!(2l)!/(b+2l+1)! (1-s)^{b+2l+1} Q^{c-l}
    inner = []
    for (b,c) in basis:
        inner.append([(Fr(comb(c,l)*fa(b)*fa(2*l), fa(b+2*l+1)), b+2*l+1, c-l) for l in range(c+1)])
    B = [[sum(x1*x2*mom(q1+q2, e1+e2, k-1) for (x1,e1,q1) in inner[i] for (x2,e2,q2) in inner[j])
          for j in range(n)] for i in range(n)]
    return basis, A, B

def certify(k, deg):
    basis, A, B = mats(k, deg)
    An = np.array(A, dtype=float); Bn = np.array(B, dtype=float)
    w, v = la.eigh(k*Bn, An)
    vec = v[:, -1]/max(abs(v[:, -1]))
    a = [Fr(x).limit_denominator(10**9) for x in vec]
    n = len(a)
    num = sum(a[i]*a[j]*B[i][j] for i in range(n) for j in range(n))
    den = sum(a[i]*a[j]*A[i][j] for i in range(n) for j in range(n))
    return w[-1], k*num/den

if __name__ == "__main__":
    for arg in sys.argv[1:]:
        k, deg = map(int, arg.split(','))
        num, cert = certify(k, deg)
        print(f"k={k} deg={deg} numeric={num:.8f} certified>={float(cert):.8f}  2k/(k-1)={2*k/(k-1):.6f}", flush=True)
