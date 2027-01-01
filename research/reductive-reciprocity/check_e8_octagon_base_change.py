#!/usr/bin/env python3
"""Independent exact checker for FIELD-CUT-OCTAGON-BASE-CHANGE (referee, pure Python, no numpy).

Model: split E8 adjoint = Aut(g), g built from the E8 lattice (D8+ coordinates) with a
Frenkel-Kac cocycle.  N(T) elements are monomial on root vectors; Weyl lifts are Tits
lifts exp(ad E)exp(ad E_-)exp(ad E) computed from the structure constants, NOT the
Spin(16)/Clifford construction of the audit.

Dyadic test.  A local map at a graph branch is a homomorphism Omega=<P>x<s> -> E8, i.e. a
commuting pair (X,Y).  Y is an involution with dim g^Y=120, so (X,Y) is conjugate to a
toral pair (x,z), z=e1 mod Lambda, with x unique up to Stab_W(z)=W(D8) (and Lambda).
We enumerate all x in T[8] modulo W(D8) x Lambda, keep those whose joint (X,Y)-spectrum on
g agrees, and separate the survivors by bracket ranks dim[g_chi,g_psi] of the
Omega^-grading (computed mod two primes).  Each section is matched to exactly one
candidate, which decides conjugacy.
Run time: about 75 seconds.
"""
# Exact E8 machinery: roots in D8+ coordinates, Frenkel-Kac structure constants,
# N(T) elements as monomial data, Tits lifts.
from fractions import Fraction as Fr
from itertools import product, combinations
import random
h=Fr(1,2)
# roots, stored doubled (integer vectors)
R=[]
for i,j in combinations(range(8),2):
    for a,b in product((2,-2),repeat=2):
        v=[0]*8; v[i]=a; v[j]=b; R.append(tuple(v))
for s in product((1,-1),repeat=8):
    if s.count(-1)%2==0: R.append(s)
assert len(R)==240
IDX={r:k for k,r in enumerate(R)}
dot4=lambda a,b:sum(x*y for x,y in zip(a,b))          # 4*(a,b) for doubled vectors
ip=lambda a,b:dot4(a,b)//4                              # (a,b) for roots (integer)
# simple roots (Bourbaki), doubled
S=[(1,-1,-1,-1,-1,-1,-1,1),(2,2,0,0,0,0,0,0),(-2,2,0,0,0,0,0,0),(0,-2,2,0,0,0,0,0),
   (0,0,-2,2,0,0,0,0),(0,0,0,-2,2,0,0,0),(0,0,0,0,-2,2,0,0),(0,0,0,0,0,-2,2,0)]
def solve(M,b):   # rational solve M x = b (M square list of rows)
    n=len(M); A=[[Fr(x) for x in M[i]]+[Fr(b[i])] for i in range(n)]
    for c in range(n):
        p=next(r for r in range(c,n) if A[r][c]); A[c],A[p]=A[p],A[c]
        A[c]=[x/A[c][c] for x in A[c]]
        for r in range(n):
            if r!=c and A[r][c]: A[r]=[x-A[r][c]*y for x,y in zip(A[r],A[c])]
    return [A[i][n] for i in range(n)]
ST=[[S[j][i] for j in range(8)] for i in range(8)]       # columns = simple roots
COORD=[]
for r in R:
    c=solve(ST,r); assert all(x.denominator==1 for x in c); COORD.append([int(x) for x in c])
CM=[[ip(S[i],S[j]) for j in range(8)] for i in range(8)]
EPS=[[ (1 if i==j else (CM[i][j]%2 if i<j else 0)) for j in range(8)] for i in range(8)]
def eps(a,b):  # a,b root indices
    ca,cb=COORD[a],COORD[b]
    return -1 if sum(ca[i]*EPS[i][j]*cb[j] for i in range(8) for j in range(8))%2 else 1
NEG=[IDX[tuple(-x for x in r)] for r in R]
SUM={}
for a in range(240):
    for b in range(240):
        s=tuple(x+y for x,y in zip(R[a],R[b]))
        if s in IDX: SUM[(a,b)]=IDX[s]
