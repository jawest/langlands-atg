# The seven-letter action in split E₈ and the exact Levi on contributing flats

**Referee decision.** I find the seventh row of [Seven letters][7] correct with its stated manuscript dependencies. One can strengthen §3. For each exceptional insertion, every arithmetic realization contributing to the character-space calculation has the **same Weyl orbit of the sign space** in its own simple model. Its derived centralizer has type $A_6$, with the nontrivial diagram action given by sign. Only ranks eight and seven need comparison. No rigidity theorem between different comparison groups is needed. If “every flat” includes the formal summation indices before expansion into arithmetic maps, the assertion is false.

The field, compact maps, strict pointwise result and root calculations below are independent of XXII. The last section explains the conditional spectral implication using the specified version of XXII (denoted X). I do not verify that manuscript or assume the general exceptional conjectures.

## 1. Arithmetic and the lift

Work with the compact form inside complex $E_8$, torus $T=\mathbf R^8/\Lambda$, where
$$
 D_8=\{z\in\mathbf Z^8:\textstyle\sum z_i\text{ even}\},\qquad
 h=\tfrac12(1,\ldots,1),\qquad \Lambda=D_8+\mathbf Z h.
$$
Its norm-two vectors are the signed coordinate pairs and half-sign vectors of even minus parity. Put $G=S_7$, $\chi=\mathrm{sgn}$, $\rho(g)=\chi(g)P_g$ where the permutation fixes coordinate eight. Write
$$
 X=\{(x,x,x,x,x,x,x,y)\},\qquad
 V=X^\perp,\qquad v=(2,4,8,16,32,64,128,256).
$$
Thus $V$ is the signed standard module. In Lie algebras we complexify these spaces.

For $f=t^7-8t^5+19t^3-12t-1$ the checks below give irreducibility, seven real roots and prime discriminant $D=34554953$. In its splitting field $R$, inertia at $D$ is a transposition. Indeed the index is one, ramification is tame, and the sum of $(e-1)f_{\rm res}$ is one. Conjugates of inertia generate the group, as their fixed field would otherwise violate the Minkowski discriminant bound. Transitivity makes the transposition graph connected. Thus the group is $G$ and the sign field is $\mathbf Q(\sqrt D)$. For
$$
 F=\mathbf Q(\sqrt{-3D}),\qquad M=R(\sqrt{-3}),\qquad J=\mathbf Q(\sqrt D,\sqrt{-3}),
$$
$M$ is Galois CM with group $G\times C_2$ over the rationals, and the graph of sign over $F$. The only absolute inertia groups, at $D$ and 3, each inject into the quotient for $F$ since the two discriminants are coprime. Hence $M/F$ is finite-unramified and $J/F$ gives $\chi$.

On the first seven letters the real matrices $\chi(g)P_g^{(7)}$ lie in $\mathrm{SU}(7)$ and lift the permutations through the difference-root subgroup. Compact Chevalley inversion can be chosen to act there by complex conjugation. Indeed on the six simple root lines adjust its phases by torus conjugation of the output, possible by independence of the six roots, so that the differential is negative transpose on the complexified subgroup. The resulting automorphism is inner (no diagram automorphism), and the adjusted representative still squares to one since it inverts the torus and the original square is central and trivial. It commutes with the real matrices. Multiplying by it on odd elements gives a section $\sigma$ for $\rho$, without any splitting assumption for the full normalizer.

Here are details to specify the arithmetic maps independently of a choice of class group generators. At one complex place of $M$ take $(z/\bar z)^l$, with $l$ a positive multiple of $|\mu(M)|$, and take trivial infinity type elsewhere. Every unit divided by its CM conjugate is a root of unity by Kronecker. The inverse infinity value on principal ideals thus extends to fractional ideals by divisibility of the circle. The resulting finite-unramified Hecke character gives $\theta:W_M\to\mathbf R/\mathbf Z$ by [class field theory][C]. For representatives $s_i$ of $W_F/W_M$ indexed by $G$, write $ws_i=s_{\bar w i}u_i(w)$. Then
$$
 q(w)=\left(\sum_{i\in G}\rho(\bar w i)v\,\theta(u_i(w))\right)\sigma(\bar w)
