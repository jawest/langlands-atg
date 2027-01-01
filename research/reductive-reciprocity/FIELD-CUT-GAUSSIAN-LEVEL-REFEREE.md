# Gaussian principal levels for definite SU(3) — audit and all dyadic depths

**Referee decision.** I find the table and the sharp common level in [Gaussian levels][G] correct with the stated oscillator, global theta and restriction inputs. The congruence convention is essential. At 2 the level is the rational integer $2^k$, so its Gaussian ideal is $(1+i)^{2k}$. For the support $\xi=\tau^3$ the tensors switched at $\{2\}$ and $\{3\}$ first occur together at **12**, with respective special-unitary fixed dimensions **1 and 18**. This is a statement about these two tensors, for the specified matrix lattice. It is not a minimal conductor assertion over all compact opens.

I give an independent determination of the scalar at 3 by a two-coordinate matrix of order eight. It does not use a prior assignment of the switch or a Jacquet-module exclusion. The dyadic calculation extends to all $k\ge2$ and gives individual dimensions for the two tensors and aggregate counts for both angular orientations.

## 1. Statement and dependencies

Take $E=\mathbf Q(i)$, $G=U(-I_3)$ and $H=SU(-I_3)$, trivial compact type, and the stabilizers of $\mathbf Z_p[i]^3$ with matrix kernel modulo $M$ at each $p\mid M$. All dimensions are cumulative. Let $M=2^k3^j$, $k\ge2$, $j=0,1$, and $N_k=2^{3k-2}$. Under the inputs below the **double plus singleton** contribution on $H$ has tensor count $n_H$ and total dimension $d_H$ given by
$$
\begin{array}{c|cc}
 &j=0&j=1\\\hline
 n_H,\ k=2 &4&16\\
 n_H,\ k\ge3 &6\cdot 2^{k-3}&30\cdot 2^{k-3}\\
 d_H &N_k/2+2&14N_k+4 .
\end{array}
$$
For $G$ multiply both entries by $2^{k-2}4^j$. Each counted tensor occurs once. In the triple row $H$ has just constants and $G$ has $2^{k-2}4^j$ characters of dimension one. At levels $1,2,3$ there is one triple on each group and no doubles. More generally $4\nmid M$ rules out doubles. Nothing here counts the generic spectrum.

For the specified support, write $D_{\{p\}}$ for the dimension on $H$ of the tensor switched just at $p$. Then
$$
 D_{\{2\}}=2^{2k-3}-1,\qquad
 D_{\{3\}}=\begin{cases}0&j=0,\\6(2^{2k-3}+1)&j=1.\end{cases}
$$
The dimensions apply also to each upstairs twist visible at that level. A fixed twist has its own visibility condition.

| $M$ | $n_H$ | $d_H$ | $G$ twist factor | $D_{\{2\}}$ | $D_{\{3\}}$ |
|---:|---:|---:|---:|---:|---:|
|4|4|10|1|1|0|
|8|6|66|2|7|0|
|12|16|228|4|1|18|
|16|12|514|4|31|0|
|24|30|1796|8|7|54|
|48|60|14340|16|31|198|

**What is assumed.** Separate three layers.

1. Use the usual Heisenberg covariance and unitary Weil splitting, with a hyperbolic Levi unit $t,\bar t^{-1}$ acting by dilation with factor $\lambda(t)$. The center of the unipotent radical acts in that model by the quadratic phase with half the norm. See [Ichino §§2, 4.1 and Lemma 7.10][I] for conventions and [Atobe–Gan Lemma 5.1][AG] for the normalized Jacquet factor. The latter describes a filtration and by itself is not a formula for all lattice operators. The phase and dilation also follow from covariance up to scalars, the shear scalar being trivial by dilation conjugacy and the Levi character read at the zero-coordinate quotient. At nonsplit places take the compact line-character projections as actual local lifts. This uses finite length and admissibility of the big lift, unitarity to split it by orthogonal complements on compact-open invariants, and [Gan–Takeda Howe duality][GT], including residue characteristic two. The fixed-space calculations below take place before this interpretation.
2. For actual global occurrence and exhaustion use the [copy-by-copy argument §§2–5][W] as an input. [Wu Theorem 2.3(1)][Wu] gives lowest occurrence at most one at the pole $3/2$ in dimension three with odd splitting character. That bound alone does not count copies. The stronger step uses the identity of functions in [Jiang–Wu (4.2)][JW] at the doubled Siegel residue, paired against a specified copy, and the convergent forward pairing of [Ichino §8.2][RI]. In the forward direction the relevant values have arguments $3/2$ and 3, in absolute convergence, with nonzero local tests required. I did not reprove those global identities. For switch names use the rank-three local dichotomy as in [Haan Theorem 3.2][Ha] with its LLC hypotheses and residue-two qualification, or the Jacquet version in [W §4][W]. For the independent sign identification use [Bellaïche–Chenevier, Appendix A.10, pp. 282–284][BC] reporting Rogawski's rule, with conventions as in [Assembly §5][As].
3. For the *full contribution* on $H$ use [All shapes §§2,5,6][All] for upstairs exhaustion, separation of competing shapes, restriction and determinant Fourier comparison, retaining the classification qualifications there. The singleton and unequal norm shifts preclude a translation stabilizing Q, and for T the Deligne double is distinguished from the singleton. At a split place unequal absolute values likewise distinguish the entries. Thus this row restricts irreducibly, with no self-twist projector loss. Different global lifts of a restricted tensor are counted modulo one determinant character under the cited comparison. I make no claim to reprove the underlying classification. No December manuscript or general arithmetic inverse is used.

