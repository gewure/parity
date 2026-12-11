"""A36: test of the Cauchy-Schwarz split for the lambda-term (BV only, theta->1/2), family F=f(t1+..+t4), deg<=D.
w=(a+b)^2, a from F on R_4 (lambda-term at level 1/2: BV), b from F on (1+eps)R_4 minus R_4 (lambda-term bounded
trivially): |sum w lambda(n+r)| <= o(.) + 2 sqrt(I1 I2) + I2.  Criterion at theta=1/2: 4J > 2I + 2(2 sqrt(I1 I2)+I2).
Prints max over f of Q = 4J / (I + 2 sqrt(I1 I2) + I2); success iff Q > 2.  (Without split, Q=4J/I.)"""
import numpy as np
from numpy.polynomial import polynomial as P
from scipy.integrate import quad
from scipy.optimize import minimize
def forms(eps, D):
    a, b = 1+eps, 1-eps; n = D+1
    I1 = np.array([[quad(lambda s: s**(i+j)*s**3/6, 0, 1)[0] for j in range(n)] for i in range(n)])
    I2 = np.array([[quad(lambda s: s**(i+j)*s**3/6, 1, a)[0] for j in range(n)] for i in range(n)])
    g = lambda j, u: (a**(j+1)-u**(j+1))/(j+1)
    J = np.array([[quad(lambda u: g(i,u)*g(j,u)*u**2/2, 0, b)[0] for j in range(n)] for i in range(n)])
    return I1, I2, 4*J
def best(eps, D=3):
    I1, I2, A = forms(eps, D)
    def neg(c):
        i1, i2 = c@I1@c, c@I2@c
        return -(c@A@c)/(i1+i2+2*np.sqrt(max(i1*i2,0))+i2)
    r = min((minimize(neg, x0, method='Nelder-Mead', options={'xatol':1e-10,'fatol':1e-12,'maxiter':20000})
             for x0 in [np.eye(D+1)[0]-0.8*np.eye(D+1)[1], np.ones(D+1), np.eye(D+1)[0]]), key=lambda r: r.fun)
    return -r.fun
for eps in [0.0, 0.01, 0.02, 0.05, 0.1, 0.168]:
    print('eps=%.3f  max Q (split) = %.5f' % (eps, best(eps)))
