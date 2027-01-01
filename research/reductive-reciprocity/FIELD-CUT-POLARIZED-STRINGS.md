# Polarized double strings on definite unitary groups

> **Research draft.** The global Galois construction in §§1–3 is distinct from local packet membership in §4 and from the separate global multiplicity test. In particular a compatible Galois realization is not a proof of automorphic occurrence. The local Aubert argument merits independent review.

## The answer

Let $E/F$ be CM quadratic over a totally real field. Consider a discrete formal parameter for $U(n)$
$$
 \Psi=\boxplus_{i=1}^m\lambda_i[2]\ \boxplus\
          \boxplus_{j=1}^b\beta_j[1],\qquad n=2m+b,
$$
with unitary Hecke characters of $E$, distinct within each length. Use untwisted stable base change. Require conjugate self-duality and
$$
 \lambda_i|_{\mathbf A_F^\times}=\omega_{E/F}^{n-2},\qquad
 \beta_j|_{\mathbf A_F^\times}=\omega_{E/F}^{n-1}.
$$
At each complex embedding over a real place require angular powers of $z/|z|$ with exponents $a_i\equiv n-2$, $b_j\equiv n-1\bmod 2$, respectively. For compact regular weights require the numbers $a_i+1,a_i-1,b_j$ over all indices to be distinct. Sort decreasingly, halve and subtract the half-sum of positive roots to obtain the highest weight. Regularity is unnecessary for the Galois assertion.

**Theorem.** For these character strings every finite-support prescription of ordinary standard Frobenius-semisimple WD monodromy compatible with the evaluated Weil parts and conjugate duality admits one geometric global lift with the specified semisimplification and cyclotomic $C$-polarization. The complete test at each place is one integer between zero and the multiplicity for each distinct local double-string character, equal at conjugate places. There is **no additional obstruction from crossing character strings** for unmarked WD isomorphism. One collection of algebraic Kummer inputs works at every coefficient prime.

For actual anti-tempered packets the local test is stricter. At a nonsplit quasi-split finite place the joined rank is at most one per distinct double character on the classification inputs in §4. In the finite-unramified character family we determine it for every local label. Global occurrence is a separate requirement. Section 6 treats higher-dimensional blocks, including an example where an individual Tate tensor per block fails and an equivariant extension succeeds.

