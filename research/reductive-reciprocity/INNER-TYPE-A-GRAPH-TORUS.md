# Central coupling in inner type A: replace the finite kernel by a graph torus

**Conditional research draft. Independent review pending.** This is a proposed extension of the [adjoint assembly](ADJOINT-TORUS-ASSEMBLY-REFEREE-REPORT.md), not a claim about all type A, all reductive groups, priority or verified Lean. The key distinction is between having a **connected quasi-trivial centre** and having an **adjoint derived group**. The first condition permits genuine coupling, including a derived group with nontrivial finite centre.

## 1. The class and the reduction

Let $F$ be a number field. Suppose $G$ is connected reductive with
$$
 G^{\rm ad}=\prod_i \mathrm{Res}_{E_i/F}\mathrm{PGL}_{m_i}(D_i),
 \qquad n_i=m_i\deg D_i\ge 2,
$$
where the extensions are finite separable and the $D_i$ are central division algebras over $E_i$. Assume the **whole** centre $T=Z(G)$ is a torus. Put
$$
 P=\prod_i\mathrm{Res}_{E_i/F}\mathrm{GL}_{m_i}(D_i),\quad
 S=Z(P)=\prod_i\mathrm{Res}_{E_i/F}\mathbf G_m,\quad
 M=Z(P^{\rm der})=\prod_i\mathrm{Res}_{E_i/F}\mu_{n_i}.
$$
The simply connected covering map $P^{\rm der}\to G^{\rm der}$ induces $u:M\to T$. Our hypothesis is

> **(E)** $u$ extends to an $F$-homomorphism $f:S\to T$.

**Claim.** Under (E), the two-way arithmetic classification for $G$ is obtained from the product classification for $P\times T$ by imposing **one exact character constraint on $S$**. The dual condition is an equality of determinant and torus classes, not a choice of a geometric projective lift. This applies in particular to **every quasi-trivial $T$**, including every split centre. Fix a presentation and an extension $f$ throughout.

We use the classical reading of [gln at 9924a35](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451), the precise [inner GL dossier](INNER-GL-FULL-CLOSURE.md) and [its referee supplement](INNER-GL-FULL-CLOSURE-REFEREE.md), the [torus correspondence](TORUS-FULL-CLOSURE.md) and the [restriction and product arguments](RESTRICTION-PRODUCT-CLOSURE.md). Their scopes are retained. In particular the semisimple parameter has a **decorated constituent fibre**. A geometric extension does not automatically realize every decoration.

**Proof of the group presentation.** Multiplication induces the central quotient of $P^{\rm der}\times T$ by the graph $(z,u(z)^{-1})$ for $z\in M$. Indeed the map is onto over an algebraic closure and a kernel element has first component trivial in the adjoint group. Now
$$
 G\simeq (P\times T)/j(S),\qquad j(s)=(s,f(s)^{-1}).
$$
To verify this, map $P^{\rm der}\times T$ into the right side. It is onto geometrically since $P=P^{\rm der}S$ geometrically, and the kernel is exactly the previous graph. Everything is defined over $F$. This is an isomorphism of groups over $F$, **not** an assertion that reduced norms have roots in $F$.

**Test for (E).** Put $L=X_*(T)$. By restriction-of-scalars adjunction (or equivariance on the disjoint union of embedding orbits), the restriction on the $i$th orbit is
$$
 L^{\Gamma_{E_i}}\longrightarrow (L/n_iL)^{\Gamma_{E_i}}.
$$
Thus (E) holds precisely when each specified class has an invariant integral lift. If $L$ is a permutation lattice, take orbitwise constant representatives in $0,\ldots,n_i-1$ on each stabilizer orbit. If $L$ is a direct summand of a permutation lattice, include, lift and retract. This also covers invertible lattices. The obstruction in general is the connecting image in $H^1(E_i,L)[n_i]$.

## 2. Why this is a quotient problem, not an automorphic restriction problem

The kernel $S$ is induced. Hilbert 90 and Shapiro give $H^1(F,S)=H^1(F_v,S)=1$. Outside a finite set the presentation spreads out over the integers with finite étale restriction fields; the corresponding integral torsors are trivial because the relevant finite products of local integer rings have trivial Picard group. We get surjectivity on rational, local and adelic points, with the indicated kernel. The quotient is topological by local openness for smooth surjections and the good integral assertion. No real reduced-norm surjectivity is used.

