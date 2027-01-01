# Referee report on the arithmetic classification for the Gaussian division group of degree five

## Decision and boundaries

**Accept the arithmetic implications with normalization clarifications.** This report evaluates [Division All Data, §§1–2](https://github.com/jawest/langlands-atg/blob/bb365056ff8b155b6f40f7b57b509181590e2794/research/reductive-reciprocity/FIELD-CUT-DIVISION-ALL-DATA.md#L13-L55) and [§§5–7](https://github.com/jawest/langlands-atg/blob/bb365056ff8b155b6f40f7b57b509181590e2794/research/reductive-reciprocity/FIELD-CUT-DIVISION-ALL-DATA.md#L108). The following are the precise dependencies.

* Take [§§3–4](https://github.com/jawest/langlands-atg/blob/bb365056ff8b155b6f40f7b57b509181590e2794/research/reductive-reciprocity/FIELD-CUT-DIVISION-ALL-DATA.md#L56-L107) as a **spectral input**. Namely, besides reduced-norm characters, the exact spectrum comes from the individual matrix-group tensors of simple conjugate-orthogonal cuspidal support, regular compact infinity and discrete standard component at the chosen projection of 5, with that component replaced by ordinary Jacquet–Langlands. Use multiplicity one and the independent finite packet choices there. I do not certify the trace comparison here. A weak transfer of supports alone would not yield this conclusion.
* The arithmetic forward implication, the ordinary local comparisons for both rows, and the cyclic examples need no general inverse GL hypothesis. They still use the stated spectral input when asserting actual occurrences on the division group.
* For the arbitrary arithmetic inverse in Row A it suffices to assume **regular algebraic cuspidal existence with good matching** in the stated normalization. The exact labelled weights, the pairing, regularity of the compact infinitesimal character, and all finite WD comparisons then follow. This is not a proof of arbitrary cuspidal existence. No theorem of reciprocity in other degrees is used as an extra inverse axiom.

Three points warrant explicit treatment. In odd degree the character on the real base in the BLGGT polarization convention must have negative sign. A displayed exponent in the Berger–Weiss proposition conflicts with its proof. The concrete list at 23 gives a nontrivial cubic determinant, which the draft does not claim to be trivial. Below I give a variant with trivial determinant, fixed trivial compact type and fixed projection at 5 attaining **every power of two** as the number of tensors for a single arithmetic input. I also give two inequivalent polarized realizations of the ordinary data of one reduced-norm character.

## 1. The algebra and the two projections

Let $E=\mathbf Q(i)$, $M=\mathbf Q(\zeta_{11})^+$, $L=ME$, $\pi=2+i$, $w=(\pi)$ and $a=\pi/\bar\pi$. The order of $5$ modulo $11$ is five, still five modulo sign. Thus at $w,\bar w$ the local cyclic extension is unramified of degree five. Its norm valuations are multiples of five and $v_w(a)=1$, $v_{\bar w}(a)=-1$. The two local classes are opposite of order five, so the algebra of degree five is division. No choice between arithmetic and geometric Frobenius for naming the generator changes this test. At 11 the parameter reduces into the order-twelve norm-one group of $\mathbf F_{121}$. Raising to the fifth power is bijective there, and Hensel gives a fifth root in $E_{11}$. A base element with fifth power $a$ has local relative norm $a$. Elsewhere units are norms in the unramified or split algebra. This uses the cyclic-algebra norm criterion and unramified local class field theory.

The proposed anti-involution preserves the relation because $u\bar x u^{-1}=\overline{\sigma x}$ and $\bar a=a^{-1}$. At the real place the five diagonal embeddings and the shift matrix with unit-modulus wrap realize positive adjoint. On a split matrix algebra the unitary involution is adjoint to a Hermitian form. In odd dimension any determinant class can be brought to that of $I_5$ by scaling over the base and applying local Hermitian classification, including above two (see [Jacobowitz, *Hermitian forms over local fields*](https://doi.org/10.2307/2372982) for the space classification). The signed determinant of $I_5$ is $(-1)^{10}=1$. Alternatively every nondegenerate binary Hermitian diagonal form represents every nonzero base scalar there: up to scale it is a quaternion reduced norm, surjective over a nonarchimedean local field. Successively representing one reduces classification to the determinant line. The group is quasi-split at nonsplit finite places. No assertion about uniqueness of integral lattices at two is needed.

Conjugate duality carries a test at $w$ to the contragredient test at $\bar w$. The two are not independent local slots. Geometric normalizations below use $\nu=|\cdot|$, $e=\epsilon_\ell$ corresponding to $\nu$, and $P_\tau=-\mathrm{HT}_\tau$ with $\mathrm{HT}(e)=-1$. In particular at $\ell=5$ both labelled embeddings must be retained even though the division representation is named using only $w$.

## 2. Short conditional proof for the irreducible row

Write $\rho=(2,1,0,-1,-2)$. Fix an algebraic closure comparison $\iota$ and let $B$ be semisimple geometric with the required conjugate duality and ordered exponents $a_1>\cdots>a_5$ at the chosen embedding. Geometric here includes finite ramification and de Rham at **every** place above $\ell$. Require the Frobenius-semisimplified WD object at $w$ to be indecomposable, retaining $N$. This already forces absolute irreducibility: a global decomposition over algebraically closed coefficients gives a WD direct sum of the same positive dimensions by additivity and comparison. This inference requires global semisimplicity.

1. Assume a regular algebraic cusp $\Pi$ over $E$ with good polynomials of $B$ in ordinary unitary normalization. Global strong multiplicity one applied to $\Pi^c,\Pi^\vee$ gives conjugate self-duality. The real norm exponent of its central character must be zero, so the cusp is unitary. The primary bridge for infinity is [Grobner–Raghuram, Theorem 6.3 and Remark 6.5, pp. 19–20](https://homepage.univie.ac.at/harald.grobner/papers/GLn%28D%29.pdf#page=19), using Clozel, Lemme 3.14. Regular algebraic cuspidality gives cohomologicality and essential temperedness at infinity. Unitarity removes the common real shift. In degree five the algebraic lattice is integral. Thus the complex parameters are $(z/\bar z)^{a'_j}$ for distinct integers $a'_j$. Concretely the exponents $s+l/2,s-l/2$ of $(z/|z|)^l|z|_{\mathbf C}^{s}$ are integral, and $\Re s=0$ gives $s=0$ and $l$ even. The exact $a'_j$ need not be part of the existence assumption.
2. Attach the semisimple $R=r_{\ell,\iota}(\Pi)$ by [BLGGT, §2.1, pp. 32–34, Theorem 2.1.1(1)–(3)](https://arxiv.org/pdf/1010.2561v4#page=32). Use the polarized pair $(\Pi,\omega_{E/\mathbf Q})$: the real sign is $(-1)^5$, and pullback of $\omega$ by the norm is trivial. Taking the trivial character on the base would fail this particular definition. On $\Gamma_E$ the multiplier is $e^{-4}$. The global semisimple object at good places in the question's normalization is $R e^2$. Hence $R e^2\simeq B$ by Chebotarev and Brauer–Nesbitt. Cofinite matching over $E$ suffices, and for Galois comparisons one may omit all primes over inert places since the norm sum there converges at one. Use both primes above a split prime unless the other is already known from conjugate duality.
3. At the chosen embedding let $\lambda'=a'-\rho$. BLGGT defines weight by the infinitesimal character of the **dual** of its coefficient, so use $\mu_j=-\lambda'_{6-j}$. Then
$$
 \mathrm{HT}_\tau(R)=\{\mu_j+5-j\}_j=\{2-a'_{6-j}\}_j,
 \qquad P_\tau(R e^2)=\{a'_j\}_j .
$$
Consequently $a'=a$ in order. The compact highest weight is $a-\rho$, weakly decreasing since adjacent gaps of $a$ are at least one. The conjugate list is the negative reverse. Trivial compact weight $a=\rho$ is a valid regular infinitesimal type. Confusing coefficient and compact dual reverses non-self-dual examples. For instance $a=(6,4,3,1,-2)$ gives $\lambda=(4,3,3,2,0)$ and coefficient $(0,-2,-3,-3,-4)$. Its central exponent is $12$, matching $\sum a_j$.
4. Use [Caraiani I, Theorems 1.1 and 1.2](https://arxiv.org/pdf/1010.2188#page=1) and [Caraiani II, Theorem 1.1](https://arxiv.org/pdf/1202.4683#page=1). Their CM, CSD, cuspidal and cohomological hypotheses are exactly those just obtained. The associated semisimple representation is identified by good comparison. At every finite place $u$,
$$
 \iota\mathrm{WD}_{u}(R)^{F\text{-ss}}
   \simeq\mathrm{rec}(\Pi_u)\nu_u^{-2},\qquad
 \iota\mathrm{WD}_{u}(B)^{F\text{-ss}}\simeq\mathrm{rec}(\Pi_u).
$$
BLGGT Theorem 2.1.1(4) by itself only states the coefficient-place result with Iwahori invariants. Caraiani II removes that restriction. In particular the tame irreducible test at $\ell=5$ cannot be justified by that BLGGT clause alone. Frobenius semisimplification retains both inertia and $N$; it makes no claim about the Hodge filtration or full local Galois extensions.
5. The bounded finite parameters are tempered by Caraiani I. The irreducible WD product types at dimension five have dimensions $5\cdot1$ or $1\cdot5$ for the Weil and Deligne factors respectively. Equivalently the two indecomposable WD possibilities are an irreducible Weil representation of degree five or a single length-five string with rank-four monodromy. These are exactly the discrete GL types by ordinary LLC, hence pass the assumed transfer at 5. Conversely the surviving cusps in the spectral input have these discrete types and compact angular infinity. Starting at step 2 gives the required geometric input for **each** coefficient prime, with irreducibility forced at 5, without invoking a density-one irreducibility theorem.

The required plus parity follows from localization of simple CSD parity at infinity: each angular line is conjugate-inverse with value $+1$ at $-1$, and the distinct multiplicity-one spaces cannot carry an alternating pairing. See [Mok, §§2.4–2.5](https://arxiv.org/pdf/1206.0882#page=28). At a nonsplit finite place an irreducible product type $U$ is good if for an outside lift $s$ one can solve
$$
 U(g)^t C U(sgs^{-1})=C,\qquad C^t=C U(s^2)
$$
with invertible $C$, using the full product including Deligne $SL_2$. The sign contributed by its string of length $d$ is $(-1)^{d-1}$. The good multiplicity spaces have orthogonal groups, the bad self-paired ones symplectic groups and the exchanged ones general linear groups. Hence for $t_v$ distinct good types with multiplicities $b_U$ the scalar relation is $\sum b_U x_U=0\bmod2$, with at least one odd coefficient by dimension five. By [Mok, Theorem 2.5.1(b),(c)](https://arxiv.org/pdf/1206.0882#page=32) and [Chen–Zou, Theorems 2.5.1, 2.5.5](https://arxiv.org/pdf/2008.01771#page=6), this gives $2^{t_v-1}$ choices and the determinant gives the central character under the untwisted embedding. An unramified list with $N=0$ at an inert prime has only one possible good type, the Frobenius $+1$ line. The $-1$ line fails the square test. With one global block the global scalar leaves no residual equation on the bits. The product in the draft is therefore finite and correct under the individual spectral input.

**Logical minimum.** The use of regular algebraic existence above is an object-level assumption. Merely requiring arbitrary isobaric matching would insert an unproved cuspidality step. Conversely, one can replace cuspidal existence by existence of a sum of regular algebraic CSD cusps with individually available semisimple forward matches in the same $B$ coordinates. Indeed the direct sum would equal $B$, forcing exactly one summand. Without the individual forward hypotheses this shortcut is unavailable. A formal predicate specifying good polynomials is not itself an existence theorem.

## 3. Determinants, pairing and the outside element

The determinant identities are
$$
 \det R=e^{-10}\det B,\qquad
 \det B\longleftrightarrow\omega_\Pi,\qquad
 \omega_\Pi=\omega_G\circ q
$$
in the simple row, where $\omega_G$ means the scalar central character of the tensor. The last equality follows at split places by GL central characters and ordinary JL, at nonsplit finite places by the untwisted determinant rule, or globally by good split comparison of Hecke characters. The omitted inert Euler factors have absolutely convergent nonzero ratio at one, so comparison with the zeta pole suffices. In the norm row $\det B_0=y^5$, $\det R_0=y^5e^{-10}$ and $\omega_G=\eta^5$ since scalars have reduced norm their fifth power. The ordinary WD operator never changes the determinant.

For $B^c\simeq B^\vee$ irreducible, transpose of a perfect conjugate pairing is proportional to it by Schur, with proportionality squaring to one because $c^2=1$. Odd dimension excludes the alternating case. On $R=B e^{-2}$ this gives
$$
 R(g)^t A R(cgc)=e(g)^{-4}A,\qquad A^t=A .
$$
In the $C$-group quotient use $(X,d)=(g_0 z^{-4},z^2)$. Inverting and transposing the $g_0$ component while preserving $z$ acts as $(d^{-4}\Phi X^{-t}\Phi^{-1},d)$. Thus $g\in\Gamma_E$ maps to $(R(g),e(g))$, and $c$ maps to $(A^{-1}\Phi^{-1},-1)c$. Multiplication gives square one and the displayed conjugate action. This computation avoids choosing a square-root character of $e$.

**Source correction.** In [Berger–Weiss, Proposition 2.15, pp. 11–12](https://arxiv.org/pdf/2009.13980#page=11) the numbered second item prints $\chi^{n-1}$, while the surrounding text and proof use $\chi^{1-n}$. The coordinate calculation above forces the latter for this projection. Moreover the pairing matrix written here is the inverse of their coset numerator. The draft uses the correct power. Taking $+4$ instead would already contradict determinants: $\det R(\det R)^c=e^{-20}$. For any two pairings $A,A'$ satisfying the same equation, $A^{-1}A'$ commutes with $R^c$, hence with $R$ as a group, and is self-adjoint for $A$. Polynomial square roots on the nonzero generalized eigenspaces exist over algebraically closed characteristic zero. One gives an intertwining congruence even in the mixed row. This is a statement up to geometric conjugacy of sections, not uniqueness of the underlying extensions or of forms over a smaller coefficient field.

## 4. The reduced-norm row and nonuniqueness beyond WD

By [Patrikis, Theorem 2.3.13, pp. 30–31](https://arxiv.org/pdf/1207.6724#page=30) the geometric line comes from an algebraic Hecke character $Y$. The relation $yy^c=1$ gives opposite infinity exponents, say $(a,-a)$, and kills all embedded norms. The only possible base restrictions are $1,\omega_{E/\mathbf Q}$, and the phase is trivial on $\mathbf R^\times$, so it is $1$. Local and rational Hilbert 90 give $Y=\eta\circ q$ uniquely. Conversely a character of the compact norm-one quotient has integral circle power, and its pullback is algebraic. The highest weight is $(a,a,a,a,a)$.

At every finite matrix place the determinant twist of the trivial quotient has standard list $Y\nu^j$, $j=2,1,0,-1,-2$, with zero monodromy. For the nonsplit quasi-split Borel this follows directly by restricting the absolute positive-root product to $\mathrm{diag}(x_1,x_2,u,\bar x_2^{-1},\bar x_1^{-1})$: the half modulus on the two $E^\times$ factors is $|x_1|_E^2 |x_2|_E$. Indeed absolute diagonal exponents are $(2,1,0,-1,-2)$ and the two conjugate contributions combine under the base norm. This includes ramified 2. At 5 the discrete inverse JL of $Y_w\circ\mathrm{Nrd}$ is the Steinberg twist, with the same Weil entries and a single nilpotent chain. The division character really has the latter ordinary data. The semisimple global list $B_0$ therefore cannot have all these ordinary WD objects. This only rules out globally semisimple realizations **with this good support**. A globally irreducible Row A object can have a Steinberg component too.

Let $K(q_0)$ be the two-dimensional Kummer extension of $1$ by $e$ over $E$ for $q_0\in E^\times$. Set
$$
            W(q_0)=\mathrm{Sym}^4 K(q_0)e^{-2}.
$$
For $q_0=5$ it is the restriction of the rational construction. At primes away from $\ell$ the unit Kummer part has zero image in rational $\ell$-adic cohomology, and the valuation gives the tame monodromy. At a prime above $\ell$ [Brinon–Conrad, Lemma 8.3.9 and proof, Examples 9.2.8–9](https://math.uchicago.edu/~drinfeld/p-adic_periods/Brinon%2BBrian_Conrad.pdf#page=125) show that every such extension is semistable, with crystalline locus the unit hyperplane. Thus $N=0$ exactly for valuation zero. The original WD characters $1,\nu$ are distinct on Frobenius and survive as the two diagonal entries. The induced derivation on degree four has successive coefficients $1,2,3,4$ in a suitable order, so its fourth power is nonzero in characteristic zero whenever the initial arrow is nonzero. This works for $\ell=2,3,5$ as well. Routine tensor compatibility then gives the stated inertia, Weil data and nilpotent operator for $yW(5)$ even if $y$ is ramified. Its determinant is $y^5$ since $\det\mathrm{Sym}^4 K=(\det K)^{10}$.

**A second realization.** Take $q_0=\pi/\bar\pi$. Its two valuations are $1,-1$ instead of $1,1$. At both projections these still give a full chain and away from them $N=0$. This gives the same Frobenius-semisimplified ordinary WD at every finite place and the same labelled weights as $yW(5)$. It admits the required symmetric conjugate pairing. In detail, choose compatible roots of $q_0$ on the complex unit circle. Then $c$ inverts those roots and the roots of unity. The Kummer cocycle satisfies $z(cgc)=z(g)$ for $g\in\Gamma_E$ by the two inversions, so $K(q_0)^c=K(q_0)$ in this basis. The determinant pairing on $K$ induces the symmetric invariant form on $\mathrm{Sym}^4 K e^{-2}$ and here it already supplies the conjugate form. For $q_0=5$ the same invariant form $P$ is adjusted to $P W(5)(c)^{-1}$ using the rational representation; the involution is an isometry, so this is symmetric. Tensoring by $y$ and then by $e^{-2}$ gives exactly the multiplier in §3.

These realizations are inequivalent even over the algebraic closure of coefficients. In a basis $f_1,f_0$ with $f_1$ the cyclotomic line, the two highest monomials $f_1^4,f_1^3 f_0$ span the intrinsic two-step piece. Indeed the Zariski closure contains the full one-dimensional unipotent translation group: the Kummer class remains nonzero on $\ker e$, since $H^1(\mathrm{im}e,\overline{\mathbf Q}_\ell(1))=0$ by commuting with an element acting by a nonidentity scalar. Its translation action has one Jordan block; the kernel of the square of its logarithm is this piece. After removing a common twist the two-step extension recovers the original Kummer line in cohomology. Proportional classes would have proportional valuation pairs at $w,\bar w$ by Kummer theory, impossible for $(1,1)$ and $(1,-1)$. This countertest concerns geometric extensions, not additional automorphic tensors. In particular neither the pairing nor the full WD list makes the mixed construction canonical.

## 5. The cyclic example, computed independently

Let $\theta$ be the Hecke character of $L$ obtained by pulling back the torus character in the draft through $x/\bar x$. First verify its existence. The group $\mathrm{Gal}(L/\mathbf Q)=C_5\times C_2$ is cyclic. Any additional roots of unity beyond $\mu_4$ would force a cyclotomic degree dividing ten. Degree ten leaves $11,22$ and gives the wrong quadratic subfield, and the other imaginary quadratic cyclotomic possibility is excluded too. Thus $\mu(L)=\mu_4$. The global norm-one units are precisely this group by absolute values and Kronecker. The exponents at infinity sum to zero; at the split prime above 5 the units of order four reduce into $\mathbf F_5^\times$; and all five exponents at 23 are multiples of four. Hence the prescribed data agree on the rational intersection. The finite index needed for extension follows from split valuations of fractional ideals under $I\mapsto I/\bar I$ modulo principal ones. Circle-valued characters extend over the finite quotient. These extensions are not being counted as independent spectral decorations.

The infinity conjugates are distinct for $t\ge1$, both for Hecke characters and their geometric avatars. The latter assertion follows from the labelled weights. Thus the global induction is irreducible on the Galois side by restriction to the normal subgroup and transitivity on the five distinct lines. For cuspidality a convenient precise citation is [Arthur–Clozel, Chapter 3, Theorem 4.2(e), Theorem 5.1, Definition 6.1, Theorem 6.2 and Corollary 6.5](https://www.math.toronto.edu/arthur/pdf/30.pdf#page=218). Theorem 6.2 alone states induction from cuspidal data, not automatic cuspidality. The orbit has length five here; the noninvariant case in its proof and Corollary 6.5 give a cusp. Strong base change at a split archimedean place identifies the list with the five indicated characters. Conjugate duality follows from the good factors by strong multiplicity one. Apply the forward comparison of §2 (which does not require discreteness at 5 to construct $R$) and compare good factors with the induction by Chebotarev. This also applies to the negative example before it is rejected at 5.

**Bad-place comparison.** A useful way to justify induction at coefficient places is to take a finite Galois extension containing the inducing field over which every conjugate line is crystalline. On that subgroup the restriction is a direct sum of the conjugates. The potentially semistable period module carries these summands and their permuting descent isomorphisms. The Weil action with compensating Frobenius power permutes the summands by the original cosets, and the stabilizer acts by the WD line. This is precisely induction. For a split product use the sum over places. The argument works also when a coefficient residue characteristic divides the degree. For rank one [Conrad, Proposition B.4(i)–(ii), pp. 35–36](https://math.stanford.edu/~conrad/papers/locchar.pdf#page=35) uses **arithmetic** reciprocity. Remove finite inertia first. For $\psi\circ r_{\rm ar}$ locally algebraic with monomial $\chi$, the crystalline Frobenius power is $\psi(r_{\rm ar}(\varpi))^{-1}\chi(\varpi)$ in the covariant convention. The inverse converts to geometric reciprocity, and $\chi$ cancels the algebraic correction in the avatar. Restore the finite character, which contributes its true inertia. Omitting that cancellation would give the wrong test for $\ell=5$.

* At 5 the inert degree-five extension over $w$ has residue quotient of order $781=11\cdot71$. The order of $5\bmod781$ is five. A primitive residue character therefore has five different inertia conjugates, and the transitive Frobenius action proves Weil irreducibility. In the negative case an unramified character extends by a fifth root of its uniformizer value and induction gives five unramified lines. Both have $N=0$. The positive Artin conductor exponent is five, the negative zero. Only the positive case passes.
* At 23 the five residue characters are distinct and remain so under residue Hilbert 90. They kill base elements, so all are good orthogonal lines. There are five bits with one equation. At 2 and 11 there is a single place of $M$ of degree five, respectively unramified and totally ramified. The torus is compact and the inducing character is trivial there. The local quotient of degree five over $E$ has regular representation, with conjugation acting trivially on the quotient. Only its trivial character is self-dual. In particular at 11 the parameter is **ramified** with conductor exponent four but gives one choice. At 2 it is unramified upstairs over $E_2$, again with one choice. Every other nonsplit prime is unramified for the inducing data and relative extension, hence gives one choice.
* The ordered weights are $(2t,t,0,-t,-2t)$ and subtraction gives $(2t-2,t-1,0,1-t,2-2t)$. Thus $t=1$ is the trivial compact representation. The positive tensor count is exactly $2^4=16$, the negative zero, using the spectral input. This is multiplicity one for each positive tensor.

## 6. A determinant test and an extension with prescribed fibre size

The determinant of degree-five cyclic induction is the restriction of $\theta$ to the embedded $E$-idèles. Indeed determinants of permuted basis vectors give the transfer character times the sign of the permutation action; all five-cycles have positive sign. Class field transfer is idèle inclusion. In particular an ambiguity in the extension across the finite class quotient cannot be ignored a priori. Here the determinant is determined by the unit prescriptions and the infinity type because $E$ has class number one.

For the original listed exponents at 23 the five copies of the residue torus may be identified via the common residue field of $E$ so the diagonal restriction has exponent
$$
                   0+4+8+12+16=40\equiv16\pmod{24}.
$$
This has order three. The other finite units contribute trivially on $E$, including at $5$, and infinity cancels. Thus the determinant is a nontrivial cubic character, the same for both signs when the other prescriptions match. As an additional check, $q(\pi)=(3+4i)/5$ reduces to $19+10i$ at 23, of order 24. Its sixteenth power is $11+15i$. The value of the determinant at the uniformizer idèle $\pi$ at $w$ is the inverse of the corresponding residue-character value at $q(\pi)$ by principality. It is nontrivial; the assumption that the determinant is locally unramified does not make the Frobenius value one. With the usual common orientation the two signs therefore have the same determinant and the same compact type but opposite occurrence decisions.

**Strengthening.** For every integer $b\ge0$ one can achieve exactly $2^b$ tensors on this one fixed division group for a single irreducible input, with determinant one in the $B$ normalization, trivial compact type, trivial scalar central character and **one fixed division component at 5**. This still takes the full spectral input, without the general inverse GL hypothesis. Here is a uniform construction.

Fix $t=1$ and the same order-781 unit character above $w$. Use auxiliary primes $p\equiv23\bmod44$, available by Dirichlet. They split completely in $M$ and are inert in $E$, with $Q=p+1$ divisible by four and at least 24. In the five identified norm-one residue circles choose one of the following lists modulo $Q$.

| exponent gained | exponents at the five places | distinct types |
|---:|---|---:|
| 1 | $4,4,4,4,-16$ | 2 |
| 2 | $0,0,0,4,-4$ | 3 |
| 3 | $0,0,4,8,-12$ | 4 |
| 4 | $0,4,-4,8,-8$ | 5 |

The largest difference of distinct exponents in a row is at most 20. Every entry kills $\mu_4$, and each row sums to zero, so the determinant kills every unit of $E$ and has trivial infinity. Hence it is globally trivial by Gaussian principality. These statements do not depend on the choice of extension to the finite class quotient. In particular at $w$ the restriction to $E_w^\times$ is trivial. Since the extension there is unramified, $\pi$ is a uniformizer upstairs too, fixing the entire local inducing character once its unit data have been fixed. Thus the full discrete GL type and its JL image stay fixed. The central character is trivial by §3. At every selected prime all types are good and the bit relation has rank one even for repeated types, giving the indicated exponent of two. Take $\lfloor b/4\rfloor$ rows of gain four and one further row for the nonzero remainder. For $b=0$ take none. The rest of the conductor and packet argument is unchanged. Taking trivial units instead at 5 gives a negative control with the same determinant, weights and specified auxiliary local data.

This bound is sharp per such auxiliary place since $t_v\le5$. The count measures **distinct representations in one arithmetic fibre**. It does not establish unbounded multiplicity of an individual representation. The arithmetic input varies with the desired size.

## 7. Reproducible checks and publication changes

~~~python
from collections import Counter
from itertools import product
from math import gcd, prod

assert all(next(j for j in range(1,11) if pow(p,j,11) in (1,10))==5
           for p in (2,5))
assert gcd(5,12)==1
m=(5**5-1)//4
assert m==781 and len({pow(5,k,m) for k in range(5)})==5
assert pow(5,5,m)==1
assert sum(2*k%5==0 for k in range(5))==1
assert prod(range(1,5))==24

def power(k):
    a,b=1,0
    for _ in range(k):
        a,b=(19*a-10*b)%23,(10*a+19*b)%23
    return a,b

assert next(j for j in range(1,25) if power(j)==(1,0))==24
assert power(16)==(11,15)
assert 24//gcd(24,sum(range(0,20,4)))==3

rows=[[4,4,4,4,-16],[0,0,0,4,-4],[0,0,4,8,-12],[0,4,-4,8,-8]]
for p in (23,67,199,331):
    assert p%44==23 and all(p%i for i in range(2,int(p**.5)+1))
    for gain,row in enumerate(rows,1):
        assert sum(row)==0 and all(x%4==0 for x in row)
        mult=list(Counter(x%(p+1) for x in row).values())
        assert len(mult)==gain+1
        assert sum(sum(a*b for a,b in zip(mult,x))%2==0
                   for x in product((0,1),repeat=len(mult)))==2**gain

for a in ([6,4,3,1,-2],[4,3,2,1,0],[2,1,0,-1,-2]):
    lam=[x-2+j for j,x in enumerate(a)]
    mu=[-x for x in reversed(lam)]
    ht=[x+4-j for j,x in enumerate(mu)]
    assert [2-x for x in reversed(ht)]==a
    assert sum(lam)==sum(a)
assert 1*(-1)-1*1!=0
~~~

I would add the BLGGT base character, the corrected $C$-group power, the precise cuspidality citation and the determinant calculation to the draft. The ordinary comparison throughout means Frobenius-semisimplified WD with $N$ at the finite places. The semisimple arithmetic support, the possible nonsplit local labels, and the optional mixed realizations in Row B are three different pieces of data. Only the first two enter the spectral enumeration.
