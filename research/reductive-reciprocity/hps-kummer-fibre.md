# A Kummer fibre for a Howe–Piatetski–Shapiro packet of $\mathrm{GSp}_4$

*Arithmetic supplement to the CAP study*

## Abstract

One cuspidal member of the packet attached to $\mathbf1[2]\boxplus\chi_5[2]$ has ordinary spin monodromy of ranks two at $3$, one at $11$ and zero elsewhere. We determine every geometric four-dimensional symplectic similitude representation of $\Gamma_{\mathbf Q}$ with its arithmetically normalized finite Weil–Deligne data and fixed multiplier. Over $\overline{\mathbf Q}_\ell$ the answer is a three-dimensional parameter space modulo an explicit involution, for every prime $\ell$. At $\ell=19$ a three-parameter open set consists of absolutely indecomposable representations that are mutually conjugate over $\mathbf Q_{19}$ on **each actual decomposition group**, yet pairwise inequivalent globally even up to scalar twists. We also give an example showing precisely where rational local conjugacy can fail. The arithmetic question concerns nonsemisimple realizations of ordinary local parameters. Automorphic occurrence and the local parameter table enter as independent inputs.

## 1. The problem and the two theorems

Let $L=\mathbf Q(\sqrt5)$, write $\sigma$ for its nonidentity automorphism and let $\chi=\chi_5$ be its quadratic character. Fix a prime $\ell$, the cyclotomic character $\varepsilon_\ell$ and the multiplier $\mu=\varepsilon_\ell^{-1}$. Put $\Gamma_K=\operatorname{Gal}(\overline K/K)$. Our coefficient field $E$ is a finite extension of $\mathbf Q_\ell$, enlarged as needed. Over $\overline{\mathbf Q}_\ell$ we take representations defined over some such $E$ and allow conjugacy after finite extension. All cohomology of Galois groups is continuous.

A **geometric** representation here is continuous, unramified outside finitely many primes and de Rham above $\ell$. We allow nonsplit extensions. The special local monodromy below makes global semisimplicity impossible.

At a finite prime $p$ use geometric Frobenius $F_p$ and $\nu_p(F_p)=p^{-1}$, with $\nu_p$ trivial on inertia. Thus $\mathrm{WD}_p(\mu)=\nu_p^{-1}$, also for $p=\ell$ in the covariant period convention. Use an identification $\iota:\overline{\mathbf Q}_\ell\simeq\mathbf C$ for comparison. The two unitary-normalized ordinary spin blocks $P,S$ have the same ordered Weil characters $(\nu_p^{1/2},\nu_p^{-1/2})$. In that order their monodromies are respectively zero and the matrix unit $E_{12}$. We suppress the subscript $p$ on these blocks.

Let $\pi$ be the member of the Howe–Piatetski–Shapiro packet $\mathbf1[2]\boxplus\chi[2]$ with negative set $\{3,11\}$. Denote its ordinary four-dimensional spin parameter at $p$ by $\Phi_p$. The table below also defines the local data independently of packet theory.

| Finite place | Sign and type | $\Phi_p$ | Rank of $N$ |
|---|---|---|---:|
| $3$ | negative, Va∗ | $S\oplus\chi_3S$ | 2 |
| $11$ | negative, VIc | $P\oplus S$ | 1 |
| $5$ | positive, ramified Vd | $P\oplus\chi_pP$ | 0 |
| all other $p$ | positive, Vd or VId | $P\oplus\chi_p P$ | 0 |

Here $\chi_p$ means the restriction of $\chi$ at $p$. The primes $3,11,19$ are respectively inert, split and split in $L$, and $5$ ramifies. At infinity the sign is positive, of type $D$.

Let $\mathcal F_\ell$ consist of geometric representations $r:\Gamma_{\mathbf Q}\to\mathrm{GSp}_4(\overline{\mathbf Q}_\ell)$ of multiplier $\mu$, up to $\mathrm{GSp}_4(\overline{\mathbf Q}_\ell)$-conjugacy, satisfying at every finite $p$
$$
\iota\,\mathrm{WD}_p(r)^{F\text{-ss}}\simeq
\nu_p^{-1/2}\Phi_p. \tag{1}
$$
This is equality up to symplectic similitude conjugacy over the comparison field. Frobenius semisimplification retains $N$. The half-norm shift changes the two Weil characters to $1,\nu_p^{-1}$ and changes the unitary similitude $1$ to $\nu_p^{-1}$. In the special block the arrow is $\nu_p^{-1}\to1$. The shift is local and requires no global square root of $\varepsilon_\ell$. The unshifted parameter would have the wrong multiplier.

