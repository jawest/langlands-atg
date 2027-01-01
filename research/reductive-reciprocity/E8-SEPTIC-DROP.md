# The septic drop for split $E_8$

## Result

Let $K=\mathbf Q(\sqrt[7]2)$, $B=\mathbf Q(\zeta_7)$, $F=B^+$, $J=\mathbf Q(\sqrt{-7})$, $L=KB$. Fix a full bounded ordinary rational split $E_8$ position, regular root-integral at every embedding. Write $m_E$ for its pinned discrete multiplicity after restriction to $E$. All arithmetic conclusions below are conditional on the comparison inputs specified in §1.

**At $m_L=17$ there is a test using four Whittaker periods, none over $K$ or $L$.** Use the component-corrected cut squares $C_E$ of §2. Put
$$
 T=\frac{C_{KJ}^3 C_F^2}{C_J^3 C_{KF}^2}.
$$
Then
$$
 m_K=0\quad\Longleftrightarrow\quad T=8/243
 \quad\Longleftrightarrow\quad
 (5/17)^3<T<(5/11)^3 .
$$
The endpoints are sharp for the named finite tests. In particular a comparison giving $T\ge (5/11)^3$ or $T\le (5/17)^3$ would suffice. Even proving $T$ is a square in $\mathbf Q$ would suffice, since $v_2(8/243)=3$. No such estimate or square theorem is assumed or proved.

Absence forces $m_J=3$ and $m_{KJ}=2$. The new obstruction is to deriving a contradiction by varying auxiliary fields and using only cyclic traces, simultaneous reflection pairings and the scalar cut-square law with Artin factorization. **A single bounded model passes all those tests over every finite number field at once** (§4). This leaves the actual automorphic case open.

## 1. Assumptions and the forced drop

