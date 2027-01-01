# Ordinary monodromy of definite unitary lifts from a line

## The middle of a long character string

**Result.** The ordinary Deligne blocks of a nonarchimedean lift from a line have a very short list. In rank four the only nonzero case is a three-dimensional block, and both source lines give it on the same target. In rank five one of the two lines gives exactly a middle double block. For each global choice one polarized geometric section realizes **all** its ordinary Frobenius-semisimplified standard WD classes over the CM field simultaneously, including above the coefficient prime. In fact the construction works for every target rank at least three. The rank-four example shows why the section with just these local invariants does not recover automorphic occurrence.

The starting point is [Compact Wu Extension, §§1–4, 8][W], with [the analytic review, §§5–7][F]. The pinned §8 spells out rank four. For rank five we give an explicit specialization of its general theorem. We use the stated global theta result when speaking of occurrence, including its analytic inputs for exhaustion and multiplicity. Neither the local calculation nor the construction of a section requires that exhaustion. No arithmetic Langlands conjecture is assumed.

### 1. Conventions and the local rule

Let $E/F$ be CM over totally real, $\omega=\omega_{E/F}$, $\nu=|\cdot|_E$, and $H$ Hermitian of dimension $n\ge3$, definite at infinity. Use unitary characters $\lambda,\beta$ of $E$ restricting to $\omega,\omega^{n-1}$ on base idèles. Write $\delta$ for the trace-zero choice in [W], $\psi$ for its base character, and $W_a=\langle\delta a\rangle$ for the skew source. Use the oscillator quotient with source character $\rho$ given by
$$
 \rho(x/x^c)=\Phi(x)=\beta(x)\lambda(x)^{n-1},
 \qquad (\chi_V,\chi_W)=(\lambda^n,\lambda).
$$
Thus $\Phi\chi_V^{-1}\chi_W=\beta$. At a nonsplit finite $v$ suppress local subscripts and set
$$
 t_v=\omega_v(a),\qquad u_v=\omega_v((-1)^{n(n-1)/2}\det H),\qquad
 b_v=\epsilon(1/2,\beta/\lambda,\psi_v(\mathrm{Tr}_{E_v/F_v}(\delta\,\cdot))).
$$
Here $E_v$ denotes the local field above $v$. Use the ordinary LLC restricted to this field, in unitary normalization. Write $S_j$ for the dimension-$j$ **Deligne** representation, with one nilpotent block, and $P_x=\lambda\nu^x\oplus\lambda\nu^{-x}$ with zero nilpotent. The separated parameter is
$$
 D_0=\beta\ \oplus\ \bigoplus_{j=0}^{n-2}\lambda\nu^{(n-2)/2-j}
$$
with zero nilpotent even at repeated characters.

| Target | Condition | Ordinary standard WD |
|---|---|---|
| 4 | $\beta=\lambda$ and $u_v=-1$ | $\beta\oplus\lambda S_3$ |
| 4 | otherwise | $D_0$ |
| 5 | $t_vu_v b_v=-1$ | $\beta\oplus P_{3/2}\oplus\lambda S_2$ |
| 5 | $t_vu_v b_v=+1$ | $D_0$ |
| split, any rank | first projection | $D_0$, dual on the other side |

Equality here is equality of whole local characters. The singleton always remains separate in the displayed model. In the first row there is no canonical choice of which of two locally equal central lines belongs to the triple. For larger even ranks use the rank-four rule, retaining the other pairs $P_2,\ldots,P_{(n-2)/2}$ separately. For all odd ranks use the rank-five rule with just the available outer pairs $P_{3/2},\ldots,P_{(n-2)/2}$, none in rank three.

### 2. Why these are the actual nilpotents

