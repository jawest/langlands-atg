# Rank 402 for the Gaussian quintic incidence matrix

**Conditional computational draft, pending independent replay.** The number below is obtained by transfer, not direct enumeration of the division group. The numerical certificate and the global transfer identity are separate checks.

## Result

For the standard and opposite special levels of the definite Gaussian quintic division group, the $403$ by $403$ incidence matrix $D$ satisfies
$$
              \mathrm{rank}_{\mathbf Q}D=402,\qquad
              \dim_{\mathbf Q}\ker D=1.
$$
This is an executed computation by compact trace transfer. It does not construct $D$ entry by entry. The transfer and building inputs are identified below. The finite rank certificates use modular inversion and integer bounds on bordered minors. Under the additional packet and arithmetic conclusions of [403 Supports](https://github.com/jawest/langlands-atg/blob/2ccc2c5a3f910826d201ed39a7692d1a4c5b18b8/research/reductive-reciprocity/FIELD-CUT-U5-403-SUPPORTS.md) and [Ratio Test](https://github.com/jawest/langlands-atg/blob/2ccc2c5a3f910826d201ed39a7692d1a4c5b18b8/research/reductive-reciprocity/FIELD-CUT-U5-RATIO-TEST.md), **one** of the 402 noncharacter supports doubles and the other 401 remain single. There are 403 noncharacter tensors in their union over both levels, with the constant giving one more. These are counts of distinct tensors.

Write $E=\mathbf Q(i)$, $M=\mathbf Q(\zeta_{11})^+$ and take the cyclic algebra $(ME/E,\sigma,(2+i)/(2-i))$ with $\sigma$ fifth powering on the real cyclotomic factor. The involution conjugates over $M$ and inverts the cyclic generator. Use the isometry group $G$, trivial infinity, division units at $w=(2+i)$ over 5 and standard Gaussian lattice stabilizers at all other finite places. The comparison group is the definite matrix unitary group $U(I_5)$. At 2 let $T_{ab}$ denote the **sum**, with repetitions, at vector distance $(a,b)$ on the standard special type. Let $H=T_{10}$ and
$$
                      R=15I+3H+T_{11}.
$$
The opposite level changes only the vertex type at 2. By [Ratio Test, §§1–4](https://github.com/jawest/langlands-atg/blob/2ccc2c5a3f910826d201ed39a7692d1a4c5b18b8/research/reductive-reciprocity/FIELD-CUT-U5-RATIO-TEST.md), $R=D^*D$ on the division class space. In brief, the ramified dyadic building has affine type $\widetilde C_2$ with all three panel parameters 2. There are 15 incident opposite vertices, 30 and 120 vertices on the two indicated spheres, one common intermediate vertex at $(1,1)$ by geodesic uniqueness and hence three at $(1,0)$ by row sums. The full lattice stabilizer matters here. See [Yang, §2.4](https://arxiv.org/pdf/2406.16774#page=11) and [Parkinson, Proposition 1.5 and (1.7)](https://arxiv.org/pdf/math/0604058#page=8). On the division quotient stabilizers are scalar units, so both sides have constant class weights.

## 1. Transfer the kernel by traces

Use the compact trace identity of the [spectral audit, §§2–3](https://github.com/jawest/langlands-atg/blob/2ccc2c5a3f910826d201ed39a7692d1a4c5b18b8/research/reductive-reciprocity/FIELD-CUT-U5-SPECTRAL-REFEREE.md), only for the division-unit test. With the two maximal compacts at 5 of volume one, its matrix transfer supported on $GL_5(\mathbf Z_5)$ is the inflation of
$$
                \sum_{\alpha\vDash 5} \frac{5(-1)^{h-1}}h V_\alpha,
                \qquad h=\ell(\alpha).
$$
Here $V_\alpha$ counts fixed flags of successive block sizes $\alpha$ over $\mathbf F_5$. Compare [Cohen, §8, especially Propositions 8.6, 8.9, 8.11–12](https://doi.org/10.4153/CJM-2017-017-5) for Euler–Poincaré transfer and the audit for the factor five, singular terms and the global scalar argument. This is a specific dependency of the numerical rank assertion. A local elliptic transfer alone would not give the trace equality. No inverse Galois theorem or packet classification is used in the rank computation.

For every polynomial $P$ in the commuting spherical operators $R,H$, use $P$ as the common test at 2 with the standard unit as identity. On the matrix side each flag character is the compact conjugation average of a normalized parahoric idempotent: both evaluate at $k$ as the number of fixed cosets. Thus its trace is the trace on the corresponding flag level. The order within a composition does not affect the character. Indeed for two adjacent blocks fix the rest of a stable flag and count stable subspaces of complementary dimensions in the intermediate quotient. Annihilators exchange dimensions for the transpose, which is similar to the original matrix. Summing equal terms gives
$$
 \mathrm{tr}_G(P)=\sum_{\alpha} w_\alpha\mathrm{tr}_{\alpha}(P)
$$
with seven partitions and weights below. In particular the full flag term alone, or an ordinary finite Steinberg alternating sum, would give the wrong answer.

Each $R$ is self-adjoint in its own positive mass inner product. Take a polynomial equal to 1 at zero and zero at all nonzero eigenvalues on the finite collection of spaces. The trace identity applies to this polynomial and also its product with $H$. Consequently **both** nullities and the traces of $H$ on kernels transfer with the same signed weights. There is no subtraction of modular upper bounds here.

| Blocks | Weight | Dimension | tr $R$ | tr $R^2$ | Rank | Nullity | tr $H$ on kernel | Lift steps |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| 5 | 5 | 2 | 225 | 50625 | 1 | 1 | 5 | 1 |
| 14 | −5 | 10 | 567 | 87885 | 5 | 5 | 1 | 3 |
| 23 | −5 | 25 | 857 | 104353 | 15 | 10 | −22 | 6 |
| 113 | 5 | 70 | 2015 | 200429 | 43 | 27 | −69 | 13 |
| 122 | 5 | 149 | 3377 | 266277 | 105 | 44 | −140 | 30 |
| 1112 | −5 | 532 | 10507 | 670829 | 411 | 121 | −419 | 108 |
| 11111 | 1 | 2133 | 37715 | 2017685 | 1812 | 321 | −1191 | 453 |
| Division | | 403 | 6145 | 289005 | 402 | 1 | −11 | |

In particular $5-5(5+10)+5(27+44)-5(121)+321=1$. The constant eigenvalue of $R$ is 225, hence the kernel is entirely nonconstant.

## 2. Building the seven rational matrices

The standard matrix genus consists of two Gaussian lattices $L_0,L_1$ in $E^5$ with respective automorphism orders 122880 and 184320 by [spectral audit, §6.1](https://github.com/jawest/langlands-atg/blob/2ccc2c5a3f910826d201ed39a7692d1a4c5b18b8/research/reductive-reciprocity/FIELD-CUT-U5-SPECTRAL-REFEREE.md). Take $L_0$ standard. Write $\pi=1+i$. For $L_1$ take columns
$$
 r=(\pi/2)(1,1,1,1,0)^t,\quad e_2-e_4,\quad e_3-e_4,\quad \pi e_4,\quad e_5 .
$$
Indeed $\bar\pi r$ is the four-coordinate ones vector, giving also $e_1-e_4$ by subtraction modulo $\pi e_4$. The first four coordinates form the $D_8$ lattice extended by the half vector. The code verifies integral unimodularity and that the displayed generators preserve their lattices. They are monomial on the first lattice. On the second use permutations on four coordinates, the indicated phases and $I-rr^*$. Their projective reductions at $w$, where $i=3$, have orders 30720 and 46080. This attains the upper bounds from the automorphism orders divided by the four scalars. Thus the generated actions on flags are complete.

For each lattice origin $o$ store a neighbor as $(g,t)$ meaning $gL_t$, with $g$ a rational unitary matrix integral and invertible away from 2. If $B_o$ is its displayed basis, form $C=\pi B_o^{-1}gB_t$. Integrality implies that the new lattice lies between $\pi L_o$ and $\pi^{-1}L_o$ by self-duality. Its key is the column span of $C$ modulo 2 in ten binary coordinates, using both columns and their $i$-multiples. This determines the lattice since $\pi^2$ generates $(2)$. The image dimension modulo $\pi$ is the number of negative elementary exponents. By special-vertex Cartan decomposition the exponents are $(-a,-b,0,b,a)$, so dimensions 1 and 2 in this interval detect the two spheres exactly. The code uses reduced binary bases, reducing modulo $\pi$ by XOR of the two halves.

Start at $L_0$ with the two-coordinate Hadamard matrix divided by $\pi$ acting on $L_0$, and with $L_1$ itself. At $L_1$ start with $L_0$ and with the first coordinate of $L_1$ multiplied by $i$. Close under the listed stabilizer generators. The first sphere counts by target, then those obtained by two successive steps retaining only distance $(1,1)$ and deduplicating, are
$$
            \begin{pmatrix}20&10\\15&15\end{pmatrix},\qquad
            \begin{pmatrix}60&60\\90&30\end{pmatrix}.
$$
The row sums exhaust the local sphere sizes. The unequal cross counts are essential: weighting by inverse automorphism orders gives detailed balance. At 5 the incoming flag is unchanged in ambient coordinates, so identifying the neighbor with $L_t$ transports the flag by $g^{-1}=g^*$. The lattice bases themselves need not be applied at 5 since both lattices there are literally standard.

For each partition classify flags in the quotient by the stabilizer of the prefix already chosen. Each next proper step here has dimension one or two. Use normalized coordinates or normalized exterior squares as keys. For a representative adapted basis $b$ and current stabilizer $U$, store an inverse $(ub)^{-1}$ for each distinct next subspace $ub$, $u\in U$. The lower right block of $b^{-1}ub$ for those fixing that subspace gives the next stabilizer action. Keep repetitions in the stabilizer list to retain correct preimage orders. Transport a query adapted basis by the stored inverse, discard the leading rows and columns and iterate. This computes flag orbits without traversing all 22661496 full flags per lattice. The program checks mass symmetry for both operators using reciprocal stabilizer weights.

## 3. Certifying exact ranks

For a suggested rank $s$ take a simultaneous permutation of rows and columns so the matrix is
$$
                  M=\begin{pmatrix}A&B\\ C&E_0\end{pmatrix}
$$
with $A$ of size $s$. Pivoted QR only suggests an index set. Check $AX=I\bmod p$ for $p=1000003$, proving rank at least $s$. To prove the other direction start with $R_0=M_{:,J}$ for the complementary indices $J$ and iterate, in the indicated ordering,
$$
 U_k=X(R_k)_{\rm top}\bmod p,\qquad
 R_{k+1}=(R_k-M_{:,I}U_k)/p
$$
where $I$ indexes $A$. **Check exact divisibility in every row** at every iteration. After $k$ steps the complementary columns are combinations of the first columns modulo $p^k$. Thus every minor bordering $A$ by one row and column is divisible by $p^k$. Stop when $p^{2k}$ exceeds the product of the squared Euclidean lengths of the selected full rows times the largest squared length of a complementary row. Hadamard forces all bordered minors to vanish, so the Schur complement is zero over $\mathbf Q$. The largest test used 453 steps. A single reduction would not suffice.

In kernel coordinates given by the complementary entries, $H$ acts modulo $p$ as
$$
                  H_{JJ}-H_{JI}XB .
$$
Indeed $A$ is invertible over the localization at $p$ and $H$ commutes with $R$. The rational trace is an integer by the invariant integral kernel lattice. Its absolute value is at most 30 times the nullity by the row sum bound, so centered reduction recovers it uniquely.

The run used Python with NumPy 2.3.5, SciPy 1.17.0, and one OpenBLAS thread. The modular arrays use binary64 as an exact integer container. All reduced products have dot length at most 2133 with entries below $1000003$, so even absolute partial sums plus one reduced term are below $2^{52}$. Division in the floor reduction has error below $1/p$ away from exact multiples, which are exactly representable quotients. In lifting $|R_k|\le225$ entrywise by induction from nonnegative row sums 225, and rounded division is explicitly checked by multiplication back. The lattice matrices have small dyadic entries, with inverse candidates checked by exact multiplication. For the generator search, accepted neighbor matrices also have bounded dyadic denominators by $\pi gL_t\subset L_o$ and the displayed bases. Trial products add at most a few powers of two. Numerical QR, approximate determinants and numerical singular-value cutoffs play no part in the proof of either rank inequality.

## 4. Which support doubles?

The trace on the division kernel is $-11$. Thus the unique line has
$$
                         H=-11,\qquad T_{11}=18 .
$$
For the normalized parameters $z_1,z_2$ of Ratio Test put $x=z_1+z_1^{-1}$, $y=z_2+z_2^{-1}$. The transform of $H$ is $4(x+y)+3$: in [Parkinson (1.8)](https://arxiv.org/pdf/math/0604058#page=9) the leading orbit coefficient after multiplying by the sphere size is $30\cdot2^{-2}/(1+1/2+1/4+1/8)=4$. The only lower dominant weight is zero. At the constant representation $z_1=4,z_2=2$ the row sum 30 gives constant term 3. Since $R=8(2+x)(2+y)$, take $x=-2$ and obtain $y=-3/2$. Hence the unitary-normalized polynomial $\det(t-s)$ at $1+i$ is exactly
$$
                    (t-1)(t+1)^2(t^2+\tfrac32t+1).
$$
This singles out one support among the 402, with exactly two negative lines. There is no second representation with that polynomial at the standard level. The other tensor is seen at the opposite level by the mixed-operator argument in Ratio Test. Also the standard tensor is self-contragredient: complex conjugation preserves the real kernel line, and the cyclic representation it generates in the unitary automorphic space is therefore equivalent to its contragredient. At 5 the division valuation character is trivial. Indeed its fifth power is trivial from the central character (the Gaussian norm-one torus has trivial class quotient at full compact level by principality and Hilbert 90), and self-duality gives square one.

Two elementary checks on the result are $\mathrm{tr}(D^*D)-403\cdot15=100$, a nonnegative even excess counting ordered collisions of incidences, and $289005\ge225^2$ for the second moment. Replacing incidence on the quotient by a Boolean adjacency would already fail the first check. The output identifies the exceptional line by a local polynomial and does not claim a list of division ideal classes or an explicit equation for a motive.

## 5. Complete reproduction

Run the following as a single Python script with assertions enabled, for example with `OPENBLAS_NUM_THREADS=1 python compute.py`. There are no data files. Alternative QR pivot orders can change the step count. The seven suggested ranks are inputs to checked certificates and can be falsified by changing them. For example, lowering the last proposed rank forces a failed invertibility or divisibility check, while increasing it cannot pass the modular inverse check.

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
def compute(part):
    nodes,maps=tree(part)
    n=len(nodes)
    M=N.zeros((n,n),dtype=N.int64)
    H=M.copy()
    sizes=N.array([92160//len(G) for o,f,G in nodes])
    for o in range(2):
        ii=N.array([j for j,(t,f,G) in enumerate(nodes) if o==t])
        flags=N.array([nodes[i][1] for i in ii])
        w,a,t=zip(*R[o])
        for start in range(0,len(ii),120):
            ind=ii[start:start+120]
            Z=N.array(a)[None]@flags[start:start+120,None]%5
            y=locate(maps,N.tile(t,len(ind)),Z.reshape(-1,5,5))
            N.add.at(M,(N.repeat(ind,len(w)),y),N.tile(w,len(ind)))
            N.add.at(H,(N.repeat(ind,len(w)),y),N.tile(N.array(w)==3,len(ind)))
    assert (H.sum(1)==30).all() and (H*sizes[:,None]==H.T*sizes).all()
    assert (M.sum(1)==225).all()
    assert (M*sizes[:,None]==M.T*sizes).all()
    print(part,n,N.trace(M),N.sum(M*M.T),N.count_nonzero(M),flush=True)
    return M,H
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
def cert(name,rank,A0,H):
    global p
    M=A0.astype(float)
    n=len(M)
    assert (M>=0).all() and (M.sum(1)==225).all()
    order=la.qr(M,mode="r",pivoting=True)[1]
    i,j=order[:rank],order[rank:]
    A,B=M[N.ix_(i,i)],M[N.ix_(i,j)]

    for p in [1000003,999983,999979,999961]:
        try:X=invert(A)
        except ValueError:continue
        assert (mod(A@X)==N.eye(rank)).all()
        break
    else:raise ValueError()
    K=mod(H[N.ix_(j,j)]-H[N.ix_(j,i)]@mod(X@B))
    v=int(N.trace(K))%p
    if v>p//2:v-=p
    assert abs(v)<=30*len(j)
    # upper bound via determinant Hadamard on each bordered minor
    h=prod(sum(int(x)**2 for x in row) for row in M[i])*max(sum(int(x)**2 for x in row) for row in M[j])
    R=M[:,j].copy();T=csr_matrix(M[:,i])
    m=1;k=0
    while m*m<=h:
        U=mod(X@R[i])
        V=R-T@U
        R=N.rint(V/p)
        assert (R*p==V).all()
        m*=p;k+=1
        if k%100==0:print('step',k)
    print(name,n,rank,n-rank,p,k,v,flush=True)
    return N.array([n,n-rank,int(N.trace(M)),int(N.sum(M*M.T)),v],dtype=int)
parts=[(5,),(1,4),(2,3),(1,1,3),(1,2,2),(1,1,1,2),(1,1,1,1,1)]
mats=[compute(a) for a in parts]
total=0
for part,r,w,(A0,H) in zip(parts,[1,5,15,43,105,411,1812],[5,-5,-5,5,5,-5,1],mats):
    total+=w*cert(part,r,A0,H)
print('combined',total)
~~~
