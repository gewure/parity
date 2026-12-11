"""A36: Cauchy-Schwarz split, piecewise family f = p(s) on [0,1], q(s) on (1,1+eps], deg p,q <= D (so the enlarged
part can be switched off). Criterion at theta=1/2 with split: Q = 4J/(I + 2 sqrt(I1 I2) + I2) > 2.
Also prints the unsplit ratio 4J/I for the same family (= M_{4,eps} lower bound, valid only if lambda had level (1+eps)/2)."""
import numpy as np
from scipy.integrate import quad
from scipy.optimize import minimize
from scipy.linalg import eigh
def forms(eps, D):
    a, b = 1+eps, 1-eps; n = D+1
    I1 = np.zeros((2*n, 2*n)); I2 = np.zeros((2*n, 2*n))
    for i in range(n):
        for j in range(n):
            I1[i, j] = quad(lambda s: s**(i+j)*s**3/6, 0, 1)[0]
            I2[n+i, n+j] = quad(lambda s: s**(i+j)*s**3/6, 1, a)[0]
    def g(m, u):
        if m < n: return (1-u**(m+1))/(m+1)
        j = m-n; return (a**(j+1)-1)/(j+1)
    J = np.array([[quad(lambda u: g(i,u)*g(j,u)*u**2/2, 0, b)[0] for j in range(2*n)] for i in range(2*n)])
    return I1, I2, 4*J
def run(eps, D=2):
    I1, I2, A = forms(eps, D)
    w, V = eigh(A, I1+I2); c0 = V[:, -1]; unsplit = w[-1]
    def neg(c):
        i1, i2 = c@I1@c, c@I2@c
        return -(c@A@c)/(i1+i2+2*np.sqrt(max(i1*i2, 0))+i2)
    starts = [c0, np.r_[c0[:D+1], 0*c0[D+1:]], np.r_[c0[:D+1], 0.1*c0[D+1:]]]
    r = min((minimize(neg, x, method='Nelder-Mead', options={'xatol':1e-12,'fatol':1e-14,'maxiter':40000}) for x in starts), key=lambda r: r.fun)
    return unsplit, -r.fun
for eps in [0.005, 0.02, 0.05, 0.1, 0.168, 0.25]:
    u, s = run(eps)
    print('eps=%.3f  unsplit 4J/I=%.5f   split Q=%.5f' % (eps, u, s))
