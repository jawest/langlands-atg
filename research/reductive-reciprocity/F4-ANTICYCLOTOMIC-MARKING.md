# Anticyclotomic marking at the exceptional Levi

## The dyadic orbit obstruction and a two-site replacement

**Verdict.** On a CM field produced by the displayed split steps of the December construction, complex conjugation cannot realize the proposed marking with two individually fixed unrestricted dyadic places. The number of fixed dyadic places is a multiple of **four**. Every further fixed dyadic place would require a single ordinary chamber to be its own opposite. The obstruction comes before equivariance of the arithmetic tester. It persists with arbitrarily accurate integral character agreement.

There is an alternative marking. Conjugation may exchange the two unrestricted places and act freely on the other dyadic places. We construct number fields with the relevant splitting steps, a genuine anticyclotomic Galois character and compatible local opposition data. For the exchanged pair the residual parity test becomes equality modulo two of **two mixed corners of one absolute cube with two arrows omitted**. A scalar example proves this extra condition necessary in the reduced package. We do not construct the full equivariant marked solution or assert arithmetic occurrence.

All manuscript inputs below are conditional, from XXVI.A at the pinned December revision. We use [Two unrestricted places, §§1–3](https://github.com/jawest/langlands-atg/blob/de208b91724f7bd3280e8d659f826e62970da7a0/research/reductive-reciprocity/F4-TWO-UNRESTRICTED.md) for the one-change rank formula. The parity argument here is given explicitly.

## 1. The actual orbit count

Use $F$ for the final field and $j$ for CM conjugation. The manuscript's $K^+$ below denotes a cyclotomic enlargement, **not** a totally real subfield. Write $K_0\subset K\subset F=K^+$ for the last quadratic step of the field construction and the ensuing cyclotomic step.

* [Independent cyclotomy](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L52373-L52429) fixes $C=1+2^{b_0}\mathbf Z_2$ and $m_0>b_0\ge3$. The realization and disjoint prescriptions retain this cyclotomic image.
* [The end of the field construction](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L52476-L52507) makes $K/K_0$ quadratic split at every dyadic place. Put $e=\min_{v\mid2}\max\{i:\mu_{2^i}\subset K_v\}\ge m_0$. Then $F=K(\mu_{2^e})$ splits every dyadic place and
$$
 [F:K]=[1+2^{b_0}\mathbf Z_2:1+2^e\mathbf Z_2]=2^{e-b_0}.
$$
* [The exceptional path](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L90625-L90699) takes the equal pairs, passes to the cyclotomic extension splitting the prescribed places, and retains **one** pair of prolongations as $A,B$. All others carry ordinary flags. The [point hypothesis](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L79938-L79989) fixes one of two extensions of the internal positives at every remaining dyadic place. Their external signs are opposite.

**Orbit lemma.** If $F$ is CM then
$$
 \#\{v\mid2\text{ in }F:jv=v\}\equiv0\pmod{2^{e-b_0+1}} .
$$

*Proof.* CM conjugation restricts to every subfield. Indeed in every complex embedding it acts as complex conjugation, so it preserves each subfield by applying this fact to every embedding over that subfield. It commutes with every automorphism on each level. For a split Galois fiber over a fixed place the deck group is transitive. One fixed point of $j$ therefore makes the entire fiber fixed.

At the intermediate quadratic step fixed places thus occur in pairs. For the next step we must also check that the two members of such a pair behave alike. Every automorphism of $K/K_0$ extends to an automorphism of $F$, since adjoining all $2^e$-th roots is stable under extensions of embeddings. Equivalently $F/K_0$ is Galois as the compositum of two Galois extensions. The whole fiber over $K_0$ is split and transitive, of size $2^{e-b_0+1}$. Apply the fixed-point observation directly to this fiber. $\square$

**Consequence.** Let $L$ be the minuscule Levi of the simply connected dual $E_6$, with derived group of type $D_5$. After internal positive alignment, the relevant root action is $\theta=-w_L$ for the internal longest element. It sends the omitted fundamental weight $\omega$ to $-\omega$, interchanging the two external signs. A covariant symmetry of this marked problem requires $a_{jv}=-a_v$ for ordinary chamber signs $a_v$. Thus its fixed dyadic places must lie in $\{A,B\}$. The orbit lemma rules out even one. At a dense internal Borel point one cannot repair the sign by a second internal Weyl adjustment. The internal Weyl group fixes $\omega$ and preserves the central grading. More generally a Weyl element sending $\omega$ to $-\omega$ would identify the two distinct minuscule orbits, contrary to [the facet separation argument](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L80511-L80527).

This is a no-go for this construction and this involution. If a different proof supplies the abstract field proposition without its final quadratic step, the cyclotomic step alone already excludes exactly two fixed places when $e-b_0\ge2$. The conclusion does not cover arbitrary noncentral involutions on unrelated totally imaginary fields. Nor does it prohibit working at two different marked points and proving a separate continuation between them.

**Quantitative repair to the geometry.** Keeping every fixed place unrestricted instead changes the index. If their total degree is $D_0$ and all ordinary places pair with opposite signs, the allowed local dimension per external module is $16(D_0+(d-D_0)/2)$ where $d=[F:\mathbf Q]$. Subtracting $8d$ by [the relative Euler formula](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L90722-L90746) gives $8D_0$. For two equal places this is $16f$ as required. Keeping a larger fixed orbit does not justify using the same two-site intersection theorem. Grouping sites into equal-degree packets would require a new simultaneous change rule.

## 2. Explicit fields testing both outcomes

The following construction separates actual decomposition groups from the unresolved representation-theoretic realization. It also shows sharpness of the fixed-fiber count. Take $b\ge4$, $h\ge1$, $e=b+h$, $n\ge1$, and $t=1$ or $7$. Put
$$
 B=\mathbf Q(\mu_{2^b3^nt}),\qquad B_e=B(\mu_{2^e}),\qquad m=2^h .
$$
The relative group of $B_e/B$ is cyclic of order $m$. Choose a fresh rational prime $r$ split completely in $\mathbf Q(\mu_{2m},2^{1/m})$ by Chebotarev. The degree-$m$ subfield $U$ of $\mathbf Q(\mu_r)$ is totally real and split at two. Indeed $2m\mid r-1$ puts $-1$ in the subgroup of $m$-th powers, which also contains $2$. Disjoint conductors give
$$
 \mathrm{Gal}(B_eU/B)=C_m\times C_m .
$$
Let $K_0$ be the fixed field of a diagonal subgroup for any isomorphism of these cyclic factors. Then $K_0\cap B_e=B$, $K_0B_e=B_eU$. Choose a different prime $s\equiv1\bmod8$ outside all conductors and put $K=K_0(\sqrt{s})$, $F=B_eU(\sqrt{s})$. These are CM fields, being abelian over $\mathbf Q$ and containing $i$. The new quadratic is split at two and disjoint by ramification at $s$.

At two the decomposition group of $B_eU/B$ is the first factor, since $B_e/B$ is totally ramified there and $U$ splits. Its intersection with the diagonal is trivial. Thus $K_0$ already has the dyadic completions of $B_e$, and $F/K$ splits them all. The local cyclotomic depth is exactly $e$ since the odd-conductor part is unramified there. Globally $K$ has cyclotomic image $1+2^b\mathbf Z_2$ by the diagonal intersection and disjointness (any deeper intersection would already contain the first quadratic layer). All dyadic degrees are
$$
 f=2^{e-1}\mathrm{ord}_{3^nt}(2).
$$
In particular one can exceed the [large-degree requirements](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L53788-L53801) by increasing $n$. These fields model the local splitting steps. No realization of the manuscript's joint finite quotient $D^*$ is claimed.

* For $t=1$, $2$ generates $(\mathbf Z/3^n)^\times$ by the order modulo nine and successive lifting. Conjugation is in the decomposition group at two, since its odd part is $-1$, the $2$-power conductor is totally ramified, and both extra real factors split. There is one dyadic place on $B_e$ and exactly $2m$ on $F$, all fixed. Already $m=2$ gives four.
* For $t=7$, $-1$ is not a power of $2$ modulo seven. Conjugation fixes no dyadic place. Choose $A$ and $B$ as one conjugate pair, and choose opposite signs on each remaining pair. Their totals outside $A,B$ are both $d/2-f$. Here and below $B$ as a place is distinguished from the auxiliary cyclotomic field by context.

For passive places take rational primes $p$ split completely in $B_eU$, inert in $\mathbf Q(\sqrt s)$, and $p\equiv1\bmod 2^M$ to arbitrary depth $M\ge e$. These prescriptions are compatible by ramification at $s$. Their Frobenius in $F$ acts only on the real quadratic factor. It is nontrivial of order two and cannot be $j$ since $j$ inverts $i$. The places have absolute degree two, form free conjugate pairs and have $q=p^2$ with positive square root close to one. Arbitrarily many pairs give the two large passive sets. A fixed joint finite Galois quotient can be included in the splitting field before choosing $s$ if disjointness is retained. This observation does not solve the equivariant embedding problem for a prescribed varying quotient.

For example take $b=4$, $h=n=1$, $r=17$, $s=41$. Then $U=\mathbf Q(\sqrt{17})$. Passive examples are $p=577$ for $t=1$ and $p=7393$ for $t=7$. These illustrate splitting, without the large local degree or all precision requirements.

## 3. A genuine central character and the limit of its use

For any of these CM fields there are continuous characters $\psi:\Gamma_F\to1+2^M\mathbf Z_2$ unramified outside two with $\psi^j=\psi^{-1}$ and nonzero logarithmic inertia at every dyadic place. Here $M$ may be arbitrarily large.

*Proof.* Use the minus part of $\bigoplus_{v\mid2}F_v$ under $j$. At fixed places it has local dimension $f_v/2$, and at exchanged pairs it is the graph of minus transport. Choose a rational $2$-adic linear functional on this minus part nonzero on every summand, extend by zero on the plus part, and apply it to the local logarithms of units. For a global unit $u$, $u/j(u)$ is a root of unity by the absolute values in every embedding and Kronecker's theorem. Thus the functional kills global units. By the idèle class exact sequence the local unit image in the abelian group unramified away from two has finite index, with quotient controlled by the class group. Extend the additive functional by dividing its value on a fixed multiple by that multiple. It remains anti-invariant by uniqueness. Scale into $2^M\mathbf Z_2$, $M\ge2$, and exponentiate. This proves the assertion and gives trivial reduction at any requested finite depth after scaling. $\square$

This is a full one-dimensional algebraic image, not density in the whole Levi. At the selected passive primes [§123](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L90663-L90680) also prescribes a particular nonunit-in-complex-absolute-value Frobenius character $q^{\langle\omega,\rho_\pm\rangle}$. The above functional has no such interpolation guarantee. In fact a unitary algebraic anticyclotomic Hecke character cannot give this value at even one such unramified prime under algebraic comparison. The exponent is nonzero since all external positive coroots pair positively with the omitted weight and internal ones pair to zero. This is a useful falsification test for substituting a geometric central character at the crossing.

The manuscript uses a **marked limit** character instead. [The character-germ hypotheses](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L90371-L90421) include dimension $1+|Q|+d/2$ and a class group condition. [The unit equations](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L90472-L90508) retain limiting slot coordinates. In particular a physical center reading can be a fourth power. At an equivariantly marked limit with a sufficiently small lifted character $\psi_0$, one can make the central part anti-invariant by
$$
 \psi_{\rm anti}=\exp\big((\log\psi_0-\log\psi_0^j)/2\big).
$$
This loses at most one binary digit on a deep logarithmic lattice. It preserves all already reciprocal passive prescriptions, including those on a fixed power of the character by linearity of logarithms. It does not preserve arbitrary slot equations unless they are transported too. Neither the unit rank nor the existence of an action on the marked limit follows from the global character construction.

## 4. Local and marked equivariance audit

### Torus, Borel and full rank

Use $\theta=-w_L$ on the based internal system. It permutes the internal positive roots and exchanges the external half-spins. One can use a Chevalley involution composed with the longest internal representative. With the standard Chevalley signs the simple Weyl representatives are fixed by the involution and the square of the longest representative is $(2\rho_L^\vee)(-1)=1$, since $\rho_L^\vee=(4,3,2,1,0)$ lies in the $D_5$ coroot lattice. Equivalently use the induced action on conjugacy classes. One must transport root-vector signs along with roots.

On an exchanged local pair choose the first torus input and transport the second by $j$ and $\theta$. At a hypothetical fixed place $v$, the logarithmic torus inputs are equivariant linear maps
$$
 F_v^+\longrightarrow\mathfrak t^{\theta=1},\qquad
 F_v^-\longrightarrow\mathfrak t^{\theta=-1}
$$
after extending coefficients, where the source eigenspaces are for $j$. Here both source dimensions over $\mathbf Q_2$ are $f_v/2$. The target dimensions are four and two. The internal opposition negates one coordinate and the center is negative. Thus the **inertia element itself must not be required fixed**. A fixed input has zero anti-invariant logarithm and cannot have torus-dense powers. Taking a local unit logarithm with both components nonzero instead allows its image to be any toral logarithm over the coefficient field. Avoid the countable character hyperplanes and exponentiate deeply. On embedding coordinates the involution pairs embeddings freely, so the vector of derivatives at one member can be arbitrary with the other transported. Avoiding rational root values there is simultaneous with the dense-power condition by Baire on a sufficiently small ball. These are locally analytic characters via local reciprocity. They need not be Hodge–Tate.

On exchanged pairs the dense Borel input can also be produced locally. For each simple internal character choose a nonzero degree-one class. By nontriviality and cyclotomic exclusion, local duality and Euler characteristic give dimension $f_v$. Lift the cocycle on the abelianized unipotent radical successively through root heights. Each obstruction lies in a sum of $H^2$ for the higher root characters, zero by the same exclusion. The algebraic closure surjects onto the torus. Missing any simple unipotent quotient would make its cocycle algebraically split over the torus, hence a coboundary. Distinct weights and generation by simple roots now give the full internal Borel. Torus contraction makes the unipotent entries small. Transport to its mate. This is a local existence statement, independent of whether the two local maps are restrictions of one global solution.

At passive pairs transport the small internal regular nilpotent and $q^{\rho_+}$ to their partners. The relation $\mathrm{Ad}(F^{\rm ar})N=qN$ persists, and $\theta\rho_+=\rho_-$. Taking $p$ sufficiently close to one in §2 and shrinking inertia puts the pair in the identity congruence ball. At moving pairs one may likewise transport an element separating the weights of both minuscule labels, since the labels interchange. A torus element **fixed** by $\theta$ would have omitted character of square one and cannot have dense powers. Regular separation is required on moving Frobenius, not on the passive principal specialization.

The [maximal-rank construction](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L90580-L90623) starts with free tuples. On a free group with swapped pairs of generators assign one generator an arbitrary sufficiently small torus or root-group element and its mate the transported element. Use a spanning list of logarithms for the Levi, and each external root group at parameter $z$ with its transported partner. This gives Zariski density in the Levi projection at zero and the full group at one, with constant trivial reduction on the new generators. Indeed small root elements have powers dense in the corresponding algebraic root groups, and the same construction gives all translations in the contracted special fiber. This proves full rank for the added free data. On old generators an equivariant lift still requires the given residual quotient, its kernel and all frame choices to admit the prescribed action. A necessary check is conjugacy of the transported residual tuple to the original one with both minuscule labels exchanged. For a fixed marked relation $w=1$ one must check the transported word too. Adding fresh generators cannot repair an incompatible old relation.

### Geometric ends, measurements and precision

[Simultaneous preparation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L89905-L89939) writes the geometric input as $[R\beta,\epsilon^{1/2}]$ with labels $[a_\tau+\rho,1/2]$. [The lattice correction](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L89960-L90013) chooses opposite $z_\tau$ for conjugate embeddings. The folded end permits $\beta=1$. The cyclotomic character is fixed by conjugation and its chosen square root is fixed as well. Thus one must transport the algebraic labels by opposition with their chamber realignment, leaving the last coordinate unchanged. This is compatible at the level of paired highest weights. It does not prove an isomorphism of the labeled Galois representations or a fixed integral lattice. In particular the irrational Sen condition of [§118](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L79973-L79980) at the crossing excludes importing the geometric cocharacters there.

Here are the exact functorial conclusions for a covariant symmetry.

1. At invariant levels the map on finite adelic double cosets induced by the field and physical group automorphisms transports each correspondence by a bijection of its cosets. On chains this commutes with the differential, level sums and the relabeled spherical and ordinary operations. This follows by applying the bijection to each summand, including coefficient transport. It is integral. For an ordered multi-leg or plectic word test, the marking of **each** local factor, leg, coefficient lattice, evaluation and coevaluation must travel with it. Tensor permutation and contraction commute with such isomorphisms on finite free modules, by checking pure tensors. A trace on one diagonal group element does not assert that the original independent-leg arithmetic operation is the transported one.
2. Close a finite probe list under the involution. The induced permutation of two-term probe cones has the usual Koszul signs and preserves total homological degree. [The probe lemma](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L54933-L54963) permits adjoining unscaled probes by primary selection and restricting to smaller interior discs. It does not identify two different primary primes. The [marked products and local tests](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L80028-L80071) and [actual jet hypotheses](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L96130-L96160) still require compatible actions at every cutoff. A fixed ultrafilter on indices cannot simply be assumed invariant under swapping disjoint stage pairs. Indeed a transversal and its complement would have equal membership. One should organize invariant data at each index or prove independence under transport to the other ultrafilter.
3. At the ordered toral center the spectral idempotents transform by substitution in their interpolation polynomials, once the matrices and distinct eigenvalues have been transported. This works rationally with fixed denominators at a separated point. Before division, the integral jet identities and the full tester comparison are additional input. The [weight and cut rules](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L96231-L96269) then send an external pair to the opposite pair with source still source and target still target in the transported orientation. No perfect-duality shift enters. This is covariant transport of absolute chains, unlike [ordinary patch duality](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L55545-L55565), which has a relative target.

The field examples and free generator construction do not yield a stable marked quotient $\Pi$ with these arithmetic identifications. In particular the proof of [independent cyclotomy](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L52442-L52485) solves embedding problems with disjointness and local prescriptions. It does not impose conjugation equivariance on all their solutions. At two, integral averaging over an involution is unavailable.

### The two tangent families

The external modules $W_+$ and $W_-$ have opposite central characters. For an equivariant point, transport of cochains with the local conditions gives $K_+(U)\simeq K_-(U)$ and the corresponding isomorphism on obstructions. With the strict vanishing used in [the disk argument](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L90746-L90799), both dimensions are $c=16f$. On the **whole** tangent space their sum has dimension $2c$. Taking invariants would replace it by the graph of an isomorphism of dimension $c$, destroying the independent positive and negative factors of the measured cone. The fixed condition is on the point and the diagram, not a restriction of the comparison to invariant deformations.

At the level of differentials one may transport a positive $2c$-row matrix to its negative counterpart by invertible column change and row permutation with nonzero scalings. All maximal minors then correspond. For example Vandermonde rows at $1,\ldots,2c$ pass the two tests simultaneously. This proves consistency at the linear level only. [The actual avoidance argument](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L90810-L90840) moves the point for each cut on the unrestricted analytic family. A nonzero minor there need not stay nonzero on a fixed subfamily, as $x-y$ under interchange illustrates. To use that proof equivariantly one must exhibit nonvanishing of each positive minor somewhere on the **same irreducible invariant-point family**. Then a finite intersection works and the negative tests follow by transport. No further independent nonvanishing proof for negative cuts is needed.

## 5. The exchanged-site replacement

Assume the [absolute and one-change package](https://github.com/jawest/langlands-atg/blob/de208b91724f7bd3280e8d659f826e62970da7a0/research/reductive-reciprocity/F4-TWO-UNRESTRICTED.md) for either site taken first, with a covariant exchanged-site symmetry on the generic weight readings as in §4. One can also work directly on the first cube pages. Retain only one calibrated ordinary Euler value $C_+=c_L$ for the two positive cut lists. Let $F_{A,\sigma}(J)$ be the alternating generic length after imposing chamber $-\sigma$ at $A$, with $J$ the positive external endpoints at $B$. Define $F_{B,\sigma}$ in the other order. Use one copy per vertex with repetitions. For an omission at the remaining site write $L$ for the sum over subsets missing that position and $U$ for the sum over those containing it, now all modulo two.

Choose one position $r$ at $A$ and its transported mate $s$ at $B$. We require involutive transport of these paired directions, or equivalently compatible choices in the two lists. Then
$$
 n=L_{A,+}+L_{A,-},\qquad c_L=L_{A,+}+U_{A,+},\qquad
 L_{A,-}=U_{B,+}\quad\text{in }\mathbf F_2 .
$$
Here $n$ is the common signed full generic length per tester weight. The third identity follows by complementing the remaining endpoints **and changing which site was cut first**. This last change is why field symmetry alone no longer proves the desired parity.

**Two-corner theorem.** In the original absolute cube use all positive external arrows except $r,s$, the internal cuts and the scalar parameters cutting the ordinary germ. Fix the endpoints at $r,s$ to $i,j$ respectively, with zero meaning negative and one positive. Write $E_{ij}$ for its total Euler length modulo two. Then
$$
 \boxed{\quad n-c_L=E_{01}+E_{10}\quad\text{in }\mathbf F_2 .\quad}
$$
In particular one equality between mixed corners suffices. It concerns only the all-positive orientation.

*Proof.* The remaining $2c-2$ arrows have one sign and $2c-2\ge c$. Off the split locus one of them is invertible throughout by [the arrow lemma](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L80731-L80751). Internal cuts and parameters isolate the point on the split locus. Thus the four Euler lengths exist by [the cube support argument](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L80944-L80989). Restore $r$ while fixing $s=1$. Filtering by the two endpoints gives $E_{01}+E_{11}$ modulo two. Taking $A$ first instead gives $U_{A,+}$ by the one-change calculation with the omitted endpoint fixed positive. Indeed after the $A$ cube the remaining internal and parameter cuts compute the generic length at each $B$ vertex, irrespective of the omitted endpoint. Similarly restoring $s$ with $r=1$ gives $E_{10}+E_{11}=U_{B,+}$. Add and use the three displayed identities. $\square$

**Sharpness for scalar cubes.** Take the structure module of the smooth neutral factor supported on the vertex of the rank-one cone, at the minimum external face of $A$ and maximum of $B$ only. Repeat over internal weights, use regular internal coordinate cuts with identity reverses, and take all external maps zero. Pair products are the restricted measured functions and the off-split tests vanish. Site interchange with complementation preserves this object. Its new scalar actions are just pullbacks of the split readings, so any equivariant congruences on those readings persist. The first $A$ change in either sign leaves only the full subset at $B$, and the first $B$ change leaves only the empty subset at $A$. Each complete ordinary Euler length is one since $c$ is even. A common even shift can match the degree of one calibrated all-positive line. The full generic length is zero, while $E_{01}=1$ and $E_{10}=0$. The symmetry fixes each mixed corner type instead of interchanging them. This example makes no claim about the separate induced-face or relative comparisons of [§118](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L80815-L80858).

## 6. Reproducible checks

This finite control verifies the two odd-conductor decomposition patterns, the minimum fixed-fiber size and the mixed endpoint calculation. The field construction and the all-degree proofs above are independent of the sample sizes.

~~~python
from itertools import product
from math import isqrt

for t,p in [(1,577),(7,7393)]:
    assert all(p % a for a in range(2,isqrt(p)+1))
    assert (p-1) % (96*t) == 0
    assert pow(p,8,17) == 1 and pow(p,20,41) == 40

def powers_of_two(m):
    seen = set()
    a = 1
    while a not in seen:
        seen.add(a)
        a = 2*a % m
    return seen

for n in range(1, 8):
    q = 3**n
    H = powers_of_two(q)
    assert len(H) == 2*3**(n-1) and q-1 in H
    assert 7*q-1 not in powers_of_two(7*q)
for h in range(1, 8):
    assert 2*(2**h) % 4 == 0

# One surviving vertex, with paired position zero at each site.
for c in (2, 4, 16, 64, 192):
    a, b = (0,)*c, (1,)*c
    flip = lambda v: tuple(1-x for x in v)
    assert (flip(b),flip(a)) == (a,b)
    E = {(i,j): int((i,j)==(a[0],b[0])) for i,j in product(range(2),repeat=2)}
    for x,y in product(range(2),repeat=2):
        degree = sum(u != x for u in a) + sum(v != y for v in b)
        assert (-1)**degree == 1
    assert (E[0,1]+E[1,0]) % 2 == (0-1) % 2
~~~

**First unresolved step.** For two individually fixed places the split-field orbit count already fails. For exchanged places the first global task is an equivariant realization of the specified finite quotient and its slot data, retaining the invariant-family minor conditions and the arithmetic action on the selected probes. Even granting that construction, the scalar package needs the mixed-corner comparison above. These are separate questions. A character with the correct transformation law cannot decide which mixed corner contributes.

