# Pure seventh roots and beyond: exactly which counts survive the finite tests?

**A conditional finite calculation.** Consider the affine group of the line over a field of safe prime order $p=2\ell+1$, with $\ell$ an odd prime. For a missing transfer to the pure degree-$p$ field there is an exact list of pairs of upper and cyclotomic counts compatible with the tests below. The first case $p=7$ gives:

| Upper count $M$ under absence | Cyclotomic count unrestricted | Cyclotomic count $R=1$ |
|---|---|---|
| Odd | every odd integer from **17** on | $29,43,57,\ldots$ |
| Even | every even integer from **22** on | $36,50,64,\ldots$ |

The table lists **finite models**, not automorphic examples. The analytic comparison is an assumption here. A sharp lower threshold is not an upper bound and does not by itself prove occurrence.

## 1. Data and fields

Let $\alpha$ be the real $p$-th root of 2, $K=\mathbf Q(\alpha)$, $B=\mathbf Q(\zeta_p)$, $L=KB$, $F=B^+$ and $J$ the quadratic subfield of $B$. The polynomial is Eisenstein at 2 and the two degrees are coprime. Thus $G=\mathrm{Gal}(L/\mathbf Q)=U\rtimes H$, where $U=C_p$ acts by translations and $H=C_{2\ell}$ fixes the origin. Write $t$ for a generator of $H$ and $i=t^\ell$ for complex conjugation. The fixed fields of $i$ and $t^2$ are $KF$ and $KJ$ respectively. Use
$$
          M=m_L,\quad R=m_B,\quad x=m_{KF},\quad y=m_{KJ},
          \qquad m_K=0 .
$$

For a full, regular root-integral bounded ordinary rational split $E_8$ source, use [cyclic deck traces](E8-DECK-TRACE-OBSTRUCTION.md) and the [totally real unit counts](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L38909-L38923) as conditional inputs. On $V$ of dimension $M$, nonidentity translations have trace $R$, and nontranslations of orders $2,\ell,2\ell$ have traces $x,y,0$ respectively. On the separate $B$-space the involution has trace $m_F=1$, so $R$ is odd and positive. In contrast the order-$\ell$ trace is $m_J$, **not** a totally real unit count. Do not identify the $B$-space with $V^U$.

