# Rational orbits and the compact trace comparison for definite division unitary groups

Referee report on [FIELD-CUT-FLAG-LOGARITHM, §§2–3](https://github.com/jawest/langlands-atg/blob/185f9c073ba57eb31ab06ec736f63670c80a27f7/research/reductive-reciprocity/FIELD-CUT-FLAG-LOGARITHM.md) and [FIELD-CUT-UNITARY-BOUNDARY, §§3.2–3.3](https://github.com/jawest/langlands-atg/blob/185f9c073ba57eb31ab06ec736f63670c80a27f7/research/reductive-reciprocity/FIELD-CUT-UNITARY-BOUNDARY.md).

**Verdict.** The global trace identity holds for every definite division algebra of odd prime degree with unitary involution in the stated setting, assuming the local orbital identities below. There is a genuine reciprocity constraint in the passage to rational conjugacy. The determinant equations at the individual base places imply it, because the contributing algebra is a single field. The result does not follow just by matching characteristic polynomials.

I prove a slightly more explicit assertion. Once the polynomial and reference embeddings are fixed, the rational orbits in question are a direct sum of finite even-parity spaces. This gives an orbit-by-orbit comparison. A finite-dimensional operator argument removes the central discrepancy without multiplicity formulas or spherical eigenvalue theory. It also forces a numerical quotient-volume ratio, which admits an independent Tamagawa check.

## 1. The identity being tested

Let $E/F$ be CM quadratic over a totally real number field. Let $D/E$ be central division of odd prime degree $p$, with involution of the second kind definite at every real place. Put $G=U(D,*)$ and $H=U(I_p)$, full unitary groups. Write $[J]=J(F)\backslash J(\mathbf A_F)$. Let $S$ consist of the base places of nonzero local Brauer invariant upstairs. The involution gives opposite invariants at conjugate places. At a fixed place the invariant is killed by both two and $p$, hence zero. By Brauer reciprocity and injectivity $S$ is nonempty, finite, and consists of split places. Each nonzero invariant has denominator $p$. Fix one projection at each $v\in S$, identifying $G_v$ with $D_w^\times$ and $H_v$ with $GL_p(F_v)$.

Outside $S$ use local identifications **induced by $E_v$-algebra isomorphisms with involution**, integral almost everywhere. These exist. At nonsplit finite places adjust by similarity: scaling a Hermitian form by a scalar changes its determinant class by that scalar to the odd power $p$, and dimension and determinant classify locally. This includes dyadic fields. At infinity all forms are definite, and scaling can reverse the overall signature. At split matrix places the opposite factor is forced by the involution. At almost all places choose unimodular lattices in the matrix models, using unramified integral isometry of unimodular forms. One can discard the finitely many dyadic places when making this last almost-everywhere choice. These identifications act identically on the common center $Z=U_1(E/F)$. A gratuitous outer automorphism at a single place could change the polynomial and the center.

Use product Haar measures, common away from $S$, with integral subgroups of mass one almost everywhere. Tests are factorizable, compactly supported and smooth, with finite translation type at infinity and spherical units almost everywhere. They agree off $S$. At $v\in S$ assume

* equality of **ordinary** orbital integrals on corresponding regular elliptic elements, using identical measures on their centralizers identified by the marked generator of the field,
* vanishing on the matrix side at every noncentral semisimple element outside those classes, including singular ones.

There is no prescription at scalars. These are the local hypotheses under review, not a deduction of singular vanishing merely from regular transfer. In particular [Badulescu §4.6](https://arxiv.org/pdf/0704.2920#page=26) formulates a regular-support transfer, so that citation alone would not supply all these hypotheses for unrestricted tests. I assume the local construction and do not address spectral extraction.

**Theorem.** For such a pair,
$$
             \mathrm{tr} R_G(f_G)=\mathrm{tr} R_H(f_H).          \tag{1}
$$
Here $R$ acts by right convolution on the full compact quotient. There is no endoscopic sign or extra factor for a rational orbit.

The groups are anisotropic over $F$ since an $F$-split torus of positive dimension could not sit inside a compact real group. This includes their centers. Godement's compactness criterion gives compact adelic quotients. Equivalently one can use class number finiteness at an open compact finite level and compactness at infinity. For the latter route see [Borel, *Some finiteness properties of adele groups over number fields*, Theorems 5.1 and 5.6(ii)](https://www.numdam.org/item/PMIHES_1963__16__5_0/). Periodizing the kernel, taking its diagonal and grouping by rational conjugacy gives
$$
 \mathrm{tr} R_J(f)=\sum_{[\gamma]_{J(F)}}
 \mathrm{vol}([J_\gamma])\,O_\gamma(f).
                                                                    \tag{2}
$$
Indeed a compact set of representatives suffices, and its product with the compact support and inverse representatives meets the discrete rational group in finitely many points. At fixed finite level and fixed real types the image is finite dimensional, so the smooth kernel has the ordinary finite-rank trace. Semisimplicity follows from the faithful complex matrix realization at any definite real place. The centralizers here are anisotropic as well. The identity can also be obtained by unfolding each of the finitely many contributing classes, using counting measures on rational points throughout.

## 2. The field forced by a nonscalar contribution

A noncentral element of $D$ generates a field over $E$, and the degree divides $p$ by the double centralizer theorem. It has degree $p$. Its polynomial stays irreducible at every chosen division projection: the degree-$p$ étale algebra injects after completion and a division ring has no nontrivial idempotent. Conversely a contributing nonscalar on $H$ has irreducible characteristic polynomial at every such projection by the assumed vanishing. In particular it is irreducible globally. A rational element scalar at even one completion is scalar globally. At split places the polynomial at the opposite projection is determined by conjugate inversion. These observations exclude any missing singular noncentral rational terms.

Fix one of these polynomials over $E$ and let $L=E[x]$ have its specified root $x$. The involution sends $x$ to $x^{-1}$, and acts on $E$ by complex conjugation. It is well-defined from either contributing realization. Every conjugate of $x$ has modulus one by real definiteness. Thus the involution acts as ordinary complex conjugation under every embedding, $L_0=L^{\bar{\ }}$ is totally real, $[L_0:F]=p$ and $L=L_0E$. We classify embeddings with the generator marked. Forgetting it and quotienting by field automorphisms would change the count.

At all places $L$ splits $D$: at the nonzero invariants the local degrees are $p$ and elsewhere the assertion is automatic. Thus $L$ embeds in both ambient algebras by the maximal subfield criterion. For this step and the involution argument compare [Prasad–Rapinchuk, Propositions 2.6, 2.7, 3.1 and Theorem 3.2](https://arxiv.org/pdf/0806.0596). Below we prove the required existence and classification in the present notation.

## 3. The determinant torsor, with the norm fixed

Write $(A,\dagger)$ for either ambient algebra with involution. For an invertible symmetric $b$ call it positive if at every real place its associated pairing is positive with respect to a fixed positive definite matrix model of $\dagger$. Scaling a definite Gram matrix by $-1$ to choose such a model leaves the involution unchanged.

**Congruence lemma.** There is a $g\in A^\times$ with $g^\dagger g=b$ exactly when $b$ is positive and $\mathrm{Nrd}(b)\in N_{E/F}E^\times$. Moreover the reduced norm of $g$ may be any specified $s\in E^\times$ with $s\bar s=\mathrm{Nrd}(b)$.

Necessity is immediate. For sufficiency form the variety of the two simultaneous equations
$$
                 g^\dagger g=b,\qquad \mathrm{Nrd}g=s.
$$
It is a left torsor under $SU(A,\dagger)$: over a separable closure the algebra is an exchanged matrix pair, the first component of $g$ can be chosen with prescribed determinant, and the second is forced. The ratio $g_2g_1^{-1}$ acts simply transitively. At real places positivity solves the first equation and unitary diagonal transformations adjust the determinant. At nonsplit finite places the ordinary Hermitian matrices for the reference form and its product with $b$ have the same determinant class and dimension. Diagonalize the reference form to adjust by any norm-one scalar on one line. At split places, including $S$, write the algebra as $B\times B^{\rm op}$ with exchange involution. The first component of $g$ may be chosen with the required reduced norm, and the first equation then fixes the other component with the correct norm. Local reduced norm is surjective: in a division algebra the maximal unramified subfield supplies unit norms by unramified norm surjectivity, and a division uniformizer has reduced valuation one. Matrix factors allow the usual diagonal argument.

The group of the torsor is simply connected semisimple, an inner or outer form of $SL_p$ over the base. The Kneser–Harder–Chernousov Hasse principle now gives a global point. This is the kernel statement for localization of $H^1$, not vanishing of the entire global $H^1$ at real places. Compare [Prasad–Rapinchuk, Lemma 4.3 and its proof, p. 16](https://arxiv.org/pdf/0806.0596#page=16), where the special-unitary reduction is made explicitly. Prescribing $s$ before using simple connectedness is essential to this proof.

**Reference embedding.** Start with an algebra embedding of $L$ and suppress it in formulas. Skolem–Noether applied to the two $E$-embeddings $x\mapsto x$ and $x\mapsto\bar x^\dagger$ supplies $b\in A^\times$ satisfying $y^\dagger b=b\bar y$ for all $y\in L$. Its adjoint also intertwines. Thus $b^\dagger=b u$ with $u\in L^\times$ and $u\bar u=1$. Take $u=z/\bar z$ by Hilbert 90. Replacing $b$ by $b z$ makes it symmetric. The symmetric solutions differ by $L_0^\times$. In each archimedean diagonalization the embedding lines are orthogonal for the intertwining pairing, since the primitive idempotents are self-adjoint for it. Weak approximation in the totally real field $L_0$ lets us adjust their signs independently, making $b$ positive. Now $t=\mathrm{Nrd}(b)\in F^\times$ is totally positive and
$$
            \mathrm{Nrd}(bt)=t^{p+1}
                =N_{E/F}(t^{(p+1)/2}).
$$
Apply the lemma to $bt$. Conjugation by the resulting $g$ intertwines the two involutions. This is where odd degree eliminates the more general multinorm problem. The independently available [Prasad–Rapinchuk Theorem 4.1](https://arxiv.org/pdf/0806.0596#page=13) is an existence theorem for fields and second-kind involutions. It would not by itself prove simultaneous matching of specified local rational classes.

## 4. Exact localization of rational classes

Use an involution-preserving reference embedding $i:L\hookrightarrow A$ and abbreviate $i(y)$ by $y$. Each other marked embedding is $\mathrm{Int}(g)i$ by Skolem–Noether. The involution condition is precisely $g^\dagger g\in L_0^\times$, by the centralizer theorem. Replacing $g$ by $g z$, $z\in L^\times$, changes $g^\dagger g$ by $N_{L/L_0}z$. Two choices with the same value differ on the left by a unitary element. By the congruence lemma the set of rational classes of this polynomial, pointed by $i$, is exactly
$$
 \mathcal C=\{[a]\in L_0^\times/N_{L/L_0}L^\times:
      a\gg0,\quad N_{L_0/F}a\in N_{E/F}E^\times\}.                         \tag{3}
$$
Indeed $\mathrm{Nrd}(a)=N_{L/E}a=N_{L_0/F}a$ in the maximal subfield. The same description holds locally using étale products and imposing positivity only at infinity. In a split exchanged pair there is just one local orbit. For a local product in a matrix algebra, the use of conjugacy of embeddings follows directly by decomposing the natural module: every simple field factor occurs with multiplicity one by faithfulness and dimension. No normalizer quotient remains, as an automorphism fixing $x$ fixes all of $L$.

For finite $v$ set
$$
 B_v=\{w\mid v\text{ in } L_0:\ L/L_0\text{ is nonsplit at }w\},
 \qquad V_v=\ker\left(\mathbf F_2^{B_v}\xrightarrow{\ \sum\ }\mathbf F_2\right).
$$
An empty set gives zero space. **Localization induces a bijection**
$$
                    \mathcal C \ \simeq\ \bigoplus_{v<\infty} V_v .          \tag{4}
$$
This is a direct sum, not a product. To prove it let the bit at $w$ be the local cyclic algebra invariant of $(L/L_0,a)$ multiplied by two, with $1/2$ represented by 1. The local determinant condition is exactly even parity over each $v$, since
$$
 \omega_{E_v/F_v}(N_{L_{0,v}/F_v}a_v)
       =\prod_{w\mid v}\omega_{L_w/L_{0,w}}(a_w).
$$
This is norm functoriality of local reciprocity. In Brauer language corestriction preserves the local invariant; restriction multiplies it by local degree. Weighting the displayed bits by residue or local degrees would be an error. At infinity all bits must separately vanish by positivity. At good finite places units are norms in each unramified quadratic field.

Conversely take a finite-support array in the right hand side of (4) and insert zero real invariants. Their total sum in $\mathbf Q/\mathbf Z$ is zero. By the Brauer–Hasse–Noether exact sequence there is exactly one Brauer class over $L_0$ with these invariants. Its restriction to $L$ vanishes since the local degrees at the nonzero entries are two. The cyclic relative Brauer isomorphism represents it by a unique norm class $[a]$. Real norm positivity is automatic. Its norm to $F$ is a norm from $E$ locally everywhere by the displayed formula, thus globally by the cyclic Hasse norm theorem, or by applying Brauer injectivity once more. This proves (4). The only Hasse norm extensions used here are quadratic, including when $L_0/F$ is nonnormal. No Hasse norm theorem for $L_0/F$ is required.

**Aligning the two origins.** Choose reference embeddings on the two sides. At common places transport the division reference to the matrix model. Its position relative to the matrix reference defines $d_v\in V_v$ at finite $v$, zero at split places, with no real ambiguity. For almost all $v$, the two integral embeddings give free rank-one lattices over the maximal étale order: exclude the discriminants, indices and denominators of the given embeddings and models. Each DVR factor acts on a full lattice in a one-dimensional vector space over its fraction field. There is therefore an integral invertible linear intertwiner $g$. In a unimodular model $g^\dagger g$ and its inverse preserve the lattice and belong to the fixed étale order, so the ratio is a unit and is a norm factorwise. Hence $d_v=0$ almost everywhere.

These coordinates transform by **translation**. If the transported reference is $\mathrm{Int}(h)i$, a change by $g$ relative to it with $g^\dagger g=h a h^{-1}$ has $(gh)^\dagger(gh)=(h^\dagger h)a$. This calculation uses the identified involutions, so any scalar in a Gram-matrix similarity has canceled. By (4) the entire offset is a unique global class. Translate the matrix origin by it. After that, equal coordinates give corresponding rational orbits with the prescribed local conjugacies everywhere off $S$. At $S$ the unique orbits match by the generator. This proves both existence and uniqueness of each match.

The distinction from a general étale embedding problem is substantive. [Prasad–Rapinchuk, Example 4.6](https://arxiv.org/pdf/0806.0596) gives a second-kind obstruction with a product algebra. [Bayer-Fluckiger–Lee–Parimala, §§3–5, Theorems 3.1 and 5.1](https://arxiv.org/pdf/2109.12532) describe an obstruction group formed from functions on the factors modulo constants. With a single field this source of obstruction vanishes. With multiple factors a total parity need not imply reciprocity in each factor. Even with two factors the formal array with one nonzero bit on each factor over one base place passes total parity but fails both factorwise reciprocity tests. The prime-degree argument excludes this configuration before patching.

## 5. Orbital measures and global cancellation

The marked centralizer on either side is
$$
               T=\mathrm{Res}_{L_0/F}R^1_{L/L_0}\mathbf G_m .
$$
It is a torus, not the normalizer of a torus. A local conjugacy identifying the marked generator identifies every element of the centralizer by the same polynomial evaluation. At a division projection it identifies the local field torus by the generator convention of the hypothesis. Use one product measure $dt$ on $T(\mathbf A_F)$ with integral points of volume one almost everywhere and use the quotient of each chosen ambient measure by $dt$ for the orbital integral. At a division place changing this common torus measure rescales both integrals equally. The global centralizer volume in (2) is then literally the same number for the two orbits. There is no division by an automorphism group and no independent stable-orbit volume.

For explicit factorization, outside finitely many places the generator and its inverse are integral and generate the maximal étale orders, the extensions are unramified and the reference lattices unimodular. Lattices taken to themselves by the generator are fractional ideals over these orders. Among self-dual ones, their ratios have opposite valuations on exchanged factors and zero valuation on fixed factors. These ratios are realized by the norm-one torus using uniformizer powers. In the split linear model the full field-product torus acts transitively on the fractional ideals. Thus the good local unit orbital integral is one with the indicated measures. This also shows directly why the local identifications can be used adelically. Unfolding gives equal products in (2) for the noncentral terms. Any nonmatching class has zero contribution at a division projection by assumption. No sign from local character transfer is used in this geometric argument.

## 6. An operator proof of the scalar step

Fix all components of both tests except a fresh split place $u\notin S$ at which both original tests are the spherical unit. Such places exist by Chebotarev. Identify the common group with $P=GL_p(F_u)$ and let $K=GL_p(\mathcal O_u)$ have mass one. Vary the common component through
$$
 \mathcal B=C_c^\infty(K\backslash P/K)_{\{v_u(\det)=0\}},
$$
meaning support in the valuation-zero subgroup. It is a convolution star algebra containing $\mathbf1_K$, infinite dimensional by the distinct double cosets of $\mathrm{diag}(\varpi^j,1,\ldots,1,\varpi^{-j})$ for $j\ge0$.

For every such $h$, the already proved noncentral cancellation gives
$$
      \mathrm{tr}R_G(f_G^u h)-\mathrm{tr}R_H(f_H^u h)=C h(1).    \tag{5}
$$
Indeed a scalar $z$ at $u$ has determinant valuation $p v_u(z)$, so only unit scalars can enter, and $h(z)=h(1)$ for all of them. The set of rational scalars with that property meeting the remaining support is finite, independently of $h$, by discreteness in the adeles and compactness after inserting $\mathcal O_u^\times$. Each term has coefficient the ambient quotient volume times its other local test values. This step does not equate those volumes.

Choose on each quotient an open compact finite level away from $u$ fixing its other finite tests on both sides. Include $K$ at $u$ and project to a finite set of compact real types supporting the test. The resulting spaces $W_G,W_H$ are finite dimensional by the finite double quotient and Peter–Weyl. The full operators on the left of (5) factor through these projections, and convolution by $\mathcal B$ preserves each space. Choose a nonzero $h$ in the kernel of
$$
         \mathcal B\longrightarrow
          \mathrm{End}W_G\oplus\mathrm{End}W_H
$$
by linear algebra. The image of $h^*\star h$ is zero on both spaces, while $(h^*\star h)(1)=\int_P|h(g)|^2\,dg>0$. Substitution in (5) yields $C=0$. Returning to $\mathbf1_K$ proves (1). This avoids even the use of spherical multiplicity one. It also gives a finite bound on the required number of trial double cosets, namely $1+(\dim W_G)^2+(\dim W_H)^2$.

The proof is for full compact quotients. It uses no truncation, no cancellation between continuous spectral terms, and no assertion that an arbitrary stable character determines an individual representation. A trace with central character fixed would have to be formulated with the appropriate central projection.

## 7. Two independent checks on the scalar normalization

Assume at $v\in S$ that the division units and $GL_p(\mathcal O_v)$ each have mass one. Write $q=q_v$. Take the division unit test and the flag function of the first draft. Its value at 1 is forced by elementary flag counts. With $A_j=\prod_{i=1}^j(1-q^i)$, $A_0=1$, a composition $a$ gives $A_p/\prod A_{a_i}$ flags. For $B(X)=\sum_{j\ge0}X^j/A_j$, the flag logarithm gives
$$
 f_p(1)=A_p p[X^p]\log B(X)
       =A_p/(1-q^p)=\prod_{i=1}^{p-1}(q^i-1)=:c_v.
$$
Indeed $B(qX)=(1-X)B(X)$ and $p-1$ is even. This computation checks the scalar value only; the local orbital identities remain hypotheses.

**First check, forced scalar values.** With these tests at $S$, shrink a common finite level elsewhere to isolate the identity among contributing rational central elements. Initially only finitely many central elements are possible, and every nonidentity rational element remains nonidentity in any completion. Keep a different auxiliary place for §6. Taking the other tests to have value one at the identity, the vanishing scalar discrepancy implies
$$
                     \frac{\mathrm{vol}([G])}
                          {\mathrm{vol}([H])}=\prod_{v\in S}c_v.       \tag{6}
$$
Replace the pair at a single $v$ by any matching pair and isolate the identity again. Division by the contributions at the other places gives $f_{H,v}(1)=c_v f_{G,v}(1)$. Simultaneous translation by a local scalar preserves the matching conditions, giving the same equality **on every scalar**. Thus a scalar value is unnecessary as input but cannot be varied arbitrarily while keeping the stipulated orbital identities.

**Second check, Tamagawa measures.** The relative Tamagawa numbers of these inner forms coincide by [Kottwitz, *Stable trace formula: cuspidal tempered terms*, (5.1.1)](https://math.uchicago.edu/~drinfeld/langlands/Kottwitz.pdf#page=15), since the dual centers with Galois action agree. Their simply connected covers of the derived groups have Tamagawa number one by [Kottwitz, *Tamagawa numbers*, Annals 127 (1988), 629–646](https://annals.math.princeton.edu/1988/127-3/p05). Thus the two Tamagawa volumes coincide. To compare with (6), transport an invariant top form through the inner twist over an algebraic closure. It descends because inner automorphisms have determinant one on the Lie algebra. The convergence factors are common, as are the local measures away from $S$ for the stipulated inner identifications.

At a split division place the trace pairing on the full algebra is preserved after splitting. The matrix order has unit trace discriminant. The division maximal order has trace-discriminant valuation $p(p-1)$. In detail, write it as $\bigoplus_{j=0}^{p-1}\mathcal O_B\Pi^j$ with $B/k$ unramified of degree $p$, $\Pi^p=\varpi$ and conjugation a suitable generator of $\mathrm{Gal}(B/k)$ according to the invariant. The trace block at zero is perfect; each nonzero block pairs with $p-j$ by $\varpi$ times a perfect trace pairing, giving the stated determinant. This is the usual unramified cyclic presentation of a local division algebra. Consequently the additive lattice volume from the transported form is $q^{-p(p-1)/2}$ relative to the matrix lattice, by the square root of the absolute trace discriminant. On units the conversion to invariant multiplicative measure has factor $|\mathrm{Nrd}|^{-p}=1$. The unit fractions are $1-q^{-p}$ and $\prod_{i=1}^p(1-q^{-i})$. The relative unit mass for the transported measures is therefore
$$
 \frac{q^{-p(p-1)/2}(1-q^{-p})}{\prod_{i=1}^p(1-q^{-i})}=c_v^{-1}.
$$
Renormalizing both unit masses to one reproduces (6). This is a check on the direction of the ratio, the exponent and the absence of an extra factor $p$. The proof of (1) required no Tamagawa number theorem.

## 8. A quintic attempt to falsify orbit matching

Take $F=\mathbf Q$, $E=\mathbf Q(i)$, $L_0=\mathbf Q(\zeta_{11}+\zeta_{11}^{-1})$ and $L=L_0E$. The Galois group over $E$ is cyclic of order five. Take $\sigma$ induced by $13\bmod 11$, and
$$
 D=(L/E,\sigma,(3+2i)/(3-2i)),\qquad
 u^5=(3+2i)/(3-2i),\quad uy=\sigma(y)u,\quad u^*=u^{-1},\quad y^*=\bar y.
$$
The relations respect the involution. A complex realization by diagonal entries and a unitary cyclic shift gives definiteness. At the primes over 13 the cyclic extension is unramified of degree five since $2\bmod11$ has order five modulo sign. The opposite valuations $1,-1$ obstruct local norms. At 11 the residue of the parameter is in the order-twelve norm-one subgroup of $\mathbf F_{121}^\times$ and is a fifth power there. Hensel gives a fifth power locally. Elsewhere unit norms suffice. Thus the algebra is division with $S=\{13\}$.

Let $t=\zeta_{11}+\zeta_{11}^{-1}$ and $x=(t+i)/(t-i)$. This element has norm one and generates $L/E$ by inversion of the fractional linear transformation. At 23, the real quintic splits completely and $E$ is inert. Thus $|B_{23}|=5$. There are exactly **16 rational classes** on each side with this polynomial and zero coordinates away from 23 relative to aligned origins. One bit is impossible by the determinant equation, any two bits are possible. At 3 the real quintic is inert, so there is only one bit before the determinant equation and no freedom after it. This separates a stable polynomial test from the rational count in a case where the difference is substantial.

A local check against the wrong weighted parity is also useful. Over $\mathbf Q_3$ take a ramified quadratic CM factor $\mathbf Q_3(\sqrt{-3})$ and a degree-five fixed étale algebra comprising one unramified quadratic and three linear factors. A generator of $\mathbf F_9^\times$ on the quadratic factor has nonsquare norm in $\mathbf F_3^\times$. Its unit lift contributes one nonzero bit, although the fixed-factor degree is two. The ramified quadratic norm on units has square residue. This class alone fails the determinant equation, contrary to a degree-weighted test.

~~~python
from itertools import product
from fractions import Fraction
from math import prod

def order_mod_sign(a):
    return next(j for j in range(1,11) if pow(a,j,11) in (1,10))

assert 3**2+2**2==13
assert [order_mod_sign(x) for x in (13,23,3)]==[5,1,5]
assert (5*5)%12==1 and 23%4==3
bits=[b for b in product((0,1),repeat=5) if sum(b)%2==0]
assert len(bits)==16
assert all(tuple(x^y for x,y in zip(a,b)) in bits for a in bits for b in bits)
# (1+i) in F9 has norm 2 and order eight.
assert (1+1)%3==2

def compositions(n):
    if not n:
        yield ()
    for i in range(1,n+1):
        for a in compositions(n-i):
            yield (i,)+a

for p in (3,5,7):
    for q in (2,3,5,13):
        A=[prod(1-q**i for i in range(1,j+1)) for j in range(p+1)]
        flag=sum(Fraction((-1)**(len(a)-1)*p*A[p],
                          len(a)*prod(A[j] for j in a)) for a in compositions(p))
        ratio=Fraction(1,q**(p*(p-1)//2))*(1-Fraction(1,q**p))
        ratio/=prod(1-Fraction(1,q**i) for i in range(1,p+1))
        assert flag==prod(q**i-1 for i in range(1,p))
        assert ratio*flag==1
        if (p,q)==(5,13): print("quintic volume ratio", flag)
print("16 rational positions, 12 scalar comparisons verified")
~~~

**Boundary.** Primality controls the noncentral classes that must be compared. Oddness permits the determinant correction and common finite similarities. The embedding and orbit arguments themselves work for a maximal CM field of any odd degree splitting the algebra with the stated local models. For composite degree noncentral elements can generate proper subfields with nonabelian centralizers, so this proof gives no unrestricted composite-degree trace comparison. Neither the projective quotient nor the special unitary group has been substituted for the full unitary group. The arithmetic checks do not certify the local test functions or a spectral classification.
