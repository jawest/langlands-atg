# A native geometric source for split $E_8$ with asymmetric Deligne operators

## A conditional occurrence theorem over imaginary quadratic fields

**Conditional proposal awaiting a source-level audit.** The distinction between a native exterior and a native nonabelian factor matters here. In [the discriminant review, §5](https://github.com/jawest/langlands-atg/blob/91bf1baa424b97b74ec8e0b1870026d1ad7ab274/research/reductive-reciprocity/FIELD-CUT-E8-DISCRIMINANT-REFEREE.md) one can start the nonabelian factor over the rationals and distinguish conjugate primes using a finite torus character. In [the odd discriminant examples](https://github.com/jawest/langlands-atg/blob/91bf1baa424b97b74ec8e0b1870026d1ad7ab274/research/reductive-reciprocity/FIELD-CUT-E8-NATIVE-ODD.md) even the nonabelian Weyl action comes from Weil. Below the connected semisimple factor itself cannot descend, even potentially in the sense of §3. No finite marker is needed. Three explicitly identified involutions suffice for a positive pinned count without using exceptional character-space descent.

All references to the December series are **hypotheses** at the indicated revision. No proof of the manuscripts, unconditional exceptional transfer, or result for Zariski-dense $E_8$ is claimed.

### 1. Statement

Let $d>1$ be odd, squarefree and $1\bmod4$, and set
$$
 F=\mathbf Q(\sqrt{-d}),\qquad J=\mathbf Q(i),\qquad L=FJ .
$$
Let $p$ be any odd prime divisor of $1+d$. For each integer $k\ge1$ we construct a geometric $E_8$-homomorphism with reductive closure. Its component character is the quadratic character $\chi$ of $L/F$, unramified at every finite place. The identity component has type adjoint $A_1$ times a circle after compact realization. At the two primes over $p$ the ranks of the adjoint Weil–Deligne nilpotents are **168 and 0**. In particular even the cofinite semisimple data exclude rational descent. The example $d=5,p=3$ works including coefficient prime 3.

Use [XXVI.A, simultaneous geometric reciprocity, lines 11840–11927](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L11840-L11927) on the same equipped tower as [XXII, lines 528–575](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L528-L575), abbreviated A and X. Under this input the homomorphism gives a bounded algebraic ordinary position with regular integral root labels, nontrivial on the arithmetic kernel. Under X's exterior, packet and nonnegative pinned-weight statements and its classical unit theorem, its whole ordinary tuple has **positive pinned discrete multiplicity**. Under the further quadratic character-space comparison specified in §5 the numbers are

| quantity | value |
|---|---:|
| strict arithmetic classes at the evaluated exterior | 1 |
| strict classes at the whole tuple | 1 |
| exact symmetry order | 16 |
| strict reciprocal mass | $1/16$ |
| ordinary primitive mass in X's normalization | $1/16$ |
| discrete multiplicity of the pinned tensor | 1 |

The strict assertions include bounded Arthur competitors on the fixed source. The primitive value uses the full weight comparison. The pinned tensor is formed using the specified local Whittaker data. This makes no assertion of a global Whittaker functional or of multiplicity one for all members. Different $k$ give different exteriors.

### 2. The two factors, constructed before using the spectral formula

**A plane with permanent asymmetry.** Write $s=\sqrt{-d}$, $\lambda=1+s$. Use the Legendre curve
$$
 A_d:\quad y^2=x(x-1)(x-\lambda).
$$
The odd part of $1+d$ is greater than one. Since $s^2\equiv1\bmod p$, $p$ splits, with $s=-1$ at $\mathfrak p$ and $s=1$ at $\bar{\mathfrak p}$. The invariants are
$$
 \Delta=16\lambda^2(1-\lambda)^2,\qquad c_4=16(1-\lambda+\lambda^2).
$$
At the first prime $c_4$ is a unit and $\Delta$ has valuation $2v_p(1+d)>0$. The reduced cubic has an ordinary node, hence reduction is multiplicative, possibly nonsplit. At the second prime $\lambda=2$ in the residue field and $\Delta$ is a unit, including at 3. In the example the polynomial for $s$ is $X^2+5$, and the valuations are 2 and 0.

For a coefficient prime $\ell$, take the projectivized rational Tate module $a_\ell$. At $\mathfrak p$ the Tate curve over at most an unramified quadratic extension gives a nonzero logarithm, since the Tate parameter has positive valuation. At $\bar{\mathfrak p}$ good reduction gives zero. For $\ell=p$ use crystalline good reduction and the semistable Tate extension with its valuation map, e.g. [Brinon–Conrad, Lemma 8.3.9](https://math.uchicago.edu/~drinfeld/p-adic_periods/Brinon%2BBrian_Conrad.pdf#page=125). For $\ell\ne p$ the Tate extension gives the same assertion by tame inertia. Neither assertion changes under finite extension. Projectivization preserves the nonzero nilpotent.

The plane is geometric and semisimple by the abelian-variety theorems of [Faltings](https://doi.org/10.1007/BF01388432) and the de Rham comparison for smooth proper cohomology. Its projective closure is all of $\mathrm{PGL}_2$. For $\ell\ne p$ it is reductive by semisimplicity and has a nontrivial unipotent from inertia, impossible for a proper reductive subgroup of $\mathrm{PGL}_2$. Uniformly one can also use [Serre's open image theorem](https://doi.org/10.1007/BF01405044) since negative valuation of $j=c_4^3/\Delta$ excludes CM by integrality of CM $j$. This second argument avoids confusing a period-module operator at $\ell=p$ with an element of the Galois image. The Hodge–Tate labels of the plane are 0 and 1 in the cyclotomic-positive convention, so the projective root label is 1.

**A fixed component character and a moving torus.** The three quadratic discriminants are $-4d,-4,d$. The biquadratic discriminant formula gives $|D_L|=16d^2=|D_F|^2$, proving finite nonramification of $L/F$, including over 2. No assertion of unramified *total* parameter is possible at $\mathfrak p$.

On $J$ take the finite-unramified algebraic Hecke character with angular type $(z/\bar z)^{24k}$. On principal ideals use the inverse infinity monomial, which kills the Gaussian units. This defines it on all ideals, with trivial restriction to rational idèles and conjugate equal to inverse. Let $\theta_\ell$ be its geometric avatar. Extend it to the normalizer $\mathbf G_m\rtimes\langle\iota\rangle$, with $\iota$ acting by inversion, on $\Gamma_{\mathbf Q}$ by sending a complex conjugation to $\iota$. The semidirect product decomposition by that order-two element proves the homomorphism law. Restrict to $\Gamma_F$. Its component quotient is exactly $\chi$. On $\Gamma_L$ the character has infinite image by its labels and is geometric of weight zero. The associated two-dimensional representation is a restriction of ordinary induction from $J$. In particular at coefficient places the finite-unramified statement is about WD inertia, not Galois inertia.

**Embedding.** Use the even-sum integer lattice $D_8$ and its half-integral translate $D_8+(\frac12,\ldots,\frac12)$ for the $E_8$ lattice. The two four-coordinate $D_4$ root groups commute. Put
$$
 h=(3,2,1,0;0,0,0,0),\qquad v=(0,0,0,0;2,4,8,16).
$$
The first principal $\mathrm{SL}_2$ has diagonal $2h$ and kills its center since $h$ is integral in this lattice. Write $C$ for the resulting adjoint group. Map the second torus by $v$, and the inversion element to a product of four orthogonal Clifford unit vectors, one from each of its four rotation planes in $\mathrm{Spin}(8)$. This product squares to one and reverses all four angles. The product map therefore gives an actual homomorphism into $E_8$. In the product closure over $L$ the two projections are full and the derived group projects onto the first and trivially to the second. Hence the connected image is $C S_v$, with $S_v$ the circle in direction $v$. The two commute and intersect trivially by the adjoint center. The other component acts by inversion on $S_v$.

The labelled cocharacter, up to conjugacy, is $h+24k v$. The first four absolute values are distinct, the last four distinct and larger. Every signed sum of the last four coordinates has absolute value at least $48k$, against a first-block sum of at most 6. Thus the two-coordinate and half-integral roots all evaluate nontrivially. Both summands are in the lattice. The squared norm grows strictly in $k$.

### 3. Passing to the arithmetic source and excluding descent

Only a small case of A is needed. Use its proposition for the adjoint rank-one group and the torus with its order-two normalizer, followed by the indicated morphism. Equivalently apply it to the product, whose connected part is reductive and whose character group is torsion because of inversion. All its coefficients are geometric by the plane, Hecke and finite constructions and tensor operations. Weight zero also follows directly on the adjoint plane by cancelling the elliptic weight. The proposition explicitly includes disconnected targets, compatibility with restriction, image closure, labelled exponents and one target conjugation for the entire local pair. The underlying manuscript references are [XIII 34667–34687](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XIII/paper.tex#L34667-L34687), [37034–37060](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XIII/paper.tex#L37034-L37060) and [37961–37975](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XIII/paper.tex#L37961-L37975). No application of the **full** companion lemma [A 38822–38872](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L38822-L38872) to a proper subgroup would be legitimate.

In fact the input for existence can be restricted to one plane. Require on the chosen tower a centered bounded rank-two representation with the elliptic plane's projective local pairs and labels. This is the centered curve realization in [VIII, algebraic cuspidal reciprocity, 5814–5850](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/VIII/paper.tex#L5814-L5850) with weight one, using the geometric Tate module and forgetting the central twist. One needs the marked realization $R_F(V)$ in that assertion, not just an abstract cuspidal name. Projectivization removes the half-weight twist. At the multiplicative place the local Deligne $\mathrm{SU}(2)$ acts nontrivially, hence onto the compact adjoint rank-one group. It maps into $\ker b$ by X's Weil projection. Thus even without a global density argument the required compact kernel is full on this factor. The torus part can independently be made on Weil: induce the Hecke character from $J$ to $\mathbf Q$, then restrict to $F$. On $W_J$ the two diagonal entries are inverse. A coset representative squares to a class on which the character is trivial, since transfer from the index-two quotient on such an element is its square and idèle inclusion gives the trivial rational restriction. Rescale a basis to make the switch the ordinary interchange. This gives the same inversion model. The explicit use of A above additionally identifies the entire geometric construction on a single tower. Existence of a rational exceptional source or of an arithmetic inverse for all $E_8$ data is unnecessary.

**Local rank check.** In the adjoint representation count the weights of $h$ on the 240 roots and add eight zeros. For the principal plane, a string of highest $h$-weight $j$ has dimension $2j+1$. Differencing consecutive weight counts gives
$$
 52[1]+[3]+26[7]+[11],
$$
where brackets denote dimensions of Deligne strings at $\mathfrak p$. Thus the kernel has dimension 80. At $\bar{\mathfrak p}$ all 248 dimensions are in length-one strings. This checks the actual arrows rather than inferring them from semisimple Frobenius. In particular the arithmetic map does not factor through Weil. The character $\chi$ only records the component group. It is not a claim that the full image normalizes a Cartan, or that the discriminant bound for toral Weil images controls this situation.

**A potential descent obstruction.** Let $K$ be any totally real number field and $P=KF$. At every place of $K$ over $p$ the two places of $P$ over it have the same respective ranks 168 and 0. The local fields at the two places are each the base completion, since $p$ splits in $F$. More generally the distinction survives arbitrary further finite extensions at these two primes. A geometric representation restricted from $K$ would have conjugate local pairs at the two places. Even equality of the good adjoint traces with such a restriction is impossible: compare the representation with its conjugate by $\mathrm{Gal}(P/K)$. Chebotarev and Brauer–Nesbitt identify these semisimple adjoints if the traces agree, forcing equal ranks. Semisimplicity holds since the finite-index image still has reductive closure. In particular this argument does not need an assumed WD comparison for a hypothetical descending Galois representation.

For arithmetic positions on a compatible tower one can instead compare a restricted position with its conjugate sheet by [X 610–660](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L610-L660). Equality of the good exterior implies equality of the full adjoint modules and hence of the Deligne ranks by localization. The marking transport is part of X 528–575. This excludes even a descending exterior in that setting, including an evaluated Arthur competitor by the same linear comparison. It makes no assertion about a putative transfer lacking these good-factor compatibilities. The obstruction already holds for the adjoint rank-one factor, with ranks 2 and 0. A finite marking could disappear on a cover, whereas these ranks cannot.

### 4. Strict rigidity

Let $U$ be a compact form of $E_8$, with torus $T$ and last four-coordinate torus $T_2$. The closure of the bounded position $q$ has connected part $C S_v$ in compact notation. The centralizer of $S_v$ is the connected Levi with root system the first $D_4$, by the nonzero signed sums on the last four axes. The joint torus of $C$ and $S_v$ contains a regular element, so a centralizer of the connected image lies in $T$. Commuting with a principal raising vector means killing the first four simple roots of that $D_4$. They generate the entire intersection of the root lattice with the first coordinate block, a primitive sublattice. Their kernel is exactly the connected $T_2$. An element in the other component acts by inversion on $T_2$, so the exact centralizer is $T_2[2]$, of order sixteen. This gives ellipticity.

By [X 707–751](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L707-L751) the evaluated exterior gives pointwise conjugacy on the fixed source with semisimple Arthur argument. Set the ordinary argument to one to kill the competing Arthur torus and hence that whole group. Place the two bounded images in compact form. The joint compact closure is the graph of an isomorphism since either kernel is trivial by pointwise conjugacy, which persists on the closure. On the two-dimensional torus choose a dense generator and align by one conjugation. The second principal group then lies in the same first derived $D_4$, by centralization of $S_v$ and semisimplicity.

For completeness, grade by $h$ on this $D_4$. The degree-one vectors are precisely the four simple root spaces. Write the second raising operator as their linear combination. The bracket with its compact lowering operator is $2h$, with strictly positive simple coroot coefficients. Distinct simple roots have no root difference. Thus in matching compact normalizations all four coefficient moduli are fixed and nonzero. Torus conjugation adjusts all phases simultaneously since the simple root map surjects onto four circles. This aligns the entire connected graph. On a representative of the remaining component the ratio of the two maps centralizes the connected image, hence belongs to $T_2$. Conjugating by a square root in $T_2$ removes this ratio without disturbing the connected graph. There is only one strict class, at the exterior and consequently at the whole tuple. This argument would need another step for a larger component quotient.

The same conclusion for geometric competitors follows through A on the weight-zero reductive locus. There is also an independent algebraic check. Take the joint Zariski closure of two reductive-image Galois maps with equal good semisimple $E_8$ classes. It is reductive since its connected unipotent radical projects trivially to both factors. Invariant regular functions of the two projections agree by Chebotarev. An element in one kernel therefore projects to a unipotent element in the other factor, by separation of semisimple classes. A normal algebraic subgroup consisting entirely of unipotents is trivial here, including its finite part in characteristic zero. Thus the joint closure is a graph. On its compact form the class functions give pointwise conjugacy, and the preceding argument applies by Zariski density. This assertion concerns all semisimple group classes at good places, not adjoint traces alone. It does not classify arbitrary nonsemisimple extensions.

### 5. A short proof of occurrence and a longer count

The following involution calculation separates two different levels of dependence on X. There is no center of the split dual $E_8$, and for the ordinary index the Arthur switch is one.

Represent $T_2[2]$ by $x\in D_4/2D_4$ on the last axes, acting by $(-1)^{\langle\alpha,x\rangle}$ on a root. Each even binary parity pattern has two lifts, differing by twice one coordinate. For zero parity the nonidentity lift fixes all 112 integral roots and no half-roots. For all-ones parity each lift fixes 48 integral roots and 64 half-roots. For the six patterns with two ones each lift fixes 64 integral roots and 64 half-roots. Indeed integral roots survive when the two indices have equal parity, and the half-root count follows by flipping signs at one odd and one even index. The rank-eight simply laced root systems with these counts are respectively $D_8$ and $E_7+A_1$, by the ADE list (the identity gives $E_8$). Thus the sixteen actions split as follows.

| number | fixed roots | fixed type | exceptional weights to test |
|---:|---:|---|---|
| 1 | 240 | $E_8$ | one |
| 3 | 112 | $D_8$ | none |
| 12 | 128 | $E_7+A_1$ | one each |

**Positivity without any exceptional descent.** Use [X 120573–120604](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L120573-L120604), [122603–122614](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L122603-L122614) and [121748–121809](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121748-L121809). Each of the three classical insertions has weight one by the empty product. All weights are nonnegative. Thus the pinned discrete multiplicity is at least $3/16$, hence at least one by integrality. Equivalently a single one of these involutions already satisfies X's existential test. **For this step even strict uniqueness is dispensable.** Further classes contribute nonnegatively. This is a useful fallback if the scope of character-space descent is left undecided.

**Exact count.** Here assume also the following quadratic case of X. On a simple universal model with trivial diagram in type $E_7$ or $E_8$, the character-space mass descent applies to the nontrivial quadratic character on the whole tuple without a prescribed inversion place. Indeed in both types opposition is trivial and the joint image is exactly the first group $\langle j\rangle$ with $j=(1,-1)$. Compare [X 145445–145469](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L145445-L145469), [146713–146741](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L146713-L146741), [147076–147113](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147076-L147113) and [147669–147691](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147669-L147691). The last proposition is for any bounded ordinary tuple at the exterior of an elliptic arithmetic map for the covered diagram and character. The local comparison uses auxiliary fields. [The guarded proposition alone](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L146162-L146175) does not justify applying those auxiliary prescriptions to this elliptic curve.

In the full adjoint the $\chi$-space is exactly $\mathrm{Lie}T_2$, since its vectors must centralize the connected image and the remaining component inverts this torus. For an $E_7$ insertion the unique exceptional ideal is preserved. Its Cartan in $\mathrm{Lie}T$ intersects $\mathrm{Lie}T_2$ in dimension at least three. No assertion that the principal group preserves the entire Cartan is needed. Hence in either rank $r$ the multiplicity $a$ is at least $r-4$. Ellipticity of each inserted action is part of X's fixed-ideal lemma, and also follows from absence of a fixed vector in the full adjoint.

Lift each action to its universal model as in [X 118882–118978](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118882-L118978). Here $h=B/R$ uses a **whole-tuple** stable coefficient and a positive strict reciprocal denominator. [X 119294–119334](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119294-L119334) gives the same multiplicity for every competitor there and a commuting semisimple character space with centralizing Levi of derived rank at most $r-a\le4$. Every remaining factor is classical, with diagrams allowed. Descent and [the arithmetic flat count, X 119357–119428](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119357-L119428) now give
$$
 B(y')=\sum_{[u]\in\mathcal P(y')}
              \frac{h_{D_{X_u}}(u)}{s_D(u)}
      =\sum_{[u]\in\mathcal P(y')}\frac1{s_D(u)}=R(y').
$$
The original symmetry divisors remain in this formula. No equality of individual weights under passage to a Levi has been presumed. All thirteen remaining weights are therefore one. By X's pinned formula the count is $(3+12+1)/16=1$. In contrast the ordinary primitive coefficient is $h(q)/16=1/16$ by the ordinary mass identity ([X 118966–118975](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118966-L118975)) and the singleton computation. The general individual-member comparison [X 121660–121713](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121660-L121713) still has enhancement data.

### 6. Finite controls

This independent check uses doubled root coordinates, counts every involution and reconstructs the adjoint strings from the principal grading.

~~~python
from itertools import combinations, product
from collections import Counter

R = []
for i,j in combinations(range(8),2):
    for a,b in product((-2,2),repeat=2):
        x = [0]*8
        x[i],x[j] = a,b
        R.append(tuple(x))
R += [x for x in product((-1,1),repeat=8) if sum(x)%4==0]
assert len(set(R))==240
def pairing(r,v):
    t=sum(x*y for x,y in zip(r,v))
    assert t%2==0
    return t//2

h=(3,2,1,0,0,0,0,0)
v=(0,0,0,0,2,4,8,16)
assert sum(pairing(r,v)==0 for r in R)==24
assert all(pairing(r,h)+24*pairing(r,v) for r in R)
weights=Counter(pairing(r,h) for r in R)
weights[0]+=8
strings={2*j+1:weights[j]-weights[j+1] for j in range(6)
         if weights[j]!=weights[j+1]}
assert strings=={1:52,3:1,7:26,11:1}
assert sum((j-1)*a for j,a in strings.items())==168
fixed=Counter()
for x in product((0,1),repeat=4):
    if sum(x)%2: continue
    for u in (0,2):
        z=(0,0,0,0,x[0]+u,*x[1:])
        fixed[sum(pairing(r,z)%2==0 for r in R)]+=1
assert fixed=={240:1,112:3,128:12}
for d,p in [(5,3),(13,7),(17,3),(29,5),(37,19)]:
    assert d%4==1 and (1+d)%p==0
    for s0 in (-1,1):
        t=1+s0
        assert (s0*s0+d)%p==0
        assert (16*t*t*(1-t)**2%p==0)==(s0==-1)
        if s0==-1: assert 16*(t*t-t+1)%p
print(strings,dict(fixed))
~~~

The checks concern root data and reductions only. The argument neither starts from an occurring rational $E_8$ position nor applies an odd polygon transfer. Its main remaining dependencies for positivity are the marked arithmetic plane, the pinned spectral formula with nonnegative weights, and the classical insertion theorem. It does not address the problem of positive primitive mass for an arbitrary native full position.
