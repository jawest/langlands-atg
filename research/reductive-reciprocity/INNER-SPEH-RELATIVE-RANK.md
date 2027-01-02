# A relative cup isomorphism and the exceptional first correction

**Draft for independent review, 2 January 2027.** This strengthens [the one-direction argument](INNER-SPEH-RELATIVE-CUP.md). We retain its notation and hypotheses and now require the signed seed with [the corrected orientations](INNER-SPEH-EXPLICIT-SIGN.md). The two special tame coefficients have valuation one. No higher odd-twist global vanishing is assumed. This is a paper argument, not a Lean certificate.

## What the statement means

The first correction in the even construction is a point of an affine plane. **Exactly one point** should give a second independent everywhere locally split extension at length six. Every other point gives uniqueness up to scaling in every even length. The proof below reduces this to three residual tests according to the twist modulo three. For the exceptional point the first higher test also has a unique exceptional choice. This is not an assertion that all the higher tests vanish simultaneously.

Write $G_3$ for a fixed decomposition group at three, $G=G_{\mathbf Q,S}$ and $W$ for the trace-zero adjoint. Set
$$
 B_n=\ker\left(H^1(G,W(2n))\to\bigoplus_{q=5,17}H^1(\mathbf Q_q,W(2n))\right),
 \qquad c=\kappa_{17}-\frac{\log_3(17)}{\log_3(5)}\kappa_5 .
$$
Choose $c$ integral and identically zero at three. Use cohomology relative to $G_3$, i.e. the shifted mapping cone of restriction. Since $c_3=0$, a class $y$ gives the relative class of $(y\smile c,0)$; it vanishes exactly when $dz=-y\smile c$ has a primitive locally a coboundary at three.

**Proposition.** For every $n\ge1$ the map
$$
 B_n\longrightarrow H^2(G,G_3;W(2n+1)),\qquad y\longmapsto[(y\smile c,0)]
 \tag{1}
$$
is an isomorphism.

For the source use [§§3–5 of the paper](jl-monodromy/jl-monodromy.pdf) and Euler characteristic: dimension four minus two at $n=1$, dimension two with zero local targets thereafter. For the target the residual injection at three applies to every odd twist; local $h^1=3$, $h^2=0$ by duality and global $h^1=1+h^2$ by oddness and Euler characteristic. The relative exact sequence therefore gives dimension two. It suffices to prove injectivity.

## 1. Two integral directions

Use $R,S_0$ for the rotation and reflection matrices of the signed seed, and order the axes $S_0,RS_0,R$. Put $u^2=-2$, $i^2=-1$, $t=u/i$, $w=\sqrt3\,t$, $W_0=w/u$, $\pi=iw$, $\zeta=(-1+W_0)/2$. Use $i=-2$, $w=-1$ in the residue field at five. Write $H_5=jR$ for $j^2=-1$ in the **coefficient** residue field, and $H_{17}=RS_0$. Each $H_q$ means the ordered diagonal $\mathrm{diag}(1,-1)$ in the corresponding special basis. The tame derivatives in these conventions are
$$
 T_5=jS_0-RS_0,\qquad T_{17}=-j(S_0+R).
$$
Here at three on inertia with $\varepsilon=4\bmod9$, the Kummer value of the middle product is one, so its coefficient in the derivative is $1/2$, not one.