## 2. Local conventions and the dyadic cutoff

Let $\pi=1+i$, $\mathcal O=\mathbf Z_2[i]$, $L=\mathcal O^3$, and write $\nu_\pi(\pi)=1$. Use $\psi_p$ positive on rational fractional parts and $\psi_\infty(x)=\exp(-2\pi i x)$. For $a$ an odd unit, $z=x+iy$, set
$$
 B(z,z')=a\,\mathrm{Im}(\bar z^t z'),\qquad
 W(z)f(t)=\psi_2(a\,y\cdot(t+x/2))f(t+x).
$$
The product factor is $\psi_2(B/2)$. The vacuum $f_0=\mathbf1_{\mathbf Z_2^3}$ has $L$ character $\psi_2(a x\cdot y/2)$. The lines of $e_z=W(z)f_0$ are indexed by $z\bmod L$ by elementary Fourier series on the translates. Dividing a rotation operator by its vacuum eigenvalue makes it send $e_z$ to $e_{uz}$. The quarter rotation then is the Fourier transform $F_a$ with kernel $\psi_2(-a x\cdot y)$ and self-dual measure. The minus sign follows by conjugating translations and multipliers.

The local line can be rescaled to an odd unit since $N(\pi)=2$. An integral hyperbolic plane exists. Indeed $v=(1,2+i,1+\sqrt{-7}\,i)$ has norm $1+5-6=0$ and residue $(1,1,0)$. A permutation has unit pairing with it. Rescale to pairing one, and complete by a unit-norm-class orthogonal generator $h$. Primitive isotropic vectors span
$$
              L_0=\{v\in L:\textstyle\sum v_j=0\bmod\pi\}.
$$
One containment follows by reduction, the other by using $e,f,e+\pi h-\langle h,h\rangle f$ in the Witt basis with $\langle e,f\rangle=1$. In particular it suffices to use these extendible primitive directions, the last paired with $f$.

At rational depth $k$ the central shears with parameter in $2^k\mathbf Z_2$ have phase $\psi_2(\pm ab N(x)/2)$ on the mixed position coordinate. Hence position support is in $\pi^{1-k}\mathcal O$ and the opposite shears impose the same condition in the dual coordinate. The imaginary pairing is unimodular on $\mathcal O$. At $k=1$ these restrictions leave only the hyperbolic lattice vacuum tensored with an arbitrary residual vector. The Witt diagonal $(-1,1,-1)$ is special, congruent to identity modulo 2, and acts there by $\lambda(-1)=-1$. Thus no vector survives, also at depth zero.

For $k\ge2$ the support tests are diagonal on the Weyl lines. To check the change of lattice vacuum, on a column $v$ the refinement on $v(u+iw)$ is
$$
 (\Re v\cdot\Im v)(u+w)+\langle v,v\rangle uw\pmod2.
$$
The mixed vacuum has zero refinement on the isotropic columns and the same quadratic term on the remaining column. Equal polarizations make the difference linear, represented by a displacement in $\pi^{-1}L$ since the coefficients of $u,w$ agree. This depth lies inside both allowed supports. Equivalently the position condition is invariance under Fourier multipliers from the annihilator lattice, checked diagonally on the displaced Weyl lines. Pairing with $L_0$ now forces exactly the upper set
$$
 S_k=\big(\pi^{1-k}L+\pi^{-k}\mathcal O(1,1,1)\big)/L.
 \tag{1}
