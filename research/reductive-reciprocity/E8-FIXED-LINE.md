# Which fixed line matters for the seventh root of two?

## Conclusion

Let $K=\mathbf Q(\sqrt[7]2)$, $B=\mathbf Q(\zeta_7)$, $F=B^+$, $J=\mathbf Q(\sqrt{-7})$ and $L=KB$. Consider a full, bounded ordinary split $E_8$ position over $\mathbf Q$, regular root-integral, with the conditional comparison hypotheses below.

There is a pitfall in weakening the fixed-line criterion. **Even exact collinearity of the averaged quadratic period over $L$ with the Whittaker vector is compatible with absence over $K$.** One example has $(m_L,m_B,m_{KF})=(75,5,15)$. It extends to the scalar auxiliary-field tests on every number field.

A repair uses just two quadratic periods. Let $s_L$ be the squared norm of the normalized $KF$-period on deck-fixed embeddings over $L$ with identically zero global Whittaker functional. Let $s_B$ be the analogous square for the $F$-period over $B$, allowing **all** Whittaker-zero embeddings there. Section 1 specifies the normalization. Then for every $\lambda\ge0$,
$$
 m_K=0\quad\Longrightarrow\quad
 s_L+\lambda s_B\ \ge\ \min\{5/7,4\lambda/5\}.
 \tag{1}
$$
Both branches are sharp for the comparison data. In particular it suffices for occurrence to prove the single estimate
$$
                     28s_L+25s_B<20.                 \tag{2}
$$
No bound on the dimension of either kernel is required. Section 4 gives a variational formula for this scalar in the full automorphic $L^2$ spaces using ordinary translates, one Whittaker relation per field and truncated integrals. It eliminates unknown spectral projectors from the estimate. **I have no proof of (2) for the actual source.** The threshold, the obstruction to a one-period argument and the variational reduction are conditional results.

## 1. Inputs and normalization

