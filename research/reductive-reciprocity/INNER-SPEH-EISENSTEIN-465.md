# A named Eisenstein-congruent inner Speh family in ranks 6, 8, 10 and 12

**Status: reviewed mathematical realization for the specified seed over Q; no gln input and no Lean verification.** This isolates the first family of the [higher-degree proposal](https://github.com/jawest/langlands-atg/blob/1243ed754aee979bfe34070eaf7088fa5a01367a/research/reductive-reciprocity/INNER-SPEH-MONODROMY-REALIZATION.md), verifies the characteristic-zero seed directly, replaces its Iwasawa-theoretic input by ordinary Stickelberger annihilation, and supplies the local crystalline-gluing argument. It does not establish a formula for every inner GL representation. The companion [level-1406 theorem](INNER-SPEH-EISENSTEIN-1406.md) now proves existence of the other congruent seed independently and extends the concrete construction through degree 12. The present note remains the proof for the named level-465 seed.

## 1. Main result and normalization

Let \(f\) be the normalized weight-two level-465 newform in the orbit [465.2.i.c](https://www.lmfdb.org/ModularForm/GL2/Q/holomorphic/465/2/i/c/), with primitive even nebentypus \(\psi\) of conductor 31 and order 3. Fix the coefficient prime above 7 specified in §2. Let \(R_0\) denote its ordinary geometric two-dimensional modular Galois representation, with arithmetic determinant \(\psi\varepsilon_7\). We use geometric Frobenius for WD and the ordinary absolute-value character \(\nu\), so \(\varepsilon_7\leftrightarrow\nu\). Write \(A\) for the algebraic GL₂ cusp with full finite WD parameter \(R_0\); equivalently, with the usual unitary automorphic form \(\pi_f\) whose good Satake eigenvalues are Deligne's arithmetic eigenvalues divided by \(\sqrt q\), take \(A=\pi_f^\vee\nu^{1/2}\). The contragredient matters for this nontrivial nebentypus: at geometric Frobenius the eigenvalues of \(R_0\) are the inverses of the arithmetic ones. Denote \(\pi_0=\pi_f^\vee\).

**Theorem.** For each \(k=3,4,5,6\), let \(D/\mathbf Q\) be any central division algebra of degree \(k\), split at infinity and at every finite prime except 3 and 5, with local division degrees \(k\) at both. There is a unique essentially cuspidal representation \(\pi'\) of \(\mathrm{GL}_2(D)(\mathbf A)\) whose split global Jacquet–Langlands image is \(\mathrm{MW}(\pi_0,k)\nu^{k/2}\). There exists a continuous geometric \(2k\)-dimensional Galois representation \(\widetilde R_k\), unramified outside \(S=\{3,5,7,31\}\) and crystalline at 7, with semisimplification
\[
\widetilde R_k^{\rm ss}=\bigoplus_{j=0}^{k-1} R_0\otimes\varepsilon_7^j
\]
whose Frobenius-semisimplified ordinary WD representation matches the **intrinsic** inner local parameter of \(\pi'_v\) at every finite place, including the changed nilpotent at 3 and 5.

More explicitly, at either nonsplit prime write the original seed parameter as \(\tau_v\boxtimes S_2\), with \(\tau_v\) a character of the Weil group and \(S_b\) the centered length-\(b\) Deligne representation. The new local parameters are
\[
 (\tau_v\nu^{(k-2)/2}\boxtimes S_k)\ \oplus\
 (\tau_v\nu^{k/2}\boxtimes S_k).
\]
At every finite split place the parameter is the usual direct sum of the \(k\) seed twists.

This gives genuine examples beyond scalar tensor corrections: as shown in [the scalar-tensor criterion](INNER-SPEH-SCALAR-CRITERION.md), for \(s=k\ge3\) and seed length 2, no scalar tensor correction realizes this changed parameter. It is not asserted that the nonsemisimple representation above is canonical.

**Automorphic part.** Squarefree level and primitive nebentypus of conductor 31 imply that \(\pi_0\) is a Steinberg twist at 3 and 5, a ramified principal series at 31, and unramified at 7. Deligne's modular Galois representation, classical local-global compatibility of Carayol away from 7 and the good-place crystalline comparison give the stated full WD seed, with Hodge–Tate spread one. The actual global extended transfer and the minimal Speh length follow from [Badulescu–Renard, Theorem 18.1, Proposition 18.2 and Proposition 15.3](https://arxiv.org/pdf/0905.4143#page=44): at 3 and 5 the input block has \(p=1,b=2,s=k\), so the compatible Speh lengths are precisely multiples of \(k\). The minimal length gives a cuspidal inner representation, and the common norm twist preserves this. The intrinsic parameter formula is [equation (6) of the previous note](inner-gl-speh.md#31-finite-places), with quotient zero and remainder two. Division algebras of this local type exist (e.g. the invariants \(1/k,-1/k\) at 3 and 5); the argument is independent of the numerators of the admissible local Brauer invariants.

## 2. Verification of the actual modular seed

The LMFDB orbit has coefficient field defined by
\[
 v^6-3v^5+10v^4-15v^3+19v^2-12v+3=0,
\]
with coefficient-ring basis \(1,\beta_1,\ldots,\beta_5\) given on the [newform page](https://www.lmfdb.org/ModularForm/GL2/Q/holomorphic/465/2/i/c/). Its coefficient ring has index 3, prime to 7. Take the prime defined by \(v\equiv6\bmod7\); the polynomial vanishes and the basis evaluates to \((1,4,6,3,3,6)\) in \(\mathbf F_7\). The nebentypus has \(\psi(3)=4\bmod7\), \(\psi(5)=2\bmod7\), \(\psi(7)=4\bmod7\). Indeed the character value attached to 406, which is 3 modulo 31, is \(-\beta_4\).

We read the exact prime coefficients from the [underlying mf_hecke_nf record](https://www.lmfdb.org/ModularForm/GL2/Q/holomorphic/data/465.2.i.c), not the rounded complex embeddings. The attached [finite certificate](checks/check_inner_speh_465.js) checks all 31 prime coefficients through the fixed-character Sturm bound \([\mathrm{SL}_2(\mathbf Z):\Gamma_0(465)]/6=128\), including the six primes beyond the displayed 100-term expansion. At each ordinary good prime \(p\) the result is
\[
 a_p(f)\equiv1+\psi(p)p\pmod7,
\]
and the bad-prime eigenvalues are \(U_3=5,\ U_5=3,\ U_{31}=1\bmod7\).

For clarity, the comparison form is the Eisenstein series of type \((1,\psi)\) at level 31, stabilized at each of 3 and 5 by the operator \(1-V_p\). This selects the root \(\psi(p)p\) of the unramified Hecke polynomial (which reduces to \(p^{-1}\)), and its constant coefficient is zero after stabilization. At 31 its eigenvalue is 1. Multiplicativity and the prime-power Hecke recurrences give equality of **every** Fourier coefficient through 128, from the checked prime coefficients. Sturm's theorem for the common character proves congruence at all indices, including all good primes. Brauer–Nesbitt and Chebotarev then give exactly
\[
 \bar R_0^{\rm ss}=1\oplus\psi\bar\varepsilon_7
\]
in arithmetic convention. This is a named characteristic-zero newform whose residual congruence is independently checked; the modular-symbol lift and torsion-freeness assertion in the original proposal are unnecessary for this family.

The same certificate independently checks the characteristic-zero dimensions of both proposed newspaces by the Cohen–Oesterlé formula (see [Stein, Modular Forms: A Computational Approach, §6.3](https://wstein.org/books/modform/modform/dimension_formulas.html)) and the usual old-space decomposition. For nontrivial even character of conductor dividing squarefree \(N\),
\[
 \dim S_2(N,\psi)=\frac{\mu_0(N)}{12}-\frac{e_2}{4}-\frac{e_3}{3}-\frac{\#\{\text{cusps}\}}2,
\]
where the two elliptic sums are weighted by \(\psi\). For a conductor \(q_0\) and extraneous distinct primes \(p_1,p_2\):

| conductor | \(N\) | cusp dimension at \(N\) | at \(N/p_1\) | at \(N/p_2\) | at \(q_0\) | new per character |
|---|---:|---:|---:|---:|---:|---:|
| 31 | 465 | 60 | 14 | 9 | 2 | 22 |
| 37 | 1406 | 186 | 60 | 8 | 2 | 58 |

The new dimension is the alternating combination \(d_N-2d_{N/p_1}-2d_{N/p_2}+4d_{q_0}\). For 1406 the dimension is not itself proof of a congruence or a torsion-free modular-symbol lifting argument.

## 3. Unconditional adjoint vanishing

Put \(W=\operatorname{Ad}^0(R_0)\), and fix any stable coefficient lattice. We need \(H^1_f(\mathbf Q,W(-1))=0\) and \(H^2(G_{\mathbf Q,S},W(4))=0\). We give a proof with classical Stickelberger annihilation, not the full Mazur–Wiles theorem.

The following computation applies to the numerical residue patterns at both regular primes \(\ell=7,13\). For \(\ell=13\), the computation applies to any seed with the stated residual representation; the companion [level-1406 note](INNER-SPEH-EISENSTEIN-1406.md) supplies one.

For \(1\le r\le(\ell-3)/2\), the residual dual-twist module \(M=\overline W(1-2r)\), on any stable lattice, has Jordan–Hölder characters
\[
 \chi_1=\psi^{-1}\omega^{-2r},\quad
 \chi_2=\omega^{1-2r},\quad
 \chi_3=\psi\omega^{2-2r},
\]
where \(\omega=\bar\varepsilon_\ell\). This follows from the filtration of the endomorphism representation of \(1\oplus\psi\omega\); the order of the three characters in a filtration is immaterial.

**Outside the middle line.** For \(\chi=\chi_1,\chi_3\) put \(\eta=\omega\chi^{-1}\). These are odd characters (\(\psi\) is even), distinct from \(\omega\), and have full conductor \(q_0\ell\). Their odd generalized Bernoulli values are units at \(\ell\), by the independent exact calculation
\[
 q_0B_{1,\eta^{-1}} \equiv
 \frac{1}{\ell}\sum_{\substack{1\le a<q_0\ell\\(a,q_0\ell)=1}}
      a\eta^{-1}(a) \pmod{\ell}.
\]
The sum is evaluated using Teichmüller lifts modulo \(\ell^2\); since \(q_0\) is a unit this certifies the valuation.

| \(\ell\) | \(r\) in increasing order | residues for \(\chi_1,\chi_3\) |
|---|---|---|
| 7 | 1,2 | (5,2), (4,6) |
| 13 | 1,2,3,4,5 | (1,8), (10,7), (5,6), (6,1), (4,5) |

**Class-group annihilation directly.** Work in \(L=\mathbf Q(\zeta_{q_0\ell})\), of degree prime to \(\ell\); indeed \(q_0\bmod\ell\) has order \(\ell-1\), so \(\ell\nmid q_0-1\). In the cyclotomic group ring the Stickelberger element is \(\theta=m^{-1}\sum_{(a,m)=1}a\sigma_a^{-1}\) for \(m=q_0\ell\). Classical Stickelberger's theorem says \((\sigma_b-b)\theta\) is integral and annihilates the class group for every \(b\) prime to \(m\) (see [Greither, Theorem 1](https://link.springer.com/article/10.1365/s13291-021-00233-5)). Its \(\eta\)-evaluation is \((\eta(b)-b)B_{1,\eta^{-1}}\). Since \(\eta\ne\omega\) modulo \(\ell\), pick \(b\) with \(\eta(b)-b\) a unit. The other factor is a unit as checked above. Hence the \(\eta\)-part of the \(\ell\)-primary class group is zero. An equality of its size with a Bernoulli valuation (the stronger Mazur–Wiles conclusion) is not needed.

Kummer theory and taking the \(\eta\)-component show \(H^1(G_{\mathbf Q,S},\chi)=0\): ordinary units in this odd character are zero modulo \(\ell\) (the odd part comes only from roots of unity with \(\ell\)-primary character \(\omega\)); the localized class-group part is zero; and the primes in \(S\) contribute no \(\eta\)-divisor. Indeed at \(q_0,\ell\) the character is ramified; at \(p\in T\) we have \(\psi(p)p^2=1\) and \(\eta(p)=p^{2r-1}\) or \(p^{2r+1}\), neither equal to 1 because \(p\) has even order \(\ell-1\). This verifies the character conventions without a lattice-specific cup-product calculation.

**Middle character.** For \(\chi_2\) the Kummer eigenspace is \(\omega^{2r}\) in \(\mathbf Q(\zeta_\ell)\). No nontrivial divisor character occurs at \(\ell\); the other primes in \(S\) have order \(\ell-1\). The class group is \(\ell\)-prime by regularity (\(\ell=7,13\)). Dirichlet's unit theorem gives a one-dimensional unit eigenspace. The explicit cyclotomic unit \(u_0=\zeta_\ell^{-t}\sum_{j=0}^{g-1}\zeta_\ell^j\), where \(g\) is a primitive root and \(2t\equiv g-1\bmod\ell\), is real. The \(\omega^{2r}\)-projected product of its real Galois conjugates, raised to the prime-to-\(\ell\) power \(\ell-1\), has leading term \(1+c(\zeta_\ell-1)^{2r}\bmod(\ell)\) with nonzero \(c\bmod\ell\). The exact coefficients certified in the accompanying script are (6,3) for 7 and (9,11,1,3,2) for 13. Since these exponents are strictly below \(\ell-1\), such a unit is not an \(\ell\)-th power in the local field (every \(\ell\)-th power in \(\mathcal O_{\mathbf Q_\ell(\zeta_\ell)}/\ell\) is constant). Therefore localization at \(\ell\) is injective on the middle \(H^1\).

**Lattice-independent passage.** At \(\ell\) all three residual characters have zero invariants. The only possible trivial inertia exponent is \(\chi_3=\psi\) at \(r=1\), and there \(\psi(\ell)\ne1\). The long exact \(H^1\) sequences for each subquotient in any residual filtration, with injectivity at the left ensured by these local \(H^0\) vanishings, show that
\[
 H^1(G_{\mathbf Q,S},M)\longrightarrow H^1(\mathbf Q_\ell,M)
\]
is injective. For \(r\ge2\), there are likewise no residual local invariants at the remaining finite primes of \(S\): at \(q_0\) the \(\psi\)-parts are ramified, and the middle has nontrivial power of the primitive residue; at \(T\) the three powers are \(2-2r,1-2r,-2r\) of a primitive residue, all nonzero modulo \(\ell-1\). Poitou–Tate, with the trace-pairing dual \(M^*(1)=\overline W(2r)\), now gives \(H^2(G_{\mathbf Q,S},\overline W(2r))=0\). Here the real local modified cohomology is zero at odd \(\ell\). Lattice cohomology is finitely generated, so the integral exact sequence and Nakayama give \(H^2(G_{\mathbf Q,S},W(2r))=0\) in characteristic zero. The same proof works in any twist with the same residual module; no stronger Iwasawa module claim is required.

At \(r=1\), \(W(-1)\) is crystalline at \(\ell\) with no negative filtration jump, and its \(H^0\) vanishes by the residual invariant test. The Bloch–Kato dimension formula gives \(H^1_f(\mathbf Q_\ell,W(-1))=0\). A nonzero global finite class could be scaled to a primitive integral class. Its localization would be zero integrally because the local lattice \(H^1\) is torsion-free (use residual \(H^0=0\)). Reducing this primitive class gives a nonzero residual global class with zero localization, contradicting the preceding injectivity. This proves the required global \(H^1_f\) vanishing. See the local exponential sequence in [Bloch–Kato §3](https://math.stanford.edu/~conrad/BSDseminar/refs/BKTamagawa.pdf) and the Poitou–Tate exact sequence in [Milne, Arithmetic Duality Theorems, I.4.10](https://www.jmilne.org/math/Books/adt.html).

For the verified 465 seed, these arguments give \(H^1_f(\mathbf Q,W(-1))=0\) and \(H^2(G_{\mathbf Q,S},W(4))=0\). This is all the global obstruction vanishing needed for \(k\le6\).

## 4. The genuine all-finite-place geometric realization

We give the construction for the verified seed; the same argument works in other degrees if the indicated obstruction groups vanish.

Let \(c\) be the Kummer class of 15, written as a cocycle with values in \(E(1)\). Its valuations at 3 and 5 are nonzero, it is unramified outside these primes and 7, and it is crystalline at 7. Take \(P_k=E[x]/x^k\), with scalar representation \(\exp(c(g)x)D_{\varepsilon(g)}\) where \(D_\varepsilon(x^i)=\varepsilon^i x^i\). This is the symmetric-power Kummer construction in polynomial basis, so crystalline at 7. The action on its \(2\times2\) polynomial-matrix commutant of \(x\), tensored with \(R_0\), is
\[
 g\cdot (A_m x^m)=\varepsilon(g)^m R_0(g)A_mR_0(g)^{-1}x^m.
\]
The central scalar \(\exp(cx)\) cancels in conjugation.

**The required local block.** Extend the coefficient field to contain \(u=(\zeta_k-1)/(\zeta_k+1)\) for a primitive \(k\)-th root, and set \(z=u^2\). Then \((1+u)^k=(1-u)^k\), with \(z\ne1\). At \(v=3,5\), rescale the Kummer coordinate by its nonzero valuation and normalize the seed nilpotent to \(E_{01}\). The target is the nilpotent
\[
 N=xI_2+\begin{pmatrix}0&1\\zx^2&0\end{pmatrix}.
\]
If \(M=N-xI\), then \(M^2=z x^2 I\). The binomial formula and the relation of the two \(k\)-th powers give \(N^k=0\) modulo \(x^k\), including the coefficient of \(x^{k-1}M\). Its kernel consists of vectors \((p,-xp)\) with \(x^2p=0\), so has dimension two. Thus there are exactly two length-\(k\) chains. In the graded Frobenius model \(\alpha\operatorname{diag}(q^{-1},1)\otimes D_{q^{-1}}\) the two kernel lines have eigenvalues \(\alpha q^{-(k-1)},\alpha q^{-k}\). As \(\alpha=\tau_v(\mathrm{Frob})q^{1/2}\) in centered normalization, the chain centers are exactly those in §1. This retains the entire Weil–Deligne structure, not just the partition.

The exact local correction from the seed-plus-scalar Kummer model is, after the indicated coordinate rescaling,
\[
 \exp\!\bigl(t_\ell(g)(E_{01}+zx^2E_{10})\bigr)\exp\!\bigl(-t_\ell(g)E_{01}\bigr).
\]
The two Frobenius models agree, and the tame relation makes this a cocycle for the displayed action. It has determinant one and only even powers of \(x\), with constant term identity. A purely unramified Kummer shift at \(v\) is removed by a central coboundary, since \(q^{-1}\ne1\). Thus this formula specifies local correction classes, not an assumption about their global realization.

**Global even-degree correction.** Let \(G_j\) consist of \(I+A_2x^2+\cdots+A_{2j}x^{2j}\) of determinant one modulo \(x^{2j+2}\). The successive kernels are \(W(2j)x^{2j}\), central in these nilpotent congruence groups, with the action above. The first local correction specifies classes in \(H^1(\mathbf Q_v,W(2))\) at \(3,5\). At \(7\) impose the finite condition \(H^1_f\); at all other finite places impose the unramified finite condition. The Poitou–Tate sequence for relaxing the finite conditions at \(3,5\) is surjective onto the required local quotients because its dual finite Selmer group \(H^1_f(\mathbf Q,W(-1))\) vanishes by §3. At 3 and 5 the unramified subspace of \(H^1(W(2))\) is zero: the Frobenius eigenvalues on \(W\) have absolute values \(q^{-1},1,q\), and the additional twist by 2 leaves no eigenvalue 1. Therefore the local correction classes themselves, not only their images modulo an unspecified subspace, are obtained. Call the global first cocycle \(F_1\). It defines the representations for \(k=3,4\).

For \(k=5,6\), lift \(F_1\) to a cocycle \(F_2\) in \(G_2\): the only obstruction is the continuous \(H^2(G_{\mathbf Q,S},W(4))\) class of the central extension, which vanishes. Define the full representation by multiplying \(R_0\otimes P_k\) by \(F_1\) or \(F_2\), as appropriate. These are actual homomorphisms by the cocycle identity, and the polynomial filtration gives the specified semisimplification.

At 3 and 5 any two lifts of a fixed first correction are locally gauge equivalent, because \(H^1(\mathbf Q_v,W(4))=0\). Indeed both \(H^0(W(4))\) and \(H^0(W(-3))\) vanish from the same Frobenius absolute-value calculation, and local Tate duality and Euler characteristic imply the assertion. A lower-level local gauge can be lifted arbitrarily in the determinant-one polynomial group before making this comparison. Hence the global construction matches the prescribed full local correction at each of 3 and 5. At 31 the original ramified principal series has pure Weil eigenvalue ratios of absolute value one and \(N_0=0\); the same local calculation gives \(H^1(W(2))=H^1(W(4))=0\), so the correction is locally trivial there. Outside \(S\) it is unramified. Localizes of the scalar Kummer class have zero tame monodromy at all these split places. At each such place the F-semisimplified WD representation is the sum of the desired twists: at 31 the correction has been trivialized, and elsewhere outside \(S\) the resulting representation is unramified with the prescribed graded Frobenius eigenvalues.

**Crystallinity at 7, including both filtration lengths.** For \(k=3,4\), \(F_1\) is a \(B_{\rm cris}\)-coboundary by its imposed finite condition. In the polynomial group \(x^4=0\) this is an actual \(B_{\rm cris}\)-gauge of the whole correction, so the representation is crystalline. For \(k=5,6\) one cannot simply infer that an arbitrary extension of crystalline objects is crystalline. Use the shift \(x\): writing \(E_n\) for the polynomial representation modulo \(x^n\), the quotient of \(E_n\) by its last polynomial slot is \(E_{n-1}\), and its subspace divisible by \(x\) is \(E_{n-1}(1)\). For \(n=5\) these are both already crystalline length-four objects. For \(n=6\) they are length-five objects, now proved crystalline by the first step.

To make the lift at the last slot \(V=R_0(n-1)\) precise, apply \(\operatorname{Hom}(-,V)\) to
\[
 0\longrightarrow E_{n-2}(1)\longrightarrow E_{n-1}\longrightarrow R_0\longrightarrow0.
\]
This gives an exact sequence of crystalline coefficients with kernel \(\operatorname{End}(R_0)(n-1)\). The restriction of the desired extension to \(E_{n-2}(1)\) is crystalline, by the subspace identification above. For crystalline coefficient objects the map on finite \(H^1_f\) to a quotient is surjective: use the Bloch–Kato formula presenting \(H^1_f\) as the cokernel involving \(D_{\rm cris}\) and \(D_{\rm dR}/\mathrm{Fil}^0\), and exactness and strictness of both functors on crystalline sequences. Thus a crystalline lift of that restricted extension exists. The difference between it and the actual extension lies in the image of \(H^1(\operatorname{End}(R_0)(n-1))\). Here \(n-1=4,5\); the Hodge spread of \(R_0\) is one, so all filtration jumps of this positive-twist coefficient lie strictly below zero, and its dual Tate twist has strictly positive filtration jumps, giving zero invariants. The Bloch–Kato dimension and local Euler characteristic formulae therefore give \(H^1_f=H^1\) for this coefficient. Every such discrepancy is crystalline. This proves crystallinity for \(n=5\), then \(n=6\), with no extra choice of \(F_2\) at 7. Its WD monodromy there is zero, and F-semisimplification gives the specified sum of crystalline Frobenius eigenvalues.

All the required full finite-place comparisons now follow. Together with the actual inner automorphic existence in §1, this proves the theorem. ∎

## 5. Reproducibility and boundary

The exact JS certificate verifies the 31 prime coefficient congruences through Sturm, both characteristic-zero dimension calculations, the generalized Bernoulli residues at 7 and 13, and the local cyclotomic-unit coefficients. It has been executed in an independent JavaScript runtime, rather than merely copied from the candidate modular-symbol program. The mathematical proof uses the named established local-global theorems, finite class-field arithmetic, and Poitou–Tate. It does not assume gln or Bloch–Kato vanishing conjectures.

This closes the concrete non-scalar Speh families in all four degrees \(3,4,5,6\). The separate [level-1406 theorem](INNER-SPEH-EISENSTEIN-1406.md) now supplies the verified characteristic-zero seed at 13, yielding the extension through degree 12. All higher degrees for arbitrary seeds, wild local blocks beyond this locus, and the complete inner-GL correspondence remain open.
