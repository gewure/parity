"""Generates every data file and every quoted number of paper-map (rule 6: no number without a script).

python3 research/paper-map/scripts/make_figures.py      (about 2 minutes)

Outputs in research/paper-map/data/:
  strip.dat        n <= 60: Omega(n), lambda(n), prime flag, Selberg weight 1 + lambda(n)        (Fig. "the fake")
  ratio.dat        log10 |gen_x(-z)| / |gen_x(z)| on a grid of the z-disc, x = 10^6               (Fig. "the plane")
  zeros_*.dat      Lee-Yang zeros of gen_x, of Selberg's fake, of the shifted-prime slice, x = 10^7 (Fig. "zeros")
  traj.dat         zeros of P_d(w) = P(w) - d P(-w) as d runs from 0 to -1, x = 10^6               (Fig. "the moving zeros")
  joint.dat, fake.dat  joint spectrum T(a, b) of (Omega(n), Omega(n+2)), n <= 10^6, and the gap-2 fake  (Fig. "checkerboard")
  omega_hist.dat   #{n <= 10^6 : Omega(n) = k}; omega_p2.dat: #{p <= 10^6 : Omega(p+2) = k}        (Fig. "edge and bulk")
  footprint.dat    cumulative sum_{d<=D} |R(d)| for the parity and the trinity fakes, x = 10^6      (Fig. "trinity")
  pairs.dat        #{p <= 10^6 : p + h prime} and the Hardy-Littlewood prediction, even h <= 120   (Fig. "one bar")
  selmer.dat       parity-conditioned Selmer laws (alternating-matrix model, k = 60, 61)          (Fig. "Selmer")
  numbers.tex      \\newcommand macros for every number quoted in the text
"""
import cmath, math, os, sys
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, '..', '..'))
sys.path.insert(0, os.path.join(HERE, '..', '..', 'explore', 'ly'))
from lib.spectrum import omega_table, primes_upto, twin_constant_closed
from lee_yang import roots
from fractions import Fraction

D = os.path.join(HERE, '..', 'data')
os.makedirs(D, exist_ok=True)
macros = {}


def w(name, header, rows):
    with open(os.path.join(D, name), 'w') as f:
        f.write(header + '\n')
        for r in rows:
            f.write(' '.join(f'{v:.6g}' if isinstance(v, float) else str(v) for v in r) + '\n')


X6, X7 = 10 ** 6, 10 ** 7
om = omega_table(X7 + 2)
lam = lambda n: -1 if om[n] % 2 else 1

# --- strip
w('strip.dat', 'n Omega lam prime weight', [(n, om[n], lam(n), int(om[n] == 1), 1 + lam(n)) for n in range(1, 61)])

# --- coefficient vectors
def counts(x):
    K = max(om[1:x + 1]) + 1
    g = [0] * K
    for n in range(1, x + 1):
        g[om[n]] += 1
    P = [0] * (K + 2)
    for p in range(2, x + 1):
        if om[p] == 1:
            P[om[p + 2]] += 1
    while P and P[-1] == 0:
        P.pop()
    return g, P
g6, P6 = counts(X6)
g7, P7 = counts(X7)
macros.update(piSix=g6[1], piSeven=g7[1], twinsSix=P6[1], twinsSeven=P7[1], semiSix=P6[2])

def ev(c, z):
    s = 0j
    for ck in reversed(c):
        s = s * z + ck
    return s

# --- ratio heat map
rows = []
for i in range(61):
    for j in range(61):
        z = complex(-1.8 + 3.6 * i / 60, -1.8 + 3.6 * j / 60)
        if abs(z) > 1.85 or abs(z) < 1e-9:
            rows.append((z.real, z.imag, 'nan'))
            continue
        a, b = abs(ev(g6, z)), abs(ev(g6, -z))
        rows.append((z.real, z.imag, math.log10(b / a) if a > 0 and b > 0 else 'nan'))
with open(os.path.join(D, 'ratio.dat'), 'w') as f:
    f.write('x y c\n')
    for k, r in enumerate(rows):
        f.write(f'{r[0]:.4f} {r[1]:.4f} {r[2] if r[2] == "nan" else format(r[2], ".4f")}\n')
        if k % 61 == 60:
            f.write('\n')

# --- Lee-Yang zeros at 10^7
fake7 = [g7[k] * (2 if k % 2 == 0 else 0) for k in range(len(g7))]
for name, c in (('gen', g7), ('fake', fake7), ('slice', P7[1:])):
    zs = roots(c)
    w(f'zeros_{name}.dat', 're im', [(z.real, z.imag) for z in zs if abs(z) < 2.6])
