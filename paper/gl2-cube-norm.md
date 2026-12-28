# The Frobenius plane in the ternary ordinary cube

Work with split GL₂ over $\mathbf F_2$ and its compatible extensions, integral coefficients $\mathcal O=\mathbf Z_3$ and residue field extended to $k=\overline{\mathbf F}_3$. Use compatible arithmetic transport on all legs, with the same tame marking. Write $\bar{\ }$ for reduction and $\Pi$ for the modular regular projection. The standard minuscule central sheaf is $J$ and $X_n=J^{\star n}$.

**Conclusion.** The proposed plane has a canonical center in the modular affine-flag perverse category before projection. Its integral inverse image in the ordinary cube is canonically Weil-isomorphic to the usual divided cube. Thus $F_4$ and $F_{256}$ agree on the resulting reduced geometric point Hom. This holds with additional untouched standard legs, and also on three untouched legs of the saturated first-monodromy quotient described below. It does not assert a lower bound for general modifications.

## General prime: the symmetric $p$th power

The same argument works for every coefficient prime $p$ with $p$ standard legs and permutations on those legs. For the ordinary coinvariant and invariant objects $B,C$, respectively, the norm and comparison satisfy $\nu f=p!\,\mathrm{id}_C$ and $f\nu=p!\,\mathrm{id}_B$. Here $p!=p\cdot(p-1)!$ with a unit second factor. Integral flatness and compatibility with reduction follow by the same orbit argument below, with words of length $p$. For each $s\ge1$, $\nu^{-1}(p^sC)=p^{s-1}f(C)$, which is Weil-isomorphic to $C$. On the orbit indexed by the number $j$ of letters $v$, the comparison and norm coefficients are $\binom pj$ and $j!(p-j)!$. Thus either description of the modular center gives the span of the two pure powers, and the action on the center is the Frobenius twist of the two-letter translation action. The modified reduction remains the usual divided power. In particular, at $q\equiv1\bmod p$ it cannot give a new distinction on geometric point Hom between $q$ and a compatible extension. The statements are about the canonical norm lattices, not arbitrary iterative choices of centers.

## Integral norm argument at coefficient three

First take $X=X_n$ with $n\ge3$ and permutations on three specified legs. In the integral perverse heart put
\[
 B=X_{\mathfrak S_3},\qquad C=X^{\mathfrak S_3},
 \qquad i:C\hookrightarrow X,\quad o:X\twoheadrightarrow B .
\]
Use the corrected spherical transpositions, which on ordinary total cohomology are the ordinary unsigned word flips. For the odd cohomological parity of the GL₂ standard this means the negative of the raw fusion exchange. The permutations are defined over the split base and commute with simultaneous transport. Here $B$ is the actual cokernel of the relations $\tau_i-1$ and $C$ is the joint kernel. Both are flat, with the ordinary reductions as explained below.

Put $f=oi$. The unnormalized permutation sum descends and corestricts to the norm $\nu:B\to C$, with
\[
 i\nu o=\sum_{\sigma\in\mathfrak S_3}\sigma,\qquad
 f\nu=6\,\mathrm{id}_B,\qquad \nu f=6\,\mathrm{id}_C .
\]
These follow by invariance and cancellation of the epi $o$ or mono $i$. There is no division by $3!$. All arrows are geometric Weil maps. In particular $f$ is monic since $C$ is flat.

Take the actual modular center $K=\ker(\bar\nu:\bar B\to\bar C)$ and its integral inverse image $\Lambda$ in $B$. It is exactly $\nu^{-1}(3C)$. More generally for $s\ge1$,
\[
                  \nu^{-1}(3^s C)=3^{s-1}f(C).
\]
Indeed a map $x$ into $B$ with $\nu x=3^s y$ satisfies $6x=3^s f y$. Cancel 3 using flatness and divide by the unit 2. Conversely $\nu 3^{s-1} f=2\cdot 3^s$. This proof works in the perverse heart by the universal property of inverse image. In particular $f:C\to\Lambda$ is a Weil isomorphism with inverse $\nu/6$ on its indicated domain (equivalently first divide the image by three there, then by two). No inversion of three is made on the ambient object. For each higher norm depth the source is again $C$ with its ordinary arrow. The canonical higher inverse images here are not arbitrary lifts of a chosen modular center.

