# Discrete geometric parameters and tempered packets for split $\mathrm{GSp}_4$

## Abstract

Fix a geometric similitude character over a number field. We give a conditional correspondence for semisimple four-dimensional geometric representations with a perfect alternating pairing and finite centralizer modulo scalars. The two possibilities are an irreducible spin representation and a sum of two distinct planes of equal determinant. The corresponding general-type and Yoshida packets have different multiplicity laws. All choices of local packet members occur in general type. In Yoshida type exactly the choices with an even number of negative signs occur. Each occurring representation is cuspidal with multiplicity one.

The arithmetic inputs are specified general-linear reciprocity, functoriality and local comparison statements. Under their classical interpretation, full weight–monodromy implies temperedness after the common norm twist. Tensor comparison transports the actual alternating form through Weil–Deligne realization at every finite place, including those dividing the coefficient prime. Labeled Hodge weights and real conjugation recover the infinite parameters. A pair of examples over $\mathbf Q$ admits an independent proof by modularity and quadratic automorphic induction. The appendix separates the mathematical argument from the scope of the Lean verification.

## 1. Objects, inputs and theorem

Let $F$ be a number field, $\Gamma_F$ its absolute Galois group, $\ell$ a prime, and $\iota:\overline{\mathbf Q}_\ell\xrightarrow{\sim}\mathbf C$ a field isomorphism. We use geometric Frobenius, local reciprocity sending uniformizers to geometric Frobenius, ordinary local Langlands normalization and normalized induction. Write $\nu=|\cdot|_{\mathbf A_F}$ and $G=\mathrm{GSp}_4$. In the identification $\widehat G\simeq\mathrm{GSp}_4(\mathbf C)$, the defining four-dimensional representation is spin. Write $\operatorname{sim}$ for the similitude character on either side.

A geometric representation is continuous, unramified outside finitely many places and de Rham at every place above $\ell$. Fix a geometric character $\mu_\ell$ with coefficient line $M$ and algebraic Hecke partner $\chi$. Consider semisimple geometric representations $\rho$ on a four-dimensional $\overline{\mathbf Q}_\ell$-space $V$, equipped with a perfect equivariant alternating form $B:V\otimes V\to M$. Take classes up to equivariant isometry with the target line fixed. Call the class **discrete** if

$$
C(V,B)=Z_{\mathrm{GSp}(V,B)}(\rho(\Gamma_F))/Z(\mathrm{GSp}(V,B))
$$

is finite. This is a condition on the global image.

### 1.1. Conditional arithmetic inputs

We assume the following classical statements in the ranks and for the objects used here. The links identify the corresponding interfaces in [the pinned GL source at 9924a35](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L170-L196). Their identification with the indicated classical objects is part of the hypotheses.