$$
Thus $z=\pi^{-k}v$ has all $v_j$ of the same parity modulo $\pi$. The cardinality is $2^{3(k-1)+1}=N_k$. This upper bound does not assume a smooth dyadic unitary special fibre.

### Vacuum scalars

The kernel modulo $2$ preserves the refinement, hence the vacuum line. Quarter rotations also preserve it. On the special kernel modulo $\pi^3$ the vacuum character is trivial. Here are details because a line-stabilizer argument alone would be insufficient.

For every $r\ge3$, commute a diagonal special rotation of entry ratio $i$ with an embedded special matrix with rows $(u,b),(-\bar b,\bar u)$, where $b=\pi^{r-1}$ and $N(u)=1-2^{r-1}$. At $r=3$ take $u=\sqrt{-7}+2i$, and thereafter an odd square root. Both preserve the line, so their commutator fixes it. Its off-diagonal leading term has depth $r$ since $\nu_\pi(i-1)=1$, and its diagonal error has depth at least $2r-1$. Such elements exhaust the off-diagonal leading bits since conjugation and units reduce trivially in $\mathbf F_2$. For an odd depth $r$ a diagonal difference of exact depth $r$ would have trace of depth $r+1<2r$, impossible by unitarity. At even $r\ge4$ the diagonal bits sum to zero by determinant and are supplied by opposite pairs of $(1+2^{r/2-1}i)/(1-2^{r/2-1}i)$. These pairs fix the vacuum since the coordinate characters agree by permutation symmetry. Approximation through the successive kernels and smoothness give the claim.

For $g=1+2^k A$ special and $z=\pi^{-k}v$ in (1), $w=(g-1)z\in\pi^k L$, so the vacuum refinement on $w$ is trivial. The remaining exponent is $-a\,\mathrm{Im}(\bar v^t A v)/2$. Modulo 2 the matrix is skew-Hermitian and traceless, making the off-diagonal imaginary sum even and the diagonal contribution even by the common norm parity. This proves equality in (1) **for all $k\ge2$**. As a falsification test, the tempting larger set $\pi^{-2}L/L$ at $k=2$ contains $z=(1/2,0,0)$. For $s=(-3+4i)/5$, $\mathrm{diag}(s,s^{-1},1)$ gives it phase $\psi_2(-a/10)=-1$. Thus the discarded cosets cannot all be counted.

Write $T_2=\mu_4\times\Gamma$ with $\Gamma=T_2\cap(1+4\mathcal O)$ for the norm-one torus. The even coordinate of a norm-one unit is divisible by four by reduction modulo eight. Logarithm identifies $\Gamma$ with $4i\mathbf Z_2$ and $s=(1+2i)/(1-2i)$ generates it. Its **actual** scalar on the vacuum is one. The special Witt element $(t,\bar t/t,\bar t^{-1})$ for $t=-1-2i$ belongs to the kernel modulo $\pi^3$. It fixes even the mixed vacuum. Indeed a displacement $z=\pi^{-1}v$ has change in $2L$, and in $\bar v^t(g-1)v$ diagonal differences lie in $4\mathcal O$ while paired off-diagonal imaginary parts are divisible by four by skew symmetry modulo $\pi^6$. Division by $N(\pi)=2$ still gives even imaginary part. On the hyperbolic factor $\lambda(t)=1$, so the residual $s^{-1}$ fixes its vacuum. The full scalar $s$ now fixes the mixed vacuum since $\lambda(s)=1$, and the same displacement check transports this back. This step uses the splitting character, whereas covariance alone would leave a scalar undetermined.

## 3. Dyadic orbit computation and the higher-depth rule

When $w=(u-1)z\in L$, the vacuum-normalized phase is
$$
 \psi_2\big((a\,\Re w\cdot\Im w-B(z,uz))/2\big).
 \tag{2}
$$
Indeed expand $W(z+w)$ by the Weyl law with $W(w)$ on the right. For rotations moving cosets one uses the same formula with $uz=z'+w$, replacing $B(z,uz)$ by $B(z',uz)$. For an orbit of the quarter rotation of length $l$ and return phase $i^h$, each column $r$ with $lr=h\bmod4$ occurs once. This gives the following exact rows for $a=1$, using **eighth roots** $\exp(2\pi i b/8)$ for $s$ and columns $1,i,-1,-i$ for $F_a$. The separate enumeration is in §7.

