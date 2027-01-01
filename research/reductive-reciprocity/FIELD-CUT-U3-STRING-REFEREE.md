# The definite unitary double string and its polarized realizations

## Verdict and conventions

The multiplicity and the projective parameter space in [the packet calculation, §§1–4](https://github.com/jawest/langlands-atg/blob/13bb7ecea86ce2e8f1ca68c26f289fecc8733603/research/reductive-reciprocity/FIELD-CUT-U3-MISSING.md#L17-L100) and [the extension calculation, §§1–3](https://github.com/jawest/langlands-atg/blob/13bb7ecea86ce2e8f1ca68c26f289fecc8733603/research/reductive-reciprocity/FIELD-CUT-U3-KUMMER.md#L7-L66) survive the following checks. The key global reduction is to **singleton one**, which works even for a central character that has no cube root. A local theta sign needs a choice of space in addition to a group. On the arithmetic side the multiplier depends on the normalization. We give an enlargement of the splitting hypothesis and a local injectivity result for the single-prime family.

Let $F=\mathbf Q(\sqrt3)$, $E=F(i)$, $c$ the CM involution, $\omega=\omega_{E/F}$, $D=U(1)$, $G=U(I_3)$, $h=|\cdot|_E$. Use geometric reciprocity, normalized induction and the embeddings $\zeta_{12}\mapsto\zeta_{12}^{1,5}$ fixing $i$. Take unitary idele class characters $\lambda,\beta$ of $E$ restricting to $\omega,1$ on the base, with angular exponents $k_j,2b_j$ at infinity. Put $\xi=\lambda/\beta$, $d_j=k_j-2b_j$ odd. Both characters are conjugate inverse by the norm identity. The ordinary absolute discriminants are $12,144$, so $E/F$ is unramified at finite places. The primes $v_2,v_3$ above 2 and 3 are inert by adjoining respectively a primitive cube root and $i$ modulo the base prime. At nonsplit finite places $-1$ is a unit norm and $G$ is quasi-split. It is compact at both real places.

For $\lambda[2]\oplus\beta[1]$ with brackets denoting Arthur dimensions, there is no compact tensor unless $|d_j|\ge3$ everywhere. Otherwise let $S$ be the finite set of inert supercuspidal choices with all other finite members the designated quotients. Then

$$
m(S)=\frac{1+(-1)^{|S|+3+\#\{j:d_j>0\}+\sum_{v\ \mathrm{inert}}a_v(\xi)}}2 ,
$$

where $a_v$ is the conductor exponent over $E_w$. Every admitted tensor has a polarized geometric realization of its **ordinary finite standard WD data over $E$** at every coefficient prime. The very same construction works for the excluded tensors. It gives neither an automorphic selection of an extension nor a pure semisimple correspondence. No general arithmetic Langlands conjecture enters.

## 1. Which global result is needed?

Rogawski, [*The multiplicity formula for A-packets*](https://mathscinet.ams.org/mathscinet/article?mr=1155235), in *The zeta functions of Picard modular surfaces* (1992), 395–419, §1, Thm. 1.2, is the anisotropic attribution. I could not inspect the original chapter directly. Two distinct checks of its use are available. In particular the [open text of Bellaïche–Chenevier, Appendix A.10, pp. 229–231](https://arxiv.org/pdf/math/0602340#page=229) spells out the compact-place sign, supercuspidal sign and product condition for the normalized packet.

* [Bellaïche–Chenevier, Astérisque 324 (2009), Appendix A.9–10, printed pp. 280–284](https://www.numdam.org/item/AST_2009__324__R1_0.pdf#page=293) set up a CM pair $E/F$ and a unitary group, then explicitly describe the nonconjectural packet $\eta[2]\oplus1$ for an automorphic conjugate-inverse character not descending to $U(1)$. On [pp. 282–284](https://www.numdam.org/item/AST_2009__324__R1_0.pdf#page=295) they give the complete local choices and, assuming compactness at every infinite place, the zero-or-one formula attributed to [101]. The product of signs must equal $W(\eta)$, with minus precisely at infinity and the finite nonsplit $\pi^s$. Their half-weights $\pm1/2$ exclude the compact member. The local exposition uses $\mathbf Q_l$ notation. For the finite extension fields see §2 below. The general conjectural discussion in A.9 is unnecessary.
* [Bakić–Horawa–Li-Huerta–Sweeting, §3.6, Thm. 3.11 and proof, pp. 14–15](https://math.mit.edu/~sdlh/papers/aws.pdf#page=15) explicitly locate the anisotropic formula at [49, Thm. 1.2] and the spectral list at [48, p. 202]. Their projective case checks the specialization $\beta=\lambda^{-2}$ only. For exhaustion beyond a prescribed packet the additional input is Rogawski’s [1990 book](https://doi.org/10.1515/9781400882441), §§12–14, especially p. 202. The multiplicity argument below does not reconstruct that list.

Indeed $\beta(x)=\nu(x/x^c)$ for a unique automorphic character of $D$ by Hilbert 90, locally with unit lifts almost everywhere and globally on rational points. Apply the first result to $\eta=\xi$. Its restriction $\omega$ prevents descent. Tensor by the automorphic character $\nu\circ\det$. This is an isometry between the corresponding isotypic spaces by multiplication of functions. On $\mathrm{diag}(x,t,\bar x^{-1})$ the twisting factor is $\beta(x)\nu(t)$, giving the desired normalized inducing character $\lambda(x)h(x)^{1/2}\nu(t)$. At split places the same operation multiplies each of the three standard lines by $\beta_w$. At infinity it adds $b_j$ to each weight. Thus every choice and sign transports, including the supercuspidal, with no residual central constraint. The scalar character is $z\mapsto\lambda(z)\nu(z)$ on $D$, whose pullback by $x/x^c$ is $\lambda^2\beta$. Equivalently the initial central character $\xi|_D$ was multiplied by $\nu^3$. The initial character can already be nontrivial.

The compact highest weight is the decreasing rearrangement of
$((k_j+1)/2,(k_j-1)/2,b_j)$ minus $(1,0,-1)$ by the Harish-Chandra shift. Repetition before subtraction occurs exactly for $d_j=\pm1$. For $k=-1,b=1$ this gives weight zero. At a split place the singleton is the Langlands quotient for $\lambda_w h_w^{1/2},\beta_w,\lambda_w h_w^{-1/2}$ in that order. Changing the chosen factor conjugates the identification by inverse transpose up to inner automorphism. Two compact minuses cancel. Hence $m=(1+(-1)^{|S|}W(\xi))/2$.

For $\beta[3]$ the determinant character itself has multiplicity one by evaluation at the identity. A split local character forces global derived invariance by strong approximation for simply connected $SU_3$ away from this isotropic place (apply rational left invariance and local right invariance on each translate). The determinant section $\mathrm{diag}(t,1,1)$ then reduces to characters. For recognition in the cited discrete list the good split exponent maxima $1,1/2$ distinguish the two rows from unitary unshifted cuspidal blocks by the strict $<1/2$ bound of [Luo–Rudnick–Sarnak, *On the generalized Ramanujan conjecture for GL(n)*](https://www.ams.org/books/pspum/066.2/). Separated moduli distinguish the individual characters, and the primes above split places have density one in $E$ since inert norms are squares. This last uniqueness argument uses algebraic avatars and Chebotarev. It cannot detect $S$.

## 2. The inert sign with a specified target

Use [Haan, Pacific J. Math. 286 (2017), §2, §3 Remark 3.1 and Thm. 3.2(ii)–(iii), pp. 78–80, especially (3-1)](https://msp.org/pjm/2017/286-1/pjm-v286-n1-p04-p.pdf#page=12), with the Hermitian **source** $V_1$, skew-Hermitian **target** $W_3$, and splittings $\chi,\chi^3$. The local parameter statements use unitary LLC, see also [Chen–Zou, introduction and Thm. 2.5.1](https://arxiv.org/pdf/2008.01771) on local packets and [Gan–Takeda, Thm. 1.2](https://arxiv.org/pdf/1407.1995) for Howe duality including dyadic fields. Put

$$
\delta=i,\quad W_3=iI_3,\quad \chi=\lambda_w,\quad
\phi=\beta_w\lambda_w^2,\quad
r_v=\epsilon(1/2,\xi_w^{-1},\psi_v(\mathrm{Tr}_{E_w/F_v}(i\,\cdot))).
$$

Here $\phi$ is the base change of the source character, as required also by the scalar calculation. In the signed discriminant convention $\epsilon_3=\omega_v(\delta^{-3}(-1)^3\det W_3)=\omega_v(-1)=+1$ at finite inert places. Write $\epsilon_1=\omega_v(\det V_1)$. Substitution gives $\phi\chi^{-2}=\beta_w$ and $\phi\chi^{-3}=\xi_w^{-1}$. The rule is

| condition | member | ordinary standard parameter over $E_w$ |
|---|---|---|
| $\epsilon_1\epsilon_3=r_v$ | $\pi^n$, quotient | $\lambda_w h_w^{1/2}\oplus\beta_w\oplus\lambda_w h_w^{-1/2}$ |
| $\epsilon_1\epsilon_3=-r_v$ | $\pi^s$, supercuspidal | $\beta_w\oplus(\lambda_w\boxtimes S_{2,D})$ |

$S_{2,D}$ denotes the Deligne factor. The latter tempered packet also contains the square-integrable principal-series constituent $\pi^2$ (Bellaïche–Chenevier p. 283). Substituting it for $\pi^s$ would give the same standard WD but the wrong Arthur member. The principal series with the positive exponent has $\pi^n$ as quotient. A subrepresentation description of $\pi^n$ uses the opposite ordering. No supercuspidal is a subquotient of either proper induction.

The group alone cannot specify $\epsilon_3$ since scaling by a nonnorm changes that sign while preserving the group. Changing $\delta$ to $a\delta$ at fixed space multiplies both $\epsilon_3$ and $r_v$ by $\omega_v(a)$. Changing the additive character alone must be tracked separately. A factor $2$ from a base half-trace is harmless here since $\omega_v(2)=1$ at every finite place. At the two small primes with unramified input the supercuspidal requires respectively $\epsilon_1=-1,+1$ in the displayed convention.

## 3. A second derivation of the parity condition

Take $\psi_v$ from the rational character with positive exponential at infinity by base trace. At a complex place with the $i$ twist an angular exponent $m$ has local constant $i^{|m|+m}$ by the complex Tate formula and change of additive character. For odd $m$ this is $-\mathrm{sgn}(m)$. In particular the inverse in Haan matters at each real place.

Here is a check using only rank-one dichotomy at infinity. Use [Gan, AWS notes, Thm. 2.6 and discussion following it, p. 18](https://swc-math.github.io/aws/2022/2022GanNotes.pdf#page=18). Decompose $iI_3$ into three $i$ lines. Restriction of the oscillator representation to the product of the three target circles and the diagonal source circle is the tensor product of three rank-one oscillators. Indeed the symplectic space is an orthogonal sum, the Schrödinger models tensor, and the splittings on the source multiply to $\chi^3$ (on each target circle use $\chi$). Equivalently the source acts through the scalar target with matching splitting, as in Haan Remark 3.1. The rank-one matching splittings identify the source and target characters.

Write $p_a$ for the three even angular exponents after rank-one base change. Their sum must be $2b+2k$ for the prescribed source. Each target line has sign $+1$. Thus each $m_a=p_a-k$ is odd with $-\mathrm{sgn}(m_a)=\epsilon_1$. Since $\sum m_a=-d$, this is possible exactly for $|d|\ge3$ and $\epsilon_1=\mathrm{sgn}(d)$. Conversely take absolute values $1,1,|d|-2$. The weights $p_a/2$ range over a translate of the compositions of $(|d|-3)/2$ into three parts, with common direction $-\mathrm{sgn}(d)$ and multiplicity one. The dominant extreme is exactly the shifted sorted weight in §1. For instance when $d>0$ it is $((k-1)/2,(k-1)/2,b+1)$. The full target sign is $-1$ and $r_v=\mathrm{sgn}(d)$, giving $\epsilon_1\epsilon_3/r_v=-1$ as required.

At split pairs opposite additive characters and inverse multiplicative characters give product one by Fourier inversion. There is one line class there. At all other places the desired packet sign is now $\epsilon_1\epsilon_3/r_v$. The signs of a Hermitian line come from a single global scalar exactly when their product is one, by the quadratic norm residue exact sequence (equivalently the relative Brauer group and global reciprocity). The target already exists globally. Thus coherence gives exactly $\prod_v \mathrm{sign}(\pi_v)=W(\xi^{-1})=W(\xi)$, the last equality by CM conjugation with a global additive character. This proves the parity condition independently as a **line coherence** criterion. Compare the anisotropic nonvanishing argument for coherent lifts in [Bakić et al., Prop. 3.4, pp. 10–11](https://math.mit.edu/~sdlh/papers/aws.pdf#page=11). Coherence by itself supplies no multiplicity upper bound or exhaustion. The spectral equality here uses the published account in §1.

### Finite calculation

At an inert $K/k=E_w/F_v$ let $q$ denote the base residue size, $\pi$ a base uniformizer, $D_v$ the absolute base different exponent. Write $\xi_w=u\alpha$ with $u$ unramified, $u(\pi)=-1$, so $\alpha|_{k^\times}=1$. Tate’s unramified twist rule (*Number theoretic background*, Proc. Symp. Pure Math. 33 II, §3) gives $(-1)^{a_v+D_v}$ since the relative different is trivial and $i$ is a unit. For $\alpha$ scale the base additive character to conductor zero. The conductor-zero case is trivial. For conductor $n>0$, sum over units modulo $\pi^n$ and group by base unit orbits. With $T(x)=\mathrm{Tr}_{K/k}(ix)$ the orbit sum before multiplicative weighting is

$$
q^n 1_{\pi^n\mid T(x)}-q^{n-1}1_{\pi^{n-1}\mid T(x)}.
$$

This follows by subtracting the sum over nonunits from the full additive sum. Perfect trace duality makes $T$ onto and its kernel at every positive level exactly the base scalars by counting. The first term sees the identity orbit. The second sees the reduction kernel in the unit quotient (the whole quotient at level one), where $\alpha^{-1}$ sums to zero by primitivity. Normalization by $q^{-n}$ gives one. The same proof works for $\xi^{-1}$. Finally $(2\sqrt3)$ has exponents $2,1$ at $v_2,v_3$, hence the constant 3. Dropping the different reverses every verdict. Reversing both infinite additive signs leaves the product unchanged.

### A noncube and two sign reversals

Both class numbers are one by Minkowski bounds $18/\pi^2$ for $E$ and $\sqrt{12}/2$ for $F$. The units of $E$ are generated by $\zeta=\zeta_{12}$ and $u_0=1+\zeta$ since $N u_0=2+\sqrt3$ generates the totally positive units and the norm kernel consists of $\mu_{12}$. For $A=k_1+5k_5$ the infinity values on these generators are $\exp(2\pi i A/12)$ and $\exp(2\pi i A/24)$. The quotient of residue units by base units at $v_2,v_3$ has order $3,4$ respectively, generated by $u_0$ since $u_0/u_0^c=\zeta$ reduces to those orders. Giving $u_0$ the inverse infinity value there, when allowed by that order, also cancels $\zeta$ since its quotient class is $u_0^2$. Extend to finite ideles by dividing by a generator of the ideal and inserting the inverse infinity value of that generator. The unit checks ensure independence. The restriction is $\omega$ by its signs, trivial finite unit restriction and base class number one.

With $\beta=1$ the four pairs $(23,5),(25,-5),(7,5),(17,5)$ give finite unit orders $1,1,3,4$ and root numbers $-,+,+,+$. Adding $24m$ to the first coordinate for $m\ge0$ preserves these results. In the third row $\lambda|_D$ is nontrivial on the local cube roots of unity at 2 by reduction, impossible for a cube of any character. This falsifies a proposed reduction by killing the center. Changing only $\beta$ to $\lambda^{-2}$ kills the cubic conductor in $\xi=\lambda^3$, reversing the global sign there. A simultaneous determinant twist cannot do that. In the first row switching only $v_2$ from quotient to supercuspidal changes multiplicity zero to one even though the standard semisimple lines remain fixed.

## 4. Polarization, orientation and the actual multiplier

Use the algebraic avatars $x,y,e$ of $X=\lambda h^{1/2},Y=\beta,h$, respectively. Thus $e$ is cyclotomic, $e(\mathrm{Frob}_{\rm geom})=q_w^{-1}$ away from $\ell$, and $xx^c=e,\ yy^c=1$. At infinity $X=z^{(k+1)/2}\bar z^{(1-k)/2}$, $Y=z^b\bar z^{-b}$. This avoids a Galois square root. See [Johansson, Thm. 9](https://arxiv.org/pdf/1307.6478#page=7) for the rank-one passage. Work over finite extensions inside $\overline{\mathbf Q}_\ell$ and fix a complex conjugation $c\in\Gamma_F$ of square one. Put $t=xe^{-1}$. The three distinct simple factors are $x,y,t$.

**Splitting observation.** Suppose a symmetric nondegenerate pairing $R\otimes R^c\to1$ exists. It suffices that $y$ be a subobject or quotient to deduce an orthogonal summand $y$. Indeed a subline $y$ induces a surjection $R\to(y^c)^\vee=y$. Its restriction to that line cannot vanish, since the other factors contain no $y$. A quotient gives a subline by duality. This extends the direct-summand hypothesis. We still require the remaining block to have subline $x$ and quotient $t$ for the classification below. No classification of arbitrary three-step filtrations is implicit.

Write $R=y\oplus tV$ with $V$ an extension of $1$ by $e$. Its class is in $H^1(E,\overline{\mathbf Q}_\ell(1))$. The opposite order uses $e^{-1}$. In a WD representation $r(w)Nr(w)^{-1}=|w|N$, so the arrow from $t$ to $x$ has the required ratio, and the reversed extension cannot carry such a nonzero arrow. This uses exactness on potentially semistable objects at $\ell$ as well. If $S$ is empty the vanishing test alone does not impose an order.

For a nonsplit block the subline is intrinsic. Unmarked isomorphisms act on the class by the ratio of endpoint scalars, giving precisely projective equivalence. The commutant of the block consists of scalars since the two endpoint scalars of an endomorphism must agree and $\mathrm{Hom}(1,e)=0$. A conjugate pairing requires $V^c\simeq V^\vee e\simeq V$ since $tt^c=e^{-1}$. Thus the class line must be stable under $(c\cdot k)(g)=-k(cgc^{-1})$ in a cyclotomic basis. Average a representative into its eigenspace, also over $\mathbf Q_2$. Put

$$
V(g)=\begin{pmatrix}e(g)&k(g)\\0&1\end{pmatrix},\quad
J=\begin{pmatrix}0&1\\-1&0\end{pmatrix},\quad C=\mathrm{diag}(-1,1).
$$

For the positive eigenspace $V(cgc^{-1})=CV(g)C^{-1}$, so $JC^{-1}$ is symmetric and invariant on $tV$ paired with its conjugate by $V^tJV=eJ$. For the negative eigenspace $V(cgc^{-1})=V(g)$, giving the alternating $J$ only, by the commutant calculation. Cross terms with $y$ vanish by composition factors. The split case permits the first matrix. For a concrete negative control use the Kummer class of $(2+i)/(2-i)$ in $E$, inverted by $c$ and nonzero by valuations over 5. It fails the symmetric test even though its block has the same determinant. Its support is split, outside the prescribed inert family.

For the full symmetric matrix $A$ we have $R(g)^t A R(cgc^{-1})=A$. With pinned action $u\mapsto\Phi u^{-t}\Phi^{-1}$, $\Phi^t=\Phi$, the image $(A^{-1}\Phi^{-1},c)$ squares to one and acts on $R(g)$ by the required conjugation. Conversely if the first coordinate is $B$, the square condition makes $B\Phi$ symmetric and $A=(B\Phi)^{-1}$ works. For another real conjugation $gc$ the matrix is $A R(g)^{-1}$, again symmetric by $(gc)^2=1$. The determinant on $\Gamma_E$ is $x^2ye^{-1}$, the avatar of $\lambda^2\beta$.

To specify the multiplier explicitly use $\mathcal G_3=(GL_3\times GL_1)\rtimes\langle j\rangle$, with $j(u,a)j^{-1}=(au^{-t},a)$ and $\nu(j)=-1,\ \nu(u,a)=a$. Send $g\in\Gamma_E$ to $(R(g),1)$ and $c$ to $(A^{-1},1)j$. Thus $\nu=\omega$ viewed Galois-theoretically, trivial over $E$ and odd at both real places. Twisting the standard representation by $e^s$ changes the multiplier to $\omega e^{2s}$ by multiplying the two coordinates by $e^s,e^{2s}$ on the entire group. In particular the normalization with standard twist $e^{-1}$ has multiplier $\omega e^{-2}$. A change in multiplier convention for $j$ must be stated. None of these signs follows from the dimensions of the blocks.

The compact ordinary parameter restricted to $\mathbf C^\times$ has angular exponents $k+1,k-1,2b$, all with radial exponent zero. The evaluated Arthur lines have angular exponents $k,k,2b$ and radial exponents $1,-1,0$ in the same ordering. The algebraic monomials recover the shifted infinitesimal character via their holomorphic exponents. They do not literally give the compact tempered parameter. Reversing the chosen embedding conjugates the holomorphic and antiholomorphic labels. Changing Frobenius convention requires changing the norm dictionary throughout.

## 5. Exact arithmetic fibre and a stronger local test

The positive eigenspace equals restriction from $H^1(F,\overline{\mathbf Q}_\ell(1))$ by inflation–restriction, since averaging over the order-two group is exact in characteristic zero. Finite-level Kummer theory followed by inverse limit identifies the integral calculation with the $\ell$-adic completion of $F^\times$ (the finite roots-of-unity systems satisfy Mittag-Leffler). Invert $\ell$ and extend coefficients. Continuous cocycles over a finite coefficient extension have bounded image by compactness, so this passage covers all the stated classes.

Away from $\ell$ units have zero rational Kummer image and a uniformizer gives nonzero tame monodromy. At $\ell$ all local Kummer extensions here are semistable and crystalline precisely on the unit subspace, by [Brinon–Conrad, Lemma 8.3.9](https://math.uchicago.edu/~drinfeld/p-adic_periods/Brinon%2BBrian_Conrad.pdf#page=125) and [Berger, §II.4.4](https://arxiv.org/pdf/math/0210184#page=18). Equivalently use the crystalline unit subspace and the Tate curve of a uniformizer spanning the valuation quotient. Restriction multiplies valuations by the ramification index. The rank-one geometric twist is potentially crystalline and leaves the rank of $N$ unchanged. The Frobenius-semisimplified Weil characters are the prescribed ones by exactness, and any nonzero arrow between the fixed two lines is unique up to scaling. This supplies the ordinary comparisons in §2 even at a detecting coefficient prime. Geometricity follows from these local statements and finite ramification.

To impose zero valuations outside $S$, quotient $F^\times$ by the $S$-units. Its image in the free divisor group away from $S$ has finite index and is free, so the sequence splits abstractly. On completion the inclusion of that image becomes an isomorphism after inverting $\ell$ by multiplication back by a class group exponent. The completed divisor group injects into the product of completed coordinates, as seen modulo every $\ell^n$. This avoids commuting infinite direct sums with completion. It follows that, with $L_S=\mathcal O_{F,S}^\times\otimes_{\mathbf Z}\overline{\mathbf Q}_\ell$, the nonsplit isomorphism classes are precisely

$$
\mathbf P(L_S)\ \setminus\ \bigcup_{v\in S}\mathbf P(\ker\mathrm{ord}_v).
$$

This counts representations without endpoint markings. Add one split point exactly for empty $S$. Dirichlet gives $\dim L_S=1+|S|$, and the valuation coordinates are jointly onto after tensoring by principality of class group powers. For nonempty $S$ the open is noncanonically $\mathbf A^1\times\mathbf G_m^{|S|-1}$ by setting the first valuation equal to one. For empty $S$ there is a single nonsplit point as well as the split one. A product of generators of the primes in nonempty $S$ gives a single base element working at **all** $\ell$. Arbitrary projective points need not arise from one element of $F^\times$.

**Local separation for one switch.** Suppose $S=\{v\}$ and $\ell$ lies below $v$. Write the normalized class as $[\pi_v]+z[2+\sqrt3]$ with $\pi_v$ a global prime generator. Restriction to $E_w$ preserves its nonzero fixed valuation. The unit maps nontrivially into the rational local completion, since a sufficiently high power belongs to a principal unit subgroup where the logarithm is injective and this unit has infinite order. Hence proportional restricted classes have equal valuation scalar one and then equal $z$. Local unmarked isomorphism gives proportionality by the same extension argument (one may cancel the fixed $y$ by Krull–Schmidt). Thus even the unmarked **full local representation at this one place** separates the entire affine line, while WD and labelled weights are constant. For $v_2$ use $\pi_v=1+\sqrt3$ of norm $-2$. An irrational $\ell$-adic $z$ cannot be the ratio of the two integer coordinates of a single global $S$-unit.

For $(23,5),\beta=1$, this affine line realizes an admitted tensor at $v_2$. For empty $S$ the global unit and the split representation both pass the polarization and local tests but the tensor has multiplicity zero. This isolates the exact failure of a purely Galois occurrence test based on these data.

## 6. Reproducible controls

The following Python 3 check enumerates trace conditions without using a character table. In $\mathcal O_E=\mathcal O_F[\theta]$ locally take $\theta=\zeta_3$ at 2 and $\theta=i$ at 3. Then $T(a+b\theta)=-\sqrt3 b,-2b$ respectively since $1+2\zeta_3=i\sqrt3$. The two counts after division by the base unit order must be one and the reduction kernel size. The matrix check distinguishes the two conjugations. These finite tests supplement the proofs.

~~~python
from itertools import product
from math import gcd

def mul(x,y):
    a,b=x
    c,d=y
    return a*c+3*b*d,a*d+b*c

for q,pi,trace in [(2,(1,1),(0,-1)),(3,(0,1),(-2,0))]:
    def divs(x,n):
        for _ in range(n):
            a,b=pi
            D=a*a-3*b*b
            u,v=mul(x,(a,-b))
            if u%D or v%D:
                return False
            x=u//D,v//D
        return True
    R=[(0,0)]
    for n in range(1,5):
        R=[(a+j,b) for x in R for a,b in [mul(pi,x)] for j in range(q)]
        U=[(a,b) for a,b in product(R,repeat=2)
           if not (divs(a,1) and divs(b,1))]
        h=q**n-q**(n-1)
        assert len(U)==q**(2*n)-q**(2*n-2)
        assert [sum(divs(mul(trace,b),m) for a,b in U)
                for m in (n,n-1)]==[h,h*(q+1 if n==1 else q)]

for k,l,order,W in [(23,5,1,-1),(25,-5,1,1),(7,5,3,1),(17,5,4,1)]:
    assert 24//gcd(24,k+5*l)==order
    assert (-1)**(3+(k>0)+(l>0)+(order>1))==W
    assert (-1)**(3+(k>0)+(l>0)+(order//gcd(order,3)>1))==(-W if order==3 else W)

def mm(A,B):
    return [[sum(u*v for u,v in zip(row,col)) for col in zip(*B)] for row in A]
for a,b,s in product([2,3,5],[-2,1,4],[1,-1]):
    P=[[0,1],[s,0]]
    assert mm(mm([[a,0],[b,1]],P),[[a,-s*b],[0,1]])==[[0,a],[s*a,0]]
print("trace, conductor, parity and pairing checks passed")
~~~

The global formula uses a published transcription of Rogawski. The coherence derivation, explicit conductors and polarized extension arguments have separate dependencies. In particular no passage from a nonzero monodromy arrow to a distinguished enhanced local member, or from a geometric realization to a spectral multiplicity, is assumed.

