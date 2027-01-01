# A 256-class Galois fibre without a reductivity assumption

**Referee verdict.** The claim in [Galois fibre, revision 33d749ff](https://github.com/jawest/langlands-atg/blob/33d749ff1f1bae87712baab47e921a36a2c070b8/research/reductive-reciprocity/E8-GALOIS-FIBRE.md) survives. The reductive-closure hypothesis on competitors can be deleted. The decisive observation is that a linear semisimplification recovers both a maximal torus and an element inverting it. Together they preclude any unipotent kernel in the original algebraic image. This argument takes place in characteristic zero.

The construction below also gives one fixed coefficient number field, integral representatives at **every** finite coefficient place, and strictly compatible systems. There is a sharp qualification on “integral”. The common adjoint trace at 157 has valuation $-29$ there, so the common Frobenius polynomials need not have algebraic-integer coefficients.

I use the data of [Principal frame](https://github.com/jawest/langlands-atg/blob/30ffb36add1b5e5b3a368857f3b367fc8835a8c8/research/reductive-reciprocity/E8-PRINCIPAL-FRAME.md) and [Four copies](https://github.com/jawest/langlands-atg/blob/30ffb36add1b5e5b3a368857f3b367fc8835a8c8/research/reductive-reciprocity/E8-FOUR-COPIES.md). All data needed for the proof are repeated here. No arithmetic tensor curve, packet theory or automorphy conjecture is an input.

## 1. Unconditional statement

Let $\mathcal D$ be the split Chevalley group $E_8$ over $\mathbf Z$, and $\Gamma_F$ the absolute Galois group of a number field $F$. There are a number field $L$, $S=\{2,17,89,257\}$, and 256 choices of systems
$$
 r_{\lambda,z}:\Gamma_{\mathbf Q}\longrightarrow
 \mathcal D(\mathcal O_{L_\lambda})\qquad(\lambda\text{ any finite place of }L)
$$
with the properties below. Fix a place $\lambda\mid\ell$, work over $k=\overline{\mathbf Q}_\ell$ and take simultaneous conjugacy by $\mathcal D(k)$ on each global map.

* The 256 maps are pairwise nonconjugate. They exhaust the fibre of **continuous** maps to $\mathcal D(k)$ agreeing up to a single conjugator per decomposition group at all places. The comparison includes $\ell$ and infinity. In fact the exhibited local conjugators can be taken in $\mathcal D(\mathcal O_{L_\lambda})$.
* The very same classes exhaust the fibre specified by equality of adjoint traces at a density-one set of common unramified primes, hence also by semisimple Frobenius classes almost everywhere. The trace assertion allows a competitor with no prior finite-ramification condition provided such a density-one comparison set exists. Equality just at whichever common good primes happen to exist would be insufficient.
* All maps are potentially abelian and geometric. Their connected algebraic monodromy is a maximal torus, their component image is elementary abelian of order 16, and their centralizer has order 16. Their Hodge–Tate cocharacter class is the principal class $\rho^\vee$, regular in the root sense. The adjoint linear system has repeated weights.
* Each system is strictly compatible after every algebraic representation defined over $L$, with the common exceptional set $S$, in the sense of [Barnet-Lamb–Gee–Geraghty–Taylor (BLGGT), §5.1](https://arxiv.org/pdf/1010.2561#page=62). Moreover the construction supplies a common local Weil–Deligne parameter up to geometric $E_8$-conjugacy, with zero monodromy, including at the coefficient prime in the potentially semistable comparison. The 256 choices have the same local data.

The exact number is a **per-coefficient-place** geometric conjugacy count. Integral conjugacy classes as a separate moduli problem, reduction modulo $\lambda$, and a count of all possible ways to assemble systems are outside this statement.

## 2. Root frame and arithmetic data

Choose eight orthogonal roots $e_i$ of squared length two, indexed by three-bit points $i=0,\ldots,7$ in low-bit order. For the split maximal torus $T$ use the cocharacter lattice
$$
 \Lambda=\mathbf Z^8+\tfrac12 C,\qquad C=\mathrm{RM}(1,3),
 \qquad p_i=(1,i_0,i_1,i_2)^t .
$$
Here $C$ is the affine function code with those generator columns. Its words have weights $0,4,8$ and even mutual intersections. It is self-dual of dimension four. This gives an even unimodular lattice since the Gram determinant is $2^8/16^2=1$. The squared-length equation gives the 16 signed axes and 224 signed half-sums on affine planes as roots, generating the $E_8$ lattice. Identify roots with coroots using the form. All sign masks are Weyl elements by commuting reflections.

Let $M=\mathbf Q(i,\sqrt{17},\sqrt{89},\sqrt{257})$. Its four radical flips act by masks
$$
 j=255,\quad a=177,\quad b=210,\quad c=116
$$
where bit $s$ negates $e_s$. Valuations and sign establish independence. The rows are independent, and the columns are the eight distinct quadratic characters odd on $j$. Denote this mask group by $G$ and the quotient by $\gamma:\Gamma_{\mathbf Q}\to G$. The quadratic field for column $s$ is $E_s=\mathbf Q(\sqrt{-d_s})$. Use the data

| $s$ |0|1|2|3|4|5|6|7|
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| $d_s$ |17|89|257|1|388841|4369|22873|1513|
| $k_s$ |1|5|5|5|5|7|19|27|

All decomposition images in $G$ are cyclic. At 2 all positive generators are squares since they are 1 modulo 8. At the odd ramified primes use $2^2\equiv89\bmod17$, $6^2\equiv257\bmod17$, $41^2\equiv257\bmod89$, reciprocity, and the local squareness of $-1$. At infinity only $j$ acts. Other primes are unramified. This says nothing about cyclicity of the full Galois images.

## 3. Construct the characters and a fixed coefficient field

Use the Artin map taking a uniformizer to geometric Frobenius and the complex norm $z\bar z$. Temporarily write $E=E_s,d=d_s,h=k_s$. In a fixed complex embedding prescribe $\theta_\infty(z)=(z/|z|)^h$. At an odd $p\mid d$ take the quadratic residue character on units at the ramified prime. At 2 identify $E_2=\mathbf Q_2(i)$ by a square root of $d$ in $\mathbf Q_2$, matching the global $i$ for $d=1$. On units modulo $(1+i)^3$ send $i$ to $i^{-h}$. This quotient has order four generated by $i$, since $-1$ is nontrivial there. Elsewhere take trivial unit characters.

The restriction to rational units is precisely the finite unit part of the quadratic character $\eta_E$ of discriminant $-4d$. The dyadic part is the odd character modulo four, and the odd prime discriminants are the primes themselves. The product kills $-1$ diagonally and also kills the Gaussian unit $i$ when $d=1$. These are all the unit checks. Thus it defines a character on the open subgroup of idèle classes represented by the infinite factor and finite units. The quotient is the ideal class group. Choose finite idèles $t_l$ for cyclic direct-factor generators of orders $n_l$ in that group and take an $n_l$-th root of the prescribed value on $t_l^{n_l}$. These choices extend the character continuously, since every relation reduces to these power relations. Every rational idèle is rational-principal times an infinite factor and finite units, so $\theta|_{C_{\mathbf Q}}=\eta_E$ regardless of these choices. Its conductor is $\mathfrak p_2^3\prod_{p\mid d}\mathfrak p_p$.

The angular character alone has half-integral complex exponents. Set
$$
 \chi=\theta|\cdot|_E^{1/2},\qquad
 A=(1+h)/2,\quad B=(1-h)/2 .
$$
Now the infinite component is $z^A\bar z^B$. For the finite part $\chi_f$ on finite idèles,
$$
 \chi_f(\alpha)=\alpha^{-A}\bar\alpha^{-B}\quad(\alpha\in E^\times).
$$
Consequently the finite values lie in a fixed number field. Indeed write $t_l^{n_l}=\alpha_l u_l$ on finite idèles, with $u_l$ a unit idèle. Adjoin to $M$ the chosen values $\chi_f(t_l)$, roots of
$$
 X^{n_l}-\alpha_l^{-A}\bar\alpha_l^{-B}\theta_f(u_l),
$$
for all eight fields and all the finitely many generators. Unit values are in $\mu_4$. Every finite idèle reduces to these generators, units and a principal element. Take the normal closure as $L$. This is a finite construction, even though separately adjoining square roots of the norms of all prime ideals would be unjustified.

For $\lambda\mid\ell$ define the avatar on finite idèles by
$$
 \chi_\lambda(\mathrm{Art}_E x)=
 \iota_\lambda(\chi_f(x))\,
 \tau_\lambda(x_\ell)^A\bar\tau_\lambda(x_\ell)^B ,
$$
where $\tau_\lambda,\bar\tau_\lambda$ are the two induced projections of $E\otimes\mathbf Q_\ell$ into $L_\lambda$, and $\iota_\lambda:L\hookrightarrow L_\lambda$. The product kills principal idèles. Its continuity follows from local continuity, finite unit conductor away from $\ell$ and restricted product topology. Equivalently it factors through the compact finite-idèle quotient by the closure of the principal subgroup for this imaginary quadratic field, which is the abelianized Galois group by global reciprocity. Its values are units by compactness. No field isomorphism $\mathbf C\simeq\overline{\mathbf Q}_\ell$ is used as a continuous map. The correction at $\ell$ is indispensable.

## 4. The common determinant over the integers

Let $R_{s,\lambda}=\mathrm{Ind}_{\Gamma_{E_s}}^{\Gamma_{\mathbf Q}}\chi_{s,\lambda}$ in coset bases. Each matrix is monomial with unit entries on the nonzero positions. Induction contributes the permutation sign $\eta_{E_s}$ times evaluation on transfer, by taking the determinant of the monomial matrix. Transfer is diagonal inclusion under class field theory ([Tate, Number theoretic background, §1](https://www.math.ias.edu/~goresky/pdf/3-01Tate.pdf)). On rational finite idèles the smooth part of $\chi_s$ is $\eta_{E_s}|\cdot|_{\mathbf Q}$ since the norm squares upstairs. The correction is $x_\ell^{A+B}=x_\ell$. Thus the determinant is the same cyclotomic character for every $s$, with geometric Frobenius value $p^{-1}$ away from $\ell$. This also tests complex conjugation, where the determinant is $-1$. There is no global square-root character of that determinant, already by evaluation on an involution.

Let $\mathcal H$ be the group of eight $\mathrm{GL}_2$ matrices of equal determinant $\delta$. For the commuting frame homomorphisms $\varphi_s:\mathrm{SL}_2\to\mathcal D$ take the integral Chevalley root maps. Their images commute by strong orthogonality. Put $\nu=\frac12\sum e_s\in\Lambda$ by the ones word. One can avoid even a local extraction of square roots by using the formula
$$
 \Phi((R_s))=
 \left(\prod_s\varphi_s\bigl(R_s\mathrm{diag}(\delta^{-1},1)\bigr)\right)
 \nu(\delta).
$$
This is a group scheme homomorphism over $\mathbf Z$. Indeed $\mathcal H$ splits as $\mathrm{SL}_2^8$ extended by the common diagonal section $\mathrm{diag}(\delta,1)$. Its conjugation multiplies the upper root parameter by $\delta$ and the lower by $\delta^{-1}$, exactly as $\nu(\delta)$ does since $(e_s,\nu)=1$. The map kills common scalars because on $uI$ the product contributes $\prod_s e_s(u^{-1})$ and $\nu(u^2)$ cancels it. This proves the required descent also at $\ell=2$, without reasoning from geometric points of a non-étale kernel.

Now $r_\lambda=\Phi((R_{s,\lambda}))$ is a continuous integral representation and is unramified outside $S\cup\{\ell\}$. Its Weyl projection is $\gamma$. On $\Gamma_M$ it is toral and its evaluation by $e_s$ is exactly the ratio of the two diagonal entries of $R_{s,\lambda}$. This follows from the formula since $e_s$ pairs to two on its own axis and zero on the others.


## 5. Monodromy and Hodge–Tate regularity

[Johansson, Theorem 9 and Corollary 10](https://arxiv.org/pdf/1307.6478#page=7) identify the geometric avatars of algebraic characters and the corresponding potentially abelian induced representations. The explicit formula in §3 fixes the normalization. The quotient of $\chi_s$ by its quadratic conjugate has infinity type $(k_s,-k_s)$. Its $\ell$-adic avatar has infinite image, already on sufficiently small local units above $\ell$. In the split case vary one unit. In the nonsplit case the differential of the quotient is $k_s$ times the difference of the two embeddings, nonzero on the local quadratic field. This works also at 2 in characteristic zero. Restriction to $\Gamma_M$ preserves infinite image. Thus each root $e_s$ is nonconstant on the identity component of the algebraic image. Its Lie algebra is a $G$-stable subspace of $\mathrm{Lie}T$ projecting nontrivially to every axis. The eight different sign projectors give all axes. In particular the repeated winding 5 does not combine four lines into a single direction.

It follows that $\overline{r_\lambda(\Gamma_M)}^{\rm Zar}=T$ and $H=\overline{r_\lambda(\Gamma_{\mathbf Q})}^{\rm Zar}$ is the full inverse image of $G$ in the torus normalizer. Every algebraic representation restricted to $H$ is semisimple, since one can average a torus-equivariant projection over the finite quotient. Each individual element is semisimple since a positive power lies in the torus. This is Zariski density in $T$ over $M$, not topological density in $T(k)$.

With the convention $\mathrm{HT}(\epsilon_\ell)=-1$, the rank-one labelled numbers are $-A,-B$ at the two embeddings. After restriction to $M$ the two lines of each induction have those two numbers, in an order depending on the embedding. Their difference gives the root pairing $\pm k_s$ with the Hodge–Tate cocharacter after $\Phi$. Sign changes of individual axes are Weyl elements. Thus the class is represented by
$$
 \mu=\tfrac12\sum_s k_s e_s .
$$
The odd entries put it in $\Lambda$. The exact integer test in §10 gives no vanishing root pairing and exactly eight values $+1$. In its chamber every root of value one is simple, by integrality, so all eight simple roots have value one. Hence $\mu=\rho^\vee$ in that chamber. A change of Hodge–Tate sign convention gives the same orbit. This is **root regularity**. In the adjoint representation the zero weight already occurs eight times, contradicting regularity in the linear multiplicity-one sense of [BLGGT §5.1](https://arxiv.org/pdf/1010.2561#page=62).

De Rhamness is preserved under direct sums, tensor constructions, subquotients and finite descent. More explicitly, over $M$ every algebraic representation after $\Phi$ is a sum of integral products of the characters and their conjugates, because the common determinant diagonal torus is a split subtorus of the product diagonal group, with surjective restriction on character lattices. This also proves potential abelianity. The finite cocycles below vanish over $M$.

## 6. Removing the reductive-closure assumption

Let $r'$ be any continuous competitor with the indicated trace equality. The union of conjugates of the selected Frobenius elements is dense in $\Gamma_{\mathbf Q}$ by Chebotarev on each finite quotient, since each nonempty conjugacy class has positive density. Traces are continuous. Hence
$$
 (\mathrm{Ad}r')^{\rm ss}\ \simeq\ \mathrm{Ad}r_\lambda
$$
by Brauer–Nesbitt in characteristic zero. One can apply it to the finite-dimensional image algebra on the sum of the two modules. The right side is semisimple by §5. We have not assumed semisimplicity on the left.

**Lemma (inversion).** Let $J=\overline{r'(\Gamma_{\mathbf Q})}^{\rm Zar}\subset D=\mathcal D_k$. In the situation above $J^\circ$ is a maximal torus and the original adjoint module of $J$ is semisimple.

**Proof.** Choose a composition series of the competitor's adjoint module. Its stabilizer is Zariski closed, so $J$ respects the filtration. Acting on the associated graded and using the displayed linear isomorphism gives a surjective algebraic homomorphism
$$
 f:J\longrightarrow H.
$$
Indeed algebraic group homomorphisms have closed image, and the dense subgroup maps exactly to the reference image under the graded identification. We use faithfulness of the adjoint embedding for $E_8$. The kernel $U$ consists of transformations acting trivially on every successive quotient, hence is unipotent, connected in characteristic zero. Also $f(J^\circ)=T$, since a connected image of finite index in $H$ equals its identity component. Consequently $J^\circ$ is connected solvable with unipotent radical $U$. A maximal torus $T'$ of $J^\circ$ maps isomorphically onto $T$ by the torus decomposition of a connected solvable group. In particular it has rank eight, maximal in $D$.

Lift an element of $H$ over inversion to $y\in J$. Since $yT'y^{-1}$ and $T'$ are maximal tori of $J^\circ$, left multiply $y$ by an element of $J^\circ$ to arrange that it normalizes $T'$. Its projected action still inverts $T$, so $y$ inverts $T'$. Now $\mathrm{Lie}U$ is $T'$-stable and has no zero weight, since the torus centralizer has Lie algebra $\mathrm{Lie}T'$ and $T'\cap U=1$. If nonzero it contains a root space of $D$, and by $y$ it contains the opposite space. Their bracket is a nonzero coroot direction, a contradiction. Thus $U=1$. This proves the lemma. $\square$

The proof only needs a full-rank torus and inversion in the graded image. It avoids the invalid step of identifying a graded linear representation with an inner conjugate of the original map. An upper triangular extension of two characters in $\mathrm{SL}_2$ would in general retain the same traces as its diagonal part. In that test the diagonal image alone supplies no inversion to exchange the two root spaces.

**Alignment.** We now have a genuine linear intertwiner on the original modules. Conjugate the competitor's torus to $T$ inside $D$. The linear intertwiner induces a torus automorphism preserving the adjoint weight multiset, consisting of the roots and eight zeros. The roots generate the character lattice, and the $E_8$ diagram has trivial automorphism group. Hence this is a Weyl automorphism. Conjugate by a representative so the resulting isomorphism fixes $T$ pointwise. In particular the maps agree on all of $\Gamma_M$, since the isomorphism is injective and carries the competitor to the reference map. Corresponding elements induce the same action on $T$, so they differ by a torus element. This difference factors through $G$ and is a crossed cocycle. Any further global conjugator of aligned maps fixes the dense $\Gamma_M$ image pointwise and must lie in $T$. Thus the only equivalence left is by torus coboundaries.

## 7. All corrections and explicit decomposition-group conjugacy

Identify $T[2]$ with $\Lambda/2\Lambda$ by $v\mapsto v(-1)$, and let $P$ be the subspace generated by the axes, of order 16. A binary vector $b$ gives the point $\prod_s e_s((-1)^{b_s})$, with kernel $C$ and syndrome $\sum b_s p_s$. The quotient $T[2]/P$ identifies with $C$ by $v\mapsto 2v\bmod2$ in frame coordinates. Every sign mask fixes $P$ pointwise.

For every $m\ne 0,j$ in $G$, form $D_m$ with rows $p_s^t$ on its support. The small check below proves that each has four rows and determinant $\pm1$ over $\mathbf Z$. On $T[2]$, $1-m$ induces the isomorphism $C\to P$ given by $D_m^tD_m$ on affine function coefficients. Indeed it restricts the glue word to the flipped axes and takes the syndrome. Its kernel on $T[2]$ is exactly $P$. Since $j$ inverts $T$, $T^G=P$, the whole global centralizer.

Write the torus additively for cocycles. Kill $z(j)$ by divisibility of $T(k)$. Commutation with $j$ puts every value in $T[2]$. The involution equation for $a$ puts $z(a)$ in the fixed group $P$. Kill this value by $1-a$ on $T[2]$. Commutation with $a$ now puts every value in $P$, and the remaining permissible coboundaries are zero. Thus each class has exactly one representative of the form
$$
 z(j)=z(a)=0,\qquad z(b),z(c)\in P\quad\text{arbitrary},
$$
extended linearly. This gives $H^1(G,T(k))\simeq C_2^8$. All corrections already take values in $\mathcal D(\mathbf Z)$ via the signs. Put $r_{\lambda,z}(g)=z(\gamma g)r_\lambda(g)$ multiplicatively. The crossed law proves continuity and the homomorphism property, and alignment proves global distinctness.

At a place with nontrivial Weyl generator $m\ne j$, solve
$$
 D_m^tD_m\,u=\mathrm{synd}(z(m))\pmod2.
$$
Let $d_s=p_s^tu\bmod2$ and use $t=(\frac12\sum_s d_s e_s)(-1)\in T[2]$, a genuine integral point since $d\in C$. For all $g$ over $m$ its commutator with $r_\lambda(g)$ is $z(m)$, while for $g$ over zero it centralizes $r_\lambda(g)$. For Weyl image trivial or generated by $j$, take $t=1$. This works on the **actual absolute decomposition group**, with a single conjugator independent of $\lambda$ and of the torus values. It covers inertia at the coefficient prime even when infinite, wild inertia at 2, and the real place. The proof uses characteristic-zero two-torsion even at $\ell=2$.

Finally a map matching all local restrictions is automatically unramified wherever the reference is. Its adjoint traces therefore pass the density test. Conversely every class above passes the whole local test. This proves all the fibre equalities in §1.


## 8. Strict compatibility and two meanings of integrality

There are three different local comparisons here. Section 7 compares actual Galois restrictions at a fixed $\lambda$. Away from $\ell$ a smooth Weil representation computes the local Weil–Deligne datum. At $\ell$ one must instead apply the potentially semistable functor. Equality of good traces by itself would not establish this last assertion.

For a finite prime $p$ form an $L$-valued tuple $U_{s,p}$ by inducing the smooth local characters $\chi_{s,f,w}\circ\mathrm{Art}_{E_{s,w}}^{-1}$ over $w\mid p$ to $W_{\mathbf Q_p}$, with direct sum in the split case. These have common determinant $|\cdot|_p$ by the transfer computation, now without the $\ell$-adic correction. Define
$$
 \mathcal W_p=\bigl(\Phi((U_{s,p})_s),\,0\bigr).
$$
Choices of coset bases affect only geometric conjugacy. Indeed any tuple of $\mathrm{GL}_2$ intertwiners can, over an algebraic closure, be rescaled factor by factor to determinant one. This argument concerns intertwiners, not a character square root.

For $p\ne\ell$ the avatar formula on $W_{\mathbf Q_p}$ gives this construction directly. At $p=\ell$ the rank-one comparison is the one recorded in [Taylor–Yoshida, §1, pp. 8–9 immediately before Lemma 1.7](https://virtualmath1.stanford.edu/~rltaylor/monod2.pdf#page=8). In their notation the algebraic powers $n(\tau)$ for the finite-idèle character are $-A,-B$ because of the principal-idèle identity in §3. The smooth factor alone is the Weil character and $N=0$. Uniqueness of that factor also follows by comparing the powers on sufficiently small local units. This uses the de Rham rank-one avatar theorem, not an assertion that the actual Galois restriction at $\ell$ has finite inertia.

For clarity on induction, take a finite Galois extension containing the local inducing fields and making the inducing lines crystalline. Over it the two coset lines split. In the period-module construction each gives one line after scalar extension. The Weil action permutes those lines by the same coset permutation, and on the stabilizer of a line it is the rank-one parameter just computed. Indeed the coefficient Frobenius in the definition acts on the period ring and the coset permutation comes from the Galois action on the original module. This is precisely the induced representation, also when the two local labels agree. In the split case use the two direct summands. See [Taylor–Yoshida, §1, p. 4](https://virtualmath1.stanford.edu/~rltaylor/monod2.pdf#page=4) for the formula and compatibility with restriction and tensor operations.

To keep the simultaneous group structure, the eight determinant identifications are tensors and survive the period functor. After choosing bases compatible with those volume-line identifications, the image lies in $\mathcal H$. Over an algebraic closure the independent linear intertwiners to the stated model can be adjusted to determinant one as above. Equivalently the two fibre functors on $\mathrm{Rep}(\mathcal H)$ are identified by picking bases of the eight two-spaces with a common determinant basis, which trivializes the corresponding torsor. Applying $\Phi$ is therefore legitimate up to one geometric $E_8$ conjugacy. This proves the assertion for $\mathcal W_p$ in every algebraic representation. At $p=\ell\notin S$ the datum has trivial inertia and zero monodromy, hence is crystalline by potentially semistable descent. All local Frobenius images are semisimple, since suitable powers land in the torus. The twists have identical local comparisons by §7.

This verifies the polynomials, semisimplicity, finite bad set, de Rham, crystalline and Hodge–Tate clauses of [BLGGT §5.1, pp. 62–63](https://arxiv.org/pdf/1010.2561#page=62) and its strict compatibility clause away from the coefficient prime. We have included the additional comparison at that prime explicitly. Under any complex embedding, the finite values of $\chi_s$ on a local uniformizer have modulus the square root of its normalized norm. This follows by raising the idèle to a class-group power and using $A+B=1$ and the finite unit characters. Thus after removing the common scalar the local Frobenius eigenvalues have absolute value one in every algebraic representation. This is weight zero, with no claim of integrality of those eigenvalues at $p$.

**An obstruction at 157.** This good prime splits completely in $M$, with square roots $28,71,51,10$ for $-1,17,89,257$ modulo 157. More generally let $p\notin S$ split completely in $M$. The common smooth Frobenius is in $T(L)$. Fix a valuation above $p$ with $v(p)=1$. On the two split lines for each $s$ the valuations are $-A,-B$ in some order. Indeed raise one split prime ideal to a principal power $(\alpha)$ and apply $\chi_f(\alpha)=\alpha^{-A}\bar\alpha^{-B}$ up to finite unit values. At the chosen valuation exactly one of $\alpha,\bar\alpha$ has the full positive valuation. The ratio therefore has valuation $\pm k_s$. On the adjoint roots the valuations are the pairings with a sign translate of $\mu$. The lowest is $-29$, attained exactly once (§10), and the Cartan contributes only units. There is no cancellation at that lowest valuation. In particular
$$
 v_{157}\bigl(\mathrm{tr}\mathrm{Ad}(\mathcal W_{157}(\mathrm{Frob}_{157}))\bigr)=-29
$$
at every place over 157, writing $\mathcal W_p$ here for its Weil part. The trace is evaluated on the smooth parameter, or on a good Frobenius at a coefficient place away from 157. It is not a trace of a raw 157-adic Galois lift at 157. Thus the maps land in $\mathcal D(\mathcal O_{L_\lambda})$ at every $\lambda$, while a demand for all common Frobenius polynomials to be in $\mathcal O_L[X]$ is impossible. Even the adjoint trace fails it. At each good $p$ the polynomial coefficients are integral away from $p$ by the other local models.

## 9. A simultaneous test and comparison with earlier results

Here is a concrete difference between one-element and several-element invariants. For each row choose the first indicated prime unless it equals $\ell$, in which case take the second. Fix once and for all one Frobenius lift at each selected prime, using the same lifts for all twists.

| Weyl mask | first prime | alternative |
|---|---:|---:|
|0|157|373|
|$j$|67|223|
|$a$|73|173|
|$b$|13|137|
|$c$|53|409|

Each one-element class is identical for the 256 maps. Yet **the five-tuples are pairwise nonconjugate**. The split prime gives a common regular torus element by the valuation computation. Its centralizer is $T$ since the valuation vector is regular and no nonidentity Weyl element fixes it. The $j,a$ lifts then restrict a simultaneous conjugator to $T^{\langle j,a\rangle}=P$. Such a conjugator cannot change either remaining value. This separates all $P^2$ assignments using only these five fixed lifts. It does not assign a canonical joint conjugacy class to five primes absent the choice of lifts.

* [Larsen, On the conjugacy of element-conjugate homomorphisms II](https://doi.org/10.1093/qmath/47.1.73), [§§2.8, 3.1](https://citeseerx.ist.psu.edu/document?doi=f959c42641c07f83498c45a2b041e57c53c2e7ae&repid=rep1&type=pdf#page=9), already gives finite-source unacceptability for $E_8$. The $\mathrm{Spin}(9)$ restriction there has a 21-dimensional trivial adjoint summand. The finite centralizer and full-torus connected closure here require a different argument.
* [Weidner, Pseudocharacters of Classical Groups, Corollary 4.6](https://arxiv.org/pdf/1809.03644#page=16) gives a local absolute Galois counterexample to acceptability for even orthogonal groups. Our pairs are conjugate on each full local group. The five-lift test explains why matching all single-variable class functions does not entail matching the multivariable invariants used in the pseudocharacter framework.
* [Chenevier–Gan, Spin(7) Is Unacceptable](https://doi.org/10.1007/s42543-023-00083-3), [§10, especially Proposition 10.2](https://arxiv.org/pdf/2303.15897#page=38), study semisimple acceptability with additional hypotheses for $\mathrm{GSpin}_n$. Their conclusion cannot be transferred to this target. The issue of extensions of a semisimplification in §6 is logically separate. For the distinction between linear and group complete reducibility see [Bate–Martin–Röhrle, §2, Lemma 2.6](https://arxiv.org/pdf/math/0408109#page=6).

These comparisons delimit the claim and do not establish priority. The 256 normalized choices can each be collected into a continuous map to the product of the integral coefficient groups. If one defines compatibility solely by local parameters and Hodge–Tate conjugacy, one may even choose different normalized twists at different coefficient places without changing those data. Thus there is no assertion that the space of families or the product-group fibre itself has cardinality 256. Nor does the calculation identify automorphic multiplicities, even though the local smooth data can be computed using Hecke characters.


## 10. Reproducible checks

The following Python 3 code uses only the standard library. It checks the mask determinants, signs, the eight quadratic subfields used in the construction, the entire root test and the simultaneous Frobenius witnesses. The extension and comparison arguments above are necessary in addition to these finite tests.

~~~python
from itertools import product, permutations
from math import isqrt, prod
I = range(8)
def bit(x,i):
    return (x >> i) & 1
def span(rows):
    L = [0]
    for r in rows:
        L += [m ^ r for m in L]
    return L
def prime(p):
    return p >= 2 and all(p % i for i in range(2,isqrt(p)+1))
B = [255,177,210,116]
G = span(B)
C = span([255,170,204,240])
assert len(set(G)) == 16
assert len({tuple(bit(m,i) for m in B) for i in I}) == 8
for m in G:
    if m in (0,255):
        continue
    D = [[1,i&1,(i>>1)&1,i>>2] for i in I if bit(m,i)]
    assert len(D)==4
    det = sum((-1)**sum(s[i]>s[j] for i in range(4) for j in range(i+1,4))
              for s in permutations(range(4))
              if all(D[i][j] for i,j in enumerate(s)))
    assert abs(det)==1
P = [17,89,257]
assert [prod(p for m,p in zip(B[1:],P) if bit(m,i)) for i in I] == [
    17,89,257,1,388841,4369,22873,1513]
for p in P:
    assert prime(p) and p%8==1
    assert all(pow(q,(p-1)//2,p)==1 for q in P if q!=p)
k = [1,5,5,5,5,7,19,27]
assert all(h%2 for h in k)
vals = k+[-x for x in k]
for m in C:
    if m in (0,255):
        continue
    w = [k[i] for i in I if bit(m,i)]
    assert len(w)==4
    for s in product((-1,1),repeat=4):
        a = sum(x*y for x,y in zip(w,s))
        assert a%2==0
        vals.append(a//2)
assert len(vals)==240 and 0 not in vals and vals.count(1)==8
assert min(vals)==-29 and vals.count(-29)==1
for mask,primes in zip([0]+B,[(157,373),(67,223),(73,173),(13,137),(53,409)]):
    for p in primes:
        assert prime(p) and p not in [2]+P
        g = 0
        for m,q in zip(B,[-1]+P):
            if pow(q,(p-1)//2,p)==p-1:
                g ^= m
        assert g==mask
~~~

**Suggested revision.** Strengthen the theorem to the density-one adjoint trace criterion, replace the reductivity assumption by §6, specify the fixed coefficient field and the correction on local units at $\ell$, and give the integral formula of §4. State strict compatibility and local lattice integrality separately from global coefficient integrality. Keep all conjugacy counts over algebraically closed characteristic-zero coefficient fields.