**Theorem A (complete ordinary fibre).** Put
$$
u=\frac{1+\sqrt5}{2},\qquad
v=\frac{4+\sqrt5}{4-\sqrt5}.
$$
Write $[q]$ for a Kummer class and $z_u,z_v$ for the twisted descents specified in §4. Every class in $\mathcal F_\ell$ arises from the symmetric extension of §4 with matrix
$$
C(a,b,c,d)=
\begin{pmatrix}
 [3]+a[11]&c z_u+d z_v\\
 c z_u+d z_v&[3]+b[11]
\end{pmatrix},
\qquad
ab=d^2,\quad(a,b,d)\ne(0,0,0). \tag{2}
$$
The parameters lie in $\overline{\mathbf Q}_\ell$. The sole remaining identification is
$$
(a,b,c,d)\ \sim\ (a,b,-c,-d). \tag{3}
$$
The family of classes is parametrized by a three-dimensional variety modulo this finite involution. Its absolutely indecomposable locus is $(c,d)\ne(0,0)$.

**Theorem B (actual local conjugacy).** For $\ell=19$, use the representatives of (2) defined over $\mathbf Q_{19}$ with
$$
a,c\in1+19\mathbf Z_{19},\qquad d\in19\mathbf Z_{19},
\qquad b=d^2/a. \tag{4}
$$
This is a three-dimensional $19$-adic open set in the chart $a\ne0$. Each representation is absolutely indecomposable. On every decomposition group, including those at $19$ and infinity, it is conjugate by an element of $\mathrm{Sp}_4(\mathbf Q_{19})$ to the representation with $(a,b,c,d)=(1,0,0,0)$. Distinct points of (4) give globally inequivalent linear representations even after extension of scalars and arbitrary scalar character twists.

In particular the local conjugator can depend on the place. Even the collection of all actual restrictions fails to determine one global isomorphism class.

### Imported automorphic input