# Lie algebra elements: dict with keys ('e',k) root vectors, ('h',i) Cartan coordinate basis e_i
def br_basis(x,y):
    """bracket of basis elements -> dict"""
    if x[0]=='h' and y[0]=='h': return {}
    if x[0]=='h':               # [e_i, E_b] = (e_i,b) E_b = b_i/2... doubled coords: b_i/2
        c=Fr(R[y[1]][x[1]],2); return {y:c} if c else {}
    if y[0]=='h':
        d=br_basis(y,x); return {k:-v for k,v in d.items()}
    a,b=x[1],y[1]
    if b==NEG[a]:               # [E_a,E_-a] = -a  (a as element of h)
        return {('h',i):-Fr(R[a][i],2) for i in range(8) if R[a][i]}
    if (a,b) in SUM: return {('e',SUM[(a,b)]):eps(a,b)}
    return {}
def br(u,v,mod=None):
    out={}
    for x,cx in u.items():
        for y,cy in v.items():
            for z,cz in br_basis(x,y).items():
                out[z]=out.get(z,0)+cx*cy*cz
    if mod: out={k:c%mod for k,c in out.items() if c%mod}
    else: out={k:c for k,c in out.items() if c}
    return out
def add(u,v,s=1):
    out=dict(u)
    for k,c in v.items(): out[k]=out.get(k,0)+s*c
    return {k:c for k,c in out.items() if c}
def check_jacobi(n=20000,seed=1):
    rnd=random.Random(seed)
    basis=[('e',k) for k in range(240)]+[('h',i) for i in range(8)]
    for _ in range(n):
        x,y,z=[{rnd.choice(basis):1} for _ in range(3)]
        j=add(add(br(x,br(y,z)),br(y,br(z,x))),br(z,br(x,y)))
        assert not j,(x,y,z,j)
# ---- N(T) elements: (W matrix acting on R^8 column vectors (Fractions), phases list c[k] in Q/Z)
# meaning g(E_k)=exp(2 pi i c_k) E_{W k}, g(h)=W h
def wact(W,v): return tuple(sum(W[i][j]*v[j] for j in range(8)) for i in range(8))
def perm_of(W): return [IDX[tuple(int(x) for x in wact(W,R[k]))] for k in range(240)]
def compose(g1,g2):   # g1 o g2
    W1,c1,p1=g1; W2,c2,p2=g2
    W=[[sum(W1[i][k]*W2[k][j] for k in range(8)) for j in range(8)] for i in range(8)]
    p=[p1[p2[k]] for k in range(240)]
    c=[(c2[k]+c1[p2[k]])%1 for k in range(240)]
    return (W,c,p)
I8=[[Fr(int(i==j)) for j in range(8)] for i in range(8)]
ID=(I8,[Fr(0)]*240,list(range(240)))
def torus(t):  # t in R^8 (Fractions), E_k -> exp(2 pi i (root_k, t))
    return (I8,[(sum(Fr(R[k][i],2)*t[i] for i in range(8)))%1 for k in range(240)],list(range(240)))
def inverse(g):
    W,c,p=g
    Wi=[[Fr(x) for x in row] for row in map(list,zip(*W))]  # W orthogonal
    pi=[0]*240
    for k in range(240): pi[p[k]]=k
    ci=[(-c[pi[k]])%1 for k in range(240)]
    return (Wi,ci,pi)
def power(g,n):
    out=ID
    for _ in range(n): out=compose(g,out)
    return out
def is_torus(g):
    W,c,p=g
    if W!=I8: return None
    t=solve([[Fr(S[i][j],2) for j in range(8)] for i in range(8)],c[:0] or [c[IDX[S[i]]] for i in range(8)])
    g2=torus(t)
    return t if all((g2[1][k]-c[k])%1==0 for k in range(240)) else None
def tits(a):
    """n_a = exp(ad E_a) exp(ad E_-a) exp(ad E_a); e=E_a, f=-E_-a so exp(-ad f)=exp(ad E_-a)"""
    e={('e',a):1}; f={('e',NEG[a]):1}
    def ex(x,v):
        t1=br(x,v); t2=br(x,t1)
        return add(add(v,t1),{k:Fr(c,2) for k,c in t2.items()})
    c=[None]*240; p=[None]*240
    for k in range(240):
        v={('e',k):1}
        v=ex(e,ex(f,ex(e,v)))
        assert len(v)==1
        (key,coef),=v.items(); assert key[0]=='e' and coef in (1,-1)
        p[k]=key[1]; c[k]=Fr(0) if coef==1 else h
    r=[Fr(x,2) for x in R[a]]
    W=[[Fr(int(i==j))-r[i]*r[j] for j in range(8)] for i in range(8)]   # reflection (r,r)=2
    assert perm_of(W)==p
    # check action on Cartan is W: n(h_j) computed
    for j in range(8):
        v=ex(e,ex(f,ex(e,{('h',j):Fr(1)})))
        assert all(k[0]=='h' for k in v) and all(v.get(('h',i),0)==W[i][j] for i in range(8))
    return (W,c,p)