| $k$ | $b$ | dimensions |
|---:|---:|---|
|2|0|1,1,3,3|
|2|4|4,0,4,0|
|3|0|7,7,9,9|
|3|4|10,6,10,6|
|3|6|16,16,16,16|
|4|0|31,31,33,33|
|4|1,5|64,64,64,64 each|
|4|2|24,24,24,24|
|4|4|34,30,34,30|
|4|6|40,40,40,40|

For $a=3$ multiply both phase indices by three, modulo eight and four respectively. In particular at depth four retaining only fourth roots for $s$ misses half the space. At depth two the fixed cosets of $i$ give the entire first row and four two-cycles of return phase one give the second. At depth three there are eight fixed cosets, 28 two-cycles and 16 four-cycles. The dimension checks are $16,128,1024$.

For all $k\ge2$, $\mathrm{tr}(F_1)=-2-2i$ and $\mathrm{tr}(F_3)=-2+2i$ because only $\pi^{-1}L/L$ contributes. Also $\mathrm{tr}(F_a^2)=8$ from depth two directly and thereafter from the sum of $(-1)^{x\cdot y}$ on $(x+iy)/2\bmod L$ with $x,y$ binary triples. Thus the trivial Fourier column has dimension $(N_k+4)/4$.

### Proof of the scalar support at every depth

For $k\ge4$ write the $s$ eigenvalues as $\exp(2\pi i B/2^{k-1})$. Exactly the following indices occur, each with every Fourier column:
$$
               B\text{ even}\quad\text{or}\quad B\equiv a\bmod4.
 \tag{3}
$$
In particular there are $3\cdot2^{k-3}$ scalar rows. The depth-three table also has that number and full columns.

Write a nonzero coset of exact denominator $\pi^l$ as $z=\pi^{-l}v$ with some $v_j$ a unit. In $S_k$ the shell $l=k$ requires all three units, and all lower shells are unrestricted. For $l\ge4$ the length of its $s$ orbit is
$$
 R=2^{\lceil(l-4)/2\rceil},\qquad m=2^{l-1}/R .
$$
Indeed $\nu_\pi(s^R-1)=4+2\nu_2(R)$ by logarithm. Its $i$ translates give four disjoint such orbits, since $i^j-1$ for $1\le j\le3$ has depth at most two. The phase on return by $s^R$ is an $m$th root with numerator
$$
  -a\,u_R\sum_j N(v_j)+\frac m2\,\Re w\cdot\Im w\pmod m,
  \qquad w=(s^R-1)z,\quad u_R=\frac{\Im s^R}{4R}\equiv1\bmod4 .
 \tag{4}
$$
This follows from (2), with the congruence for $u_R$ by doubling and $\Re s^{2^j}\equiv1\bmod4$. Here $m\ge8$. The parity correction is determined by the number of coordinates of $w$ of exact depth one. A Gaussian integer has both coordinates odd exactly at that depth. Therefore the correction stays constant at fixed coordinate valuations of $v$.

For the top shell the norm sum is $3\bmod4$. Varying a unit coordinate by powers of $1+2i$ varies its norm through its original value times powers of 5, covering $1+4\mathbf Z_2$ modulo $m$ by the elementary valuation of $5^{2^j}-1$. Thus the return numerators cover exactly $a\bmod4$. Taking all $R$ roots gives the same congruence modulo $2^{l-1}$. For $l=k-1\ge4$ the possible norm sums cover all residues modulo four: use coordinate norm residues $(1,0,0),(1,1,0),(1,1,1),(1,1,2)$. The same variation supplies every numerator in each residue. Hence this shell fills all even indices at depth $k$, in all columns. Smaller denominators give only even indices by (4) and the explicit low-depth check. This proves (3) for $k\ge5$, and the table verifies $k=4$.

**The trivial $s$ row.** For $k\ge4$ its columns for $a=1$ are
$$
               (P-1,P-1,P+1,P+1),\qquad P=2^{2k-3}.
 \tag{5}