[Gee–Taïbi, Remark 6.1.8(e), Definition 2.5.5 and Theorem 7.4.1](https://www.numdam.org/item/10.5802/jep.99.pdf#page=42) give the global component group of order two, trivial epsilon character and the discrete multiplicity formula. [Schmidt, (17)–(19), Lemmas 1.2 and 2.1 and Table 1](https://sites.math.unt.edu/~schmidt/papers/CAP_paramodular.pdf#page=8) gives the signs and ordinary parameters used above. In particular, equal characters at $11$ still allow a negative member with just one special summand. On the multiplicity plane of the local Arthur parameter, changing the sign of one global summand acts as a reflection in $O_2$.

The two negative signs give discrete multiplicity one. One can check cuspidality of this member directly from [Roberts–Schmidt, pp. 474–475](https://sites.math.unt.edu/~schmidt/papers/bessel_functionals.pdf#page=8). Va∗ is supercuspidal. A nonzero proper constant term, evaluated after an appropriate right translation and fixing the other local vectors, would give a nonzero functional factoring through a proper Jacquet module at $3$. This is impossible. The ordinary parameter alone does not distinguish the Va and Va∗ enhancements. The rest of the paper uses only the displayed finite data.

## 2. Exactness and the valuation of a Kummer extension

We use the covariant Weil–Deligne functor **before** Frobenius semisimplification when passing to subobjects, quotients and pairings. For $p\ne\ell$ this is the usual monodromy construction. At $p=\ell$, de Rham representations are potentially semistable by [Berger, Théorème 5.19](https://arxiv.org/pdf/math/0102179#page=56). [Fontaine, Exposé VIII, §§1.3.1, 2.1.3, 2.3.2–4 and 2.3.7](https://www.numdam.org/item/AST_1994__223__321_0.pdf) supplies the conventions, closure under subquotients and exact tensor compatibility. These are imported local results. In particular, extension of the local base field preserves the rank of monodromy.

**Lemma 2.1.** Let $K/\mathbf Q_p$ be finite. An extension of $\mu$ by $1$ corresponding to a class in $H^1(K,E(1))$ has monodromy from its quotient to its subobject equal, in fixed Tate bases, to a common nonzero scalar times the normalized additive valuation on rational Kummer classes. The assertion holds entrywise for extensions of several copies of $\mu$ by several copies of $1$. When $p=\ell$ these extensions are semistable.

**Proof.** Local Kummer theory identifies the class space with the pro-$\ell$ completion of $K^\times$ tensored over $\mathbf Z_\ell$ with $E$. For $p\ne\ell$ the unit contribution vanishes after tensoring. A compatible sequence of $\ell$-power roots of a uniformizer gives the nonzero tame Kummer character on inertia, hence a nonzero monodromy arrow.

At $p=\ell$, first twist by $(1)$ to obtain an extension of $1$ by $\varepsilon_\ell$. [Brinon–Conrad, Lemma 8.3.9 and Examples 9.2.8–9](https://math.stanford.edu/~conrad/papers/notes.pdf#page=125) show that every such Kummer extension is semistable and that the crystalline hyperplane consists exactly of the unit classes. For the explicit period calculation see [Berger, §§II.3.3 and II.4.3–4](https://arxiv.org/pdf/math/0210184#page=18). In his notation $N=-d/dY$, $\log[\widetilde q]\in B_{\mathrm{cris}}+v_\ell(q)Y$ and $y=f-\log[\widetilde q]x$. Thus $N(y)=v_\ell(q)x$, where $v_\ell(\ell)=1$. Returning to the original twist changes the graded characters as required.

In any of these extensions $N$ vanishes on the subobject and on the quotient, so it gives an intrinsic map from quotient to subobject. Pullback along a column inclusion and pushout along a row projection recover the individual entries. Naturality under those operations and direct sums gives linearity under Baer sum. The resulting matrix is therefore
$$
c_K\bigl(\operatorname{ord}_K(q_{ij})\bigr)_{ij},
\qquad c_K\ne0, \tag{5}
$$
with the same scalar for all entries. Here valuations are extended linearly to completed rational Kummer classes. The matrix extensions at $\ell$ can be built from the one-dimensional extensions by direct sums, pullbacks and pushouts, preserving semistability. $\square$

## 3. Why every realization preserves the same plane

**Lemma 3.1.** Every representation in $\mathcal F_\ell$ has a stable Lagrangian $U\simeq\mathbf1\oplus\chi$. This plane is the socle, the sum of all simple submodules.

**Proof.** The good Frobenius polynomials in (1), Chebotarev density and Brauer–Nesbitt imply
$$
V^{\mathrm{ss}}=\mathbf1\oplus\chi\oplus\mu\oplus\mu\chi. \tag{6}
$$
All four characters are distinct. This already rules out a globally semisimple realization, since their direct sum has $N=0$ everywhere.

A simple global submodule $X$ exists and is a line. At $3$ the four Frobenius eigenvalues are $1,-1,3,-3$, distinct even over coefficient fields of residue characteristic $2$ or $3$. In particular this Frobenius is semisimple already. The relation $F_3NF_3^{-1}=N/3$ and rank two force the nonzero arrows
$$
3\longrightarrow1,\qquad -3\longrightarrow-1.
$$
By exactness the line $X$ is killed by $N$. Its global character must therefore be $1$ or $\chi$.

As $X$ is isotropic, $V/X^\perp$ has character $\mu X^\vee$. Removing $X$ and this last quotient removes exactly the target and source of the same arrow. Thus $X^\perp/X$ retains the other nonzero arrow. A simple global submodule there has the remaining character among $1,\chi$. Its inverse image $U$ in $X^\perp$ is a stable isotropic plane, since an alternating form vanishes on a line. This argument also applies when the coefficient prime is $3$, using the period functor of §2.

To split $U$, it suffices to prove
$$
H^1(\mathbf Q,E(\chi))=0. \tag{7}
$$
Restriction identifies this group with the anti-invariant additive characters $\operatorname{Hom}_{\mathrm{cts}}(\Gamma_L^{\mathrm{ab}},E)^-$. Cohomology of $\operatorname{Gal}(L/\mathbf Q)$ in positive degrees vanishes by averaging, also for $\ell=2$ in characteristic zero.

We import global Artin reciprocity in the form of [Milne, *Class Field Theory*, V, Summary 5.10](https://www.jmilne.org/math/CourseNotes/CFT.pdf#page=181). An additive character as above pulls back to an anti-invariant continuous character of the idèle class group. It kills the archimedean factors by connectedness and torsion-freeness. At a finite prime of residue characteristic different from $\ell$, an open pro-$p$ subgroup of the units has zero image, and the finite remaining quotient does too. Continuity also kills the product of these unit groups.

On units above $\ell$ the logarithm on small principal units identifies the restriction with a $\mathbf Q_\ell$-linear map from $L\otimes\mathbf Q_\ell$ to $E$. Passing to smaller units handles $\ell=2$. The map vanishes on the invariant summand, and the anti-invariant summand has dimension one over $\mathbf Q_\ell$, including in the split and ramified cases. Now $\sigma u=-u^{-1}$. Its logarithm vector is anti-invariant and nonzero, since the logarithm kernel on local units is torsion and $u$ has infinite order. The character kills the principal idèle $u$, so the map vanishes on a generator of this last summand. What remains factors through the finite ideal class group and is zero. This proves (7).

The split plane $U$ contains both possible simple submodules. Each occurs with multiplicity one in (6), so $U$ is the entire socle and is intrinsic. $\square$

## 4. The extension space and its basis

Put $D(g)=\operatorname{diag}(1,\chi(g))$. Pairing with $U$ identifies $V/U$ with $\mu U^\vee$. Choose a Lagrangian complement as vector spaces and use the alternating form with matrix $\left(\begin{smallmatrix}0&I\\-I&0\end{smallmatrix}\right)$. The resulting action is
$$
r_C(g)=n(C(g))
\begin{pmatrix}D(g)&0\\0&\mu(g)D(g)^{-t}\end{pmatrix},
\qquad
n(T)=\begin{pmatrix}I&T\\0&I\end{pmatrix}. \tag{8}
$$
Here $^{-t}$ denotes inverse transpose. The multiplier condition gives $C(g)^t=C(g)$. Multiplication in (8) says that $C$ is a cocycle for the action
$$
g\cdot T=\varepsilon_\ell(g)D(g)TD(g)^t .
$$
Conjugation by $n(T)$ for symmetric $T$ adds $T-g\cdot T$ to the cocycle. These are exactly the changes of Lagrangian splitting with fixed graded bases. Thus with those bases the class lives in
$$
H^1(\mathbf Q,\operatorname{Sym}^2 U(1))
=
H^1(\mathbf Q,E(1))^{\oplus2}
\oplus H^1(\mathbf Q,E(\chi)(1)). \tag{9}
$$
Here and below $U$ denotes the split representation on $E^2$. The two diagonal entries are the first two coordinates. The off-diagonal coordinate multiplies $e_1\otimes e_2+e_2\otimes e_1$, with no factor of two. The proof of Lemma 3.1 preceded this choice of shape. In particular it rules out longer extension filtrations that could escape (9). The Siegel unipotent radical in (8) is additive.

Fix once and for all the basis of $\chi$ used to trivialize it over $L$. Restriction identifies the last group of (9) with $H^1(L,E(1))^-$, again by averaging. For an anti-invariant Kummer class $[x]$, write $z_x$ for the unique class restricting **exactly** to $[x]$. This fixes the normalization of the off-diagonal entry. The identities $\sigma u=-u^{-1}$ and $\sigma v=v^{-1}$ make both $[u]$ and $[v]$ anti-invariant after rationalization. The element $u$ is an ordinary unit. The element $v$ is an $S$-unit. At the prime $w_+$ over $11$ dividing $4+\sqrt5$ its valuation is $1$, and at the conjugate prime $w_-$ it is $-1$, since $(4+\sqrt5)(4-\sqrt5)=11$.

**Lemma 4.1.** The allowed diagonal classes belong to the span of $[3],[11]$. The allowed off-diagonal classes belong to the span of $z_u,z_v$. Each pair is linearly independent.

**Proof.** Take a finite Galois-stable set $T$ of places of $L$ containing infinity, all places over $3,5,11,\ell$ and all ramification of $r|_{\Gamma_L}$. Over $L$ every entry of (9) is a Kummer class unramified outside $T$. Writing $G_{L,T}$ for the Galois group of the maximal extension unramified outside $T$, we use
$$
H^1(G_{L,T},E(1))=\mathcal O_{L,T}^{\times}\otimes_{\mathbf Z} E. \tag{10}
$$

Here is a direct justification of (10). The ring $\mathcal O_L=\mathbf Z[u]$ is norm-Euclidean. Rounding both coefficients of an element of $L$ in this basis leaves $|x|,|y|\le1/2$ and $|N(x+yu)|=|x^2+xy-y^2|\le3/4$. Thus fractional ideals are principal. By the finite Kummer sequence a class modulo $\ell^n$ unramified outside $T$ has valuations divisible by $\ell^n$ there, since roots in an unramified extension have integral valuation. Dividing by the $\ell^n$-th power of a generator of the resulting outside-$T$ fractional ideal leaves a $T$-unit. Conversely roots of $T$-units are unramified away from $T$ by étaleness, since $T$ contains the primes over $\ell$. The finite invariants satisfy the Mittag–Leffler condition. Taking inverse limits, then extending scalars to $E$, proves (10) by finite generation of the $T$-unit group.

At every prime outside $3,11$ the prescribed $N$ is zero. Apply (5) after restriction to $L$ to remove all such valuation coordinates in (10), including those over $\ell$ if $\ell\notin\{3,11\}$. The remaining finite primes are the single prime over $3$ and the two primes over $11$. Their invariant valuations are spanned by those of $3,11$, and their anti-invariant valuations by those of $v$. The kernel of all valuations is the ordinary unit space. By the unit theorem it is one-dimensional and is spanned by $[u]$. Its sign is negative. This gives the asserted spaces and their independence. $\square$

## 5. Proof of Theorem A

Before normalization, let $A,B$ be the two diagonal coefficients of $[3]$. At the inert prime $3$ every anti-invariant valuation is zero. Formula (5) makes the rank-two condition precisely $AB\ne0$. A similitude preserving the graded character lines has Levi part $\operatorname{diag}(x,y,\lambda/x,\lambda/y)$ with $xy\lambda\ne0$. On classes its action is
$$
C\longmapsto\lambda^{-1} \operatorname{diag}(x,y)C\operatorname{diag}(x,y). \tag{11}
$$
Over $\overline{\mathbf Q}_\ell$ set $\lambda=1$ and choose square roots to normalize $A=B=1$.

At $11$ the remaining valuation matrix at $w_+$ is
$$
\begin{pmatrix}a&d\\d&b\end{pmatrix}.
$$
At $w_-$ replace $d$ by $-d$. By (5) the required rank one is equivalent to $ab=d^2$ and $(a,b,d)\ne(0,0,0)$. This gives (2).

**Sufficiency at all primes.** Choose cocycles for (2) and use (8). The representation is unramified outside a finite set by Kummer theory. Over each $L_w$ above $\ell$ it is semistable by Lemma 2.1, hence it is de Rham over $\mathbf Q_\ell$. Its Frobenius-semisimple Weil representation at every finite place is the direct sum of the characters in (6) in the local normalization of §1, by exactness and semisimplification. Its alternating pairing pairs the two finite-order characters with their respective $\mu$-duals. In this graded description, $N$ is symmetric from the bottom to the top because it is infinitesimally symplectic.

* At $3$ the two arrows are nonzero on distinct character blocks. The two diagonal basis scalings normalize them independently over the comparison field. If $\ell=3$, (5) gives exactly the same two nonzero entries, even when the local unit class in the off-diagonal position survives in the filtration.
* At $11$ the two top characters coincide. Every rank-one symmetric binary matrix over an algebraically closed field of characteristic zero is congruent to $\operatorname{diag}(1,0)$ by a change of top basis and the inverse transpose on the bottom. This gives the required special and nonspecial blocks, also for $\ell=11$.
* At $5$ one must retain the ramified finite character $\chi$. Its occurrence follows from (6) and exactness of the Weil functor. The unit extensions have $N=0$ after restriction to $L_w$ and therefore over the base. If $\ell=5$ the representation is potentially crystalline, with nontrivial finite inertial type.
* Everywhere else $N=0$. When $p=\ell$ here all entries over $L_w$ are units and give crystalline extensions. At primes away from $\ell$ the unit classes vanish over $L_w$.

With $N=0$ the specified semisimple Weil characters and their perfect dual pairings determine the symplectic class. Indeed the top and bottom Weil types are disjoint by their Frobenius absolute values, and a choice of basis on the top determines a dual basis on the bottom. The same argument supplies the graded bases used at $3$ and $11$. This proves (1) at every finite prime, including coefficient prime $2$ when $\ell=2$.

**Conjugacy.** Every intertwining similitude preserves the intrinsic plane of Lemma 3.1. The two global top characters are distinct, so after allowing the symmetric coboundary in §4, (11) exhausts its action. Preserving the two normalized coefficients forces $x^2=y^2=\lambda$. The other diagonal entries remain fixed and $xy/\lambda=\pm1$. Both signs occur. This proves (3). The punctured quadratic cone $ab=d^2$ in $(a,b,d)$ has dimension two, and $c$ is free. The dimension assertion refers to this explicit finite quotient parametrizing classes.

**Linear endomorphisms.** Put $h=c z_u+d z_v$ and use a prime for a second normalized matrix. A linear intertwiner preserves the socle. Its maps on the socle and quotient are diagonal, say $\operatorname{diag}(x,y)$ and $\operatorname{diag}(z,w)$. Naturality of the extension class gives
$$
\operatorname{diag}(x,y)C=C'\operatorname{diag}(z,w)
$$
in the full linear extension space, by comparing the upper right blocks modulo coboundaries. The $[3]$ coefficients force $x=z,\ y=w$. The two mixed entries give
$$
xh=yh',\qquad yh=xh'. \tag{12}
$$
For an endomorphism with $h\ne0$ this yields $x=y$. There is no additional map from quotient to socle because their characters are disjoint. Every endomorphism is therefore scalar, even after extension of coefficients. This implies absolute indecomposability. When $h=0$, a symmetric coboundary removes the off-diagonal cocycle, leaving a direct sum of two planes. Lemma 4.1 gives $h=0$ precisely when $c=d=0$. This finishes the proof. $\square$

Two consequences will be useful. First, even an arbitrary linear isomorphism between normalized points forces $a=a'$ and $b=b'$ by the $[11]$ entries. Equation (12) then gives $h'=\pm h$. Second, over a fixed coefficient field a similitude normalizes $A,B$ simultaneously precisely when $A/B$ is a square, by (11). A symplectic transformation requires both to be squares separately. For example $A=1,\ B=2$ cannot be normalized by a similitude over $\mathbf Q_{19}$. Theorem A makes its classification over the algebraic closure.

## 6. A rational local test at $19$

Set $\ell=19$ and write $r_t$ for the point $(a,b,c,d)=(1,0,t,0)$. By additivity of Kummer classes,
$$
C_t=\begin{pmatrix}
[33]&t z_u\\ t z_u&[3]
\end{pmatrix}. \tag{13}
$$

For every finite $p\ne19$, $z_u$ restricts to zero over $L_w$ because $u$ is a unit. The local class over $\mathbf Q_p$ is zero by restriction and corestriction, since $[L_w:\mathbf Q_p]\le2$ is invertible in the coefficient field. Thus (8) gives a symmetric unipotent conjugacy between $r_t$ and $r_0$ at each such place. This includes the bad primes $3,5,11$. At infinity cohomology in degree one vanishes by averaging.

At $19$, fix either embedding of $L$ in $\mathbf Q_{19}$. The character $\chi$ is trivial locally. All entries of (13) belong to the one-dimensional rationalized unit subspace, where $\log_{19}$ is a coordinate. Set
$$
\alpha=\log_{19}(33),\qquad
\beta=\log_{19}(3),\qquad
\gamma=\log_{19}(u).
$$
The local extension matrix is $M_t=\left(\begin{smallmatrix}\alpha&t\gamma\\ t\gamma&\beta\end{smallmatrix}\right)$. The entries $\alpha,\beta$ are nonzero as verified below.

**Proposition 6.1.** For $t\in\mathbf Q_{19}$, the actual restrictions of $r_t$ and $r_0$ at $19$ are conjugate over $\mathbf Q_{19}$ by a symplectic transformation if and only if
$$
\Delta_t=1-\frac{t^2\gamma^2}{\alpha\beta}\in\mathbf Q_{19}^{\times2}. \tag{14}
$$
Allowing a similitude gives the same criterion.

**Proof.** The local fixed subspace is exactly the top plane, since the quotient is two copies of the nontrivial character $\mu$. Any local similitude conjugator acts on extension classes by $M\mapsto\lambda^{-1}PMP^t$ with $P\in\mathrm{GL}_2(\mathbf Q_{19})$. Thus the determinant ratio must be a nonzero square. Conversely, if $s^2=\Delta_t\ne0$, then
$$
P=\begin{pmatrix}1&0\\ t\gamma/\alpha&s\end{pmatrix},
\qquad PM_0P^t=M_t.
$$
The local symplectic transformation $\operatorname{diag}(P,P^{-t})$ gives equality of cohomology classes. A symmetric unipotent conjugation removes the coboundary. This proves conjugacy of representations of the full decomposition group. $\square$

For $x\in\mathbf Z_{19}^\times$ the logarithm series gives
$$
\frac{\log_{19}x}{19}\equiv
\frac{x^{18}-1}{19\cdot18}\pmod {19}.
$$
The polynomial $X^2-X-1$ has the two roots $43,319$ modulo $361$. Both choices give the same determinant ratio.

| $x$ | $x^{18}\bmod361$ | $(\log_{19}x)/19\bmod19$ |
|---|---:|---:|
| $33$ | 20 | 18 |
| $3$ | 343 | 1 |
| $u\equiv43\bmod361$ | 77 | 15 |
| $u\equiv319\bmod361$ | 286 | 4 |

It follows that $\gamma^2/(\alpha\beta)\equiv3\bmod19$. For $t\in1+19\mathbf Z_{19}$ we have $\Delta_t\equiv17\equiv6^2\bmod19$. Hensel's lemma gives the symplectic conjugacy of Proposition 6.1. The full list of good integral residue classes is
$$
t\bmod19\in\{0,1,6,7,9,10,12,13,18\}.
$$
Indeed $1-3t^2$ never vanishes modulo $19$, and a unit is a square exactly when its reduction is a square.

**Failure over the rational coefficient field.** At $t=2$, $\Delta_2\equiv8\bmod19$, a nonsquare. There is no $\mathrm{GSp}_4(\mathbf Q_{19})$-conjugacy to $r_0$ at $19$. The two local representations become symplectically conjugate over $\overline{\mathbf Q}_{19}$, and their ordinary Weil–Deligne data agree. This example distinguishes the rational local statement from the geometric coefficient-field statement of Theorem A.

## 7. Proof of Theorem B

Choose $(a,c,d)$ as in (4) and put $b=d^2/a$. Each point defines a representation over $\mathbf Q_{19}$ because the Kummer classes and their descents were defined over that field. The coefficient $c$ is nonzero, so the representation is absolutely indecomposable by Theorem A.

We compare with $r_0$, whose diagonal classes are $[33],[3]$ and whose mixed class vanishes. Every local matrix congruence below is realized by a symplectic Levi transformation followed by a symmetric unipotent correction as in Proposition 6.1.

**At $3$ and away from $11,19$.** At $3$ the diagonal valuation coefficients are unchanged and every mixed entry is a unit class after restriction to $L_w$. The difference from $r_0$ vanishes locally by restriction and corestriction. At every other finite prime outside $11,19$ the same argument applies because the differences are unit classes, including at the ramified prime $5$. At infinity both restrictions split by averaging.

**At $11$.** The character $\chi$ is trivial and the rational Kummer space is the valuation line. In the chosen embedding the extension matrix is $\left(\begin{smallmatrix}a&d\\d&b\end{smallmatrix}\right)$. The corresponding matrix for $r_0$ is $\operatorname{diag}(1,0)$. Choose $r\in\mathbf Q_{19}$ with $r^2=a$ by Hensel's lemma. The first matrix is the outer product of $(r,d/r)^t$ with itself because $b=d^2/a$. Completing that vector to a basis realizes the required congruence. The other embedding merely replaces $d$ by $-d$.

**At $19$.** Put $\delta=\log_{19}(11)$ and $\eta=\log_{19}(v)$. The four relevant units have logarithms in $19\mathbf Z_{19}$. In the notation of §6 the matrix is
$$
M=\begin{pmatrix}i&h\\h&j\end{pmatrix}
=\begin{pmatrix}
\beta+a\delta&c\gamma+d\eta\\
c\gamma+d\eta&\beta+b\delta
\end{pmatrix}.
$$
Since $\alpha=\beta+\delta$, $a,c\equiv1\bmod19$, $d\equiv0\bmod19$ and $b\in19^2\mathbf Z_{19}$, the matrix $M/19$ is congruent entrywise to $M_1/19$ modulo $19$. The calculations of §6 yield
$$
i/\alpha\equiv1\pmod{19},\qquad
\det(M)/(\alpha\beta)\equiv17\pmod{19}.
$$
These two ratios are nonzero squares in $\mathbf Q_{19}$. To see the congruence explicitly, choose $x^2=i/\alpha$, put $y=h/(x\alpha)$ and choose
$$
z^2=(j-y^2\alpha)/\beta
=\frac{\det M}{\alpha\beta}\frac{\alpha}{i}.
$$
Then $P=\left(\begin{smallmatrix}x&0\\y&z\end{smallmatrix}\right)$ is invertible and $PM_0P^t=M$. This verifies actual local conjugacy at the coefficient prime. The two embeddings of $L$ change the signs of both $\gamma,\eta$, leaving the square tests unchanged.

**Global inequivalence, including twists.** By (12), a linear isomorphism between normalized points fixes $a,b$ and sends $(c,d)$ to $\pm(c,d)$. The minus sign cannot identify two points of (4) because $c\equiv1\bmod19$.

Suppose a scalar character $\xi$ relates two points by linear isomorphism after extension of coefficients. Equality of determinants forces $\xi^4=1$. By (6), $\xi$, the twist of the trivial constituent, must be one of the finite-order constituents $1,\chi$. Tensoring with $\chi$ and reordering both graded bases exchanges $a$ and $b$, preserving the mixed class. This cannot return a point of (4) to that set, since $a$ is a unit and $b\in19^2\mathbf Z_{19}$. This proves the theorem. $\square$

The elementary sequence $a=1,\ d=b=0,\ c=1+19n$ for integers $n\ge0$ gives a countably infinite subfamily. The open set also permits variation of the local extension matrix at $11$ in the fixed graded bases. In particular the example survives specifying the entire local Galois representations up to individual symplectic conjugacy, including the filtered data they determine at the coefficient prime.

## 8. Dependencies, scope and reproducibility

### Imported results

The packet data in §1 use R. Schmidt, [*Paramodular forms in CAP representations of GSp(4)*, §§1–2](https://sites.math.unt.edu/~schmidt/papers/CAP_paramodular.pdf#page=7), T. Gee and O. Taïbi, [*Arthur’s multiplicity formula for GSp4 and restriction to Sp4*, §§2.5, 6.1 and 7.4](https://www.numdam.org/item/10.5802/jep.99.pdf#page=45), and the local classification recalled by B. Roberts and R. Schmidt in [*Some Results on Bessel Functionals for GSp(4)*, pp. 474–475](https://sites.math.unt.edu/~schmidt/papers/bessel_functionals.pdf#page=8).

The local arithmetic inputs are J.-M. Fontaine, [*Représentations $\ell$-adiques potentiellement semi-stables*, Exposé VIII](https://www.numdam.org/item/AST_1994__223__321_0.pdf), L. Berger, [*Représentations $p$-adiques et équations différentielles*, Théorème 5.19](https://arxiv.org/pdf/math/0102179#page=56), and the explicit period calculations in Berger's [*An introduction to the theory of $p$-adic representations*, §§II.3–4](https://arxiv.org/pdf/math/0210184#page=18) and O. Brinon and B. Conrad's [*CMI Summer School Notes on $p$-adic Hodge Theory*, §§8.3 and 9.2](https://math.stanford.edu/~conrad/papers/notes.pdf#page=125).

The global arguments use Chebotarev density, Brauer–Nesbitt, the finite Kummer sequence, the unit theorem and global class field theory, with [Milne, *Class Field Theory*, V, Summary 5.10](https://www.jmilne.org/math/CourseNotes/CFT.pdf#page=181) for the idèlic reciprocity map. The vanishing (7) and the class basis are proved for this field in §§3–4. No general Leopoldt hypothesis is required.

Theorems A and B concern the fibre of (1) for this one specified ordinary family. The dimension statement does not assert representability of a deformation functor. No canonical assignment of extensions to cusp forms, reconstruction of enhancements, general reciprocity theorem or priority claim is made.

### Finite checks

Run `python3 -B hps_kummer_replay.py` with Python 3.8 or later and the standard library. The script computes the roots and valuations at $3,11$, the residues of §6 and the full integral residue list. It checks triangular congruences modulo $19^6$ after division of each logarithm by $19$, including the point $(a,c,d)=(20,39,19)$ with both embeddings. For $w=(x^{18}-1)/19$ it uses
$$
\frac{\log_{19}x}{19}
\equiv\sum_{k=1}^6\frac{(-19)^{k-1}w^k}{18k}
\pmod{19^6}.
$$
For $k\ge7$ the omitted terms have valuation at least $k-1-\operatorname{ord}_{19}(k)\ge6$. The roots of $\Delta_t$ reducing to $6$ for $t=1,20$ are respectively $18779207,14418859$ modulo $47045881$. The passage to exact local conjugacy is the Hensel argument in the text.

The separate source `HPSKummer.lean` uses Lean 4.19.0 and [Mathlib at c44e0c8ee63ca166450922a373c7409c5d26b00b](https://github.com/leanprover-community/mathlib4/tree/c44e0c8ee63ca166450922a373c7409c5d26b00b). In an environment with these dependencies built, run `lake env lean HPSKummer.lean`. The add-file patch is an alternative way to obtain the same source. The formal statements compute the determinant and zero locus of the symmetric matrix, equate its being a nonzero outer product with the punctured determinant condition over a field, and check the two root congruences, four eighteenth powers and the square and nonsquare residues $17,8$ modulo $19$. The source prints the axioms of all six theorems. The packet, cohomology, period calculations and global classification remain mathematical proofs in this paper.
