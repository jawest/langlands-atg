# The cyclic torus kernel for arbitrary subgroups of $W(E_8)$

## Theorem

Let $\Lambda$ be the $E_8$ lattice, $V=\Lambda\otimes\mathbf R$, $T=V/\Lambda$. For **every** subgroup $G\le W(E_8)$ put
$$
 K(G)=\ker\left(H^1(G,T)\longrightarrow
          \prod_{g\in G}H^1(\langle g\rangle,T)\right).
$$
Then
$$
 \boxed{\max_G |K(G)|=256.}
$$
Neither commutativity nor ellipticity is required. A rank-four elementary abelian 2-group attains the maximum. Its Weyl class is the only possible Sylow 2-class at equality. The following more precise bounds hold.

* The kernel is a product of elementary abelian groups of orders $2^d$ and $3^e$, with $d\le8$, $e\le2$.
* For a nonabelian 2-group, $d\le6$. The bound 6 occurs.
* If $e>0$ then $d\le6$. If $e=2$ then $d\le4$. Thus a nontrivial odd part gives at most 192 classes.

The proof is computer-assisted on the binary side. The prime-three argument is theoretical. The mixed-prime step uses one order-three element and relations on the 240 roots, without classifying the ambient overgroups. Complete Python code and numerical checks follow in §7.

