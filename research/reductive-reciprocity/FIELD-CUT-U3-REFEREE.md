# The definite U(3) inverse and a second proof of the double-string rule

Referee report on [FIELD-CUT-U3-COMPLETENESS, revision 5053a87](https://github.com/jawest/langlands-atg/blob/5053a87f2ead46375ff836a09fa94cd78e524147/research/reductive-reciprocity/FIELD-CUT-U3-COMPLETENESS.md).

**Verdict.** The arithmetic test survives under the specified strong GL comparison and the stated classification inputs. The double row needs no GL conjecture. The local minus entry has ordinary tempered label $(-,-)$ on the indicated positive space and a rank-one Deligne operator. The global sign in the draft, including the odd constant from the different, is correct. The unramified and the wildly ramified dyadic tests in §6 give opposite answers for the empty selection.

The original 1992 Rogawski chapter was not available to me for direct inspection. I checked the published compact formula in Bellaïche–Chenevier and the published local calculation in Haan. Sections 2–4 give another proof using **quasi-split** packets, two real replacements and a finite exhaustion. In particular the argument does not depend on interpreting a projective formula for an arbitrary central character. It uses the endoscopic results at the level stated in the cited works, including their hypotheses. The alternative proof uses the indicated anti-tempered packet and Jacquet results in preprint form. No independent certification of stabilization or of the GL statement file is intended.

## 1. Normalization and result

Put $F=\mathbf Q(\sqrt3)$, $E=F(i)$, $G=U(I_3)$, $\omega=\omega_{E/F}$, $h=|\cdot|_E$. Use $\zeta_{12}\mapsto\zeta_{12},\zeta_{12}^5$, geometric reciprocity, cyclotomic e, $\mathrm{HT}(e)=-1$, and a fixed $\iota:\overline{\mathbf Q}_\ell\simeq\mathbf C$. Write $P_j=-\mathrm{HT}_{\iota^{-1}j}$. All Galois objects are continuous over finite coefficient extensions, up to isomorphism over the algebraic closure, de Rham above $\ell$ and unramified almost everywhere. Let c be a real complex conjugation.

For geometric lines $x,y$ with $xx^c=e,\ yy^c=1$ put
$$
 R=x\oplus y\oplus xe^{-1},\quad
 p_j=P_j(x),\quad b_j=P_j(y),\quad k_j=2p_j-1,\quad d_j=k_j-2b_j.
$$
Singleton weights are written as integers. Use rank-one reciprocity to write $X,Y$ for the corresponding algebraic Hecke characters and put $\lambda=Xh^{-1/2},\ \beta=Y,\ \xi=\lambda/\beta$. The two unitary characters have trivial conjugate product, hence kill base norms. At infinity their angular powers in $z/|z|$ are odd and even respectively, so their restrictions are $\omega$ and 1. At any finite inert place $v$ write $w\mid v$ and
$$
                         n_v=a_{E_w}(\mathrm{WD}(xy^{-1})).
$$
The norm twist leaves this conductor unchanged, also above $\ell$ with potentially semistable WD. There is no half Tate character in the definition.

The representations with standard good polynomials over E matching R are indexed by finite sets S of inert places subject to
$$
 |d_j|\ge3\text{ at both places},\qquad
 |S|\equiv 3+\#\{j:d_j>0\}+\sum_{v\ \mathrm{inert}}n_v \pmod2. \tag{1}
$$
Every accepted tensor occurs once. The compact highest weight is the decreasing rearrangement of $(p_j,p_j-1,b_j)$ minus $(1,0,-1)$. At split places take the GL Langlands quotient for the three evaluated lines. At inert places use the following table, suppressing w.

| choice | representation | ordinary standard parameter | ordinary label |
|---|---|---|---|
| outside S | quotient $Q$ | $\lambda h^{1/2}+\beta+\lambda h^{-1/2}$ | $+$ on the singleton good bit |
| in S | supercuspidal $T$ | $\beta+\lambda\boxtimes S_{2,D}$ | $(-,-)$ |
| excluded | discrete principal-series constituent $J$ | same as T | $(+,+)$ |

Here $S_{2,D}$ is Deligne's two-dimensional factor. The last two rows are different representations in **one ordinary packet**. The first and second rows form the relevant pair in the Arthur calculation.

## 2. Primary-source checks

The discriminants $12,144$ imply finite unramifiedness of E/F. The primes over 2 and 3 are inert by adjoining a primitive cube root and i, respectively. The signed determinant $-1$ is a unit norm at each finite inert place. In particular all these spaces are positive pure forms.

[Bellaïche–Chenevier, Astérisque 324, Appendix A.10, printed pp. 282–84](https://www.numdam.org/item/AST_2009__324__R1_0.pdf#page=295) describe $\eta[2]+1$ and specifically on [p. 283](https://www.numdam.org/item/AST_2009__324__R1_0.pdf#page=296) separate the discrete principal-series constituent from the supercuspidal, distinguish the two base changes, exclude compact half-weights $\pm1/2$ and assign minus precisely to compact and supercuspidal choices. They cite [101], Rogawski, *The multiplicity formula for A-packets*, pp. 395–419. Their local paragraph uses $\mathbf Q_l$ notation. For our finite extensions the checks below avoid an inference from notation. [Bakić et al., Theorem 3.11(1), pp. 14–15](https://math.mit.edu/~sdlh/papers/aws.pdf#page=14) are a further check when $\beta=\lambda^{-2}$, since then $\xi=\lambda^3$.

For general center take $\eta=\xi$. By Hilbert 90 write $\beta(a)=\nu(a/a^c)$ for a norm-one torus character. Tensor by $\nu\circ\det$. On $\mathrm{diag}(a,t,\bar a^{-1})$ this supplies $\beta(a)\nu(t)$. At infinity it adds $b_j$ to all three coordinates. Multiplication of automorphic functions by this character preserves multiplicity, and on the center the resulting pullback is $\xi^2\beta^3=\lambda^2\beta$. This reduces the singleton to one without solving a cube-root equation.

For the finite comparison use [Haan, Pacific J. Math. 286 (2017), (2-1), pp. 73–74](https://msp.org/pjm/2017/286-1/pjm-v286-n1-p04-p.pdf#page=8), [§3, Theorem 3.2(i)–(v), (3-1)–(3-3), pp. 78–80](https://msp.org/pjm/2017/286-1/pjm-v286-n1-p04-p.pdf#page=12). Take the Hermitian source line of sign a, skew target $iI_3$, trace-zero element i, splittings $(\lambda,\lambda^3)$ and source base-change character $\Phi=\beta\lambda^2$. The target sign is $\omega_v(i^{-3}(-1)^3\det(iI_3))=+1$. Then
$$
 \Phi\lambda^{-2}=\beta,\quad \Phi\lambda^{-3}=\xi^{-1},\qquad
 r_v=\epsilon(1/2,\xi^{-1},\psi_v(\mathrm{Tr}_{E_w/F_v}(i\,\cdot))).
$$
The lifts have the first two ordinary parameters in the table for $a=r_v,-r_v$, respectively. The source label is a, so the singleton determinant value is $ar_v$. On the supercuspidal branch it is $-1$; the other value is also $-1$ since the scalar must act positively. This avoids relying on the ambiguous printed $\theta_2$ in the last part of (3-3). Haan's hypotheses are local characteristic zero, and p. 78 n. 1 explicitly addresses Howe duality at residual characteristic two. The single non-tempered good bit is the one on $\beta$, since the two outside characters are paired. The ordinary signs here are not absolute labels in a larger theta packet.

## 3. Independent quasi-split calculation at finite places

Here and in §4 assume the quasi-split packet identities of [Mok, Theorems 2.5.1–2 and 3.2.1](https://arxiv.org/pdf/1206.0882#page=32) with their endoscopic inputs. For the alternative argument we explicitly use [Atobe–Gan–Ichino–Kaletha–Mínguez–Shin, Hypotheses 5.1.1 and C.0.1, Theorem 5.4.1](https://arxiv.org/pdf/2410.13504#page=102), i.e. the tempered endoscopic identities required there and their co-tempered construction. Compare [Liu–Lo–Shahidi, Theorem 1.3 and Lemma 5.7](https://arxiv.org/pdf/2405.17407v2#page=14). Only quasi-split groups occur in these local uses.

Switch the two $\mathrm{SL}_2$'s of $\lambda[2]+\beta$. The tempered parameter has exactly the two labels $(+,+),(-,-)$ on the positive form, since the scalar is $(1,1)$ in bit coordinates. The co-tempered comparison takes Aubert duals. The correction character is trivial here: it factors through the order-two scalar quotient and is trivial on $s_\psi$, the length-two flip generating that quotient. Thus T, being supercuspidal, stays T with label $(-,-)$.

To check the other dual independently let $I=\lambda h^{1/2}\rtimes\nu$ denote normalized induction. The positive-labelled tempered J has normalized Jacquet module $\lambda h^{1/2}\boxtimes\nu$. In detail [Theorem C.4.3, p. 174](https://arxiv.org/pdf/2410.13504#page=174) with $\rho=\lambda,\ x=1/2,\ k=1$ removes precisely the length-two summand for the positive sign. There are no other terms: J is discrete, so Casselman's criterion requires a strictly positive exponent. The [Jacquet transfer diagram, pp. 169–70](https://arxiv.org/pdf/2410.13504#page=169) applies to arbitrary real exponents before the half-integrality specialization. For the stable tempered sum a positive outer GL character must occur in the cuspidal support of the GL packet transfer $\beta\times\mathrm{St}_2(\lambda)$, leaving only $\lambda h^{1/2}$. Indeed for any other character the twisted Jacquet projection vanishes, transfer downstairs is injective already on the norm-one torus by independence of its base-change characters, and the ordinary Jacquet sum has nonnegative coefficients. Thus this argument does not silently apply Theorem C.4.3 outside its range.

In relative rank one the Aubert expression is, up to sign, $[I]-[J]$. Frobenius reciprocity embeds J in I. The difference is an irreducible positive class by Aubert duality and must be the non-tempered Langlands quotient Q. Its ordinary parameter follows by [Chen–Zou, local Theorem 2.5.1(5)–(8)](https://arxiv.org/pdf/2008.01771#page=6). Consequently the small quasi-split Arthur labels on the two **original blocks** are $(+,+)$ for Q and $(-,-)$ for T. The argument uses no odd-residue restriction and distinguishes ordinary from Arthur labels even when a block bit disappears under evaluation.

## 4. Transferring the global count with two real replacements

This gives a way to check the applicability of the compact theorem without importing a small nongeneric inner-form packet equality. Write $V^*=\mathrm{diag}(1,1,-1)$, quasi-split everywhere. At every finite place it is isometric to $I_3$. Take $\psi=\lambda[2]+\beta$. Use [Chen–Zou (CZ), §§3.1–3.3, Theorem 3.1](https://ems.press/content/serial-article-files/51452?nt=1#page=15) with $r=4,\ H=U(5,5)$ of dimension ten, $\chi_V|_F=\omega,\chi_W|_F=1$, and
$$
              \Theta\psi=(\psi\chi_W^{-1}\chi_V)+\chi_V[7].
$$
Use the same H, splittings and upper Whittaker normalization throughout. Choose $\chi_W$ a sufficiently high even power of the character in §6 so the old real entries lie strictly to one side of the new seven-term interval at each place. This is possible whenever the small lists are regular.

**Real entries.** In the positive compact convention the ordered ordinary singleton labels are $+,-,+$. For the quasi-split real group take the discrete series with the length-two interval on the positive side and the singleton on the negative side. Both choices are available precisely in the calculation here with $|d_j|\ge3$. The compact type has signs $(-,+)$ on the length-two and singleton blocks after multiplication, the quasi-split choice $(-,-)$. Indeed the two adjacent positions have product minus, and the remaining position is first or last. On the quasi-split group this is also the small Arthur label by [Mœglin–Renard (MR), (1.1)–(1.4), Theorem 1.1](https://arxiv.org/pdf/1804.06121#page=4). The compact two-coordinate Levi induces the same module after refining its compact flag.

Here are details justifying those signs on the **upper** packet. For either ordinary discrete parameter use [CZ Theorem 6.3, p. 4796](https://ems.press/content/serial-article-files/51452?nt=1#page=28) to lift its member. The three old singleton labels pull back to the ordinary ones. These are alternating on the adjacent pair by [Atobe, Theorem A.4](https://arxiv.org/pdf/1610.07794#page=45). MR gives a singleton with b predecessors and negative-side bit q the sign $(-1)^{b+q}$; hence the two are on the same side. Merging them into a compact $U(2)$ preserves the module: their weights after subtracting the upper half-sum agree, and Borel induction inside the compact factor yields the determinant character in the single compact degree. Induction in stages then gives the claimed equality. The inducing exponent for center a and length d in dimension M is $a+(d-M)/2+b$, with the plus sign corrected in [Ichino §5.3.2, p. 14](https://arxiv.org/pdf/2002.09148#page=14). MR's exponent for the merged block is $db+q_{\rm total}+\binom d2$, exactly the singleton sum. The long block is unaffected. Changing upper Whittaker class changes a length-d sign by $(-1)^d$, compatible with this product. The pullbacks asserted above follow in the fixed small convention. The two real replacements therefore leave the global product unchanged. If $|d_j|=1$, the old evaluated list repeats. Equality of infinitesimal characters between the lifted ordinary and proposed packets would cancel the common seven-term multiset and give a repeated compact Harish-Chandra entry, impossible.

**Lower bound.** By Mok Theorem 2.5.2 the specified quasi-split tensor occurs discretely for every $(-1)^{|S|}=W(\xi)$. The global character on each block is this root number by [CZ Proposition 5.4](https://ems.press/content/serial-article-files/51452?nt=1#page=24); the two real signs cancel on each generator. Such a tensor lifts discretely by CZ Theorem 3.1. The good up-lift formula (4.2) identifies its upper class. Replace both real entries by the compact up-lifts. By the real calculation the upper character product is unchanged, so the new upper tensor still occurs. It is the abstract lift of the compact candidate by the finite isometries. The inequalities
$$
 m_{\rm disc}(\pi)\le m_{\rm disc}(\theta^{abs}\pi)
 \le m(\theta^{abs}\pi)\le m(\pi)
$$
have equal outer terms on the compact quotient, proving occurrence. No invocation of CZ Assumption 7.2 on $V^*$ is legitimate here: its Witt index is one, and the length-two block has bare degree one. The argument only lifts **upwards** there.

**Exhaustion.** Each prescribed inert place can see either Q or T in an occurring tensor, by adjusting parity at a second inert place. The local upper packet has three distinct good blocks of lengths $2,1,7$, hence exactly four distinct entries with distinct labels after scalar quotient by the co-tempered result of §3. Now replace $I_3$ by $aI_3$ with a totally positive global scalar of odd valuation at this place. This preserves the group and automorphic functions and changes its local isometry class. The same two tensors still give discrete lifts with identical upper good class. The two pairs of local lifts are disjoint by the low-rank bijection over **all isometry classes** in CZ §3.2, p. 4783. They exhaust the four slots. For the fixed positive form there is therefore no third possibility. The split upper packet is singleton and the real entry was forced by infinitesimal character. All indicated upper entries have multiplicity one.

Changing just one inert choice now changes the pulled-back upper character nontrivially: both original block generators survive locally and give a basis of the upper scalar quotient. Thus the other parity fails by comparison with an admitted tensor differing at one place. Any hypothetical additional compact occurrence with these good data would lift into the same upper class by CZ (4.2) and good support uniqueness. This proves the full multiplicity claim including zero. The argument does not require the absolute labels on the two finite upper lifts to be the small ordinary labels.

## 5. The coefficient prime and the scope of the inverse

[The pinned GL target, lines 37672–75](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L37672-L37675) includes the isobaric comparison as a separate conjunct. Under conventional interpretation use [lines 22460–77](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L22460-L22477) for existence, irreducible/cuspidal equivalence and compatibility, then [19504–17](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L19504-L19517) on a singleton. [HasWeights](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L8448-L8452) uses inverse cyclotomic to power a, so e has $a=-1$. For purity weight w the angular and norm coordinates are $(w-2a,-w/2)$. By the [complex character convention](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L8734) these mean algebraic powers $(-a,a-w)$. In particular e has $w=-2$, hence powers $(1,1)$. At $w'\mid\ell$, the crystalline Frobenius of e iterated by the residue degree gives $q_{w'}^{-1}$, the same direction as geometric reciprocity. For the line x in §1 the powers are $(p,1-p)$, and $xe^{-1}$ has powers $(p-1,-p)$. Confusing a labelled embedding with its underlying prime, or computing $n_v$ from raw Galois inertia above $\ell$, would invalidate the inverse.

For completeness the exact other tests are as follows. Require distinct $P_j(R)$ at each oriented embedding. On the three generic partitions take distinct individually conjugate-self-dual irreducibles. The corresponding GL cusps are CSD by good uniqueness, so their real central norm exponents force $w=0$. The distinct angular characters of exponents $2P_j$ force plus parity by localization of the simple seed [Mok §§2.4–2.5](https://arxiv.org/pdf/1206.0882#page=28). No automorphic regularity inspection remains. At each inert place form the matrix of multiplicities modulo two of good conjugate-orthogonal types in each full WD block, including Deligne. Allowed local bit vectors annihilate the row-sum vector $M_v{\bf1}$. Require $\sum_v M_v^tu_v$ equal the sum of the two basis vectors for the blocks containing the middle weights. This follows from CZ Theorem 2.6 and the finite tempered bijection. The triple $ye+y+ye^{-1}$ gives the unique determinant character from y, by strong approximation on the derived group off a good split place. The products $uu^c$ on the line factors distinguish both strings and their ordering. The five cases exhaust by CZ Theorem 2.1. Good split primes suffice by Chebotarev since the remaining inert primes of E have density zero.

The finite generic comparison also follows by twisting a binary cusp by $\mu$ below, a cubic by 1, and correcting the geometric normalization by $\tau_n^{-1}h^{(n-1)/2}$ for that twist $\tau_n$. Use [Caraiani away from the coefficient prime](https://arxiv.org/pdf/1010.2188#page=1) and [above it, Theorem 1.1](https://arxiv.org/pdf/1202.4683#page=1). For a binary full section use [BLGGT Theorem 2.1.1(1)](https://arxiv.org/pdf/1010.2561#page=33) on $(\Pi\mu,1)$; its symmetric conjugate pairing takes values in $e^{-1}$ over E and the correction has conjugate product e. Odd irreducibles have positive sign by dimension. On exchanged lines take the symmetric hyperbolic pairing. Over algebraically closed coefficients the commutant acts transitively on these pairings, so the full section adds no local selection. These uses of the GL clauses are conditional. Cofinite Matching alone would not justify the weight argument.

## 6. Wild dyadic test and the different

For the positive-exponential global trace character scaled by i, split factors cancel by opposite additive scalings and inverse characters. Tate's complex constant is $i^{|d_j|+d_j}$. At an inert place write $\xi$ as the negative unramified quadratic times a character $\alpha$ trivial on base scalars. The twist contributes $(-1)^{n_v+D_v}$ where $D_v$ is the different exponent of F. The other constant is one. Indeed for $n=n_v>0$, base rescaling to conductor zero changes nothing for $\alpha$. Group the Gauss sum by base units modulo $\pi^n$. Each orbit representative u contributes
$$
 q^{-n}\alpha^{-1}(u)\left(q^n{\bf1}_{T(u)=0\bmod\pi^n}
 -q^{n-1}{\bf1}_{T(u)=0\bmod\pi^{n-1}}\right),
 \quad T(u)=\mathrm{Tr}_{E_w/F_v}(iu).
$$
Perfect trace pairing and counting give exactly the scalar kernel at each positive level. The first term sums to one, and the second vanishes by primitivity on the reduction kernel (the whole quotient for $n=1$). For $n=0$ the remainder is trivial. This works for the inverse as well. The different $(2\sqrt3)$ has exponents 2 and 1 at the two inert primes, giving (1). Omitting the different reverses every answer.

For a concrete control let $\mu$ have angular powers $(23,5)$, unramified at finite places. The Minkowski bounds $18/\pi^2,\sqrt{12}/2$ give both class numbers one. The norm of $1+\zeta_{12}$ is $2+\sqrt3$, generating the positive units, and the norm-one units are $\mu_{12}$. Thus $\zeta_{12},1+\zeta_{12}$ generate the units. The phases cancel since $23+5\cdot5=48$ is divisible by 24. Inverse infinity evaluation on ideal generators gives the finite values, and restriction is $\omega$ by class number one and the real signs.

Set $\lambda=\mu$. First take $\beta=1$. Now $d=(23,5)$, the root number is negative and the empty choice fails. Next prescribe $\beta$ via a character of the norm-one torus with circle weights $(-1,0)$. At 2 send the class of $\zeta_{12}$ to $\zeta_{12}$ modulo the third principal congruence group and take trivial data on all other finite maximal compacts. The dyadic quotient has order $3\cdot2^2=12$ by unramified unit descent. The root of unity has order 12 there, since $v(i-1)=1$, $v(-2)=2$, and the order-three part survives reduction. In particular the character is nontrivial on $-1$ at level two. Global existence follows because the finite and archimedean prescriptions cancel on norm-one units and every norm-one ideal is $J/J^c$ with J principal. Pullback by $u/u^c$ preserves the conductor: invariant reductions of units are base units and can be divided out. Thus $n_2=3$ and $d=(25,5)$. Both real tests pass but the empty choice now succeeds. This example does not reduce to the projective case by a determinant twist: the central pullback $\lambda^2\beta$ is nontrivial on the dyadic order-three subgroup, on which every cube is trivial.

For $\ell=2$ the two examples have $P_j(x)=(12,3)$ in the sense of the two oriented labels and $P_j(xe^{-1})=(11,2)$. The wildly ramified y has labels $(-1,0)$. The local source constants $r_2,r_3$ are $(+,-)$ in the first test and $(-,-)$ in the second. A single minus at 2 occurs in the first, and the pair $\{2,3\}$ occurs in the second. In either admitted case the ordinary N at 2 has rank one although the arithmetic direct sum has zero N. Both examples therefore reject an ordinary all-place identification even at the coefficient prime.

The following code checks the orbit sums for all possible nontrivial character orders on the reduction kernels at the two small primes through level six. It uses scalar orbits and the size of the reduction kernel, so it checks the cancellation independently of a choice of local uniformizer. The calculation uses only the image of a nontrivial character, which can have any dividing order greater than one.

~~~python
from cmath import exp, pi
for q in (2,3):
    for n in range(1,7):
        size=(q+1)*q**(n-1)
        kernel=q+1 if n==1 else q
        assert size%kernel==0
        for order in range(2,kernel+1):
            if kernel%order: continue
            terms=[exp(2j*pi*k/order) for k in range(kernel)]
            assert abs((q**n-q**(n-1)*sum(terms))/q**n-1)<1e-12
for b,n,expected in [(0,0,-1),(-1,3,1),(23,3,-1)]:
    d=(23-2*b,5)
    assert all(abs(t)>=3 for t in d)
    assert (-1)**(3+sum(t>0 for t in d)+n)==expected
    for a in (1,-1):
        r=(-1)**(n+2)
        assert (a*r==-1)==(a==-r)
for w,a in [(-2,-1),(-1,-12),(-1,-3),(0,1)]:
    l=w-2*a
    assert (-w+l,-w-l)==(-2*a,2*(a-w))
print("passed")
~~~

The surviving inverse computes a set of allowed choices from exact geometric data. It does not recover a preferred member from the undecorated section, produce a finite recognition algorithm from a few traces, or determine a preferred nonsplit arithmetic extension.
