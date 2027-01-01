# A field cut with an actual descent theorem

**Research draft for independent review.** The GL input is stipulated in §2. The correspondence below is restricted to the specified base-change locus, not all parameters or all automorphic representations.

## 1. Recommendation

Take the definite standard Hermitian group $U(3)$ over $F=\mathbf Q(\sqrt3)$ split by $E=\mathbf Q(\zeta_{12})=F(i)$. Start with a single cuspidal block and a $1+2$ sum. On the latter impose a parity condition on the **relative** archimedean weights. Allow arbitrary split ramification and common scalar inertia with zero monodromy at inert places.

This gives a two-direction theorem for actual representations, including an infinite two-block family that does not come by base change from $\mathbf Q(i)$. The arithmetic input is the stipulated classical reading of [gln](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean). All other inputs below are from the established literature. No conjectural general stabilization or exceptional correspondence is used.

The useful field facts are concrete.

* The CM extension has **no finite ramified place**. In particular the local problem at ramified unitary groups disappears even at two.
* The imaginary quadratic subfield identifies the real comparisons in the definite trace formula. Matching the *two labeled* weights in pairs makes the archimedean product of signs one. This removes a global occurrence calculation for a reducible parameter. A common shift of the two blocks at each embedding is harmless, as proved below.
* Compactness, the choice of spherical representations up to a determinant twist at inert places, and the restriction on the number and type of blocks do separate work. The field forces none of them.

