"""A36: lower bounds for Polymath's M_{4,eps} (Thm 3.12 of arXiv:1407.4897) over F(t)=f(t1+..+t4),
f a polynomial of degree <= D on (1+eps)R_4.  Exact rational arithmetic (sympy), then the largest
generalised eigenvalue of (4J, I).  Also checks Polymath (128): eps=0.168, alpha=0.784 -> 2.00558."""
import sympy as sp
u, s = sp.symbols('u s', nonnegative=True)

def mats(eps, D, k=4):
    a, b = 1 + eps, 1 - eps
    n = D + 1
    # I(F) = int_0^a f(s)^2 s^{k-1}/(k-1)! ds
    I = sp.Matrix(n, n, lambda j, l: sp.integrate(s**(j + l) * s**(k - 1) / sp.factorial(k - 1), (s, 0, a)))
    # J_{1,1-eps}(F) = int_0^b ( int_0^{a-u} f(u+t) dt )^2 u^{k-2}/(k-2)! du
    g = [(a**(j + 1) - u**(j + 1)) / (j + 1) for j in range(n)]
    J = sp.Matrix(n, n, lambda j, l: sp.integrate(g[j] * g[l] * u**(k - 2) / sp.factorial(k - 2), (u, 0, b)))
    return k * J, I

def best(eps, D, k=4):
    A, B = mats(sp.Rational(eps), D, k)
    import mpmath as mp
    mp.mp.dps = 40
    Am = mp.matrix(A.evalf(40).tolist()); Bm = mp.matrix(B.evalf(40).tolist())
    L = mp.cholesky(Bm); Li = mp.inverse(L)
    C = Li * Am * Li.T
    ev = mp.eigsy(C)[0]
    return max(ev)

if __name__ == '__main__':
    e, al = sp.Rational(168, 1000), sp.Rational(784, 1000)
    a, b = 1 + e, 1 - e
    I = sp.integrate((1 - al * s)**2 * s**3 / 6, (s, 0, a))
    J = sp.integrate((a - u)**2 * (1 - al * (a + u) / 2)**2 * u**2 / 2, (u, 0, b))
    print('Polymath (128) check: I=%s J=%s 4J/I=%s' % (sp.N(I, 12), sp.N(J, 12), sp.N(4 * J / I, 12)))
    print('1/1.84540=%.5f 1/1.84840=%.5f  4/3 log 4=%.5f' % (1 / 1.84540, 1 / 1.84840, 4 / 3 * float(sp.log(4))))
    for w, name in [(sp.Rational(7, 600), '7/600'), (sp.Rational(1, 80), '1/80')]:
        th = sp.Rational(1, 2) + 2 * w
        print('varpi=%s: theta=%s=%.5f, 1/theta=%.5f' % (name, th, float(th), float(1 / th)))
    for D in (1, 3):
        for eps in ['0', '1/40', '1/20', '1/10', '3/25', '7/50', '4/25', '21/125', '1/5', '5/21', '3/10']:
            v = best(eps, D)
            print('D=%d eps=%-7s lambda-level (1+eps)/2=%.4f  M_4,eps >= %.5f' % (D, eps, float((1 + sp.Rational(eps)) / 2), float(v)))
