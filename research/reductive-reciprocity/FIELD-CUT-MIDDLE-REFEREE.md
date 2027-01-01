# Referee report: the middle line on definite $U(3)$, at every finite level

**Verdict.** The middle-index rule in [Three lines, revision ee8f596e](https://github.com/jawest/langlands-atg/blob/ee8f596e3b4d8fb3b75b3c2dcb83f2772b7458be/research/reductive-reciprocity/FIELD-CUT-THREE-LINES.md) survives. Remove the hypothesis selecting a spherical member up to determinant twist **if the actual tempered local base-change parameter is the specified scalar with zero monodromy**. There is just one member on the local group. A rejected triple with these parameters stays absent at every finite level. The result does not exclude a representation merely because someone has assigned it the same inertial type.

I give a construction of the binary cuspidal sources, a check of the published signs and divisor, a rank-one proof of local irreducibility, and an exact principal-level counting formula extending the level-one test. No general linear reciprocity conjecture is required. The input in rank three is the published packet theory, not a reproof of stabilization.

## 1. Exact statement and reference audit

Take $F=\mathbf Q(\sqrt3)$, $E=F(i)=\mathbf Q(\zeta_{12})$, with CM involution $c$, $D=U(1)$ and $G=U(\langle1,1,1\rangle)$ for $E/F$. The absolute discriminant of $E$ is $12(-4)(-3)=144$, so $E/F$ is unramified at every finite place. Use the self-dual lattice at finite places. The unitary group there is quasi-split, including above 2. At the real places it is compact. These are isometry groups.

Let $\chi_j$ for $1\le j\le3$ be unitary Hecke characters of $E$ trivial on $\mathbf A_F^\times$, pairwise distinct at each infinite place with exponents $a_{jv}$ in $(z/\bar z)^{a_{jv}}$. Require equal unit restrictions at every inert place. Since a uniformizer comes from $F$, this is equality of the three full characters there. Let $\theta_j$ be the unique automorphic characters of $D$ pulling back to $\chi_j$ by $x\mapsto x/x^c$ (local and global Hilbert 90). Let $b_v$ be the global label of the middle exponent at $v$. Then there is exactly one candidate tensor with those **full** finite parameters and the compact infinity parameters. Its multiplicity is
$$
                         [b_1=b_2].                                      \tag{1}
$$
For $m>r>n$ the compact highest weight is $(m-1,r,n+1)$. At split places take normalized $GL_3$ induction from the three characters at one chosen place of $E$, irreducible because no quotient of unitary characters is a nontrivial modulus power. The inert constituent is computed in §2. The tensor is cuspidal when present, since $G$ has no proper rational parabolic.

**Sources and limits of checking.**

* Blasius–Rogawski (BR), [*Motives for Hilbert modular forms*, Invent. Math. 114 (1993), 55–87](https://doi.org/10.1007/BF01232663), [pp. 61–62](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0114/PPN356556735_0114.pdf#page=68), [p. 63](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0114/PPN356556735_0114.pdf#page=70), [p. 64](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0114/PPN356556735_0114.pdf#page=71). I checked the relevant primary passages in §§1.8–1.11, in particular (1.9.1), both sign tables and the inner-form display. Page 64 explicitly attributes the inner formula to an inference from Rogawski (14.6.1), p. 241. Cite BR for the formula in this precise form. Their later use of one noncompact infinite place is a sufficient condition for nonemptiness in their application. It is not required here.
* Rogawski, [*Automorphic Representations of Unitary Groups in Three Variables*, Chs. 11, 13–14](https://doi.org/10.1515/9781400882441), especially Theorem 13.3.2 for discreteness of the regular transfer. I could not inspect the entire monograph directly. I do not certify a verbatim statement of its numbering or a new proof of its trace identities. Section 3 below eliminates the need to infer the binary result from an account of Ch. 11. For an independent primary theorem covering quasi-split discreteness and local packet sizes see Mok, [*Endoscopic classification of representations of quasi-split unitary groups*, Theorems 2.5.1–2, pp. 32–35 in the linked text](https://arxiv.org/pdf/1206.0882#page=32), Memoirs AMS 235 (2015), no. 1108. Only the quasi-split assertion is used from that formulation. The classical proof takes the regular-transfer theorem of Rogawski as its rank-three global input. BR p. 62 alone asserts existence of transfer and then assumes a discrete target when introducing the multiplicity calculation. These are logically separate steps.
* The good-place and real normalizations are fixed below, so the three preimages can be checked with the common twist removed. The dichotomy in BR §1.11 about a **cuspidal linear** base change does not prove the binary assertion for an isobaric pair.

## 2. Inert rigidity and its exact boundary

Write $k=F_v$, $K=E_w$ unramified quadratic, $q=|\mathbf k|$. Let $\chi=\theta(x/x^c)$ be the common local character. If the Frobenius-semisimple base-change WD map is $\chi^{\oplus3}$ with $N=0$, twisting by $\theta^{-1}\circ\det$ reduces to three trivial lines. Equivalently, the scalar and zero-monodromy conditions here include the value of Frobenius. The twist follows on the dual side by multiplying the section by the central cocycle attached to $U(1)$.

After untwisting the parameter is trivial on $W_K$ and on the Deligne group. If the nontrivial action on $GL_3(\mathbf C)$ is $g\mapsto J\,{}^tg^{-1}J^{-1}$ for symmetric $J$, the image $(A,c)$ of a lift obeys $(A,c)^2=1$. Thus $AJ$ is nonsingular symmetric. Dual conjugation is congruence on $AJ$, so there is one section class. Its centralizer is $O_3(\mathbf C)$. The fixed center $\{\pm I\}$ meets both components, since $\det(-I)=-1$. Consequently
$$
 \pi_0(O_3)=\mathbf Z/2,\qquad
 \pi_0(O_3/\{\pm I\})=1 .
$$
The first group cannot be used to assign two different representations to this fixed quasi-split group. In pure-inner notation the central restriction selects a single character; the other pure class can represent an isomorphic odd unitary group with different marking. In quasi-split notation the second group is the one in [Mok, Theorem 2.5.1(b)](https://arxiv.org/pdf/1206.0882#page=32). The parameter is relevant, already visible in the diagonal minimal Levi. Untwisted it is unramified and the spherical constituent of normalized $I(1)=\mathrm{Ind}_{B(k)}^{G(k)}1$ has this parameter (the norm eigenvalues are $1,1,1$). The packet bijection therefore forces
$$
                  \pi_v=(\theta\circ\det)\otimes I(1).                   \tag{2}
$$
Here are the details justifying the full induction in (2), independently of a reducibility table.

**Rank-one check.** Let $N$ be the unipotent radical, $\delta$ the Borel modulus and $w$ the nontrivial relative Weyl representative. In the normalized smooth model evaluation at 1 takes an intertwining endomorphism to a right $B$-eigenfunctional of character $\delta^{1/2}$. This map is injective by right translations. The kernel of evaluation on the model itself is $C_c^\infty(N)$ by restriction to $wn$ in the open Bruhat cell. On this kernel such a functional is a multiple of Haar integration by $N$-invariance.

That multiple must vanish. Take a split torus element $a$ with $aNa^{-1}$ acting by contraction on compact balls, for instance $\mathrm{diag}(\varpi,1,\varpi^{-1})$ in a Witt basis. For $f_0$ the positive normalized spherical vector, $h=R(a)f_0-\delta(a)^{1/2} f_0$ lies in the kernel of evaluation. For a sufficiently large compact ball $L$ containing its open-cell support, put $f(n)=f_0(wn)$. Change variables using $wa w^{-1}$ and the modulus to obtain
$$
 \int_L h(wn)\,dn
 =\delta(a)^{1/2}\left(\int_{a^{-1}La} f(n)\,dn-\int_L f(n)\,dn\right)>0 .
$$
Use expanding conjugates of a compact open subgroup with $aLa^{-1}\subsetneq L$, available from the positive root filtration. Positivity holds by Iwasawa decomposition. Every such eigenfunctional kills $h$, forcing its integral coefficient to vanish. Hence the endomorphism ring is scalar. Normalized unitary induction is admissible and completely reducible here: orthogonal projection onto a closed invariant subspace preserves smooth vectors, and density on each finite-dimensional compact-open fixed space rules out proper dense smooth submodules. This proves irreducibility, including dyadic residue characteristic.

**What one may weaken.** For three individually $F_v^\times$-trivial lines, equality on units already forces equality as characters. For arbitrary tempered parameters equality of inertial types alone does not. For example, unramified spherical parameters with norm eigenvalues $(u,1,u^{-1})$, $|u|=1$, have trivial inertia and $N=0$ for every $u$. Also $\mathbf1\otimes\mathrm{Sym}^2$ of the Deligne $SL_2$ has scalar Weil part in the $W\times SL_2$ convention but nonzero monodromy. In WD-pair notation its Weil diagonal acquires norm powers. Finally, for distinct local conjugate-orthogonal characters with multiplicities $n_i$ the same computation gives $\prod O_{n_i}$ modulo the common sign. The component quotient has orders $1,2,4$ for partitions $3,2+1,1+1+1$ respectively: the relation is $(n_i\bmod2)_i$. Thus the singleton conclusion is sharp within this line locus.

## 3. Constructing all three binary sources without a binary multiplicity assumption

First twist by $\theta_1^{-1}\circ\det$ globally, renaming the characters. At every inert finite place all three lines are now trivial. The shift of exponents at either real place is constant down that column, preserving order. A global twist preserves automorphic multiplicities. It is important to perform the sign computation on this untwisted problem, rather than assume that every normalization of local transfer factors is invariant under a separate local twist.

Fix a unitary extension $\mu$ of $\omega=\omega_{E/F}$ to the idèle classes of $E$, unramified at every finite inert place. In this example one can use the following direct construction. In $C_E=E^\times\backslash\mathbf A_E^\times$ multiply the image of $C_F$ by the product of inert unit groups, embedded with all other components one. Their intersection is the image of the corresponding $F$-units: a principal correcting element fixed by conjugation at the archimedean places already belongs to $F$. The image of $C_F$ is closed by compactness on norm one and squaring on positive norms. The other factor is compact. Thus $\omega$ times the trivial character is continuous on the product and extends by character extension for locally compact abelian groups. One may make the extension trivial on the positive norm direction using the radial splitting from $F$. At real places its angular exponent is odd, and any radial factor there vanishes because its restriction to $\mathbf R^\times$ is the sign. At inert places $\mu(\varpi)=-1$.

Fix singleton $j$ and remaining labels $k,l$. Set $\lambda_k=\chi_k\mu^{-1}$, $\lambda_l=\chi_l\mu^{-1}$. These restrict to $\omega$, and both obey $\lambda^c=\lambda^{-1}$ since $\omega$ kills norms. Choose a unitary idèle class character $\tau$ of $E$ extending $\theta_k/\theta_l$ on $D(F)\backslash D(\mathbf A_F)$. This subgroup embeds in $C_E$ by inclusion and is compact, hence closed. Thus
$$
 \tau/\tau^c=\lambda_k/\lambda_l,\qquad
 \xi=\tau^c\lambda_k,\qquad
 \xi|_{C_F}=\omega\,\tau|_{C_F}.
$$
The ratio is nontrivial even at each infinite place. By [Jacquet–Langlands, *Automorphic Forms on GL(2)*, Proposition 12.1, p. 207](https://publications.ias.edu/sites/default/files/automorphic-forms-on-gl2_rpl_9.pdf#page=213), quadratic induction of $\tau$ gives a cusp $\pi$ on $GL_2/F$, central character $\omega\,\tau|_{C_F}$ by the determinant of induction.

Use the quasi-split binary model with skew form $\left(\begin{smallmatrix}0&1\\-1&0\end{smallmatrix}\right)$, multiplying by a trace-zero scalar to obtain a Hermitian form if desired. Its unitary similitude group is
$$
 GU(2)=(GL_2\times\mathrm{Res}_{E/F}\mathbf G_m)/
       \{(aI,a^{-1}):a\in\mathbf G_m\},\quad
 (g,z)\mapsto zg,\quad \nu(g,z)=\det(g)N(z).
$$
The formula follows by the determinant identity on the skew form and equality of dimensions after base change. The displayed kernel is split, so rational and local lifts exist. The product $\pi(g)\xi(z)$ in the automorphic function model descends by the central identity. Restriction to $\nu=1$ is nonzero for a choice of vector by right translation. Its constant term vanishes because the upper unipotent is exactly the $GL_2$ upper unipotent. This produces a genuine cuspidal constituent on quasi-split $U(2)$, with the following local checks.

* At split $v$ under first projection take $(g,z)=(g,(1,\det(g)^{-1}))$. The parameter pair is $(\tau_w,\tau_w^c)/\xi_w^c=(\lambda_{k,w},\lambda_{l,w})$.
* At inert $v$, $\tau_w$ is invariant under $c$, so write it as $d\circ N$ with $d$ a local character of $F_v^\times$ (Hilbert 90 and extension from the norm subgroup). The linear induction has characters $d,d\omega_v$. On the binary torus $x\mapsto\mathrm{diag}(x,\bar x^{-1})$ take $g=\mathrm{diag}(1,N(x)^{-1})$, $z=x$. The inducing character becomes $d(Nx)^{-1}\xi_w(x)=\lambda_{k,w}(x)$, equal to $\lambda_{l,w}(x)$. Moduli agree on restriction since the unipotent is unchanged. The normalized rank-one induction has standard base change $(\lambda_{k,w},(\lambda_{k,w}^c)^{-1})$, here $(-1,-1)$ on a uniformizer. For the function-model restriction use $GU(2)=B_{GU}U(2)$ since the Borel realizes every similitude. Thus restriction of the local induced model to $U(2)$ gives the indicated principal series, with no unexamined cosets. Its bounded parameter has centralizer $O_2$ before central quotient (the two lines have binary parity), so one must not infer binary singleton from ternary singleton. One can take a hyperspecial vector locally; for the global argument the packet is what matters.
* At a real place the derived group is $SL_2(\mathbf R)$. Restricting the dihedral discrete series gives the two possible holomorphic directions, with infinitesimal difference $2|a_{kv}-a_{lv}|$ in angular coordinates on $\mathbf C^\times$. The center is $\xi|_{U(1)}$, whose pullback is $\xi/\xi^c=\lambda_k\lambda_l$. Hence the two angular exponents, determined by their sum and absolute difference, are precisely those of $\lambda_k,\lambda_l$. The same statement follows from the tensor identity $(\tau,\tau^c)/\xi^c=(\lambda_k,\lambda_l)$ on the complex Weil subgroup.

Consequently the global binary packet has the stipulated standard base change. It is cuspidal; the construction uses the norm-induction criterion only for $\tau$, never for the reducible pair. A change of extension of $\theta_k/\theta_l$ multiplies $\tau$ by a norm character and has cancelling effects in the restriction. The auxiliary choice cannot create a fourth preimage.

## 4. Three preimages, signs and the global product

For each $j$ pair the binary packet of §3 with $\theta_j$ on $U(1)$. The $2+1$ embedding multiplies the binary standard base change by $\mu$ and leaves the singleton unchanged. On the binary pair the compensating auxiliary factor is $\mu^{-1}$. These are compatible choices since both restrict to $\omega$. At a split place the same unordered normalized induction results for all $j$. At an inert place the two binary $-1$'s are multiplied by $-1$ and the singleton is $1$. The local sources are identical as packets at these places, and §2 gives the unique ternary member. At infinity the three distinct exponents determine the discrete packet. Thus there is one quasi-split target packet. The toral triple is regular, excluded from the semi-regular exception in the regular-transfer criterion of Rogawski, Thm. 13.3.2.

Here is also the quasi-split discreteness check in the alternative published classification. The formal sum of the three distinct unitary conjugate-orthogonal lines, each with trivial Arthur factor, is a generic discrete parameter for quasi-split $U(3)$ and the untwisted base-change embedding. The sign is orthogonal because each line is trivial on $C_F$ (equivalently the Asai plus character on $F$ is trivial). Its centralizer modulo the fixed center is the sign cube modulo the diagonal, finite. The same two-line test in rank two uses conjugate-symplectic lines since their restrictions are $\omega$. In the three-line case [Mok, pp. 34–35, immediately before Theorem 2.5.2 and (2.5.8)](https://arxiv.org/pdf/1206.0882#page=34) gives trivial global epsilon character for a generic parameter. The trivial local labels exist at all finite places and on the quasi-split group at infinity (the Whittaker member). This supplies a discrete quasi-split tensor with the prescribed local parameters. This is a separate use of the published quasi-split classification, not a claim to have audited all its stabilization dependencies. In the classical description the finite packets in this check are the singleton principal series just computed, and the real packets are the usual discrete series packets. No identification of two different choices of ramified packet labelling is needed.

The three sources differ by their singleton characters, so [BR p. 62](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0114/PPN356556735_0114.pdf#page=69), which gives $|X|=1$ or $3$, forces exactly three. In particular no other source, noncuspidal or otherwise, remains. The order of the binary pair gives no second copy.

At each finite place BR pp. 63–64 identify the sign with the quasi-split sign. Their existence of a positive member for each source suffices on a singleton packet, including at an arbitrarily ramified split place. At an inert place it is also their positive unramified member after the global twist. No finite Hasse correction remains. This is an argument on the isometry group; it does not require replacing the chosen lattice or extending a similitude character.

For clarity let $\mu_v(z)=(z/|z|)^{2t+1}$. A binary exponent from $a$ becomes $2(a-t-1)+1$. Reading the source display and the **compact** display separately on [BR p. 63](https://gdz.sub.uni-goettingen.de/download/pdf/PPN356556735_0114/PPN356556735_0114.pdf#page=70) gives

| singleton exponent | binary labels | BR source | compact sign |
|---|---|---|---|
| $m$ | $r-t-1,n-t-1$ | $\sigma^-$ | $-1$ |
| $r$ | $m-t-1,n-t-1$ | $\sigma^o$ | $+1$ |
| $n$ | $m-t-1,r-t-1$ | $\sigma^+$ | $-1$ |

The quasi-split $\pi^o$ column on that page has three positive signs. Substituting it at compact places would erase the obstruction. The formula at the bottom of p. 63 is the inner analogue of (1.9.1) with $n=1+|X|$, explained at the top of p. 64. In particular the later specialization to stable cuspidal sources on p. 64 does **not** restrict that preceding formula to $|X|=1$. For $s_{jv}=2[j=b_v]-1$ it yields
$$
 m_G=\tfrac14\left(1+\sum_j s_{j1}s_{j2}\right)=[b_1=b_2].
$$
The signs multiply to $+1$ across each row of three singleton cuts at a fixed real place. If the middles differ, two products are negative. This also checks the normalization against the three nonidentity elements of $(\{\pm1\}^3)/\{\pm I\}$.

**Root-number falsification.** There is no further global root number in BR's cuspidal-source formula. The quasi-split tensor with the $\pi^o$ column twice and the specified finite members has multiplicity one. A proposed additional sign on even one of the three summands changes that value. The non-tempered one-dimensional binary-source formula is a different case. Genericity in the alternative quasi-split calculation independently gives the same answer. Neither argument asserts that all local Rankin epsilon factors equal one.

## 5. Every principal level, with conductors allowed

Let $K_v(0)$ be the hyperspecial group and $K_v(n)$ the kernel of reduction modulo $\mathfrak p_v^n$ for $n\ge1$. Fix a vector of nonnegative exponents $(n_v)$ with finite support. Write $c_v$ for the largest conductor exponent on the three split unit characters, or that of the common $\theta_v$ on $D(F_v)$ at an inert place. Conductor zero means trivial on maximal compact units. At inert places the unit quotient $x\mapsto x/x^c$ maps principal units onto norm-one principal units at each positive depth. Indeed if $x/x^c\equiv1$ with $x$ a unit then its reduction is fixed, hence comes from a base unit by unramified descent. Dividing by a lift gives the desired representative. Thus the two conductor conventions agree even at 2.

For one global triple the dimension of its finite fixed vectors, multiplied by its actual multiplicity, is
$$
 [b_1=b_2]\prod_v [n_v\ge c_v]\,d_v(n_v),\qquad d_v(0)=1,
$$
$$
 d_v(n)=q_v^{3(n-1)}
 \begin{cases}
 (q_v^2+q_v+1)(q_v+1)&v\text{ split},\\
 q_v^3+1&v\text{ inert}
 \end{cases}\qquad(n\ge1).                                             \tag{3}
$$
Indeed Iwasawa restriction to $K_v(0)$ is induction from its integral Borel, with trivial modulus there. By normality of $K_v(n)$ the inducing character must be trivial on its intersection with the Borel. This gives exactly the conductor cut, using the middle norm-one diagonal in the inert case. If it passes, each coset of the Borel in the finite quotient contributes one dimension. At split places count a line and a plane containing it. At inert places a flag is an isotropic line. In a Witt basis the affine chart is $\mathrm{Tr}x+y\bar y=0$ with $q_v^3$ solutions and one point at infinity. The flag scheme is smooth of dimension three, so every further lift multiplies the count by $q_v^3$. For an open compact inside the chosen product of hyperspecials and containing the principal level, the fixed space is obtained by averaging its finite quotient on these induced spaces. In particular shrinking the level cannot turn multiplicity zero into a positive multiplicity.

### Summing over characters at a given level

Orient the complex embeddings by $\zeta_{12}\mapsto\zeta_{12},\zeta_{12}^5$. For the compact highest weights add $(1,0,-1)$ to get decreasing triples $A,B$. Let $S$ be the product over split places of the finite unit groups modulo depth $n_v$, and $I$ the corresponding product of inert norm-one unit groups, taking a trivial group at depth zero. Use first projection at split places. Let $\zeta_S,\zeta_I$ denote the images of $\zeta_{12}$ in these groups, of orders $s,i$ respectively. For integer $u$ set
$$
       M_{ab}(u)=[\,A_a+5B_b+u\equiv0\pmod{12/s}\,].
$$
Then the number of occurring systems of this compact type with finite fixed vectors in the stated common-inert locus is
$$
 \boxed{\displaystyle
 \frac{|I|}{i}\left(\frac{|S|}{s}\right)^3
 \sum_{u\in(12/i)\mathbf Z/12\mathbf Z}
 M_{22}(u)\big(M_{11}(u)M_{33}(u)+M_{13}(u)M_{31}(u)\big).}             \tag{4}
$$
For the compact-type multiplicity in fixed vectors multiply (4) by $\prod_v d_v(n_v)$. Do not also multiply by the dimensions of the real types unless counting vector-space dimension.

To prove (4), the Minkowski bound $18/\pi^2<2$ gives class number one for $E$. Split valuations on $D$ are supplied separately by $x/x^c$ for generators of prime ideals. Thus real characters and finite compact characters determine an automorphic character uniquely if they agree on the sole relation group, the global norm-one units $\mu_{12}$ by Kronecker. More explicitly their product must be trivial on that group. Each inert compact character is shared by the three lines. Its value on $\zeta_I$ has additive exponent $u$ modulo 12, with exactly $|I|/i$ choices per feasible value. For a line joining $A_a$ to $B_b$ the split compact character must have exponent $-A_a-5B_b-u$ on $\zeta_S$. Restriction to a cyclic subgroup of a finite abelian group is onto on duals, giving $|S|/s$ choices precisely when $M_{ab}(u)=1$. The three choices are independent. Regularity labels by the first column, and (1) leaves just the two permutations fixing position two. This proves (4), including its level-zero specialization.

## 6. Sharp controls and scope

At a single prime over 13 the base splits rationally and $E/F$ splits. In depth one the split unit group has order 12, and the roots of unity reduce injectively, so (4) always gives **two** systems. At a single prime over 11 the base again splits rationally but $E/F$ is inert. The norm-one residue group also has order 12 and reduction is injective. This time there is only a shared translation $u$. Take $A=(2,1,0)$ and $B=(19,14,0)$. For the identity matching the sums modulo 12 are $(1,11,0)$, and for the extreme swap they are $(2,11,11)$. Neither is constant, so even arbitrary common inert characters there give **zero**. The transposition of the top and middle has all sums zero and is rejected by (1), at any level. With $B=(14,7,0)$ exactly the identity works at depth one over 11. Its fixed dimension is $11^3+1=1332$. The contrast is a restriction on allowed global characters as well as on individual local representations. For a positive depth at an inert prime the exponent in (4) is a single variable, even when the finite norm-one group is large.

The following check enumerates unit character values directly for these two residue groups. The sign test uses the character products rather than preselecting the middle-preserving matchings.

~~~python
from itertools import permutations,product
P=list(permutations(range(3)))
def multiplicity(p):
    return (1+sum((2*(a==1)-1)*(2*(p[a]==1)-1) for a in range(3)))//4
assert [multiplicity(p) for p in P].count(1)==2
def brute(A,B,inert,split):
    ans=0
    for p in P:
        for u in (range(12) if inert else [0]):
            for x in product(range(12) if split else [0],repeat=3):
                if all((A[a]+5*B[p[a]]+u+x[a])%12==0 for a in range(3)):
                    ans+=multiplicity(p)
    return ans
A=(2,1,0)
for B,b in [((14,7,0),1),((19,14,0),0)]:
    assert brute(A,B,False,False)==brute(A,B,True,False)==b
    assert brute(A,B,False,True)==2
    assert brute(A,B,True,True)==24
assert brute((36,12,0),(48,24,-12),False,False)==2
assert 11**3+1==1332 and (13**2+13+1)*14==2562
print("all controls passed")
~~~

The result is about the prescribed complete tempered three-line parameters. In particular, if a transfer is already known with these parameters at the inert places, the spherical-up-to-twist hypothesis on the unitary side is redundant. A theorem that **assumes** sphericality in order to construct a weak transfer cannot be bootstrapped into an all-place inverse theorem by that observation alone. This report does not assume such a bootstrap, classify the non-scalar inert packets globally, or apply the criterion to a cuspidal two-dimensional linear block.