$$
The formula holds also at $k=2,3$. Indeed the top shell gives no trivial $s$ character. When increasing depth $k$ to $k+1$, one gains the previously excluded part of the unrestricted shell $l=k$. For a trivial return phase the norm sum must be zero modulo four, which for a primitive triple requires precisely two unit coordinates and one of valuation one. These form $3\cdot2^{3l}/16$ vectors modulo $\pi^l$. The variation by powers of $1+2i$ is a bijection at each step and makes the return numerators uniform on multiples of four, so fraction $4/m$ have phase one. Divide by $R$ for invariant lines and by four for Fourier columns. Each column gains $3\cdot2^{2l-3}$, proving (5) from depth four. At $a=3$ interchange the two imaginary columns.

## 4. The place 3 and a direct determination of the phase

At an odd inert prime scale $a$ to valuation $e=0,1$. At rational depth $j=0,1$ the central shear forces mixed position support in $p^{-\lfloor(j+e)/2\rfloor}\mathcal O$. Equivalently one has Weyl invariance by translations of depth $\lfloor(j+e)/2\rfloor-e$ in every primitive isotropic direction. These directions span the lattice by using the two hyperbolic generators and their isotropic modification with the remaining vector. For $(e,j)=(1,0)$ the translations have a nontrivial commutator. For $e=0$ only the vacuum survives and the unramified lattice splitting fixes it. For $(1,1)$ the common translation invariants are functions on $p^{-1}\mathbf Z_p^3/\mathbf Z_p^3$.

For the last assertion to give equality one needs the kernel action. At depth $r\ge1$ the central shears give the leading directions $ivv^*$ for isotropic $v$ over the residue field. They span the special tangent space. A Hermitian form vanishing on that cone is scalar, as seen by testing pairs $(1,t)$ with $N(t)=-1$ and subtracting the test at $-t$. Such $t$ span the quadratic residue field and the diagonal entries must agree. Trace duality works even in characteristic three, where scalar matrices can themselves have trace zero. Isotropic nonzero vectors lift by smoothness. The shear phases on the stated space are trivial at depth one and deeper by the support bound. Approximation therefore kills the full special kernel. The hyperbolic Levi with $t\in1+p\mathcal O$ covers the principal determinants and acts trivially there by dilation and the unramified splitting. Thus this also kills the full unitary kernel. At depth zero for $e=0$ one can use the unramified vacuum theorem or the two opposite unipotent radicals generating the finite special group, followed by the determinant Levi.

For $p=a=3$ the resulting 27-space has Fourier operator $F^{\otimes3}$, with $F(x,y)=3^{-1/2}\exp(-2\pi i xy/3)$. Since $\mathrm{tr}F=-i$ and $F^2$ is reflection, the threefold traces at powers zero through three are $27,i,1,-i$. Thus the columns are $(7,7,7,6)$.

**Which is the trivial scalar?** Here is a finite test avoiding a circular use of the supercuspidal label. On one coordinate let the action of $i$ be $cF$ by covariance and irreducibility of the finite Heisenberg representation. The same $c$ works in each coordinate by permutation conjugacy. Work on the first two coordinates, dividing traces by the passive third dimension. The swap acts by a scalar times the ordinary swap. It is conjugate in the integral unitary group to $\mathrm{diag}(-1,1)$ on the pair (the eigenvectors have norm 2, which can be normalized by a unit norm preimage). Thus its scalar is $c^2$ by trace, since both the swap and reflection on one factor have trace three. Now
$$
   A=\begin{pmatrix}0&-i\\1&0\end{pmatrix}
       =\mathrm{diag}(-i,1)\,\mathrm{swap}.
$$
Its oscillator trace on the pair is $c\mathrm{tr}(F^{-1})=ci$. On the other hand $A$ is a hyperbolic Levi element with eigenvalues $t,-t$ for $t^2=-i$ in the unramified quadratic field. Take the eighth root of unity lifting $1+i\bmod3$. Then $\bar t=t^3$, $t\bar t=-1$ and $\bar t^{-1}=-t$. The two integral eigenlines are isotropic with unit pairing after normalization, so in mixed coordinates the finite action is dilation on functions on $\mathbf F_9$ with factor $\lambda(t)=1$. The trace is one since only zero is fixed. Hence $c=-i$ and the scalar $iI_3$ acts by **$iF^{\otimes3}$**. The trivial scalar is precisely column 3, of dimension six. Using the bare Fourier operator as the local torus action would select seven and gives a false individual count.

## 5. Global matching and sharpness

