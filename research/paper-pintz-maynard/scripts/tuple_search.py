"""Best shift bounds from 'Pintz's criterion with Maynard weights' (explore/pintz-maynard/note.md).

Criterion: for an admissible k-tuple H and r not in H, infinitely often (i) two primes in n+H, or
(ii) a prime n+h_i with lambda(n+r) = -1.
 Theorem A (some d, |d| <= D):     D = max(diam H, max_h |r-h|);   d even iff r even.
 Theorem A' ((i) or small |d|):    small set {r-h}; gap <= diam H.
 Theorem A'' (positive d <= D):    r > max H, D = r (d = r - h_i > 0, or d = prime gap <= diam H).
"""
import itertools, sys
from math import gcd

def admissible(H):
    for p in [2, 3, 5, 7, 11, 13]:
        if p > len(H) and len({h % p for h in H}) == p: return False
        if len({h % p for h in H}) == p: return False
    return True

def search(k, maxD, even_r=True):
    best = {}
    for D in range(2, maxD + 1):
        for rest in itertools.combinations(range(1, D + 1), k - 1):
            H = (0,) + rest
            if not admissible(H): continue
            diam = H[-1]
            for r in range(-D, D + 1):
                if r in H or r == 0 and 0 in H: continue
                if even_r and r % 2: continue
                Dm = max(diam, max(abs(r - h) for h in H))
                if Dm <= D and ('A' not in best or Dm < best['A'][0]):
                    best['A'] = (Dm, H, r)
                Dp = max(abs(r - h) for h in H)
                key = ('Ap', diam)
                if key not in best or Dp < best[key][0]: best[key] = (Dp, H, r)
                if r > diam and ('App' not in best or r < best['App'][0]):
                    best['App'] = (r, H, r)
    return best

if __name__ == "__main__":
    k = int(sys.argv[1]); maxD = int(sys.argv[2])
    for even in (True, False):
        b = search(k, maxD, even)
        print(f"k={k} r {'even' if even else 'any'}:")
        print("  A  (some 0<|d|<=D):", b.get('A'))
        print("  A'' (some 0<d<=D):", b.get('App'))
        ap = sorted((key[1], v) for key, v in b.items() if isinstance(key, tuple))
        print("  A' (diam, best max|r-h|):", ap[:3])
