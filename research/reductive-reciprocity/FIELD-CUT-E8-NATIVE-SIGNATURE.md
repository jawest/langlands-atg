# Native elliptic planes in split $E_8$ across signatures

## What the base field has to supply

The [native elliptic plane][P] and its [source audit][A] use an imaginary quadratic base. The base need not be imaginary quadratic, CM, or even totally imaginary. Three different requirements have different answers.

* **A native geometric plane.** Every number field $F$ of degree $>1$ works if finite ramification is allowed. One degree-one multiplicative place and good reduction at all the other places above the same rational prime suffice to rule out descent, even after finite extension, from **any** number field not containing $F$.
* **An auxiliary circle with no finite ramification, including its inversion quotient.** For a primitive mixed or totally imaginary field of degree $>2$ the exact test in this construction is that $FJ/F$ be unramified at finite places for some imaginary quadratic $J/\mathbf Q$. This is a finite test and forces even degree. For totally real fields the corresponding test is existence of a finite-unramified CM quadratic extension. Section 2 gives the general version.
* **No other finite bad place at all.** Section 3 gives infinitely many pairwise nonisomorphic primitive totally imaginary sextics, and one example of each other sextic signature, with the same prime prescription. The rational prime 37 splits completely. The entire adjoint Weil–Deligne conductor is $\mathfrak p^{168}$ for **one** of the six primes above 37. Its exponent is minimal for this prescribed nonzero principal-plane monodromy. The component extension is unramified at every finite place. The construction includes coefficient primes 2, 7 and 37.

The arithmetic and Lie calculations do not assume an automorphic correspondence. Section 5 separates the additional hypotheses for a non-Weil position and for a discrete pinned multiplicity. These are examples with proper connected image of dimension four. No assertion about arbitrary split $E_8$ sources is intended.

## 1. One distinguished place prevents potential descent

Fix an embedding $F\subset\overline{\mathbf Q}$. Suppose an elliptic curve $B/F$ has multiplicative reduction at $\mathfrak p\mid p$ with $F_{\mathfrak p}=\mathbf Q_p$, and good reduction at every other place over $p$. There is no need for $p$ to split completely. For existence in any $F$ take a completely split $p>3$ by Chebotarev, prescribe valuation one at $\mathfrak p$ and local units with $1+432t$ a unit at every other prime over $p$, using weak approximation for $t$. Use
$$
                   B_t:\quad y^2+xy=x^3+t,\qquad
                  c_4=1,\quad \Delta=-t(1+432t).
$$
This argument alone does not control the other primes. The stronger construction below does.

Use the projective Tate representation and any commuting circle with finite Weil inertia and zero Deligne differential as in §4. The adjoint nilpotent ranks are 168 at $\mathfrak p$ and zero elsewhere over $p$. For the plane alone the corresponding ranks on $\mathfrak{pgl}_2$ are two and zero. These ranks persist after any finite extension. Indeed the Tate uniformization after at most an unramified quadratic extension has a parameter of positive valuation. For coefficient prime $\ell\ne p$ this gives nonzero tame logarithm, and for $\ell=p$ the semistable Kummer class lies outside the crystalline unit subspace by its valuation, as in [Brinon–Conrad, Lemma 8.3.9][BC]. Good reduction gives zero also at $\ell=p$ by crystalline comparison. The projective map does not kill the traceless nilpotent. At coefficient places this is a statement about period operators.

**Claim.** Let $K$ be any number field in the same algebraic closure not containing $F$. Even on any finite extension $N/KF$, the cofinite adjoint traces cannot agree with the restriction of a continuous $\ell$-adic representation of $\Gamma_K$. The same holds for the rank-three adjoint of the plane.

Choose a place $w$ of $\overline{\mathbf Q}$ above $\mathfrak p$. The decomposition group $D_w$ over $\mathbf Q$ lies in $\Gamma_F$ since $F_{\mathfrak p}=\mathbf Q_p$. Take $g\in\Gamma_K\setminus\Gamma_F$. If $gw$ lay over the same prime of $F$, transitivity over that prime would give $g\in\Gamma_F D_w=\Gamma_F$. Therefore $gw$ lies over a good prime. Trace equality on $N$ gives equality of continuous trace functions by Chebotarev. Restrict further to a finite normal extension of $K$ containing $N$. The descending trace there is invariant under $g$. Our representation and its conjugate are semisimple by reductivity of the closure, retained under finite-index restriction. Brauer–Nesbitt identifies them, contrary to the ranks at $w$ and $gw$. The proof uses the degree-one hypothesis at the distinguished place, not a presumed automorphism of $F$. In particular a primitive $S_6$ example can have trivial field automorphism group.

