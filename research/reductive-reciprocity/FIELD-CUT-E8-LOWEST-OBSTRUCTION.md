# The first field obstruction for the two split $E_8$ origins

## A primitive quartic, an empty initial list and a native dyadic example

**Conclusion.** Fix
$$
 K=\mathbf Q(\alpha),\qquad \alpha^4-\alpha+1=0.
$$
On this exact field neither initial type in [XXVI.A 47321–47336](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L47321-L47336) exists. The toral exclusion is elementary. The connected $4A_2$ exclusion uses the labelled purity assertion of the December series, taken conditionally. For the toral type the minimum norm of the **radical of the finite Weyl discriminant**, once ramification is allowed, is 16. Even with full connected torus, one can attain it by a genuinely native parameter unramified away from 2. Its strict exterior is a singleton, its symmetry order is two and its pinned discrete multiplicity is positive under XXII alone. The positivity argument by itself does not determine that multiplicity exactly. See the additional sign-line test below for a conditional upgrade.

There is a different sharp minimum, 81, for the **norm of the relative Weyl discriminant** if the connected torus need only contain a regular direction. The two minima should not be interchanged. We also give a native non-Weil family over the same quartic, and an explicit extension of the quartic where even the everywhere-unramified full-torus origin reappears.

All December citations below mean conditional inputs at the linked revision. We distinguish statements about arithmetic positions from the cohomological tests on varying levels.

### 1. Which lists can be empty?

Write A for [XXVI.A](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex) and X for [XXII](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex). There are several different pairs of tests.

* [A 9731–9828](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L9731-L9828) has **three** ranges. The third begins with two kinds of position. In [A 47321–47365](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L47321-L47365) the top field is totally imaginary over a totally real field. The first position factors through Weil, is unramified at finite places and has the full torus as connected closure. The second has **entire** closure the connected four-plane group, spherical except at finitely many places with trivial Weil part and principal Deligne action in that group. Both are bounded, elliptic, ordinary and regular root-integral. Extension and plane conditions further restrict their use. Our emptiness result precedes those restrictions.
* The two ordinary systems in the third range and the two alternatives for the unrestricted fixed-coefficient test are different pairs. See [A 44256–44290](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L44256-L44290), [92000–92029](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L92000-L92029) and [94254–94290](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L94254-L94290). In particular the latter alternatives test translates on inertia or Kummer inertia. A bound at fixed level [A 92609–92627](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L92609-L92627) does not give the uniform bound on the full moving interior. Neither absence of initial parameters nor an occurrence theorem for a particular tensor kills the integral torsion classes.
* Even the initial-position list is empty here **only with top field fixed**. The hypothesis includes the extensions used in the comparisons. [A 9832–9846](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L9832-L9846) concerns regular ordinary Weil weights. It does not promote a geometric non-Weil example to a full-image theorem.

