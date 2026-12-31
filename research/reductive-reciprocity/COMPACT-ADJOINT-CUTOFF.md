# The exact compact cutoff is six, not seven

**Review draft.** For the pair-moment hierarchy of [Aligned adjoints §§2–6,8](https://github.com/jawest/langlands-atg/blob/ba79d449a40974ab6ceaed610f64106032f3d7f7/research/reductive-reciprocity/ALIGNED-ADJOINT-MOMENTS.md), with the additional triple moment, the threshold drops by one if the triples are confined to the tempered interval. This is an exact statement about a moment method. It does not prove temperedness, or the existence of symmetric-power lifts for Maass forms.

## The two sides

Set $q_0=1$, $q_1=X$, $q_{j+1}=(X-1)q_j-q_{j-1}$. For three labels write $M_{ij}$ for the average of $q_i(X_a)q_j(X_b)$ over six ordered pairs $a\ne b$, and $T=X_0 X_1 X_2$. Given probability laws supported on $[-1,3]^3$, or positive measures there with total masses tending to one, impose

$$
 E M_{i0}\to0\ (1\le i\le 2d),\quad
 E M_{ij}\to0\ (1\le i\le j\le d),\quad E T\to0.
$$

* At $d=6$ the lower limiting mass of pairwise distinct triples is at least $5000/272127169$. The constant is not optimized.
* At $d=5$ a rational 27-orbit law satisfies every limit exactly and has **no** pairwise distinct triples. Equal adjoint traces remain equal at all powers. Indeed $X=1+u+u^{-1}$ determines the reciprocal pair.

Thus the cutoff for these data on the compact domain is exactly six. This does not contradict the 35-orbit law for six in the earlier paper: that support goes up to $51/16>3$. Nor does one get this result on dropping $E T=0$: the earlier 34-orbit law is compact.

## Upper certificate

Let $P$ be the linear combination given by the integer list C in the replay below, in order $M_{i0}$ for $i=0,\dots,12$, then $M_{ij}$ for $1\le i\le j\le6$ lexicographically, then $T$. Its limiting mean is $-10000$. We verify $3P(x,x,y)\ge0$ on the entire compact square. The polynomial is symmetric, so this covers every triple with a repeated value. On the whole cube $|q_i|\le 2i+1$ by the unit-circle sum. The triangle inequality gives $|P|\le544254338$. Thus $P\ge-544254338\,1_{\mathrm{distinct}}$, which proves the bound.

For the exact positivity test substitute $x=4t-1,y=4s-1$ and use the tensor Bernstein basis of bidegree $(12,12)$. The coefficient of the $i$th basis function in $t^j$ is $\binom ij/\binom{12}j$. We scale each axis by $12!$ to stay integral. The same-variable terms use $q_i q_j=\sum_{k=|i-j|}^{i+j}q_k$. Subdivide alternately at midpoints by de Casteljau, scaling each split by $2^{12}$, until every coefficient is nonnegative. This certifies the full square, not a sampled grid. The replay visits 188 terminal rectangles, maximum split depth 14.

## Lower witness

For each pair $(i,j)$ in pts below, uniformly permute $(x,x,y)$ where $x=i/12-1,\ y=j/12-1$. The 27 masses are the unique rational solution of the 27 displayed moment constraints including normalization. The check solves the system, verifies strict positivity and substitutes the answer back into every constraint. The smallest mass is about $0.0004121$.

The distribution is permutation invariant; the symmetrized pair constraints therefore hold for each ordered pair, and the diagonal Gram relations follow from the same-variable product formula. One can choose independent fair signs for $t_i=\pm\sqrt{1+X_i}$. For example, the two mixed traces $t_i X_j,t_i X_k$ for different remaining indices have cross mean $E(X_jX_k+T)=0$ and unit squared norms. Distinct first labels are orthogonal by the signs. This is not a construction of global forms or their functional equations.

## Conditional prime application

Under the aligned hypotheses of the linked paper, add $C_3$ through $C_6$ (cuspidal normalized even powers through symmetric degree **12**) and temperedness at good primes in the tested classes. In the pairwise-inequivalent branch through index six, §§2–4 give the required limits for the positive logarithmic sums with powers retained. At the possible index-six coincidence use the separate $1/7$ bound of §4 instead. The contribution from powers $k\ge2$ to bounded indicators is negligible. The conclusion is positive lower **relative Dirichlet density** of separation in the combined type-$U$ test. This does not use $C_7$. The same proof works if, in place of compact support, the mass outside the cube weighted by $1+|P|$ tends to zero. Mere density zero of that exceptional set is not enough for this inference without tail control.

## Exact replay

Python 3.10+, standard library. Linear programming was used only to discover the integers and supports.

~~~python
from math import comb, factorial
from fractions import Fraction as F
from itertools import combinations_with_replacement as pairs
C=[-10000,32224,-568064,-294866,-258416,35893,85347,8498,34619,-2510,-38245,-11633,37111,1397735,-89960,-278868,-509921,-314237,124573,713574,688199,-499881,-504310,-110628,878308,392104,-264358,-383702,683178,362097,-78499,482659,255196,232217,1000000]
# q_j(4t-1), power basis
q=[[1],[ -1,4]]
for i in range(2,13):
    a=q[-1]+[0]
    q.append([4*a[k-1]-2*a[k]-(q[-2]+[0,0])[k] for k in range(i+1)])
def bern(a):
    return [sum(x*comb(i,j)*(factorial(12)//comb(12,j))
                for j,x in enumerate(a) if j<=i) for i in range(13)]
B=list(map(bern,q))
M=[[0]*13 for _ in range(13)]
def add(c,u,v):
    for i,x in enumerate(u):
        for j,y in enumerate(v): M[i][j]+=c*x*y
for i,c in enumerate(C[:13]):
    add(2*c,B[i],B[0]); add(c,B[0],B[i])
for (i,j),c in zip(pairs(range(1,7),2),C[13:-1],strict=True):
    for k in range(j-i,i+j+1): add(c,B[k],B[0])
    add(c,B[i],B[j]); add(c,B[j],B[i])
add(3*C[-1],bern([1,-8,16]),B[1])
def halves(a):
    l=[];r=[]
    while a:
        l.append(a[0]<<(len(a)-1));r.append(a[-1]<<(len(a)-1))
        a=[x+y for x,y in zip(a,a[1:])]
    return l,r[::-1]
def certify(A,k=0):
    if min(map(min,A))>=0:return (1,k)
    assert k<36 and A[0][0]>=0
    a,b=zip(*(halves(r) for r in A))
    m,x=certify(list(zip(*a)),k+1)
    n,y=certify(list(zip(*b)),k+1)
    return m+n,max(x,y)
print('leaves, depth',certify(M))
L=sum(abs(c)*(2*i+1) for i,c in enumerate(C[:13]))
L+=sum(abs(c)*(2*i+1)*(2*j+1) for (i,j),c in zip(pairs(range(1,7),2),C[13:-1]))
L+=27*C[-1]
print('bound',L,'fraction',F(10000,L))
pts=[[11,0],[25,0],[34,0],[39,0],[5,1],[17,1],[15,2],[43,2],[0,5],[1,11],[4,21],[8,21],[2,25],[11,29],[13,31],[5,32],[1,34],[7,36],[3,38],[19,41],[2,43],[20,43],[16,45],[1,47],[32,47],[37,47],[9,48]]
def vals(i):
    x=F(i-12,12)
    a=[1,x]
    for j in range(2,11):a.append((x-1)*a[-1]-a[-2])
    return a
def col(i,j):
    a,b=vals(i),vals(j)
    return [2*x+y for x,y in zip(a,b)]+[a[k]*a[l]+a[k]*b[l]+b[k]*a[l]
        for k,l in pairs(range(1,6),2)]+[3*a[1]**2*b[1]]
H=[list(map(F,r))+[F(3 if i==0 else 0)] for i,r in enumerate(zip(*(col(*p) for p in pts)))]
assert len(H)==len(pts)==27
for i in range(len(H)):
    j=next(k for k in range(i,len(H)) if H[k][i])
    H[i],H[j]=H[j],H[i]
    H[i]=[x/H[i][i] for x in H[i]]
    for k in range(len(H)):
        if i!=k:H[k]=[x-H[k][i]*y for x,y in zip(H[k],H[i])]
w=[r[-1] for r in H]
assert min(w)>0 and sum(w)==1
assert [sum(x*y for x,y in zip(r,w)) for r in zip(*(col(*p) for p in pts))]==[3]+[0]*26
print('positive 27-orbit witness',float(min(w)))
~~~
