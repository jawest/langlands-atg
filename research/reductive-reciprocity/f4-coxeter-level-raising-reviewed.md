# Exact compact F₄ Coxeter congruences

**Reviewed 30 December 2026.** Theorems A and B of the [source manuscript](https://github.com/jawest/langlands-atg/blob/2e56f7aee18cf99313a608626713b26be4d7a44e/research/reductive-reciprocity/f4-coxeter-level-raising.md) are isolated here. The compact automorphic statements use the published finite representation theory and algebraic modular-form construction; the split comparison expressly needs the additional named stabilization and transfer hypotheses. The proof of the integral congruence does not require finding a particular arithmetic residual ideal or interpolating the exceptional eigenvalues by a Galois representation. Neither of these two remaining arithmetic steps is claimed. No Lean verification.

The key is that at a Coxeter prime the characteristic-zero leaf of the principal Brauer tree occurs in just one projective cover, together with every exceptional Coxeter character. Endomorphisms commuting with the finite group on the compact modular-form space therefore transmit an entire away-Hecke system integrally. A separate Iwahori calculation counts actual Steinberg components rather than treating every finite Steinberg type as a local Steinberg representation.

## 1. Setting and outputs

Use the rational form $G^c$ compact at infinity and split at every finite prime, with the hyperspecials of [Shan §§2–3](https://arxiv.org/abs/2407.05859). Fix an irreducible algebraic weight $W$ at infinity. The arithmetic application takes highest weight $\Lambda-\rho_G$ with $\Lambda=k(18,6,3,1)$, $k\ge3$ odd, in dual $F_4$ coordinates where $\rho_G=(8,3,2,1)$. This lies in the even-sum integral lattice and is dominant. Put
$$
 \Gamma_i=G^c(\mathbf Q)\cap x_i K_f x_i^{-1},\quad
 d=\prod_i|\Gamma_i|,\qquad C=\dim W\sum_i|\Gamma_i|^{-1}
$$
for fixed representatives of the finite level-one class set. Take distinct primes $q\ge17,\ell>13$ with $\ell\nmid d$ and
$$
 \operatorname{ord}_{\ell}(q)=12,\qquad
 a=v_\ell(q^4-q^2+1),\qquad D_\ell=\ell^a.
$$
Take $q$ outside a fixed finite set so all stabilizers inject on reduction after transport by $x_i$. One may impose $q=1\bmod d$. Take $\ell$ sufficiently large for the torus regularity checks below. Write $L=F_4(\mathbf F_q)$, $K^+$ for the kernel of hyperspecial reduction at $q$, and $X$ for the compact automorphic module of weight $W$, level $K^+$ and hyperspecial elsewhere. Use a sufficiently large complete splitting DVR $\mathcal O$ of residue characteristic $\ell$, residue field $F$ and fraction field $E$, enlarging as necessary. We use $v_\ell(\ell)=1$.

For an ordinary finite character $\chi$ let $M_\chi$ be its multiplicity space in $X_E$. Denote by $\mathbb T_Y$ the integral image of the spherical double-coset algebra away from $q,\ell$ on the sum of spaces indexed by $Y$. Use the same generators in every image. Write $\mathcal L$ for the four leaves $F_4[\theta],F_4[\theta^2],F_4[i],F_4[-i]$ ($\theta,i$ of orders three and four), and $\mathcal C_j$ for all Coxeter cuspidals of torus-character order $\ell^j$, $1\le j\le a$. Put $\mathcal C=\bigcup_j\mathcal C_j$.

**Theorem A.** For each $\tau\in\mathcal C_j$ there are natural surjections induced by the identity on away operators
$$
 \mathbb T_{\{\tau\}}\twoheadrightarrow
 \mathbb T_{\mathcal L}^{\rm mat}\bmod (\zeta_{\ell^j}-1)^{12},
 \qquad
 \mathbb T_{\mathcal C}\twoheadrightarrow
 \mathbb T_{\mathcal L}^{\rm mat}\bmod \ell^a .
 \tag{1}
$$
The right sides mean images on the reduced leaf lattices constructed below, without a saturation assumption. Moreover **every ordinary leaf eigencharacter** gives characters of the left sides modulo the displayed ideals. Each such character modulo the maximal ideal lifts on **each** $\tau$ to a characteristic-zero automorphic eigencharacter with that reduction. The stronger congruences in (1) are algebra maps to finite rings. Lifting those maps to the same precision is a separate question.

For fixed $W$ all four source spaces are nonzero for all sufficiently large admissible $q$. Every target is a cuspidal space on the compact form. For split occurrence assume exactly the ordinary inner-form discrete stabilization, compatible finite transfers and real identities of [§3](https://github.com/jawest/langlands-atg/blob/de6fdf20da87cb9aa88477f504c29ae3cd7b0aca/research/reductive-reciprocity/dense-f4-coxeter.md). Then every target system occurs on split $F_4$ with each real discrete series of the indicated regular packet, for the strictly regular weights there. This makes no global Whittaker assertion.

**Theorem B.** Match characteristic-zero compact systems of local Steinberg type at $q$ to those of any one type $\tau\in\mathcal C$, requiring congruence at all primes away from $q,\ell$. Count with multiplicities, using each copy at most once on either side. One can match $Cq^{24}+O_W(q^{23})$ copies, leaving $O_W(q^{23})$ unmatched on either side, uniformly in $\ell,\tau$. Section 4 also gives an individual localized test. The assertion concerns multiplicity and does not bound the proportion of distinct maximal ideals.

## 2. The finite block and exact localization

For the Coxeter torus $T$, the Weyl polynomial is $\Phi_{12}$ and $\det(1-w)=1$. Its rational points have order $\Phi_{12}(q)$. In $|L|=q^{24}\prod_{h=2,6,8,12}(q^h-1)$ the whole $\ell$-part occurs here. It is cyclic since the eigenspace modulo $\ell$ is one-dimensional. Every nonidentity element of this Sylow subgroup, also on the dual side, is regular. Indeed the rational Coxeter representation is irreducible, so the first four translates of every root are independent and remain so outside fixed primes. No root can vanish on the eigenline. Apply this to the order-$\ell$ power of any higher order element. The rational Weyl group has order 12 (the centralizer of $w$, also checked in the replay), acting freely on the nontrivial characters of this cyclic factor.

By [Deligne–Lusztig §§6–8](https://doi.org/10.2307/1971021) these give distinct irreducible cuspidals up to that action, of degree $\prod_h(q^h-1)/\Phi_{12}(q)$, with positive sign since the split rank is four. The character formula on $\ell$-regular elements gives exactly the restriction of $R_T(1)$, since the torus character is trivial on prime-to-$\ell$ elements. Thus their Brauer characters agree. For the principal block use [Dudas–Rouquier §3.4.2, Fig. 2](https://arxiv.org/pdf/1204.1606#page=26) and the cyclic-defect decomposition rule there. In order from the two endpoints towards the exceptional vertex $*$ the ordinary vertices are

* $1,\phi_{4,1},\phi''_{6,6},\phi_{4,13},\mathrm{St},*$,
* $B_2,1$ then $B_2,r$ then $B_2,\varepsilon$ then $*$,
* each member of $\mathcal L$ joined directly to $*$.

Here $\mathrm{St}$ denotes finite Steinberg. To see the block assignment directly, the unipotent $R_T(1)$ contains $1$ once by Deligne–Lusztig orthogonality with the trivial character. Its principal-block part cannot have zero reduction. Indeed on the displayed tree an ordinary virtual character supported off $*$ with zero reduction vanishes by successively using the edges starting at $*$. The nontrivial torus characters therefore belong to this block, and exhaust the exceptional rows by their number $(D_\ell-1)/12$ and nonunipotence. Each ordinary row is the sum of the incident edge simples, including the same six edges for **each** exceptional character. In particular the trivial simple is absent. More generally unipotent-radical invariants for a proper parabolic vanish on the reduction and each constituent by exact averaging in characteristic different from $q$.

Take a lattice for $W^\vee$ stable at $\ell$ under the compact level, using the algebraic representation transported to $\overline{\mathbf Q}_\ell$. Equivalently use algebraic modular forms with the coefficient action at $\ell$. Evaluating at representatives gives as $\mathcal O L$-module
$$
 X=\bigoplus_i\operatorname{Ind}_{\Gamma_i}^{L} W^\vee_{\mathcal O},
 \tag{2}
$$
with the transported finite embeddings. Away correspondences act integrally and commute with $L$ since they leave the $\ell$ and $q$ coordinates alone in the adelic model. By averaging over $\Gamma_i$ each summand is projective. The same holds after localization at any residual away character $m$, taking the zero module for absent characters. Indeed the integral Hecke image is finite torsion-free over the complete DVR and splits by lifted local idempotents. This argument localizes the **full** module before taking any nonexact finite-type operation.

Write $b_e(m)$ for the multiplicity of the projective cover $P_e$ in $X_m$, equivalently $\dim_F\operatorname{Hom}_{FL}(\bar X_m,S_e)$, and $n_\chi(m)=\dim_E M_{\chi,m}$. By Brauer reciprocity $n_\chi$ is the sum of the incident $b_e$. Eliminating along the two chains gives, with $m$ suppressed,
$$
\begin{aligned}
 B_s&=n_{\rm St}-n_{4,13}+n''_{6,6}-n_{4,1}+n_1,\\
 B_b&=n_{B_2,\varepsilon}-n_{B_2,r}+n_{B_2,1},\\
 n_\tau&=B_s+B_b+\sum_{\lambda\in\mathcal L}n_\lambda .
\end{aligned}\tag{3}
$$
The first two numbers are the two corresponding adjacent projective multiplicities and are separately nonnegative. There is no factor $(D_\ell-1)/12$ in a single row. Thus every leaf ideal goes through simultaneously to every target. A single spherical or Steinberg copy does not prove $B_s>0$.

For nonvanishing before localization, [Liebeck–Tiep, Theorem 1](https://spiral.imperial.ac.uk/server/api/core/bitstreams/52ef9d3f-318a-4f51-8878-9914d7cc4d46/content#page=1) gives $|\chi(g)|/\chi(1)\ll q^{-2}$ (we only need $O(q^{-1})$) for $g\ne1$ and any nontrivial irreducible here. Apply the bound to (2) to get
$$
 \dim M_\chi=(C+O_W(q^{-1}))\chi(1).
 \tag{4}
$$
This proves the claimed nonvacuity, even at fixed weight. When $q=1\bmod d$ the error for $\tau$ is zero because no nonidentity stabilizer element can have order dividing $\Phi_{12}(q)$ and the inducing character formula vanishes there.

## 3. Integral passage through a leaf

Fix $\lambda\in\mathcal L$. The cover $P$ of its edge has generic character
$$
                 \lambda+\sum_{\tau\in\mathcal C}\tau.
 \tag{5}
$$
Use an integral decomposition of (2) into indecomposable projectives, choosing identical models for copies of $P$. Only those copies see $\lambda$, once per copy. The corresponding basis of multiplicities gives a Hecke-stable lattice. In fact a matrix entry of an endomorphism of $X$ commuting with $L$, between these copies, belongs to $\operatorname{End}_{\mathcal O L}(P)$ and acts by an integral scalar on each generic constituent of (5). Integrality follows also from the characteristic polynomial on $P$. Its $\lambda$ scalar is the entry on $M_\lambda$. There can be other copies of $\tau$ outside this corner, so we use **annihilators** on the entire target.

First suppose the operator kills all Coxeter spaces. For each such entry $u$ only its scalar $u_\lambda$ can survive. The ordinary trace of any integral endomorphism of a projective $\mathcal O L$-module belongs to $|L|\mathcal O$. Extend by zero to a free module, where every diagonal right multiplication has trace $|L|$ times the identity coefficient. Hence
$$
 D_\ell\mid\lambda(1)u_\lambda .
$$
The degree $\lambda(1)$ is an $\ell$-unit. For example apply the same trace observation to $1_P$ in (5). Every $\tau(1)$ is the same unit and their number $(D_\ell-1)/12$ is a unit. This proves the second assertion of (1). The constant is optimal for arbitrary equivariant operators when this leaf occurs. Indeed $D_\ell$ times the central idempotent of $\lambda$ is integral by the ordinary idempotent formula and acts by exactly $D_\ell$ there. We do not claim this operator comes from away Hecke.

For the first assertion realize $P$ by a primitive idempotent over a sufficiently large **unramified** DVR $\mathcal O_0$ before scalar extension. This is possible by choosing a splitting residue field for the modular algebra, lifting an idempotent and using absolute indecomposability after extension (the endomorphism ring modulo its radical has residue endomorphism field the ground field). Corners commute with base change, so it suffices to compare the scalars of each entry over $\mathcal O_0$. They have the same residue since any integral endomorphism of this indecomposable projective is scalar modulo its radical. Explicitly subtract a lift of this scalar. The result is nilpotent modulo the uniformizer, hence all its generic eigenvalues reduce to zero.

Inertia on coefficient fields fixes $\lambda$ because it fixes the decomposition row, a singleton edge unique to that ordinary vertex. In fact inertia fixes all Brauer characters by their prime-to-$\ell$ eigenvalues. On the $\tau$ side the character formula has coefficients in an unramified field extended by $\zeta_{\ell^j}$ (the Green functions are rational integers), and the subgroup generated by $\zeta\mapsto\zeta^q$ fixes the character by rational Weyl equivalence. It has order 12 since $\ell^j\mid\Phi_{12}(q)$. The same field bounds hold for the scalars, by taking the trace of the entry on its multiplicity-one constituent, or applying Galois to (5). Thus their difference, already in the maximal ideal, has valuation at least
$$
                  12/\varphi(\ell^j).
$$
This ideal inclusion persists after scalar extension, even for entries which were not defined over $\mathcal O_0$. Vanishing on the entire $\tau$ space forces vanishing of its corner entries. This proves (1).

For a simultaneous ordinary leaf eigencharacter take a primitive integral vector in its eigenline, after scalar extension. A matrix zero modulo an ideal acts by a scalar in that ideal on this line, by reading a unit coordinate. Hence the asserted character descends. Conversely a maximal ideal of the finite torsion-free target algebra has an ordinary specialization above it in the sense of reduction. Localize by the lifted idempotent. The nonzero summand survives inversion of $\ell$, acts faithfully there, and has a simultaneous eigencharacter after splitting. All such characters are integral by finiteness and reduce to the specified character over a splitting residue field. Equivalently decompose the commuting spherical operators on the compact automorphic space, which are normal over $\mathbf C$. This proves the claimed lifting with no semisimplicity hypothesis in residue characteristic.

**How much precision lands on actual eigenlines?** For a fixed ordinary leaf character $f$ and each distinct ordinary target character $g$ reducing to its $m$, put
$$
 c(f,g)=\inf_h v_\ell(f(h)-g(h))
$$
on integral away operators. Then
$$
 \sum_{g\text{ on }\tau,\ \bar g=m} c(f,g)\ \ge\ 12/\varphi(\ell^j).
 \tag{6}
$$
Indeed restrict to $m$ by an integral idempotent in the joint image on $X$. For each $g$ choose a minimizing $h_g$ (discrete valuations in one finite field extension), omitting the proof if some $g=f$. The product of $h_g-g(h_g)$ times the idempotent kills the entire target by simultaneous diagonalization. Evaluate at $f$ and use (1). The same proof for the union gives a lower bound $a$ over its **distinct** characters. Thus for one $\tau$ there is a single eigencharacter matching all operators to valuation at least $12/(\varphi(\ell^j)n_\tau(m))$. This estimate loses precision with rank.

For the split conclusion, the dual torus has trivial $w$-fixed group by $\det(1-w)=1$. [Kazhdan–Varshavsky §§2.2.4–6](https://arxiv.org/pdf/0902.3426#page=12) kills proper transfers of the hyperspecial cuspidal trace test, since an unramified matching endoscopic element would be fixed there and ramified data give zero. With hyperspecial volume one use $\operatorname{tr}\tau(g^{-1})$ on that subgroup. The cuspidal type kills proper inductions. The compact and split trace-one real tests have equal stable transfer with sign $(-1)^{14}=1$. Under the comparison hypotheses in §1, equality of the two discrete traces for every away test identifies the whole finite lists by interpolation as in [§3, equation (2)](https://github.com/jawest/langlands-atg/blob/de6fdf20da87cb9aa88477f504c29ae3cd7b0aca/research/reductive-reciprocity/dense-f4-coxeter.md). This uses no stable comparison for the leaf.

## 4. The affine calculation and actual Steinberg congruences

Let $M=X_E^B$, with $B$ a finite Borel. This is the Iwahori space. In characteristic zero the finite Hecke generators $T_i$ have eigenvalues $q,-1$, and the $q$-space is the rank-one parahoric invariant space. The affine generator $T_0$ has a length-three braid with a finite generator, since the negative highest root has a single simple bond to the finite diagram. There are no extra length-zero elements. Hence if all finite generators act as $-1$ on a simple affine module, $T_0=-1$ by the braid and invertibility. This is exactly local Steinberg, with no unramified character twist. Use the [Iwahori–Matsumoto presentation](https://doi.org/10.1007/BF02684396), the Iwahori equivalence of Borel, *Admissible representations of a semi-simple group over a local field with vectors fixed under an Iwahori subgroup*, and [Lusztig, §3, Bernstein presentation](https://doi.org/10.1090/S0894-0347-1989-0991016-9). Each simple occurring has dimension at most $|W(F_4)|=1152$, since a simultaneous eigenvector for the Laurent subalgebra generates and the affine algebra is free of this rank over it.

For the four finite minimal parabolics $P_i$,
$$
 \dim X_E^{P_i}\le \#\{x_j\}\dim W\,[L:P_i]=O_W(q^{23}).
$$
Indeed the flag count is $\sum_w q^{\operatorname{length}(w)}$ with top degree 24, and $[P_i:B]=q+1$. Thus the total dimension $U$ in $M$ from non-Steinberg local representations is at most $1152\sum_i\dim X_E^{P_i}$. Each contributes at least one dimension to that sum, by the braid argument. The characteristic-zero decomposition here is the actual discrete compact automorphic decomposition. Local Steinberg gives a sign line and contributes just finite Steinberg among principal-series types, by the finite Hecke correspondence. The four other characters on its branch are principal-series characters (the $\phi$ labels of Fig. 2). Consequently, writing $s(m)$ for actual local Steinberg multiplicity,
$$
 \sum_m |B_s(m)-s(m)|\le U .
$$
Indeed all five finite multiplicities from non-Steinberg copies together cost at most their Iwahori dimensions. By (4) and $\mathrm{St}(1)=q^{24}$ we have $\sum_m s(m)=Cq^{24}+O_W(q^{23})$. The same asymptotic holds for any $\tau$ by its degree. Formula (3) gives $\sum_m\min(s(m),n_\tau(m))\ge\sum_m s(m)-U$, proving Theorem B. Even the same submultiset of Steinberg copies can be used for all the targets by matching up to $B_s(m)$.

For an individual ideal one can do better than this estimate. In (3) the entire first alternating sum can be computed **only at the residual affine central character of Steinberg**. Here is a proof to account for the possible local Satake twists.

Write $H_0$ and $H$ for the finite and affine Iwahori algebras over $\mathcal O$ (Iwahori volume one). Since $|B|$ is a unit, $H_0=e_B\mathcal O L e_B$. On applying $e_B$ to $X_m$, every indecomposable projective with a simple head having nonzero $B$-invariants gives an $H_0$-projective, being a summand of $\mathcal O L e_B$. In the principal block the ordinary $B$-dimensions down the first branch are $1,4,6,4,1$ by finite Hecke deformation. Exactness gives edge dimensions $1,3,3,1,0$ successively. All edges off this chain give zero after applying $e_B$ to their covers by the ordinary rows (the $B_2$ series is not principal series). The final cover on the first chain gives the rank-one sign lattice. Restricting by the finite principal block idempotent therefore gives precisely $B_s(m)$ signs plus projectives. Sign itself is nonprojective modulo $\ell$. In the regular algebra the simultaneous left sign eigenvectors are multiples of $\sum_w(-q)^{-\operatorname{length}(w)}T_w$ by the quadratic relations. Its image under sign is the Poincaré polynomial at $q^{-1}$, zero modulo $\ell$ since the degrees are $2,6,8,12$. Thus the sign quotient cannot split.

For $z\in Z(H)$ reduce modulo $\ell$ and decompose by $W(F_4)$ double cosets in the affine Weyl group. Each component commutes with $H_0$. Except for the identity coset the corresponding bimodule is $H_0\otimes_{H_J}H_0$ with one action twisted by a parabolic isomorphism and $J$ proper. Indeed take the shortest representative $v$. The common reflection subgroup stabilizes the two special vertices, equivalently their difference, a nonzero translation vector. In the respective chambers the intersection is generated by the common simple reflections, identified by conjugation with $v$. Multiplication through $T_v$ gives the bimodule description by length additivity on minimal coset representatives (the Coxeter double-coset lemma). The proper finite parabolic Hecke algebras are semisimple here. They are Borel corners for Levis of order prime to $\ell$, since no proper Levi degree is divisible by 12.

Thus the action of each such component on any $H$-module $N$ factors through an $H_0$-projective. Send $x$ to $z_v\otimes x$ in that bimodule tensored over $H_0$ with $N$, then multiply. The first map is $H_0$-linear by commutation. The identity component acts on sign by a scalar. Test on the **affine sign module** to see that scalar is exactly the reduction of its central character, since a scalar factoring through a projective on nonprojective sign is zero. This argument also applies after projecting to the finite principal block since that projection commutes with $z$. Hence modulo maps through projectives the center acts on the sign copies by this one scalar. Localizing at any other residual central character leaves no signs, by choosing $z$ with distinct values and using invertibility of the difference there. The integral local summands exist by finite image and idempotent lifting. By Krull–Schmidt each finite principal-block summand is still a sum of sign and projective summands from above. Each such projective contributes zero to the alternating sum by its two adjacent ordinary rows. This proves the localization assertion.



## Review and remaining gates

The edge incidence was checked against [Dudas–Rouquier, Figure 2](https://arxiv.org/pdf/1204.1606#page=26), including the four direct leaves, both chains and the shared exceptional vertex. The alternating-sum identities (3) were checked on each of the 12 individual projective columns; linearity gives them for arbitrary multiplicities. The uniform character bound follows directly from [Liebeck–Tiep, Theorem 1 and Table 1.1](https://spiral.imperial.ac.uk/server/api/core/bitstreams/52ef9d3f-318a-4f51-8878-9914d7cc4d46/content#page=2). The local Steinberg argument uses the affine simple reflection with a length-three bond, not mere finite sign invariants. This review is mathematical; the full source Python replay was not independently executed.

The source manuscript's remaining sections investigate the four-form residual system, a degree-26 density criterion, and limitations of residue-level congruences. Those sections remain on the review branch. Neither positive compact multiplicity nor a congruent Coxeter-type system establishes the characteristic-zero arithmetic reciprocity theorem. For a particular residual ideal one needs a nonzero localization of the relevant spaces (or another genuine occurrence mechanism), and then an all-good-prime characteristic-zero interpolation and the required local compatibility. The F₄ row remains partial.
