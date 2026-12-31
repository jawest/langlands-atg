# The determinant torus: a choice-free sector for locally surjective type A

**Conditional draft for review.** This treats a split adjoint group $\mathrm{PGL}_n$ with **arbitrary torus centre**, subject to local surjectivity, in the cuspidal / irreducible problem. It gives a single replacement for two earlier constructions: [graph extensions](INNER-TYPE-A-GRAPH-TORUS.md) in the split case and [abelian norm untwisting](ABELIAN-NORM-CENTRAL-CHARACTERS.md). It needs neither an algebraic extension of the coupling to a scalar torus nor a norm presentation of the centre. The explicit power and multiplicity formulas of the norm family are not used. No assertion of priority, downstream Lean verification, or unrestricted reductive reciprocity.

## 1. The sector and the proposed correspondence

Let $F$ be a number field, $T$ an $F$-torus, $n\ge2$ and $u:\mu_n\to T$ an $F$-map, not necessarily injective. Write
$$
 H=(\mathrm{SL}_n\times T)/\{(zI,u(z))\},\qquad
 P=(\mathbf G_m\times T)/\{(z^{-1},u(z))\}.
$$
The first group has centre $T$ and adjoint $\mathrm{PGL}_n$. Conversely any such group has this presentation: use the simply connected cover of the derived group and take $u$ to be the inverse of its restriction to the scalar centre. The second group is a torus with maps
$$
 1\longrightarrow T\longrightarrow P
 \xrightarrow{\delta}\mathbf G_m\longrightarrow1,\qquad
 \delta([s,t])=s^n,\qquad j(s)=[s,1].
$$
Thus $\delta j=[n]$ and $j(z)=[1,u(z)]$ on $\mu_n$.

**Hypothesis (L).** At every place $v$, $\delta P(F_v)=F_v^\times$. Equivalently $H(F_v)\to\mathrm{PGL}_n(F_v)$ is onto, by §2. This is a substantive restriction: it fails for the diagonal $\mu_2$ coupling to the norm-one torus of a nonsplit quadratic local field, where $\delta$ is the quadratic norm.

Put $J_F=\mathbf A_F^\times$. The group making the sector intrinsic is
$$
 \mathcal D=\{p\in P(\mathbf A_F):\delta p\in F^\times\}/P(F),\qquad
 1\to T(\mathbf A_F)/T(F)\to\mathcal D\to
 U:=F^\times/\delta P(F)\to1. \tag{1}
$$
This is an exact sequence of topological groups with finite discrete quotient: $F^\times$ is discrete in $J_F$ and $\delta P(F)$ is a subgroup. The extension need not be supplied with a splitting. An automorphic character $\omega$ of $T$ gives a torsor of characters of $\mathcal D$ over $\omega$, under $U^\vee$. In particular it is not necessary to call one of the sectors zero. By (L) the connecting map embeds $U$ into the finite local-global kernel of $H^1(F,T)$. For finiteness take a Galois splitting field $L/F$ with group $G$ and tensor the units, principal divisors, divisors and class group sequences of $L$ with $X_*(T)$. By Hilbert 90 compute $H^1$ with $G$ on $T(L)$. A locally trivial class maps to zero in the divisor term's $H^1$ by Shapiro on each orbit of places and the local valuation map. The kernel from principal divisors to divisors in $H^1$ is finite by finiteness of the class group; the preceding unit term has finite $H^1$ by finite generation. This proves the assertion.

**Claim.** Fix the adjoint identification, the classical reading of the [pinned GL results](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451), the [arithmetic torus correspondence](TORUS-FULL-CLOSURE.md), and the normalization conventions in the [PGL dossier](PGL-FULL-CLOSURE.md). For fixed algebraic unitary central character $\omega$, the following sets correspond:

1. Algebraic cuspidal right representations of $H$, **with the character of $\mathcal D$ on the left**. Each occurs once within its sector. The usual multiplicity is the number of sectors in which that right representation occurs.
2. Geometric parameter classes of $H$ projecting to the torus fibre of $\omega$, with irreducible matrix part in §5, modulo twisting by locally trivial $Z(\widehat H)$-cocycles. This is the full dual centre, even if disconnected. Use continuous Galois cohomology with $\overline{\mathbf Q}_\ell$ points, trivial coefficient action and the pinned action on the group.

Use L-normalization, or C-normalization with cyclotomic coordinate fixed. The resulting sector and right class are independent of the auxiliary character extension and its avatar, with the presentation and correspondence conventions held fixed. Local comparison means the transported GL and torus dictionary of §6. The claim is not that the undecorated right representation determines its sector. The torus $P$ allows one to make both descriptions without choosing a preferred lift of $\omega$.