Starting points are [U3-KUMMER](https://github.com/jawest/langlands-atg/blob/a381c1dcec2e035212c0d113cb13366548b43995/research/reductive-reciprocity/FIELD-CUT-U3-KUMMER.md), [KUMMER-REFEREE](https://github.com/jawest/langlands-atg/blob/a381c1dcec2e035212c0d113cb13366548b43995/research/reductive-reciprocity/FIELD-CUT-KUMMER-REFEREE.md) and [unitary Arthur strings §2](https://github.com/jawest/langlands-atg/blob/a381c1dcec2e035212c0d113cb13366548b43995/research/reductive-reciprocity/unitary-arthur-strings.md). No December manuscript or general arithmetic reciprocity conjecture is used.

## 1. Normalization and polarization

Fix $\overline{\mathbf Q}_\ell\simeq\mathbf C$, geometric Frobenius, $e=\epsilon_\ell$, $t=e^{-1}$, and a complex conjugation $c\in\Gamma_F$ of order two. Thus $e$ corresponds to $\nu=|\cdot|$ with uniformizer value $q^{-1}$. Work over the coefficient closure with finite fields of definition. Normalize the standard comparison by $\nu^{-(n-1)/2}$. Take
$$
 A_i=r_\ell(\lambda_i\nu_E^{-(n-2)/2}),\qquad
 B_j=r_\ell(\beta_j\nu_E^{-(n-1)/2}).
$$
These are algebraic Hecke avatars by parity: the first infinity powers are $(a_i-(n-2))/2,(-a_i-(n-2))/2$, and similarly for the second. Use rank-one reciprocity including the local comparison above $\ell$ (locally algebraic characters are products of labelled Lubin–Tate powers and smooth characters). All half-norm shifts precede Galois realization. We obtain
$$
 A_i A_i^c=t^{n-2},\quad B_j B_j^c=t^{n-1},\qquad
 R^{ss}=\bigoplus_i(A_i\oplus A_it)\oplus\bigoplus_j B_j.                 \tag{1}
$$
In rank three twisting everything by $e$ recovers the weight-zero middle convention.

Use connected $C$-group coordinates
$$
 [g,z]\mapsto (u,d)=(gz^{1-n},z^2)
 \quad\text{on }(GL_n\times\mathbf G_m)/\langle((-1)^{n-1}I,-1)\rangle .
$$
With $\Phi^t=(-1)^{n-1}\Phi$ the outside action is
$(u,d)\mapsto(d^{1-n}\Phi u^{-t}\Phi^{-1},d)$.
Compare [Berger–Weiss, §2.5, proof of Proposition 2.15 in the linked version](https://arxiv.org/pdf/2009.13980#page=11). For $d=e$ the required pairing is
$$
 R(g)^t H R(cgc^{-1})=t(g)^{n-1} H,\qquad H^t=H,\quad g\in\Gamma_E.        \tag{2}
$$
Send $g$ to $(R(g),e(g))$ and $c$ to $(H^{-1}\Phi^{-1},-1)c$. Conjugation gives (2), and the square has first coordinate $(-1)^{n-1}(-1)^{n-1}H^{-1}H^t=1$. Conversely these equations are necessary. At any real conjugation the corresponding symmetric matrix is congruent to the identity over the coefficient closure. The arithmetic pairing is symmetric also in even rank. The sign of the unitary complex parameter refers to a different equation.

## 2. What WD sees

At $w$ finite over $v$, use standard WD on $W_{E_w}$ with Frobenius semisimplified and $N$ retained. In (1) the three layers have weights $n-2,n-1,n$, separated by absolute values $q_w^{j/2}$ for weight $j$ even with finite inertia. The relation $r(g)Nr(g)^{-1}=\nu(g)N$ permits only
$$
 N:\bigoplus_i A_{i,w}t\longrightarrow\bigoplus_i A_{i,w}.
$$
Group double indices by equality of the **whole** local character $\lambda_{i,w}$ including inertia. Each block $C$ contributes a matrix between multiplicity spaces of dimension $|C|$. Independent basis changes at its two ends leave just $r_{w,C}=\mathrm{rank}N_C$. Before arithmetic twisting this means $r_{w,C}$ copies of $\lambda_{C,w}\boxtimes S_{2,D}$ and $|C|-r_{w,C}$ separated pairs $\lambda_{C,w}\nu^{\pm1/2}$, with $D$ denoting the Deligne factor.

Conjugate duality transports a block to the same subset of global indices at $cw$ and requires equal ranks. No additional parity restriction on the rank arises: at nonsplit places each double character has the sign opposite to the target and $S_{2,D}$ reverses it. At split places the actual $GL_n$ packet of character strings uses only rank zero, since the evaluated Langlands quotient has separated shifts. The Galois theorem itself allows paired nonzero ranks there.

For two coincident strings an arrow from the first upper copy to the second lower copy is isomorphic in ordinary WD to an arrow on the first string alone. For locally different characters the crossing violates Weil equivariance. Neither a prescribed matrix in marked bases nor a filtered comparison is claimed.

## 3. Global proof and separate-extension ambiguity

For each $v$ choose $r_{w,C}$ indices in each $C$, making the same selections at conjugate places. Let $S_i$ be the resulting finite sets of base places. Choose $u_v\in F^\times$ with $(u_v)=\mathfrak p_v^{h_F}$ by the ordinary class number. Set $u_i=\prod_{v\in S_i}u_v$. For the Kummer extension $V(u)$ of 1 by $e$ over $\Gamma_F$, write $W(u)=V(u)t$, an extension of $t$ by 1. Take
$$
 R=\bigoplus_i A_i\otimes W(u_i)|_{\Gamma_E}\ \oplus\ \bigoplus_j B_j.      \tag{3}
$$
For $W$ write $J=\left(\begin{smallmatrix}0&1\\-1&0\end{smallmatrix}\right)$ and $C=W(c)$. Then $\det W=t$, $C^2=1$, $\det C=-1$. Hence $JC^{-1}$ is symmetric and
$$
 W(g)^t JC^{-1}W(cgc^{-1})=t(g)JC^{-1}.
$$
Tensor with the rank-one form of $A_i$ and add the singleton forms. This gives (2). Using just the alternating determinant form would miss the action of $c$.

Away from $\ell$ units give zero rational Kummer class and a uniformizer gives tame monodromy. Above $\ell$ the classes are semistable with monodromy proportional to valuation by the Tate curve computation and linearity ([Berger, §§II.4.2–4](https://arxiv.org/pdf/math/0210184#page=17), [Brinon–Conrad, Lemma 8.3.9](https://math.uchicago.edu/~drinfeld/p-adic_periods/Brinon%2BBrian_Conrad.pdf#page=125)). A unit is a quotient of two Tate parameters of valuation one. Restriction multiplies valuation by the nonzero ramification index. Twisting by an algebraic character preserves the test. Thus (3) is geometric, de Rham with the prescribed labelled weights and unramified off finitely many places, and matches at **all** finite places. Using the same elements for every $\ell$ yields compatibility at the level of ordinary WD classes.

Conversely exactness of WD on the geometric constituents and Frobenius semisimplification give precisely the specified Weil parts for any geometric lift of (1). Geometricity forces $N=0$ off a finite set, and (2) gives conjugate transport. This proves necessity and sufficiency for existence without restricting the shape of the lift. Imposing global semisimplicity permits just zero ranks.

Within (3) the number of selections is $\prod_v\prod_{C\ {\rm at}\ v}\binom{|C|}{r_{w,C}}$, using one $w$ per $v$. For each selection, allowing all separate two-line extensions, the unmarked isomorphism classes form the product over $i$ of
$$
 \mathbf P(\mathcal O_{F,S_i}^{\times}\otimes\overline{\mathbf Q}_\ell)
 \setminus\bigcup_{v\in S_i}\mathbf P(\ker\mathrm{ord}_v)
$$
with an extra split point in each factor having $S_i=\varnothing$. Indeed the global constituents are distinct by weights and hypothesis. Cross-pairings between different strings vanish by (1). A nonsplit extension has scalar endomorphisms and is determined up to scale by its class in $H^1(E,e)$. The involution on cocycles is $k(g)\mapsto-k(cgc^{-1})$. A nonstable line fails conjugate duality. A negative eigenline has a representative with $k(cgc^{-1})=k(g)$ by averaging, so admits only the alternating determinant pairing. The positive eigenspace is restriction of $H^1(F,e)$ by inflation–restriction. Kummer theory gives the displayed spaces: away from $S_i$ the principal divisor image is free of finite index in the divisor lattice. The exact sequence therefore splits over its image, and the finite index is harmless after completion and rationalization. The completion of the free lattice injects into the product of completed coordinates by reduction modulo each $\ell^j$. No classification of all possible mixed extensions is needed for (3).

## 4. A packet restriction independent of the Kummer construction

Work now at a nonsplit finite **quasi-split** unitary group over a characteristic-zero local field, with the above character parameter, allowing ramification. The inputs in this section are local classification results, independent of §§1–3.

* By [Liu–Lo–Shahidi, Theorems 5.3 and 5.9, (5.2)](https://arxiv.org/pdf/2405.17407#page=15) the anti-tempered members are the Aubert duals of the tempered packet obtained by switching the two $SL_2$ factors, with one member per allowed component character. We use the corrected statement, without assuming unchanged labels or their later Working Hypotheses 9.3.
* Aubert duality preserves cuspidal support by the geometric lemma applied to its alternating sum. Thus [Dat–Helm–Kurinczuk–Moss, Proposition 7.9](https://webusers.imj-prg.fr/~jean-francois.dat/recherche/publis/conjecture.pdf#page=35) gives equality of semisimple Weil parameters. This yields exactly the input of §2 after arithmetic twisting. Use [Mok, §§2.4–2.5, 3.4 and 7.6](https://arxiv.org/pdf/1206.0882#page=212) for ordinary parameters, including tempered induction, and [Proposition 8.4.1, p. 240](https://arxiv.org/pdf/1206.0882#page=240) for evaluated-packet inclusion and the map of labels. These deductions accept the classification and its endoscopic foundations.

**Rank bound.** For each local character $\lambda$ from a double string the ordinary WD parameter of an anti-tempered member $\pi$ contains at most one $\lambda\boxtimes S_{2,D}$.

Indeed in the subrepresentation convention for Langlands classification,
$$
 \pi\hookrightarrow
 \gamma_1\nu^{-1/2}\times\cdots\times\gamma_s\nu^{-1/2}\rtimes\tau,
$$
where the $\gamma$ are the unjoined double characters and $\tau$ is tempered with all joined blocks and singletons. Use normalized upper induction, conjugating the opposite standard realization; all characters here are conjugate self-dual. Equal-exponent unitary characters induce irreducibly on the general linear factor. If two joined copies of the same $\lambda$ occurred, the tempered parameter of $\tau$ would factor through the Levi removing this hyperbolic pair. Tempered induction places $\tau$ inside $\mathrm{St}_2(\lambda)\rtimes\tau'$ for a tempered $\tau'$: choose an isotropic pair in the complex orthogonal multiplicity space and use complete reducibility of unitary induction.

The general linear factor $\mathrm{St}_2(\lambda)$ can be commuted to the front across each $\gamma_j\nu^{-1/2}$. Its segment is $[-1/2,1/2]$ on the $\lambda$-line. Each singleton segment is contained in it or on a different integral cuspidal line, so none is linked ([Zelevinsky, Theorem 4.2](https://www.numdam.org/item/ASENS_1980_4_13_2_165_0/)). Now embed this Steinberg into $\lambda\nu^{1/2}\times\lambda\nu^{-1/2}$. By Frobenius reciprocity the normalized line Jacquet module of $\pi$ has a constituent with first exponent $+1/2$.

The Jacquet identity for Aubert duality sends this to exponent $-1/2$ for the dual: the relative Weyl element takes the conjugate inverse on the first line. No cancellation can erase the term, since duality on irreducibles of the Levi is a signed permutation. See [Aubert, Théorème 1.7(2),(3)](https://doi.org/10.1090/S0002-9947-1995-1285969-0) and the [formula in §2.2 of Atobe–Mínguez](https://doi.org/10.1112/S0010437X22007904). This contradicts the tempered exponent criterion for the dual (normalized upper Jacquet modules have nonnegative first exponent, by Casselman's criterion, also [Waldspurger, §III](https://www.cambridge.org/core/journals/journal-of-the-institute-of-mathematics-of-jussieu/article/la-formule-de-plancherel-pour-les-groupes-padiques-dapres-harishchandra/FF540ECB59B31AFC0A7874C87F54EE0A)). This proves the bound. A single joined copy does not supply a removable Steinberg pair; attempting to commute opposite singleton exponents instead runs into linked segments.

### Exact rank for unramified characters at an inert place

Assume $m>0$. All $\lambda_i$ have the **same** local character there: they kill units and take $(-1)^{n-2}$ on a base uniformizer. All $\beta_j$ likewise take $(-1)^{n-1}$. Write $x$ for the bit of the double multiplicity reflection and $y$ for the singleton bit, with $y=0$ if $b=0$. Label the anti-tempered packet itself, using the Whittaker-normalized pairing. Then
$$
 mx+by=0\pmod 2,\qquad \boxed{r=x}.                                      \tag{4}
$$
Indeed the full centralizer has one $O_m$ and, if present, one $O_b$ factor. The displayed equation kills the fixed center. Under evaluation the $O_m$ goes into a connected general linear group, whereas the singleton component survives subject to $by=0$. Thus the pullbacks of the evaluated ordinary packet characters are exactly $x=0$, with precisely those $y$. Mok's inclusion identifies these members with all zero-rank members, since zero $N$ determines this ordinary parameter and the form is unique over the coefficient closure. Every remaining member has rank one by the bound. In particular a local switch exists exactly when $m$ is even or $b$ is odd. When $b=0$ the term $by$ adds no free bit. When $m=0$ there is no possible nilpotent.

For ramified character data the same argument identifies the simultaneous zero locus by vanishing of **all** double reflection bits. We do not deduce a separate bit-to-rank rule for several different double types from this one inclusion. The existence theorem needs only the actual ordinary classes and handles every such member.

### Global dependency

Suppose the compact tensor is supplied, its finite localizations belong to the packets just discussed, and the desired global multiplicity theorem has selected it. The ranks extracted above then always have a lift (3), because almost all places have the spherical member. In the unramified case the finite character pulled back to global block generators adds the same bit $\sum x_v$ on every double and $\sum y_v$ on every singleton. Thus **if** the multiplicity test is phrased as equality of the product of these markings with a specified global character after including the real places, those two parities are all the finite contribution. This says nothing about the value of the required global character. In particular a nongeneric Arthur parameter cannot be dealt with by invoking the generic pure-inner formula. No identification of an arbitrary theta-packet mark on a definite form with a classical local label is assumed.

## 5. Arithmetic tests over $\mathbf Q(\sqrt3)$

Take $F=\mathbf Q(\sqrt3)$, $E=\mathbf Q(\zeta_{12})$, $G=U(I_n)$. The relative discriminant is trivial by $144=12^2$. The base primes above 2 and 3 are inert with $q=2,3$ by adjoining respectively a cube root of unity and $i$. The positive diagonal form is quasi-split finitely because the determinant discrepancy from a split Witt model is a unit norm. For $\zeta=\zeta_{12}$ choose embeddings by powers 1 and 5. A pair $(a,b)$ of angular exponents with $24\mid a+5b$ gives a unitary character trivial on all finite units. Indeed $\zeta$ and $1+\zeta$ generate the units: $N_{E/F}(1+\zeta)=2+\sqrt3$ generates the totally positive units and norm-one units are torsion. The two phases of $1+\zeta$ are $\pi/12,5\pi/12$. The ordinary class numbers are one by the Minkowski bounds $\sqrt{12}/2,18/\pi^2$. On a finite idele use the inverse infinity value on a generator of its ideal. The base restriction is $\omega_{E/F}$ for both exponents odd and 1 for both even by the class number and infinity signs.

* **Rank five.** Use doubles $(23,5),(47,29)$ and the trivial singleton. Doubled infinitesimal coordinates are $(48,46,24,22,0)$ and $(30,28,6,4,0)$, giving highest weights $(22,22,12,12,2)$ and $(13,13,3,3,2)$. At both small places $(x,y)=(1,0)$ is allowed locally. To join one copy at each, take $u_1=1+\sqrt3$, $u_2=\sqrt3$, with absolute norms 2 and 3. Interchanging the strings at just one prime, or at both, gives four different support assignments with identical local ordinary WD classes. Taking both inputs $1+\sqrt3$ instead gives rank two at the dyadic prime, geometrically polarized but excluded by §4. The latter is a local packet obstruction, not an obstruction to a geometric lift.
* **Ranks four and six.** With doubles $(24,24),(48,48)$ and no singleton, the two labels give ranks zero and one. Adding $(72,72)$ gives $m=3,b=0$, hence only rank zero in that packet although a nonzero geometric join remains easy. The lists $a_i\pm1$ are distinct and odd in each case. The C-group square in §1 is crucial here.
* **Rank three control.** A single double $(23,5)$ and trivial singleton force $x=y$ locally. Use the dyadic element above for one join. The rank-three root number test in [U3-MISSING §§3–4](https://github.com/jawest/langlands-atg/blob/a381c1dcec2e035212c0d113cb13366548b43995/research/reductive-reciprocity/FIELD-CUT-U3-MISSING.md), with its stated transcription qualification, selects odd switch cardinality. The empty set still admits a geometric lift.

The higher-rank examples test local labels and global Galois realizations. We do not claim automorphic occurrence for the indicated higher-rank tensors.

## 6. Beyond lines: an exact incidence test and a mixed construction

Allow semisimple geometric lower blocks $A_i$ of arbitrary dimension with fixed symmetric matrices $H_i$ satisfying (2) with exponent $n-2$, and singleton blocks with exponent $n-1$. Here $n=2\sum_i\dim A_i+\sum_j\dim B_j$. Assume local WD of each block has zero $N$ and is bounded after removing the stated weight at every finite place. These are hypotheses on Galois inputs; no assertion of their existence for arbitrary cuspidal automorphic blocks is used.

### Independent Tate factors

Write $M_{w,\rho i}$ for the multiplicity of the irreducible local Weil type $\rho$ in $A_{i,w}$. As in §2, ordinary WD classes are now ranks $r_{w,\rho}$ on the multiplicity spaces (the corresponding rank on the full space is multiplied by $\dim\rho$). Within (3) the exact criterion at each $v$ is
$$
 r_{w,\rho}=\sum_i M_{w,\rho i}z_{vi}
 \quad(w\mid v,\ \text{all }\rho),\qquad z_{vi}\in\{0,1\}.                   \tag{5}
$$
Use finite support in $v$. Necessity follows because a nonzero Kummer arrow acts on the entire block. Sufficiency follows by the same principal powers, and the pairing is $H_i\otimes JC^{-1}$. For line blocks the incidence columns are individual unit vectors, which explains why (5) never obstructs §2. In higher dimension the same choice has to fit several rows. Failure of (5) cannot by itself exclude a general Galois lift.

### Equivariant Kummer theorem

Put $A=\bigoplus A_i$, $H=\bigoplus H_i$, $W=\mathrm{End}(A)$ with $\Gamma_E$ acting by conjugation, and $X^\dagger=H^{-1}X^tH$. Extend the *linear* action to $\Gamma_F$ by $cX=X^\dagger$. This is an involution and conjugates the action of $g$ into that of $cgc^{-1}$ by the pairing on $A$. No assertion that transpose preserves associative multiplication is needed.

Suppose $A$ has finite projective image, equivalently this action on $W$ has finite image. For each $v$ fix a decomposition group $D_v\subset\Gamma_F$ choosing a place over $v$. **Any** prescribed finite-support family
$$
                       X_v\in W^{D_v}                                    \tag{6}
$$
is realized, up to the common normalization of local monodromy, by a geometric polarized extension of $At$ by $A$, plus the split singletons. At $cw$ use transport. In ordinary WD the operator on the two layers is $X_v$ from upper to lower. In particular one can test the possible ranks by ordinary linear algebra, even with collisions. At split places there is no adjoint condition at a single chosen place. At nonsplit places (6) imposes the conjugate-adjoint condition.

**Proof.** Take a finite Galois extension $P/F$ containing $E$ trivializing $W$, with group $\Delta$. Inflation–restriction in characteristic zero gives
$$
 H^1(F,W(1))\simeq
 \big(W\otimes H^1(P,\overline{\mathbf Q}_\ell(1))\big)^\Delta .
$$
Use finite fields of definition throughout. For the union $S_P$ of the prime orbits in question the valuation map on $\mathcal O_{P,S_P}^\times$ tensored with coefficients surjects onto the finite permutation space of these primes by class group finiteness. Tensor with $W$ and take invariants, still exact by averaging. The invariant tuples are precisely (6), since the stabilizer of a prime is the image of $D_v$. If matching normalized valuations over $E_w$, multiply the prescribed matrix at a prime of $P$ by its ramification index over $E_w$ before lifting. Other valuations are zero. Constants depending on tame generator conventions have no effect on ranks.

Represent the resulting class on $\Gamma_F$ by a cocycle vanishing at $c$, by adjusting a coboundary for the order-two group. Its restriction $k$ satisfies $k(cgc^{-1})=-k(g)^\dagger$ since $e(c)=-1$. On $\Gamma_E$ use
$$
 R_k(g)=
 \begin{pmatrix}1&k(g)\\0&1\end{pmatrix}
 \begin{pmatrix}A(g)&0\\0&t(g)A(g)\end{pmatrix},
 \qquad H_{\rm mix}=\begin{pmatrix}0&H\\H&0\end{pmatrix}.
$$
This is a representation by the cocycle law for $W(1)$, and the two upper triangular factors cancel in (2) by the adjoint identity. Over $P$ the lower representation is scalar and the entries are Kummer classes. The valuations therefore compute the matrix of $N$ in the naturally identified layers after restriction, including at $\ell$. More explicitly the extension class in WD is computed entrywise after tensoring out the scalar character. The semisimple Weil layers have distinct weights, so identifying them is intrinsic, and the matrix between them descends by equivariance. Restriction to a finite extension preserves the monodromy operator up to the known normalization scalar. Geometricity follows from finite descent of de Rhamness and finite ramification. This proves (6).

In this two-layer construction the local matrix condition is sharp for a fixed graded pairing. Over a place of $P$ all extension entries lie in local $H^1(P_u,e)$ after removing the scalar. The valuation is equivariant, and (2) on the paired layers gives the adjoint constraint. Equivalently the Weil-commuting matrix must be fixed by the outside lift acting by conjugation composed with adjoint. For a fixed graded pairing one may always remove a lower-right pairing block by changing the splitting, since 2 is invertible in the coefficient field. For a purely unmarked rank test, decompose $W^{D_w}$ on the local isotypic multiplicity spaces. At nonsplit $v$ the outside involution on this algebra exchanges dual factors or is an adjoint involution on a fixed matrix factor. Indeed it is an anti-automorphism whose square is trivial there, and every anti-automorphism of a full matrix algebra is transpose followed by an inner automorphism. Thus paired factors require equal ranks. On a fixed factor with adjoint matrix $J_0$, $J_0^t=\pm J_0$ and $J_0X$ must be symmetric or alternating accordingly. All ranks are possible in the symmetric case and precisely even ranks in the alternating case, by elementary normal forms. This gives a local obstruction test with no global obstruction left under the finite-image hypothesis.

For general $W$ there is a precise limitation to this proof. The independent test (5) still works, but equivariant valuations on a finite splitting field cannot be invoked for an infinite adjoint image. For the filtered two-layer problem one needs the image of geometric classes in $H^1(F,W(1))$ under localization and passage to ordinary WD extensions. The argument does not compute that image in general or exclude other filtrations. In particular no all-block converse is being inferred from a rank failure for separate tensors.

### A genuine failure of (5) over the same CM field

Take $n=4$, $F,E$ as in §5, and let $P_0$ be the splitting field over $\mathbf Q$ of
$$
                        x^3-11x-11.
$$
It is Eisenstein at 11 and has discriminant $11^2\cdot17$, positive and nonsquare. Thus it is totally real with group $S_3$. Its only nontrivial proper normal subfield is $\mathbf Q(\sqrt{17})$, so it is disjoint from the biquadratic $E$. Let $U$ be the two-dimensional standard Artin representation of this $S_3$ and $A=t\,U|_{\Gamma_E}$. This is irreducible with multiplier $t^2$ and symmetric form from the permutation space, since complex conjugation is trivial on $P_0$. Consider the single rank-two double block $A\oplus At$.

Choose a base prime over 11. It splits from $\mathbf Q$ to $F$ and is inert in $E/F$ by cyclotomic Frobenius $11\bmod12$. In the splitting field the inertia is a tame 3-cycle by total ramification of the cubic. Frobenius inverts it since $11=-1\bmod3$, so the local group is $S_3$ with unramified quadratic subfield $E_w$. On $\Gamma_{E_w}$ there are two distinct order-three characters. Prescribe a join on just one, and none elsewhere. Equation (5) would give $(z,z)$, excluding $(1,0)$.

Nevertheless the projector to the first inertia eigenline lies in (6). The symmetric form pairs the two eigenlines with each other, so adjoint exchanges the projectors. The outside Frobenius also exchanges them by its transposition in $S_3$, fixing each under the combined action. The theorem with $P=EP_0$ realizes $(1,0)$, also for $\ell=11$ and $\ell=3$. The projector has coefficients in a fixed cyclotomic field, so class-group multiples and the finite average can be taken uniformly at every coefficient prime. This is an irreducible-block **Galois** example with finite ramification and repeated infinity weights. It is not presented as a regular compact automorphic example.

## 7. Reproducible controls

These check the parity rule, real data, mixed polarization identity and the projector test. They do not substitute for the packet theorems.

~~~python
from itertools import product
def allowed(m,b):
    return [(x,y) for x in range(2) for y in range(1+(b>0))
            if (m*x+b*y)%2==0]
for m,b in product(range(1,11),range(11)):
    a=allowed(m,b)
    assert any(x for x,y in a)==(m%2==0 or b%2==1)
    assert sum(x==0 for x,y in a)==2**int(b>0 and b%2==0)
for pairs in [[(23,5),(47,29)],[(24,24),(48,48)],[(24,24),(48,48),(72,72)]]:
    assert all((u+5*v)%24==0 for u,v in pairs)
    for col in zip(*pairs):
        vals=[x+j for x in col for j in (-1,1)]
        if col[0]%2: vals.append(0)
        assert len(set(vals))==len(vals)
def mul(A,B):
    return [[sum(x*y for x,y in zip(a,b)) for b in zip(*B)] for a in A]
def tr(A): return list(map(list,zip(*A)))
J=[[0,1],[1,0]]
P=[[1,0],[0,0]]
adj=lambda M:mul(mul(J,tr(M)),J)
assert adj(P)!=P and mul(mul(J,adj(P)),J)==P
H=[[0,0,0,1],[0,0,1,0],[0,1,0,0],[1,0,0,0]]
def upper(X):
    return [[1,0]+X[0],[0,1]+X[1],[0,0,1,0],[0,0,0,1]]
for vals in product(range(-1,2),repeat=4):
    X=[list(vals[:2]),list(vals[2:])]
    Y=[[-x for x in row] for row in adj(X)]
    assert mul(mul(tr(upper(X)),H),upper(Y))==H
assert 4*11**3-27*11**2==11**2*17
print("checks passed")
~~~
