# Compact frame multiplicity and the limits of the orthogonal transfer

**Review draft.** The new compact multiplicity argument in §4 requires independent review. The numerical agreement with the Galois calculation is not a proof of packet multiplicities and carries no assertion of exceptional automorphy.

## Verdict

This is a referee report and extension of [FIELD-CUT-ENDOSCOPY](https://github.com/jawest/langlands-atg/blob/16a51b45590f446ee17ab838bbc31af3b18ee852/research/reductive-reciprocity/FIELD-CUT-ENDOSCOPY.md). The common determinant, the mixed angular weights and the full spherical character survive. The descent through the split central torus works, although the **other** map, a finite central isogeny, is generally not onto on points. Its image is the key to a stronger answer.

**Compact frame theorem.** Over any totally real field of even degree, use the code, locally cyclic multiquadratic field and regular monomial inputs specified below. On the inner form of $SL_2^8/C$ compact at infinity and split at all finite places, choose at each finite place **any** irreducible constituent of the corrected local restriction of the eight GL representations, spherical almost everywhere. At infinity take the compact highest weights in §1. Every such restricted tensor occurs discretely and cuspidally with multiplicity
$$
                               \boxed{256}.
$$
This counts copies of one representation. The collection of possible local choices is a separate matter. The proof does not multiply the number of geometric classes by a putative packet coefficient. It uses a Fourier calculation on a compact quotient of reduced norm classes, global Jacquet–Langlands, and the adjoint twist theorem for $GL_2$.

The standard split $SO_{16}$ cusp also survives, with the precision discussed in §7. No multiplicity or existence result on $HSpin_{16}$ or $E_8$ follows. No December statement or conjectural GL reciprocity is used.

## 1. Data and the mixed determinant

Use bit positions 0 through 7. Write
$$
 C=\langle255,170,204,240\rangle,\quad
 D=\langle j=255,a=177,b=210,c=116\rangle,\quad
 P=\mathbf F_2^8/C .
$$
The first code is doubly even and self-dual. Both codes have dimension four. Every $d\in D-\{0,j\}$ has weight four, and projection of $C$ onto its support is bijective. No code plane lies in that support or its complement. The eight coordinate functions $d\mapsto d_i$ are distinct and nonzero. See §8 for verification.

Let $F$ be totally real of even degree. Choose the rational primes of [the draft §2](https://github.com/jawest/langlands-atg/blob/16a51b45590f446ee17ab838bbc31af3b18ee852/research/reductive-reciprocity/FIELD-CUT-ENDOSCOPY.md#L34-L67), avoiding every prime ramified in $F$. Thus $q\equiv7\bmod8$ and successive $p_r\equiv1\bmod 8q\prod_{s<r}p_s$. The extension
$$
             B=F(\sqrt{-q},\sqrt{p_1},\sqrt{p_2},\sqrt{p_3})
$$
has group $D$ with the indicated four generators. Valuation at the chosen primes proves independence even after base change. At 2 all four numbers are squares. At a ramified prime every other radicand is a square by reciprocity. All other finite images are cyclic by unramifiedness, and complex conjugation has mask $j$. Hence **every** local image has order at most two. Write $E_i/F,\epsilon_i$ for the CM quadratic field and quadratic character of coordinate $i$.

For arbitrary positive integers $m_v$ at the real places set $k=(1,5,5,5,5,7,19,27)$ and $l_{iv}=m_vk_i$. Choose a quadratic or trivial idèle class character $\mu$ with $\mu_v(-1)=(-1)^{m_v+1}$, using a radicand of prescribed signs. There are unitary Hecke characters
$$
    \theta_i|_{\mathbf A_F^\times}=\mu\epsilon_i,\qquad
    \theta_{i,v}(z)=(z/|z|)^{l_{iv}} .
$$
Indeed the image of the base idèle class group in the CM class group is embedded and closed by the norm-one compact subgroup and the square on the positive norm direction. Its intersection with the infinite phase torus is exactly the independent real signs: a principal correcting element with all finite components in the base is fixed by conjugation. The prescriptions agree there since $k_i$ is odd. The product of the closed subgroup and the compact torus is closed, with the quotient topology from their product. Extend the resulting character by Pontryagin duality. The real radii already have trivial character. This proves existence with arbitrary finite conductor allowed, without asserting finite unramifiedness.

Put $R_i=\mathrm{Ind}_{W_{E_i}}^{W_F}\theta_i$. The transfer determinant is $\epsilon_i\theta_i|_{\mathbf A_F^\times}=\mu$. Nonzero opposite exponents imply irreducibility. On the group of eight matrices of common determinant divide all eight by **one** square root. This is an algebraic map to $SL_2^8/\langle j\rangle$ by descent from $\mathbf G_m\times SL_2^8$. The real determinant check is $\det I_l(j_{\mathbf R})=(-1)^{l+1}$ for the two-dimensional induction. An $SL_2$ representative of a reflection squares to $-I$, so separate determinant-one lifts with even angular exponent would be wrong. The common quotient removes precisely the simultaneous sign.

For the earlier crossed-character variant the matrix $\sqrt{-1}\left(\begin{smallmatrix}0&1\\-1&0\end{smallmatrix}\right)$ has order two and determinant $-1$, commutes with the order-four determinant-one representative, and the resulting diagonal action is inversion exactly on swapped axes. Thus that formula too is multiplicative. The proofs below require common central character, the specified distinct flips, nonzero opposite angular exponents and algebraicity of the paired tensors. They apply as well to that variant when these conditions hold.

For a root frame with $(e_i,e_j)=2\delta_{ij}$ the cocharacter lattice of the split frame is $\Lambda=\mathbf Z^8+C/2$, its dual again $\Lambda$. In particular the dual frame is $SL_2^8/C$. The vector $\sum k_i e_i/2$ pairs integrally with the lattice, misses every root hyperplane and has eight positive root values one. Each such root must be simple, so the vector is $\rho$ in its chamber. The infinitesimal orbit is $m_v\rho$. The compact axis weights are $l_{iv}-1$. Their parity word is zero or $j$, hence trivial on $C$. Nonconstant $m_v$ exclude restriction from $\mathbf Q$ by the different norms of the labeled cocharacters. This last exclusion is not claimed for a constant tuple.

## 2. The two maps and the actual image on points

Let $A$ be the quaternion algebra ramified precisely at all real places, which exists by even degree. Set
$$
 J=(A^\times)^8,\quad Z=\mathbf G_m^8,\quad H=SL_1(A)^8/C,\quad
 \widetilde H=(SL_1(A)^8\times\mathbf G_m^8)/C.
$$
The diagonal $C$ acts by paired signs. Write $p(s,t)=[s]$, $r(s,t)=(t_i s_i)$, $\kappa(s,t)=\prod t_i$. These are algebraic, the last because the code is even. The projection $p$ has split kernel $Z$, hence is onto on $F$, local and adelic points by Hilbert 90 and the integral statement at almost every place. In contrast the image of $r$ is the subgroup $K$ given by
$$
  (\mathrm{Nrd}g_i)_i\bmod\text{squares}
                  \ \in C\otimes (L^\times/L^{\times2})             \tag{2.1}
$$
over a field $L$, with the same condition on idèles. To see this, choose square roots $t_i$ of the norms. Their Galois signs must lie in $C$, exactly the condition for $(g_i/t_i,t_i)$ to descend. Equivalently every product over a word of $C^\perp$ must be a square. The integral lifts at almost all places follow by taking roots of units in the unramified closure away from two. At a real place all norms are positive, so $K_v=J_v$. In particular the compact real group has no extra components here. Write $K$ without a subscript for the adelic image and $K_F=J(F)\cap K$. Local-global injectivity for square classes applied to the products gives $K_F=r(\widetilde H(F))$. We have $Z(\mathbf A)\subset K$.

Let $\Omega(z)=\prod_i\mu(z_i)$. A function on $K_F\backslash K$ transforming by $\Omega$ under $Z(\mathbf A)$ gives
$$
                      f_H(p(h))=\mu(\kappa(h))^{-1}f(r(h)).         \tag{2.2}
$$
The torus action cancels, and rational lifts give rational invariance. This identifies that space with the $\Omega|_{\mu_2^8/C}$ central-character subspace on $H$. For the inverse, two lifts through $r$ differ by a sign tuple $(s,t)=(\delta,\delta)$ modulo $C$, so multiplying by $\mu(\kappa)$ cancels precisely the stated central action. These identifications preserve multiplicities, using quotient Haar measures. Equivalently the underlying spaces modulo the center are both $K_F Z(\mathbf A)\backslash K$. The action is transported by pullback and a fixed character. We write $\sigma^\natural$ for a $K$-representation transported to $H(\mathbf A)$ by (2.2).

The central character qualification is essential. Simply declaring that a form on $J$ descends through its finite isogeny would miss both the norm obstruction and the central adjustment.

## 3. Local constituents and the entire spherical character

[Jacquet–Langlands, Proposition 12.1, p. 197](https://publications.ias.edu/sites/default/files/Automorphic-forms-on-GL2.pdf#page=203) gives cusps $\pi_i$ with the local Weil inductions at every place. Their real components are discrete series, including angular exponent one. [Badulescu–Renard, Theorem 18.1(a),(b), p. 44](https://imag.umontpellier.fr/~ioan-badulescu/Files/br_jl.pdf#page=44) gives the corresponding $A^\times$-representations, unchanged at finite places, their uniqueness and multiplicity one. Denote their product on $J$ by $\Pi$.

At a finite $v$ define
$$
 X_v=\{\xi\in (J_v/K_v)^\wedge:\Pi_v\otimes\xi\simeq\Pi_v\}.
$$
In norm coordinates this means eight quadratic local characters, valued jointly in $C$ on a common argument, each stabilizing its own local GL factor. The restriction to $K_v$ is multiplicity free, with $|X_v|$ constituents. Indeed the quotient is finite abelian by (2.1), including at dyadic places. Conjugation decomposes the bounded commutant of $K_v$ into the twisting intertwiner lines by character projection and Schur. Normalize each self-intertwiner to preserve the unique product Whittaker functional. This is possible on smooth vectors since norm characters are trivial on the unipotent. The normalized intertwiners multiply by uniqueness, so the commutant is the commutative group algebra of $X_v$. This proves the claim, and the characters of $X_v$ label the constituents after fixing Whittaker data. We use the usual local uniqueness for $GL_2$ (Jacquet–Langlands, Ch. I, §§2–3). At infinity no Clifford-theory assertion for a division algebra is needed because $K_v=J_v$.

At a good finite place let $L_v=K_v\cap GL_2(\mathcal O_v)^8$. It is the integral image of $\widetilde H$ away from two. The unitary unramified principal series model has a one-dimensional $L_v$-fixed subspace: $L_v$ contains $SL_2(\mathcal O_v)^8$, transitive on the product of the integral flag spaces. In particular *exactly one* constituent is spherical. The restricted principal series model is detected on $K_v$ since $J_v=\mathrm{Borel}(J_v)K_v$ by determinant adjustment. The root groups and moduli are unchanged. Pulling back the inducing character and applying (2.2) therefore computes the actual spherical line on $H$.

With Satake numbers $A_i,B_i$ satisfying $A_iB_i=u=\mu_v(\varpi)$, evaluation on the generating cocharacters gives
$$
        e_i\longmapsto A_i/B_i,\qquad
        \tfrac12\sum_{i\in w}e_i\longmapsto
                 u^{-|w|/2}\prod_{i\in w}A_i,\quad w\in C.        \tag{3.1}
$$
Lift the second cocharacter with simultaneous torus half-exponents on the word. It acts on the GL coordinates as $(1,0)$ there; the exponent of $\kappa$ is $|w|/2$. Thus the class is exactly the common-determinant projection. The twist factor happens to be one on these generators for quadratic $\mu$, but is indispensable in (2.2). A single sign change outside $C$ preserves all ratios and reverses a half-word value. Only a test on the whole lattice sees the difference. At ramified places the corrected local restriction itself, with the above constituent labels, is our intrinsic representation-theoretic prescription. No unproved packet bijection for central quotients is assumed.

The same nonzero pullback and spherical calculation apply to $A=M_2(F)$. Choose a pure product section nonzero at the identity by translation at finitely many places. A proper rational parabolic has a full upper unipotent in at least one factor. Its constant term vanishes because the isogeny identifies these radicals and the determinant correction is trivial there. Smoothness, moderate growth and finiteness under the real compact and infinitesimal center follow by pullback of the product, with only central directions removed. This proves split cuspidal existence. The compact proof below uses compactness in a further essential way.

## 4. The restriction calculation on the compact form

The following argument explains why running the same pullback construction many times is not by itself a multiplicity proof.

Write $J_\mathbf A=J(\mathbf A_F)$, $Z_\mathbf A=Z(\mathbf A_F)$, and put
$$
       X=J(F)Z_\mathbf A\backslash J_\mathbf A,\quad
       X_0=K_F Z_\mathbf A\backslash K,\quad
       Y=J_\mathbf A/(J(F)K).
$$
Here $K$ is closed and normal, and the last subgroup is normal since the norm quotient is abelian. The space $X$ is compact by anisotropy modulo center. The natural injection $X_0\to X$ is a closed embedding because $X_0$ is a quotient of the compact automorphic space of $H$ by §2. Hence $J(F)K$ is closed, $Y$ is compact abelian and $X_0$ is the fiber at one. The degree of this quotient need not be finite.

The characters of $Y$ are exactly the eight-tuples of quadratic Hecke characters $\xi_i$ such that the joint value on each common argument is in $C$. Indeed local norms give all finite units and uniformizers and all positive archimedean scalars. The Hasse–Schilling norm theorem gives the totally positive elements as rational norms (for this quaternion algebra one can apply Hasse–Minkowski to its norm form minus the proposed value times a square, using anisotropy of the norm form). Every idèle becomes positive at infinity after multiplication by a rational element, by weak approximation. Thus characters of positive idèles trivial on positive rational elements extend uniquely to idèle class characters. Triviality on central squares makes them quadratic. Condition (2.1) says the tuple annihilates $C$ on norms, giving $C^\perp=C$ on values.

For smooth, archimedean finite automorphic vectors $f,g$ of central character $\Omega$ one has, with probability quotient measures,
$$
 \langle f|_K,g|_K\rangle_{X_0}
       =\sum_{\xi\in\widehat Y}\langle f,\xi g\rangle_X .           \tag{4.1}
$$
In fact $f\bar g$ descends to $X$. Average on the fibers of $X\to Y$ by translating the measure of $X_0$ on the right. Conjugation by a rational element preserves the normalized fiber measure since it preserves $K_F$ and $K$. The integral of these measures is the normalized invariant measure of $X$. The fiber average is locally constant on $Y$: the vectors have a common open finite stabilizer and $J_\infty\subset K$. Fourier inversion at one now gives (4.1) with a **finite** sum for each pair. This avoids evaluation of arbitrary $L^2$ classes on a set of measure zero.

There is no missing part of the central-character spectrum on $X_0$ in this procedure. For example, divide the center first only by $Z(F)$ and a positive archimedean section of the eight idèle norms. The resulting automorphic space is compact (the remaining norm-one center is compact modulo rational elements). The fiber is closed, so continuous functions extend, and averaging under the remaining compact center projects extensions to the required central character. Here $\Omega$ is trivial on the positive section. Uniformly approximate by smooth vectors fixed by a finite open compact and finite under the real compact group modulo positive scalars. Such spaces at fixed level and real types are finite dimensional by the finite class set for the definite quaternion algebra and Peter–Weyl. Thus restrictions of the algebraic direct sum of automorphic representations are dense on $X_0$.

It follows that two ambient representations in different $\widehat Y$-orbits have orthogonal restricted images. Twists in the same orbit give the identical restricted image by multiplication of functions. For a multiplicity-one ambient representation with **no** nonidentity self-twist in $\widehat Y$, restriction is an isometry on its smooth vectors by (4.1), hence extends to an isometric embedding of its whole restriction. These assertions require automorphic twists, not arbitrary independent local twists.

### 4.1. Vanishing of the ambient automorphic stabilizer

On $W_B$ the eight ordered axis ratios $\lambda_i$ of $R_i$ have infinite order, and transform by the eight distinct signs of $D$. They are multiplicatively independent even modulo finite characters. A rational relation space is $D$-stable and splits by the eight character projectors; no coordinate can lie in it because its infinity type is nonzero. In particular the two inducing characters on $W_{E_i}$ have quotient of infinite order.

The only global self-twists of $\pi_i$ are $1,\epsilon_i$. One elementary proof compares the inductions after quadratic base change to $E_i$. The two GL lines are exchanged or fixed. Exchange by a quadratic twist would make their quotient quadratic, impossible. Fixing both gives precisely the characters trivial after base change. The same statement holds on $A^\times$ by Jacquet–Langlands and strong multiplicity one. Consequently a self-twist of the product has value word $s\cap d$ on $d\in D$, for a fixed mask $s$. To belong to $\widehat Y$ this must lie in $C$ for every $d$. For noncentral $d$ of weight four no nonzero word of $C$ is supported there. Those masks cover all coordinates. Thus $s=0$. This proof works unchanged for every quadratic twist of the ambient product.

### 4.2. Counting the ambient orbits

Let $\mathcal T$ be the restricted tensor choices from §3. In the Hilbert restriction of $\Pi$ to $K$, every member occurs once. To see this, use the orthogonal local decompositions at a finite set of places and the distinguished spherical vectors elsewhere. Their union is dense, the distinguished vectors each lie in just one constituent, and distinct local choices give inequivalent restricted tensors. The same argument works for the twists below.

For each linear map
$$
                             L:D\longrightarrow P
$$
choose a linear lift to $\mathbf F_2^8$ and use its eight sign characters as Hecke twists of the factors via $B/F$. Changing the lift is an automorphic $Y$-twist. **Every one of these products restricts to the same set $\mathcal T$.** Locally the mask image is either zero or generated by $d\ne0$. The projection of the space of masks supported in $d$ onto $P$ is onto. This is clear for $j$, and for a four-word follows from absence of a code plane there. Choose a representative of $L(d)$ supported in $d$. On that decomposition group the resulting twist is a product of local self-twists $\epsilon_{i,v}$. The discarded part is $C$-valued and kills $K_v$. This works on the entire local group, not just one Frobenius. Local equivalences preserve the unique spherical line almost everywhere.

Two such products are in the same automorphic $\widehat Y$-orbit exactly when the maps differ by
$$
            L_s(d)=[s\cap d],\qquad s\in\mathbf F_2^8.
$$
Necessity uses the global self-twist calculation and sufficiency follows by twisting. The map $s\mapsto L_s$ is injective by §4.1. Thus there are $2^{16-8}=256$ orthogonal restricted images, each containing every member once. This proves the lower bound with actual automorphic copies.

### 4.3. Why these are all the copies

Suppose an ambient representation $\Pi'$ of this central character contributes a fixed $\sigma\in\mathcal T$. By density and orthogonal projection it suffices to analyze ambient irreducible summands with nonzero $K$-intertwining to $\sigma$. At each finite place two product representations sharing a $K_v$-constituent differ by a character of $J_v/K_v$. Indeed a nonzero intertwiner can be projected to a nonzero character component under the finite quotient, just as in §3. At infinity the representations coincide. No factor of $\Pi'$ can be a norm character, since a twist of $\pi_{i,v}$ is infinite dimensional at a split finite place. Equivalently Jacquet–Langlands cannot give a residual GL representation, whose split finite components would be characters.

The corresponding GL cusps have equal adjoint parameters at almost all places axis by axis. By [Ramakrishnan, *Modularity of the Rankin–Selberg L-series, and multiplicity one for SL(2)*, Theorem 4.1.2](https://arxiv.org/pdf/math/0007203#page=46) each is a global twist. Equality of the eight central characters makes each twist quadratic. Transfer back by uniqueness. Let $\chi$ be the joint eight-bit Galois character given by these twists.

We claim that $[\chi]$ vanishes on $\Gamma_B$. Otherwise fix an element over $B$ with nonzero image in $P$. Inside its coset modulo the kernel of the finite characters and $\Gamma_B$ choose an element with all eight axis ratios different from $-1$. More explicitly, the ratios are algebraic Hecke characters on $B$ (their angular exponents are even), so take ordinary $\ell$-adic avatars. Their joint image on every finite-index subgroup of $\Gamma_B$ is Zariski dense in the eight-torus by the independence in §4.1. The nonvanishing conditions are open in the $\ell$-adic topology. Take the union of conjugates and apply Chebotarev outside the bad places. This gives a good prime split completely in $B$, with the specified nonzero class and with no trace-zero GL pair. At that prime every local quadratic self-twist is trivial: a ramified twist destroys unramifiedness and the unramified negative twist preserves a pair only if its ratio is $-1$. The local intertwining just proved therefore forces the twisting word into $C$, a contradiction.

Hence $[\chi]$ factors through $D$. Subtracting a lift as in §4.2 leaves a $C$-valued global character and thus a $Y$-twist. This exhausts the ambient orbits. Formula (4.1), density, multiplicity one upstairs and the local multiplicity-free calculation give precisely 256 copies of $\sigma^\natural$ on $H$. An additional central-character subspace cannot contribute to the same $H$-representation, since the center itself acts by the specified character.

This argument separates three numbers: one spherical constituent at a good place, one copy per ambient orbit, and 256 ambient orbits. It would break for a code with global stabilizers or with a noncyclic local mask image on which arbitrary $L$ could not be corrected by local self-twists.

## 5. Arithmetic assembly and a second count

Use a consistent reciprocity normalization on both sides. Individual mixed-parity $R_i$ need not have algebraic avatars in the required normalization. Instead take
$$
 S_i=R_0\otimes R_i\otimes\mu^{-1}\quad(1\le i\le7),
 \qquad A_i'=\mathrm{Ad}^0 R_i\quad(0\le i\le7).
$$
Each $S_i$ is an induction of a line from $E_0E_i$, by transitivity on the four tensor lines. Each triple is $\epsilon_i$ plus the induction of the ordered ratio on $E_i$. All these inducing lines are algebraic. At every embedding the exponents of the four lines are $\pm l_{0v}\pm l_{iv}$, even **at that embedding**, and the ratios have exponents $\pm2l_{iv}$. An even angular exponent gives an integral power of $z/\bar z$. The fields are CM. The line characters have values on finite idèles in a number field by the principal idèle relation and finitely many ray class representatives.

Take geometric avatars and induce, using [Johansson, Theorem 9 and Corollary 10](https://arxiv.org/pdf/1307.6478#page=7) and [Taylor–Yoshida, §1, pp. 8–9](https://virtualmath1.stanford.edu/~rltaylor/monod2.pdf#page=8) for rank one. Over $\Gamma_B$ the labelled characters agree by norm compatibility. Their ratios remain independent modulo torsion by §4.1 or the same argument on labelled Hodge–Tate weights. This puts a full eight-torus in the connected closure. In detail, all the characters are obtained from the eight axes up to taking squares, and the axes have rank eight. Each four-space is irreducible by the distinct torus lines and transitivity. All the modules under consideration are semisimple by finite-index restriction to sums of characters.

Here is a check that the resulting matrices really fit together.

* Self-duality, determinant one and $\wedge^2 S_i=A_0'\oplus A_i'$ pass from the Weil matrices by good traces and Chebotarev. Neither triple has an invariant. The invariant pairing on $S_i$ must therefore be symmetric.
* In $\mathfrak{so}_4$ the two simple ideals each have one opposite pair of nonzero weights of the rank-two projected torus. Their bracket lines transform by the corresponding flip, since the normalizer acts on the rank-one Cartan by that sign. Thus the two triples are intrinsically distinguished by the labelled characters. Orient the space with the common axis first. Identify the common triples by orthogonal intertwiners, scaling the forms on their inequivalent line and plane constituents and correcting determinant by a scalar sign. The required conjugations in $SO_3^2$ lift to $SO_4$ over algebraically closed coefficients.
* Seven $SO_4$'s fibered over that first $PGL_2$ give $SL_2^8/\langle j\rangle$. Indeed choosing the first $SL_2$ lift determines all the others, with simultaneous negation the sole ambiguity. This is an algebraic inverse modulo $j$, hence preserves continuity. On $\Gamma_B$ match the ordered axes by the ratio characters. The four tensor characters have four **different squares**, the signed products of the two ratios. Matching their actual multiset therefore also matches every sign in the labelled list.

Projection gives the dual-frame and exceptional maps. The construction needs only finite coefficient extensions at each coefficient place. It is de Rham by finite restriction and descent and unramified away from the coefficient characteristic and a fixed finite set.

At a finite place away from that characteristic the comparison in the dual frame holds on the **whole Weil group** with zero monodromy. Indeed the match over $W_B$ follows from the labelled line comparison, including inertia. The difference is now a torus cocycle factoring through the local mask group. For its generator $d$, conjugation can remove precisely $(1-d)T$, where $T$ is the frame torus. This image is the annihilator of $\Lambda^d$ by torus duality. For $d=j$ there are no fixed characters. For a four-word the invariant lattice is generated by the unflipped axes, since its complement contains no plane. On each such axis compare the normalizer action on the ordered root line in the corresponding triple, namely the ratio character over $E_i$. Its ordering was fixed globally over $B$, even when two local characters coincide. The ratios match by rank-one comparison, so the difference is removable by one conjugation. Finite inertia follows from the induced lines. At places above the coefficient prime the asserted data here are de Rhamness, labelled weights and the induced rank-one descriptions of the seven four-spaces and eight triples. We do not infer a general intrinsic local correspondence for $H$ from linear comparison.

For comparison with §4, identify $P=(\tfrac12\mathbf Z^8)/\Lambda\subset T[2]$. For each four-word $d$ the map $1-d$ on $T[2]=(\tfrac12\Lambda)/\Lambda$ has image and kernel $P$, by projection of $C$ onto the support and absence of a supported word. Normalize a torus cocycle at inversion $j$ to one by divisibility. Commutation forces the other values into $T[2]$, and the square relations force them into $P$. These values are arbitrary on $a,b,c$, since signs fix $P$. Remaining conjugation by $T[2]$ kills the value at $a$, with kernel $P$ acting trivially. Thus $16^2=256$ classes remain, all locally trivial. Their torus conjugators on local Galois groups also work above the coefficient prime. Equivalently every class comes from a map $D\to P$, and each $L_s$ of §4 is a coboundary by conjugating with a quarter-axis sum on $s$. The orders show these are the whole kernel.

Even in $E_8$ these are distinct and exhaustive for continuous maps with equal good adjoint traces at a fixed coefficient place. Here are details of a potential semisimplification issue. Filter the competing adjoint space by a composition series. Its algebraic image closure maps onto the graded image closure with unipotent kernel. The latter is conjugate linearly to the reference by Chebotarev and Brauer–Nesbitt. Its identity component is the full torus. The source identity component is solvable and a maximal torus maps isomorphically onto that torus, since the kernel is unipotent. Lift inversion and adjust by the identity component to normalize the maximal torus. Any root space of the kernel Lie algebra would then bring its opposite and their nonzero toral bracket. A zero-weight vector is impossible too, since the torus is maximal in $E_8$ and the kernel unipotent. Thus the kernel vanishes in characteristic zero. The torus identification preserves the adjoint weights, hence is Weyl after matching maximal tori, since the diagram group is trivial. After alignment there is pointwise agreement on $\Gamma_B$ and identical action on the torus. Its centralizer is itself, so the difference and residual conjugacies are exactly those computed above. This calculation concerns maps. The automorphic count in §4 required a separate proof.

## 6. Linear images, including the bad places

Every algebraic linear image of the exceptional Weil parameter has an isobaric GL realization with the prescribed local Weil parameters everywhere. The same proof applies to the vector representation of the indicated spin lift.

Indeed in the common quotient the image lies in the torus times the finite abelian group generated by the eight commuting order-four reflection representatives in separate factors. We only need a group of representatives, with toral intersection allowed. On a weight space diagonalize the finite subgroup fixing the weight. The torus acts by scalars there. Transport each eigenline around its orbit. This gives inductions of characters from $B^{D_\alpha}$, where $D_\alpha$ stabilizes the weight. Distinct weights restrict to distinct characters on $W_B$ by §4.1. Repetitions across orbits cause no difficulty. Induce in quadratic steps by [Arthur–Clozel, III, Theorem 6.2, p. 215 and Corollary 6.5, p. 218](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=231). At each step the conjugate supports after restriction to $B$ are disjoint subsets of the orbit, so invariance is impossible by uniqueness of GL isobaric support. This proves cuspidality per orbit and agreement almost everywhere. The adjoint check gives eight flip lines, eight two-dimensional orbits and fourteen orbits of size sixteen, totaling 248.

**Recovery at a specified place.** One need not read strong local induction at ramified places into a weak transfer statement. Fix $v$, take a decomposition group $D_v$ in $B/F$ and set $M=B^{D_v}$. Then $v$ splits completely in $M/F$, and $[B:M]\le2$. Base change the GL result through a quadratic tower to $M$ using [Arthur–Clozel, III, Theorem 4.2, pp. 202–203 and Theorem 5.1, p. 212](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=228), component by component for isobaric sums. Strong lifting preserves the original local component at a chosen place above $v$ throughout this split tower. On the Weil side over $M$ there are only fixed lines and pairs of lines interchanged by a quadratic group. The latter are genuine quadratic inductions by distinctness over $B$. Realize these by Jacquet–Langlands Proposition 12.1, with all local components, and the fixed lines by class field theory. This second isobaric sum agrees with base change almost everywhere, hence everywhere by GL uniqueness. Reading at the chosen place proves the assertion, also at infinity. In particular the linear parameters are bounded with zero finite monodromy. The small local decomposition groups are doing real work here.

## 7. What the orthogonal descent actually supplies

Pair consecutive axes. The vectors $(e_i\pm e_l)/2$ in each pair give orthonormal coordinates. Their signed two-coordinate roots give $D_8$ with root lattice $\mathbf Z^8+C_0/2$, where $U=\langle3,12,48,192\rangle$ and $C_0=C\cap U=\langle15,51,255\rangle$. Thus the frame in Spin has kernel $C_0$, in the vector quotient $U$, and in the half-spin quotient inside $E_8$ kernel $C$. In particular $j\in C_0$. Successive signs $3,5,17$ retain six, two and zero code planes respectively. They impose constancy along successive independent binary directions, giving connected root systems $D_8,D_4^2,A_1^8$. All have full rank and finite center. These split elliptic dual inclusions alone imply no nonzero spectral coefficient.

For each pair use $V_{il}=R_i\otimes R_l\otimes\mu^{-1}$. The determinant is one and the two wedge pairings give one symmetric pairing after normalization. The four weights are distinct and transitive, and disjoint from every other pair's weights. Thus §6 supplies four distinct unitary self-dual cusps on $GL_4$, each of trivial central character. Each partial symmetric square has a simple pole at one. Indeed on unordered products of the four monomial lines the action is again monomial. Each orbit contributes the partial Hecke L-function of its stabilizer character by induction. Exactly one such character is trivial by Frobenius reciprocity and the invariant symmetric form of the irreducible four-space. The others are nonvanishing and regular at one by the Hecke nonvanishing theorem. Bounded omitted finite factors cause no change.

**Source audit.** The converse in [Cogdell–Kim–Piatetski-Shapiro–Shahidi, Theorem 7.2, p. 195](https://www.numdam.org/article/PMIHES_2004__99__163_0.pdf#page=33) is a descent input. To avoid relying on the precision of the announcement, use the explicit published statement [Soudry, *On Langlands functoriality from classical groups to* $GL_n$, Table (3.1), p. 362 and Theorem 14(1)–(3), p. 366](https://www.numdam.org/article/AST_2005__298__335_0.pdf#page=33). For the split even orthogonal row the data here have total dimension 16, the required trivial total central character, pairwise inequivalence, unitarity, cuspidality, self-duality and the symmetric-square poles. The conclusion used is nonzero cuspidal descent and global genericity with almost-all-finite standard match for an irreducible summand. This gives a **globally generic split $SO_{16}$ cusp**. The GL isobaric support is unique. No assertion on irreducibility of the entire descent, a global Whittaker multiplicity in the automorphic spectrum, or uniqueness within near equivalence is needed. The [Hundley–Sayag even theorem, p. 5](https://arxiv.org/pdf/1110.6788#page=5) requires nonsquare similitude character and cannot justify the specialization to 1. I found no later correction invalidating the stated existence implication. This is reliance on the published theorem, without an independent reconstruction of the full descent proof or its errata history.

There is a second way to control the precision. With [Arthur, *The Endoscopic Classification of Representations*, §1.4, Theorem 1.4.1, §1.5, Theorems 1.5.1–2 and §2.2](https://doi.org/10.1090/coll/061), the four orthogonal blocks with multiplicity one and trivial Arthur strings give the discrete generic parameter, in the even orthogonal outer-orbit convention. For a discrete summand as above its standard good support forces exactly this parameter. Indeed any longer string would contribute nonunitary real shifts of unitary cuspidal supports, excluded by GL isobaric uniqueness (equivalently compare the extreme shifts). The local standard parameters are bounded everywhere by §6. Thus in the classification one obtains the tempered local standard matches even at the omitted places, with the outer-orbit qualification. Global genericity here was supplied separately by descent. The GL comparison of §6 itself requires no orthogonal packet theorem.

Two falsification tests delimit the conclusion.

1. A semisimple vector class in $SO_{16}(\mathbf C)$ with no eigenvalue $1$ or $-1$ has centralizer in the orthogonal group of determinant one, by the pairing of inverse eigenspaces. Its orthogonal class splits into two special orthogonal classes. With a $1$ or $-1$ eigenspace a reflection there prevents splitting. Globally the four inequivalent even-dimensional irreducible Weil blocks have only independent scalar signs in their orthogonal commutant, all determinant one. There really are two orientations of the global vector map. A GL transfer cannot pin one.
2. Even with orientation fixed, multiplication by the nonidentity vector-kernel element of Spin preserves the vector image and negates the half-spin summand of the exceptional adjoint. At the identity the two adjoint traces are $120+128=248$ and $120-128=-8$. The distinction persists on a torus open set. Thus a prescribed oriented standard cusp still would not determine the lifted exceptional character.

The compact theorem applies to the exact frame quotient. Its 256 copies neither give an $E_8$ multiplicity nor prove occurrence there. The missing step is nonzero spectral transfer with the half-spin data and all competing endoscopic contributions controlled.

## 8. Reproducible finite checks

Run the following with Python 3.10 or later. These are falsification checks for the lattice, support, orbit quotient and angular claims. The analytic and arithmetic inputs of §§3–7 are separate.

~~~python
from itertools import product
from collections import Counter
def span(B):
    s=[0]
    for b in B: s += [x^b for x in s]
    return set(s)
C=span([255,170,204,240])
D=span([255,177,210,116])
U=span([3,12,48,192])
assert C&U==span([15,51,255]) and len(C&U)==8
assert len(D)==16
planes=C-{0,255}
for m in D-{0,255}:
    assert m.bit_count()==4 and m not in C and len({m&u for u in C})==16
assert all(len({m&u for m in D})==16 for u in planes)
def survives(u,x):
    return (u&x).bit_count()%2==0
assert [sum(all(survives(u,x) for x in [3,5,17][:d])
            for u in planes) for d in range(4)]==[14,6,2,0]
reps=[1<<i for i in range(8)]+[1^(1<<i) for i in range(1,8)]
assert len({min(x^u for u in C) for x in reps+[0]})==16
assert Counter(16+16*sum(survives(u,x) for u in planes)
               for x in reps)=={128:8,112:7}
k=[1,5,5,5,5,7,19,27]
v=k+[-x for x in k]
for u in planes:
    w=[k[i] for i in range(8) if u>>i&1]
    for s in product([-1,1],repeat=4):
        t=sum(x*y for x,y in zip(w,s))
        assert t and t%2==0
        v.append(t//2)
assert len(v)==240 and v.count(1)==8
assert all(x.bit_count()%4==0 for x in C)
assert all(survives(x,y) for x in C for y in C)
basis=(255,177,210,116)
assert len({tuple(x>>i&1 for x in basis) for i in range(8)})==8
def rep(x):
    return min(x^u for u in C)
P={rep(x) for x in range(256)}
for d in D-{0}:
    assert {rep(d&s) for s in range(256)}==P
S={tuple(rep(d&s) for d in basis) for s in range(256)}
assert len(S)==256
# Minimum binary representatives form a linear complement.
assert all(x^y in P for x in P for y in P)
remaining=set(product(P,repeat=4))
count=0
while remaining:
    x=next(iter(remaining))
    orbit={tuple(i^j for i,j in zip(x,y)) for y in S}
    assert orbit<=remaining and len(orbit)==256
    remaining-=orbit
    count+=1
assert count==256
print("ambient orbits",count,"roots",len(v))
~~~