$$
uses additive notation inside $T$. The cocycle law follows by inserting $u_i(ww')=u_{\bar w'i}(w)u_i(w')$. At infinity one term gives the regular direction $v$ up to transport and scaling. No signed pair vanishes on $v$ and $256>254$. The connected closure has Lie algebra $V+\mathbf R\,\mathrm{pr}_X v$. The conjugate circles span this space by the irreducible standard module and the nonzero projection. Characters annihilating it have finite image on $W_M$ by the ray class group. Regularity gives centralizer $T$ of the connected closure, and $\rho$ has no invariant vector, giving ellipticity.

For a native variant choose an odd rational prime away from $3D$ split completely in the normal closure of $J$ with square roots of generators of its units adjoined (Chebotarev). At one prime of $J$ above it the residue quadratic character kills the units. Extend it from the residue subgroup of the ray class group to the whole finite group, allowing higher order. Add the same cocycle construction for $J/F$ with direction $h$, fixed by $A_7$ and primitive in $\Lambda$. Exactly one coset contributes inertia above one prime of $F$ and neither above its conjugate. This excludes descent up to conjugacy to $\mathbf Q$. Even cofinite conjugacy with the conjugate map would force equality of the adjoint characters after restriction to $W_M$ as sums of Hecke characters. Indeed take residue-degree powers at good places and use uniqueness of isobaric sums of unitary characters (equivalently prime orthogonality by the pole at one for the trivial ratio and nonvanishing there for nontrivial ratios). The two restrictions differ on inertia since $M/F$ is unramified and the adjoint is faithful. The marker preserves the connected image and the unramified Weyl projection. Only the unmarked construction is asserted unramified everywhere finite as a full map.

## 2. Strict comparison in the original group

For clarity, take two pointwise conjugate compact maps on the same group, the first as above or pulled back with unchanged closure. In the compact joint closure the projections have the same kernel by pointwise conjugacy and closedness of the conjugacy relation. The joint closure is therefore the graph of a continuous isomorphism. Align its two connected tori inside $T$. On the first connected torus the isomorphism agrees pointwise with some Weyl element, hence agrees everywhere with a single one. Indeed a connected torus admits no finite cover by proper closed subgroups. Correct by that element. Every discrepancy now centralizes the connected torus and belongs to $T$. On the kernel of the permutation-with-sign action both values are toral, since the first centralizes the connected torus. Apply the same finite-cover argument on each translate of the connected torus. The resulting Weyl element fixes that torus pointwise, hence is trivial by regularity. Thus the discrepancy descends to a cocycle on $G$.

Here $H^1(G,T)=0$. For the subgroup fixing seven, the vectors $e_i+e_7$, $1\le i\le6$, have integral dual functionals on $\Lambda$ given by pairing with $e_j+e_8$. They split off a signed permutation lattice, leaving two sign directions (the kernel has all first six coordinates equal). On a sign circle for $S_m$, $m\ge5$, cocycles vanish on the perfect alternating subgroup, then become coboundaries by surjectivity of doubling. Shapiro with $S_5$ handles the permutation block. Restriction followed by corestriction kills the original class by seven. Twice either of $\Lambda,\mathbf Z^8$ lies in the other. The two multiplication-by-two maps compose to four and factor through the torus for $\mathbf Z^8$, whose first cohomology vanishes by Shapiro with $S_6$ and the sign calculation for $S_7$. Coprimality proves the assertion. This argument is used only for the original strict fibre.

## 3. All four insertions

The full symmetry group is $T^G$. A three-cycle fixing a torus point gives a coordinate difference in $\Lambda$ with zero entries, necessarily integral. Thus the first seven coordinates agree modulo integers. Adjust parity on coordinate eight to see that $T^{A_7}$ is precisely the image of $X$. With $b_8=2e_8$ the lattice on $X$ has basis $h,b_8$ (subtract twice the common coordinate times $h$). Odd elements invert this torus. Its two-torsion gives the following complete list.

| Point | Fixed roots | Type | Exceptional ideal |
|---|---:|---|---|
| $0$ | 240 | $E_8$ | $E_8$ |
| $h/2$ | 128 | $E_7+A_1$ | $E_7$ |
| $b_8/2$ | 112 | $D_8$ | none |
| $(h+b_8)/2$ | 112 | $D_8$ | none |

Indeed $h/2$ fixes the roots perpendicular to $h$ and $\pm h$. The perpendicular system consists of 56 differences and 70 half-roots with four minus signs. The point $e_8$ fixes exactly the integral roots. Reflection in $h$ takes $b_8$ to $b_8-h$ and hence exchanges the last two points. This Weyl conjugacy does not identify the two symmetry elements in the count.

For the exceptional ideal take $\mathfrak t_8=\mathbf C^8$ or $\mathfrak t_7=h^\perp$. The projected connected image is regular in both, because evaluation of an ideal root on the projection equals evaluation on $v$. In fact it fills the seven-dimensional Cartan in rank seven since $254/7\ne256$. Its fixed Lie algebra is $\mathfrak t_r$, with full action
$$
 \chi^{\oplus(r-6)}\oplus(\chi\otimes\mathrm{Std}_7).
 \tag{1}
$$
Here and below the marked source must realize the indicated connected image and finite quotient, as supplied by the Weil projection and local markings (the archimedean circle and Frobenius classes already suffice).

## 4. Exact preservation under linear comparison

**Lemma.** Let a second bounded action on a simple complex Lie algebra of the same type $E_r$, $r=7,8$, have isomorphic adjoint module on the same source as the action in §3. Then, after Cartan identification, its entire $\chi$-space is Weyl conjugate to $X\cap\mathfrak t_r$. Its centralizer in the simple algebra has derived type $A_6$ and center of dimension $r-6$.

**Proof.** A linear intertwiner conjugates the compact image closures in the general linear group. The second identity component is therefore a torus, inside the inner automorphisms by connectedness. Its fixed Lie algebra contains a Cartan by containment in a maximal torus, and has dimension $r$ by the intertwiner. Thus it is a Cartan. The full closure preserves this Cartan and acts on it by root automorphisms. The intertwiner transports (1) there. All sign vectors are in this Cartan, since the first action has this property and the intertwiner carries the connected fixed spaces onto each other. No bracket preservation by the intertwiner has been used.

A lift of a seven-cycle acts on this Cartan with order seven. Its fixed space is exactly the sign space, since the seven-cycle on the sum-zero module has no eigenvalue one. The orders of the two root automorphism groups satisfy
$$
 |W(E_7)|=126\cdot 2^5\,6!,\qquad
 |W(E_8)|=240\,|W(E_7)|.
$$
Both diagrams have trivial automorphism group. For the orders, roots are transitive and the stabilizer of a root is generated by perpendicular reflections (move to a closed chamber and use the wall stabilizer). The perpendicular systems are $E_7$ in $E_8$ and $D_6$ in $E_7$ by the counts 126 and 60 below and the simply laced classification. These are the standard root-system facts of Bourbaki, *Groupes et algèbres de Lie*, chapters IV–VI, chapter VI and plates V–VII.

In both orders the seven-part is exactly seven. By Sylow conjugacy the cyclic subgroup is conjugate to that generated by the coordinate seven-cycle, which lies in the difference-root Weyl subgroup in both cases. **Conjugacy of subgroups suffices** because only the fixed space is required. That space in the coordinate model is $X\cap\mathfrak t_r$. For $E_7$ a root is already perpendicular to $h\in X$, so vanishing on this line means vanishing on all of $X$. In either rank the annihilating roots have eighth entry zero and first seven summing to zero, exactly $e_i-e_j$ for $1\le i\ne j\le7$. This proves the lemma. In an enhanced group the additional central torus must be added separately. $\square$

Even the induced diagram on $A_6$ is forced. The derived Cartan is the six-dimensional summand in (1), by invariance and multiplicity one. Its action factors faithfully through $S_7$. In $\mathrm{Aut}(A_6)=S_7\times\{\pm1\}$ the projection to $S_7$ is injective because its kernel would be central in a faithful copy of the centerless $S_7$. The resulting automorphism preserves transpositions (class sizes of the three involution types are 21, 105, 105). The stars of six pairwise intersecting edges recover the seven letters, so the automorphism is inner. On the standard module a transposition has trace four, whereas here it has trace minus four. Hence the scalar character is sign, giving the outer action on $A_6$. This determines neither a specific torus cocycle nor the central lift.

**Falsification test.** In the trivial-diagram quadratic arrangement take the orthogonal complement $P$ of a simple $E_6$ subdiagram in either rank. Its annihilator is exactly $E_6$ by simple-root support. The group generated by $(W(E_6),1)$ and $(-I,-1)$ in Weyl times character image projects onto the character image with full sign space $P$. The maximal scalar-on-$P$ group of [X’s flat definition][flat] therefore also has precisely this eigenspace. Here $-I$ belongs to the Weyl group by opposition. Thus even a **formal character flat of the correct dimension** can have exceptional centralizer. One can realize the dimension test by a compact elliptic action too, using the inverse image of $\langle W(E_6),-I\rangle$ in the compact torus normalizer, with character trivial on the first factor and negative on inversion. Its full torus cuts fixed directions to the Cartan and inversion kills ordinary invariants. This is no arithmetic competitor for (1). It explains why a dimension-only argument cannot replace linear recovery.

**Normalizer check.** On the surviving orbit $\Omega$ is the setwise stabilizer modulo the pointwise stabilizer in the Weyl group (by Cartan adjustment in the connected Levi). In rank seven it has order two by inversion on a line. In rank eight the only roots in $X$ are $\pm h$, so any orthogonal symmetry induced on $X$ preserves that line and its perpendicular. The four possibilities are attained by reflection in $h$ and total inversion. Thus $|\Omega|=4$. These are flat divisors, conceptually distinct from the symmetry order of the global map.

## 5. Reproducible checks

I ran the polynomial tests in [Seven letters][7] and an independent doubled-coordinate enumeration. In the code $t=2\alpha$, so the fixed test for $(ih+jb_8)/2$ is divisibility by eight.

~~~python
import sympy as s
from itertools import product, combinations
from math import isqrt
x = s.Symbol('x')
f = x**7 - 8*x**5 + 19*x**3 - 12*x - 1
D = 34554953
assert s.discriminant(f,x) == D and D % 4 == 1 and D % 3
assert all(D % j for j in range(2,isqrt(D)+1))
assert s.Poly(f,x,modulus=2).is_irreducible
pts = [-20,-19,-18,-9,0,11,17,21]
assert all((-1)**j*f.subs(x,s.Rational(t,10)) < 0 for j,t in enumerate(pts))
r = {t for t in product((-1,1),repeat=8) if sum(t)%4 == 0}
for i,j in combinations(range(8),2):
    for a,b in product((-2,2),repeat=2):
        t = [0]*8
        t[i],t[j] = a,b
        r.add(tuple(t))
assert [sum((i*sum(t)+4*j*t[-1])%8 == 0 for t in r)
        for i,j in product(range(2),repeat=2)] == [240,112,128,112]
assert sum(sum(t)==0 for t in r) == 126
assert sum(sum(t)==0 and t[0]==t[1] for t in r) == 60
assert sum(sum(t)==t[-1]==0 for t in r) == 42
assert all(sum(y*2**k for k,y in enumerate(t)) for t in r)
~~~

## 6. Precisely conditional consequence

Assume the [marked source and localizations][mark], bounded packet theory, linear recovery, mass identities, descent and pinned formula of X at the scope below. Pull $q$ back along the Weil projection with trivial Arthur action, retaining the entire ordinary tuple and the chosen pinning. These deductions use the statements of X as hypotheses.

1. [X 610–660][lin] and [707–751][fin] give pointwise comparison from the evaluated exterior on the same marked source. Setting the ordinary variable equal to one kills the competing Arthur diagonal and hence the Arthur action. Compact realizations may use compact conjugacy for individual elements by polar decomposition. Section 2 now gives one strict class, also for the whole tuple since our map realizes it. No dual central quotient intervenes for $E_8$.
2. For each of the two exceptional occurrences in §3, take **its own** [universal lift and whole tuple $y_U$, X 118882–118978][ratio]. The ideal is stable and elliptic by (1). Projection of the lift to adjoint automorphisms is the given ideal action, since the added center acts trivially. Each arithmetic realization in this model with that exterior has equivalent derived adjoint module by [linear recovery][lin] applied to that representation, as in [X 119294–119334][flat]. There is no comparison of a 133-dimensional module with a 248-dimensional one. Section 4 applies separately in each rank.
3. Invoke [X 147669–147691][desc] for the universal simple diagram and the nontrivial quadratic character of $J/F$. Here the diagram is trivial and the joint group already consists of identity and the pair (opposition, $-1$), since opposition is trivial. This is the first quadratic case of the [auxiliary construction][fields], [variation][vary] and [local comparison][jets]. The [guarded proposition][guard] alone does **not** give this step for our field. We assume the resulting whole-tuple descent, with no auxiliary prescriptions imposed on $q$.
4. Combine that descent with [X 119357–119428][count]. When the inner masses are expanded by [strict primitive mass][ratio], every contributing map composes into the universal group with tuple $y_U$. Its flat is the entire sign space by equality of dimensions. Hence only the orbit in §4 can contribute. For a representative $P_r=X\cap\mathfrak t_r$ the combined identity is
$$
 B_U(y_U)
 =\frac{1}{|\Omega_{P_r}|}\sum_{f\mapsto y_U}B_{U_{P_r}}(f)
 =\sum_{[q']\in\mathcal P_U(y_U)}
   \frac{h_{U_{X_{q'}}}(q')}{s_U(q')}
 =R_U(y_U).
$$
The last equality uses [X 122603–122614][unit] for type $A$ with arbitrary diagram. Empty fibres on other flats have zero mass by the strict identity, without any classification of their Levis. The denominator $R_U(y_U)$ is positive by the chosen lift. Thus each exceptional ratio equals one. Nothing in this argument requires uniqueness in either universal model.
5. The [insertion product, X 120573–120604][ideals] gives weight one in all four cases, twice by empty product. By [X 121748–121809][pin] the pinned discrete multiplicity on split $E_8$ is consequently $(1+1+1+1)/4=1$. This pertains to the specified generic tensor. It implies no assertion of a global period, no count for arbitrary enhancements and no extension to non-Weil sources without further arguments.

The strengthening is thus an exact root and diagram statement on the arithmetic side of the comparison. The analytic descent and spectral interpretation remain conditional.

[7]: https://github.com/jawest/langlands-atg/blob/82551de85744bbceb9eaf076b38220689821b573/research/reductive-reciprocity/FIELD-CUT-E8-SEVEN.md
[C]: https://www.jmilne.org/math/CourseNotes/CFT.pdf
[mark]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L528-L575
[lin]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L610-L660
[fin]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L707-L751
[ratio]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118882-L118978
[flat]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119294-L119334
[guard]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L146162-L146175
[fields]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L145445-L145469
[vary]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L146713-L146741
[jets]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147076-L147113
[desc]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147669-L147691
[count]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119357-L119428
[unit]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L122603-L122614
[ideals]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L120573-L120604
[pin]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121748-L121809
