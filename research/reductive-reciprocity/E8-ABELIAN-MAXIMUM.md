# The abelian maximum for the $E_8$ torus

Let $\Lambda$ be the $E_8$ lattice, $V=\Lambda\otimes\mathbf R$ and $T=V/\Lambda$. For a finite group acting on the torus write
$$
 K(G,T)=\ker\left(H^1(G,T)\longrightarrow
               \prod_{g\in G}H^1(\langle g\rangle,T)\right).
$$
Write $K(G)$ for the displayed $E_8$ torus. Ellipticity means $V^G=0$.

## Theorem

For **every finite abelian subgroup** $G\le W(E_8)$, even without ellipticity, $|K(G)|\le256$. Equality occurs in one Weyl conjugacy class, elliptic of type $C_2^4$. More precisely:

* $K(G)$ is either elementary abelian of order at most $256$ at 2, or elementary abelian of order at most 9 at 3. Nontrivial primary contributions cannot coexist.
* If the Sylow 2-subgroup has exponent four or eight, its own kernel has order at most 16 or 4 respectively. Both bounds are attained by elliptic 2-groups. No higher 2-exponent occurs.
* The odd bound 9 is attained by an elliptic $C_3^3$.

The odd bounds and the separation of primes have short dimension proofs. The 2-bound is computer-assisted. The verification includes subgroups with fixed directions, nonsplit lifts of permutation groups, and independent calculations on the three sharp 2-exponent examples. The theorem concerns cyclic torus cohomology. Its use for pinned multiplicity has additional hypotheses in §6.

