# Global projectors for definite special unitary groups

## Decision and scope

This is a second audit of [the restriction test, §§1–3](https://github.com/jawest/langlands-atg/blob/0877f7157db6860d055746b24f6d9ad5ad8b5f60/research/reductive-reciprocity/FIELD-CUT-SU-RESTRICTION-TEST.md), with separate arguments for the signs and the extent of the loss. I worked on the preceding note as well.

* The rank-two sign is correct as a **full individual multiplicity** for the indicated tensors. A single Gaussian number implements both changes of member in the parity argument.
* The rank-eight loss is correct as a **loss of copies**. In fact at every sufficiently small finite level, exactly half the dimension at each allowed archimedean type and trivial special-unitary center is lost by insisting on trivial unitary center. This does not halve each irreducible multiplicity.
* There is a general obstruction to the proposed odd-rank examples. Under regular weak base change, the entire group of automorphic determinant self-twists has order dividing every cuspidal block rank and exponent at most two. Its class field is CM. The proof works even for strings of length greater than one. Several real places impose a simultaneous signature condition. Section 5 specifies the transfer inputs separately.

The first two assertions require no packet classification. Throughout, $E/F$ is CM with $F$ totally real, $G=U(V)$ for a positive definite Hermitian space of dimension $n$, $H=SU(V)$, $T=U(1)$, $C=T[n]$, $[D]=D(F)\backslash D(\mathbb A_F)$ and $B=[T]$. These quotients are compact. Use the determinant section $s(t)$ acting on one orthogonal line. Put $q(e)=\bar e/e$.

## 1. Two different projections

For a character $\eta$ of $B$ let $M_\eta$ multiply automorphic functions by $\eta(\det g)$. For an occurring irreducible $\pi$ of $G(\mathbb A_F)$ write $W_\pi$ for its whole automorphic isotypic space and $S_\pi$ for the stabilizer under these twists. The contribution of one twist orbit to the multiplicity of $\sigma$ is
$$
 \dim\mathrm{Hom}_{H(\mathbb A_F)}
       (\sigma,W_\pi^{M(S_\pi)}).
$$
In particular the relevant sign is the sign of multiplication on actual functions. Abstract local intertwiners can each be rescaled. For background see [Labesse–Schwermer, §5.1, Lemma 5.1.1 and Remarks 5.3.5](https://arxiv.org/pdf/1812.03033v2). Their generic comparison theorem is unnecessary here.

Indeed the determinant fibres have probability measures transported from $[H]$. For smooth finite-type vectors $f,f'$ upstairs the fibre inner product is continuous on $B$, and its Fourier coefficients are $\langle M_\eta f,f'\rangle$ up to inversion of the index. For vectors from two irreducible isotypic spaces these vanish outside the twists connecting them. Stabilizers are finite by the cited lemma (also by the bound below when applicable). Evaluation at the identity therefore gives zero between different orbits and within $W_\pi$ gives $|S_\pi|$ times the inner product after orthogonal projection to invariants. This proves the formula after rescaling. Completeness follows by continuous extension from the closed fibre and uniform approximation by smooth finite-type automorphic vectors. For the latter, average over small finite compact opens and approximate by compact archimedean Fourier sums. Each resulting level and finite set of weights has finite dimension by compactness and the finite double coset description.

The second projection uses $C_0=\mathrm{im}(C(\mathbb A_F)\to B)$. If $b=[z]\in B[n]$, $z^n=a\in T(F)$, set
$$
 L_bu(h)=u(s(a)^{-1}zh).
$$
This is well defined by rational conjugation and commutes with right $H$. It restricts to the central action on $C_0$. The closed span from a **fixed** upstairs central character $\Omega$ is the $\Omega|_{B[n]}$ space. Necessity follows by evaluation. Conversely extend a continuous eigenvector to the central saturation of the fibre by $u(zh)=\Omega(z)u(h)$. Two presentations differ precisely by the displayed relation. Extend continuously to the compact quotient and average against $\Omega$ before approximation. Continuous eigenvectors are dense by compact averaging. The orbit formula there uses twists trivial on $B^n$.

Thus for trivial downstairs center one must sum over the characters of
$$
 D_n=B[n]/C_0\simeq (T(F)\cap T(\mathbb A_F)^n)/T(F)^n.
$$
The map is $[z]\mapsto[z^n]$, with kernel and surjectivity immediate. Each character on $B[n]$ extends to $B$ by compact abelian duality. Two extensions differ by an $n$th power, by factoring the quotient character through $B^n$ and extending. One representative per character suffices.

## 2. Rank two and the sign on functions

Take $F=\mathbf Q$, $E=\mathbf Q(i)$, $V=\langle1,3\rangle$ and $D=E+Ew$ with $w^2=-3$, $wx=\bar xw$. Left multiplication by $d$ on the right $E$-space $D$ followed by right multiplication by $e^{-1}$ gives
$$
 G=\{(d,e):\mathrm{Nrd}d=Ne\}/\mathbf G_m,\quad
 \det(d,e)=q(e),\qquad H=D^1.
$$
The kernel is diagonal scalars, and norm preservation, polarization and dimension give the isomorphism, with Hilbert 90 on points.

Write $u=(-1+w)/2$, $O=\mathbf Z[u]+i\mathbf Z[u]$. Conjugation by $i$ preserves the first ring and norm is a sum of Eisenstein norms. The two nearest lattice errors have total squared norm at most $2/3$, giving right and left division with remainder. Thus one-sided ideals are principal and $\Gamma=O^\times=\langle u,i\rangle$ has order twelve. At 3 the unramified quadratic norm has even valuation, so the two norm terms have distinct valuation when nonzero and $O_3=\mathbf Z_3[i]+\mathbf Z_3[i]w$ is the maximal order in the division algebra. Elsewhere the trace discriminant has absolute value $9$ globally (two binary determinants of absolute value three), so the order is maximal. Splitting at odd primes other than 3 follows from unramified unit norms or split $E$ and at 2 from $-3=2^2+(\sqrt{-7})^2$.

Let $K_p$ be the image of unit pairs, $K_p^H=O_p^1$. For $H$, a finite adèle defines a principal fractional right ideal whose generator has everywhere unit positive rational norm, hence norm one. For $G$, unit reduced norms are surjective, so $\det K_p=q(O_{E,p}^\times)$. Hilbert 90 and Gaussian principality remove every determinant modulo rational determinants and these compact images. This proves both class numbers one. Stabilizers are $\Gamma$ and $(\Gamma\times\mu_4)/\{\pm1\}$ since local rational scalar valuations can be realized simultaneously over $\mathbf Q$.

At 3 scale $e$ to a unit, so $G_3=K_3$. Reduce $d$ modulo scalar units and $1+w^2O_3$. The quotient is
$$
 A\rtimes B_3=\mathbf F_9^+\rtimes(\mathbf F_9^\times/\mathbf F_3^\times).
$$
Indeed $1+xw$ gives the additive coordinate, Teichmüller units act by $b^{-2}$ and unit norms can be matched by $e$. The image of $H_3$ acts by the two signs on $A$ and contains $A$ since the norm of $1+xw$ is correctable by a principal scalar square. Induce the additive character with frequency $i$ under the trace pairing with $\exp(2\pi i\,\cdot/3)$. The four weights of the resulting irreducible $V_3$ have frequencies $\pm i,\pm1$. On $H_3$ the two pairs give inequivalent irreducibles $V_+,V_-$ respectively. The image of $u$ generates $\mathbf F_3\subset A$ and $i$ interchanges opposite weights. Only $\pm i$ annihilate $\mathbf F_3$, so the rational-unit invariant functional is unique up to scale and is the sum on those two coordinates in the permutation model.

At trivial infinity and level $K^3=\prod_{p\ne3}K_p$, compact reciprocity now gives a unique copy of $V_3$, realized as $v\mapsto[k\mapsto \ell(V_3(k_3)v)]$ for that functional $\ell$. Hence a unique automorphic $\pi$ supplies it with multiplicity one and lines of invariants elsewhere. Its center is trivial by the same torus class number and trivial action of integral scalars. Define
$$
 \eta(q(e))=\omega_{\mathbf Q(\sqrt{-3})/\mathbf Q}(Ne).
$$
This descends because base scalars give squares. It kills the level determinants away from 3 and the real torus. At 3 it is the residue quadratic norm sign on $B_3$. **In the displayed function model**, multiplication by it is $+1$ on the $\pm i$ pair and $-1$ on the $\pm1$ pair. Indeed only even powers of a generator of $B_3$ transport the former pair to the support of $\ell$, and only odd powers transport the latter. This proves the self-twist and fixes the absolute sign.

Here is the level check needed to turn this into an individual multiplicity. For $p\ne3$, the $K_p^H$ invariants decompose under the compact abelian determinant image. Each character occurring pairs nontrivially with a translate of the cyclic $K_p$-fixed line, so kills the determinant of $K_p\cap gK_pg^{-1}$ for some $g$. In $M_2(\mathbf Q_p)$ choose a basis simultaneously diagonalizing the two lattices by elementary divisors. Pair $\mathrm{diag}(Ne,1)$ in that basis with each integral unit $e$. This fills $\det K_p$ in the intersection, including at 2 where one must retain $q(O_{E,2}^\times)$ as the image. Thus the $K_p^H$ invariants are the same line. A self-twist must kill these determinants, is quadratic by the center, and at 3 has at most two choices by the order-four residue torus with pro-3 kernel. The class number gives $S_\pi=\{1,\eta\}$.

Let $\sigma_p^0$ be the $H_p$ span of the line. A commuting orthogonal projection is determined on that line, proving irreducibility. At $p\equiv5\bmod12$, $G_p$ is split and $\eta_p$ unramified quadratic on determinants. A translate by determinant valuation one generates $\sigma_p^1$. Unit determinants in $K_p$ and scalar squares show these two spans exhaust the restriction. A self-intertwiner normalized on the line has opposite signs on them, and equivalence would give a second invariant line. Use member 1 at a finite set $P$ of these primes, member 0 elsewhere away from 3, $V_\delta$ at 3 and trivial infinity. Then
$$
 m_H(\sigma(P,\delta))=\frac{1+\delta(-1)^{|P|}}2 .
$$
For empty $P$ the downstairs class number and $\Gamma$ calculation bound the two total multiplicities by one and zero. Evaluation at $1$ on $V_+$ is nonzero and the tensor generated by the local lines and $V_+$ is irreducible by restricted tensor product, attaining one. For each marked $p$ choose $e\in\mathbf Z[i]$ of norm $p$ and use **$(e,e)$** with the first $e$ in $D$. This rational conjugation preserves the entire automorphic spectrum, switches the member at $p$, preserves every other away-from-3 line and swaps the pairs at 3 by $p\equiv-1\bmod3$. This proves exhaustion independently of orbit counting. Taking $2+i$ and $4+i$ in succession gives the tests $(1,0),(0,1),(1,0)$ for $\varnothing,\{5\},\{5,17\}$. Compare [Labesse–Langlands, Proposition 7.3](https://publications.ias.edu/sites/default/files/ll-ps.pdf#page=68) for the order-two average in packet notation.

## 3. Rank eight and an exact dimension loss

Set $E=\mathbf Q(\sqrt{-17})$, $F=\mathbf Q$, $\alpha=(1+\sqrt{-17})/3$, $a=16/\alpha^8$. Since $N\alpha=2$, $a\in T(F)$. To find local roots choose a root of $X^8=16$ of norm two and divide by $\alpha$.

* At 2 use $1+i$ since $17$ is a square in $\mathbf Q_2$. At infinity use $\sqrt2$.
* At odd nonsplit $p\equiv1,7\bmod8$ use a base $\sqrt2$, covering ramified 17. At inert $p\equiv3,5\bmod8$ use respectively $1+i,\sqrt{-2}$ in the unramified quadratic extension. In the two cases the corresponding radicands $-1,-2$ are nonsquares.
* At split $p$ take $(r,2/r)$ for any base eighth root of 16. At least one of $2,-2,-1$ is square, giving such an $r$ via $\sqrt2,\sqrt{-2},1+i$ respectively.

All are units almost everywhere. None of $\sqrt2\,\mu_8$ belongs to $E$, by $E\cap\mathbf Q(\mu_8)=\mathbf Q$ and absence of a rational root. The defect embeds in the everywhere-local eighth-power kernel over $E$ since a global root has norm positive at every real place and eighth power of norm one. For any such element, Chebotarev in its splitting field shows each group element fixes some root. Over $E(\mu_8)$ the action is by translations, hence trivial. The cocycle on $(\mathbf Z/8)^\times$ with values in $\mathbf Z/8$ is a coboundary on each cyclic subgroup. Subtract a coboundary killing its value at $-1$. Its value at 5 lies in $\{0,4\}$ and the two generators determine it. Consequently $D_8=C_2$.

Write $X=[H]/C(\mathbb A_F)$, $R=H(F_\infty)/C(F_\infty)$, $b$ the nonidentity defect class. On $X$ the commuting actions of $R$ and $D_8$ are jointly free. Indeed if $s(a)^{-1}zh r=\gamma h c$ with $r$ archimedean, $\gamma\in H(F)$ and $c$ adelic central, the finite components imply that $s(a)\gamma$ is scalar. Scalarity at even one finite place implies rational scalarity, so its determinant $a$ is a global eighth power in $T$. This excludes a nonidentity defect even allowing $r$. For identity defect the same argument leaves only the identity in $R$.

**Level consequence.** For any sufficiently small compact open $J\subset H(\mathbb A_{F,f})$ let
$h_J=|X/(R\times J)|$. For every irreducible $\tau$ of $R$,
$$
 \dim\mathrm{Hom}_R(\tau,L^2(X)^{J,\pm})
        =\frac{h_J}{2}\dim\tau.
$$
Indeed $X/J$ consists of finitely many $R$ orbits, by discreteness of the finite double quotient and compactness. The involution exchanges these orbits in pairs for all sufficiently small $J$. Otherwise for a nested neighborhood basis one could take a converging subsequence of points, archimedean rotations and finite translations tending to identity, contradicting joint freeness. The $R$ stabilizers also become trivial uniformly. By the same limit argument all are eventually contained in an identity neighborhood of $R$ containing no nontrivial subgroup (use a faithful unitary matrix realization and powers of eigenvalues). Thus each pair supplies one regular $R$ representation to each sign. This proves the formula, including simultaneous uniformity in $\tau$. It also proves that the minus space contains genuine automorphic copies at every such weight. All dimensions here concern the trivial downstairs center.

At the representation level the answer remains $m_H(\sigma)=m_+(\sigma)+m_-(\sigma)$ for this center. Only the first term comes from trivial upstairs center. The level argument establishes neither equality nor disjoint support of these two functions of $\sigma$.

The argument persists after any odd-degree totally real extension $F'/\mathbf Q$ with $E'=EF'$. The roots persist locally and norm down would kill the original class raised to $[F':\mathbf Q]$, impossible. The upper bound is unchanged as $[E':E]$ is odd. For instance take $\mathbf Q(\zeta_7)^+$. In contrast if $\sqrt2\in F'$ the example dies and the whole defect is trivial, since $\mathrm{Gal}(E'(\mu_8)/E')$ is cyclic and the same translation argument applies. The number of real places alone does not decide the defect.

## 4. No odd self-twist under regular weak transfer

Here is the exact hypothesis **W** used in this section. At almost all finite places standard base change of $\pi$ has the data of
$$
 \Psi=\boxplus_i\Pi_i[d_i],\qquad
 \Pi_i[d_i]=\boxplus_{j=1}^{d_i}\Pi_i|\det|^{(d_i+1)/2-j},
$$
where $\Pi_i$ are unitary conjugate self-dual cuspidal representations of $\mathrm{GL}_{m_i}(\mathbb A_E)$. At each complex embedding over a real place the first infinitesimal coordinates of the evaluated list are real and pairwise distinct. These are the $p$ coordinates for $z^p\bar z^q$ with the indicated real shifts. One real place suffices except for the simultaneous signature assertion. Fixed conventional common unitary angular twists can be removed throughout.

**Theorem.** Under **W**, $S_\pi$ is elementary abelian of exponent dividing two, and
$$
                  |S_\pi|\mid\gcd_i m_i.
$$
Its class field over $E$, cut out by $\eta\circ q$ for $\eta\in S_\pi$, is $EL$ with $L/F$ totally real elementary abelian and $[L:F]=|S_\pi|$. In particular in odd dimension every automorphic determinant orbit contributes with the identity projector. This says nothing about the number of orbits over a given special-unitary representation or about purely local twists.

*Proof.* By scalar central characters $\eta^n=1$. The pullback $\chi=\eta\circ q$ is faithful as a construction on characters by Hilbert 90, trivial at infinity by connectedness, and satisfies $\chi^c=\chi^{-1}$ for the CM involution $c$. At good places base change of a determinant twist multiplies the standard data by $\chi$ or its inverse, according to reciprocity convention. At split places this is the determinant rule on the two dual factors and at unramified inert places the unramified torus character is trivial. By [Jacquet–Shalika, *On Euler products II*, §4](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=31) the multiset of shifted cuspidal factors is preserved. A shift is determined by the real exponent of the central character divided by rank. Since twisting does nothing at infinity, disjoint infinitesimal coordinates prevent even a permutation of distinct factors. Thus each $\Pi_i$ has every indicated self-twist.

Fix any finite subgroup of twists and write $K/E$ for its class field, $A=\mathrm{Gal}(K/E)$. By class field theory $|A|$ is the subgroup order and $K/F$ is Galois with conjugation operating on $A$ by inversion. For each $\Pi=\Pi_i$ we claim its iterated base change to $K$ consists of a **free transitive** $A$-set of cuspidal factors. We detail this step because separate divisibility by each character order would give a weaker result.

Choose a tower from $E$ to $K$ of prime-degree steps. At an intermediate $M$, the cuspidal factors have disjoint nonempty first-coordinate lists at a chosen complex place, together giving the original list for $\Pi$. Indeed every complex place splits completely at every step. Use [Arthur–Clozel, *Simple Algebras, Base Change, and the Advanced Theory of the Trace Formula*, III, Theorem 4.2(b),(c), pp. 202–203 and Theorem 5.1, p. 212](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=202) ([publisher](https://press.princeton.edu/books/ebook/9781400882403/simple-algebras-base-change-and-the-advanced-theory-of-the-trace-0)). The strong lifting assertion at split places supplies this infinity statement. Equivariance of the multisets under field automorphisms, duality and twisting through norms follows at good places and hence by cuspidal support uniqueness. Factors are unitary cuspidals, as in prime cyclic lifting (also the conjugate factors have equal central real exponent, necessarily zero).

For a next step $M'/M$ of degree $p$, a defining character extends from $\mathrm{Gal}(K/M)$ to $A$ by finite abelian duality. The associated norm pullback fixes the entire base change at $M$, hence each factor by the disjoint lists. Theorem 4.2(b) splits each factor into $p$ distinct conjugates. Children of different factors cannot coincide by disjointness at infinity. The new Galois group over $E$ acts transitively since it acts transitively on the parents by induction and the step kernel acts transitively on each family of children. There are $[M':E]$ children in total. This proves the claim and divisibility, which also bounds the whole group since any finite set generates a finite subgroup.

For an embedding $\iota:K\hookrightarrow\mathbf C$ let $j_\iota$ be complex conjugation at that embedding. The operation
$$
                    \sigma\longmapsto(\sigma^{j_\iota})^\vee
$$
permutes the factors over $K$ by conjugate self-duality downstairs. **It fixes every factor.** At $\iota$ it sends the first-coordinate multiset to the negatives of the second coordinates. For a unitary representation this equals the complex conjugate of the first multiset, since the contragredient is the complex conjugate representation and complex conjugation on coefficients exchanges the two coordinates with conjugation. This identity only uses infinitesimal characters and requires no Ramanujan assertion. Those first coordinates are real, so the sublist is unchanged. Disjointness gives the claimed fixation.

Conjugating the regular action of $A$ by this identity permutation implements inversion. Faithfulness forces $a=a^{-1}$ for every $a\in A$. Moreover two such conjugate-duality permutations compose to the action of the product of the two conjugations, hence $j_\iota$ is the very same element $j$ at all embeddings. Its fixed field $L$ is totally real and $K=EL$. Since $j$ splits the extension over $F$ and acts trivially on $A$, $\mathrm{Gal}(L/F)\simeq A$. This proves the theorem.

**Signature falsification test.** Over $\mathbf Q$ the unique real place leaves no further comparison once inversion is trivial. Over $F=\mathbf Q(\sqrt3)$, $E=F(i)$ take $M=F(\sqrt{\sqrt3})$. The rule $\eta(q(e))=\omega_{M/F}(N_{E/F}e)$ is well defined on $B$, nontrivial since $M\ne E$, quadratic and trivial at infinity. Its field over $E$ is $EM$. The two real conjugations restrict differently to $M$, one trivial and one nontrivial. Hence this plausible twist cannot stabilize any $\pi$ satisfying **W**, even in even rank. Replacing $M$ by its third quadratic partner in $EM/F$ reverses both signatures and does not help. In the rank-two example the partner of $\mathbf Q(\sqrt{-3})$ is the totally real $\mathbf Q(\sqrt3)$, so the example passes and attains the order bound.

## 5. Transfer ledger and limits

For compact $U(n)$ every highest weight $\lambda_1\ge\cdots\ge\lambda_n$ gives real distinct infinitesimal coordinates $\lambda_j+(n+1-2j)/2$, including the trivial weight. Only this evaluated information is needed. In particular, replacing every global Arthur string by the ordinary local parameter of the compact representation would be an unwarranted extra step.

**Several real places.** [Labesse, *Changement de base CM et séries discrètes*, Theorem 5.1, Remark 5.2 and Corollary 5.3, manuscript pp. 42–44](https://webusers.imj-prg.fr/~michael.harris/CBCM.pdf#page=42) gives weak base change and exactly infinitesimal compatibility. Its sign condition $(*)$ holds for compact infinity, and our anisotropic groups have no proper rational parabolic. Apply the [Mœglin–Waldspurger residual classification](https://numdam.org/item/ASENS_1989_4_22_4_605_0/) to the discrete GL summands. Conjugate-dual invariance of a discrete string implies that of its unitary cuspidal base by uniqueness of cuspidal support. This gives **W** without a general inner-form packet theorem. The degree restriction in this version of Labesse is real and must be respected.

**Including $\mathbf Q$.** Here is a second route with the quasi-split classification input explicitly exposed. Use [Chen–Zou, JEMS 27 (2025), 4769–4843](https://ems.press/content/serial-article-files/51452?nt=1), Theorem 2.1 for weak support. For generic global parameter their Theorem 2.6 with local Langlands at compact infinity gives the assertion directly. For general support the following derivation details the additional archimedean comparison.

1. Use their stable range $r>\dim V$, with upper quasi-split unitary group of dimension $M$ in their notation for the chosen tower. Theorem 3.1 puts the abstract theta lift in discrete spectrum. Theorems 3.3–3.4 and the proof of Proposition 4.1, especially (4.2)–(4.3), give its upper global support
$$
               (\Psi\chi_W^{-1}\chi_V)\boxplus\chi_V[M-n].
$$
Use the same splitting characters throughout. At infinity the upper member thus belongs to the upper packet for this localization, allowing the induced interpretation for unbounded parameters.
2. At that very place let $\phi$ be the **ordinary** tempered parameter of the compact lower member. By Chen–Zou (6.1) and Theorem 6.3, diagram (6.2), the same lift belongs to the packet with $\phi$ replacing $\Psi_v$. Only $\phi$ needs to be tempered in this step.
3. The input on the upper group is that its real packet members have infinitesimal character of the evaluated parameter. For the mechanism see [Mok, Theorem 2.5.1, pp. 32–33, (3.2.11), (3.4.25)–(3.4.26) and §8.2, p. 232](https://arxiv.org/pdf/1206.0882). In the endoscopic character relation take the endoscopic element $s_\psi$ so that the coefficients on the packet side are all $+1$. The stable expansion on the endoscopic side has the evaluated infinitesimal character on each factor by §8.2. Ordinary real endoscopic transfer sends these characters to the corresponding embedded infinitesimal character by the tempered character identities and compatibility of normalized induction with infinitesimal character. Equivalently apply the center via the Harish-Chandra isomorphism to the transferred character identity. Linear independence then gives the assertion for every constituent, with no cancellation from repeated labels. For $\Psi^+$ the induced definition on pp. 32–33 adds the specified shifts. Cancel the identical upper string as a multiset, even when there is overlap, then undo the common character twist. This gives **W**, without requiring that the two upper parameters coincide.

This second deduction uses the indicated published classification results with their foundations, including the caveats Chen–Zou record on p. 4771 about inputs to the quasi-split theory. It is not an independent stabilization proof. Section 4 stands separately for any instance of **W**. Neither the concrete audits nor the obstruction use a December manuscript.

Finally, for odd $n$ the central defect also vanishes independently. For each odd prime power dividing $n$, the translation argument of §3 reduces the local power problem to a cyclic cyclotomic group, whose generator fixes a root. Combine the coprime powers by Bézout and use positivity of the norm. Thus in odd dimension under **W** both corrections disappear for a compatible choice of upstairs center. The remaining orbit sum can still contain many different terms. In even dimension the two corrections have different sources, as the explicit examples demonstrate.
