# Recovering unitary strings from weak arithmetic data

## A sign audit, two inverse criteria and an infinite family of invisible switches

This note examines [Higher Unitary, §§3–5](https://github.com/jawest/langlands-atg/blob/5053a87f2ead46375ff836a09fa94cd78e524147/research/reductive-reciprocity/FIELD-CUT-HIGHER-UNITARY.md#L92-L180) (HU). No December manuscript is used. The arithmetic conclusions concern standard semisimple restriction to the CM field. Occurrence requires separate spectral input.

**Verdict.** The arithmetic shifts and the generic finite equations survive. The C-section is unique up to geometric conjugacy at fixed cyclotomic coordinate. Its projection to a group of polarized representations requires a convention for the disconnected component. One direction of weak GL in smaller ranks suffices for irreducibility of the forward blocks. Even a single weak isobaric match in total rank gives an inverse with tests on GL and no irreducibility premise. For an inverse using Galois tests alone there is a difference between identifying the Asai sign and recognizing regular infinity. We give explicit sufficient hypotheses for each. Finally, even when all block ranks are even, infinitely many inert switches can actually occur.

## 1. Objects and dependencies

Let $E/F$ be CM over totally real, $\omega=\omega_{E/F}$, $H=\Gamma_E$, and fix a real complex conjugation $c\in\Gamma_F$. Work over $\overline{\mathbf Q}_\ell$ with a fixed comparison $\iota$ to $\mathbf C$. Use geometric Frobenius, $e=\epsilon_\ell$, $h=|\cdot|$ over the indicated field, so both give $q^{-1}$. Use labelled exponents $p_\tau$ with $p_\tau(e)=1$, the negatives of the Hodge–Tate numbers with cyclotomic weight $-1$. Match embeddings by algebraic class field theory, with $z^p\bar z^q$ giving the ordered exponents $p,q$. Write $\chi_a=(z/|z|)^{2a}$.

The indices in question are lists of distinct pairs $(\Pi_i,d_i)$, with $\Pi_i$ unitary conjugate self-dual cuspidal on $\mathrm{GL}_{m_i}/E$, $d_i>0$, $\sum m_i d_i=N$. Suppress $i$ and put $k=d-N$. Require

* the Asai sign (the factor with pole at one) to be $(-1)^k$,
* at every complex place, characters $\chi_a$ with $p=a+k/2\in\mathbf Z$, and all $p-j$ distinct across all blocks and $0\le j<d$ at that place.

This is exactly [HU (1)–(2)](https://github.com/jawest/langlands-atg/blob/5053a87f2ead46375ff836a09fa94cd78e524147/research/reductive-reciprocity/FIELD-CUT-HIGHER-UNITARY.md#L19-L37) after translation by $(1-N)/2$. The Arthur factor has sign $(-1)^{d-1}$. The conjugate exponent on top is $k-p$. Reversal of $j$ reflects the full list about $(1-N)/2$.

Use the following distinct hypotheses as indicated. Geometric means continuous, unramified almost everywhere and de Rham above $\ell$. Weak matching means equality of standard polynomials off a finite set, with normalized local reciprocity.

* $W_K(r)$ gives each irreducible geometric representation of rank $r$ over $K$ a weak **isobaric** match of that rank, allowing real shifts of unitary cuspidals.
* $C_K(r)$ gives such a **cuspidal** match. Append “algebraic” when requiring integral complex exponents of the matched object in the matching normalization.

These are conventional hypotheses. Compare the separate clauses of the [pinned GL interface](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23711-L23731). We invoke neither its exact models nor a formal proof of any clause. Under two-way weak matching with algebraic cuspidal support admitting geometric realizations, $W$ for algebraic matches implies $C$ in that range. Otherwise the direct sum of realizations of two or more support terms contradicts irreducibility by Chebotarev and Brauer–Nesbitt. Algebraicity here must apply to the terms **with their shifts**.

Throughout, equality of weak GL matches determines the multiset of shifted cuspidal support by [Jacquet–Shalika, Euler products II, Thm. 4.4](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf). One can see the shift convention by taking the smallest real exponent $b$ among both supports, testing against the dual of a unitary term there and taking the pole order at $1-b$. All terms further right in exponent are in the nonvanishing half-plane, and on the boundary only identical unitary terms give poles. Cancel and repeat.

## 2. Forward comparison without weak GL

Set $P=\Pi h^{k/2}$. To construct its realization choose a unitary conjugate self-dual character $\mu$ restricting to $\omega$ (the usual unitary splitting character, as in [Mok §2.1](https://arxiv.org/pdf/1206.0882)). Its angular integers $2a_\mu$ are odd. Put
$$
 f\equiv m-1+k\pmod2,\quad f\in\{0,1\},\qquad
 Q=\Pi\mu^f,\qquad \xi=\mu^{-f}h^{(k+m-1)/2}.
$$
Then $Q$ is regular algebraic in the cohomological convention since $a+fa_\mu$ is in $(m-1)/2+\mathbf Z$ and the entries are distinct. Both exponents of $\xi$ are integral. Apply the regular conjugate self-dual construction to $Q$, normalized by $h^{(1-m)/2}$, and tensor by the avatar of $\xi$. Call the semisimple result $B$. For $m=1$ use $P$ directly. In particular no square root of $e$ occurs.

For the precise comparisons see [BLGGT Thm. 2.1.1(1)–(4), pp. 33–34](https://arxiv.org/pdf/1010.2561#page=33), [Caraiani I Thms. 1.1–1.2](https://arxiv.org/pdf/1010.2188#page=1) and [Caraiani II Thm. 1.1](https://arxiv.org/pdf/1202.4683#page=1). Use the last theorem for general coefficient places, since BLGGT (4) has an Iwahori hypothesis. Untwisting gives tempered $\Pi_w$ at finite places and
$$
 p_\tau(B)=\{a+k/2\},\qquad
 \iota\mathrm{WD}(B_w)^{F\text{-ss}}=\mathrm{rec}(\Pi_w)h_w^{k/2}.
$$
Indeed the first exponent is $a+fa_\mu+(1-m)/2-fa_\mu+(k+m-1)/2$. Frobenius semisimplification retains the Deligne operator. Thus
$$
 R=\bigoplus_i\bigoplus_{j=0}^{d_i-1} B_i e^{-j}
$$
has finite WD equal to the evaluated Arthur restriction times $h^{(1-N)/2}$, since $k/2-j=(1-N)/2+(d-1)/2-j$.

The conjugate pairing on $B$ is symmetric with multiplier $e^k$ on $H$. This follows from BLGGT (1) for the corrected block with trivial polarizing Hecke character, or [Bellaïche–Chenevier Thm. 1.2](https://gaetan.chenevier.perso.math.cnrs.fr/articles/sign.pdf#page=2) on the fixed irreducible constituents, pairing exchanged constituents hyperbolically. Distinct labelled weights preclude repetitions. The line twist multiplies the pairing character by $\xi\xi^c=h^{k+m-1}$. Pair $j$ with $d-1-j$ by the symmetric anti-diagonal. The exponent becomes $k-(d-1)=1-N$. An alternating invariant form on an even-dimensional Arthur representation would give the wrong arithmetic calculation here.

**Irreducibility lemma.** For this one $B$ of rank $m$, assume only $W_E(r)$ for its possible proper constituent ranks $r<m$. A nontrivial decomposition would give two or more nonempty shifted cuspidal supports by applying $W$ to the geometric constituents. Their union matches the single cusp $P$. Uniqueness forbids this. Thus every such $B$ is irreducible at the chosen prime under the stated lesser input. One matching identity for $B$ alone does not supply matches for its subobjects.

## 3. The C-section and three different multipliers

Write $\delta=(-1)^{N-1}$ and $\Phi^t=\delta\Phi$ for the pinning matrix. In [Buzzard–Gee §8.3, pp. 39–40](https://www.ma.imperial.ac.uk/~tsg/Index_files/bgagsvn.pdf#page=40) take $(X,d_0)=(g u^{1-N},u^2)$ on the quotient by $(\delta I,-1)$. The nontrivial action is
$$
 \theta(X,d_0)=(d_0^{1-N}\Phi X^{-t}\Phi^{-1},d_0).
$$
Keep the natural Galois projection implicit. Fix $d_0=e$. For a prescribed $R$ on $H$ the sections are precisely
$$
 h_0\mapsto(R(h_0),e(h_0)),\qquad
 c\mapsto(A^{-1}\Phi^{-1},-1)c,
 \qquad R(h_0)^t A R(ch_0c)=e(h_0)^{1-N} A,\quad A^t=A
$$
with $A$ invertible. Indeed writing $X\Phi=A^{-1}$ at $c$, the square has first coordinate $(-1)^{1-N}\delta A^{-1}A^t$. The conjugation relation gives the displayed pairing. This also proves necessity.

**Uniqueness.** If $A'$ is another solution, $L=A^{-1}A'$ commutes with $R(H)$ and is $A$-self-adjoint. Take a polynomial square root $T$ of $L$ by truncated binomial expansion at its nonzero eigenvalues and Chinese remaindering. Then $T^tAT=A'$. Conjugation by $(T^{-1},1)$ realizes this change. The argument even works without semisimplicity. It gives one geometric conjugacy class, not a unique framed lift. Over the ground coefficient field already $N=1$, $R=1$, two scalars differing by a nonsquare need not be congruent.

The connected formula for Buzzard–Gee's $j$ gives $(X,d_0^{1-N})$. Their displayed disconnected generator goes to $(\Phi,\delta)c$. Consequently the image at our $c$ is $(A^{-1},1)c$. Here is the full dictionary.

| Map | On $\Gamma_F$ | At $c$ |
|---|---|---|
| C-coordinate $d_0$ | $e$ | $-1$ |
| Raw second coordinate after this displayed $j$ | $\omega^{N-1}e^{1-N}$ | $+1$ |
| Multiplier sending the pure disconnected generator of $\mathcal G_N$ to $-1$ | $\omega^N e^{1-N}$ | $-1$ |

In particular the unqualified $e^{1-N}$ in the prose following that display is safe on $H$. In even rank it cannot be the raw second coordinate on all of $\Gamma_F$ with that generator. A projection adjusted by $\omega^{N-1}$ gives that expression. HU's negative-generator convention passes this check. Conversely the relation $R^c\simeq R^\vee e^{1-N}$ alone omits the symmetry condition.

## 4. Two inverses

**Total-rank version.** Given geometric semisimple $R$, suppose just that a weak isobaric match for $R$ is available. Equivalently for this argument one may obtain it by $W_E$ on its constituents. Write its support as unitary cusps with real norm exponents $b$. For each identical unitary cusp form the multiset
$$
 s=b-(1-N)/2.
$$
Require support in $\tfrac12\mathbf Z$, symmetry and $n(s)-n(s+1)\ge0$ for all $s\ge0$ on the two lattices, with $n$ denoting multiplicity extended by zero. Insert that many strings of length $2s+1$. Check distinct pairs and the two tests of §1 on the resulting cusps. These steps are necessary and sufficient for being a forward arithmetic index. Indeed the differences invert sums of centered intervals, and on passing the tests §2 reconstructs a semisimple object with the identical weak match, hence $R$ by Chebotarev. This determines the grouped GL list and the isomorphism classes of its realized blocks even if no constituent-level irreducibility theorem is used. It does not select embeddings of those blocks.

**Tate-orbit version.** Assume forward irreducibility as in §2. Partition the irreducible constituents of $R$ into orbits under integral powers of $e$. There is no nonzero Tate self-twist by determinants and the infinite image of $e$. Require each occupied orbit to be multiplicity free and consecutive, with top $B$ characterized by absence of $Be$ and terms $Be^{-j}$, $0\le j<d$. Indeed two tops in one orbit give the same unitary cusp by weak matching and uniqueness of the real normalization. The Asai test forces equal length parity, and centered intervals of that parity intersect, violating the infinity test. Thus each orbit must be one string.

Require $B^c\simeq B^\vee e^k$. Given a weak cuspidal match $P$, strong multiplicity one gives $P^c=P^\vee h^k$. Hence $\Pi=P h^{-k/2}$ is conjugate self-dual and unitary by its central norm exponent. Check §1. Again §2 and Chebotarev give sufficiency including every finite comparison. Here even a weak isobaric match on each proposed top suffices if cuspidality is checked on the result. No absolute-value filtration on unknown Galois representations is needed.

## 5. How far can the tests be arithmetic?

### 5.1. A sign comparison before knowing regularity

For an irreducible top with a weak cuspidal partner as above write $A_B^t=\sigma A_B$, where $A_B$ gives the conjugate pairing of multiplier $e^k$ on $H$. Schur's lemma gives $\sigma=\pm1$. Then
$$
 \mathrm{sgn}_{As}(\Pi)=(-1)^k\sigma
 \tag{A}
$$
under **one extra range of weak GL**. It suffices to have $C_F(r)$ for irreducible constituents of the trace-free part of the normalized tensor induction below, in ranks at most $m^2-1$. This input over $F$ is additional to HU's range over $E$.

**Proof.** Form $U^\pm=\mathrm{As}^{\pm}(B)e_F^{-k}$. On $H$ take $B\otimes B^c$ before twisting, with $c$ acting by signed swap. These representations are geometric by tensor operations and finite descent of de Rhamness. On $H$ the normalized tensor is $\mathrm{End}(B)$, semisimple by reductivity of the algebraic image of an irreducible representation in characteristic zero. Finite-index averaging gives semisimplicity over $F$. The invariant functional $x\otimes y\mapsto x^t A_B y$ on $H$ spans the invariant dual line. Its $c$-eigenvalue for $U^\pm$ is $\pm\sigma(-1)^k$. Thus one representation has the trivial line and the other has $\omega$, and their complements have no $H$-invariants.

At good split places the two scalar shifts cancel the twist. At an inert place the swap operator has one matrix factor $B(\mathrm{Frob}_w)$ and one identity in suitable bases, with $q_w=q_v^2$. Its scalar shift $q_w^{-k/2}=q_v^{-k}$ also cancels. Therefore the partial standard products of $U^\pm$ are exactly the partial Asai products of $\Pi$. By [Mok Thm. 2.5.4(a) and preceding argument, pp. 35–36](https://arxiv.org/pdf/1206.0882#page=36) one has a pole at one. Removing finitely many local factors preserves this pole since unitary generic exponents are strictly between $-1/2$ and $1/2$, so the Asai exponents are greater than $-1$ and the local factors are regular and nonzero there.

The side carrying $\omega$ cannot have the pole. Each complementary constituent matches a cusp by hypothesis, and the standard cuspidal L-function in degree above one is entire even after real translation ([Godement–Jacquet, *Zeta functions of simple algebras*, LNM 260, Ch. II](https://doi.org/10.1007/BFb0070263)). Deleting factors introduces no poles. In degree one only the trivial character could have a pole at one, excluded by class field theory and Chebotarev. This proves (A) without a nonvanishing claim for translated complementary factors. Mere isobaric matching of the complement does not by this argument exclude a hidden trivial support term. $\square$

The desired arithmetic sign is consequently **symmetric in every rank**. In even length, testing only the total section misses this condition on individual tops, since exchanged terms can always be paired hyperbolically. Once automorphic regularity is known no extra $F$ hypothesis is needed. The corrected $Q$ of §2 is odd by [Fakhruddin–Pilloni §9, Thm. 9.7 in this version](https://arxiv.org/pdf/1910.03790#page=52) (the exceptional repetition cannot occur), and its sign is $(-1)^{m-1}$. Twisting by $\mu^f$ multiplies the sign by $(-1)^f$ because the Asai tensor of a line uses its restriction to $F$. This gives $(-1)^k$ for $\Pi$, while §2 gives symmetry on $B$.

### 5.2. The infinity test and a rank-two consequence

Assume now that $P$ is L-algebraic at infinity. Every character $z^p\bar z^q$ has $p,q$ integral. In $\Pi$ its real radial exponent is $(p+q-k)/2$. The strict generic unitary bound at a complex place ([Blomer–Brumley §1, (1.1) and discussion pp. 2–3](https://arxiv.org/pdf/1003.0559#page=2), see also [Vogan, The unitary dual of GL over an archimedean field](https://doi.org/10.1007/BF01394418)) forces $p+q=k$. Hence only repeated entries and their positions remain to check. If the lists for each $P$ separately are regular at every embedding, §2 determines them from $B$, after which the translated disjointness test is entirely arithmetic.

**Determinant shortcut.** For $m=2$, if the sum of the two labelled exponents of $B$ is odd at every embedding then regularity of $P$ is forced. Its central character realizes $\det B$ by algebraic class field theory and weak matching, so two equal integers are impossible. For lines the comparison is immediate. Thus for these tops with algebraic $C_E$ the entire arithmetic test is the Tate-orbit test, the conjugate-dual identities and distinct translated Galois weights, without weak GL over $F$. This is a sufficient subfamily. The lists $(0,2)$ and $(1,1)$ with $k=0$ and conjugate lists their negatives show why determinant information alone does not work in general. This is a numerical control, not two partners of one representation.

**Additional weight theorem.** With [Boxer–Pilloni, *Higher Coleman Theory*, Thm. 6.11.2(2)–(3), author PDF p. 175](https://www.ma.imperial.ac.uk/~gboxer/HigherColeman.pdf#page=175) ([arXiv version p. 169](https://arxiv.org/pdf/2110.10251#page=169)) taken separately as a preprint input, one can do better. Suppose the Asai sign is correct and no exponent of $P$ occurs more than twice at any embedding. Then $Q$ is C-algebraic, conjugate self-dual and odd with trivial essential character. It is weakly regular in [Fakhruddin–Pilloni §9, pp. 48–49, conditions (1)–(4)](https://arxiv.org/pdf/1910.03790#page=49). Put one copy of each double entry on each side and distribute singletons to sizes $\lfloor m/2\rfloor,\lceil m/2\rceil$. The theorem gives generalized Hodge–Tate numbers $-\lambda+(m-1)/2$ for the infinitesimal entries $\lambda$ of $Q$. Twist by $\xi$ and semisimplify. Sen polynomials multiply in exact sequences, and weak matching identifies the result with $B$. Thus the $p$ list agrees even before regularity is known. Distinct Galois weights now force automorphic regularity. The regular construction then supplies the full WD comparison. No regular-principal-series assumption from part (4) was used.

In particular for **all tops of ranks one and two**, under algebraic $C_E$ there, the indicated $C_F$ through rank three and this weight theorem, one has a purely Galois recognition rule. Check the orbits, blockwise conjugate duality with symmetric form, and distinct translated labelled weights. Weak regularity is automatic in those ranks, (A) checks oddness, and the preceding proof applies. In higher ranks a triple coincidence on the GL side lies outside that proof. Neither the determinant calculation nor cofinite matching by itself supplies the missing exclusion. These criteria concern the index, not the occurrence of any prescribed tensor.

## 6. Which switches are real?

Here assume all $d_i=1$ and use [Chen–Zou, JEMS 27, §2.2 (2.5), Remark 2.3 and Thm. 2.6](https://ems.press/content/serial-article-files/51452?nt=1#page=10), [Remark 5.5 and Thm. 6.3](https://ems.press/content/serial-article-files/51452?nt=1#page=25), including their dependencies. Use coherent global Whittaker data. At infinity take actual compact LLC members and their restricted labels as **separate input**. No formula for the refined compact labels of HU §2 is assumed. For nongeneric occurrence [Thm. 7.7](https://ems.press/content/serial-article-files/51452?nt=1#page=55) would require its theta data separately.

At nonsplit finite $v$ use the tempered WD representations $D_i$ of $\Pi_{i,w}$, including Deligne factors. Index rows by distinct irreducible conjugate self-dual types $T$ of sign $\delta$ occurring in the sum. Put
$$
 M_v(T,i)=[D_i:T]\pmod2,\qquad z_v=M_v\mathbf1,\qquad
 (-1)^{\kappa_v}=\omega_v((-1)^{N(N-1)/2}\det V).
$$
The multiplicity spaces on these rows are orthogonal, so a global block involution has determinant $(-1)^{[D_i:T]}$ there. The other centralizer factors are connected. The scalar $-1$ has vector $z_v$, and Kottwitz gives the signed determinant above relative to the quasi-split datum. Thus for label bits $u_v$ the exact conditions are
$$
 u_v^t z_v=\kappa_v,\qquad
 \sum_{v\text{ finite nonsplit}} M_v^t u_v=b_\infty,
$$
where $b_\infty$ sums the real restrictions. The global epsilon character is trivial by Remark 5.5, and inversion has no effect on bits. Split places contribute no choices. These equations use pure forms, including in odd rank. In particular a zero row across global blocks can still give a local bit. Deleting the row because its entries are even would be incorrect.

**Direct arithmetic check at good inert places.** Outside the finite bad set, including coefficient places, take a Frobenius lift $t=g c$, $g\in H$. In each block write $J=B(g)A_B^{-1}$. The pairing gives
$$
 Y=e(t)^{N-1}B(t^2)=\delta JJ^{-t}.
$$
Indeed $e(g)=-e(t)$. Take semisimple eigenvalues. For $S=JJ^{-t}$ we have $SJ^t=J$, $SJS^t=J$. The generalized eigenspaces pair across reciprocal eigenvalues. The multiplicity of $-1$ in $S$ is even by determinant one. For semisimple $S$ its $+1$ and $-1$ blocks carry symmetric and alternating matrices respectively. This also gives uniqueness up to congruence for a semisimple square with prescribed spectrum, since a reciprocal pair is determined by one perfect pairing and the transpose relation. It gives no uniqueness of packet labels.

The only possible good character has value $\delta$ on $\mathrm{Frob}_w$, since a self-dual unramified line has conjugate sign given by its value on $t^2$. Its row, **if present**, is $m=(m_i\bmod2)_i$. For odd $N$, $z_v=1$ forces the trivial label at these places. For even $N$, $z_v=0$, so a nonzero $m$ supplies a switch everywhere inert and good, contributing $m$. If $m=0$ a switch exists precisely when some $Y$ has eigenvalue $-1$, and contributes zero. Chebotarev therefore justifies the one-column reduction for existence in HU. The count uses finite-support subsets of actual available places. These are all-level tensors. At a good place a fixed hyperspecial subgroup has just one spherical member for the given Satake class. The two labels do not double that invariant space.

For the two-line example of [HU §4](https://github.com/jawest/langlands-atg/blob/5053a87f2ead46375ff836a09fa94cd78e524147/research/reductive-reciprocity/FIELD-CUT-HIGHER-UNITARY.md#L170-L174), the phases of $1+\zeta_{12}$ are $\pi/12,5\pi/12$, giving $48\pi/12$ after weighting. The $\zeta_{12}$ check doubles this angle. Its unit construction thus passes. At both real places the ordered lines and oriented datum agree, so the compact restrictions cancel by the same real LLC labelling under order-preserving identification (equivalently take this compact identification as input). At every finite inert place the two values are $-1$ by restriction to the base uniformizer, and the determinant sign is plus. This recovers even subsets, including the places above 2 and 3. At relatively ramified places the uniformizer argument is unavailable.

## 7. Infinitely many switches with zero global column

Take $F=\mathbf Q$, $E=\mathbf Q(i)$ and $V=\langle1,3\rangle$. Consider
$$
 X:\ y^2=x^3+7x^2+x.
$$
Here $\Delta=720$, $c_4=736$ and $j=256\cdot46^3/45$ is nonintegral. Thus $X$ has no CM. The point $(1,3)$ doubles to $(0,0)$ by the tangent of slope $3$. It has order four.

Use the weight-two unitary cusp of $X$ by [Breuil–Conrad–Diamond–Taylor Thm. A](https://math.stanford.edu/~conrad/papers/tswfinal.pdf#page=1) and its quadratic base change $\Pi$ by [Langlands, *Base Change for GL(2)*, §11, Lemma 11.3(b) and lifting theorem](https://publications.ias.edu/sites/default/files/base-change-for-gl2_rpl_2.pdf#page=139). Cuspidality also follows from multiplicative reduction at 3, incompatible with induction from a character of the inert quadratic field. The central character is trivial, the infinity parameters are $\chi_{\pm1/2}$ and $\Pi^c=\Pi=\Pi^\vee$. Its Asai sign is negative by regular oddness in §5. Thus $\Pi[1]$ is one global block of rank two. Its arithmetic restriction is $H^1_{\mathrm{et}}(X_{\overline{\mathbf Q}},\mathbf Q_\ell)|_H$ after coefficient extension, by comparison at good primes.

The signed determinant $-3$ is a nonnorm at 3 and at infinity. At 2 it is $2^2+(\sqrt{-7})^2$ since $-7\equiv1\bmod8$. At every other finite place it is a norm. At 3 the original WD has nonzero monodromy since $3\mid\Delta$ and $3\nmid c_4$. The unramified quadratic twist of Steinberg, if present, dies after restriction. Thus the local type is $1\boxtimes S_{2,D}$ of sign minus, with $M_3=(1)$ and label forced nontrivial. Alternatively use the WD comparison of §2 for the restricted elliptic representation and Tate uniformization at 3. At the compact real place the regular pair gives the trivial highest weight. Only the central restriction is needed, forced nontrivial by $-3<0$ and Kottwitz. All other finite places admit the zero label. This proves occurrence by the generic theorem, without any individual real refinement formula.

At $p>5$, $p\equiv3\bmod4$, write $\alpha,\beta$ for the roots of $T^2-a_pT+p$. The normalized eigenvalues over $E$ are $\alpha^2/p,\beta^2/p$. One is $-1$ exactly when $\alpha+\beta=0$, in which case both are $-1$. Hence the good switches are exactly trace-zero inert primes. By [Elkies, Invent. Math. 89 (1987), 561–567](https://doi.org/10.1007/BF01388985) there are infinitely many supersingular primes. Above 5 supersingularity gives $p\mid a_p$ and the Hasse bound forces $a_p=0$. The rational point injects on prime-to-$p$ torsion, so $4\mid p+1-a_p$ forces **every such prime to be inert**. At each, the sole good type has multiplicity two, $M_v=(0)$ and two enhancements. Every finite subset works independently, giving countably infinitely many distinct multiplicity-one tensors with the same arithmetic restriction. The argument at $p=\ell$ uses §2 or the local base change directly. This resolves the possibility left open by the zero-column count, without predicting the trace-zero primes of a general cusp.

## 8. A boundary test and reproducible controls

With $V=I_2$ instead, $-1$ is a nonnorm at 2 since a unit norm in $\mathbf Z_2[i]$ is $1\bmod4$. The constant representation has spherical transfer $1[2]$ by normalized Satake and [Chen–Zou Thm. 2.1](https://ems.press/content/serial-article-files/51452?nt=1#page=8). Its restriction $1\oplus e^{-1}$ after removing the common shift gives $h^{1/2}\oplus h^{-1/2}$ with zero monodromy. Compactness makes the actual local representation tempered ([local LLC, Thm. 2.5.1](https://arxiv.org/pdf/2008.01771#page=5)). The evaluated Weil image is unbounded. Thus even uniqueness of the C-section does not recover ordinary local parameters by that prescription. This test is independent of the additional rank-three example in HU, which is not needed here.

The following Python checks signs, exponents, the norm obstruction and genuine point counts. The infinitude and occurrence arguments are separate from these finite controls.

~~~python
from itertools import product
for N in range(1,33):
    delta=(-1)**(N-1)
    assert delta*(-1)**(1-N)==1
    assert (-1)**N*(-1)**(1-N)==-1
    for d in range(1,N+1):
        k=d-N
        for m in range(1,N//d+1):
            f=(k+m-1)%2
            assert (-1)**(m-1+f)==(-1)**k
            assert (k+m-1-f)%2==0
            for j in range(d):
                assert k-2*j==1-N+d-1-2*j
                assert k-j-(d-1-j)==1-N
assert 3 not in {(a*a+b*b)%4 for a,b in product(range(4),repeat=2)}
def trace(p):
    counts=[0]*p
    for y in range(p):
        counts[y*y%p]+=1
    return p-sum(counts[(x**3+7*x*x+x)%p] for x in range(p))
assert [trace(p) for p in (7,11,19,23,31,103)]==[0,-4,-4,0,-8,0]
for p in range(7,1000,2):
    if any(p%j==0 for j in range(2,int(p**0.5)+1)):
        continue
    a=trace(p)
    assert (p+1-a)%4==0
    assert a or p%4==3
    # det(1+Y)=2+(a^2-2p)/p for the squared normalized roots
    assert (2*p+(a*a-2*p)==0)==(a==0)
print("all controls passed")
~~~

**Scope.** The first unresolved step for the unrestricted Galois-only inverse here is to force the required infinity comparison when the weak algebraic GL partner could have higher multiplicities, and to justify a sign comparison outside the indicated hypotheses. The GL-tested inverse avoids both demands. Arithmetic recognition, local enhancement and automorphic occurrence remain separate assertions.