## 2. A split scalar kernel, not a finite quotient on field points

Form
$$
 J=\{(M,p)\in\mathrm{GL}_n\times P:\det M=\delta p\}.
$$
Then $J=\mathrm{GL}_n\times_{\mathrm{PGL}_n}H$, with kernel of $J\to H$ given by $(sI,j(s))$. Indeed on geometric points write $p=[s,t]$ and send $(M,p)$ to $[s^{-1}M,t]$. Changing $s$ by $z^{-1}$ changes the pair in brackets by precisely $(zI,u(z))$. The formulas descend over $F$. Hilbert 90 for the scalar kernel gives surjectivity on rational and local points and also adelically by integral lifting almost everywhere. In the other direction $J\to P$ has the section $p\mapsto(\mathrm{diag}(\delta p,1,\ldots,1),p)$. This proves the equivalence in (L), since a projective representative may be rescaled and $\delta j=[n]$. The projection $J(\mathbf A_F)\to\mathrm{GL}_n(\mathbf A_F)$ is onto by (L): at good primes lift units integrally by smooth reduction and Lang's theorem for the connected kernel over the residue field. These maps are open.

To let $p$ in the numerator of (1) act on the left, choose any $M\in\mathrm{GL}_n(F)$ of determinant $\delta p$, and evaluate the form at $(M,p)$ times its argument. The element normalizes the rational subgroup because conjugation is rational on matrices and trivial on $P$. Choices differ by rational $\mathrm{SL}_n$ on the left; $P(F)$ acts trivially. This really is the abelian action (1), commuting with the right action. On $T(\mathbf A_F)$ it agrees with central translation. We use positive left evaluation, not evaluation at the inverse.

Let $\xi$ be an automorphic character of $P$ extending the desired sector $\alpha$. Existence with algebraic infinity type is proved below. In that sector write
$$
             \phi([M,p])=\xi(p) f(M). \tag{2}
$$
The quotient defining $f$ is independent of $p$ by the central character. Scalar invariance requires GL central character $(\xi j)^{-1}$. For **every** rational $M_0$ choose an adelic $p_0$ with $\delta p_0=\det M_0$. Left evaluation contributes $\alpha(p_0)=\xi(p_0)$, so $f$ is invariant under all rational matrices. Conversely (2) works for every GL form with the indicated character. In particular the sector has removed the rational lifting obstruction, not assumed it away.

Unipotent radicals are the same via $x\mapsto(x,1)$, so constant terms and cuspidality correspond. Smoothness and finiteness conditions pass via the scalar character and local sections; for cusps the norm comparison modulo centre is integration over a finite cover of degree $|U|$ of the adjoint quotient. More explicitly the rational adjoint image has index $|U|$ by determinant, and absolute squares of the unitary version of (2) descend through this cover. To unitarize $\xi$, its modulus factors through $\delta$ by (L) and unitarity on $T$; it is trivial on $\delta P(F)$, hence on $F^\times$ by finiteness of $U$. It is therefore $|\delta|^s$. Replace $\xi$ by $\xi|\delta|^{-s}$ and $f$ by $|\det|^s f$ for the norm comparison only. The right representation in (2) is irreducible exactly when the GL representation is, by surjectivity to matrices. GL cuspidal multiplicity one proves the assertion per sector.

## 3. Why local surjectivity repairs the infinity type

First we show that **every algebraic $\omega$ extends algebraically to $P$**. The only point requiring care is simultaneous integrality over the embeddings. Fix a finite Galois extension of $\mathbf Q$ containing $F$ and splitting all conjugates of $T$ and $P$. Enlarge it to contain the required roots of unity. Use the action on the labelled character lattices at the embeddings $\tau:F\to\mathbf C$. Let $w=(w_\tau)$ be the integral infinity weight of $\omega$ on the connected archimedean group, in monomial notation.

**Balance.** For every conjugate $c$ of complex conjugation in this Galois group,
$$
                    w+cw=W \tag{3}
$$
with the same invariant vector $W$. To see this, pull back along a surjection from an induced torus onto $T$ (choose permutation generators of the cocharacter lattice). On each number-field factor the monomial has finite image on units by compactness of the finite units and finiteness of archimedean components. Applying every field conjugation and Dirichlet's unit theorem shows that each symmetrization is constant on the embeddings of that factor, necessarily twice the mean. Pullback on character lattices is injective and equivariant, proving (3).