Let $T=E^1$, $q(x)=x/\bar x$. The Gaussian class number and the four global units give a unique $\tau$ of angular character $z/|z|$ at infinity with finite unit $i\mapsto-i$ modulo $\pi^3$ and unramified elsewhere. The four units exhaust the unit quotient modulo $\pi^3$. Its restriction to the base is the quadratic character, checked on the real sign and rational units modulo four, then by principality. For the first orientation take $\lambda=\tau$ and the other splitting $\lambda^3$. In [Ichino Lemma 7.10][I] the signatures $(1,0)$ and $(0,3)$ and splitting integers $3,1$ cancel the two vacuum shifts. A positive polynomial degree contributes a nonconstant highest weight on the three-space and cannot be removed by determinant translation. Thus the source has trivial infinity character and the standard pair has angular integers $(1,-2)$ in the $z/|z|$ convention, with
$$
               \beta=(\rho\circ q)\lambda^{-2},\qquad
               \xi=\lambda/\beta .
$$
The other orientation is contragredient, with opposite angular difference. Distinct $\rho$ give distinct ratios by Hilbert 90. The ratios in opposite orientations cannot be equal under a common determinant twist. The target center has character $\rho$ with matched splittings, also seen from $\lambda^2\beta=\rho\circ q$. This statement uses the actual scalar operators, including their vacuum phases.

For the source, clearing opposite split valuations using a Gaussian generator divided by its conjugate gives
$$
 T(\mathbf Q)\backslash T(\mathbb A)/T(\mathbf R)
       \simeq\mu_4\backslash\prod_p T(\mathbf Z_p).
$$
Consequently compatible unit characters determine one global character. A rational quarter rotation in the adelic Weil representation differs from the product of self-dual Fourier transforms by a scalar by covariance. Both preserve the rational summation functional by the global splitting and Poisson summation, so the scalar is one. The real Gaussian has normalized Fourier eigenvalue one. The product of **Fourier columns** must therefore be trivial, although individual actual characters need not agree with bare Fourier eigencharacters. This uses rational representatives for $a$ and the same global character throughout.

At split primes off the level use the split quotient and Iwasawa on $\mathrm{SL}_3$. Its fixed line requires an unramified ratio, since the unramified double and the singleton must agree on units after common translation. Conversely this gives the spherical line. In a split polarization the normalized unit action on the lattice function is trivial for these unramified splittings. At inert primes away from 3 the preceding support test forces even valuation of the positive line representative. In $\mathbf Q_{>0}^\times/N E^\times$ the independent generators are exactly the primes $3\bmod4$ by Gaussian factorization, since $2=N(1+i)$. Thus only $a=1$ remains for $j=0$ and $a=1,3$ for $j=1$. These two lines at 3 are distinguished already on restriction by their nonzero central unipotent frequencies, the two norm cosets. The free transitive norm-one action on each nonzero norm fibre gives nonzero projection for each character by choosing a local section and averaging functions on the orbit. In particular no two line classes for a fixed ratio have been counted as a single copy.

At $a=1$ retain column zero at 2. Its dimension is $(N_k+4)/4$. At $a=3$ pair column $r$ with $-r$ at 3. On the tensor product the traces of the first and second powers are $(-2+2i)i=-2-2i$ and 8. Hence the permitted dimension is $(27N_k+4)/4$. Double for orientation. Each occupied row and column pair counts one tensor, independent of dimension. At $k=2$ there are two possibilities for $a=1$, and six for $a=3$, with the latter products
$$
                   7,\ 18,\ 21,\ 7,\ 28,\ 28.
$$
For $k\ge3$ every occupied row has all four columns. With $3\cdot 2^{k-3}$ rows this proves the tensor and dimension formulas in §1.

**Switch identification.** For $\xi=\tau^3$ the source is trivial. For $a=1$ all the other finite unit factors act trivially, so one takes the trivial $s$ row and Fourier column zero. At $a=3$ the trivial scalar at 3 is column 3, so one takes column 1 at 2 and again the trivial $s$ row. By (5) this gives $P-1$ and $6(P+1)$. At 3 the first is spherical, whereas the second has no hyperspecial vector despite the unramified ratio, hence is the switch by the two-member local rule (the unramified Q is spherical). In identifying the special-unitary member, the nontrivial line's entire oscillator has no special hyperspecial vector, while Q has one. All other odd places are unswitched.