Let $b_{q,n}$ be integral classes with restriction $(\rho_{2n}-1)H_q/3$ at $q$ and zero at the other special place. They exist by the [integral restriction argument](INNER-SPEH-RELATIVE-CUP.md#1-an-integral-class-with-rationally-trivial-local-images): each local torsion group has length one because the tame coefficient has valuation one, and the off-diagonal Frobenius differences are units. For $n=1$ the global and combined local integral groups have reductions of dimension four; for $n>1$ both reductions have dimension two. Residual restriction is injective, hence integral restriction is onto. Independent residual images make these a rational basis of $B_n$.

Write $k=n\bmod3$. In the six coordinates of §9.1 the reductions are
$$
\begin{array}{c|ccc}
 &S_0&RS_0&R\\ \hline
 b_{5,n}&(j,0)&(1/2,1/2)&(kj,0)\\
 b_{17,n}&(0,-j)&(0,0)&(0,j).
\end{array}
\tag{2}
$$
Indeed $[T_q,H_q]=-2T_q=T_q$ residually. Only the diagonal reading at five changes: $(5^{2n}-1)/3\equiv-k$, whereas $(17^{2n}-1)/3\equiv0$.

Suppose $y=a b_{5,n}+b b_{17,n}$ has zero image in (1). If nonzero, scale so $a,b$ are integral and not both divisible by three. Subtract a global coboundary from the primitive $z$ to make $z_3=0$. The minimal-denominator argument of §9.5 gives $z$ integral: any first nonzero scaled reduction would be a cocycle zero at three, thus a coboundary with invariant primitive there, impossible.

## 2. The three readings

Normalize $c$ locally to be zero at arithmetic Frobenius $\Phi_q$ and use the indicated representatives of $y$ locally. Use tame generators $\tau_q$ with uniformizer Kummer value one. We will establish the following table for $\bar z$, with column weights $\bar a,\bar b$. Projections are in the corresponding ordered Frobenius basis.
$$
\begin{array}{c|cc}
 & b_{5,n} & b_{17,n}\\ \hline
 \Phi_5\text{ lower}&0&(-jS_0)_{\rm lower}\\
 \tau_5\text{ diagonal}&0&H_5\\
 \Phi_{17}\text{ lower}&(j(S_0-kR)/2)_{\rm lower}&0 .
\end{array}
\tag{3}
$$

**Representatives matter.** First put $c'=c+de$ locally, then $y'=y+dA$. The change to the primitive is
$$
 z'(g)-z(g)=y(g)\varepsilon(g)e-Ac'(g).
$$
The first adjustment is integral since $q-1$ is a unit. On $\Phi_q^2$ the first term has zero residual off-diagonal part because Frobenius acts by minus one there on the input; the second is zero. At $\tau_5$ the first term has zero residual diagonal and $c'(\tau_5)$ is divisible by three. Thus these readings on the square and inertia are unchanged. Only **after** this normalization do we divide by two to pass from the square to Frobenius: the output off-diagonal action is trivial and the differential on $(\Phi_q,\Phi_q)$ vanishes. Two normalized global residual primitives differ by a coboundary by injection at three. Such coboundaries do not affect the readings.

**Cubic recipe.** For an input $[\alpha]=\alpha/\bar\alpha$ take $A^3=N(\alpha)\alpha$, $AB=N(\alpha)$, and $\theta_l=\zeta^l A+\zeta^{-l}B$. Use the [weighted cochain](INNER-SPEH-RELATIVE-CUP.md#3-a-cochain-on-the-whole-absolute-group) for $x_l=f(\theta_l)$ in this order. Its differential is $r\smile\bar c$ for the translation character $r$ of the three roots. The ratio input is $2r$ since $A/B$ is its cube root (check after the prime-to-three base change adjoining the quadratic radicals). Thus the differential is exactly $-2r\smile\bar c$. For $x,y',z'$ the three values in order, read the class of $z'/y'$ over the splitting field. At each special prime the Frobenius square fixes the roots for the two off-diagonal axes: the associated permutations are reflections. Cyclic reordering adds a multiple of the norm Kummer cocycle, zero on this square.

For the 5-direction the three rows in (2) use the following data. $T,P,N$ are the elementary symmetric functions of $x,y',z'$ and $D=(x-y')(y'-z')(z'-x)$.

| $\alpha$ | polynomial | $f(X)$ | $(T,P,N)$ | $D$ |
|---|---|---|---|---|
| $2+i$ | $X^3-15X-20$ | $13+6X-2X^2$ | $(-21,27,17)$ | $-480\sqrt3$ |
| $17+7w$ | $X^3+15X+170$ | $6+X$ | $(18,123,136)$ | $-630u$ |
| $1+t$ | $X^3+3X+2$ | $5-X+X^2$ | $(9,21,17)$ | $12\pi$ |

**Ramification at seven.** The norms are supported in $S$, but the middle polynomial discriminant is $-793800=-2\cdot630^2$, divisible by seven. This is an index factor, not field ramification. Indeed put $Y=-\theta$ for a middle root and $Z=(Y^2+3Y+3)/7$. Then $Y^3+15Y-170=0$ and $Z^3+3Z^2-27Z-109=0$. The integral triple $1,Y,Z$ has discriminant $-793800/7^2=-16200$, a unit at seven. Hence the field and its normal closure are unramified there. The conjugates of $6-Y$ are units there by the norm $136$; their cube roots give unramified extensions since three is invertible at seven. No other prime outside $S$ divides the polynomial discriminants or the norms.

The middle ratio is the product of the two middle ratios in §9.1. To reproduce signs, the original Vandermonde is $-3W_0(A^3-B^3)$; for $f=a+bX+cX^2$ multiply by the norm of $b-c\theta$.

At three take $C^3=N$ with $C=590,451,590\bmod729$. The [Hilbert 90 expression](INNER-SPEH-CUBIC-WITNESSES.md#2-a-cube-test-at-three-without-a-choice-of-sign) represents the ratio by
$$
              (TP+9N+6CP+6TC^2-D)/(2N).
$$
The rational numerators using these representatives are $-43765434,22303584,18872082$. On the outer axes they are divisible by 27 and $D$ has uniformizer valuation three. Dividing by the cube of the quadratic uniformizer leaves a rational unit times a factor congruent to one modulo the cube of the uniformizer. For $d=3,-6$ the latter factor is $1+3b\sqrt d$ modulo nine. This is a cube there since $(1+v\sqrt d)^3\equiv1+6v\sqrt d$ modulo nine for integral $v$. Lift using the logarithm on $1+3\mathcal O$. The rational factor contributes nothing to the anti-invariant class. Restriction to the cyclic cubic algebra detects classes here as in the worksheet.

On the split middle axis use $u=5\bmod27$. The expression has valuation two with unit part
$$
                 (22303584/9+70u)/272\equiv8\bmod9.
$$
The denominator $272$ is essential. Correct by $[1+u][3+2u]=[-1+5u]$: its factors divided by three and one respectively have unit parts 4 and 2 modulo nine, so the new valuation is three and the new unit is $1\bmod9$. The opposite embedding follows by inversion of the class. This proves normalization at three, since one split component suffices, and the cyclic cubic step cannot introduce cube roots of unity. The correction uses only primes over 3 and 17 and reduces to one at five.

At five the first two cubics are Eisenstein and their norm elements reduce to nonzero constants, giving trivial conjugate ratios in the residue field. The last cubic is unramified there with unit norm element. This gives the two zeros in column one at five. At seventeen put $u=7,i=-4,t=11$. Cyclically order so the term divisible by 17 comes first. The last two residues and the 96th power of their quotient in $\mathbf F_{17}[W_0]$ are

| Axis | $y'$ | $z'$ | $(z'/y')^{96}$ |
|---|---|---|---|
| $S_0$ | $15+6W_0$ | $15+11W_0$ | $8+9W_0=\zeta$ |
| $R$ | $13+8W_0$ | $13+9W_0$ | $8+8W_0=\zeta^{-1}$ |

The displayed Vandermondes fix the order. Multiplying by (2) gives the last entry of column one after division by two.

For the 17-direction use the two [cubic witnesses](INNER-SPEH-CUBIC-WITNESSES.md) with $\alpha=4+i,5+2t$. In the present orientation their original Vandermondes are $-102\sqrt3,204\pi$. Thus the second correction is **the inverse** of the worksheet's convention, namely $[5+4\pi]/[1+2\pi]$. Both cube tests at seventeen are unchanged. At five take $W_0^2=2$, $u=2W_0$, $\pi=2$. The first cubic has ordered roots $2,-1+3W_0,-1-3W_0$; the ratio of the last to the second has eighth power $2+2W_0=\zeta^2$. This gives $-jS_0$ after division by two. For the other axis the norm element is a unit and the correcting ratio has valuation $-2$, giving the diagonal $jR$. This proves (3).

## 3. The minor

At five the normalized local cocycle $z+(aH_5/3)c$ equals $(\rho_{2n+1}-1)v$ because the rational local first cohomology vanishes by duality. The diagonal tame entry gives integrality of $3v_{21}$ since the seed tame coefficient has valuation one. Let $V$ be the reduction of this lower entry, viewed as a lower matrix unit times its coefficient. Comparing Frobenius and inertia gives
$$
 -kV=(-\bar b jS_0)_{\rm lower},\qquad
 [T_5,V]_{\rm diag}=(\bar b-\bar a)H_5.
$$
Indeed the lower Frobenius factor minus one is $5^{2n}-1$, and $c(\tau_5)/3\equiv-1$ since $\log_3(17)/9$ and $\log_3(5)/3$ both reduce to one. In the inertia equation only the lower entry contributes to the diagonal defect.

At seventeen the corresponding local primitive satisfies $t_{17}v_{21}\in b/3+\mathcal O$, so $9v_{21}$ is integral. The lower Frobenius defect is $(17^{2n}-1)v_{21}$ with multiplier of valuation $2+v_3(n)$. In particular for unit $k$ the defect is a unit exactly when $b$ is a unit.

* $k=1$: the equations at five give $V=(\bar b jS_0)_{\rm lower}$ and $\bar a=0$, using $[jS_0-RS_0,jS_0]=H_5$ in characteristic three. At seventeen (3) now forces $\bar b=0$.
* $k=-1$: the only possible contribution at seventeen is proportional to $S_0+R$, upper in that basis. Thus $\bar b=0$, and the equations at five give $\bar a=0$.
* $k=0$: the first equation at five forces $\bar b=0$. At seventeen the multiplier is divisible by 27, so the remaining reading $\bar a(jS_0/2)_{\rm lower}$ is zero. This forces $\bar a=0$.

All cases contradict primitive scaling. This proves (1).

## 4. Consequences

For $n=1$ the affine map on first corrections with local coordinates $(1,1)$ has invertible linear part. Its unique zero is $Y_{\rm exc}$. By the [list criterion](INNER-SPEH-LOCAL-SPLITTING.md), all other points have only the constant list at every length, while this point gives $C_2=E^2$.

Fix a representative $Y$ of this zero. Write $X=x^2$ and $F=1+YX+F_2X^2$ modulo $X^3$, $K=F_2-Y^2/2$. The determinant makes $K$ trace-free and $dK=-[Y\smile Y]/2$, where brackets are commutators of the two cup factors. For the antisymmetric list $(1,0,-1)$ use the diagonal matrix $D_0$ with these entries, and let $L$ shift forward. Look for a positive cocycle $cD_0+Lz+L^2w'$ zero at three. Conjugation gives
$$
 FD_0F^{-1}=D_0+LY+2L^2K,\qquad F(Lz)F^{-1}=Lz+L^2[Y,z].
$$
With the twists implicit this requires $dz=-Y\smile c$, $dw'=-2K\smile c-[Y\smile z]$. The first has a solution zero at three, unique in that normalization by the residual injection and absence of invariants. The second defines a relative obstruction in twist five (the cocycle equation follows by applying the differential). Varying $K$ by $h\in H^1(G,W(4))$ varies it by twice (1) for $n=2$. At two there is no additional first-cohomology obstruction. Thus exactly one second correction class kills it. The palindrome lifting argument in the list criterion gives
$$
 C_3=E^3\ \text{there},\qquad C_3=\{(a,b,a):a,b\in E\}\ \text{otherwise}.
$$
Uniqueness of correction classes is modulo the changes of basis of the polynomial tower. This determines the first two choices; it does not settle higher endpoint-zero obstructions.
