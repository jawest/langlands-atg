# Sharp leg count for fixed split GL₂ point lattices

This gives the matching leg-count lower bound for the [Newton construction](gl2-newton-bits.md). For bit $k\ge2$ indexed from zero put $d=2^{k-2}$. In the fixed standard point-multiplicity model the universal minimum is **$4d$ standard legs**, both to recover the literal bit and to separate every pair of odd prime powers agreeing modulo $2^k$ but differing modulo $2^{k+1}$. For modulus 32 this gives sixteen legs, including the exclusion of fifteen.

The uniformity assumption matters. For the particular pair $5,5^{1+d}$, if admissibility is required only at that pair, **$2d$ legs** are necessary and sufficient. The deficit of the shorter construction is failure of stability at 3.

## Scope

Use the split standard minuscule central sheaf $J$ with integral coefficients $\mathcal O=\mathbf Z_2$ and the fixed tame marking recalled in the appendix. Put $X_n=J^{\star n}$. Use geometric maps out of a length-zero point, with its ordinary induced Weil arrow, and fixed multiplicity lattices inside the resulting point sum. Concretely, identify multiplicity coordinates across base fields by the geometric word maps below. One may take a fixed stable subspace and any full lattice there given by the same coordinates, including lattices from successive inverse images. Arbitrary multiplicities of weights do not help. The measurement is in the resulting reduced point multiplicity, with a fixed marking, or uses induced maps such as geometric Hom between such reductions. The universal test must be stable for all odd prime powers. One may also require stability just at 3 and 5 and extension compatibility at $5^{1+d}$ for the lower bound.

This does not address modifications first made on nonpoint constituents, varying markings, additional Weil inputs, torsion comparisons before taking the lattice, or general endomorphism spaces of $X_n$. All point Hom here is in the equivariant perverse heart used for regular projection. The estimate on the available weights is proved below, rather than assumed from the modular Jordan block.

## 1. Every point weight, including for odd powers

Set $j=\lfloor n/2\rfloor$, $b=n-2j$. Use the product $Z_j$ of $j$ determinant point lines, and for $b=1$ append the maximal point subobject $I$ of $J$. Let $R_n=Z_j\star I^{\star b}$. The indicated component contains just one length-zero point for GL₂. The point line $R_n$ serves as the reference for the induced arrows, so all weights below are relative. The standard projected basis is $e,v$ with $N v=e$ and $Ne=0$ for $N=m-1$.

For the odd factor, if $i$ includes the nodal point, $I=i_*{}^pH^0i^!J$ has point-free quotient in the sense of having no point subobject, by the long exact sequence of $i^!$ and $i^!i_*=\mathrm{id}$. The quotient is flat because its two-kernel is supported at the point. $I$ is free there as a subobject of a flat object. Since the image of $N$ is supported there and $NI=0$, the reduction of $I$ projects into the monodromy kernel line, containing the nonzero image of the projected $N$. The exact projection preserves point simples. Thus $I$ has rank one and its inclusion projects to the letter $e$ up to a common scalar. Its inclusion with induced arrow has relative weight zero.

**Claim.** The full integral geometric Hom from $R_n$ to $X_n$ has a basis with Frobenius eigenvalues
$$
 q^{j-r}\quad\text{with multiplicity}\quad
 \binom nr-\binom n{r-1},\qquad 0\le r\le j .
$$
Use $\binom n{-1}=0$. In particular its exponents lie in $[0,j]$.

For a ballot word of length $n$ on $e,v$ (each prefix has at least as many $e$ as $v$), pair each $v$ with the nearest available preceding $e$. With $r$ pairs, place the integral alternating map on each pair, and $e$ at the remaining sites. More precisely start with the $j$ alternating pairs, applying $N$ on the first leg of $j-r$ of them, and append $I\hookrightarrow J$ if necessary. Permute by corrected exchanges and choose signs so the cups read $ev-ve$ and changed pairs read $ee$. Their images after reduction and projection are precisely the signed cup tensors modulo two. These are actual maps from $R_n$ because the point convolution and the target standard convolution are perverse. Each changed pair contributes a factor $q$ by $F(N)=qN$. No half twist is used.

