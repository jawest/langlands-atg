# When the full Hasse norm obstruction counts cuspidal copies

**Research draft.** See the [independent model report](https://github.com/jawest/langlands-atg/blob/986cf4c9e3f2a04709078148991ccb357c26dd4b/research/reductive-reciprocity/FULL-KNOT-CUSPIDAL-MULTIPLICITY-REFEREE.md) on the bound, sharpness and every-integer construction. The quadratic determinant calculation suggests two separate questions. Which local choices survive the global product test? How many different left characters can give the same surviving right representation? The first question has a particularly simple answer for the Whittaker member. For the second, the full knot group can occur, including its **odd part**.

## 1. Proposed sharp bound

Let $K/F$ be an abelian extension of number fields with group $A$, degree $d$, and $n=dr\ge2$. Put $T=R^1_{K/F}\mathbf G_m$ and
$$
 H=(\mathrm{SL}_n\times T)/\{(zI,z^r):z^n=1\},\qquad
 D=(F^\times\cap NJ_K)/NK^\times
$$
where $J$ denotes idèles and $N=N_{K/F}$. For **every fixed unitary automorphic character** of the centre $T$, the proposed maximum multiplicity of an irreducible right representation in the cuspidal spectrum is
$$
                         |D|.
$$
The maximum is attained by a representation having a Whittaker model at every place, with respect to one global datum. This is a statement about the multiplicity of the right representation, **not** the dimension of the span of its global Whittaker coefficients for that datum.

Compared with [the quadratic presentation](https://github.com/jawest/langlands-atg/blob/2cacc96b6a61b9ee9ff22768c1abe0dd359e03fb/research/reductive-reciprocity/QUADRATIC-NORM-DESCENT.md), the local determinant quotients may be noncyclic and the cyclic Hasse theorem need not apply. Compared with [the power family](ABELIAN-NORM-POWER-DEFECT.md), the relation here is $Np=\det g$, **not** $Np=(\det g)^m$. Do not use the power-family rank $d/m$ or its 2-primary bound here.

**Reading the multiplicity.** The [Whittaker coefficient calculation](WHITTAKER-SECTOR-FOURIER.md) explains how to recover the individual copies from locally equivalent but rationally distinct data. [Repeated blocks](REPEATED-BLOCK-MISSING-SECTOR.md) can exclude a single sector, and [one local test](ONE-PRIME-MULTIPLICITY-SWITCH.md) can change the count with the inducing field held fixed.

## 2. A finite cover followed by a support projection

Set $G=\mathrm{GL}_n$, $B=\{g\in G(\mathbf A_F):\det g\in NJ_K\}$, and
$$
 \Gamma=G(F)\cap B,\qquad
 \Gamma'=\{g\in G(F):\det g\in NK^\times\}.
$$
The matrix model is $(g,p)$ with $\det g=Np$, modulo $(aI,a^r)$. Divide geometrically by an $n$-th root of the determinant to check it. Hilbert 90 for the scalar kernel gives field representatives; integral lifting at good places gives adelic representatives. Thus $\Gamma'$ is the matrix image before dividing by scalars, and $\Gamma/\Gamma'=D$ by determinant. Adelic scalars belong to $B$; rational scalars belong to $\Gamma'$.

Fix the central character $\omega$. Extend it to a unitary Hecke character $\xi$ of $K$ by compactness of the norm-one quotient and character extension. On representatives write
$$
             \phi([g,p])=\xi(p)f(g),\qquad \chi(a)=\xi(a^r)^{-1}.
$$
This identifies the cusp space with the $\Gamma'$-invariant cusp space on $B$ of scalar character $\chi$, with the right action multiplied by $\xi(p)$. The ratio defining $f$ is independent of the norm lift. Quotient measures agree up to normalization by the open local maps and integral lifting; integrate modulo centre. Unipotent radicals lift as $(u,1)$, and all rational parabolics of each type are conjugate under $\mathrm{SL}_n(F)$ by determinant adjustment.

Decompose by the left action of $D$. For each $l\in D^\vee$ choose a continuous unitary character $\lambda_l$ of $J_F$ restricting to $l$ on $F^\times\cap NJ_K$. This subgroup is closed discrete, so character extension applies. It kills $NK^\times$ there. In particular $\lambda_l\circ N$ is a Hecke character of $K$ **although $\lambda_l$ need not be a Hecke character of $F$**.

Division by $\lambda_l(\det g)$ turns the corresponding left eigenspace into the ordinary $\Gamma$-invariant cusp space on $B$ of central character
$$
                   \chi_l(a)=\chi(a)\lambda_l(a)^{-n}.
$$
This is an honest Hecke character since $a^n=N(a^r)$ on rational scalars. Do not drop this correction. By global reciprocity $G(F)B$ is the kernel of the determinant Artin map to $A$. Extension by zero now gives the subspace of ordinary GL cusps with central character $\chi_l$ supported on this kernel. Restriction gives its inverse: move any left rational matrix through the constant term by conjugating the radical. The kernel is clopen of finite index, so no boundary term occurs. The right action on the resulting space, restricted to $B$, must be twisted back by $\lambda_l\circ\det$ and multiplied by the common factor $\xi(p)$.

**Comparison of conventions.** For [Labesse–Schwermer, §§5.1 and 5.4](https://arxiv.org/pdf/1812.03033#page=10) take the ambient quotient of $G\times R_{K/F}\mathbf G_m$ by the same scalars and let $\nu(g,p)=\det g/Np$. For $z\gamma$ in the intersection of ambient adelic centre times rational points with $H(\mathbf A_F)$, send it to $[\nu(\gamma)]$. Changing the decomposition changes this value by a rational central image, exactly a global norm; the adelic central image is the idèlic norms. Rational diagonal matrices and adelic central corrections give surjectivity, and dividing by a rational central lift in the kernel gives $Z_H(\mathbf A_F)H(F)$. Thus their quotient $Z_1/Z_0H(F)$ is $D$. We count separately for each extension of the downstairs central character to $Z_1$, then sum; our proof does not invoke Theorem 5.4.1 as a formula for that sum.

## 3. At most one copy per sector

The support projection is averaging multiplication by $\beta\circ\det$ for $\beta\in A^\vee$. This finite group acts on the GL cuspidal summands by twisting. By GL cuspidal multiplicity one, in each orbit the fixed subspace injects by projection into **one** summand $\pi$ restricted to $B$: the other coordinates are determined by that one. Equivalently it is the fixed space of the stabilizer in that summand.

Here are details of the restriction argument, since $G(\mathbf A_F)/B$ need not be finite.

* Locally $G(F_v)/B_v$ is finite abelian by class field theory. Conjugation decomposes the bounded commutant of $\pi_v|_{B_v}$ into character spaces, each at most one-dimensional by Schur. Each nonzero space contains an intertwiner with a determinant self-twist. Normalize it to preserve a fixed local Whittaker functional, possible by GL genericity and uniqueness. Products then obey the character group law, not just a projective law. The normalizations are unitary: a unitary generator raised to its character order is scalar, so its eigenvalue on the Whittaker line has modulus one. Thus the commutant is commutative and finite-dimensional. Restriction is multiplicity-free, and the simultaneous plus space is the unique local constituent with that Whittaker functional.
* For almost all places the spherical line belongs to this plus space. Use a factorizable vector with nonzero global Whittaker coefficient: holding all other factors fixed gives the local functional. At good places all the twisting characters are unramified, so intertwiners preserve the spherical line. The nonzero functional forces their eigenvalue there to be one. For archimedean factors work on smooth vectors; bounded intertwiners preserve them.
* Expand finite tensors in these local summands, keeping the reference line outside finitely many places. This gives an orthogonal sum of irreducible restricted tensors, pairwise inequivalent at a differing place. Irreducibility follows because operators commuting with every finite factor algebra are scalar, by testing matrix entries on tensors with common reference tail. The global group really is the restricted product of the $B_v$ by integral unit norms almost everywhere.
* Different GL orbits cannot contribute the same right representation in one sector. A local overlap forces the two GL representations to differ by a local quotient character: decompose a nonzero bounded $B_v$-intertwiner under the finite quotient. These local characters extend from the decomposition subgroup to $A$. Hence the two isobaric sums over **all** twists by $A^\vee$ have identical good components, with repetitions. [Jacquet–Shalika II, Theorem 4.4](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf) gives the same global orbit.

The all-plus constituent always survives. Indeed multiplication by a stabilizing global determinant character fixes the global Whittaker functional at identity. On $\pi$ it equals the restricted tensor of the normalized local intertwiners: they implement the same twist, so differ by a scalar, and the nonzero functional fixes that scalar. The plus tensor is therefore fixed. More generally the product of the local eigencharacters must be trivial on the global stabilizer, and that condition suffices. This proves the upper bound after summing over the sectors. Passage from $B$ to the pairs and multiplication by a common character preserve equivalence and irreducibility by surjectivity.

## 4. One inducing character supplies every sector

Take an abelian $E/F$ containing $K$ of degree $n$, adjoining a cyclic degree-$r$ factor disjoint from $K$ as in [the prescribed determinant construction](FIXED-CENTRE-SIGN-SPECTRUM.md#3-realization-at-a-prescribed-determinant). Write $\epsilon$ for the sign of the regular permutation action. Choose a unitary Hecke character $\theta$ of $E$ restricting to $\chi\epsilon^{-1}$ on scalar idèles and having distinct local unit characters at the places above one completely split finite place. For clarity, choose that place away from the conductors of $\chi,\epsilon$. Prescribe inverse pairs of distinct unit characters, with the trivial character added in odd degree; their product is one. In $C_E$ the compact product of these local unit groups intersects the closed scalar $C_F$ in the diagonal units (test a principal discrepancy at a different completely split place). Character extension on their closed product gives $\theta$.

For each sector set
$$
 \theta_l=\theta\,(\lambda_l^{-1}\circ N_{E/F}),\qquad
 \pi_l=\mathrm{AI}_{E/F}(\theta_l),\qquad
 \pi=\mathrm{AI}_{E/F}(\theta).
$$
The norm factor is automorphic by transitivity through $K$, and invariant under $\mathrm{Gal}(E/F)$. Thus all characters have free orbit. Induce through a prime cyclic tower. At every step a nonidentity conjugate has a disjoint set of inducing characters after further base change back to $E$, so each induction is cuspidal by [Arthur–Clozel III, 4.2(e), §6](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=218). The central character is $\chi_l$ by the permutation sign times scalar restriction (check determinants cycle by cycle at good places and apply GL₁ uniqueness).

**The all-place check is essential.** For each $v$,
$$
               \pi_{l,v}\simeq\pi_v\otimes(\lambda_{l,v}^{-1}\circ\det).
$$
Here is a direct argument that also covers infinity. At a cyclic step $L/M$ of the tower, fix $w\mid u\mid v$ in $L/M/F$. Compare the local output parameter $P$ for the modified input with the original output twisted by $\lambda_{l,v}^{-1}\circ N_{M_u/F_v}$, denoted $Q$. Upstairs the inputs already differ by the pulled-back twist at **every** place over $u$, initially by definition of $\theta_l$. By [Henniart, Theorems 3–4 and §1.11](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=6), the restrictions of $P,Q$ to $W_{L_w}$ agree: both give the sum over the conjugate inputs, since norm pullback is restriction. At finite places retain the Deligne $\mathrm{SL}_2$ throughout.

Both outputs are fixed by every character of $D_w=\mathrm{Gal}(L_w/M_u)$: the global generating self-twist of Theorem 3 restricts to a generator of its character group by local reciprocity. Thus for $X=P,Q$ the projection formula gives
$$
 \mathrm{Ind}\,\mathrm{Res}\,X \simeq X\otimes\mathbf C[D_w]
 \simeq \bigoplus_{\eta\in D_w^\vee} X\otimes\eta
 \simeq X^{\oplus |D_w|}.
$$
Cancel the common multiplicity in the semisimple parameter category. This proves $P\simeq Q$, also when $D_w$ is trivial or the extension is $\mathbf C/\mathbf R$. Iterate down the tower. No global extension of the local twist is required; Theorem 5 alone would only cover finite places.

Consequently the right twist in §2 cancels exactly. Even the distinguished local plus constituents match, since twisting by determinant preserves the chosen Whittaker functional on the unipotent subgroup. Taking their restricted tensor gives one and the same right representation in every left sector, exactly once. This proves sharpness.

## 5. Every positive integer as a maximum

For any $b\ge2$ choose a prime $p\equiv1\bmod b$ and a different prime $q$ splitting completely in $\mathbf Q(\zeta_{bp},\sqrt[b]{p})$ by Chebotarev. Take the degree-$b$ subfields of the two prime cyclotomic fields of conductors $p,q$. They are disjoint by ramification and each conductor splits in the other field: $q\equiv1\bmod p$, and $p$ is a $b$-th power modulo $q$. All decomposition groups of the compositum are cyclic, including the archimedean ones. Its group is $C_b^2$. By [Tate's knot formula, Frei–Loughran–Newton Thm 6.1](https://arxiv.org/pdf/1508.02518#page=34) the knot has order $|\bigwedge^2 C_b^2|=b$. With $n=b^2$, the maximum is therefore $b$ at every unitary central character. For multiplicity one use a quadratic field and rank two.

**Small odd check.** For $b=3$ take $p=7,q=181$: $181^2=1\bmod7$ and $7^{60}=1\bmod181$, which are the two required cubic splitting tests (the stronger choice $q\equiv1\bmod p$ is unnecessary). Hence rank nine gives maximum **three**. At trivial centre take $\xi=1$, $E=K$; the regular permutation sign is trivial in odd order. The first completely split prime is 29: among primes below 29 other than the ramified 7, only 13 passes the first test, and $13^{60}\equiv132\bmod181$. At 29 both tests give one. Assign the nine places the powers $-4,-3,\ldots,4$ of an order-28 residue character. Their product is trivial, but no nonidentity translation preserves the labelling. These are local prescriptions for $\theta$, not a claim that its conductor is supported only at 29.

**Scope.** This proposal concerns actual cuspidal multiplicity. It supplies neither the general residual calculation nor a Galois parameter classification. Independent checks should concentrate on the all-place induction input, the right central correction, and the distinction between $G(F)\cap B$ and the image of rational pairs. No priority or Lean verification claim.