Use [Atobe–Gan, §§2.1–2.2, 2.10, Ths. 4.1, 4.3 and 4.5, pp. 11–14][A] for the local theta lift of a **tempered source**, here the character of the compact line. Their source dimension is 1, their $m$ is our target dimension, $\epsilon_0=0$, and $\phi=\Phi$. All applications are over nonarchimedean local fields of characteristic zero. The source central component sign is $t_v$ by their Desideratum 3.1(6) and the positive skew tower with anisotropic line $\langle\delta\rangle$. Their $\psi_2^E$ takes the full trace with $\delta$, since the subscript multiplies the half-trace by two. See also [Ichino §§2.1–2.2 and proof of Lemma 8.3][I] for the same specialization in the positive setting. A change of $\delta$ to $d\delta$ with fixed skew form changes $t_v$ by $\omega_v(d)$ and in odd rank changes $b_v$ by the same sign.

We use the ordinary local parameter assertions in [A], with the LLC conventions of its Appendices B and D. For the local unitary correspondence on both spaces compare [Chen–Zou, Ths. 2.5.1 and 2.5.3][Z]. This use of local theta and LLC does not require non-tempered inner Arthur packet comparisons. In particular one should not apply Ichino's positive-space Lemma 8.3 by itself to the negative tower.

**Even target.** In [A] $\kappa=1$. The chain can only reach 1, and reaches it exactly if $\Phi=\chi_V$, i.e. $\beta=\lambda$. Otherwise the index is $-1$, first occurrences are $2,2$, and Th. 4.3(2),(4) starts with $\beta\oplus\lambda$ and adds the outer pairs. In the equality case the indices are $0,4$. The down sign in Th. 4.1(2) is $\eta(z_\phi+e_1)=+1$ because $z_\phi=e_1$. Thus changing the skew line does **not** change the down tower. On the positive tower Th. 4.3 again starts the computation at dimension two with $\lambda\oplus\lambda$. On the negative tower at dimension four, $l=4-1-2=1$ and the multiplicity of $\chi_V S_1$ is one. Th. 4.5(1) gives $\beta\oplus\lambda S_3$. Part (3) adds only separated pairs. The even-multiplicity exception of Th. 4.5(2) does not apply.

**Odd target.** Now $\kappa=2$, the source cannot contain $S_2$, and the index is 0. The down tower has sign $t_v b_v$ by Th. 4.1(2), with first occurrence one. Th. 4.3(3),(4) gives $\beta$ followed by all the separated pairs. In the other tower the first occurrence has dimension three and $l=0$. Th. 4.5(1) gives $\beta\oplus\lambda S_2$. In dimension five part (3) adds just $P_{3/2}$. In particular taking a full symmetric cube switch here would produce a different ordinary parameter. This calculation uses the first-occurrence theorem to decide temperedness at the bottom, information lost on simply evaluating the Arthur factor.

**Split check.** [Ichino, §8.1.3, Lemma 8.4][I] uses first projection, a character source in our case, and gives the GL representation for the singleton and the long Arthur string. For GL the string is the determinant character on $\mathrm{GL}_{n-1}$, the Langlands quotient of the decreasing character list. The standard quotient for the full list, including the unitary singleton, consequently has only character WD factors. This remains true if a middle character repeats. Replacing that quotient by a Steinberg subrepresentation would reverse this test. The other projection is contragredient. This step has no unramifiedness premise.

### 3. Two Gaussian tests including the different

Take $E=\mathbf Q(i)$, $\delta=i$, $\psi_\infty(x)=\exp(-2\pi i x)$ and the standard finite components, positive exponential on rational fractional parts. Write $\varpi=1+i$. Keep $\kappa_G$ of [W, §8], with infinity $(z/\bar z)^4$ and trivial finite unit characters. Its local character is trivial at inert primes by principality and at 2 because $(\varpi/\bar\varpi)^4=1$.

**Four.** For the two choices $\beta=\lambda\kappa_G^{\pm1}$ in [W] every nonsplit place is an equality place. For $H=-I_4$ all $u_v=+1$. The tensors from $a=1,21$ for the negative exponent and $a=-3$ for the positive exponent have $N=0$ everywhere. Holding the characters fixed, changing just the line at 3 also leaves every ordinary WD class unchanged, although it changes the global multiplicity from one to zero by [W, (2)]. The local representations are different by their norm-frequency sets [W, (4)].

