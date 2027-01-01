# Removing the exceptional-place bound for a definite unitary double

## A real signature test and a finite Jacquet calculation

This is a continuation of [U4 Crosscheck, especially §4](https://github.com/jawest/langlands-atg/blob/7d23b8f57583a3e8e773811d90d2fd3bab7ebe13/research/reductive-reciprocity/FIELD-CUT-U4-CROSSCHECK.md) and [Double Endoscopy §§1–3, 5](https://github.com/jawest/langlands-atg/blob/7d23b8f57583a3e8e773811d90d2fd3bab7ebe13/research/reductive-reciprocity/FIELD-CUT-DOUBLE-ENDOSCOPY.md). The earlier counting proof stopped when two finite signs could change together. One can instead change **one finite sign and one real sign**. A compact-type bound in the oscillator representation detects the resulting real discriminant. The product formula then detects the finite discriminant. A separate calculation with Kudla's filtration fixes the absolute sign.

The result below is relative to specified spectral inputs. It uses no general nongeneric local comparison between theta packets and Arthur packets. It concerns actual representations and their multiplicities, without making a Galois realization claim.

## 1. The statement

Let $E/F$ be CM. Let $\Pi$ be unitary cuspidal on $GL_2(\mathbb A_E)$, conjugate-orthogonal, with bounded finite local Weil parameters $D_w$ having zero Deligne operator. At each real place assume characters of $\mathbf C^\times$ with angular powers $2a,2b$, $a,b\in\mathbf Z$, $a-b\ge2$. Use stable standard base change and the parameter $\psi=\Pi[2]$, brackets denoting the Arthur factor. Write $G_0$ for the hyperbolic unitary group in dimension four and $G_1=U(I_4)$. Their Hermitian spaces are locally isometric at all finite places by signed determinant. Fix such identifications.

**Theorem.** On the inputs below, the whole near-equivalence class on $G_1$ of standard support $\Pi|\cdot|^{1/2}\boxplus\Pi|\cdot|^{-1/2}$ consists of the compact highest weights
$$
                    (a-1,a-1,b+1,b+1)
$$
and every restricted product of the finite quasi-split Mok packet members for $\psi_v$, spherical evaluated almost everywhere. Every tensor occurs once and is cuspidal. There is no restriction on the number of exceptional places.

More precisely use the stable pair of [Chen–Zou, JEMS 27, §§3.1–3.5](https://ems.press/content/serial-article-files/51452?nt=1#page=13) (CZ), with upper quasi-split skew-Hermitian space of dimension 11, Witt index 5, splitting characters $1,\mu$ restricting to $1,\omega_{E/F}$. Take $\mu$ sufficiently far out at infinity as specified below. Put
$$
                  \Psi=(\Pi\mu^{-1})[2]\boxplus 1[7].
$$
At every nonsplit finite $v$, the upper packet members coming from the hyperbolic four-space are **exactly** those with value $+1$ on the old summand flip. Those with value $-1$ come from the other four-space. This assertion concerns the localizations of the global data with these splittings. It does not identify every individual component-group label under theta correspondence.

**Inputs and limits.**

1. Use [Mok, Theorems 2.5.2, 3.2.1 and Proposition 8.4.1](https://arxiv.org/pdf/1206.0882) in both quasi-split ranks, including the nongeneric discrete formula, evaluated inclusion and character compatibility. Use [Liu–Lo–Shahidi, IMRN rnag256](https://doi.org/10.1093/imrn/rnag256), [author version Theorems 5.3, 5.9 and (5.2)](https://arxiv.org/pdf/2405.17407#page=15) for anti-tempered packets. By the common twisted stable and endoscopic identities and Fourier inversion, in the quasi-split finite packets used here each reduced character occurs once with a distinct irreducible. We use the corrected formula, without assuming that Aubert duality preserves the individual labels. The Weil image is bounded and the Deligne factor trivial in both ranks. Split GL packets are singletons.
2. Use [J.-S. Li, low-rank classification, §4](https://numdam.org/item/CM_1989__71_1_29_0/), *Singular unitary representations of classical groups*, Lemma 3.2, and [*Automorphic forms with degenerate Fourier coefficients*, Proposition 5.7 and Theorem A](https://doi.org/10.1353/ajm.1997.0017) in the precise unitary formulation of [CZ §§3.2–3.3, pp. 4782–83](https://ems.press/content/serial-article-files/51452?nt=1#page=14). We spell out the use of the global result in §3. For real tempered lower lifts use CZ Theorems 6.2–6.3. Other local inputs are cited at use.
3. These applications retain the upstream dependencies discussed in [CZ pp. 4771–72](https://ems.press/content/serial-article-files/51452?nt=1#page=3), in particular their qualification concerning the quasi-split classification, twisted weighted fundamental lemma and local intertwining relation. There is no appeal here to [Chen–Zou, arXiv:2104.12354, Theorem 2.8 and Corollary 7.4](https://arxiv.org/pdf/2104.12354#page=41). That separate preprint offers a more general comparison and could replace the argument in this range. Nor do we need the derivative appendix of AGIKMS. This is a reduction of the additional inputs, not an independent verification of all endoscopic foundations.

## 2. A reference tensor and its finite variations

A unitary extension $\mu$ exists by extension of characters from the closed subgroup of base idèle classes (compact norm-one classes and squaring on the positive real modulus). Its angular powers $2u$ at infinity are odd. Raise it to a sufficiently large odd power so that at each place $a-u,b-u$ have the same sign and both have absolute value greater than 30. The finite characters may change in making this choice. Fix them thereafter. In particular this argument does not prescribe an arbitrary finite splitting character simultaneously with this global choice.

The lower reduced global group is trivial. On $G_0$ take at infinity the member with ordered block signatures $(2,0),(0,2)$, and any permitted finite tensor. It occurs discretely by Mok. The two compact Levi factors can be refined to four singletons with Harish-Chandra entries
$$
             H=(a+1/2,a-1/2,b+1/2,b-1/2).
$$
For clarity, in dimension $m$ a real block of length $d$, center $h$, preceding size $j$ and negative index $q$ has inducing determinant exponent and component sign
$$
       h+(d-m)/2+j,\qquad (-1)^{dj+q+\binom d2}.
                                                        \tag{1}
$$
See [Mœglin–Renard (1.3)–(1.4), Theorems 1.1, 1.3 and §4](https://arxiv.org/pdf/1804.06121#page=4), with the correction to (4-2) in [Ichino §5.3.2](https://arxiv.org/pdf/2002.09148#page=14). On refining each pair the two inducing weights agree. Compact flag induction gives that determinant in the required degree, and induction in stages gives back the same representation. Thus the lower choice is discrete series with signatures $++--$. On $G_1$ the corresponding refinement has $++++$, giving $H-\rho_4$. All intervals here and upstairs are disjoint in the good range.

By Li's inequalities the abstract upper lift of the occurring tensor occurs discretely. The unramified computation [CZ (4.2)–(4.3)](https://ems.press/content/serial-article-files/51452?nt=1#page=20) determines its parameter as $\Psi$ by uniqueness of general linear support [Jacquet–Shalika §4.2](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=31). The same identification holds for any definite competitor in the specified near-equivalence class.

For the two refined lower real parameters, [CZ diagram (6.2)](https://ems.press/content/serial-article-files/51452?nt=1#page=28) identifies the upper lifts in the packet with the new interval $[-3,3]$ and the four shifted singletons $H_i-u$. Their old labels alternate within each pair by the lower discrete-series rule [Ichino §5.3.1](https://arxiv.org/pdf/2002.09148#page=13). Formula (1) forces both upper singletons in each pair to have the same signature. They therefore merge by the same compact induction argument. Both upper real lifts belong to the merged packet and give $+1$ on the product of the two old flips, each of which has sign minus. Only that product matters globally since $\Psi$ has two global blocks modulo the scalar.

Replacing all real lifts by the compact ones preserves global occurrence upstairs. The finite lifts have not changed. For the corresponding definite lower tensor $\pi$, Li gives
$$
 m_{\rm disc}(\pi)\le m_{\rm disc}(\theta^{\rm abs}\pi)
      \le m(\theta^{\rm abs}\pi)\le m(\pi).
$$
The outer terms agree by anisotropy and the second is one by the upper discrete formula and local multiplicity-freeness. This proves occurrence and multiplicity one. Any definite competitor has the same real weights, since its compact ordinary parameter is tempered and its upper infinitesimal multiset recovers the old entries by removing the seven fixed entries and undoing the shift.

At a nonsplit finite place let $A_v$ be the full lower component group and $z_v$ its scalar. There is one basis vector over $\mathbf F_2$ for each distinct orthogonal multiplicity space and $z_v$ is their multiplicity-weighted sum modulo two. The old twist changes parity exactly as required. The upper reduced group is
$$
               (A_v\oplus\mathbf F_2 e_7)/\langle z_v+e_7\rangle
                       \simeq A_v ,
$$
and the old global flip maps to $z_v$. Thus the upper packet has $|A_v|$ elements and the lower hyperbolic one has $|A_v|/|\langle z_v\rangle|$. Vary this one lower place in the reference tensor. The resulting upper members are distinct by local Howe duality, and have constant value $c_v$ on $z_v$ by the upper global formula with every other place fixed. For $z_v=0$ this fills the packet. Otherwise this fills exactly one half. We must prove that the opposite half is inaccessible from the hyperbolic space, and identify $c_v$.

## 3. Why a real place can test a single finite sign

Fix one real place. Write the upper signature as $(R,S)$ with $\{R,S\}=\{6,5\}$. In its packet choose the two old blocks to have signatures
$$
                         (2,0),\quad (1,1),
$$
and the long block $(R-3,S-1)$. Order the blocks by decreasing center, allowing the long block at either end. This is a nonzero good-range member by the real formula. By (1) its old product is $-1$. We have not assumed any real theta formula for a non-tempered lower representation.

**Real test.** If this representation is a theta lift from any four-space, that space has odd negative index.

Indeed the bottom $U(R)\times U(S)$ type has highest weight $\lambda+2\rho(\mathfrak u\cap\mathfrak p)$, where $\lambda$ consists of the determinant exponents (1), by [Vogan–Zuckerman (5.2), Theorem 5.3(a), pp. 73–74](https://www.math.utah.edu/~ptrapa/math-library/vogan/vogan-zuckerman-nonzero-composiio-53-1984.pdf#page=24). The inducing weights are weakly decreasing since successive intervals are disjoint on the same lattice. Each root-sum correction is the number of later opposite-sign entries minus the number of earlier opposite-sign entries, of absolute value at most six. The offset $(d-11)/2+j$ for a pair has absolute value at most $9/2$. Thus **three** entries in the first compact factor and **one** in the second lie beyond 2 in the same direction, either all above 2 or all below $-2$.

Here is the oscillator bound for *any* occurring upper compact type. For a lower signature $(p,q)$ the two vacuum shifts have absolute value at most two since the splitting character attached to the lower space is 1. After removing the shifts, the polynomial variables for the first compact factor are $p$ copies of its standard representation and $q$ copies of its dual, with the counts reversed for the second factor, up to simultaneous interchange. This follows by taking the positive complex structure on the equal-sign tensor summands and its conjugate on the opposite-sign summands. The half-determinant on the vacuum gives shifts $\pm(p-q)/2$. Compare the conventions and joint harmonic formula in [Ichino §7, Lemma 7.8, pp. 35–36](https://arxiv.org/pdf/2002.09148#page=35).

To see the bound without a minimal-degree assumption, the Cauchy decomposition on $p$ standard columns has partitions with at most $p$ rows. Tensoring by polynomials in dual columns cannot increase the number of strictly positive coordinates, by the dual Pieri rule applied successively to dual vector factors. Dually the number of negative coordinates is at most $q$. The polynomial model suffices because it is dense in the smooth oscillator model and projection onto an upper compact type is continuous and preserves polynomials. A quotient cannot create an absent compact type. Hence one of $p,q$ is at least three and the other at least one. Since their sum is four they are 3 and 1 in some order. This proves the real test, also if conventions dualize the entire calculation.

**Global test.** Take an arbitrary member of the opposite half at one exceptional finite place $v$. Substitute it and the real member just constructed into the reference upper tensor from the hyperbolic lower group. The two sign changes cancel on the only reduced global generator. The new upper tensor occurs discretely by Mok.

It is important to specify what descends. At any unchanged good nonsplit finite place the tensor is still a known stable theta lift of rank four. By Li's local-to-global rank result and Proposition 5.7 in the formulation of CZ §3.2 it has the form
$$
                     \theta^{\rm abs}_{V'}(\pi')\otimes\chi
$$
for a **global** four-dimensional Hermitian space $V'$, a unitary lower representation and an automorphic character of the upper group. At unchanged nonsplit places local uniqueness in the low-rank correspondence gives the original space and trivial character. For the character at almost all places one can use directly the unramified argument of [CZ proof of Corollary 5.2, (5.1)](https://ems.press/content/serial-article-files/51452?nt=1#page=23), using only its local unramified step. Explicitly, at almost every split place the unramified lift before twisting contains the entry $\nu^3$ from the added interval by CZ (4.2), with $\nu=|\cdot|_{E_w}$. The target multiset has only one entry of that absolute value, namely $\nu^3$, since the old data are bounded before the half-shifts. A unitary unramified twist is therefore trivial. At good nonsplit places the upper determinant torus is compact and an unramified character is trivial. The automorphic character is therefore trivial by character uniqueness on $U(1)$ after pullback to $E^\times\backslash\mathbb A_E^\times$ via $x/\bar x$. No assertion that $\pi'$ is discrete on an isotropic group is needed.

At the changed real place $V'$ has odd negative index by the real test. All other unchanged nonsplit places have the original space by local uniqueness. For a global four-space the product of the local quadratic characters on its signed determinant is one, by reciprocity. Relative to the hyperbolic space the real factor changed sign. Thus the factor at $v$ changed sign as well. It is the nonhyperbolic four-space, of Witt index one. By local uniqueness this upper member cannot come from the hyperbolic space.

This proves the required exclusion already, independently of the numerical convention for $c_v$. In particular two compensating finite sign changes cannot supply extra definite copies. Each of the two local representations separately requires the wrong space.

## 4. Fixing the absolute finite sign

Assume $v$ nonsplit. Evaluate the upper Arthur factor on the norm torus. The resulting ordinary parameter has the pairs of exponents $\pm3,\pm2,\pm1$ from the long block, the central line 1, and $(D_w\mu_w^{-1})\nu^{\pm1/2}$ from the old block, with $\nu=|\cdot|_{E_w}$. Its reduced component group is trivial. Indeed all nonzero exponents pair off and only the central line contributes an orthogonal factor, killed by the scalar. Thus [Mok Proposition 8.4.1](https://arxiv.org/pdf/1206.0882#page=240) gives an upper member $\sigma_{\rm ev}$ with trivial label. The preceding argument ensures that it is an actual untwisted lift from one of the two four-spaces. Which one?

Let $\tau$ be the tempered $GL_2(E_w)$ representation for $D_w\mu_w^{-1}$. It is supercuspidal for irreducible Weil support, otherwise a normalized product of two unitary characters. The opposite-standard realization of the Langlands quotient embeds $\sigma_{\rm ev}$ in
$$
       \nu^{-3}\times\nu^{-2}\times\nu^{-1}\times
              (\tau\nu^{-1/2})\rtimes 1_{U(1)}.
$$
Here $\tau^{c\vee}\simeq\tau$. This uses the ordinary LLC convention for Langlands quotients, or dualizing the standard quotient and conjugating the opposite parabolic. Move the two-dimensional factor to the front. This only passes **half-integral** exponents through **integral** ones, never moving adjacent linked integral factors through each other. In the supercuspidal case the degrees already distinguish the lines. See [Zelevinsky, Theorem 4.2 and §4](https://www.numdam.org/article/ASENS_1980_4_13_2_165_0.pdf#page=20). We obtain an embedding into $(\tau\nu^{-1/2})\rtimes I_7$ for an induced $U(7)$ representation $I_7$. Irreducibility of $I_7$ is unnecessary.

Suppose the lower space has Witt index one. A nonzero oscillator quotient onto the theta pair followed by this embedding gives by normalized Frobenius reciprocity a nonzero map from the upper two-plane Jacquet module of the oscillator, with $GL_2$ target $\tau\nu^{-1/2}$ after forgetting the other actions and applying a suitable linear functional there. Apply [Atobe–Gan, Lemma 5.1, p. 15](https://arxiv.org/pdf/1602.01299#page=15) with their $n=11,m=4,k=2,\epsilon_0=0,\chi_V=1$. The index $j$ of a nonzero layer cannot exceed one since there is no isotropic lower two-plane. Some layer must map nontrivially by the finite filtration. Its forced $GL_{2-j}$ character is
$$
              |\det|^{(4-11+2-j)/2}.
$$

* For $j=0$ the $GL_2$ factor is $\nu^{-5/2}\circ\det$, excluded already by the real exponent on the center.
* For $j=1$ it is normalized induction on $GL_2$ with first $GL_1$ character $\nu^{-3}$. A map to $\tau\nu^{-1/2}$ requires that exponent in its opposite Borel Jacquet module by [Bezrukavnikov–Kazhdan, Theorem 6.3(b)](https://arxiv.org/pdf/1112.6340#page=23) on second adjointness. This module vanishes for a supercuspidal and has only exponents $-1/2$ on either coordinate for the principal series by the geometric lemma.

For precision, the other Schwartz and group variables in the second layer do not affect this test. Forget the lower action and evaluate its induced model on compact open pieces of the lower flag space. As a $GL_2$ module it is built from copies of normalized induction with first factor fixed as above and an arbitrary smooth second factor. Equivalently exhaust that second factor by finitely generated modules and use second adjointness there. This is the ordinary smooth adjunction for normalized induction, also obtainable here by applying opposite Jacquet to the target. No claim about the temperedness of the upper representation enters Kudla's filtration.

Both alternatives fail. Thus $\sigma_{\rm ev}$ comes from the hyperbolic space, and $c_v=+1$ whenever $z_v\ne0$. For $z_v=0$ this is automatic. In particular the test works in residue characteristic two. The local fields have characteristic zero.

Now any definite competitor lifts to the prescribed upper class. At every finite nonsplit place its space is hyperbolic, so the upper component lies in the half already filled in §2, or in the whole packet when $z_v=0$. At split places there is only one upper choice. Local injectivity of the theta lift identifies each finite lower component. Together with §2 this proves the theorem.

### The two exceptional rows

Call a line good if it kills $F_v^\times$. Put $P(\lambda)=\lambda\nu^{1/2}\oplus\lambda\nu^{-1/2}$, with zero Deligne operator, and $J(\lambda)=\lambda\boxtimes S_{2,D}$. Extend $P$ additively. The only nonzero scalars for conjugate-orthogonal rank-two Weil support are as follows.

| $D_w$ | $A_v$ and $z_v$ | hyperbolic upper labels | other upper labels | ordinary lower choices on the hyperbolic space |
|---|---|---|---|---|
| irreducible | $\mathbf F_2,\ 1$ | $+$ | $-$ | $P(D_w)$ |
| distinct good $\lambda,\lambda'$ | $\mathbf F_2^2,\ (1,1)$ | $++,--$ | $+-,-+$ | $P(D_w)$ or $J(\lambda)\oplus J(\lambda')$ |

Here the lists of labels and ordinary choices are sets. The proof only matches the central value. For the second ordinary choice, the tempered swap with labels $--$ is supercuspidal by [Mœglin–Renard §3.5](https://webusers.imj-prg.fr/~colette.moeglin/courtenote.pdf#page=10) or Liu–Lo–Shahidi Theorem 7.2. Both Jordan lengths start at two with negative sign. Its irreducible Aubert dual is itself. Together with evaluated inclusion this accounts for both members. A repeated good line has scalar zero in $O_2$, and a dual pair or a doubled wrong-sign line has connected multiplicity group. These exhaust the other possibilities. The repeated good line still gives ranks zero and one as in U4 Crosscheck §2.

## 5. One example testing both exceptional rows

Take $F=\mathbf Q$, $E=\mathbf Q(i)$, $L=\mathbf Q(\sqrt7)$, $K=\mathbf Q(\sqrt{-7})$, $M=EL$. Write $c$ for conjugation over $L$ and $s$ for the involution over $E$. On $K$ use the finite-unramified Hecke character $\alpha$ of infinity type $z/\bar z$ given on principal ideals by $(x/\bar x)^{-1}$ and extended to the ideal group. Units are $\pm1$. It kills rational idèles. We construct a finite character $\xi$ of $M$ killing the idèles of $L$.

* At 7 put $\varpi=\sqrt7$. The completion of $M$ has residue field $\mathbf F_{49}$. On $1+\varpi x$ modulo $\varpi^2$ prescribe
$$
      \exp(2\pi i\,\mathrm{Tr}_{49/7}(i\bar x)/7),
$$
where $\bar x$ here denotes reduction. Kill Teichmüller units. This has order seven, is trivial on base units from $L$, and is inverted both by $c$ (on the residue field $i\mapsto-i$) and by $s$ (on the uniformizer).
* At 19 the integer 7 is $8^2$ modulo 19 and $-1$ is nonsquare. At just one of the two primes of $M$ over the $E$-prime choose a residue character of order five on $\mathbf F_{19^2}^\times/\mathbf F_{19}^\times$, possible since the order is 20. It is inverted by $c$. At the other prime and all remaining places prescribe trivial unit characters.

Each prescription kills global units. For a CM unit $x$, $x/x^c$ is a root of unity, and $M$ contains neither primitive fifth nor seventh roots (it is biquadratic with all quadratic subfields displayed above). The square of the prescribed value on $x$ is therefore one, and its order odd. By the ray class exact sequence the prescriptions extend to a finite Hecke character $\kappa$. Set $\xi=\kappa/\kappa^c$ so the unit characters are squared and retain their orders. Put
$$
           \theta=(\alpha\circ N_{M/K})\xi,\qquad
           \Pi=\mathrm{AI}_{M/E}\theta .
$$
Here use [Arthur–Clozel, Chapter 3, Theorem 6.2](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=231) with local quadratic Weil induction compatibility as an explicit input for the example. The infinity centers $1,-1$ force cuspidality and give trivial compact weight. All finite local parameters are bounded with zero Deligne operator. The character $\theta$ kills $L$-idèles since the norm on these factors through rational idèles. Thus $\theta^c=\theta^{-1}$ and the plus Asai sign follows directly. On restriction to $M$ the two diagonal tensor lines are trivial, interchanged by $s$ and fixed by a real complex conjugation over $L$ under plus interchange. They give $\mathrm{Ind}_L^{\mathbf Q}1$. The off-diagonal lines restrict to $\theta/\theta^s$ and its inverse, distinct and nontrivial by infinity type. They form a monomial orbit induced from a nontrivial character of the index-two stabilizer. Thus the partial plus Asai product has a simple pole at one by Hecke nonvanishing.

At 7 the two conjugate inducing characters differ on principal units, hence the induced Weil representation is irreducible. At 19 there are two good lines with different ramification. The two local tests give exactly two definite tensors when all other finite components are evaluated. Their ranks at $(7,19)$ are $(0,0)$ and $(0,2)$. The apparently permitted upper choices $(-,+-)$ and $(-,-+)$ also preserve the product starting from $(+,++)$, but require the other four-space at **both** primes. Thus the original sign-only count would have admitted four upper pairs for this fixed product. The local argument discards precisely the two spurious pairs for $I_4$.

As an independent real check choose signature $(6,5)$ and $u=43/2$ at the real place (or use this simply as a local numerical test). The ordered blocks have centers $0,-41/2,-45/2$ and signatures $(3,4),(2,0),(1,1)$. The determinant exponents are $-2,-18,-18$. Adding the opposite-sign root counts gives the compact type
$$
 (-1,-1,-1,-21,-21,-22\ ;\ 1,1,1,1,-23).
$$
No vacuum shifts in $[-2,2]$ can accommodate the three deep negative entries on one side and one on the other with lower signature $(2,2)$ or a definite space. This is the local obstruction used in §3.

To reproduce the weight and size tests, index the two signs by 0 and 1.

~~~python
blocks = [(3,4),(2,0),(1,1)]
lam = [-2,-18,-18]
def bottom(t):
    w = []
    for j, b in enumerate(blocks):
        shift = sum(a[1-t] for a in blocks[j+1:]) - sum(a[1-t] for a in blocks[:j])
        w += [lam[j] + shift] * b[t]
    return w
assert bottom(0) == [-1]*3 + [-21,-21,-22]
assert bottom(1) == [1]*4 + [-23]
assert all(sum(x < h for x in bottom(t)) >= [3,1][t] for t in (0,1)
           for h in range(-2,3))
assert 8**2 % 19 == 7 and (19+1)%5 == 0
assert all(pow(-1,(p-1)//2,p)==p-1 for p in (7,19))
assert [(x,y,z) for x in (1,-1) for y in (1,-1) for z in (1,-1)
        if x*y*z==1 and x==1] == [(1,1,1),(1,-1,-1)]
~~~

The proof needs a real place, the one-generator global upper sign, and bounded trivial-Deligne finite support for the multiplicity-free packet count. It gives no general nongeneric inner-form classification or rule for arbitrary Arthur parameters.
