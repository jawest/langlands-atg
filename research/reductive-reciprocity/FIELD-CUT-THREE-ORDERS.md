# Three inertia orders for a native elliptic plane in split $E_8$

## Result

At the multiplicative place over 3 in the [native plane][P] over $F=\mathbf Q(\sqrt{-5})$, the original local component group is trivial. There is no second enhancement there. Keep the curve, the global component field, the archimedean character and the Deligne operator fixed. Change only the angular character by a Gaussian ray character. **Inertia of orders $3,9,27$ gives three different answers.** At the conjugate good place the component group has the same size but the map from the global symmetry group is different.

Here $-$ denotes $s=\sqrt{-5}\equiv-1$ and $+$ denotes $s\equiv1$ modulo 3. Let $A$ be the global symmetry group of order 16, $Q_\pm$ the two local component groups, and $f_\pm:A\to Q_\pm$ the actual maps. All groups in this table are elementary abelian 2-groups. The last three columns concern changes at these two places only, with every other label pinned.

|Angular inertia order|Common local order|Minus image size|Plus image size|candidate tensors|occurring tensors|occurring with both labels nontrivial|
|---:|---:|---:|---:|---:|---:|---:|
|1|1|1|1|1|1|0|
|3|2|2|1|4|2|0|
|9|4|4|2|16|4|2|
|27 or higher power of 3|16|16|4|256|16|12|

The component calculations are unconditional for the indicated local maps. The labels as actual representations and the last three columns use the conditional comparisons in §6. Each occurrence has discrete multiplicity one there. In particular **changing the multiplicative label alone always fails** when it is nontrivial. At order 9 one can repair a specified such failure by changing a good-reduction label. Good reduction refers to the elliptic curve, not to the whole parameter.

The local computation uses the full Deligne image at $-$ and a Frobenius involution in its place at $+$. It does not use a Weyl transposition. The distinction between the two integral lattices below cannot be detected by just counting the roots fixed by inertia.

## 1. Arithmetic realization of the three orders

Take $J=\mathbf Q(i)$, $L=FJ$ and the curve
$$
       y^2=x(x-1)(x-1-s).
$$
At $-$, $v_-(1+s)=1$, the Legendre discriminant has valuation two and $c_4$ is a unit. The node has nonsplit tangents since $-1$ is nonsquare in $\mathbf F_3$. At $+$ the reduction is $y^2=x^3-x$ with four points including infinity. The trace is zero. Thus in the centered projective Weil–Deligne product convention the first local map has full adjoint Deligne $A_1$ and trivial projective Weil coordinate, while the second has trivial Deligne part and projective Frobenius of order two. Indeed a nonzero Deligne map onto $PGL_2$ leaves no centralizer there for the commuting Weil factor. At the good place the eigenvalue ratio is $-1$. The nilpotent ranks on the $E_8$ adjoint are $168,0$ as in [the audit, §§1–2][A]. This remains true at coefficient prime 3 by semistable Tate and crystalline good comparison, with the valuation detecting the nonsplit Tate extension after unramified quadratic base change. See [Brinon–Conrad, Lemma 8.3.9][BC]. Deligne here is never Arthur.

The discriminants $-20,-4,5$ give $|D_L|=400=|D_F|^2$. The quadratic extension $L/F$ is unramified at finite places, and is inert at both primes in the table. On $J$ start with the finite-unramified character of infinity type $(z/\bar z)^{24k}$, $k\ge1$, given on principal ideals by the inverse angular monomial. For $m=3^a$, $a\ge1$, multiply by the following finite character. In $\mathbf Z_3[i]^\times=\mu_8\times(1+3\mathbf Z_3[i])$ write $u=\omega u_1$ and use
$$
         \xi(u)=\exp\left(2\pi i\,\frac{\mathrm{Im}_i(\log u_1/3)
                                \bmod 3^a}{3^a}\right).
$$
Here $\mathrm{Im}_i$ means the coefficient of $i$. The odd-prime logarithm is an isomorphism on these principal units, commuting with conjugation. Thus the character has order $m$, conductor exponent $a+1$, is trivial on rational units and Gaussian global units and is inverted by conjugation. It extends with trivial infinity and unramified elsewhere. Explicitly for a finite idèle divide by a generator of its fractional ideal and apply $\xi$ to the remaining unit at 3. This is independent of the generator, trivial on principal idèles and trivial on rational idèles by choosing a rational generator for their ideal. The original angular character is also trivial on rational idèles.