In lexicographic order $e<v$ the least word of each tensor is the defining ballot word with unit coefficient. Thus they are independent. The reflection count for $r$ letters $v$ is the displayed multiplicity (exchange letters through the first violating prefix to count the bad words). Summed over $r$, this gives $\binom nj$.

There can be no additional independent modular point columns. Exact regular projection detects every kernel in a sum of point simples and embeds the point Hom in the full algebraic translation invariants of $W^{\otimes n}$, after cancelling the common scalar. Their dimension is at most $\binom nj$. Indeed for $s\ge1$ the sequence
$$
 0\to\det W\otimes\operatorname{Sym}^{s-1}W
 \longrightarrow W\otimes\operatorname{Sym}^{s}W
 \longrightarrow\operatorname{Sym}^{s+1}W\to0
$$
is exact in any characteristic by multiplication and $f\mapsto e\otimes vf-v\otimes ef$, with the determinant factor understood. Starting with degree zero gives a filtration indexed by nonnegative up/down paths, exactly the ballot words. Each ordinary symmetric power has a single algebraic translation invariant, by the highest power of $t$ in $v\mapsto v+te$. Determinant factors are trivial on translations. Left exactness of invariants gives the bound. This step uses the polynomial group, not one sampled element.

For the integral conclusion, point Hom is a finite module, computed from the degree-zero point costalk with the connected point stabilizer, and torsion free by flatness of $X_n$. Reduction of this module modulo two injects into modular Hom by the kernel sequence of $X_n\to\bar X_n$ and factorization through $\bar R_n$. Scalar extension cannot introduce a relation among images of independent point columns, since their joint source is a sum of point simples and an injection stays monic under field extension. The bound just proved and Nakayama now give the integral basis. The evaluation from the corresponding sum of point lines is saturated: its reduction is monic, any integral kernel would give a primitive relation by division by two, and the quotient has no two-torsion by the snake lemma.

## 2. Why a nonsplit lattice cannot combine both parities cheaply

On any fixed multiplicity lattice $\Lambda$ as above, use the rational simultaneous eigenweight coordinates and write $D(x)=\operatorname{diag}(x^{i})$ with exponents $0\le i\le j$, allowing repetition. In the universal setup $D(-1)$ preserves $\Lambda$. In fact powers of 5 are dense in $1+4\mathbf Z_2$ since $v_2(5^{2^s}-1)=s+2$. Approximate $-3$ by these powers and compose with $D(3)^{-1}$. This argument also works on the chosen rational subspace, by closedness and continuity.

Let $P_\pm=(1\pm D(-1))/2$ and $\Lambda_\pm=P_\pm\Lambda$. These projected lattices need not lie in $\Lambda$, but **$2\Lambda_\pm\subseteq\Lambda$**. Both are stable under $U=D(5)-1$. If fewer than $4d$ legs are used, $j\le2d-1$, so each parity has at most $d$ distinct exponents. On each projected space $U$ is killed by the monic polynomial
$$
                  \prod_{i\ {\rm present,\ given\ parity}}(T-(5^i-1)).
$$
Every nonleading coefficient is divisible by four. This uses distinct eigenvalues only, regardless of multiplicity. Evaluating on the projected lattice gives $U^d\Lambda_\pm\subseteq4\Lambda_\pm$. Therefore
$$
           U^d\Lambda\subseteq4\Lambda_++4\Lambda_-\subseteq2\Lambda .
$$
The two powers of two available on each parity pay for the possible denominator of the parity projections, leaving one after reduction.

Since $d$ is a power of two, $\overline{D(5)}^d=1$. Thus $5$ and $5^{1+d}$ act identically on the entire marked reduction, although $v_2(5^{1+d}-5)=k$. This also rules out combining several such shorter tests through operations on their reduced diagrams. It proves the universal lower bound.