More generally, if the set of prolongations of the chosen rank pattern has stabilizer exactly $\Gamma_F$ in $\Gamma_{\mathbf Q}$, the same argument works. For the set of prolongations of a unique distinguished prime, that set is $\Gamma_F w$. The degree-one condition gives the stabilizer assertion immediately. Mere inequality at two arbitrary primes does not establish it.

## 2. Exact field test for the auxiliary direction

Here is the scope of the criterion. Take a quadratic extension $L/F$, involution $\sigma$, and an algebraic unitary Hecke character of $L$ of weight zero with nonzero angular weights, inverted by $\sigma$ and trivial on the idèles of $F$. We want nonzero weights at every label and trivial finite inertia in the resulting circle-normalizer representation over $F$. We may multiply infinity weights by a common positive integer. This is the split inversion normalizer used in [P], with a faithful circle and an involutive lift. It excludes arbitrary higher-dimensional tori and finite substitutes for the circle.

Let $\mathbf Q^{\rm CM}$ denote the compositum of CM fields, including their totally real subfields. Put $H=L\cap\mathbf Q^{\rm CM}$. It is stable under $\sigma$. The exact conditions are
$$
        L/F\ \text{unramified at finite places},\qquad
        H\ \text{CM},\qquad \sigma|_H\ne 1.                         \tag{1}
$$

**Necessity.** The quotient detects every ramified place of $L/F$. For the infinity type, pass by norm to a finite Galois closure $M/\mathbf Q$ containing $L$. On finite-index units the algebraic monomial with exponents $m(\tau)$ is one. Apply every automorphism of $M$ before taking absolute logarithms. Dirichlet's unit theorem gives $m(\tau)+m(c'\tau)=0$ for every complex conjugation $c'$, with the constant zero by weight zero. Thus products of complex conjugations preserve the exponent function. The subgroup they generate is normal, so the invariance also holds on the right. Its fixed field is totally real or CM, since all conjugations there coincide and are central. Conversely every CM subfield of $M$ is fixed by these products, since conjugation on every embedded CM field is intrinsic. The same holds for totally real subfields. Together with right invariance under $\mathrm{Gal}(M/L)$ this gives factorization through the embeddings of $H$. A totally real $H$ would force zero weights. If $\sigma$ acted trivially on $H$, inversion would likewise force zero. Compare [Patrikis, §2.3, Lemma 2.3.4][Pat].

**Sufficiency.** On the embeddings of $H$, its CM involution and $\sigma|_H$ commute and each is nontrivial. Choose signs reversed by both, orbit by orbit. This is consistent even when they coincide, since the group of field automorphisms acts freely on embeddings and both generators are sent to $-1$. Pull these signs to $L$. The corresponding angular monomial on units has finite image by the CM unit theorem, or by applying Kronecker to $u/\bar u$ after the norm to $H$. Take a multiple killing this image. The inverse monomial on principal ideals extends over the finite ideal class group by extracting algebraic roots of unit modulus. The resulting finite-unramified Hecke character $\eta$ gives $\theta=\eta/\eta^\sigma$ with doubled weights, trivial on the base and inverted by $\sigma$. On an outside Weil element its square in the index-two subgroup is killed by $\theta$, since the square represents transfer from the base. Thus the induced character pair admits the interchange of order two. Equivalently one can work with the corresponding algebraic avatars by reciprocity. At finite places over $\ell$, unramifiedness here and below refers to Weil–Deligne inertia.

**Consequences.**

1. If $F$ is primitive of degree $>2$ and not totally real, $F\cap\mathbf Q^{\rm CM}=\mathbf Q$. Indeed a subfield of a CM field is totally real or CM, and a CM field of degree $>2$ has a proper real subfield. Hence $H^\sigma=H\cap F=\mathbf Q$ in (1). It follows that $H=J$ is imaginary quadratic and $L=FJ$. Conversely such an unramified compositum works. This includes primitive totally imaginary fields without any CM subfield.
2. For each rational prime $q$ ramified in $J$, every $v\mid q$ must satisfy
$$
       \chi_{J,q}\big(N_{F_v/\mathbf Q_q}\mathcal O_{F_v}^\times\big)=1