Induce the resulting character from $J$ in the usual diagonal and interchange model. An outside square has character one by transfer and the rational restriction. Equivalently the geometric avatar extends to the inversion normalizer by sending complex conjugation to its involution. Restrict to $F$. At both completions the inertia image in the circle has exactly order $m$ because $F_\pm=\mathbf Q_3$. The outside Frobenius is an inversion lift times a circle element. Conjugate the latter away by a square root in the circle. This change acts trivially on $A$. The order-one case uses no ray twist. This construction prescribes the same inertia subgroup at both primes, without independent local choices. The finite twist can change unramified Frobenius values elsewhere. All label comparisons are within one fixed twist.

## 2. The two ambient centralizers

Work in the complex dual, using compact torus coordinates with exponential kernel the cocharacter lattice. Write
$$
 D=\{x\in\mathbf Z^4:\textstyle\sum x_i\text{ even}\},\qquad
 D^*=\mathbf Z^4\cup(\tfrac12\mathbf1+\mathbf Z^4).
$$
The $E_8$ lattice is $D_8\cup(\tfrac12\mathbf1+D_8)$, with $D_8$ defined by the same parity rule in eight coordinates. Intersection with either coordinate block gives $D$, projection gives $D^*$. The two commuting simply connected $D_4$ groups need not inject as a product. Write $T_2$ for the last torus with lattice $D$. Use the principal adjoint group $C$ in the first block, with principal diagonal $2h$, $h=(3,2,1,0)$, and circle in the second with direction $v=(2,4,8,16)$. Write $w$ for the involutive inversion lift in the second spin group, obtained by multiplying four perpendicular unit vectors in different rotation planes. It squares to one. The global closure has identity component $C S_v$ and other component represented by $w$. Indeed the non-CM plane has full projective closure by [Serre][Serre], the angular direction is infinite and the two projections are independent by taking the derived group. The finite twist changes neither assertion. On a marked source the full Deligne factor and the angular Weil quotient give the same conclusion under §6.

The joint torus contains a regular element by the weights $h+24kv$ in block notation. No integral root vanishes and the last signed sum dominates the first for half-roots. Commuting with the principal raising vector then kills the four simple roots of the first $D_4$. Their lattice is primitive in $E_8$, so the connected-image centralizer is exactly $T_2$. It follows that
$$
                   A=T_2[2]=D/2D,\qquad x\longmapsto x/2.
$$

At $-$ first take the centralizer of $C$. **It is connected of type $F_4$.** The first adjoint has no invariants, and the three mixed eight-by-eight terms each contribute one second-block eight, since each first eight restricts to $[7]+[1]$ by its weights on $h$. Together with the second adjoint this gives a Cartan of dimension four and the following roots, each once:
$$
 \mathcal L=\{\pm e_i\pm e_j:i<j\},\qquad
 \mathcal S=\{\pm e_i\}\cup\{\tfrac12(\pm1,\pm1,\pm1,\pm1)\}.
$$
These are $F_4$ with long squared length two. Every component acts on this connected group by an inner automorphism, as the diagram has no symmetry. After correcting by the identity component it centralizes $T_2$ and $C$, hence belongs to $T_2$ by the preceding calculation. This excludes additional components. At $+$ before imposing Frobenius the ambient group is all of $E_8$. On restriction to the last coordinates the first $D_4$ roots give 24 zeros, long roots occur once and short roots occur eight times, directly from the integral and half-integral roots.

## 3. Singular inertia and the derived lattices

Put $M_-=Z_{F_4}(v/m)$ and $M_+=Z_{E_8}(v/m)$ in exponential notation. Both are connected by the simply connected semisimple centralizer theorem. We use [Steinberg, *Endomorphisms of linear algebraic groups*, §8][St] also for connectedness of fixed points of finite-order automorphisms of simply connected semisimple groups in characteristic zero. Set $Y_m$ equal to the real span of surviving last-block roots. The congruence is $\beta\cdot v\equiv0\bmod m$, including for half-roots.

|$m$|long, short surviving|$Y_m^\perp$ in last four coordinates|derived types $-,+$|
|---|---|---|---|
|3|12, 6|$\mathbf R(1,-1,1,-1)$|$B_3,D_7$|
|9|2, 2|$(a,b,2a+b,-a)$|$A_1+A_1,D_5+A_1$|
|$\ge27$|0, 0|all|empty, $D_4$|