This extends [The elliptic elementary abelian maximum](https://github.com/jawest/langlands-atg/blob/3a7f14af02eeb34ec38dd4b4de5384d7b32276a0/research/reductive-reciprocity/E8-ELLIPTIC-MAXIMUM.md). The proof below does not require its census.

## 1. Which rational directions can contribute?

Let $G=P\times H$ with $P$ a Sylow $p$-subgroup. Restriction injects the $p$-part of $K(G)$ into $K(P,T)$ by restriction-corestriction. All cohomology groups in question are finite in degree one, by passing to degree two of the lattice and averaging on $V$.

There is a second injection, more useful for excluding products. Put $T_H=(T^H)^\circ$, and let $\bar P$ be the image on $T_H$. Then
$$
 K(G)_p\hookrightarrow K(\bar P,T_H).
 \tag{1}
$$
Indeed apply the norm $\sum_{h\in H}h$ to the restricted cocycle. The norm maps onto $T_H$ by its differential and connectedness. It preserves cyclic coboundaries since the actions commute. On the restricted class with values in $T$ this operation is multiplication by $|H|$, by the cocycle identity for commuting elements. Thus the resulting class with values in $T_H$ still detects the original one. Its cocycle vanishes on the kernel of the action there by cyclic triviality, and descends with the same property. This proves (1) without assuming the fixed torus is connected or the lattice is an integral direct sum.

Let $n_p$ count the dimensions of the nontrivial rational constituents of $V^H$ under $P$ (using the rational form of $V$). In complex character language these are precisely the characters of nontrivial $p$-power order. Therefore $\sum_p n_p\le8$. Constituents of mixed order use space but do not contribute to this sum.

## 2. Odd primes and the impossibility of multiplying the bounds

For a faithful abelian $p$-action on a rational space with lattice, list the nontrivial irreducible rational summands with repetitions. Each comes from a character of order $p^a$ and costs $\varphi(p^a)$ dimensions, since its complex conjugates under the cyclotomic Galois group form the whole rational constituent. The chosen characters jointly separate the group. Trivial summands cause no difficulty. For every generator $b$ a cyclically trivial value has a real representative supported just on the summands where $b$ acts nontrivially, because that space is $(1-b)V$.

If the action image is cyclic the kernel vanishes. If the characters identify the image with the full product of their cyclic images, the kernel also vanishes. Choose generators acting on one summand apiece and kill their supported values simultaneously by a coboundary, solving over the real summands before projecting to the torus. This argument works with arbitrary lattice gluing.

For $p\ge5$ at most two summands fit, and the only noncyclic possibility is two independent order-five characters. For $p=3$ an order-nine summand costs six dimensions. With a further order-three summand a noncyclic image is the full product (an order-nine subgroup surjecting onto the first factor would be cyclic). Higher orders are impossible. It remains to handle $k\le4$ order-three summands of an elementary abelian group of rank $r$. The cases $r=1$ and $r=k$ are settled.

* For $r=2$ choose two independent characters and dual generators $a,b$. Kill the value at $a$. In the value at $b$ remove every component moved only by $b$ using a real coboundary fixed by $a$. The remaining value lies in the subtorus on the summands moved by both, at most $k-2$ of them. Commutation forces this value to be fixed by $a$. On this subtorus $1-a$ has determinant $3^s$ for $s$ shared summands, independently of its lattice. There are at most $3^{k-2}$ choices.
* For $r=3,k=4$ use three independent characters as coordinates. Kill the first three summand components of the three dual generator values independently. All values now lie on the last two-dimensional torus. Choose a generator moving this torus and kill its value there. The other two must lie in its fixed subgroup of size three, giving at most nine choices.

In both cases the normalized values lie in groups killed by three, since $1+a+a^2=0$ on a space moved throughout by $a$ of order three. Hence the kernel is elementary. A nonzero odd contribution requires $n_3\ge6$. This leaves $n_2\le2$. On at most two nontrivial dimensions a faithful abelian 2-action is cyclic or the product of two independent signs, so (1) gives zero at 2. This rules out even a factor of two multiplying the odd contribution.

### A sharp odd example

Take $L=A_2^4$ with the standard roots of squared length two. Identify $L^*/L$ with $\mathbf F_3^4$, using a fundamental weight of norm squared $2/3$ in each factor. Glue by the code with rows
$$
 (1,0,1,1),\qquad (0,1,1,-1).
$$
It is self-dual and all nonzero words have weight three, so the overlattice is even unimodular of rank eight, hence $E_8$. Let $\rho_i$ be the Coxeter rotation on factor $i$, a product of root reflections acting trivially on the discriminant. Use the rotations with exponents $(a,b,c,a+b+c)$ over $\mathbf F_3$. They give an elliptic rank-three group.

The kernel of $T\to V/L^*$ is $P=L^*/\Lambda\simeq\mathbf F_3^2$, pointwise fixed. Its coordinate images $p_i$ are pairwise independent, since the glue has no nonzero word of weight at most two. Every cyclically trivial class projects to zero in cohomology on $V/L^*$, by the cyclic image on each factor and vanishing on the action kernel. Thus it can be represented in $P$. Every linear map to $P$ works since every nonidentity element moves at least two factors, whose coordinate images span $P$. There are six parameters.

Coboundaries come from lifts of the fixed points on $V/L^*$. On factor $i$ the fixed group has order three and maps onto the discriminant by $x\mapsto(1-\rho_i)x\bmod A_2$, since $1-\rho_i$ is invertible over the reals and sends $A_2^*$ into $A_2$. Thus the four columns are $\chi_i\otimes p_i$ for the four exponent characters. They are independent by the first three coordinate characters and the independence of each $p_i$ from $p_4$ for $i<4$. This gives $3^{6-4}=9$.

## 3. Covering all abelian 2-groups

Use orthogonal roots $e_i$ indexed by $\mathbf F_2^3$, numbered 0 through 7 with low bit first. In their coordinates the lattice is
$$
 \Lambda=\mathbf Z^8+\tfrac12 C,\qquad C=\mathrm{RM}(1,3),
$$
where $C$ consists of affine linear functions. This is even unimodular by double evenness and self-duality. The roots are signed axes and signed half-sums over affine planes. All signs are root reflections or products thereof. A permutation preserves the glue exactly when affine, and every lattice isometry lies in the Weyl group since the diagram is rigid. Thus the stabilizer of these root lines as a set has order $2^8\cdot1344$. Its index is $696729600/(2^8\cdot1344)=2025$ using the Weyl degrees $2,8,12,14,18,20,24,30$. The orbit has odd size, hence any 2-subgroup fixes a member. This proves coverage by signed affine permutations.

Write $(p,m)$ for a permutation followed by a sign mask. The product is $(pq,m+p n)$ for factors $(p,m),(q,n)$. For an abelian 2-subgroup let $E$ be its permutation image and let $D$ be the diagonal kernel. Write $A=(\mathbf F_2^8)^E$, generated by the orbit masks. Commutativity forces $D\subseteq A$.

The program enumerates abelian 2-subgroups of the affine group by adjoining commuting elements of 2-power order, marking affine conjugates as seen. Every target is reached up to conjugation by successively adding generators and conjugating the remaining ones along with the partial group. The counts are

| Type | 1 | $C_2$ | $C_2^2$ | $C_2^3$ | $C_2^4$ | $C_4$ | $C_4 C_2$ |
|---|---:|---:|---:|---:|---:|---:|---:|
| Classes | 1 | 3 | 10 | 6 | 1 | 3 | 5 |

There is no affine element of order eight. One can also see this by the affine embedding in $\mathrm{GL}_4(2)$, where unipotents have fourth power one. A signed lift therefore has order at most eight.

For each $E$ take a direct cyclic basis $p_i$ of orders $k_i$. The routine verifies directness by counting distinct products. A lift has generator masks $m_i$ satisfying
$$
 (1+p_j)m_i=(1+p_i)m_j .
 \tag{2}
$$
Enumerate this binary solution space modulo simultaneous sign conjugations $((1+p_i)t)_i$ and independent additions of $A$ to each generator. The latter are **temporarily** removed. For each representative calculate the signed powers $(p_i,m_i)^{k_i}$, which are invariant masks and unchanged by those additions since $k_i$ is even. Enumerate all subspaces $D$ of $A$ containing these powers. Finally restore all independent additions from $A/D$. This gives exactly the required coverage. The only relations of the projection are commutations and cyclic powers, so the generated subgroup has kernel exactly $D$. Every actual subgroup is recovered after sign conjugation and changes of generators by $D$. Repetition under other conjugacies is harmless.

This step allows nonzero powers in $D$. For example a lift of a four-cycle with odd sign parity on that cycle has fourth power negative there. Requiring an order-preserving section would omit the exponent-eight example below.

## 4. Exact rank calculation with long cycles

For this section $G$ is the signed group. Let $P=(\tfrac12\mathbf Z^8)/\Lambda\simeq\mathbf F_2^4$ with syndrome $b/2\mapsto\sum b_i(1,i)$. Let $Q=V/(\tfrac12\mathbf Z^8)$.

**Every class in $K(G)$ has a $P$-valued representative.** On $Q$ project to one coordinate per orbit on its point stabilizer. A cyclically trivial cocycle vanishes in that coordinate on the sign kernel, and on the sign quotient it is a coboundary by divisibility of the circle. This detects the full class on each orbit. Indeed after killing the stabilizer coordinate at a basepoint $i$, set $t_{gi}=z(g)_{gi}$, independent of the choice of $g$ by the cocycle law. Then $z(h)=t-ht$. Lift this $Q$-coboundary to $T$ and subtract. In particular even order-eight lifts give only binary cohomology here.

The action on $P$ is just the permutation action on syndromes. For $x=(p,m)$ the subspace $P\cap(1-x)T$ is calculated cycle by cycle. On a **negative** cycle (odd sign parity), $1-x$ is invertible over the reals, so every bit is allowed. On a positive cycle the image is the hyperplane of zero signed sum. Modulo the integer grid this gives the even-parity bits, since any integral signed sum of the half-coordinates can be cancelled by changing one coordinate by an integer. Mapping these choices to syndromes gives the indicated subspace exactly. Its annihilator consists of affine words constant on each cycle and zero on negative cycles. This is the test in the code.

Let $b_j$ be first a basis of $D$ and then the lifted cyclic generators. Use four variables for each $f(b_j)$. Impose the cocycle commutation relations, then the generator power relations, with each lift power equated to its **already evaluated** value on $D$. Evaluate words using $f(xy)=f(x)+x f(y)$, and impose the cycle tests at all elements. These relations suffice by the normal forms of §3. Let $v$ be their combined rank.

To compute the coboundary rank $u$, use $P$ itself and the points $\mathbf1_O/4$ for all coordinate orbits $O$. These suffice even for nonelliptic actions. In $Q^G$ an orbit with negative stabilizer has only zero and the constant quarter point, while an orbit with trivial stabilizer sign has a circle of consistent signed values. This circle lifts from the real fixed space and contributes no coboundary beyond those from $P$. The quarter point is always fixed modulo the half-grid. Its coboundary on $(p,m)$ has syndrome that of $O\cap m$. Thus with $l$ listed generators, possibly redundant,
$$
 \log_2|K(G)|=4l-v-u.
 \tag{3}
$$
For trivial permutation image the maps to $P$ are linear, and only the coordinate quarter columns are needed. The shorter routine uses this specialization.

## 5. Census, counterchecks and equality

The table gives candidate counts for **nontrivial** projection after the reductions of §3, without an ellipticity filter. These are not Weyl class counts.

| Exponent | $d=0$ | 1 | 2 | 3 | 4 | 5 | 6 |
|---|---:|---:|---:|---:|---:|---:|---:|
| 2 | 65914 | 17337 | 4947 | 1461 | 164 | 0 | 3 |
| 4 | 19969 | 7661 | 2618 | 709 | 40 | 0 | 0 |
| 8 | 149 | 30 | 2 | 0 | 0 | 0 | 0 |

For trivial projection the maximum dimensions in ranks one through eight are $0,2,5,8,2,1,0,0$. There are eight maximizing subspaces. In decimal mask notation one basis is
$$
 177,\quad210,\quad116,\quad232.
$$
Every nonzero mask except inversion is a nonplane four-set, hence spans all syndromes. The eight quarter columns are independent since a dependence would restrict to codewords on a nonplane four-set and on its complement, which support no nonzero words. Hence $d=16-8=8$. Its affine orbit has eight subspaces, exhausting all maxima. Its eight distinct coordinate characters (low bit first in generator order) are $1,2,4,8,7,13,14,11$. Thus its real orthogonal centralizer consists only of signs. An abelian overgroup cannot supply any odd-order element. This proves uniqueness for the full abelian problem, by §2 and Sylow restriction.

Two elliptic witnesses in higher exponent use the following generators. Permutations are written as their lists of images beginning at zero.

| Exponent | Pure signs | Additional generator $(p,m)$ | $|K|$ |
|---|---|---|---:|
| 4 | 201, 202, 196, 240 | $((0,1,2,3,5,4,7,6),81)$ | 16 |
| 8 | 13, 14, 240 | $((0,1,3,2,6,7,5,4),20)$ | 4 |

The pure signs cover all coordinates, are invariant under the displayed permutation and include the required power in their span. In the first example the square is 240. In the second the fourth power is 240. In particular neither power can be replaced by the identity in the cocycle relations.

**Independent check of the three examples.** Use $T[2]=\Lambda/2\Lambda$ with its perfect pairing from unimodularity. Every class counted has such representatives by the half-grid argument. For any finite-order $x$, $(1-x)V$ is the orthogonal complement of $V^x$. The allowed $T[2]$ values are the reduction of $\Lambda\cap(1-x)V$, exactly the annihilator of the reduction of $\Lambda^x$ by primitivity and complementary ranks. Generate $\Lambda^x$ by integral signed cycle sums on positive cycles and the signed half-sums lifting invariant glue words supported there. Subtracting a lift leaves an integral fixed vector, proving generation.

The routine uses eight variables **per group element**, imposes all right-generator cocycle edges and these integral fixed-space tests. The rank to subtract for coboundaries is eight. The allowable defining points are $[2]^{-1}(T^G)$ modulo $T^G$, of size $2^8$ by ellipticity. The resulting dimensions are $8,4,2$. This checks (3) without its generator presentation, syndrome constraints or quarter-point count.

## 6. Scope for split $E_8$

The bound and examples above are statements about integral Weyl actions. For the application, suppose a bounded ordinary position has connected compact image component $S$ in a maximal torus $T$ of compact $U$, with $Z_U(S)=T$, elliptic abelian Weyl image $G$, and
$$
 Z_U((S^g)^\circ)=Z_U((T^g)^\circ)\qquad(g\in G).
$$
Under the conditional inputs of [Abelian fibres, §1](https://github.com/jawest/langlands-atg/blob/3a7f14af02eeb34ec38dd4b4de5384d7b32276a0/research/reductive-reciprocity/E8-ABELIAN-FIBRES.md#1-the-exact-fibre-and-its-local-tests), this gives a pinned discrete upper bound of 256. Specifically [X 707–740](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L707-L740) supplies elementwise comparison. Aligning on $S$ and comparing translates of it forces differences to be torus cocycles on $G$. For each $g$ multiply a lift by a generic point of $(S^g)^\circ$ so that the closure of powers of its $|g|$-th power contains this torus. The matched powers agree. A conjugator then belongs to $Z_U((T^g)^\circ)$ by the hypothesis. The commutator lies in its derived torus inside $(1-g)T$. Thus only cyclically trivial classes survive. Whole local maps can further cut this set, with equality for cyclic local Weyl images. Without the fixed-torus hypothesis the bound controls only corrections admitting torus conjugators on the cyclic inverse images.

Here X denotes [XXII](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex), used conditionally. The conversion uses the abelian Cartan weight argument of the linked note, with [X 119294–119428](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119294-L119428) and [X 147669–147691](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147669-L147691) comparing the entire character-space sums, [X 120573–120604](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L120573-L120604) for insertions and [X 121748–121808](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121748-L121808) for the pinned average. This application inherits the scope of that comparison. Sharpness already uses just the elementary case, realized over $\mathbf Q$ in [Four and 256 pinned copies, §5](https://github.com/jawest/langlands-atg/blob/3a7f14af02eeb34ec38dd4b4de5384d7b32276a0/research/reductive-reciprocity/E8-FOUR-COPIES.md#5-realization-over-the-rationals). The additional exponent-four, exponent-eight and odd examples here assert sharp lattice bounds only.

## 7. Complete verification

Python 3.10 or newer, standard library only. Run with assertions enabled. The output gives elliptic witnesses, counts by exponent and dimension for nontrivial projections, projection types, and diagonal counts by rank and dimension. In the generator calculation H stores, for each element and each of the sixteen dual functionals, the packed binary row evaluating that functional on the cocycle word. In the independent calculation lattice coordinates are doubled and the four glue rows have information positions 0, 1, 2, 4. The remaining four integral axes complete a lattice basis.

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
def projections():
    seen={frozenset([one])}
    def visit(E,B):
        yield E,B
        for p,L in powers:
            if p in E or any(mul(p,x)!=mul(x,p) for x in B):continue
            F=frozenset(mul(x,y) for x in E for y in L)
            if F in seen:continue
            for a in AG:
                b=inverse(a)
                seen.add(frozenset(mul(mul(a,x),b) for x in F))
            yield from visit(F,B+[p])
    powers=[(p,cyclic(p)) for p in AG if len(cyclic(p)) in (2,4,8)]
    yield from visit([one],[])
def direct(E):
    L=[one]; B=[]
    while len(E)>len(L):
        p=max((x for x in sorted(E) if not set(cyclic(x)[1:]).intersection(L) and x!=one),key=lambda x:len(cyclic(x)))
        B.append(p)
        L=[mul(x,y) for y in cyclic(p) for x in L]
        assert len(set(L))==len(L)
    return B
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
def unpack(x,i):
    return (x>>(8*i))&255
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
def lifts(B,O):
    r=len(B)
    rows=[]
    for i,p in enumerate(B):
        for j,q in enumerate(B[:i]):
            for h in I:
                rows.append(((1<<h)^(1<<inverse(p)[h]))<<(8*j) |
                            ((1<<h)^(1<<inverse(q)[h]))<<(8*i))
    D=[sum((m^perm(p,m))<<(8*i) for i,p in enumerate(B)) for m in [1<<j for j in I]]
    D += [m<<(8*i) for i in range(r) for m in O]
    A=[]
    for x in kernel(rows,8*r):
        if rank(D+[x])>rank(D):
            D.append(x);A.append(x)
    for y in span(A):
        yield [(p,unpack(y,i)) for i,p in enumerate(B)]
def groups(E):
    O=orbits(E)
    B=direct(E)
    for A in lifts(B,O):
        powers=[]
        for a in A:
            x=(one,0)
            for i in cyclic(a[0]):x=prod(a,x)
            assert x[0]==one
            powers.append(x[1])
        for J in [[]]+list(subspaces(len(O))):
            D=[span(O)[j] for j in J]
            if rank(D+powers)>len(D):continue
            R=[0]
            for o in O:
                if rank(D+[o])>len(D):
                    R += [t^o for t in R]
                    D.append(o)
            for t in product(R,repeat=len(B)):
                yield [(one,span(O)[j]) for j in J]+[(p,m^a) for (p,m),a in zip(A,t)]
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
def calc(B,O):
    eq=[]
    H={(one,0):[0]*16}
    exponent=1
    for j,b in enumerate(B):
        p,m=b
        for i,(q,n) in enumerate(B[:j]):
            for h in (1,2,4,8):
                eq.append(((dual(p)[h]^h)<<(4*i))|((dual(q)[h]^h)<<(4*j)))
        k=len(cyclic(p)) if p!=one else 2
        x=(one,0)
        L=[0]*16
        H0=list(H.items())
        for l in range(k):
            L=[w^(v<<(4*j)) for w,v in zip(L,dual(x[0]))]
            x=step(x,b)
            if l+1<k:
                for y,F in H0:
                    t=step(x,y)
                    H[t]=[w^F[v] for w,v in zip(L,dual(x[0]))]
        assert x in H
        exponent=max(exponent,k*(1+(x!=(one,0))))
        eq.extend(L[h]^H[x][h] for h in (1,2,4,8))
    eq.extend(F[h] for t,F in H.items() for h in tests(t))
    cob=[sum((syn(perm(p,1<<i))^syn(1<<i))<<(4*j)
             for j,(p,m) in enumerate(B)) for i in I]
    cob += [sum(syn(o&m)<<(4*j) for j,(p,m) in enumerate(B)) for o in O]
    return exponent,4*len(B)-rank(eq)-rank(cob)
def elliptic(B,O):
    H={(one,0)}
    for b in B:
        H0=list(H)
        for x in H0:
            t=step(x,b)
            while t not in H:
                H.add(t)
                t=step(t,b)
    return all(any(p[i]==i and m>>i&1 for p,m in H) for i in map(lambda o:next(bits(o)),O))
A=Counter()
examples={}
D0=Counter()
for E,_ in projections():
    D0[tuple(len(cyclic(p)) for p in direct(E))]+=1
    if len(E)==1:continue
    O=orbits(E)
    for B in groups(E):
        a,d=calc(B,O)
        A[a,d]+=1
        if (a,d) in [(4,4),(8,2)] and a not in examples and elliptic(B,O):
            examples[a]=B
            print(a,B)
print(sorted(A.items()))
print(D0)
assert set(examples)=={4,8}
def diagonal():
    H=Counter(); winners=set()
    checks=[[h for h,c in enumerate(C) if h and not c&m] for m in range(256)]
    for B in subspaces(8):
        u=rank(sum((1+2*i)<<(4*j) for j,b in enumerate(B) if b>>i&1) for i in I)
        v=rank(sum(h<<(4*j) for j in bits(idx))
               for idx,m in enumerate(span(B)) if idx for h in checks[m])
        d=4*len(B)-u-v
        H[len(B),d]+=1
        assert d<=8
        if d==8:winners.add(tuple(sorted(span(B))))
    G=span([177,210,116,232])
    assert winners=={tuple(sorted(perm(a,m) for m in G)) for a in AG}
    assert len(winners)==8
    print(sorted(H.items()))
diagonal()
def half(c):
    return tuple(c>>i&1 for i in I)
base=list(map(half,[255,170,204,240]))+[tuple(2*(i==j) for i in I) for j in [3,5,6,7]]
def addr(x):
    return sum(((sum(a*b for a,b in zip(x,y))//2)%2)<<j for j,y in enumerate(base))
assert rank(map(addr,base))==8
def fixed(p,m):
    Z=[]
    for z in orbits(cyclic(p)):
        if (m&z).bit_count()%2:continue
        v=[0]*8
        i=next(bits(z));v[i]=1
        while v[p[i]]==0:
            v[p[i]]=(-1 if m>>p[i]&1 else 1)*v[i]
            i=p[i]
        Z.append(v)
        yield tuple(2*t for t in v)
    for c in C:
        v=tuple(sum(z[i] for z in Z if any(z[j] for j in bits(c))) for i in I)
        if tuple(t%2 for t in v)==half(c):yield v
def second(B):
    H=[(one,0)]
    for x in H:
        for b in B:
            if prod(x,b) not in H:H.append(prod(x,b))
    eq=[]
    for j,(p,m) in enumerate(H):
        for v in fixed(p,m):
            eq.append(addr(v)<<(8*j))
        for b in B:
            k=H.index(prod((p,m),b))
            for v in base:
                w=tuple(v[p[i]]*(-1 if m>>p[i]&1 else 1) for i in I)
                eq.append((addr(v)<<(8*j))^(addr(v)<<(8*k))^(addr(w)<<(8*H.index(b))))
    return 8*len(H)-rank(eq)-8
for B,d in [
 ([(one,i) for i in (177,210,116,232)],8),
 ([(one,i) for i in (201,202,196,240)]+[((0,1,2,3,5,4,7,6),81)],4),
 ([(one,i) for i in (13,14,240)]+[((0,1,3,2,6,7,5,4),20)],2)]:
    p=B[-1][0]
    assert p in AG and elliptic(B,orbits(cyclic(p)))
    assert all(prod(a,b)==prod(b,a) for a in B for b in B)
    assert calc(B,orbits(cyclic(p)))[1]==second(B)==d
print("Checks passed")
~~~