A weight on $P$ over $w$ is precisely an integral vector $k=(k_\tau)$ on the scalar factor such that
$$
               k_\tau\equiv r_\tau:=u^*w_\tau\pmod n .
$$
Here the characters of $\mu_n$ are identified canonically with $\mathbf Z/n$. We need $k+ck$ constant, independently of $c$. By (3), $r_\tau+r_{c\tau}$ has a single common residue. Let $N$ be the normal subgroup generated by all products $cc'$ of conjugations. Then $w$ is fixed by $N$ and $r$ is constant on its embedding orbits. On these orbits all conjugations act by the same central involution. By transitivity they either pair the orbits or fix them all. In the paired case choose any lift of the common sum and choose complementary integral representatives on each pair.

**Fixed-orbit case.** This is where half-integral discrepancies might arise. Fix $\tau_0$ and take an odd word $h$ in conjugations stabilizing it: compose one conjugation with an element of $N$ taking its image back. Then $hw=W-w$. We need the following cyclic consequence of (L):

> For every element $h$ stabilizing $\tau_0$, the class of $u$ in $X_*(T_{\tau_0})/n$ has an $h$-fixed integral lift.

Indeed choose a good unramified place of $F$ with Frobenius conjugate to $h$ by Chebotarev for the chosen extension over $\tau_0 F$. Lift a uniformizer through $\delta$ by (L). Its valuation over the unramified splitting field gives an invariant cocharacter $y$ of $P$ with $\delta_*y=1$. Then $j-ny$ belongs to $X_*(T)$, and on $\mu_n$ it equals $u$. Transport by conjugacy. This argument uses only one cyclic test at a time; it never produces a common invariant cocharacter.

Bring $w_\tau$ to the fibre at $\tau_0$ by some Galois element $g$ with $g\tau=\tau_0$. The difference $gw-w$ is negated by $h$, since $g^{-1}hg$ is again an odd word and $W$ is invariant. Pair its $\tau_0$ component with the fixed integral lift above. The pairing is an integer equal to its negative, hence zero. Reducing modulo $n$ shows $r_\tau=r_{\tau_0}$. Thus **all** residues agree, not just their doubles. A constant integral lift works. This proves balance of the required $k$ in both cases.

## 4. From balanced weights to every actual sector

Let $L$ be the resulting monomial on $P_\infty^0$. It agrees with $\omega$ on $T_\infty^0$ and $Lj$ has finite image on totally positive global units by balance and Kronecker's theorem. At real places the kernel of $\delta$ on the identity components is connected: the target is contractible and a positive section is given by $j$ of the positive $n$th root. At complex places the exact sequence of split tori has connected kernel. Thus $T_\infty\cap P_\infty^0=T_\infty^0$.