from fractions import Fraction as Fr
from itertools import product
h=Fr(1,2)
def root(v): return IDX[tuple(v)]
def e(i,j,si=1,sj=1):
    v=[0]*8; v[i]=2*si; v[j]=2*sj; return root(v)
Pm=[[Fr(int(i==(j+1)%8)) for j in range(8)] for i in range(8)]   # (Px)_i = x_{i-1}
def matmul(A,B): return [[sum(A[i][k]*B[k][j] for k in range(8)) for j in range(8)] for i in range(8)]
# find ordering of transpositions giving P
lifts={}
def lift(a):
    if a not in lifts: lifts[a]=tits(a)
    return lifts[a]
trans=[e(i,i+1,1,-1) for i in range(7)]
g=ID
for a in trans: g=compose(lift(a),g)      # apply s_{e1-e2} first ... rightmost first
if g[0]!=Pm:
    g=ID
    for a in reversed(trans): g=compose(lift(a),g)
assert g[0]==Pm
mP=g
ms=ID
for k in range(4):
    for sg in (1,-1):
        ms=compose(lift(e(2*k,2*k+1,1,sg)),ms)
assert ms[0]==[[Fr(-int(i==j)) for j in range(8)] for i in range(8)]
u=is_torus(power(mP,8)); v=is_torus(compose(ms,ms))
kk=is_torus(compose(compose(mP,ms),compose(inverse(mP),inverse(ms))))
assert u is not None and v is not None and kk is not None
# Lambda membership
def inL(x):
    if all(y.denominator==1 for y in x): return sum(x)%2==0
    if all((2*y).denominator==1 and (2*y).numerator%2 for y in x): return sum(x)%2==0
    return False
assert inL(v)      # every lift of -1 squares to the same element; need it trivial
# solve t_P = -k/2 + kappa, kappa in (1/2)Lambda mod Lambda
B=[[1,-1,0,0,0,0,0,0],[0,1,-1,0,0,0,0,0],[0,0,1,-1,0,0,0,0],[0,0,0,1,-1,0,0,0],
   [0,0,0,0,1,-1,0,0],[0,0,0,0,0,1,-1,0],[0,0,0,0,0,1,1,0],[-h]*8]
half=[[Fr(0)]*8]
for c in product(range(2),repeat=8):
    half.append([sum(Fr(c[k])*B[k][i] for k in range(8))/2 for i in range(8)])
sol=None
for kap in half:
    t=[-x/2+y for x,y in zip(kk,kap)]
    N=sum(t)
    if inL([N+x for x in u]): sol=t; break
assert sol is not None
X0=compose(torus(sol),mP); Y0=ms
assert compose(compose(X0,Y0),compose(inverse(X0),inverse(Y0)))[1]==[0]*240
assert power(X0,8)[1]==[0]*240 and power(X0,8)[0]==I8
assert compose(Y0,Y0)[1]==[0]*240

from fractions import Fraction as Fr
from collections import Counter
from itertools import product
h=Fr(1,2)
OM=[(i,j) for i in range(8) for j in range(2)]
def elements(X,Y):
    g={}
    for i in range(8):
        for j in range(2):
            g[(i,j)]=compose(power(X,i),power(Y,j))
    return g
def chi(p,q,i,j): return (Fr(p*i,8)+Fr(q*j,2))%1
def orbits(g):
    seen=set(); out=[]
    for a in range(240):
        if a in seen: continue
        orb={g[w][2][a] for w in OM}; seen|=orb
        stab=[w for w in OM if g[w][2][a]==a]
        psi={w:g[w][1][a] for w in stab}
        chars=[(p,q) for p in range(8) for q in range(2) if all(chi(p,q,*w)==psi[w] for w in stab)]
        assert len(chars)==len(orb)
        out.append((a,orb,chars))
    return out
