# Transporting induced quotients and isobaric sums by a common real twist

**Proof note for review; not a Lean build.** Fix the [gln definitions](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L61-L79). Write $T_s f(g)=D_s(g)f(g)$ with $D_s(g)=|\det g|_{\mathbb A}^s$ and $P_s=(T_sW,T_sV)$ for a representation $P=W\subset V$. Use the same real number $s$ in every rank.

There are **two separate statements**. One moves the actual representation, including the inducing witness. The other moves the parameter, with all the block embeddings. They can be proved independently. In particular one need not recognize a twist by uniqueness from good primes.

## 1. The same inducing blocks work

For $m:\mathrm{Fin}(r)\to\mathbf N$ and $n=\sum_i m_i$,
$$
 \mathrm{InInd}(\sigma,f)\iff \mathrm{InInd}((\sigma_{i,s})_i,T_s f).
$$
Here and below a subscript $s$ on a block representation means its own determinant twist, **not** twist by $m_i s$.

* The first field of InInd is SmFin. Assemble its twist from [level_twist, smooth_twist and compactFinite_twist](https://github.com/jawest/langlands-atg/blob/c0c754c7f8f0a8da87044e122e89be50e327836f/lean/pgl-decorated/PGLDecorated/TwistRep.lean#L112). Inducing functions need not be left invariant under rational points.
* If $k$ belongs to the specified adelic maximal compact, then $D_s(k)=1$. At infinity use detAbs_jArch_unitary. At a finite place the entries of the matrix **and its inverse** are integral, so the determinant expansions of both are integral. Apply [finNorm_det_of_mem](https://github.com/jawest/langlands-atg/blob/c0c754c7f8f0a8da87044e122e89be50e327836f/lean/pgl-decorated/PGLDecorated/TwistRep.lean#L46-L97) and detAbs_fai. Integrality in one direction would not suffice.
* For HasLeviBlocks $p,y$, the block triangular determinant identity gives $\det p=\prod_i\det y_i$. Reindex rows and columns simultaneously by finSigmaFinEquiv; the two permutation signs cancel. Empty blocks contribute one. Apply multiplicativity on adelic **units** and the real power law on positive numbers. Thus $D_s(pk)=\prod_i D_s(y_i)$.
* For each fixed $k$, replace its witness $\Phi$ by $\Phi_s(y)=(\prod_iD_s(y_i))\Phi(y)$. Multiplication here is a linear map. On each generator of prods it replaces $\prod_i f_i(y_i)$ by $\prod_i(T_s f_i)(y_i)$; extend by span. This uses exactly the numerator spaces of the pinned predicate, not quotient tensors. The factor with exponents rho m i is unchanged. Apply the argument at $-s$ for the converse.

## 2. The subquotient and the full quotient

Suppose $V_0\subsetneq V_1$ witnesses IrrSub and every member of $V_1$ is SmFin. Then $T_sV_0\subsetneq T_sV_1$ witnesses IrrSub. Use [stable_map_twist](https://github.com/jawest/langlands-atg/blob/c0c754c7f8f0a8da87044e122e89be50e327836f/lean/pgl-decorated/PGLDecorated/TwistRep.lean#L205-L223) on both spaces. An intermediate stable subspace consists of smooth, compact-finite vectors because it lies inside $T_sV_1$; transport it back by $T_{-s}$ before invoking irreducibility. This generalizes irrSub_twist without making the induced numerator into an automorphic representation.

For a witness $A$ of $P.\mathrm{IsoTo}(V_0,V_1)$ take $A_s=T_s A T_{-s}$ on the whole ambient function space. The image equation becomes
$$
 A_s(T_sV_1)+T_sW=T_s(A(V_1)+W)=T_sV.
$$
Injectivity transports the inverse image of $W$ on $V_1$. For $f\in V_1$, this same equation puts $Af$ in $V$, so the [Lie product rule](https://github.com/jawest/langlands-atg/blob/c0c754c7f8f0a8da87044e122e89be50e327836f/lean/pgl-decorated/PGLDecorated/TwistCore.lean#L479) is legitimate on **both** sides. The equal scalar shifts cancel:
$$
 A_s L_X T_s f-L_X A_s T_s f=T_s(A L_X f-L_X Af).
$$
For right translation by $h$ the defect is $D_s(h)T_s(A R_h f-R_h Af)$. This is in $T_sW$ also at finite places, where the scalar need not be one. No assumption $W=0$ enters.

Consequently both P.Constituent and [P.Quotient](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Functoriality.lean#L32-L33) are invariant under simultaneous twist of target and blocks. For the latter, to prove that **every** newly induced function lies in $T_sV_1$, pull it back by $T_{-s}$ and use the old membership equivalence. The constituent implication alone does not prove this.

## 3. Transport a sum without constructing a new WD record

Use the pinned [WD.IsSum](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/RegularWeight/PadicGroups/LocalLanglands/Statement.lean#L40-L53). Say that $B$ carries $U$ into a twist $U'$ if $B$ is invertible and
$$
 N'B=BN,\qquad \rho'(w)B=\chi_s(w)B\rho(w),
 \qquad \chi_s(w)=q^{s\,\deg(w)}.
$$
The direction is **old to new**. The equality at a finite place is an intertwining relation, not literal equality of records. For any old WD record, the [surj and tw fields](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/RegularWeight/PadicGroups/LocalLanglands/Statement.lean#L176-L181) supply such a new one given the local norm character, the Artin norm identity and the twist of an Irr. Indeed choose $\sigma$ and an isomorphism $Y:\mathrm{rec}(\sigma)\to U$, take $U'=\mathrm{rec}(\sigma_s)$ and put $B=XY^{-1}$ for the LLC twist matrix $X$. With an existing RecFin witness use its $\sigma,Y$ directly. The map in the opposite direction is $YX^{-1}$. Two choices $B_1,B_2$ give isomorphic outputs by $B_2B_1^{-1}$.

If $j_i$ are the old spanning matrices into $U$ and $B_i$ similarly carries block $i$ into its new record, use
$$
 j_i'=B j_i B_i^{-1}.
$$
The $N$ equations follow by multiplication. In the Weil equations the common character cancels; even pre-existing individual WD.IsSum shifts are preserved. Right multiplication by $B_i^{-1}$ does not change a range, and the common invertible $B$ carries the supremum of the ranges to the whole target. The dimension equality is unchanged. Neither a choice of simultaneous bases nor zero monodromy is required.

At infinity take the literal quaternionic tw on the total parameter and each summand. The original direct-sum equivalence is still equivariant since the scalar is common; check on each inclusion and extend by direct-sum induction. [Transport of the receiving models](PGL-ARCHIMEDEAN-RECEIVES.md) is a separate step.

## 4. Putting the witnesses together

Assume finite and archimedean Rec transport for these related parameters. In [Fam.Sum and Automorphic](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Functoriality.lean#L28-L41) use the same ranks and equality of dimensions (eliminate the equality before transporting the dependent witnesses). Each cuspidal block remains cuspidal: the denominator stays zero and the twist at a unipotent translate of $g$ is constant $D_s(g)$, hence factors out of every constant term. For HasCentralExponent₃ multiply each scalar witness at $z$ by $|z|_{\mathbb A}^{m_i s}$. Its required modulus is now $|z|_{\mathbb A}^{m_i(x_i+s)}$. Thus $x_i$ moves to $x_i+s$, preserving weak order including ties. For any set $S$ of allowed exponents this gives
$$
 \mathrm{Model.Isobaric}(\psi,S)
 \iff \mathrm{Model.Isobaric}(\psi_s,\{x+s:x\in S\})
$$
for families related by the finite intertwiners of §3 and the literal twist at infinity. Use inverse matrices and the opposite real twist for the reverse direction. If only existence of a quotient is needed and the independent Isobaric correspondence theorem is supplied, it may instead furnish a fresh quotient of the shifted blocks. That shortcut alone does not identify the twist of a **specified** representative.

**Controls.** For blocks $(1,2)$ the modular powers are $(1,-1/2)$ before and after. A common shift $1/2$ adds $(1/2,1)$ to the powers of the two scalar central actions, but adds $(1/2,1/2)$ to the displayed block exponents. For a finite matrix check take $9\rho(\mathrm{Frob})=\mathrm{diag}(1,9,5)$, $N=E_{12}$, the first two coordinates as one block and the last as the other. At $q=9$ and degree $-1$ this has $\rho N=\frac19 N\rho$. Change total basis by $B=I+aE_{31}+bE_{32}$ and the first block by $B_1=I+cE_{21}$; twist both by the same scalar at Frobenius. For all 64 choices $a,b,c\in\{-2,-1,1,2\}$ the conjugated first inclusion respects both matrices; replacing $B_1^{-1}$ by $B_1$ fails the $N$ check in every case. This tests the intertwiner direction, not local correspondence.

These statements concern smooth subquotients and parameter witnesses. They neither assert unitarity of the real twist in a fixed Hilbert norm nor supply a spectral decomposition or an end-to-end Lean verification.
