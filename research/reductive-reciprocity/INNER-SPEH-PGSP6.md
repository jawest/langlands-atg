# A simultaneous PGSp₆ and inner GL₈ realization

**Research draft for independent review.** This is the automorphic counterpart of the [Spin₇ construction](INNER-SPEH-SPIN-TWINS.md), for $k=4$ in [Realizing monodromy after Jacquet–Langlands transfer](jl-monodromy/jl-monodromy.pdf). It concerns one example of **automorphic constituents**, not a cuspidal lift to the symplectic group, and not a Galois parametrization by isomorphism classes of nonsemisimple representations.

There are **exactly nine possible pairs of local parameters at five and seventeen** for geometric lifts with the prescribed almost-everywhere classes, and we realize all nine on both sides (§4). One pair also solves the inner-form matching problem. At each of those primes the ordinary quotient for the global inducing data gives the wrong monodromy. A different constituent of that same induction joins a length-three string and two singletons into a length-five string. In the spin representation this is exactly the correction from four length-two strings to two length-four strings in the inner-form problem.

## Statement and conventions

Use normalized parabolic induction, geometric Frobenius, $\nu=|\cdot|$ on the Weil group or the corresponding character via determinant, reduced norm or specified similitude. Let $S_j$ denote the centred $j$-dimensional Deligne block. Use an identification of the algebraic closure of the coefficient field with $\mathbf C$. All finite comparisons are Frobenius-semisimplified **with monodromy**.

Let $\xi$ be the order-four character with $\xi^2=\psi$ in the Spin note; use the corresponding Hecke character in the geometric convention, not an independent choice of a fourth root. Put
$$
 H=\xi^{-1}R_0,\qquad \eta=\pi_f^\vee\otimes\xi^{-1}.
$$
Thus $\det H=\varepsilon$, $\eta$ is a unitary cuspidal representation of $\mathrm{GL}_2$ with trivial central character, and $\mathrm{WD}_v(H)=\phi_{\eta,v}\nu^{1/2}$ by the normalization of §1.2 of the paper. At $q=5,17$, $\eta_q=\mathrm{St}_2(\sigma_q)$ with $\sigma_q$ unramified and $\sigma_q^2=1$. The symbol $\mathrm{St}_j$ on a general linear group refers to its Steinberg representation; twists there are via determinant.

**Claim.** There is an irreducible automorphic constituent $\Pi$ on split $\mathrm{PGSp}_6/\mathbf Q$ whose standard-module parameters $\phi_{\Pi,v}$ in $\mathrm{Spin}_7$ have the following properties.

1. For every finite $v$, the entire family of the Spin note realizes $\phi_{\Pi,v}$. The homomorphisms are conjugate on each actual decomposition group, including at three, but have distinct kernels even after every finite base extension.
2. Let $D$ be the degree-four division algebra with invariants $1/4,-1/4$ at $5,17$ and zero elsewhere. In the eight-dimensional spin representation the parameter at every finite place agrees with the intrinsic parameter of
$$
      \pi'_4\otimes(\xi^{-1}\nu^{-2})\circ\mathrm{Nrd}
$$
on $\mathrm{GL}_2(D)$, where $\pi'_4$ is from Theorem 2 of the paper. This inner representation is essentially cuspidal.
3. The archimedean infinitesimal cocharacter of $\Pi$ is $(2,1,1)$ in the standard orthogonal coordinates. This agrees with the Hodge cocharacter, including the spin normalization. There is no assertion about a canonical extension or a comparison of complete archimedean packets.