For $H=-\mathrm{diag}(1,1,1,3)$ the determinant is 3, a non-norm at 3 by valuation and at 2 by the odd-unit norm test modulo 4. These are the only negative places. At each the ranks of $N,N^2,N^3$ are $2,1,0$ on **either** line. This is already a simultaneous wild and odd-residue test.

**Five.** Take $H=-I_5$. Make $\lambda$ explicit with infinity $z/|z|$, unramified at every odd finite place. At 2 take the inverse of the fourth root of unity representing each unit modulo $\varpi^3$, and set $\lambda_2(\varpi)=\exp(-\pi i/4)$. The four roots give all four unit classes. At odd prime generators prescribe the inverse product of the infinity and dyadic values. This is well-defined by the unit rule and gives a Hecke character by principality. On rational odd units at 2 it is the sign modulo 4 and $\lambda_2(2)=1$. Its restriction is therefore $\omega_{-4}$, also directly at odd primes by the principal relation.

Put $\beta=\kappa_G^{\pm1}$. The angular differences $d=1-B$ are $-7,9$ respectively, giving highest weights $(2,1,1,1,1)$ and $(0,0,0,0,-2)$ by sorting. At inert odd primes $b_v=u_v=1$. At 2, $u_2=-1$. To compute $b_2$, write $\chi=\beta_2/\lambda_2$. Its conductor exponent is 3 (test $-1$), its value on $\varpi$ is $\exp(\pi i/4)$, and $\chi(u)=u$ on fourth roots. The additive character is trivial on $\varpi^{-2}\mathcal O$ with exact exponent 2 by the different $(2i)$. The local Gauss sum is
$$
 b_2=\frac{\chi(\varpi)^5}{\sqrt8}
 \sum_{u=1,i,-1,-i}\chi(u)^{-1}
 \psi_2(\mathrm{Tr}(iu/\varpi^5))
 =\frac{\exp(5\pi i/4)}{\sqrt8}(2-2i)=-1.
$$
Indeed $i/\varpi^5=-(1+i)/8$. Thus $u_vb_v=1$ at every nonsplit finite place in this model. With $\beta=\kappa_G$ the single join at 3 occurs for $a=-3$, and the single join at 2 for $a=-1$. With $\beta=\kappa_G^{-1}$ the empty set occurs for $a=1$, the pair $\{2,3\}$ for $a=3$, and no single join occurs. Here [W, (2)] gives $\prod t_v=\mathrm{sgn}d$ for negative definite infinity. These are forward examples from actual global lines. Excluding other copies uses the exhaustion hypothesis.

### 4. A single polarized realization for every prescribed tensor

Fix $\ell$, an identification of coefficient closures with $\mathbf C$, geometric Frobenius, $e=\epsilon_\ell$ corresponding to $\nu$ and $T=e^{-1}$. Normalize the standard comparison by $\nu^{-(n-1)/2}$. Set
$$
 A=r_\ell(\lambda\nu^{-1/2}),\qquad B=r_\ell(\beta\nu^{-(n-1)/2}).
$$
These are algebraic Hecke avatars. Indeed at each infinity the angular exponent of $\lambda$ is odd and that of $\beta$ has parity $n-1$, so the two powers of $z,\bar z$ after each shift are integers. Use rank-one class field theory with the labelled locally algebraic comparison above $\ell$. Then $AA^c=T$, $BB^c=T^{n-1}$ and the required semisimplification is
$$
 B\oplus\bigoplus_{j=0}^{n-2} AT^j .
$$

Let $S$ be the finite set of joins in §1. Finiteness follows from the discriminant in even rank and almost-everywhere unramified positive data in odd rank. With $h$ the ordinary class number of $F$, choose $q\in F^\times$ generating $\prod_{v\in S}\mathfrak p_v^h$, using 1 for the empty product. Write $V(q)$ for the Kummer extension of $1$ by $e$ over $F$, and $W=V(q)T$, an extension of $T$ by 1. Restrict to $E$ as necessary. Put
$$
 k=\begin{cases}2& n\ \text{even},\\1&n\ \text{odd},\end{cases}
 \qquad j_0=(n-2-k)/2 .
