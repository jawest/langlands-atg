# Gaussian division unitary groups in odd prime degree

## Mass, stabilizers and tensors at two finite levels

Let $E=\mathbf Q(i)$, $n=2m+1$ an odd prime, $p\equiv1\bmod4$ a prime and $p=\pi\bar\pi$. Take $H=U(I_n)$ and $G=U(D,*)$ for a degree-$n$ division algebra over $E$ with positive involution of the second kind and invariants $1/n,-1/n$ at the primes over $p$, zero elsewhere. Either choice of orientation works. Identify $G_p$ with $D_{(\pi)}^\times$. At every other finite place use the lattice stabilizer of the standard Gaussian lattice on $H$, transported to $G$ by local similarity. Indeed in odd dimension scaling alters the determinant by any desired local norm class, so local Hermitian classification applies even at 2 ([Jacobowitz](https://doi.org/10.2307/2372982)). Choose integral identifications almost everywhere. At $p$ take $K_p=\mathcal O_D^\times$ and on $H$ take $\mathrm{GL}_n(\mathbf Z_p)$. Denote the resulting division level by $K$ and its first principal variant at $p$ by $K'$ with $K'_p=1+\mathfrak P_D$, the radical level.

Write $\chi=\chi_{-4}$, with $\chi^j$ the **primitive** character, trivial for even $j$. Define
$$
 M_n=2^{-n}\prod_{j=1}^n|L(1-j,\chi^j)|,\qquad
 h=4M_n\prod_{j=1}^{n-1}(p^j-1),\qquad
 A=(p^n-1)/4,\quad B=(p-1)/4.
$$

**Classical conclusions.** Giving the compact real group and each indicated finite level volume one, the matrix mass at the standard level is $M_n$, the division mass at $K$ is $h/4$, and the division class numbers at $K,K'$ are $h,hA$. The stabilizers at these two levels are exactly $\mu_4$ and $1$, respectively. For a compact irreducible $\tau_\lambda$ of dominant integral highest weight $\lambda$, put $d=\dim\tau_\lambda$, $s=\sum\lambda_i$. The following counts are of full automorphic tensors with that real component, **weighted by automorphic multiplicity**, each local representation counted once regardless of fixed-space dimension.

| Level | Tensor count | Dimension after taking the real multiplicity space and level invariants |
|---|---:|---:|
| $K$ | $hd\,\mathbf1_{4\mid s}$ | $hd\,\mathbf1_{4\mid s}$ |
| $K'$ | $hd(B+(A-B)/n)$ | $hdA$ |

Of these, at $K$ subtract one character exactly for constant $\lambda=(a,\ldots,a)$ with $4\mid a$. At $K'$ subtract $B$ for constant $\lambda$ and zero otherwise. Section 5 states exactly what turns the counts into **distinct** tensors. The class numbers and weighted formulas require neither endoscopy nor a division packet theorem.

For existence one may take a prime $q\equiv3\bmod4$, $q\equiv1\bmod n$, $p^{(q-1)/n}\ne1\bmod q$. Over $\mathbf Q(\mu_n)$ adjoining $\sqrt[n]p$ has degree $n$ by valuations, even for $p=n$, and adjoining $i$ gives a disjoint quadratic extension. Chebotarev applied to an element nontrivial on both extensions and fixing the base gives such $q$. Let $L$ be the compositum of $E$ and the degree-$n$ subfield of $\mathbf Q(\mu_q)$, and $\sigma$ the restriction of $p$-powering on the cyclotomic factor. Use $u x=\sigma(x)u$, $u^n=\pi/\bar\pi$, $x^*=\bar x$ on $L$, $u^*=u^{-1}$. The complex shift matrix with unitary wrap gives positivity. The valuations at the unramified degree-$n$ places over $p$ give the two invariants. At $q$ the parameter reduces to the circle of order $q+1$ prime to $n$, hence is an $n$th power by Hensel. Other unramified units are norms. At $p=5$ take $q=7,11,43$ in ranks $3,5,7$, giving power residues $4,3,16$.

## 1. Matrix mass and a dyadic verification

The matrix double cosets classify the genus of $\mathbf Z[i]^n$ by intersecting the adelic lattices with the rational space. The class group is trivial. [Jürgens–Zimmermann, equations (5)–(6), Proposition 4.2 and Corollary 4.3, pp. 14–15](https://arxiv.org/pdf/1512.03297#page=14) ([published paper](https://doi.org/10.1016/j.jnt.2017.01.004)) give $M_n$ directly. The odd-rank ramified correction $\lambda_2$ is one. Equivalently
$$
 M_n=\prod_{j=1}^n\frac{(j-1)!\,L(j,\chi^j)}{\pi_{\rm circ}^j},
$$
where $\pi_{\rm circ}$ is the circular constant. In particular $\zeta(2j)$ includes its factor at 2.

Here is an independent local check using the invariant form dual at the identity to the skew-Hermitian basis $iE_{jj}, E_{jk}-E_{kj}, i(E_{jk}+E_{kj})$ for $j<k$ in the last two families. At odd $l$ the volume is $\prod_{j=1}^n(1-\chi(l)^j l^{-j})$ by smooth reduction and the finite general linear and unitary group orders. The real volume is $\prod_{j=1}^n 2\pi_{\rm circ}^j/(j-1)!$ by the last-column sphere fibrations, whose complementary basis maps to an orthonormal tangent basis.

At 2 put $O=\mathbf Z_2[i]$, $\varpi=1+i$, $J=U(I_n)(\mathbf Q_2)\cap\mathrm{GL}_n(O)$. For $a\ge1$ count matrices $R$ modulo $2^a$ satisfying
$$
 R^*R\equiv I\bmod 2^a,\qquad (R^*R)_{jj}\equiv1\bmod 2^{a+1}.
$$
The second congruence is independent of lifts since traces are even. Each solution lifts to exactly $2^{n^2}$ solutions at the next step. Indeed replace $R$ by $R(I+2^aY)$ with $Y$ modulo 2. The off-diagonal pair equations prescribe $Y_{jk}+\bar Y_{kj}$, costing $n(n-1)$ binary conditions. The diagonal corrections divided by $2^{a+1}$ are
$$
 \Re Y_{jj}+\mathbf1_{a=1}\sum_k |Y_{kj}|^2\bmod2.
$$
The error involving $R^*R-I$ in the linear term vanishes by even trace. At $a=1$ the diagonal variable left is $\Im Y_{jj}$, otherwise $\Re Y_{jj}$. Thus these cost $n$ more conditions and infinite lifting is valid.

Modulo 2 every unitary matrix is uniquely $C(I+\varpi X)$ with $C$ binary orthogonal and $X$ symmetric binary, using binary lifts. The characteristic vector of the dot product is the all-ones vector, anisotropic in odd rank. Its perpendicular gives the full $\mathrm{Sp}_{2m}(2)$ of choices for $C$. The extra norm equations become
$$
 \sum_{k\ne j}X_{kj}=(1-\mathrm{wt}(C_j))/2\bmod2
$$
for columns $C_j$. Indeed the cross term contributes $2X_{jj}$ and the quadratic term $2\sum_k X_{kj}$ modulo 4. The right sides sum to zero since the squared length of the column sum is $n$ modulo 4 by odd row sums, and cross products are even. The complete graph incidence map has rank $n-1$. For $a\ge2$ the congruence kernel has volume $2^{-an^2}$ by logarithm on $2^a$ times the skew lattice, with unit Jacobian. Hence
$$
 |J|_\omega=|\mathrm{Sp}_{2m}(2)|\,2^{n(n+1)/2-(n-1)-n^2}
 =2^{1-n}\prod_{j=1}^m(1-2^{-2j}).
$$
For rank three this gives 96 liftable residues modulo 2, volume $3/16$. Counting all naive unitary residues would overcount by four.

These volumes give Tamagawa number 2 on multiplying by the published mass. Here the determinant character lattice carries the quadratic action, so one uses local convergence factors $L_l(1,\chi)$ and the global divisor $L(1,\chi)$, with no rational split character. This check uses no identification of the full dyadic stabilizer with a named parahoric.

## 2. Changing the split place and removing the mass weights

[Kottwitz, *Tamagawa numbers*, Annals 127 (1988), 629–646](https://annals.math.princeton.edu/1988/127-3/p05) gives invariance under inner twist. Here an isomorphism of algebras with involution over the algebraic closure respecting the oriented center induces the inner twist, and the top form descends unchanged since inner automorphisms have determinant one. Convergence factors agree. To compare volumes at $p$ use the reduced trace pairing on the Lie algebra, which becomes the ordinary trace pairing after splitting. The matrix lattice has unit discriminant. The division lattice decomposes into $n$ grades $\Pi^j\mathcal O_{p^n}$, $0\le j<n$, for the unramified field of degree $n$, with $\Pi^n=p$ and Frobenius action or its inverse. Grade zero pairs unimodularly, and every nonzero grade pairs with the opposite grade by $p$ times a unimodular twisted trace. Thus the discriminant valuation is $n(n-1)$, so its additive volume relative to matrices is $p^{-n(n-1)/2}$. On units the multiplicative form has the same density as its additive value at 1 since left multiplication has unit determinant. The unit fraction is $1-p^{-n}$. The ratio of matrix compact volume to division compact volume is therefore
$$
 \frac{\prod_{j=1}^n(1-p^{-j})}{p^{-n(n-1)/2}(1-p^{-n})}
 =\prod_{j=1}^{n-1}(p^j-1).
$$
This proves the division mass without scalar orbital integrals.

A rational stabilizer is finite by discreteness and compactness including infinity. An element of order $b$ generates $E(\zeta_b)$ inside $D$, of degree dividing $n$ by the centralizer theorem. For $4\nmid b$ this degree is $\phi(b)$ since the cyclotomic field is unramified at 2. For $4\mid b$ it is $\phi(b)/2$, even unless $b=4$. Thus only $\mu_4$ survives, and all four elements belong to every conjugate of $K$. Only 1 survives $K'$ because $p$ is odd. This proves both class numbers by the mass sum. The argument through this point works in odd composite division degree with the same local maximal-order structure.

## 3. Why each exterior fixed space is a line

At odd primes off $p$ use ordinary hyperspecial commutativity. At 2 the following direct argument works for all odd ranks. Use a Hermitian pairing linear in the first variable. In any self-dual lattice of odd rank, reduction modulo $\varpi$ gives a nonsingular symmetric binary form with anisotropic characteristic vector $z$ (split off norm-one lines until an alternating remainder). Even norms reduce to $z^\perp$. A primitive isotropic vector therefore has an even partner pairing to one, which can be made isotropic by subtracting half its norm times the vector. Local classification gives Witt index $m$, and iteration gives an integral Witt basis with residual line determined by the determinant class.

For distinct self-dual lattices $L,M$ choose minimal $a>0$ with $\varpi^aM\subset L$, so $\bar\varpi^aL\subset M$. The two maps reduce to nonzero adjoints, the second with totally isotropic image. Thus the first cannot kill $z_M^\perp$, for then the second would land in the anisotropic characteristic line. Choose even $x\in M$ with $v=\varpi^a x$ primitive in $L$. Take an even partner $w$ in $L$ pairing to one. To make $w+tv$ isotropic solve
$$
 h(w,w)/2+t+t^2 h(v,v)/2=0.
$$
Here $h(\ ,\ )$ denotes the local form. The quadratic coefficient is even since $x$ is even, so Hensel applies. Rescale the resulting partner to pairing one and again call it $w$. Now $y=\bar\varpi^a w$ pairs to one with $x$ in $M$. Replace $x$ by $x-h(x,x)y/2$. This gives the same rational hyperbolic plane in the two lattices with paired exponents $a,-a$. Iterate on the perpendicular spaces. The integral plane swaps and diagonal units show every double coset equals its inverse. Inversion therefore proves commutativity and irreducible fixed spaces have dimension at most one. This is the odd-rank version of [the dyadic audit §1](https://github.com/jawest/langlands-atg/blob/031c53da32c77a8325af5c06b9ee9541a20f25c2/research/reductive-reciprocity/FIELD-CUT-U5-DYADIC-AUDIT.md).

## 4. A count per local type

At fixed real type take the multiplicity space for $\tau_\lambda$ in the right regular representation, with standard finite invariants away from $p$. On restriction to $K_p$ this is $h$ copies of the compact induction from $\mu_4$ of the scalar character $z\mapsto z^{-s}$, each repeated $d$ times. Indeed decompose using the $h$ double cosets and apply Peter–Weyl to the real factor of each diagonal $\mu_4$ quotient. Equivalently a local irreducible $\eta$ of $K_p$ occurs with multiplicity
$$
 hd\dim\eta\ \mathbf1_{\eta(z)=z^{-s}I\ (z\in\mu_4)}.
$$
This also proves a formula at arbitrary radical powers by retaining only the types trivial on that power.

Each irreducible of $D_{(\pi)}^\times$ restricts to a single orbit of such types with multiplicity one. In fact it is finite dimensional by admissibility and compactness modulo center with scalar central action. The inertia subgroup modulo $K_p$ is infinite cyclic. Extend a type by choosing an intertwiner for a generator, with no relation to impose. The residual multiplicity space is an irreducible representation of that cyclic quotient, a line. This proves the assertion by the isotypic decomposition. Thus the displayed formula counts tensors per orbit with automorphic multiplicities, by §3. It does not fix the uniformizer eigenvalue.

At $K'$ the types are characters of $\mathbf F_{p^n}^\times$, permuted by Frobenius. Exactly $A$ satisfy the central condition, including $B$ fixed ones because fixed characters factor through norm, whose restriction to $\mu_4$ is the invertible $n$th power. All remaining orbits have length $n$. This proves the table and explains why counting vectors gives the wrong tensor answer here.

For the character subtraction, automorphic characters factor through reduced norm. Any automorphic character is trivial on the derived adèles by strong approximation away from an auxiliary split place (where $\mathrm{SL}_n$ is perfect). Local reduced norms to the norm-one torus $T$ are onto. Rational surjectivity follows by the Hasse principle for the simply connected special unitary kernel applied to the fibre. See Platonov–Rapinchuk, *Algebraic Groups and Number Theory*, Theorems 7.12 and the Hasse principle in Chapter 6. The torus has one finite class at maximal compact since split valuations can be removed by $x/\bar x$ using Gaussian principality. Its integral rational units are $\mu_4$. At $K'$ the norm image at $p$ is $1+p\mathbf Z_p$ by residue norm and the unramified subfield norm on principal units. Thus for real type $\det^a$ one needs exactly a residue character restricting to $z^{-a}$ on $\mu_4$, giving $B$ possibilities. Each extends uniquely with the given real type and other unit conditions by the one-class assertion. At $K$ only the trivial residue character is allowed. Each automorphic character occurs once.

There is a useful refinement. Prescribe a central character with real exponent $s$, trivial on the other finite units and given on scalar units at $p$ by a residue character $\xi$ with $\xi(z)=z^{-s}$ on $\mu_4$. Again this determines the global central character uniquely. Replace $A$ by $(p^n-1)/(p-1)$ and $B$ by $\#\{\nu\in\widehat{\mathbf F_p^\times}:\nu^n=\xi\}$ in the $K'$ row. The first number counts extensions of $\xi$, the second counts Frobenius-fixed ones. For constant weight the latter is also the character subtraction, since $n$ is invertible modulo 4. For example at $p=13,n=3,s=0$ there are three fixed types for trivial $\xi$ and none for a character of order three. The orbit counts are 63 and 61 respectively, before multiplication by $hd$. This tests the difference between fixing the center and merely satisfying its rational-unit condition.

## 5. How much spectral comparison is needed?

The minimal additional assertion for the unweighted formulas is multiplicity at most one on the indicated tensors. Here is a sufficient input list and reduction, keeping the status of the comparison visible.

1. Use the **individual compact trace comparison** with division tests in the indicated level corner and arbitrary common exterior tests, as developed in [Prime uniform §5](https://github.com/jawest/langlands-atg/blob/031c53da32c77a8325af5c06b9ee9541a20f25c2/research/reductive-reciprocity/FIELD-CUT-PRIME-UNIFORM.md) and [the quintic spectral audit §§2–5](https://github.com/jawest/langlands-atg/blob/031c53da32c77a8325af5c06b9ee9541a20f25c2/research/reductive-reciprocity/FIELD-CUT-U5-SPECTRAL-REFEREE.md). More precisely the input is equality of ordinary traces for matching functions including the unit neighborhoods and rational orbital measures. Use this as an explicit comparison hypothesis wherever its proof is not taken over, in particular for varying $p$. A scalar uniformizer determines only the $n$th power of the value of an unramified division character on a division uniformizer. Thus an argument with just the unit test needs an additional uniqueness step below.
2. On the matrix group one needs multiplicity at most one for representations with discrete split component at $p$. One may use [Chen–Zou, Theorems 2.1, 2.6, 3.1, 3.3–3.4 and Proposition 4.1](https://ems.press/content/serial-article-files/51452?nt=1), including their stated quasi-split dependencies on pp. 4771–72, and [Mínguez, Corollaire 6.3(2)](https://arxiv.org/pdf/0709.4384#page=19). This step does not use classification on a division algebra.

For clarity, take the entire corner in (1), including reduced valuation translates. By [Badulescu §§2.2–2.8](https://arxiv.org/pdf/0704.2920#page=7), the unitary GL list on the regular elliptic set reduces in prime degree to discrete representations and determinant characters. Proper inductions vanish there, complementary pairs have even degree and a single Speh has degree equal to base degree times length. Ordinary JL has positive sign here, and determinant transfers by reduced norm. Weyl integration gives the corresponding local trace rule. On projecting first to the chosen levels and real type all surviving contributions have nonnegative integral weights. The matrix test has some compact open bi-invariance, so only a finite list occurs. Independence of irreducible traces on the projected Hecke algebra then gives individual multiplicities. An exterior collision of a character and discrete antecedent is impossible because a determinant component at another split prime forces a global determinant by strong approximation off that prime. Two discrete antecedents for the same full tensor coincide by local JL.

In fact at $K$ the **unit alone** suffices for an upper bound if one also uses uniqueness of the matrix discrete antecedent from its exterior. For this, a discrete component forces simple generic support as follows. Write the weak GL support as $\boxplus_i\Pi_i[d_i]$. In Chen–Zou Case U1 take $r=n+1$, upper dimension $2n+4$. The abstract theta lift occurs discretely and belongs to the upper class adding length $n+4$ with the prescribed twists. At the split place the type-II formula retains an essentially discrete entry of degree $n$ up to dual and twist, adding only characters. In the upper split packet description the old entries are shifts of essentially discrete Langlands entries of the $\Pi_{i,p}$ and the new string contributes only characters. Indeed a generic unitary GL cusp component is a product of discrete factors and complementary pairs. Applying length $d_i$ gives Spehs and complementary pairs of Spehs, with irreducible unitary product and union of Langlands lists by the unitary product theorem and multisegment classification ([Zelevinsky §§7, 9](https://www.numdam.org/item/ASENS_1980_4_13_2_165_0/), [Mok §§2.2–2.5](https://arxiv.org/pdf/1206.0882#page=28)). Consequently some $\deg\Pi_i\ge n$, forcing a single $\Pi[1]$. This argument uses whole Deligne entries. Chen–Zou Theorem 2.6 now gives multiplicity at most one, and cofinite data determine the simple support by GL strong multiplicity one. Its split localization is unique. Thus at $K$ the entire exterior has total multiplicity at most one, even without separating the roots locally. At $K'$ the same exterior argument works with the projector onto **one residue character**, since its local dimension is one whenever present by §4. This needs matching for those projectors, not arbitrary division tests. All these unweighted implications retain the stated inputs. No claim about different weak supports is necessary for the counts.

## 6. Numerical tests

Here $p=5$, $\lambda=0$. Tensor columns include the single character and use multiplicities unless §5 is invoked.

| $n$ | $M_n$ | $K$ classes and tensors | $K'$ classes | $K'$ tensors |
|---:|---:|---:|---:|---:|
| 3 | $1/384$ | 1 | 31 | 11 |
| 5 | $1/73728$ | 403 | 314743 | 63271 |
| 7 | $61/148635648$ | 595179013 | 11624441302903 | 1661144625283 |

The standard matrix class alone gives $1/(4^n n!)$, exhausting rank three. At rank five the difference is exactly $1/(4\cdot46080)$, the extra Gaussian line plus Gaussian $E_8$ contribution in the quintic audit §6. In rank seven the new adjacent factors are $|\zeta(-5)|=1/252$ and $|L(-6,\chi)|=61/2$. The following exact check uses the Euler numbers for odd indices and Bernoulli numbers for even ones.

~~~python
from fractions import Fraction as F
from math import prod, factorial
p = 5
values = [F(1,2), F(1,12), F(1,2), F(1,120), F(5,2), F(1,252), F(61,2)]
for n, q in [(3,7), (5,11), (7,43)]:
    assert q%4 == 3 and (q-1)%n == 0 and pow(p,(q-1)//n,q) != 1
    M = prod(values[:n])/2**n
    if n == 5:
        assert M-F(1,4**n*factorial(n)) == F(1,4*46080)
    h = 4*M*prod(p**j-1 for j in range(1,n))
    A, B = (p**n-1)//4, (p-1)//4
    assert h.denominator == 1 and (A-B)%n == 0
    print(n, M, h, h*A, h*(B+(A-B)//n))
~~~

The rank-three standard level leaves zero noncharacters, while radical level one leaves ten with multiplicities. In particular the large class number at the deeper level cannot be read as a tensor count even in the smallest example.