The coordinate model and the elementary starting case are developed in [The elliptic elementary abelian maximum](https://github.com/jawest/langlands-atg/blob/c276e1cac7a068b12c9b53b515e2c6896164a096/research/reductive-reciprocity/E8-ELLIPTIC-MAXIMUM.md). We give the needed arguments here. The theorem is about torus cocycles. It uses no arithmetic comparison hypothesis.

## 1. Reduction to primes

A cyclic test is exactly $z(g)\in(1-g)T$. The class group is finite by the lattice sequence and averaging on $V$. Restriction injects its $p$-primary part into the Sylow kernel by restriction-corestriction. The Weyl degrees $2,8,12,14,18,20,24,30$ give order $2^{14}3^5 5^2 7$. The 7-part vanishes by cyclicity. At 5 only $C_5^2$ needs attention. Its faithful rational representation in dimension eight consists of two independent cyclotomic blocks of degree four. Choose generators moving one block each. Their cyclically trivial values have real representatives on the respective blocks. Solve for a coboundary separately on each and add the real solutions. This works even with integral gluing.

If $-1\in G$, every cohomology class is killed by two. Indeed subtract a coboundary killing its value on inversion and use centrality. This already separates the largest binary example from odd contributions.

## 2. A sharp three-primary bound and its equality test

Use $L=A_2^4$, roots of squared length two. Identify $L^*/L$ with $\mathbf F_3^4$ via a fundamental weight of squared length $2/3$ on each factor. Glue by the kernel of
$$
 s(x)=(x_0+x_1+x_2,\ x_1+2x_2+x_3).
$$
The two rows are orthogonal and isotropic over $\mathbf F_3$ and the four columns $p_i$ are pairwise independent. The kernel is the row space, whose nonzero words have weight three. The resulting even unimodular rank-eight lattice is $E_8$. Write $P=L^*/\Lambda\simeq\mathbf F_3^2$.

Let the four Coxeter rotations be identified copies of $\rho$ of order three. The first three factors can be cycled by $\pi$, sending $(a,b,c,d)$ to $(c,a,b,d)$, acting on syndromes by $U(x,y)=(x,y+x)$. These preserve the glue, hence belong to the Weyl group by diagram rigidity. The rotations and cycle give a Sylow subgroup $\mathbf F_3^4\rtimes C_3$ by order.

Every cyclically trivial class of a subgroup $Q$ of this Sylow has a representative in $P$. Indeed on $T/P=V/L^*$ evaluate a cocycle on one factor per orbit on its stabilizer. It vanishes in that factor on the kernel of the stabilizer rotation and descends to a cyclically trivial class on the cyclic rotation image. Kill it by a coboundary. On the full orbit the resulting cocycle is a coboundary by transport. For base index $i$ set $t_{gi}=z(g)_{gi}$. This is well defined since the stabilizer coordinate vanishes, and $z(g)=t-gt$ on the orbit. Lift $t$ to $T$. This proves the assertion, in particular the exponent bound.

### The rotations alone

For $Q=D\le\mathbf F_3^4$ of rank $r$, the corrections are linear maps $D\to P$ taking $m$ to the span of $p_i$ with $m_i\ne0$. Indeed these are the moved planes, and the syndrome test follows by lifting to $L^*$ on those planes. The coboundary columns are $\chi_i\otimes p_i$ for the coordinate characters on $D$. To see this, on each active factor the fixed points modulo $A_2^*$ have order three and $(1-\rho)t\bmod A_2$ realizes the whole discriminant, since $1-\rho$ is invertible over the reals and maps $A_2^*$ into $A_2$. Inactive factors lift to fixed vectors.

Rank one is cyclic, and rank four gives zero by the single-coordinate tests. For rank two, two independent characters give two independent columns, hence dimension at most two. If $D$ lacks a vector with all coordinates nonzero, either an axis is inactive or the four nonzero coordinate forms represent all four projective directions. In the latter case any three columns are independent by pairwise independence of the $p_i$ and the three forms, giving dimension at most one. With at most three active axes, two independent ones either suffice by the single-axis tests or the third column is independent of the first two (each $p_i$ has a different direction). Again the dimension is at most one.

In rank three $D$ is a hyperplane. If it omits an axis in the sense of an identically zero coordinate, independent rotations give zero. Otherwise the four columns are independent: take three coordinate forms as a basis and expand the fourth, using pairwise independence of the $p_i$. This gives dimension at most $6-4=2$. The defining relation involves at least two coordinates and admits a solution with every coordinate nonzero, since two, three or four nonzero terms can sum to zero in $\mathbf F_3$. The hyperplane $x_3=x_0+x_1+x_2$ attains dimension two, as each nonzero word moves at least two factors.

### Nontrivial permutation image

Now $D=Q\cap\mathbf F_3^4$ is $\pi$-stable and a lift $b=(m,\pi)$ completes it. The restriction of any syndrome cocycle to $D$ belongs to $\mathrm{Hom}_{\pi}(D,P)$. Let $t$ be the dimension of the projection to the first three coordinates and $\epsilon$ the dimension of its kernel. That projection is a single unipotent block of length $t$ when nonzero, as the permutation module is the regular module in characteristic three. Since $P$ is a block of length two, restriction to the kernel gives
$$
 \dim\mathrm{Hom}_{\pi}(D,P)\le\min(t,2)+\epsilon.
$$
Subtract $\epsilon$ for the fourth-coordinate coboundary when the fourth axis belongs to $D$. Also subtract one for $t\ge2$ from the common choice of a rotation-fixed point modulo $A_2^*$ on the first three factors. Its restriction is the first-three syndrome, nonzero on the sum-zero plane, which is contained in the projection for $t\ge2$. It vanishes on the fourth axis, so these subtractions are independent. Thus the restriction modulo such coboundaries costs at most one dimension.

If some lift has first-three sum zero, use it as $b$. On the first three factors its rotation product is one. After identifying the planes by rotations, the real image of $1-b$ has sum zero there. Hence the first syndrome component of $z(b)$ vanishes. The remaining line is $(1-U)P$, entirely removable without altering the restriction. If no such lift exists, the projection has $t\le2$ and $b^3$ is a nonzero constant triple with fourth coordinate zero. Its cocycle value is zero since $1+U+U^2=0$. For $t>0$ this removes another dimension from the Hom bound. The projected block of length at most two embeds into $P$, detecting the constant triple. The subtracted coboundaries already vanish there. Consequently restriction costs zero and the lift costs at most one modulo $(1-U)P$.

We have proved $|K(Q)|\le9$, with at most three for nontrivial permutation image. **Order nine forces an element $h$ of order three with no fixed vector in $V$.** Every such element is conjugate to every other. Indeed a cyclic permutation with cube one has a fixed diagonal plane after rotation identifications, so in the Sylow model the fixed-free elements of order three are precisely full-support rotations. Reflections in individual factors reverse the rotation independently.

## 3. The binary reduction

Use eight orthogonal roots $e_i$, indexed by $\mathbf F_2^3$ in low-bit-first order. In these coordinates take
$$
 \Lambda=\mathbf Z^8+\tfrac12 C,\qquad C=\mathrm{RM}(1,3).
$$
The affine evaluation code is doubly even self-dual, giving the even unimodular lattice with metric twice the standard one. Its roots are the signed axes and signed half-sums on affine planes. The setwise stabilizer of the eight axis lines is the full group of signs and affine permutations. Signs are root reflections, permutations preserving the code are affine and all lattice isometries are Weyl. Its index is $696729600/(256\cdot1344)=2025$, odd. Every 2-group therefore fixes a member of the orbit of this frame.

Let $S$ be such a signed subgroup, $E$ its permutation image and $D$ the sign kernel. For $s=(p,m)$ use permutation first, then signs. The product has mask $m+p n$ on multiplying by $(q,n)$. No commutativity is assumed. Put
$$
 P=(\tfrac12\mathbf Z^8)/\Lambda\simeq\mathbf F_2^4,\qquad
 s_0(m)=\sum_{m_i=1}(1,i).
$$
The syndrome $s_0$ identifies the half-mask with its image in $P$. The action on $P$ factors through $E$.

Every class in $K(S)$ has a $P$-valued representative. Apply the orbit argument of §2 to the quotient $V/(\tfrac12\mathbf Z^8)$ with stabilizer signs instead of rotations. This proves the exponent assertion and works with fixed directions.

For each $s=(p,m)$ let $L_s=P\cap(1-s)T$. A cycle with odd mask parity has full real moving space. On an even cycle the moving space is the hyperplane of zero signed sum. On the half-grid modulo integers the latter condition is exactly even parity, since an integral signed sum can be removed by changing one coordinate by an integer. Thus $L_s^\perp$ consists of the affine words constant on cycles and zero on odd cycles. This is the test used in the program.

For a generator list of length $l$, the exact dimension is $4l-v-u$, where $v$ is the rank of the cocycle relations and the tests $f(s)\in L_s$, and $u$ is the rank of the coboundaries in these variables. To calculate $u$ take the points of $P$ and one quarter-vector $\mathbf1_O/4$ per point orbit $O$ of $E$. Indeed a defining point for a $P$-valued coboundary must project to a fixed point in the quotient by $P$. On an orbit with negative stabilizer these are zero and the quarter point. Otherwise all fixed points lift from a real invariant line. Quarter points always give allowed coboundaries with values $s_0(O\cap m)$. Thus this calculation includes all disconnected contributions.

### Screening the extensions

The following upper bound makes the enumeration small. Let $A$ be the vector space of $E$-equivariant linear maps $D\to P$ satisfying the cyclic tests on $D$. Let $J$ be spanned by the restrictions of the orbit quarter coboundaries. Then
$$
 \dim K(S)\le \dim A-\dim J+\dim H^1(E,P).
 \tag{1}
$$
Indeed restrict a syndrome representative to $D$. It is equivariant by the cocycle law and trivial action of $D$ on $P$. The restrictions of all allowed coboundaries give exactly $J$. In the kernel one can arrange zero restriction and the resulting cocycle descends to $E$. Quotienting at least by the coboundaries from $P$ proves (1). This is the inflation-restriction bound before the additional cyclic tests off $D$.

## 4. Coverage and exact binary computation

Here are the steps in the verification. All binary ranks use exact elimination.

1. Grow $E$ by index-two extensions in $\mathrm{AGL}(3,2)$, adjoining a normalizing permutation with square in the old group and marking all affine conjugates. Every finite 2-group admits such a chain. At a fixed level a discarded conjugate has all its extensions transported to the retained representative. For orders $2,4,8,16,32,64$ the counts are $3,13,19,12,7,1$.
2. Enumerate all $E$-stable $D$ by adding nonzero fixed cosets in successive quotients of the mask module. Every stable subspace has such a flag, since every nonzero binary module for a 2-group has a nonzero fixed vector by orbit counting. After (1) retain one per permutation normalizer orbit where needed.
3. For fixed $D,E$, a subgroup is precisely the inverse image of the graph of a cocycle $E\to\mathbf F_2^8/D$ inside the signed group modulo $D$. Sign conjugation adds a coboundary. The routine **extensions** uses eight bits per generator for arbitrary lifts, imposes the right-generator edge equations modulo $D$ by pairing with $D^\perp$, and divides by lift changes in $D$ and sign conjugation. This includes all noncentral kernels and nonsplit extensions.
4. For an extension choose the lifted masks $a_p$ by a word table. Write $F(p)=f(p,a_p)$ and $r=f|_D$. The evaluation at mask $a_p+m$ above $p$ is $F(p)+r(m)$. Besides equivariance of $r$, impose for every $p$ and every permutation generator $b$
$$
 F(p)+pF(b)+F(pb)=r(a_p+p a_b+a_{pb}).
$$
These equations and linearity of $r$ are sufficient. They give the cocycle law for right multiplication by every lifted generator, and equivariance gives it for right multiplication by every sign generator. Iteration gives the full law. The routine **calc** then tests every mask in every fibre and subtracts the full coboundary rank of §3.
5. With trivial permutation image use linear maps on a binary subspace directly. Reduced row echelon matrices cover the subspaces. In the high-dimensional cases remove affine repetitions. With nontrivial image, skip an extension family when (1) is below seven if inversion belongs to $D$, or below five otherwise. Thus a skipped family cannot affect the upper bound or evade the mixed test.

The nontrivial projections all have $d\le6$. A witness attaining six has sign masks $240,62,7$ and generators
$$
 ((4\ 5)(6\ 7),145),\qquad ((4\ 6)(5\ 7),11)
$$
in zero-based cycle notation. The second permutation moves mask 62, so this group is nonabelian. The code below includes a direct check on this witness.

For trivial projection the retained high cases, after affine conjugacy, are four of dimension five without inversion, one of dimension six with inversion and one of dimension eight with inversion. The eight-dimensional example has mask basis
$$
 177,\quad210,\quad116,\quad232.
$$
Apart from zero and inversion each mask is a nonplane four-set, hence spans all syndromes, so all sixteen generator bits work. The eight quarter columns are independent since a dependence would restrict to codewords supported on a nonplane four-set and on its complement, both necessarily zero. Thus its kernel has order 256.

## 5. Mixed primes by root equations

If $e=1$, inversion is excluded and the preceding census gives $d\le6$. It remains to rule out $d\ge5$ when $e=2$. The key is to impose equations on a cocycle of the **ambient** group, even though only a few generators are known.

By §2 choose a fixed-free element $h$ of order three in $G$. The binary part of $K(G)$ has exponent two by Sylow restriction. Each such class admits a cocycle with values in $M=T[2]=\Lambda/2\Lambda$ by halving a coboundary for twice the cocycle. Normalize it to have $f(h)=0$ by a coboundary from $M$, possible by odd order. The pairing on $M$ is perfect by unimodularity.

Let $b_j$ generate a Sylow 2-subgroup $S$. Use eight variables for each $f(b_j)$ in a basis of $M$. For each root $\alpha$ and $b$ in the list including $h$, impose the existence of binary labels $t_\alpha$ satisfying
$$
 t_{b\alpha}=t_\alpha+(b\alpha,f(b))\pmod2 .
 \tag{2}
$$
These are necessary equations. In fact if a word $w$ fixes $\alpha$, its value is in $(1-w)T$, so evaluation by $\alpha$ on that value is trivial. On $M$ this means $(\alpha,f(w))=0\bmod2$. Starting from a base root in each orbit, the cocycle law therefore gives well-defined labels by transport, with no requirement across distinct orbits. Both signs of each root are used. Equivalently propagate the linear expressions along a spanning tree with zero base label and impose consistency at each further edge.

The solution dimension **in the generator values alone** bounds $d$ above. Indeed each ambient binary class has such values and two different classes cannot have identical values, by injectivity of restriction to $S$. We need no assertion that the root equations suffice, and do not subtract another coboundary dimension.

All fixed-free order-three elements are conjugate by §2. The program constructs one by reflections in orthogonal $A_2$ pairs and verifies $1+h+h^2=0$ on a basis. Closure under conjugation by all root reflections gives the full class. Inverting $h$ preserves the zero-value condition, so 2,240 representatives suffice. This checks all relative positions with each fixed $S$, without assuming $h$ normalizes it.

The surviving nontrivial projections without inversion and with $d\ge5$ give 42 lists of dimension five and four of dimension six, all at projection index 9 in the supplied ordering. These are lists after the stated reductions, not Weyl class counts. Together with the four diagonal lists this gives $50\cdot2240=112000$ tests. In every test the rank reaches at least $8l-4$ for $l$ binary generators. Hence $d\le4$ in the mixed case with $e=2$. The independent Sylow maxima would have allowed $256\cdot9$. The actual mixed bounds are $64\cdot3$ and $16\cdot9$.

## 6. Scope

These results concern corrections by torus cocycles admitting torus conjugation on every cyclic inverse image. A whole local map with noncyclic projection can impose further simultaneous conditions. Conjugators outside the torus can also matter if the required fixed-subtorus centralizers do not agree. In particular the theorem gives no assertion that weights on arbitrary nonabelian arithmetic actions are one. The abelian descent along a character space uses an occurring character, which need not exist in a nonabelian Cartan action. No universal spectral multiplicity bound is claimed.

The earlier [four-copy and 256-copy constructions](https://github.com/jawest/langlands-atg/blob/c276e1cac7a068b12c9b53b515e2c6896164a096/research/reductive-reciprocity/E8-FOUR-COPIES.md) discuss the separate, conditional spectral interpretation of the diagonal example.

## 7. Verification code

Python 3.10 or newer, standard library only. Run with assertions enabled. The full run evaluates 50,932 extension representatives after screening and permutation reduction. The binary table uses four bits per syndrome variable and eight per lifted mask. A table entry for a word and dual vector is the row evaluating that functional on the cocycle word. The generator-edge equations ensure independence from the chosen words. For the mixed calculation coordinates of roots are doubled and bytes encode permutations padded by sixteen dummy points. The routine fixed exits early once the dimension bound is certified. Its return value four in this case is an upper bound.

~~~python
from itertools import product,combinations
from collections import Counter
I=range(8)
def span(B):
    L=[0]
    for x in B: L += [v^x for v in L]
    return L
def rank(rows):
    D={}
    for x in rows:
        while x:
            j=x.bit_length()
            if j not in D:
                D[j]=x
                break
            x ^= D[j]
    return len(D)
def bits(m):
    while m:
        x=m&-m
        yield x.bit_length()-1
        m-=x
def mul(p,q):
    return tuple(p[i] for i in q)
def inverse(p):
    return tuple(p.index(i) for i in I)
one=tuple(I)
AG=[tuple(t^x for x in span(B)) for B in product(I,repeat=3)
    if rank(B)==3 for t in I]
assert len(AG)==1344
def cyclic(p):
    L=[one]
    while (q:=mul(L[-1],p))!=one:L.append(q)
    return L
def orbits(E):
    return sorted(set(sum(1<<j for j in {x[i] for x in E}) for i in I))
def subspaces(n):
    for r in range(1,n+1):
        for piv in combinations(range(n),r):
            other=[i for i in range(n) if i not in piv]
            for cols in product(*(range(1<<sum(j<i for j in piv)) for i in other)):
                yield [1<<p | sum(((c>>j)&1)<<i for c,i in zip(cols,other))
                       for j,p in enumerate(piv)]
def perm(p,m):
    return sum(1<<p[i] for i in bits(m))
def prod(x,y):
    p,m=x
    q,n=y
    return mul(p,q),m^perm(p,n)
def kernel(rows,n):
    D={}
    for v in rows:
        while v:
            k=v.bit_length()-1
            if k not in D:
                D[k]=v
                break
            v ^= D[k]
    for i in range(n):
        if i not in D:
            x=1<<i
            for k in sorted(D):
                x |= ((D[k]&x).bit_count()%2)<<k
            yield x
from functools import lru_cache
C=span([255,170,204,240])
def syn(m):
    s=0
    for i in bits(m):s ^= 1+2*i
    return s
@lru_cache(None)
def dual(p):
    return [C.index(perm(inverse(p),c)) for c in C]
@lru_cache(None)
def tests(x):
    p,m=x
    a=[]
    for h,c in enumerate(C):
        if not h or perm(p,c)!=c:continue
        if all(not (m&z).bit_count()%2 for z in orbits(cyclic(p)) if z&c):
            a.append(h)
    return a
@lru_cache(None)
def step(x,b):
    return prod(x,b)

def projections():
    level=[([one],[])]
    while level:
        seen=set()
        new=[]
        for E,B in level:
            yield E,B
            for p in AG:
                if p in E or mul(p,p) not in E:continue
                if any(mul(mul(p,b),inverse(p)) not in E for b in B):continue
                F=E+[mul(p,x) for x in E]
                if frozenset(F) in seen:continue
                new.append((F,B+[p]))
                for a in AG:
                    seen.add(frozenset(mul(mul(a,x),inverse(a)) for x in F))
        level=new
def spaces(B):
    W={():[]}
    while W:
        Y={}
        for D in W.values():
            yield D
            S=set(span(D))
            visited=set(S)
            for i in range(1,256):
                if i in visited:continue
                cos=[i^x for x in S]
                visited.update(cos)
                if all(i^perm(b,i) in S for b in B):
                    Y[frozenset(S.union(cos))]=D+[i]
        W=Y
def H1(E,B):
    Z={one:[0]*16}
    rows=[]
    for p in E:
        for i,b in enumerate(B):
            t=mul(p,b)
            L=[a^(v<<(4*i)) for a,v in zip(Z[p],dual(p))]
            if t in Z:
                rows.extend(x^y for x,y in zip(L,Z[t]))
            else:Z[t]=L
    return 4*len(B)-rank(rows)-rank(h^v for b in B for h,v in enumerate(dual(b)))
def bound(D,B,O):
    M={m:idx for idx,m in enumerate(span(D))}
    R=[sum(h<<(4*i) for i in bits(idx)) for m,idx in M.items() if idx for h in tests((one,m))]
    for b in B:
        for j,d in enumerate(D):
            y=M[perm(b,d)]
            for h in [1,2,4,8]:
                R.append(sum(h<<(4*i) for i in bits(y))^(dual(b)[h]<<(4*j)))
    return 4*len(D)-rank(R)-rank(sum(syn(o&d)<<(4*j) for j,d in enumerate(D)) for o in O)
def table(E,B,n,dualop):
    F={one:[0]*(1<<n)}
    for p in E:
        for j,b in enumerate(B):
            t=mul(p,b)
            if t not in F:F[t]=[u^(v<<(n*j)) for u,v in zip(F[p],dualop(p))]
    return F
def extensions(E,B,D,A):
    n=len(B)
    rows=[]
    ann=list(kernel(D,8))
    for p in E:
        for j,b in enumerate(B):
            t=mul(p,b)
            for h in ann:
                rows.append(A[p][h]^A[t][h]^(perm(inverse(p),h)<<(8*j)))
    L=[d<<(8*j) for d in D for j in range(n)]
    L+=[sum((m^perm(b,m))<<(8*j) for j,b in enumerate(B)) for m in [1<<i for i in I]]
    R=[]
    for x in kernel(rows,8*n):
        if rank(L+[x])>rank(L):
            L.append(x);R.append(x)
    return R,A
def ev(A,x):
    return sum(((a&x).bit_count()%2)<<j for j,a in enumerate(A[1<<i] for i in I))
def calc(E,B,D,O,F,A,x):
    d=len(D)
    M={m:idx for idx,m in enumerate(span(D))}
    def r(m,h):return sum(h<<(4*j) for j in bits(M[m]))
    rows=[]
    for b in B:
        for j,m in enumerate(D):
            for h in (1,2,4,8):
                rows.append(r(perm(b,m),h)^(dual(b)[h]<<(4*j)))
    S={p:ev(A[p],x) for p in E}
    for p in E:
        for j,b in enumerate(B):
            t=mul(p,b)
            m=S[p]^S[t]^perm(p,S[b])
            for h in (1,2,4,8):
                rows.append(r(m,h)^((F[p][h]^F[t][h]^(dual(p)[h]<<(4*j)))<<(4*d)))
        for m in M:
            for h in tests((p,m^S[p])):
                rows.append(r(m,h)^(F[p][h]<<(4*d)))
    cob=[sum((syn(perm(b,1<<i))^syn(1<<i))<<(4*j) for j,b in enumerate(B))<<(4*d) for i in I]
    cob+=[sum(syn(o&m)<<(4*j) for j,m in enumerate(D+[S[b] for b in B])) for o in O]
    return 4*(d+len(B))-rank(rows)-rank(cob)
roots=[]
for i in I: roots.append(tuple(2*int(i==j) for j in I))
for c in C:
    if c.bit_count()==4:
        for t in span([1<<j for j in list(bits(c))[1:]]):
            roots.append(tuple(0 if not c>>j&1 else 1-2*(t>>j&1) for j in I))
roots += [tuple(-x for x in a) for a in roots]
idx={x:i for i,x in enumerate(roots)}
def ip(x,y):return sum(a*b for a,b in zip(x,y))//2
def refl(x):return bytes([idx[tuple(a-b*ip(x,y) for a,b in zip(y,x))] for y in roots]+list(range(240,256)))
refs=list(map(refl,roots[:120]))
id0=bytes(range(256))
def build(L,h):
    if not L:return h
    x=L[0]
    for y in L:
        if ip(x,y)==-1:
            r=build([a for a in L if not ip(x,a) and not ip(y,a)],h.translate(refl(x)).translate(refl(y)))
            if r:return r
h=build(roots,id0)
assert h.translate(h).translate(h)==id0 and all(h[i]!=i for i in range(240))
assert all(all(a+b+c==0 for a,b,c in zip(roots[i],roots[h[i]],roots[h[h[i]]])) for i in I)
H={h}
todo=[h]
for x in todo:
    for a in refs:
        y=a.translate(x).translate(a)
        if y not in H:H.add(y);todo.append(y)
HH=[x for x in todo if x<x.translate(x)]
assert len(HH)==2240
def rootact(b):
    p,m=b
    return bytes([idx[tuple((-1 if m>>j&1 else 1)*x[inverse(p)[j]] for j in I)] for x in roots]+list(range(240,256)))
base=[]
for x in roots:
    if rank(sum((ip(a,b)%2)<<j for j,b in enumerate(roots)) for a in base+[x])>len(base):base.append(x)
    if len(base)==8:break
M=[sum((ip(a,b)%2)<<j for j,b in enumerate(base)) for a in roots]
assert len(base)==8
def fixed(B,h):
    m=len(B)*8
    rows={}
    T=[None]*240
    for i in range(240):
        if T[i]!=None:continue
        T[i]=0
        L=[i]
        for a in L:
            for j,p in enumerate(B+[h]):
                b=p[a]
                v=T[a]^((M[b]<<(8*j)) if j<len(B) else 0)
                if T[b]==None:T[b]=v;L.append(b)
                else:
                    v ^= T[b]
                    while v:
                        k=v.bit_length()
                        if k not in rows:
                            rows[k]=v
                            if m-len(rows)<=4:return 4
                            break
                        v ^= rows[k]
    return m-len(rows)
def mixed(L):
    B=list(map(rootact,L))
    for h in HH:assert fixed(B,h)<=4,(L,h)
def diagonal():
    checks=[[h for h,c in enumerate(C) if h and not c&m] for m in range(256)]
    seen=set();Y=Counter()
    for B in subspaces(8):
        U=span(B)
        if frozenset(U) in seen:continue
        u=rank(sum((1+2*i)<<(4*j) for j,b in enumerate(B) if b>>i&1) for i in I)
        v=rank(sum(h<<(4*j) for j in bits(idx))
               for idx,m in enumerate(U) if idx for h in checks[m])
        d=4*len(B)-u-v
        assert d<=8
        if d>=5:
            Y[d,255 in U]+=1
            for a in AG:seen.add(frozenset(perm(a,m) for m in U))
            if 255 not in U:mixed([(one,m) for m in B])
    print("diagonal",Y)
def run():
    stats=Counter()
    Z=Counter();runs=0
    for i,(E,B) in enumerate(projections()):
        if not B:continue
        stats[len(E)]+=1
        h=H1(E,B)
        O=orbits(E)
        F=table(E,B,4,dual)
        A=table(E,B,8,lambda p:[perm(inverse(p),m) for m in range(256)])
        N=[a for a in AG if all(mul(mul(a,b),inverse(a)) in E for b in B)]
        seen=set()
        for D in spaces(B):
            U=span(D)
            if frozenset(U) in seen:continue
            limit=7 if 255 in U else 5
            if h+bound(D,B,O)<limit:continue
            for a in N:seen.add(frozenset(perm(a,m) for m in U))
            R,A=extensions(E,B,D,A)
            for x in span(R):
                runs+=1
                d=calc(E,B,D,O,F,A,x)
                assert 0<=d<=6
                if d>=limit:
                    L=[(one,m) for m in D]+[(b,(x>>(8*j))&255) for j,b in enumerate(B)]
                    Z[i,d]+=1
                    mixed(L)
        if i in [9,17,37]:print(i,Z)
    print(stats,Z,runs)
run()
diagonal()
def witness():
    p=(0,1,2,3,5,4,7,6)
    q=(0,1,2,3,6,7,4,5)
    E=[one,p,q,mul(q,p)]
    B=[p,q];D=[240,62,7]
    F=table(E,B,4,dual)
    A=table(E,B,8,lambda t:[perm(inverse(t),m) for m in range(256)])
    assert perm(q,62)!=62
    assert all(perm(b,m) in span(D) for b in B for m in D)
    assert calc(E,B,D,orbits(E),F,A,145+(11<<8))==6
    G=span([177,210,116,232])
    assert 255 in G and all(m.bit_count()==4 and m not in C for m in G if m not in (0,255))
witness()
~~~