For the independent parity test take positive real exponential and its compensating finite counterpart in the root number, with trace scaled by $i$. The complex factor is $-1$ for angular exponent three. At 2 the different is $\pi^2$ and $\tau^3(\pi)=\exp(-3\pi_{\mathbf R} i/4)$ by principality. For conductor $f=3$ and the quadratic modification $f=4$, the respective unnormalized sums are
$$
 \sum_{b=0}^{f-3}\sum_{r=0}^3 i^{3r}(-1)^b
 \exp\!\left[-2\pi_{\mathbf R} i\mathrm{Tr}
 \left(\frac{i^{r+1}(1+b\pi^3)}{\pi^{f+2}}\right)\right]
       =-2+2i,\quad 4i .
$$
Here $\pi_{\mathbf R}$ is the real circle constant. For the second row $q(1+\pi^3)=s^{-1}$ and $q(1+4\mathcal O)\subset\Gamma^2$, while $q(\pi)=i$. This verifies the conductor and the unchanged value on $\pi$ for the character with $\rho(s)=-1,\rho(i)=1$. The normalizing multiplier $2^{-f/2}\exp(-3\pi_{\mathbf R} i(f+2)/4)$ gives $-1,+1$. The odd root factors are one. Thus $W(\tau^3)=+1$ and the other level-four ratio has sign $-1$. Using $(-1)^{|S|}=-W(\xi)$ identifies the first two line choices at $\tau^3$ as switched at 2 and 3 respectively. The second level-four ratio is unswitched. This test uses the global sign rule separately from the fixed-vector calculation.

Any common positive rational principal level must be divisible by four by §2 and by three by §4. Both dimensions are positive at 12. Hence the sharpness statement holds for divisibility as well as numerical size. In particular the isolated tensor switched at 2 is already visible at 4.

## 6. Upstairs twists

The special kernel at 2 together with scalar matrices from $T_2(2^k)=\Gamma^{2^{k-2}}$ generates the full principal kernel, since cubing is an automorphism of that pro-2 group. The twist $\eta\circ\det$ must satisfy $\eta^3=\rho_2^{-1}$ there, and this suffices. At 3 the normalized action is already trivial on the full principal kernel, whose determinant is the full corresponding torus kernel by the hyperbolic Levi. Require $\eta$ trivial there. Cubing at 3 is not needed. At all other primes require triviality on the compact determinant group since the fixed line is spherical for the normalized lift. Require trivial infinity component for compact weight zero.

The dyadic prescription extends across the compact abelian torus and meets $\mu_4$ only at identity for $k\ge2$. The value on $i$ can absorb the one rational-unit relation. Consequently the number of extensions is
$$
           \frac{4\cdot2^{k-2}}{4}\,4^j .
$$
Every extension retains the full special fixed space. Distinct twists are distinct by the distinguished singleton. For triples the same index counts determinant characters. At $1,2,3$ the corresponding finite quotient is killed by rational units, using the images of $i$ of order two modulo 2 and four modulo 3 respectively. This verifies in particular the difference between 16 restricted tensors of total dimension 228 and 64 upstairs tensors of total dimension 912 at level 12.

## 7. Reproducible controls

I ran the draft's finite checks and the independent orbit calculation below. The latter uses the generators $\pi e_i,e_1+e_2,e_2+e_3$ for the index-two lattice test, follows each displaced quarter rotation with its return phase, and uses exact fractions. It does not use the draft's Fourier trace projection. The second test checks the predicted return residues on the two outer shells through depth nine. It uses the coordinate norm classes, without enumerating the entire depth-nine space. The Gauss checks are exact in the cyclotomic values.

~~~python
from itertools import product
from collections import Counter
from fractions import Fraction as F

def quarter(q,n=4):
 q*=n
 assert q.denominator%2
 return q.numerator*pow(q.denominator,-1,n)%n
def valuation(x,y):
 return 100 if x==y==0 else ((x*x+y*y)&-(x*x+y*y)).bit_length()-1
