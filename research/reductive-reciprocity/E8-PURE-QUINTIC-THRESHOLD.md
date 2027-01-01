# The pure quintic: a missing transfer costs ten copies, or sixteen over a unit cyclotomic count

**Conditional threshold, not an occurrence theorem without a bound.** Consider
$$
 K=\mathbf Q(\sqrt[5]{2}),\qquad
 L=K(\zeta_5),\qquad B=\mathbf Q(\zeta_5),\qquad F=\mathbf Q(\sqrt5).
$$
For a full bounded ordinary split $E_8$ position over $\mathbf Q$ with regular root-integral exponents, write $m$ for the pinned discrete counts on restriction. Assume the normalized deck traces and the explicit mixed period input below. Then
$$
 m_K=0\quad\Longrightarrow\quad
 m_L\ge10,\qquad
 m_B=1\ \Longrightarrow\ m_L\ge16\quad\text{under the same absence assumption}.
$$
Neither upper bound needed to apply the contrapositive is known. The cyclotomic count is **not** assumed to be one in the first inequality. Both thresholds are attained in the finite model of the specified tests.

The point is to use the dihedral calculation over the **real quadratic field** and average it against the extra order-four symmetry over the rationals. The count on the order-four fixed field is a trace, not the dimension of its invariant vectors.

## 1. Why the fifth root is different

Eisenstein at 2 and the coprime degrees 5 and 4 give $[L:\mathbf Q]=20$. Labelling the roots by $\mathbf F_5$ gives the affine Galois group $C_5\rtimes C_4$. A generator of the complement fixes the real root and squares to complex conjugation. Its fixed field $K$ has signature $(1,2)$ and prime degree, so it cannot be reached by a tower of quadratic or cubic steps. Over $F$ the extension $L/F$ is dihedral of order ten. Its reflection field $KF$ is quadratic over $K$. Occurrence over $KF$ alone does not descend to $K$.

We give the calculation for any odd prime $p\equiv1\bmod4$ and $G=C_p\rtimes C_4$ acting faithfully by affine permutations of $\mathbf F_p$. Take a Galois closure $L/\mathbf Q$ with that group and complex conjugation an involution. Write
$$
 U=C_p,\quad H=\langle t\rangle=C_4,\quad i=t^2,\quad
 K=L^H,\quad B=L^U,\quad F=L^{U\rtimes\langle i\rangle}.
$$
After conjugating, take $i$ to be complex conjugation. The quadratic field $F$ is totally real. The reflection field $L^{\langle i\rangle}$ is $KF$. Write
$$
           M=m_L,\qquad R=m_B,\qquad x=m_{KF},\qquad h=m_K.
$$

## 2. Exact inputs

