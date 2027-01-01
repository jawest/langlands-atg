# Ordinary local parameters for definite odd orthogonal packets

**Review draft.** Here ordinary monodromy means the nilpotent operator in the local parameter of an individual representation, not the operator on the global arithmetic blocks. The examples below show why that distinction matters.

## Result

For $\Delta_{17}[1]\boxplus\mathbf1[4]$ on definite $\mathrm{SO}_7/\mathbf Q$ the finite packet is a **singleton at every prime**. Its ordinary Langlands parameter is the evaluated Arthur parameter. Inertia is trivial and monodromy is zero, including at 2. The same conclusion holds for the whole family in [§4 of the definite theorem](https://github.com/jawest/langlands-atg/blob/e1f74e7f7fa771a24db3e260f4bf627c3087c37c/research/reductive-reciprocity/FIELD-CUT-ODD-SO.md#L145-L164), including its [nonparallel variants](https://github.com/jawest/langlands-atg/blob/e1f74e7f7fa771a24db3e260f4bf627c3087c37c/research/reductive-reciprocity/FIELD-CUT-ODD-SO-REFEREE.md#L127-L148) over $\mathbf Q(\sqrt3)$, regardless of whether the global sign test passes.

The missing local input is Aubert duality for anti-tempered packets. It gives an exact test for **all** parameters with trivial Deligne factor, even with Weil ramification. For everywhere finite-unramified GL data this test reduces to counting the occurrences of $+1$ and $-1$ among Satake roots at each even Arthur length. There is also an exact global test for which local alternatives survive the multiplicity formula.

The boundary is arithmetic. Over the same real quadratic field I construct infinitely many regular parameters of the same rank with everywhere unramified GL blocks. At every inert place of a fixed CM extension, including the dyadic place, both $N=0$ and Jordan partition $(2,2,1,1)$ occur. Every finite set of these changes occurs automorphically, with the same global blocks and the same compact members.

All packet statements here take the published local classification and its endoscopic foundations as inputs. Global occurrence uses Taïbi's multiplicity formula. Neither the stipulated general GL correspondence nor any arithmetic tensor curve manuscript is needed for these results.

## 1. Why the number of labels works here

Let $K$ be a finite extension of $\mathbf Q_p$, $G=\mathrm{SO}_{2n+1}$ split, $\widehat G=\mathrm{Sp}_{2n}(\mathbf C)$, and $S_b=\mathrm{Sym}^{b-1}\mathbf C^2$. Write $D,A$ for the Deligne and Arthur copies of $\mathrm{SL}_2$. An anti-tempered parameter in this note is a bounded-Weil Arthur parameter
$$
 \psi=\bigoplus_{\rho,b}m_{\rho b}\,\rho\boxtimes S_{1,D}\boxtimes S_{b,A},
$$
where $\rho$ ranges over irreducible bounded Weil representations. Use $\nu=|\cdot|_K$, with $\nu(\mathrm{Frob}_{\rm geom})=q^{-1}$. Evaluation on $\mathrm{diag}(\nu^{1/2},\nu^{-1/2})$ in $A$ gives
$$
 \phi_\psi=\bigoplus_{\rho,b}m_{\rho b}\bigoplus_{j=0}^{b-1}
 \rho\nu^{(b-1)/2-j}\boxtimes S_{1,D}.
$$
Write $\Pi^A_\psi$ for the Arthur packet and $\Pi^L_\phi$ for an ordinary packet on the split group.

The following are the precise inputs. Page numbers refer to linked open versions.

* For a tempered parameter the local packet is indexed bijectively by characters of the component group modulo the dual center. See [Arthur, *The Endoscopic Classification of Representations*, Theorems 1.5.1 and 2.2.1, Proposition 7.4.1](https://doi.org/10.1090/coll/061), and [Xu, *On the cuspidal support of discrete series*, Theorem 2.2, p. 5](https://arxiv.org/pdf/1504.08364#page=5). For general $\psi$ use Arthur Proposition 7.4.1 for $\Pi^L_{\phi_\psi}\subseteq\Pi^A_\psi$ and the ordinary packet parametrization via the tempered Levi and Langlands classification.
* Switching $D,A$ gives a tempered parameter $\psi^t$. The Arthur members of $\psi$ are precisely the irreducible Aubert duals of the tempered members of $\psi^t$. More precisely, [Liu–Lo–Shahidi, IMRN 2026, rnag256](https://doi.org/10.1093/imrn/rnag256), [Theorems 1.3, 5.3 and 5.9, equations (1.2), (5.2), pp. 3, 13, 15](https://arxiv.org/pdf/2405.17407#page=15), give one irreducible per character, up to the displayed distribution signs and a fixed character correction. Indeed each character distribution is a positive sum of irreducibles and equals up to sign a single irreducible. The correction permutes the labels. One must not assume that Aubert duality preserves Whittaker labels verbatim, in view of their correction to Arthur Lemma 7.1.1. For the underlying switch see also [Atobe, *Construction of local A-packets*, J. reine angew. Math. 790 (2022)](https://doi.org/10.1515/crelle-2022-0030), [Theorems 1.6 and 6.2](https://arxiv.org/pdf/2012.07232#page=6).
* All members have the same infinitesimal parameter, i.e. the underlying semisimple Weil representation after evaluating both factors. See [Mœglin, *Comparaison des paramètres de Langlands et des exposants à l'intérieur d'un paquet d'Arthur*, J. Lie Theory 19 (2009), §4.1, proposition p. 16](https://arxiv.org/pdf/0810.3838#page=16) on extended cuspidal support. To translate, apply that proposition also to the tempered support packet of the ordinary Langlands datum. Each general linear inducing summand adds its Weil exponents and their duals, as in the definition on p. 15. This gives exactly the semisimple Weil representation of ordinary WD.
* For hyperspecial members see [Taïbi, *Dimensions of spaces of level one automorphic forms*, Lemma 4.1.1, pp. 35–36](https://arxiv.org/pdf/1406.4247#page=35), deriving uniqueness and trivial label from Arthur's character identities and the proof of Lemma 7.3.4. This is uniqueness **among spherical members**. Xu's [Theorem 8.12](https://doi.org/10.4153/CJM-2016-029-3) on multiplicity freeness by itself would not exclude two distinct irreducibles with the same label.

These are characteristic-zero local applications. Neither the split odd orthogonal switch nor the tempered packet parametrization imposes odd residue characteristic. Taïbi's proof explicitly discusses small residual characteristic. There is no outer automorphism quotient for odd SO and no choice among several Whittaker orbits for this split adjoint group.

### Exact size and monodromy test

Let $B$ consist of distinct pairs $(\rho,b)$ present for which $\rho\otimes S_b$ is symplectic. Equivalently $\rho$ is orthogonal and $b$ even, or $\rho$ is symplectic and $b$ odd. Put
$$
 z=(m_{\rho b}\bmod 2)_{B},\qquad
 c=|B|-\mathbf1_{z\ne0}.
$$
Let $U$ consist of distinct symplectic $\rho$ appearing at some odd $b$. Define
$$
 z'_ \rho=\sum_{b\ {\rm odd}}m_{\rho b}\bmod 2,\qquad
 c'=|U|-\mathbf1_{z'\ne0}.
$$
Then
$$
 \boxed{\ |\Pi^A_\psi|=2^c,\qquad
 |\{\sigma\in\Pi^A_\psi:N_\sigma=0\}|=|\Pi^L_{\phi_\psi}|=2^{c'}.\ } \tag{1}
$$
Here $N_\sigma$ means ordinary standard WD monodromy. In particular evaluation gives the ordinary parameter of every member exactly when $c=c'$, and gives a unique representation precisely when $c=0$ within this Arthur packet.

**Proof.** Symplectic irreducibles have orthogonal multiplicity spaces. Their determinants supply one component each. Orthogonal and non-self-dual types have connected symplectic and general linear multiplicity groups respectively. Central minus maps to $z$, since minus on $m$ copies has determinant $(-1)^m$. This proves the first count by the switch. In the evaluated parameter all nonzero exponents pair across opposite signs and have connected general linear centralizers. At exponent zero only odd lengths contribute, merging identical $\rho$ across lengths. This gives $U,z'$ and the second packet size. Equivalently the positive exponents are the GL part of a standard module and only the tempered zero part contributes packet choices. Any member with $N=0$ has the same semisimple Weil representation as $\phi_\psi$, hence the same ordinary parameter. An isomorphism of such standard representations can be made symplectic by isometry of their multiplicity forms. The ordinary packet inclusion proves the reverse containment. $\square$

The map on component spaces sends each odd symplectic row to its $\rho$ coordinate and kills the even rows, carrying $z$ to $z'$. It is surjective. Thus equality of the two counts is a test after the central quotient. For instance a single even symplectic row of multiplicity two has $z=0$, so it already gives two Arthur members. Counting distinct rows alone misses this case.

## 2. The spherical input family

If inertia and $D$ are trivial, $\rho$ is an unramified unitary character, and its only self-dual possibilities are $\mathbf1$ and the unramified quadratic $\xi$. Both are orthogonal. For each even $b$ count, *with multiplicity*, the Satake eigenvalues $+1,-1$ contributed by all blocks of length $b$. Call the counts $m_{+,b},m_{-,b}$. Let $s$ count nonzero cells and $o$ indicate that at least one cell is odd. Formula (1) becomes
$$
 |\Pi^A_\psi|=2^{s-o},\qquad |\Pi^L_{\phi_\psi}|=1.
$$
The unique zero-monodromy member is spherical by unramified LLC. **Every member has the evaluated ordinary parameter if and only if there are no cells or exactly one nonzero cell of odd size.** Every extra member has nonzero monodromy even though the semisimple Weil action is unramified.

For [the original §4 family](https://github.com/jawest/langlands-atg/blob/e1f74e7f7fa771a24db3e260f4bf627c3087c37c/research/reductive-reciprocity/FIELD-CUT-ODD-SO.md#L145-L164) all short GL blocks have length one, and the sole even row is $\mathbf1[2(n-b)]$ once, where $b$ here counts the elliptic inputs. Thus all finite packets are singletons. No distinct-root assumption at finite places is involved. The same proof allows arbitrary unramified odd lengths, with exactly the cell condition above on the even lengths. With ramification, (1) still applies. For example one may replace the short pairs by arbitrary bounded character pairs $\chi\oplus\chi^{-1}$ with trivial $D$, and the long character by any quadratic or trivial character. A genuinely symplectic irreducible Weil summand at length one requires a fresh count.

An independent check uses [Atobe, Theorem 2.5, pp. 11–12](https://arxiv.org/pdf/2012.07232#page=11). In the original family remove the non-self-dual pairs and paired orthogonal types of wrong parity. What remains is the principal parameter on the smaller odd group. Its packet is the trivial representation, also seen by switching the Steinberg parameter. The theorem gives the **irreducible normalized induction** of one character per short pair against that trivial representation. This checks repeated quadratic characters as well. The reduction does not license stripping an arbitrary pair of good-parity summands.

### The actual local data

Write $\alpha_p,\alpha_p^{-1}$ for the unitary roots of $X^2-a_p p^{-17/2}X+1$ for $E_6\Delta$ of weight 18, and $\chi_p(\mathrm{Frob}_{\rm geom})=\alpha_p$. The ordinary standard parameter of the sole finite member is
$$
 \chi_p\oplus\chi_p^{-1}\oplus
 \nu^{3/2}\oplus\nu^{1/2}\oplus\nu^{-1/2}\oplus\nu^{-3/2},\qquad N=0.
$$
At 2 the coefficient is $-504-24=-528$. The roots have product one and $528^2<4\cdot2^{17}$. The length-four string does **not** give a size-four Jordan block. The latter would occur in the switched tempered parameter. For the nonparallel two-cusp examples substitute two reciprocal pairs and $\nu^{\pm1/2}$, still with $N=0$. The weight-12 negative test has precisely the same singleton conclusion locally. Its global compact sign is $-$ against $(-1)^6=+$, so it is absent at all levels. The weight-18 sign is $(-1)^9=-$, so its entire global packet on this form gives one automorphic representation. The analogous positive examples over the quadratic field also give just one each. Level vector dimensions are a separate question.

## 3. When global signs can discard the extra local members

For definite odd SO split at all finite places, fix a regular global discrete parameter with unramified bounded GL parameters at all finite places. Write $C$ for the global component group modulo center and $C_v$ for the finite local ones. In additive sign notation let
$$
 L:\bigoplus_{v<\infty} C_v^\vee\longrightarrow C^\vee,\qquad
 (\eta_v)\longmapsto\sum_v \eta_v\circ d_v ,
$$
where $d_v$ is localization. On a global block generator it records the parities of that block's contributions to the cells of §2, modulo $z_v$. Put $h=\epsilon_\psi-\eta_\infty$, using the product of compact labels. By [Taïbi, Theorem 4.0.1 (9) and Remark 4.0.2](https://arxiv.org/pdf/1510.08395#page=27), the actual automorphic tensors are in bijection with $L^{-1}(h)$. Indeed every finite label has a unique member by §1, the trivial one is spherical, and finite support is precisely the restricted tensor condition.

Consequently, assuming occurrence, evaluation gives ordinary LLC at every finite place for **every occurring tensor** exactly when $h=0$ and $L$ is injective. If $h=0$ and the sum of local dimensions exceeds $\dim C$, some nonzero monodromy must occur. At a particular place $v$ the exact list of allowed labels is
$$
 \{\eta\in C_v^\vee:h-d_v^*\eta\in\sum_{w\ne v}\mathrm{im}(d_w^*)\}.
$$
This distinguishes an obstruction for the local packet from one surviving the global multiplicity formula.

## 4. A sharp counterfamily with two ordinary parameters

Let $F=\mathbf Q(\sqrt3)$, $E=\mathbf Q(\zeta_{12})$, $c$ complex conjugation and $\omega=\omega_{E/F}$. The positive sum of seven squares gives the required form by the Hasse calculation in [Theorem B](https://github.com/jawest/langlands-atg/blob/e1f74e7f7fa771a24db3e260f4bf627c3087c37c/research/reductive-reciprocity/FIELD-CUT-ODD-SO.md#L82-L88). The extension is unramified at every finite place by $144=12^2$ for the absolute discriminants. The unique dyadic place is inert, since $F_v$ has residue field $\mathbf F_2$ and adjoining a primitive cube root of unity gives the unramified quadratic extension.

### Global blocks

Choose the embeddings $\zeta\mapsto\zeta,\zeta^5$ for $\zeta=e^{2\pi i/12}$. For integers $a,b$ satisfying $a+5b\equiv0\pmod{24}$ there is a unitary Hecke character $\theta_{a,b}$ trivial on all finite units with angular exponents $a,b$ and no radial factor. Indeed $1+\zeta$ has phases $\pi/12,5\pi/12$ and relative norm $2+\sqrt3$, the fundamental totally positive unit. Each unit modulo its powers has norm one and hence is a root of unity. The phases also kill $\mu_{12}$ under this congruence. Thus the prescribed character is trivial on the global unit obstruction and extends across the finite ideal class group by taking roots. The ordinary class number of $F$ is one by the Minkowski bound $\sqrt{12}/2<2$. Therefore the restriction to $F$ is $\omega$ for both exponents odd and trivial for both even, by comparing the signs and finite units. Both restrictions kill norms, so $\theta^c=\theta^{-1}$.

Write $\pi(a,b)$ for quadratic automorphic induction of this character. Use [Arthur–Clozel, *Simple Algebras, Base Change, and the Advanced Theory of the Trace Formula*, Ch. 3 §6](https://www.math.toronto.edu/arthur/pdf/30.pdf#page=14), or the classical quadratic theta construction. Nonzero exponents here exclude conjugation invariance. The cusps are self-dual, unramified at finite places and have determinant $\omega\cdot\theta|_{\mathbf A_F^\times}$ by the index-two determinant formula. The real parameters are $I_a,I_b$, where $I_m$ is induction of angular exponent $m$ from $\mathbf C^\times$.

Take
$$
 P_h=\pi(23+24h,5),\qquad T=\pi(14,2),\qquad
 \Psi_h=P_h[1]\boxplus T[2],\qquad h\ge0.
$$
The first cusp has determinant one and is symplectic. The second has determinant $\omega\ne1$ and is orthogonal, since for a self-dual degree-two cusp the exterior square is the determinant. Thus the total type is symplectic. Doubled ordered positive coordinates are $(23+24h,15,13)$ and $(5,3,1)$, yielding compact highest weights $(9+12h,6,6)$ and $(0,0,0)$. In particular the parameter is regular.

The rank-three compact signs are $(-,+,-)$ by [Taïbi §3.1.1, p. 12 and §3.2.2](https://arxiv.org/pdf/1510.08395#page=12). Each block has local sign $-$ at both embeddings, hence global compact sign $+$. The only cross sign has exponent one by [Arthur §1.5, (1.5.6)](https://doi.org/10.1090/coll/061). The determinant of $P_h\times T$ is one, so unramified finite factors contribute one even for the different. At each real place $m>l>0$ with $m$ odd from $P_h$, $l$ even from $T$. The decomposition $I_{m+l}\oplus I_{m-l}$ gives $i^{2m+2}=1$ (see [Chenevier–Renard, p. 45](https://arxiv.org/pdf/1207.0724#page=45)). Hence $h$ in the sense of §3, the sign discrepancy, vanishes for every family index.

### Every finite place

At a split place $v=ww^c$ the two roots of $T_v$ are reciprocal and neither is $\pm1$. Here is a check independent of any choice of extension of the infinity character. Choose $r>0$ with $w^r=(x)$, regard $E$ as embedded by the first embedding, and put $\sigma(\zeta)=\zeta^5$. The $r$th power of the local value is up to inversion
$$
 (x/cx)^7\,\sigma(x/cx).
$$
Its $w$-valuation is $7r$ plus one of $0,r,-r$ because $w\ne w^c$. This algebraic number cannot be a root of unity. Thus the packet at a split place is a singleton with ordinary parameter $\phi_{P_h,v}\oplus T_v^{\rm WD}\nu^{1/2}\oplus T_v^{\rm WD}\nu^{-1/2}$, using $T_v^{\rm WD}$ for the two unramified characters. Here and below $\phi_{P_h,v}$ is the ordinary GL parameter.

At an inert place the character for $T$ takes value one on a uniformizer from $F_v$ by its trivial restriction. Thus the induced parameter is $\mathbf1\oplus\xi$ for $\xi$ the unramified quadratic. Write $\phi_{P_h,v}=\chi\oplus\chi^{-1}$. Its Weil roots at an inert place are in fact $\pm i$ since the inducing character has value $-1$ on that uniformizer. The local Arthur parameter is
$$
 (\chi\oplus\chi^{-1})[1]\oplus\mathbf1[2]\oplus\xi[2].
$$
There are two cells, once each, with central vector $(1,1)$. The two members have the following complete ordinary parameters.

| Whittaker label on the quotient | Ordinary standard parameter | Jordan sizes |
|---|---|---|
| trivial | $\chi\oplus\chi^{-1}\oplus(\mathbf1\oplus\xi)(\nu^{1/2}\oplus\nu^{-1/2})$ | $1^6$ |
| nontrivial | $\chi\oplus\chi^{-1}\oplus(\mathbf1\oplus\xi)\boxtimes S_{2,D}$ | $2^2 1^2$ |

In both rows inertia is trivial. For the second row a separate argument is essential, since the common semisimple Weil spectrum alone would allow joining just one of the two pairs.

**Proof of the second row.** First omit $\chi\oplus\chi^{-1}$ and work on split $\mathrm{SO}_5$. Switch to the discrete tempered parameter $\mathbf1\boxtimes S_{2,D}\oplus\xi\boxtimes S_{2,D}$. The component character $(-,-)$ is trivial on the center. By [Xu, *On the cuspidal support of discrete series*, Theorem 3.3, p. 9](https://arxiv.org/pdf/1504.08364#page=9), giving Mœglin's criterion, it is supercuspidal. Both distinct Weil types have their first even block of size two with negative sign, with no holes and no adjacent signs left to check. Aubert duality fixes a supercuspidal up to the Grothendieck sign, since all proper Jacquet modules vanish. It therefore belongs to the anti-tempered packet too. Restore the non-self-dual pair by [Atobe Theorem 2.5](https://arxiv.org/pdf/2012.07232#page=12) applied both to the anti-tempered parameter and to the tempered one. The same normalized induction of $\chi$ against this supercuspidal is irreducible and belongs to both packets. This proves its ordinary parameter and excludes either rank-one alternative. The other member is the spherical one by (1). Its trivial label fixes the labeling in the table without any assumption on the switch correction.

Finally the global generator for $P_h$ maps to zero, and that for $T$ maps to $(1,1)$, also zero in the quotient. Hence $L=0$. Every finite subset of inert places gives an occurring tensor, once, by taking the second row precisely there. These are **all** tensors for $\Psi_h$ on this form. There are infinitely many inert places by Chebotarev. In particular even changing just the dyadic member preserves all global sign equations.

## 5. Arithmetic inverse and checks

In the convention of [the arithmetic normalization](https://github.com/jawest/langlands-atg/blob/e1f74e7f7fa771a24db3e260f4bf627c3087c37c/research/reductive-reciprocity/FIELD-CUT-ODD-SO.md#L120-L126), $t=\epsilon_\ell^{-1}$ and a length-$d$ block $R$ matches $\pi\nu^{-(2-d)/2}$. For the singleton examples the ordinary standard finite parameter, twisted by $\nu^{-1/2}$, equals
$$
 D_v\left(\bigoplus_i\bigoplus_{j=0}^{d_i-1}R_i\otimes t^j\right)
$$
where the sum means all $i$ and $0\le j<d_i$. Thus ordinary WD really is recovered at finite places, including $v\mid\ell$ when full GL compatibility is used. For the classical weight-18 block one may use the modular Galois representation twisted by $t^{-8}$ in geometric Frobenius normalization, and $t^{-1}$ for $[4]$. The compact real member still requires its discrete real LLC parameter.

In the counterfamily the two geometric blocks can be obtained by inducing the algebraic avatars of $\theta_{23+24h,5}\nu_E^{-1/2}$ and $\theta_{14,2}$ respectively. Their infinity exponents are integral after these twists. Class field theory and induction give the GL comparison, including at the coefficient prime. Neither the semisimple sum nor its evaluated WD chooses which inert places have nonzero ordinary monodromy. For this family the exact extra datum is a finite subset of inert places. In the full anti-tempered range a finite-support tuple of actual local Whittaker labels suffices by §1. Outside that range one should retain actual members unless a separate injectivity theorem applies. No nonsemisimple global extension is inferred.

The following independent controls enumerate the central sign condition directly, check the infinity data and test the two inert monodromies. They do not prove packet membership.

~~~python
from itertools import product
from math import prod

def labels(counts):
    return [e for e in product((-1,1),repeat=len(counts))
            if prod(x**m for x,m in zip(e,counts))==1]

for r in range(5):
    for counts in product(range(1,5),repeat=r):
        assert len(labels(counts))==2**(r-int(any(m%2 for m in counts)))
assert labels([])==[()] and labels([1])==[(1,)]
assert len(labels([2]))==2
assert labels([1,1])==[(-1,-1),(1,1)]
assert all(x*y==1 for x,y in labels([1,1]))
assert (-528)**2 < 4*2**17
for h in range(100):
    P,T=(23+24*h,5),(14,2)
    for a,b in (P,T):
        assert (a+5*b)%24==0
    for m,l in zip(P,T):
        assert m>l+1 and l>1
        assert 1j**((m+l+1)%4)*1j**((m-l+1)%4)==1
    assert [(m-5)//2 for m in P]==[9+12*h,0]
# Frobenius eigenvalues multiplied by a common square root on the
# four half-integral lines. N maps high absolute value to low.
for q in (2,3,7,25):
    f=(q,1,-q,-1)
    for edges in ([],[(0,1),(2,3)]):
        assert all(q*f[j]==f[i] for i,j in edges)
        assert not ({i for i,j in edges} & {j for i,j in edges})
        assert len({j for i,j in edges}) in (0,2)
print("all controls passed")
~~~

