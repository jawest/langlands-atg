# Unbounded cuspidal multiplicity on one definite special unitary group

## Referee verdict and scope

I find the claim of [*From definite U(3) to SU(3)*, §8, revision fde493a](https://github.com/jawest/langlands-atg/blob/fde493a9de4f2c0d040d54dcf53c32a6e918c8a3/research/reductive-reciprocity/FIELD-CUT-CENTRAL-U3.md#8-explicit-unbounded-multiplicities-on-one-definite-su3) consistent with both the restriction theorems and the general conjectural multiplicity formula. Here is a proof relative to explicit published unitary-group inputs. It also works with **trivial representation at infinity and fixed representation at 2**. For the upper bound, a second Rankin–Selberg comparison using a nontrivial twist recovers the three characters without any Galois realization. I found no verified earlier assertion with all the quantifiers below. This is a limited literature finding and carries no priority claim.

**Statement.** Fix $E=\mathbf Q(i)$, $G=U(-I_3)$, $H=SU(-I_3)$ over $\mathbf Q$. For every $k\ge1$, with any $k$ distinct primes $p\equiv11\bmod12$, there is an irreducible everywhere tempered representation $\sigma$ of $H(\mathbb A)$, trivial on the center and at infinity, such that
$$
 \dim\mathrm{Hom}_{H(\mathbb A)}
 (\sigma,L^2_{\rm cusp}(H(\mathbf Q)\backslash H(\mathbb A)))
 =\frac{3^k-(-1)^k}{4}.
$$
At 2 the component can be fixed independently of the primes and $k$. Outside 2 and the selected primes the finite representation is spherical. The same formula holds with the original compact highest weight $(1,0,-1)$ upstairs. The field, group and archimedean type can therefore all be fixed. The ramification set varies. Fixing a compact open subgroup as well as the infinity type would give a finite-dimensional space by compactness. All multiplicities here count copies of one adelic irreducible, before taking fixed vectors. Both groups are anisotropic over $\mathbf Q$, so their whole discrete spectra are cuspidal.

**Inputs.** Use the following results with their endoscopic dependencies. No conjectural formula on $H$ enters the proof.

* [R. Chen and J. Zou, *Arthur's multiplicity formula for even orthogonal and unitary groups*, §§2.1–2.3, Theorems 2.1 and 2.6, pp. 4777 and 4780](https://ems.press/content/serial-article-files/51452?nt=1#page=9). Use Case U1, elliptic weak transfer for exhaustion and the multiplicity formula only for **generic parameters**, meaning all Arthur strings have length one. For unboundedness alone one needs just occurrence of the indicated lists in Theorem 2.6. The authors discuss dependence on the quasi-split classification and its technical inputs on [p. 4771](https://ems.press/content/serial-article-files/51452?nt=1#page=3), including the twisted weighted fundamental lemma and local intertwining relation. This proof takes the stated results as inputs and does not certify the entire trace formula foundation.
* [Chen–Zou, local correspondence, Theorem 2.5.1, especially (9), and Theorems 2.5.3, 2.5.5](https://arxiv.org/pdf/2008.01771#page=6) for odd unitary groups, and [A. Ichino, §5.3.1](https://arxiv.org/pdf/2002.09148#page=13) for the real labeling. In particular, twisting by $\eta\circ\det$ transports the label by the identification of summands under multiplication by $\eta\circ q$, where $q(a)=a/\bar a$. A change back to the original ordering can permute entries.
* For the upper bound use the usual partial Rankin–Selberg pole theorem for unitary cusps on general linear groups, as in [Jacquet–Shalika](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf) and [Jacquet–Piatetski-Shapiro–Shalika](https://www.math.columbia.edu/~hj/Rankin%20Selberg%20convolutions.pdf). At one there is at most a simple pole for a pair, possible only for contragredients. For characters use nonvanishing at one for a nontrivial unitary Hecke character. No reciprocity theorem beyond class field theory is required.

## 1. Making the archimedean representation trivial

Write $T=U(1)$, both the scalar center and the determinant quotient. At each selected prime take a character of order three on $\mathbf F_{p^2}^\times/\mathbf F_p^\times$ and inflate to units. This is possible by $3\mid p+1$ and inertness. It kills $\mu_4$. There are arbitrarily many such primes by Dirichlet.

Take $d=1$ for the new variant and $d=2$ for the original one. Set $\lambda_\infty(z)=(z/|z|)^{2d}$. For $d=1$ include on $\mathbf Z_2[i]^\times$ the following extra factor of the unit character. Send $u$ to $u/\bar u$ modulo $4$, interpreted as an element of $\mu_4\subset\mathbf C^\times$. Indeed a norm-one element $x+iy$ is integral, and $x^2+y^2=1$ modulo 8 forces the even coordinate to be divisible by 4. Thus reduction lands in the four distinct reductions of $\mu_4$, and this is a character. Its value on $i$ is $-1$. For $d=2$ take the trivial factor. Denote the product of all unit factors by $\theta$.

For a finite idèle $a$, let $t$ generate its fractional ideal in $\mathbf Z[i]$. Put
$$
                  \lambda_f(a)=\lambda_\infty(t)^{-1}\theta(a/t).
$$
Changing generator by $\epsilon\in\mu_4$ introduces $(\lambda_\infty(\epsilon)\theta(\epsilon))^{-1}=1$. Multiplication of generators and local constancy on units give a continuous character. The product $\lambda=\lambda_f\lambda_\infty$ kills $E^\times$ and base idèles, using a rational generator for the latter. Thus $\lambda^c=\lambda^{-1}$ with conjugate-orthogonal sign. At every selected prime $\lambda_p(p)=1$ and the restriction to units has order three. At the dyadic place the unit part is fixed and
$$
 \lambda_2(1+i)=i^{-d},
$$
since all the selected characters kill $1+i$ by $(1+i)^2=2i$. So the local parameter at 2 is constant for each $d$. Omitting the extra dyadic factor for $d=1$ would fail the generator test at $i$.

## 2. Packet and local restriction

Take $\lambda,1,\lambda^{-1}$ in this order. They are distinct unitary conjugate-orthogonal characters, so give an elliptic generic parameter for $G$ with trivial global sign character. The real exponents are $(d,0,-d)$, and subtracting $\rho=(1,0,-1)$ gives the claimed highest weight. In the negative definite real space the signs on the ordered lines are $(-,+,-)$, or $101$ in additive notation. The signed determinant $(-1)^3\det(-I_3)=1$ gives the positive finite pure space everywhere nonsplit. At a selected prime all three local lines are distinct. The character labels on this space are precisely
$$
                  D=\{000,110,101,011\}.
$$
Indeed they must be trivial on the diagonal central element. At all other nonsplit finite places take the trivial label, also when lines coalesce. At split places the linear representation is specified uniquely. By the generic multiplicity formula the lists $a_p\in D-\{0\}$ occur once exactly for
$$
                              \sum_p a_p=101.
$$
This uses the ordered localization maps at the selected primes. No root number from a length-two string is involved. The center acts trivially by the determinant of the three-line parameter. Alternatively the automorphic central character pulled back by $q$ is trivial almost everywhere by unramified comparison and hence trivial everywhere by character uniqueness and Hilbert 90.

Here is the check that the lists give the **same irreducible** downstairs. At each place write $G_v,H_v,T_v$ for local points. Since $\det$ has the section $\mathrm{diag}(t,1,1)$, the quotient $G_v/T_vH_v=T_v/T_v^3$ is finite, including at 3, and trivial at infinity. For irreducibles with equal central character, the $H_v$-intertwiners are the $T_vH_v$-intertwiners. Decompose the latter under this finite abelian quotient by conjugation. Its character spaces are the $G_v$-intertwiners up to determinant twists, each of dimension at most one. In particular absence of a nontrivial self-twist implies irreducible restriction, and overlap implies twist equivalence. This argument uses unitary representations and bounded intertwiners.

At a selected place, the pullback by $q$ identifies possible parameter self-twists with the three translations of the cubic orbit. Each exists by local Hilbert 90. They rotate the nonzero labels freely, so no nonidentity one fixes a selected **member**. The three members restrict identically. The zero label would instead have endomorphism dimension three on restriction, hence three different constituents by finite-index Clifford theory. At unselected unramified inert places $\lambda_v=1$ and no nontrivial translation preserves the triple. At 2 the local norm-one group is pro-2 by reduction and the unit filtration. At a split prime, up to roots of unity the value on a prime generator $\pi$ is $(\pi/\bar\pi)^{-d}$ or its inverse, of nonzero valuation at $(\pi)$. The three values cannot form a cubic orbit. Thus all restrictions being used are irreducible. Their restricted tensor product is irreducible by the tensor product construction, and temperedness follows from the bounded local parameters upstairs and restriction modulo the scalar center to a finite-index subgroup. In particular a nongeneric member at a chosen prime causes no problem.

## 3. Counting orthogonal copies on the actual quotient

Work with trivial central character, upstairs and downstairs. Write $B=T(\mathbf Q)\backslash T(\mathbb A)$, compact, and $Y=B/B^3$. Determinant maps the compact quotient
$$
 X=G(\mathbf Q)T(\mathbb A)\backslash G(\mathbb A)
$$
onto $Y$. The identity fibre is $H(\mathbf Q)T[3](\mathbb A)\backslash H(\mathbb A)$. Indeed $T(\mathbf Q)\cap T(\mathbb A)^3=T(\mathbf Q)^3$. Otherwise a rational norm-one element locally cubical would give an irreducible cubic $X^3-a$ over $E$ with a root everywhere locally, impossible by a 3-cycle and Chebotarev. Its cube root in $E$ has norm one. Together with the determinant section this proves the fibre assertion, including its stabilizer.

Use invariant probability measures. For smooth finite-level vectors $f,g$ of finite real type on $X$ write $R$ for evaluation on that fibre. Then
$$
              \langle Rf,Rg\rangle
              =\sum_{\eta\in\widehat Y}
                    \langle f,(\eta\circ\det)g\rangle .
$$
Indeed the average of $f\bar g$ over translated fibres is locally constant on $Y$, by the common right level and surjectivity of cubing at infinity. The probability on each fibre is the translate of the invariant measure on the identity fibre, independent of the representative by central and $H(\mathbb A)$ invariance. Integration gives the probability on $X$ by invariance. Fourier inversion at the identity is therefore finite on these vectors. This avoids treating a possibly null fibre as an open subset or restricting arbitrary $L^2$ functions.

No nonidentity $\eta$ on this list identifies two of our representations or fixes one. Indeed it would translate their cofinite standard triples by $\eta\circ q$. Uniqueness of the isobaric sum of characters forces equality of the global triples. A cubic character has trivial infinite component, so must preserve the unique exponent-zero line. Hence $\eta\circ q=1$, and $q$ is onto on idèles by local Hilbert 90 with unit preimages at good places. The displayed formula now gives mutually orthogonal isometric embeddings, extending from smooth vectors. For the number of these lists take Fourier inversion on $D$. The transform of the nonzero set has value 3 at the identity and $-1$ elsewhere, and the sum of the nontrivial characters on $101$ is $-1$. This proves the claimed lower bound, already enough for unboundedness.

## 4. Why no further copies are needed or possible

The restrictions of finite-level finite-real-type functions are dense on the identity fibre. Extend a continuous fibre function from the closed subset of $X$, average over shrinking compact opens at the finite places and approximate at infinity by Peter–Weyl. Each resulting space at fixed level and fixed finite set of real types is finite dimensional by compactness and the finite double coset decomposition. Thus the algebraic automorphic sum suffices. To see that an upstairs summand can contribute only if its abstract restriction contains $\sigma$, one can use the same Fourier formula. Its cubic automorphic stabilizer is finite because any stabilizer twist must be unramified at all good places by unramified local parameters. There are only finitely many such cubic characters by the finite local cube quotients and ray class finiteness after pullback by $q$. The formula thus bounds $R$ on each irreducible summand by the square root of this number. Orthogonal projection to the $\sigma$-isotypic space after restriction is consequently an ordinary bounded intertwiner. A nonzero one implies local overlap everywhere, by restriction to each factor and taking matrix entries on the others.

Let an upstairs competitor contribute. It already has trivial central character because we used $X$. By the intertwining argument at every place it is locally a determinant twist of our original member. At almost every place these twists are unramified, so its transferred Satake triples over $E$ differ by place-dependent scalars. In particular all ratios agree. By Chen–Zou Theorem 2.1 a nongeneric global shape in rank three would contain a character string of length two or three, giving unequal absolute values at good split places. This is impossible here. Write $\Sigma$ for the resulting generic sum of inequivalent unitary cusps.

Outside a common finite set $S$ the Euler products
$$
       L^S(s,\Sigma\times(\Sigma^\vee\otimes\xi))
$$
are identical to those for our triple for every Hecke character $\xi$ of $E$, first in a right half-plane and then by continuation. The scalars cancel. At $\xi=1$ the pole order at one is three for our triple. The general pole bound is the number of cuspidal summands, hence $\Sigma$ consists of three different characters. At $\xi=\lambda^{-1}$ the pole order is **two**. Therefore among the three characters there are two ordered pairs with ratio $\lambda$. The directed edges of multiplication by $\lambda$ have indegree and outdegree at most one and cannot cycle because $\lambda$ has infinite order. Two edges on three vertices give a path. Thus
$$
                     \Sigma=\mu\{\lambda,1,\lambda^{-1}\}.
$$
The middle character $\mu$ is conjugate orthogonal, hence trivial on base idèles, and descends along $q$ to an automorphic character of $T$. For the rational descent use $q(E^\times)=T(\mathbf Q)$. It is cubic because the determinant of $\Sigma$ is trivial almost everywhere by the trivial central character, hence globally. This supplies exactly a twist from $\widehat Y$.

Untwist the competitor, which does not change its fibre values. Theorem 2.6 now puts it in the specified global packet. Local overlap leaves exactly the three rotating choices at the selected primes and the prescribed members elsewhere. Its global sign condition was counted in §3. Each admissible summand occurs once and twists give the identical image. Density proves equality. This also explains why one need not assume a general lifting theorem for projective parameters, or a multiplicity formula for nongeneric parameters, to get the exact answer.

## 5. An independent conjectural check for a simply connected group

[Kaletha, *The local Langlands conjectures for non-quasi-split groups*, §§5.2–5.3, pp. 32–34, Conjecture H](https://www.math.uni-bonn.de/people/kaletha/llcnqs.pdf#page=32) gives a precise comparison, referring back to Kottwitz §12. Under the Hasse principle, available here for simply connected semisimple groups, it sums over compatible discrete generic global parameters the averages of products of normalized local enhancement characters over the global component group modulo fixed dual center. It is conjectural, including its global parameter framework. The averaging projects onto invariants of a potentially high-dimensional tensor product. Even a fixed small global group need not bound that dimension.

Here is the calculation for the projected three-line datum. The dual group is $PGL_3$ with trivial center. The inner twist can be taken pure, since the quasi-split Hermitian form $\mathrm{diag}(1,1,-1)$ and $-I_3$ have identical determinant and the isometry torsor can be given determinant one. Compute with the ordinary component groups for pure twists. On restriction to the quadratic field a projective centralizer element must permute the three eigenspaces by a common character translation. Globally only the identity translation works. In a diagonal basis the nontrivial coset acts on the torus by inversion, because each character separately is conjugate orthogonal. Thus the global group is
$$
             V=\{\pm1\}^3/\{\pm(1,1,1)\},\qquad \widehat V=D.
$$
At the chosen primes the extra permutations are exactly the cyclic translations. The coset action can be taken as inverse transpose after diagonal rescaling of the three symmetric one-dimensional forms, so permutation matrices for these translations really do commute with it. Equivalently take an unramified Frobenius lift whose square has character value one and diagonal inertia with cubic eigenvalues. The local group is $V\rtimes C_3\simeq A_4$, with the indicated inclusion of $V$.

Above the trivial character of $V$ there are three linear characters of $A_4$. The three nontrivial characters of $V$ induce the same irreducible of degree three by the free orbit calculation. Its restriction is their sum. This is precisely the branching pattern suggested by §2. Assigning this degree-three character at the selected places, the compact character $101$ at infinity and trivial characters elsewhere, the single global contribution is
$$
 \frac14\left(3^k+(-1)^k\sum_{x\in V-\{1\}}\chi_{101}(x)\right)
 =\frac{3^k-(-1)^k}{4}.
$$
This tests the expected enhancement matching. It does not prove a refined correspondence for $SU(3)$ or count all hypothetical global Langlands parameters. The independent computation on automorphic functions gave equality without either assumption.

## 6. What the earlier results do and do not control

**Restriction.** [Labesse–Schwermer, §§5.2–5.4, Theorems 5.2.1–2, 5.3.4, Remarks 5.3.5 and Theorem 5.4.1](https://arxiv.org/pdf/1812.03033#page=11) give a general framework for central morphisms, including the injective inclusion here. They distinguish existence of lifts and equivalence classes from individual multiplicity, and explicitly warn that two automorphic representations related by an adelic twist need not be related by an automorphic one. Their displayed multiplicity theorem assumes quasi-split groups and generic cuspidal representations. The compact real groups here fail these hypotheses. The genericity in Chen–Zou concerns a parameter. At a selected prime the Whittaker member has label zero, precisely the orbit avoided here. The fibre proof supplies the comparison needed in this case.

**Full unitary groups.** [Rogawski, *Automorphic Representations of Unitary Groups in Three Variables*, Chapters 13–14](https://doi.org/10.1515/9781400882441), [Blasius–Rogawski, *Motives for Hilbert modular forms*, §§1.9–1.10](https://doi.org/10.1007/BF01232663), and [Flicker's account of the multiplicity-one issue for quasi-split U(3)](https://arxiv.org/pdf/math/0606266) concern the upstairs comparison. A multiplicity-one theorem for the full group allows many different members of a single global packet, each occurring once. Even an arbitrarily large packet would by itself say nothing about the multiplicity of one constituent of the derived group. The extra facts here are free local rotation, global absence of the corresponding character identifications, and actual orthogonality. I use the explicit modern theorem above, without extending a special number-field application of Blasius–Rogawski to the rational base.

**Split special linear groups.** Compare [Hiraga–Saito, *On L-packets for inner forms of SL_n*, Theorem 1.6](https://doi.org/10.1090/S0065-9266-2011-00642-8), [Lapid, *Some results on multiplicities for SL(n)*](https://doi.org/10.1007/BF02773481) and [Blasius, *On multiplicities for SL(n)*](https://doi.org/10.1007/BF02937513). For precision, the following theorem identifications and the Heisenberg construction are taken from [Anandavardhanan–Matringe, §§9.1–9.2, pp. 27–30](https://arxiv.org/pdf/2010.05678#page=27), which states the comparisons and rederives the examples. See also [Lapid's author record](https://weizmann.esploro.exlibrisgroup.com/esploro/outputs/journalArticle/Some-results-on-multiplicities-for-SLn/993266605403596). I did not independently verify all the older full texts, including the historical rank-three references, and none is an extra premise of §§1–4.

For a split $SL_n$ constituent of a cuspidal $GL_n$ representation, count global Hecke-twist classes in its **everywhere** local twist class. This is the individual multiplicity comparison cited there from Hiraga–Saito. Replacing everywhere by almost everywhere gives a potentially larger count, for which Lapid's Conjecture 1 asks for a bound depending on $n$. The Heisenberg construction has $\prod_i(p_i-1)$ inequivalent classes for $n=\prod_i p_i$, with extra local conditions to make the everywhere count agree. At $n=3$ this construction gives two. Growth by changing $n$ does not give arbitrary multiplicity for fixed $n=3$. In the present outer form the standard transfer is a **sum of lines**, and even after all global standard data are aligned there are many different upstairs members. A bound on inequivalent global projective linear parameters would miss them. No refutation of Lapid's conjecture follows.

**A fixed simply connected precedent.** [W. T. Gan, *Multiplicities of cusp forms*, RIMS Kôkyûroku 1338 (2003), pp. 186–195, Theorem 1.1](https://www.kurims.kyoto-u.ac.jp/~kyodo/kokyuroku/contents/pdf/1338-18.pdf#page=2) reports the joint theorem with Gurevich and Jiang for split $G_2$. For $s\ge2$ places, the residual multiplicity is one and the discrete multiplicity at least $(2^s+2(-1)^s)/6$. Subtracting the residual contribution gives unbounded cuspidal multiplicity for one group. Those representations are non-tempered. The discussion of tempered growth in §§3 and 5 there is prospective, and I infer no current open-problem status from that text. The common feature is that products of local character degrees can grow with the number of places. The special unitary calculation is tempered and entirely cuspidal, with a different finite group and a different archimedean condition.

## 7. Falsification tests

* At $k=2$ the only lists are $(110,011)$ and its reversal. If the two lists differed by a global cubic determinant twist, the middle line would force that twist trivial. If one instead takes a zero label at the second place, the first must be $101$. The zero-label restriction has three **different** constituents, each then occurring once, by the same orbit argument.
* Replacing the compact character by the trivial character would change the count to $(3^k+3(-1)^k)/4$, already zero at $k=1$. Trivial compact highest weight still has the nontrivial **packet label** $101$.
* The following check tests the small dyadic reduction, Gaussian unit correction and counts. It does not test packet occurrence.

```python
from itertools import product
from functools import reduce
from operator import xor

R = {(x % 4, y % 4) for x,y in product(range(8), repeat=2)
     if (x*x+y*y) % 8 == 1}
assert R == {(1,0),(3,0),(0,1),(0,3)}
for e in (1, 1j, -1, -1j):
    assert e**2 * (e/e.conjugate()) == 1
for k in range(1,9):
    a = sum(reduce(xor,row) == 5 for row in product((6,5,3),repeat=k))
    assert 4*a == 3**k - (-1)**k
    print(k,a)  # 1, 2, 7, 20, 61, 182, 547, 1640
```
