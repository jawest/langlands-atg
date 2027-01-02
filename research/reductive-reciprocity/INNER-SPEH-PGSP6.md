# A simultaneous PGSp₆ and inner GL₈ realization

**Research draft for independent review.** This is the automorphic counterpart of the [Spin₇ construction](INNER-SPEH-SPIN-TWINS.md), for $k=4$ in [Realizing monodromy after Jacquet–Langlands transfer](jl-monodromy/jl-monodromy.pdf). It concerns one example of **automorphic constituents**, not a cuspidal lift to the symplectic group, and not a Galois parametrization by isomorphism classes of nonsemisimple representations.

The issue is at five and seventeen. At each of those primes the ordinary quotient for the global inducing data gives the wrong monodromy. A different constituent of that same induction joins a length-three string and two singletons into a length-five string. In the spin representation this is exactly the correction from four length-two strings to two length-four strings in the inner-form problem.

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

Here a standard-module parameter means the tempered inducing parameter with its positive twist included into the dual group, assigned to the **Langlands quotient**. We need only the parameters of $\mathrm{GL}_2$ and twisted Steinberg representations of $\mathrm{GSp}_4$. This specifies the comparison directly; it does not assume or construct a general tempered correspondence for $\mathrm{GSp}_6$. For the distinction between the representation and parameter classifications see [Silberger–Zink, Theorem 1.4 and §§4–5](https://arxiv.org/pdf/1407.6494). The automorphic existence assertion below is independent of the terminology for these parameters.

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
The similitude is one in both calculations. The first pair, if used at $q$, would have Deligne lengths $3,1,1,1,1$ and $2,2,2,2$. The two pairs have identical underlying Weil actions in Weil–Deligne coordinates, but different nilpotents.

## 3. Checking the lift, not just the vector

The representation of the Spin note in vector dimension eight for $\mathrm{Spin}_8$ is the spin representation for the stabilizer $\mathrm{Spin}_7$ by triality. The twist there is exactly $\theta^{-1}=\xi^{-1}\varepsilon^{-2}$. The comparison to the inner representation therefore follows directly from Theorem 2. We still have to check equality in $\mathrm{Spin}_7$, not merely equality after an eight-dimensional representation.

Away from the two special primes, in the Frobenius-semisimplified comparison one may discard the triangular extensions. At two the even corrections and scalar class split locally, and elsewhere the datum is unramified or crystalline with zero monodromy. For the latter assertion one may use exactness on crystalline representations and pass to the semisimple Frobenius in the common semidirect product of §6 of the Spin note: a semisimple element is conjugate into its Levi (on the additive radical, the component fixed by the Levi element would otherwise give a commuting nontrivial unipotent part). The resulting algebraic map from $\mathrm{GL}_2$ sends $h$ with $\delta=\det h$ to the diagonal action in §6 of the Spin note. Its vector representation is
$$
                      \delta^{\pm2}\oplus\delta^{\pm1}\oplus\mathrm{Ad}^0 h .
$$
Compare with the dual Levi map for $(\delta^2,\delta,h\delta^{-2})$. These vector representations are isometric over the algebraic closure by their irreducible constituents and invariant pairings. The isometry may be taken special by changing its sign in odd dimension. Lift it to Spin. The remaining central discrepancy is an algebraic character $\mathrm{GL}_2\to\mu_2$, trivial by connectedness. Apply this to $h=\phi_{\eta,v}\nu^{1/2}$, so $\delta=\nu$. This also handles the ramified seed at two, where checking traces of unramified Frobenius would be inadequate.

At $q=5,17$ remove the shear by the local conjugation of §5 of the Spin note. The four-dimensional block $L$ there is $\sigma_q\nu^{-1/2}S_4$: it is one string, with endpoints determined by the two seed twists $H(-2)$ and $H$. Its even exterior action twisted by $\nu$, less the fixed line, gives $S_5\oplus\nu^{\pm1}$. The vector isometry again lifts. The remaining difference is an unramified quadratic character since inertia acts trivially on the Weil part and the Deligne group is connected. The spin traces on a Frobenius lift with trivial Deligne coordinate agree and are nonzero: both are $4\sigma_q(\mathrm{Frob}_q)(q^{1/2}+q^{-1/2})$. This rules out the negative sign.

At infinity the plane has infinitesimal exponents $\pm1/2$ before the inducing twist. The vector weights are therefore $0,\pm1,\pm1,\pm2$, the same as those of the seven-dimensional Galois representation; the spin weights are $-2,-1,-1,0,0,1,1,2$. The sum $2+1+1$ is even, as required in the cocharacter lattice of $\mathrm{Spin}_7$.

## 4. A four-member comparison

In fact one can switch the two primes independently. For each subset $J\subseteq\{5,17\}$ take the second quotient precisely on $J$, using the original Langlands quotient everywhere else. The same argument gives four pairwise distinct automorphic constituents of a single induction: at a switched place the two standard triples have different Levis and are both in the open positive chamber for their respective parabolics, so uniqueness in the Langlands classification distinguishes them.

All four have geometric realizations. For this assertion take **no scalar shear** and choose the first correction $F_1$ of the even tower in length four to have local coordinates
$$
                      (\mathbf 1_{5\in J},\mathbf 1_{17\in J}).
$$
These values can be prescribed independently by §5 of the paper. There is no subsequent correction in this length. The local action on $L$ is then one string at each switched prime and the direct sum of the original two seed strings at each unswitched prime. The same determinant pairing, fixed spinor and Clifford lift apply unchanged. At an unswitched prime the whole parameter, including the original Deligne group, factors through the $\mathrm{GL}_2$ map of §3 above. This proves the four matches. Only for $J=\{5,17\}$ are we asserting the uncountable locally indistinguishable family and the match with the given inner form.

## What this buys

One fixed, explicitly specified automorphic constituent accounts for the finite-place data of all the examples at once. The global ambiguity concerns the choice of a nonsemisimple geometric realization, **not** distinct automorphic multiplicities. The global input is classical cuspidal induction. There is no use here of a general transfer from a symplectic group to an inner form, or of the proposed general arithmetic Langlands results.

The most useful independent checks would be the twist in the rank-four Steinberg inclusion, the passage from the two local choices to an automorphic constituent, and the central sign at the nonsplit primes. The modular seed and the compatible even corrections remain inputs from the companion draft.