Write an ambient representation as $(\pi_i,\xi)$, with $\xi$ an automorphic character of $T$ and $\omega_i$ the central characters of the $\pi_i$. Then the exact test is
$$
       \prod_i\omega_i(s_i)=\xi(f(s))\quad(s\in S(\mathbf A_F)). \tag{A}
$$
Inflation is fully faithful, including locally. For actual automorphic occurrence one can argue by [Langlands's constituent theorem](https://publications.ias.edu/sites/default/files/on-the-notion-of-an-automorphic-representation_rpl.pdf), rather than assume an arbitrary quotient has invariant representatives. Parabolics and their Levi quotients correspond, with the same unipotent radicals and modulus characters. An inducing cusp has the same $S$-action as every constituent, since central translation is already scalar on the induced representation. When (A) holds it therefore descends as a cusp: the automorphic functions factor through the rational/adelic quotient, the constant terms are identical and the cuspidal norm modulo centre is unchanged. Conversely a cusp inflates. Normalized induction commutes with this quotient (same flag variety and modulus), and the submodule lattices agree by surjectivity. This proves both directions for arbitrary irreducible automorphic subquotients. Use [the product argument, §2.3](ADJOINT-TORUS-ASSEMBLY-REFEREE-REPORT.md#23-actual-automorphic-objects-and-multiplicities) for the ambient factors.

Algebraicity is preserved and reflected: over an algebraic closure the character lattice of the quotient maximal torus is the **saturated** kernel of restriction to $S$. The positive roots vanish on $S$. The pulled-back infinitesimal character vanishes on its Lie algebra, and so does its shift by the half-sum of positive roots. Integrality upstairs therefore detects integrality downstairs in either normalization. This is the lattice argument of [Buzzard–Gee, Lemma 5.1.2](https://arxiv.org/pdf/1009.0785#page=27); here it is applied to the toral kernel, not by assuming a nonsplit induced torus has a split filtration over $F$.

## 3. Dual equation, including conjugacy

Over the algebraically closed coefficient field let $Y$ be the union of embedding orbits of the $E_i$, and let $n_y=n_i$ on that orbit. The dual of the graph gives the equivariant map
$$
 q:\widehat P\times\widehat T\longrightarrow\widehat S,\qquad
 (A,t)\longmapsto(\det A_y)_y\,\widehat f(t)^{-1}.
$$
Its kernel is $\widehat G$: on maximal tori this is the dual exact sequence, the roots are unchanged and the kernel is connected since determinant has connected fibre. The action on the GL coordinates is permutation, not an inner twist by $D_i$. The dual derived group sits inside the kernel.

For an ambient parameter given by an induced tuple of $r_i$ and a torus cocycle $c$, the exact L-normalized test is
$$
 [(\det r_i)_i]=[\widehat f(c)]\quad\text{in } H^1(F,\widehat S)
          =\prod_i H^1(E_i,\mathbf G_m), \tag{L}
$$
where the right-hand groups mean **continuous character cohomology with trivial action on coefficient scalars**, not Hilbert 90 with the natural action on algebraic numbers. Use Shapiro on both sides. The identical class test works for local Weil parameters with the corresponding local decomposition orbits.

Here are two separate reasons why passing to classes loses nothing:

1. **Existence.** If $q$ of a cocycle is a coboundary, conjugate by an ambient element mapping to the needed correcting cochain. This places the cocycle in the kernel pointwise. One may lift any such cochain value by scalar matrices, choosing one $n_y$th root per coordinate. This is a constant change of basis, not an $n_y$th root of a Galois character.
2. **Uniqueness up to the smaller group.** If an ambient conjugator $b$ relates two kernel-valued cocycles, $q(b)$ is invariant. On every orbit of the acting group choose the same scalar root throughout that orbit. This gives an **invariant central** ambient lift of $q(b)$. Divide $b$ by it without changing the intertwining relation. The new conjugator lies in $\widehat G$.

This proves the assertion on isomorphism classes, not an equivalence with a full subgroupoid retaining all ambient automorphisms. Keep intertwiners with $q(b)=1$. Equivalently use a trivialization of the projected cocycle and morphisms respecting it. The correction works over each decomposition group as well, so local conjugacy and local labels do not acquire an extra orientation choice. Constant central changes preserve all nilpotent operators. Geometricity can be checked after a finite splitting extension in the displayed faithful matrix and torus coordinates: other algebraic representations are subquotients of tensor constructions with duals, and the de Rham condition is stable under these operations and finite extension/descent. The same central constraint leaves semisimplicity unchanged.

## 4. Matching the two equations

Via the torus dictionary, pullback by $f$ corresponds to $\widehat f$ on classes. Since $S$ is induced it has **no** everywhere locally invisible character class: Shapiro reduces this to ordinary rank-one Chebotarev. Thus if $c$ is changed by a locally invisible torus class its image in (L) does not change. It is not necessary to choose a distinguished element of the torus fibre.

At good places the determinant of each GL support is the product of its Satake eigenvalues and gives its central character by rank-one compatibility. For inner forms this is the split calculation away from the finite nonsplit set. Consequently (A) and (L) are equivalent: the good equalities determine the Galois characters by Chebotarev, and on the automorphic side they determine the Hecke characters on each $E_i$ by weak approximation. In particular (A) is an equality on **all** idèles, not just on diagonally embedded $F$-idèles. For arbitrary support constituents the good data are the same.

Take the ambient arithmetic support, actual local decorations and torus character from the factor results. Keep exactly the supports satisfying (L), including every inner minimal-string condition. Every allowed decoration then descends: it is a local constituent at each place and has the central character of the common inducing datum. Conversely every automorphic object downstairs inflates and gives these data. No additional geometric lifting of a projective representation is required in this family.

* **At finite places** the local parameter of a decoration has determinant the local central character by inner LLC, as in [the adjoint review, §4.2](ADJOINT-TORUS-ASSEMBLY-REFEREE-REPORT.md#42-determinant--central-character-including-real-quaternionic-places). The dual test is therefore valid intrinsically as well as for semisimple supports. Use the actual torus smooth comparison, including above $\ell$, and the [local restriction correction](ADJOINT-TORUS-ASSEMBLY-REFEREE-REPORT.md#22-non-galois-fields-local-wd-and-the-deligne-factor) for monodromy. At $v\mid\ell$ compare WD characters, not raw Galois restrictions to inertia.
* **At infinity** retain the actual refinement and the separate standard representative, their labelled Hodge multisets and the inner real sign rules of the factor dossiers. Central restriction agrees by local character compatibility. The corrected conjugators in §3 allow simultaneous comparison inside the dual kernel when the ambient comparison applies. Do not replace the specified comparison with equality of every refinement to the standard parameter.
* **Nonsemisimple input** keeps exactly the domains, image tests and canonical attachment rules of the factor dossiers. Determinants see semisimplification only. This is not surjectivity of the extension-to-decoration map.
* **Ambiguity and multiplicity.** The residual semisimple ambiguity at a fixed support and fixed automorphic torus character is exactly the torus localization kernel, trivial for quasi-trivial $T$. At fixed **unitary** central character the automorphic quotients modulo centre identify, with compatible Haar normalization, so the discrete multiplicities are the product multiplicities, one for the occurring discrete points. More explicitly the centre upstairs is $S\times T$ and (A) fixes its entire character once $\xi$ is fixed. For essentially unitary data untwist the real central modulus downstairs first. The same unitary identification carries the continuous direct integral with the fixed factor characters; do not assign point masses to its individual fibres. For semisimple global parameters the ambient centralizer modulo invariant centre is connected: after Shapiro it is the product of GL multiplicity-space centralizers modulo their scalars, with the torus factor cancelled. The invariant scalar correction in §3 gives the same quotient downstairs, since $Z(\widehat G)=Z(\widehat P\times\widehat T)\cap\ker q$. This is consistent with singleton intrinsic GL-type packets, not a count of all decorations sharing a weak support.

## 5. C-normalization

Put $k_i=n_i(n_i-1)/2$. There is **one** cyclotomic coordinate $d$. In the GL coordinates corrected by [Buzzard–Gee, Proposition 5.3.3](https://arxiv.org/pdf/1009.0785#page=32), the connected C-dual is
$$
 \{(A,t,d): q(A,t)_y=d^{k_y}\text{ for every }y\}.
$$
Indeed $[(g,t),\mu]\mapsto ((\mu^{n_y-1}g_y)_y,t,\mu^2)$ has the required determinant, its order-two identification is precisely the sign element paired with $-1$, and choosing a square root recovers the inverse class. The pinned action permutes coordinates of identical rank. Apply the ambient correspondence after twisting the original $\pi_i$ by $|\mathrm{Nrd}|^{(n_i-1)/2}$, leaving $\xi$ alone. Its central character picks up the $k_i$th norm power. Thus in (L) insert $\varepsilon_{E_i}^{k_i}$ on the right of the $i$th component. Use the §3 argument on $q(A,t)d^{-k}$ to correct the induced cocycle, with an invariant scalar lift **at $d=1$** for the conjugacy test. This avoids a geometric half Tate twist. The auxiliary twisted tuple need not itself be trivial on the graph: descend only after undoing the twist. Spectral assertions concern the original objects.

### Changing the extension

For another extension $f'$, the ratio $f'/f$ kills $M$, hence has the form $h\circ [n]$ on $S$, where $[n]$ raises the $i$th coordinate to $n_i$. This is because $S/M\simeq S$ by that power map. The map $[n]$ is also the restriction of the reduced norm $N:P\to S$ to the centre. Thus
$$
 (p,t)\longmapsto(p,t\,h(Np)^{-1})
$$
takes the graph for $f$ to the graph for $f'$ and acts identically on $P^{\rm der}\times T$. Describing the same downstairs representation in the new coordinates keeps $\xi$ and twists each old GL factor by the corresponding component of $\xi\circ h\circ N$ **with positive sign**, by pullback along the inverse map. The Galois coordinate is twisted by the associated rank-one character of $E_i$ from $\widehat h(c)$. Its determinant acquires precisely the $n_i$th power, as required. This follows for the semisimple support from good-place matching and uniqueness; local decorations are transported by the ordinary twisting rule for inner LLC and normalized induction. Rank-one twists commute with the C-normalization. No lift of a reduced-norm value to a scalar in the ground field was used.

## 6. Tests and limits

* **Central quotient by $\mu_d$.** For $G=\mathrm{GL}_n/\mu_d$ identify its centre with $\mathbf G_m$ by $z\mapsto z^d$. Use $f(s)=s^d$. Then the tuple consists of an ambient parameter and a character $\lambda$ with $\det r=\lambda^d$ in L-normalization. The character is retained, **not existentially discarded**. Distinct $d$th roots can give inequivalent objects even though the GL coordinate alone is identical. This is a presentation by a connected graph kernel, not surjectivity on points of the original finite central quotient.
* **Coupled ranks.** For $(\mathrm{GL}_2\times\mathrm{GL}_4)/\mathbf G_m^{\rm diag}$ identify $T$ by $s_1/s_2$. Then $\det r_1=\lambda$, $\det r_2=\lambda^{-1}$. Equivalently $\det r_1\det r_2=1$; in C-normalization the product is $\varepsilon^7$. The derived group is $(\mathrm{SL}_2\times\mathrm{SL}_4)/\mu_2^{\rm diag}$, not adjoint. This case is outside the direct adjoint-times-torus argument.
* **An obstruction to this presentation.** Let $T$ be the norm-one torus of a quadratic extension and couple $\mathrm{SL}_2$ to it by identifying their order-two subgroups. The centre of the quotient is $T$. The nonzero class in $L/2L$ is invariant but $L=\mathbf Z$ has sign action and no nonzero invariant vector. Thus (E) fails. This disproves an automatic lift for all connected centres, **not** reciprocity for that example. Disconnected centres such as that of $\mathrm{SL}_n$ for $n>1$ are also outside the claim.

**Small checks.** For $n=2,\ldots,6$, lengths $1,\ldots,5$, every cyclic shift and every residue vector, 15,294 of 71,616 tests were fixed modulo $n$; all 15,294 least-residue vectors were fixed integrally. In the two-rank test, take ranks $a,b=2,\ldots,7$, input exponents $x,y=-4,\ldots,4$ and cyclotomic exponent $t=-2,\ldots,2$. Testing the shifted sum against $(k_a+k_b)t$ recovered $x+y=0$ in exactly 1,620 of 14,580 cases, with no discrepancy. These are convention checks only.

**Review priorities.** Verify the fixed-centre spectral identification for arbitrary inner forms and the compatibility of the two normalizations for non-Galois restrictions. Keep the [general completion gate](COMPLETION-CRITERIA.md) open. Neither the full disconnected-centre reduction nor the downstream Lean theorem follows from this draft.
