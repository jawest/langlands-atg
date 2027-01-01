# The elliptic elementary abelian maximum in $W(E_8)$

## Theorem

Let $\Lambda$ be the $E_8$ lattice, $V=\Lambda\otimes\mathbf R$, $T=V/\Lambda$ and $G\le W(E_8)$ elementary abelian of exponent two. Write
$$
 K(G)=\ker\left(H^1(G,T)\longrightarrow
              \prod_{g\in G} H^1(\langle g\rangle,T)\right).
$$
Call $G$ elliptic if $V^G=0$. A frame consists of eight mutually orthogonal root **lines**. Call an action diagonal if it fixes each line of some frame setwise.

**For every elliptic $G$, $|K(G)|\le256$. Equality occurs in one Weyl conjugacy class of rank four. If the action is not diagonal in any frame, the sharp bound is four.** Moreover $K(G)$ is elementary abelian even without ellipticity.

The following are the maxima of $d=\log_2|K(G)|$. A dash means there is no such action.

| Rank | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| Diagonal in some frame | 0 | 1 | 4 | 8 | 2 | 1 | 0 | 0 |
| No such frame | – | – | 1 | 2 | 2 | 1 | 0 | – |

This is a finite computer-assisted theorem. Sections 1–4 prove coverage, derive two different rank calculations and give the certificates. Section 6 contains complete Python. The theorem is independent of automorphic inputs. Section 5 explains the conditional pinned interpretation for split $E_8$, including why a bound on this kernel has a limited meaning without a fixed-torus hypothesis.