Use the fields and pairing laws of [Seventh-root threshold, §§1–4](https://github.com/jawest/langlands-atg/blob/4db79326ab64f9122d1655d662d17ea9b2f3cb01/research/reductive-reciprocity/E8-SEVENTH-ROOT-THRESHOLD.md), together with the ordinary quadratic column for $B/F$. Write
$$
 M=m_L,\quad R=m_B,\quad x=m_{KF},\quad h=m_K.
$$
Eisenstein and the coprime degrees give $G=\mathrm{Gal}(L/\mathbf Q)=U\rtimes H$ acting on seven roots, $U=C_7$ by translations and $H=\langle t\rangle=C_6$ by multipliers. The reflection $i=t^3$ fixes $KF$. Assume genuine unitary deck actions on pinned multiplicity spaces, cyclic traces equal to counts on the fixed fields, and $m_F=m_{\mathbf Q}=1$.

For $(E,P)=(L,KF),(B,F)$ take one isolating pin-one input $f$ and vertex sector with period $\ell_P$. Use a stable common cut, spherical units outside it, trace characters and the local Whittaker product $W_E$ inside. Write $D_E=r_E A_E^\Sigma$ for the component product times the partial adjoint value at one. On the pinned isotype $V_E\otimes\pi_E$ take
$$
 \mathscr W_E=w_{0,E}^*\otimes W_E,\qquad
 w_E=\sqrt{D_E}\,w_{0,E},\qquad
 v_E=\frac{D_P}{\sqrt{D_E}}(1\otimes W_E\pi_E(f))\ell_P^* .
$$
The last formula includes projection to the spherical slots outside the cut. Assume
$$
 \|w_E\|^2=m_E,\qquad \|v_E\|^2=\langle w_E,v_E\rangle=m_P.
$$
On $L$ assume $w_L$ fixed, $v_L$ fixed by $H$, $x>0$ and $\langle v_L,gv_L\rangle=1$ outside $H$. We need no transport of $v_B$ by the cubic quotient.

These arithmetic inputs are conditional on the December manuscripts. See [XXVI.A, cyclic return](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10940-L10981), [real multiplicity](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L38909-L38923), [period definitions](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39120-L39190), [column normalization](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39730-L39805), and [XXII, cut square and mixed comparison](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L134653-L134760). XXVI.A imposes split infinite places for the odd polygon. Here the moving law with reversing real slots is expressly an additional input from the threshold argument.

Identify vectors in $V_E$ with bounded intertwining embeddings, with their operator norm, including the zero map. A vector kills the global Whittaker functional precisely when it is orthogonal to $w_E$. Put
$$
 Z_L=V_L^G\cap w_L^\perp,\quad Z_B=w_B^\perp,\qquad
 s_E=\sup_{z\in Z_E,\ \|z\|\le1}|\langle z,v_E\rangle|^2 .
$$
Averaging over seven cosets gives
$$
 s_L=\frac{x+6}{7}-\frac{x^2}{M},\qquad s_B=1-\frac1R.      \tag{3}
$$
The first term of $s_L$ is the square of the mean of seven columns. The subtracted term is its squared projection onto $w_L$. Equality in the corresponding Cauchy inequality means **that mean** lies on the line. The reverse inference to $\dim V_L^G=1$ in the equality wording of the threshold note §3 fails. Its Theorem 3 only needs the valid forward implication.

## 2. Proof of the sharp bound

Suppose $h=0$. The cubic $KF/K$ gives $x=3d$ with $d\ge1$ by averaging its character. The involution on $B$ has trace one, hence $R$ is positive odd. Fourier inversion on $U$ gives the multiplicity $b=(M-R)/7$ of each nontrivial character and
$$
 S=\dim V_L^U=R+b,\qquad M=R+7b .
$$
The six nontrivial eigenspaces are freely permuted by $H$, so they contribute zero to the reflection trace. Thus $S\ge x$ and $S\equiv x\bmod 2$. Also $b>0$, since otherwise all translated columns would be equal. In particular
$$
 M\ge21d-6R.
$$
The following three bounds suffice.

* If $R=1$ and $d\ge2$, substitute $M\ge21d-6$ into (3). This gives $(108d-36)/(147d-42)\ge5/7$. For $d=1$, $b\ge2$ and $M\ge15$, but $b=2$ would give $S=x=3$. Then $i$ acts trivially on $V_L^U$, and $t$ acts through $C_3$ with trace zero. Its fixed space is a line. This forces $s_L=0$, impossible at $M=15$. Thus $b\ge4$ by parity and $s_L\ge9/7-9/29>5/7$.
* If $R=3$ and $d\ge2$, use $M\ge21d-18$ to obtain $(72d-108)/(147d-126)\ge3/14$. For $d=1$, $b$ is positive even and $M\ge17$, giving $s_L\ge90/119>3/14$.
* If $R\ge5$, then $s_B\ge4/5$.

At $\lambda=25/28$ the first and third bounds give $5/7$ and the middle gives $3/14+(2/3)(25/28)>5/7$. Nonnegativity and linear interpolation from $\lambda=0$ prove (1) for all weights.

## 3. Falsification and auxiliary fields

For each row the source is absent in the model. The first four are the odd and even minima with unrestricted $R$ and with $R=1$ from [Safe-prime spectrum](https://github.com/jawest/langlands-atg/blob/a6c2c0d22ddef22b524b1a1295fc277d7e70366e/research/reductive-reciprocity/E8-SAFE-PRIME-SPECTRUM.md). The last two attain the middle bound and the zero-excess endpoint respectively.

| $M$ | $R$ | $x$ | $b$ | $s_L$ | $s_B$ |
|---:|---:|---:|---:|---:|---:|
|17|3|3|2|$90/119$|$2/3$|
|22|15|6|1|$6/77$|$14/15$|
|29|1|3|4|$198/203$|0|
|36|1|6|5|$5/7$|0|
|24|3|6|3|$3/14$|$2/3$|
|75|5|15|10|0|$4/5$|

Here is a direct construction. Put $c=(R+b-3d)/2$. On $V_L^U$ take per-character multiplicities $(c+d,c,d,0)$ for orders $(1,2,3,6)$ of $H$. Add $b$ copies of the augmentation representation on seven points. The nontranslation traces for orders $2,3,6$ are $3d,2c,0$, and the nonidentity translation trace is $R$. For orthonormal trivial directions $e_0,e_1$ and the projected point vectors $u_j$ in one augmentation copy take
$$
 w_L=\sqrt M e_0,\qquad
 v_j=\frac{x}{\sqrt M}e_0+\sqrt{s_L}e_1+\sqrt{x-1}\,u_j .
$$
The identity $\langle u_j,u_k\rangle=\delta_{jk}-1/7$ verifies all pairings. At 75 the invariant dimension is five, the mean is proportional to $w_L$, and no invariant Whittaker-zero vector sees the column.

At $B$ take a trivial line plus $(R-1)/2$ regular copies of $H/C_3$, and use the same involution model at $J$, so $m_J=R$. Choose a unit trivial column $v_B$ and $w_B=v_B+\sqrt{R-1}\,e'$ with a second orthogonal trivial direction when needed. Over $KF,KJ$ use respectively $d,c$ regular copies of $C_3,C_2$. Give $K$ zero and $F,\mathbf Q$ trivial lines. In particular a positive count over $KF$ can coexist with trace zero down to $K$.

The extension of [Septic drop, §4](https://github.com/jawest/langlands-atg/blob/a6c2c0d22ddef22b524b1a1295fc277d7e70366e/research/reductive-reciprocity/E8-SEPTIC-DROP.md) works here even when $c=0$. Assign each finite field $T$ the data at $T\cap L$, transported by the normalizer quotient of $D=\mathrm{Gal}(L/(T\cap L))$. Indeed subgroups containing $U$ come from the cyclic quotient, and any nontrivial subgroup disjoint from $U$ fixes a unique point with normalizer its point stabilizer. Automorphisms of $T$ act on the intersection. Taking fixed fields there commutes with intersection, proving all cyclic traces. Totally real intersections lie in $F$ since the reflections generate $U\rtimes C_2$. For involutions with trivial image take the Whittaker vector as column, for reflections use the displayed columns, for $B,J$ use the unit column, and for $KJ$ zero. These exhaust the images. Two distinct reflections generate the subgroup fixing $F$, and all other pairs reduce to a single image or the identity. Thus every pair gives the count of the joint fixed field. Rescaling each column by $\sqrt{D_E}/D_P$ and each Whittaker vector by $1/\sqrt{D_E}$ gives the raw singleton scalar identities for any consistent positive adjoint factors. Repetition over auxiliary fields alone does not force orthogonality between copies of the same column.

## 4. A test in the full automorphic Hilbert space

Here is a way to attack (2) without decomposing the complement of the Whittaker line. It replaces the spectral quantity by an infimum over **finite sums of translates**. The argument uses the operator norm of an embedding, which is why no dimension factor occurs.

Fix a field $E$ from §1. Write $\mathcal H=L^2(E_8(E)\backslash E_8(\mathbf A_E))$ in the cut measure, with right action $\rho$, and $\mathcal P$ for the pinned irreducible unitary space with action $\pi$. For $L$ include the deck operators on both spaces, using the normalized local action on $\mathcal P$. For $B$ use only the adelic group. Denote the resulting group by $\Gamma$. Assume the pinned isotype in $\mathcal H$ is the discrete one used in the comparison. Equivalently for this argument, every bounded intertwiner from $\mathcal P$ has range in that isotype, as follows from irreducibility since a nonzero such map is a scalar times an isometry.

Use inner products linear in the second entry. For $a\in\mathcal P$, $Y\in\mathcal H$ use the symbol $[a,Y]=a\otimes\bar Y$ with pairing $\langle Y,Ia\rangle$ against a bounded operator $I:\mathcal P\to\mathcal H$. For each finite tensor $Q$ define
$$
 \nu(Q)=\inf\left\{\sum_j\|a_j\|\|Y_j\|:
      Q=\sum_j[a_j,Y_j]+N\right\},
$$
where $N$ is any finite linear combination of
$$
 [\pi(g)a,\rho(g)Y]-[a,Y]\quad(g\in\Gamma),
 \qquad [a_*,Y_*].
$$
The final symbol is just **one** extra relation. Choose smooth compact convolution $k$ and $a_*$ with spherical slots off the cut such that $W_E\pi(k)a_*\ne0$. Such a choice follows by smoothing a nonzero test against an approximate identity, using hyperspecial units outside the cut. Define $Y_*$ by
$$
 \langle Y_*,u\rangle=\mathscr W_E(\rho(k)u).
$$
This vector is in $\mathcal H$ because the unipotent quotient is compact and smoothing makes the integral a bounded functional. Concretely it is the adjoint convolution of the character measure on that quotient, periodized on the automorphic quotient. For an intertwiner the last relation sets its Whittaker coefficient to zero, by the factorization in §1.

**Duality.** The infimum is the norm modulo the closed span of the relations in the projective tensor completion. Taking closure does not change the infimum. A bounded functional on the tensor product is exactly a bounded sesquilinear form, hence a bounded operator $I$ as above, with equal norm by testing simple tensors. The translate relations say $\rho(g)^{-1}I\pi(g)=I$. For $L$ this includes precisely the fixed condition on the multiplicity vector. The last relation selects $Z_E$. Conversely every element of $Z_E$ annihilates all relations. Hahn–Banach on the quotient therefore gives
$$
             \nu(Q)=\sup_{I\in Z_E,\ \|I\|\le1}|Q(I)|.
 \tag{4}
$$
This proof also explains why using Hilbert tensor norm here would be dangerous. Its dual would require Hilbert–Schmidt operators and would lose the infinite-dimensional isometries.

**Input tensor.** Let $a_f$ represent the functional $W_E\pi(f)$ by $\langle a_f,u\rangle$, including the spherical projection outside the cut. Use the smoothing convention of [XXVI.A, lines 39164–39183](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39164-L39183). Assume this smoothed functional is bounded and $a_f$ smooth, as for compact smooth convolution of a distribution vector. Let $\ell_{P,T}$ be the vertex integral restricted to compact truncations exhausting its domain. For a smooth compact approximate identity $k_n$ define
$$
 \langle Y_{T,n},u\rangle=\ell_{P,T}(\rho(k_n)u).
$$
Each vector is again given by convolving a compactly supported measure, so finite sums in the infimum only require Hilbert norms, translations and these integrals. For smooth embeddings use convergence of the truncated vertex integrals on the chosen vectors to the period defining the column. This convergence is needed here, or one must use the actual regularizing limit in place of the truncations. See the compact truncation passage in [XXII, lines 134833–134858](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L134833-L134858).

Equation (4) now gives the exact scalar
$$
 \sqrt{s_E}=\frac{D_P}{\sqrt{D_E}}
     \lim_{T\to\infty}\lim_{n\to\infty}\nu([a_f,Y_{T,n}]).
 \tag{5}
$$
Indeed the pairing is $\ell_{P,T}(I\pi(k_n)a_f)$, which first tends to $\ell_{P,T}(Ia_f)$ by smooth convergence on compacta. Then take the vertex limit. Both limits on the finite-dimensional space $Z_E$ are uniform on its unit ball by checking a basis. The resulting functional agrees with the column up to complex conjugation and the specified scalar. This proves (5) without interchanging an infinite spectral sum with the period.

In practical terms one can try to subtract translates and the single Whittaker relation in each field, leaving sums of products of norms bounded, after scaling and taking successive upper limits, by $u_L,u_B$ with $28u_L^2+25u_B^2<20$. This would prove occurrence. A small value at one truncation without tail control is insufficient. The formula avoids the unknown multiplicities in the **inputs** to this minimization. It supplies no rate of approximation.

## 5. Why the mixed formula does not finish the estimate

[XXII, Theorem 254.2](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L134744-L134760) allows arbitrary compact smooth tests and separation of lower pins. Its upper contraction still has the global Whittaker functional on the left. For any embedding in $Z_E$, every adelic translate stays in the same copy and every such contraction vanishes on that copy. The distinction between local genericity and nonvanishing on some copy is explicit in [XXII, lines 116700–116746](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L116700-L116746). The [spectral separation argument](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L134791-L134893) isolates isotypes. Operators from the adelic group algebra act identically on equivalent copies, so improving that separation alone cannot select a second embedding. Likewise a twisted cyclic trace measures a character value, while a fixed dimension averages the whole character.

The remaining question is quantitative. Can one bound the two distances in (5) by explicit period identities or estimates on the automorphic quotient? The examples in §3 rule out a proof from the listed scalar comparisons alone. They provide no automorphic counterexample, and no claim is made that the full December manuscripts reduce to those comparisons.

