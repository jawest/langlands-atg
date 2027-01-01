# Double strings, theta inversion and the sign of ordinary monodromy

A local referee report on [FIELD-CUT-STRING-INVERSE, §§2–4](https://github.com/jawest/langlands-atg/blob/9a82a56f958a79f0cff0f1f225537f4c3f942ffb/research/reductive-reciprocity/FIELD-CUT-STRING-INVERSE.md)

## 1. Verdict and hypotheses

**The negative four-space table survives.** For two distinct conjugate-orthogonal characters the joined character is the one with negative old Arthur reflection. For equal characters the negative packet is empty under the stated relevance rule. The upper tempered parameter is discrete in the distinct case, which makes the general derivative preprint unnecessary. There is also a way around it for the collision. A direct divisor computation removes the auxiliary positive member from the infinitesimal calculation.

These conclusions concern actual local theta pairs. They do not prove that every proposed upper label has an inverse on the claimed space, or that an inverse occurs globally. The following are the precise starting data.

* Let $E/F$ be a quadratic extension of nonarchimedean local fields of characteristic zero, $c$ its involution, $\omega$ the quadratic character, $\nu=|\cdot|_E$. Work with normalized induction and Jacquet functors for stabilizers of isotropic planes. Let $V$ be Hermitian of even dimension $n$, $W$ quasi-split skew-Hermitian of dimension $M=2r+1$, $r>n$, $L=M-n$, and use splitting characters $\chi_V=1,\chi_W=\mu$ with $\mu$ unitary and $\mu|_{F^\times}=\omega$. Use one oscillator convention throughout.
* Let $D=\bigoplus m_\rho\rho$ be bounded, conjugate-orthogonal, of dimension $n/2$, with no Deligne arrows. A good $\rho$ is conjugate-orthogonal. Put $\rho^*=(\rho^c)^\vee$. The upper Arthur parameter is $(D\mu^{-1})[2]+1[L]$. Assume a nonzero quotient of the oscillator representation onto $\pi\boxtimes\sigma$ with $\sigma$ the indicated upper packet member. This is the quotient convention of [Chen–Zou, JEMS, §3.1, p. 4782](https://ems.press/content/serial-article-files/51452?nt=1#page=14). A factor left over after twisting a low-rank representation by an upper determinant character must first be untwisted. A rank bound alone does not identify this pair.
* Use the quasi-split upper anti-tempered packet with its Whittaker-normalized endoscopic identities and positive irreducible Aubert duality as in [Liu–Lo–Shahidi (LLS), §§5.2–5.3, Theorems 5.3, 5.9, (5.2)](https://arxiv.org/pdf/2405.17407#page=13). Call the tempered swap $\delta$. Its parameter is $(D\mu^{-1})\boxtimes S_2+1\boxtimes S_L$, with $S_j$ the Deligne representation of dimension $j$. On each old good row the bit $x_\rho$ has the **same** sign $(-1)^{x_\rho}$ for $\delta$ and $\sigma$. Indeed [LLS (6.4), p. 19](https://arxiv.org/pdf/2405.17407#page=19) gives exponent $b_i(m_{\rho_i}-1)$, even for $b_i=2$. The signed Grothendieck dual is not the representation used here.
* For packet exhaustion take as a separate input the existence, one inverse per allowed vector, and relevance from §1 of the reviewed note, namely
$$
 (-1)^{\sum_{\rho\ {\rm good}}m_\rho x_\rho}
 =\omega((-1)^{n/2}\det V).
$$
For the two-character collision we use evaluated-member inclusion **upstairs**, under [Mok, Proposition 8.4.1, p. 240](https://arxiv.org/pdf/1206.0882#page=240), which explicitly requires Theorem 3.2.1 for that parameter. No inclusion on a negative space is assumed.

The ordinary LLC below is [Chen–Zou, Theorem 2.5.1(1),(2),(4)–(8), Theorems 2.5.3 and 2.5.5, pp. 5–8](https://arxiv.org/pdf/2008.01771#page=5). In particular (4) takes any irreducible unitary-group representation and a square-integrable GL test. We use unitary supercuspidal tests. The quasi-split tempered normalization is needed upstairs. We do not identify two independently constructed enhancements on a non-quasi-split space. Compare their Remark 2.5.4. The trace formula foundations of the cited endoscopic results are inputs. No arithmetic conjecture is used.

## 2. An absolute calculation with the upper group first

Write $I(\pi)$ for the semisimple Weil representation after evaluating Deligne on $\mathrm{diag}(\nu^{1/2},\nu^{-1/2})$. This is different from deleting Deligne. Set $a=(L-1)/2$, $C_L=\sum_{j=-a}^a\nu^j$ and $P(D)=D\nu^{-1/2}+D\nu^{1/2}$. Then
$$
 I(\sigma)=\mu^{-1}P(D)+C_L.
$$
Indeed Aubert duality preserves supercuspidal support up to Weyl action by the alternating induction formula and the geometric lemma. Apply [Dat–Helm–Kurinczuk–Moss (DHKM), Definition 7.1 and Proposition 7.9, pp. 31, 35](https://webusers.imj-prg.fr/~jean-francois.dat/recherche/publis/conjecture.pdf#page=35) to the common induction for $\sigma,\delta$. The proposition concerns irreducible **subquotients** and unitary groups are included. One need not assert common supercuspidal support across different enhancements.

Take $W$ first in [Atobe–Gan, Theorem A.2, p. 32](https://arxiv.org/pdf/1602.01299#page=32), citing [Gan–Ichino, Theorem 12.1](https://doi.org/10.1007/s00222-013-0460-5). Howe duality gives the nonzero reverse lift in their quotient convention. Their difference index is $M-n=L$. With $\mathcal P$ the Plancherel measure, up to units for divisors,
$$
 \frac{\mathcal P(\tau_s,\sigma)}
      {\mathcal P(\mu\tau_s,\pi)}
 =\gamma(s-a,\tau,\psi_E)\gamma(-s-a,\tau^\vee,\psi_E^{-1}).
 \tag{1}
$$
Here $\tau_s=\tau\nu^s$. No temperedness of the lifted member occurs in A.2. This orientation agrees with their application on [p. 26](https://arxiv.org/pdf/1602.01299#page=26). The reviewed ratio-of-ratios is correct after inversion. Keeping the upper group first also avoids changing the additive convention. Haar constants and changes of nontrivial additive character contribute no divisor on the unramified character torus.

Define $\Gamma(\tau,U)$ as the divisor of
$\gamma(s,\tau\otimes U^\vee)\gamma(-s,\tau^\vee\otimes U)$, using GL parameters. The epsilon factors are units. For a segment the adjacent numerator and denominator $L$-factors telescope, so evaluation gives the same divisor as the WD representation. In particular
$$
 \Gamma(\tau,C_L)=\mathrm{div}
 \frac{L(1-s+a,\tau^\vee)L(1+s+a,\tau)}
      {L(s-a,\tau)L(-s-a,\tau^\vee)}.
$$
This is exactly the right divisor of (1). The two Asai products on the left cancel **even before comparing Witt classes**. The upper sign in Chen–Zou (4) is $(-1)^M=-1$ and the lower is $(-1)^n=+1$. Tensor induction of $\mu$ is trivial over $W_E$ and has value $-1$ on the other coset by transfer and $\mu|_F=\omega$. Thus $\mathrm{As}^+(\mu\tau)=\mathrm{As}^-(\tau)$, also for the corresponding dual tests. Consequently
$$
 \Gamma(\mu\tau,I(\pi))=\Gamma(\tau,\mu^{-1}P(D))
 =\Gamma(\mu\tau,P(D)).
$$
By [DHKM, Proposition 7.7, p. 34](https://webusers.imj-prg.fr/~jean-francois.dat/recherche/publis/conjecture.pdf#page=34), or by the second difference $2-[\nu]-[\nu^{-1}]$ on finite multiplicity functions modulo unramified self-twists, this forces
$$
                         I(\pi)=P(D). \tag{2}
$$
Indeed an extreme nonzero coefficient in an infinite $\nu$-orbit cannot disappear at the next point. Dualizing the arguments in DHKM's convention just reindexes tests. For character-only $D$ it suffices to recover all GL-one multiplicities, since they already fill dimension $n$. The computation works for any known upper evaluated list $C_L+\mu^{-1}U$ of this form.

**Countertests.** Inverting (1) while keeping its right side would add $2C_L$ to the expected untwisted lower list, violating dimension. Replacing $\mu$ by $\mu^{-1}$ only on the lower test side gives $\mu^{-2}P(D)$ instead of $P(D)$ after solving for the lower list (equivalently solve $\mu I(\pi)=\mu^{-1}P(D)$). Quadratic splitting characters conceal this mistake. For an unramified quadratic extension multiply the unramified sign by a residue character of order three trivial on the base when $q=2$. Then $\mu^2\ne1$ and the error is visible already for $D=1$. Finally $\rho\boxtimes S_2$ and $P(\rho)$ have identical divisors. No Plancherel test here sees which one occurs.

## 3. Jacquet direction and the integer number of joins

For a multiset $T$ of GL supercuspidals of total degree $b$ with exponents in $\mathbf Z+1/2$, write $J_T$ for **occurrence** of this exact GL support in the normalized $b$-plane Jacquet module. It is false by definition beyond Witt index. Then
$$
             J_T(\pi)\ \Longleftrightarrow\ J_{\mu^{-1}T}(\sigma). \tag{3}
$$
Here are details of the two directions. In a finite-length Jacquet module the generalized Bernstein central character for the GL factor isolates the specified support. Take an irreducible quotient in that direct summand, embed by Frobenius, and precompose with the oscillator quotient. In [Atobe–Gan, Lemma 5.1, p. 15](https://arxiv.org/pdf/1602.01299#page=15), a stratum of defect $d=b-a'>0$ has determinant exponent $(d\pm L)/2$ on $\mathrm{GL}_d$. Its cuspidal exponents are $(2d-1\pm L)/2-j$ for $0\le j<d$, all integral. By the geometric lemma and [second adjointness](https://arxiv.org/pdf/1112.6340#page=23) it cannot map to the chosen support. Thus the map restricts nontrivially to the open submodule, which exists only if the opposite space admits the plane.

Starting upstairs with GL quotient $U$, the open regular space has action
$$
 (g,h)f(x)=\mu(\det h)f(g^{-1}x\bar h).
$$
The bar comes from **conjugate-linear** isomorphisms. Taking the first GL coinvariants with $U^\vee$ gives $\mu(U^\vee)^c$ on the second GL. Second adjointness places it in the **opposite** lower Jacquet module, and standard Weyl transport applies $*$, giving $\mu U$ since $\mu^c=\mu^{-1}$. Starting downstairs with quotient $A$ the first GL action already has twist $\mu$, so the opposite output is $((\mu^{-1}A)^\vee)^c$ and standard transport gives $\mu^{-1}A$. This proves (3) for supports. It does not identify residual representations or Jacquet multiplicities. For a good character $\alpha$ the intermediate opposite character from $U=\alpha\mu^{-1}\nu^{-1/2}$ is $\alpha\nu^{1/2}$, whereas the standard output is $\alpha\nu^{-1/2}$. Omitting the bar changes the character even if the real exponent is corrected.

Let $r_\rho$ count the copies of $\rho\boxtimes S_2$ in ordinary WD. Equation (2) permits only these joins. The rest consists of $m_\rho-r_\rho$ copies of $P(\rho)$. Conjugate duality pairs $r_\rho=r_{\rho^*}$ and a conjugate-symplectic bare type requires even $r_\rho$. By ordinary Langlands classification, taking the opposite realization of the quotient,
$$
 \pi\hookrightarrow
 \mathop{\times}_{\rho}(\rho\nu^{-1/2})^{\times(m_\rho-r_\rho)}
                  \rtimes\tau_0, \tag{4}
$$
where the tempered residual parameter consists exactly of the joins. A length-two segment with these endpoints has center zero. Equal negative exponents commute and the outer list is stable under conjugate dual on the bare factors.

The largest $j$ with $J_{(\rho\nu^{-1/2})^{\times j}}(\pi)$ equals $m_\rho-r_\rho$. For the lower bound bring those factors to the front of (4). For the upper bound take successive supercuspidal Jacquet projections. Transitivity and irreducibility of the induction of identical GL supercuspidals justify passage between the plane and flag tests. The geometric lemma for (4) permits only removal of a matching outer factor at each step. A reflected outer factor has positive exponent, a supercuspidal has no proper Jacquet term and a first negative exponent from the tempered remainder violates Casselman's criterion. The remaining induction has one fewer factor, so exactness gives the bound. In particular the calculation measures an integer, not just its parity.

No first positive $1/2$ supercuspidal projection of $\pi$ is possible. By (3) it would occur upstairs and then give a negative projection of $\delta$ by [Aubert, Théorème 1.7](https://doi.org/10.1090/S0002-9947-1995-1285969-0) and transport from the opposite parabolic. Here one uses the Grothendieck identity on Jacquet modules. On GL support duality preserves cuspidal support and the other factor undergoes an invertible involution, so nonzero support cannot disappear. The negative projection contradicts temperedness.

If the residual parameter contains a hyperbolic pair of joins, remove it by Chen–Zou (7). The scalar relevance survives deletion, including when a multiplicity drops from two to zero. Deletion leaving dimension zero would force positive relevance and hence cannot occur on the negative space. This embeds $\tau_0$ in induction from the GL Steinberg segment $[-1/2,1/2]_\rho$ and a smaller tempered member. Move this segment past the outer singletons by [Zelevinsky, Theorem 4.2](https://www.numdam.org/article/ASENS_1980_4_13_2_165_0.pdf#page=20). Each is contained in the segment or unlinked. The segment embeds with the positive endpoint first, a contradiction. This excludes two identical good joins, two wrong-parity joins and a nonselfdual pair. Hence
$$
                 0\le r_\rho\le1,\qquad r_\rho=0\text{ off good types}. \tag{5}
$$
The rank of $N$ on such an isotypic piece is $r_\rho\dim\rho$. Split GL places in the specified evaluated packet have zero arrows by GL Langlands classification with the stated bare data.

## 4. Removing the general derivative input

**Discrete upper swap.** Suppose all bare types are distinct and good, of arbitrary degrees. The upper swap is discrete since all rows are good and multiplicity-free, with a separate odd long row. Apply [Mœglin–Renard, §3.4, theorem and proof, pp. 9–10](https://arxiv.org/pdf/1803.07662#page=9), [published chapter §8.3.4](https://doi.org/10.1007/978-3-319-95231-4_8), to the **quasi-split upper** discrete series. In their notation take $(\rho\mu^{-1},a')$ with $a'=2$, $x=(a'-1)/2=1/2$. The standard positive Jacquet projection is nonzero exactly for sign $+1$. In the proof the component map deletes that row, with kernel generated by its reflection. Summing over the kernel kills the minus character and keeps the plus character. The remaining long row prevents loss of the generator to the central quotient. Their general convention includes Hermitian forms and Whittaker normalization (§1, pp. 1–2 and §2). The orthogonal notation in §3.4 must be read over $E$ for unitary GL factors. The unitary application is also explicit in [LLS, Definition 7.3(c) and Lemma 7.4(c), pp. 21–22](https://arxiv.org/pdf/2405.17407#page=22). The latter gives the plus implication alone, which already suffices for the negative four-space argument below. No use is made of an inner-form transfer sign or of a blanket non-tempered inner-form packet theorem.

By opposite Jacquet duality this positive projection is equivalent to the negative one for $\sigma$ on the same bare upper type, since $(\rho\mu^{-1})^*=\rho\mu^{-1}$. By (3) and (4) that is $1-r_\rho=1$. Hence $r_\rho=x_\rho$. The sign is the old **upper** sign. A negative old reflection does not in general prescribe a negative ordinary enhancement.

**Minimal argument for the two negative rows.** For distinct characters $\alpha,\beta$ on the negative four-space the relevance equation forces exactly one plus bit in sign notation. For example at $10$ the plus row is $\beta$. Even just the embedding of LLS 7.4(c) forces the $\beta$ negative Jacquet projection downstairs. Thus $r_\beta=0$. If $r_\alpha=0$ as well, (4) requires a two-plane on a space of Witt index one. Therefore $r_\alpha=1$. This proof needs neither the converse Jacquet vanishing nor the repeated-row argument nor any prescribed positive inverse. The identical proof works for any number of distinct good rows with exactly one minus reflection on a negative space, because removing every row would require a maximal hyperbolic space.

**Collision without a repeated derivative.** For $D=2\alpha$ the scalar on the old component is zero in additive notation, excluding the negative space. For the upper evaluated member the ordinary parameter has zero Deligne operator. Its nonzero shifted factors have connected paired centralizers. Only the central singleton of the long row remains, so the quasi-split ordinary component character is trivial. Mok's inclusion with its commuting diagram identifies this member with old bit zero. In the negative-exponent embedding of this upper member the two $\alpha\mu^{-1}\nu^{-1/2}$ factors can be brought to the front. The other negative factors have integral exponents from the long row and cannot link with them. Thus (3) gives full length two downstairs and $r_\alpha=0$. For bit one, (5) leaves only zero or one. The ordinary parameter $2P(\alpha)$ has connected centralizer and a unique positive member. Distinct upper representations cannot have the same lower inverse by Howe duality. Thus bit one forces $r_\alpha=1$. This uses existence for both labels as stipulated. Even without Mok inclusion the unordered two outcomes follow from (5), uniqueness and existence.

**General repeated rows.** If one retains [AGIKMS, Hypothesis C.0.1, p. 164](https://arxiv.org/pdf/2410.13504#page=164) and [Theorem C.4.3, p. 174](https://arxiv.org/pdf/2410.13504#page=174), take $k=m_\rho$, $x=1/2$ and the upper tempered swap. The hypothesis concerns tempered ECR1 and ECR2 for quasi-split groups through the upper standard dimension. The theorem tests the **full** order $k$ and says that it vanishes precisely for minus. Its divided-power normalization does not affect vanishing. Equation (3) and the integer test then give $r_\rho=x_\rho$ by (5). [Corollary 4.4.5, p. 91](https://arxiv.org/pdf/2410.13504#page=91) likewise gives correction one on even rows under its two packet hypotheses. The discrete proof does not apply to repeated rows in general. At multiplicity two with one join the first negative projection is still present. Replacing the full test by a first projection there would give the wrong sign.

## 5. Ordinary four-dimensional outputs and controls

Write $T_\alpha=\alpha\boxtimes S_2$, $P_\alpha=P(\alpha)$. The bit order for distinct characters is $\alpha,\beta$.

| Bare list | Space | Old bits | Ordinary WD | Ordinary reflection signs |
|---|---|---|---|---|
| distinct | positive | 00 | $P_\alpha+P_\beta$ | none |
| distinct | positive | 11 | $T_\alpha+T_\beta$ | $-,-$ |
| distinct | negative | 10 | $T_\alpha+P_\beta$ | $-$ on $\alpha$ |
| distinct | negative | 01 | $P_\alpha+T_\beta$ | $-$ on $\beta$ |
| equal | positive | 0 | $2P_\alpha$ | none |
| equal | positive | 1 | $T_\alpha+P_\alpha$ | $+$ on $\alpha$ |
| equal | negative | — | empty | — |

For 10 the actual representation is the Langlands quotient of $\beta\nu^{1/2}\rtimes\tau_\alpha^-$ with $\tau_\alpha^-$ the sole anisotropic two-space member for $T_\alpha$. Its sign follows from Chen–Zou (5),(8), since the surviving reflection is the ordinary scalar. The same reasoning forces the plus sign after collision on the positive space. For positive 11 use the stipulated positive packet equality as sets. The lower quasi-split tempered swap with both signs negative is supercuspidal by [Mœglin–Renard §3.5](https://arxiv.org/pdf/1803.07662#page=10) (no gaps and alternating from the formal sign at zero), hence fixed by positive Aubert duality. It belongs to the lower anti-tempered set by LLS and is the unique outcome with both joins in the computed list. This last identification uses the positive set input, unlike the two negative signs.

For a concrete dyadic test take $F=\mathbf Q_2$, $E/F$ unramified, $\alpha=1$, $\beta$ a nontrivial residue character of $\mathbf F_4^\times$ extended trivially on 2. Then $\beta^c=\beta^{-1}\ne\beta$. Use $V=\langle1,-1,1,-2\rangle$, with determinant 2 and anisotropic last plane since norms have even valuation. Take $M=11$, $\mu$ the unramified sign times $\beta$. At 10 inertia on the **joined** summand is trivial and at 01 it has order three. Both have rank one and the same evaluated list. The standard Artin conductor over $E$ is respectively 3 and 2, since finite inertia contributes two and the extra term is $\dim V_{\rm WD}^{I}-\dim(\ker N)^I$. Thus even a scalar rank cannot identify the switch. This is a parameter test, with no inference about vectors fixed by a principal congruence subgroup.

The following exact controls check the long-row cancellation, the sign logic under the one-sided implication on the negative space, and the conductor distinction. They do not simulate theta correspondence.

~~~python
from collections import Counter
from itertools import product
for a in range(1,21):
    d=Counter()
    for j in range(-a,a+1):
        d[j]+=2
        d[j-1]-=1
        d[j+1]-=1
    assert {k:v for k,v in d.items() if v}=={-a-1:-1,-a:1,a:1,a+1:-1}
for bits in [(1,0),(0,1)]:
    possible=[r for r in product(range(2),repeat=2)
              if all(i<=b for i,b in zip(r,bits)) and 2-sum(r)<=1]
    assert possible==[bits]
    print(bits, "Artin conductor", 2+possible[0][0])
assert [r for r in range(3) if r<=1 and 2-r<2]==[1]
~~~

The local calculation settles the arrow and its ordinary label for the stipulated four-space pairs. The independent remaining burden in a global application is to produce exactly those pairs with the chosen splitting data and eliminate any residual determinant twist. A Plancherel divisor, a low-rank factorization up to twist, and a count of labels cannot replace that step.
