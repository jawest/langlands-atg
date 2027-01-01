# First principal level in tempered three-line packets of definite $U(3)$

**Verdict.** The conductor count in [COUNT](https://github.com/jawest/langlands-atg/blob/0dcdf2e6a6217418b9b62034cc3a54a53dbdcdd9/research/reductive-reciprocity/FIELD-CUT-U3-CONDUCTOR-COUNT.md) and the occurrence rule in [INERT](https://github.com/jawest/langlands-atg/blob/0dcdf2e6a6217418b9b62034cc3a54a53dbdcdd9/research/reductive-reciprocity/FIELD-CUT-U3-INERT.md) survive the audit on the classification inputs specified below. For a tame repeated pair and a distinct tame singleton at an unramified inert place of residue size $q$, the dimensions at the kernel of hyperspecial reduction are

| Member | Sign on the repeated block generator | Dimension |
|---|---:|---:|
| Whittaker generic | $+1$ | $q(q^2-q+1)$ |
| Nongeneric | $-1$ | $q^2-q+1$ |

In particular the repaired dyadic matching contributes **3** dimensions. The six matchings of those same two compact weights together contribute **18** in the family with conductors bounded by one there and zero elsewhere. The proof distinguishes the constituents by a calculation on the finite Hermitian curve followed by an open-cell Whittaker integral. It works in residue characteristic two.

## 1. Hypotheses and spectral audit

Let $E/F$ be CM quadratic over a totally real field, unramified at every finite place. Use $G=U(I_3)$, $D=U(1)$, conjugation $c$, and standard untwisted base change. Take three characters of $D(\mathbf A_F)/D(F)$, pulled to Hecke characters by $x\mapsto x/x^c$. This describes exactly the unitary characters trivial on $\mathbf A_F^\times$ by Hilbert 90 locally and globally (at almost all places one can lift units by units). At each real place choose a complex embedding. Require three distinct integral powers of $z/\bar z$, in decreasing order giving the Harish-Chandra parameter of the compact representation, hence highest weight after subtracting $(1,0,-1)$. The lines are globally distinct, conjugate orthogonal, with trivial Arthur and Deligne factors. This is a **generic elliptic parameter** even when a chosen local member has no Whittaker model.

Here are sufficient primary inputs, separating the spectral dependency from the finite calculation.

* [Chen–Zou, JEMS 27 (2025), 4769–4843](https://doi.org/10.4171/JEMS/1564), [§§2.1–2.3, Theorems 2.1 and 2.6, especially p. 4780](https://ems.press/content/serial-article-files/51452?nt=1#page=12), give the decomposition by parameter and the multiplicity-free product rule with trivial global character in the generic case. Use case U of odd rank, including pure inner forms. The special totally imaginary assumption in §2.4 is **not** a hypothesis of Theorem 2.6. Compare [Kaletha–Mínguez–Shin–White, paragraph preceding Theorem 5.0.5 and the theorem](https://arxiv.org/pdf/1409.3731#page=206), where the hypotheses are discharged in the generic pure-inner range. The latter is cited as a manuscript.
* Use [Mok, Memoirs AMS 235 (2015), no. 1108, (2.4.24), Theorem 2.5.1](https://arxiv.org/pdf/1206.0882#page=30), [§§3.4 and 7.6, pp. 212–213](https://arxiv.org/pdf/1206.0882#page=212) for tempered induction and multiplicity freeness, and [Corollary 9.2.4](https://arxiv.org/pdf/1206.0882#page=263) for Whittaker normalization. These are statements over characteristic-zero local fields, with no odd residue characteristic condition here. For the real marking see [Atobe, Theorem A.4](https://arxiv.org/pdf/1610.07794#page=45) in the explicit convention of [Ichino, §§5.2–5.3.1, pp. 12–13](https://arxiv.org/pdf/2002.09148#page=12).
* These deductions take quasi-split classification as input with its upstream trace formula dependencies (see Chen–Zou pp. 4771–72). They do not recertify stabilization. No December manuscript, general arithmetic reciprocity, or identification between two classical and modern lists of ramified packet members is required.

Indeed the quasi-split reference has signature $(2,1)$ at infinity and may be taken with matrix $\mathrm{diag}(1,1,-1)$. Geometric isometry defines a pure twist. At finite inert places $-1$ is a unit norm, so the twist there is trivial even as a form. At split places the group is $GL_3$. At real places the compact full-component signs in decreasing order are $(+,-,+)$ by the real formula. Their product is insensitive to a uniform reversal of all signs since $f=[F:\mathbf Q]$ is even (evaluate the quadratic character on $-1$). Compact signs individually need not descend to the central quotient.

Label the lines by the first ordering. Put $W=\{x\in\mathbf F_2^3:\sum x_j=0\}$ and $d=\sum_{v\mid\infty} e_{b_v}$ for middle indices $b_v$. Bits denote negative signs. At a finite inert place, equality of characters on units gives full equality since they kill a base uniformizer. For each equality block $B$ the multiplicity space is orthogonal, giving centralizer $\prod_B O_{|B|}(\mathbf C)$ by Schur's lemma and conjugate orthogonality. Equivalently the outside Weil lift gives a symmetric form on each block since its square evaluates trivially by transfer from the base. The forms are unique up to congruence. A global line reflection maps to a determinant-minus-one element in its block. The central $-I$ maps to $(|B|\bmod 2)_B$. Thus the quasi-split packet has precisely one member for each pullback
$$
 V_v=\{x\in W:x\text{ constant on each }B\}.
$$
For a pair $i,j$ and singleton $k$ these are $0,e_i+e_j$. The former is Whittaker generic. In odd rank the Whittaker orbit is unique (the center map on $H^1$ is injective by determinant). A scalar gives only zero and three distinct lines give all of $W$. Split places contribute zero with one member.

Hence a tensor has multiplicity $[\sum_{v<\infty}x_v=d]$, with no extra epsilon correction. The number is zero outside the image of addition and otherwise $2^{\sum\dim V_v-\dim\sum V_v}$ by its kernel. Only finitely many terms matter. There are no proper rational parabolics by definiteness. Different matchings with the first column fixed cannot duplicate a tensor by the parameter decomposition, equivalently by uniqueness of linear support at almost all places of $E$ ([Jacquet–Shalika II, Theorem 4.4](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf)).

**Independent check on the classical comparison.** With two real places the quasi-split labels omit precisely the compact label modulo a uniform sign (use the real formula with one negative position). Consequently the number of quasi-split completions for finite sum $x$ is $4-2+[x=d]$, giving exactly the difference two asserted in INERT. The row sums in its §3 are $-1,1,1$, negatives of the compact entries. Thus if the same finite signs and denominator $n$ enter both classical displays, subtraction gives $8/n=2$. This checks the claimed divisor four in that comparison. The direct proof above avoids inferring ramified individual signs from this identity or assuming that all classical preimages have been identified.

## 2. Reduction to a finite principal series

Write $k=F_v$, $L=E_w$, $\bar a=a^c$, $\kappa=\mathbf F_q$, $l=\mathbf F_{q^2}$. Use the form
$$
 h(v,w)=v_1\bar w_3+v_2\bar w_2+v_3\bar w_1.
$$
Let $K$ stabilize its standard lattice and $K_1$ be the kernel of reduction. This is the hyperspecial model of interest. In the original lattice a primitive isotropic vector exists by surjectivity of the unit norm, a partner pairing to one can be made isotropic by surjectivity of integral trace, and the remaining unit coefficient can be scaled to one. These operations work at two. The same completion argument gives transitivity on isotropic lines over $L$ by choosing primitive representatives. Reduction onto the finite unitary group and its upper Borel follows also by smoothness of the unramified unitary model and its flag stabilizer (after étale splitting these are $GL_3$ and its Borel).

Suppose the repeated line is $\alpha(a)=\theta_A(a/\bar a)$ and the singleton is $\beta(a)=\theta_B(a/\bar a)$, distinct, both trivial on principal units. By tempered induction the packet is the two constituents of normalized induction from
$$
 \mathrm{diag}(a,t,\bar a^{-1})\longmapsto \alpha(a)\theta_B(t).
$$
The exterior lines are $\alpha,\alpha^{-c}=\alpha$. Twist by $\theta_B^{-1}\circ\det$ to obtain the induction $I$ from $\alpha/\beta$ on the outer coordinate alone. This preserves $K_1$-dimensions and Whittaker functionals. Put $\chi=(\alpha/\beta)^{-1}$ on $l^\times$, nontrivial and trivial on $\kappa^\times$. Iwasawa decomposition and reduction identify $I^{K_1}$ with functions on nonzero isotropic vectors over $l$ satisfying
$$
 F(av)=\chi(a)F(v).
$$
Indeed $v=g^{-1}e_1$ for $g\in K$ explains the inverse, and the modulus is one on integral Borel elements. The action is by inverse substitution. There are $q^3+1$ lines, represented by $e_1$ and
$$
 z(x,y)=(x,y,1),\qquad x+\bar x=-y\bar y .
$$
Neither constituent has $K$-invariants since the inducing character is nontrivial on integral torus elements. More generally if either original line is wild, the original induction has no $K_1$-invariants by its restriction to the diagonal in $B\cap K_1$ and normality in $K$.

Both constituents have $K_1$-invariants in the tame case. Here are details to rule out losing a constituent on reduction. In the open chart of lines $N(k)e_3$ for the upper unipotent $N$, the section equal to one on $N(\mathcal O_k)e_3$ in the chart trivialization and zero elsewhere is the inflation of the indicator of the finite open chart. Indeed the last coordinate of a primitive vector there is a unit. The $N(k)$-action is translation. Conjugating by $\mathrm{diag}(\varpi^m,1,\varpi^{-m})$ scales $(x,y)$ by $(\varpi^{2m},\varpi^m)$, with a constant nonzero factor on sections. These contracted subgroups form a neighborhood basis. Translates of their indicators span all compactly supported smooth chart sections by subdivision into cosets. The opposite chart follows by exchange of $e_1,e_3$, and a compact open partition subordinate to the two charts gives every section. Thus $I^{K_1}$ generates $I$. Both summands of this unitary tempered induction must be seen.

## 3. The two eigenvalues and their labels

Extend $\chi$ by zero at zero. Choose a nonzero trace-zero $\delta\in l$, and write $s=\chi(\delta)=\pm1$ since $\delta^2\in\kappa^\times$. For even $q$ one can take $\delta=1$. Define
$$
 HF(v)=\sum_{[w]}\chi(h(v,w))F(w),\qquad T=sH.
$$
This is well defined since $\chi(\bar a)=\chi(a)^{-1}$. It commutes with the finite group and is Hermitian for counting measure on line representatives. The commutant has dimension at most two since an equivariant kernel is determined on the diagonal and on ordered distinct lines, two orbits by hyperbolic completion. The identity and $H$ are independent. Thus there are two inequivalent irreducibles, each once. By §2 each belongs to exactly one local constituent.

The diagonal of $H^2$ is $q^3$. At $(e_1,e_3)$ its entry is $\sum_{x,y}\chi(x)$ over the chart above. For nonzero $x$ the number of $y$ is one on trace zero and $q+1$ otherwise. The sum is therefore $-q(q-1)s$ by total character cancellation. As $H(e_1,e_3)=1$, this proves
$$
 T^2=q^3 I-q(q-1)T.
$$
The eigenvalues are $q,-q^2$. Zero trace and total dimension $q^3+1$ give multiplicities $q(q^2-q+1),q^2-q+1$, respectively. The two projectors are $(T+q^2 I)/(q+q^2)$ and $(qI-T)/(q+q^2)$.

To fix the assignment, let $\psi_0$ be any nontrivial additive character of $l$. The upper unipotent has matrices with last column $(x,y,1)$, upper middle entry $-\bar y$ and diagonal ones. It acts simply transitively on the chart and fixes $e_1$. Thus $F(z)=\psi_0(y)$, $F(e_1)=0$ spans the unique line for the inverse character of the $y$ coordinate. At $e_3$ the value of $HF$ is
$$
 \sum_y\psi_0(y)\sum_{\mathrm{Tr}x=-y\bar y}\chi(\bar x).
$$
The inner sum is $(q-1)s$ for $y=0$, and $-s$ otherwise by rescaling nonzero trace fibers and total cancellation. Hence $TF=qF$.

A finite unipotent eigenvector alone would not prove $p$-adic genericity. Extend the inflation of $\psi_0$ on $\mathcal O_L$ to an additive character $\psi$ of $L$ (extend across successive finite-index additive subgroups). On $N(k)$ take $\Psi(n)=\psi(y(n))^{-1}$, nondegenerate since $y$ is the simple relative root coordinate. The open-chart subspace of $I$ is the regular translation module $C_c^\infty(N(k))$ and evaluation at the omitted line gives trivial one-dimensional quotient for $N(k)$. Taking $\Psi$-coinvariants is exact here by exhaustion by compact open subgroups and character averaging. For left translation $L_a f(n)=f(a^{-1}n)$ the functional
$$
 \Lambda(f)=\int_{N(k)} f(n)\Psi(n)\,dn
$$
satisfies $\Lambda(L_a f)=\Psi(a)\Lambda(f)$. It identifies the twisted coinvariants with a line, as seen on translates of indicators of compact open subgroups in the kernel. Exactness therefore extends it uniquely across $I$. On the inflated finite eigenvector, supported on the integral chart with value $\psi(y)$, the integral equals $\mathrm{vol}N(\mathcal O_k)\ne0$. This proves the $q$-eigenspace belongs to the Whittaker member. No choice of sign for an unnormalized $p$-adic intertwining operator enters the proof.

## 4. Conductors and dimensions

Fix one varying inert $v$, triviality on other finite units, and bound each conductor exponent by $n\ge1$. Write $D_n$ for norm-one units congruent to one modulo $\varpi^n$, $w_n$ for the size of the image of $\mu(E)$ in $D(k)/D_n$, and
$$
 a=(q+1)q^{n-1}/w_n .
$$
Indeed the residue norm has kernel of size $q+1$, and each successive quotient has size $q$ by trace. Surjectivity on the successive trace-zero directions follows also from $u/\bar u$ with $u=1+\varpi^m b$ since $b-\bar b$ covers the trace kernel even in characteristic two. Thus principal unit conductors agree under pullback, by successive lifting and completeness. At exponent zero the whole local character must be trivial. Conductor one here is tame or trivial, not positive Moy–Prasad depth one.

Let $r_j$ be the inverse infinity character on $\mu(E)$ for the matched line $j$. **First discard** a matching if some $r_j$ is nontrivial on $\mu(E)\cap D_n$. Otherwise each $r_j$ admits $a$ local extensions by finite character duality, in identical or disjoint sets according to equality of the $r_j$. When the residue characteristic avoids $|\mu(E)|$ this recovers COUNT verbatim. At small primes both the discard and $w_n$ are necessary.

Every local choice extends in exactly
$$
 h_D=|\mathrm{Cl}(E)/\mathrm{im}\mathrm{Cl}(F)|
$$
ways. Indeed infinity and maximal finite compacts intersect rational norm-one points in $\mu(E)$ by Kronecker. Extend their prescribed character trivially on rational points and then across the finite quotient by divisibility of the circle, with continuity since the subgroup is open. To compute that quotient, signed split valuations identify finite points modulo maximal compacts with norm-one ideals. The map $\mathfrak a\mapsto\mathfrak a/\bar{\mathfrak a}$ is onto these, with kernel the extended ideals by finite unramifiedness. Principal images are exactly the ideals generated by norm-one elements by Hilbert 90. This gives the stated ordinary class quotient, including capitulation.

For each surviving matching the number of occurring tensors divided by $h_D^3$ is
$$
 \begin{cases}
 a^3 & d=0,\\
 a(a-[r_i=r_k])(a-[r_j=r_k]) & d=e_i+e_j,\quad k\notin\{i,j\}.
 \end{cases}
$$
Indeed one chooses the singleton-index character $k$ first in the second case and must avoid it on both remaining lines. Subtract consecutive bounded counts to prescribe the exact maximum conductor. For COUNT's columns $(2,1,0),(19,14,0)$ at 11, in lexicographic matching order the terms are $a^3,a^2(a-1),a(a-1)^2,a^3,a^3,a^3$, giving $6a^3-3a^2+a$ as claimed.

There is a sharp uniform improvement when every matching passes the initial discard. The fraction occurring among the global triples is at least
$$
 P_f+(1-P_f)(1-1/a)^2,\qquad P_f=(1+3^{1-f})/4 .
$$
Indeed $P_f$ is the probability of zero parity for $f$ independent uniform middle labels, unchanged by fixing the first by symmetry. Fourier averaging on $\mathbf F_2^3$ gives $2^{-3}\sum_{j=0}^3\binom3j(1-2j/3)^f$ for this probability. Use even $f$ and the preceding counts. Equality is attained with all infinity exponents multiples of $|\mu(E)|$, chosen distinct within each column.

**Dimension refinement at $n=1$.** Count dimensions in the fixed compact infinity multiplicity space, hyperspecial elsewhere. For the exact repeated pair $i,j$ and distinct singleton $k$, a surviving matching contributes
$$
 h_D^3 [r_i=r_j]\,a(a-[r_i=r_k])\,(q^2-q+1)
 \left(q[d=0]+[d=e_i+e_j]\right).
$$
This follows by choosing the common character, excluding it for $k$, then applying §§1–3. Sum over unordered pairs. For a tame scalar add $h_D^3[r_1=r_2=r_3]a[d=0](q^3+1)$ by the singleton normalized principal series after removing the common determinant twist. For a fixed triple with several tame pair places and no three-distinct inert places, take the coefficient of $[d]$ in the integral group ring of $W$ in
$$
 \prod_{v\ {\rm pair}} (q_v^2-q_v+1)\big(q_v[0]+[e_{i_v}+e_{j_v}]\big)
$$
at first principal level there, with spherical choices elsewhere assumed available. This follows by expansion and the multiplicity rule. The formula gives no first-level dimensions for three distinct local lines.

## 5. Arithmetic tests and exact dyadic verification

For $F=\mathbf Q(\sqrt3)$ and $E=\mathbf Q(\zeta_{12})$, the discriminants are $12,144$, so the relative discriminant is trivial. The Minkowski bound for $E$ is $18/\pi^2<2$, giving $h_D=1$. Both 2 and 3 ramify in $F$ with residue degrees one and remain inert over $F$ by adjoining the missing residue roots of orders 3 and 4 respectively. At 2 the sequence $w_n$ is $3,6,12,12,\ldots$ since $v(i-1)=1$, $v(-1-1)=2$ in integral normalization. At 3 it is $4,12,12,\ldots$ since $v(\zeta_3-1)=1$. Thus $a=1$ through $n=3$ at 2 and $n=2$ at 3, though the admissible infinity data change.

Orient by powers 1 and 5 of $\zeta_{12}$. The required local values on that root have exponents $r_j=-A_j-5B_{p(j)}$ modulo 12. At dyadic conductor at most one they must be divisible by four. Take $A=(12,8,0)$ and $B=(16,8,0)$, giving compact weights $(11,8,1),(15,8,1)$. The reduction of $\zeta_{12}$ generates the order-three norm-one residue group and the pullback on residue units is inversion. Hence the following entries really determine equality of the pulled-back local characters.

| Matching | $r$ | Support of $d$ | Repeated indices | Dimension |
|---|---|---|---|---:|
| 123 | 4,0,0 | empty | 23 | 6 |
| 132 | 4,4,8 | 23 | 12 | 0 |
| 213 | 8,8,0 | 12 | 12 | 3 |
| 231 | 8,4,4 | 12 | 23 | 0 |
| 312 | 0,8,8 | 23 | 23 | 3 |
| 321 | 0,0,4 | empty | 12 | 6 |

In particular INERT's matching 213 selects the smaller constituent. All four surviving tensors first appear at this principal step since none is hyperspecial there. This total excludes other global parameter types. At a prime over 11, split over $\mathbf Q$ in $F$ and inert in $E/F$ by the cyclotomic action $11=-1\bmod 12$, COUNT's smaller repair $A=(2,1,0), B=(6,1,0), p=213$ gives $(5,5,0)$ and support $12$. Here $a=1$ at $n=1$, and the occurring piece contributes **111** while the excluded generic piece has dimension **1221**.

The following standalone Python verifies both nontrivial dyadic characters. It checks the quadratic relation and Whittaker eigenvalue exactly using $1+\omega+\omega^2=0$, then recomputes the table. It does not assume a finite character table.

~~~python
from itertools import permutations
from collections import Counter
# F4 = F2[t]/(t^2+t+1), low bit constant, t encoded by 2
def mul(a,b):
    return 0 if not a*b else 1+(a+b-2)%3
def c(a): return mul(a,a)
P=[(1,0,0)]+[(x,y,1) for x in range(4) for y in range(4)
             if x^c(x)==mul(y,c(y))]
def h(v,w):
    return mul(v[0],c(w[2]))^mul(v[1],c(w[1]))^mul(v[2],c(w[0]))
assert len(P)==9
# Character values as exponents of a primitive cube root, None for zero
for m in (1,2):
    H=[[None if not h(v,w) else m*(h(v,w)-1)%3 for w in P] for v in P]
    for i,row in enumerate(H):
        assert row[i] is None
        for j,b in enumerate(row):
            counts=Counter((a+H[k][j])%3 for k,a in enumerate(row)
                           if a is not None and H[k][j] is not None)
            counts[0]-=8*(i==j)
            if b is not None: counts[b]+=2
            assert counts[0]==counts[1]==counts[2]
        z=Counter()
        for k,a in enumerate(row):
            if k and a is not None: z[a]+=(-1)**(P[k][1]&1)
        if i: z[0]-=2*(-1)**(P[i][1]&1)
        assert z[0]==z[1]==z[2]
A,B=(12,8,0),(16,8,0)
dims=[]
for p in permutations(range(3)):
    r=[(-a-5*B[j])%12 for a,j in zip(A,p)]
    assert len(set(r))==2 and all(u%4==0 for u in r)
    d=[(i==1)^(j==1) for i,j in enumerate(p)]
    dims.append(6 if not any(d) else 3 if d==[r.count(u)==2 for u in r] else 0)
assert dims==[6,0,3,0,3,6] and sum(dims)==18
print(dims,sum(dims))
~~~
