# Principal infinity and the coefficient-place correction for split $E_8$

## The theorem

Use the multiquadratic field $M$ of [Intermediate multiplicities](https://github.com/jawest/langlands-atg/blob/c276e1cac7a068b12c9b53b515e2c6896164a096/research/reductive-reciprocity/E8-INTERMEDIATE-MULTIPLICITIES.md), specified below. Fix the archimedean parameter of [Principal frame](https://github.com/jawest/langlands-atg/blob/33d749ff1f1bae87712baab47e921a36a2c070b8/research/reductive-reciprocity/E8-PRINCIPAL-FRAME.md), with first exponent in the orbit of $\rho^\vee$. For each profile $(k_1,k_2,k_3,k_4)\in\{0,1,2\}^4$ put $d=\sum_j k_j$. There exists a bounded ordinary Weil map $q$ for split $E_8/\mathbf Q$ with that infinity type, zero finite Deligne operators and Weyl field $M$. It has geometric potentially abelian realizations $r_\ell$ at **every** coefficient prime. The counts are as follows.

| Equivalence data imposed on global classes | Exact number |
|---|---:|
| Entire Weil tuple, and pinned discrete multiplicity under the XXII inputs of §7 | $2^d$ |
| Galois exterior, even just adjoint traces at almost every prime | $256$ |
| Entire Galois tuple if $\ell$ is outside the eight displayed primes | $2^d$ |
| Entire Galois tuple if $\ell$ belongs to row $j$ of the prime table | $2^{d-k_j}$ |

The Galois counts are independent of XXII. They are among continuous maps to split $E_8(\overline{\mathbf Q}_\ell)$ unramified almost everywhere with reductive algebraic closure, up to global conjugacy. Local equivalence means conjugacy on the **entire decomposition group**, with one conjugator there. All classes counted are geometric. The centralizer has order 16. The connected algebraic monodromy is a maximal torus, so these are not full-image examples.

In particular all nine powers from 1 through 256 occur at principal infinity on **one field**. At a detecting coefficient prime only $1,2,4,8,16,32,64$ occur on this field in the construction, and 64 is a sharp upper bound with the regular local cocharacter. The obstruction is unavoidable even though unramified data do not see it. For each prescribed $\ell$, all nine Galois counts occur over $\mathbf Q$ by choosing one of **two** explicit Weyl fields. This order of quantifiers matters.

## 1. Coordinates and field data

Use the orthogonal frame $e_0,\ldots,e_7$ with $(e_i,e_j)=2\delta_{ij}$ and lattice $\Lambda=\mathbf Z^8+\tfrac12 C$, where $C=\mathrm{RM}(1,3)$ consists of affine functions on the binary triples. This is the even unimodular $E_8$ lattice. Its roots are the signed axes and the signed half-sums on affine planes. Write $T$ for the maximal torus with this cocharacter lattice, using $V/\Lambda$ on the compact side and the identical rational torsion coordinates over algebraically closed fields of characteristic zero, via compatible roots of unity. Root and coroot are identified. The eight commuting rank-one maps have Weyl lifts $n_i$ with square $e_i/2$ in additive torus notation.

Write $G=\mathbf F_2^4$ as integers from 0 to 15, with XOR as addition. The ordered generator masks are $177,210,116,232$. A set bit indicates a flipped axis. The columns, in order, are
$$
                    c_i=1,2,4,8,7,13,14,11 .
$$
Write $m(a)=\{i:a\cdot c_i=1\}$. Inversion is $15$. Every other nonzero mask is a nonplane four-set. The prime pairs below carry the corresponding ordered labels $(a,b)$. Use column $M$ throughout the proof. The column $M'$ gives an alternative construction, with all labels unchanged.

| $j$ | $(a,b)$ | $M$ | $M'$ |
|---|---|---|---|
| 1 | $(1,2)$ | $(1009,1097)$ | $(6073,6113)$ |
| 2 | $(1,4)$ | $(1033,1297)$ | $(6121,6569)$ |
| 3 | $(1,8)$ | $(1129,3793)$ | $(6857,8761)$ |
| 4 | $(6,10)$ | $(1489,5081)$ | $(18121,18617)$ |

For the chosen column define
$$
 \gamma=15\chi_{-1}+\sum_p a_p\chi_p,\qquad
 M=\overline{\mathbf Q}^{\ker\gamma},
$$
where $\chi_u$ cuts out $\mathbf Q(\sqrt u)$ and $a_p$ is the label of $p$. Equivalently adjoin the four square roots of the negatives of the products of primes having each respective bit. Labels span $G$, so every nonempty product of these radicands has an odd valuation at an odd prime. This proves independence and disjointness from the 2-power cyclotomic tower. Conjugation has label 15. The eight characters $c_i\circ\gamma$ (dot product understood) cut out imaginary quadratic fields $E_i$.

Within each column all primes are $1\bmod8$ and the only quadratic nonresidues among distinct listed primes are mates in a row. Thus at the first prime in a row inertia has label $a$ and an arithmetic Frobenius lift can be taken over $b$ by adjusting by inertia. At the second reverse the order. Every other decomposition group in $G$ is cyclic, including at two and infinity. Verification is in §8.

## 2. The 256 classes and their restriction coordinates

Put $P=\mathbf F_2^8/C\subset T$ via $v\mapsto v/2$. The syndrome of $v$ is the XOR of $p_i=1+2i$ on its support. Its kernel is $C$ by self-duality. For any noncentral nonzero mask $A$ its four columns $p_i$ are a basis. Write $R_A(x)$ for the unique binary vector supported on $A$ of syndrome $x$.

Here **all** of $H^1(G,T)$ has a particularly small normal form. Kill the value at inversion by a square root. Commutation with inversion then puts every value in $T[2]$. On $T[2]$ the map $1-a$ for any $a\ne0,15$ has image and kernel $P$. Indeed write a two-torsion point as $\lambda/2$ with $\lambda\in\Lambda$. Its difference under $a$ is the masked $\lambda$ modulo $\Lambda$. The half-parts of $\lambda$ range over $C$, whose restriction to $m(a)$ is bijective because the complement is a nonplane. The resulting syndromes exhaust $P$, already in the kernel. The sizes are $256$ and $16$. The cocycle relation at $a^2=1$ now puts its value in $P$. Kill the value on generator 1 using $T[2]$. The remaining coboundaries are trivial since the stabilizer is $P$. Thus every class has exactly one representative
$$
      f(15)=f(1)=0,\qquad f(2)=x,\quad f(4)=y,\quad f(8)=x+y,
      \qquad x,y\in P .
$$
These homomorphisms are cyclically trivial. The argument also gives $T^G=P$. It applies in characteristic zero even at coefficient prime two.

For a row in either order put $A=m(a)$ and $B=m(b)$. The local restriction vanishes exactly when
$$
 D_{a,b}(f)=\big(R_A(f(a))+R_B(f(b))\big)|_{A\cap B}=0 .
 \tag{1}
$$
Indeed a torus conjugator supplying both differences must have quarter-coordinates on the active axes, and matching their parities on the overlap is necessary and sufficient. Equivalently, reduce a proposed conjugator using the two supported equations $2t|_A$, $2t|_B$ modulo the lattice. Each supported half-vector is unique modulo integers because no nonzero glue word is supported on either mask. This proves the same assertion for a noncompact algebraic Cartan by taking axis coordinates in the isogenous product of eight multiplicative groups and using fourth roots of unity on the active axes.

The four overlaps are respectively $\{4,7\},\{4,5\},\{5,7\},\{1,5\}$. The joint map (1) onto their eight bits is a bijection by the direct enumeration of the 256 normal forms in §8. In either order, as $i$ runs through $A\setminus B$ the two vectors
$$
                       v_i=R_B(p_i)|_{A\cap B}
 \tag{2}
$$
are independent, also verified there. These are the changes in (1) from adding the singleton $e_i/2$ to the value at $b$ alone.

## 3. The principal map and precisely which values can be canceled

Use
$$
 h=(1,5,5,5,5,7,19,27),\qquad \lambda=\tfrac12\sum_i h_i e_i .
$$
The all-ones glue word gives integrality. Direct evaluation on all roots in §8 gives regularity and $\sum_{\alpha(\lambda)>0}\alpha(\lambda)=1240=2\|\lambda\|^2$. In the dominant chamber this says $(\lambda_{\rm dom}-\rho^\vee,\lambda_{\rm dom})=0$. The difference is dominant integral by regularity, so is zero by strict positivity against an interior dominant vector. See also [Principal frame, §1](https://github.com/jawest/langlands-atg/blob/33d749ff1f1bae87712baab47e921a36a2c070b8/research/reductive-reciprocity/E8-PRINCIPAL-FRAME.md).

Choose a unitary Hecke character $\theta_i$ of $E_i$ with angular exponent $h_i$ and restriction to rational idèle classes the quadratic character of $E_i/\mathbf Q$. To recall existence, in the norm-one idèle classes the rational subgroup meets the archimedean circle in $\{\pm1\}$. A principal multiplier identifying such idèles is rational by comparing finite coordinates with their conjugates. The prescriptions agree on the intersection since $h_i$ is odd and the quadratic field imaginary. Extend the character from the product of these compact subgroups by character extension for locally compact abelian groups, trivially on the positive radial factor. The resulting finite unit characters have open kernel.

In coset bases $\pi_i=\mathrm{Ind}_{W_{E_i}}^{W_{\mathbf Q}}\theta_i$ is monomial and has determinant one. The permutation sign times the character of transfer gives the square of the quadratic character, by reciprocity. The product through the commuting root groups gives $q_0$. It projects to (the masks of) $\gamma$ and on the complex Weil line is $\lambda(z/\bar z)$, in the [first-exponent convention](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10000-L10022). Its connected compact closure is $T$ since projecting the angular derivative onto the eight distinct sign characters recovers each axis. At infinity the other component acts by inversion, whose torus translates are conjugate by taking square roots. Finite corrections do not change the type.

**Local cancellation lemma.** At a listed prime $p$, with the ordered local labels of §2, let $I\subset A\setminus B$. On each $i\in I$ the induced local map $\pi_i$ can be replaced by a specified finite normalizer lift with the same sign using a finite torus cocycle. No cancellation on the remaining axes is needed.

*Proof.* Here $E_i/\mathbf Q$ is ramified at $p$, since inertia flips $i$. The local character on $E_{i,p}^\times$ has finite image on units. A uniformizer squared is $p$ times a unit, and the value on rational $p$ is quadratic. Thus the **whole** character has finite image. In a local monomial basis the two diagonal characters on the index-two subgroup have finite image. The off-diagonal entries on a chosen coset may depend on the global choice of bases. Conjugate by a diagonal element to put the image of the tame generator $\tau$ equal to $n_i$. This uses a square root of the diagonal multiplier, not an assertion that every original matrix entry is torsion. After this alignment the image is finite with torsion diagonal multipliers.

For a reference finite lift take
$$
 N(w)=n_*^{\chi_{-1}(w)}\prod_l\left(\prod_{j\in m(a_l)} n_j\right)^{\eta_l(w)},
 \qquad n_*=\prod_j n_j ,
$$
where $l$ ranges over the chosen eight primes and $\eta_l$ is a cyclic quartic lift of $\chi_l$ modulo $l$. These exist since $l\equiv1\bmod8$. The simultaneous $n_*$ squares to one by the glue word. There is no quartic character lifting an individual odd sign at complex conjugation. Locally at $p$ the negative part is trivial. On the omitted axes the product of the reference lift with the inverse of the aligned original lift is toral, is a cocycle for the sign action, and is finite-valued by the aligned matrices. It factors through local Galois, since the finite Weil representations extend to the profinite completion. Multiply these corrections over $i\in I$ only. $\square$

For a split quadratic place an unramified character value can have infinite order. A finite correction cannot cancel such a value. The argument above leaves it in place. At the coefficient prime even the ramified axes acquire an additional algebraic factor, addressed in §6.

## 4. The simultaneous local tests

At each listed prime write $E=M_w$. Fix a tame inertia generator $\tau$ and arithmetic Frobenius lift $\Phi$ with the stated Weyl labels. On top of the correction in §3 add the following two finite cocycles, using additive notation on $T$.

**Tame part.** For $i\in I$ let $b_i$ be the unique word of $C$ restricting on $A$ to the singleton $i$. Write $\epsilon_j(b)=(-1)^{b\cdot c_j}$. Prescribe
$$
 X_i=\sum_{j\notin A}\frac{b_i(j)}{2(\epsilon_j(b)-p)}e_j
       \quad\text{on }\tau,\qquad Y_i=e_i/4\quad\text{on }\Phi .
$$
As $aX_i=X_i$, the relation $\Phi\tau\Phi^{-1}=\tau^p$ requires exactly
$$
                    (1-a)Y_i+(b-p)X_i=b_i/2=0\quad\text{in }T .
$$
The inertia order is prime to $p$ and the subgroup generated in the semidirect product is finite. Thus this is a continuous cocycle of the tame quotient. Sum over $I$. On each omitted axis the inertia image is an odd power of $n_i$, the Frobenius image a quarter-turn times an even power of $n_i$. Their images modulo the rank-one center are commuting involutions. The kernel of the local Weyl map acts centrally on each omitted root group.

**Deep unit part.** Choose
$$
                     t=p^{-1}\sum_{j\notin I}2^j e_j .
$$
Take a normal basis of $E/\mathbf Q_p$ and scale its integral span $L$ so deeply that exponential is defined there and the original finite local unit characters on restriction to $E$ are trivial on $\exp L$. On $\exp L$ define the character carrying the scaled basis elements under exponential to $g t$ for the corresponding $g\in\mathrm{Gal}(E/\mathbf Q_p)$. Extend linearly modulo $p$. It is equivariant on this subgroup. Extend through the finite unit quotient modulo $\exp(pL)$ using divisibility of the subtorus on the axes outside $I$, take its $p$-primary part and assign a uniformizer zero. Corestrict from $E$ by local reciprocity. The result is a finite cocycle, supported outside $I$. Its restriction on the specified subgroup adds four equal conjugates. Hence a wild inertia element over $E$ gives $4t$ in the corrected map. The tame part and the reference lift are trivial there. Shrinking $L$ before defining the character is important if the initial characters ramify at $p$.

The only roots killing $4t$ are $\pm e_i$ for $i\in I$. A half-root evaluates, up to $4/p$, to a nonempty signed sum of distinct powers of two of absolute value at most 255. Axis evaluations give the same exclusion directly. All listed primes exceed 1000. The connectedness theorem for semisimple centralizers in simply connected groups gives
$$
                  Z(4t)=T\prod_{i\in I} U_i ,
 \tag{3}
$$
where $U_i$ is the rank-one root group, compact or algebraic as appropriate. This is also the centralizer of the local Weyl-kernel image. Indeed that image lies in $T$ and acts centrally on the omitted groups.

**Necessity and sufficiency.** For a normalized $f$ the two maps coincide on the local Weyl kernel. Every simultaneous conjugator belongs to (3). Remove its torus part modulo a coboundary. The indicated product of rank-one groups embeds, since no nonzero glue word has support on at most two coordinates. Its intersection with $T$ is the product Cartan. Conjugating the Frobenius quarter-turn to a diagonal forces each remaining rank-one factor to normalize its Cartan, by regularity in that factor. Up to diagonal conjugators only products of $n_i$ remain. In its own factor $n_i$ commutes with inertia and changes the Frobenius quarter-turn by $e_i/2$. It acts trivially on the other coordinates. These commutator corrections factor through the local plane because the kernel centralizes the conjugators. Thus the criterion on the **whole** map is exactly
$$
                     D_{a,b}(f)\in\langle v_i:i\in I\rangle .
 \tag{4}
$$
In particular no assertion of linearity for a general nonabelian cohomology kernel is used. At the first prime of row $j$ take the first $k_j$ indices of $A\setminus B$ in increasing order. At its mate take both indices in the reversed order. The former permits $k_j$ bits and the latter imposes no restriction. The coefficient-place exception will concern either prime, including the mate.

### One finite correction over $\mathbf Q$

We include the globalization argument because merely prescribing idèle characters on a few unit groups would not prove the required simultaneous local statement. Take the finite torsion cocycles just constructed, including the aligned replacements, and prescribe zero at two and at infinity. Write $\Sigma$ for these places together with the eight selected primes. For a primary component of order dividing $r^s$ put $A_s=T[r^s]$ with the sign action, $B_s=\mathrm{Hom}(A_s,\mu_{r^s})$. Use exponent $r^m$ with $m=s$ except $m=s+1$ for $r=2$.

By [finite Poitou–Tate duality, Milne I §4](https://www.jmilne.org/math/Books/ADTnot.pdf), the annihilator of the projected global image in the local $H^1(A_m)$ groups consists of restrictions of global $H^1(B_m)$ classes locally trivial off $\Sigma$. This follows by extending dual tuples by zero. Use Tate conventions at the real place. For such a dual cocycle $b$ Chebotarev on the finite affine action gives $b(g)\in(g-1)B_m$ for every $g$, since every Frobenius off the exceptional set has a fixed point. Thus $b$ factors through the linear image.

For $r>3$ square an element acting cyclotomically by 2 modulo $r^m$. Its square fixes $M$ and acts on $B_m$ by the central scalar 4. For $r=3$ or 2 use the central scalar $-1$ fixing $M$, possible by disjointness from the corresponding cyclotomic tower (at three use unramifiedness). Subtract a coboundary to make $b$ zero on that scalar $u$. Commutation gives $(u-1)b(g)=0$. This kills the dual class at odd primes, and at two its values reduce to zero in $B_s$. That reduction is dual to inclusion $A_s\subset A_m$. Thus every prescribed tuple after inclusion is orthogonal to every obstruction. Summing the resulting global classes gives the desired finite torsion correction $c$ up to local torus coboundaries. This is the argument of [Intermediate multiplicities, §4](https://github.com/jawest/langlands-atg/blob/c276e1cac7a068b12c9b53b515e2c6896164a096/research/reductive-reciprocity/E8-INTERMEDIATE-MULTIPLICITIES.md) applied also to the replacement terms.

Set $q=cq_0$. Local torus conjugation does not affect (4). Extra ramification of $c$ is finite and changes no Weyl group. At every place off the table the Weyl image is cyclic, so each normalized cocycle already has a single torus conjugator on its entire inverse image. This includes all other ramification of the Hecke data.

## 5. Algebraic realization and the local comparison away from $\ell$

Use [Galois fibre, §§1–2](https://github.com/jawest/langlands-atg/blob/33d749ff1f1bae87712baab47e921a36a2c070b8/research/reductive-reciprocity/E8-GALOIS-FIBRE.md) with the present $E_i$. Put $\chi_i=\theta_i|\cdot|^{1/2}$ with complex norm $z\bar z$. Its two exponents are $(1+h_i)/2,(1-h_i)/2$, both integers. Fix embeddings for the algebraic values. Let $\chi_{i,\ell}$ be their geometric rank-one realizations and take the actual induced representations $R_{i,\ell}$ to $\Gamma_{\mathbf Q}$. We use the classical algebraic Hecke correspondence, as recorded by [Johansson, Theorem 9 and Corollary 10](https://arxiv.org/pdf/1307.6478#page=8). We spell out which local assertion is needed beyond the good Frobenius characterization.

Write the infinity type as $\prod_\sigma \sigma(x)^{m_\sigma}$ in a fixed embedding convention. On finite idèles take the embedded finite part and multiply at $\ell$ by the algebraic monomial with those same exponents in the corresponding embeddings. The sign here uses the convention that the finite part on a principal idèle equals the inverse infinity part. This makes the product trivial on principal elements. Use reciprocal conventions consistently on both sides. The resulting continuous character of the profinite class group gives the rank-one realization. In particular on $E_{i,v}^\times$ for $v\nmid\ell\infty$ the value is the embedded **entire finite component**, including its unit character. This follows directly from the formula, not from an inference that equality of good local eigenvalues identifies a ramified representation. Values away from $\ell$ are algebraic by finite unit image and finiteness of the ideal class group, and lie in a common number field by using a finite set of ideal representatives. The idèlic construction uses a finite coefficient extension after completion.

The common half norm before induction gives a common determinant, since induction of $\theta_i$ had determinant one. The equality of the $\ell$-adic determinants also follows by Chebotarev. Let $D$ be the algebraic group of eight invertible two-by-two matrices with equal determinant. The map $(a,(g_i))\mapsto(ag_i)$ from $\mathbf G_m\times\mathrm{SL}_2^8$ onto $D$ has kernel generated by $(-1,(-I)_i)$. The product root homomorphism ignoring the scalar kills it by the all-ones glue relation. It therefore gives an algebraic map $\Psi:D\to E_8$. Use compatible torus labels and put
$$
                 r_\ell=c_\ell\,\Psi((R_{i,\ell})_i),
$$
where $c_\ell$ transports the finite correction on torsion. No $\ell$-adic square root of cyclotomy is chosen.

For $p\ne\ell$, restriction of induction uses the local quadratic induction or the two split characters. In local coset bases the entire Weil matrices of the algebraic characters transport by the preceding idèlic formula. Identifying local with global coset lines may introduce diagonal basis changes. They can be rescaled to determinant one over the algebraic closure and give torus conjugations, which commute with $c_\ell$ and the twists $f$. On the complex Weil side the common norm scalar disappears under $\Psi$. Thus the simultaneous conjugacy test is the same there and on the $\ell$-adic side. Formally, the equations for a conjugator on the local Weil group are polynomial over the embedded algebraic data in adapted bases, including all unit images. The equations have a solution over one algebraic closure exactly when they do over the other by faithful scalar extension and the Nullstellensatz. Equivalently apply (3)–(4) over either field. Density of the local Weil group then gives the full decomposition-group test. This argument never calls for transporting a transcendental diagonal basis change.

Over $\Gamma_M$ the representation is toral. After killing finite twists its torus characters are integral products of geometric characters by algebraicity of $\Psi$. Hence it is potentially abelian and de Rham at $\ell$ by finite descent, and unramified almost everywhere. The labeled cocharacter at each embedding is $\lambda$ with the corresponding signs, up to the convention for duality. Indeed the differences of the two exponents at coordinate $i$ are $\pm h_i$ and the common scalar disappears. Use embeddings induced from a single reference embedding of $M$, so the possible sign patterns come from $G$. Even arbitrary sign changes are Weyl here. All these cocharacters are regular.

## 6. At the coefficient prime, and exhaustion of Galois classes

**Regularity at $\ell$.** Fix $w\mid\ell$ in $M$. On a deep unit subgroup of $M_w^\times$, all finite parts are trivial. Restricting the characters of §5 by local norm, or simply grouping the embeddings in that formula, gives for a root $\alpha$ a character whose logarithmic derivative is
$$
             x\longmapsto
             \sum_{\sigma:M_w\hookrightarrow\overline{\mathbf Q}_\ell}
                  \langle\alpha,\lambda_\sigma\rangle\,\sigma(x)
 \tag{6}
$$
up to simultaneous inversion. Each coefficient is nonzero by regularity. Distinct field embeddings are linearly independent, so the map is nonzero. Choose $x$ in a sufficiently small lattice avoiding the finitely many proper kernels for all roots. The exponential of $x$ gives by local reciprocity a regular torus element in $r_\ell(\Gamma_{M_w})$. Taking the lattice deep handles $\ell=2$ as well. This proof works even if the local torus image has positive codimension.

A twist $f\circ\gamma$ is identical on $\Gamma_{M_w}$. Every simultaneous local conjugator at $\ell$ must therefore centralize a regular element, hence must belong to $T$. The exact test at $\ell$ is ordinary restriction to zero in $H^1(G_\ell,T)$. For a cyclic group this is automatic. For either prime of row $j$ it imposes **both** bits $D_{a,b}=0$, even if the whole Weil test imposed neither. The other prime in that row cannot impose anything stricter. As the four pairs of bits are independent, the retained dimension is $d-k_j$.

This is the obstruction to a uniform same-field assertion. No finite correction can kill (6). In particular a local finite replacement of the original unitary ramified axis over the Weil group does not replace the algebraic character on deep $\ell$-adic units. More generally the same two-bit bound applies to a full-torus map with this Weyl quotient whenever the image of the local Weyl kernel at $\ell$ contains a regular element. The proof of (6) gives this for the regular algebraic toral restrictions considered here.

**Global connected group.** Each axis ratio on $\Gamma_M$ has infinite image by (6). The Lie algebra of the connected algebraic closure therefore projects nontrivially on every axis and is stable under $G$. The eight sign characters are distinct, so character projections recover the whole torus in characteristic zero. The finite quotient acts by exactly $G$.

**Exhaustion.** Let a competitor have the same adjoint traces at almost all Frobenius elements. By Chebotarev and continuity the traces agree everywhere. Reductive algebraic closure gives semisimplicity in the adjoint representation, so Brauer–Nesbitt gives a linear intertwiner. The adjoint is faithful. Consequently this induces an isomorphism of the algebraic closures taking one image element to its mate, and the second connected component is also a maximal torus. Conjugate that torus to $T$. The induced automorphism on $T$ preserves the adjoint weights, i.e. the root system with eight zero weights. The $E_8$ diagram has no outer automorphism. Correct by a Weyl representative to get the identity on $T$. The two maps now agree on $\Gamma_M$ and act on $T$ in the same way. Their quotient is a torus cocycle through $G$. Any additional conjugator centralizes $T$ pointwise by density, so only torus coboundaries are identified.

Conversely every one of the 256 cocycles of §2 gives the same exterior, by cyclic triviality at unramified primes. Each is a finite twist, preserving potential abelianity and geometricity. This proves that the count obtained by imposing the local tests is exact among the stated competitors. It also explains why a count made using only good Frobenius elements cannot give the table's smaller numbers.

**Quantifiers and examples.** For $d=8$ take $(2,2,2,2)$. The complete Galois fibre has 256 classes away from the table and 64 at each of its eight primes. For $d=7$ and $(1,2,2,2)$ the count is 64 at the first pair and 32 at each other pair. For any fixed listed $\ell$ one can set $k_j=0$ on its row and distribute any $d\le6$ over the other three rows. Thus those seven sizes are available without changing $M$. For $d>6$ at such $\ell$ switch to $M'$ if the goal is existence over $\mathbf Q$. The two columns have disjoint sets of detecting primes.

All profiles can be repeated with infinitely many distinct tuples at the very same principal infinity type. Choose a fresh prime $p$ split completely in $M$ outside the existing ramification and away from $\ell$ if specified. Add at $p$ a nontrivial finite torus character on principal units, e.g. via the reduction of the logarithm on $1+p\mathbf Z_p$ modulo $p^2$, extended trivially on a uniformizer and prime-to-$p$ units. Apply §4 with zero prescriptions at the eight original primes, two, infinity and any previously protected places. The new tuple is genuinely ramified at $p$. Iterating with primes outside all earlier ramification distinguishes the examples, while the Weyl group there is trivial.

### Uniformity for one construction as $\ell$ varies

For a fixed profile on $M$, only $d=0$ keeps the entire Weil count for every $\ell$. More generally suppose one allows other multiquadratic fields with the same labeled sign group and the same type of algebraic Hecke realization with finite corrections. Suppose its complete Galois count is constant for every coefficient prime. Outside the finitely many noncyclic decomposition places it equals the complete Weil count. At any other place $v$, choosing $\ell=v$ replaces the local test by the stronger zero restriction. No new class can enter, and equality of finite cardinalities implies that every previously retained class already restricts to zero there. Conversely, classes restricting to zero everywhere pass automatically. Thus uniformity forces the answer to equal the size of the simultaneous ordinary restriction kernel.

For this sign group an inversion-containing plane imposes zero equations by using complementary masks as generators. Each other plane imposes two by (1), and two different such planes impose four together, as checked in §8. A subgroup of dimension at least three contains two detecting planes, since a three-space has seven planes and at most three through inversion. Hence ranks one and three of the joint conditions are impossible. In particular **128 and 32 cannot be uniform** in this class of realizations.

For completeness the other seven uniform counts can all be achieved individually with the principal lift. Use prime pairs with labels from the following lists, and four extra isolated primes labeled $1,2,4,8$. Write $P_i=(1,i)$ and $Q=(6,10)$.

| Rank of simultaneous conditions | Pairs |
|---:|---|
| 0 | none |
| 2 | $P_2$ |
| 4 | $P_2,P_4$ |
| 5 | $P_2,P_4,P_6$ |
| 6 | $P_2,P_4,P_8$ |
| 7 | $P_2,P_4,P_6,P_8$ |
| 8 | $P_2,P_4,P_8,Q$ |

Choose distinct primes above 1000 congruent to one modulo eight with negative quadratic residue symbol exactly between mates. Successive CRT, Dirichlet and quadratic reciprocity give these choices, including the isolated vertices. The latter ensure independence and disjointness for globalization. Use the same negative radicand convention and impose $I=\varnothing$ at every paired prime. The principal-unit argument then makes the local Weil tests ordinary restrictions already. Equation (6) leaves them unchanged at the coefficient place. The resulting size is $2^{8-\mathrm{rank}}$. This supplementary construction varies the field from row to row and is separate from the fixed-field table.

## 7. Conditional spectral conversion only

The preceding Galois proof does not use an identification between exceptional automorphic representations and Galois representations. For the pinned count use the [marked Weil projection](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L528-L606) of December XXII and its [exterior comparison](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L707-L740) conditionally. Elementwise conjugacy of bounded competitors gives a graph isomorphism of their compact image closures since the relation is closed and the identity is conjugate only to itself. Align on a dense generator of the full connected torus and hence on all of it. Corresponding elements then act identically on $T$, giving a cocycle through $G$ exactly as above. The full $H^1$ computation suffices here. The Weil tests of §§3–4 select $2^d$ strict classes.

For precision we use the character-descent argument of [Intermediate multiplicities, §7](https://github.com/jawest/langlands-atg/blob/c276e1cac7a068b12c9b53b515e2c6896164a096/research/reductive-reciprocity/E8-INTERMEDIATE-MULTIPLICITIES.md). In the [strict mass and simple-ratio formalism](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118882-L118978), the full connected Cartan with elliptic elementary abelian Cartan action has ratio one. Induct on simple rank, with [classical and $G_2$ unit weights](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L122603-L122614). For an exceptional simple action choose an occurring nontrivial quadratic Cartan character, through Weil by connectedness of the projection kernel. Its eigenspace lies in the Cartan by connected density. Use [the whole-tuple character descent](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147669-L147691) on the universal lift and [the normalizer count](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119294-L119428). This uses the general comparison including quadratic exceptional cases, with [the auxiliary prescriptions](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L145445-L145457) confined to the upstream comparison, [the quadratic calculation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L146225-L146249) and [jet proposition](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147076-L147138).

The resulting sum is over the strict classes with reciprocal symmetry divisors and the weights of the centralizers of their entire character spaces. Competitors have the same Cartan action after adjoint alignment, as differences centralizing the full Cartan in the prescribed diagram component are toral. These centralizers are proper Levis. Finite restriction preserves the connected Cartan, projecting onto a full Cartan on each simple ideal. The induced actions remain elementary abelian on those Cartans, and an invariant vector over an ideal stabilizer would transport to an ambient invariant on its orbit. Thus lower products are one, and the sum is the reciprocal mass. This proves the ratio assertion without a termwise descent assumption.

The symmetry group $T^G=P$ has order 16, including over the complex group since the positive real part has no invariant direction. Every insertion centralizes the Cartan, so the same inheritance gives [weight one](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L120573-L120604). The [pinned formula](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121748-L121808) on centerless simply connected $E_8$ now gives primitive mass $2^d/16$ and discrete multiplicity $2^d$ for the fixed generic tensor. This last conclusion is conditional. It does not identify a basis of copies with the Galois classes at any prime, or imply cuspidality.

## 8. Exact independent checks

This standard-library script uses the normalized two-syndrome representatives directly. It checks every root at principal infinity, the four joint restriction coordinates on all 256 classes, all 81 profiles with each possible coefficient-row replacement, both directions of the local tests, and the tame relation over the rationals. It checks both prime lists, including the roots of the transverse principal-unit value. These finite tests do not certify global duality or any manuscript input.

~~~python
from itertools import product
from fractions import Fraction as F
from math import isqrt

fields = [(1009,1097,1033,1297,1129,3793,1489,5081),
          (6073,6113,6121,6569,6857,8761,18121,18617)]
pairs = [(1,2),(1,4),(1,8),(6,10)]
cols = [1,2,4,8,7,13,14,11]
k = [1,5,5,5,5,7,19,27]
def bit(x,y): return (x&y).bit_count()%2
def J(m): return [j for j in range(8) if m>>j&1]
def M(a): return sum(bit(a,c)<<j for j,c in enumerate(cols))
def syndrome(u):
    x=0
    for j in J(u): x ^= 2*j+1
    return x
C=[u for u in range(256) if syndrome(u)==0]
planes=[u for u in C if u not in (0,255)]
assert len(planes)==14 and all(len(J(u))==4 for u in planes)
def root_values(v):
    z=list(v)+[-a for a in v]
    for u in planes:
        for s in product((-1,1),repeat=4):
            z.append(sum(F(v[i]*a,2) for i,a in zip(J(u),s)))
    return z
v=root_values(k)
assert len(v)==240 and all(x and int(x)==x for x in v)
assert sum(x for x in v if x>0)==sum(x*x for x in k)==1240
R={a:{syndrome(u):u for u in range(256) if u&M(a)==u}
   for a in range(1,15)}
assert all(len(x)==16 for x in R.values())
def delta(a,b,x,y):
    def f(g): return (x if bit(g,10) else 0) ^ (y if bit(g,12) else 0)
    return (R[a][f(a)] ^ R[b][f(b)]) & M(a) & M(b)
D={tuple(delta(a,b,x,y) for a,b in pairs)
   for x,y in product(range(16),repeat=2)}
assert len(D)==256
planes2=sorted({tuple(sorted((a,b,a^b))) for a in range(1,15)
                for b in range(a+1,15) if a^b!=15})
assert len(planes2)==28
def count(tests):
    return sum(all(delta(a,b,x,y)==0 for a,b in tests)
               for x,y in product(range(16),repeat=2))
for j,(a,b,_) in enumerate(planes2):
    assert count([(a,b)])==64
    for u,w,_ in planes2[:j]:
        assert count([(a,b),(u,w)])==16
for labels,rank in [((),0),((2,),2),((2,4),4),((2,4,6),5),
                    ((2,4,8),6),((2,4,6,8),7),((2,4,8,10),8)]:
    assert count([(1,i) if i!=10 else (6,10) for i in labels])==2**(8-rank)
allowed=[]
for a,b in pairs:
    ab=M(a)&M(b)
    r,s=[R[b][2*i+1]&ab for i in J(M(a)&~M(b))]
    allowed.append([{0},{0,r},{0,r,s,r^s}])
    for u,w in [(a,b),(b,a)]:
        i,j=J(M(u)&~M(w))
        c,d=[R[w][2*t+1]&ab for t in (i,j)]
        assert c and d and c!=d
for sizes in product(range(3),repeat=4):
    H=[v for v in D if all(t in allowed[j][sizes[j]] for j,t in enumerate(v))]
    assert len(H)==2**sum(sizes)
    for j in range(4):
        assert sum(v[j]==0 for v in H)==2**(sum(sizes)-sizes[j])

assert set(fields[0]).isdisjoint(fields[1])
for primes in fields:
    for n,p in enumerate(primes):
        assert p%8==1 and all(p%u for u in range(2,isqrt(p)+1))
        for m,q in enumerate(primes):
            if n!=m:
                assert pow(q,(p-1)//2,p)==(p-1 if n//2==m//2 else 1)
        a,b=pairs[n//2][::1 if n%2==0 else -1]
        for size in range(3):
            I=J(M(a)&~M(b))[:size]
            for i in I:
                h,=[u for u in C if u&M(a)==1<<i]
                for j in range(8):
                    eps=(-1)**bit(b,cols[j])
                    x=F((h>>j)&1,2*(eps-p)) if j not in J(M(a)) else 0
                    y=F(i==j,4)
                    assert 2*bit(a,cols[j])*y+(eps-p)*x==F((h>>j)&1,2)
            # 4t has coordinates 4*2**j/p outside I.
            z=root_values([0 if j in I else 8*2**j for j in range(8)])
            assert sum(x%p==0 for x in z)==2*size
print("240 roots, 256 classes, 81 profiles, 16 primes passed")
~~~