The [native odd examples](https://github.com/jawest/langlands-atg/blob/65924ce30db791c9490bb32885f9e29fb56709e2/research/reductive-reciprocity/FIELD-CUT-E8-NATIVE-ODD.md) have Cartan sign multiplicity $a\ge3$. Their connected torus cannot be full for the displayed angular construction: over an imaginary quadratic base the embeddings of the Weyl field are one orbit over each of the two embeddings, interchanged by conjugation. The infinity vectors span a cyclic module for the Weyl image and hence project to at most one dimension in the sign isotypic part. Finite conductor cannot supply more connected directions, as explained below. The asymmetric marker also breaks total finite nonramification. The [native arithmetic example](https://github.com/jawest/langlands-atg/blob/65924ce30db791c9490bb32885f9e29fb56709e2/research/reductive-reciprocity/FIELD-CUT-E8-ARITHMETIC-NATIVE.md) has a principal adjoint rank-one factor and a circle with a component switching it. Neither its connected group nor its nonzero Deligne action is the specified four-plane datum. These examples succeed by individual insertions. They do not discharge the two origin comparisons.

### 2. An obstruction for primitive nonnormal fields

Let $K$ for now be any primitive nonnormal totally imaginary number field. Primitivity means no intermediate fields over $\mathbf Q$. In particular the degree is at least four, and there is no nontrivial totally real or CM subfield. Assume also
$$
              \gcd_{v\mid r} e(v/r)=1
               \quad\text{for each rational prime }r.                 \tag{1}
$$
One unramified branch at each $r$ suffices.

**Theorem.** There is no bounded regular root-integral split $E_8$ Weil position with everywhere finite-unramified Weyl quotient. Under the labelled comparison below, there is also no bounded regular root-integral ordinary position whose full closure is connected of type $4A_2$, regardless of finite level. More generally, if the identity component is of type $4A_2$, then its finite component field cannot be everywhere finite-unramified.

**Weil proof.** A compact Weil image has toral identity component. Regularity makes its centralizer a maximal torus $T$, so the whole group normalizes it. Write $M/K$ for the field cut out by the Weyl quotient. The argument of [A 10254–10302](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10254-L10302) gives
$$
 M=KC,\qquad C/\mathbf Q\ \text{Galois CM},\quad
 \mathrm{Gal}(M/K)\simeq\mathrm{Gal}(C/\mathbf Q).
$$
Here is the detail that prevents a mistaken Galois assumption on $K$. On $W_M$ each root character has integral opposite exponents. On a finite-index group of units their infinity monomial is one. Pull back by norm to a normal closure and apply every automorphism. Dirichlet's unit theorem makes the sums of the transported exponents on conjugate pairs constant, hence zero. Every complex conjugation negates the inflated label function. Taking invariants under products of conjugations and intersecting with $M$ gives a CM field $C$ through which the labels factor. It is stable under $\mathrm{Gal}(M/K)$, whose kernel on $C$ fixes a regular vector and is therefore trivial. The fixed field in $C$ is $C\cap K=\mathbf Q$, proving the assertions by the fixed-field theorem. Complex conjugation acts by $-1$ on the Cartan, since this Weyl element exists and the stabilizer is trivial. The field $C$ cannot be trivial.

If $M/K$ is unramified at finite places, the common ramification index of $C/\mathbf Q$ at $r$ divides each $e(v/r)$ by passing up the tower. By (1) this would make $C$ everywhere finite-unramified over $\mathbf Q$, impossible by Minkowski. This step uses the compositum, not an assertion that the absolute normal closure of $M$ stays unramified over $K$.

A useful strengthening is that the connected torus dimension is at most $[C:\mathbf Q]/2$. The conjugation-opposite labels factor through the embeddings of $C$. Any integral character killing their span has finite order on $W_M$ by the ray class quotient after killing the archimedean part. Thus only this span contributes connected directions. In particular a full torus requires $[C:\mathbf Q]\ge16$.

**Four planes.** The input here is [VIII 5814–5848](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VIII/paper.tex#L5814-L5848), in particular (ii), and the algebraic tensor realization [A 11840–11927](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L11840-L11927) with [XIII 34667–34687](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XIII/paper.tex#L34667-L34687) and [37034–37060](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XIII/paper.tex#L37034-L37060). Only the following consequence is needed. Over a field without a CM subfield, each algebraic weight-zero simple coefficient has a multiset of first exponents invariant under negation at each complex place. Indeed the embedding and its conjugate agree on the largest totally real subfield, and (ii) also replaces each $a$ by $0-a$. This persists under finite direct sums. The use of that assertion for a **separate invariant summand** is essential. Symmetry of the entire adjoint would give no obstruction.

In the connected four-plane group $N$, restrict the adjoint to one nontrivial central character. By [A 46640–46662](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L46640-L46662) the glue words are $(a,a+b,a-b,b)$ over $\mathbf F_3$. Every nonzero word has three nonzero entries, each contributing three shortest weights. Thus this invariant subspace has dimension 27 and consists entirely of root spaces. At infinity align the angular circle in the common maximal torus of $N$ and $E_8$. The coefficient is algebraic by root integrality and boundedness. None of its 27 first exponents is zero by regularity. A negation-invariant odd multiset cannot have this property. This proves the connected assertion without any conductor bound.

For disconnected closure pass to the finite Galois component field $P/K$. The component quotient factors through Weil by [X 528–566](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L528-L566), and restriction gives connected closure without altering complex regularity. Consequently $P$ must contain a CM subfield. Take the maximal one, the compositum of all such subfields, stable under $\mathrm{Gal}(P/K)$. Its fixed field is $\mathbf Q$, so it is Galois over $\mathbf Q$ even if the action has kernel. The same divisibility argument proves the last assertion. A totally real base extension alone does not create a zero in a regular label. The relevant change is whether the new field contains a CM subfield.

### 3. The quartic and the two sharp minima

Return to $f=x^4-x+1$. It is positive on the real axis by its minimum at $4^{-1/3}$. Modulo 2 it has no root or irreducible quadratic divisor. Its discriminant is 229, prime. In the normal closure inertia at 229 is generated by a transposition since the different has degree one, and all other finite inertia is trivial. The conjugate inertia groups generate by Minkowski applied to their fixed field. A transitive group generated by transpositions is symmetric, so the Galois group is $S_4$ and the point stabilizer is maximal. Thus $K$ is primitive nonnormal. At 229 there is one degree-two ramified branch and unramified branches of total degree two. This proves (1).

For the Weyl field $M=KC$ put
$$
 R_{\rm supp}=\mathrm N_{K/\mathbf Q}\mathrm{rad}\mathfrak d_{M/K},
 \qquad D_{\rm rel}=\mathrm N_{K/\mathbf Q}\mathfrak d_{M/K}.
$$
These are support norm and the conductor norm of the **regular representation of the quotient** by conductor–discriminant. Neither is the adjoint conductor. At any ramified rational prime $r\ne229$ of $C$, base extension is unramified at every branch of $K$, so the contribution to $R_{\rm supp}$ is $r^4$, and the discriminant contribution is $r^{4v_r(D_C)}$. At 229 just the unramified branches already give at least $229^2$ in both norms if $C$ ramifies there. Hence $R_{\rm supp}\ge16$. If 229 does not ramify then $D_{\rm rel}=|D_C|^4\ge3^4=81$ by Minkowski and the quadratic discriminants. Equality requires $C=\mathbf Q(\sqrt{-3})$.

For that $C$ take the inversion quotient, with any regular integral cocharacter and an everywhere finite-unramified algebraic character on $C$ of angular exponent divisible by 6 in $z/\bar z$. The inverse monomial on principal ideals works by class number one and the units, and the restriction to rational idèles is trivial. Send the other coset to inversion, whose representative squares to one. The square relation follows also from transfer to the quadratic subgroup. Restrict to $K$. This attains 81 with a regular connected circle, which cannot be full. For a full torus of course the degree bound of §2 rules out equality. We make no assertion of the least full-torus discriminant.

### 4. Attaining support 16 even with full torus and native exterior

Let $C=\mathbf Q(\zeta_{32})$. Its group is generated by conjugation and fifth powering of orders two and eight. Use the standard lattice
$$
 \Lambda=D_8\cup((1/2,\ldots,1/2)+D_8),
 \qquad D_8=\{x\in\mathbf Z^8:\sum x_i\equiv0\bmod2\}.
$$
Let $P$ be an eight-cycle on coordinates, $B=\mathrm{diag}(-1,1,\ldots,1)$, $w=BPB$ and $h=B(1,\ldots,1)$. Although $B$ alone is not used as a Weyl transformation, $w$ is an even signed permutation. Send fifth powering to $w$ and conjugation to $-1$. This is faithful.

**An actual section.** Work first with the eight rotation planes in $\mathrm{SO}(16)$ and its spin cover, then map into the $D_8$ subgroup of $E_8$. Lift the permutation of planes conjugated by reflection of one axis in plane one. Before conjugation the real operator consists of two eight-cycles. In a rotation decomposition the angles in units of $2\pi/8$ are $1,2,3$ twice, 4 once and 0 once, up to signs. Their sum is even, so the lift $g$ has eighth power one. Conjugating by a Pin lift does not change that power. Take a Clifford product $j$ of one vector per plane, choosing the axis reflected in the first plane. It squares to one and inverts the torus. The plane permutation on the selected axes has determinant $-1$ even after conjugation, so $gjg^{-1}j^{-1}$ is the spin scalar $-1$, represented in $T=\mathbf R^8/\Lambda$ by $e_1$ (a full rotation in one plane).

Write $z=e_1\bmod\Lambda=h/2\bmod\Lambda$. It is nonzero, has order two and is fixed by the Weyl image. To solve $(1-w)t=z$ on the torus, note $(e_1,h)=-1$. Take $u=(1/2,\ldots,1/2)-e_2-e_3$. Then $u\in\Lambda$, $(u,h)=1$, so $e_1+u\in h^\perp=\mathrm{im}_{\mathbf R}(1-w)$. Solve there. Replacing $j$ by $t j$ kills the commutator and preserves its square. The single sign change in the conjugating matrix is material to this explicit construction.

**Torus cocycle.** Take $v=B(1,2,4,8,16,32,64,128)$ multiplied by 2 to lie in $\Lambda$. Its orbit under $w$ spans: the polynomial $\sum_{i=0}^7 2^i X^i$ is nonzero on all eighth roots. Its distinct absolute values and strict largest-term dominance give regularity on the integral and half-integral roots. Take an unramified Hecke character of $C$ with infinity type $(z/\bar z)^{32k}$, $k\ge1$, at one chosen complex pair and trivial elsewhere. For a unit $u$, $u/\bar u$ is a root of unity by Kronecker, killed by 32. Extend the inverse monomial on principal ideals to all ideals by divisibility of the circle. Corestrict the character along $v$ to $W_{\mathbf Q}$ with the specified torus action and multiply by the section. Explicitly for coset representatives $r_i$ and $x r_i=r_{xi}d_i$ the additive torus coordinate is
$$
                   \sum_i (xi)\,v(\theta(d_i)),
$$
where $xi$ acts through the Weyl group. The cocycle identity follows by substitution. On the real complex circle precisely the chosen embedding and its conjugate contribute, adding to $64k v$ with consistent orientation. The other circles on restriction to $C$ give its Weyl translates. The connected closure is therefore all $T$. Inertia in $W_C$ is killed, so the parameter is unramified away from 2. This is the explicit version of the angular mechanism in [A 10304–10348](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10304-L10348).

Restrict to $K$. The normal closure $R$ of $K$ intersects $C$ trivially by disjoint ramification, so the Weyl image is unchanged. The field $M=KC$ has support norm 16. To ensure **native** behaviour twist by the quadratic character of $K(\sqrt\alpha)/K$ valued in $\{1,z\}$, written multiplicatively. This is a homomorphism since $z$ centralizes the image. The constant term of $f$ makes $\alpha$ a unit, so this introduces no odd ramification. It preserves every angular label and the entire Weyl quotient.

Here is a concrete obstruction to rational descent. At 193 the four roots reduce to $135,145,148,151$, with quadratic signs $-,+,-,+$, and $193\equiv1\bmod32$. Thus 193 splits completely in $RC$. Over $RC$ two conjugate sheets of the twist are different quadratic characters, by evaluating their ratio at a prime over 193. The untwisted restrictions there agree after conjugation since they came from $\mathbf Q$. The conjugation used to align them preserves $z$. On this cover the maps are toral with dense connected torus, and still so on the common character kernel by finite index. If the good exteriors of the sheets agreed, [X 610–660](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L610-L660) and [707–751](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L707-L751) would give pointwise conjugacy. For a coset on which the ratio is $z$, this would require every $t\in T$ conjugate to $tz$ by density, impossible at $t=1$. Equivalently use density for the torus by ordinary Hecke character orthogonality. A rational restricted exterior would agree on those sheets. This test uses 193 only for detection, with no ramification there.

### 5. Strict versus pinned at the dyadic minimum

Put $\Omega=\langle -1,w\rangle$. We compute more than cyclic triviality:
$$
                 T^\Omega=\{1,z\},\qquad H^1(\Omega,T)=0 .
$$
Identify $T[2]$ with $\Lambda/2\Lambda$, and conjugate the lattice by $B$ to compute the eight-cycle invariants. In $B\Lambda$ the integer part is $D_8$, and the half-integer part has odd sum of the integer offsets. For $x$ in this lattice the sum of the coordinates of $Px-x$ is zero. If in $2B\Lambda$, it must be all even, since the all-odd option has sum 2 modulo 4. Hence all coordinates of $x$ have the same parity after subtracting their common fractional part. This excludes the half case. The integer possibilities give exactly two classes: the all-even vectors give two by the sum modulo four and subtracting one all-odd element of $2B\Lambda$ reduces the all-odd case to these. Returning to $\Lambda$, the fixed line modulo two is generated by $h$. The norm $1+w+\cdots+w^7$ sends $x$ to $(h,x)h$. It has rank one modulo two by the vector $u$ above. Thus the norm kernel and $(1-w)T[2]$ both have dimension seven and coincide. Normalize any cocycle to vanish on inversion using surjectivity of squaring in $T$. Commutation forces its remaining values into $T[2]$, where the cyclic calculation kills it by a coboundary.

By [A 10051–10082](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10051-L10082) or directly by X's pointwise comparison, this gives a single strict class. Indeed align the full connected torus on the splitting cover by one conjugation (a dense generator in the compact graph suffices). The remaining difference centralizes that torus and is an inflated $\Omega$-cocycle. The Arthur group disappears by setting the ordinary argument to one. Thus the whole tuple and the exterior each have one strict class, with reciprocal mass $1/2$.

The element $z=e_1$ fixes exactly the 112 integer roots, of type $D_8$. With X's [inserted ideals](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L120573-L120604), [classical unit theorem](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L122603-L122614), [nonnegative weights](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118966-L118975) and [pinned formula](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121748-L121809),
$$
          n(y)=(h(q)+1)/2\ \ge1,\qquad B(y)=h(q)/2 .
$$
The inequality uses integrality. The identity weight is a positive odd integer. Its value is not computed by this argument. The Cartan is the regular eight-cycle module with the central involution negating it, so its quadratic characters occur at most once. A one-dimensional character in the adjoint must be torus-invariant, hence is in this Cartan. The sign-multiplicity shortcut of the native odd note does not give three equal quadratic lines here.

#### A further comparison: one quadratic line is enough here

Under the additional character-space descent hypotheses used in [Eight letters, §3](FIELD-CUT-E8-EIGHT.md), the conditional pinned count sharpens to **one**. Indeed take the quadratic character on $\Omega$ trivial on $w$ and negative on inversion. It comes from the Weil quotient. Its full eigenspace in the adjoint is the Cartan line spanned by $h$: the connected image is the full torus, and the permuted coordinates in the $B$-frame must all agree. Its centralizer has derived type $A_7$, since a half-root orthogonal to $h$ would have odd minus parity in the original coordinates. On the universal lift used to compute the identity weight, project each competitor to adjoint $E_8$. As in the linked argument, XXII pointwise recovery aligns the full torus, hence also its action and the exact sign line. Thus every contributing Levi is classical. The quadratic whole-tuple descent and arithmetic flat count give the identity weight one, and the other insertion is already classical. This uses the actual character line, not just its dimension; one must not use the guarded auxiliary statement alone.

### 6. A second native family on the same field

The obstruction does not exclude non-Weil occurrence. Use the Legendre curve with parameter $\lambda=1+\alpha$. The norm of $\lambda$ is $f(-1)=3$, while $1-\lambda$ is a unit. Modulo 3 there is a linear factor $X+1$ and an irreducible cubic. At the degree-one place the discriminant $16\lambda^2(1-\lambda)^2$ has valuation two and $16(1-\lambda+\lambda^2)$ is a unit. At the cubic place the discriminant is a unit. Thus the projective plane has nonzero and zero Deligne operators over the same rational prime. These persist on passing to a normal closure. This makes even the nonabelian factor native. Negative valuation of the elliptic $j$-invariant excludes CM, so the projective Tate image is Zariski dense by [Serre](https://doi.org/10.1007/BF01405044).

Embed this factor by the first principal $D_4$ and use the inversion character of $K(\sqrt{-3})/K$ in the second $D_4$, with the Hecke character of §3 of exponent $24k$. In the lattice of §4 the first projective cocharacter is $h_0=(3,2,1,0;0,0,0,0)$, since the principal diagonal is $2h_0$. In the other block use $v_0=(0,0,0,0;2,4,8,16)$ and a product of four Clifford vectors lifting inversion. At each complex embedding the label is conjugate to $h_0+24k v_0$. Every signed sum on the second block has absolute value at least $48k>6$, and the absolute coordinates are distinct. The connected closure is the adjoint rank-one factor times a circle. Their centralizer is the second torus, since a regular element puts it in the Cartan and the four first simple roots generate the primitive first $D_4$ lattice. Inversion reduces it to the sixteen two-torsion points. The spin scalar from the second block gives the same classical $D_8$ insertion as above. Thus [A 11840–11927](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L11840-L11927) and the cited X inputs give positive pinned multiplicity by the empty exceptional product, independently of the other insertions. At 3 the torus factor can have finite inertia but no nilpotent, so the projective obstruction remains visible in the adjoint. The component discriminant here also has norm 81. This family illustrates why empty origins do not mean empty ordinary spectrum.

### 7. Why allowing extensions changes the answer

Let $K'=K(\sqrt[30]{62})$, $C'=\mathbf Q(\zeta_{31})$. The polynomial is Eisenstein at 2 over $K$, so the extension has degree 30 and is totally ramified there. The extension $KC'/K$ is unramified there and has degree 30 by disjoint ramification over $\mathbf Q$. Hence $K'$ retains the full cyclic quotient of order 30. At 31 the same polynomial is Eisenstein over every completion of $K$. The tame degree-thirty inertia of $C'$ is therefore killed over $K'$ by tame base change.

Use a Coxeter element with polynomial $\Phi_{30}$ as in [A 11058–11084](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L11058-L11084). A compact normalizer lift has thirtieth power fixed by the element, hence one since $\det(1-w_{\rm Cox})=\Phi_{30}(1)=1$. Repeat the unramified character construction of §4 over $C'$ with exponent 62 and any regular integral vector. Its orbit spans by irreducibility of $\Phi_{30}$. Conjugation acts by inversion. The map is unramified on inertia inside $W_{C'}$, so its restriction to $K'$ is unramified at **all** finite places and still has full connected torus. The unique strict index follows by the cyclic cocycle calculation since $1-w_{\rm Cox}$ is surjective on the torus. It extends over $\mathbf Q$ with no extra components and has the required real switch. This meets the first initial type and the extension requirement of the direct comparison. It does not assert the subsequent existence of every comparison block, nor that this extension is one of the particular paths used in A.

Consequently a proof by universal emptiness over fields above this quartic is false already at the initial-type stage. Conversely the exact-field vanishing by itself gives no missing Hecke equation at an actual moving level. The minimal dyadic example tests how little ramification suffices to leave that vanishing range.

### 8. Reproducible finite checks

~~~python
from itertools import combinations, product
from sympy import Symbol, Poly, discriminant
x=Symbol('x')
f=x**4-x+1
assert discriminant(f,x)==229 and Poly(f,x,modulus=2).is_irreducible
assert Poly(x**3-x**2+x+1,x,modulus=3).is_irreducible
assert (f-(x+1)*(x**3-x**2+x+1)).expand()==-3*x
roots=[a for a in range(193) if (a**4-a+1)%193==0]
assert roots==[135,145,148,151]
assert [pow(a,96,193) for a in roots]==[192,1,192,1]
assert len({pow(5,j,32) for j in range(8)})==8
assert 31 not in {pow(5,j,32) for j in range(8)}
words={(a,(a+b)%3,(a-b)%3,b) for a,b in product(range(3),repeat=2)}
assert len(words)==9 and all(w.count(0)==1 for w in words if any(w))
assert 24+8*3**3==240
# Lattice representatives doubled, before conjugating by B.
def lattice(t):
    return len({a%2 for a in t})==1 and sum(t)%4==0
def w(t):
    return (-t[-1],-t[0],*t[1:-1])
def twice(t):
    return all(a%2==0 for a in t) and lattice(tuple(a//2 for a in t))
def sub(t,u):
    return tuple(a-b for a,b in zip(t,u))
# Modulo 4 in doubled coordinates, plus the missing sum bit.
reps=[]
for a in product(range(2),repeat=8):
    if sum(a)%2: continue
    for j,b in product(range(2),repeat=2):
        t=tuple(2*y+j+(4*b if i==0 else 0) for i,y in enumerate(a))
        if not any(twice(sub(t,u)) for u in reps): reps.append(t)
assert len(reps)==256
assert sum(twice(sub(w(t),t)) for t in reps)==2
u=(1,-1,-1,1,1,1,1,1)
h=(-1,1,1,1,1,1,1,1)
assert lattice(u) and sum(a*b for a,b in zip(u,h))==2
assert lattice(sub(h,(2,0,0,0,0,0,0,0)))
v=tuple((-1 if i==0 else 1)*2**(i+1) for i in range(8))
assert len(set(map(abs,v)))==8
assert all(sum(a*b for a,b in zip(v,s)) for s in product((-1,1),repeat=8))
print(roots,len(reps),2**4,3**4)
~~~

These checks concern only the polynomial, lattice and root combinatorics. The lower bounds use the stated conductor conventions. No optimality for the adjoint Artin conductor or for the norm of the full-rank relative discriminant is claimed.