Choose a compact open finite level $C_0$ in $P$ killing $\omega$ on its intersection with $T$. The totally positive $F$-units $e$ for which $j(e)_f\in C_0$ and $L(j(e)_\infty)=1$ form a finite-index subgroup $E_0$. By [Chevalley, Théorème 1](https://doi.org/10.2969/jmsj/00310036), shrink to $C_1\subset C_0$ with $\delta C_1$ contained in finite units and every global unit in $\delta C_1$ belonging to $E_0^n$. On
$$
                 P(F)\ T(\mathbf A_F)\ P_\infty^0\ C_1
$$
prescribe respectively $1,\omega,L,1$. In a relation $a t x v=1$, $\delta a$ is a global unit $e^n$ as above. Absorb $a/j(e)$ into $t$. Then $t_f=(j(e)_f v)^{-1}$ contributes one and $t_\infty=(j(e)_\infty x)^{-1}$ contributes $L(x)^{-1}$. This proves consistency. Extend by divisibility of $\mathbf C^\times$; continuity holds on an open subgroup. This gives an algebraic $\xi_0$ extending $\omega$.

To reach a specified $\alpha$, the ratio to $\xi_0$ on (1) is a character of $U$, hence a finite character of $F^\times$ trivial on $\delta P(F)$. Extend it to a character $r$ of $J_F$ trivial on the connected archimedean subgroup and a small finite unit level. Indeed choose that level by Chevalley to kill the restriction on global units, then extend from the product with $F^\times$ by divisibility. The extension has finite image: the initial image is finite and the remaining quotient is a finite narrow ray class group. Then $\xi_0(r\circ\delta)$ is the desired automorphic $\xi$. The idèle character $r$ need not itself be automorphic, nor need its order equal the order of the original character.

Two such extensions of the **same sector** differ by $\gamma\circ\delta$ for a Hecke character $\gamma$ of $F$: factor through the open surjection to $J_F$ and use (1) on every rational determinant. It is algebraic because a character pulling back to an algebraic one along a surjection of tori with connected kernel has integral weight: the dual lattice inclusion is saturated. This is precisely the ambiguity that GL twisting absorbs.

## 5. Arithmetic lifts: use Tate only on a finite error

Write $E=\widehat P$, $D=\widehat T$, $a=\widehat\delta:\mathbf G_m\to E$, $b=\widehat j:E\to\mathbf G_m$. Thus $ba=[n]$, and $E/a(\mathbf G_m)=D$. Dualizing the two scalar operations of §2 gives
$$
 \widehat H=\{(M,e)\in\mathrm{GL}_n\times E:\det M\,b(e)=1\}
            /\{(z^{-1}I,a(z))\}. \tag{4}
$$
The matrix action is split. The projection to $D$ has kernel $\mathrm{SL}_n$. The dual centre $Z=Z(\widehat H)$ identifies with $\ker b\subset E$ by $e\mapsto[1,e]$: any scalar matrix can be removed uniquely. No connectedness of this kernel is used.

**Invariant lifts.** For any subgroup of the splitting action, an invariant point of $D$ lifts to an invariant point of $E$. Indeed for one element $h$ the cocharacter $y$ in §3 splits $\delta$ equivariantly for $\langle h\rangle$, so gives such a lift. Every lift then works for $h$ because the scalar kernel is fixed pointwise. Test each element separately. One may further arrange $b(e)=1$ by multiplying by $a$ of an $n$th root. This works globally and locally. Consequently conjugators fixing a chosen projection cocycle can be corrected by invariant central elements to matrix conjugators. Also $H^1(\mathbf G_m)\to H^1(E)$ is injective for these Galois actions. Here and below cohomology of dual groups uses the coefficient action stated in §1, not Hilbert 90 on the coefficient field.

**Lifting a geometric projection.** Given a geometric $D$-class over $\omega$, choose any algebraic extension from §4 and any geometric $E$-avatar of it by the [torus exact sequence](TORUS-FULL-CLOSURE.md#1-statement). The remaining $D$-class is locally trivial everywhere. It is inflated from the finite splitting group: over the splitting field its restriction is a homomorphism trivial at all decomposition groups, hence trivial by Chebotarev. It has a torsion cocycle representative, since cohomology in positive degrees for a finite group is killed by its order and multiplication by that order is onto on the torus. Lift its finitely many values to torsion in $E$. The defect is a continuous scalar 2-cocycle with finite values, and the scalar action is **trivial**.

By Tate's $H^2(G_F,\mathbf Q/\mathbf Z)=0$ (see [Patrikis, introduction and Corollary 3.12](https://arxiv.org/pdf/1604.05821#page=3)), after inflation to $G_F$ this defect is a coboundary in the discrete scalar torsion group. The correcting cochain has finite image by compactness. The corrected lift is thus a finite-image cocycle, geometric and ramified at only finitely many places. Multiplying into the original avatar gives the required geometric lift $e$. We did **not** apply an unrestricted geometric lifting theorem to the original parameter.

**Matrix extraction.** Conjugate to align the projection in (4) with that of $e$. At each argument there is then a unique representative with second coordinate the prescribed $e(g)$. As these coordinates already obey the cocycle law, the first coordinate is a genuine representation $\rho$ with determinant $b(e)^{-1}$. Conversely such a pair gives the parameter. The extraction is algebraic on the fibre product with $E$: the scalar correction is the inverse of $a$ on its image. Restricting to a common splitting field and using tensor operations, subquotients and finite descent of de Rhamness proves geometricity in both directions. For fixed $e$ the ambiguity in $\rho$ is precisely matrix conjugacy by the invariant-lift argument. Changing the lift, after alignment, changes the pair by
$$
           (\rho,e)\longmapsto(\rho\otimes\gamma_\ell^{-1},\,e\,a(\gamma_\ell))
           \tag{5}
$$
for a geometric scalar character, hence the avatar of an algebraic Hecke character $\gamma$. Geometricity follows also by recovering this character algebraically from the ratio of the two aligned lifts. In particular irreducibility is independent of all choices.

For a dual group $M$ here write $\mathrm{Sha}(M)$ for the everywhere locally trivial kernel in continuous $H^1$. There is a canonical isomorphism
$$
                         \mathrm{Sha}(Z)\simeq\mathrm{Sha}(E). \tag{6}
$$
Indeed $b$ is surjective on invariant points, by $ba=[n]$. Thus $H^1(Z)\to H^1(E)$ is injective locally and globally. Every locally trivial $E$-class has trivial $b$-image by Chebotarev for scalar characters, and its unique preimage is locally trivial. Such classes are geometric by the finite splitting argument. No connectedness shortcut in (6) is necessary.

## 6. Pair the sectors and keep the local data

From $(\rho,e)$ take the GL cusp $\pi$ and the torus character $\xi$ via the pinned classical GL and torus inputs. The determinant rule is exactly $\omega_\pi=(\xi j)^{-1}$. Use (2) with sector $\alpha=\xi|_\mathcal D$. Transformation (5) changes $\pi$ by $\gamma^{-1}\circ\det$ and $\xi$ by $\gamma\circ\delta$, so changes neither sector nor right representation. This uses ordinary GL twisting compatibility, or matching at good places and cuspidal uniqueness. The kernel (6) has no effect on $\xi$ or $\pi$.

Conversely, given the sector and the right representation, choose $\xi$ by §4, recover the GL cusp by §2, and attach its irreducible $\rho$. Choose an avatar of $\xi$; the determinant identity follows by rank-one comparison, with no locally trivial scalar ambiguity. Then apply (4). Two choices of avatar differ by (6), hence exactly by an allowed central twist. Two extensions of the sector differ as in (5). The two constructions are inverse. In fact the central action before quotienting is free: if an invisible central twist preserves the global parameter, its image in $H^1(E)$ must be $a(\gamma_\ell)$ by (5). Local injectivity in §5 forces $\gamma_\ell$ locally trivial, hence trivial, and (6) finishes.

**Local rule.** For the chosen local extension, write the right representation on $J(F_v)$ as $\pi_v(M)\xi_v(p)$. The local parameter is the pair of the GL and torus parameters in (4). A second local extension differs by a character through $\delta$ by (L); local class field theory, torus functoriality and GL twist compatibility cancel it by (5). This is a transported local correspondence on the specified locus. At finite places the matrix factor retains the full Frobenius-semisimple WD datum including monodromy, also at $\ell$ using the torus avatar comparison. At infinity one uses the algebraic weights and real involution comparison of the two inputs. This rule does not recover raw local Galois representations from WD.

**Integrality in both directions.** On maximal tori the passage to $J$ is quotient of the character lattice by the primitive relation $(-\mathbf1,\delta)$. Only weights trivial on $(sI,j(s))$ descend to $H$. If the $P$-weight is already integral, a correction along the relation making the pair integral has integral coefficient since $\delta$ is primitive. Hence GL integrality is equivalent to integrality downstairs. The positive roots have the GL half-sum in the matrix coordinates, so the same argument works after subtracting that half-sum. In C-normalization adjoin a coordinate $d$, replace the determinant equation by $\det M\,b(e)=d^{n(n-1)/2}$ and put $d=\varepsilon$. This is the [Buzzard–Gee construction, Proposition 5.3.3](https://arxiv.org/pdf/1009.0785#page=32), by multiplying $M$ by $z^{n-1}$ and setting $d=z^2$. The central correction and sectors are unchanged.

## 7. Tests and boundaries

* For $T=1$ we recover the adjoint problem: $P=\mathbf G_m$ in the determinant coordinate, $j=[n]$, $\mathcal D=1$. An auxiliary Hecke character can be removed by (5).
* For the [abelian norm family](ABELIAN-NORM-POWER-DEFECT.md) one has $P=\{(a,t):N(t)=a^m\}$ by $[s,t_0]\mapsto(s^n,s t_0)$. In this case (L) is automatic. The explicit signs in that draft are one way of naming the left sectors, not intrinsic choices of their origin. The [mixed-parity example](ABELIAN-NORM-CENTRAL-CHARACTERS.md#3-when-can-the-hecke-extension-be-algebraic) obstructs extension to the larger induced torus, not to $P$.
* In general we have not computed the number of sectors stabilizing a given cusp by local self-twists, only identified each copy and its multiplicity rule. This argument requires (L), a split adjoint group and a torus centre. For noncuspidal constituents and the residual multiplicity test see the [spectrum companion](TYPE-A-DETERMINANT-SPECTRUM.md). Neither argument establishes arbitrary inner forms, disconnected centres or a full-case Lean result.

**Questions for independent review.** Check the odd-word argument in §3 for totally imaginary fields without CM subfields; the passage from a balanced monomial to the prescribed finite character in §4; the trivial scalar action in Tate's theorem; and the comparison of the intrinsic left action with the explicit norm-family formula. Check all-place compatibility under the exact pinned GL conventions separately.
