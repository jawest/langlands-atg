# Two cubic norm witnesses for the length-six test

**Arithmetic worksheet, 2 January 2027. Draft for review.** This isolates the numerical part of the proposed [relative cup test](INNER-SPEH-LOCAL-SPLITTING.md#the-first-test-is-a-relative-cup). It does not, by itself, prove that a normalized Galois cochain exists or that the test is nonzero. The purpose is to make the two orientations and the auxiliary prime independently checkable.

## 1. The data

Write $\pi^2=d$. Take the three roots $\theta_0,\theta_1,\theta_2$ of $X^3-51X-B$ in cyclic order and write $(x,y,z)$ for their images under $f$.

| $d$ | $B$ | $f(X)$ | $T=x+y+z$ | $P=xy+yz+zx$ | $N=xyz$ |
|---:|---:|---|---:|---:|---:|
| 3 | 136 | $X$ | 0 | −51 | $136=17\cdot 2^3$ |
| −6 | 170 | $3X^2-19X-51$ | 153 | 10659 | $22627=17\cdot11^3$ |

Both cubics are Eisenstein at 17. Their discriminants $4\cdot51^3-27B^2$ are $102^2\cdot3$ and $204^2(-6)$. Thus the splitting fields are cyclic cubic over their respective quadratic fields. The two Cardano radicands in each row are $17(4\pm i)$ and $17(5\pm2\sqrt2)$, respectively: their product is $17^3$ and their sum is $B$. Take cube roots with product 17.

Here and below $D=(x-y)(y-z)(z-x)$. To reproduce the table form
$$
 M=\begin{pmatrix}0&0&B\\1&0&51\\0&1&0\end{pmatrix},
 \quad A=f(M),\qquad
 (T,P,N)=\left(\mathrm{tr}(A),\frac{\mathrm{tr}(A)^2-\mathrm{tr}(A^2)}2,\det A\right).
$$
In the second row the oriented discriminant factor changes by $\det(-19I-3M)=-2728$: each difference $f(\theta_i)-f(\theta_j)$ is the corresponding root difference times $-19-3\theta_k$.

## 2. A cube test at three, without a choice of sign

Take $C^3=N$ in $\mathbf Q_3$; the two residues $C=451,658\bmod729$ work in order. Indeed $C^3-N$ is zero modulo 2187 and the derivative has valuation one, so Hensel lifting preserves the stated residues. Put
$$
 h=1+C/z+y/C,\qquad R=TP+9N+6CP+6TC^2 .
$$
Expanding and using $xyz=C^3$ gives
$$
 h^3 z/y=(R-D)/(2N).
$$
In particular this value belongs to the quadratic completion. The following table gives a direct cube witness for **both** orientations. Set $D=\delta A_0\pi$ with $\delta=\pm1$ and $A_0$ the positive integer indicated. Divide the displayed value by the cube $\pi^3$ and reduce the resulting unit modulo 9.

| $d$ | $A_0$ | $\delta$ | $(R-D)/(2N\pi^3)\bmod 9$ | cube root modulo 9 |
|---:|---:|---:|---|---|
| 3 | 102 | +1 | $1+6\pi$ | $1+\pi$ |
| 3 | 102 | −1 | $8+6\pi$ | $2+\pi$ |
| −6 | 556512 | +1 | $8+3\pi$ | $2+2\pi$ |
| −6 | 556512 | −1 | $1+3\pi$ | $1+2\pi$ |

To reproduce the fourth column use
$$
 \frac{-\delta A_0/d+(R/d^2)\pi}{2N}.
$$
With the integer representatives for $C$, the values of $R$ are $-136782$ and $441377154$. In the second row compute $R/d^2$ as $(R/9)/4$, with $4^{-1}=7\bmod9$. Replacing $C$ by its lift changes nothing in the table. All four entries are units, so $h\ne0$. Congruence to a unit cube modulo 9 implies cubeness: the 3-adic logarithm on $1+3\mathcal O$ carries its cubes onto $9\mathcal O$. Thus $z/y$ is a cube in the cubic algebra over the quadratic completion at three. In both rows restriction of ordinary Kummer classes from the quadratic completion to this cyclic cubic algebra is injective. Indeed neither quadratic completion contains $\mu_3$ (the square classes of $d$ and $-3$ are different). A noncube acquiring a cube root in a cyclic cubic extension would generate that extension and, by normality, force it to contain $\mu_3$, impossible by degree. A split cubic algebra is immediate. This injectivity applies to classes, not arbitrary cochains.

## 3. The orientation at eleven

Only the second row needs this correction. Write $[a+b\pi]=(a+b\pi)/(a-b\pi)$. Order the three roots by their residues $1,2,8$ modulo 11 and set
$$
 (\theta_0-\theta_1)(\theta_1-\theta_2)(\theta_2-\theta_0)=-204\pi.
$$
The simple roots lift to $67,79,96\bmod121$, on which $f$ takes values $43,110,0\bmod121$. The norm fixes the valuations at $0,1,2$. Our convention gives $\pi=92\bmod121$; the denominator of $[5+4\pi]$ vanishes modulo 121 and the numerator is a unit. The valuation of the ratio is exactly $-2$ since $5^2+6\cdot4^2=121$. Thus the valuation of $(z/y)/[5+4\pi]$ is $1-(-2)=3$. Rotating the roots changes the valuation of $z/y$ to $-2$ or $1$, both congruent to one. Reflection reverses the sign and conjugates the quadratic ratio. The cancellation is modulo three, not equality of valuations.

Use the compensating factor
$$
                   U=[1+2\pi]/[5+4\pi].
$$
Its numerator introduces only the allowed prime 5, since $1+6\cdot2^2=25$. At three, $U\equiv1+6\pi\equiv(1+\pi)^3\bmod9$, so the additional factor preserves the cube test above.

## 4. At seventeen

Both quadratic fields are inert at 17. The cyclic cubic extension there is totally ramified. In the residue field of order $17^2$ the ratios of the conjugate uniformizers reduce to cube roots of unity: divide $\theta_i^3=51\theta_i+B$ by $B$ and reduce. In the second row $f(\theta_i)$ has leading term $-19\theta_i$, so the same applies to $z/y$. Since $9\mid17^2-1$, all these residues are cubes. The extra factor $U$ is a cube as well:
$$
              [5+4\pi]^{96}=[1+2\pi]^{96}=8+10\pi
                     \quad\text{in }\mathbf F_{17}[\pi]/(\pi^2+6).
$$
These calculations use $[a+b\pi]=(a+b\pi)^2/(a^2-db^2)$. All the unit cube roots lift by Hensel. Consequently the corrected ratio passes both local cube tests while the auxiliary valuation at eleven has disappeared modulo three.

**Boundary of this computation.** The matrix, congruence and valuation identities suffice for the arithmetic checks. The connection to a particular primitive of the relative cup must still account for the character twist, orientation of the cup, descent and normalization of cochains, and the restriction on ramification. Neither uniqueness for a given tower nor a Lean verification is claimed here.
