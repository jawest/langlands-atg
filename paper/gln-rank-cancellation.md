# Removing rank cancellation in the geometric Weil modification

The [all-rank split GLₙ construction](gln-double-modification.md) uses $T=m_J-1$, $T^n=0$, and $R=T^{n-1}$ on the integral minuscule central sheaf. Its digit vanishes when $p\mid n-1$. This can be avoided by changing the polynomial in monodromy. The only exceptional pair for that square-zero strategy, $(n,p)=(3,2)$, admits a modified two-step inverse-image argument even though its integral operator is not square zero.

The geometric input, coefficient-change comparisons and corrected swaps are exactly those of the linked note. The conclusions are about those integral Iwahori perverse objects and their modular regular projections, not an integral quotient equivalence.

## 1. The square-zero replacement

When $p\nmid n-1$, retain $R=T^{n-1}$. Otherwise put $r=n-2$. For odd $p$ use
$$
 R=T^r-\frac r2 T^{r+1},
$$
and for $p=2,\ n\ge5$ use $R=2T^r-rT^{r+1}$. These are integral, square zero since $2r\ge n$, and nonzero after modular regular projection. Their arithmetic weight is $q^r$. To see this, expand $((1+T)^q-1)^r$ through degree $r+1$; the next terms vanish and the quadratic correction exactly cancels $r q^{r-1}\binom q2 T^{r+1}$ against the weight discrepancy. Equivalently this is the truncated $r$-th logarithm power, with a factor of two in the binary case. The direct expansion uses no division by two in the latter case.

The identities underlying the two inverse images in the linked proof only need commuting square-zero operators in the individual legs, their interchange by the corrected swaps, and their arithmetic weight. They do not need the image to be supported at a point. Apply that proof with this $R$ and weight $q^r$; its rank formulas for the *old* initial center are not being applied to the new operator. A nonzero square-zero $R$ on the standard fiber has a pair $z,x$ with $Rz=x$, $Rx=0$. The invariant word submodule on these two letters sees a nonzero correction operator: in odd degree $p$ it sends $z^p$ to the orbit sum of $x^{p-1}z$; at two it sends $zz$ to $xz+zx+xx$. Thus the mixed geometric Hom plane has a block precisely when the arithmetic digit is nonzero. As $r\equiv-1\pmod p$, that is precisely when $q^{p-1}\not\equiv1\pmod{p^2}$.

## 2. The exceptional binary square: integral identities

Now $n=3,p=2$. Keep $R=2T-T^2$, $D=T^2$, so $R^2=4D$, $RD=D^2=0$, and arithmetic transport multiplies $R$ by $q$. Let $C\hookrightarrow X=J\star J\twoheadrightarrow B$ be symmetric tensors and the symmetric quotient, with maps $i,o$. Use
$$
 f=oi,\quad g=oR_1i,\quad a=f-g,\quad
 G=R_1+R_2,\quad M=G+R_1R_2,\quad
 K_0=D_1+D_2+D_1R_2+D_2R_1 .
$$
The corrected swaps give $oR_1i=oR_2i$; $a$ intertwines symmetric polynomials in the leg operators. Put $s:B\to C$ for the ordinary permutation norm, so $as=2-G_B$, $sa=2-G_C$. Since $G^2=4(D_1+D_2)+2R_1R_2$,
$$
 (2-G)(2+M)=4(1-K_0).
$$
The positive-degree operator $K_0$ is nilpotent. Thus
$$
 \Psi=s(2+M_B)(1-K_{0,B})^{-1},
 \qquad a\Psi=\Psi a=4 .
$$
Let $h=oD_1(1+R_2)i$. Direct expansion also gives
$$
 aM_C=M_Ba=2g-4h .
$$
For $\lambda=(1-q)/2$, the transported map $f-qg$ equals
$$
 a\bigl[1+\lambda(M_C+\Psi h)\bigr].
$$
This is an invertible correction on $C$: every added term is induced by sums of positive-total-degree monomials in the nilpotent leg operators and permutation maps. Any sufficiently long product of those terms vanishes.

Crucially $\overline{\Psi h}=0$. In characteristic two put $\bar D_i=\bar R_i$; then $\bar K_0=\bar D_1+\bar D_2$. On the tensor expression for $h$, multiplication by $\bar M (1-\bar K_0)^{-1}$ reduces to $\bar D_1\bar D_2$, since each $\bar D_i$ is square zero. The remaining composite is $s o\bar D_1\bar D_2 i$, zero because the symmetric norm on $C$ acts as 2. The required reduction of the Weil correction is therefore $1+\bar\lambda\bar M_C$, not the identity when $q\equiv3\bmod4$.

## 3. Geometric inverse images in the binary exception

The two centers in $\bar B$ are $S=\operatorname{im}\bar a$ and $K=\ker\bar M_B$; $S\subseteq K$ by the identity for $M_Ba$. They are Weil stable: for $S$, use the displayed invertible comparison, and for $K$, note that $U=1+M$ has arithmetic covariance modulo two since $R_i^2=0\bmod2$ and $q$ is odd. In the first inverse image $\Lambda_E$ for $E=S$ or $K$, $\Psi$ has image in $2C$ since $\bar M_B$ kills $E$. Thus the divided map $V_E=\Psi/2:\Lambda_E\to C$ satisfies $V_Ea_E=a_EV_E=2$. Exactly as in the [general construction](gln-double-modification.md), the next inverse image at $\ker\bar V_E$ equals $aC$; all operations take place on the integral sheaves before projection.

On the rank-three modular standard, $\bar R=-T^2$ is the same operator as $T^2$ in characteristic two. In the divided square, $M_C$ sends the orbit sum of $zy$ to that of $xy$, and $zz$ to $xz+zx+xx$, using $Tz=y,Ty=x,Tx=0$. These images are independent and square to zero. The geometric comparison and its composite with $M_C$ give the mixed Hom plane, with a nontrivial size-two Weil block exactly at $q\equiv3\bmod4$. This is a genuine replacement for the canceled top-power test, not a different interpretation of that test.

## Checks

An independent integer word-basis calculation on the nine tensor words and six symmetric orbits verified $a\Psi=\Psi a=4$, $aM_C=2g-4h$, and evenness of every entry of $\Psi h$. It also checked the transported comparison at $q=1,3,5,7,9,27$. The construction and its base-change scope rest on the integral argument above rather than on these checks.
