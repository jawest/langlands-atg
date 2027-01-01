# The exceptional Gaussian quintic and a rational Siegel packet

**A conditional identification by global type.** The incidence calculation leads to a unique determinant-one orthogonal cusp representation of $\mathrm{GL}_5/\mathbf Q$ and hence to a holomorphic genus-two cuspidal packet of scalar weight three. Its standard conductor is **160000**. The other rational descent has central character $\epsilon=\omega_{\mathbf Q(i)/\mathbf Q}$ and conductor **2500**. There are two residual possibilities for the rational dyadic type. The Gaussian Frobenius polynomial cannot distinguish them. We give a common classical level, a separating rational coefficient and a converse uniqueness theorem. This does not identify a tabulated eigenform or a particular spin lift.

## 1. Precisely what is imported

Use $E=\mathbf Q(i)$, $M=\mathbf Q(\zeta_{11})^+$, and the degree-five cyclic algebra over $E$ with field $ME$, fifth powering on $M$ and parameter $(2+i)/(2-i)$. The involution conjugates $E$, fixes $M$ and inverts the cyclic generator. Take the isometry group, trivial infinity, division units at $2+i$ over 5 and the standard lattice stabilizers elsewhere, including the full standard special stabilizer $J$ at 2. Write $w=(1+i)$. Use unitary normalization, geometric Frobenius and ordinary WD, retaining $N$.