macros['nearZeroGen'] = f"{-1 / g7[1]:.2e}"

# --- moving zeros (x = 10^6)
rows = []
for s in range(0, 41):
    d = -s / 40
    c = [P6[k] * (1 - d * (-1) ** k) for k in range(len(P6))]
    while c and c[0] == 0:
        c = c[1:]
    for z in roots(c):
        if abs(z) < 2.2:
            rows.append((d, z.real, z.imag))
w('traj.dat', 'd re im', rows)
c9 = [P6[k] * (1 + 0.9 * (-1) ** k) for k in range(len(P6))][1:]
z9 = min((z for z in roots(c9) if abs(z.imag) < 1e-9), key=abs)
macros['edgeZeroMeasured'] = f"{z9.real:.4f}"
macros['edgeZeroPredicted'] = f"{-(0.1 * P6[1]) / (1.9 * P6[2]):.4f}"

# --- joint spectrum and the checkerboard
T = {}
for n in range(1, X6 + 1):
    k = (om[n], om[n + 2])
    T[k] = T.get(k, 0) + 1
rows, frows = [], []
for a in range(0, 8):
    for b in range(0, 8):
        t = T.get((a, b), 0)
        rows.append((a, b, math.log10(t) if t else 'nan'))
        ft = 2 * t if (a + b) % 2 else 0
        frows.append((a, b, math.log10(ft) if ft else 'nan'))
for name, rr in (('joint.dat', rows), ('fake.dat', frows)):
    with open(os.path.join(D, name), 'w') as f:
        f.write('a b c\n')
        for k, r in enumerate(rr):
            f.write(f'{r[0]} {r[1]} {r[2] if r[2] == "nan" else format(r[2], ".4f")}\n')
            if k % 8 == 7:
                f.write('\n')
macros['twinCellSix'] = T.get((1, 1), 0)

# --- edge and bulk histograms
w('omega_hist.dat', 'k count', [(k, g6[k]) for k in range(1, len(g6))])
w('omega_p2.dat', 'k count', [(k, P6[k]) for k in range(1, len(P6))])
macros['meanOmega'] = f"{sum(k * g6[k] for k in range(len(g6))) / X6:.2f}"
macros['loglogSix'] = f"{math.log(math.log(X6)):.2f}"

# --- trinity footprint (x = 10^6)
c3 = [1 - math.cos(2 * math.pi * (k - 1) / 3) for k in range(64)]
f2 = [0.0] + [1.0 + lam(n) for n in range(1, X6 + 1)]
f3 = [0.0] + [c3[om[n]] for n in range(1, X6 + 1)]
rows, t2, t3 = [], 0.0, 0.0
for d in range(1, 1001):
    t2 += abs(sum(f2[d::d]) - X6 / d)
    t3 += abs(sum(f3[d::d]) - X6 / d)
    if d in (1, 2, 3, 5, 7, 10, 15, 20, 30, 50, 70, 100, 150, 200, 300, 500, 700, 1000):
        rows.append((d, t2, t3))
w('footprint.dat', 'D parity trinity', rows)
macros['footParityHundred'] = f"{[r for r in rows if r[0] == 100][0][1]:.0f}"
macros['footTrinityHundred'] = f"{[r for r in rows if r[0] == 100][0][2]:.0f}"

# --- prime pairs across shifts (x = 10^6)
pr = primes_upto(X6 + 200)
ps = set(pr)
plist = [p for p in pr if p <= X6]
pr_small = primes_upto(10 ** 5)
li2 = sum(1 / (math.log(t) * math.log(t)) for t in range(3, X6 + 1, 1))
rows = []
for h in range(2, 121, 2):
    cnt = sum(1 for p in plist if p + h in ps)
    rows.append((h, cnt, twin_constant_closed(h, pr_small) * li2))
w('pairs.dat', 'h count predicted', rows)
macros['pairsTwoSix'] = rows[0][1]
macros['pairsTwoPredSix'] = f"{rows[0][2]:.0f}"