1. **GL reciprocity.** Use the two-way correspondence between irreducible geometric representations and $L$-algebraic cuspidal GL representations, with uniqueness, direct sums, duals, determinants, characters and almost-everywhere Frobenius–Satake comparison. Use isobaric sums for semisimple inputs. See the [adic statement](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/NumberFields/ReciprocityModels/AdicStatement.lean#L16-L35).
2. **Exterior square.** For the irreducible spin case use compatibility with the degree-six exterior square, including its isobaric constituents and their common real norm exponent. See [algebraic lifts and exponents](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Lifts/Statement.lean#L33-L42), [arithmetic composites](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Lifts/Statement.lean#L69-L74) and [subquotients](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Transfers/Statement.lean#L57-L65).
3. **Local comparison.** For globally semisimple geometric inputs use full finite-place GL comparison with Frobenius-semisimplified Weil–Deligne (WD) pairs, preserving the Weil action and monodromy simultaneously. Use potentially semistable comparison above $\ell$ and the same normalization in rank one. See the [local definition](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L15-L54) and [compatibility clauses](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L93-L118).
4. **Weights.** Use an integral purity weight for each irreducible geometric block, full weight–monodromy at every finite place, and the labeled Hodge and complex-conjugation comparisons at infinity. The precise uses are in §3. See [existence of weights](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/NumberFields/HasseWeilTransport/Statement.lean#L63-L67) and [the placewise conditions](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L97-L115).

The classical automorphic inputs are Gan–Takeda's strong generic transfer and local correspondence, the real tempered correspondence, and Gee–Taïbi's split multiplicity formula with its underlying classification and trace-formula inputs. We use their results for arbitrary number fields. No hypothesis of regular infinity type, totally real ground field or global square root of $\chi$ is imposed.

### 1.2. The correspondence

Write $\Pi^{\rm ar}$ for the GL spin transfer in arithmetic normalization and $w$ for the common spin weight. We distinguish arithmetic and unitary normalizations throughout. Our convention is

$$
\Pi^\circ=\Pi^{\rm ar}|\det|^{w/2},\qquad
\chi^\circ=\chi\nu^w,\qquad
\pi^\circ=\pi^{\rm ar}|\operatorname{sim}|^{w/2}.
\tag{1}
$$

An automorphic object on the right is a split packet with its **arithmetic normalization retained**. Its central character in that normalization is $\chi$, and its arithmetic spin transfer is $L$-algebraic. In unitary normalization it is given by one of the following two global parameters. The symbol $[1]$ means that the Arthur $\mathrm{SL}_2$ acts trivially.

| Type | Arithmetic input | Global parameter in unitary normalization |
|---|---|---|
| General type, also called stable | Absolutely irreducible $V$ | $\Pi^\circ[1]$ with $\Pi^\circ$ cuspidal on $\mathrm{GL}_4$ of symplectic type for $\chi^\circ$ |
| Yoshida | $V_1\oplus V_2$ for inequivalent absolutely irreducible planes of determinant $\mu_\ell$ | $\tau_1[1]\boxplus\tau_2[1]$ with distinct cuspidal $\mathrm{GL}_2$ representations of central character $\chi^\circ$ |

Explicitly, the general-type GL partner has central character $(\chi^\circ)^2$, satisfies $(\Pi^\circ)^\vee\otimes\chi^\circ\simeq\Pi^\circ$, and has the twisted exterior-square pole at one in (7). In the inverse direction one specifies $w\in\mathbf Z$ and undoes (1) to obtain the prescribed $\chi$ and $L$-algebraic GL transfer. The exponent on the positive real split center of $\chi$ determines $w$ uniquely whenever such a marking exists. In the Yoshida row the two summands are unordered.

**Theorem.** Under §1.1 the two rows exhaust the discrete arithmetic classes and give a bijection with the indicated arithmetically marked packets, equivalently with their globally generic cuspidal isomorphism classes. In unitary normalization every localization is tempered. Write $\phi_v^\circ$ for the ordinary local parameter and $m_v=\operatorname{sim}\phi_v^\circ$. Let $D$ consist of the places where

$$
\operatorname{spin}\phi_v^\circ\simeq U_v\oplus U'_v,\qquad
\dim U_v=\dim U'_v=2,\qquad \det U_v=\det U'_v=m_v,
\tag{2}
$$

with both planes irreducible, possibly equivalent. At finite places take irreducibility on $W_{F_v}\times\mathrm{SL}_2(\mathbf C)$, including the Deligne factor. At infinity use the ordinary Weil group.

The set $D$ is finite. Each local packet there has two members labeled $+$ and $-$ in Whittaker normalization. All other local packets are singletons. Let $\pi^\circ(T)$ select the negative member precisely at $T\subseteq D$.

| Type | Cuspidal multiplicity of $\pi^\circ(T)$ | Number of occurring members |
|---|---|---|
| General type | $1$ | $2^{\#D}$ |
| Yoshida | $(1+(-1)^{\#T})/2$ | $1$ for $D=\varnothing$, otherwise $2^{\#D-1}$ |

The unique globally generic member is $\pi^\circ(\varnothing)$. For every occurring $T$, put $\pi_T^{\rm ar}=\pi^\circ(T)|\operatorname{sim}|^{-w/2}$. At every finite place $v$, including $v\mid\ell$, the ordinary WD realization $\mathcal D$ satisfies

$$
\boxed{\mathcal D(\phi_{\pi^{\rm ar}_{T,v}})
  \simeq_{\mathrm{GSp}_4(\mathbf C)}
  \iota\,\mathrm{WD}_{F_v}(V,B,\mu_\ell)^{F\text{-ss}}.}
\tag{3}
$$

This equality includes the prescribed multiplier, inertia and the nilpotent operator. The infinite parameters are determined by §3.2. The arithmetic class determines the common ordinary parameters. Recovering an individual occurring representation requires the additional choice of an allowed $T$.

An unmarked unitary packet loses arithmetic information. For instance, $V(k)$ has multiplier $\mu_\ell(2k)$ and weight $w-2k$, and yields the same unitary packet. The inverse above fixes the arithmetic multiplier and normalization. Cuspidality in arithmetic normalization means cuspidality after the common twist (1). Multiplicities refer to the unitary discrete spectrum.

## 2. Centralizers and quadratic self-twists

Set $U^\dagger=U^\vee\otimes M$. Decompose $V$ into isotypic spaces and group the irreducibles under $U\mapsto U^\dagger$. Schur's lemma gives the following factors of $H=Z_{\mathrm{Sp}(V,B)}(\rho(\Gamma_F))$ over the algebraically closed coefficient field.

| Orbit | Form on the multiplicity space | Factor of $H$ |
|---|---|---|
| $U\not\simeq U^\dagger$, each of multiplicity $a$ | Perfect duality | $\mathrm{GL}_a$ |
| $U\simeq U^\dagger$ of alternating type | Symmetric | $\mathrm O_a$ |
| $U\simeq U^\dagger$ of symmetric type | Alternating, $a$ even | $\mathrm{Sp}_a$ |

Indeed a selfdual irreducible has a unique line of equivariant pairings, on which transpose acts by a sign. The multiplicity form has the opposite sign. Different orbits are orthogonal. A commuting similitude can be rescaled to an isometry, so $C(V,B)=H/\Delta\mu_2$.

Finiteness is therefore equivalent to multiplicity one for every constituent and alternating type for each. Such constituents have even dimension. In dimension four the possibilities are exactly $4$ and $2+2$ with distinct constituents. On a plane the alternating condition says precisely $\det U=\mu_\ell$. The respective groups $C(V,B)$ are $1$ and $C_2$. On the two summands in the second case the mixed pairing vanishes and the two determinant forms can be rescaled independently. In either case all perfect alternating forms for the given multiplier are equivariantly isometric.

### The larger projective centralizer

Write $\bar\rho$ for the image in $\mathrm{PGSp}(V,B)$ and let $X_2(V)$ be the group of continuous quadratic or trivial characters $\eta$ with $V\otimes\eta\simeq V$. On geometric points there is an exact sequence

$$
1\longrightarrow C(V,B)\longrightarrow
Z_{\mathrm{PGSp}(V,B)}(\bar\rho(\Gamma_F))
\longrightarrow X_2(V)\longrightarrow1.
\tag{4}
$$

For a representative $g$ of a projective centralizer element write $g\rho(\gamma)g^{-1}=\eta(\gamma)\rho(\gamma)$. The scalar is a continuous character independent of the representative and the similitude identity forces $\eta^2=1$. This defines the homomorphism and identifies its kernel. Conversely, any GL intertwiner of $\rho$ with $\eta\rho$ pulls $B$ back to a perfect alternating form with the same multiplier. The isometry correction of §5.2, applied to the family of Galois operators, gives such an intertwiner in $\mathrm{Sp}(V,B)$. This proves surjectivity. Distinct self-twist characters occur on linearly independent eigenlines in $\operatorname{End}(V)$, so the quotient is finite.

Thus the two finiteness tests agree, although the groups may differ. The packet formula uses the centralizer modulo scalars. The projective self-twists in (4) supply no extra parity test. In the larger ambient group $\mathrm{PGL}_4$ even the finiteness test changes, since a Yoshida sum has a relative scalar torus there.

## 3. Weights, temperedness and archimedean reconstruction

Apply the purity and local comparison clauses separately to each irreducible spin block and to $\mu_\ell$. The [initial purity predicate](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/NumberFields/HasseWeilTransport/Defs.lean#L83-L86) uses frequently occurring primes. It is the further [placewise purity implication](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L93-L106) that supplies the local assertions. We never intersect two sets of primes known only to occur frequently.

### 3.1. Finite places and the two parameter conventions

At a finite place let $K=F_v$, with residue cardinality $q$ and geometric Frobenius $\Phi$, so $|\Phi|=q^{-1}$. A parameter $\phi$ on $W_K\times\mathrm{SL}_2(\mathbf C)$ gives an ordinary WD pair $\mathcal D(\phi)=(r,N)$ by

$$
r(u)=\phi\left(u,\begin{pmatrix}|u|^{1/2}&0\\0&|u|^{-1/2}\end{pmatrix}\right),
\qquad N=d\phi(E_{12}).
\tag{5}
$$

Thus $r(u)Nr(u)^{-1}=|u|N$. The second factor here is Deligne's $\mathrm{SL}_2$. It can be nontrivial throughout this paper. For Frobenius-semisimple pairs (5) gives the correspondence on conjugacy classes, compatible with spin and similitude, by [Imai, Propositions 1.7 and 1.13](https://arxiv.org/pdf/2003.14154#page=4).

For an irreducible arithmetic block of weight $b$, let $E_t$ denote the sum of the generalized Frobenius eigenspaces of weight $t$, with eigenvalue modulus $q^{t/2}$ after applying $\iota$. The [weight–monodromy definition](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/AllWeights/GaloisRepresentations/WeightMonodromy/PurityDefs.lean#L9-L13) uses the weight condition under all embeddings, requires these spaces to span, and gives isomorphisms

$$
N^j:E_{b+j}\xrightarrow{\sim}E_{b-j}\qquad (j\geq0).
$$

Frobenius semisimplification preserves these spaces and $N$. In the product-group realization decompose by Deligne irreducibles and, on their multiplicity spaces, by eigenvectors of the commuting semisimple Weil Frobenius. The resulting string projections commute with $r(\Phi)$ and $N$. The weight isomorphisms restrict to each string, since the projectors intertwine their source and target actions. Compare [purity of simultaneous retracts](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/AllWeights/GaloisRepresentations/WeightMonodromy/PurePairs.lean#L28-L40).

If the Weil-factor eigenvalue is $\alpha$ and the string has length $d$, the ordinary WD eigenvalues are $\alpha q^{(d-1)/2-j}$ for $0\le j<d$. Their weights are spaced by two and symmetric about $b$. The endpoints are $b\pm(d-1)$, so $|\alpha|=q^{b/2}$. Twisting by $|\det|^{b/2}$ makes the **product-group Weil factor** bounded. Indeed its Frobenius is semisimple with all eigenvalues on the unit circle, and inertia has finite image. This is the temperedness criterion. The ordinary WD Frobenius of a normalized Steinberg plane still has moduli $q^{-1/2},q^{1/2}$.

The argument works also for $v\mid\ell$ by [the Fontaine branch](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L49-L54). Compare [Taylor–Yoshida, Lemma 1.4](https://virtualmath1.stanford.edu/~rltaylor/monod2.pdf#page=6), keeping the unitary twist explicit. This deduction does not use the separate [unitary cuspidal GL Ramanujan clause](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/AutomorphicForms/AbstractNumberField/Statement.lean#L81). If the full purity input is omitted, one must independently secure the required local temperedness to use the tempered packet argument below.

### 3.2. Infinity and the common weight

At an embedding $\tau$, the [Hodge basis](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L63-L64) and [purity, Hodge and sign comparison](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L97-L115) give the characters on $\mathbf C^\times$ as

$$
z^{-p_i}\bar z^{-(b-p_i)},
$$

where the $p_i$ are the labeled arithmetic Hodge degrees of that block. The norm twist contributes $|z|^b$, so all characters become unitary. At real places boundedness extends to $W_{\mathbf R}$ by finite index.

If the multiplier has weight $w_\mu$, the identity $\det V=\mu_\ell^2$ for a symplectic four-space gives $4w=2w_\mu$ in the irreducible case. For two planes $\det V_i=\mu_\ell$ gives $2w_1=2w_2=w_\mu$. These equations follow by comparing radial exponents at infinity. Hence the spin weight is common, $w_\mu=2w$, and (1) is the unitary normalization. In particular $\chi^\circ$ is trivial on the positive real split center.

The displayed characters determine the complex parameter, including repeated weights. At a real place each conjugate pair of unequal Hodge degrees determines an induced Weil plane of trace zero at $j\in W_{\mathbf R}$ with $j^2=-1$ and $jzj^{-1}=\bar z$. The sign comparison in common weight reads

$$
\iota V(c_\tau)\sim i^{-w}\phi_{\Pi^{\rm ar},\tau}(j),
$$

where $c_\tau$ is the corresponding complex conjugation. If $w$ is odd there are no middle weights. If $w=2h$ and $d_0$ is the multiplicity of $p_i=h$, the two extensions of the middle character have multiplicities

$$
d_\pm=\frac{d_0\pm(-1)^h\iota(\operatorname{tr}V(c_\tau))}{2},
\qquad
m_v(j)=(-1)^w\iota(\mu_\ell(c_\tau)).
\tag{6}
$$

The multiplier identity holds for either parity of $w$ by applying the rank-one formula of weight $2w$. The norm twist is trivial at $j$. This reconstructs both spin and similitude without a regularity assumption. Their joint conjugacy interpretation is proved in §5.

## 4. Global generic transfer in both directions

[Gan–Takeda, Theorem 12.1 and proof, pp. 1878–1880](https://annals.math.princeton.edu/wp-content/uploads/annals-v173-n3-p12-p.pdf#page=38) give an injection on globally generic cuspidal isomorphism classes into pairs $(\Pi^\circ,\chi^\circ)$, with $\omega_{\Pi^\circ}=(\chi^\circ)^2$ and $(\Pi^\circ)^\vee\otimes\chi^\circ\simeq\Pi^\circ$. Their transfer is strong at every place, explicitly including infinity. We first construct the unitary partner, then undo (1). A twist by $|\operatorname{sim}|^t$ changes the spin parameter by $|\cdot|^t$ and the central character by $\nu^{2t}$.

### 4.1. General type

For irreducible $V$ the contraction $\Lambda^2V\to M$ is split by the inverse symplectic tensor after normalization. The arithmetic exterior square contains $\mu_\ell$. The GL partner $\Pi^{\rm ar}$ is cuspidal, and its exterior-square lift contains $\chi$ by §1.1. The twisted exterior square is unchanged at good places by simultaneous normalization:

$$
\Lambda^2\Pi^{\rm ar}\otimes\chi^{-1}
=\Lambda^2\Pi^\circ\otimes(\chi^\circ)^{-1}.
$$

The normalized isobaric decomposition has unitary cuspidal constituents by the common-exponent hypothesis and contains the trivial character. Equivalently, before twisting, all real exponents equal that of the constituent $\chi$. In the converse direction the common exponent is also forced by $\det(\Lambda^2 g)=(\det g)^3$ and the unitary normalization. The partial function

$$
L^S(s,\Pi^\circ,\Lambda^2\otimes(\chi^\circ)^{-1})
\tag{7}
$$

therefore has a pole at one. Here $S$ contains the archimedean and exceptional finite places. Standard GL nonvanishing on $\Re(s)=1$ prevents cancellation. For the analytic input see [Jacquet–Shalika, *On Euler products II*, §§3.6–3.7](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=27) and [Brumley, Theorem 5](https://arxiv.org/pdf/math/0306052#page=2), allowing imaginary norm shifts. The [local bounds recalled by Blomer–Brumley](https://arxiv.org/pdf/1003.0559#page=2) ensure removal of the finitely many finite Euler factors does not change the order at one.

The pole and $\omega_{\Pi^\circ}=(\chi^\circ)^2$ give generic cuspidal occurrence by Gan–Takeda 12.1(iii)(a). Conversely, the general-type transfer has this pole. Among unitary cuspidal standard factors only the trivial character can supply it. The assumed exterior-square comparison therefore yields $\mu_\ell$ in $\Lambda^2 V$ for the irreducible GL inverse. The Zariski closure of a semisimple characteristic-zero representation is reductive, so the constituent gives an alternating contraction. Its radical is invariant and proper, hence zero. Schur's lemma and scalar rescaling give its unique isometry class.

### 4.2. Yoshida type

Let $A_i$ be the GL partners of $V_i$. Then $A_1\not\simeq A_2$ and $\omega_{A_1}=\omega_{A_2}=\chi$. The cusps $\tau_i=A_i|\det|^{w/2}$ have common central character $\chi^\circ$. The split theta lift from $\mathrm{GSO}_{2,2}$ gives the globally generic cuspidal representation with spin transfer $\tau_1\boxplus\tau_2$. Use the **actual equality of central characters** in [Gan–Takeda's proof, p. 1880](https://annals.math.princeton.edu/wp-content/uploads/annals-v173-n3-p12-p.pdf#page=40) and [Gee–Taïbi, Remark 6.1.8(b)](https://www.numdam.org/item/10.5802/jep.99.pdf#page=41). Section 8 explains why a weaker twisted self-duality test fails.

The identity

$$
\Lambda^2(V_1\oplus V_2)\otimes M^{-1}
\simeq\mathbf1\oplus\mathbf1\oplus(V_1\otimes V_2^\vee)
$$

has the expected analytic counterpart. The normalized twisted exterior-square product has a pole of order two, since the remaining Rankin–Selberg factor for distinct unitary cusps is regular and nonzero at one. The theta construction itself requires no pole computation.

Conversely uniqueness of the cuspidal isobaric support recovers the unordered pair. Taking the two arithmetic GL inverses gives inequivalent irreducible planes of determinant $\mu_\ell$. Section 2 identifies their pairing.

The global injection gives uniqueness of the generic isomorphism class in both cases. For this generic assertion and the finite comparison in §5, inputs 1–3 suffice even without input 4. In that case choose the real twist making the GL cusps unitary, in place of $w/2$ in (1). Equality of the Yoshida central characters forces a common twist, and the determinant identities ensure the corresponding multiplier is unitary. The tempered packet count and arithmetic reconstruction at infinity below use the additional weight hypotheses. If one starts with an arithmetic $L$-algebraic spin transfer, the actual similitude is algebraic at infinity since it is a character quotient of its exterior square on $\mathbf C^\times$. This observation uses the actual alternating parameter. Its determinant-square relation alone would allow half-integral exponents.

## 5. Transport of the prescribed form and full local comparison

### 5.1. The WD pairing

For a finite place $K=F_v$, write $D$ temporarily for the ordinary WD construction, and put $m=D(M)$. Then $B$ induces a perfect alternating form $B_D$ on $D(V)$ with values in $D(M)$ satisfying

$$
\begin{aligned}
B_D(r(u)x,r(u)y)&=m(u)B_D(x,y),\\
B_D(Nx,y)+B_D(x,Ny)&=0.
\end{aligned}
\tag{8}
$$

We may work over a finite coefficient extension. Indeed a compact Galois image is covered by its closed intersections with the matrix groups over the countably many finite subextensions of $\overline{\mathbf Q}_\ell$. By Baire one such subgroup has interior, hence finite index. Adjoin coefficients of coset representatives and of the pairing.

**Away from $\ell$.** Grothendieck's construction is an exact tensor functor, as recalled in [Betts–Litt, Definition 2.1 and Examples 2.2–2.3](https://arxiv.org/pdf/1912.02167#page=4). Directly, on a sufficiently small open subgroup of inertia the Galois action is $\exp(tN)$ and the multiplier is trivial. The tame character takes infinitely many values there. In a basis with pairing matrix $P$ the identity $\exp(tN)^tP\exp(tN)=P$ holds polynomially. Comparing linear coefficients gives $N^tP+PN=0$. Removing the exponential from the Weil restriction now gives the first identity of (8).

**Above $\ell$.** Here $p=\ell$. De Rham representations are potentially semistable by [Berger, Theorem 0.6](https://arxiv.org/pdf/math/0102179#page=6). Choose a common finite Galois extension $L/K$ of semistability for $V$ and $M$, its maximal unramified subfield $L_0$, and a sufficiently large coefficient field $E$. The functor

$$
D_L(V)=(B_{\rm st}\otimes_{\mathbf Q_p}V)^{\Gamma_L}
$$

uses multiplication in $B_{\rm st}$ to identify $D_L(V)\otimes_{L_0\otimes E}D_L(V)$ with $D_L(V\otimes_E V)$. It preserves the symmetry constraint, duals and isomorphisms. See [Fontaine, Exposé VIII, §§2.3.2–2.3.7](https://www.numdam.org/article/AST_1994__223__321_0.pdf#page=17). Applying it to $B$ and $V\simeq V^\vee\otimes M$ gives a perfect alternating form. Monodromy on the tensor square is $N\otimes1+1\otimes N$, and the coefficient line has zero monodromy. This yields the second identity of (8).

On a common embedding component of $L_0\otimes E$ the Weil action is

$$
r(u)=u\varphi^{-\alpha(u)},\qquad N\varphi=p\varphi N,
$$

where $\alpha(u)$ is the exponent of absolute arithmetic Frobenius. See [Breuil–Schneider, §4, before Proposition 4.1](https://arxiv.org/pdf/math/0603499#page=14). The semilinearities cancel and both actions respect tensor comparison, giving the first identity of (8). For geometric Frobenius $\alpha(\Phi)=-[k_K:\mathbf F_p]$, so $r(\Phi)Nr(\Phi)^{-1}=q^{-1}N$.

**Frobenius semisimplification.** Write $r(\Phi)=SU$ in multiplicative Jordan decomposition. The unipotent part of a similitude has multiplier one. Also $U$ commutes with $N$ and the Weil action by [Deligne, §§8.5–8.6](https://publications.ias.edu/sites/default/files/Number20.pdf#page=70). Thus replacing $r(u)$ by $r(u)U^{-d_{\rm geo}(u)}$, with $d_{\rm geo}(\Phi)=1$, preserves (8). No semisimplicity of the restricted Galois representation has been used.

Rank-one compatibility identifies $\iota m$ with $\operatorname{rec}_v(\chi_v)$, including above $\ell$. See also [Newton–Thorne, notation, p. 7](https://arxiv.org/pdf/1912.11261#page=7). With this convention $D(\mathbf Q_\ell(1))=|\cdot|_K$.

### 5.2. Correcting a simultaneous intertwiner

Write $j_4$ for spin. By [Gan–Takeda, Theorem 12.1(i),(iv)](https://annals.math.princeton.edu/wp-content/uploads/annals-v173-n3-p12-p.pdf#page=38) the generic member in arithmetic normalization satisfies at every place

$$
j_4\phi_{\pi_v^{\rm ar}}\simeq\operatorname{rec}_v(\Pi^{\rm ar}_v),
\qquad
\operatorname{sim}\phi_{\pi_v^{\rm ar}}=\operatorname{rec}_v(\chi_v).
\tag{9}
$$

At a finite place take the single GL isomorphism $X$ from arithmetic WD to automorphic spin WD intertwining every Weil operator and $N$. Pull the automorphic form back by $X$ to obtain $B'$. Both $B'$ and $B_D$ satisfy (8) with the same $m$, after identifying the coefficient lines. Define $A$ by $B'(x,y)=B_D(Ax,y)$. Then $A$ is invertible and self-adjoint for $B_D$. The common multiplier gives $Ar(u)=r(u)A$. Moreover

$$
B_D(ANx,y)=B'(Nx,y)=-B'(x,Ny)=B_D(NAx,y),
$$

so $AN=NA$. Choose a polynomial square root $S$ of $A$ by taking the truncated square-root series at each nonzero eigenvalue and combining these polynomials modulo the primary factors of the minimal polynomial. It is self-adjoint, commutes with all the operators, and satisfies

$$
B_D(Sx,Sy)=B'(x,y).
$$

Thus $XS^{-1}$ is the desired isometry. This argument also applies to any family of similitudes with the same specified multipliers on the two spaces, with no $N$ required. It proves the assertion used in (4) and uniqueness of the joint archimedean parameter reconstructed in §3.2.

This proves (3) for the generic member. Equation (5) gives the full parameter class. Equivalently, [Gan–Takeda, Lemma 6.1](https://annals.math.princeton.edu/wp-content/uploads/annals-v173-n3-p12-p.pdf#page=19) proves injectivity for spin together with similitude on full parameters. One cannot infer that an intertwiner commuting with $N$ commutes with an independently chosen lowering operator. The correspondence on conjugacy classes avoids this issue.

The five-dimensional standard parameter follows by taking the primitive summand in $\Lambda^2\operatorname{spin}\otimes\operatorname{sim}^{-1}=\mathbf1\oplus\operatorname{std}_5$, with the induced exterior-square monodromy.

## 6. Local packets

Fix Whittaker normalization. At each place the component group is computed from the centralizer of the full parameter modulo the dual center. The calculation of §2 applies to local semisimple representations of the parameter group. Here we take components even when the centralizer has positive dimension.

### 6.1. Finite and complex places

For two inequivalent alternating planes the relative sign survives the scalar quotient. For two equivalent planes write the space as $U\otimes M_2$ with $M_2$ a symmetric multiplicity plane. The isometry centralizer is $\mathrm O(M_2)$ and $-I_{M_2}\in\mathrm{SO}(M_2)$, so its component group after the quotient is again $C_2$. A repeated plane of symmetric type has connected symplectic multiplicity group. A single alternating irreducible together with connected factors contributes at most one $\mathrm O_1$ factor, killed on components by simultaneous scalars. All other factors are connected.

At finite places the doubletons comprise the generic split theta lift and the nongeneric quaternionic theta lift. The corresponding characters are respectively trivial and nontrivial. See [Gan–Takeda, Main Theorem (ii), (iii), (vii)](https://annals.math.princeton.edu/wp-content/uploads/annals-v173-n3-p12-p.pdf#page=2), [Lemma 6.2](https://annals.math.princeton.edu/wp-content/uploads/annals-v173-n3-p12-p.pdf#page=21), [§7](https://annals.math.princeton.edu/wp-content/uploads/annals-v173-n3-p12-p.pdf#page=24) and [Gee–Taïbi, Theorem 2.8.1, using Chan–Gan](https://www.numdam.org/item/10.5802/jep.99.pdf#page=19). A Steinberg plane qualifies in (2) through the Deligne factor. Almost every local spin parameter is unramified with zero monodromy, hence a sum of characters. This proves finiteness of $D$. At complex places the Weil representation is a sum of characters and the packet is a singleton.

### 6.2. Real places, including the walls and origin

For the full group $G(\mathbf R)$ put $\epsilon=\operatorname{sgn}$ and

$$
I_a=\operatorname{Ind}_{W_\mathbf C}^{W_\mathbf R}(z/|z|)^a,\qquad a>0.
$$

On a basis of the two character lines, $j$ exchanges the lines with square $(-1)^a$. Consequently $\det I_a=\epsilon^{a+1}$. In unitary normalization the nonzero angular exponents are $a=|2p_i-w|$ and all have the parity of $w$. Write $m=m_v$.

| Normalized spin parameter | Multiplier condition | Full real packet |
|---|---|---|
| $I_a\oplus I_b$, $a>b>0$ | Both determinants equal $m$ | Generic and holomorphic discrete series |
| $I_a^{\oplus2}$ | $\det I_a=m$ | Generic and holomorphic limits of discrete series |
| $I_a^{\oplus2}$ | $\det I_a\ne m$ | Singleton |
| $I_{2p}\oplus1\oplus\epsilon$, $p>0$ | $m=\epsilon$ | Singleton generic large limit |
| Four middle characters | Pairable with $m$ | Singleton |

If one induced plane and two characters occur, the irreducible plane must be alternating for $m$. The middle weights require even $w$, forcing $m=\epsilon$ and the two characters $1,\epsilon$. At the origin the case $m=1$ requires even multiplicity of each character, while $m=\epsilon$ requires two of each. These centralizers are connected after the scalar quotient.

In the first row put $\lambda_1=(a+b)/2,\lambda_2=(a-b)/2$. Representatives of the holomorphic and generic Harish-Chandra parameters are $(\lambda_1,\lambda_2)$ and $(\lambda_1,-\lambda_2)$. The second row lies on $(a,0)$, the fourth on $(p,-p)$. See [Schmidt, (2.22)–(2.24)](https://sites.math.unt.edu/~schmidt/papers/hodge.pdf#page=14) and [(3.10)–(3.15)](https://sites.math.unt.edu/~schmidt/papers/hodge.pdf#page=17) for the passage to the full group.

For completeness, the archimedean parametrization in [Gee–Taïbi, §2.4](https://www.numdam.org/item/10.5802/jep.99.pdf#page=14) gives injectivity. Here the real $K$-group has one component because the image of $H^1(\mathbf R,G_{\rm sc})$ is trivial, with $G_{\rm sc}=\mathrm{Sp}_4$. This follows from equivalence of nondegenerate alternating forms over $\mathbf R$. [Shelstad, §4](https://sites.rutgers.edu/diana-shelstad/wp-content/uploads/sites/189/2019/10/shelstadtempend3.pdf#page=16) and [Corollary 11.1(ii)](https://sites.rutgers.edu/diana-shelstad/wp-content/uploads/sites/189/2019/10/shelstadtempend3.pdf#page=38) give the component characters on the full split group. [Theorem 11.5 and Corollary 11.6](https://sites.rutgers.edu/diana-shelstad/wp-content/uploads/sites/189/2019/10/shelstadtempend3.pdf#page=42) identify the generic member with the trivial label.

Equation (6) now gives a direct real test. A real place belongs to $D$ precisely when there are no middle weights and $\mu_\ell(c_\tau)=-1$. This includes the repeated-plane wall.

**Parity in the cited real globalization.** In [Gee–Taïbi, proof of Proposition 7.2.1, p. 510](https://www.numdam.org/item/10.5802/jep.99.pdf#page=43), their $I_t$ is our $I_{2t}$. Accordingly both occurrences of $\operatorname{sgn}^{2a_1}$ in the prescription of the similitude and the auxiliary central character must read $\operatorname{sgn}^{2a_1+1}$. The determinants agree since $a_1-a_2$ is integral. In their nonsquare case one can take $\chi_{-4}$ and the two odd weights $k_i=2a_i+1$. At level $4p$ for sufficiently large primes $p$, [Serre, §4.1, Proposition 4, (32)](https://doi.org/10.1090/S0894-0347-97-00220-8) at $n=1$ gives positive cusp-space dimensions for both weights. The distinct weights supply distinct cusps. Exact newness at $4p$ is unnecessary. The square case is handled separately in that proof.

## 7. Global occurrence, multiplicity and the inverse

[Gee–Taïbi, Remark 6.1.8(a)–(b)](https://www.numdam.org/item/10.5802/jep.99.pdf#page=41) identifies the general-type and Yoshida parameters for split $\mathrm{GSpin}_5\simeq\mathrm{GSp}_4$. Their epsilon characters are trivial. Apply [Definition 2.5.5](https://www.numdam.org/item/10.5802/jep.99.pdf#page=17) and [Theorem 7.4.1, (7.4.2)–(7.4.3)](https://www.numdam.org/item/10.5802/jep.99.pdf#page=45). The unitary central character is trivial on $\mathbf R_{>0}$ by §3.2. Their argument treats square central characters through the corresponding classical classification and also treats nonsquare ones. The theorem is over number fields.

In general type the global component group is trivial. All tensor products of local choices satisfy the multiplicity condition, each with multiplicity one. This remains true if several local parameters are endoscopic or have equivalent plane summands.

In Yoshida type the component group is $C_2$. A generator is represented by $s=\operatorname{diag}(I_2,-I_2)$ on the ordered sum, with the same class upon interchanging the blocks. At distinct irreducible planes it is the relative sign. At equivalent irreducible planes it is a reflection of the symmetric multiplicity plane, hence also projects to the nonidentity component. Elsewhere the component group is trivial. Consequently

$$
\langle s,\pi^\circ(T)\rangle=(-1)^{\#T},\qquad
m_{\rm disc}(\pi^\circ(T))=\frac{1+(-1)^{\#T}}2 .
$$

For nonempty $D$, toggling a fixed place pairs the even and odd subsets. For empty $D$ the sole subset is even.

The global groups here arise from the automorphic parameters in the classification. The arithmetic centralizer calculation in §2 explains the same two alternatives, but by itself proves no automorphic multiplicity statement.

Every occurring member is square-integrable modulo the split center and tempered locally by §3 and the tempered correspondence. The Rallis criterion gives cuspidality. In detail, for a proper cuspidal support a nonzero constant-term exponent projects, after subtracting the parabolic half-sum of roots, into the strict negative cone required by square-integrability. It must also occur with that real part in a local Jacquet module, where temperedness requires the opposite weak inequalities. These are incompatible on the quotient by the split center. One tempered finite place suffices. See [Barbasch–Speh, §IX.3, Theorem (1) and Proposition of Rallis, pp. 42–43](https://www.math.utah.edu/~ptrapa/math-library/barbasch/barbasch-speh-cuspidal-represenations.pdf#page=43).

The globally generic member constructed in §4 is everywhere locally generic and therefore is the all-positive tensor product. [Gee–Taïbi, Remark 7.4.7](https://www.numdam.org/item/10.5802/jep.99.pdf#page=47) also explicitly gives a globally generic representative with the same parameters everywhere. Their [Proposition 7.3.1](https://www.numdam.org/item/10.5802/jep.99.pdf#page=45) obtains local factorization of the general-type spin transfer from Gan–Takeda. All members of these tempered packets share their ordinary local parameters. It follows that (3) and §3.2 apply to **every occurring member**, including the nongeneric ones.

Conversely the marked spin family determines its isobaric GL representation by strong multiplicity one. Section 4 recovers the arithmetic blocks and §2 their form. The fixed multiplier and the shift (1) determine the arithmetic normalization. Every allowed enhancement set selects one isomorphism class, with the multiplicity just calculated. This proves the theorem.

## 8. Why the central character matters

The conjunction of twisted self-duality on each plane and $\omega_\Pi=\chi^2$ does not imply that each plane has central character $\chi$. This affects the interpretation of [Gan–Takeda, Theorem 12.1(iii)(b)](https://annals.math.princeton.edu/wp-content/uploads/annals-v173-n3-p12-p.pdf#page=38), whose proof uses the actual common central character.

Take $F=\mathbf Q(\sqrt5)$, $E=\mathbf Q(\zeta_5)$ and $L=E(2^{1/5})$. The polynomial $X^5-2$ is Eisenstein at a prime above $2$ in $E$. Complex conjugation acts by inversion on $\operatorname{Gal}(L/E)=C_5$, and $\operatorname{Gal}(L/F)$ is dihedral of order ten. Let $\eta=\eta_{E/F}$ and let $\theta$ be a faithful character of $C_5$, viewed as a Hecke character of $E$. The representations

$$
\tau_1=\operatorname{AI}_{E/F}\theta,\qquad
\tau_2=\operatorname{AI}_{E/F}\theta^2
$$

are inequivalent, selfdual unitary $L$-algebraic cusps by [Henniart, Theorems 1–4](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=5). The two inversion orbits are distinct. Rotations have determinant one and reflections determinant $-1$ on each induced plane, so both central characters equal $\eta$.

For the proposed multiplier $1$ both self-dualities hold and the total determinant is one. Yet

$$
L^S(s,\Lambda^2(\tau_1\boxplus\tau_2))
=L^S(s,\eta)^2 L^S(s,\tau_1\times\tau_2)
$$

has no pole at one, contradicting the [necessary generic pole, p. 1879](https://annals.math.princeton.edu/wp-content/uploads/annals-v173-n3-p12-p.pdf#page=39). The actual multiplier $\eta$ gives the Yoshida lift. Thus changing the prescribed multiplier can change existence even on the algebraic locus.

## 9. Two packets over $\mathbf Q$ with the same doubleton places

This example is independent of the conjectural general-linear arithmetic input in §1.1. We first compute the representations and local data, then construct their GL partners using classical theorems.

### 9.1. The curve and the cubic

Take $\ell=3$ and set

$$
E:\ y^2+y=x^3-x^2,\qquad
U=H^1_{\acute et}(E_{\overline{\mathbf Q}},\mathbf Q_3)
  \otimes_{\mathbf Q_3}\overline{\mathbf Q}_3 .
$$

For [the curve 11.a3](https://www.lmfdb.org/EllipticCurve/Q/11/a/3) the invariants are $b_2=-4,b_4=0,b_6=1,b_8=-1$, giving $c_4=16,c_6=-152,\Delta=-11$. The reduction at $11$ is split multiplicative since $-c_6\equiv9\bmod11$. It is good elsewhere. The cup product gives $\det U=\mu_\ell=\mathbf Q_3(-1)$ after extending scalars.

Let $L$ be the splitting field of $f(X)=X^3-X-1$. This irreducible cubic has discriminant $-23$, so its group is $S_3$. Let $\sigma$ be the standard orthogonal plane and $\eta=\det\sigma$ the character of $K=\mathbf Q(\sqrt{-23})$. Consider

$$
V_{\rm st}=U\otimes\sigma,\qquad V_{\rm Y}=U\oplus(U\otimes\eta).
$$

Tensoring the cup product with the symmetric form on $\sigma$ and taking the direct sum of the determinant forms give the same multiplier $\mu_\ell$. Both representations are geometric.

The restriction of $U$ to $\Gamma_L$ is absolutely irreducible. Indeed $L$ is unramified at $11$, so $\Gamma_L$ contains inertia acting by a nonidentity unipotent. Its unique invariant line is defined over $\mathbf Q_3$. Any $\Gamma_L$-stable line over the algebraic closure would have to be this line and, by normality and uniqueness, would be $\Gamma_{\mathbf Q}$-stable. But $\#E(\mathbf F_2)=5$ gives $a_2=-2$ and Frobenius polynomial $X^2+2X+2$ of discriminant $-4$, a nonsquare in $\mathbf Q_3$.

Over $\Gamma_L$ the first representation is isotypic of type $U|_{\Gamma_L}$. Its multiplicity space carries the irreducible $S_3$-action $\sigma$, proving that $V_{\rm st}$ is absolutely irreducible as a $\Gamma_{\mathbf Q}$-representation. An isomorphism $U\simeq U\otimes\eta$ would be scalar over $\Gamma_L$ and hence impossible by the nontriviality of $\eta$. This proves the asserted Yoshida decomposition. Also $\sigma\otimes\eta\simeq\sigma$. The stable representation thus gives a nontrivial projective self-twist in (4) even though $C(V_{\rm st},B)=1$.

### 9.2. Local computations

At $11$ one has $f=(X-6)(X^2+6X+2)$ modulo $11$, with quadratic discriminant $6$ modulo $11$, a nonsquare. Frobenius acts as a transposition and $\sigma|_{W_{11}}=1\oplus\eta_{11}$. Both parameters consist of distinct Steinberg planes of equal determinant. With arithmetic normalization and a suitable basis the shared WD data at geometric Frobenius are

$$
r(\Phi)=\operatorname{diag}(1,11,-1,-11),\qquad
N=E_{12}\oplus E_{12},\qquad
J=\begin{pmatrix}0&1\\-1&0\end{pmatrix}^{\oplus2}.
$$

Here $E_{12}$ denotes a two-by-two matrix unit. The monodromy has partition $(2,2)$, $r(\Phi)N=11^{-1}Nr(\Phi)$, $N^tJ+JN=0$ and $r(\Phi)^tJr(\Phi)=11J$. See [Rohrlich, §17](https://math.berkeley.edu/~dyott/Elliptic%20Curves%20and%20the%20Weil-Deligne%20Group.pdf#page=27) for the elliptic WD calculation.

At infinity complex conjugation is a transposition. The normalized elliptic plane is $I_1$ and $I_1\otimes\epsilon\simeq I_1$. Both spin parameters are $I_1^{\oplus2}$ with multiplier one, the singular doubleton of §6.2.

At $23$ one has $f=(X-3)(X-10)^2$ modulo $23$. The discriminant valuation one gives transposition inertia. Its normalizer in $S_3$ is the same order-two group, so the decomposition image equals inertia. Both local parameters are $D(U_{23})\otimes(1\oplus\eta_{23})$, with $D$ here denoting WD realization. They are ramified of conductor exponent two with $N=0$ and consist of characters.

At $3$ good reduction gives crystalline comparison, as in [Tan–Tong, Theorem 1.2](https://arxiv.org/pdf/1510.05543#page=4). Counting gives $\#E(\mathbf F_3)=5$, so the crystalline polynomial is $X^2+X+3$. The cubic has no root modulo $3$. Its Frobenius is a three-cycle and $K$ splits there. For each root $\alpha$ of the crystalline polynomial the stable WD eigenvalues include $\alpha\zeta_3,\alpha\zeta_3^{-1}$, and the Yoshida ones include $\alpha$ twice. Finite unramified Artin factors are crystalline. Both WD representations are unramified with $N=0$, although the original $3$-adic cohomology is ramified.

At all remaining finite places the WD representations are unramified with zero monodromy. Thus both packets have $D=\{11,\infty\}$. At $2$ the cubic is irreducible modulo $2$, so the three-cycle trace on $\sigma$ is $-1$ and $\eta(\Phi_2)=1$. The arithmetic traces on $V_{\rm st}$ and $V_{\rm Y}$ are $2$ and $-4$, respectively.

### 9.3. A classical proof independent of general GL reciprocity

By [Wiles, Theorem 0.4](https://metaphor.ethz.ch/x/2026/hs/401-3005-00L/texts/wiles_1995_paper.pdf#page=7), the semistable curve is modular. Let $\tau$ be its weight-two cusp in unitary normalization, with trivial central character. The two-dimensional comparison is the usual modularity comparison for the elliptic curve, with arithmetic twist $|\det|^{-1/2}$. At good primes the Euler polynomial gives the unramified parameter, at $3$ by crystalline comparison. At $11$ split multiplicative reduction gives the split Steinberg parameter, and at infinity the weight gives $I_1$.

Let $\theta$ be a nontrivial cubic character of $\operatorname{Gal}(L/K)$ viewed by class field theory as a Hecke character of $K$. For the nonidentity $c\in\operatorname{Gal}(K/\mathbf Q)$ we have $\theta^c=\theta^{-1}$ and $\sigma=\operatorname{Ind}_K^{\mathbf Q}\theta$. The two unitary GL partners are

$$
\Pi^\circ_{\rm Y}=\tau\boxplus\tau\eta,\qquad
\Pi^\circ_{\rm st}=\operatorname{AI}_{K/\mathbf Q}
   \bigl(\operatorname{BC}_{K/\mathbf Q}\tau\otimes\theta\bigr).
\tag{10}
$$

Indeed $\tau\not\simeq\tau\eta$ already at $23$, where only the twist is ramified. Thus $\tau_K=\operatorname{BC}_{K/\mathbf Q}\tau$ is cuspidal. The conjugates $\tau_K\theta$ and $\tau_K\theta^{-1}$ have distinct central characters $\theta^2,\theta^{-2}$. Their orbit sum descends cuspidally and that descent has the quadratic self-twist. By [Henniart, Theorems 1–3, §§1.8–1.10](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=5), it is the cuspidal induction in (10).

At finite places [Henniart, §§1.11–1.14 and Theorems 4–5](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=7) give restriction for base change and induction for automorphic induction. The projection formula identifies the second parameter in (10) with the tensor of the normalized elliptic parameter and $\sigma$, including the Deligne factor. At split places induction means the direct sum over the two places. At infinity use Theorem 4 and the base change of the induction in Theorem 3(i). The characters on $W_\mathbf C$ have angular exponents $1,-1$ each twice, forcing $I_1^{\oplus2}$. Theorem 5 itself is only a finite-place statement. The projection formula uses restriction and induction on $W\times\mathrm{SL}_2$, so the operator at $11$ is preserved. The local parameters are tempered by the elliptic bound at good places, the Steinberg description at $11$ and the finite image of the Artin factor. Both unitary transfers have trivial central character.

To check symplectic type, use $\operatorname{Sym}^2\sigma=1\oplus\sigma$ and $\Lambda^2\sigma=\eta$. At good places this gives

$$
L^S(s,\Pi^\circ_{\rm st},\Lambda^2)
=\zeta^S(s)L^S(s,\operatorname{AI}_{K/\mathbf Q}\theta)
               L^S(s,\operatorname{Ad}\tau\otimes\eta).
$$

The last factor equals $L^S(s,\tau\times\tau\eta)/L^S(s,\eta)$, regular and nonzero at one since $\tau\not\simeq\tau\eta$ and $\tau^\vee\simeq\tau$. The cubic induction is cuspidal by the distinctness of $\theta,\theta^c$, so its standard factor is also regular and nonzero there. This proves the simple pole. The Yoshida pair consists of distinct cusps with common trivial central character. Gan–Takeda and Gee–Taïbi now apply directly, giving the following **cuspidal multiplicities**.

| Negative choices | General type | Yoshida |
|---|---:|---:|
| $\varnothing$ | 1 | 1 |
| $\{11\}$ | 1 | 0 |
| $\{\infty\}$ | 1 | 0 |
| $\{11,\infty\}$ | 1 | 1 |

There are four occurring members in general type and two in Yoshida type. The same local parameters at both doubleton places lead to different global restrictions. This calculation uses classical modularity, cyclic transfer and the split packet classification, independently of the arithmetic hypotheses of §1.1.

The companion script `gsp4_paired_example.py` checks the finite arithmetic, the $S_3$ character identities and the WD matrices at $11$ using the Python standard library. It evaluates the two multiplicity formulas on the displayed set of places. The analytic and classification arguments are independent of these finite checks.

## Appendix. Conventions, source interfaces and formal scope

### A.1. Tate indexing

With the alternative Tate normalization $\operatorname{rec}^T_n(A)=\operatorname{rec}_n(A|\det|^{(1-n)/2})$ one has

$$
\operatorname{rec}^T_4(\tau_1\boxplus\tau_2)=
\left(\operatorname{rec}^T_2(\tau_1)\oplus
      \operatorname{rec}^T_2(\tau_2)\right)|\cdot|^{-1}.
$$

This is an extra classical Tate twist $(-1)$ on each plane. If the original common central character is $\chi_0$, the corresponding multiplier changes from $\chi_0|\cdot|^{-1}$ to $\chi_0|\cdot|^{-3}$. The pin's [`tateCharacter F ℓ j`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L21827-L21828) is $\chi_{\rm cyc}^{-j}$. Its index $1$ corresponds to the classical twist $(-1)$. All main formulas use (1) and ordinary local Langlands.

### A.2. Reading the pairing transport in the pinned source

The [top-level interface](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L170-L196) and [`IsCompatible.semisimple`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L93-L106) use **global** semisimplicity. For a matching isobaric partner, [`IsoAfter ι 1`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L25-L32) gives a single invertible $X$ with

$$
N_{\Pi_v}X=X\iota(N_v),\qquad r_{\Pi_v}(u)X=X\iota(r_v(u)).
$$

There is no residual degree-dependent unipotent correction in this branch. This is stronger than trace matching. The argument in §5 requires only the corresponding simultaneous comparison after Frobenius semisimplification.

For the explicit period calculation above $\ell$, use one number-field chart and local-field model for $V$ and $M$. The links between the intrinsic local realization and the global model are [`WordsFor.models`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L88-L91) and [local-global assembly](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/LocalGlobalCompatibility.lean#L64-L103). The [period definition](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/PadicHodgeTheory/PeriodRings/Defs.lean#L98-L126) has $\varphi^j g b=\varphi^i b r(g)$ for [arithmetic residue exponent $i-j$](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/PadicHodgeTheory/PeriodRings/Defs.lean#L44), in agreement with §5.1. See also [comparison over the completion](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/PadicHodgeTheory/PeriodRingComparison/Statement.lean#L70-L82).

Write $B(x,y)=x^tPy$ and $R(g)=\rho(g)$. The matrix $P$ represents $x\mapsto B(-,x)$ and satisfies

$$
(\mu_\ell(g) R(g)^{-t})P=PR(g).
$$

Choose a common embedding component with period matrices $Z,y$ for $V,M$ using [the Fontaine basis construction](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligneOperations/Fontaine.lean#L50-L74). For the target $V^\vee\otimes M$, reuse these chosen matrices in [the explicit dual and tensor constructions](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligneOperations/PeriodMatrices.lean#L98-L147), identifying the product with the one-dimensional index in the evident way. The resulting target matrix is $yZ^{-t}$. The existential conclusions of the object-level constructions alone do not specify these compatible choices.

Apply [`Basis.hom`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligneOperations/EquivariantPeriodMatrices.lean#L81-L106) with the target basis first. The coefficient matrix is

$$
C=(yZ^{-t})^{-1}\operatorname{up}(P)Z
  =y^{-1}Z^t\operatorname{up}(P)Z.
$$

Its entries lie in the indicated constants, and its value matrix $J$ intertwines the two WD actions including $N$. Since $C^t=-C$, linearity gives $J^t=-J$. The [left- and right-inverse lemmas](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligneOperations/EquivariantPeriodMatrices.lean#L157-L172) with $P^{-1}$ give invertibility. This uses the [constants calculation](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligneOperations/EquivariantPeriodMatrices.lean#L65-L74) and requires no multiplicativity of a value map on the entire period ring. The resulting identities are

$$
r(u)^tJr(u)=m(u)J,\qquad N^tJ+JN=0,\qquad
J^t=-J,\qquad \det J\ne0 .
$$

This is a mathematical composition of the source ingredients. The separate classical proof in §5.1 uses tensor comparison directly.

### A.3. What the downstream Lean verification covers

The downstream development uses pinned Lean 4.19 and Mathlib. The [fixed-multiplier isometry theorem](https://github.com/jawest/langlands-atg/blob/0adeb47043695139f0f2d31f07bfdb6b3f96026b/lean/reductive-reciprocity/ReductiveReciprocity.lean#L12-L25) expresses the correction of a simultaneous intertwiner. The separate period-transport development checks both `Period.ofBasisHom` and `Period.ofPeriods` from abstract period equations, as well as `Period.Compatible.correct`. Its verification record lists 73 new named declarations, 74 additional reports and three substantive controls.

Those checks establish the downstream implications from their stated interfaces. Instantiating the interfaces with the pinned GL modules, including the common chart, the chosen dual and tensor bases, the coefficient maps and the simultaneous local comparison, remains separate work. There is no end-to-end Lean verification here of GL reciprocity, automorphic descent, the multiplicity formula or the combined theorem.

The result concerns split general-type and Yoshida packets attached to the specified discrete geometric parameters. It makes no assertion for arbitrary nontempered Arthur packets, inner forms, or the full cuspidal spectrum. It makes no priority claim.