Here a standard-module parameter means the tempered inducing parameter with its positive twist included into the dual group, assigned to the **Langlands quotient**. We need only characters, parameters of $\mathrm{GL}_2$ and twisted Steinberg representations of $\mathrm{GSp}_4$. This specifies the comparison directly; it does not assume or construct a general tempered correspondence for $\mathrm{GSp}_6$. For the distinction between the representation and parameter classifications see [Silberger–Zink, Theorem 1.4 and §§4–5](https://arxiv.org/pdf/1407.6494). The automorphic existence assertion below is independent of the terminology for these parameters.

## 1. The global constituent

Use the symplectic similitude group before quotienting by scalars. In the Levi of the flag of dimensions one and two take
$$
                      \nu^2\ \boxtimes\ \nu\ \boxtimes\
                         (\eta\nu^{-3/2}).
$$
Here the two general linear factors of rank one act on successive lines and the last factor is $\mathrm{GSp}_2=\mathrm{GL}_2$. A scalar $a$ acts by $|a|^{2+1-3}=1$. Thus the data descend to the Levi of the projective group, where they are cuspidal up to character twist. Quotienting by the split scalar torus is surjective on rational and local points by Hilbert 90, and on adelic points as well (integral lifts at almost every prime). Equivalently work throughout with trivial scalar action. Denote the normalized induced representation by $I$.

Away from $5,17$, take the Langlands quotient of this standard module, including at infinity. The real exponents in the two line directions are $2>1>0$ and the central compensation on the last block makes the twist descend. The unitary modular seed is tempered: at the good places by purity, at two by its supercuspidal type, and at infinity by the weight-two discrete series. The quotients are spherical at every good finite place.

At $q=5,17$ take instead the Langlands quotient of the line-parabolic induction with data
$$
          \nu\ \boxtimes\
          \left(\mathrm{St}_{\mathrm{GSp}_4}\otimes
                    ((\sigma_q\nu^{-1/2})\circ\mathrm{sim})\right).
$$
Here the untwisted Steinberg has trivial central character and $\mathrm{sim}$ denotes the similitude. This is a standard module: there is one positive exponent, and the character on the second block compensates for it on scalars.

**Why is this still a constituent of $I_q$?** Exchange the first two characters **only in the Grothendieck group**. Indeed $\nu^2\times\nu$ and $\nu\times\nu^2$ on $\mathrm{GL}_2$ each have the determinant character $\nu^{3/2}$ and its Steinberg twist as their two factors, in opposite order. Apply induction in stages and exactness. Now group the last line with the rank-two factor. By [Gan–Takeda, Lemma 5.1(b)(ii)](https://arxiv.org/pdf/1006.3367#page=9),
$$
 \nu^2\rtimes(\mathrm{St}_2(\sigma_q)\nu^{-1})
          \ \supset\ \mathrm{St}_{\mathrm{GSp}_4}
                             \otimes(\sigma_q\circ\mathrm{sim}).
$$
Twisting by $\nu^{-1/2}$ via similitude acts on the last rank-two block by $\nu^{-1/2}$ via determinant and leaves the first line unchanged. This gives exactly the input $\mathrm{St}_2(\sigma_q)\nu^{-3/2}$ required above. Induce back with the exterior line $\nu$, then take the quotient. This proves occurrence as a subquotient, without assuming a singular intertwiner is invertible.

The restricted tensor product of these local choices is automorphic by [Langlands, *On the notion of an automorphic representation*, Lemma 1 and Proposition 2](https://publications.ias.edu/sites/default/files/on-the-notion-of-an-automorphic-representation_rpl.pdf). The lemma permits local constituent choices spherical almost everywhere; the proposition supplies automorphy, not just common unramified support. This argument does **not** place $\Pi$ in the discrete spectrum.

## 2. Computing the two dual representations

For a line-line-plane Levi write $\chi_1,\chi_2,\tau$ for the two characters and the two-dimensional parameter. The similitude on the dual side is $\chi_1\chi_2\det\tau$. The vector and spin formulas are
$$
 \begin{aligned}
 \mathrm{vec}&=\chi_1\oplus\chi_1^{-1}\oplus\chi_2\oplus\chi_2^{-1}
                       \oplus\mathrm{Ad}^0\tau,\\
 \mathrm{spin}&=\tau\otimes(1\oplus\chi_1)\otimes(1\oplus\chi_2).
 \end{aligned}
$$
Indeed use the torus with primal entries $t_j,\mu/t_j$ for $j=1,2,3$. For dual coordinates $x_1,x_2,x_3,z$ the vector weights are $1,x_j^{\pm1}$, spin weights $z\prod_{j\in J}x_j$ over subsets $J$, and similitude $z^2x_1x_2x_3$. The plane weights are $z,zx_3$. Restricting characters on a maximal torus determines the algebraic Levi representations, hence the formulas include the Deligne operator. For just one line, use the same computation with vector remainder the five-dimensional orthogonal representation of the second block and spin remainder its four-dimensional spin representation. For the ambient dual groups and spin convention see [Chenevier–Gan, §§2, 3.3, 6.1](https://arxiv.org/pdf/2510.21169).

Thus away from $5,17$ the formulas give
$$
 \begin{aligned}
 \mathrm{vec}&=\nu^{\pm2}\oplus\nu^{\pm1}\oplus\mathrm{Ad}^0\phi_{\eta,v},\\
 \mathrm{spin}&=\bigoplus_{j=0}^3\phi_{\eta,v}\nu^{j-3/2},
 \end{aligned}
$$
where $\nu^{\pm a}$ denotes the sum of both indicated characters. At $q=5,17$ the Steinberg block has principal Deligne group: its spin representation is $\sigma_q\nu^{-1/2} S_4$ and its vector is $S_5$ (take the primitive exterior square with the similitude removed). Compare the twisted Steinberg calculation in [Gan–Takeda, Theorem 8.3(v)](https://arxiv.org/pdf/1006.3367#page=15). Hence the new pair is
$$
          \mathrm{vec}=S_5\oplus\nu^{\pm1},\qquad
          \mathrm{spin}=\sigma_q S_4\otimes(\nu^{-1/2}\oplus\nu^{1/2}).
$$
The similitude is one in both calculations. The original pair, if used at $q$, would have Deligne lengths $3,1,1,1,1$ and $2,2,2,2$. The two pairs have identical underlying Weil actions in Weil–Deligne coordinates, but different nilpotents.

## 3. Checking the lift, not just the vector

The representation of the Spin note in vector dimension eight for $\mathrm{Spin}_8$ is the spin representation for the stabilizer $\mathrm{Spin}_7$ by triality. The twist there is exactly $\theta^{-1}=\xi^{-1}\varepsilon^{-2}$. The comparison to the inner representation therefore follows directly from Theorem 2. We still have to check equality in $\mathrm{Spin}_7$, not merely equality after an eight-dimensional representation.

Away from the two special primes, in the Frobenius-semisimplified comparison one may discard the triangular extensions. At two the even corrections and scalar class split locally, and elsewhere the datum is unramified or crystalline with zero monodromy. For the latter assertion one may use exactness on crystalline representations and pass to the semisimple Frobenius in the common semidirect product of §6 of the Spin note: a semisimple element is conjugate into its Levi (on the additive radical, the component fixed by the Levi element would otherwise give a commuting nontrivial unipotent part). The resulting algebraic map from $\mathrm{GL}_2$ sends $h$ with $\delta=\det h$ to the diagonal action in §6 of the Spin note. Its vector representation is
$$
                      \delta^{\pm2}\oplus\delta^{\pm1}\oplus\mathrm{Ad}^0 h .
$$
Compare with the dual Levi map for $(\delta^2,\delta,h\delta^{-2})$. These vector representations are isometric over the algebraic closure by their irreducible constituents and invariant pairings. The isometry may be taken special by changing its sign in odd dimension. Lift it to Spin. The remaining central discrepancy is an algebraic character $\mathrm{GL}_2\to\mu_2$, trivial by connectedness. Apply this to $h=\phi_{\eta,v}\nu^{1/2}$, so $\delta=\nu$. This also handles the ramified seed at two, where checking traces of unramified Frobenius would be inadequate.

At $q=5,17$ remove the shear by the local conjugation of §5 of the Spin note. The four-dimensional block $L$ there is $\sigma_q\nu^{-1/2}S_4$: it is one string, with endpoints determined by the two seed twists $H(-2)$ and $H$. Its even exterior action twisted by $\nu$, less the fixed line, gives $S_5\oplus\nu^{\pm1}$. The vector isometry again lifts. The remaining difference is an unramified quadratic character since inertia acts trivially on the Weil part and the Deligne group is connected. The spin traces on a Frobenius lift with trivial Deligne coordinate agree and are nonzero: both are $4\sigma_q(\mathrm{Frob}_q)(q^{1/2}+q^{-1/2})$. This rules out the negative sign.

At infinity the plane has infinitesimal exponents $\pm1/2$ before the inducing twist. The vector weights are therefore $0,\pm1,\pm1,\pm2$, the same as those of the seven-dimensional Galois representation; the spin weights are $-2,-1,-1,0,0,1,1,2$. The sum $2+1+1$ is even, as required in the cocharacter lattice of $\mathrm{Spin}_7$.

## 4. Three local choices, nine global profiles

There is a third possibility between the extremes of §§1–3. At either special prime put $\sigma=\sigma_q$. The vector and spin columns give the **full** parameters after applying the two representations. The letters distinguish the original quotient, a middle quotient and the joined quotient.

| Type | Vector | Spin, with common factor $\sigma$ suppressed |
|---|---|---|
| O | $S_3\oplus\nu^{\pm1}\oplus\nu^{\pm2}$ | $(\nu^{\pm3/2}\oplus\nu^{\pm1/2})\otimes S_2$ |
| M | $S_3\oplus(\nu^{\pm3/2}\otimes S_2)$ | $S_3\oplus S_1\oplus(\nu^{\pm1}\otimes S_2)$ |
| J | $S_5\oplus\nu^{\pm1}$ | $\nu^{\pm1/2}\otimes S_4$ |

**Profile theorem.** Each of the nine ordered pairs of rows at $5,17$ occurs for an automorphic constituent of $I$, with the same local choices as before everywhere else. Each admits a geometric $\mathrm{Spin}_7$ realization, crystalline at three. Conversely, no other pair of Frobenius-semisimplified parameters there can occur for a continuous $\mathrm{Spin}_7$ representation of $G_{\mathbf Q}$ over a finite extension of $\mathbf Q_3$, unramified almost everywhere, with the given almost-everywhere Frobenius classes. This counts parameter pairs, not all automorphic representations or enhancements. Only J,J matches the specified inner form everywhere.

### 4.1. The middle quotient

In the first two line factors of $I_q$ take the Steinberg constituent of $\nu^2\times\nu$. The resulting induction is
$$
      (\mathrm{St}_2\nu^{3/2})\ \rtimes\ (\eta_q\nu^{-3/2}).
$$
This is a standard module for the two-plane parabolic, with positive exponent $3/2$ and trivial total central character. Its Langlands quotient is a subquotient of $I_q$ by exactness. Its Levi differs from those for O and J: the parabolics stabilize respectively a two-plane, a line inside a two-plane, and a line. Thus the three standard triples are distinct by Langlands classification.

For the dual Levi with two-dimensional parameters $B,C$ in that order the torus calculation of §2 reads
$$
   \mathrm{vec}=B\oplus B^\vee\oplus\mathrm{Ad}^0 C,\qquad
   \mathrm{spin}=(1\oplus B\oplus\det B)\otimes C.
$$
Substitute $B=\nu^{3/2}S_2$, $C=\sigma\nu^{-3/2}S_2$ and use $S_2\otimes S_2=S_3\oplus S_1$. This proves the M row. Langlands's result in §1 now gives all nine distinct automorphic constituents.

### 4.2. Simultaneous geometric realization

There are two independent adjustments. Write $y_q$ for the coefficient of $x^2E_{10}$ in the even correction to the local logarithm in §4 of the paper, using the seed-normalized tame coordinate. Choose $y_q=1$ for J and zero otherwise. Section 5 of the paper supplies one global first correction with these restrictions and the crystalline condition. There is no higher equation in length four. Independently put $c=d_5\kappa_5+d_{17}\kappa_{17}$ in the shear of the Spin note, with $d_q=1$ for M and zero otherwise. The determinant pairing, fixed spinor, Clifford lift and crystallinity arguments use neither the nonvanishing of $y_q$ nor the affine constraint on $c$.

For O we recover the Levi map of §3. For J we have the joined string there. For M the local correction is split, so that $L=P\oplus R$ with $P=H(-2)$ and $R=H$. The shear on $L\oplus L^*$ joins the two middle twists $H(-1),H$ by a nonzero scalar Kummer extension. Thus the middle two strings give $\sigma(S_3\oplus S_1)$ and the outer two stay unchanged. In vector dimension seven the bivector in $\bigwedge^2 R$ acts from exponent $-2$ to $-1$ and from $1$ to $2$ by nonzero maps, and kills the adjoint summand. Indeed it wedges the scalar into $\bigwedge^2 R$, and $\bigwedge^2 P$ into top degree; mixed wedges already use a vector of $R$. This gives M. As in §3 the vector isometry lifts and the spin trace at Frobenius rules out a central sign: the displayed M expression after removing $\sigma$ has strictly positive trace there.

Here is an elementary rank check. Order a basis of $L$ so the logarithm sends successive basis vectors forward with coefficients $1,y_q,1$. Add exterior multiplication by $d_q e_2\wedge e_3$ on spinors (zero-based indices, up to the nonzero normalization of the bivector). On $L\oplus L^*$ use the dual negative transpose on the second block and the corresponding skew shear from the second block to the first. The ranks of successive powers, stopping at the first zero, are:

| $(y_q,d_q)$ | $L\oplus L^*$ | Even exterior algebra including the fixed line |
|---|---|---|
| $(0,0)$ | $4,0$ | $2,1,0$ |
| $(0,1)$ | $4,1,0$ | $4,1,0$ |
| $(1,0)$ or $(1,1)$ | $6,4,2,0$ | $4,3,2,1,0$ |

### 4.3. Why this exhausts the possibilities at the two primes

By Chebotarev density and Brauer–Nesbitt in each of the vector and spin representations, the global semisimplifications are fixed. In particular the vector has the irreducible **global** subquotient $\mathrm{Ad}^0 H$ by the density argument in §6 of the Spin note. At $q$ this subquotient contributes a length-three string. Restriction and the Weil–Deligne construction preserve the subquotient, without discarding its nilpotent: take a common open inertia subgroup, use the logarithm there and remove its exponential to obtain the Weil action. Passing to the semisimple part of Frobenius respects the filtration. The Weil inertia acts through a finite group and trivially on the graded pieces, hence trivially. These observations apply also to spin.

In the vector space write $V_i$ for the Weil weight $\nu^i$. The dimensions at $-2,-1,0,1,2$ are $1,2,1,2,1$; opposite weights are perfectly paired. The operator $N$ raises weight by one. It is specified by
$$
               V_0\xrightarrow{A}V_1\xrightarrow{B}V_2
$$
and their negative adjoints. We have $A\ne0$ by the length-three subquotient. Over the algebraic closure, changes of basis on $V_1,V_2$, with contragredient changes on the opposite spaces and identity on $V_0$, are special orthogonal. They have precisely three orbits here:

* $B=0$: O;
* $B\ne0,\ BA=0$: M;
* $BA\ne0$: J.

Indeed take the first basis vector to be the image of a fixed generator under $A$. If $BA\ne0$, choose the second vector in $\ker B$ and the image of the first as basis of $V_2$. If $BA=0$ but $B\ne0$, choose the second vector outside $\ker B$ and use its image instead. This leaves no scalar invariant. The negative arrows are then forced. In particular the third case has a length-five string because the composite from $V_{-2}$ to $V_2$ is, up to sign, the product of $BA$ and its adjoint through a nondegenerate line.

Finally, lift a vector conjugator. The only possible discrepancy is an unramified central quadratic twist. The **Weil** Frobenius trace in spin is already determined by the global spin semisimplification: it is
$$
      \sigma(\mathrm{Frob}_q)\left(q^2+2q+2+2q^{-1}+q^{-2}\right)\ne0 .
$$
This uses the underlying Weil action of the WD pair, not the trivial Deligne coordinate in the product convention of §3. Thus the twist is trivial. This proves the converse.

### 4.4. Four profiles with entire families

When neither prime has type O, allow $c=a\kappa_5+b\kappa_{17}$ with $a\log_3(5)+b\log_3(17)=1$, omitting both coordinate-zero points. Keep the even correction fixed for the given pair. The kernel argument of §4 of the Spin note still applies: it uses only the even correction group and the seed at two. At three differences are coboundaries; at J they are absorbed by the complementary chains. At M first scale $L,L^*$ by $t,t^{-1}$ with $t^2=d'_q/d_q$, then remove a coboundary. The scalar lift uses determinant square root $t^2$ on $L$ and therefore fixes the middle spinor. One finite coefficient extension suffices for all scalings, since $\mathbf Q_3^\times$ has finitely many square classes. Local coboundaries use the primitive shears of the Spin note.

Hence for each of M,M; M,J; J,M; J,J we have uncountably many realizations locally conjugate on **actual** decomposition groups with distinct kernels even on every finite restriction. We do not assert indecomposability when the even correction vanishes globally.

## What this buys

One fixed, explicitly specified automorphic constituent accounts for the finite-place data of all the examples at once. The global ambiguity concerns the choice of a nonsemisimple geometric realization, **not** distinct automorphic multiplicities. The global input is classical cuspidal induction. There is no use here of a general transfer from a symplectic group to an inner form, or of the proposed general arithmetic Langlands results.

The most useful independent checks would be the twist in the rank-four Steinberg inclusion, the passage from the three local choices to an automorphic constituent, and the central sign at the nonsplit primes. The modular seed and the compatible even corrections remain inputs from the companion draft.
