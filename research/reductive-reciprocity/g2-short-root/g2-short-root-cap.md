# A short-root CAP family for split $G_2$ with geometric realizations

**Part I**

**Theorem.** There are fourteen pairwise inequivalent nongeneric cuspidal representations of split $G_2(\mathbf A_{\mathbf Q})$, each of cuspidal and discrete multiplicity one, with the following properties. They occur in seven pairs. For every prime $\ell$, each pair admits a common continuous geometric $G_2(\mathbf Q_\ell)$-valued realization of its ordinary unenhanced local parameters at every finite prime, including $\ell$. Global semisimplicity is impossible for these systems. For one pair, at $\ell=17$, an open two-parameter family of globally inequivalent realizations has conjugate restrictions to every actual decomposition group.

The two real components in a pair have different ordinary Weil parameters. We specify the graded Hodge comparison separately. The proof uses the short-root lifting theorem of Gan–Gurevich and the ordinary local correspondence of Gan–Savin. No general global Arthur classification for $G_2$ is assumed.

## 1. Short-root packets and multiplicities

Write $S_d$ for the $d$-dimensional irreducible of $\mathrm{SL}_2$, with superscripts $D,A$ for Deligne and Arthur factors. Use $\nu=|\cdot|$, normalized induction and unitary automorphic parameters. For the commuting root subgroups of the dual group
$$
 (\mathrm{SL}_{2,s}\times\mathrm{SL}_{2,l})/\Delta\mu_2
 \simeq\mathrm{SO}_4\subset G_2,\qquad
 r_7=\operatorname{Sym}^2\mathbf2_s\oplus(\mathbf2_s\otimes\mathbf2_l).
