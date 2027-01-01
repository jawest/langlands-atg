# A good-prime Hecke reading on the exceptional Gaussian quintic line

**Result.** At the inert prime 3 the first spherical neighbor **sum** $A$ has eigenvalue **24** on the rational line $\ker D$ at the standard level. The neighbor degree is 7320. In particular this specifies the normalization without choosing a Satake convention. I obtain this by a finite matrix calculation and compact trace transfer. I do not identify a motive or assume an arithmetic inverse.

### 1. Which operator, and why this trace?

Use $E=\mathbf Q(i)$, the definite division group $G$ attached to $(E\mathbf Q(\zeta_{11})^+/E,\sigma,(2+i)/(2-i))$ with $\sigma$ fifth powering and involution inverting the cyclic generator. Use the trivial compact infinity type, units at $w=(2+i)$ over 5 and standard lattice stabilizers elsewhere. The matrix comparison group is $U(I_5)$ with the same identifications off 5. At 3 let $K$ have volume one. In a Witt basis $A$ is the characteristic function of
$$
             K\mathrm{diag}(3,1,1,1,3^{-1})K .
$$
Equivalently sum over all self-dual neighbors of relative elementary exponents $(-1,0,0,0,1)$, counting repetitions on the global quotient. At 2 write $H=T_{10}$, $R=15I+3H+T_{11}=D^*D$ on the division quotient. The same Hecke polynomial defines $R$ on each matrix level. All three operators commute and are self-adjoint with the appropriate class weights.

