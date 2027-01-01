# Odd prime division unitary groups with prescribed arithmetic fibres

## Statement

Let $E=\mathbf Q(i)$, $\pi=2+i$, $w=(\pi)$, and let $n$ be any odd prime. For each $n$ fix **one** positive division unitary group $G_n/\mathbf Q$ as in §1. At 5 project to $w$. Write $m=(n-1)/2$, $\rho=(m,m-1,\ldots,-m)$. An arithmetic fibre here counts inequivalent automorphic representations of $G_n(\mathbf A)$ with the given unitary standard data over $E$ almost everywhere. We count actual tensors before imposing level invariants.

**Theorem, with the spectral dependencies in §5.** For each $b\ge0$ there is a compatible family of absolutely irreducible geometric $n$-dimensional representations $B$ over $E$ whose fibre has exactly $2^b$ tensors. Each occurs once. Simultaneously for all $b$ one can fix

* determinant one in the unitary normalization, trivial scalar central character and trivial compact representation,
* the entire local representation of $D_w^\times$, including its unramified part,
* one number field of coefficients for the geometric systems, allowing scalar extension at every coefficient prime.

There is a negative family on the very same group, with the same determinant, weights and auxiliary packet data, giving **zero** tensors. The negative inputs fail the division test, so they cannot be assigned the successful division component. The examples need no inverse GL reciprocity. For the general two-way classification in §6 one must add a specified inverse for regular irreducibles.

