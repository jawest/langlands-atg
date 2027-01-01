# A binary tolerance for the fifth-root test

**Finite reduction.** The [pure quintic test](E8-PURE-QUINTIC-THRESHOLD.md) averages sixteen moving pairings. It is enough instead to know the four rotation pairings and a lower bound on **one same-vertex pairing**. This separates the two real places exchanged by the quartic automorphism from the comparisons that change the reflection. No analytic estimate for the new pairing is claimed.

Keep the notation there: $U=C_5=\langle\sigma\rangle$, $H=C_4=\langle t\rangle$, $t\sigma t^{-1}=\sigma^2$ after choosing a generator, and $i=t^2$. The vertex fixed by $i$ is preserved by $t$. Assume the stated deck traces, $x>0$, $\|w\|^2=M$, $w^*v=\|v\|^2=x$ and $w$ fixed. Set
$$
 c=\frac14\sum_{j=1}^4\mathrm{Re}\langle v,\sigma^j v\rangle,
 \qquad b=\mathrm{Re}\langle v,tv\rangle.
$$

**Criterion.** The same lower bounds $M\ge10$ under absence and $M\ge16$ under absence with $R=1$ follow if
$$
                           15 b+24 c>38 .
$$
In particular when $c=1$ it suffices to show $b>14/15$, rather than $b=x=2$ in the critical case. When $tv=v$ there, it suffices that $c>1/3$.

**Proof.** The character calculation of the threshold note leaves just $(M,R,x,h)=(6,1,2,0)$ to exclude below the bounds. In that case $V^U$ has dimension two, $t$ has trace zero on it, and $w$ is fixed, so $t$ negates the orthogonal line to $w$ in $V^U$. With $P$ the average over $U$, which commutes with $t$ because $U$ is normal,
$$
 \|Pv\|^2=(2+4c)/5,\qquad
 \|P(v-tv)\|^2=4\left((2+4c)/5-4/6\right).
$$
But $\|v-tv\|^2=4-2b$ bounds this from above. Rearrangement gives $15b+24c\le38$.

**Sharpness for the listed data.** Write $W$ for the four-dimensional zero-sum permutation representation on the five points. Take a trivial unit vector $e$, a unit vector $e'$ on the character trivial on $U$ and negative at $t$, and one copy of $W$. Let $d_0$ be the projection of the coordinate at the fixed point zero to $W$. Take
$$
 w=\sqrt6 e,\qquad v=\sqrt{2/3}\,e+\sqrt{8/15}\,e'+d_0.
$$
The norm of $v$ squared is $2$, its pairing with $w$ is $2$, and the nonidentity translation pairings are $2/3+8/15-1/5=1$. Since $td_0=d_0$, one gets $b=2/3-8/15+4/5=14/15$. The traces are exactly the critical ones. The strict inequality is necessary for this test.

## Another way to organize the sixteen terms

For $u=P_Hv$ and any nonzero translation $\sigma$, the average of $\langle v,gv\rangle$ outside $H$ equals $\langle u,\sigma u\rangle$. Indeed $H\cap\sigma H\sigma^{-1}=1$ since an affine map fixing two distinct points is the identity. Thus $H\sigma H$ contains sixteen distinct elements and exhausts the complement. This equality alone does not guarantee $u$ is a period vector with a single chart.

The binary route would compare the transported pin-one inputs at the **same** vertex over $\mathbf Q(\sqrt[5]2,\sqrt5)$. The real slots may be interchanged, and one must carry the sector, chart, trace measure and smoothing along with the input. Exact equality of the binary mixed pairing to $x$ would imply $tv=v$ by the norm identity. The tolerance above shows that a weaker bound could work too. The rotation pairings still require the mixed dihedral comparison, and neither bound supplies an upper estimate on $M$.