$$
by local reciprocity. This is necessary and sufficient, including at two. At odd ramified $q$ it says precisely that every ramification index $e_v$ is even, by the residue norm raised to $e_v$ and tameness. At two one can test units modulo $2^b\mathcal O_{F_v}$ for the conductor exponent $b\le3$ of the quadratic character. Every such local degree must be even, since a rational unit with character $-1$ has norm its local-degree power. An unramified local base cannot kill a ramified quadratic character by surjectivity of the unit norm. Thus only imaginary quadratic discriminants supported on primes dividing $\mathrm{disc}F$ need testing. In particular odd degree fails this primitive test. Signature alone does not imply (1).
3. If $F$ is totally real then $F\subset H$ and (1) forces $L=H$ CM. Conversely any finite-unramified CM quadratic extension works. Odd degree is impossible by applying the associated quadratic idèle character to $-1$ at all places.
4. If ramification is allowed, choose an imaginary quadratic $J$ not contained in $F$, and $L=FJ$. The construction works for **every** signature. One may take $J=\mathbf Q(\sqrt{-q})$ with $q\equiv3\bmod4$ outside the discriminant and the chosen marker prime, and use the character on $J$ pulled back by norm. Then auxiliary ramification lies over just one rational prime. This does not control the curve's other primes. If the unramified test (1) fails for every quadratic extension, zero auxiliary ramified primes are impossible for this normalizer shape.

For a concrete negative control the primitive totally imaginary quartic $X^4-X+1$ has discriminant 229. It is positive on the real axis, irreducible modulo two and has factor degrees $1,3$ modulo three. Its group is $S_4$ by transitivity, the 3-cycle and nonsquare discriminant. No imaginary quadratic discriminant is supported on 229 alone. Thus even degree and lack of real places do not suffice.

## 3. A primitive sextic family with no auxiliary bad places

By primitive we mean having no intermediate fields strictly between the base field and $\mathbf Q$. Let $J=\mathbf Q(\sqrt{-7})$. For the first row take any integer $n\ge0$ and put
$$
 A=260+4\,855\,214 n,\qquad B=129,\qquad
 f(X)=X^6+(1+432X)^2(AX^2+BX+37).
$$
Let $t$ be a root and $F=\mathbf Q(t)$. Use $B_t$ from §1. The other rows use the same polynomial with the indicated coefficients. The three witness primes in each row give squarefree factor degrees $(6),(1,5),(1,2,3)$ respectively.

|$A$|$B$|signature $(r_1,r_2)$|witness primes|
|---:|---:|---|---|
|$260+4\,855\,214 n$|129|$(0,3)$|2, 13, 103|
|260|1942|$(2,2)$|5, 11, 67|
|$-1553$|129|$(4,1)$|19, 2, 23|
|$-9710168$|129|$(6,0)$|2, 13, 41|

The integer step is $2\cdot49\cdot13\cdot37\cdot103$. The first row has positive quadratic factor since $129^2<4\cdot260\cdot37$, so no real roots. The other signatures follow by exact Sturm counts in §6. The witness primes give transitivity, a 5-cycle and a transposition by cubing the last permutation. Transitivity and the 5-cycle give double transitivity. Conjugating the transposition now gives every transposition, so the group is $S_6$. A point stabilizer is maximal and self-normalizing. Thus $F$ is primitive with no nonidentity automorphism.

**The two prescribed rational primes.** For every row the roots modulo 37 are exactly $0,6,13,14,17,24$. Thus 37 splits completely in $F$, with $\mathfrak p=(37,t)$ of degree one. It also splits in $J$ since $37\bmod7=2$ is a square. At 7 put $g=X^3+2X+4$. The congruences common to every row give
$$
 f\equiv g^2\bmod7,\qquad g\equiv (X-1)(X^2+X+3)\bmod7,\qquad
 (f-g^2)/7\equiv -3X^2-2X+1\bmod(7,g).
