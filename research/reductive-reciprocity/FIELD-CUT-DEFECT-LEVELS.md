# Detecting the negative central character at levels 1, 2 and 3

Let $E=\mathbf Q(w)$ with $w^2=-17$, $\mathcal O=\mathbf Z[w]$, $G=U(I_8)$, $H=SU(I_8)$ and $T=U(1)$ over $\mathbf Q$. Write $C=T[8]=Z_H$. Use the full lattice stabilizer
$$
 K=\prod_p K_p,\qquad K_p=H(\mathbf Q_p)\cap GL_8(\mathcal O\otimes\mathbf Z_p).
$$
Let $J(\mathfrak m)$ be its principal kernel modulo the nonzero integral ideal $\mathfrak m$ of $\mathcal O$, with $J(1)=K$. A rational integer as argument means its extended ideal. At a split prime a single projection suffices by unitarity. Set $\mathfrak l=(2,1+w)$, so $(2)=\mathfrak l^2$. Put
$$
 X=H(\mathbf Q)\backslash H(\mathbf A)/C(\mathbf A),\qquad
 R=H(\mathbf R)/C(\mathbf R),\qquad
 Y_J=X/(R\times J),\qquad h_J=|Y_J|.
$$
Use $+$ and $-$ for the two signs of the central power defect on $X$. In particular the archimedean type of the example in [Central unitary count §§4,7](https://github.com/jawest/langlands-atg/blob/b2dea052e116c9d709b7e8065c750515d0bd3a40/research/reductive-reciprocity/FIELD-CUT-CENTRAL-UNITARY-COUNT.md) is the trivial type.

## Result

**The loss is already visible at level one. The first rational principal level with a free defect action is 2. The first with that action free and every real stabilizer trivial is 3, a single good split prime.** More precisely, for the trivial real type let $d_\pm(J)=\dim L^2(X)^{R\times J,\pm}$.

| Level | Nonidentity defect on $Y_J$ | Real stabilizers on $X/J$ | Lower bound on $d_-(J)$ |
|---|---|---|---:|
| $1$ | both a fixed point and a moved pair | nontrivial somewhere | $1$ |
| $\mathfrak l$ | both a fixed point and moved pairs | nontrivial somewhere | $4\,608$ |
| $2$ | free | elementary abelian of order at most $64$, attained | $618\,475\,290\,624$ |
| $3$ | free | trivial | $186\,345\,411\,494\,319\,439\,773\,840$ |

At $1,\mathfrak l$ one has $d_+>d_-$. At $2,3$ both equal $h_J/2$. For **every** irreducible representation $\tau$ of $R$, write $d_\pm(J,\tau)=\dim\mathrm{Hom}_R(\tau,L^2(X)^{J,\pm})$. Then
$$
  d_+(J,\tau)=d_-(J,\tau)=\frac{h_J}{2}\dim\tau                   \tag{1}
$$
whenever the modulus has an odd prime factor or is divisible by $\mathfrak l^3$. For level 2 the signs still have equal dimensions in every type, with a stabilizer correction given in §4. The uncorrected equality (1) fails there for the adjoint type. These criteria give the exact principal-ideal thresholds for the two freeness assertions. The favorable assertions persist upon shrinking $J$.

These are unconditional statements about dimensions and the action on automorphic functions. They require no classification of packets. The lower bounds use only the orbit above a single pair of classes. No total class number is assumed.

## 1. The projector and its fixed-point equation

Here are details specializing [Global projector §§1,3](https://github.com/jawest/langlands-atg/blob/b2dea052e116c9d709b7e8065c750515d0bd3a40/research/reductive-reciprocity/FIELD-CUT-UNITARY-GLOBAL-PROJECTOR.md#L13-L92). Write $[T]=T(\mathbf Q)\backslash T(\mathbf A)$, $s(t)=\mathrm{diag}(t,1,\ldots,1)$ and
$$
 \alpha=(1+w)/3,\qquad a=16/\alpha^8.
$$
Then $N\alpha=2$ and $a\in T(\mathbf Q)$. Choose $x_v$ of norm two and eighth power 16, and put $z=x/\alpha$. At infinity use $\sqrt2$. At two take $i=w/\sqrt{17}$ and $x_2=1+i$, since $17\equiv1\bmod8$. At odd nonsplit primes in classes $1,7\bmod8$ take $\sqrt2$ in the base, including at 17. For inert primes in classes $3,5$ use $1+i,\sqrt{-2}$ respectively, with the square roots in the unramified quadratic field. At split odd primes take $(r,2/r)$ using one of $\sqrt2,\sqrt{-2},1+i$ available over the base. Thus $z\in T(\mathbf A)$ and $z^8=a$. Its sign is detected by the nontrivial character on the square subgroup of the ideal class group as in [Defect classification §3.1](https://github.com/jawest/langlands-atg/blob/b2dea052e116c9d709b7e8065c750515d0bd3a40/research/reductive-reciprocity/FIELD-CUT-UNITARY-DEFECT-CLASSIFICATION.md#L72-L79). In fact the two valuations of $\alpha$ above 3 are opposite of magnitude one.

For completeness, the defect $[T][8]/\mathrm{im}C(\mathbf A)$ identifies via eighth power with $(T(\mathbf Q)\cap T(\mathbf A)^8)/T(\mathbf Q)^8$. It injects into the everywhere-local eighth-power kernel over $E$ since the norm of a global root is positive with eighth power one. In the splitting field of any such binomial each Galois element fixes some root by Chebotarev. Over $E(\mu_8)$ translations with a fixed point are trivial. The cocycle on $(\mathbf Z/8)^\times$ in $\mathbf Z/8$ is a coboundary on every cyclic subgroup. Kill its value at $-1$ by a coboundary, leaving only the value $0$ or $4$ at 5. The example is nontrivial since $E\cap\mathbf Q(\mu_8)=\mathbf Q$ and $\sqrt2\,\mu_8$ contains no rational number. Thus the defect has order exactly two.

The involution on $X$ is induced by left multiplication by $s(a)^{-1}z$, well defined since $s(a)$ normalizes $H(\mathbf Q)$. It commutes with right translations. The plus part is exactly the closed span of restrictions with trivial $G$-center. Indeed, on saturating the determinant-one fibre by the scalar center, two presentations differ on that fibre by such a translation with scalar class in $[T][8]$. An invariant continuous function extends consistently to that closed saturation, then to the compact quotient of $G$, and averaging by its compact scalar quotient gives a center-trivial extension. Approximation by smooth finite-level compact types and projection give the closed-span assertion. This proof uses continuous vectors before completion and does not evaluate arbitrary $L^2$ functions on a null fibre.

Represent a point of $Y_J$ by $h\in H(\mathbf A_f)$. The fixed-point equation for the defect is equivalent to the existence of a matrix $B\in GL_8(E)$ with
$$
           B^*B=2I,\qquad \det B=16,\qquad
           h_p^{-1}B h_p\in x_p C(\mathbf Q_p)J_p
           \quad\text{at every finite }p.                       \tag{2}
$$
For the product levels under discussion this follows by writing
$s(a)^{-1}z_f h=\gamma h c_f j$ and taking $B=\alpha s(a)\gamma$. Conversely divide by $\alpha s(a)$ on the left. At infinity the free choice of right rotation absorbs the remaining component. Thus the rational object to exclude is a **similitude**. Testing only torsion in $SU_8(\mathbf Q)$ would miss it.

The stabilizer for the right $R$ action on $X/J$ at that orbit is isomorphic to
$$
  A_h(J)=
 \{\gamma\in H(\mathbf Q): h_p^{-1}\gamma h_p\in C(\mathbf Q_p)J_p
                         \text{ for all }p\}/\{\pm I\}.          \tag{3}
$$
Indeed the rational witness fixes the real rotation uniquely modulo its center. Both descriptions are independent of local eighth-root choices. Since $C(\mathbf Q_p)\subset K_p$, it is convenient to regard the actual finite level as $C(\mathbf A_f)J$.

## 2. Two different lattice classes at small level

First take $h=1$. At all odd primes $x_p$ is a unit. At two it generates $\mathfrak l$ locally. Equation (2) at full level forces every entry of $B$ into $\mathfrak l$. But for $u+vw\in\mathfrak l$ the norm is $u^2+17v^2$, at least four if nonzero, since a rational integer in the ideal is even. This contradicts the column norm two. Consequently the standard class is moved, as is every point above it at every finer level. The two full-level classes already support an antisymmetric difference of characteristic functions.

Next let $B$ be the sum of four diagonal blocks
$$
             B_0=\begin{pmatrix}1&1\\-1&1\end{pmatrix}.
$$
It has multiplier two and determinant 16. For odd $p$ take $h_p=1$ since $B/x_p$ is integral of determinant one and unitary. At two use on each block the columns $(1,i)^t/(1+i)$ and $(1,-i)^t/(1+i)$. They are orthonormal, and diagonalize $B_0$ with entries $1+i,1-i$. Make the total determinant one by multiplying one column by its inverse determinant, a norm-one scalar. Then $h_2^{-1}Bh_2/x_2$ has entries $1,-i$ on each diagonal pair and is identity modulo $\mathfrak l$. This gives a fixed point even at $J(\mathfrak l)$. There is no requirement that $h_2$ be integral. Restricting to the standard lattice would give a false full-level freeness proof. This witness has nontrivial projective order four.

For a finite involution set with $f_J$ fixed points, counting the two-element orbits gives
$$
                      d_\pm(J)=(h_J\pm f_J)/2.                   \tag{4}
$$
In particular at these first two levels $f_J\ge1$. Signed diagonal changes of determinant one give noncentral real stabilizers at the standard point even modulo 2.

## 3. Uniform exclusion of rational torsion

Both $B$ in (2) and $\gamma$ in (3) have finite order **in the projective group**. Indeed their conjugation actions on $\mathrm{End}_E(E^8)$ preserve the endomorphism lattice of the global lattice specified by $h_p\mathcal O_p^8$ at every finite place. Scalar factors cancel. This lattice is obtained by intersecting the local lattices in the rational space, with only finitely many nonstandard conditions. At infinity conjugation by a unitary similitude preserves the positive Hilbert–Schmidt norm. The isometry group of a positive definite integral lattice is finite by bounding images of a basis. The kernel of conjugation is exactly the scalars.

We recall the elementary local bound to make clear which primes work. Normalize $v(p)=1$. A matrix $1+U$ with minimum entry valuation $s>1/(p-1)$ has no nontrivial finite order. Indeed a prime-to-$p$ power preserves $s$ for the difference from one, and the $p$th power raises it to exactly $s+1$ by the binomial theorem. At boundary or shallower depth $s>0$ all torsion is $p$-primary by the prime-to-$p$ assertion.

At an odd unramified prime the adjoint action of a scalar modulo the prime has $s\ge1$, so projective torsion is impossible. At 17 even the ramified prime ideal gives $s\ge1/2>1/16$. At $\mathfrak l^3$ one has $s\ge3/2>1$. Trivial projective action forces rational scalarity. In (3) this is trivial in the quotient. In (2) it would give an element of $E$ of eighth power 16, already excluded. This proves both freeness assertions for these levels, with no bound on the orders of cyclotomic eigenvalues needed. At a split place apply the test in just one component, since scalarity descends from that embedding.

**The boundary at 2.** At rational level 2 a finite-order adjoint matrix congruent to one modulo 2 has square congruent to one modulo 4, hence its square is one. In (2) it follows that $B^2=dI$, $d\in E$, and $d^8=16^2$. Thus $d=\pm2$ because $\mu_8(E)=\{\pm1\}$. Locally at two write $h_2^{-1}Bh_2=(1+i)c(1+2U)$ with $c\in C(\mathbf Q_2)=\mu_4$. The latter equality follows from $E_2=\mathbf Q_2(i)$ and $[\mathbf Q_2(\mu_8):\mathbf Q_2]=4$ by Eisenstein after translation. Squaring would give
$$
                     d/(2i c^2)\equiv1\pmod{4\mathcal O_2}.
$$
The left side is $\pm i$, not even one modulo 2 since $v_{\mathfrak l}(1\pm i)=1$. This contradiction eliminates the defect but leaves ordinary rational torsion.

For (3) the same reasoning gives $\gamma^2=\pm I$. Two rational representatives commute because after conjugation at two their commutator is one modulo 4 and is torsion (each lies in the finite rational isometry group of the lattice). All representatives can therefore be simultaneously diagonalized over $\mathbf C$. Dividing each by a common eigenvalue gives a diagonal sign matrix of determinant one since the eigenvalues are fourth roots. Modulo scalar sign this embeds (3) into a group of order $2^6$. Equality holds at the standard lattice: its integral isometries are signed permutations since norm-one entries are only $\pm1$. Reduction modulo 2 up to scalars forces the permutation to be trivial. The determinant-one diagonal signs modulo global signs give exactly 64.

## 4. What the half-count measures

For each $R$-orbit above $y\in Y_J$ the multiplicity of $\tau$ in its functions is $\dim \tau^{A_y}$ by compact Frobenius reciprocity. When the defect acts freely on $Y_J$ it exchanges each such orbit with an equivariantly isomorphic orbit. Hence
$$
       d_+(J,\tau)=d_-(J,\tau)=\tfrac12\sum_{y\in Y_J}\dim\tau^{A_y}.
                                                                    \tag{5}
$$
This gives (1) with trivial stabilizers. At level 2 the standard orbit has adjoint invariants of dimension seven, the traceless diagonal matrices, rather than 63: a pair of diagonal sign changes separates any two distinct coordinates. Thus (1) is strictly too large for that type. In fact each sign falls short by at least $56\cdot618475290624$ using the standard fibre computed below, since the projective congruence level is normal in $K$.

In automorphic notation, for the trivial type the quantity measured is
$$
 d_-(J)=\sum_{\sigma:\ \sigma_\infty=1,\ \omega_\sigma=1}
                   m_-(\sigma)\,\dim\sigma_f^J .
$$
The sum runs over irreducible representations, with negative multiplicity taken on the automorphic multiplicity space. A positive value proves an actual negative copy by the compact spectral decomposition. Neither the number of inequivalent $\sigma$ nor an individual multiplicity equals this dimension in general. An irreducible could in principle also occur with positive sign. A particular ramified packet from the earlier papers is not placed at these levels by the argument. At nontrivial infinity type one further multiplies the Hom dimension by $\dim\tau$ to obtain the dimension of the isotypic subspace.

## 5. Explicit lower bounds from one moved pair

Let $\Gamma=H(\mathbf Q)\cap K$, of order $2^7 8!$ by the signed-permutation calculation. For a normal level inside $K$, the number of points of $Y_J$ above the standard class is exactly
$$
                 [K:\Gamma\, C(\mathbf A_f) J].                  \tag{6}
$$
Indeed the local scalar center already lies in $K$, so rational elements identifying two representatives in $K$ must themselves be integral. The mate of the standard class supplies a disjoint equal fibre, paired by the defect. Consequently (6) is a lower bound for $d_-(J)$ and also for $d_+(J)$.

### The one good prime

Three splits because $-17\equiv1\bmod3$. Here $K_3=SL_8(\mathbf Z_3)$ in one projection. Reduction is onto by elementary matrices and the local center reduces to $\{\pm I\}$ already in $\Gamma$. The signed permutations remain distinct. Hence (6) at $J(3^r)$ equals
$$
    3^{63(r-1)}
    \frac{3^{28}\prod_{j=2}^8(3^j-1)}{2^7\,8!}
    =3^{63(r-1)}\,186345411494319439773840 .
$$
Indeed the successive kernels are traceless matrices over $\mathbf F_3$. The full $h_{J(3^r)}$ also scales by $3^{63(r-1)}$ from $r=1$, since all projective stabilizers have disappeared and the center has no further kernel. This proves unbounded omitted dimension along a single good-prime tower. At $r=1$ the same lower bound times $\dim\tau$ applies to every Hom space of either sign.

### Exact standard fibre at the two shallow dyadic levels

Put $\lambda=1+i$. Let $P$ denote the image of $K_2$ modulo $\lambda$. It preserves the dot product over $\mathbf F_2$ and fixes $\mathbf e=(1,\ldots,1)$. On $V=\mathbf e^\perp$ it preserves $\mathrm{wt}(x)/2\bmod2$ **if** the norms of the chosen lifts agree modulo four with their binary weights. A lift of a zero coordinate might contribute two modulo four. We must therefore check this point, rather than assume an orthogonal reduction of that quadratic form.

In fact preservation of that quadratic refinement is false. The exact answer is
$$
       P=O(\mathbf F_2^8,\text{dot product}),\qquad
       |P|=2^7|\mathrm{Sp}_6(2)|=185794560 .
$$
Here is a direct proof avoiding any smoothness assumption on a ramified integral model.

For every nonzero even vector $v\ne\mathbf e$ lift the transvection $t_v:x\mapsto x+(x\cdot v)v$. In weight two or six take the binary lift $u$. In weight four give one zero coordinate the entry $\lambda$ instead, so the norm becomes six. The unitary reflection $I-2uu^*/(u^*u)$ is integral and reduces to $t_v$. Correct its determinant by a diagonal minus sign invisible modulo $\lambda$. The weight-four example changes a coordinate vector on its support to a vector of weight three.

The quotient $V/\langle\mathbf e\rangle$ is symplectic of dimension six, and all symplectic transvections have been lifted. They generate the symplectic group: transvections send a nonzero vector to any other by using the sum for a pair of pairing one or an intermediate vector for an orthogonal distinct pair. Once a vector is fixed, its symplectic partners can be matched using the same procedure in its stabilizer (for orthogonal distinct partners, first add the fixed vector to one partner). Induct on the orthogonal complement of the matched pair. Counting ordered symplectic bases gives $2^9(2^2-1)(2^4-1)(2^6-1)$.

In the kernel of this quotient action there are at most $2^6$ choices for the linear functional by which an element adds multiples of $\mathbf e$ on $V$, since it fixes $\mathbf e$. Once this is prescribed, the image of an odd vector is determined up to $\mathbf e$ by its pairings with $V$. All choices occur. For $v\in V-\{0,\mathbf e\}$ the product $N_v=t_vt_{v+\mathbf e}$ acts by
$$
 x\longmapsto x+(x\cdot\mathbf e)v+(x\cdot v+x\cdot\mathbf e)\mathbf e.
$$
This supplies every nonzero functional on the quotient. For two disjoint pairs $v,u$ one has $N_vN_uN_{v+u}=t_{\mathbf e}$. This supplies the last bit and proves the order. The rational signed permutations reduce to $S_8$ and the local center to one. Formula (6) is therefore $4608$ at $\mathfrak l$.

Now consider the kernel from reduction modulo $2$ to reduction modulo $\lambda$. Write a kernel element modulo $2$ as $I+\lambda A$ with $A$ binary. Multiplication adds the $A$'s. Unitarity gives $A=A^t$ and determinant one gives $\mathrm{tr}A=0$. Each column must have even off-diagonal sum. Indeed a diagonal entry congruent to $1$ or $1+\lambda$ modulo 2 has norm $1\bmod4$, and an off-diagonal entry congruent to zero or $\lambda$ contributes zero or two modulo four. Thus the upper bound on dimension is $7+(28-7)=28$, consisting of trace-zero diagonals and the binary cycle space of the complete graph.

These constraints suffice. Diagonal pairs $i,-i$ give the trace-zero diagonals. For a binary vector $u$ supported on a triple, $I+(i-1)uu^*/3$ acts by $i$ on that line and by one on its orthogonal complement. Correct its determinant by one diagonal entry $-i$. Modulo 2 this gives the triangle off the diagonal. Triangles through a fixed vertex form a basis of the cycle space by eliminating all edges away from the vertex. Thus the kernel has exactly $2^{28}$ elements. Modulo 2 rational signed permutations still give only $S_8$, while $\mu_4$ gives a disjoint extra scalar factor of order two. Hence (6) equals
$$
                  4608\cdot 2^{27}=618475290624.
$$
This calculation uses the actual integral isometries, not all points of a possibly nonsmooth special fibre.

## 6. Reproducible checks

The following standard-library code checks the numerical indices, all the generating transvection lift norms, the exceptional central transvection, the binary kernel dimension and the scalar obstruction. The proofs above supply coverage over the whole genus. The code does not enumerate that genus.

~~~python
from math import prod, factorial
def dot(x,y):
    return (x & y).bit_count() % 2
def t(v,x):
    return x ^ (v if dot(v,x) else 0)
def N(v,x):
    return t(v,t(v^255,x))
def rank(rows):
    piv={}
    for x in rows:
        while x:
            j=x.bit_length()-1
            if j not in piv:
                piv[j]=x
                break
            x ^= piv[j]
    return len(piv)

for v in range(1,255):
    w=v.bit_count()
    if w%2: continue
    norm=w+2*(w==4)
    assert norm in (2,6) and norm%4==2
    for x in range(256):
        assert N(v,x)==x^(v if dot(x,255) else 0)^(
            255 if dot(x,v)^dot(x,255) else 0)
assert t(15,1).bit_count()==3
for x in range(256):
    assert N(3,N(12,N(15,x)))==t(255,x)
def entry(i,j):
    return 1<<(8*i+j)
rows=[entry(0,0)|entry(i,i) for i in range(1,8)]
for i in range(1,8):
    for j in range(1,i):
        s=[0,i,j]
        rows.append(sum(entry(u,v) for u in s for v in s)^entry(0,0))
assert rank(rows)==28
assert all((1+k*k)%4==2 for k in (-1,1))  # norm of 1 +/- i
sp=2**9*prod(4**j-1 for j in (1,2,3))
P=128*sp
assert P==185794560 and P//factorial(8)==4608
assert 4608*2**27==618475290624
sl=3**28*prod(3**j-1 for j in range(2,9))
assert divmod(sl,128*factorial(8))==(186345411494319439773840,0)
assert 17%3==2 and 17%8==1
print("indices, lifts, kernel and dyadic obstruction checked")
~~~

The useful distinction is between the first visible sign, the first free involution on the class set and the first free real action as well. The standard lattice, the four norm-two rotation blocks and the residual sign changes separate those three tests.
