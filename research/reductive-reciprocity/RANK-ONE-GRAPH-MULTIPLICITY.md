# Exact cuspidal multiplicities from a graph of quadratic fields

**Research draft for independent review.** This strengthens the [one fixed dihedral cusp example](RANK-ONE-CENTRAL-MULTIPLICITY.md). It classifies the **entire trivial-central-character cuspidal spectrum** of a family as far as multiplicity is concerned. The proof uses classical GL₂ theorems, not a general reciprocity conjecture. The graph is a way to specify the centre; there is only **one** simple derived factor. No Lean or priority claim.

## 1. The result

Take a nonempty simple graph $J$ with vertices $1,\ldots,d$ and edge set $E$. Choose independent rational square classes $a_1,\ldots,a_d$ such that for each edge $ij$ the biquadratic field $K_{ij}=\mathbf Q(\sqrt{a_i},\sqrt{a_j})$ has cyclic decomposition groups everywhere. Write $\chi_i$ for the associated quadratic characters, and put
$$
 T_J=\prod_{ij\in E}R^1_{K_{ij}/\mathbf Q}\mathbf G_m,\qquad
 H_J=(\mathrm{SL}_2\times T_J)/\mu_2^{\rm diag}.
$$
The sign acts in every factor. Write $p$ for the adjoint map, $G=\mathrm{PGL}_2(\mathbf A_{\mathbf Q})$, and $V=\mathbf F_2^d$. A character $t\in V^*$ denotes the product $\chi_t=\prod_i\chi_i^{t_i}$. Twists on $G$ use determinant modulo squares.

For a cuspidal automorphic $\pi$ of $G$ form
$$
 X=\{t\in V^*:\pi\otimes\chi_t\simeq\pi\},\quad
 R=X^\perp\subset V,\quad s=\dim X.
$$
For $e\in\mathbf F_2^E$ put $q_e(x)=\sum_{ij\in E}e_{ij}x_ix_j$ and $B_e(x,y)=q_e(x+y)+q_e(x)+q_e(y)$.

**Theorem.** The exact multiplicity is
$$
 m_{\rm cusp,H_J}(\pi\circ p)=
 2^{\dim\ker\left(\mathbf F_2^E\longrightarrow\bigwedge^2 R^*,\
                      e\longmapsto B_e|_{R\times R}\right)}. \tag{1}
$$
Every trivial-central-character cusp on $H_J$ is obtained from some such $\pi$ by one of the local sign twists below; its multiplicity is given by the same formula for that $\pi$. In particular:

* For $X=0$ the multiplicity is one. In general $s\le2$.
* For the complete graph it is $2^{\binom d2-\binom{d-s}2}$. For a star with hub $i$, it is $2^{d-1}$ if $\chi_i$ is a self-twist and $2^s$ otherwise.
* Write $c_k(J)$ for the largest number of edges incident to **at least one** of $k$ chosen vertices. The sharp upper bound, allowing the radicands and cusp to vary, is $2^{c_2(J)}$. For cusps with discrete series at the real place it is $2^{c_1(J)}=2^{\Delta(J)}$, already attained by a weight-two CM form. Thus regular infinity does not bound multiplicity independently of the centre.

For example the complete graph on five vertices has 1,024 left character spaces, but a single right representation can occupy at most **128**, or **16** at discrete-series infinity. A star on eleven vertices has the same centre dimension 30 and can put **all 1,024** copies at weight two. The bounds concern these graph groups, not all reductive groups of a given dimension.

## 2. The left character spaces

For each edge define $\lambda_{ij,v}$ to be the common local quadratic character if both $\chi_{i,v}$ and $\chi_{j,v}$ are nontrivial, and one otherwise. The common character exists by cyclicity on the edge. Write $\lambda_e=\prod_{ij}\lambda_{ij}^{e_{ij}}$ and $\Lambda_e=\lambda_e\circ\det$. These are characters on adèles; typically they are **not** characters on idèle classes.