At 3 change coordinate signs so that $v$ is constant modulo three. Differences and the balanced half-sums survive. At 9 the surviving pairs are $\pm(e_1+e_4)$ and $\pm(-1,-1,1,1)/2$. The largest absolute pairing is 24. The plus types follow by rank $4+\dim Y_m$ and the simply laced root counts $24+|\mathcal L_m|+8|\mathcal S_m|$, equal to 84, 42 and 24.

In each case the derived group is simply connected. On the minus side at 3 the long coroots already span the integral sum-zero lattice after sign change. At 9 the long root and twice the short root have a unit two-row minor, hence span a saturated lattice. On the plus side the root lattice lies in the even $E_8$ lattice. For $D_7$ an index-two saturation would be even unimodular in odd rank, impossible already modulo two. For $D_5+A_1$ the determinant is eight, so only index two needs testing. The order-two discriminant classes of $D_5$ and $A_1$ have norms $1,1/2$ modulo $2\mathbf Z$ respectively, and their sum has norm $3/2$. None permits an even enlargement. The first $D_4$ is primitive by intersection. Thus the coroot lattices are saturated as required. This check matters for singular inertia.

## 4. The actual fixed groups and localization maps

Write $B_\pm=M_\pm/M_\pm^{\rm der}$. These tori have the same real cocharacter space $\mathbf R^4/Y_m$. Their lattices are the images there of $D$ and $D^*$ respectively, since the first four directions disappear at $+$. Their character lattices are therefore
$$
                 X_-=D^*\cap Y_m^\perp,\qquad X_+=D\cap Y_m^\perp .
$$
On $M_-$ take the automorphism induced by $w$. On $M_+$ take that induced by $fw$, where $f$ is the first-block element $h/2$ representing the projective Frobenius involution. Both act by inversion on $B_\pm$. The local centralizer is the fixed group in each case. Its projection to $B_\pm[2]$ has connected kernel by §3 and Steinberg applied to the derived subgroup. Since the target is finite, this kernel is exactly the identity component. Surjectivity needs a separate argument.

* At $-$, $T_2[2]$ projects onto $B_-[2]$ by the quotient lattice, and is fixed pointwise.
* At $+$ take any $u\in D^*$. The point $t=u/2$ of the last torus projects to a desired two-torsion point. Its square is the class of $u$, central in the second spin group and also represented by a central $z$ of the first spin group, by the $E_8$ lattice gluing. In the first $\mathrm{Spin}(8)$, $f$ is conjugate to $zf$ for every such $z$. Explicitly representatives for $2z$ modulo $2D$ are $0,2e_1,(1,1,1,1),(-1,1,1,1)$. An even signed permutation takes $h$ to $h+2z$ modulo $2D$. For $2e_1$ flip the first and zero entries. For either all-odd vector permute the odd entries to the even positions and adjust the sum modulo four by flipping one odd entry and the zero entry if needed. Therefore some first-block $g$ satisfies $gfg^{-1}=zf$. Since $w$ centralizes that block and inverts $t$, the product $gt$ commutes with $fw$ by $z=t^2=z^{-1}$. It centralizes inertia and has the same projection as $t$. This supplies all of $B_+[2]$.

For $m=1$ both ambient groups are simply connected semisimple and the two remaining centralizers are connected directly. In particular one must not first replace the unramified inversion element by its Weyl action on a chosen maximal torus and count the fixed signs.

For all other displayed orders the proof gives canonical descriptions after the specified coordinates:
$$
 Q_\pm=B_\pm[2],\qquad
 \widehat Q_\pm=X_\pm/2X_\pm,\qquad
 (f_\pm^*[\lambda])(x)=(-1)^{\lambda\cdot x}\quad(x\in D/2D).
$$
Thus $f_-^*$ is injective and $f_+^*$ factors through it by **inclusion** $X_+\subset X_-$. At 3 the plus generator $(1,-1,1,-1)$ is twice the minus generator, so the plus pullback vanishes. At 9 a plus basis is
$$
                 a=(1,0,2,-1),\qquad b=(0,1,1,0).