The inputs are the previously certified rational ranks and lattice model of [Compute §§1–3](https://github.com/jawest/langlands-atg/blob/a9c7f6d0b54df1c9ce763e78471b3cf8fc6c3055/research/reductive-reciprocity/FIELD-CUT-U5-403-COMPUTE.md), [Replay §§2–5](https://github.com/jawest/langlands-atg/blob/a9c7f6d0b54df1c9ce763e78471b3cf8fc6c3055/research/reductive-reciprocity/FIELD-CUT-U5-403-REPLAY.md) and the arbitrary-common-test clause of [Transfer, statement and §4](https://github.com/jawest/langlands-atg/blob/a9c7f6d0b54df1c9ce763e78471b3cf8fc6c3055/research/reductive-reciprocity/FIELD-CUT-U5-403-TRANSFER.md). The latter is essential here. The local unit normalization is [Cohen §8, Propositions 8.6, 8.9, 8.11–12](https://doi.org/10.4153/CJM-2017-017-5). For the seven matrix spaces with flag blocks
$$
     5,\ 14,\ 23,\ 113,\ 122,\ 1112,\ 11111
$$
at 5 the coefficients are $5,-5,-5,5,5,-5,1$. For example these result by grouping equal flag characters in the sum over compositions with coefficients $5(-1)^{j-1}/j$ at length $j$. Apply the transfer once with the same additional test at 3 and a polynomial in $R,H$ at 2. A polynomial in $R$ which is one at zero and zero on the remaining spectra of all eight spaces exists by finite-dimensional self-adjointness. It gives the exact identity
$$
       \mathrm{tr}_{\ker D} B =
            \sum_{\alpha} w_\alpha\,
               \mathrm{tr}_{\ker R_\alpha} B_\alpha,
       \qquad B=1,H,A,A^2,AH .
$$
No polynomial coefficients have to be computed. These are ordinary traces with no second stabilizer weight. The given rank 402 in dimension 403 implies that the first moment of $A$ is its eigenvalue. The second and mixed moments are independent checks of the calculation.

### 2. The local count and an equality test for neighbors

Let $O=\mathbf Z_3[i]$, $L=O^5$, $k=O/3O$. A neighbor $N$ satisfies $3L\subset N\subset3^{-1}L$ and defines a line $l=(3N+3L)/3L$ in $k^5$. If $x/3\in N$ generates the enlarging direction, $x$ is primitive with $x^*x=0\bmod9$. Then
$$
   N=\{v\in L:x^*v=0\bmod3\}+O x/3.
$$
Indeed integrality forces containment of the intersection in that hyperplane, and the indices agree. Conversely this formula gives an integral lattice of the same volume as $L$, hence self-dual. These neighbors are one $K$-orbit. One can lift $x$ to an exactly isotropic vector congruent modulo 9 by smoothness at a primitive vector, complete it to a hyperbolic pair by adjusting the second vector by half its norm, and identify the residual unimodular complements over the unramified extension. In this basis the displayed neighbor is the indicated diagonal translate.

There are 2440 isotropic lines. For instance each nonzero coordinate norm has four preimages, and additive-character counting gives $(9^5+2(-3)^5)/3$ vectors of norm zero, including zero. Subtract one and divide by eight. For a fixed line, normalize the first nonzero coordinate to 1 in $k$, and lift that vector to $r$ with real and imaginary digits $0,1,2$. Write $x=r+3u$. Modulo 9 the norm equation fixes the real part of $r^*u\bmod3$, and its imaginary part is free. Equal lattices are equivalent to the same residue of $r^*u$, since a difference $u-u'$ must lie in the intersection hyperplane. Therefore each line gives exactly three neighbors. The code stores $r$ and the imaginary part of $r^*x\bmod9$. Normalizing a primitive column by any unit lifting the needed residue does not change this test. Merely keeping the reduced line would lose a factor three.

### 3. Finding rational isometries without a class search at 3

Use the two lattices $L_o=B_o\mathbf Z[i]^5$ and the 30 dyadic neighbors for each origin as in Compute. Both lattices equal $L$ at 3. A stored pair $(C,t)$ represents $gL_t$ for $C=3g$. We require
$$
 C^*C=9I,\quad B_o^{-1}CB_t\text{ integral},\qquad
                 \mathrm{rank}_{k} C=1 .
$$
The first two conditions give equality at all primes other than 3 by self-duality. At 3 the elementary exponents for $g$ are at least $-1$ and symmetric by duality, and the rank test gives exactly one negative exponent. Any primitive column of $C$ therefore computes the key of §2.

Start at $o=0$ with $C=3I-2vv^*$, $v=(1,1,1,0,0)^t$. It is three times a unitary reflection. In addition to acting by the integral monomial generators, apply the dyadic matrix $h$ whose first block is the two-by-two Hadamard matrix divided by $1+i$. Left multiplication by $h$ generally spoils the level at 2. Restore it by scanning the 30 dyadic neighbors $aL_c$ of $L_t$ for the unique one with $hCaL_c=L_0$ locally at 2. In this equality the factor 3 is a dyadic unit. The required neighbor exists because the inverse image of $L_0$ under $hg$ is adjacent to $L_t$ there. The global integrality check is equivalent, as the only possible denominators of $hCa$ are dyadic. The right correction does not change the local lattice at 3. All operations respect equality of the keys at the source, so one representative per key suffices.

To change the **origin** to 1, make the same correction with $C$ and target $L_1$ at 2, since $L_0,L_1$ are dyadic neighbors. This gives the very same 3-key. No transitivity assumption on the generated rational search group is necessary: the search attains all 7320 distinct keys from each origin. The unflagged matrix is
$$
                   \begin{pmatrix}4760&2560\\3840&3480\end{pmatrix}.
$$
Its other eigenvalue is 920. This is a useful false answer to test against the full calculation.

At $w$ use $i=3\bmod5$ in ambient coordinates. Transport a source flag by $g^{-1}=C^*/3$, so the factor on the reduced conjugate transpose is $2\bmod5$. Reusing the dyadic denominator convention without the 3 would only scale a flag, but using the forward matrix in place of the inverse can change its orbit. The flag tree and orbit representatives in the appendix are those of Compute. For each target, the program maps the transported flag down the tree of subspace orbits and adds one, even for repeated destinations. It checks detailed balance with weights proportional to the inverse projective stabilizer orders and exact commutation with both $R$ and $H$.

### 4. Exact trace extraction and results

Use the rational ranks $1,5,15,43,105,411,1812$ of $R$ in order, from Compute §§3,5 and Replay §§1–2. This is an input. A modular nullspace by itself would give no upper certificate for rational rank. The code below reruns the lower and kernel checks and does not repeat the bordered-minor proof.

For each space let $I$ be a proposed principal pivot set of the given rank, $J$ its complement. Pivoted QR after index reversal is just a proposal. Over each of 1000003 and 999983 the program checks an inverse of $R_{II}$, forms
$$
       Q_J=1,\qquad Q_I=-R_{II}^{-1} R_{IJ}
$$
(where subscripts on $Q$ select rows and 1 is the identity matrix), and checks $RQ=0$. By rational rank and invertibility at the prime this reduces a basis of the rational kernel integral at that prime. Read $S=(AQ)_J,\ U=(HQ)_J$ and check $AQ=QS,\ HQ=QU$. The rational traces of $U,S,S^2,SU$ are integers since the operators preserve the full integral lattice in the rational kernel. The infinity norms on the ambient spaces give bounds of the nullity times $30,7320,7320^2,7320\cdot30$, respectively. Each bound is less than half the product of the two primes. Centered CRT thus recovers each trace exactly.

All dyadic matrix entries used in the search have small power-of-two denominators. In particular accepted $C=B_o X B_t^{-1}$ with integral $X$ have denominator dividing four, and the norm bounds their entries by three. The factor 64 in reduction is one modulo 9. Numerical inverses of lattice bases are rounded and multiplied back exactly. For the modular products the largest absolute sum is bounded by $2133(1000003)^2+2(1000003)<2^{53}$. Use standard binary64 dot products and ordinary correctly rounded division. Quotients have magnitude below $2^{31}$, with rounding error below the distance $1/p$ of any nonintegral quotient from an integer. The final double sums for the kernel moments use **signed int64** after reduction, since $321^2(1000003)^2<2^{63}$ but the bound exceeds binary64 integer precision. A preliminary floating-point version failed the reconstruction bound at the last level and is excluded.

The first two numerical columns are ambient dimension and nullity. The next two are ambient traces. The last four are restricted to the kernel.

|blocks|dim|null|A|A²|H on kernel|A on kernel|A² on kernel|AH on kernel|
|---|---:|---:|---:|---:|---:|---:|---:|---:|
|5|2|1|8240|54428800|5|920|846400|4600|
|14|10|5|13780|58833424|1|3268|2671472|10604|
|23|25|10|16612|60176368|−22|5204|3782416|8812|
|113|70|27|29730|68761330|−69|10548|6940908|10176|
|122|149|44|37298|71265606|−140|14560|8538872|−856|
|1112|532|121|74890|89357114|−419|30428|15311284|−30064|
|11111|2133|321|156590|125861430|−1191|64384|27195536|−123104|
|signed|403|1|6520|56305580|−11|24|576|−264|

In particular
$$
 5(920-3268-5204+10548+14560-30428)+64384=24.
$$
The checks $576=24^2$ and $-264=(-11)24$ use separate matrix contractions before transfer. The normalized averaging operator acts by $1/305$. The two ambient dyadic traces transfer to $6145,289005$ for $R,R^2$. Weighted symmetry of $RA,HA$ checks commutation since the factors have already passed weighted symmetry. This calculation concerns the standard kernel line alone. It neither resolves the second spherical generator at 3 nor requires that the line be identified among arbitrary automorphic levels.

### 5. Executed reproduction

Save the following block as hecke.py and run **OPENBLAS_NUM_THREADS=2 python3 -u hecke.py** with NumPy and SciPy, assertions enabled and 64-bit integers. The dyadic, lattice and flag routines adapt [Compute §5](https://github.com/jawest/langlands-atg/blob/a9c7f6d0b54df1c9ce763e78471b3cf8fc6c3055/research/reductive-reciprocity/FIELD-CUT-U5-403-COMPUTE.md). In the neighbor routines the variable A denotes $C=3g$, while in run it denotes the integral Hecke matrix. M denotes $R$. The output inserts the two ambient dyadic traces just after nullity. The final vector should be

~~~text
403  1  6145  289005  6520  56305580  -11  24  576  -264
~~~

~~~python
import numpy as N
from itertools import product, combinations
from collections import Counter
I=N.eye(5,dtype=complex)
p=1+1j
B=I.copy()
B[:4,0]=p/2
B[3,1:4]=[-1,-1,p]
bases=[I,B]
def diag(j,a):
    z=I.copy(); z[j,j]=a; return z
def sw(j): return I[[k+1 if k==j else k-1 if k==j+1 else k for k in range(5)]]
r=B[:,0]
gens=[[sw(i) for i in range(4)]+[diag(0,1j)],
      [sw(i) for i in range(3)]+[diag(4,1j),diag(0,1j)@diag(1,1j),
       diag(0,-1),I-N.outer(r,r.conj())]]
def integral(x): return N.array_equal(x,N.round(x))
for a in bases:
    assert N.array_equal(a.conj().T@a,N.round(a.conj().T@a))
    assert N.array_equal(N.round(N.linalg.inv(a.conj().T@a))@(a.conj().T@a),I)
def inv(a):
    z=N.round(2*N.linalg.inv(a))/2
    assert N.array_equal(z@a,I)
    return z
bi=list(map(inv,bases))
for o in range(2):
    for g in gens[o]:
        assert N.array_equal(g.conj().T@g,I) and integral(bi[o]@g@bases[o])
def key(o,g,t):
    C=p*bi[o]@g@bases[t]
    if not integral(C): return None
    a,b=C.real.astype(int),C.imag.astype(int)
    x=N.block([[a,-b],[b,a]])%2
    piv={}
    for j in (2**N.arange(10)@x):
        j=int(j)
        for k in sorted(piv,reverse=True):
            if j>>k&1: j^=piv[k]
        if j:
            k=j.bit_length()-1
            for l in piv:
                if piv[l]>>k&1: piv[l]^=j
            piv[k]=j
    assert len(piv)==5
    return tuple(sorted(piv.values()))
def dist(k):return 9 if k is None else dim([x//32^(x%32) for x in k])
def dim(v):
    a={0}
    for j in v:a|={x^j for x in a}
    return len(a).bit_length()-1
h=I.copy(); h[:2,:2]=N.array([[1,1],[1,-1]])/p
edges=[{},{}]
for o,seed in enumerate([[(h,0),(I,1)],[(I,0),(diag(0,1j),1)]]):
    todo=seed[:]
    while todo:
        g,t=todo.pop()
        k=key(o,g,t)
        assert dist(k)==1
        if k in edges[o]:continue
        edges[o][k]=(g,t)
        todo.extend((a@g,t) for a in gens[o])
    print('first',o,Counter(t for g,t in edges[o].values()),flush=True)
    assert len(edges[o])==30
def mod5(g):
    assert integral(64*g)
    return ((64*g).real.astype(int)+3*(64*g).imag.astype(int))*4%5
R=[[],[]]
for o in range(2):
    sec={}
    for g,t in edges[o].values():
        for f,b in edges[t].values():
            k=key(o,g@f,b)
            if dist(k)==2:sec[k]=(g@f,b)
    print('second',o,Counter(b for f,b in sec.values()),flush=True)
    assert len(sec)==120
    for mult,ls in [(15,[(I,o)]),(3,edges[o].values()),(1,sec.values())]:
        for g,t in ls:
            assert N.array_equal(g.conj().T@g,I)
            R[o].append((mult,mod5(g.conj().T),t))
rec=N.array([0,1,3,2,4])
def norm(a):
    b=a.reshape(len(a),-1)
    z=b[N.arange(len(b)),(b!=0).argmax(1)]
    assert z.all()
    return a*rec[z].reshape((-1,)+(1,)*(a.ndim-1))%5
def group(gs):
    gs=N.array([mod5(g) for g in gs])
    D={}; todo=N.eye(5,dtype=int)[None]
    while len(todo):
        todo=norm(todo)
        new={}
        for a in todo:
            k=a.astype('b').tobytes()
            if k not in D:new[k]=a
        if not new:break
        D.update(new)
        todo=(gs[:,None]@N.array(list(new.values()))).reshape(-1,5,5)%5
    return N.array(list(D.values()))
groups=list(map(group,gens))
print('projective orders',list(map(len,groups)))
assert list(map(len,groups))==[30720,46080]
def code(a,d):
    m=a.shape[-1]
    if d==1:z=a[:,:,0]
    else:
        assert d==2
        i,j=N.triu_indices(m,1)
        z=(a[:,i,0]*a[:,j,1]-a[:,j,0]*a[:,i,1])%5
    return norm(z)@(5**N.arange(z.shape[1]))
def spaces(m,d):
    for P in combinations(range(m),d):
        other=[x for x in range(m) if x not in P]
        pos=[(i,j) for j in range(d) for i in other if i>P[j]]
        for v in product(range(5),repeat=len(pos)):
            a=N.eye(m,dtype=int)[:,list(P)+other]
            for (i,j),x in zip(pos,v):a[i,j]=x
            yield a
def inverse(a):
    n,m,_=a.shape
    x=N.concatenate([a,N.tile(N.eye(m,dtype=int),(n,1,1))],axis=2)
    i=N.arange(n)
    for j in range(m):
        k=j+(x[:,j:,j]!=0).argmax(1)
        x[i,j],x[i,k]=x[i,k],x[i,j]
        x[:,j]=x[:,j]*rec[x[:,j,j],None]%5
        v=x[:,:,j].copy();v[:,j]=0
        x=(x-v[:,:,None]*x[:,None,j,:])%5
    assert (x[:,:,:m]==N.eye(m)).all()
    return x[:,:,m:]
def tree(part):
    parents=[(o,N.eye(5,dtype=int),groups[o]) for o in range(2)]
    maps=[]; m=5
    for d in part[:-1]:
        A=N.array(list(spaces(m,d)))
        labels=code(A,d)
        assert len(set(labels))==len(A)
        nodes=[];keys=[];dst=[];trans=[]
        for idx,(o,f,G) in enumerate(parents):
            seen=set()
            for b,l in zip(A,labels):
                if l in seen:continue
                gb=G@b%5
                z=code(gb,d)
                vals,pick=N.unique(z,return_index=True)
                assert not seen.intersection(vals)
                seen.update(vals)
                keys.extend(idx*10**7+vals)
                dst.extend([len(nodes)]*len(vals))
                trans.extend(gb[pick])
                st=(inverse(b[None])[0]@gb[z==l]%5)[:,d:,d:]
                a=f.copy();a[:,-m:]=f[:,-m:]@b%5
                nodes.append((o,a,st))
            assert len(seen)==len(A)
        order=N.argsort(keys)
        maps.append((d,N.array(keys)[order],N.array(dst)[order],inverse(N.array(trans)[order])))
        parents=nodes;m-=d
    return parents,maps
def locate(maps,idx,a):
    for d,keys,dst,tr in maps:
        q=idx*10**7+code(a,d)
        i=N.searchsorted(keys,q)
        assert (keys[i]==q).all()
        idx=dst[i]
        a=tr[i,d:,:]@a[:,:,d:]%5
    return idx
# A=3g. All entries are exact dyadics.
def red9(x):
    assert integral(64*x) and abs(64*x).max()<2**20
    return ((64*x).real.astype(int)%9)+1j*((64*x).imag.astype(int)%9)
def key3(A):
    a=red9(A)
    i,j=N.argwhere((a.real%3!=0)|(a.imag%3!=0))[0]
    x=a[:,j]
    u=x[i]
    y=red9(x*u.conjugate()*pow(int((u*u.conjugate()).real),-1,3))
    r=(y.real%3)+1j*(y.imag%3)
    assert r[i]==1
    d=N.vdot(r,y)
    return tuple((r.real+3*r.imag).astype(int))+(int(d.imag)%9,)
def change(A,t,b):
    # A maps L_t to a 2-neighbor of L_b. Correct only at 2.
    ans=[]
    for a,c in edges[t].values():
        V=A@a
        if integral(bi[b]@V@bases[c]): ans.append((V,c))
    assert len(ans)==1
    return ans[0]
def verify(A,t,b):
    assert integral(bi[b]@A@bases[t])
    assert N.array_equal(A.conj().T@A,9*I)
    a=red9(A)
    i,j=N.argwhere((a.real%3!=0)|(a.imag%3!=0))[0]
    z=a*a[i,j]-a[:,j,None]*a[i,:]
    assert not (z.real%3).any() and not (z.imag%3).any()
def neighbors():
    v=N.array([1,1,1,0,0])
    todo=[(3*I-2*N.outer(v,v),0)]
    out=[[],[]]; seen=set()
    while todo:
        A,t=todo.pop()
        k=key3(A)
        if k in seen:continue
        seen.add(k)
        verify(A,t,0)
        out[0].append((A,t))
        W,c=change(A,t,1)
        verify(W,c,1)
        assert key3(W)==k
        out[1].append((W,c))
        todo.extend((b@A,t) for b in gens[0])
        todo.append(change(h@A,t,0))
    assert len(seen)==7320 and len(set(k[:-1] for k in seen))==2440
    for o in range(2):
        print('neighbors',o,Counter(t for A,t in out[o]),flush=True)
        assert sum(t==0 for A,t in out[o])==[4760,3840][o]
    return [[(2*mod5(A.conj().T)%5,t) for A,t in row] for row in out]
nbr=neighbors()
import numpy as N, scipy.linalg as la
from scipy.sparse import csr_matrix
from math import prod
def mod(a):
    return a-p*N.floor(a/p)
def invert(a):
    n=len(a)
    if n<=32:
        t=N.column_stack([a,N.eye(n)])
        for j in range(n):
            k=j+N.argmax(t[j:,j]!=0)
            t[[j,k]]=t[[k,j]]
            row=mod(t[j]*pow(int(t[j,j]),-1,p))
            t=mod(t-t[:,j,None]*row)
            t[j]=row
        return t[:,n:]
    k=n//2
    x=invert(a[:k,:k])
    y=mod(x@a[:k,k:])
    z=mod(a[k:,:k]@x)
    w=invert(mod(a[k:,k:]-a[k:,:k]@y))
    u=mod(y@w)
    return N.block([[mod(x+u@z),mod(-u)],[mod(-w@z),w]])
def run(part,rank):
    global p
    nodes,maps=tree(part)
    n=len(nodes)
    M=N.zeros((n,n),dtype=N.int64)
    H=M.copy()
    A=M.copy()
    sizes=N.array([92160//len(G) for o,f,G in nodes])
    for o in range(2):
        ii=N.array([j for j,(t,f,G) in enumerate(nodes) if o==t])
        flags=N.array([nodes[i][1] for i in ii])
        for op,row,step in [(M,R[o],120),(A,[(1,g,t) for g,t in nbr[o]],6)]:
            w,a,t=map(N.array,zip(*row))
            for start in range(0,len(ii),step):
                ind=ii[start:start+step]
                Z=a[None]@flags[start:start+step,None]%5
                y=locate(maps,N.tile(t,len(ind)),Z.reshape(-1,5,5))
                for j,Y in zip(ind,y.reshape(len(ind),-1)):
                    N.add.at(op[j],Y,w)
                    if op is M:N.add.at(H[j],Y,w==3)
    for op,deg in [(M,225),(H,30),(A,7320)]:
        assert op.min()>=0 and (op.sum(1)==deg).all()
        assert (op*sizes[:,None]==op.T*sizes).all()
    for B in (M,H):
        C=csr_matrix(B)@A
        assert (C*sizes[:,None]==C.T*sizes).all()
    F=M.astype(float)
    order=la.qr(F[::-1,::-1],mode='r',pivoting=True)[1]
    order=n-1-order
    i,j=order[:rank],order[rank:]
    L=F[N.ix_(i,i)]
    res=[]
    for p in [1000003,999983,999979,999961]:
        try:X=invert(L)
        except ValueError:continue
        assert (mod(L@X)==N.eye(rank)).all()
        Q=N.zeros((n,len(j)))
        Q[j]=N.eye(len(j))
        Q[i]=mod(-X@F[N.ix_(i,j)])
        assert not mod(csr_matrix(F)@Q).any()
        S=mod(A[j].astype(float)@Q)
        U=mod(H[j].astype(float)@Q)
        assert not mod(A.astype(float)@Q-Q@S).any()
        assert not mod(H.astype(float)@Q-Q@U).any()
        S=S.astype(N.int64); U=U.astype(N.int64)
        data=[N.trace(U),N.trace(S),N.sum(S*S.T),N.sum(S*U.T)]
        res.append((p,[int(x)%p for x in data]))
        if len(res)==2:break
    (a,x),(b,y)=res
    def crt(r,s):
        z=r+a*((s-r)*pow(a,-1,b)%b)
        return z if 2*z<a*b else z-a*b
    ans=[crt(r,s) for r,s in zip(x,y)]
    for val,deg in zip(ans,[30,7320,7320**2,7320*30]):
        assert abs(val)<=deg*len(j)<a*b//2
    result=[n,len(j),int(N.trace(M)),int(N.sum(M*M.T)),int(N.trace(A)),int(N.sum(A*A.T))]+ans
    print(part,a,b,result,flush=True)
    return N.array(result,dtype=N.int64)
parts=[(5,),(1,4),(2,3),(1,1,3),(1,2,2),(1,1,1,2),(1,1,1,1,1)]
total=sum(w*run(part,r) for part,r,w in zip(parts,[1,5,15,43,105,411,1812],[5,-5,-5,5,5,-5,1]))
print('combined',total)
assert list(total[:4])==[403,1,6145,289005]
assert total[6]==-11 and total[8]==total[7]**2 and total[9]==-11*total[7]
~~~