The [point and norm arguments, §§1–2](RANK-ONE-CENTRAL-MULTIPLICITY.md#1-the-graph-splits-everywhere-locally-but-not-globally) apply edge by edge. For clarity, a matrix of rational determinant $a$ lifts iff $a^2$ is a norm from every $K_{ij}$. Locally this is automatic. For one edge use Hilbert 90 over $\mathbf Q(\sqrt{a_i})$ and the quadratic symbol for $a_j$ as in that proof: an actual norm forces $\lambda_{ij}(a)=1$. This uses only cyclicity of the decomposition groups, including at ramified and infinite places. The knot group has order two by [Browning–Newton, Theorem 1.1](https://arxiv.org/pdf/1411.7775#page=2), so the converse follows once the sign is nontrivial.

There is a minor point if general radicands introduce ramified signs. For a finite set $S$ of places containing infinity and all ramification, one cannot simply assume that a rational prime contributes only its own unramified factor. Instead, for any nonempty set of edges, suppose $\lambda_e$ were trivial on $\mathbf Q^\times$. It would then be a quadratic Hecke character. At unramified primes its value on a uniformizer is $(-1)^{q_e(x)}$, with $x$ the Frobenius vector in the multiquadratic extension. By class field theory and Chebotarev it factors through $V$: in the compositum with its quadratic field, every element over zero has sign one. But $q_e$ vanishes on every coordinate vector and is one on the sum of the endpoints of any selected edge. This is not linear. This proves nontriviality for one edge and **independence** for all edges. For the explicit fields of §5 the finite signs are unramified.

It follows that the image of $H_J(\mathbf Q)$ in $\mathrm{PGL}_2(\mathbf Q)$ is the common kernel of the signs, of index $2^{|E|}$. The [finite cover calculation, §3](RANK-ONE-CENTRAL-MULTIPLICITY.md#3-count-the-copies-not-just-the-parameters) identifies the trivial-central-character cuspidal space with the orthogonal sum over $e$ of the usual adjoint cuspidal space twisted on the right by $\Lambda_e$. GL₂ multiplicity one means that we need to count precisely those $e$ for which $\pi\otimes\Lambda_e$ is again cuspidal automorphic on $G$. Starting instead with $\pi\otimes\Lambda_b$ merely reindexes the summands by $e\mapsto e+b$.

## 3. When is a patchwork of local signs automorphic?

**Criterion.** The twist $\pi\otimes\Lambda_e$ is cuspidal automorphic if and only if $q_e|_R$ is linear. In that case it is isomorphic to $\pi\otimes\chi_t$ for **any** extension $t$ of this linear functional to $V$.

**Necessity: a signed sum of ordinary global twists.** Expand the sign function on $V$ as
$$
 (-1)^{q_e(x)}=\sum_{t\in V^*} c_t(-1)^{t(x)},\qquad
 c_t=2^{-d}\sum_{x\in V}(-1)^{q_e(x)+t(x)}.
$$
The coefficients sum to one. Suppose $\pi'=\pi\otimes\Lambda_e$ is cuspidal automorphic. Then in the rational vector space freely generated by isomorphism classes of cuspidal automorphic GL₂ representations,
$$
 [\pi']=\sum_t c_t[\pi\otimes\chi_t]. \tag{2}
$$
Indeed clear denominators and move negative terms to the other side. At each good prime with Frobenius $x$, group the coefficients by the sign $(-1)^{t(x)}$. Their two sums have total 1 and difference $(-1)^{q_e(x)}$, so one is 1 and the other 0. This gives equality of **multisets of Satake parameters** for the two positive isobaric sums, even when the two signs happen to give locally isomorphic representations. Isobaric strong multiplicity one and uniqueness of cuspidal support with multiplicities give (2); see [Ramakrishnan, §2.2](https://arxiv.org/pdf/math/0007203#page=7) for the Jacquet–Shalika framework. No deduction from a lone prime trace is involved.

The distinct classes on the right are indexed by $V^*/X=R^*$. Thus the sums of coefficients over cosets of $X$ must be a single point mass. These sums are exactly the Fourier coefficients of $(-1)^{q_e}|_R$, by restricting the expansion. Hence $q_e|_R$ is linear. For one edge, (2) reads
$$
 2[\pi']+[\pi\otimes\chi_i\chi_j]
   =[\pi]+[\pi\otimes\chi_i]+[\pi\otimes\chi_j].
$$
Two of the three classes on the right must agree. This is the simplest instance of the obstruction.

**Sufficiency: the missing bad places.** Choose $t$ extending $q_e|_R$. At a place $v$, let $D_v\subset V$ be the image of local reciprocity in the multiquadratic group. It need not be cyclic. Each edge projects it to a space of dimension at most one, so each $x_ix_j$ restricts to a linear functional on $D_v$ (zero or the common bit). Thus $q_e|_{D_v}$ is linear and is exactly the character defining $\lambda_{e,v}$. The difference $q_e|_{D_v}-t|_{D_v}$ vanishes on $D_v\cap R$. It extends to an element of $X$ by first putting zero on $R$ and then extending from $D_v+R$ to $V$. The resulting global self-twist, which may depend on $v$, identifies the local factors. Normalizing on the spherical lines almost everywhere gives the claimed global isomorphism of restricted products.

Finally $q_e(0)=0$, so linearity on $R$ is equivalent to vanishing of the polar form there. This proves (1). The argument separates a global obstruction, found at good places, from a local verification at **all** places.

## 4. How many edges can a cusp absorb?

If there is a nontrivial self-twist, write $\pi$ as quadratic automorphic induction of a character $\theta$ of the corresponding quadratic field $K$; see [Ramakrishnan, Proposition 2.3.1(2),(4)](https://arxiv.org/pdf/math/0007203#page=9). Its base change has two distinct characters $\theta,\theta^\sigma$. Every self-twist permutes them after base change. The kernel consists of characters trivial after base change, at most the two characters of $\mathrm{Gal}(K/\mathbf Q)$. Hence $|X|\le4$. If $\pi_\infty$ is discrete series, every nontrivial quadratic self-twist must come from an imaginary quadratic field: at a split real place the induced Weil parameter is a sum of characters, not the irreducible parameter of a discrete series. Two different imaginary quadratic characters would multiply to a nontrivial real quadratic one, so $s\le1$.

For the complete graph, the edge forms give a basis of $\bigwedge^2 V^*$, and restriction onto $\bigwedge^2 R^*$ is surjective. For a star, the forms are $x_i\wedge u$ with $u$ supported off the hub. They all vanish on $R$ if $x_i\in X$. Otherwise $u$ must lie in $X+\langle x_i\rangle$, which cuts out a subspace of dimension $s$ off the hub.

For any graph choose $s$ pivot vertices $P$ so that the coordinate restriction $X\to\mathbf F_2^P$ is invertible. Then $R$ projects isomorphically onto the other coordinates. A form supported only on edges disjoint from $P$ cannot vanish on $R$ unless it is zero: those nonpivot variables are free. Hence recording the coefficients on edges meeting $P$ injects the kernel in (1) into a space of dimension at most $c_s(J)$. If $X$ **is** the coordinate span of the chosen vertices, all these coefficients are free, and equality holds with the actual number of edges meeting $P$.

## 5. Sharpness and a regular infinite-image seed

**Two vertices.** Put 13 and 17 at vertices realizing $c_2(J)$ and choose each further prime congruent to 1 modulo 8 times the product of the preceding primes. Quadratic reciprocity gives pairwise splitting at ramified odd primes, and at 2 at most one radicand is nonsquare. All fields are real. The [quaternion seed](RANK-ONE-CENTRAL-MULTIPLICITY.md#3-count-the-copies-not-just-the-parameters) is unchanged by both indicated quadratic twists: the unique irreducible degree-two representation of the quaternion group is unchanged by all four characters of its abelianization. Compare good primes and apply strong multiplicity one. The preceding bound on $s$ makes $X$ exactly this coordinate plane. Thus $2^{c_2(J)}$ is attained.

**One vertex at discrete-series infinity.** Put $-1$ at a vertex of maximum degree. Choose distinct positive primes successively congruent to 1 modulo 8 times the product of the preceding positive primes. At any place including 2 and infinity the image on every edge is cyclic. Take $K=\mathbf Q(\mathrm i)$ and the [unitary Gaussian character](PGL-SHARPNESS-OF-WIDTH-ONE.md#3-equality-a-gaussian-example-with-every-switch-accounted-for) $\theta$ with value $\alpha/|\alpha|$ on an ideal with primary generator $\alpha\equiv1\bmod(1+\mathrm i)^3$, and infinity component $|z|/z$.

Its restriction to rational idèles is $\chi_{-1}$: at odd primes $p$ the primary generator of $(p)$ is $p$ for $p\equiv1\bmod4$ and $-p$ otherwise, and equality of global characters follows by rank-one uniqueness. Its conjugate differs at infinity. Thus $\pi=\mathrm{AI}_{K/\mathbf Q}\theta$ is cuspidal, has central character $\chi_{-1}^2=1$, and has discrete series of weight two at infinity by induction of the angular character of absolute exponent one. It has the $\chi_{-1}$ self-twist. Consequently $X$ is exactly the chosen line and the multiplicity is $2^{\Delta(J)}$. For every star this realizes all the copies with one fixed weight-two cusp.

**Normalization check.** In the [PGL convention, Theorem D](PGL-FULL-CLOSURE.md), take the arithmetic character attached to $\theta|\cdot|_K^{1/2}$ and induce to $\mathbf Q$. At infinity the character before taking the arithmetic avatar is $\bar z$, so it is algebraic. At a good split rational prime the two geometric Frobenius eigenvalues are $\alpha/p,\bar\alpha/p$, of product $1/p$. At a good inert prime the inducing value is $-1/p$ and the induced determinant is again $1/p$. Thus the determinant is $\varepsilon$, not its inverse. This is a regular, infinite-image geometric example by the algebraic Hecke character construction; the two labelled weights of the inducing character differ. Multiplicities concern the original unitary cusp, not its nonunitary twist.

For the star, the [dual-centre cochains of §4](RANK-ONE-CENTRAL-MULTIPLICITY.md#4-the-same-signs-from-the-dual-centre) still apply with $-1$ replacing 13. In C-normalization use $(\mathrm{GL}_2\times\widehat B)/\langle(-I,\kappa)\rangle$ with common coordinate $d=\det A$. Indeed adjoining the C-scalar $\mu$ replaces $g\in\mathrm{SL}_2$ by $A=\mu g$ and $d=\mu^2$; the half-sum sign is the image of $-I$. Multiplication by the $2^{|E|}$ central cocycles leaves $d$ unchanged. They remain globally distinct on projection to $\widehat T$ and locally conjugate by the same quadratic self-twist. This comparison uses the C-group and geometric Frobenius convention, not a geometric half Tate twist.

## 6. Finite reproducibility check

For $2\le d\le5$, enumerate every subspace $X$ of dimension 0, 1 or 2 and every subset of all possible edges. The following tests use only integer arithmetic:

1. For a selected edge subset form $q$ by summing its monomials modulo two. For each $t$ sum $(-1)^{q(x)+t(x)}$ over all bit vectors $x$, then add these integers on cosets of $X$. The result is a single mass $2^d$ exactly when $B_q$ vanishes on $X^\perp$. All 194,882 tests agreed.
2. For each of 1,094 nonempty labelled graphs, count all its edge subsets passing step 1, for each $X$ at the given $d$. All 194,624 counts were powers of two. Maximizing separately for each dimension gave exactly $2^{c_s(J)}$ in all 3,282 comparisons. For complete graphs of orders 2 through 5 the triples were $(1,2,2),(1,4,8),(1,8,32),(1,16,128)$.

These checks test the Fourier and graph identities only. The input theorems on automorphic representations and the norm principle are not certified by a finite calculation.