def test(k,a):
 # z=(x+iy)/4; impose pairings against pi e_i and e1+e2,e2+e3
 U=[(x,y) for x,y in product(range(4),repeat=2) if valuation(x,y)>=4-k]
 S={z for z in product(U,repeat=3) if all(valuation(x+u,y+v)>=5-k for (x,y),(u,v) in zip(z,z[1:]))}
 out=Counter();orbits=Counter()
 while S:
  z=S.pop(); start=z
  phase=0; j=0; b=None
  while True:
   dx=[F(-2*x-y,5) for x,y in z];dy=[F(x-2*y,5) for x,y in z]
   t=quarter(a*(sum(x*y for x,y in zip(dx,dy))/2-F(sum(x*x+y*y for x,y in z),40)),8)
   if b==None:b=t
   assert b==t
   z1=tuple((-y%4,x) for x,y in z)
   for (x,y),(u,v) in zip(z,z1):
    phase+=F(a*((-y-u)*(x-v)-u*x-v*y),32)
   z=z1;j+=1
   if z==start:break
   S.remove(z)
  h=quarter(phase)
  orbits[b,j,h]+=1
  for r in range(4):
   if (j*r-h)%4==0:out[b,r]+=1
 print(k,a,dict(sorted(orbits.items())),{b:[out[b,r] for r in range(4)] for b in range(8) if any(out[b,r] for r in range(4))})
for k in (2,3,4):
 for a in (1,3):test(k,a)
from itertools import product
def check(k,a):
 mod=2**(k-1)
 allb=set()
 for l in (k-1,k):
  N=2**max(0,(l-3)//2)
  X,Y,D=1,0,1
  for _ in range(N):X,Y,D=-3*X-4*Y,4*X-3*Y,5*D
  m=mod//(N*(2 if l==k-1 else 1))
  assert (Y//(4*N))%4==1
  depth=4+2*(N.bit_length()-1)-l
  V=[(sum(d*d for d in z),t) for z in product(range(2**((l+1)//2)),repeat=2)
     for t in (0,1,2) if sum(d*d for d in z)%4==t]
  def phase(v):
   x,t=v
   return ( -a*(Y//(4*N))*pow(D,-1,m)*x + (m//2)*((t==1 and depth==1) or (t==2 and depth==0)) )%m
  U={phase(v) for v in V if v[1]==1}
  R=U if l==k else {phase(v) for v in V}
  b={(x+y+z)%m for x,y,z in product(U,R,R)}
  print(k,l,N,m,b)
  allb.update(j for j in range(mod) if j%(mod//N) in {(t*mod//(m*N)) for t in b})
 assert allb=={x for x in range(mod) if x%2==0 or x%4==a}
for k in range(5,10):
 for a in (1,3):check(k,a)
import sympy as sp
I=sp.I
for f in (3,4):
    total=0
    for b in range(f-2):
        for r in range(4):
            x=I**(r+1)*(1+b*(1+I)**3)/(1+I)**(f+2)
            tr=2*sp.re(x).expand(complex=True)
            total+=I**(3*r)*(-1)**b*sp.exp(-2*sp.pi*I*tr)
    root=total*sp.exp(-3*sp.pi*I*(f+2)/4)/sp.sqrt(2**f)
    assert sp.simplify(root.expand(complex=True))==(-1)**f
~~~

The computations verify finite phases and combinatorics. The proofs of support, vacuum splitting and the rational Poisson relation are harmonic analysis. The exhaustion and multiplication of actual automorphic copies require the inputs in §1.

[G]: https://github.com/jawest/langlands-atg/blob/ca159f06ddb32ac76213afb4af8b990aa861b76b/research/reductive-reciprocity/FIELD-CUT-GAUSSIAN-LEVEL.md
[W]: https://github.com/jawest/langlands-atg/blob/ca159f06ddb32ac76213afb4af8b990aa861b76b/research/reductive-reciprocity/FIELD-CUT-U3-WU-REFEREE.md
[As]: https://github.com/jawest/langlands-atg/blob/ca159f06ddb32ac76213afb4af8b990aa861b76b/research/reductive-reciprocity/FIELD-CUT-SU3-ASSEMBLY-REFEREE.md
[All]: https://github.com/jawest/langlands-atg/blob/ca159f06ddb32ac76213afb4af8b990aa861b76b/research/reductive-reciprocity/FIELD-CUT-SU3-ALL-SHAPES.md
[I]: https://arxiv.org/pdf/2008.06174v2#page=30
[AG]: https://arxiv.org/pdf/1602.01299#page=15
[GT]: https://arxiv.org/abs/1407.1995
[Wu]: https://arxiv.org/pdf/2104.11954v2#page=9
[JW]: https://arxiv.org/pdf/1409.0767#page=22
[RI]: https://arxiv.org/pdf/2008.06174v2#page=36
[Ha]: https://msp.org/pjm/2017/286-1/pjm-v286-n1-p04-p.pdf#page=12
[BC]: https://www.numdam.org/item/AST_2009__324__R1_0.pdf#page=293
