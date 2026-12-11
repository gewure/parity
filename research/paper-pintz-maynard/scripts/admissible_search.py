import itertools
def primes(n): return [p for p in range(2,n+1) if all(p%q for q in range(2,int(p**.5)+1))]
def adm(H):
    return all(len({h%p for h in H}) < p for p in primes(len(H)))
for k in (5,6,7,8):
    D=0
    while True:
        Hs=[(0,)+r+(D,) for r in itertools.combinations(range(1,D),k-2) if adm((0,)+r+(D,))]
        if Hs: break
        D+=1
    best=min((max(abs(h-x) for x in H),H,h) for H in Hs for h in H)
    print(k,"min diam",D,"tuples",Hs,"best j (max|h_j-h_i|, H, h_j)",best)
H8=(0,2,6,8,12,18,20,26); print("H8 adm",adm(H8),[sorted({h%p for h in H8}) for p in (2,3,5,7)])
print("shifts j=12:",[12-h for h in H8 if h!=12])
