# Integral Frobenius rigidity for the full exponential family

**Conditional proof for review.** Two nonisomorphic characteristic-zero realizations may be locally isomorphic everywhere, but can the conjugators all be made integral on one fixed pair of lattices? For [parity shears](jl-integral-companions/jl-integral-companions.pdf) the answer can be yes. Here the answer is **no**. The difference is that a nonzero linear term now produces a full Jordan chain on each separated seed eigenspace. As the linear term tends to zero, a bounded change of basis must still remember the higher coefficients.

This concerns the adjacent exponential construction of [the main Jacquet–Langlands paper, §§4–7](jl-monodromy/jl-monodromy.pdf), not arbitrary representations with the same local parameters. Line references are to [this version of its source](https://github.com/jawest/langlands-atg/blob/48aad50b6f1a435d110d5ea67d88b39e0dbabbae/research/reductive-reciprocity/jl-monodromy/jl-monodromy.tex).

## 1. Statement

Let $G=G_{\mathbf Q,\{2,3,5,17,\infty\}}$, let $\varepsilon$ be the 3-adic cyclotomic character and let $c_5,c_{17}$ be integral Kummer cocycles in a fixed basis, using compatible roots of 5 and 17. Fix the seed $R=R_0$ and two realizations of the prescribed form of the same length $k\ge3$ over a common finite extension $E/\mathbf Q_3$ with integers $\mathcal O$ and uniformizer $\varpi$. Put $W=\mathrm{Ad}^0R$. After separate characteristic-zero substitutions of the polynomial variable, write
$$
\begin{aligned}
 V(g)&=\exp(c(g)X)F(g,X)R(g)D_{\varepsilon(g)},\\
 V'(g)&=\exp(c'(g)X)F'(g,X)R(g)D_{\varepsilon(g)},
\end{aligned}
$$
where $X^k=0$,
$$
 c=c_5+tc_{17},\qquad c'=c_5+t'c_{17},
$$
and $F,F'$ belong to the even determinant-one correction group of lines 477–500.

Here $X$ acts by multiplication on $(E[X]/X^k)^2$, $D_a$ substitutes $X\mapsto aX$ and the correction cocycle law is
$$
 F(gh,X)=F(g,X)R(g)F(h,\varepsilon(g)X)R(g)^{-1}.
$$
Both corrections have constant term $I$. This normalization assumes that the coefficient at five of each adjacent Kummer class is nonzero; changing representatives by scalar coboundaries is harmless.

Assume the seed and special local inputs of the paper, in particular that the first correction has nonzero prescribed localization at five.

**Theorem.** If there exist fixed stable lattices on which the two Frobenius matrices are integrally conjugate at every good prime outside a finite set, then the two representations are globally isomorphic over $E$.

It suffices that Frobenius conjugacy classes in the comparison set are dense in $G$, for example if the set of primes has density one. The conclusion is a characteristic-zero isomorphism, not necessarily an integral isomorphism of the chosen lattices.

The proof gives equality of $t,t'$ and equality of the entire correction cocycles after the common wild normalization.

## 2. Two averaging consequences

Normalize both corrections to be trivial on wild inertia at two. Its seed image is then the constant dihedral group $\Delta$ of order eight.

### Simultaneous Kummer variation