Assume $x>0$ and the following full pairing and transport laws, the analogues of the [quintic comparison](https://github.com/jawest/langlands-atg/blob/7a10df5b21f0ca623ff4f11d42e33520215bbade/research/reductive-reciprocity/E8-QUINTIC-MOVING-AVERAGE.md). There is an invariant vector $w$ of norm squared $M$ and a column $v$ fixed by $H$, of norm squared $x$, with $\langle w,v\rangle=x$ and $\langle v,gv\rangle=1$ outside $H$. No numerical identity on the odd complement over $J$ is assumed.

## 2. Exact test at a fixed $R$

For positive odd $R$ put
$$
                 b=(M-R)/p,\qquad S=R+b .
$$
There is a model precisely when $b$ is a positive integer and the corresponding row holds:
$$
\begin{array}{c|cc}
 &\text{fixed-space test}&\text{Gram test}\\ \hline
 M\text{ odd}& S\ge\ell+2 &3M\ge p\ell\\
 M\text{ even}& S\ge2\ell &M\ge p\ell.
\end{array}
$$
The model includes the separate cyclic traces on the named intermediate fields and their conjugates. No further period identities or identifications between their spaces are built in.

**Necessity.** The nontrivial characters of $U$ form a single free orbit under $H$. Each has multiplicity $b$ by Fourier inversion. These eigenspaces together give $b$ copies of the sum-zero permutation representation $W$ of dimension $p-1$: an eigenbasis at one character can be carried to all the others by $H$. Thus $\dim V^U=S$.

Write $a,d,e,f$ for the multiplicities **per character** of $H$ on $V^U$ of orders $1,2,\ell,2\ell$. The multiplicities are constant within each order because the character is rational-valued (subtract $bW$ and apply cyclotomic conjugation). The traces of $t,t^2,i$ respectively give
$$
 0=a-d-e+f,\qquad y=a+d-e-f,\qquad
 x=a-d+(\ell-1)(e-f).
$$
Put $r=a-d=e-f$. Then
$$
       x=\ell r,\quad r\ge1,\quad y=2(d-f)\ge0,\quad
       S=2d+2(\ell-1)f+\ell r,\quad M=S+2\ell b .
$$
The multiple of $\ell$ arises from the cyclic degree-$\ell$ step over $K$; $x$ need not be even. Since $x>1$, the differences of the $p$ columns span a copy of $W$, so $b\ge1$.

The mean column has square $(x+p-1)/p$ and pairs with $w$ to $x$. Thus
$$
                     M(x+p-1)\ \ge\ p x^2 ,
$$
with equality forced if $a=1$. But $a=1$ would give $r=1,d=f=0$, forcing $M=p\ell/3$. This is not integral unless $\ell=3$, when it equals seven, incompatible with $M=3+6b$. Therefore $a\ge2$.

Now $M$ and $r$ have the same parity. For odd $r$, either $r=1$ and $d\ge1$, or $r\ge3$, so $S\ge\ell+2$. For even $r$, $S\ge2\ell$. The function $x^2/(x+p-1)$ is increasing for $x>0$; insert the smallest possible $x$, respectively $\ell$ or $2\ell$, for the Gram tests.

**Sufficiency.** Set $r=1$ in the odd row and $r=2$ in the even row. Take
$$
              f=0,\qquad e=r,\qquad d=(S-\ell r)/2,\qquad a=d+r .
$$
These are nonnegative integers with $a\ge2$, and the prescribed $b$ copies of $W$ give all the traces. In two orthonormal invariant directions $e_0,e_1$, and with $d_j$ the projection of coordinate $j$ onto one $W$, set
$$
 w=\sqrt M e_0,\qquad
 v_j=\frac{x}{\sqrt M}e_0+
 \sqrt{\frac{x+p-1}{p}-\frac{x^2}{M}}\,e_1+\sqrt{x-1}\,d_j .
$$
The Gram test supplies the square root. Since $\langle d_j,d_k\rangle=\delta_{jk}-1/p$, the full pairing and transport laws hold with $v=v_0$.

On the separate space over $B$ take one trivial line plus $(R-1)/2$ regular copies inflated from $H/C_\ell$. The traces give $m_{\mathbf Q}=m_F=1$ and $m_J=R$. Give the $J$-space the corresponding $C_2$ representation and the $F$-space the trivial line. Over $KF$ take $r$ regular copies of $C_\ell$; over $KJ$ take $d$ regular copies of $C_2$. Both traces down to $K$ are zero. Transport these models to conjugate fields. In particular nothing forces $y$ to be at least $m_J$ in this calculation: the degree-$p$ step $KJ/J$ is not cyclic.

## 3. Eliminating the cyclotomic count

For odd $M$, $b$ must be even. Use the least possible value $b=2$, which maximizes $S=M-(p-1)b$. Thus every odd $M$ satisfying
$$
                    M\ge5\ell+2,\qquad 3M\ge p\ell
$$
occurs in the finite test, and no other odd $M$ does. For even $M$ use $b=1$; the exact condition is $M\ge p\ell$ (the first even integer is $p\ell+1$). Both choices give positive odd $R$ in the indicated ranges.

When $R=1$ we have $M=1+pb$. The odd row starts with $b=\ell+1$, the even row with $b=2\ell-1$, with increments of two in either row. In degree seven the first odd examples $(M,R,x,y)=(17,3,3,2)$ and $(29,1,3,2)$ have identical complement multiplicities $(2,1,1,0)$ and differ only in the number of copies of $W$.

**What to attack.** A stronger exclusion than the table needs arithmetic information beyond the named traces and unit-pin pairings. Over the imaginary quadratic field $J$ the opposite complement of order $\ell$ is a natural place to look. At $M=17$, $b=2$ is forced, so $R=3$, $S=5$ and the equations force $m_{KJ}=2$. On the separate $B$-space, traces one at both the generator and the involution force equal multiplicities per character of orders three and six. In dimension three both multiplicities must vanish, so $m_J=3$ is forced too. A nondecrease theorem on that step would therefore rule out 17, but it is not an input here.