# --- Selmer laws (alternating-matrix model)
def law(k, q=2):
    tot = q ** (k * (k - 1) // 2)
    out = {}
    for r in range(k // 2 + 1):
        num = 1
        for i in range(2 * r):
            num *= q ** (k - i) - 1
        den = 1
        for i in range(1, r + 1):
            den *= q ** (2 * i) - 1
        out[k - 2 * r] = Fraction(num * q ** (r * (r - 1)), den * tot)
    return out
Le, Lo = law(60), law(61)
w('selmer.dat', 'j even odd', [(j, float(Le.get(j, 0)), float(Lo.get(j, 0))) for j in range(0, 7)])
for m in (1, 2, 3):
    macros[f"selMom{'ABC'[m - 1]}"] = f"{float(sum(p * 2 ** (m * s) for s, p in Le.items())):.0f}"


# --- the sieve of Eratosthenes, n <= 100 (didactic): class 0 = 1, 1 = prime, else smallest prime factor
def spf(n):
    for p in (2, 3, 5, 7):
        if n % p == 0 and n != p:
            return p
    return 1 if n > 1 else 0
w('sieve.dat', 'n col row cls', [(n, (n - 1) % 10, 9 - (n - 1) // 10, spf(n)) for n in range(1, 101)])
fills = {0: 'black!12', 1: 'wall!80', 2: 'plus!22', 3: 'plus!40', 5: 'plus!58', 7: 'plus!76'}
with open(os.path.join(D, 'sieve_grid.tex'), 'w') as f:
    f.write('% generated by scripts/make_figures.py\n')
    for n in range(1, 101):
        c, r, k = (n - 1) % 10, 9 - (n - 1) // 10, spf(n)
        txt = 'white' if k in (1, 7) else 'black'
        f.write(f'\\fill[{fills[k]}] ({c},{r}) rectangle +(0.92,0.92); \\node[font=\\tiny,{txt}] at ({c}+0.46,{r}+0.46) {{{n}}};\n')

# --- same Type I data: multiples of d counted with weight 1 and with Selberg's weight 1 + lambda, x = 10^5
X5 = 10 ** 5
w('typeI.dat', 'd one fake', [(d, sum(1 for n in range(d, X5 + 1, d)), sum(1 + lam(n) for n in range(d, X5 + 1, d))) for d in range(1, 13)])
macros['primesInFakeFive'] = 0


# ================= additions after the first reading (review 64f0bae) =================
from array import array
# --- N2: lambda on multiples of d is lambda again, sign-flipped by lambda(d)
w('strip3.dat', 'm l1 l3 l4', [(m, lam(m), lam(3 * m), lam(4 * m)) for m in range(1, 41)])
rows, s1, s3, s4 = [], 0, 0, 0
for y in range(1, 10 ** 5 + 1):
    s1 += lam(y); s3 += lam(3 * y); s4 += lam(4 * y)
    if y % 500 == 0:
        rows.append((y, s1 / y, s3 / y, s4 / y))
w('cumsums.dat', 'y S1 S3 S4', rows)
# --- D2: Legendre's sieve up to 100 for the integers and for the fake
surv = [n for n in range(1, 101) if all(n % p or n == p for p in (2, 3, 5, 7)) and n not in (2, 3, 5, 7)]
macros['legendreOne'] = len(surv)
macros['legendreFake'] = sum(1 + lam(n) for n in surv)
# --- Fig 2 right replacement: relative Type I differences with a sqrt band, x = 10^5, 10^6, 10^7
dgrid = sorted(set(int(round(10 ** (k / 8))) for k in range(0, 25)))
rows = []
for X in (10 ** 5, 10 ** 6, 10 ** 7):
    for d in dgrid:
        rel = sum(lam(n) for n in range(d, X + 1, d)) / (X / d)   # (fake - one)/(x/d) = sum of lambda over multiples / (x/d)
        rows.append((X, d, abs(rel), (X / d) ** -0.5))
w('typeIrel.dat', 'x d absrel band', rows)
# --- Fig 6 replacement: footprint / pi(x) at three x, D up to sqrt(x)
rows = []
for X in (10 ** 5, 10 ** 6, 10 ** 7):
    pix = sum(1 for n in range(2, X + 1) if om[n] == 1)
    lam_list = [0] + [1 - 2 * (om[n] & 1) for n in range(1, X + 1)]
    c3l = [0.0] + [c3[om[n]] for n in range(1, X + 1)]
    R = int(X ** 0.5)
    t2 = t3 = 0.0
    marks = set(max(1, int(R * f)) for f in (0.01, 0.02, 0.05, 0.1, 0.2, 0.3, 0.5, 0.7, 1.0))
    for d in range(1, R + 1):
        t2 += abs(sum(lam_list[d::d]))            # (1+lambda) - 1 summed over multiples
        t3 += abs(sum(c3l[d::d]) - X // d)
        if d in marks:
            rows.append((X, d / R, t2 / pix, t3 / pix))
w('footratio.dat', 'x frac parity trinity', rows)
# --- N1: the fork. x = 10^7; survivors of the sieve up to y, weighted by 1, 1+lambda, 1-lambda
X = X7
lpf = array('i', [0]) * (X + 1)
for p in range(2, X + 1):
    if lpf[p] == 0:
        for m in range(p, X + 1, p):
            if lpf[m] == 0:
                lpf[m] = p
c_one, c_lam = {}, {}
for n in range(2, X + 1):
    q = lpf[n]
    c_one[q] = c_one.get(q, 0) + 1
    c_lam[q] = c_lam.get(q, 0) + (1 - 2 * (om[n] & 1))
ps_sorted = sorted(c_one)
suf_one, suf_lam, a1, al = {}, {}, 1, 1          # n = 1 survives every sieve, lambda(1) = 1
for q in reversed(ps_sorted):
    a1 += c_one[q]; al += c_lam[q]
    suf_one[q] = a1; suf_lam[q] = al
rows = []
for k in range(0, 46):
    s_ = 1.05 * (10 / 1.05) ** (k / 45)
    y = X ** (1 / s_)
    q = next((q for q in ps_sorted if q >= y), None)
    if q is None:
        continue
    S1, SL = suf_one[q], suf_lam[q]
    rows.append((s_, (S1 + SL) / S1, (S1 - SL) / S1))
w('fork.dat', 's plus minus', rows)
# --- N4: edge and bulk done correctly: a prime factor in the window [10, 1000]
def has_window(n, lo=10, hi=1000):
    m = n
    while m > 1:
        q = lpf[m]
        if lo <= q <= hi:
            return True
        if q > hi:
            return False
        while m % q == 0:
            m //= q
    return False
prs = [p for p in range(2, X6 + 1) if om[p] == 1]
macros['winAll'] = f"{sum(1 for n in range(2, X6 + 1) if has_window(n)) / (X6 - 1):.3f}"
macros['winPrimes'] = f"{sum(1 for p in prs if has_window(p)) / len(prs):.4f}"
macros['winPtwo'] = f"{sum(1 for p in prs if has_window(p + 2)) / len(prs):.3f}"
macros['winTwins'] = f"{sum(1 for p in prs if om[p + 2] == 1 and has_window(p + 2)) / max(1, P6[1]):.4f}"
# --- D4 sizes and the mean of Omega
L6 = math.log(X6)
macros['sizeTrueHalf'] = f"{L6 ** -0.5:.2f}"
macros['sizeFakeHalf'] = f"{L6 ** -1.5:.3f}"
macros['logSix'] = f"{L6:.1f}"
macros['meanMinusLoglog'] = f"{sum(k * g6[k] for k in range(len(g6))) / X6 - math.log(L6):.2f}"


# --- quoted counts (review 2, M7): fork deviation and the number of recorded errors
fk = [l.split() for l in open(os.path.join(D, 'fork.dat')).read().split('\n')[1:] if l.strip()]
dev = [(float(a), max(abs(float(b) - 1), abs(float(c) - 1))) for a, b, c in fk]
sthr = min(a for a, d in dev if all(d2 < 0.004 for a2, d2 in dev if a2 >= a))
macros['forkDev'] = f"{max(d for a, d in dev if a >= sthr) * 100:.1f}"
macros['forkS'] = f"{sthr:.1f}"
R = os.path.join(HERE, '..', '..')
macros['nOwnErrors'] = sum(1 for l in open(os.path.join(R, 'KNOWLEDGE.md')) if l.startswith('> **F'))
macros['nErrata'] = sum(1 for l in open(os.path.join(R, 'ERRATA.md')) if l.startswith('> **B'))
# zeros inside |z| < 1.95: fake on axis? true functions near the axis?
zf = [tuple(map(float, l.split())) for l in open(os.path.join(D, 'zeros_fake.dat')).read().split('\n')[1:] if l.strip()]
zg = [tuple(map(float, l.split())) for l in open(os.path.join(D, 'zeros_gen.dat')).read().split('\n')[1:] if l.strip()]
inner = [z for z in zf if math.hypot(*z) < 1.95]
macros['fakeInnerOnAxis'] = sum(1 for a, b in inner if abs(a) < 1e-6)
macros['fakeInner'] = len(inner)
macros['genNearAxisInner'] = sum(1 for a, b in zg if math.hypot(a, b) < 1.95 and abs(a) < 0.25 and abs(b) > 0.2)

with open(os.path.join(D, 'numbers.tex'), 'w') as f:
    f.write('% generated by scripts/make_figures.py; do not edit\n')
    for k, v in macros.items():
        f.write(f'\\newcommand{{\\{k}}}{{{v}}}\n')
print('\n'.join(f'{k} = {v}' for k, v in macros.items()))