$$
The last residue is prime to $g$, whose two factors are distinct and irreducible. Dedekind's index criterion gives index prime to 7. Hence the two primes have $(e,f_v)=(2,1),(2,2)$. Equivalently, over the unramified fields lifting the roots of $g$ the two-root clusters are Eisenstein quadratics after translation. Both indices are even, so $FJ/F$ is unramified at 7 by §2, and everywhere else at finite places since $D_J=-7$. The ramification of the **base** at 7 is essential to this argument.

**The unit identity.** We have
$$
        N_{F/\mathbf Q}t=37,\qquad
        N_{F/\mathbf Q}(1+432t)=432^6 f(-1/432)=1 .
$$
The first factor generates $\mathfrak p$, and the second is a unit. Thus the integral model has good reduction everywhere except $\mathfrak p$, including at 2, 3 and 7. At $\mathfrak p$ it has discriminant valuation one and the node has tangent cone $y(y+x)$, giving split multiplicative reduction. In particular the proof avoids introducing bad dyadic places through a Legendre equation. The elliptic conductor is $\mathfrak p$. The same two norm identities are the reason the bad support remains fixed in the infinite family.

**Infinitely many fields.** For $B=129$ let $D(A)=\mathrm{disc}_X f$. This polynomial has degree seven and is squarefree over $\mathbf Q$, as checked below. The same is true after the linear substitution for $A$. Infinitely many primes divide its integer values by Schur's elementary argument. Indeed translate to a nonzero constant $c$ and evaluate at $cPu$ for a proposed product $P$ of all prime divisors. After division by $c$ the integral polynomial is $1\bmod P$ and unbounded. Outside finitely many primes all roots modulo such a prime are simple. Choose a lift of the parameter modulo its square giving valuation exactly one, and take a nonnegative representative. That prime ramifies in the field since the squared order index cannot remove it. Excluding the discriminants of previously chosen fields at each stage proves the assertion. This argument does not require squarefree values of the entire discriminant.

## 4. The $E_8$ map and the precise conductor

On $J$ use the angular character of type $(z/\bar z)^k$ with $k\ge4$. The field has class number one by the imaginary quadratic Minkowski bound $2\sqrt7/\pi<2$, and units $\{\pm1\}$. The inverse angular monomial on ideals therefore defines the finite-unramified character without a ray correction. It is trivial on rational idèles by rational principality and is inverted by conjugation. Induce the pair to the inversion normalizer over $\mathbf Q$ and restrict to $F$. Over $FJ$ this is the norm pullback. Its finite Weil inertia over $F$ is trivial since the character and the quadratic quotient are both unramified. This remains true at 7 even though $J/\mathbf Q$ ramifies there. For the general construction of §2 take any sufficiently large weight multiple, with signs as prescribed.

For clarity use the $E_8$ lattice $D_8\cup(\tfrac12\mathbf1+D_8)$, with $D_8$ the even-sum integer lattice. The commuting $D_4$ blocks on the first and last four coordinates give the following map.

* Send the projective plane to the principal adjoint $A_1=C$ in the first spin group. Its diagonal on the simply connected source is $2h$, $h=(3,2,1,0)$, and the central minus sign dies since $h$ is integral in the lattice.
* Use the last direction $v=(2,4,8,16)$, primitive because $v/2$ has odd sum. The product of four orthogonal Clifford unit vectors, one from each rotation plane, is an inversion lift of square one in the second spin group.

The labels in block notation are represented by $(h,\pm kv)$. For $k\ge4$ the absolute coordinate values are distinct, and the smallest absolute signed sum in the last block is $2k>6$, larger than any in the first. This checks integral and half-integral roots. The cutoff is sharp for these directions with integer angular exponent. At 1 an integral root vanishes, and at 2 and 3 choose last signed sum $2k$ against first signed sum $-4$ or $-6$, adjusting parity by the zero coordinate. At real places the centered elliptic plane has opposite weight lines interchanged by the real Weil switch. In projective coordinates the switch is the rank-one Weyl element. In the principal group it acts by $-1$ on the first Cartan after the standard choice of torus, since it takes the regular dominant $h$ to $-h$ and the longest $D_4$ element is $-1$. The angular switch inverts the last Cartan. The two switches commute and have order two after projection. This checks compatibility of the explicit real model. A marked comparison there is still an input.

