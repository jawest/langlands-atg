# Two cuspidal blocks on a definite odd unitary group

**Research draft.** The paired-data descent in §4 and the proposed sharp formula in §5 have different evidentiary status. The latter extrapolates the trace comparison to the indicated block sizes and uses compatibility of normalizations. Treat it as a deduction to referee, not as the statement of a cited theorem.

## Referee verdict and scope

The correspondence in [FIELD-CUT-ALTERNATIVES, §§1–6](https://github.com/jawest/langlands-atg/blob/9aa8ccc0f38e3f33d0309682cdccfd272602de69/research/reductive-reciprocity/FIELD-CUT-ALTERNATIVES.md#L5-L109) survives on its stated locus. Three qualifications matter. The signed integer used to order the lists is the **negative** of the pinned Hodge–Tate integer. The even block needs the half-angular twist only in the proof of the Galois sign. In comparing real endoscopic signs one must track the allocation of the weights to the two factors of the endoscopic group. The representation of the compact group alone forgets that allocation.

The paired-list hypothesis is stronger than necessary. Below I extract a parity criterion from the trace comparison in the proof of Thorne's Theorem 4.5 and the real character identities. I separate this deduction from what follows from the statement of 4.5 alone. There is a family of arithmetic examples for **each** pattern of interleavings, including zero multiplicity. For real quadratic fields the precise cut for adjoining $i$ is $d\equiv3\bmod4$ in the squarefree radicand.

All arithmetic assertions use the classical interpretation of the specified pinned GL statements. The remaining inputs are published results. There is no December input, general conjectural inner-form multiplicity formula, or assertion about three blocks. References to author versions supply page coordinates.

## 1. Statement

Let $F$ be totally real, $E_0$ imaginary quadratic, $E=FE_0$, with $E/F$ unramified at every finite place. Write $c$ for conjugation. Fix one embedding of $E_0$ and use the resulting embedding of $E$ at each real place of $F$. The degree $f=[F:\mathbf Q]$ is even. Indeed the quadratic idèle class character of $E/F$ on $-1$ has trivial finite factors and real product $(-1)^f$.

Let $n\ge3$ be odd and $G=U(I_n)$ the isometry group of the positive identity matrix. Use the hyperspecial subgroups and split projections of [Thorne, §4, (4.1), Lemma 4.1](https://api.repository.cam.ac.uk/server/api/core/bitstreams/7bc83f69-89c5-4372-8df4-3ac807c58e14/content#page=18). Fix $\ell,\iota:\overline{\mathbf Q}_\ell\simeq\mathbf C$. Take a geometric semisimple representation of $\Gamma_E$ that is irreducible or the sum of two absolutely irreducible blocks of positive dimensions totaling $n$. Require:

1. $R_i^c\simeq R_i^\vee$ separately. At each embedding the combined signed lists of §2 are regular, meaning that no entry repeats.
2. At each inert place the full Frobenius-semisimple WD of the sum has $N=0$ and one scalar inertia character on the whole sum. There is no split restriction.

Let $\Pi_i$ be the corresponding GL cusps. In the two-block case call the even-dimensional block $B$, of size $b$. Sort the combined list decreasingly at $v\mid\infty$ and let $J_v\subset\{1,\ldots,n\}$ be the positions of $B$. Put
$$
     P=\sum_{v\mid\infty}\sum_{j\in J_v}(j-1)\pmod2.
$$
One can equivalently count inversions between the two blocks, since the difference is $f\binom b2$. Reversing a list preserves the parity because $n$ is odd.

**Theorem.** The unique candidate with the specified local behavior has discrete multiplicity
$$
          m=1\quad\text{for one block},\qquad
          m=\tfrac12(1+(-1)^P)\quad\text{for two}.                 \tag{1}
$$
The candidate uses the actual GL projection at split places, the unique determinant twist of a spherical representation with the given base change at inert places, and the compact representation with highest weight the sorted list minus $\rho_n=((n-1)/2,\ldots,(1-n)/2)$. In particular for $U(3)$ count the real places where the line lies **between** the two weights of the plane. Occurrence requires and suffices that this count be even.

The objects with $m=1$ biject with the isomorphism classes of automorphic representations spherical up to determinant twist at inert places whose transfer constructed in §4 has one or two **unitary cuspidal** summands, each conjugate self-dual, with the indicated regular integral angular parameters. No parity hypothesis need be imposed on this automorphic side. All occurrences are cuspidal by anisotropy. At every finite $w$ of $E$,
$$
 \iota\,\mathrm{WD}(R|_{\Gamma_{E_w}})^{F\text{-ss}}
       \simeq \mathrm{rec}_{E_w}(\boxplus_i\Pi_{i,w}).       \tag{2}
$$
The zero in (1) excludes this tuple. It does not exclude other local choices in a larger packet. In particular no assertion about arbitrary ramified inert components is implicit.

## 2. GL normalization and the sign of a block

The relevant source is [constantterm/gln, commit 9924a35](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451). The following are hypotheses on the classical objects, not a Lean verification.

* [IsobaricReciprocityFor](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L22460-L22477) gives both existences, both uniqueness statements and irreducible iff cardinality one. [Matches and IsExact](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L19484-L19517) use the inverse of an arithmetic Frobenius lift and give tempered unitarization, weights and finite comparison. Geometric includes continuity, finite ramification and de Rham at $\ell$. Matching and uniqueness commute with conjugation, duality and direct sums by comparison at good places.
* [HasWeights](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L8448-L8452) uses the cyclotomic character to power $-h$ on a semilinear basis vector. With [complexQuasiCharacter](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L8734) and [parameterAtEmbedding](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L1767-L1771), the pair is $(w-2h,-w/2)$, acting as $(z/|z|)^{w-2h}|z|^{-w}$. Conjugate duality forces the real central norm exponent zero, hence $w=0$. Thus $a=-h$ for $(z/\bar z)^a$, and the conjugate list is the negative, reordered. At infinity the two exponent lists of a block are integral, as required by [IsLAlgebraic](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L4371). Each normalized cusp is tempered everywhere by the pinned hypothesis.
* [IsWeilDeligne](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L9545-L9547) explicitly switches to IsFontaine above $\ell$. Use [finite reciprocity](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L24663-L24665), [Corresponds](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L24773-L24783) and [WD compatibility](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L93-L101). This proves (2) with monodromy. Thorne's Corollary 4.3 by itself would not give (2) in this normalization at all inert places. Its split comparison uses the Tate-normalized correspondence.

Distinct integers for the sum give regular algebraicity since $\rho_n$ is integral. In size $d$, adding the norm shift $(d-n)/2$ to both infinitesimal lists and subtracting $\rho_d$ gives integral highest weights. In decreasing first-embedding coordinates the resulting entries are $a_j+j-(n+1)/2$. Passing to the dual weight convention reverses and negates the list. Neither operation affects equality within a fixed block. This checks the weight hypothesis of Thorne without asking that the unshifted even block be cohomological.

### 2.1. Bellaïche–Chenevier with the multiplier retained

Use the **published** [Bellaïche–Chenevier, §§1.1–1.3, (1)–(2), Theorems 1.1 and 1.2](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/D778DCD413972E114657F69ACC7BB6BC/S0010437X11005264a.pdf/the-sign-of-galois-representations-attached-to-automorphic-forms-for-unitary-groups.pdf#page=3). The early arXiv text calls 1.1 expected. In the published result, for a polarized regular cohomological cusp of degree $d$ the semisimple system matches the cusp twisted by $\nu^{(1-d)/2}$ at good primes, $\nu=|\cdot|_E$. Each irreducible factor satisfying $r^\perp\simeq r\omega^{d-1}$ has sign $+1$ for that very multiplier. Here $\omega$ is usual cyclotomic, taking geometric Frobenius to $q^{-1}$, and $r^\perp(g)={}^tr(cgc^{-1})^{-1}$ for a chosen involutory lift. Changing the multiplier in a self-twist situation could change the sign.

For odd $d$ the sign for the original block is positive by Schur and dimension. For even $d$ choose a unitary Hecke character $\theta_0$ of $E_0$ restricting to the quadratic character of $E_0/\mathbf Q$ on rational idèles and with infinity type $z/|z|$. Indeed on the norm-one idèle class group the images of the rational norm-one classes and the infinite circle are compact and intersect in $\{\pm1\}$. For the intersection, a principal multiplier whose finite components are rational scalars is fixed by conjugation and hence rational. Its real ratio on the circle must be a sign. The prescribed characters agree there. Extend from the compact product by the character extension theorem for locally compact abelian groups, and trivially on the positive norm direction. Pull back by $N_{E/E_0}$ to $\theta$. Its restriction to $\mathbf A_F^\times$ is the character of $E/F$ by norm functoriality, and $\theta^c\theta=1$.

Now $\Pi_i\theta$ is regular cohomological in even degree. The half shift $+1/2,-1/2$ at the two embeddings is crucial. Put $\psi=\theta\nu^{(1-d)/2}$. Its exponents are $1-d/2,-d/2$, both integral. It is $\psi$, not $\theta$, that needs an $\ell$-adic avatar. With geometric Frobenius, $\nu$ corresponds to $\omega$, so
$$
 \psi_\ell^c\psi_\ell=\omega^{1-d},\qquad
 (R_i\psi_\ell)^\perp=R_i^\perp\,\psi_\ell\,\omega^{d-1}.
$$
In particular [tateCharacter $j$](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L21827-L21828) is $\omega^{-j}$, matching $\nu^{-j}$ in [the twist clause](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L24790-L24796). Chebotarev identifies $R_i\psi_\ell$ with the semisimple system in 1.1. It is absolutely irreducible. The symmetric intertwiner given by 1.2 cancels to the **same** symmetric matrix for $R_i^\perp=A_iR_iA_i^{-1}$. Replacing the half shift by $z/\bar z$ would fail already in dimension two.

In the pinned transfer language [Signs.asai](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Transfers/Statement.lean#L49-L55), take the involution $s=c$, the trivial character $\mu$, and $s^2=1$. The equations become $R(g)^tJ R(cgc^{-1})=J$ and $J^t=eJ$, agreeing with $e=+1$. This checks conventions without assuming an Asai pole. With $A=\oplus A_i$, the pinned involution $g\mapsto\Phi g^{-t}\Phi^{-1}$ has symmetric $\Phi$. Sending $c$ to $(A^{-1}\Phi^{-1},c)$ implements conjugation and squares to one. Distinct constituents make the intertwiner space block scalar relative to $A$, and conjugation by block scalars absorbs these scalars by square roots. Thus the ordinary extension is unique up to dual conjugacy. No global Arthur multiplicity follows from that uniqueness alone.

## 3. No lost local choice at an inert prime

Let $D=U(1)$. For an automorphic character $\xi$ write $\lambda(x)=\xi(x/x^c)$ on $\mathbf A_E^\times$. It is trivial on $\mathbf A_F^\times$. At split places its first projection is exactly the determinant twist, and a circle character of exponent $k$ adds $k$ to both blocks' lists at the chosen embedding, with opposite shift at its conjugate.

**Global prescription.** Prescribe any integral circle exponents and arbitrary smooth characters at finitely many inert places, trivial at the rest. On $D(F_\infty)\prod_{v<\infty}D(\mathcal O_v)$ the only obstruction to killing its intersection with $D(F)$ is $\mu(E)$, by Kronecker's theorem on units. Choose a fresh split prime of residue characteristic prime to $|\mu(E)|$. Reduction in one projection injects these roots of unity into the residue multiplicative group. Extend the inverse discrepancy there by a finite character. The corrected character extends trivially across $D(F)$, then to all idèles of the torus by divisibility of the circle. It is continuous because the prescribed subgroup is open. This construction permits auxiliary split ramification, so it cannot be used unchanged in a fixed-level assertion.

**Local prescription.** For an unramified quadratic extension $K/k=E_w/F_v$ scalar WD inertia $\alpha$ is invariant under Weil conjugation. Extend to $W_K$ by choosing Frobenius value one and read its restriction to units by local class field theory. Conjugate duality gives $\alpha^c=\alpha^{-1}$ on units. Consequently it kills $N\mathcal O_K^\times=\mathcal O_k^\times$. For clarity, the residue norm is onto and the norm on each positive unit quotient is the trace of the residue extension, surjective by separability even in characteristic two. Lift successively using completeness. Hilbert 90 and a common uniformizer give
$$
 \mathcal O_K^\times/\mathcal O_k^\times
       \xrightarrow[\sim]{\,x/x^c\,} D(k).
$$
Thus the unique character accounting for the scalar is determined even on wild units. Its pullback is trivial on a uniformizer in $k$. There is no hidden unramified twist downstairs. Removing it gives spherical GL data exactly when $N=0$. This reasoning concerns WD inertia, not the raw $\ell$-adic inertia when $v\mid\ell$.

The untwisted Satake multiset is invariant under inversion. The multiplicity of $-1$ must be even. One direct check uses §2.1: at an inert place away from $\ell$ with unramified representation, an element over Frobenius acts in the L-group by $g\rtimes c$, with square $g\Phi g^{-t}\Phi^{-1}$ of determinant one. To avoid any extrapolation to $\ell$, here is a uniform argument at all inert places. The central character of the untwisted GL sum is conjugate self-dual with integral angular exponents. Its restriction to $\mathbf A_F^\times$ kills norms, so it is trivial or the quadratic character of $E/F$. At infinity it is trivial on the real line, excluding the quadratic character. This forces determinant one on the common uniformizer. The middle eigenvalue can therefore be taken equal to $1$.

In the twisted diagonal torus the square has reciprocal pairs $t_j/t_{n+1-j}, t_{n+1-j}/t_j$ and a single middle $1$. Ratios parametrize the pairs since twisted conjugation scales both entries together and changes the middle by a square. Signed permutations exhaust the ambiguity even for repeated eigenvalues $1,-1$. The unramified Satake correspondence therefore gives exactly one spherical representation. The determinant character making a twisted spherical representation spherical is also unique intrinsically. Restrict an unramified principal series to the hyperspecial by Iwasawa. A determinant type occurring there must be trivial on the integral Borel by compact Frobenius reciprocity. Its middle unitary line maps onto $D(k)$. Exactness on compact types passes the argument to subquotients. This proof includes the dyadic inert case and requires the odd middle line.

## 4. Descent and recovery using just the stated descent theorems

Use [J. Thorne, *A p-adic approach to the existence of level-raising congruences*, §4](https://doi.org/10.1112/plms.12584) with his $F,F^+,F_0$ equal to $E,F,E_0$ here. These are the exact uses:

* [Theorem 4.2, pp. 19–20](https://api.repository.cam.ac.uk/server/api/core/bitstreams/7bc83f69-89c5-4372-8df4-3ac807c58e14/content#page=19) gives a sum of conjugate-self-dual discrete GL representations, unramified transfer where spherical, actual components at split places and infinitesimal character at infinity. It does not assert cuspidality of all summands.
* [Theorem 4.4, p. 20](https://api.repository.cam.ac.uk/server/api/core/bitstreams/7bc83f69-89c5-4372-8df4-3ac807c58e14/content#page=20) gives descent for a regular algebraic conjugate-self-dual cusp with only split ramification.
* [Theorem 4.5, pp. 20–21](https://api.repository.cam.ac.uk/server/api/core/bitstreams/7bc83f69-89c5-4372-8df4-3ac807c58e14/content#page=20) gives it for two conjugate-self-dual cusps with regular algebraic sum and only split ramification if, over each embedding of $E_0$, each ordered pair of weights for $\Pi_i\nu^{(n_i-n)/2}$ occurs evenly often. Both descent theorems prescribe hyperspecial sphericity at inert places, split projections and the infinite infinitesimal character.

In the forward direction, make the common inert untwist of §3. If the lists occur in pairs modulo simultaneous translation, pair above the chosen embedding of $E_0$, then shift the second member of each pair by the required common integer. Make the opposite shift at the conjugate embedding. Section 3 realizes these prescriptions at once. Section 2 shows that the shifted lists meet precisely the sufficient hypothesis of 4.5. Apply 4.4 or 4.5 and undo the determinant twist, which is unitary and preserves the whole multiplicity space. Thus the original paired statement does not depend on the sharpening below.

Conversely make the inert representations spherical by a global determinant twist with zero real exponents. Use 4.2 and undo the corresponding GL character. At split primes, including the auxiliary prime, the cancellation is literal. At inert primes it is the spherical comparison of §3. Different auxiliary choices agree outside a finite set and give the same isobaric support by GL uniqueness (or Jacquet–Shalika strong multiplicity one with the discrete GL classification). Test the cuspidal support after decomposing any residual constituents into their shifted cuspidal strings. A nontrivial string has nonunitary shifts and fails the stated test. The accepted GL data give exactly the arithmetic sums by §2. Compact highest weight and the local uniqueness in §3 prove uniqueness of the actual restricted tensor. A supercuspidal split component rules out every proper induced support, but it is not necessary for uniqueness. These arguments distinguish uniqueness of a representation from the number of copies in the spectrum.

## 5. Extracting the exact parity from the proof

This step goes beyond the statement of 4.5. We give the details because just pairing the compact representations, or dropping a sign in twisted transfer, would lead to a different answer.

### 5.1. Which terms survive

After the inert untwist, fix the spherical tests at **all** inert primes and isolate the prescribed split representations. Our GL cusps are everywhere tempered. At infinity use the coefficient of the prescribed compact representation normalized to trace one. In [Thorne, Propositions 4.6, 4.7 and the following paragraph, pp. 21–22](https://api.repository.cam.ac.uk/server/api/core/bitstreams/7bc83f69-89c5-4372-8df4-3ac807c58e14/content#page=21) the inert identity uses hyperspecial tests, the split identity uses bounded parameters and the real identity has sign $\epsilon(v,\mathcal E,\phi_H)$. The multiplicity calculation precedes the appeal to equal weight pairs. The relevant unequal-size derivation is [Newton–Thorne I, proof of Proposition 4.6, (4.6.1)–(4.6.3), pp. 62–64](https://arxiv.org/pdf/1912.11261#page=62), using Labesse, *Changement de base CM et séries discrètes*, Propositions 3.4, 3.7, 4.11 and Théorème 5.1. Here the exceptional set of ramified inert tests in that derivation is empty. We use the comparison in the proof, not the special global hypotheses of the proposition's level-raising application.

Explicitly, independence at split places and GL support isolate the cusps. A proper residual string cannot supply the tempered good-place parameters. The regular twisted Weyl term on each surviving Levi acts by conjugate inverse transpose on each block, since the two dimensions differ. Thus:

* For one cusp the principal group and full GL Levi give coefficient one. All finite traces have the prescribed normalization and the infinite factors are signs. The multiplicity is therefore of absolute value one, hence one. Existence also follows from 4.4.
* For two cusps there are the principal group with two-block Levi (relative split-center determinant $2$) and $H=U(n-b)\times U(b)$ with full Levi (endoscopic coefficient $1/2$). There is no equal-block interchange. As in (4.6.3), the second twisted trace uses the even block with the inverse auxiliary character of the endoscopic embedding. There are no other partitions of this support. The Whittaker normalization comparison in the paragraph following (4.6.3) matters. There is no extra independently insertable Rankin–Selberg sign.

For that auxiliary character $\mu$ use [Newton–Thorne I, §§1.3–1.5, pp. 9–12](https://arxiv.org/pdf/1912.11261#page=9). One can start with $\theta$ from §2.1 and correct its inertia at inert primes by §3 with zero circle exponents. Its restriction to the base remains quadratic. Thus $\mu$ is unramified at inert places and has the same half-angular type at each oriented infinity. Its split ramification is allowed. In particular the even factor of $H$ sees the half-integral discrete parameters it needs. The embedding restores the original integral positions. No paired-weights assumption has entered.

### 5.2. The two real signs

[Newton–Thorne I, Proposition 1.6 and proof](https://arxiv.org/pdf/1912.11261#page=12) factor the local sign into a principal twisted base-change sign on $H$ and the ordinary pure-inner transfer sign from $H$ to the compact group. We need the dependence on the parameter, not a guess that both signs are positive.

**Twisted factor.** For each $U(d)$ factor this sign is constant for the bounded discrete parameters in question. To see this, compare [Mok, (2.1.9)](https://arxiv.org/pdf/1206.0882#page=9) at $\kappa=+1,\chi_+=1$ with the principal embedding in Newton–Thorne §1.5. Both send $g$ to $(g,g^{-t})$, are untwisted on $W_{\mathbf C}$, and use $(\Phi_d,\Phi_d^{-1})$ on the other coset. The half-character belongs to the *ordinary endoscopic embedding*, not this comparison. [Mok, Theorem 3.2.1(a),(b), (3.2.8)–(3.2.11)](https://arxiv.org/pdf/1206.0882#page=48), [Theorem 7.1.1](https://arxiv.org/pdf/1206.0882#page=190) identify Whittaker-normalized twisted trace with the stable sum of the quasi-split packet for these bounded real parameters. At the identity component the Arthur element is trivial and every coefficient in the sum is one.

For clarity about constants, use the same invariant Whittaker character on the twisted GL group in both comparisons ([Mok §§3.1–3.2](https://arxiv.org/pdf/1206.0882#page=41)). A change of real additive scale by $a$ conjugates the functional by $\mathrm{diag}(a^{d-1},\ldots,1)$, whose twisted conjugate differs by the central scalar $a^{1-d}$. The central character here is trivial on $\mathbf R^\times$: the $d$ angular integers on $z/|z|$ all have parity $d-1$. Thus this change does not rescale the operator. For fixed twisted datum the absolute transfer factors differ by a scalar independent of the test and spectral parameter, since they have the same relative transfer factor ([Kottwitz–Shelstad, *Foundations of twisted endoscopy*, §§4–5](https://www.numdam.org/item/AST_1999__255__R3_0.pdf)). Newton–Thorne use the trivial principal transfer factor following Labesse §4.5. This comparison only needs proportionality to Mok's normalization. Proposition 1.6 ensures the resulting scalar on the nonzero stable trace is a sign. In particular one cannot infer constancy just from the assertion that the coefficient has absolute value one.

**Ordinary factor.** By [Kaletha, *Rigid inner forms*, §5.6, Proposition 5.10](https://arxiv.org/pdf/1304.3292#page=54) the ordinary sign on a compact coefficient is the pure-inner packet pairing at $s$, up to the group sign. The explicit real discrete-series rule is [Atobe, Appendix A, Theorem A.4](https://arxiv.org/pdf/1610.07794#page=45). In descending coordinates the positive compact signature puts every position on the positive side, with labels $\delta(-1)^{j-1}$ for a common $\delta=\pm1$ according to the convention. The other compact convention reverses the common sign. The endoscopic element is negative on the even block, hence the pairing is
$$
                     \prod_{j\in J_v}(-1)^{j-1}.
$$
If the representative for the ordered datum is negative on the complementary block, this differs by evaluation at the center, again a constant independent of the weights. For the principal group $s=1$ there is no position dependence.

All constant signs agree from place to place because the pure twist, pinning and oriented archimedean auxiliary data are identified over $E_0$ as in Thorne §4. Their products are one by even $f$. Thus the principal contribution is $1/2$ and the other is $(-1)^P/2$, proving (1). This explains the qualification to the last paragraph of Thorne's proof. Equality of the total compact highest weight alone allows different $J_v$. His actual ordered-pair hypothesis preserves the allocation and suffices. The proof also shows that changing the common determinant twist cannot change the obstruction.

## 6. Which real quadratic fields work?

Let $F=\mathbf Q(\sqrt d)$ with squarefree $d>1$ and $E=F(i)$. Then
$$
 E/F\ \text{is unramified at every finite place}
          \quad\Longleftrightarrow\quad d\equiv3\pmod4.           \tag{3}
$$
Indeed $|D_E|=4|D_dD_{-d}|$ by the conductor-discriminant formula for the biquadratic field (its three nontrivial characters are the primitive quadratic characters of the three subfields). Equivalently compare the completed zeta factorization with the three quadratic functional equations. Divide by $D_d^2$ using discriminant transitivity. The norm of the relative discriminant is $16,4,1$ as $d\equiv1,2,3\bmod4$, respectively. Here $D_t=t$ for squarefree $t\equiv1\bmod4$, and $4t$ otherwise.

For a local proof, away from two the extension by $i$ is split or unramified after any base extension. At two, a squarefree $d\equiv1\bmod4$ gives split or unramified base, leaving $\mathbf Q_2(i)$ ramified. For even $d$ the other two quadratic directions $d,-d$ have odd valuation, so none of the three quadratic subfields is the unramified one. The biquadratic local extension must be totally ramified, since any nontrivial residue extension would have an unramified quadratic subfield. For $d\equiv7\bmod8$, $-d$ is a dyadic square and the place splits in $E/F$. For $d\equiv3\bmod8$, $-d$ has the unramified square class $5$ and the place is inert unramified. These square-class facts follow from odd squares modulo eight and Hensel lifting, and $X^2-X-1$ is irreducible separable modulo two.

Thus $3,7,11,15,19,23$ all work, whereas $2,5,6,13$ fail. There are infinitely many in each successful dyadic case by Dirichlet. The field gain is removal of finite ramified **extensions** and a uniform comparison at infinity. It neither forces scalar inertia of a parameter nor enforces (1). Over these quadratic fields the two shuffle parities must agree. In rank three the two extreme positions can even be interchanged.

## 7. Falsification and arithmetic realization

### 7.1. Testing the original examples

For $d=3$ the discriminants $12,-4,-3$ give $144$ as claimed. The cyclotomic field of conductor 12 has twelve roots of unity. At 61 the Frobenius is the identity and a character of order five on one split residue factor kills these roots. Correcting only the line there makes it noninvariant under $\mathrm{Gal}(E/E_0)$. The distinct block ranks exclude descent of the sum from $E_0$. At 59 the Frobenius is complex conjugation, so each of the two real-field primes is inert and its residue norm-one group has order 60. A common order-five twist is genuinely ramified and removable. The local and global extension arguments in §3 cover both prescriptions.

The draft's $L=E(\sqrt5)$ is quadratic over $E$, unramified away from 5, which splits relative to $F$. The unit argument for $\beta$ works because $u/u^c$ is a root of unity for each global unit of a CM field. The quotient $\beta/\beta^c$ doubles the exponents. The change of the line from $0$ to $1$ at only one real place leaves it below $2m,4m$ at both. Relative pairing fails, yet (1) gives **occurrence**. Changing instead to $3m$ there puts it between the weights at exactly one place and gives **absence**. Both line prescriptions can be made with no inert ramification. This is a sharp failure of any test relying on the field and local relevance alone.

### 7.2. Every shuffle is realized

Fix any field of §1 and any two ranks as there. At each oriented real place prescribe an arbitrary subset of positions of the even block. Even the *combined* descending list may be made identical at every oriented embedding.

For a block of degree $r>1$, choose a fresh prime $p$ unramified in $E$, split in $E_0$, with $p\equiv1\bmod 2r$. Primes congruent to one modulo $2r|D_{E_0}|$ suffice. The cyclic subfield $K_r$ of degree $r$ in $\mathbf Q(\zeta_p)$ is totally real since complex conjugation lies in its fixing subgroup. Every nontrivial subfield ramifies at $p$ by total ramification, so $K_r\cap E=\mathbf Q$. Put $L_r=EK_r$, cyclic over $E$ of degree $r$, CM and unramified at all inert places of $E/F$. For $r=1$ take $L_r=E$.

Choose $M$ divisible by the orders of both groups of roots of unity. At every oriented embedding of $E$ assign the distinct integers $nM,(n-1)M,\ldots,M$ to the desired positions. For each block distribute its assigned integers bijectively among the extensions of that embedding to $L_r$. Use these integers as angular exponents of $(z/\bar z)^a$. Their product kills global units by the same root-of-unity argument. Extend to an idèle class character $\beta_r$ trivial on finite units: after killing principal idèles the remaining quotient is the finite ideal class group and the circle is divisible. Put $\alpha_r=\beta_r/\beta_r^c$ and
$$
              R_r=\mathrm{Ind}_{\Gamma_{L_r}}^{\Gamma_E}
                                     (\alpha_r)_\ell.
$$
The rank-one avatar exists by pinned GL in degree one, equivalently algebraic class field theory. Distinct weights at extensions of a single embedding imply trivial stabilizer of the inducing character. Restriction is a sum over its free orbit, so the induced representation is absolutely irreducible. CM conjugation commutes with the cyclic field action and $\alpha_r^c=\alpha_r^{-1}$, giving conjugate self-duality. Finite induction preserves geometricity: after finite local extension it is a sum of de Rham characters, and de Rham descends by Galois descent on the period module. Ramification away from the coefficient prime can only occur over $p$.

For a direct coefficient-place check use [pinned Induction and ExactOperations](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L24802-L24826) in their classical reading. The labeled weights are the union over the extensions and local WD is the sum of the inductions. Inert places are unramified in $L_r/E$, so induction of the unramified rank-one WD has trivial inertia and zero monodromy there, also above $\ell$. Alternatively repeat the construction at an auxiliary coefficient prime of different residue characteristic. The good-place induction polynomials agree by the cycle formula on cosets, hence the GL cusps agree by strong multiplicity one and (2) gives the same conclusion. The final angular integers are twice the assigned ones. This proves realization for every pattern, and scaling $M$ gives infinitely many examples.

In particular identical compact representations at all real places can coexist with odd $P$. Switching two adjacent entries belonging to different blocks in just one allocation toggles the parity while preserving every combined list. This tests precisely the suppressed dependence on $\phi_H$ in the last paragraph of Thorne's proof. It does not contradict his theorem.

### 7.3. Small reproducible checks

The following Python 3 checks the field table, the two definitions of shuffle parity, complementary representatives for the endoscopic element, and all quadratic two-place allocations through rank nine. It is not a verification of transfer identities.

~~~python
from itertools import combinations, product
from math import isqrt

def disc(t):
    return t if t % 4 == 1 else 4*t

def squarefree(t):
    return all(t % (j*j) for j in range(2,isqrt(t)+1))

good = []
for d in range(2,10001):
    if not squarefree(d):
        continue
    ratio, rem = divmod(4*abs(disc(-d)),disc(d))
    assert rem == 0 and ratio == {1:16,2:4,3:1}[d%4]
    if ratio == 1:
        good.append(d)
assert good[:6] == [3,7,11,15,19,23]
assert (61%12,59%12) == (1,11)

tests = 0
for n in (3,5,7,9):
    for b in range(2,n,2):
        choices = list(combinations(range(n),b))
        for J,K in product(choices,repeat=2):
            P = (sum(J)+sum(K))%2
            inv = sum(j-i for S in (J,K) for i,j in enumerate(S))
            comp = sum(j for S in (J,K) for j in range(n) if j not in S)
            assert P == inv%2 == comp%2
            if n == 3:
                assert P == ((1 not in J) ^ (1 not in K))
            tests += 1
print(len(good), "fields,", tests, "ordered pairs of allocations")
~~~

## 8. Boundary of the conclusion

The published descent statements suffice for the draft's original one-block and paired two-block bijection. Formula (1) additionally uses the two-term comparison in the proof, the real twisted identity in Mok and the compact pairing in ordinary endoscopy. No all-place multiplicity assertion for other inert packet members follows. Distinct scalar characters on the two blocks cannot be removed by one determinant twist. A nonzero nilpotent cannot be killed by any line twist. A ramified quadratic local extension breaks both the unit-norm argument and the direct application of Thorne's §4. The real quadratic classification is exact for the specified extension $F(i)$, with no exclusion asserted for other choices of CM extension or other methods.