The starting point is [Four and 256 pinned copies, §§1–5](https://github.com/jawest/langlands-atg/blob/0471bdae4c625bfea366b2a4044ba46f2a253249/research/reductive-reciprocity/E8-FOUR-COPIES.md). The key distinction is between permuting a frame, which always holds after conjugation, and fixing its lines individually, which can fail.

## 1. A covering enumeration

Use orthogonal roots $e_i$ of norm squared two indexed by $i\in\mathbf F_2^3$, numbered 0 through 7 in binary. In their coordinates
$$
 C=\mathrm{RM}(1,3),\qquad
 \Lambda=\mathbf Z^8+\tfrac12 C .
$$
Here $C$ consists of evaluations of affine linear functions. This gives the even unimodular lattice of rank eight by self-duality and double evenness of $C$. Its roots are the signed axes and signed half-sums on affine planes. Conversely for any orthogonal frame integrality places the lattice in the half-grid. Its binary glue is doubly even self-dual by evenness and determinant. It contains the all-ones vector. With this as first row of a generator matrix the eight columns are distinct, since the dual has no weight-two word. Therefore they are precisely $(1,i)$ up to order. Frame identifications preserve the lattice and so lie in the Weyl group, since the diagram has no automorphisms.

The stabilizer consists of all signs (root reflections) and the affine permutations of the eight points (exactly the permutations preserving $C$). Its index is
$$
 \frac{696729600}{2^8\cdot 1344}=2025.
$$
Here one may compute the Weyl order by the usual degrees $2,8,12,14,18,20,24,30$. Alternatively count ordered orthogonal root choices by successive perpendicular systems. There are $240\cdot126\cdot60$ choices of the first three signed roots, leaving $A_1D_4$. Choosing next in $A_1$ gives two choices then $24\cdot6\cdot4\cdot2$ completions in $D_4$. Choosing in $D_4$ gives 24 choices then $4!\,2^4$ completions in $A_1^4$. Divide the resulting total by $8!\,2^8$ to get 2025. The perpendicular systems follow by taking successive coordinate roots in the displayed model and using transitivity on roots of each irreducible simply laced factor.

A 2-group acting on this odd set fixes a frame. Thus work in its signed permutation stabilizer. Let $E\le\mathrm{AGL}(3,2)$ be the permutation image and $\mathcal O$ its point orbits. There is a further reduction.

**Orbit signs.** After sign conjugation, every element has constant sign on each orbit. Indeed choose a basepoint on an orbit $O$. Its stabilizer in $G$ fixes the orbit pointwise since $G$ is abelian. Its sign character on the base line extends to a character of $G$ by linear algebra. Twist the action on this orbit by the extension temporarily. Transport a chosen oriented base vector along $G$ to orient every axis consistently, since the stabilizer now acts trivially. Undo the twist. In these orientations all signs on $O$ agree, as claimed.

It follows that it suffices to enumerate vector subspaces of
$$
 E\oplus\mathbf F_2^{\mathcal O}
$$
projecting onto $E$. A subspace is elliptic precisely when on **each** orbit some member acts by a minus sign with permutation fixing a point of that orbit. This kills the invariant coordinate there. If the test fails, transportation from a basepoint gives a nonzero fixed vector on that orbit. In particular it would be wrong simply to require that some sign be negative somewhere on each orbit.

The program grows elementary permutation groups by adjoining commuting involutions outside the current span, retaining one representative per affine conjugacy class at each rank. This is exhaustive by deleting a generator and transporting back by conjugation. The counts in ranks 0 through 4 are $1,3,10,6,1$ respectively. For each representative reduced row echelon matrices enumerate the specified subspaces exactly once in these coordinates. Redundancy across choices of invariant frame, sign normalization and normalizers is harmless. The reported subspace counts are not counts of Weyl conjugacy classes.

## 2. The half-grid calculation

Let $P=(\tfrac12\mathbf Z^8)/\Lambda\simeq\mathbf F_2^4$, with $b/2$ represented by the syndrome $\sum b_i p_i$, $p_i=(1,i)$. The kernel is $C$. Signs act trivially on $P$, while an affine permutation $\pi$ sends $p_i$ to $p_{\pi i}$. Put $Q=T/P$, a signed permutation product of circles of period $1/2$.

**Reduction lemma.** Every class in $K(G)$ has a cocycle representative valued in $P$.

Indeed $K(G,Q)=0$. On an orbit project a cocycle to the base coordinate on the point stabilizer. This is the Shapiro map for the circle with its stabilizer sign. On the kernel of the sign it vanishes by cyclic triviality. On the remaining sign quotient every cocycle is a coboundary by divisibility of the circle. To see injectivity directly, after a coboundary kills the base coordinate on the stabilizer, define $t_{g i}=z(g)_{g i}$ at the translate of the basepoint $i$. The cocycle law makes this independent of the lift and gives $z(h)=t-ht$ on the orbit. Lift the resulting $Q$-coboundary to $T$ and subtract. This proves the lemma, and also $2K(G)=0$.

For $g=(\pi,m)$, with $m$ the negative sign mask, define
$$
 P_g=\langle p_i:\pi i=i,\ m_i=1\rangle+
     \langle p_i+p_j:\pi\text{ exchanges }i,j\rangle .
$$
Then $P_g=P\cap(1-g)T$. In the real negative space a fixed positive coordinate is zero and exchanged coordinates agree up to sign. Reducing half-grid representatives modulo the integral grid gives the indicated generators. Conversely each generator lifts in that negative space, including either sign on a transposed pair.

Use generators $b_j$ of $G$, with unknown $P$-values $f_j$. Impose
$$
 (1-b_i)f_j=(1-b_j)f_i,\qquad
 f(g)\in P_g\quad(g\ne1)
$$
where $f(g)$ is evaluated by the cocycle rule in increasing generator order. The generator tests imply the square relations, so these equations suffice. Let $v$ be their binary rank.

For elliptic $G$ the fixed subgroup $Q^G$ consists of the choices of zero or $1/4$ constant on each orbit, by the stabilizer test. Its entire preimage in $T$ is generated by $P$ and the vectors $\mathbf1_O/4$. Thus the coboundary rank $u$ is obtained from the columns
$$
 ((1-b_j)p)_j,\quad
 \left(\sum_{i\in O\cap m(b_j)}p_i\right)_j
$$
for basis vectors $p$ of $P$ and the individual orbits. The kernel on that preimage is exactly $T^G$. Consequently
$$
 d=4\,\mathrm{rank}(G)-v-u,\qquad
 |T^G|=2^{4+|\mathcal O|-u}.
 \tag{1}
$$
Both terms in the coboundary calculation matter when permutations act. For the trivial projection the first vanishes and the cocycles are linear maps, giving the shorter diagonal routine.

## 3. A second computation on the quadratic module

Use $M=T[2]\simeq\Lambda/2\Lambda$ with $q(\bar x)=(x,x)/2\bmod2$ and polar pairing $(x,y)\bmod2$. The pairing is perfect by unimodularity. Since $2K=0$, every class has an $M$-valued representative, by halving a coboundary for twice the cocycle. For a Weyl involution $g$ the cyclic condition on this value is orthogonality to **all fixed roots** modulo two.

Here is the integral justification. The intersection $M\cap(1-g)T$ corresponds to reduction of the negative eigensublattice. Indeed if $x/2$ represents a negative-space point modulo $\Lambda$, then $x$ differs from a negative lattice vector by $2\Lambda$. The eigensublattices are primitive and their ranks sum to eight, so their reductions are exact annihilators. The positive eigensublattice is generated by fixed roots. To see this, the negative space of any Weyl involution has an orthogonal root basis. The stabilizer of a generic point in the fixed space is generated by reflections whose roots are perpendicular to that space, by the chamber description of point stabilizers. Multiplication by one such commuting reflection removes its root line from the negative space. Induct and apply the same argument to $-g$, since inversion is in the Weyl group. In the resulting combined frame the positive lattice is generated by its axes and half-codewords supported there. Weight-four words give roots, and the all-ones word, if present, is the sum of two complementary planes. This also explains why testing just a real basis of fixed roots could miss integral equations.

Assign eight binary unknowns per generator. For each nonidentity element, evaluate the cocycle word and pair with a basis selected from its fixed roots modulo two. These equations alone suffice. The generator conditions imply that the lifted generators in $T\rtimes G$ square to one. The conditions on pairs imply their products square to one, and hence that they commute. Let $w$ be the total rank. A coboundary takes values in $M$ just when its defining point belongs to $[2]^{-1}(T^G)$, of order $2^8|T^G|$ by ellipticity. Its kernel is $T^G$. Therefore
$$
 d=8\,\mathrm{rank}(G)-w-8.
 \tag{2}
$$
No syndrome spaces, orbit coboundary columns or commutator equations enter this second rank computation. The program compares (1) and (2) on **every retained subspace with nontrivial projection** and checks (2) on the diagonal maximizer. Both computations use the same coverage argument and the exponent lemma.

## 4. Certificates and attempts to falsify the bounds

For nontrivial projection a group can still be diagonal in a different frame. Intersect the lists of root lines fixed setwise by each generator and test for an eight-clique in their orthogonality graph. This is necessary and sufficient by definition. The following counts for the cases **failing** the clique test allow a check on both the filter and the ranks.

| Rank | $d=0$ | $d=1$ | $d=2$ |
|---|---:|---:|---:|
| 3 | 5821 | 636 | 0 |
| 4 | 14296 | 3222 | 55 |
| 5 | 4805 | 1036 | 168 |
| 6 | 302 | 45 | 0 |
| 7 | 3 | 0 | 0 |

Among cases passing the clique test with nontrivial projection the largest $d$ is six. With trivial projection the exhaustive diagonal loop gives eight maximizers, all of rank four. The masks
$$
 177,\ 210,\ 116,\ 232
$$
give one. Their span contains inversion and fourteen four-sets, none of them affine planes. Thus every nonzero mask spans all syndromes. The eight orbit columns in (1) are independent. Indeed any binary dependence restricted to a nonplane four-set and its complement would give codewords supported on those sets, both necessarily zero. This yields $d=16-8=8$ and $|T^G|=16$. The affine orbit has eight subspaces by the final orbit check, exhausting the maximizers. Transitivity on frames proves the Weyl assertion.

For a sharp example off the diagonal let $\pi=(4\ 5)(6\ 7)$ in zero-based coordinates. Use
$$
 (\pi,8),\quad (1,241),\quad(1,242),\quad(1,196).
$$
The permutation is affine (add the high bit to the low bit). All masks are constant on its orbits. The last three are independent with trivial permutation and cover all axes except 3. The first generator fixes the index 3 with negative sign. This proves rank four and ellipticity. Only the four axes numbered 0 through 3 are simultaneous eigenroot lines, as the code checks directly. Here $v=u=7$, so $d=2$, $|T^G|=8$ and independently $w=22$. Ignoring the permutation and using the four masks alone would miss the exchanged pairs in the local equations. Conversely discarding every nonidentity projection as automatically nondiagonal would wrongly include cases with $d=6$.

## 5. Arithmetic meaning and limits

Use [XXII](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex) (X) only as conditional statements. Let a bounded ordinary split $E_8$ position have compact connected image component $S\subseteq T$ (taking closure), $Z_U(S)=T$ in the compact group and Weyl image $G$ as in the theorem. The extra hypothesis is
$$
 Z_U((S^g)^\circ)=Z_U((T^g)^\circ)\qquad(g\in G).
 \tag{3}
$$
This is the centralizer condition in [Four and 256 pinned copies, §1](https://github.com/jawest/langlands-atg/blob/0471bdae4c625bfea366b2a4044ba46f2a253249/research/reductive-reciprocity/E8-FOUR-COPIES.md#1-the-obstruction-and-why-it-counts).

Under (3) the strict exterior fibre is $K(G)$. Briefly, [X 707–740](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L707-L740) gives elementwise conjugacy. The joint compact closure is a graph since only the identity is conjugate to the identity. Align on a dense generator of $S$. Corresponding elements differ by $T$ and agree on the torus kernel, since comparison on a whole translate of $S$ forces one Weyl conjugator to fix $S$ pointwise by the finite closed coset cover argument. Thus differences are cocycles on $G$ modulo torus coboundaries. For an element above $g$ multiply by a generic point of $(S^g)^\circ$ so the closure of powers of its square contains that torus (avoid countably many nonconstant character equations). The two squares agree. A conjugator therefore centralizes $(S^g)^\circ$, and by (3) lies in the centralizer of $(T^g)^\circ$, as does the element being conjugated. Their commutator in $T$ lies in the derived torus generated by coroots perpendicular to $V^g$, hence in $(1-g)T$. The converse holds by cyclic conjugation. At a whole tuple keep only classes admitting a single conjugator on each local image. If all local Weyl images are cyclic every class passes.

For these regular connected torus images all insertion weights are one under X. For the precise reduction use [X 118882–118978](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118882-L118978), [X 119294–119428](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119294-L119428), [X 147669–147691](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147669-L147691) on the universal lift. An occurring Cartan character is nontrivial quadratic by ellipticity and factors through Weil [X 559–566](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L559-L566). Use the general comparison for the exceptional diagrams [X 145445–145457](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L145445-L145457), [X 146162–146176](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L146162-L146176), [X 146225–146249](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L146225-L146249), [X 147076–147138](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147076-L147138). For all competitors the same alignment on the adjoint diagram gives the same Cartan action. The full character space lies in the Cartan by connected invariance. Its centralizer is a proper Levi. Each simple factor over its stabilizer inherits regularity and elementary abelian Cartan action, and ellipticity by summing any invariant over its orbit. Induction from [X 122603–122614](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L122603-L122614) thus gives a reciprocal-divisor sum on the whole tuple and universal ratio one. The same inheritance on symmetry centralizers gives unit insertions by [X 120573–120604](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L120573-L120604). The centerless simply connected ambient group then gives one pinned copy per strict class in the sum [X 121748–121808](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121748-L121808). Thus the two sharp kernel bounds apply as upper bounds on the pinned counts under (3).

**Without (3)**, still assuming $Z_U(S)=T$, $K(G)$ counts exactly the aligned classes admitting torus conjugators on every cyclic inverse image. These give an exterior subfamily, and a whole-tuple subfamily if local Weyl images are cyclic. The computation gives no upper bound on extra classes requiring other conjugators. With noncyclic local images even members of that subfamily need a further simultaneous test. If regularity of $S$ itself is dropped the alignment and distinctness argument also loses its justification. For a concrete distinction take inversion and the sign flipping axes 2 through 7, with $S$ spanned by $e_0+e_1$ and all six remaining axes. This torus is regular by the root list. A half-root on the plane $0,1,2,3$ with opposite first two signs vanishes on the fixed line of $S$ but not on the fixed plane of $T$. This refutes automatic (3), without asserting that the fibre actually enlarges.

### Attaining the two bounds over $\mathbf Q$

For both displayed rank-four examples take the four independent radicals of $17,89,257,769$ in generator order. Each prime is 1 modulo eight and a square modulo every other, so the extension splits at two and infinity, has cyclic decomposition at each ramified prime by Hensel and cyclic unramified images elsewhere. For the diagonal example a finite normalizer lift is obtained by lifting each radical character to the quartic cyclotomic quotient at its prime and using the corresponding powers of the commuting root $\mathrm{SU}(2)$ Weyl matrices over its mask. Their fourth powers are one.

For the nondiagonal example use a different lift argument. In the compact normalizer choose Tits representatives (products of the pinned simple Weyl matrices). Their multiplicative defects belong to $T[2]$ by the braid relations and simple squares. Pull this cocycle back to absolute Galois and include in the discrete torsion of the complex torus with the prescribed Weyl action. At the real place the action map to $G$ is trivial, so the class restricts to zero. The injectivity of [X 158268–158290](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L158268-L158290) kills it globally. Correct by a continuous torsion cochain, of finite image by compactness. This supplies a finite lift, conditional on that lemma, with no assertion that the normalizer splits over $G$.

For each distinct sign character $\chi$ on $V$ take a lattice vector $u_\chi$ in its simultaneous eigenspace avoiding the kernels of all roots nonzero there. These are rational spaces, so finite hyperplane avoidance suffices. In the corresponding real quadratic field use the circle character of the two real slots with exponent
$$
 2\pi i n\,(\log|x_1|-\log|x_2|)/(2\log|\epsilon|),\qquad n=1,2,\ldots,
$$
for a fundamental unit with first absolute value greater than one. It kills units. Extend the inverse on principal ideals to fractional ideals by divisibility, giving a finite-place unramified Hecke character. Apply $u_\chi$ and corestrict the resulting Weil cocycle from the quadratic subgroup, which fixes $u_\chi$. Multiply their sum into the finite lift. The two logarithmic slopes add under corestriction because both orientation and slot reverse. Projecting the real derivative onto the distinct characters gives all chosen lines. The finite lift contributes no connected direction, so this is exactly the connected image torus. Each fixed subspace is a sum of whole character spaces. The avoidance choice gives regularity and (3) simultaneously. The maps are bounded ordinary with trivial Deligne action, and increasing derivative norms distinguish the tuples.

The conditional pinned counts are therefore 256 and four, with primitive masses $256/16=16$ and $4/8=1/2$ respectively. The second four-copy family has a different symmetry divisor from the rank-three diagonal four-copy example.

## 6. Complete verification

Python 3.10 or newer, standard library only. Run with assertions enabled. The three outputs give counts keyed by (rank, d) for the nontrivial projections without and with an eigenframe, followed by the trivial projection. Integers pack masks low bit first. In the first calculation the equation rows use four bits per generator. In the second, addr records pairings against eight independent root classes, so the same root address serves as a functional on the eight unknown basis coefficients. Roots are stored in doubled coordinates.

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
inv=[p for p in AG if p!=one and mul(p,p)==one]
def extend(E,p):
    return E+[mul(p,x) for x in E]
def projections():
    level=[[one]]
    while level:
        seen=set()
        new=[]
        for E in level:
            yield E
            for p in inv:
                if p in E or any(mul(p,x)!=mul(x,p) for x in E):continue
                F=extend(E,p)
                if frozenset(F) in seen:continue
                new.append(F)
                for a in AG:
                    b=inverse(a)
                    seen.add(frozenset(mul(mul(a,x),b) for x in F))
        level=new
def orbits(E):
    return sorted(set(sum(1<<j for j in {x[i] for x in E}) for i in I))
def subspaces(n):
    for r in range(1,n+1):
        for piv in combinations(range(n),r):
            other=[i for i in range(n) if i not in piv]
            for cols in product(*(range(1<<sum(j<i for j in piv)) for i in other)):
                yield [1<<p | sum(((c>>j)&1)<<i for c,i in zip(cols,other))
                       for j,p in enumerate(piv)]
def groups(E):
    k=len(E).bit_length()-1
    O=orbits(E)
    M=span(O)
    hit=[sum(1<<j for j,o in enumerate(O) if M[x>>k]&o and
             E[x%len(E)][next(bits(o))]==next(bits(o))) for x in range(len(E)*len(M))]
    for B in subspaces(k+len(O)):
        if rank(b%len(E) for b in B)!=k:continue
        mask=0
        for x in span(B):mask |= hit[x]
        if mask==len(M)-1:yield B
def synd(m):
    v=0
    for i in bits(m):v ^= 1+2*i
    return v
def dot(x,y):
    return (x&y).bit_count()%2
def setup(E):
    O=orbits(E)
    R=[(p,m) for m in span(O) for p in E]
    A=[]; L=[]; W=[]
    for p,m in R:
        # action on syndrome coordinates and its transpose
        cols=[1+2*p[0]]+[2*(p[i]^p[0]) for i in [1,2,4]]
        A.append(span(cols))
        W.append([sum(dot(h,x)<<i for i,x in enumerate(cols)) for h in range(16)])
        S=[2*(i^p[i]) for i in I if i<p[i]]+[1+2*i for i in bits(m) if i==p[i]]
        L.append([h for h in range(1,16) if not any(dot(h,x) for x in S)])
    def calc(B,detail=False):
        H=span(B)
        eq=[]
        for j,b in enumerate(B):
            for i,a in enumerate(B[:j]):
                for h in [1,2,4,8]:
                    eq.append((h^W[b][h])<<(4*i) | (h^W[a][h])<<(4*j))
        for idx,x in enumerate(H):
            if idx:
                for h in L[x]:
                    y=row=0
                    for j in bits(idx):
                        row |= W[y][h]<<(4*j)
                        y ^= B[j]
                    eq.append(row)
        cob=[sum((A[b][v]^v)<<(4*j) for j,b in enumerate(B)) for v in [1,2,4,8]]
        cob += [sum(synd(o&R[b][1])<<(4*j) for j,b in enumerate(B)) for o in O]
        if detail:return rank(eq),rank(cob)
        return 4*len(B)-rank(eq)-rank(cob)
    return R,calc
C=span([255,170,204,240])
roots=[tuple(2*(j==i) for j in I) for i in I]
for c in C:
    if c.bit_count()==4:
        for t in span([1<<j for j in list(bits(c))[1:]]):
            roots.append(tuple(0 if not c>>j&1 else 1-2*(t>>j&1) for j in I))
def orth(a,b):
    return sum(x*y for x,y in zip(a,b))==0
adj=[sum(1<<j for j,b in enumerate(roots) if orth(a,b)) for a in roots]
def clique(X,n=8):
    if not n:return True
    while X.bit_count()>=n:
        i=next(bits(X))
        X ^= 1<<i
        if clique(X&adj[i],n-1):return True
    return False
def eigen(p,m):
    def ok(a):
        b=tuple((-1 if m>>j&1 else 1)*a[p[j]] for j in I)
        return a==b or a==tuple(-x for x in b)
    return sum(1<<i for i,a in enumerate(roots) if ok(a))
def take(rows):
    L=[]
    for x in rows:
        if rank(L+[x])>len(L):L.append(x)
    return L
def pair(a,b):
    return (sum(x*y for x,y in zip(a,b))//2)%2
basis=[]
for a in roots:
    if rank(sum(pair(x,y)<<j for j,y in enumerate(roots)) for x in basis+[a])>len(basis):
        basis.append(a)
    if len(basis)==8:break
assert len(basis)==8
def addr(a):
    return sum(pair(a,b)<<j for j,b in enumerate(basis))
def kummer(R):
    fixed=[]; act=[]
    for p,m in R:
        def move(a):
            return tuple((-1 if m>>i&1 else 1)*a[p[i]] for i in I)
        L=take(addr(a) for a in roots if move(a)==a)
        assert len(L)==sum(i<p[i] or (i==p[i] and not m>>i&1) for i in I)
        fixed.append(L)
        A=[0]*256
        for x,y in zip(span(list(map(addr,basis))),span([addr(move(a)) for a in basis])):
            A[x]=y
        act.append(A)
    def check(B):
        rows=[]
        for idx,x in enumerate(span(B)):
            if idx:
                for h in fixed[x]:
                    y=row=0
                    for j in bits(idx):
                        row |= act[y][h]<<(8*j)
                        y ^= B[j]
                    rows.append(row)
        return 8*len(B)-rank(rows)-8
    return check
E=[one,(0,1,2,3,5,4,7,6)]
R,calc=setup(E)
B=[R.index((E[int(i==0)],m)) for i,m in enumerate([8,241,242,196])]
X=eigen(one,0)
for b in B:X &= eigen(*R[b])
assert list(bits(X))==[0,1,2,3] and calc(B,True)==(7,7)
assert kummer(R)(B)==2
assert Counter(len(E) for E in projections())=={1:1,2:3,4:10,8:6,16:1}
G=span([177,210,116,232])
assert len({tuple(sorted(sum(1<<a[i] for i in bits(m)) for m in G)) for a in AG})==8
primes=[17,89,257,769]
for p in primes:
    assert p%8==1 and all(p%i for i in range(2,int(p**.5)+1))
    assert all(pow(q,(p-1)//2,p)==1 for q in primes if q!=p)
Y=[Counter(),Counter()]
for E in projections():
    R,calc=setup(E)
    check=kummer(R)
    if len(E)==1:
        assert check([177,210,116,232])==8
        continue
    masks=[eigen(*x) for x in R]
    for B in groups(E):
        X=masks[0]
        for b in B:X &= masks[b]
        t=int(clique(X))
        d=calc(B)
        assert check(B)==d
        Y[t][len(B),d]+=1
for H in Y:print(sorted(H.items()))
def diagonal():
    H=Counter()
    for B in groups([one]):
        u=rank(sum(synd(b&(1<<i))<<(4*j) for j,b in enumerate(B)) for i in I)
        v=rank(sum(h<<(4*j) for j in bits(idx))
               for idx,m in enumerate(span(B)) if idx
               for h,c in enumerate(C) if h and not c&m)
        d=4*len(B)-u-v
        H[len(B),d]+=1
    print(sorted(H.items()))
diagonal()
~~~