def joint_spectrum(X,Y):
    g=elements(X,Y); sp=Counter()
    for a,orb,chars in orbits(g): sp.update(chars)
    sp.update((p,1) for p in range(8))      # Cartan: P regular on R^8, s=-1
    return sp
def toral_spectrum(x):
    sp=Counter({(0,0):8})
    for r in R:
        v=sum(Fr(r[i],2)*x[i] for i in range(8))%1
        assert (8*v).denominator==1
        sp[(int(8*v)%8, 0 if all(c%2==0 for c in r) else 1)]+=1
    return sp
# ---- affine D8 alcove canonical form, modulo Lambda (D8 plus r)
def alcove(x):
    x=list(x)
    while True:
        ch=False
        for i in range(7):
            if x[i]<x[i+1]: x[i],x[i+1]=x[i+1],x[i]; ch=True
        if x[6]+x[7]<0: x[6],x[7]=-x[7],-x[6]; ch=True
        if x[0]+x[1]>1: x[0],x[1]=1-x[1],1-x[0]; ch=True
        if not ch: return tuple(x)
def canon(x):
    return min(alcove(x),alcove([y+h for y in x]))
def T8_alcove_points():
    vals=[Fr(k,16) for k in range(-16,17)]
    pts=set()
    def inL8(x):
        y=[8*v for v in x]
        if all(v.denominator==1 for v in y): return sum(y)%2==0
        if all((2*v).denominator==1 and (2*v).numerator%2 for v in y): return sum(y)%2==0
        return False
    def rec(pref):
        if len(pref)==7:
            for x8 in vals:
                if abs(x8)<=pref[6]:
                    x=pref+[x8]
                    if x[0]+x[1]<=1 and inL8(x): pts.add(canon(x))
            return
        lo=Fr(0) if len(pref)>=0 else None
        for v in vals:
            if v<0: continue
            if pref and v>pref[-1]: continue
            if len(pref)==1 and pref[0]+v>1: continue
            rec(pref+[v])
    rec([])
    return sorted(pts)
