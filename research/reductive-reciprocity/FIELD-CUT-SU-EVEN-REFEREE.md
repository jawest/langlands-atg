# Referee audit of even-cycle multiplicities on definite special unitary groups

**Verdict.** I obtain the stated counts, including the zeros, in [*Even cycles*, revision 2b31d82](https://github.com/jawest/langlands-atg/blob/2b31d82a939e1684a256a4c04e2cd5cbe1956f73/research/reductive-reciprocity/FIELD-CUT-SU-EVEN-TEST.md), relative to the compatible unitary classification specified below. This is a second derivation by the author of the working argument, not independent external refereeing. I would retain the qualification on the spectral inputs. The rank-four lower bound uses only a generic occurrence theorem upstairs and local comparisons, with no non-quasi-split finite places. I do not have a proof of unbounded tempered multiplicity independent of global packet occurrence.

There are three additional conclusions.

1. The restriction step has a direct fixed-central-character formula, valid without an endoscopic classification. It retains a stabilizer projector in general.
2. For the Gaussian construction the prime condition can be weakened to $2n\mid p+1$. This is sharp for a full tame cyclic orbit with trivial derived central character. At $n=4$, the three primes $7,23,31$ already give **64** copies.
3. Over $\mathbf Q(\sqrt{-7})$ there is a second construction with split dyadic place, avoiding all dyadic unitary packet issues. The component at 2 can be held fixed. In rank six **every** $k\ge2$ works, including both parities, with one fixed real and ramified type.

We count copies of an adelic irreducible in the cuspidal spectrum, without weighting by dimensions at a level. Unless indicated otherwise $n\ge4$ is even, $E$ is one of these imaginary quadratic fields, $G=U(I_n)$, $H=SU(I_n)$ over $\mathbf Q$, $T=U(1)$, $q(x)=x/\bar x$, and $\omega=\omega_{E/\mathbf Q}$. The real groups are compact, so the automorphic quotients are compact and the discrete spectrum is cuspidal.

## 1. Source checks and the logical minimum

* [Chen–Zou, *Arthur’s multiplicity formula for even orthogonal and unitary groups*, JEMS 27 (2025), 4769–4843, §§2.1–2.3](https://ems.press/content/serial-article-files/51452?nt=1#page=7). Case U0 requires conjugate-symplectic lines. Use (2.5) and the Kottwitz condition on pp. 4778–79, Remark 2.5 for unramified labels, and [Theorem 2.6 on p. 4780](https://ems.press/content/serial-article-files/51452?nt=1#page=12) for the multiplicity-free sum with **trivial** global character. The theorem covers Hermitian pure inner forms. All strings have length one. Genericity is a property of the parameter. For exactness we also use Theorem 2.1 on p. 4777 to exhaust possible weak transfers.
* [Chen–Zou, *Local Langlands correspondence for unitary groups via theta lifts*, Represent. Theory 25 (2021), 861–896](https://arxiv.org/pdf/2008.01771#page=6), also [JEMS reference 14](https://ems.press/content/serial-article-files/51452?nt=1#page=72). Numbering here refers to the linked author version. §§2.1–2.2 specify the signed determinant and scalar component. Theorem 2.5.1(2),(5),(9) and [Propositions 7.2.3 and 7.3.1, p. 30](https://arxiv.org/pdf/2008.01771#page=30) give temperedness, relevance, determinant twists and changes of Whittaker datum. The twist formula there is on $U(W^\epsilon)$ with $\epsilon=\eta(z_\phi)$, without a plus-only restriction. This matters at 2 in rank six. Conversion between Hermitian and skew-Hermitian spaces by a trace-zero scalar preserves the determinant map and transports the signed discriminant with the compensating factor in §2.1. Keep the same transported datum on the two sides. No odd-residue-characteristic restriction occurs in this theorem. We take the labeling used by the global formula to be the compatible one. The odd-dimensional shortcut of identifying the two groups by rescaling would be wrong here.
* [Ichino, §§5.2 and 5.3.1, pp. 12–13](https://arxiv.org/pdf/2002.09148#page=12) fixes the real convention with $\delta=i$ and $\psi_\infty(x)=\exp(-2\pi i x)$. For positive definite signature the $j$th sign in zero-based decreasing order is $(-1)^j$. Use the global character with this real component and $\psi(\mathrm{Tr}(\delta x)/2)$, with $\delta=\sqrt{-7}$ in the second field, positively imaginary at the real place. Positive real scaling leaves the datum unchanged. At odd unramified inert places these choices have unit conductor in the unramified normalization.
* [JEMS pp. 4771–72](https://ems.press/content/serial-article-files/51452?nt=1#page=3) specifies the dependence on Arthur and Mok and discusses the twisted weighted fundamental lemma and local intertwining relation. A published application of those inputs is not itself a verification of the foundations. For context see [Atobe–Gan–Ichino–Kaletha–Mínguez–Shin](https://arxiv.org/abs/2410.13504) and the [Halleck-Dubé preprint](https://arxiv.org/abs/2611.26750). No new verification of these manuscripts is made here. In particular the good-characteristic geometric comparison and the residue characteristic of a local packet are different questions. The alternative [KMSW Theorem 5.0.5, p. 206](https://arxiv.org/pdf/1409.3731#page=206) explicitly invokes preceding hypotheses. Invoking it without those hypotheses would not remove this qualification. No nongeneric theta-packet comparison or December manuscript is needed.

## 2. A direct restriction formula in a fixed central space

Write $[J]=J(\mathbf Q)\backslash J(\mathbb A)$ with probability measure and $B=[T]$. Set $C=T[n]=Z_H$. The central map followed by determinant is powering by $n$. Take any character $\Omega$ of $B$, with restriction $\zeta$ to $C(\mathbb A)$. Conversely every character of $C(\mathbb A)$ trivial on $C(\mathbf Q)$ extends this way by compact abelian character extension.

**Power test.** For these fields
$$
       T(\mathbf Q)\cap T(\mathbb A)^n=T(\mathbf Q)^n.
$$
For the Gaussian field apply Chebotarev to each $X^d-a$ for $d$ a maximal prime power dividing $n$. Every element in the splitting group fixes some root, since $a$ is locally a power at every completion of $E$. A nontrivial translation over $E(\mu_d)$ would fix none. The remaining group is cyclic for odd $d$, and also for 2-powers since $i\in E$ gives units congruent to one modulo four for $4\mid d$. A generator gives a global root. For $E=\mathbf Q(\sqrt{-7})$ the odd part is unchanged. For $d$ a 2-power, $2$ splits in $E$ and the chosen completion is $\mathbf Q_2$. Its cyclotomic extension has full degree $\varphi(d)$ by total ramification, so the entire remaining splitting group is a decomposition group there. A local root is therefore fixed by the entire group. Combine coprime powers by Bézout. The positive rational norm of a root has $n$th power one. This proves the assertion without a general assumption about even powers. Consequently $B[n]$ is the image of $C(\mathbb A)$, and extensions of $\zeta$ differ by $n$th powers of characters of $B$.

**Formula.** Let $\mathcal V_\Pi$ denote the full isotypic space for $\Pi$ in $L^2([G],\Omega)$, including all its copies. Put $X=\widehat{B/B^n}$, acting by multipliers $M_\eta f=(\eta\circ\det)f$, and $X_\Pi$ the stabilizer of the isomorphism class. Then, as an $H(\mathbb A)$-representation,
$$
 L^2([H],\zeta)\ \simeq\
       \widehat{\bigoplus}_{\Pi\bmod X}
       (\mathcal V_\Pi)^{X_\Pi}\big|_{H(\mathbb A)} .                 \tag{1}
$$
The superscript means fixed vectors under the actual multiplication operators on the isotypic space. It can act on the multiplicity space as well as on the representation. The statement uses compact automorphic spectral theory and unramified principal series, independently of the unitary classification.

**Proof.** The fibre at one of $[G]\to B$ is the embedded $[H]$ by the section $s(a)=\mathrm{diag}(a,1,\ldots,1)$. Its translates by the scalar center give a closed compact subset. Continuous $\zeta$-equivariant functions there extend from $[H]$ by $f(zh)=\Omega(z)f(h)$. In fact the only ambiguity comes from $B[n]$, represented by $C(\mathbb A)$ by the power test. Extend continuously to $[G]$, average to the $\Omega$-character, and approximate by finite-level and finite-real-type vectors. At each such level and real type there are only finitely many automorphic summands by the finite double coset description. Thus the restrictions of the algebraic spectral sum are dense.

For two such vectors integrate $f(hs(a))\overline{g(hs(a))}$ over $[H]$. This is well-defined on $B$ by rational conjugation, invariant by $B^n$ by the common central character, and locally constant on the quotient by the right levels. The average over $B$ is the probability integral on $[G]$ by invariance under the section and kernel. Fourier inversion at one gives
$$
       \langle Rf,Rg\rangle=\sum_{\eta\in X}\langle f,M_\eta g\rangle .
$$
Here $R$ is ordinary restriction of continuous vectors. There is no division by the order of a possibly infinite compact quotient.

Each $X_\Pi$ is finite. At almost all places a spherical irreducible is a subquotient of an unramified principal series. A ramified determinant twist cannot preserve it, by uniqueness of cuspidal support up to Weyl action. At inert unramified places the diagonal torus maps onto integral norm-one units via $q$ on a hyperbolic pair, by unit Hilbert 90. At split places this is the ordinary diagonal determinant. Thus pullbacks of the stabilizers have bounded exponent and ramify only in a fixed finite set. Local power quotients and ray class finiteness suffice. On $\mathcal V_\Pi$ the norm formula gives
$$
         R^*R=|X_\Pi|\mathrm{proj}_{\mathcal V_\Pi^{X_\Pi}},
$$
so restriction extends boundedly there and its image is closed. Twisted spaces have exactly the same image, different orbits have orthogonal images, and density proves (1) after rescaling. This avoids restricting arbitrary measurable functions to a null fibre.

The full determinant Fourier method of the draft also works, summing over all characters of $B$ before fixing a center. Neither proof permits replacing determinant twists by globally automorphic twists in the **local** equivalence test. Compare [Labesse–Schwermer, Remarks 5.3.5 and Theorem 5.4.1](https://arxiv.org/pdf/1812.03033#page=13). Their displayed generic quasi-split multiplicity formula does not apply directly at compact infinity.

## 3. Reconstruction and local falsification tests over the Gaussian field

Let $S$ be a set of $k$ primes $p\equiv-1\bmod 8n$ initially. Choose a unitary Hecke character $\gamma$ of infinity type $z/|z|$ by prescribing at each selected prime a character of exact order $2n$ on $\mathbf F_{p^2}^\times/\mathbf F_p^\times$, and at 2 inverse reduction of units into $\mu_4$ modulo $(1+i)^3$. Write $\theta$ for the product on finite units. For a finite idèle $a$ generating ideal $(x)$ take
$$
                      \gamma_f(a)=\gamma_\infty(x)^{-1}\theta(a/x).
$$
The four Gaussian units reduce bijectively onto the four unit classes. The selected characters kill $i$ and $1+i$ because $(1+i)^4=-4$ and the kernel has order divisible by four. The formula is independent of $x$. Restriction to base idèles gives $\omega$, since on odd dyadic rational units the character is reduction modulo four and the infinity restriction is sign. In particular $\gamma_2(2)=1$ and $\gamma_2(1+i)=e^{-\pi i/4}$. This is an order-eight character, even though the unit factor has order four.

Set $\lambda=\gamma^{-2}$ and $L_j=\gamma^{n-1-2j}$ for $0\le j<n$. These are distinct conjugate-symplectic lines, their product is one, and their ordered half-exponents equal $\rho_n$, giving the trivial compact representation. Put $t_j=j\bmod2$. At every unselected inert odd prime the lines coincide, and take the trivial label. At split places the ratio $\lambda$ has infinite order on a uniformizer by the valuation of a prime generator divided by its conjugate, up to roots of unity. At selected primes the ratio has order $n$ and we use the orbit of labels $e_j+e_{j+1}$, indices cyclic. Identifying lines by multiplication by a character and then reordering them causes exactly this rotation. No reflection of the ordered list is an extra translation.

At 2 the positions repeat modulo four. A bit $b_r$ on a type of multiplicity $a_r$ contributes $a_r b_r$ on the scalar and $b_r$ on **each** of its global line generators, by determinants on the orthogonal multiplicity space. The signed determinant of $I_n$ is $(-1)^{n/2}$, a norm at all odd inert primes. At 2 a norm unit is one modulo four, so the label condition is $\sum a_r b_r=n/2\bmod2$. Write $u_j=b_{j\bmod4}$. The required boundary of the selected word is $w=t+u$. This follows from triviality of the product of all localized characters on each global generator.

* In rank four the four local lines are precisely the odd powers modulo eight. The parameter stabilizer is the cyclic group generated by $\lambda_2$ descended along $q$. Its action on adjacent-pair labels is free. Opposite-pair marks have orbit two and the zero mark has orbit one. They cannot be included in the adjacent count. For $n=4m$ all multiplicities are $m$ and the four rotations of $1100$ are allowed and free, including for even $m$ when the scalar in the local component group is trivial.
* In rank six the exponents modulo eight are $5,3,1,7,5,3$ and the multiplicities are $(2,2,1,1)$. The sign is minus. The required rule is $b_2+b_3=1$ in zero-based notation. Marking only residue 3 gives $w$ supported on $\{1,5\}$. Zero fails and marking residue 1 alone fails despite its odd index. A rotation interchanging the two singletons while preserving the doubled types does not exist. In general for $n=4m+2$ the multiplicities are $(m+1,m+1,m,m)$ and have no rotational symmetry. Mark residue 1 for even $m$, residue 3 for odd $m$. Each marks one odd multiplicity. The local relevance and the absence of extra twists are distinct checks.
* Under a Whittaker change the multiplier in local Proposition 7.3.1 is $(-1)^{\dim\phi^a}$. A reflection on one multiplicity coordinate flips its bit even when its type occurs twice. Pullback adds the all-ones vector. At the real place changing the convention complements the alternating signs. Coherent rescaling by a rational factor changes an even number of local data by the product formula for $\omega$. With the marks transported this leaves the total boundary test unchanged. In rank six complementing just the real signs while holding the finite bits fixed would change the target and is not a valid comparison.

## 4. Counting and proving exactness

Locally the commutant on restriction to $H_v$ is acted on by the finite abelian $T_v/T_v^n$ since scalars act centrally. Each character space is a determinant intertwining space of dimension one for a self-twist and zero otherwise. If two restrictions overlap, their central characters agree on $T_v[n]$, and their ratio extends after factoring through $T_v^n$ by local character extension. Aligning them, the same argument gives equivalence up to a local determinant twist. For the free choices above, the commutant is scalar. For the rank-four zero mark it is generated by a single order-four intertwiner after rescaling its fourth power. Its four powers span distinct character spaces, so restriction has four inequivalent constituents, each once. In all cases the restricted tensor product of specified irreducibles is irreducible by the finite-block commutant argument. Temperedness descends through the finite-index scalar times derived subgroup modulo the scalar center.

The occurring lists have trivial scalar character by unramified comparison of the product and character uniqueness after pullback by $q$. Even a list failing the product test specifies actual local representations. Its central character can be checked one factor at a time by adding another selected prime away from that factor and supplying the missing even label there. The original congruence keeps all previous nonsplit parameters unchanged. Split central characters follow directly from the GL determinant. Thus a zero in the count refers to a well-defined nonoccurring tensor.

In (1) use $\Omega=1$. Between two candidate tensors the local twist must be trivial off $\{2\}\cup S$, by scalarity at remaining inert primes, the infinite-order interval at split primes and surjectivity of real powering. Such an automorphic character is trivial since $T(\mathbf Q)$ is dense in the product over this finite set, by weak approximation lifted through $q$. This proves both distinctness of global twist orbits and triviality of $X_\Pi$, even for the zero dyadic mark. Each admitted list therefore contributes one orthogonal copy of each constituent.

For completeness, any other contributing orbit would have an upstairs member locally twist-equivalent everywhere. At good places the twist is unramified and cancels in the partial products
$$
             L^B(s,\Sigma\times(\Sigma^\vee\otimes\chi)),
             \qquad \chi=1,\lambda^{-1},
$$
where here $B$ denotes omitted places and $\Sigma$ the unitary cuspidal support of the weak transfer. Longer strings are excluded first by distinct absolute values within such a string at a good split prime. The remaining blocks are inequivalent unitary cusps. At $\chi=1$ the pole order at one for the original data is $n$, hence the competitor must have $n$ lines by the [partial Rankin–Selberg pole theorem](https://people.math.osu.edu/cogdell.1/pcmi-www.pdf#page=48), cf. [Jacquet–Shalika](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf) and [Jacquet–Piatetski-Shapiro–Shalika](https://www.math.columbia.edu/~hj/Rankin%20Selberg%20convolutions.pdf). At $\chi=\lambda^{-1}$ the pole order is $n-1$ by nonvanishing of the other unitary character factors. Thus the competitor has $n-1$ directed edges of multiplication by $\lambda$ on $n$ vertices. The graph has in- and out-degrees at most one and no cycle. It is a single path. The ratio between the two initial lines kills base idèles since both restrict to $\omega$, and descends via $q$ to an automorphic twist. It has exponent dividing $n$ by product-one comparison, as needed for (1). After untwisting, local overlap allows exactly the counted orbits. This argument proves the upper bound even when there is no admitted original word, by comparing with its abstract parameter.

**Independent counting check.** For a fixed boundary $w$ the number of words is
$$
 2^{-n}\sum_{\epsilon_j=\pm1}
     \left(\prod_{j:w_j=1}\epsilon_j\right)
     \left(\sum_{j\bmod n}\epsilon_j\epsilon_{j+1}\right)^k.       \tag{2}
$$
This is Fourier inversion on vertex bits. It vanishes unless $k$ has the parity of the number of odd marked vertices, by changing signs on the odd color class. If $r$ edges have boundary $w$, their complement gives the only other solution by connectedness of the cycle and degree two. Thus (2) equals
$$
 C_n(k,r)=k![z^k]\{(\sinh z)^r(\cosh z)^{n-r}
                    +(\sinh z)^{n-r}(\cosh z)^r\}.
$$
In $4m$ dimensions each dyadic rotation leaves one adjacent pair in every period of four, so $r=m$ and the result is $4C_n(k,m)$. In $4m+2$ dimensions the surviving marked positions are spaced by four in increasing order, numbering $m$ for even $m$ and $m+1$ for odd $m$. Pairing consecutive marks uses $2m$ or $2m+2$ edges, complementary sizes. The result is $C_n(k,2m)$. These formulas require $k\ge\min(r,n-r)$ and $k\equiv r\bmod2$, sufficient by inserting doubled edges. The four extreme sign assignments in (2) give $n^k/2^{n-2}$ per target on the admissible parity, and all other bases have modulus at most $n-4$.

For rank four the adjacent boundary is automatic on odd words, so each of $4^k$ words has exactly one matching dyadic rotation. For the zero dyadic mark and positive even $k$, exactly one last edge after each odd prefix reaches $t$. The result is $4^{k-1}$ for **each** of the four constituents. At $k=0$ that zero mark gives none. At rank six $C_6(2,2)=2$ and $C_6(4,2)=80$.

## 5. Sharp tame prime condition and dyadic correction

At an odd inert prime suppose the local lines are one full orbit $D\lambda_p^j$ under a tame translation of exact order $n$. Thus $n\mid p+1$ and $D$ restricts to $\omega_p$. Let $\mu$ be the character of $T_p$ pulling back to $\lambda_p$. The determinant pulls back from the central character by the standard unitary normalization. The common factor $D^n$ contributes trivially on $T_p[n]$: on units $D$ kills base units and descends along $q$ on units, so its $n$th power is trivial on this subgroup. The remaining factor is $\mu^{n(n-1)/2}=\mu^{n/2}$. It is the unique quadratic residue character of $T_p$, trivial on $T_p[n]$ exactly when $(p+1)/n$ is even. This proves necessity for trivial derived center within this orbit model. It also follows directly for occurring global lists from the unramified product comparison and character uniqueness. This argument concerns a full orbit and a trivial central requirement, not arbitrary local packets.

Conversely allow **any** primes $p\equiv-1\bmod 2n$. Use the same order-$2n$ unit characters $\theta_p$. Put $P=\prod_{p\in S}\theta_p(1+i)$, so $P^4=1$ and $\prod\theta_p(i)=P^2$. At 2 replace inverse reduction by the character on the same four-element quotient sending $i$ to $-iP^{-2}$. The product now kills Gaussian units as required, the base restriction is unchanged, and
$$
            \gamma_2(1+i)=e^{-\pi i/4}P^{-1}.
$$
This is a primitive eighth root. If $\gamma_2^0$ denotes the original dyadic character, the new one is $(\gamma_2^0)^a$ for some odd $a\bmod8$, since the uniformizer determines this power and the unit value on $i$ is its square. All multiplicities, rotations and boundary equations in the new line order are unchanged. For the central-character check on nonoccurring lists add a prime with the original stronger congruence, which leaves $P$ unchanged.

When $4\mid n$, multiplication by $a$ induces an affine permutation with slope $\pm1$ on the four residue positions, preserving the adjacent orbit. The same dyadic restricted member therefore works for **all** these sets. For $n=4m+2$ one must distinguish the two shapes obtained when $a$ is $1$ or $3$ modulo four. In fact $a\equiv1\bmod4$ means $P=\pm1$, so the new lines differ from the original by a common twist at 2 and the marks stay in the same order. When $a\equiv3\bmod4$, the heavy pair is reversed after translation: the affine slope is $-1$ and aligning the heavy pair $\{0,1\}$ forces $j\mapsto1-j\bmod4$. This exchanges the two possible singleton marks within each equal-multiplicity pair. The restricted member with the original index prescription can change. To hold it fixed, take $P^2=1$, for instance by selecting even $k$ primes all congruent to $-1\bmod4n$. For rank six this includes $23,47$. The numerical multiplicity itself does not require this extra condition.

## 6. A family removing dyadic packet input entirely

Take $E=\mathbf Q(\sqrt{-7})$, $\delta=\sqrt{-7}$ and $n=2h$. Now 2 splits. The ring has class number one by the imaginary quadratic Minkowski bound $2\sqrt7/\pi<2$, and units $\pm1$. At 7 take the quadratic residue character on units modulo $\delta$, with value $-1$ on $-1$. At $k$ selected inert primes $p\equiv-1\bmod4n$ use order-$2n$ residue characters as before. They kill $\delta$ since its square is rational and the kernel has even order. Infinity and the generator formula of §3 give a Hecke character restricting to $\omega$. Indeed the rational unit factor at 7 is the quadratic character modulo seven, and the real character is sign. At 7 its value on $\delta$ is $-i$, so $\lambda_7=\gamma_7^{-2}$ is unramified quadratic. The two types, indexed by even and odd positions, have multiplicities $h,h$. The signed determinant requires scalar bit $h\bmod2$ because $-1$ is nonsquare modulo seven.

At **7** use two marks, one bit on either type. Both are relevant and form a free orbit under the quadratic translation. Their pullbacks are $t$ and its complement. Therefore the allowed boundaries are zero and the all-ones vector, and the exact multiplicity is
$$
                 C_n(k,0)+C_n(k,h).                                 \tag{3}
$$
Indeed the two full-boundary solutions are the two perfect matchings. At all other places the proof of §§3–4 applies with 7 replacing 2. In rank four this is $4^k/2$ for positive even $k$, and zero for odd $k$. In rank six even $k$ uses the empty-boundary target and odd $k\ge3$ uses the full boundary. The first two positive cases $k=2,3$ give 6 and 12. When $4\mid n$ even the ramified finite group is quasi-split. For rank six the sign at 7 is negative and we still use the non-quasi-split comparison to identify the two markings on restriction.

**Freezing the split place.** Write $\pi=(1+\delta)/2$ of norm 2, $\alpha=\pi/\bar\pi=(-3+\delta)/4$. Require in addition that $\alpha$ reduce to a $2n$th power in the norm-one group at each selected prime. Then $\pi$ represents a $2n$th power in the residue quotient via $q$, hence every selected character kills it and also $\bar\pi$. Both local components of the inducing character above 2 are now fixed by the generator formula. There are infinitely many such primes. In the finite Galois extension
$$
           E(\mu_{4n},\alpha^{1/(2n)})/\mathbf Q
$$
choose the Chebotarev class of complex conjugation. Normality follows because conjugation sends $\alpha$ to its inverse. At a prime above $p$ with Frobenius exactly conjugation, the chosen complex root of modulus one reduces to an element $x$ satisfying $x^p=x^{-1}$. It lies in the norm-one group and supplies the required root. The Frobenius restrictions give inertness and $p\equiv-1\bmod4n$. This shows that the variant fixes the component at 2 as well as that at 7, rather than merely keeping ramification away from 2.

For $n=6$ there is also a useful **lower bound without any rotation assertion at the negative inner place**. Keep the mark at 7 pulling back to $t$ throughout. Even $k$ gives $C_6(k,0)$ orthogonal copies from rotations at the odd unramified places alone. Even without computing the restriction at 7, a common irreducible constituent can be chosen there by the finite quotient commutant argument. To see orthogonality one only needs that any automorphic intertwining twist is supported on $S\cup\{7\}$, hence trivial. This removes a local twist dependency but still needs upstairs occurrence. I would not advertise a classification-free automorphic theorem. The power test, restriction formula, Hecke constructions and word counts are independent of that input.

### Reproducible checks

This checks (2) by sign sums independently of counting edge walks, then searches for primes satisfying the split-dyadic freezing test.


~~~python
from itertools import product
def fourier(n,k,w):
    s=0
    for e in product((-1,1),repeat=n):
        b=1
        for j in w: b*=e[j]
        s+=b*sum(e[j]*e[(j+1)%n] for j in range(n))**k
    assert s%(2**n)==0
    return s//(2**n)

for k in range(9):
    adj=sum(fourier(4,k,{1,3}^{a,(a+1)%4}) for a in range(4))
    assert adj==(4**k if k%2 else 0)
    if k and k%2==0: assert fourier(4,k,{1,3})==4**(k-1)
assert [fourier(6,k,{1,5}) for k in [2,4]]==[2,80]
assert [fourier(6,k,[])+fourier(6,k,range(6)) for k in [2,3]]==[6,12]

from math import isqrt
def good(p,n):
    if (p+1)%(4*n) or pow(-7,(p-1)//2,p)!=p-1: return False
    def mul(x,y):
        a,b=x
        c,d=y
        return ((a*c-7*b*d)%p,(a*d+b*c)%p)
    r=(1,0)
    b=((-3*pow(4,-1,p))%p,pow(4,-1,p))
    h=(p+1)//(2*n)
    while h:
        if h%2: r=mul(r,b)
        b=mul(b,b)
        h//=2
    return r==(1,0)
for n in [4,6]:
    print(n,[p for p in range(4*n-1,16000,4*n)
        if all(p%j for j in range(2,isqrt(p)+1)) and good(p,n)][:4])
# 4 [271, 607, 1487, 1567]
# 6 [1487, 2063, 2663, 2903]
~~~