The starting comparisons are [Pure-inner unitary, §§1–6](https://github.com/jawest/langlands-atg/blob/f7eb7df364d5cc587ea67a2630fcd8de4e7a6447/research/reductive-reciprocity/pure-inner-unitary.md), [the compact examples](https://github.com/jawest/langlands-atg/blob/f7eb7df364d5cc587ea67a2630fcd8de4e7a6447/research/reductive-reciprocity/COMPACT-UNITARY-ALL-LENGTHS.md) and [Split $G_2$, §§1–2](https://github.com/jawest/langlands-atg/blob/f7eb7df364d5cc587ea67a2630fcd8de4e7a6447/research/reductive-reciprocity/split-g2-all-places.md). The first uses a broader packet theorem and includes a compact $U(4)$ obstruction over $\mathbf Q(i)/\mathbf Q$ conditional on its packet inputs. We do not use that obstruction as an established theorem. Here the smaller unitary problem has a direct published solution to the descent step. Sections 4–6 add the normalization by a global torus character, the inverse construction and explicit tests of the scope.

## 2. Exact inputs and conventions

Write $c$ for CM conjugation and also fix a complex conjugation lifting it in $\Gamma_F$. Use geometric Frobenius, a fixed coefficient identification $\iota:\overline{\mathbf Q}_\ell\simeq\mathbf C$, and local reciprocity compatible with the GL comparison. For clarity $E,F,E_0$ here are Thorne's $F,F^+,F_0$ respectively.

**Stipulated arithmetic input.** Use [gln 19484–19517](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L19484-L19517), [22460–22477](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L22460-L22477), [24663](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L24663), [24773–24783](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L24773-L24783) and [24816–24826](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L24816-L24826). These are hypotheses on the classical objects. We need semisimple geometric reciprocity for L-algebraic isobaric sums, uniqueness, irreducible versus cuspidal, exact weights and temperedness after the indicated weight normalization, and full Frobenius-semisimple WD comparison including monodromy at all finite places. Duality, conjugation and direct sums follow on matching pairs by good places and uniqueness. Above $\ell$ use the potentially semistable WD construction. No signed Asai lift is needed here.

Use the sign of labeled weights in which a weight-zero complex parameter $(z/\bar z)^a$ has labeled integer $a$ in the chosen embedding. Equivalently use the corresponding signed Hodge–Tate weights under the exact comparison, changing the sign if using the opposite Hodge–Tate convention. The conjugate label is $-a$. In the exact GL formula the weight normalization is zero on a conjugate-self-dual cusp, since its absolute central character is trivial by conjugate duality and the normalized cusp is unitary. In odd total degree $n$, $\rho_n=((n-1)/2,\ldots,(1-n)/2)$ is integral. Distinct integral angular exponents then give regular algebraicity in the cohomological convention for the **sum**. Even-sized individual blocks need the shift below.

**Automorphic inputs.** Use Jack Thorne, [A $p$-adic approach to the existence of level-raising congruences, §4, Theorems 4.2, 4.4 and 4.5](https://doi.org/10.1112/plms.12584), [author text, pp. 18–22](https://api.repository.cam.ac.uk/server/api/core/bitstreams/7bc83f69-89c5-4372-8df4-3ac807c58e14/content#page=18). His group is the integral standard definite group for $E=FE_0$, $E_0$ imaginary quadratic, $F$ totally real, $E/F$ unramified at every finite place. Use his fixed local identifications and the corresponding hyperspecial subgroups. These results use Labesse's comparison. In particular [the published text preceding Theorem 4.5](https://londmathsoc.onlinelibrary.wiley.com/doi/full/10.1112/plms.12584) distinguishes the direct argument from invoking the full endoscopic classification.

1. [Theorem 4.2](https://api.repository.cam.ac.uk/server/api/core/bitstreams/7bc83f69-89c5-4372-8df4-3ac807c58e14/content#page=19) gives a sum of conjugate-self-dual **discrete** GL representations, unramified base change at unramified places, the actual GL component at each split place and matching infinitesimal character at infinity. Discrete constituents need not be cuspidal.
2. [Theorem 4.4](https://api.repository.cam.ac.uk/server/api/core/bitstreams/7bc83f69-89c5-4372-8df4-3ac807c58e14/content#page=20) descends a regular algebraic conjugate-self-dual cusp with ramification only over split places, spherical at the inert places, with the indicated local matches.
3. [Theorem 4.5](https://api.repository.cam.ac.uk/server/api/core/bitstreams/7bc83f69-89c5-4372-8df4-3ac807c58e14/content#page=20) descends a regular algebraic sum of two conjugate-self-dual cusps under the same ramification restriction if, over each embedding of $E_0$, each ordered pair of weights of $\Pi_i|\det|^{(n_i-n)/2}$ occurs evenly often. These weights are computed separately on the two blocks. In [the proof after Proposition 4.7](https://api.repository.cam.ac.uk/server/api/core/bitstreams/7bc83f69-89c5-4372-8df4-3ac807c58e14/content#page=22) the multiplicity is half of one plus the product of real signs. Equal labeled data pair the signs. This is where the missing implication from local data to actual occurrence is supplied. We cite the theorem with its sufficient hypothesis and do not assert its converse.

## 3. The two-direction statement

Let $F,E,E_0$ satisfy §2 and let $n\ge3$ be odd. Let $U$ be the isometry group of the identity Hermitian matrix, definite at every real place. Call a finite place of $F$ inert if it has a unique place $w$ in $E$.

**Arithmetic side.** Take an isomorphism class of semisimple geometric representations of $\Gamma_E$ with either one absolutely irreducible constituent or two of positive ranks $n_i$ summing to $n$. Require the following.

* Every constituent $R_i$ satisfies $R_i^c\simeq R_i^\vee$. At every embedding the union of the labeled integers of all blocks has no repetition.
* At each inert place the WD representation of the sum has $N=0$ and inertia acts by a single scalar character on the **entire** space.
* For two blocks, order by rank. At every embedding $\tau$ write $A_{i,\tau}$ for the decreasing list of integers in block $i$. For each $\tau_0:E_0\hookrightarrow\mathbf C$, count the pairs $(A_{1,\tau},A_{2,\tau})$ above $\tau_0$ **modulo adding the same integer to all entries of both lists**. Each class must occur evenly often.

**Automorphic side.** Take isomorphism classes of irreducible automorphic representations $\sigma$ of $U(\mathbf A_F)$ satisfying these tests.

* At every inert $v$ the representation is hyperspecial spherical up to a smooth character of the determinant $U(1)(F_v)$. Take the trivial character at almost all places.
* Form its GL base change by the explicit untwisting and Theorem 4.2 below. In the unique cuspidal support as an isobaric sum require one or two unitary cuspidal blocks, each conjugate self-dual, with the regular integral angular data and the same relative pair condition as above. The block condition is a test on a transfer **already constructed**, with no existence assumption about a partner. In particular a supercuspidal split component forces the single-block case, since a proper parabolic support, including that of a residual discrete GL block, cannot have such a local component.

**Theorem.** With the arithmetic input in §2 these two sets are in bijection. At every finite place $w$ of $E$,
$$
     \iota\,\mathrm{WD}(R|_{\Gamma_{E_w}})^{F\text{-ss}}
          \simeq \mathrm{rec}_{E_w}(\mathrm{BC}(\sigma)_w).
$$
At split places this identifies the actual local GL parameter in the chosen projection. At inert places the right side uses spherical base change and the determinant twist of §4. At infinity the compact highest weight in the chosen embedding is the decreasing combined list minus $\rho_n$. The arithmetic objects extend uniquely up to dual-group conjugacy to the ordinary unitary L-group over $\Gamma_F$ as explained in §5. No multiplicity spaces or arbitrary ramified local packets are part of the asserted bijection.

## 4. Removing scalar inertia and common weight shifts

Put $D=U(1)$. For a unitary automorphic character $\xi$ of $D$ set
$$
                    \lambda(x)=\xi(x/x^c),\qquad x\in\mathbf A_E^\times .
$$
Then $\lambda$ is conjugate self-dual, trivial on $\mathbf A_F^\times$, and corresponds to twisting on $U$ by $\xi\circ\det$. This last assertion here means the following explicit convention. At a split place use the first projection, where the character on the first GL factor is literally $\lambda_w$. At an inert place first remove the twist, apply spherical base change, and restore $\lambda_w\circ\det$. At infinity the character $u\mapsto u^b$ shifts every angular exponent by $b$.

**Extension lemma.** One can prescribe characters at finitely many inert places and arbitrary integral exponents at the real circles, keep the character trivial at every other inert place, and allow extra ramification only at a split place.

Indeed prescribe on
$$
             D(F_\infty)\prod_{v<\infty}D(\mathcal O_v).
$$
The intersection with $D(F)$ is $\mu(E)$ by Kronecker, since these norm-one units have absolute value one everywhere at infinity. At a fresh split prime of residue characteristic prime to $|\mu(E)|$, reduction embeds $\mu(E)$ in the residue units in the chosen projection. Extend the inverse discrepancy there by a residue character. The result kills the intersection and hence extends trivially over $D(F)$. The remaining quotient is discrete since the prescribed subgroup is open. Extend to the whole group by divisibility of the circle. Continuity follows from continuity on the open subgroup. At inert places $D(F_v)=D(\mathcal O_v)$, proving the assertion. This argument uses no extension of the global base field.

**Application to a scalar WD type.** At an inert place write $\alpha$ for the common inertia character, viewed by local class field theory on $\mathcal O_{E_w}^\times$. The scalar is Weil-invariant, so it gives a character of those units, for example by extending with Frobenius value one. Conjugate duality gives $\alpha^c=\alpha^{-1}$. It follows that $\alpha$ kills norms of units, hence all $\mathcal O_{F_v}^\times$ by unramifiedness. Hilbert 90 identifies the quotient of these two unit groups with $D(F_v)$ via $x/x^c$, since a uniformizer can be taken in $F_v$. Thus one can remove $\alpha$ by the prescribed determinant character, also in residue characteristic two. This proves the promised common untwist. It cannot remove a nonzero $N$, and the quotient of two distinct inertia characters survives any common twist.

**Application to weights.** Pair the embeddings above one $\tau_0$ in each relative class. In each pair shift the second list-pair to match the first exactly. Make the opposite shifts at the conjugate embeddings. These are independent circle prescriptions at the real places, allowed simultaneously with the inert prescription. For a fixed block size the passage from angular list to Thorne's $\lambda_{i,\tau}$ uses a fixed norm shift and the fixed infinitesimal-character offset $\rho_{n_i}$. Equality of lists after the common shifts gives equality of his ordered weight pairs. This checks his condition even for an even-rank block. For one block no weight pairing is required.

## 5. Proof of the theorem

**From arithmetic to automorphy.** Apply the stipulated GL correspondence to each constituent. Uniqueness and the good-place comparisons give conjugate-self-dual cusps $\Pi_i$. The exact weights give unitary angular parameters and temperedness as in §2. Use §4 to choose a common $\lambda$ so that $(\boxplus_i\Pi_i)\otimes\lambda$ has unramified local parameter at each inert place and exactly paired weights in the two-block case. Spherical GL correspondence uses both trivial inertia and $N=0$. There are no finite ramified places of the extension. Thus Theorem 4.4 or 4.5 applies, with no restriction on the split components. Undo $\xi\circ\det$ on the resulting automorphic representation. This preserves occurrence, and the compact group at infinity has the indicated highest weights. The standard positive Hermitian space is anisotropic over $F$, so there are no proper rational parabolics and the representations are cuspidal.

**From automorphy to arithmetic.** Use the extension lemma to make the inert components spherical by a global determinant twist with zero exponents at infinity. Apply Theorem 4.2 and undo the GL twist. At split places this gives the actual component under the selected projection, including at the auxiliary split prime. At inert places it gives the stated twisted spherical rule. The character making a given inert component spherical is unique. Indeed the determinant of the chosen hyperspecial subgroup is all of $D(F_v)$ by diagonal matrices in the standard unitary model. More precisely, in an unramified principal series restricted to this hyperspecial subgroup, a determinant character can occur only if trivial on the integral Borel by Iwasawa decomposition and Frobenius reciprocity. For odd $n$ the middle unitary line in the quasi-split model already maps onto $D(F_v)$ there. This argument also passes to spherical subquotients by exactness on the compact subgroup. Alternatively any two global constructions agree at the split places and at almost all inert places, so GL strong multiplicity one gives the same isobaric transfer.

Keep precisely the stated block range. Apply GL reciprocity to get the unique geometric sum and compare its weights and WD parameters. The arithmetic tests follow, since even at a twisted inert place the underlying spherical parameter has zero monodromy. The finite comparison here is the entire Frobenius-semisimple WD representation, including $N$ at split places.

**Why the inverse is single-valued on actual representations.** If two descents have the same GL transfer, at each inert place inertia determines the local determinant character via the unit quotient in §4. Remove it. The unramified base-change map is injective on spherical parameters for this unramified quasi-split group. In the usual diagonal coordinates for twisted Satake, base change sends $t\rtimes c$ to $t\,c(t)$ with eigenvalues
$$
             t_j/t_{n+1-j},\quad 1,\quad t_{n+1-j}/t_j
                      \qquad(1\le j\le(n-1)/2)
$$
where the middle $1$ is taken once. The ratios determine the twisted diagonal class up to signed permutations, exactly the relative Weyl action. Indeed twisted diagonal conjugation scales the two entries in each paired position together and changes the middle entry by a square. Taking the multiset still recovers the unordered inverse pairs, even at $\pm1$. Thus the spherical representations coincide. At split places they coincide by projection and at infinity by highest weight. The restricted tensors are isomorphic. Conversely the constructed GL transfer is unique by strong multiplicity one and its geometric partner by the stipulated input. This proves both inverses. The proof of Thorne's Theorem 4.5 also gives multiplicity one in the paired two-block construction, preserved under twisting.

**The sign and the L-group.** The argument above has not used an Asai criterion. For the Galois extension one needs an actual symmetric intertwiner. Write $r^\perp(h)={}^tr(chc^{-1})^{-1}$. In odd irreducible degree Schur's lemma forces the sign of $r^\perp=A r A^{-1}$ to be positive. In even degree $d$ apply Bellaïche–Chenevier, [Theorems 1.1–1.2 in the published paper](https://doi.org/10.1112/S0010437X11005264), with the following normalization.

Choose on $E_0$ a unitary character with infinity component $z/|z|$ (first exponent $1/2$, **not** $z/\bar z$), restricting to the quadratic character of $E_0/\mathbf Q$ on rational idèles. On idèle classes of absolute norm one the rational subgroup and infinite circle are compact and intersect in $\{\pm1\}$, as a principal multiplier with rational finite diagonal coordinates is rational. The prescriptions agree there. Extend from their product by character extension and trivially on the positive norm factor. Its pullback $\theta$ by $N_{E/E_0}$ is conjugate self-dual since the quadratic character kills norms. Now $\Pi_i\theta$ is regular algebraic in the cohomological normalization of degree $d$ because the angular shift gives half-integral first exponents. It is cuspidal and polarized. The Galois representation of Theorem 1.1 is $R_i\otimes\psi_\ell$ by good places and Chebotarev, where $\psi=\theta|\cdot|^{(1-d)/2}$ is L-algebraic. It is irreducible. Its polarization is with respect to the cyclotomic character to power $d-1$ in their conventions, since $\psi^c\psi=|\cdot|^{1-d}$. Their Theorem 1.2 gives sign $+1$ for precisely this multiplier. Cancelling the scalar character leaves the same symmetric intertwiner for $R_i$ with trivial multiplier. Applying the theorem directly to the unshifted even block would miss its algebraicity convention.

Sum the symmetric matrices to $A$. For the pinned odd unitary involution $g\mapsto\Phi\,{}^tg^{-1}\Phi^{-1}$ with $\Phi$ symmetric, send $c$ to $(A^{-1}\Phi^{-1},c)$ and $h\in\Gamma_E$ to $(R(h),1)$ in the quadratic quotient model. The conjugation identity follows from $R^\perp=A R A^{-1}$ and the square is one by symmetry. Every other choice is conjugate by block scalars, since the constituents are distinct, Schur's lemma leaves one nonzero scalar per block and every scalar has a square root. This gives the claimed L-group interpretation. It does not identify a new intrinsic WD theory of ramified unitary packets.

## 6. A field and an infinite test family

Take $E_0=\mathbf Q(i)$, $F=\mathbf Q(\sqrt3)$, $E=\mathbf Q(\zeta_{12})$. The three quadratic discriminants are $-4,12,-3$, so $|d_E|=144=d_F^2$. The relative discriminant has norm one. This replaces a ramified local problem over $\mathbf Q(i)/\mathbf Q$ at two by unramified or split places everywhere. Above each embedding of $E_0$ there are exactly two embeddings to pair.

Here is a family with both GL blocks explicit. Put $L=E(\sqrt5)$, with real quadratic direction independent of $E$. At each complex place of $L$, orient by a fixed embedding of $E_0$. Assign the angular character $(z/\bar z)^m$ or $(z/\bar z)^{2m}$ according to the sign of $\sqrt5$, with $m$ a positive multiple of $|\mu(L)|$. Use the same assignments at both embeddings of $F$. The product kills global units because each unit divided by its CM conjugate is a root of unity. Extend with trivial finite units across principal idèles and then the finite class group to a unitary character $\beta$. Put $\alpha=\beta/\beta^c$. This final operation ensures conjugate duality even if the extension chosen for $\beta$ had a class group discrepancy. It doubles the displayed exponents.

Take $\Pi_1=1$ and for $\Pi_2$ use the stipulated GL partner of $\mathrm{Ind}_{\Gamma_L}^{\Gamma_E}\alpha_\ell$, with $\alpha_\ell$ the rank-one avatar of the algebraic Hecke character (see [Johansson, Theorem 9](https://arxiv.org/pdf/1307.6478#page=8)). The two conjugate characters are distinct already at infinity by the weights. Index-two induction is therefore irreducible, geometric by finite extension and conjugate self-dual because the field involutions commute. Its labeled lists are $\{2m,4m\}$ over the chosen embedding and their negatives over the conjugate. The only possible finite ramification of the induction away from the coefficient place is over 5, split in $E/F$ since $5\equiv1\bmod4$. The WD assertion at the coefficient place follows as well by the rank-one crystalline unramified-type comparison and restriction to unramified extensions at inert places, or by constructing the same GL partner using a different coefficient prime away from the given place. Indeed the Frobenius polynomials of the two inductions agree at common good primes by the cycle formula for induction and the rank-one comparison, so uniqueness on GL applies. Thus $(0,\{2m,4m\})$ gives a regular paired $1+2$ sum. Varying $m$ gives distinct weights.

**Test against disguised base change.** At 61, completely split in $E$, choose one of the two places of $F$ and a residue character of order five on its split norm-one torus. It kills $\mu(E)$ of order twelve. Extend with zero infinity shifts and no other finite unit prescriptions by the proof of §4. Replace only $\Pi_1$ by its GL character $\lambda$. This rank-one block is ramified at just one conjugate pair over 61 and is moved by $\mathrm{Gal}(E/E_0)$. A base change from $E_0$ would be invariant. The two block ranks are different, so even the sum is not invariant. The weight-pairing argument survives unchanged.

**Test of the extra scope.** At 59, which splits in $F$ and is inert over each of these places in $E/F$, the residue norm-one group has order $60$. Choose a character of order five there at one place, trivial on $\mu(E)$, and extend as before. Twist both blocks. Their common nontrivial scalar inertia violates the literal split-ramification hypothesis of Theorem 4.5. The untwisting lemma gives actual descent. One can also shift the combined angular lists by different integers at the two real places using §4, so the literal equal-weight condition fails while relative pairing persists.

**Negative controls.** On the same field change only the rank-one angular integer to $1$ at one real place and $0$ at the other using the extension lemma. The fixed rank-two lists force any comparing common shift to be zero, so relative pairing fails despite regularity. This disproves automatic pairing from the field. It does not prove nonoccurrence. Also, at an inert place an unramified Weil part with a nonzero special-block monodromy cannot become spherical by a character twist, because tensoring by a line leaves the monodromy operator unchanged. The field condition does not remove that obstruction.

## 7. Exceptional control case — what total reality actually buys for $G_2$

The strongest clean comparison for a short project is with the **weak** standard problem. Over a number field take geometric $G_2$ maps with absolutely irreducible standard realization. On the other side take globally generic split $G_2$ cusps having an L-algebraic **cuspidal** weak standard transfer. Identify the latter by equality of almost all standard Satake classes. On these equivalence classes there is a two-way result with the stipulated GL input, independent of signature.

Here are the reasons, following the weak part of the [repository argument](https://github.com/jawest/langlands-atg/blob/f7eb7df364d5cc587ea67a2630fcd8de4e7a6447/research/reductive-reciprocity/split-g2-all-places.md).

* The rank-seven GL partner is cuspidal, self-dual and of trivial central character. At good places $\Lambda^3 V=V\oplus\mathrm{Sym}^2 V$ for the seven-dimensional module. The partial exterior-cube function therefore equals the product of the standard and symmetric-square functions. The Rankin–Selberg pole at one and holomorphy of the odd exterior-square factor there give a symmetric-square pole. The standard factor is nonzero there. See [Belt, Theorem 6.2](https://arxiv.org/pdf/1108.2200#page=45) for the odd partial exterior square and [Harris–Khare–Thorne, equation (8)](https://arxiv.org/pdf/1909.05933#page=17) for the calculation. The good parameters are already of $G_2$ type. These are the two hypotheses of [Hundley–Liu, Theorem 1.0.2](https://ems.press/content/serial-article-files/32966?nt=1#page=5), which gives a globally generic cuspidal descent with the required almost-everywhere comparison. The theorem states existence, not uniqueness of a global member.
* Conversely GL reciprocity gives an irreducible seven-dimensional representation. Density gives self-duality and determinant one, hence an orthogonal realization in odd degree. The locus of characteristic polynomials of $G_2$ type is closed, being the image of a subtorus under the finite permutation quotient of diagonal eigenvalues. It therefore contains every image polynomial. The connected unipotent radical of the algebraic closure acts trivially by irreducibility, so the exterior and symmetric powers are semisimple. [Chenevier, Theorem 4.5](https://arxiv.org/pdf/1606.02991#page=28) gives a unique $G_2$ subgroup containing the image. The invariant form is unique up to scalar, the ambient determinant can be corrected by $-I$, and automorphisms of $G_2$ are inner. This proves uniqueness up to $G_2$ conjugacy. Strong multiplicity one on GL finishes the inverse on the stated quotient.

For a concrete arithmetic source over $\mathbf Q$ use the Tate module $V_\ell$ of a non-CM elliptic curve, for example $y^2+y=x^3-x^2-10x-20$. It has nonintegral $j$ and hence no CM. Serre's open image theorem gives Zariski density in $\mathrm{GL}_2$. Then $\mathrm{Sym}^6 V_\ell\otimes\det(V_\ell)^{-3}$ is geometric and irreducible and factors through the principal $\mathrm{PGL}_2$ of $G_2$ (the seven weights of the principal cocharacter are $-3$ through $3$). This establishes nonemptiness, without claiming dense exceptional monodromy.

**A genuine field-sensitive shortcut.** For totally real $F$, [Harris–Khare–Thorne, §1.6 and Theorem 1.7(ii)](https://arxiv.org/pdf/1909.05933#page=8) starts with a globally generic cuspidal split $G_2$ representation with discrete series at infinity. It kills the smaller theta lift and gives a nonzero globally generic cuspidal lift to $\mathrm{PSp}_6$. This directly supplies a difficult cuspidality step in that direction. Complex places cannot satisfy that discrete-series hypothesis. For the explicit archimedean formula [Theorem 1.5](https://arxiv.org/pdf/1909.05933#page=7) even assumes integrable discrete series. [Theorem 1.9(iv)](https://arxiv.org/pdf/1909.05933#page=9) on the generic symplectic side produces a sum of self-dual cusps of total rank seven. The conclusion permits more than one summand. A supercuspidal transferred GL component would force one summand, a further local restriction. The field alone supplies neither that condition nor global genericity. In particular applying Theorem 1.7 to a newly obtained descent before proving its real type would reverse the hypothesis.

Thus the weak exceptional theorem gains nothing from a field restriction. A stronger route gains a theta calculation together with extra representation hypotheses. I would choose the definite unitary result for an actual inverse on individual representations. For $F_4$ the [repository endoscopic example](https://github.com/jawest/langlands-atg/blob/f7eb7df364d5cc587ea67a2630fcd8de4e7a6447/research/reductive-reciprocity/split-f4-endoscopic-existence.md) targets a specific source and occurrence. It supplies no general inverse extracting a cuspidal standard transfer from an arbitrary compact or split member. No such implication is used here.

## 8. Reproducible controls and a month of work

The script checks the discriminants, prime choices, two relative-weight tests, inverse-pair ambiguity in spherical rank three and the elliptic-curve exclusion. It does not check any trace formula.

~~~python
from fractions import Fraction
from itertools import product
from math import isqrt

assert (-4)*(-3)*12 == 12**2
for p in (5,59,61):
    assert all(p % k for k in range(2,isqrt(p)+1))
    assert pow(p-1,(p-1)//2,p) == (p-1 if p==59 else 1)
for p in (59,61):
    assert pow(3,(p-1)//2,p)==1
assert (59+1)%5==(61-1)%5==0 and 12%5

def relative(line,pair):
    return tuple(sorted(t-line for t in pair))
m=24
assert relative(0,(2*m,4*m))==relative(7,(2*m+7,4*m+7))
assert relative(0,(2*m,4*m))!=relative(1,(2*m,4*m))
for a,b in product(range(12),repeat=2):
    bc=lambda t: sorted((0,t,(-t)%12))
    assert (bc(a)==bc(b))==(a in {b,(-b)%12})
b2,b4,b6,b8=-4,-20,-79,-21
disc=-b2*b2*b8-8*b4**3-27*b6**2+9*b2*b4*b6
assert disc==-11**5 and Fraction((b2*b2-24*b4)**3,disc).denominator>1
print("field, relative weights, spherical pairs and non-CM checks passed")
~~~

A practical four-week deliverable would first freeze the odd-rank normalization and the inert determinant-character convention, then reproduce the two descent applications with the paired-weight check, then work the three prime examples and both directions at $w\mid\ell$, and finally audit the sign and the inverse on actual tensors. The proposed correspondence is deliberately limited to the hypotheses in §§2–3. The next enlargement would be descent with a **nonscalar** inert type or a third cuspidal block. Neither follows by increasing the real degree alone.