$$
Replace the $k+1$ consecutive summands starting at $j_0$ by
$$
                   AT^{j_0}\mathrm{Sym}^k W.
$$
Keep all other summands, including $B$. Thus for rank four we use $A\mathrm{Sym}^2 W\oplus B$, and for rank five $A\oplus ATW\oplus AT^3\oplus B$. The rank-four negative-space example uses $q=6$, and the rank-five single joins use 3 and 2 respectively. No extension between the singleton and the long string is necessary.

**WD calculation.** Away from $\ell$ the rational Kummer class of a unit is zero and the uniformizer has nonzero tame logarithm. Above $\ell$ a Kummer extension is semistable, crystalline exactly for valuation zero, with monodromy proportional to valuation. See [Berger, §§II.4.2–4](https://arxiv.org/pdf/math/0210184#page=17) and [Brinon–Conrad, Lemma 8.3.9](https://math.uchicago.edu/~drinfeld/p-adic_periods/Brinon%2BBrian_Conrad.pdf#page=125). In the period calculation the logarithm of the parameter contributes the valuation times the logarithm of the uniformizer. This also follows by linearity from the Tate curve calculation and writing units as ratios of positive-valuation parameters. Restriction multiplies valuation by the ramification index, so $q=6$ gives valuation **two** at $1+i$ and one over 3. On a symmetric square the two consecutive maps have coefficients proportional to 2 and 1. They are both nonzero even for $\ell=2$, in characteristic zero. Elsewhere both vanish. Rank-one twists restore all local inertia characters and preserve the nilpotent shape. The same $q$ works for every coefficient prime. Split places over $\ell$ need only have crystalline Kummer factor, and need not have split Galois factor.

**Polarization.** We give the details since merely taking the self-dual symmetric power can give the wrong sign. Fix a complex conjugation $c$ over $F$, write $C=W(c)$ and let $J$ be the alternating determinant form in dimension two. Since $C^2=1$, $\det C=-1$ and $\det W=T$, the matrix $L=JC^{-1}$ is symmetric and
$$
 W(g)^t L W(cgc^{-1})=T(g)L .
$$
The induced symmetric-power pairing is symmetric nondegenerate with factor $T^k$. Twisting gives factor $T^{1+2j_0+k}=T^{n-1}$. Pair each remaining $j$ with $n-2-j$ by the symmetric exchange form, and use the scalar form on $B$. This produces a symmetric invertible matrix $M$ for the whole representation $R$ satisfying
$$
 R(g)^tM R(cgc^{-1})=T(g)^{n-1}M .
$$
In the $C$-group coordinates $[g,z]\mapsto(gz^{1-n},z^2)$ use outside action $(u,d)\mapsto(d^{1-n}P u^{-t}P^{-1},d)$ where $P^t=(-1)^{n-1}P$. Send $g\in\Gamma_E$ to $(R(g),e(g))$ and $c$ to $(M^{-1}P^{-1},-1)c$ with the natural Galois projections understood. Conjugation gives exactly the displayed equation and the outside square is one by symmetry. Compare [Berger–Weiss §2.5](https://arxiv.org/pdf/2009.13980#page=11) and [Polarized Strings §§1–3][P]. This is a geometric, possibly nonsemisimple section over finite coefficients in the sense of a finite extension of $\mathbf Q_\ell$. It is de Rham with labelled weights of the semisimplification and unramified outside a finite set. No global purity or automorphic construction of that extension is asserted.

### 5. Exactly where a stronger Selmer condition fails

For ordinary unmarked WD there is no further obstruction here. The relevant valuation map for the single Tate extension is onto any finite set after allowing arbitrary unit classes above $\ell$. The ideal-power construction proves this coordinate by coordinate. For the triple there is no independent lifting condition on the second superdiagonal. Taking the symmetric square supplies that coordinate with the required cocycle relation. Equivalently the self-cup of the one degree-one Tate class vanishes by graded commutativity over characteristic zero.

There is a sharp countertest already for the rank-five middle pair. Take $a=-3$, $\beta=\kappa_G$, $\ell=5$, and **add** the requirement that the marked two-step extension on $AT,AT^2$ split as a Galois representation at one prime over 5. This strengthened problem has no solution, even permitting extension classes over $E$ rather than only those pulled back from $\mathbf Q$.

Indeed after untwisting, the class belongs to $H^1(E,\mathbf Q_5(1))$ with scalar extension allowed. Finite ramification and the zero valuation tests outside the unique prime over 3 force it into the rationalized 3-unit space, by Kummer theory on a finite set of places including 5, the valuation sequence and finiteness of the ideal class group. Gaussian units are torsion and 3 is inert, leaving exactly the line spanned by 3. At either 5-adic place its logarithm is nonzero since $3^4=81\not\equiv1\bmod25$ and the logarithm is injective on $1+5\mathbf Z_5$. Hence local splitting kills the entire line, whereas the join at 3 requires a nonzero class. This is a one-dimensional obstruction caused by replacing the finite local condition by zero. It does not obstruct the WD realization, nor does it presume an intrinsic marked subquotient for every unfiltered lift.

Two different notions of simultaneous realization should therefore be separated. A fixed tensor has a single section matching every place. One section cannot realize two different WD ranks at the same place. Conversely in rank four even knowledge of all the ordinary classes and the global graded polarization fails to specify the source labels. The same section works for both sides of the one-line parity countertest in §3. An inverse on tensors needs extra representation-side information there.

### 6. Reproducible controls

The following checks the dyadic Gauss sum, tower sizes, placement of the nilpotent and the stricter split test. It is independent of spectral multiplicity computations.

~~~python
from cmath import exp, pi
from fractions import Fraction as Q
from math import sqrt
units = [1,1j,-1,-1j]
def psi(u):
    return exp(2j*pi*2*(1j*u/(1+1j)**5).real)
s = sum(psi(u)/u for u in units)
assert abs(s-(2-2j)) < 1e-12
assert abs(exp(5j*pi/4)*s/sqrt(8)+1) < 1e-12
for n in range(3,31):
    k = 1 if n%2 else 2
    j = (n-2-k)//2
    assert 1+2*j+k == n-1
    assert [Q(n-2,2)-i for i in range(j,j+k+1)] == [
        Q(k,2)-i for i in range(k+1)]
    for L in ([0] if n%2 else [-1,1]):
        down,up = 1-L,3+L
        assert down+up == 4
        if L>=0: assert up == 1+(k+1)
for b in (8,-8):
    weights = sorted([2,1,0,-1,b//2],reverse=True)
    assert [x-2+i for i,x in enumerate(weights)] == (
        [2,1,1,1,1] if b==8 else [0,0,0,0,-2])
for a in (1,21,-3,-1,3):
    odd = (-1)**sum(a%p==0 for p in [3,7])
    two = 1 if a%4==1 else -1
    assert odd*two == (1 if a>0 else -1)
assert pow(3,4,25)==6
print("controls passed")
~~~

[A]: https://arxiv.org/pdf/1602.01299#page=11
[I]: https://arxiv.org/pdf/2008.06174v2#page=35
[Z]: https://arxiv.org/pdf/2008.01771#page=5
[W]: https://github.com/jawest/langlands-atg/blob/bd4a15c77a3ca58669580c92cfd6092d6a51d980/research/reductive-reciprocity/FIELD-CUT-COMPACT-WU-EXTENSION.md
[F]: https://github.com/jawest/langlands-atg/blob/bd4a15c77a3ca58669580c92cfd6092d6a51d980/research/reductive-reciprocity/FIELD-CUT-COMPACT-WU-REFEREE.md
[P]: https://github.com/jawest/langlands-atg/blob/bd4a15c77a3ca58669580c92cfd6092d6a51d980/research/reductive-reciprocity/FIELD-CUT-POLARIZED-STRINGS.md