Put $T=FRD_\varepsilon$ and $T'=F'RD_\varepsilon$. The independence argument at lines 981–1012 works on the joint image:
$$
 (c_5,c_{17})(\ker T\cap\ker T')=\mathbf Z_3^2. \tag{1}
$$
Use a common small rescaling of the variable to put both positive-degree corrections in the maximal ideal. The residual seed is unramified at five and seventeen. At these two primes start with tame elements of Kummer coordinates $(1,0)$ and $(0,1)$ respectively. Each has cyclotomic value one and determinant-one polynomial matrix congruent to $I$ for both actions. Replace the element by the product of its eight conjugates under chosen wild lifts of $\Delta$. Its two Kummer readings are multiplied by eight since wild inertia at two has cyclotomic value one. For either matrix $I+C\equiv I\bmod\varpi^a$, the average gives
$$
 \prod_{\delta\in\Delta}(I+\delta C\delta^{-1})
 \equiv I+4\mathrm{tr}(C)I\equiv I\pmod{\varpi^{2a}},
$$
using $\mathrm{tr}(C)=-\det C$ in the truncated polynomial ring. Iterate and take the subsequence of iteration counts $2\cdot3^j$, for which the Kummer multiplier tends to one. The joint image is compact, hence contains the identity matrix pair with each original Kummer basis vector. Additivity on the common kernel and closedness give (1).

This auxiliary substitution does not change the kernels of $T,T'$.

### A scalar element with infinite cyclotomic character

There exists $s\in G$ with
$$
                  R(s)=\lambda I,\qquad
                  \alpha=\varepsilon(s)
                         \text{ of infinite order}. \tag{2}
$$

Here is a direct proof. Choose $g$ sufficiently close to the identity that $R(g)\equiv I\bmod\varpi$ and $\varepsilon(g)\in1+3\mathbf Z_3$ has infinite order. This is possible because an open subgroup has open cyclotomic image.

Write
$$
                R(g)=\lambda_0 M_0,\qquad
                \lambda_0=\sqrt{\det R(g)},\qquad
                M_0\in\mathrm{SL}_2(\mathcal O),
$$
taking the square root congruent to one.

Iterate
$$
                 g_{n+1}=\prod_{\delta\in\Delta}
                        \widetilde\delta g_n\widetilde\delta^{-1}
$$
with fixed lifts from wild inertia, in a fixed order. Then
$$
 R(g_n)=\lambda_0^{8^n}M_n,\qquad
 \varepsilon(g_n)=\varepsilon(g)^{8^n}.
$$
The same determinant-one averaging calculation gives
$$
 M_n\equiv I\bmod\varpi^{2^n}.
$$
Along $n=2\cdot3^j$, we have $8^n\to1$ in $\mathbf Z_3$. The scalar and cyclotomic coordinates therefore converge to $\lambda_0$ and $\varepsilon(g)$.

Compactness of the joint seed-cyclotomic image proves (2).

Importantly, **we do not need the higher correction coordinates of $s$ to vanish**.

## 3. The lower-jet cohomology lemma

The key point is that a cocycle in the new weight cannot hide in a lower weight.

Put
$$
                         P=\ker R\cap\ker\varepsilon.
$$
Suppose $F$ is any even correction cocycle through degree $2d-2$. Define the normal subgroups
$$
 P_j=\{h\in P:F(h,X)\equiv I\bmod X^{2j+2}\},
 \qquad 0\le j\le d-1,
$$
with $P_0=P$.

Suppose a continuous cocycle
$$
                         Z:G\longrightarrow W(2d)
$$
vanishes on $P_{d-1}$. Then $Z$ is a global coboundary.

**Proof.** On $P$ the coefficient action is trivial, so $Z|_P$ is an additive homomorphism.

For $1\le j<d$, the map
$$
                   h\longmapsto [X^{2j}]F(h,X)
$$
identifies $P_{j-1}/P_j$ with a compact additive subgroup of $W(E)$. The cocycle law on $P$ gives additivity, and determinant one gives trace zero.

For $g\in G$ and $h\in P$ the cocycle law gives
$$
 F(ghg^{-1},X)=F(g,X)R(g)F(h,\varepsilon(g)X)R(g)^{-1}F(g,X)^{-1}.
$$
Thus $P_j$ is normal and conjugation on the degree-$2j$ quotient acts by $\varepsilon(g)^{2j}\mathrm{Ad}(R(g))$.

Conjugation by $s$ on this quotient is multiplication by $\alpha^{2j}$. Indeed, the seed matrix is scalar, polynomial substitution multiplies the degree-$2j$ term by $\alpha^{2j}$, and conjugation by the positive-degree correction $F(s,X)$ cannot change a first nonzero coefficient.

On the other hand, cocycle equivariance on $P$ gives
$$
                    Z(shs^{-1})=\alpha^{2d}Z(h).
$$

Assume inductively that $Z$ vanishes on $P_j$. Its restriction to $P_{j-1}$ induces a continuous additive map $f$ on the compact additive quotient above. Such a map is $\mathbf Z_3$-linear. Therefore
$$
             \alpha^{2j}f(v)
              =f(\alpha^{2j}v)
              =\alpha^{2d}f(v).
$$
Since $\alpha$ has infinite order and $j<d$, this forces $f=0$.

Descending induction proves $Z|_P=0$. The cocycle therefore inflates from the joint seed-cyclotomic image. In this quotient $s$ is central, so the cocycle identity gives
$$
              (\alpha^{2d}-1)Z(g)=(g-1)Z(s).
$$
Division by $\alpha^{2d}-1\ne0$ exhibits the global coboundary. $\square$

If $Z$ is already zero on the wild dihedral group, that coboundary vanishes identically: its trace-free primitive would have to commute with the absolutely irreducible dihedral plane.

This proof works on the **actual compact image**. It does not assume that an additive quotient is an $E$-vector space or that any lower coefficient is surjective onto the adjoint.

## 4. Bounded conjugators detect the first differing coefficient

Integral Frobenius conjugacy for fixed lattices gives a compact set of possible conjugators. More precisely, the locus
$$
 \{g:\exists Q\in\mathrm{GL}_{2k}(\mathcal O),\
                   QV(g)=V'(g)Q\}
$$
is closed: in bases of the two fixed lattices it is the projection of a closed subset of the compact product $G\times\mathrm{GL}_{2k}(\mathcal O)$. It is conjugacy invariant by stability of both lattices. If its complement were nonempty, it would contain the preimage of a nonempty union of conjugacy classes in a finite quotient. Chebotarev would then give a positive-density set of exceptions. Thus the locus is all of $G$.

The fixed rational normalizations only replace $\mathrm{GL}_{2k}(\mathcal O)$ by another compact subset of $\mathrm{GL}_{2k}(E)$. In particular the conjugators and their inverses remain uniformly bounded.

Suppose inductively that $F,F'$ agree through degree $2d-2$, where $2d<k$. Their first difference
$$
                          Z=F'_{2d}-F_{2d}
$$
is a $W(2d)$-cocycle by the central extension in lines 477–495.

Take $h\in P_{d-1}$ for their common lower correction. Both $F(h)$ and $F'(h)$ begin at degree $2d$:
$$
                     I+Y X^{2d}+\cdots,\qquad
                     I+Y'X^{2d}+\cdots .
$$
Here $Y,Y'$ are trace-free. Their difference is $Z(h)$.

Choose a wild lift $w_\delta$ of a dihedral axis $\delta\in\{r,s_0,rs_0\}$, where $s_0$ denotes the reflection, not the element $s$ of (2). For $a,b\in\mathbf Z_3$, choose $n_j\in\ker T\cap\ker T'$ by (1) with
$$
 (c_5,c_{17})(n_j)=3^j(a,b)-(c_5,c_{17})(hw_\delta).
$$
As $\varepsilon(hw_\delta)=1$, the Kummer coordinates of $hw_\delta n_j$ are precisely $3^j(a,b)$. Right multiplication by $n_j$ has changed neither auxiliary matrix. Write $n=j$ for the sequence index below. The resulting comparison is between
$$
 \exp(u_nX)F(h,X)\delta,\qquad
 \exp(u'_nX)F'(h,X)\delta,
$$
where
$$
              u_n=3^n(a+tb),\qquad
              u'_n=3^n(a+t'b).
$$

The seed matrix $\delta$ has distinct eigenvalues. Over a fixed finite extension, diagonalize $F(h,X)\delta$ as a matrix over $E[X]/X^k$, and separately diagonalize $F'(h,X)\delta$. These changes of basis are independent of $n$. They can be constructed successively by removing the off-diagonal coefficients using the nonzero difference of the two constant eigenvalues.

The normalized logarithm on each resulting eigenvalue block has the form
$$
             u_nX+yX^{2d}+O(X^{2d+1}),
$$
and similarly for the other representation. The coefficient $y$ is exactly the corresponding diagonal reading of $Y$ in the eigenbasis of $\delta$. No lower positive-degree correction occurs, by the choice of $h$.

Choose $a,b$ so both $u_n,u'_n$ are nonzero. Each block has the full kernel filtration of a single length-$k$ Jordan chain. An intertwiner preserves that filtration, because the two constant eigenvalues distinguish the generalized eigenspaces and the linear nilpotent coefficient is nonzero.

Write $p_i^{(n)}$ for its diagonal entries on one such chain. The degree-one equation gives
$$
 p_i^{(n)}=\rho^i p_0^{(n)},\qquad
                    \rho=\frac{a+t'b}{a+tb}.
$$
In fact the row $2d$, column zero equation, with $Q_n$ the triangular intertwiner from the first block to the second in increasing powers of $X$, is
$$
 p_{2d}^{(n)}y-p_0^{(n)}y'
  =u'_n (Q_n)_{2d-1,0}-u_n (Q_n)_{2d,1}.
$$
No order above $2d$ contributes, by triangularity. For the nonarchimedean maximum entry norm we have $|p_0^{(n)}|^{-1}\le\|Q_n^{-1}\|$, hence
$$
 |\rho^{2d}y-y'|\le
 \max(|u_n|,|u'_n|)\,\|Q_n\|\,\|Q_n^{-1}\|.
$$
Both matrix norms are uniformly bounded: the two changes of basis used to separate the eigenvalues are fixed independently of $n$. The right side tends to zero, so
$$
                           \boxed{y'=\rho^{2d}y.} \tag{3}
$$
Equivalently, a nonzero discrepancy forces the product of the two norms to grow at least as a positive constant times $3^n$ for $|3|=1/3$.

[JLJetIntertwiner](../../lean/reductive-reciprocity/ReductiveReciprocity/JLJetIntertwiner.lean) verifies triangularity, the diagonal recursion, the exact corner identity and the inverse pivot calculation over an arbitrary field. The norm argument and the arithmetic remain separate.

## 5. Base case and recovery of $t$

At $d=1$, there are no lower corrections, so $P_0=P$.

Choose $(a,b)=(1,0)$. Equation (3) gives equality of the diagonal readings of $Y,Y'$ for each of the three dihedral axes. Equivalently,
$$
                       \mathrm{tr}(Z(h)\delta)=0
                         \quad(\delta=r,s_0,rs_0).
$$
These axes span the three-dimensional trace-free space and its trace pairing is nondegenerate. Therefore $Z|_P=0$.

The lemma with $d=1$, and then wild normalization, give
$$
                              F_2'=F_2.
$$

We also need $F_2|_P\ne0$. Otherwise the same lemma would make $F_2$ a global coboundary. Its prescribed special localization is nonzero: in the local model of lines 425–440 its lower-left degree-two inertia entry is $z_qa_q^2$ times the tame coordinate, with $z_q a_q^2\ne0$. A coboundary for the seed unipotent cannot alter that lower-left entry.

Consequently there exist $h\in P$ and a dihedral axis with $y\ne0$. Applying (3) again gives
$$
                            (a+t'b)^2=(a+tb)^2
$$
for every admissible pair. Taking $b=1$ and varying $a$ proves $t=t'$.

This also identifies the special labels through the nonzero local coefficient prescription.

## 6. Higher induction, including lengths five and six

Suppose now that $t=t'$ and the corrections agree through degree $2d-2$.

With $(a,b)=(1,0)$, equation (3) and the three axes imply
$$
                             Z|_{P_{d-1}}=0.
$$
The lower-jet lemma makes $Z$ a coboundary. Wild normalization makes it zero. Thus the corrections agree through degree $2d$.

For **$k=5,6$** there is precisely one higher step, $d=2$. Here
$$
                   P_1=\ker(F_2|_P).
$$
The bounded-conjugator argument kills the degree-four difference on $P_1$. On the remaining quotient $P/P_1$, conjugation by the scalar element acts by $\alpha^2$, whereas the degree-four difference takes values with action $\alpha^4$. Thus
$$
                       (\alpha^4-\alpha^2)Z=0
$$
on that quotient, proving vanishing directly. Inflation and the central-element identity finish the proof.

For arbitrary $k$, continue until $d=\lfloor(k-1)/2\rfloor$. This exhausts the allowed correction group, in both odd and even length.

## 7. Scope and consequences

The hypotheses doing real work are:

- a common seed with the specified wild dihedral normalization;
- a nonzero adjacent scalar exponential, with the two global Kummer coefficients as in the manuscript;
- the even determinant-one jet correction group;
- a nonzero first special correction;
- fixed comparison lattices. More generally the proof works with a common compact set of conjugators for all group elements.

The argument does not require equality of global kernel fields. It forbids the stronger integral local comparison even for pairs whose characteristic-zero kernel fields already agree.

For any globally nonisomorphic pair in this construction and any fixed lattices, some finite precision therefore distinguishes the Frobenius conjugacy classes on a positive-density set of good primes. Indeed if every finite precision admitted conjugacies at every group element, the nested nonempty closed sets of integral conjugators at that element, one for each precision, would have nonempty intersection by compactness. This would give integral conjugacy everywhere. Once a finite-precision failure exists, finite-image Chebotarev gives positive density.

There is no contradiction with the parity-shear examples. Their scalar perturbation does not provide the single full Jordan chain on each separated seed-eigenvalue block used in (3). In particular the argument cannot be extended merely by calling an arbitrary nonzero adjacent shear an exponential correction.

Equality of congruence kernels should not be confused with conjugacy of the corresponding reductions. For example, coefficient conjugation preserves the kernels at every precision on conjugate lattices, but does not automatically preserve integral conjugacy at every prime. The argument uses a compact set of possible conjugators, not merely agreement of characteristic polynomials.

This is a conditional paper argument. The cohomology and Galois-image steps are not certified in Lean.