Use $G=\operatorname{Gal}(L/\mathbf Q)=U\rtimes H$ with $U=C_7$ and $H=\langle t\rangle=C_6$ acting faithfully by multipliers. Indeed Eisenstein at 2 gives degree seven, coprime to six, and the splitting field acts by affine transformations on the root indices. The sum $\zeta_7+\zeta_7^2+\zeta_7^4$ has polynomial $X^2+X+2$, giving $J$. Thus $L/J$ has group $U\rtimes\langle t^2\rangle$ of order 21. The stabilizer of $KJ$ inside it is a nonnormal $C_3$. Its normal closure is the entire group, since commutators with translations generate $U$. In particular its square subgroup is itself and fails the subnormality criterion of [One target field, §1](https://github.com/jawest/langlands-atg/blob/8b00fb4634579fcaf67211c1c07da793600a2edd/research/reductive-reciprocity/E8-ONE-TARGET-FIELD.md). This step carries no reflection inequality.

Set
$$
 (M,R,x,y,j,n)=(m_L,m_B,m_{KF},m_{KJ},m_J,m_K).
$$
Use genuine unitary deck representations with trace at each element equal to the count on its cyclic fixed field. Take $m_{\mathbf Q}=m_F=1$. On the $L$-space take a fixed $w$ of square norm $M$ and an $H$-fixed $v$ of square norm $x>0$ with $\langle w,v\rangle=x$ and $\langle v,gv\rangle=1$ for $g\notin H$. For the converse and interval test use these laws also when $n>0$. These are the hypotheses of [Safe-prime spectrum, §§1–3](https://github.com/jawest/langlands-atg/blob/8b00fb4634579fcaf67211c1c07da793600a2edd/research/reductive-reciprocity/E8-SAFE-PRIME-SPECTRUM.md) with the generator trace left variable. The same-vertex transport matters, as illustrated by [Binary tolerance](https://github.com/jawest/langlands-atg/blob/8b00fb4634579fcaf67211c1c07da793600a2edd/research/reductive-reciprocity/E8-QUINTIC-BINARY-TOLERANCE.md).

On the separate $B$-space the traces of $t,t^3$ both equal one. Hence $R$ is odd. Write the per-character multiplicities for orders $1,2,3,6$ as $A,D,E,P$. They are constant within each order by rationality of all traces and Fourier inversion. Subtraction gives $E=P$, then $A-D=1$, and $j=R-6E$ is positive and odd by nonnegativity.

On $L$ each nontrivial translation character occurs $b=(17-R)/7$ times by Fourier inversion. The complement freely permutes the six characters, giving $b$ copies of the augmentation representation $W$ on seven points. Thus $b=0$ or $2$. On the translation invariants use lower-case multiplicities $a,d,e,f$ in the same order. Since $W$ has trace zero on nontranslations,
$$
 S=17-6b=a+d+2(e+f),\quad
 n=a-d-e+f,\quad x=a-d+2(e-f),\quad y=S-3(e+f).
$$
If $b=0$ then translations act trivially, so $x=1$ and $n\equiv1\bmod 3$. If $n=0$ we therefore have $b=2,R=3,j=3,S=5$. Now $x$ is a positive multiple of three at most five. Hence $e-f=1$, $e+f\le1$ by $y\ge0$, and $(a,d,e,f)=(2,1,1,0)$. This proves the drop without identifying the $B$-space with the five-dimensional translation invariants.

## 2. A comparison independent of the adjoint values

Choose a common rational cut containing infinity, 2, 7 and all exceptions, taking all places above it. In XXII's cut measure write the global Whittaker integral on orthonormal isometric embeddings as $b_i$ times the product of the prescribed local functionals, with spherical units outside the cut. Define
$$
 C_E=r_E\sum_i|b_i|^2,\qquad A_E=\Lambda^\Sigma(1,\operatorname{Ad}q_E).
$$
Here $r_E$ is exactly the positive component product of XXII, Lemma 254.1. Use the conditional cut-square law $C_E=m_E/A_E$ for the full singleton exterior. In particular the quantities are sums over copies, independent of a choice of basis. One cannot discard $r_E$ merely because the global centralizer is trivial.

Let $P_E$ denote the permutation module on embeddings. For $D=F,J,B$ of degree $k$,
$$
 P_{KD}=P_K\otimes P_D\simeq P_D\oplus W^{\oplus k}.
$$
Indeed the embedding sets multiply by coprimality, and $W$ has character supported on $U$, where $P_D$ has trace $k$. Consequently
$$
 3P_{KJ}+2P_F\simeq 3P_J+2P_{KF}.
$$
At each uncut prime, for each cycle of length $h$ of Frobenius on the embedding set, the determinant of $1-X(\operatorname{Ad}q(\mathrm{Fr})\otimes\mathrm{Fr})$ on that cycle is $\det(1-X^h\operatorname{Ad}q(\mathrm{Fr})^h)$. This gives the restricted Euler factors orbit by orbit. Multiplication in the convergence region and continuation to one give $A_{KJ}^3 A_F^2=A_J^3 A_{KF}^2$. Thus
$$
                 T=(y/j)^3/x^2 .
$$
This cancellation uses no comparison of multiplicity spaces across a nonnormal step. It holds for every such common cut. As independent checks one obtains
$$
 \frac{C_L C_J^3}{C_B C_{KJ}^3}=\frac{153}{8},\qquad
 \frac{C_L C_F^2}{C_B C_{KF}^2}=\frac{17}{27}
$$
under absence, by using $k=6$ and the forced counts. Their second-to-first ratio is $T$.

**Integral refinement.** The displayed permutation isomorphism even holds over $R_0=\mathbf Z[1/7]$. Split off the constant summand by averaging over $U$. Its complement identifies with $S_0=R_0[\zeta_7]$ by sending the point $a$ to $\zeta_7^a$, with translations acting by multiplication and $H$ by Galois action. For $D=B^C$ let $\theta=\sum_{c\in C}\zeta_7^c$ using multiplier indices. The conjugates of $\theta$ form a basis of $S_0^C$, since the six nonzero powers form a permuted basis. The matrix whose rows are the embeddings of this basis is invertible over $S_0$. Indeed the full six-by-six matrix of conjugate powers is Vandermonde up to unit factors, with differences units after inverting 7. Its restriction to vectors constant on $C$-orbits is invertible since it intertwines the permutations by $c$ and $c^{-1}$, and on orbit indicators this restriction is precisely the smaller matrix. Its columns are invariant under simultaneous Galois action on entries and permutation of embedding slots. They therefore give $k$ equivariant copies of $S_0$ in $S_0\otimes P_D$ and form a basis. This proves the refinement. It gives no integral isometry on automorphic copies. In fact absence would force a nonunit quotient at both 2 and 3 despite this integral equivalence away from 7.

## 3. Proof of the sharp interval

For $b=0$ we have $x=1$ and $n=1-3(e-f)$. Also $n$ is the trace of a generator of the cyclic cubic step $KF/K$ on a line, hence $n=1$. Thus $e=f$, $y=17-6e$ and $j=17-6E$. Both lie in $\{5,11,17\}$. No quotient $y/j$ lies strictly between $5/17$ and $5/11$.

For $b=2$ we have $j=3$, $x\in\{1,3,5\}$ by parity and $S=5$, and $y\in\{2,5\}$. For $y=5$ even the smallest possible $T$ is $5/27$. For $y=2$ the three values in increasing order of $x$ are
$$
 8/27,\quad 8/243,\quad 8/675 .
$$
Only the middle value is in the interval. Here $a+d=3$, $e+f=1$, and $x=3$ forces $e-f=1$ since $a-d\le3$. Thus $n=0$.

For sharpness take $b=0$, $(a,d,e,f)=(5,4,2,2)$, and on $B$ take $(A,D,E,P)=(9,8,0,0)$ or $(7,6,1,1)$. Then $x=n=1,y=5$, with $j=17$ or 11. Use the trivial line on $KF$, and on $KJ,J$ use involutions with trace one in dimensions $5,j$. All remaining lower counts are one. In two invariant orthonormal directions take $v=e_0,w=e_0+4e_1$. This realizes both endpoints at the level of the stated tests.

## 4. All auxiliary fields simultaneously

The following extends the finite model in a way that also tests comparisons on fields outside $L$. It uses the distinction between traces and invariants emphasized in [Deck trace obstruction, §§2–3](https://github.com/jawest/langlands-atg/blob/8b00fb4634579fcaf67211c1c07da793600a2edd/research/reductive-reciprocity/E8-DECK-TRACE-OBSTRUCTION.md).

For every finite $E\subset\overline{\mathbf Q}$ let $D$ be the image of its absolute Galois group in $G$, so $L^D=E\cap L$. Assign the count of $L^D$ to $E$. Use the following representations of $N_G(D)/D$ at each intersection, transporting to conjugates.

* At $L$ use $2W$ and complement multiplicities $(2,1,1,0)$.
* At $B$ use $(2,1,0,0)$, at $J$ two trivial lines and a sign, at $KF$ the regular $C_3$, at $KJ$ the regular $C_2$.
* At $K$ use zero, and at $F,\mathbf Q$ a trivial line.

This exhausts the subgroups. Those containing $U$ are preimages of subgroups of $H$. Any other subgroup injects into $H$, and if nontrivial its generator fixes a unique point, so its normalizer is that point stabilizer. An isomorphism of fields extends to the algebraic closure and transports the intersections. Use the resulting coset action on the spaces, fixing representatives of each conjugacy class of subgroups and transporters to all conjugates. Choices of extension differ by the source subgroup in the quotient. This gives composition-compatible transport.

For any automorphism $s$ of $E$, represented by $g$ in the normalizer, the intersection for $E^{\langle s\rangle}$ is $L^{\langle D,g\rangle}$, directly by taking fixed elements in $E\cap L$. The listed characters give exactly its count, also when $g$ maps to the identity. Every totally real $E$ has intersection in $F$, since all conjugates of complex conjugation fix the intersection pointwise and generate $U\rtimes C_2$. Thus all totally real counts are one.

**Simultaneous columns.** At each intersection choose an invariant $w$ of squared norm the dimension, allowing zero. For every involution of $E$ with trivial image use $w$ as its column. At $L$ take orthonormal invariant directions $e_0,e_1$, and $d_h$ the projection of coordinate $h$ onto one augmentation summand. For the reflection fixing $h$ use
$$
 w=\sqrt{17}e_0,\qquad
 v_h=\frac3{\sqrt{17}}e_0+
 \sqrt{\frac97-\frac9{17}}e_1+\sqrt2\,d_h .
$$
The Gram entries are 3 on the diagonal and 1 off it, as $\langle d_h,d_k\rangle=\delta_{hk}-1/7$. Distinct reflections generate $U\rtimes C_2$, with count one. At $B$ and $J$ choose $w=e_0+\sqrt2 e_1$ in the two trivial lines and use $e_0$ for the unique involution image. At $KJ$ use zero for its nonidentity image. No other quotient has an involution.

All choices transport equivariantly. For any pair $s,t$ of involutions their columns pair to the count of $E^{\langle s,t\rangle}$, since its intersection is fixed by the two images together with $D$. This includes repeated images and arbitrary orders of $st$. Pairing with $w$ gives the single fixed-field count. Hence even imposing all such scalar Gram laws without signature restrictions fails to exclude 17.

**Cut changes and mixed coefficients.** Retain any positive adjoint and component factors of the source satisfying the Euler identities, without asserting that its actual multiplicities are the model's. At every cut set $D_E^\Sigma=r_E A_E$, $w_{0,E}=w_E/\sqrt{D_E^\Sigma}$. For a quadratic vertex $P=E^{\langle s\rangle}$ and scalar pin $p$ assign the raw vector
$$
 v_s(p)=p\frac{\sqrt{D_E^\Sigma}}{D_P^\Sigma}v_s .
$$
Then $w_{0,E}^*v_s(p)=p\,m_P/D_P^\Sigma$ and the cut square is $m_E/D_E^\Sigma$. Pairing two raw vectors multiplies the joint count by $\bar p p' D_E^\Sigma/(D_P^\Sigma D_{P'}^\Sigma)$. Rescaling at successive cuts composes by cancellation. Thus the singleton scalar laws, including the four-field identity, coexist with the drop for arbitrary auxiliary fields. This construction gives neither smoothing operators on forms nor an automorphic realization of the assigned functionals. A new analytic bound on the actual cut squares, or a comparison retaining information beyond these contractions, is still needed.

## 5. Source guide and reproducibility

All manuscript inputs are conditional, at [openai/math a2bbc6f](https://github.com/openai/math/tree/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026). Line ranges refer to the pinned TeX files.

* [XXVI.A, cyclic return, lines 10940–10981](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10940-L10981) and [real multiplicity, lines 38909–38923](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L38909-L38923) supply the trace and unit inputs under their hypotheses.
* [XXII, cut square, lines 134653–134705](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L134653-L134705) specifies the exact functional and component corrections, including bare $E_8$. See also [period calibration, lines 116461–116520](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L116461-L116520).
* [XXVI.A, lines 39120–39190](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39120-L39190) gives the mixed normalization, [lines 39730–39805](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39730-L39805) the column rescaling, and [lines 39817–39856](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39817-L39856) the reflection argument. The odd polygon requires split infinite places there. The septic pairing over $F$ and its transport are explicit assumptions here.

The following exact Python check uses only necessary character constraints. Endpoint attainment and realization of the middle value are proved above.

~~~python
from fractions import Fraction as Q
lo, mid, hi = Q(5,17)**3, Q(8,243), Q(5,11)**3
seen = set()
for b in (0,2):
    R, S = 17-7*b, 17-6*b
    for j in range(R,0,-6):
        for e in range(S//3+1):
            for f in range(S//3-e+1):
                for d in range(S-2*(e+f)+1):
                    a = S-2*(e+f)-d
                    n, x, y = a-d-e+f, a-d+2*(e-f), S-3*(e+f)
                    if x<1 or n<0 or n>min(x,y) or (b==0 and x!=1):
                        continue
                    T = Q(y,j)**3 / x**2
                    assert (n==0) == (T==mid) == (lo<T<hi)
                    if lo<=T<=hi:
                        seen.add(T)
assert seen == {lo,mid,hi}
~~~