## 3. Attainment and the pair-only contrast

At $n=4d$ choose one column $z_{2i}$ of each weight $2i$ for $0\le i\le d$, together with $u$ of weight one. In the point multiplicity take $v(x)=u+\sum_i(1+8x)^i z_{2i}$ and the Newton basis $b_i=\Delta^i v(0)$, $b_*=2u$. The leading coefficients $8^ii!$ in the respective even rows and the last coefficient 2 give full rank. Put $s=(q^2-1)/8$. The identity $D(q)v(x)=v(s+q^2x)+(q-1)u$ gives stability and the first column
$$
                    \sum_{i=0}^d\binom{s}{i}b_i+\tfrac{q-1}2 b_* .
$$
The $d$-th coefficient separates every requested pair since $v_2(s_q-s_{q'})=k-2$. For the literal bit, write $\pm q=1+4y$ with sign chosen to give residue one modulo four. Then $s=y+2y^2$. This polynomial preserves valuations of differences and is bijective modulo $2d$. Bit $k-2$ of its inverse changes by one on shifting $s$ by $d$, as does $\binom{s}{d}\bmod2$. Their sum therefore has period $d$ and is a fixed binary combination of $\binom{s}{i}$ for $0\le i<d$ by triangularity and periodicity. Add the $b_*$ coefficient, since negation flips every positive bit of an odd number. This is one fixed marked linear reading. The integral lattice is obtainable by successive inverse images using $\Lambda+2^t S$ in the ambient point sum $S$.

For just $5,5^{1+d}$ drop stability at 3. With $n<2d$, the entire interval $[0,j]$ has at most $d$ distinct exponents, so the preceding polynomial proof works directly without parity projections. With $n=2d$ use one column $z_i$ in each weight $0,\ldots,d$. Take $v=\sum_i z_i$ and the integral lattice generated by $v,Uv,\ldots,U^dv$. This is a basis over the fraction field by Vandermonde, and the last vector is taken by $U$ into four times the lattice by the degree $d+1$ polynomial above on all weights. Thus $D(5)$ and its positive powers preserve it with unit determinant. The reduction of $U$ is one chain of length $d+1$, so the two first columns differ by $U^dv$ modulo two. This eight-leg modulus-32 example distinguishes $5$ from $3125$, but its lattice cannot be stable under $D(3)$ by §2. This is a marked test only. For odd extension degree the unipotent Jordan ranks agree.

## Replay

Run the Python 3.9+ appendix with assertions enabled. The script expands the signed integral tensors, checks every positive translation coefficient and independently computes the binary common kernel through ten legs. It checks the extremal parity polynomials, the Newton separating coefficient and the restricted cyclic comparison for bits two through seven. The proof supplies the all-rank geometric and lattice statements.

## Geometric references and input




In this appendix $k$ in coefficient-field notation means $\overline{\mathbf F}_2$ instead of the bit index, and $\mathcal O=\mathbf Z_2$. Write $J$ for the central sheaf of the shifted standard minuscule orbit, $m$ for nearby monodromy and $L=\ker(m-1:\Pi\bar J\to\Pi\bar J)$. Our convention for transport of maps is $F(B)=w_{\rm out}F^*B\, w_{\rm in}^{-1}$. Use [Achar–Riche, Central sheaves on affine flag varieties](https://lmbp.uca.fr/~riche/central.pdf) (Book, consulted SHA-256 f3a0fea7fc1e015475024c2e1783ecdc056d763d80cff0483f6735c600fd21cc) and [Bezrukavnikov–Riche–Rider, v2](https://arxiv.org/pdf/2005.05583v2) (BRR). In the ordinary integral perverse heart, flat means that multiplication by two is monic. For flat objects the cone of two is the perverse cokernel. Thus short exact sequences with flat terms reduce exactly. All integral inverse images here are formed in that heart.

* Take the shifted central specialization of $\mathcal O_{\mathbf P^1}[1]$, without a half Tate twist. Book §5.3.1 transfers Chapters 2–4 to the étale setting of §9.5.1. Lemma 2.4.5 and §§9.5.1–2 give perverse exactness with the marked transport in (9.5.2)–(9.5.3). In particular $J$ is flat. By §2.2.4, (2.2.11)–(2.2.12), the standard degeneration has the node $x_1x_2=t$ and is smooth away from the length-zero point of the special fiber. Hence the image of $N=m_J-1$ is supported at that point. Monodromy is natural inverse rotation by Remark 5.3.1 and Corollary 9.5.3, trivial on the point subobject. Consequently $N^2=0$ integrally and $F(N)=qN$.
* Let $\tau_i$ denote adjacent exchanges induced by the **corrected** spherical symmetry. Both standard cohomology degrees are odd, so the correction is minus the raw exchange integrally, giving the ordinary tensor flip. Spherical powers here are perverse by iteration with a flat-stalk minuscule factor (Book Lemma 1.3.2), and flat by exact faithful total cohomology (Proposition 1.3.4, (1.3.6), §§1.3.3–4). For the even part with $j\ge1$ put $X=J^{\star 2j}$ and
$$
 Z=\operatorname{im}\prod_{a=1}^j(1-\tau_{2a-1})\subset X,\qquad P=X/Z .
$$
In spherical total cohomology this product has image generated by the primitive tensor $(v\otimes e-e\otimes v)^{\otimes j}$ in a basis $e,v$, since a word maps to it and every word gives zero or its signed multiple. Therefore its image and cokernel are flat and formation of the image commutes with reduction. The same holds on the flag side by the exact central functor and its tensorator (Book Theorem 3.4.1). No division by two, projector or modular fixed-space identification is needed.
* The tensorator and corrected exchanges use the same lift on all legs. In Book Proposition 3.2.1, (3.2.3), (3.4.2) and Theorem 3.5.1 the comparisons use the smooth torsor and proper convolution diagrams and relative product followed by diagonal restriction (Lemma 2.4.2 and Corollary 2.4.3). These constructions on the split diagram commute with simultaneous transport, and with derived change of coefficients by taking the cone of two on the generic pullbacks, direct images and special restrictions. Thus the above $Z,P$ carry induced arrows, and the maps $N_i$ on individual legs commute, square to zero and have weight $q$.
* Apply BRR only over $k$. The type A lattice quotients are free and $2>1$ satisfies the bound in Figure 5.1. By §5.1, Proposition 5.2, Theorem 5.4, Lemma 5.6, Propositions 3.1 and 5.8, Corollary 9.3 and Proposition 9.4, the projection is exact and the tensor calculation is restriction to the regular centralizer $\mathbf G_m\times\mathbf G_a$. Write $W=\Pi\bar J$ in coordinates $Ne=0,Nv=e$ with $v\mapsto v+t e$ and common scalar character. Corrected exchanges act by ordinary flips. In particular $\Pi\bar Z=kz$, $\Pi\bar P=W^{\otimes 2j}/kz$ for $z=(v\otimes e-e\otimes v)^{\otimes j}$.
* For the usual induced arrows, geometric Hom between these tensor subquotients, direct sums and $L^{\otimes 2j}$ has identity transport. Here one uses the split two-leg comparison of [the signed Weil bridge, §§2–4](https://github.com/jawest/langlands-atg/blob/main/paper/split-gln-weil-thresholds.md). In brief, the compatible corrected flip on the standard extends the symmetric tensor comparison to its tensor generators, duals and subquotients. A common identification of the fiber functors over the algebraically closed field gives on $W$ a matrix conjugating $1+N$ to $1+qN=1+N$. It belongs to the centralizer, hence its simultaneous action cancels on equivariant maps. Equivalently, normalization by $L$ leaves diagonal $(1,q^{-1})=(1,1)$ and a common translation. We use this only for ordinary induced arrows.


Here is a point-support check for the use of copies of $Z$. In the spherical square the open orbit of type $(2,0)$ has just one intermediate lattice, since the quotient is cyclic of length two. The convolution restricts there to a shifted free line. The corrected involution acts by $+1$ or $-1$ there. Its difference from identity has flat cokernel, even after restriction to the open orbit. This excludes $-1$ over $\mathcal O$. Hence the image is supported on the only other orbit, the determinant point $(1,1)$, and is a free line by spherical cohomology. For several pairs the product factors through the convolution of these point lines. On the spherical side one can take the pairs in succession, since convolution with each remaining standard factor is perverse exact on these sequences by the flat-stalk criterion, and convolution with a determinant point is a translation. The product image is the determinant point power. Central specialization of this point is a length-zero point line, as the central scalar lattice extends as a section over the degeneration with generic and special orbit points (equivalently tensor by the central scalar modification). In particular a sum of copies of $\bar Z$ is semisimple, and any kernel inside it is detected by the exact $\Pi$.



## Appendix: executable checks

```python
"""Exact controls for the GL2 point Hom and leg bound. Python 3, standard library."""
from itertools import product
from math import comb

def rank(bits):
    pivots = {}
    for b in bits:
        while b:
            i=b.bit_length()-1
            if i not in pivots:
                pivots[i]=b
                break
            b ^= pivots[i]
    return len(pivots)

def verify(n):
    # bit 1 is v. N sends v to e. Integral orbit expansion of signed cups.
    cols=[]; count=[0]*(n//2+1)
    for w in product((0,1),repeat=n):
        free=[]; pairs=[]
        for j,x in enumerate(w):
            if not x: free.append(j)
            elif free: pairs.append((free.pop(),j))
            else: break
        else:
            p={0:1}
            for a,b in pairs:
                p={(x|(1<<(n-1-i))):sgn*c
                   for x,c in p.items() for i,sgn in ((b,1),(a,-1))}
            assert min(p)==sum(x<<(n-i-1) for i,x in enumerate(w))
            # Check translation invariance IN Z, all positive coefficient operators.
            terms={}
            for x,c in p.items():
                y=x
                while y:
                    y=(y-1)&x
                    terms[y]=terms.get(y,0)+c
            assert not any(terms.values())
            cols.append(sum(1<<x for x in p))
            count[len(pairs)]+=1
    assert count==[comb(n,i)-(comb(n,i-1) if i else 0) for i in range(len(count))]
    # Independent kernel dimension from all coefficient rows over F2.
    rows={}
    for x in range(1<<n):
        y=x
        while y:
            y=(y-1)&x
            key=(y,(x-y).bit_count())
            rows[key]=rows.get(key,0)|(1<<x)
    assert rank(cols)==len(cols)==comb(n,n//2)==(1<<n)-rank(rows.values())
    print(n,count,len(cols))

def parity(k):
    d=1<<(k-2)
    # Worst allowed shorter interval, weights 0,...,2d-1.
    for parity in (0,1):
        f=[1]
        for i in range(parity,2*d,2):
            r=5**i-1
            f=[s-r*t for s,t in zip([0]+f,f+[0])]
        assert f[-1]==1 and all(c%4==0 for c in f[:-1])
    q=5**(1+d)
    assert (q-5)%(1<<(k+1))==1<<k
    # At length 4d, the last even Newton difference separates this pair.
    assert (comb((q*q-1)//8,d)-comb(3,d))%2==1
    # Pair-only control. Polynomial relation for D(5)-1 on d+1 distinct weights.
    f=[1]
    for i in range(d+1):
        r=5**i-1
        f=[s-r*t for s,t in zip([0]+f,f+[0])]
    assert f[-1]==1 and all(c%2==0 for c in f[:-1])
    assert (comb(d+1,d)-f[d])%2 != comb(1,d)%2
    print('bit, minimal universal legs',k,4*d)

if not __debug__:raise RuntimeError('Use Python with assertions.')
for n in range(1,11):verify(n)
for k in range(2,8):parity(k)
print('OK')
```