The negative valuation of $j(B_t)$ rules out CM. [Serre's open image theorem][Serre] gives full projective algebraic closure for every coefficient prime. On the index-two subgroup the nonzero character labels give the full circle. The derived connected group supplies the full first projection and has trivial second projection. Thus the connected closure is $C S_v$, and inversion gives precisely one more component. The same calculation works for the curves of §1. Commuting with a regular element of the joint torus forces its centralizer into the coordinate torus. The principal raising vector imposes the first four simple-root equations. They span the primitive first-block $D_4$ lattice, leaving exactly the last torus $T_2$. Adding inversion gives the full centralizer $T_2[2]$, of order 16.

Under the two spin groups the adjoint has the two adjoints and the three paired eight-by-eight modules, by separating the integral and half-integral roots. Each first eight restricts to $[7]+[1]$ by its weights on $h$, with $[r]$ the dimension-$r$ string. The first adjoint is its exterior square, $[11]+2[7]+[3]$. Hence the full adjoint is
$$
                    52[1]+[3]+26[7]+[11].
$$
At the multiplicative place the principal nilpotent has rank $2+26\cdot6+10=168$. Finite Weil inertia is trivial there, so the conductor exponent is exactly 168. Indeed for a Weil–Deligne pair the exponent is
$$
            \dim V-\dim(\ker N)^{I}+\mathrm{Swan}(V).
$$
It is at least $\mathrm{rank}N$ even if finite inertia is allowed. Elsewhere in §3 both inertia and $N$ are trivial in the Weil–Deligne sense. This proves the asserted minimality with the given marker and monodromy. It is not a minimum over base-field discriminants, different embeddings of $A_1$, all primes or automorphic levels. The argument of §1 now excludes potential descent of the full parameter already by its cofinite adjoint traces, although the circle alone in §3 does descend.

## 5. What carries over to marked and spectral statements

The following paragraphs are conditional on the indicated parts of the December series. They do not treat the series as verified. Use the split form, neutral marking, one prepared tower, and Whittaker data from a global pinning and a global additive character. Arthur action is trivial.

**Marked position.** One sufficient hypothesis is [XXVI.A 11831–11928][sim]. The proposition itself says any number field, allows disconnected reductive targets, includes full finite pairs and has a separate real clause for regular integral ordinary positions in split $E_8$. The product closure above has torsion character group by inversion and the semisimple factor. The regularity and integrality required for the real clause were checked in §4. Thus no inference from archimedean labels alone to a real switch is needed. Alternatively assume just the centered marked elliptic plane with its actual projective local parameters, including real ones where present, as in [VIII 5814–5905][VIII] and [the audit §3][A], together with the ordinary Weil character construction. The central twist disappears projectively. At the distinguished prime the nonzero Deligne differential forces the compact Deligne group onto the adjoint rank-one factor, whereas its fixed Weil projection is trivial. This proves the marked map does not factor through Weil. The angular Weil image supplies the other factor. Neither the Galois closure computation alone nor a good-prime polynomial list is this marked assertion.

For compatible marked competitors from another base, one needs the fixed-source recovery [XXII 619–661][rec] and field transport [XXII 518–565][proj] on a common tower. Recover the adjoint modules over the common field before passing to the normal extension in §1. The same rank contradiction then applies to a descending bounded marked source. This is separate from the unconditional Galois statement.

**Pinned occurrence.** Under the ordinary elliptic comparison and nonnegativity of [XXII 121750–121810][pin], and the classical insertion units [XXII 122603–122656][cl], one already gets positive discrete pinned multiplicity. In the last-block lattice $D_4/2D_4$ take $x=2e_4$. The involution $x/2$ fixes precisely the integral roots, a $D_8$. The bounded ordinary realization is elliptic, and this insertion has no exceptional factor. Thus one positive summand suffices. This argument uses no assumption of an already occurring automorphic plane on $E_8$.

**Exact conditional count.** The extra comparison for one copy is the same as in [the audit §§4–6][A], with the following checks on its scope. Under [XXII 707–744][strict] whole source recovery gives pointwise conjugacy. In the joint compact graph the two projections are injective by the identity test. Align a dense generator of the two-dimensional torus. The principal factor centralizes $S_v$, whose centralizing derived roots are precisely the first $D_4$. With $h$ fixed the raising vector has the four simple components, whose absolute coefficients are fixed by the compact bracket with the lowering vector. Torus phases align them. A remaining ratio at an inversion representative belongs to $T_2$ and is removed by a square root there. Thus there is one strict class and the center and localization quotient are trivial. Real places do not supply independently variable global graph components.

Among the 15 nonidentity last-block signs the nonzero even lift and the two all-odd lifts fix 112 roots each, and the twelve lifts of parity weight two fix 128 each, by the integral and half-root lists. They give three $D_8$ and twelve $E_7+A_1$ insertions. The full quadratic sign space on $E_8$ is the last Cartan because the connected centralizer is $T_2$ and the other component negates it. On an $E_7$ insertion it is the perpendicular hyperplane to the isolated last-block $A_1$ root. Its centralizing derived roots are again the first $D_4$, since an $E_7$ root is already perpendicular to that isolated root. These dimensions four and three, not the degree of the base, control the comparison. Assume the whole-tuple descent [XXII 147669–147691][flat] for this nontrivial quadratic character on the universal lift models, together with [XXII 119303–119428][rank] and [XXII 118903–118974][ratio]. The diagram and opposition conditions are trivial on the exceptional factors. The centralizing Levi ranks of the competing terms are at most four, with simply laced roots. With the classical units including diagram cases, the whole lifted stable sum therefore equals its reciprocal symmetry sum, so the thirteen exceptional weight ratios are one. This use of the comparison includes competitors, not just the exhibited map. The pinned count becomes $(1+3+12)/16=1$. Without that extra comparison the preceding positivity argument alone gives no such exact conclusion.

## 6. Reproducible checks

This Python and SymPy calculation checks the four signatures, cycle witnesses, marked prime, index criterion and squarefree discriminant polynomial. The common remainder printed at 7 is $-3X^2-2X+1$. The final degree is seven. The infinite progression follows from the modulus and positivity arguments, not interpolation.

~~~python
from sympy import symbols, Poly, oo, expand, discriminant
x,t=symbols('x t')
def f(a,b):
    return x**6+(1+432*x)**2*(a*x**2+b*x+37)
def degrees(F,p):
    H=Poly(F,x,modulus=p)
    assert H.is_sqf
    return sorted(g.degree() for g,e in H.factor_list()[1])
for a,b,r,pr in [(260,129,0,(2,13,103)),(260,1942,2,(5,11,67)),
                 (-1553,129,4,(19,2,23)),(-9710168,129,6,(2,13,41))]:
    F=f(a,b)
    assert Poly(F,x).count_roots(-oo,oo)==r
    assert [degrees(F,p) for p in pr]==[[6],[1,5],[1,2,3]]
    assert [u for u in range(37) if F.subs(x,u)%37==0]==[0,6,13,14,17,24]
    g=x**3+2*x+4
    R=Poly(expand((F-g**2)/7),x,modulus=7)
    G=Poly(g,x,modulus=7)
    assert G.is_sqf and G.gcd(R).degree()==0
    print(a,b,r,R.rem(G).as_expr())
D=Poly(discriminant(f(t,129),x),t)
assert D.degree()==7 and D.is_sqf
print('squarefree degree',D.degree())
~~~

[P]: https://github.com/jawest/langlands-atg/blob/1834c24eef9421256f05dd14e9832d32aeb370ee/research/reductive-reciprocity/FIELD-CUT-E8-ARITHMETIC-NATIVE.md
[A]: https://github.com/jawest/langlands-atg/blob/1834c24eef9421256f05dd14e9832d32aeb370ee/research/reductive-reciprocity/FIELD-CUT-E8-PLANE-AUDIT.md
[BC]: https://math.uchicago.edu/~drinfeld/p-adic_periods/Brinon%2BBrian_Conrad.pdf#page=125
[Serre]: https://doi.org/10.1007/BF01405044
[Pat]: https://arxiv.org/pdf/1207.6724#page=30
[sim]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L11831-L11928
[VIII]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VIII/paper.tex#L5814-L5905
[rec]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L619-L661
[proj]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L518-L565
[pin]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121750-L121810
[cl]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L122603-L122656
[strict]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L707-L744
[flat]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147669-L147691
[rank]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119303-L119428
[ratio]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118903-L118974