$$
See [Gan–Savin §2.6](https://arxiv.org/pdf/2102.00372#page=8) and [Takanashi §3.2](https://arxiv.org/pdf/2611.06742v2#page=13), removing the extra trivial line in degree eight. For a cuspidal $\tau$ on $\mathrm{PGL}_2$ with parameter $U_v$, place $U_v$ on the long factor and the Arthur group on the short factor. The standard Arthur parameter is $S_3^A\oplus(U_v\otimes S_2^A)$. Its evaluation is
$$
 1\oplus\nu\oplus\nu^{-1}\oplus U_v\nu^{1/2}\oplus U_v\nu^{-1/2}. \tag{1}
$$

We use [Gan–Gurevich, AJM 128 (2006), 1105–1185](https://doi.org/10.1353/ajm.2006.0040), abbreviated GG, with [full text](https://citeseerx.ist.psu.edu/document?doi=3b3a789aea03e68bdb187bdece5dd4f93dea6272&repid=rep1&type=pdf). Their §§9–11 construct local signed objects, which can be reducible. Only discrete-series input places allow the negative sign. By §12.2, Theorem 13.1(ii), §14.1 and Corollary 14.2 the full tensors with
$$
 \prod_v\epsilon_v=\epsilon(1/2,\tau) \tag{2}
$$
embed in the discrete spectrum. [Theorem 16.3, its proof and Remark 16.4](https://citeseerx.ist.psu.edu/document?doi=3b3a789aea03e68bdb187bdece5dd4f93dea6272&repid=rep1&type=pdf#page=79) give cuspidal exhaustion in this near-equivalence class. Every contributing irreducible has cuspidal and discrete multiplicity one except possibly the distinguished all-$++$ tensor when $L(1/2,\tau)\ne0$. That tensor then has one residual copy and zero or one cuspidal copy according to this theorem. We retain this qualification.

## 2. Ordinary finite parameters

GG §§5.2–4 and 7.1 use the Heisenberg $P_2$ with short derived Levi root and the three-step $P_1$ with long derived Levi root. Duality exchanges root lengths. At untwisted Steinberg places GG §11.4 gives
$$
 \pi^+=J_{P_2}(\mathrm{St},1/2)\oplus\pi_\epsilon,\qquad
 \pi^-=J_{P_1}(\mathrm{St},1/2).
$$
Write $S_i=S_i^D$ and $B=S_2\nu^{1/2}\oplus S_2\nu^{-1/2}$.

| Constituent | GG sign | Ordinary standard parameter | Jordan partition |
|---|---|---|---|
| $J_{P_2}(\mathrm{St},1/2)$ | $+$ | $1\oplus\nu\oplus\nu^{-1}\oplus B$ | $(2,2,1,1,1)$ |
| $\pi_\epsilon$ | $+$ | $1\oplus2S_3$ | $(3,3,1)$ |
| $J_{P_1}(\mathrm{St},1/2)$ | $-$ | $S_3\oplus B$ | $(3,2,2)$ |

The quotient rows follow by putting the Deligne group on the long and short factors respectively, using [Gan–Savin, Main Theorem (iii)](https://arxiv.org/pdf/2209.07346#page=2). All three have infinitesimal characters $\nu^{\oplus2}\oplus1^{\oplus3}\oplus(\nu^{-1})^{\oplus2}$.

For the middle row, GG Proposition 7.10(i) and Theorem 9.1 single out the supercuspidal in the split $D_4$ minimal restriction of Huang–Magaard–Savin. [Cunningham–Fiori–Zhang, Theorem 2.5, Remark 2.6 and Table 2.8.1, HMS column](https://arxiv.org/pdf/2005.02438#page=17) identify it as $\pi_3^\epsilon$, compactly induced from the cuspidal unipotent $G_2[1]$. This is $\pi_{\rm sc}[1]$ of [Gan–Savin §3.4(2)](https://arxiv.org/pdf/2102.00372#page=13). Crucially the [proof of their Theorem 8.5](https://arxiv.org/pdf/2102.00372#page=28) proves
$$
 \theta(\mathrm{St}_{\mathrm{PGL}_3}^-)=\pi_{\rm sc}[1]
$$
and gives nongenericity. Their [LLC construction §3.2](https://arxiv.org/pdf/2209.07346#page=11) now gives the principal Deligne group of $\mathrm{SL}_3\subset G_2$ with trivial Weil factor. The seven restricts to $1+\mathbf3+\mathbf3^\vee$, yielding the table.

The ordinary sign enhancement for the subregular component group $S_3$ occurs within the positive GG label. Its ordinary parameter also belongs to $\pi_{\rm gen}[1]$ and $\pi_{\rm deg}[1]$. Identification of the supercuspidal uses the actual lift. We need no general comparison with newer Arthur packet constructions.

At good primes including $2,3$, the tempered unramified input with roots $\mu,\mu^{-1}$ gives the irreducible spherical induction from $\mu^{-1}\circ\det$ on $P_1$ by GG Theorem 9.1(a) and §§11.2–3. Its Satake parameter gives (1) with zero monodromy. It is nongeneric by heredity since the inducing character of $\mathrm{GL}_2$ has no Whittaker model.

## 3. The elliptic example

Let $b=77$ and
$$
 E:\quad y^2+(1-b)xy-by=x^3-bx^2,\qquad T=\{7,11,5081\}.
$$
The Weierstrass formulas give
$$
 c_4=29758576,\quad c_6=-162337189400,\quad
 \Delta=b^5(b^2-11b-1)=13753170301717.
$$
Trial division through $71$ proves $5081$ prime. The $c_4$ residues at $T$ are $1,1,4240$ and the roots of $-c_6$ are respectively $\pm1,\pm1,\pm2358$. Hence the model is minimal there with split multiplicative types $I_5,I_5,I_1$, and good elsewhere. Its conductor is $M=391237$. By [Wiles's semistable modularity theorem](https://annals.math.princeton.edu/1995/141-3/p01) we obtain a weight-two $\tau$ of trivial central character, untwisted Steinberg at $T$. The local root numbers are negative there and at infinity, so the global sign is positive. See [Dokchitser–Dokchitser](https://arxiv.org/pdf/0906.1815#page=5).

**Central value.** Splitting the Mellin integral at the Fricke fixed point gives
$$
 L(E,1)/2=\sum_{n\ge1}a_n q^n/n,\qquad q=\exp(-2\pi/\sqrt M).
$$
Use $625.48<\sqrt M<625.50$, $3.14159<\pi<3.14160$ and the cubic and quadratic Taylor bounds for the exponential. Then $0.99<q<0.990006$. Hasse and the Euler recurrences give $|a_n|/n\le d(n)/\sqrt n\le2$.

For a reproducible integer certificate count affine solutions plus infinity modulo each prime $p\le1000$, taking $a_p=p+1-\#E(\mathbf F_p)$ also on the singular cubics. Extend multiplicatively with $a_{p^j}=a_pa_{p^{j-1}}-\mathbf1_{p\nmid M}p\,a_{p^{j-2}}$. Start $u_0=10^9$ and set $u_i=\lfloor99u_{i-1}/100\rfloor$. The first ten coefficients are $1,-2,-1,2,-4,2,1,0,-2,8$, and
$$
 u_{1000}=43123,\qquad \sum_{i=1}^{1000}\lfloor a_i u_i/i\rfloor=289413985.
$$
The cumulative rounding bound is $1000(2\cdot100+1)/10^9<0.00021$. At $q_0=0.99$ the tail is bounded by $200q_0^{1001}<0.00855$. The change from $q_0$ to $q$ in the full sum is bounded by $2(q-q_0)/((1-q)(1-q_0))<0.121$. Thus $L(E,1)>0.31930797$ and the GG exception applies.

**Count.** At the four discrete places each positive object has two constituents and the negative one has one, by §2 and §4. Of sixteen sign patterns, eight satisfy (2). They yield
$$
 2^4+\binom42 2^2+1=41
$$
distinct irreducible tensors. Forty have exact cuspidal and discrete multiplicity one. The distinguished exception has discrete multiplicity one or two.

For any nonempty $S\subseteq T$, take $\pi_\epsilon$ at $S$, the positive quotient at $T-S$, the spherical choice elsewhere finite and either positive real constituent. This gives $2(2^3-1)=14$ inequivalent nongeneric cusps of exact multiplicity one by §1. The finite supercuspidal factor independently excludes residual occurrence.

## 4. Real parameters

Put $D_j=\operatorname{Ind}_{\mathbf C^\times}^{W_{\mathbf R}}(z/|z|)^j$. The input has parameter $D_1$. GG §§10.2–3, Proposition 10.9 and Theorem 10.10(c) at Waldspurger index $3/2$ give the following rows. Write $B_\infty=D_1\nu^{1/2}\oplus D_1\nu^{-1/2}$.

| GG sign and constituent | Ordinary standard real parameter |
|---|---|
| $+$, $J_{P_2}(\mathrm{St},1/2)$ | $1\oplus\nu\oplus\nu^{-1}\oplus B_\infty$ |
| $+$, tempered $\pi_\epsilon$ | $1\oplus2\operatorname{sgn}\oplus2D_2$ |
| $-$, $J_{P_1}(\mathrm{St},1/2)$ | $\operatorname{sgn}\oplus D_2\oplus B_\infty$ |

For the quotient rows use §1 and $\operatorname{Sym}^2D_1=\operatorname{sgn}\oplus D_2$. For the tempered row use GG Proposition 10.9(iii) and the special unipotent calculation in the proof of Theorem 10.10. Proposition 10.7 alone excludes the relevant index $-2$. The common infinitesimal character from the positive quotient is $(\alpha+3\alpha+2\beta)/2=2\alpha+\beta$ in original roots. The seven dual weights give $1^2,0^3,(-1)^2$. Boundedness forces two $D_2$'s and three lines trivial on $\mathbf C^\times$. The image of $j$ has square one and inverts a nontrivial circle. Every nonidentity involution has trace $-1$ by the torus weights $0,\pm x,\pm y,\pm(x+y)$. Each $D_2$ has trace zero there. Exactly two of the lines are sign characters.

## 5. Geometric realizations and the obstruction to semisimplicity

Use the covariant Tate module $V=V_\ell E$, geometric Frobenius and $\mathrm{HT}(\varepsilon_\ell)=-1$. Write $\varepsilon=\varepsilon_\ell$. Then $\det V=\varepsilon$ and
$$
 \mathrm{WD}_p(V)^{F\text{-ss}}=\nu_p^{1/2}U_p
$$
up to isomorphism after coefficient comparison. This follows from the good Frobenius polynomial and from split Tate uniformization at bad primes, using crystalline and semistable comparison above $\ell$. See [Saito, Theorems 0 and 1](https://arxiv.org/pdf/math/0612077#page=11) with the cohomological convention dualized.

Let $K(q)$ be the extension of $1$ by $\varepsilon$ of Kummer class $q$. For $S$ as in §3 take $q=\prod_{p\in S}p$. The pair $(K(q),V)$ defines a homomorphism into the group of pairs of invertible two-by-two matrices of equal determinant. Its quotient by diagonal scalars is split $\mathrm{SO}_4$ by the action $X\mapsto AXB^{-1}$ preserving the determinant on $M_2$. Indeed the kernel consists of diagonal scalars, and over the algebraic closure simultaneous rescaling reduces to the usual $\mathrm{SL}_2^2/\Delta\mu_2$ description. Put the Kummer factor on the short root. The resulting $G_2(\mathbf Q_\ell)$-representation $r_q$ satisfies
$$
 r_7r_q=\operatorname{Ad}^0K(q)\oplus(K(q)\otimes V^\vee). \tag{3}
$$
This construction uses no global half-Tate character.

Away from $\ell$ the rational Kummer space is the valuation line. Above $\ell$ every Kummer extension is semistable, the unit classes are crystalline and $N$ is proportional to valuation by the explicit periods in [Berger §§II.3.3, II.4.3–4](https://arxiv.org/pdf/math/0210184#page=18) and [Brinon–Conrad Lemma 8.3.9](https://math.stanford.edu/~conrad/papers/notes.pdf#page=125). Thus after removing the common local half determinant, the Kummer parameter is $\nu^{1/2}\oplus\nu^{-1/2}$ with $N=0$ off $S$ and $S_2^D$ on $S$. Formula (3) gives (1) off $S$. On $S$ both normalized factors are $S_2^D$, so the result is
$$
 \operatorname{Sym}^2S_2\oplus(S_2\otimes S_2)=2S_3\oplus1 .
$$

The Weil–Deligne functor retains monodromy and commutes with tensors by [Fontaine §§2.3.4, 2.3.7](https://www.numdam.org/item/AST_1994__223__321_0.pdf#page=18). Geometricity means finite ramification and de Rhamness at $\ell$, which follow for the faithful seven and then by tensor generation. For passage to $G_2$-parameters, the semisimple $W_p\times\mathrm{SL}_2$ representations in degree seven are isometric by the decomposition of invariant forms on multiplicity spaces. Adjust an isometry of determinant $-1$ by $-I_7$. Now [Gan–Savin Lemma 2.4(iii)](https://arxiv.org/pdf/2209.07346#page=9) gives injectivity on parameter classes. This proves the all-finite-place assertion, including the coefficient prime.

**Semisimplicity.** Chebotarev density and Brauer–Nesbitt applied to the almost-everywhere polynomials force the standard global semisimplification
$$
 1\oplus\varepsilon\oplus\varepsilon^{-1}\oplus V\oplus V^\vee .
$$
Here $V$ is semisimple by Faltings. At every split multiplicative place this has partition $(2,2,1,1,1)$, hence $N^2=0$. Both other rows in §2 have $N^2\ne0$. A semisimple standard realization is impossible whenever either occurs. This also excludes reductive Zariski closure in characteristic zero.

**Infinity.** The Hodge–Tate weights of (3) are $-1,-1,0,0,0,1,1$. Complex conjugation has eigenvalue multiplicities $3,4$ for $+1,-1$. With the usual Tate normalization the split graded Hodge realization of the elliptic and Tate factors gives the first real row. A real Galois restriction records only an involution. The second real row has the same infinitesimal weights and a different full Weil parameter.

## 6. Failure of reconstruction from actual local restrictions

Set $\ell=17$, $S=T$ and take the global classes
$$
 q_{u,v}=[7]+u[11]+v[5081],\qquad u,v\in1+17\mathbf Z_{17}.
$$
These realizations are pairwise globally inequivalent even over the algebraic closure, yet conjugate over $\mathbf Q_{17}$ on every decomposition group.

Indeed, off $17$ the local Kummer classes relative to $q_{1,1}$ scale at $T$ by $1,u,v$, all squares, and vanish elsewhere. At $17$ use the logarithm on the unit line. For $x=7,11,5081,391237$ respectively,
$$
 x^{16}\bmod289=(52,154,18,222),\qquad
 \log_{17}(x)/17\bmod17=(14,8,16,4).
$$
The second list follows by dividing $1-x^{16}$ by $17$ modulo $17$. The denominator log is nonzero, and the ratio is $1\bmod17$, again a square. A ratio $s^2$ is realized by short-factor conjugation by $\operatorname{diag}(s,s^{-1})$, followed by a unipotent coboundary adjustment. These determinant-one conjugators leave the long factor unchanged. At infinity averaging splits the extensions.

For global inequivalence the nonintegral $j$ excludes CM, so $V$ is absolutely irreducible by the elliptic open image theorem. In (3) the degree-four summand has factors $V,V^\vee$. The adjoint summand is intrinsically the maximal submodule with only Tate constituents. Its upper triangular trace-zero plane is the kernel of the unique quotient onto $\varepsilon^{-1}$ up to scalar. In the basis $E_{12},\operatorname{diag}(1,-1)$ that plane is an extension of $1$ by $\varepsilon$ of class $-2q_{u,v}$. Any isomorphism forces proportional global classes. Applying the three independent valuations and using the first coordinate one gives equality of both parameters. This proves the theorem.

## Scope ledger

| Statement | Scope |
|---|---|
| Short-root occurrence | GG lift for this input, 41 distinct tensors and 40 exact multiplicities |
| Distinguished tensor | One residual copy and a possible additional cusp in the cited theorem |
| Fourteen cusps | Seven finite systems, two real choices each, every coefficient prime |
| Arithmetic comparison | Ordinary unenhanced finite $G_2$-parameters after Frobenius semisimplification with $N$ retained |
| Full real comparison | Graded realization for the distinguished real quotient only |
| Uniqueness | Fails even with actual local restrictions at $\ell=17$ |
| Negative labels | Separate cup-product supplement, independent of this proof |