1. Use the December manuscripts conditionally. The [totally real result](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L38909-L38923) gives $m_{\mathbf Q}=m_F=1$. Use the [normalized cyclic traces](E8-DECK-TRACE-OBSTRUCTION.md#1-what-the-trace-argument-imports) on the actual deck actions, including order four. In particular on the pinned space $V$ over $L$, nonidentity translations have trace $R$, involutions trace $x$, and order-four elements trace $h$. On the separate space over $B$, both generators and the involution have trace one. No identification of that space with $V^U$ is made.
2. Require $x>0$ on the mixed dihedral step over $F$. See the [support proposal](E8-NATIVE-MIXED-SUPPORT.md). For the numerical test require a $G$-fixed Whittaker vector $w$ and a column $v$ at the reflection $i$, with
$$
       \|w\|^2=M,\qquad w^*v=x,\qquad
       \frac1{|G|-|H|}\sum_{g\notin H} v^*g v=1 .
$$
The last equality is the extra analytic input. It would follow from the cross formula for every transported pair on that polygon, because $H$ is the stabilizer of $i$ under conjugation, and any two distinct reflections generate the dihedral group. See [transport](E8-ROTATION-PERIOD.md) and [mixed normalization](E8-REVERSING-LINE-RATIO.md). For $g$ outside the dihedral subgroup the transport **also acts on the ground field $F$**. It must carry the real slots, sectors, pinning, open tests and common cut, not just the labels of vertices. The source here comes from $\mathbf Q$. Use trace characters from $\mathbf Q$ and a Galois-stable cut. This is an explicit condition, not an application of a split-infinity formula to a reversing place.

Only the average is required. In fact a strict lower bound greater than $4/(p+1)$ for its real part suffices in the proof below. No pairing at the same vertex, invariance of $v$ under $t$, or 3-adic integral normalization is required.

## 3. Proof

Assume $h=0$. Fourier inversion on the cyclic group over $B/\mathbf Q$ gives $R\equiv1\bmod4$ and $R\ge1$. More explicitly the nontrivial character multiplicities are $(R-1)/4$. On restriction of $V$ to $U$, each nontrivial character has multiplicity
$$
                  k=(M-R)/p\ge0,\qquad \dim V^U=R+k .
$$
On $H$, diagonalizing $t$ with traces $h=0,x,0$ on its three nonidentity powers shows $M$ and $x$ are even. Thus $k$ is odd, and $x\ge2$ by support. The trace of $t$ on $V^U$ is zero, since every element of $tU$ has order four. Likewise the trace of $i$ on $V^U$ is $x$. Consequently
$$
             a=\dim V^G=\frac{R+k+x}{4}.
$$
In particular $R+k\ge x$, by the trace bound for $i$ on this space.

The only possibility for $a=1$ is $(R,k,x)=(1,1,2)$, with $M=p+1$. If so, the entire fixed space is the line of $w$. Write $P_G,P_H$ for the orthogonal averages. Removing the terms in $H$ from the total gives
$$
  \frac1{|G|-|H|}\sum_{g\notin H} v^*g v
  =\frac{p\|P_Gv\|^2-\|P_Hv\|^2}{p-1}
  \le \|P_Gv\|^2=\frac{x^2}{M}=\frac4{p+1}<1 .
$$
Here $V^G\subset V^H$. This contradicts the cross input. Hence $a\ge2$. If $R>1$, then $R\ge5$ so $M\ge p+5$. If $R=1$ and $k=1$ then $x\le2$, already excluded. Thus $k\ge3$ and $M\ge3p+1$. This proves the general thresholds and hence the quintic claim.

## 4. Are the bounds sharp for these tests?

Yes. In the table take $h=0$ and write $\chi$ for the character of $H$ mapping $t$ to $\sqrt{-1}$, inflated to $G$. Write $W$ for the sum-zero part of the affine permutation representation on $p$ points, of dimension $p-1$.

| $R$ | $M$ | $x$ | $V$ |
|---|---|---|---|
| 5 | $p+5$ | 2 | $2\mathbf1+2\chi^2+\chi+\chi^{-1}+W$ |
| 1 | $3p+1$ | 4 | $2\mathbf1+2\chi^2+3W$ |

A nonidentity translation has trace $-1$ on $W$ and every nontranslation has trace zero there. The table gives exactly the required traces. On the separate space over $B$ take one trivial line plus $(R-1)/4$ regular copies of $C_4$.

In orthonormal trivial directions $e,e'$ set $w=\sqrt M e$. Let $d_j$ be the projection of coordinate $j$ onto one copy of $W$. Take
$$
 v_j=\frac{x}{\sqrt M}e+
 \sqrt{\frac{x+p-1}{p}-\frac{x^2}{M}}\ e'
           +\sqrt{x-1}\,d_j .
$$
The radicand is positive in both rows for $p\ge5$. Since $d_j^*d_l=\delta_{jl}-1/p$, these vectors even satisfy the full diagonal $x$, cross one and mixed $x$ formulas, with literal affine transport. Take $v$ at the point fixed by $H$. These are models of the listed traces and pairings only, not systems over every intermediate field or automorphic examples.

**First referee target.** In the pure quintic the needed strict lower bound is only $2/3$. Check the sixteen moving terms with the two reversing real places interchanged by $t$, including comparison of the actual upper infinitesimal-fibre classes at finite places. Establishing nonvanishing alone does not give this bound. A separate estimate of $M$ would still be needed for occurrence.