In the modular projection of the three legs, write $b_j=e^{3-j}v^j$ for the ordinary quotient words and $E_j$ for sums of distinct tensor words with $j$ occurrences of $v$. Then
\[
 f(E_j)=\binom3j b_j,\qquad
 \nu(b_j)=j!(3-j)!\,E_j.
\]
The integral matrices in spherical word coordinates are respectively $\operatorname{diag}(1,3,3,1)$ and $\operatorname{diag}(6,2,2,6)$. Exact projection thus takes $K$ to $\langle e^3,v^3\rangle$. For the entire algebraic translation action, $v^3\mapsto v^3+t^3e^3$, so this is genuinely the Frobenius-twisted plane. In fact $K=\operatorname{im}\bar f$ in the modular heart, since $\Lambda=f(C)$ contains $3B$ and its image in $\bar B$ is $K$. The modified reduction is $\bar C$, not the plane alone. Its map to $\bar B$ has a kernel even though $f$ was integrally monic.

## Why this is a geometric cokernel

Use [Achar–Riche, Central sheaves on affine flag varieties](https://lmbp.uca.fr/~riche/central.pdf), Lemma 1.3.2, Proposition 1.3.4, §§1.3.3–4, Theorems 3.4.1 and 3.5.1, §§5.3.1 and 9.5. On the spherical side one iterates convolution with the standard shifted minuscule object with flat stalks. Exact faithful total cohomology identifies the corrected action with word permutations. Differences of words within each orbit generate a saturated submodule, and the simultaneous invariant line in each orbit is generated by its orbit sum. The cokernel of the stacked difference map is also free: the joint kernel has the same dimension after reduction, one per orbit. Thus the ordinary coinvariants, the invariants and the images involved have the flatness needed to commute with reduction. This is detected by exact faithful total cohomology. Exact central specialization carries these kernels and cokernels to the corresponding ones on the flag side by its tensorator. Derived reduction on flat objects is the cone of multiplication by three. The corrected comparisons use simultaneous transport on the split diagram, as in the [split Weil calculation](https://github.com/jawest/langlands-atg/blob/main/paper/split-gln-weil-thresholds.md). Only the reduced regular projection uses [BRR](https://arxiv.org/pdf/2005.05583v2), Proposition 5.2, Theorem 5.4, Corollary 9.3 and Proposition 9.4. The GL₂ lattice quotients are free and coefficient prime three meets the type A bound.

## Placing the center on the previous nonpoint quotient

For $n\ge4$ let $T=N_1=m_1-1$ on $X=X_n$ and $Y=X/(\operatorname{im}T)^{\rm sat}$. Use legs 2–4 for $\mathfrak S_3$. The first-letter endomorphism commutes with these permutations and has $T^2=0$ by the node calculation for the split standard. Its image saturates inside its kernel since $X$ is flat. Thus for $\pi:X\to Y$, the factorization $T=\tilde T\pi$ satisfies $\pi T=0$. After reduction and projection, image and kernel of the first-letter nilpotent coincide, so $\Pi\bar Y=(W/L)\otimes W^{\otimes(n-1)}$ with $L=ke$.

Use $B_Y$ equal to the actual quotient by the **saturation** of the permutation relations in $Y$ and $C_Y=Y^{\mathfrak S_3}$. Here we do not presume flatness of the unsaturated coinvariants of $Y$. The norm descends because $C_Y$ is flat, and the same identities hold. To see what the projected reductions are:

* The induced epimorphism $B_X\to B_Y$ kills the image of the induced $T$ on $B_X$, and $T$ there factors back through $B_Y$ by $\tilde T$. Hence after reduction and projection its kernel is between image and kernel of the first-letter $N$ on the projected $B_X$. These coincide because the symmetrized legs are disjoint from leg one. This identifies the projected $B_Y$ with the ordinary cube on legs 2–4 and first factor $W/L$.
* $C_Y$ injects after reduction into $\bar Y$ since $Y/C_Y$ embeds in a sum of flat copies of $Y$. After projection it lies in the invariants of the three legs. The composite from $C_X$ through $C_Y$ onto this invariant space is surjective since projection on the first letter leaves the divided cube untouched. This gives the projected $C_Y$ and its induced arrow. The word formulas for the two maps follow by inclusion and quotient.

Consequently the same center and negative result apply on $Y$ with this explicit saturated convention.

## Arithmetic scope

At $4$ the ordinary standard matrix in a common tensor identification commutes with $1+N$ since $4\equiv1\bmod3$. It is an element $c$ of the regular centralizer. Its action cancels on equivariant Hom of ordinary induced objects: one divides all transport matrices by the respective functorial actions $\rho(c)$, not by conjugating the matrices to identity. Thus the relative $F_4$ is identity on projected point Hom of the modified cube and $F_{256}=F_4^4$ agrees. The same conclusion holds before projection on Hom from a length-zero simple, since exact projection preserves that simple and detects nonzero maps from it. The norm construction is already stable at $2$.

If the inverse image is instead taken directly in $X$ or $Y$ via the ordinary cokernel, the single modular step still cannot distinguish the pair. For a flat ordinary ambient object $A$ and a stable modular center $D\subset\bar A$, the reduced inverse image fits in $0\to\bar A/D\to\bar\Lambda\to D\to0$ by multiplication by three. In the same normalization $F_4-1$ has square zero after projection and hence $F_4^4=F_4$. This last statement does not identify a deeper arbitrary pullback lattice with $C$.

Run **python3 gl2-cube-norm.py** for the exact permutation sum, the polynomial coefficients of translation, depths one through six and the three slopes. The integral inverse-image identity and the geometric comparisons are proved above.

## Any subgroup of leg permutations, at every depth

Let $H$ be a subgroup of the corrected permutations of $n$ standard legs, not necessarily the full symmetric group. For $K\le H$, use the ordinary invariants $C_K=X_n^K$ and use $B_H=(X_n)_H$ for coinvariants. Set $\Lambda_s=\nu_H^{-1}(p^s C_H)\subset B_H$, with $\nu_H$ the unnormalized norm. These are actual integral objects and maps. Indeed start on the spherical side; its exact faithful tensor cohomology computes invariant and coinvariant orbit bases on tensor words. Coinvariants are free on the orbits, and invariants commute with reduction since their orbit sums do. Exact central specialization carries these kernels and cokernels to the affine-flag category, together with the indicated split Weil arrows.

**At $q\equiv1\bmod p$, the normalized Weil operator of every projected $\bar\Lambda_s$ is identity**, even at intermediate depths $0<s<v_p(|H|)$. To prove this for the modified object itself, for every subgroup $K\le H$ use the geometric map
\[
 p^{\max(0,s-v_p(|K|))}\,o_H i_K:C_K\longrightarrow B_H,
\]
where $i_K$ is inclusion and $o_H$ the ordinary quotient. Its norm is divisible by $p^s$: the unnormalized norm on $K$-fixed input is $|K|$ times the sum over cosets. The coset sum has image in $C_H$, as can be seen before the scalar multiplication. So the map factors through $\Lambda_s$.

These maps are jointly epic on the spherical lattice. In the spherical word basis, the norm sends the quotient word of an $H$-orbit to its orbit sum multiplied by the size of its stabilizer. For each representative $w$, take $K=H_w$; the $K$-invariant word $w$ maps to precisely the corresponding generator $p^{\max(0,s-v_p(|H_w|))}[w]$ of $\Lambda_s$. Faithfulness and exactness prove epimorphy on the spherical side. Exact specialization, right exact reduction, and exact modular regular projection preserve it. The projected sources $C_K$ have ordinary transport, by the simultaneous tensor comparison and compatibility of their integral invariant kernels with reduction. Dividing by the functorial action of the common split GL₂ centralizer element gives the identity on each source. Equivariance and the epimorphism force identity on the projected modified object. This argument does not require surjectivity after taking point Hom. The resulting conclusion before projection on maps from the point uses preservation of the point simple.

For example, at $p=3$ let $H$ be generated by independent 3-cycles on two triples of legs. A binary word with both triples constant has stabilizer order 9; one with just one constant triple has stabilizer order 3; all others have trivial stabilizer. At depth $s=1$ the last orbits alone require a factor of 3. Their differing integral depths still produce no new Frobenius distinction. The replay checks the three stabilizer classes and their generators. The subgroup argument is for norm lattices on standard tensor powers; it does not assert the same statement for arbitrary inverse images or for arbitrary quotients taken before the norm.

## A disjoint first-leg saturation commutes with the norm construction

Let $A$ be the spherical tensor object for the legs on which $H$ acts, and write $B,C,L_s$ for its coinvariants, invariants and spherical norm lattice. Let $J$ be the disjoint first standard central leg, $N=m_J-1$, $S=(\operatorname{im}N)^{\rm sat}$, and $Q=J/S$. Then forming the norm lattice after the first-leg saturation quotient, or taking the saturated first-leg quotient after forming the norm lattice, gives the same **integral** Weil object
\[
                        Q\star Z(L_s).
\]
Use saturated coinvariants on the quotient side; in this disjoint case they are already flat and saturation does not change them.

Here is the coefficient-exactness detail. Over the coefficient DVR, an external product of two perverse objects is perverse whenever one of them is flat in the perverse heart. For the lower perverse bound on a product stratum, the lowest possible costalk cohomology of a flat factor is torsion-free: its multiplication-by-$p$ cone is perverse, so the potentially lower degree in the cone is zero. The derived tensor-product spectral sequence over a DVR then has no Tor term below the sum of the two lower bounds. For the upper bound use the stalk tensor product, which cannot raise degrees. Hence the assertion follows from the stalk and costalk bounds for a stratification. In particular convolution $D\star Z(E)$ is perverse and exact in either variable when the other variable is perverse-flat, by the nearby-cycles description and [Achar–Riche, Proposition 3.2.1 and Corollary 3.2.5](https://riche.perso.math.cnrs.fr/central.pdf). Exactness follows by applying the derived bifunctor to short exact sequences with perverse outputs. Every arrow here is natural under the common split Weil transport.

First fix the flat object $Q$: exactness in the spherical variable commutes with the finite invariant and coinvariant constructions and with the kernel of $B\to C/p^s C$. Thus the norm lattice after the quotient is $Q\star Z(L_s)$; its ordinary coinvariant object is flat since $B$ is flat and the functor preserves the monomorphism $p:B\to B$. Next fix the flat spherical lattice $L_s$: exactness in the flag variable carries the image of $N$ and the subobject $S$ to their convolution images. The quotient by the latter is $Q\star Z(L_s)$ and is flat, by preservation of $p:Q\to Q$. Meanwhile $S/\operatorname{im}N$ is $p$-power torsion, and remains so after convolution. Hence the convolved subobject is precisely the saturation, proving the other description. No integral regular projection is used.

After modular reduction and regular projection this is the quotient of the lifted norm object by the image of the first-letter nilpotent $N\otimes1$. Indeed that image equals its kernel, and the projected saturation is sandwiched between them. The all-depth theorem therefore implies identity normalized Weil transport on the quotient at $q\equiv1\bmod p$, as before. The replay checks the projected rank and the orbit lattice exponents for the two disjoint cycles; the integral comparison is the geometric argument above.