The following are separate hypotheses from the [pinned research tree](https://github.com/jawest/langlands-atg/tree/e0ef142a089cc0ddc4f63697977eb3935ed146cc/research/reductive-reciprocity).

1. **Incidence.** Accept the numerical output of [403 Compute, §§1–4][C] *with* the trace, measure and building identifications needed to interpret it on the genuine division class space [403 Transfer, §§1–5][T]. The real incidence map has rank 402 on dimension 403. Its kernel has $H=T_{10}=-11$, $T_{11}=18$ for the sphere sums with repetitions. The constant has $D^*D=225$. A virtual rank without the comparison does not suffice.
2. **Forward transfer.** Use [Spectral Referee, §§4–6][S] and [Ratio Test, §§1–3][R]. The only character at this level is constant. A noncharacter supplies a simple regular conjugate-orthogonal cuspidal $\Pi$ of $\mathrm{GL}_5/E$, compatible with contragredients, split local JL and standard spherical transfer. Its complex angular exponents on $z/|z|$ are $4,2,0,-2,-4$. At $w$ it is unramified with zero monodromy and standard spectrum $1,u,u^{-1},v,v^{-1}$. For $x=u+u^{-1}$ and $y=v+v^{-1}$,
   $$
   H=3+4(x+y),\qquad D^*D=15+3H+T_{11}=8(2+x)(2+y).
   $$
   Use finite temperedness for regular polarized cuspidal base change [Caraiani, Th. 1.2](https://arxiv.org/pdf/1010.2188#page=2).
3. **Reverse transfer, only for uniqueness among candidates.** Use the simple-packet occurrence direction in [S] and the tempered induction and fixed line in [R]. A simple conjugate-orthogonal cusp with these infinity data, untwisted Steinberg over 5, spherical away from $2,5$ and the indicated unramified reciprocal type at $w$ supplies a standard-level division line. This includes the pure-space and global multiplicity assertions. Compare [Chen–Zou, Ths. 2.1, 2.6 and §§3–4](https://ems.press/content/serial-article-files/51452?nt=1) on the matrix side. No bare base change assertion implies this reverse statement.

The rational descent below uses only 1 and 2. Interpreting $\Pi$ as an arithmetic support uses separately the forward compatibility of [Arithmetic Referee][G]. No inverse reciprocity conjecture is used.

## 2. From the kernel to two descents

Every irreducible copy contributes its own fixed space preserved by $D^*D$. Positivity and the one-dimensional kernel select a single copy of multiplicity one. Reality makes its cyclic span stable by conjugation, hence self-dual by unitarity. The norm-one center has one class at full compact level. Indeed its split valuations are opposite, and Gaussian principality expresses the corresponding fractional ideal by a generator $a/\bar a$. At 5 the units are normal, so the local factor is a valuation character. Its fifth power is trivial on account of the center and its square by self-duality. Thus it is trivial. This argument of [T, §5] concerns the entire representation, not merely its Hecke eigenvalue.

It follows that $\Pi$ is self-dual by transfer and strong multiplicity one, and $\Pi^c=\Pi$ by conjugate duality. Its determinant is trivial by split central characters (split places have density one over $E$, and the determinant is quadratic). At both primes over 5 the transfer is untwisted $\mathrm{St}_5$. At $w$ the unordered pair of traces is $-2,-3/2$, whence
$$
 s_w\sim(1,-1,-1,z,z^{-1}),\qquad 2z^2+3z+2=0.
$$
In particular $z$ is neither a sign nor a root of unity, by nonintegrality of its rational trace.

Apply [Arthur–Clozel, *Simple Algebras, Base Change, and the Advanced Theory of the Trace Formula*, Ch. III, Ths. 4.2 and 5.1](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=217) with cyclic degree two. Use compatibility with restriction under local LLC, cf. [Harris, IHP notes, §5.3, p. 63](https://webusers.imj-prg.fr/~michael.harris/IHPcourse.pdf#page=63). There are precisely two cuspidal descents, exchanged by $\epsilon$. Their central characters are trivial on norms and differ by $\epsilon^5$. Call the determinant-one descent $P$, the other $P'=P\otimes\epsilon$. Duality fixes each by uniqueness with its determinant. They are tempered by restriction of local parameters. Both are orthogonal by self-duality and odd degree (the alternating type requires even rank).

* At infinity write $I_m=\mathrm{Ind}_{W_\mathbf C}^{W_\mathbf R}(z/|z|)^m$. Then $P_\infty=I_4\oplus I_2\oplus1$ in parameter notation. Each even induction has determinant sign. For $P'$ replace the last line by sign. The infinitesimal weights are $2,1,0,-1,-2$.
* Both have $\mathrm{St}_5$ at 5, of conductor exponent four, and are unramified at every other odd prime. At inert odd primes $P'$ negates the Satake eigenvalues of $P$.
* At 2 the inertia action factors through the ramified quadratic quotient and $N=0$. Choose a Frobenius in $W_{E_w}$, possible by total ramification. The quotient by inertia of $E_w$ is generated by this Frobenius and an involution commuting with it. Write $\eta,\zeta$ for the unramified characters with values $-1,z$ and write $e=\epsilon_2$ (conductor exponent two, $e(2)=1$, $e(-1)=-1$). The complete preliminary list for $P_2$ is
$$
 e^a,\quad \underbrace{\eta e,\ldots,\eta e}_{b},\quad
 \underbrace{\eta,\ldots,\eta}_{2-b},\quad
 \zeta e^c,\quad\zeta^{-1}e^c ,
 \qquad (a,b)=(0,0),(0,2),(1,1),\quad c=0,1.
$$
Indeed self-duality pairs the last two and determinant one imposes $a+b$ even. Let $r=a+b+2c$. The conductor exponents of $P,P'$ at 2 are $2r,2(5-r)$.

## 3. A global restriction on the six local extensions

Use [Arthur, *The Endoscopic Classification of Representations*, §§1.4–1.5, Ths. 1.5.1–1.5.2](https://doi.org/10.1090/coll/061) for split $\mathrm{Sp}_4$ with dual $\mathrm{SO}_5$. The simple generic parameter $P[1]$ has trivial global component group. Each restricted product of local packet members, spherical almost everywhere, occurs discretely with multiplicity one. These representations are cuspidal since a noncuspidal residual constituent has nonzero positive Langlands exponents at almost all places, incompatible with temperedness. At infinity take the holomorphic discrete series with Harish-Chandra parameter $(2,1)$, thus lowest $U(2)$ type $\det^3$ (scalar weight $k$ gives $(k-1,k-2)$). At 5 the principal Deligne parameter gives Steinberg, with Iwahori invariants. Take spherical elsewhere outside 2.

The rational central element $-I$ acts trivially on automorphic forms. Its real sign is $(-1)^6=1$, its Steinberg sign is trivial by construction, and it lies in all the other chosen hyperspecials. We now compute its dyadic sign. We use tempered Levi induction in Arthur §1.5 and the classical [Labesse–Langlands restriction description](https://doi.org/10.4153/CJM-1979-070-3) of $\mathrm{SL}_2$ packets. For the agreement of restriction and Arthur conventions see [Gee–Taïbi, §8.1, Th. 8.1.2 and its proof](https://www.numdam.org/article/JEP_2019__6__469_0.pdf#page=49) for $\mathrm{Sp}_4$. In particular this computation involves no inference of global Whittaker genericity from the parameter.

**Toral case $a=0$.** Induce from $\eta e^{b/2},\zeta e^c$ on the diagonal torus. Every constituent has central sign $(-1)^{b/2+c}$.

**Nontoral case $a=b=1$.** The three lines $\eta,e,\eta e$ are the adjoint of a dihedral two-dimensional parameter. To see this even at residue characteristic two, let $K/\mathbf Q_2$ be unramified quadratic, with involution $\sigma$. Take $\xi$ trivial on 2 and the Teichmüller units, given on $1+2t$ by
$$
 \xi(1+2t)=(-1)^{\mathrm{Tr}_{\mathbf F_4/\mathbf F_2}(h\bar t)},\qquad h^2+h=1.
$$
This is multiplicative modulo 4. Then $\xi^\sigma/\xi=e\circ N_{K/\mathbf Q_2}$ by the trace formula for the norm modulo 4, and $\xi(-1)=-1$. Induction gives an irreducible parameter $\tau$ with determinant $\eta e$ and traceless endomorphisms $\eta\oplus e\oplus\eta e$ (separate diagonal and off-diagonal matrices). Restrict the corresponding supercuspidal of $\mathrm{GL}_2$ to $\mathrm{SL}_2$. All constituents have central sign $-1$. Induce with $\zeta e^c$ along the Klingen Levi $\mathrm{GL}_1\times\mathrm{Sp}_2$. Its standard dual embedding adds the reciprocal pair, and $-I$ acts by $(-1)^{1+c}$.

In both cases the sign is $(-1)^{r/2}$. Consequently **$r=2$ is impossible**. As a check, the dyadic standard root number for an additive character of conductor zero is the same sign. The $r$ ramified factors contribute $W(e)^r$ with $W(e)^2=e(-1)$, and the unramified twists contribute squares or inverse pairs that cancel. The real product $i^5i^3$ and the Steinberg sign $(-1)^4$ are both positive. The proof by central characters avoids any need to pass from [Lapid, Th. 2 and the caution on p. 2](https://doi.org/10.1112/S0010437X03000034) directly to orthogonal $\mathrm{GL}_5$.

**Excluding $r=0$.** Choose a spherical member at 2. By strong approximation for $\mathrm{Sp}_4$, a nonzero tensor of the indicated lowest type and finite fixed vectors gives a nonzero holomorphic cusp form of genus two and weight three, Iwahori at 5 and full level elsewhere. Indeed restriction to the real component determines the right compact invariant function. Its local component at 5 is Steinberg. Use [Ibukiyama, revised *Dimension Formulas of Siegel Modular Forms of Weight 3*, p. 8, Th. 2.5 and the preceding description](https://math.ou.edu/~rschmidt/dimension_formulas/papers/weightthreeprocrevised.pdf#page=8). At $p=5$, the symbols for $-1,-3$ are $1,-1$. The Steinberg dimension is
$$
 1+\frac{4\cdot124}{2880}-\frac{7\cdot16}{576}
 -\frac{8}{24}-\frac49-\frac15=0 .
$$
This is the precise numerical dimension input used here. The table after Th. 2.3 also lists zero for the full Iwahori space. There is a source-control issue with using its displayed formula instead. Reading the $p=5$ correction there as $+1/5$ gives $936/2880-13\cdot36/288+2-1/2+1/5=2/5$, inconsistent with the table. No correction to that expression is needed for the Th. 2.5 calculation. If withholding the quoted Steinberg dimension, retain also the spherical alternative of standard conductor $625$.

## 4. The surviving rational types and a common classical level

We have $r=4$. Thus $N(P)=2^8 5^4$, $N(P')=2^2 5^4$. Here $N(\cdot)$ denotes global standard conductor. In the table entries are direct sums, with $N_{\rm WD}=0$ at 2.

| Type | $P_2$ | $P'_2$ | $L_2(s,P)^{-1}$, $X=2^{-s}$ |
|---|---|---|---|
| A | $1,\eta e,\eta e,\zeta e,\zeta^{-1}e$ | $e,\eta,\eta,\zeta,\zeta^{-1}$ | $1-X$ |
| B | $e,\eta,\eta e,\zeta e,\zeta^{-1}e$ | $1,\eta e,\eta,\zeta,\zeta^{-1}$ | $1+X$ |

The ordinary coefficient on **inertia invariants** separates the types. Both restrict to exactly the same Gaussian WD object, including monodromy. The alternative in B cannot be dismissed by simultaneous diagonalization in a maximal torus of $\mathrm{SO}_5$. The three distinct quadratic lines each have odd multiplicity. The component groups in $\mathrm{SO}_5$ have orders two and four respectively, from the determinant-one condition on $\mathrm O(1)\times\mathrm O(2)$ or $\mathrm O(1)^3$, with connected reciprocal-pair factor. The global multiplicity-one statement is per tensor.

A common holomorphic space is
$$
 S_3\big(\Gamma(4)\cap B(5)\big)
$$
where $\Gamma(4)$ is principal in $\mathrm{Sp}_4(\mathbf Z)$ and $B(5)$ upper flag level modulo 5 in a symplectic flag basis. To prove this it suffices to select **one** dyadic constituent.

* In A the inducing characters are trivial on principal units modulo 4, so a section supported on the Borel times the principal compact works. Even the Siegel subgroup $C=0\bmod4$ with character $e(\det D)$ works, since this is multiplicative there and agrees on the intersection with the Borel.
* In B, $\tau$ has conductor exponent four by unramified induction from a character of exponent two. By [Casselman, *On some results of Atkin and Lehner*, Th. 1](https://eudml.org/doc/162394) take a $\mathrm{GL}_2$ newvector at 16. It is invariant under matrices integral invertible with lower left entry in $16\mathbf Z_2$ and lower right entry $1\bmod4$, by scalar adjustment using the central character of conductor exponent two. Conjugating the principal subgroup modulo 4 by $\mathrm{diag}(1,4)$ embeds it in this stabilizer. Thus some $\mathrm{SL}_2$ constituent has principal invariants modulo 4. A Klingen section on the parabolic times the principal compact now works since the Levi projection of the intersection is principal modulo 4. Tempered induction is semisimple and one constituent retains the vector.

This bound is for classical $\mathrm{Sp}_4$ level. It does not equate standard conductor with paramodular level. There is also a local spin test. With similitude one, A has a spin lift with eigencharacters $d,d^{-1},f,f^{-1}$ where $df=\eta e$, $d/f=\zeta e$. Choose $d$ unramified with $d^2=\eta\zeta$. This gives conductor exponent four. In B take $\tau_0=\tau\otimes\nu$ with $\nu$ unramified and $\nu^2=\zeta/\eta$. The symplectic lift $\tau_0\oplus\tau_0^\vee$ has conductor exponent eight. Indeed removing the symplectic line from its exterior square gives the adjoint triple plus $\det\tau_0$ and its inverse. These are local constructions, with no assertion of a global spin normalization.

## 5. Uniqueness without specifying the irrational pair

Assume also reverse transfer in §1. Among tempered self-dual cuspidal representations of $\mathrm{GL}_5/\mathbf Q$ with determinant one, the infinity and Steinberg data of §2, and no other odd ramification, impose only the following at 2.

* Restriction to $E_w$ is unramified with $N=0$ and has eigenvalue $-1$.

Then there is **exactly one** such representation. Indeed its quadratic base change stays cuspidal (a quadratic self-twist contradicts the determinant). It is conjugate self-dual of positive parity. For example at the real place the central angular line is trivial and occurs once, forcing positive sign for the polarized regular parameter. Equivalently the plus Asai representation for the restriction of an orthogonal parameter decomposes by interchange into the symmetric square and the quadratic twist of the alternating square, with the symmetric invariant in the plus part. At $w$ orthogonality and determinant one give the requisite reciprocal type, even with repeated signs. This is a tempered torus induction parameter on the unitary side with trivial middle character and unramified outer characters, so the spherical constituent in [R, §2] is available. All the other level conditions hold by unramified transfer, the prescribed infinity data and split JL. Reverse transfer now supplies a kernel vector since $-1$ kills the incidence norm. Distinct base changes would give distinct supports on this line, impossible by the irreducible-copy argument. Finally the determinant-one descent is unique.

Thus A and B cannot both occur globally with the specified conditions. This is a characterization by a global search space. Neither numerical agreement at 2 alone nor the existence of arbitrary forms at the displayed classical level proves a match. In particular the two Gaussian special-vertex tensors of [R] are not the two rational descents and do not select A versus B.

## 6. Obstructions to smaller sources

A normalized fourth symmetric power of a two-dimensional parameter has spectrum $1,t,t^{-1},t^2,t^{-2}$ after division by the square of its determinant. Even allowing a scalar twist, self-duality with this particular spectrum forces that scalar to be one. Indeed the scalar has fifth power one, and the repeated eigenvalue $-1$ must map under reflection $x\mapsto d^2/x$ about the scalar $d$ to a repeated eigenvalue. Thus $d^2=1$. Now $t=-1$ would give residual pair trace 2 and $t^2=-1$ would give 0. Neither works. A ramified two-dimensional source does not help since after restriction its projective inertia must be trivial by projective faithfulness, and the same Frobenius argument applies. Induction from a character of a degree-five extension with ordinary local induction is excluded by the full Jordan block at 5.

There is a stronger geometric test. Suppose the semisimple orthogonal determinant-one arithmetic realization over $E$ has WD compatibility at 5 and $w$, at a coefficient prime away from 2 and 5. Its algebraic monodromy is **all of $\mathrm{SO}_5$**. Indeed the connected reductive component contains a regular unipotent from inertia at 5 (take a power to enter the identity component). Complete reducibility and its single Jordan block force irreducibility already on this component. Its connected center acts by scalars, hence trivially. The simple Lie factors act by a tensor product of prime dimension five, so only one acts. Of the simple types of rank at most two, $A_2$ has no five-dimensional irreducible and $G_2$ is too large. Type $B_2=C_2$ gives the full group. For $A_1$ the image is the fourth symmetric power of $\mathrm{SL}_2$, self-normalizing in $\mathrm{SO}_5$ by innerness of its automorphisms and Schur's lemma. This contradicts the Frobenius test above even for disconnected monodromy. This proof needs the stated arithmetic input, unlike the rational automorphic descent.

## 7. Exact controls

The following Python checks the finite alternatives and the independent dimension substitution. It does not compute a trace transfer or certify a spectrum.

~~~python
from fractions import Fraction as Q
from itertools import product
x,y = -2,Q(-3,2)
H,T = 3+4*(x+y),8*x*y+4*(x+y)+8
assert (H,T,15+3*H+T)==(-11,18,0)
assert 1+Q(4*124,2880)-Q(7*16,576)-Q(8,24)-Q(4,9)-Q(1,5)==0
assert Q(936,2880)-Q(13*36,288)+2-Q(1,2)+Q(1,5)==Q(2,5)
out=[]
for a,b,c in product(range(2),range(3),range(2)):
    r=a+b+2*c
    if r%2: continue
    sign=(-1)**(b//2+c) if not a else (-1)**(1+c)
    assert sign==(-1)**(r//2)
    if sign==1 and r:
        out.append((a,b,c,2**(2*r)*625,2**(10-2*r)*625,(-1)**a))
assert out==[(0,2,1,160000,2500,1),(1,1,1,160000,2500,-1)]
# Write t = u + v*h over F2. Tr(t)=v and Tr(h*t)=u+v.
for u,v in product(range(2),repeat=2):
    sigma=(u^v,v)
    assert (sigma[0]^sigma[1])^(u^v)==v
print(out)
~~~

The missing datum for the local decision is the rational standard Euler factor at 2, or equivalently the Frobenius sign on the invariant line. Recovering it requires information beyond restriction to the Gaussian local Weil group. A search for a classical representative should verify the global conditions in §5 on its standard transfer before using that coefficient.

[C]: https://github.com/jawest/langlands-atg/blob/e0ef142a089cc0ddc4f63697977eb3935ed146cc/research/reductive-reciprocity/FIELD-CUT-U5-403-COMPUTE.md
[T]: https://github.com/jawest/langlands-atg/blob/e0ef142a089cc0ddc4f63697977eb3935ed146cc/research/reductive-reciprocity/FIELD-CUT-U5-403-TRANSFER.md
[S]: https://github.com/jawest/langlands-atg/blob/e0ef142a089cc0ddc4f63697977eb3935ed146cc/research/reductive-reciprocity/FIELD-CUT-U5-SPECTRAL-REFEREE.md
[R]: https://github.com/jawest/langlands-atg/blob/e0ef142a089cc0ddc4f63697977eb3935ed146cc/research/reductive-reciprocity/FIELD-CUT-U5-RATIO-TEST.md
[G]: https://github.com/jawest/langlands-atg/blob/e0ef142a089cc0ddc4f63697977eb3935ed146cc/research/reductive-reciprocity/FIELD-CUT-U5-ARITHMETIC-REFEREE.md
