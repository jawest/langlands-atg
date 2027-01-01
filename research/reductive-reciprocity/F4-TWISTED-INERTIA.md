# Twisted inertia at a shifted full point of type $D_5$

## Result and scope

For the principal $F_4$ shift, the infinitesimal part of the classical comparison admits a finite list of **scalar integrals**. On the smooth unrestricted solution germ, $25[K_v:\mathbf Q_2]$ independent readings at each $v\mid2$ suffice and are optimal among linear tests for arbitrary local directions. Only the vector label is needed at this step. On the actual bottom module the number can be smaller. A second criterion at the original end uses the differential of the shear projection.

The scalar word comparison gives the integrands. Its assertion of scalar action does **not** give the required zeros. We give a conditional construction on the solution germ itself showing how even the derived zero-shear dimensions can miss the defect, and a rank-two Galois calculation distinguishing local characters from translated columns. Neither example realizes a defective automorphic complex. No unconditional failure of the arithmetic comparison is claimed.

The starting point is [Classical specialization, §§3–4](https://github.com/jawest/langlands-atg/blob/bfa9be33fdd244aa33112cfcbc11d32e9b8d896d/research/reductive-reciprocity/F4-CLASSICAL-SPECIALIZATION.md). References A and P below are to the pinned December manuscripts XXVI.A and XXVI. All results imported from them are conditional inputs. The finite conormal reduction and shear alternatives below are deductions.

## 1. What has to be tested

Work on the **classical** side of the one-position diagram. Use [A, 116.1–2](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L79485-L79616) with the shifted end satisfying its hypotheses, including the embedding and slot conditions. Keep the local regularity and boundedness hypotheses of [A, local period proposition](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L73215-L73305), the independent variations of [A, 69.2](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L53920-L53947), and the full-point support equations scheme-theoretically. For the rank application retain the other hypotheses of [A, 116.3](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L79618-L79734), including the degree bound, coherence, corner and graph comparison 116.2(3). We do not derive those inputs from the shift.

Assume 116.2(1) and the **field** part of [A, end Artin corollary](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L95535-L95603). Take the positive bottom multiplicity case. Use the support, Baire and duality argument [A, lines 79635–79690](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L79635-L79690) through concentration only. Write $Y$ for the smooth solution, $Y^a$ for the smooth semistable branch, $M$ for bottom classical homology. Its only associated prime at the end is the branch prime. Choose a nearby full-image point $x$ on this branch in the same germ where the branch restriction of $M$ is locally free of positive rank. This uses generic freeness on the smooth branch and the full-point avoidance argument there. The original shifted point need not itself be full. Work over a finite coefficient field $E/\mathbf Q_2$ at $x$.

Write $A_x$ for the completed smooth scalar local ring, $\mathfrak m$ for its maximal ideal and $I$ for the ideal of $Y^a$. Define
$$
 B=A_x/\mathrm{Ann}(M/\mathfrak m^2M),\qquad
 W=T_B\subset T_xY,\qquad
 U=\mathrm{im}(W\to N),\quad N=T_xY/T_xY^a.
$$
Here and below $M$ also denotes the stalk. Indeed $B$ acts faithfully on bottom derived specialization, since the kernel contains $\mathfrak m^2$ and sends $M$ into $\mathfrak m^2M$. The inclusion in $Y$ uses full-image scheme support. Freeness modulo $I$ gives $T_xY^a\subset W$ by passing to the quotient modulo $I+\mathfrak m^2$.

**Target.** Exactly $U=0$ is needed to kill $I$ on $M$ here. One direction is clear. In the other, $B$ has square-zero radical, so vanishing of the differential of $I$ on $W$ kills $I$ in $B$. Lifting a basis modulo $I$ gives a presentation with kernel $L\subset IA_x^r$ and
$$
 IA_x^r\subset L+\mathfrak m^2 A_x^r.
$$
Smoothness gives $I\cap\mathfrak m^2=\mathfrak m I$ by adapted parameters. Nakayama gives $L=IA_x^r$. Vanishing spreads back by the single-associated-prime argument of [A, 116.3](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L79690-L79733). This use of the square-zero lemma needs no assumption that passing to arbitrary dual-number quotients preserves faithful homology.

### Local description

Let $f_v=[K_v:\mathbf Q_2]$, $d=[K:\mathbf Q]$. Fix the abelian data and use the derived Lie algebra $\mathfrak h$ of type $D_5$. With $R_v$ the local parameter, put
$$
 N_v=H^1(K_v,\mathrm{Ad}R_v)/H^1_g(K_v,\mathrm{Ad}R_v),
 \qquad H^1_g=\ker\big(H^1\to H^1(K_v,B_{\rm dR}\otimes_{\mathbf Q_2}\mathrm{Ad}R_v)\big).
$$
The subscript $g$ denotes the de Rham local condition. A framed tangent is a cocycle. Changing frame adds a coboundary. Over the period ring a first-order extension of a de Rham representation is split exactly when its class becomes zero, by lifting an invariant period basis. For the group criterion one can use a faithful linear realization and project its endomorphisms equivariantly onto the Lie algebra in characteristic zero. Thus by the Artin assertion in the local period proposition the local quotient is precisely $N_v$. This includes changes of extension class invisible in spectra.

The kernel of simultaneous restriction modulo those conditions is $T_xY^a$ by the defining local conditions. The framed dimensions are $45+45f_v$ and $45+20f_v$. The global dimensions with $s$ shear parameters are $s+45d/2$ and $s-5d/2$. Consequently
$$
 N\xrightarrow{\ \sim\ }\bigoplus_{v\mid2}N_v,\qquad \dim_E N_v=25f_v.
$$
Indeed the injection has equal dimensions on both sides. This counts neither the framing nor the tangent to the allowed flags twice. A central parity constraint has zero differential on this fixed-central derived deformation problem. Changing the allowed field while retaining this geometry leaves a positive normal space at every coefficient place.

## 2. A basis of twisted scalar tests

Use the vector label $V$ of dimension ten with its prescribed extension to the convenient group. Denote the untwisted global matrices by $P(g)$ and the actual local matrices with the insertion $[\beta,\epsilon^{1/2}]$ by $S(h)$. Thus the local insertion includes the central scalar in this label, held fixed in taking derivatives. Follow [A, lines 95535–95544](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L95535-L95544). Assume the **twisted** base label is semistable over the chosen finite Galois local extension $L'$ with weights in $[-b,b]$, as needed for the algebraic coefficient test. If starting with de Rham labels choose a common semistability field and an adequate bound, and require the arithmetic comparisons there. No independent de Rham assertion for an isolated half-power is used.

On $I_*=I_{L'}$ take $D$ to be the $\mathbf Q_2$-span of $h\mapsto u(h^{-1}v)$ for semistable representations over $L'$ in that interval. Put
$$
 \mathcal J=\{\mu\in\mathbf Z_2[[I_*]]:\ \int f(h^{-1})\,d\mu(h)=0\text{ for all }f\in D\}.
$$
We use [P, §224, additive tests, lifting and detection](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI/paper.tex#L170397-L170502). Explicitly, annihilation by $\mathcal J$ for all inverse matrix coefficients of a continuous representation implies semistability in the interval. To see the duality step, choose a stable additive lattice and reduce modulo $2^j$. A function outside the reduction of the integral-valued part of $D$ has nonzero class in the quotient. A character nonzero on that class extends from its cyclic subgroup by divisibility of $\mathbf Q_2/\mathbf Z_2$. Its values lie in the $2^j$-torsion and it defines a measure by evaluation on inverse coset indicators. The integral lifting lemma lifts this annihilator to $\mathcal J$. This contradicts vanishing. Now apply fixed-field detection for all $j$. Finite extension coefficients and underlying additive coordinates of a dual-number representation are allowed.

Choose 100 global words $g$ with $P_x(g)$ a basis of $\mathrm{End}_E(V)$, possible by absolute irreducibility at full image and the matrix algebra theorem. These are characteristic-zero bases. For a tangent $\xi$, use its dual-number lift with variable $\delta$ and define
$$
 \lambda_{v,g,\mu}(\xi)=[\delta]\int_{I_*}
       \mathrm{tr}\big(P_\xi(g)S_\xi(h)\big)\,d\mu(h).
$$
The inverse in the pairing has already canceled the inverse in the coefficient function. This convention matters for comparing a concrete arithmetic column.

**Theorem.** These forms descend to $N_v$ and span $N_v^\vee$. In particular one can select $25f_v$ individual pairs $(g,\mu)$ at each place. The corresponding integrated scalar operators on the faithful bottom specialization vanish if and only if $IM=0$ at $x$, provided the scalar readings are the indicated traces.

**Proof.** Integration kills $S_x$ entrywise. Thus the constant term and the term from differentiating the global translator vanish. What remains is
$$
 \mathrm{tr}\left(P_x(g)\int\dot S_\xi(h)\,d\mu(h)\right).
$$
An infinitesimal change of frame contributes zero. For a de Rham derived tangent the twisted extension class is also split over the period ring, since the central multiplier cancels in endomorphisms. Over $L'$ the semistable base and de Rham lift give a semistable lift of unchanged weights by [A, lines 73248–73258](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L73248-L73258). This proves descent.

Conversely if all readings vanish, nondegeneracy of matrix trace gives vanishing for every entry of the derivative matrix. Together with the base entries these are all blocks of the underlying extension. Detection gives semistability over $L'$ and hence de Rham descent to $K_v$ (equivalently use restriction and corestriction on the period class). The vector differential embeds $\mathfrak h$ as the skew endomorphisms for the vector form. The projection $X\mapsto(X-X^*)/2$ splits it equivariantly even for similitudes. Hence the original adjoint class vanishes over the period ring. This is why the finite kernel of the spin covering costs no extra test **on tangents**. The argument would not identify the original field parameter from its vector label.

The common kernel on $N_v$ is zero, proving the span and basis claims by finite-dimensional duality. On $B$ each integral has zero constant term and is zero precisely when every tangent evaluates it to zero. Faithfulness identifies zero scalars with zero operators. Apply §1. $\square$

If $U$ is known independently, a basis of restrictions needs only $\dim U$ rows across all places. Fewer linear forms cannot separate every direction in that space. This is a statement about scalar linear measurements, not a lower bound on the number of matrix identities. The choice of measures is existential. Finite support on group elements is neither required nor proved.

### Arithmetic input and a precision control

[A, 127.6](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L95604-L95720) distinguishes compatible scalar actions in (1) from an inertia matrix or translated-column kernel comparison with common frames in (2). [A, 130.1](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L97518-L97548) and its [bottom Tor argument](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L97620-L97653) give the former under their operator and probe assumptions. The [dyadic conclusion](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L97707-L97765) retains an additional comparison. A sufficient replacement **for the infinitesimal use only** is to show that the selected measures kill the corresponding translated twisted trace actions on bottom rational sign homology. Equivalently, with compatible integral actions, one can clear a fixed denominator for each row and verify zero to unbounded precision on a lattice spanning that space. This asks for no identification of the entire column kernel. The field tests remain separate.

There is a calibrated finite-precision variant. Choose a normal lattice $\Lambda$ over $\mathcal O_E$, clear row denominators and let $a$ be the largest elementary-divisor exponent of the resulting square basis matrix $C$ in uniformizer $\pi$. If
$$
 C(U\cap\Lambda)\subseteq\pi^{a+1}\mathcal O_E^{25d},
$$
then $U=0$. Indeed Smith form forces $U\cap\Lambda\subset\pi\Lambda$, impossible for a nonzero subspace by scaling a vector to be primitive. If an arithmetic lattice of projected directions contains $\pi^c(U\cap\Lambda)$, depth $a+c+1$ on that lattice suffices. Both the index bound and the row calibration matter. For $C=(\pi^a)$ and tested lattice $\pi^c\mathcal O_E$ the full line passes at depth $a+c$. This falsifies any inference from a fixed depth without a saturation estimate. No such estimate is inferred from rational scalar action.

## 3. A shear alternative at the original end

Here is a way to try to dispense with the arithmetic rows, and a sharp warning about its range. Work at the end in formal coordinates over $E$. Let $p:Y\to\widehat{\mathbf A}^s$ be shear projection and put $n=s-\ell$, $\ell=5d/2$. For this paragraph **add** scheme support on $Y$ for $M$ at the end itself and assume $dp|_{T Y^a}$ injective there. The latter follows, for example, if $M/IM$ is free of positive rank there and the zero-shear bottom is killed by the maximal ideal of the law variables. Indeed its quotient by $I$ then shows that shear cuts out the reduced point on $Y^a$. These endpoint assumptions must be checked separately from nearby generic freeness.

**Minimal rank case.** If $\mathrm{rank}dp=n$ and the zero-shear bottom is scalar of dimension equal to the generic rank of $M/IM$ on the branch, $IM=0$ follows without an infinitesimal period comparison.

*Proof.* Choose $n$ shear combinations $y$ restricting to parameters of $Y^a$. Complete them on $Y$ by normal parameters $z$ vanishing on $Y^a$. Modulo $y$ all remaining shear functions belong to $(z)^2$ by the rank assumption. With $Q=M/yM$, scalar zero-shear bottom gives $(z)Q\subseteq(z)^2Q$, hence $(z)Q=0$. Thus $M$ is generated over $E[[y]]$ by lifts of a basis of $Q$, by successive approximation in the complete module (also $I$ acts nilpotently by support). If $r=\dim Q$, the composite
$$
 E[[y]]^r\longrightarrow M\longrightarrow M/IM
$$
is surjective and an isomorphism modulo $(y)$. To conclude it is an isomorphism we require that $M/IM$ be free of rank $r$ at the end, **or** have generic rank $r$ over $E[[y]]$, since a rank-zero kernel in a free module is zero. With this extra rank condition the claim follows. $\square$

The rank qualification is essential to this proof. Over $E[[y,z]]$ take $M=E[[y]]^2$ with $z$ acting by $yE_{12}$ and shear $y$. This is Cohen–Macaulay with scalar bottom of dimension two, but $M/zM$ has generic rank one. Concentration alone cannot supply that qualification. One useful special case is bottom dimension one with positive branch rank.

**Larger rank case.** If $\mathrm{rank}dp>n$, there is a formal doubled branch on the very same $Y$ passing the scalar and zero-shear tests, even with free branch restriction.

*Proof.* In addition to $y$ choose a shear combination $w$ independent modulo $dy$ on $Y$. Subtract its value as a function of $y$ on $Y^a$ to obtain $z_1$. Complete it to parameters $z_1,\ldots,z_{25d}$ of the branch ideal. Take
$$
 M_*=\big(E[[y,z_1]]/(z_1^2)\big)^{m'}
$$
by setting all further $z_i=0$. It is perfect over the smooth scalar chart by regular immersion and a regular sequence, Cohen–Macaulay with only the branch prime, free upon restriction to the branch. Pull back all genuine laws and word actions from $Y$. Thus every identity already valid on $Y$ holds on the doubling, with the prescribed fixed central data. Every field fiber in support sees the original branch. On $M_*$ the shear list is Koszul-equivalent to $(y,z_1,0,\ldots,0)$ by subtracting functions vanishing at zero and multiples of the first parameters. After killing regular $y$, multiplication by $z_1$ has kernel and cokernel each a copy of $E$ per summand. The remaining $\ell-1$ zero entries give the exterior factor. Thus derived zero shear has dimension polynomial
$$
 m'(1+T)^\ell
$$
up to the bottom shift, with all laws acting by their point values in homology. The normal line persists at nearby full points in the coordinate neighborhood and fails at least one row of §2. For this last analytic assertion use convergent adapted coordinates, available by the smooth inverse function theorem. $\square$

This construction tests the scalar content of 116.2(1), including the zero-shear multiplicities used in 116.3. It does not construct a patched tower, integral comparison, or graph spectral sequence. In particular it does not claim compatibility with a separately supplied module identification that would already annihilate the period ideal. The relevant differential to compute on a concrete diagram is the image of $T Y$ in shear space modulo $dp(TY^a)$. The displayed dimensions alone give no positive lower bound on that image when the law-coordinate space is sufficiently large. At a nearby full point even without this shear hypothesis, every normal vector on $Y$ already defines genuine scalar word and slot laws over dual numbers. What is unknown is whether such a vector lies in $W$.

## 4. A low-rank falsification test

Take a finite dyadic field $k$ containing $\mu_8$, with cyclotomic character $\epsilon$ of weight $-1$. In $E[\delta]/\delta^2$ use
$$
 P_\delta(h)=(1+\delta c(h)E_{12})
     \mathrm{diag}(\epsilon^{-1}(h),\epsilon(h)),
 \qquad 0\ne[c]\in H^1(k,E(-2)).
$$
By local Euler characteristic and Tate duality the dimension is $[k:\mathbf Q_2]$ since both $H^0(k,E(-2))$ and $H^0(k,E(3))$ vanish. The cocycle rule is $c(hh')=c(h)+\epsilon(h)^{-2}c(h')$, exactly matrix multiplication. Determinant one, all local characteristic polynomials, all local word traces and the graded characters are unchanged. One can scale $c$ into any prescribed integral depth by compactness. Use the fixed central twist $\eta=\epsilon$ for this example, giving diagonal $(1,\epsilon^2)$.

The upper extension of $E(2)$ by $E$ inside the underlying twisted representation (first coordinate in the $\delta$ layer and second in the constant layer) cannot be de Rham. If it were, it would be semistable by potential semistability and trivial finite inertia on both graded pieces. The two Frobenius slopes $0,-2$ exclude monodromy by the unit slope difference required by $N\varphi=p\varphi N$. The return Frobenius has distinct eigenvalues $1,2^{-2f}$ for residue degree $f$, giving a canonical Frobenius splitting. Strictness gives $\mathrm{Fil}^0=\mathrm{Fil}^{-1}$ equal to the subline and $\mathrm{Fil}^{-2}$ the whole space. Thus the splitting respects the filtration, contradicting nontriviality by full faithfulness of semistable periods. Restriction to any finite extension preserves the nonzero class by corestriction. This failure survives arbitrarily large local degrees.

To supply full translators take the free profinite product of $\Gamma_k$ with a principal congruence subgroup of $\mathrm{SL}_2(\mathbf Z_2)$ of depth $m\ge3$, acting constantly on the second factor. The image at $\delta=0$ is Zariski dense by the two root subgroups. The laws are genuine matrix laws on this group. For $g=1+2^m E_{21}$,
$$
 [\delta]\mathrm{tr}(P(g)\eta(h)P_\delta(h))
       =2^m\epsilon(h)^2 c(h).
$$
In particular the translated scalar acts exactly as prescribed by the law on the free rank-one dual-number module. It need not satisfy the inertia annihilator. Indeed if this derivative were annihilated by all the measures for the base interval, detection applied to the triangular extension would contradict the preceding paragraph.

A reproducible check of the word calculation uses only integer arithmetic. Represent $\delta$ by the upper-right entry of a two-by-two scalar block, or run the following polynomial identity check with pairs for scalar coefficients.

~~~python
from itertools import product
def mul(a,b):
    return (a[0]*b[0], a[0]*b[1]+a[1]*b[0])
def add(a,b):
    return (a[0]+b[0], a[1]+b[1])
for e,c,m in product([1,9,17], [-3,0,5], [3,6]):
    # Twisted triangular matrix with diagonal 1,e^2
    a,b,d = (1,0),(0,c*e**2),(e**2,0)
    assert mul(a,d) == (e**2,0)
    assert add(a,d)[1] == 0
    assert add(add(a,d),mul((2**m,0),b))[1] == 2**m*c*e**2
~~~

This is a local model with an abstract dense translator group. It is not a number-field realization, and its twist illustrates a fixed geometric scalar, without identifying it with the arithmetic half-power. At the actual full point the normal-space proof applies with the specified insertion. Neither parity nor residual triviality converts equality with a possibly nonconstant scalar into annihilation of that scalar.

## 5. First outstanding comparison

On a chosen shifted diagram first secure the field comparisons, scheme support and concentration of §1. For the remaining infinitesimal step, the concrete request at a free full point is to prove vanishing on the actual bottom sign lattice after rationalization for a conormal basis of translated, twisted vector integrals. One can instead certify the calibrated saturation bound of §2 or verify all endpoint assumptions of the minimal shear criterion. The scalar law identities by themselves do not certify any of these. The larger-rank construction explains precisely why checking only special-fiber laws and dimensions can fail. No field in the permitted family is shown here to satisfy the extra shear or integral condition. The unrestricted rank application remains conditional on these comparisons and the independent graph and patch inputs.