$$
The sum $a+b$ is all odd, trivial on $D$ modulo two, while $b$ pairs oddly with $(1,1,0,0)$. The rank is one. For $m\ge27$ the plus pairing of $D$ with itself modulo two factors through the even parity space in $\mathbf F_2^4$ with radical generated by the all-ones vector. Its rank is two. These computations prove the image columns. The distinction comes from the gluing and the actual good Frobenius, not a choice of identification of abstract groups of the same size.

## 5. A specified failure and repair

Take $k=1$, $m=9$ and the global split marking with the Whittaker datum from a Chevalley pinning and the standard additive character composed with the field trace. At $-$ choose the sign $[b]\in X_-/2X_-$ above. It is nontrivial by evaluation on $(1,1,0,0)$. Pin every other place. Under §6 this tensor has multiplicity **zero**. Now change just $+$ to the sign $[b]\in X_+/2X_+$. Both signs are nontrivial and their restrictions agree. The resulting tensor has multiplicity **one**. Alternatively $[a+b]$ at $+$ alone is a nontrivial enhancement with trivial global restriction and occurs.

In general every plus label determines a unique permissible minus label, its image under $X_+/2X_+\to X_-/2X_-$. The number with both nontrivial is the common order minus the kernel size of this map. This gives the table. It also shows why equality of the two abstract local packet sizes would give the wrong rule for pairing them.

## 6. Conditional spectral inputs

All references to X below are to [XXII at the fixed manuscript revision][X]. They are assumptions, not independently established comparisons. There are three separate steps.

**Realization.** Assume a simultaneous admissible marked source with the centered elliptic plane and its full projective local pairs, as in [VIII 5814–5905][VIII] or the stronger conditional tensor route of [the audit §3][A]. The ray character is ordinary Weil data and the torus coordinate uses the fixed Weil projection. The nonzero local Deligne group maps onto $C$ inside the kernel of that projection. Neither a good-prime table nor an abstract cuspidal name implies this assertion. The global Arthur action is trivial.

**Local labels.** Use X [963–1010][loc], [1171–1248][std] including the classification and relevance input cited there as Proposition 104.6, and [1820–1833][pin]. For a neutral pure split marking in $E_8$ the dual cover and central-character filter add no restriction. The component group of the full parameter is the one computed above. In the infinitesimal formulation $\lambda(w)=\phi(w,b(w))$ the stabilizer of the triple is a Levi factor of the stabilizer of $N$ with connected unipotent radical. Consequently each sign defines an equivariant local system on the actual orbit and its intersection complex gives an irreducible with external label the dual sign, equal to itself. At $-$ one cannot use the argument that the infinitesimal monodromy space is zero. The bounded product parameter has nontrivial Deligne group and the evaluated infinitesimal parameter has norm shifts. At $+$ the Weil parameter is bounded, so the norm eigenspace vanishes even when inertia is nontrivial. The prescribed local changes keep the same ordinary pair at each place. All other factors are the pinned ones, spherical almost everywhere.

**Individual global comparison.** Use X [619–744][rec] on the same tower and [121613–121690][ind] for the signed elliptic coefficient, together with the unit weights specified below. Here is why the [plane audit §§4–6][A] still applies. Fixed-source recovery gives pointwise conjugacy before Arthur evaluation. The trivial Arthur action persists, and the graph of the two compact images projects injectively to both by the identity test. Align a dense generator of the joint rank-two torus. The other copy of $C$ centralizes $S_v$, whose centralizing derived roots are exactly the first $D_4$. The principal raising vector has the four simple components there, with moduli determined by the bracket with its compact lowering vector. Torus phases align them. The remaining ratio at an outside generator lies in $T_2$ and is removed by a square root since the generator acts by inversion. Thus there is a single strict index, elliptic with symmetry $A$, trivial localization kernel and ordinary sign one. This argument depends on the whole compact closure and does not require finite unramifiedness of the angular character.