# ---- battery of bracket ranks over F_p
class Fp:
    def __init__(s,p,N=64):
        s.p=p; assert (p-1)%N==0
        gen=next(g for g in range(2,p) if all(pow(g,(p-1)//q,p)!=1 for q in s.primes(p-1)))
        s.z=pow(gen,(p-1)//N,p); s.N=N
        s.table={}
    @staticmethod
    def primes(n):
        out=set(); d=2
        while d*d<=n:
            while n%d==0: out.add(d); n//=d
            d+=1
        if n>1: out.add(n)
        return out
    def root(s,c):  # exp(2 pi i c), c in Q/Z
        c=c%1; assert (c*s.N).denominator==1
        return pow(s.z,int(c*s.N),s.p)
    def fr(s,c): return c.numerator*pow(c.denominator,-1,s.p)%s.p
    def bb(s,x,y):
        k=(x,y)
        if k not in s.table:
            s.table[k]=[(z,s.fr(Fr(c))) for z,c in br_basis(x,y).items()]
        return s.table[k]
    def br(s,u,v):
        out={}
        for x,cx in u.items():
            for y,cy in v.items():
                for z,cz in s.bb(x,y):
                    out[z]=(out.get(z,0)+cx*cy*cz)%s.p
        return {k:c for k,c in out.items() if c}
    def rank(s,vecs):
        piv={}
        r=0
        for v in vecs:
            v=dict(v)
            while v:
                k=max(v)
                if k in piv:
                    pv=piv[k]; f=v[k]*pow(pv[k],-1,s.p)%s.p
                    for kk,c in pv.items():
                        nv=(v.get(kk,0)-f*c)%s.p
                        if nv: v[kk]=nv
                        else: v.pop(kk,None)
                else:
                    piv[k]=v; r+=1; break
        return r
def graded_section(F,X,Y):
    g=elements(X,Y); G={(p,q):[] for p in range(8) for q in range(2)}
    for a,orb,chars in orbits(g):
        for (p,q) in chars:
            v={}
            for w in OM:
                k=('e',g[w][2][a])
                v[k]=(v.get(k,0)+F.root(g[w][1][a]-chi(p,q,*w)))%F.p
            v={k:c for k,c in v.items() if c}
            assert v; G[(p,q)].append(v)
    for p in range(8):        # Cartan eigenvectors of P with s=-1: sum_k zeta^{-pk} P^k e_1
        v={}
        for k in range(8):
            v[('h',k)]=F.root(Fr(-p*k,8))   # P^k e_1 = e_{1+k}
        G[(p,1)].append(v)
    return G
def graded_toral(F,x):
    G={(p,q):[] for p in range(8) for q in range(2)}
    for k,r in enumerate(R):
        v=sum(Fr(r[i],2)*x[i] for i in range(8))%1
        G[(int(8*v)%8, 0 if all(c%2==0 for c in r) else 1)].append({('e',k):1})
    for i in range(8): G[(0,0)].append({('h',i):1})
    return G
def battery(F,G):
    keys=sorted(G); out=[]
    for i,a in enumerate(keys):
        for b in keys[i:]:
            out.append(F.rank([F.br(u,v) for u in G[a] for v in G[b]]))
    return tuple(out)


# ======================= referee checks =======================
import time
T0=time.time()
def log(*a): print(*a,flush=True)
check_jacobi(20000)
log('Jacobi identity on 20000 random basis triples: ok')
h=Fr(1,2)
z=[Fr(1)]+[Fr(0)]*7                         # z = e1 mod Lambda (order 2, fixed by Omega)
D=[Fr(x,4) for x in (1,1,-1,-1,1,1,-1,-1)]  # invisible cocycle d(P), d(s)=0
r1=[h]*8; r2=[h*(-1)**i for i in range(8)]; e2=[Fr(2)]+[Fr(0)]*7
def bits(lam): return tuple(int(sum(x*y for x,y in zip(lam,t)))%2 for t in (r1,r2,e2))
reps={}
for c in product(range(2),repeat=8):
    lam=[sum(Fr(c[k])*B[k][i] for k in range(8)) for i in range(8)]
    reps.setdefault(bits(lam),lam)
assert len(reps)==8
def sec_(dP,eps_,dl):
    X=compose(torus([a+eps_*b for a,b in zip(dP,z)]),X0)
    Y=compose(torus([dl*b for b in z]),Y0)
    assert compose(compose(X,Y),compose(inverse(X),inverse(Y)))[1]==[0]*240
    assert power(X,8)[1]==[0]*240 and compose(Y,Y)[1]==[0]*240
    return X,Y
def same(g1,g2): return g1[0]==g2[0] and g1[2]==g2[2] and all((a-b)%1==0 for a,b in zip(g1[1],g2[1]))
def conj(t,g): return compose(compose(torus(t),g),torus([-x for x in t]))
# ---- Step 2: one torus conjugation on the whole preimage of <P^2,s>
t2=[Fr(x,2) for x in (0,1,0,0,0,1,0,0)]
tau=[Fr(k,7) for k in range(8)]
for bt,lam in reps.items():
    for eps_,dl in product(range(2),repeat=2):
        X,Y=sec_([x/2 for x in lam],eps_,dl)
        X2,Y2=sec_([x/2+y for x,y in zip(lam,D)],eps_,dl)
        assert same(conj(t2,power(X,2)),power(X2,2)) and same(conj(t2,Y),Y2)
        assert same(conj(t2,compose(torus(tau),power(X,2))),compose(torus(tau),power(X2,2)))
log('Step 2: t=(e2+e6)/2 conjugates every pair on <P^2,s>, with scalar twists and extra toral values')
# ---- Step 3: E8-conjugacy classes of the 8 sections at each graph branch chi=(eps,delta)
PTS=T8_alcove_points(); TSP={x:toral_spectrum(x) for x in PTS}
log('elements of T[8] modulo W(D8) x Lambda:',len(PTS))
Fs=[Fp(12289),Fp(65537)]
BAT={}
def tbat(x):
    if x not in BAT: BAT[x]=tuple(battery(F,graded_toral(F,x)) for F in Fs)
    return BAT[x]
def leq(a,b): return all(all(u<=v for u,v in zip(p,q)) for p,q in zip(a,b))
CLS={}
for eps_,dl in product(range(2),repeat=2):
    for bt in sorted(reps):
        X,Y=sec_([x/2 for x in reps[bt]],eps_,dl)
        sp=joint_spectrum(X,Y)
        cands=[x for x in PTS if TSP[x]==sp]
        assert cands
        if len(cands)==1: m=cands[0]
        else:
            sb=tuple(battery(F,graded_section(F,X,Y)) for F in Fs)
            match=[x for x in cands if tbat(x)==sb]
            assert len(match)==1
            # rigour: toral batteries are exact; mod-p section ranks are <= char-0 ranks,
            # so incomparability of candidate batteries pins the true candidate
            for x in cands:
                if x!=match[0]: assert not leq(tbat(match[0]),tbat(x))
            m=match[0]
        dims=(sum(v for (p,q),v in sp.items() if p==0), sp[(0,0)])
        CLS[(eps_,dl,bt)]=(m,dims)
        log('chi',(eps_,dl),'bits',bt,'candidates',len(cands),'dim Z(X), Z(X,Y)',dims,'%ds'%(time.time()-T0))
split={}
for eps_,dl in product(range(2),repeat=2):
    sp=[(a,b) for a,b in product(range(2),repeat=2) if CLS[(eps_,dl,(a,b,0))][0]!=CLS[(eps_,dl,(a,b,1))][0]]
    classes={CLS[(eps_,dl,bt)][0] for bt in reps}
    # different exteriors never merge
    assert all(CLS[(eps_,dl,(a,b,c))][0]!=CLS[(eps_,dl,(a2,b2,c2))][0]
               for a,b,c in reps for a2,b2,c2 in reps if (a,b)!=(a2,b2))
    assert len(sp)==1 and len(classes)==5
    split[(eps_,dl)]=sp[0]
    e=[CLS[(eps_,dl,sp[0]+(c,))][1] for c in range(2)]
    assert e==[(36,20),(36,20)]          # intrinsic recognition of the split pair
log('split pair at each graph branch (relative to this base section):',split)
a0,b0=split[(0,0)]
assert all(split[(e_,d_)]==((a0+e_)%2,(b0+e_+d_)%2) for e_,d_ in split)
log('affine rule: split pair = base + (eps, eps+delta); bijective in chi; each graph gives 5 tuples')
# full product Omega x C2 contains all four graphs, so it separates all four pairs
# ---- Steps 4-5: subgroup images and degree costs
Qg=[(i,j,k) for i in range(8) for j in range(2) for k in range(2)]
def qadd(a,b): return ((a[0]+b[0])%8,(a[1]+b[1])%2,(a[2]+b[2])%2)
def qclose(gens):
    H={(0,0,0)}; fr=[(0,0,0)]
    while fr:
        x=fr.pop()
        for g in gens:
            y=qadd(x,g)
            if y not in H: H.add(y); fr.append(y)
    return frozenset(H)
subs={qclose(g) for n in range(4) for g in product(Qg,repeat=n)}
assert len(subs)==38
def contrib(H):
    if len({(a,b) for a,b,c in H})<16: return 0                 # proper Weyl projection: nothing
    if len(H)==32: return 15                                    # full product: all four
    e_=next(c for a,b,c in H if (a,b)==(1,0)); d_=next(c for a,b,c in H if (a,b)==(0,1))
    a,b=split[(e_,d_)]; return 1<<(2*a+b)                       # graph: exactly one pair
reach={0:{None}}
for n in range(1,13):
    Rn=set()
    for m in range(1,n+1):
        local={contrib(H) for H in subs if m%(32//len(H))==0}  # index divides local degree
        for A in reach[n-m]:
            for Lc in local: Rn.add(Lc if A is None else A|Lc)
    reach[n]=Rn
cost={S:min(n for n in range(1,13) if S in reach[n]) for S in range(16)}
bytuples={}
for S,c in cost.items():
    tt=4+bin(S).count('1'); bytuples[tt]=min(bytuples.get(tt,99),c)
assert bytuples=={4:2,5:2,6:4,7:6,8:1}
assert all(reach[n]=={15} for n in range(1,13,2))               # odd degree: all four pairs
assert [n for n in range(1,13) if len(reach[n])==16]==[6,8,10,12]
log('least relative degree by number of tuples:',dict(sorted(bytuples.items())))
log('odd relative degree always gives 8 tuples; all 16 subsets occur exactly in even degrees >= 6')
# ---- Step 6 (l=2): conjugators are toral, so only the Weyl projection matters
log('all checks passed in %ds'%(time.time()-T0))
