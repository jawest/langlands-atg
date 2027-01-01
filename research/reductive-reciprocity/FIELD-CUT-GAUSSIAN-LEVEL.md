# Gaussian levels for the two nongeneric rows of definite SU(3)

## Actual tensors, fixed dimensions and a common level for the switches at 2 and 3

**Conditional calculation for independent review.** Take $E=\mathbf Q(i)$, $G=U(-I_3)$, $H=SU(-I_3)$ over $\mathbf Q$, and the **trivial compact type** throughout. At finite primes use the stabilizer of $\mathbf Z_p[i]^3$ and its matrix congruence kernel modulo the rational integer $M$. Write $K_H(M),K_G(M)$ for the products. In particular at 2 level 4 means modulo $(1+i)^4$. No smooth reduction assumption about the dyadic integral model is made. The count is cumulative at the stated level.

On the spectral inputs in §1, the complete contribution from character doubles with singleton and from triples in [SU3-ALL-SHAPES §§3,5–6](https://github.com/jawest/langlands-atg/blob/6bae10be1b1c3e95b613ed4f93a578cf35876c52/research/reductive-reciprocity/FIELD-CUT-SU3-ALL-SHAPES.md) is as follows. Counts refer to inequivalent adelic tensors. Dimensions are sums of dimensions of their finite fixed spaces, with automorphic multiplicity one. No generic contribution is included.

| $M$ | $H$ doubles | $H$ double dimension | $H$ triples | $G$ doubles | $G$ double dimension | $G$ triples |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 0 | 0 | 1 | 0 | 0 | 1 |
| 2 | 0 | 0 | 1 | 0 | 0 | 1 |
| 3 | 0 | 0 | 1 | 0 | 0 | 1 |
| 4 | 4 | 10 | 1 | 4 | 10 | 1 |
| 8 | 6 | 66 | 1 | 12 | 132 | 2 |
| 12 | 16 | 228 | 1 | 64 | 912 | 4 |

In fact $4\nmid M$ excludes every double. Each triple upstairs is one-dimensional, and all triples restrict to the same constants. For the support $\xi=\tau^3$ of [the assembly example](https://github.com/jawest/langlands-atg/blob/6bae10be1b1c3e95b613ed4f93a578cf35876c52/research/reductive-reciprocity/FIELD-CUT-SU3-ASSEMBLY-REFEREE.md#5-double-row-and-an-actual-dyadic-switch), the two special-unitary tensors switched at $\{2\}$ and $\{3\}$ have dimensions **1 and 18** respectively at level 12. This is the least common rational principal level. There is a unitary lift at that same level for each. Specifying a particular determinant twist can change unitary visibility.

### 1. Spectral scope and a parametrization for counting

Use $T=E^1$, $q(x)=x/\bar x$, and $\tau$ of infinity $z/|z|$, finite unit character $i\mapsto-i$ modulo $\pi^3$ at 2 for $\pi=1+i$, unramified elsewhere. The Gaussian units give all four unit classes modulo $\pi^3$, so principality gives this character uniquely. Its base restriction is $\omega_{E/\mathbf Q}$.

Here are the global inputs used, separately from the local fixed-vector proof.

* Use the line-lift description with actual images and exhaustion for cofinite support $\lambda[2]+\beta$ in [U3-WU-REFEREE §§2–5](https://github.com/jawest/langlands-atg/blob/6bae10be1b1c3e95b613ed4f93a578cf35876c52/research/reductive-reciprocity/FIELD-CUT-U3-WU-REFEREE.md). Its inputs include the corrected [Wu Theorem 2.3](https://arxiv.org/pdf/2104.11954v2#page=9), the actual Siegel residue [Jiang–Wu (4.2)](https://arxiv.org/pdf/1409.0767#page=22) for the copy argument, and [Ichino §8.2](https://arxiv.org/pdf/2008.06174v2#page=36) for convergent nonvanishing. In particular coherent lines satisfying the real condition have nonzero forward image. A pole for an abstract representation by itself would not prove multiplicity one.
* For passage to the full special-unitary spectrum use the restriction, exhaustion and rigidity inputs of [SU3-ALL-SHAPES §2, items 2–4](https://github.com/jawest/langlands-atg/blob/6bae10be1b1c3e95b613ed4f93a578cf35876c52/research/reductive-reciprocity/FIELD-CUT-SU3-ALL-SHAPES.md), including the stated qualifications on the unitary classification. In particular use irreducible restriction in this row, exclusion of competing shapes, and multiplicity one after determinant twists are identified. The shifted lines have distinct absolute values and the singleton is distinguished. In the switched ordinary parameter the Deligne double and singleton are distinguished by size. Thus there is no local stabilizing determinant translation. The range of exponents separates the double, triple and tempered rows even projectively. No inverse conjecture for arbitrary higher-rank Galois blocks is used.
* Naming Q (the non-tempered quotient) and T (the supercuspidal switch) uses the rank-three line dichotomy in [Haan Theorem 3.2](https://msp.org/pjm/2017/286-1/pjm-v286-n1-p04-p.pdf#page=12) with its hypotheses or the Jacquet and line argument in the rank-three report. We use [Rogawski's rule as recorded in Bellaïche–Chenevier, Appendix A.10](https://www.numdam.org/item/AST_2009__324__R1_0.pdf#page=293) for the independent global sign check. These numerical labels are unnecessary to compute the aggregate dimensions.

For one orientation fix target splitting $\lambda=\tau$ and other splitting $\lambda^3$. Use additive character negative at infinity and positive on finite rational fractions, and the half-trace model, with line scalar $a>0$ and the sign chosen so that the positive line gives the vacuum for angular difference $+3$ on the negative definite three-space. In coordinates we use $B(z,w)=a\,\mathrm{Im}\sum\bar z_j w_j$ on the symplectic space. A simultaneous reversal just conjugates the Fourier calculations. By [Ichino Lemma 7.10](https://arxiv.org/pdf/2008.06174v2#page=30) the compact trivial type forces degree zero, angular exponents $(1,-2)$ and trivial source circle character. The other orientation is its contragredient. Thus for a source character $\rho$ trivial at infinity,
$$
               \beta=(\rho\circ q)\lambda^{-2},\qquad
               \xi=\lambda/\beta=\tau^3/(\rho\circ q).
$$
Conversely every ratio of angular exponent three occurs this way since $\tau^3/\xi$ kills base idèles. The center of the target on this normalization acts by $\rho$: on the quotient member its character is $\lambda|_T$ times the descent of $\beta$, and the same holds on the switch. Equivalently the center and the source act by the same scalar rotation in the tensor model with the matched splittings. For a global verification their actions agree at the good split places by the split lift formula of [Ichino Lemma 8.4](https://arxiv.org/pdf/2008.06174v2#page=36). The ratio of the characters is global and trivial by pulling back via $q$ and comparing with the zeta pole, since the remaining inert norms are squared.

The class number one identity
$$
 T(\mathbf Q)\backslash T(\mathbf A)/T(\mathbf R)
       \simeq\mu_4\backslash\prod_p T(\mathbf Z_p)
$$
follows by clearing the opposite valuations at split primes with Gaussian generators divided by their conjugates. Consequently we count the simultaneous local scalar characters on the special-unitary fixed spaces subject to a **single rational $i$ test**. Distinct compatible tuples give distinct $\xi$ since $q$ is surjective. Count each tuple once and weight it by the product of its eigenspace dimensions for the dimension count. Distinct line classes for the same $\xi$ are distinguished already on $H$ by the nonzero center-of-unipotent frequencies, the norm coset $aN E_p^\times$ in a fixed coordinate. This follows by evaluating the mixed model along a nonzero norm fiber, a free transitive $T_p$-orbit. The opposite angular orientation doubles both answers. The two orientations cannot be determinant twists, since their ratios differ at infinity.

### 2. Lattice calculation at 2

We give details because neither a conductor inequality nor a finite reductive quotient at this prime computes the answer. Work first with $a$ an odd unit. This is always possible locally since $N(1+i)=2$. Take the Schrödinger model on $\mathbf Q_2^3$ with
$$
 W(x,y)f(t)=\psi_2(a\,y\cdot(t+x/2))f(t+x),\qquad z=x+iy.
$$
The product cocycle is $\psi_2(B(z,w)/2)$. With $L=\mathbf Z_2[i]^3$ and $f_0=\mathbf1_{\mathbf Z_2^3}$, the vectors $e_z=W(z)f_0$, one per coset modulo $L$, form an orthogonal basis (Fourier series on the translates of $\mathbf Z_2^3$). On $L$ the vacuum eigenvalue is $\psi_2(a\,x\cdot y/2)$. We use the ordinary covariance of the Weil representation, the normalized Levi character and unipotent formula as in [Atobe–Gan Lemma 5.1](https://arxiv.org/pdf/1602.01299#page=15) and [Ichino §2](https://arxiv.org/pdf/2008.06174v2#page=4). In particular on a hyperbolic plane the Levi $t,\bar t^{-1}$ acts on its position variable by dilation with factor $\lambda(t)$ for units. Character projections for the compact source give actual local lifts: the big lift is unitary, admissible of finite length, hence semisimple by taking orthogonal complements on compact-open invariants, and [Gan–Takeda Howe duality](https://arxiv.org/abs/1407.1995) gives irreducibility also at 2.

**Claim.** There are no fixed vectors at level 2. For $k=2,3$ the whole $K_H(2^k)$-fixed oscillator has basis
$$
 e_z,\qquad z\in
 \left(\pi^{1-k}L+\pi^{-k}\mathbf Z_2[i](1,1,1)\right)/L .                \tag{1}
$$
Its dimensions are 16 and 128.

**Upper bound.** There is an integral Witt basis. Indeed take $N(2+i)=5$ and $N(1+\sqrt{-7}\,i)=-6$. Thus $(1,2+i,1+\sqrt{-7}\,i)$ is primitive isotropic, reducing to $(1,1,0)$ modulo $\pi$. Permuting coordinates gives another with unit pairing, hence a hyperbolic plane and unimodular orthogonal complement. In particular the integral isotropic vectors span exactly
$$
 L_0=\{v\in L:\textstyle\sum v_j=0\bmod\pi\}.
$$
Indeed they are in $L_0$, and in a Witt basis $e,f,h$ the vector $e+\pi h-\langle h,h\rangle f$ is isotropic for pairing $\langle e,f\rangle=1$. This gives index two.

In the mixed model for a primitive isotropic direction the central shear at parameter $b\in 2^k\mathbf Z_2$ acts by $\psi_2(\pm ab N(x)/2)$ on the hyperbolic position variable $x\in E_2$. Hence $x\in\pi^{1-k}\mathcal O_{E_2}$. The opposite shear imposes the same support on its Fourier variable, for the self-dual pairing $\mathrm{Im}(\bar x y)$ up to a unit. In particular for $k=1$ the hyperbolic factor must be $\mathbf1_{\mathcal O_{E_2}}$ times an arbitrary residual vector. The element $(-1,1,-1)$ in Witt order lies in $K_H(2)$, acts by $\lambda(-1)=-1$ there and excludes every such vector.

For $k\ge2$ the support conditions are diagonal in the Weyl basis. More explicitly in the mixed model the Lagrangian lattice vacuum has integral hyperbolic position and dual support. Under integral basis change its displacement relative to $f_0$ can be taken in $\pi^{-1}L$. To see this on each basis column $v$, restrict the refinement $x\cdot y\bmod2$ to $v(u+iw)$. It is
$$
        (\Re v\cdot\Im v)(u+w)+\langle v,v\rangle uw\pmod2 .
$$
In the hyperbolic model the refinement is zero on each isotropic column, and on the orthogonal column it is the unit norm times $uw$. The difference is linear, with equal coefficients on $u,w$, hence represented via $B$ by a displacement in $\pi^{-1}L$. The difference on a sum of columns is determined by these restrictions since both refinements have the same polar form. Thus each position constraint retains exactly the basis indices pairing integrally with the corresponding isotropic vector after multiplication by $\pi^{k-1}$, up to a unit. This statement can also be seen by translating the vacuum support in each mixed model. Intersecting over the isotropic span gives (1) by duality with $L_0$.

**Vacuum scalar.** In diagonal coordinates the vacuum line is stable under the kernel modulo 2 by the refinement formula. On the special-unitary kernel modulo $\pi^3$ the scalar is actually one. Here is a generation argument. Integral diagonal unitary elements congruent to one modulo $\pi^3$ act separately on the vacuum lines of the three equal planes with the same character, by permutation symmetry. Their determinant-one products therefore fix $f_0$. At each depth $r\ge3$ generate the off-diagonal entry in positions $j,l$ modulo $\pi^{r+1}$ by commuting a diagonal unitary with entry ratio $i$ there and determinant one with an embedded special two-by-two matrix
$$
               \begin{pmatrix}u&b\\-\bar b&\bar u\end{pmatrix},
       \qquad b=\pi^{r-1},\quad N(u)=1-2^{r-1},\quad u\equiv1\bmod2 .
$$
For $r=3$ use $u=\sqrt{-7}+2i$, and for $r\ge4$ use an odd square root. Both matrices preserve the vacuum line (quarter rotations preserve its refinement). Their commutator fixes the vacuum, has leading off-diagonal $(i-1)b\bar u$ up to a unit and diagonal error of order at least $2r-1$. Diagonal leading entries for odd $r$ vanish by unitarity: the trace of an element of exact odd valuation $r$ has valuation $r+1$ in $\pi$-units, too small to cancel quadratic errors. For even $r\ge4$ the diagonal leading vector has trace zero modulo $\pi$ by determinant one and is generated by opposite norm-one pairs using $(1+2^{r/2-1}i)/(1-2^{r/2-1}i)$. Successive approximation and smoothness finish the assertion.

**Lower bound.** For $g=1+2^k A$ and an index in (1), $w=(g-1)z$ lies in $\pi^k L\subset 2L$, so the refinement on $w$ is trivial. The remaining phase is $\psi_2(-B(z,gz)/2)$. Write $z=\pi^{-k}v$. Then $B(z,gz)=a\mathrm{Im}\bar v^t A v$ since $N(\pi)=2$. Modulo 2 the matrix $A$ is skew Hermitian and traceless. The off-diagonal terms of the imaginary part cancel modulo 2, while all $N(v_j)$ have the same parity. The diagonal sum is therefore even. This proves (1).

### 3. The scalar actions and the dyadic table

Write $T_2=\mu_4\times\Gamma$ with $\Gamma=T_2\cap(1+4\mathcal O_{E_2})$. Indeed the even coordinate of a norm-one unit is divisible by four, and a quarter rotation arranges the real coordinate to be $1\bmod4$. The logarithm identifies $\Gamma$ with $4i\mathbf Z_2$, generated topologically in multiplicative notation by $s=(1+2i)/(1-2i)$.

On the scalar $\Gamma$ the vacuum eigenvalue is one for the chosen $\lambda$. In a Witt decomposition take the special-unitary torus $(t,\bar t/t,\bar t^{-1})$ with $t=-1-2i\equiv1\bmod\pi^3$. Its action on the mixed vacuum is trivial. Indeed the displacement above is shallow, and for a kernel element modulo $\pi^3$ acting on $z\in\pi^{-1}L$ the displacement lies in $2L$ and $B(z,gz)$ is even. For the latter, the diagonal differences are in $4\mathcal O$ by the odd-depth observation, and paired off-diagonal contributions before division by $N(\pi)$ have imaginary parts divisible by four, using skew symmetry modulo $\pi^6$. The hyperbolic factor contributes $\lambda(t)=1$, so the residual scalar at $\bar t/t=s^{-1}$ fixes its vacuum. The scalar $s$ on the full space then fixes the mixed vacuum as $\lambda(s)=1$. The shallow change of vacuum does not alter this eigenvalue. This proves the assertion by continuity. The conjugate orientation gives conjugate data.

For a unit rotation $u$ fixing the vacuum up to scalar, divide by that scalar. If $w=(u-1)z\in L$, the eigenvalue at a fixed coset is
$$
          \psi_2\left(\frac{a\Re w\cdot\Im w-B(z,uz)}2\right).             \tag{2}
$$
For $u=s$ every coset in (1) is fixed. For $u=i$ the normalized operator is ordinary Fourier transform with kernel $\psi_2(-a x\cdot y)$ and self-dual measure. We use this Fourier operator $F_a$ for the rational unit test, not an arbitrary normalization of a local torus generator.

For $a=1,3$ the rows below give dimensions at eigenvalues $1,i,-1,-i$ of $F_a$, with scalar $s$ eigenvalue $i^b$. Omitted rows are zero.

| $k$ | $a$ | $b$ | dimensions |
|---|---|---|---|
|2|1|0|1, 1, 3, 3|
|2|1|2|4, 0, 4, 0|
|2|3|0|1, 3, 3, 1|
|2|3|2|4, 0, 4, 0|
|3|1|0|7, 7, 9, 9|
|3|1|2|10, 6, 10, 6|
|3|1|3|16, 16, 16, 16|

This is finite arithmetic from (2), reproduced in §7. The four columns at fixed $b$ distinguish actual characters since the scalar operator at $i$ differs from $F_a$ by a common scalar. The product of these scalars over all places is one: the rational rotation is represented by the global Fourier transform by Poisson summation, equivalently both operators preserve the rational summation functional and implement the same Heisenberg automorphism. The real Gaussian has normalized Fourier eigenvalue one for either sign. Thus for compact type zero we keep product **Fourier** eigenvalue one. Inverting the rotation convention conjugates all columns simultaneously.

### 4. Odd primes and the second Fourier factor

At a split prime outside the level the split quotient is the spherical constituent exactly for unramified ratio, by the GL principal series and Iwasawa decomposition on $\mathrm{SL}_3$. Its spherical dimension is one. The original $\lambda$ is unramified there, so $\rho$ is trivial on local units. With the rational representatives below the standard lattice function is Fourier fixed.

At an odd inert prime $p$ scale the line locally so $v_p(a)=e\in\{0,1\}$. At congruence depth $j=0,1$ the central shears in all primitive isotropic directions require position support in $p^{-\lfloor(j+e)/2\rfloor}\mathcal O$. Equivalently the corresponding Weyl translations in those directions by $p^{\lfloor(j+e)/2\rfloor-e}\mathcal O$ must fix the vector, by additive duality on the position variable. These directions span the lattice: in Witt coordinates take $e_1,f_1$ and $e_1+h-N(h)f_1/2$. The Weyl cocycle is trivial on integral pairings at odd primes. When $e=1,j=0$ the required translations have nontrivial commutator, giving zero. For $e=0$ at either depth only the lattice vacuum survives. For $e=j=1$ the translation invariants are functions on $p^{-1}\mathbf Z_p^3/\mathbf Z_p^3$, of dimension $p^3$.

For completeness the full congruence group acts trivially in this last calculation. The integral Weyl invariants carry the irreducible finite Heisenberg action of $p^{-1}L/L$ with its central character, so the congruence kernel acts by scalars. On its special-unitary part these scalars are trivial. At every depth $r\ge1$ the conjugate central shears generate the successive special-unitary quotients: the trace-zero skew-Hermitian tangent matrices are spanned by $i vv^*$ for isotropic residue vectors $v$. To see the span, a Hermitian form vanishing on that cone is scalar. In orthonormal coordinates test each pair of positions with $(1,t)$, $N(t)=-1$. Subtraction at $t,-t$ kills the off-diagonal pairing since this norm circle spans the quadratic residue field. The diagonal entries must agree. Nondegenerate trace duality gives the assertion even for $p=3$. Each residue vector lifts by smoothness of the nonzero cone, and the shears act trivially at depth one by the same position bound. Successive approximation proves the claim. Determinants of the full kernel are covered by the hyperbolic Levi with $t\in1+p\mathcal O$ and determinant $t/\bar t$, acting trivially on the finite space by unramifiedness and dilation. For $e=0$ the vacuum is fixed also at depth zero: integral upper and lower radicals preserve it by the mixed model, and the hyperbolic Levi acts trivially. These generate the special stabilizer modulo the kernel by the rank-one Bruhat decomposition (the special torus uses the middle norm-one action). More explicitly the middle unit action is trivial on the vacuum for the unramified splitting, as follows also from the unramified oscillator lattice model. For the special group one may avoid that assertion since the finite special unitary group is generated by the two opposite unipotent radicals. For the full group the hyperbolic Levi alone covers determinants. These arguments give the asserted equalities, not just upper bounds.

At $M=4,8$ only the global line $a=1$ remains in the positive orientation. At $M=12$ the possibilities are $a=1,3$ by norm reciprocity or Gaussian factorization. At 3 the latter gives the threefold tensor product of the finite Fourier transform on $\mathbf F_3$ with kernel $\exp(-2\pi i xy/3)/\sqrt3$. Its trace is $(-i)^3=i$, its square has trace one, and its four multiplicities in column order are
$$
                               (7,7,7,6).                              \tag{3}
$$
The scalar norm-one group modulo principal units at 3 is exactly $\mu_4$. Thus the Fourier columns distinguish all its possible characters. The split and remaining odd primes for $a=1,3$ have vacuum Fourier eigenvalue one.

### 5. Counting and identifying switches

For $a=1$ take column zero of §3. In one orientation level 4 gives two tensors with dimensions $1,4$ and level 8 gives three with dimensions $7,10,16$. At level 12 the $a=1$ answer is unchanged from level 4. For $a=3$ multiply each column $h$ at 2 by column $-h$ at 3. The nonzero products, in order by row then column, are
$$
                             7,\ 18,\ 21,\ 7,\ 28,\ 28.
$$
These sum to 109. Each occupied pair of columns and row is one global character by §1, even when the product is greater than one. Thus both orientations give $2(2+6)=16$ tensors of total fixed dimension $2(5+109)=228$.

Here is an independent identification on the support $\xi=\tau^3$, where $\rho=1$. At $a=1$ the row $b=0$ and global column test give the trivial character (the other finite torus unit groups act trivially). It has dimension one at level 4. The root number is $+1$, hence the switch is at 2. The other level-four row has $\rho(s)=-1$, trivial on the rational quarter rotation and away from 2. The corresponding ratio has conductor four at $\pi$ in place of three: $q(1+\pi^3)$ generates $\Gamma$ modulo squares and $q(1+\pi^4\mathcal O)\subset\Gamma^2$. Its root number is $-1$, hence no switch. To verify the signs, use positive exponential at infinity, trace scaled by $i$ and the compensating negative exponential at finite places. The infinite factor is $-1$ for both, and the odd factors are one. For $f=3,4$ put $c_f=\pi^{f+2}$ including the different. The two finite Gauss factors at 2 are
$$
 2^{-f/2}\exp(-3\pi_{\mathbf R} i(f+2)/4)
 \sum_{j=0}^3\sum_{b=0}^{f-3} i^{3j}(-1)^b
 \exp\!\left(-2\pi_{\mathbf R}i\,\mathrm{Tr}
 \left(i^{j+1}(1+b\pi^3)/c_f\right)\right)=-1,\ +1
$$
respectively, where $\pi_{\mathbf R}$ denotes the real circle constant. The new character is trivial on $\pi$ since $q(\pi)=i$. The bare sums are $-2+2i,4i$. The parity rule is $(-1)^{|S|}=-W(\xi)$.

For $a=3$ the unramified ratio at 3 has switch T there by the equal-line dichotomy (unramified epsilon one, non-norm line). This also identifies which column of (3) has trivial scalar character, without assuming that the bare local Fourier operator equals the split torus operator. In a Witt model the finite space is the tensor of functions on the quadratic residue field and a three-dimensional residual space. On the first factor the scalar torus acts by dilation with trivial unit character, hence by one trivial plus two regular representations of the group of order four. The residual torus has no trivial character: otherwise the trivial source projection would have a nonzero line Jacquet module by Kudla's filtration, contradicting T. Indeed $\lambda$ is trivial on local units at 3, so no residual twist is involved. Thus the trivial scalar has dimension six in (3), exactly column 3. It pairs with column 1 at 2 in row zero, of dimension three. This is necessarily the global trivial character by the rational unit test. Hence the tensor has dimension 18 and by parity has Q at 2. The two tensors cannot occur at a smaller common level: a factor 4 is necessary at 2 and T at 3 has no hyperspecial vector. The calculations illustrate why neither counting local signs nor multiplying ordinary parameter dimensions gives a fixed-vector count.

### 6. Determinant twists

For the normalized lift the dyadic center on a given tensor acts by $\rho_2$. The unitary principal kernel is generated by its special part and central scalars at 2, since cubing is an automorphism on the relevant pro-2 norm-one group. To have invariants after twisting by $\eta\circ\det$ one must and can arrange $\eta^3=\rho_2^{-1}$ there. These characters extend to $T_2$ by compact character extension. At 3 the full principal kernel already acts trivially as shown in §4, so require trivial twist on its determinants. This avoids taking a cube root at 3. Elsewhere require unramified twists. For compact weight zero require infinity character trivial.

In the three levels $4,8,12$ the prescription at 2 does not meet $\mu_4$ except at one, so it extends globally by adjusting the quarter-rotation character. The number of extensions is
$$
             \frac{[T_2:T_2\cap(1+M\mathcal O_2)]}{4}
                \prod_{\substack{p\mid M\\p\ne2}}
                    [T(\mathbf Z_p):T(\mathbf Z_p)\cap(1+M\mathcal O_p)]
                  =1,\ 2,\ 4
$$
respectively. Here $\mathcal O_p=\mathbf Z_p[i]$. The numerator at 2 is $4,8,4$ by the logarithm. Each extension gives the whole corresponding special fixed space. Different twists are inequivalent by the distinguished singleton, and the same ratio and local signs exhaust the lifts by §1. For triples the twist count itself gives the answer at these levels, with one fixed dimension each. At levels 1, 2 and 3 the quotient of the finite norm-one unit factors modulo principal units and rational $\mu_4$ is trivial (at 2 modulo 2 the image is generated by $i$, at 3 it is the full group of order four). This proves the table. The count is for trivial compact **unitary** weight, not for every possible infinity determinant simultaneously.

### 7. Exact finite controls

For $z=(x+iy)/4$ and $s=(-3+4i)/5$ one has $(s-1)z=(d_x+i d_y)/5$. Multiplying the phase in (2) by four and reducing modulo four only requires inversion of odd denominators. The code enumerates the actual cosets, applies Fourier projection, and checks the two local Gauss sums. Floating point is used only for the final comparison of roots of unity in the Gauss check.

~~~python
from itertools import product
from collections import Counter
I=1j
def plane(u,a):
    x,y=u
    dx=-(8*x+4*y)//4
    dy=(4*x-8*y)//4
    # z=(x+iy)/4; delta=(dx+i dy)/5 
    from fractions import Fraction as F
    e=a*(F(dx*dy,50)-F(x*x+y*y,40))
    assert (100*e).denominator==1
    return int(100*e)%4
def calc(k,a):
    D=Counter()
    for m in [0,1]:
        rows={u:0 for u in product(range(4),repeat=2) if (u[0]+u[1])%2==0 and (u[0]**2+u[1]**2)%4==(m*2)}
        if k==2: rows={u:0 for u in product([0,2],repeat=2) if (sum(u)//2)%2==m}
        for us in product(rows,repeat=3):
            g=sum(plane(u,a) for u in us)%4
            for j in range(4):
                phase=0
                for x,y in us:
                    X,Y=[(x,y),(-y,x),(-x,-y),(y,-x)][j]
                    if (X-x)%4 or (Y-y)%4: break
                    phase+=a*((X-x)*(Y-y)-x*Y+y*X)
                else:
                    assert phase%8==0
                    D[g,j]+=I**((phase//8)%4)
    return {g:[round(sum(D[g,j]*I**((-j*h)%4) for j in range(4)).real/4) for h in range(4)] for g in range(4)}

A,B,C=calc(2,1),calc(2,3),calc(3,1)
assert A[0]==[1,1,3,3] and A[2]==[4,0,4,0]
assert B[0]==[1,3,3,1] and B[2]==A[2]
assert C[0]==[7,7,9,9] and C[2]==[10,6,10,6] and C[3]==[16]*4
assert [sum(map(sum,X.values())) for X in (A,B,C)]==[16,16,128]
def products(X,Y):
    return [r[h]*Y[-h%4] for r in X.values() for h in range(4)
            if r[h]*Y[-h%4]]
a=products(A,[1,0,0,0])
b=products(B,[7,7,7,6])
c=products(C,[1,0,0,0])
assert a==[1,4] and b==[7,18,21,7,28,28] and c==[7,10,16]
for x in [a,c,a+b]:
    print(2*len(x),2*sum(x))
from cmath import exp,pi
for f in (3,4):
    z=(1+I)**(f+2)
    r=sum(I**(3*j)*(-1)**b*exp(-2j*pi*2*
          (I**(j+1)*(1+(1+I)**3*b)/z).real)
          for b in range(f-2) for j in range(4))
    assert abs(r*exp(-3j*pi*(f+2)/4)/2**(f/2)-(-1)**f)<1e-9
~~~

The local calculations use ordinary oscillator theory and congruence subgroups of the matrix lattice. The theta input, and the classification and restriction input for interpreting these as full-spectrum counts, are separate. No computation here counts generic tensors, traces the full Hecke algebra or assumes a December manuscript.
