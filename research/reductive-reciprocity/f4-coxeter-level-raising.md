# Actual level raising at a Coxeter prime for compact F₄

This continues [the Coxeter calculation](dense-f4-coxeter.md), especially §§3–4 and 6. The new results concern **whole away-from-$q\ell$ systems**. In particular there is an integral congruence theorem from the four cuspidal unipotent leaves, including a congruence modulo the full defect order. It applies to nonempty spaces at the very primes used in the arithmetic construction. There is also a quantitative theorem for actual Steinberg representations. Neither theorem identifies a specific four-form ideal in those spaces. Theorem C proves that the four-form residue plus degree-26 interpolation and one of two local conditions force full monodromy even with auxiliary ramification. Section 5 tests that ideal, including an obstruction even if one allows separate level raising of all four classical factors.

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

For fixed $W$ all four source spaces are nonzero for all sufficiently large admissible $q$. Every target is a cuspidal space on the compact form. For split occurrence assume exactly the ordinary inner-form discrete stabilization, compatible finite transfers and real identities of [§3](dense-f4-coxeter.md). Then every target system occurs on split $F_4$ with each real discrete series of the indicated regular packet, for the strictly regular weights there. This makes no global Whittaker assertion.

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

For nonvanishing before localization, [Liebeck–Tiep, Theorem 1](https://spiral.imperial.ac.uk/server/api/core/bitstreams/52ef9d3f-318a-4f51-8878-9914d7cc4d46/content#page=1) gives $|\chi(g)|/\chi(1)\ll q^{-1}$ for $g\ne1$ and any nontrivial irreducible here. Apply the bound to (2) to get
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

For the split conclusion, the dual torus has trivial $w$-fixed group by $\det(1-w)=1$. [Kazhdan–Varshavsky §§2.2.4–6](https://arxiv.org/pdf/0902.3426#page=12) kills proper transfers of the hyperspecial cuspidal trace test, since an unramified matching endoscopic element would be fixed there and ramified data give zero. With hyperspecial volume one use $\operatorname{tr}\tau(g^{-1})$ on that subgroup. The cuspidal type kills proper inductions. The compact and split trace-one real tests have equal stable transfer with sign $(-1)^{14}=1$. Under the comparison hypotheses in §1, equality of the two discrete traces for every away test identifies the whole finite lists by interpolation as in [§3, equation (2)](dense-f4-coxeter.md). This uses no stable comparison for the leaf.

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


## 5. Testing the four-form ideal

Use the dual group $D=F_4$, simple roots $e_2-e_3,e_3-e_4,e_4,(e_1-e_2-e_3-e_4)/2$ and highest root $\beta=e_1+e_2$ of marks $(2,3,4,2)$. At every $p\ne q,\ell$ take the ideal $m_0$ prescribed by the reduction of the following geometric-Frobenius representation $R_0$. Use normalized Satake with the integral $\rho_G$ shift. Evaluation of spherical operators is integral away from $\ell$. The four fundamental characters can be evaluated using the 26 and 52 by the exterior identities in [§6](dense-f4-coxeter.md).

Take level-one eigenforms of weights $m+1$ for $m=k(21,15,7,5)$ entrywise. The four spaces are nonzero by $\Delta E_4^u E_6^v$ since each weight minus 12 is even and at least four. Twist Deligne's geometric convention by $\chi_{\rm cyc}^{(m-1)/2}$ to change determinant $\chi_{\rm cyc}^{-m}$ to $\chi_{\rm cyc}^{-1}$. Divide by a common square root and use the four long-root factors
$$
 (\mathrm{SL}_2)^4/\Delta\mu_2\ \subset\ \operatorname{Spin}_9\ \subset\ D
$$
for $e_1\pm e_2,e_3\pm e_4$. The kernel is the simultaneous sign by the two orthogonal $\operatorname{Spin}_4$ blocks inside $\operatorname{Spin}_8$. In particular the map on equal-determinant tuples is algebraic. The tensor pairs give $(18,3),(6,1)$ times $k$ up to sorting. This verifies the Hodge normalization.

**Arithmetic primes.** Take $\ell$ sufficiently large split completely in the compositum of the Galois closures of the coefficient fields and $\mathbf Q(\zeta_{168})$. This extra factor of seven is useful below. The joint residual image on the cyclotomic kernel contains $\mathrm{SL}_2(\mathbf F_\ell)^4$ before the sign quotient by [Loeffler, Theorem 3.4.2](https://arxiv.org/pdf/1411.1789#page=10). Indeed level one excludes CM and ramified inner twists, distinct weights exclude mutual twists, and adelic openness gives the full local factors at sufficiently large split primes. Write $A$ for the image of this perfect group in $D$.

Choose a primitive twelfth root $z\bmod\ell$ and prescribe arithmetic Frobenius at $q$ to have cyclotomic coordinate $z$ and normalized class
$$
                          t_0=\rho_G(z).
 \tag{7}
$$
This class lifts to the four finite split tori since the covering isogeny has kernel of order two and $24\mid\ell-1$ (lift over the algebraic closure, then take the order bound 24). Also $z^{-1}$ is a square. Thus it is available in that fiber by the previous paragraph, and belongs to $A$. Infinitely many such $q=1\bmod d$ exist by Chebotarev, since the residual field is unramified outside $\ell$ and disjoint from $\mathbf Q(\zeta_d)$ by Minkowski. One can even prescribe $a$ arbitrarily. The residual tuple field including $\mu_\ell$ intersects the cyclotomic $\ell$-power tower in $\mathbf Q(\mu_\ell)$ since the kernel over that field is perfect. Prescribe a lift of $z$ modulo $\ell^{a+1}$ with valuation exactly $a$ on $\Phi_{12}$ by the simple-root criterion, and use the same disjointness argument.

This is the residual affine Steinberg center in §4. In Bernstein normalization a dominant translation $\nu$ acts on affine sign after normalization by $q^{-\langle\rho_G,\nu\rangle}$, since the length is $2\langle\rho_G,\nu\rangle$. Inversion is Weyl conjugacy. It is also the Coxeter Frobenius class. A pinned representative $n$ has $n^{12}=1$ by the fixed torus calculation. The Cartan has no fixed vectors and there are four root cycles of length 12, each contributing one fixed line. Hence $n$ is regular. Over characteristic zero the only regular class of order dividing 12 is (7) with a primitive complex root, by the fundamental alcove. Its four positive simple numerators and positive affine numerator have weighted sum 12 with weights $2,3,4,2,1$, so all are one. The same holds after prime-to-12 reduction here by torus conjugacy or the alcove description on torsion. The rational conjugacy follows from connectedness of the regular centralizer and Lang's theorem.

**Failure of the old source.** The split level-one result of [the four-form note](split-f4-endoscopic-existence.md) and [generic supplement](split-f4-real-generic.md) uses their specified comparison and classification inputs. It gives no compact source. In [Shan §6.3.8(ii)](https://arxiv.org/pdf/2407.05859#page=82) the tempered packet attached to these six distinct pair tensors and two scalar slots has compact level-one multiplicity zero conditional on the packet formula. The fourth weight needed for a trivial label would have to equal $(21-15)k/2$, whereas the other positive combinations already give larger fourth weight. We do not use that formula as a theorem or infer that near-equivalent systems have been classified. At fixed weight the compact level-one list is finite. For every member differing anywhere from the prescribed system, fix one distinguishing prime and one integral double coset there. Excluding those primes as $q,\ell$ and the finitely many divisors of the nonzero algebraic differences eliminates all these members even residually. So a varying large-prime compact level-one shortcut would need exact agreement.

Even locally the normalized full unramified principal series at $q$ with the old inducing class has $K^+$-module $\operatorname{Ind}_B^L1$ by Iwasawa. This is projective integrally since $\ell\nmid|B|$. It contributes $1-4+6-4+1=0$ to $B_s$ and has neither leaf nor exceptional constituent in characteristic zero. For the four forms the unramified induction is irreducible by temperedness and connected semisimple centralizers in the simply connected dual (equivalently the unramified Knapp–Stein group is trivial). The projective calculation needs only full induction.

**A stronger obstruction for the leaves.** Allow level raising separately on any of the four two-dimensional factors while retaining their individual residual representations, even up to scalar twists projectively. At $q$ the residual Frobenius eigenvalue ratios, up to inversion, are
$$
                      z^{11},\ z^5,\ z^3,\ z
$$
for the displayed frame. In any other long orthogonal frame at most two ratios can be $z^{\pm1}$. Indeed the long roots with value $z$ are just $\alpha_1,\alpha_2,-\beta$ and no three of these are orthogonal. For nonzero local monodromy in dimension two Frobenius must have eigenvalue ratio $q^{\pm1}$. With arithmetic Frobenius and determinant $q^{-1}$ its eigenvalues must be $\{\epsilon,\epsilon q^{-1}\}$, $\epsilon=\pm1$, so the residual trace must be $\epsilon(1+q^{-1})$. Twists cannot change the ratio test. Moreover projective inertia reducing trivially cannot have a nontrivial finite semisimple part. Wild inertia dies, and a tame semisimple ratio of $\ell$-power order would have to equal its $q$-th power up to inversion, impossible. Thus at least two projective factors have trivial inertia and zero monodromy, and each such factor contributes a commuting torus to the local Frobenius-semisimplified parameter. This excludes **every discrete local parameter** through such a simultaneous four-factor construction. In particular passing to one of the four leaf types by independent classical level raising with discrete local compatibility cannot work. This argument does not constrain an unrelated characteristic-zero congruence in the leaf spaces.

**Local alternatives with the same residue.** Here are explicit discrete data for the two phases of interest. We give the data independently of any assertion identifying global packets. Compare the order-three and order-four cuspidal local systems in [the $F_4$ table, p. 51 of the PDF](https://www.intlpress.com/site/pub/files/_fulltext/journals/pamq/2014/0010/0003/PAMQ-2014-0010-0003-a003.pdf#page=51). These have regular unipotent parts in the indicated semisimple centralizers. No inference from that finite table to global transfer is used.

Delete node $j=2,3$ respectively from $\{\alpha_1,\ldots,\alpha_4,-\beta\}$, with mark $b=3,4$ respectively. Call the remaining set $J$. Put
$$
 \alpha_i(f)=q\ (i\ne j),\qquad
 \alpha_j(f)=\xi_b q^{1-12/b},\qquad
 \xi_b\bmod\ell=z^{12/b}
 \tag{8}
$$
with $\xi_b$ the Teichmüller lift. Simple roots form a lattice basis. Then $(-\beta)(f)=q$, $\bar f=t_0$, and the finite phase has connected centralizer with simple roots $J$, of type $A_2+A_2$ and $A_3+A_1$ respectively, by the alcove vertex or direct root enumeration. In each case take
$$
                  N=\sum_{\alpha\in J}X_\alpha .
$$
It is principal there and $\operatorname{Ad}(f)N=qN$. The phase centralizer has center $\mu_b$ by the determinant of $J$ in the root lattice. The centralizer of $(f,N)$ is precisely that group, since $f$ is regular by reduction and every root coefficient is nonzero. There are two faithful characters of $\mu_b$ in each case. A choice of enhancement cannot be read off from the spherical data. This calculation fixes the phase, including the factor $q^{-12/b}$ relative to $q$. Omitting it fails the affine-root equation.

Send arithmetic Frobenius to $f$ and a generator of tame pro-$\ell$ inertia to $\exp(\ell N)$. This is an integral lift reducing to (7) with trivial inertia. It can be imposed **exactly up to geometric conjugacy** on global dense lifts. For clarity we check [Fakhruddin–Khare–Patrikis, Theorem 6.11](https://arxiv.org/pdf/1904.02374#page=50) again.

* The base is totally real, the component field is $\mathbf Q$, $\ell-1>a_D$ for sufficiently large $\ell$, and the multiplier is trivial. On the cyclotomic kernel the image contains $A$. Invariance of a putative parabolic Lie algebra under each of the eight root groups at all finite field points extends to the algebraic root groups by bounded polynomial degree in the adjoint action. A parabolic is its own normalizer. It cannot contain the resulting full torus and four independent opposite root pairs, since those would lie in the Levi root system. This proves absolute irreducibility in their sense.
* On the four factors the adjoint is the four symmetric squares, six pairwise tensors and one fourfold tensor. This follows by restriction of roots, checked below. Conjugation has eigenvalues $i,-i$ in each normalized factor, giving trace $-4$ and fixed dimension $24=\dim D/B_D$. The old lift at $\ell$ is crystalline and Hodge regular by the weight calculation and tensor construction.
* Use $S=\{\ell,q\}$, extending coefficients for local lifts and components. Prescribe the crystalline type and Hodge type at $\ell$ and a component through the local point at $q$. FKP permits arbitrarily high fixed local precision, allowing auxiliary primes. At $q$ wild inertia dies by reduction. The semisimple part of a tame generator belongs to finitely many possible classes since $x^q$ is Weyl conjugate to $x$ and each $qI-w'$ is nonsingular. Separate them by characters to force the semisimple part to be one. Frobenius is regular with regular reduction. After undoing the approximating conjugation, diagonalize it near $f$ by the smooth conjugation chart (on every root the differential has unit factor $1-\alpha(f)$). The logarithm of inertia still has nonzero components on $J$ at high enough precision. The tame relation now forces all four evaluations to be $q$, fixing Frobenius up to the finite kernel $\mu_b$, resolved by reduction. Only the roots of $J$ have value $q$ since modulo $\ell$ the only possibilities are the five extended roots and (8) excludes the deleted one. Torus conjugation scales the independent coefficients arbitrarily over the algebraic closure. This proves exactness. For the Coxeter lift instead take inertia of order $\ell$ on the $q$-eigenline and Frobenius $n$. The same finite separation forces that regular semisimple class, its torus excludes a unipotent part, and $1-w$ removes the Frobenius ambiguity.

This realizes the alternatives arithmetically with full connected monodromy by FKP. No automorphy of these lifts is being assumed.


### Sharp local precision

The exponent 12 in (1) has an independent local arithmetic test. Compare either lift (8) to a Coxeter lift with inertia of order $\ell^j$. On the entire local Galois group the **minimum** valuation of the difference of their degree-26 traces is exactly
$$
                        12/\varphi(\ell^j)
$$
outside a fixed finite set of $\ell$. This statement concerns traces, not integral conjugacy.

Indeed write elements densely as inertia times an integral power $r$ of arithmetic Frobenius. For (8) the unipotent factor does not change trace, by triangularization in the phase centralizer. The torus element $f$ agrees with $\rho_G([z])$ modulo $\ell^a$, where brackets indicate Teichmüller lift, since $q=[z]\bmod\ell^a$ by the simple root and $\xi_b=[z]^{12/b}$. For the Coxeter lift if $12\nmid r$ the torus map $1-w^r$ is an isogeny, so all inertia multiples of $n^r$ are conjugate to it. And $n$ is conjugate to $\rho_G([z])$. For $12\mid r$ it remains to compare the trace on powers of the Coxeter inertia generator with 26.

Let $\zeta=\zeta_{\ell^j}$ and list the short-weight exponents $e_\nu$ of that generator modulo $\ell^j$. Multiplication by $q$ permutes this list, so the sums of powers of degrees 1 through 11 vanish modulo $\ell^j$. Expand $\sum_\nu(\zeta^{e_\nu}-1)$ with nonnegative integer representatives in powers of $\zeta-1$. The first eleven coefficients are divisible by $\ell^j$ since the factorials are units, and the twelfth coefficient modulo $\ell$ is $\sum_\nu e_\nu^{12}/12!$. The same lower bound holds on all powers. For the generator this last moment is nonzero modulo sufficiently large $\ell$. In simple root coordinates let $X$ be a primitive twelfth root and evaluate
$$
              E(x)=\sum_{h=0}^{11} X^h(w^h x)_1 .
$$
It spans the required dual eigenline for $X$ or its inverse according to convention. The replay gives
$$
 \sum_{\nu\ {\rm short}}E(\nu)^{12}
   =-48372940800-55897620480 X+27948810240 X^3
                    \quad\bmod\Phi_{12}(X).
$$
Exclude primes dividing the norm. Scaling any nonzero reduced eigenvector scales the moment by a unit. This proves sharpness since $\ell-1>12$. In particular the sum of these local depths over the distinct types of order $\ell^j$ is exactly one, and over the whole defect family exactly $a$. If two global interpolations had these local data, congruence of all their good degree-26 traces could never have larger valuation than this individual bound, by continuity and Chebotarev. This is a constraint even at arbitrarily large $a$.


## 6. A degree-26 density theorem allowing auxiliary ramification

The next result removes the global ramification restriction in the earlier density argument **at the four-form residue**. It applies also on the order-three side, with unipotent inertia instead of Coxeter inertia. In particular it is possible to test density on a putative leaf interpolation *before* constructing an exceptional Galois representation.

**Theorem C.** Use the large primes and Frobenius prescription of §5. Let $R$ be a continuous semisimple 26-dimensional representation of $\Gamma_{\mathbf Q}$ over a finite extension of $\mathbf Q_\ell$. Suppose

1. its semisimplified reduction is that of $V\bar R_0$, where $V$ is the minimal 26,
2. its characteristic polynomials at a Chebotarev-dense set of good Frobenius classes lie in the polynomial image of $V(D)$ (it suffices to have a cofinite comparison), and
3. at $q$ either of the following holds.
   * Inertia has some element with nonidentity semisimple part.
   * Inertia is unipotent and the Frobenius-semisimplified pair on the 26 is the image of (8) and $N$ for $b=3$, allowing any nonzero common rescaling of $N$.

Then the algebraic monodromy group is conjugate to $V(D)$. There is **no** irreducibility, crystallinity, or ramification bound elsewhere in this assertion. In the second alternative we specify the individual residual Frobenius as in §5, in the displayed long frame (or simultaneous conjugation of all the data). Just the unordered 26-spectrum at that prime would lose information used below.

**Proof.** Let $M$ be the algebraic closure of the image in the Zariski topology, $H=M^\circ$ reductive by semisimplicity, and $\Gamma$ the compact image. The polynomial image of $V(D)$ is closed among invertible-root polynomials since the ordered torus image is closed and the permutation quotient finite. By continuity and density this contains the polynomial image of $M$. Thus $\operatorname{rank}H\le4$, by the same finite quotient applied to a diagonalized maximal torus acting faithfully.

The map from $\Gamma$ to the semisimplified residual image has pro-$\ell$ kernel $U$. Indeed in a composition flag its reduction is unitriangular on this kernel. On the cyclotomic kernel the residual image in the 26 is exactly $A$, since all four normalized determinants are one and $V$ is faithful. The restricted module there is semisimple in large characteristic, being two scalar slots and the six distinct pair tensors (by the weights, or the two spin half-modules and vector representation for $D_4$). This also gives semisimplicity for the full equal-determinant image by its prime-to-$\ell$ quotient.

We claim $\Gamma\cap H$ maps onto at least $A$. The finite group $M/H$ has an abelian normal subgroup of bounded index by Jordan in degree 26. To recall the argument, the normalizer of a maximal torus of $H$ meets every component and has finite quotient by the torus. A finite subgroup maps onto that quotient. Indeed its extension cocycle in torus points can be made torsion-valued by killing the cohomology class by the order of the quotient and extracting that power root of the cobounding cochain. Adjoin those torsion points to the adjusted representatives. Apply [Jordan's theorem](https://ora.ox.ac.uk/objects/uuid%3Ad761f7cd-d7a8-4480-b10a-bc5d849005e6) to this finite subgroup and pass to the quotient. Hence the residual image modulo the reduction of $\Gamma\cap H$ has the same bounded-index property. Each $\mathrm{SL}_2(\mathbf F_\ell)$ maps trivially there, since any nontrivial quotient has a simple factor $\mathrm{PSL}_2(\mathbf F_\ell)$ larger than the bound and the group is perfect. This proves the claim. In particular a Frobenius lift $F_q$ as in (7) belongs to $(\Gamma\cap H)U$. Its $\ell^u$-th power belongs to $H$ for some $u$, as does the image of every element of $U$ raised to this common power. Write $d_0=\ell^u$.

In the first alternative wild inertia dies since inertia maps to $U$. Its image is procyclic pro-$\ell$. Let $x$ be the semisimple part of a tame generator. It is nontrivial of finite $\ell$-power order by the tame conjugacy relation on eigenvalues. The image of $U$ in $M/H$ is abelian for $\ell$ larger than the Jordan bound. Frobenius acts trivially there since it lies in $(\Gamma\cap H)U$. Thus tame inertia maps trivially there by $q\ne1\bmod\ell$, and $x\in H$. The action of $F_q^{d_0}$ on the subgroup of order $\ell$ in $\langle x\rangle$ gives a Weyl eigenvalue $q^{d_0}$ of order 12 by conjugacy in $H$. A rational finite-order matrix of dimension at most four with that eigenvalue on reduction must have characteristic polynomial $\Phi_{12}$, by the list of indices with totient at most four and $\ell>13$. This excludes any central torus or product, as well as $A_4$ by permutation orders and $B_4,C_4,D_4$ by the signed cycle polynomials $X^j\pm1$, $j\le4$. Thus $H$ is of type $F_4$.

Here is the argument for the **second** alternative. We give the details because a nilpotent partition alone does not exclude $C_3+A_1$.

* Lift from $A$ its four split factors' torus of sevens together with the four standard Weyl representatives. This finite subgroup has order prime to $\ell$ (the representatives square to signs). It lifts inside $\Gamma\cap H$ by Schur–Zassenhaus on the finite quotients of the pro-$\ell$ kernel and compactness. An elementary abelian seven-group in $H$ is toral. Indeed 7 divides no Weyl group order in rank at most four, by the degree of $\Phi_7$. For a noncentral member pass to its connected centralizer and induct on dimension. The component group of the centralizer has order dividing the Weyl group order, by conjugacy of maximal tori there. Central members already belong to every maximal torus. It follows that $H$ has rank four and this subgroup is the entire $T[7]$ of a maximal torus $T$ of $H$. Its connected centralizer equals $T$ since no root is divisible by seven (pair with its coroot). The four representatives thus normalize $T$.
* Ordered weights identify $T$ with the minimal $F_4$ torus up to permutation. Indeed its irreducible image lies in a finite union of translates by coordinate permutations of that torus, and dimensions agree. Thus there are the 24 short roots and two zeros. The Weyl group preserves these weights and hence lies in $W(F_4)$. For example their second moment is scalar and the 24-cell has at most 1152 ordered orthogonal axis frames, attained by the Weyl group. Each of the four actions on $T[7]$ flips one coordinate in the factor basis. Consequently the four Weyl elements are independent commuting reflections (the involution multiplicities lift from characteristic seven). They are **long** reflections. Each fixes 12 nonzero weights on $T[7]$ by the six pair tensors, against six for a short reflection. Prime-to-$\ell$ weight multiplicities survive reduction by the character idempotents and the 24 short weights remain distinct and nonzero modulo seven. Reflections of a Weyl group are root reflections, so these give an orthogonal long frame in the Weyl group of $H$.
* The roots of $H$ must themselves be ordinary $F_4$ roots under this identification. Each lies on such a reflection line. The $F_4$ roots are primitive in the weight-generated lattice, and each coroot takes value one on some lattice element. Thus no proper multiple has integral coroot. The coroot is determined by the reflection and the root. In particular the root set is a reflection-closed subsystem containing the frame. The replay enumerates all such sets by starting at the frame and repeatedly adjoining one root and closing under reflections. For each of the three frames there are 20 sets. Other than the full set, they are either contained in one of three $B_4$ sets (all long roots and one short orthogonal frame with negatives), or are a $C_4$ (all short roots and the long frame with negatives), or one of four $C_3+A_1$ sets. In long-frame coordinates with long roots $\pm2u_i$, the short roots are $\pm u_i\pm u_j$. The $C_3+A_1$ sets take those pairs inside a triple. This description uses reflection closure only, without assuming a Lie embedding in $F_4$.
For the local calculation let $F$ now denote the semisimple part of $F_q^{d_0}$, and $Q=q^{d_0}$. It lies in $H$, as does the one-parameter unipotent group of $N$, by taking the Zariski closure of inertia. Write $\omega=\xi_3^{d_0}$, still primitive and reducing to $z^4$ since $d_0=1\bmod12$. On the 26, record the eigenvalues of $F$ in the form $\omega^c Q^h$. The table follows by evaluating each short root of simple coefficients $x$ at (8), which gives $c=x_2\bmod3$, $h=\sum x_i-4x_2$, and adding the two zeros.

| phase | $h=-2$ | $-1$ | $0$ | $1$ | $2$ | blocks of $N$ |
|---|---:|---:|---:|---:|---:|---|
| $1$ | 1 | 2 | 2 | 2 | 1 | 5, 3 |
| $\omega$ | 1 | 2 | 3 | 2 | 1 | 5, 3, 1 |
| $\omega^{-1}$ | 1 | 2 | 3 | 2 | 1 | 5, 3, 1 |

The last column follows by the principal $\mathfrak{sl}_2$ of the phase centralizer. Its diagonal weights are $2h$ since every selected simple has $h=1$. Thus no vector in $\ker N$ is fixed by $F$.

The subsystems of sizes 8, 12, 24 and the three $B_4$ sets of size 32 are closed under root addition inside $F_4$ and contained in $B_4$, as checked in the replay. Inside $B_4$ the formal character is vector plus spin plus trivial. The closed subsets therefore give a fixed line too, by the root subalgebra construction and uniqueness of a representation from its weights. This contradicts the preceding table. For $C_4$ the weight $u_1+u_2$ already requires dimension 27 (the primitive exterior square of the standard eight-space, with three zero slots), impossible.

For $C_3+A_1$ the same weight argument gives $\wedge^2_0 U\oplus(U\otimes B)$ on the simply connected cover, where $U,B$ are symplectic of dimensions six and two. The only nilpotent partitions there producing the displayed blocks are $(4,2)$ and $(2)$ respectively. The replay enumerates partitions with odd parts of even multiplicity and uses the $\mathfrak{sl}_2$ weight rule on exterior square minus one and tensor product. Lift $F$ to the cover. It scales the two nilpotents by $Q$. On the primitive space of blocks of each size $r$,
$$
       \ker N^r/(\ker N^{r-1}+N\ker N^{r+1}),
$$
the induced pairing $(x,y)\mapsto\langle x,N^{r-1}y\rangle$ is nondegenerate by the Jordan decomposition and has similitude $Q^{-(r-1)}$. These spaces are one-dimensional, hence their eigenvalues are $\pm Q^{-(r-1)/2}$. The entire eigenvalue list is obtained by multiplying each by $1,Q,\ldots,Q^{r-1}$ along its chain (choose eigenvector representatives). No cube-root phase can occur on the 26. This excludes this case.

**The extra case that needs the four forms.** The size-16 sets are $B_2+B_2$, pairing the four long directions in two disjoint pairs. These are reflection subsystems and need not be closed root subsystems of $F_4$. Indeed they present a real ambiguity of the formal character. On the simply connected cover the representation is
$$
          5\boxtimes1\ \oplus\ 1\boxtimes5\ \oplus\ 4\boxtimes4
$$
by the weights, with the 5 orthogonal vector and the 4 spin. The only possible partitions on the two spin spaces are $(4)$ and $(2,2)$ up to exchange, by the same elementary enumeration with $5=\wedge^2_0 4$. Thus the vector spaces have partitions $(5)$ and $(3,1,1)$. On the first vector space $F$ has spectrum $Q^{-2},Q^{-1},1,Q,Q^2$ by orthogonality and determinant one. On the second it must have $Q^{-1},1,Q,\omega,\omega^{-1}$. Indeed the size-three primitive scalar is $\pm Q^{-1}$, with the minus sign excluded by the table, and these are the only size-one blocks in the entire module, with their indicated eigenvalues. These constraints alone are compatible with the table.

Now restrict to the subgroup of $\Gamma\cap H$ reducing into $A$, which surjects onto $A$ and contains $F_q^{d_0}$. Each five-space reduces semisimply in the sense of composition factors to **one pair tensor and one trivial slot**, by the list of constituents of $V\bar R_0$ on $A$ and independence of semisimplification from the lattice. The pairs must be disjoint. On the lifted $T[7]$ the four nonzero weights of the first 5 involve exactly the two factor directions in its pair, and the second uses the complementary directions. Indeed these directions are the negative eigenspaces of the four frame reflections on characters modulo seven, and $\pm u_i\pm u_j$ uses precisely the two indicated eigenspaces. This identifies the support of each residual pair tensor even without any choice of integral conjugation of the ambient group.

But for the four arithmetic ratios of §5 the unsigned exponents modulo 12 on a pair tensor are $(r+s)/2,(r-s)/2$ up to sign, with $r,s$ taken from $11,5,3,1$. Here choose the common order-24 root squaring to $z$, lifting the four torus coordinates by its $r$-th powers. The only kernel is the simultaneous sign. Since $d_0=1\bmod12$ the exponents are unchanged by the power. The first 5 requires $\{1,2\}$, forcing the pair $3,1$. The second requires $\{1,4\}$, forcing $5,3$. These overlap. This contradiction eliminates the last proper possibility.

In either alternative $H=V(D)$ up to conjugation, by the fundamental dimensions $26,52,273,1274$. Finally $M$ normalizes $H$, so differs from it only by scalars since $F_4$ has no outer automorphisms and $V$ is irreducible. Any such scalar in $M$ must be one, since every polynomial in the stipulated image has root one. This proves Theorem C. $\square$

## 7. What is still missing

For the specific ideal there is now a test using just the four simple leaf modules, without computing the exceptional character table. In (2) take the direct sum over $\lambda\in\mathcal L$ of
$$
 \operatorname{Hom}_{FL}(\bar X,S_\lambda)
       =\bigoplus_i\operatorname{Hom}_{F\Gamma_i}(\bar W^\vee,S_\lambda),
$$
where $S_\lambda$ is the simple reduction at the leaf. Precompose by the away correspondences. A nonzero vector killed by every $T-\bar R_0(T)$ (meaning Satake evaluation) suffices by (3) and Theorem A. This is equivalent to a nonzero localization **on the leaves**, by existence of a socle over a finite local Artin algebra. The incidence calculation proves precisely why this implication is one-way for Coxeter occurrence. Neither the total lower bounds nor the local matching prove that this particular common kernel is nonzero. I do not have such a vector or a proof of its absence. The obstruction in §5 concerns the proposed classical source only.

For a Coxeter system over this ideal, or already a leaf system with the order-three comparison, the remaining forward input for a full-monodromy realization is now the following. Interpolate the 26-polynomials cofinitely by one semisimple geometric degree-26 representation **at $\ell$**, with the indicated Hodge weights for the regular conclusion, and establish either local condition of Theorem C as appropriate. The residual comparison follows by Chebotarev and Brauer–Nesbitt from the ideal. For exact cofinite $F_4$ matching also require continuity of the adjoint scalar as in [§6](dense-f4-coxeter.md). Indeed Theorem C gives the exceptional reduction. The torus weights of the 26 generically recover the Weyl orbit since their symmetry group is the Weyl group. The good Frobenius elements avoiding the exceptional closed locus are dense in the Galois group by connected monodromy and Chebotarev. Hence the continuous adjoint trace agrees everywhere prescribed, and $\wedge^2 V-52$ and $\wedge^3 V-52\otimes V+V$ recover the two other fundamental characters. Without continuity this gives the generic comparison only. The Hodge list recovers $\Lambda$ by the finite positive-short-weight check of the earlier note. This is a sufficient input for some arithmetic occurrence, not an identification with any preselected FKP lift. The pinned GL results can compare companions once supplied. They do not produce this forward interpolation from an exceptional Hecke module.

Two quantitative cautions are relevant.

* Although $a$ is unbounded in §5, the joint target has $(\ell^a-1)/12$ types, each of dimension asymptotic to $Cq^{24}$ in multiplicity. Both the level and the source vary. Equation (6) supplies no unbounded precision on one fixed characteristic-zero line. At fixed $q,\ell,W$ arbitrarily deep matches to the same character among the fixed finite list would suffice by the pigeonhole principle. No such sequence follows from (1).
* Auxiliary ramification need no longer obstruct the **density proof**. It still obstructs identifying a particular lift with an interpolation unramified off $\ell,q$. In fact at fixed $q,\ell$ one can impose genuine ramification at a fresh prime $b'$ splitting in the residual field and $\mathbf Q(\mu_\ell)$, with arithmetic Frobenius one and tame inertia any nontrivial torus point of order $\ell$. The tame relation holds. FKP with this additional place forces its nontrivial semisimple inertia by the finite separation argument in §5. Choosing $b'$ outside the ramification of all previously produced lifts gives infinitely many pairwise distinct degree-26 systems at the same residue and prescribed Coxeter data. They are semisimple by full monodromy and distinguishable cofinitely in the sense that no two agree outside a finite set, by Chebotarev and Brauer–Nesbitt. Thus only finitely many could match the fixed compact list and none could agree cofinitely with a degree-26 interpolation unramified there. A residual Hecke character alone cannot provide that interpolation.

**Replay.** Run python3 check_f4_coxeter_level.py in this directory. It uses the published tree as input, tests all projective columns, builds the roots and Weyl action independently, and checks the subsystem, residue, phase and partition calculations. It does not compute a global Hecke eigenvector.