For transparency, the exact number uses **all** insertion weights. The nonidentity elements of $D/2D$ have three $D_8$ and twelve $E_7+A_1$ fixed systems by the root parity test in [A §5][A]. Indeed the nonzero all-even lift and the two all-odd lifts give 112 roots, the twelve two-odd lifts give 128. The classical units use X [122603–122656][cl]. The identity and the twelve exceptional cases require in addition the whole-tuple comparison X [147669–147691][des] and the rank identity [119349–119428][rk] in the lift models [118903–118974][wt], or directly the corresponding unit-weight conclusions. To see the unchanged scope, the quadratic character $\chi$ still cuts out $L/F$, its kernel still has dense image $C S_v$, and the full $\chi$-space on the adjoint is the last Cartan of dimension four. For an $E_7$ projection it is the hyperplane perpendicular to the isolated $A_1$ root, of dimension three. In either case the derived roots centralizing this space in the simple factor are the first $D_4$. On the $E_7$ side a root already perpendicular to the isolated root and killing the hyperplane kills the full last Cartan. The comparison for the full sign space therefore reduces to rank at most four with simply laced roots, including the classical diagram cases. As in [A §6][A], the conditional descent must compare the entire lifted mass with the rank sum, including competitors, before taking the weight ratio. The ramification introduced here does not change the quadratic quotient, ordinary boundedness, opposition or these ranks. This invokes the claimed whole-tuple scope of X, without asserting an independent proof of the auxiliary-field comparisons.

With these inputs the ordinary individual formula reads
$$
       m_{\rm disc}(\eta_-,\eta_+)
       =\frac1{16}\sum_{x\in A} (f_-^*\eta_-)(x)(f_+^*\eta_+)(x).
$$
Character orthogonality proves §5. Without the unit weights the same conditional formula has an additional factor $w(x)$ in the sum. Even then every pair with equal pullbacks has exactly the pinned multiplicity. Under just nonnegativity and one positive classical insertion that gives positive occurrence by integrality. In contrast a zero for unequal pullbacks does not follow just from pinned positivity. No global Whittaker period for the changed members, cuspidality, or unconditional exceptional packet theorem is claimed.

## 7. Finite reproduction

The following Python uses rational arithmetic for the half-roots. The three root-count rows begin with $(3,12,6,84),(9,2,2,42),(27,0,0,24)$. The last outputs are $1,2,4$. The even signed permutations test all four central translations in the first spin group.

~~~python
from itertools import product,combinations,permutations
from fractions import Fraction as Q
v=(2,4,8,16)
D=[tuple(a*(i==j)+b*(i==k) for i in range(4)) for j,k in combinations(range(4),2) for a,b in product((1,-1),repeat=2)]
S=[tuple(a*(i==j) for i in range(4)) for j in range(4) for a in (1,-1)]+[tuple(Q(x,2) for x in y) for y in product((1,-1),repeat=4)]
dot=lambda x,y:sum(a*b for a,b in zip(x,y))
for m in (3,9,27):
    A=[a for a in D if dot(a,v)%m==0]
    B=[b for b in S if dot(b,v)%m==0]
    print(m,len(A),len(B),24+len(A)+8*len(B),[x for x in A+B if m==9])
h=(3,2,1,0)
for z in [(0,0,0,0),(2,0,0,0),(1,1,1,1),(-1,1,1,1)]:
    assert any(all(t%2==0 for t in d) and sum(d)%4==0
        for w in permutations(h) for e in product((1,-1),repeat=4)
        if sum(e)%4==0 for d in [[a*b-c-f for a,b,c,f in zip(w,e,h,z)]])
for basis in [[(1,-1,1,-1)],[(1,0,2,-1),(0,1,1,0)],D]:
    print(len({tuple(dot(a,x)%2 for a in basis) for x in product(range(2),repeat=4) if sum(x)%2==0}))
~~~

[P]: https://github.com/jawest/langlands-atg/blob/9a7cbfb15313fe4bfd06fac77ab9a9de2ed2b2a6/research/reductive-reciprocity/FIELD-CUT-E8-ARITHMETIC-NATIVE.md
[A]: https://github.com/jawest/langlands-atg/blob/9a7cbfb15313fe4bfd06fac77ab9a9de2ed2b2a6/research/reductive-reciprocity/FIELD-CUT-E8-PLANE-AUDIT.md
[BC]: https://math.uchicago.edu/~drinfeld/p-adic_periods/Brinon%2BBrian_Conrad.pdf#page=125
[Serre]: https://doi.org/10.1007/BF01405044
[St]: https://doi.org/10.1090/memo/0080
[X]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex
[VIII]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VIII/paper.tex#L5814-L5905
[loc]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L963-L1010
[std]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L1171-L1248
[pin]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L1820-L1833
[rec]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L619-L744
[ind]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121613-L121690
[cl]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L122603-L122656
[des]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147669-L147691
[rk]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119349-L119428
[wt]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118903-L118974