The construction extends [the degree-five arithmetic report, §§5–6](https://github.com/jawest/langlands-atg/blob/d22df0fcced13fb4727fef01215afed0d04f1f37/research/reductive-reciprocity/FIELD-CUT-U5-ARITHMETIC-REFEREE.md). Two changes matter. The determinant condition couples the residue characters, so one can use the **full** residue circle rather than its subgroup killing fourth roots individually. In ranks $3\bmod4$ the positive matrix form has a dyadic pure-inner label that must be distinguished from the normalization of its quasi-split group.

## 1. Fixing the algebra

Choose a prime $h\equiv 3\bmod4$, $h\equiv1\bmod n$, with $5^{(h-1)/n}\ne1\bmod h$, avoiding $5$. This is possible even for $n=5$. Over $K=\mathbf Q(\mu_n)$ the extension obtained by taking an $n$th root of 5 has degree $n$. Indeed a valuation above 5 on 5 equals 1 or $n-1$, prime to $n$. The quadratic extension $K(i)$ is disjoint from this extension over $K$ by odd degree, and $i\notin K$ by ramification. Apply Chebotarev to the conjugacy class of a pair nontrivial on both factors, trivial on $K$. The residue condition follows by the finite-field power test.

Take the degree-$n$ field $M\subset\mathbf Q(\mu_h)$, necessarily totally real, and $L=ME$. Let $\sigma$ be the lift fixing $E$ of fifth powering on $\mu_h$ restricted to $M$. Use
$$
 D=(L/E,\sigma,\pi/\bar\pi),\qquad ux=\sigma(x)u,\quad
 u^n=\pi/\bar\pi,\qquad x^*=\bar x,\quad u^*=u^{-1}.
$$
Here $G_n$ is the unitary group of this algebra with involution. At both primes above 5 the unramified degree is $n$ and valuations $\pm1$ obstruct norms. At $h$ the residue parameter lies in the norm-one circle of order $h+1$, prime to $n$. Hensel gives an $n$th root in $E_h$, hence the parameter is a relative norm. Other finite units are norms at unramified places. The cyclic algebra criterion gives division with just the indicated two invariants. The involution respects the relation because conjugation commutes with $\sigma$ and inverts the parameter. The complex cyclic shift has unitary wrap, giving the positive real form. Away from 5 use $H=U(I_n)$ by local similarity of odd Hermitian forms, including at two ([Jacobowitz](https://doi.org/10.2307/2372982)). Integral identifications suffice almost everywhere.

## 2. One global character with controlled determinant

Let $T=U_{L/M}(1)$ and put $Q_n=(5^n-1)/4$. On $T(\mathbf A_M)$ prescribe the following characters at infinity and on maximal compact finite subgroups.

1. On the $n$ circles, indexed using the chosen embedding of $E$, use the exponents $\rho$ in any one fixed order.
2. Above 5 identify the split torus with $L_w^\times$ using the chosen projection (there is one place of $L$ over $w$). Fix a primitive character of $\mathbf F_{5^n}^\times/\mathbf F_5^\times$ of order $Q_n$ on units. For the negative control take the trivial character.
3. At finitely many rational primes $p\ne2,5,h$ split completely in $M$ and inert in $E$, choose a list $a_{p,1},\ldots,a_{p,n}$ modulo $N_p=p+1$ for the $n$ residue norm-one circles. Identify them using the common field $E_p$. Use one generator of their character group throughout the list. Require
$$
                        \sum_i a_{p,i}=0\bmod N_p.                 \tag{1}
$$
Every other finite unit character is trivial.

The roots of unity of $L$ are exactly $\mu_4$. There is a unique quadratic subfield $E$. Any odd prime $r$ dividing the roots-of-unity order would introduce the quadratic subfield of $\mathbf Q(\mu_r)$ ramified at $r$, and $\mu_8$ would introduce $\sqrt2$. Norm-one global units are roots of unity by Kronecker. Infinity kills the diagonal fourth roots by sum zero, 5 kills them by base restriction and the auxiliary lists kill them **jointly** by (1). Consequently the prescription is trivial on the rational intersection. The quotient by rational points, infinity and finite maximal compacts is finite. Indeed the finite valuations are anti-invariant ideals supported at split places, generated by $I/\bar I$, and principal $I$ give rational torus elements. Thus this quotient is an image of the class group of $L$. Extend the prescribed character to a torus automorphic character $\eta$ by taking roots along cyclic generators of the finite quotient.

Put $\theta(x)=\eta(x/\bar x)$ on $L$-idèles. It has infinity type $(z/\bar z)^{\rho_i}$, is conjugate self-dual, and kills $M$-idèles. For its cyclic induction to $E$ the determinant is exactly $\theta|_{\mathbf A_E^\times}$. Indeed the sign of every permutation in the regular cyclic action is positive and the transfer on abelianized Weil groups is idèle inclusion. On the diagonal units of $E_p$ the restriction is the product of the listed characters pulled back by $x\mapsto x/\bar x$, surjective on residue circles. Hence (1) is necessary as well as sufficient at each auxiliary prime. With (1), the determinant kills all finite units and infinity and so is one by Gaussian class number one. This works for **every** extension across the torus class quotient. In particular $\theta_w(\pi)=1$, since $\pi$ is also a uniformizer upstairs and the $w$-idèle embeds in a single factor. This removes the possible unramified drift of the division component.

A trivial determinant here means the determinant of the standard parameter over $E$. The scalar character on the unitary group is trivial as well. Locally the central character pulls back under $x/\bar x$ to the standard determinant (with the pinned standard base change in odd rank), and this map is onto. Alternatively at almost all split places this is immediate, and a global character of $U(1)$ trivial there pulls back to a Hecke character of $E$ trivial at a density-one set of primes of $E$, hence trivial by character uniqueness (here infinity is trivial so the character has finite order). This second proof avoids a ramified central-character convention.

## 3. Computing the fibres

The $n$ conjugates of $\theta$ differ already at infinity. Cyclic automorphic induction is cuspidal by [Arthur–Clozel, Chapter 3, Theorems 4.2(e), 5.1, 6.2 and Corollary 6.5](https://www.math.toronto.edu/arthur/pdf/30.pdf#page=218), using the full orbit case. Its standard good factors give conjugate self-duality by strong multiplicity one. Its regular integral infinity list is $\rho$, so it is cohomological with compact highest weight zero. Its parity is plus by the distinct orthogonal complex characters for the real unitary parameter. The geometric induction of the avatars of $\theta$ is irreducible by transitivity on the distinct labelled lines and agrees at good factors. The all-place comparison is detailed in §6.

At $w$ the positive tame inertia exponents are the orbit under fifth powering of a character of order $Q_n$. Its length is $n$, since $5^n\equiv1\bmod Q_n$ and $Q_n>4$. Frobenius acts transitively, hence the Weil representation is irreducible, of conductor exponent $n$ and $N=0$. Its entire induction and discrete JL image are fixed. More generally **every nontrivial** residue character trivial on base units works, since $Q_n$ is odd and $\gcd(Q_n,4)=1$. The negative induction is the regular representation of the unramified cyclic quotient with $N=0$, a sum of $n$ lines. It is not discrete. Global irreducibility does not rescue this input.

At any unselected nonsplit prime, including $2,h$, each local norm-one torus in the prescription is compact, so the local inducing characters are trivial. The local extension over $E$ is either split or cyclic of degree $n$. In the first case there is one repeated trivial type. In the second case conjugation acts trivially on the cyclic group by abelianity of $L/\mathbf Q$, so only the trivial character is conjugate self-dual. In particular $h$ gives a ramified regular list of conductor exponent $n-1$ but just one packet choice. This reasoning allows $2$ to split completely in $M$.

At a selected $p$ the $n$ lines are conjugate-orthogonal because they kill the base field. All are trivial on the common rational uniformizer. Residue Hilbert 90 shows that their distinct types are exactly the distinct exponents. Write $t_p$ for that number. For each distinct good type $U$ of multiplicity $d_U$ the component group has a bit $x_U$. In quasi-split normalization the required character kills the scalar, i.e.
$$
                     \sum_U d_U x_U=0\pmod2.                    \tag{2}
$$
It is the determinant on each orthogonal multiplicity space that gives $d_U$ modulo two. At least one is odd. Thus there are $2^{t_p-1}$ choices. In fixed pure-form coordinates replace zero by the local Kottwitz bit. For $I_n$ the signed determinant is $(-1)^m$, a nonnorm at $E_2/\mathbf Q_2$ when $m$ is odd ($-1$ is not a sum of two squares over $\mathbf Q_2$, by reduction modulo four after clearing denominators). The unique good type there then has bit one in those coordinates. Scaling to the quasi-split representative gives bit zero. At infinity the signed determinant has the same sign, cancelling the dyadic bit globally. At odd inert places all units are norms. Thus neither normalization imposes a further parity constraint on the auxiliary choices.

Under §5 the exact positive fibre is therefore
$$
                         2^{\sum_p(t_p-1)}.                     \tag{3}
$$
No quotient by permutations of repeated lines is taken after forming the distinct types. There is no extra factor for different global extensions of the inducing character. The count fixes **one** such standard datum.

## 4. Sharp residue limits and coefficient constraints

For a cyclic alphabet of even size $N$ and odd list length $n$, **each**
$$
                 1\le t\le\min(n,N)
$$
is attainable with sum zero. For odd $t$ use zero and $(t-1)/2$ opposite pairs, padding by zero. For even $t$ use zero, $N/2$ and $(t-2)/2$ opposite pairs, repeat $N/2$ once and pad by zero. This fits because $t<n$ in the even case. The bound follows by counting distinct entries. The tame conductor exponent of the standard parameter at that place is the number of nonzero entries. For $t\ge3$ the minimum is $t-1$ whenever a zero-sum set of $t-1$ distinct nonzero entries exists, and for $t=2$ one needs at least two nonzero entries, attained by repeating the half-turn. This last obstruction rules out a tempting single ramified line with determinant one.

In particular one place contributes at most $\min(n,p+1)-1$ bits, sharply. The sharp minimum number of selected primes for $b$ bits is $\lceil b/(n-1)\rceil$ in this model. Fix $A$ a power of two at least $n$. Choose distinct primes $p\equiv1\bmod h$, $p\equiv-1\bmod A$ by Dirichlet. Inside the circle of size $p+1$ use its subgroup of characters of order dividing $A$, with the preceding construction on the alphabet of size $A$. Use full gains $n-1$ followed by one remainder if needed. For $b=0$ take no selected primes. One may also use just two quadratic entries and zeros at each of $b$ primes if minimizing auxiliary character orders is preferred.

Here is a coefficient refinement. Fix a baseline $\eta_0$ for each sign of the division test with no auxiliaries. For prescribed auxiliary lists of exponent dividing $A$, extend their character alone with trivial infinity and all other units trivial. If $e_0$ is the exponent of the fixed finite torus class quotient in §2, the resulting character has exponent dividing $Ae_0$, since its $e_0$th power on any element is evaluated on the prescribed subgroup modulo rational points. Multiply by $\eta_0$. The two baseline algebraic Hecke characters have finite fields of values on finite idèles. Indeed on principal finite idèles the values are inverse algebraic infinity monomials, unit values form a finite group, and only finitely many ideal class representatives remain. Adjoin both fields, $L$ and $\mu_{Ae_0}$. This one number field works for all $b$: in the avatars the algebraic correction at $\ell$ is a product over embeddings of $L$, defined over the corresponding coefficient completion since $L/\mathbf Q$ is Galois. Ordinary induction uses monomial matrices over the same completion. No statement about integral lattices of automorphic representations is required.

There is a real lower bound too. Write $d>1$ for the order of the chosen tame character at $w$. The inertia traces of the discrete parameter generate
$$
                   \mathbf Q(\mu_d)^{\langle5\rangle}.
$$
Indeed they are all $\sum_{j=0}^{n-1}\zeta_d^{a5^j}$, and averaging the spanning powers gives the whole invariant subspace. For $\ell\ne5$ these traces already belong to every field of definition of the local Galois representation, interpreted in $\overline{\mathbf Q}_\ell$. At $\ell=5$ the finite inertia type can also be read with its coefficient action on the potentially semistable module. A coefficient automorphism permutes the eigencharacters after scalar extension and acts on the unramified period scalars by a Frobenius power, which can be undone by semilinear Frobenius commuting with inertia. Thus the inertia multiset is invariant under coefficient automorphisms as well. A common global field carrying the characteristic-zero WD traces must contain this field. This is a lower bound on trace data, not a claim of minimal global descent. At auxiliary primes a coefficient field for WD must likewise preserve the **multiset** of exponents under its cyclotomic action by Fourier inversion on inertia. It need not fix each exponent. All assertions concern characteristic zero. For example reduction modulo 31 in the rank-three example destroys the order-31 inertia orbit.

| $n$ | $h$ | $Q_n$ | degree of primitive inertia trace field | one $p$ | exponents mod $p+1$ | tensors |
|---:|---:|---:|---:|---:|---|---:|
| 3 | 7 | 31 | 10 | 43 | $0,\pm1$ | 4 |
| 5 | 11 | 781 | 140 | 23 | $0,\pm1,\pm2$ | 16 |
| 7 | 43 | 19531 | 2790 | 7 | $0,\pm1,\pm2,\pm3$ | 64 |

In each row replacing the 5-unit character by the trivial character gives zero. In the last row $7^6=1\bmod43$ while $5^6\ne1\bmod43$. The auxiliary prime may equal the rank and the coefficient prime simultaneously. Its residue characters have order dividing eight. The absolute ideal norm above this inert rational prime in $E$ is $49$, whereas the character alphabet has size $8$. At $23$ the earlier list $0,4,8,12,16$ has sum $16\bmod24$, hence determinant of order three on local units. That list tests the count but fails determinant one.

## 5. Which spectral comparison is needed?

The exact dependency for the examples is the **individual compact trace comparison** between $G_n$ and $H$ at 5 with arbitrary division tests, and the generic matrix-form packet theorem with its stated quasi-split dependencies. We use the comparison argument of [Division all data §3](https://github.com/jawest/langlands-atg/blob/d22df0fcced13fb4727fef01215afed0d04f1f37/research/reductive-reciprocity/FIELD-CUT-DIVISION-ALL-DATA.md) in the odd prime form of [Flag logarithm](https://github.com/jawest/langlands-atg/blob/d22df0fcced13fb4727fef01215afed0d04f1f37/research/reductive-reciprocity/FIELD-CUT-FLAG-LOGARITHM.md) and [Prime local form §§3–4](https://github.com/jawest/langlands-atg/blob/d22df0fcced13fb4727fef01215afed0d04f1f37/research/reductive-reciprocity/FIELD-CUT-PRIME-LOCAL-FORM.md). Here are the points needed to transport the proof and the scope of this dependency.

* The required local matching includes a neighborhood of scalars. [Cohen, §8, Propositions 8.6, 8.9, 8.11–12](https://doi.org/10.4153/CJM-2017-017-5) supplies the unit transfer with the division unit divided by $n$. Multiplying back gives the inflated sum of fixed flags of compositions of length $j$ with coefficients $n(-1)^{j-1}/j$. On two positive blocks its constant term is zero by the mixed part of $\log((1+Z)(1+W))$ in the two flag rings. The radical orbits are pairs of intersection and image flags, with a simultaneous increase allowed. The change of variables for coprime primary parts is invertible, so this also kills noncentral semisimple orbits with repeated roots, since a single repeated primary factor in prime degree is scalar. Scalar translates and characteristic-polynomial cuts handle the central neighborhoods. Away from them division elements are regular elliptic and ordinary regular matching suffices ([Badulescu §4.6](https://arxiv.org/pdf/0704.2920#page=26)). The sign is $(-1)^{n-1}=1$. No division by a residue-field unit is needed, even when $n=5$.
* For the global step use [the global comparison §§2–6](https://github.com/jawest/langlands-atg/blob/d22df0fcced13fb4727fef01215afed0d04f1f37/research/reductive-reciprocity/FIELD-CUT-DIVISION-GLOBAL-REFEREE.md). A nonscalar contributing polynomial is irreducible at 5, hence gives a degree-$n$ field over $E$. The adjoint defines its real fixed field. The embedding obstruction at 5 disappears since local degree $n$ splits the algebra. With an embedding fixed, rational orbits are given by positive elements of the fixed field modulo relative norms with trivial determinant class. The determinant bit is the sum of the relative local bits above each place by corestriction. Their global sum vanishes, so quadratic norm reciprocity patches the choices. The determinant-fixed congruence torsor uses the simply connected special unitary Hasse principle. These are essential steps in passing from stable to rational classes. The centralizers are the same norm-one torus with transported measures. Scalar discrepancies at a fresh split spherical place have the form $C f(1)$ on determinant-valuation-zero tests by global integrality away from finitely many places and the split unit requirement at the fresh place. More precisely the valuation-zero Cartan double cosets meet the scalar subgroup only on scalar **units**, where a spherical function takes $f(1)$ even for a nonidentity unit. Thus no scalar separation by residue is needed. The infinite family of double cosets $(j,0,\dots,0,-j)$ gives a nonzero test killing both finite-level spectra, whose adjoint convolution square proves $C=0$.
* By [Badulescu, §§2.2–2.8](https://arxiv.org/pdf/0704.2920#page=7) and unitary GL classification, proper unitary inductions have zero elliptic trace, complementary pairs have even total degree and a single Speh block in prime degree is discrete or a determinant character. Discrete transfer is JL and determinant transfers by reduced norm. A determinant component forces a global determinant character by strong approximation for the derived group off 5. The scalar and discrete branches never collide away from 5 in our tempered cuspidal examples. For each division level and compact type, transfer the projector first. Every surviving antecedent contributes the nonnegative dimension of its transferred invariant space, and only finitely many appear by compactness. Arbitrary projected Hecke tests and independence on that finite list recover the multiplicity of each tensor. Matching only regular-supported division tests or citing existence of weak descent would leave this step open.

We explicitly rely on that compact comparison as a project deduction, not as a theorem stated by Chen–Zou for division algebras. For the actual examples there is a simplification. Fix the given cuspidal exterior. [Chen–Zou, JEMS 27, Theorems 2.1, 2.6 and Proposition 4.1](https://ems.press/content/serial-article-files/51452?nt=1#page=7) on $H$ identify the unique generic support by the cofinite data. Strong multiplicity one for the GL lists rules out any second support. The simple global scalar kills the sole generator. The generic theorem gives multiplicity one for every allowed tensor, including nongeneric local members. See also [Chen–Zou, local Theorems 2.5.1, 2.5.3, 2.5.5](https://arxiv.org/pdf/2008.01771#page=5) and [Ichino §5.3.1](https://arxiv.org/pdf/2002.09148#page=13). Thus **no classification of other nongeneric supports at 5 is needed for (3)**. The negative cuspidal exterior forces exactly the same simple-support reasoning, but its matrix principal series at 5 has zero transfer. If one retains only a support comparison such as [Clozel–Harris–Taylor, Proposition 3.3.2](https://www.numdam.org/article/PMIHES_2008__108__1_0.pdf#page=100), the arithmetic examples and the matrix packet counts survive. Individual division multiplicities require the stronger step.

## 6. Audit of the full prime-rank statement

To pass from the examples to **all** representations one also needs the matrix assertion that a discrete split component forces simple generic support. The calculation in [Division all data §4](https://github.com/jawest/langlands-atg/blob/d22df0fcced13fb4727fef01215afed0d04f1f37/research/reductive-reciprocity/FIELD-CUT-DIVISION-ALL-DATA.md) uses the large theta lift. For odd unitary rank $n$, take $r=n+1$, upper dimension $2r+2$ and added length $n+4$. One may equally take any larger $r$ with the corresponding length. [Chen–Zou §§3–4, Remark 6.4(2)](https://ems.press/content/serial-article-files/51452?nt=1#page=13) and [Mínguez, Corollary 6.3(2)](https://arxiv.org/pdf/0709.4384#page=19) compare the two upper GL Langlands lists at the split place. Both append the same character string, the fixed twists and projection being calibrated on a varying unramified tempered scalar principal series. Cancel as multisets even in case of collisions. A support $\boxplus_i\Pi_i[d_i]$ leaves $\sum_i d_i|\mathcal D_i|$ essentially discrete entries, where $\mathcal D_i$ is the local Langlands list at $w$ including Deligne lengths. This uses the GL singleton evaluation with unitary products, not just the semisimple Satake eigenvalues. For one discrete entry the sum forces a single $\Pi[1]$. This part inherits the stated quasi-split endoscopic inputs of Chen–Zou. It is logically separate from §3.

With that spectral comparison the arithmetic classification has the following form.

* **Irreducibles.** Use semisimple geometric $B$ of degree $n$ on $\Gamma_E$, conjugate self-dual, distinct integral labelled exponents $a_1>\cdots>a_n$ and indecomposable Frobenius-semisimplified WD at $w$, retaining $N$. The latter implies absolute irreducibility by additivity, after scalar extension. The alternatives are an irreducible Weil representation of degree $n$ or a character times one Deligne string of length $n$. The conjugate place is automatic. In the inverse direction assume existence of a regular algebraic GL cusp with the cofinite standard factors of $B$ in unitary normalization. This is an object-level inverse hypothesis, not proved by invoking a formal interface. The compact type is $a-\rho$ and local choices are the split GL types, ordinary discrete JL at 5 and the nonsplit labels (2) with the pure-form convention specified above. The fibre size is $\prod_{v\ {\rm nonsplit}}2^{t_v-1}$ with $t_v$ counting distinct good types including the Deligne sign. Good unramified places have just one good type: an unramified orthogonal line kills the base and is trivial in the unramified quadratic case. Only finitely many factors differ from one.
* **Reduced norms.** A conjugate-inverse geometric line $y$ corresponds to an algebraic Hecke character $Y$ whose restriction to the base kills norms. The alternative quadratic character is excluded by triviality on real scalars at infinity. Thus $Y$ descends via $x/\bar x$ to a unique torus character and gives one reduced-norm tensor. The cofinite semisimple list is $y\bigoplus_{j=-m}^m e^j$, where $e$ is cyclotomic. At 5 ordinary inverse JL instead gives a Steinberg string. A simultaneous geometric representative is $y\otimes\mathrm{Sym}^{n-1}K_\ell(5)\otimes e^{-m}$ restricted to $\Gamma_E$, with $K_\ell(5)$ the Kummer extension of one by $e$. Valuation detects the WD arrow ([Brinon–Conrad, Lemma 8.3.9](https://math.uchicago.edu/~drinfeld/p-adic_periods/Brinon%2BBrian_Conrad.pdf#page=125) at the coefficient prime). Symmetric power gives a single chain since $(n-1)!\ne0$ in characteristic zero, also at $\ell=n$. No global semisimple object with these good polynomials can supply this arrow. This is a realization of ordinary data, without a uniqueness claim for geometric extensions.

For clarity about the arithmetic references, write $e$ for the character corresponding to $|\cdot|$ under geometric reciprocity, with $\mathrm{HT}(e)=-1$. The standard cohomological representation is $R=B e^{-m}$. In particular determinant one on $B$ gives $\det R=e^{-nm}$, so demanding determinant one on both would be inconsistent. Strong multiplicity one gives conjugate duality of the inverse cusp, and its real absolute-value shift vanishes. Regular algebraic cuspidality gives cohomological infinity ([Grobner–Raghuram, Theorem 6.3 and Remark 6.5](https://homepage.univie.ac.at/harald.grobner/papers/GLn%28D%29.pdf#page=19)). For the forward construction take the polarizing character $\omega_{E/\mathbf Q}$ on the base in [BLGGT, §2.1 and Theorem 2.1.1](https://arxiv.org/pdf/1010.2561v4#page=32). Its real sign is negative as required there, and its pullback is trivial. The dual coefficient $\mu_j=-(a-\rho)_{n+1-j}$ gives Hodge–Tate numbers $\mu_j+n-j=m-a_{n+1-j}$ on $R$, so the negative Hodge–Tate list on $B$ is exactly $a$. The conjugate list is the negative reverse. The pairing with conjugation is symmetric by odd dimension and Schur's lemma, since an invertible skew matrix in odd dimension is impossible. This is compatible with the negative sign of the base polarizing character in that convention.

[Caraiani I, Theorems 1.1–1.2](https://arxiv.org/pdf/1010.2188#page=1) and [Caraiani II, Theorem 1.1](https://arxiv.org/pdf/1202.4683#page=1) apply to these cohomological conjugate self-dual cusps over the CM field $E$. The first gives finite temperedness and comparison away from $\ell$, the second comparison above $\ell$. Identifying the global semisimple object by good factors gives $\mathrm{WD}(R)^{F\text{-ss}}=\mathrm{rec}(\Pi)|\cdot|^{-m}$ and removes that twist on $B$. The Iwahori-only clause of BLGGT alone would not test the chosen component when $\ell=5$. For the explicit inductions one can also restrict to a common Galois extension where the inducing lines are crystalline, take their period modules with descent and observe that Weil action permutes the summands by cosets with the original WD action on the stabilizer. This computes induced WD even when $\ell\mid n$. Rank-one comparison cancels the algebraic avatar correction with the crystalline Frobenius factor after converting arithmetic to geometric reciprocity ([Conrad, Proposition B.4](https://math.stanford.edu/~conrad/papers/locchar.pdf#page=35)). There is no exclusion of $\ell=2,5,n,h$ or auxiliary primes, and no recovery of a Hodge filtration from WD alone.

## 7. Checks

~~~python
from itertools import product
from math import gcd, prod

def prime(x):
    return x>1 and all(x%i for i in range(2,int(x**.5)+1))

def row(n,N,t):
    assert N%2==0 and n%2 and 1<=t<=min(n,N)
    a=[0] if t%2 else [0,N//2,N//2]
    for i in range(1,(t-1)//2+1):
        a.extend([i,N-i])
    return a+[0]*(n-len(a))

for n,h,p,degree in [(3,7,43,10),(5,11,23,140),(7,43,7,2790)]:
    assert all(map(prime,[n,h,p]))
    assert h%4==p%4==3 and (h-1)%n==0
    assert pow(5,(h-1)//n,h)!=1 and pow(p,(h-1)//n,h)==1
    assert gcd(n,h+1)==1
    d=(5**n-1)//4
    assert sum(gcd(i,d)==1 for i in range(d))==degree*n
    assert len({pow(5,i,d) for i in range(n)})==n
    assert prod(range(1,n))>0
    for t in range(1,n+1):
        a=row(n,p+1,t)
        mult=[a.count(i) for i in sorted(set(a))]
        for sign in (0,1):
            assert sum(sum(x*y for x,y in zip(bits,mult))%2==sign
                       for bits in product(range(2),repeat=t))==2**(t-1)
    print(n,h,p,d,degree,2**(n-1))
for n in range(3,52,2):
    for N in range(2,102,2):
        for t in range(1,min(n,N)+1):
            a=row(n,N,t)
            assert len(a)==n and len(set(a))==t and sum(a)%N==0
assert sum([0,4,8,12,16])%24==16
~~~

These tests exercise the finite arithmetic, both scalar bits and the sharp alphabet construction. The spectral comparison and general inverse have the separate dependencies described above.
