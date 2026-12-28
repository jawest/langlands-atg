# Binary GL₆ in even degree and even weight

## 1. Result

Let $k$ be any field of characteristic two. On the Jordan basis $v_0,\ldots,v_{l-1}$ put $Nv_i=v_{i-1}$ and $Nv_0=0$. We study the algebraic group
$U_l=1+\sum_{j=1}^{l-1} t_jN^j$, with independent parameters. Write $I_l(m,r)$ for the weight-$r$ invariants of $\Gamma^m k^l$ and $i_l$ for their dimension. The basis $E(b)$ sums the distinct words of count vector $b$, with weight $\sum j b_j$. The diagonal torus of these weights normalizes $U_l$. All spaces at impossible bidegrees are zero.

**Theorem.** Set $m=2s+4,\ r=2R+10$. Then
$$
 i_6(m,r)=i_3(s+2,R+5)+i_5(s,R+2)+\lambda_5(s,R+1)+j(s,R). \tag{1}
$$
Here $j$ is the dimension of the image on the top reading 011110. It is given by

| $s,R$ modulo two | $j(s,R)$ |
|---|---|
|0,0|$\lambda_5((s-4)/2,(R-6)/2)$|
|0,1|$i_4((s-2)/2,(R-1)/2)$|
|1,0|$i_3((s-1)/2,R/2)+\lambda_5((s-5)/2,(R-10)/2)$|
|1,1|$i_4(u,w+1)+\mu_4(u,w)$, with $u=(s-3)/2,\ w=(R-5)/2$|

In particular $w=-1$ can still allow the $i_4(u,0)$ term. The auxiliary images below require at most rank five, in smaller degree. The proof gives the actual lift tests and sections, including the freedom to change an intermediate lift. The exact recurrence uses no geometric comparison.

Write $X_q$ for the coefficient of $t^q$ on $1+tN$ in the indicated rank, $X_0=1$, $X_q=0$ for $q<0$. Set $\Delta W=\sum_{q>0}t^qX_qW$. Let $\Pi$ retain even last count, let $D_2$ multiply a term of last count $b$ by $\binom b2$ in $k$, and put $P=1+\Pi$ (odd last count). Define two smaller-rank image dimensions as follows.

* $\lambda_l(u,w)$ counts the dimension of the space of $F\in I_l(u,w)$ for which there is a $G$ with $\Delta G=t\Pi F$.
* $\mu_4(u,w)$ counts the dimension of those $F\in I_4(u,w)$ for which there are $G,J$ satisfying
$$
 \Delta G=t\Pi F,\qquad \Delta J=t\Pi G+t^2(1+D_2)F. \tag{2}
$$

Here and throughout, successive auxiliary arrays have the same degree and weights increasing by one. These are explicit elementary-symmetric linear tests. For example append the equations $\Delta F=0$ and eliminate the columns for $J$, then $G$, then $F$. The nullity added by the last group is the required image dimension. Section 7 lists the digit evaluations using earlier sectors.

The obstruction is genuine. At $(s,R)=(4,6)$, $F=E(0,0,0,0,0)$ is the high array of an admissible first-stage source, but $\lambda_5(0,0)=0$. The resulting rank-six failure in degree 12 and weight 22 is a single order-four coefficient. It is the first failure of the implication “a source admitting the first lift admits the second” in this sector.

## 2. Why one polynomial family suffices

We use the [published coinvariant-algebra argument, cfba8d37](https://github.com/jawest/langlands-atg/commit/cfba8d37f49795f976dc585ad93464ebfc22cfa6). Realize tensor position $i$ by $v_j\mapsto x_i^{l-1-j}$ in the ring truncated by $x_i^l=0$. Then $X_q$ multiplies by $e_q$, the elementary symmetric polynomial. Every nonconstant parameter coefficient of $\prod_i(1+\sum_h t_hx_i^h)$ belongs to the ideal of positive elementary symmetric functions. Thus $\Delta W=0$ suffices for algebraic invariance, with no division by a factorial. We test the entire polynomial, not a single group element or only the powers of two of $X$.

Let $\mathscr K_l$ be the common kernel of the infinitesimal actions of $N^h$ for $h\ge1$. These multiply by power sums $p_h$. Equivalently $X_qW=0$ for every odd $q$. Indeed
$$
 \left(\sum e_jt^j\right)'=\left(\sum e_jt^j\right)\sum_{h\ge1}p_ht^{h-1}
$$
in characteristic two and the first series on the right is a unit. This equivalence applies even to a vector known only by its inhomogeneous $\Delta$ output. Also $\mathscr K_l$ is stable under every $X_q$.

Use positions $a,b,c,d,e,f$ starting at zero. Write $\partial_i$ for lowering count $i$ by one with coefficient one, zero if absent, and $M_i^{[j]}$ for adding $j$ with coefficient $\binom{b_i+j}j$. Write $M_i=M_i^{[1]}$. In particular $M_i^2=0$, but $M_i^{[2]}$ need not vanish. We have $M_i\partial_i=P$ and $M_i^{[2]}\partial_i^2=D_2$ at the last index. Contraction in one tensor position gives
$$
 \partial_iX_q=X_q\partial_i+X_{q-1}\partial_{i+1},\qquad
 \partial_i M_i=1+M_i\partial_i. \tag{3}
$$
Missing contractions are zero. In a step $h$ move $u_i$ letters from $i$ to $i-h$, $\sum u_i=q$, with $0\le u_i\le b_i$ and unused indices zero. For $1+tN^h$ the resulting counts and coefficient are
$$
 b'_j=b_j-u_j+u_{j+h},\qquad \prod_{i\ge h}\binom{b'_{i-h}}{u_i}. \tag{4}
$$
This counts the preimages of a fixed output word.

## 3. Four free arrays on the first-order kernel

Write $[z]E(b)=E(2b+z)$, padding the high tuple on the right by zeros. In the rank-six reading labels the first five digits are bits and the last digit is the **exact** terminal count. The even-even sector has no terms with all first five counts odd, since those give opposite degree and weight parities.

For reproducibility, here is the finite necessary support test used in the replay. At terminal count at least $j$, the first $j$ counts are odd for $1\le j\le5$. Induct on $j$ by moving a terminal letter to position $j-1$. A nonzero move would require a competing input with one fewer terminal letter and a previously odd count decreased by one. Thus we may keep $f$ exactly up to four. Keep $a$ modulo two and each of $b,c,d,e$ exactly below two and otherwise as 2 or 3 of its parity. For each nonzero first-order move of step $h$ from $i$ to output $y$, require a competing input $y-\mathbf e_{j-h}+\mathbf e_j$ with $j\ne i$ and $y_{j-h}$ odd. When an originally large representative drops below two also allow the alternative with two added. The change is at most two and $a$ never moves out. Thus no actual competitor is lost, and repeated deletion of unsupported states is valid. States with all first five counts odd cannot compete, since they have zero first outputs. Across all nonfull sectors the successive counts are 912, 652, 512, 488 and 472. The fourteen even-even labels are exactly those below, including the labels in $\sigma$.

The rank-three coordinate $D$ has degree $s+2$ and weight $R+5$. Put
$$
\begin{aligned}
 \sigma(D)={}&[000000]D+([010100]+[100010])\partial_cD\\
 &+[101000]\partial_bD+[110110]\partial_c^2D+
 [111100]\partial_b\partial_c D .
\end{aligned}
$$
Let $A,V,H$ have rank five, degree $s$ and weights $R,R+1,R+2$. Set
$B=\partial_e A,\ C=\partial_e^2A,\ J=\partial_d A+\partial_eV$.
Define $\Psi(A,V,H)$ by the following table.

| Label | Array |
|---|---|
|011110, 101101, 110011|$A$|
|110110, 111001|$V$|
|110112, 111003|$B$|
|111102|$J$|
|111104|$C$|
|111100|$H$|

Every first-order solution is **uniquely** $\sigma(D)+\Psi(A,V,H)$. To verify this, the sieve gives $d,e<2$ on 000000, 010100, 100010 and 101000. The step-one outputs at 011000, 100100, 110000 tie the latter three readings to the indicated contractions of $D$. Subtract $\sigma(D)$, which has vanishing first outputs by (4). In the remainder, step one at 101110 and 110101 identifies the three $A$ readings, at 111010 identifies the two $V$ readings, and at 111012 identifies the two $B$ readings. Step three at 111111 gives $B=\partial_e A$. Step one at 111111 and 111113 gives $J$ and $C$. Substitution in (4) kills the remaining first-order rows. The actual free readings after subtraction are 011110, 111001 and 111100.

## 4. The elementary symmetric equations

For $Q\ge1$, $X_{2Q}\sigma(D)=\sigma(X_QD)$. Indeed the only extra low contribution into 101000 comes from 010100 and supplies $X_{Q-1}\partial_cD$. Into 111100 the three contributions from 010100, 100010 and 110110 each supply $X_{Q-1}\partial_c^2D$. Their sum is one copy. These are exactly the corrections in (3) for $\partial_bD$ and $\partial_b\partial_cD$.

The action on $\Psi$ has free coordinates
$$
\begin{aligned}
 A'={}&X_Q A,\\
 V'={}&X_Q V+X_{Q-1}A+M_eX_{Q-1}B,\\
 H'={}&X_QH+X_{Q-1}V+X_{Q-2}A+M_eX_{Q-2}B\\
     &+M_e X_{Q-1}J+M_e^{[2]} X_{Q-2}C .
\end{aligned}\tag{5}
$$
Here are the off-diagonal patterns into the free readings after removing $\sigma$. Record the low bits of moves from $b,c,d,e$ and the entire move from $f$. There is no incoming pattern at 011110.

| Output | Inputs with move strings |
|---|---|
|111001|101101 with 01100, 111003 with 00002|
|111100|110110 with 00110, 011110 with 11110, 110112 with 00112, 111102 with 00002, 111104 with 00004|

Indeed in (4) an odd move requires an even recipient after its own move. The remaining high moves then have the ordinary Lucas coefficients. Moving two or four terminal letters last gives respectively $M_e$ or $M_e^{[2]}$. In particular the graph path $111104\to111102\to111100$ at two successive orders two contributes $M_e^2=0$. The direct order-four contribution is $M_e^{[2]}$, which can survive.

Consequently $\sigma$ requires exactly $D\in I_3(s+2,R+5)$, and the whole remaining test is
$$
\begin{aligned}
 A&\in I_5(s,R),\qquad \Delta V=t\Pi A,\\
 \Delta H&=t\,(\Pi V+M_e\partial_d A)+t^2(P+D_2)A .
\end{aligned}\tag{6}
$$
To see the last line, $B,C$ are invariant, $X_1J=B+M_e C$ by (3), and $X_qJ=0$ for $q>1$. In the $Q=2$ equation the terms $X_1V+A+M_eB$ cancel. The remaining insertions are $M_eB+M_e^{[2]}C$. This is where the coordinate $e$ modulo four is essential.

At $A=0$ the dimension of the $(V,H)$ solutions is exactly $\lambda_5(s,R+1)+i_5(s,R+2)$. It remains to compute the image on $A$.

## 5. Rank-five facts used in reading the image

Here five-bit strings use all low digits unless an exact last count is specified. We include derivations so the linear-test version of (1) is self-contained.

**First-order kernels.** In odd degree and even weight $\mathscr K_5$ consists of
$$
 [11111]F+E_1(D),\qquad E_1(D)=[10000]D+[11010]\partial_cD
$$
with $F$ of rank five and $D$ of rank three. In even degree and even weight it consists of $[11110]F+E_0(D)$, where $E_0$ is $\sigma$ with the unused sixth position removed. In both descriptions $X_{2q}$ acts by $X_q$ on each of the two free arrays. For odd degree and odd weight write
$$
 O(F,G)=([10110]+[11001])F+[11102]\partial_dF+[11100]G,
$$
with rank-four inputs and exact fifth counts. This is the whole first-order kernel in that parity. Its even orders read
$$
 X_{2q}O(F,G)=O\big(X_qF,\ X_qG+X_{q-1}F+M_dX_{q-1}\partial_dF\big).
 \tag{7}
$$
In particular $O(F,G)$ is invariant iff $F$ is invariant and $\Delta G=t\Pi F$.

For details of the finite first-order elimination, let $W_z$ denote a reading with all five low bits. In any output row, for each odd recipient bit, undo the move by flipping it and the source bit. If the output source bit was 1, apply contraction there to this input array. This is (4) at order one. The following are the resulting equations, with unspecified readings zero.

* Odd degree, even weight. The free readings are 11111 and 10000. On 10000 the high $d,e$ contractions vanish, and 11010 is its $c$ contraction. In detail steps one and four kill 00001, 00100, 01011 and then step one kills 10101. Step three kills 01110. Step one now gives both contractions vanishing and the stated 11010.
* Even degree, even weight. The free readings are 11110 and 00000. Step one at 01001 kills 00101. Steps one and two at 00011 and 01010 kill the high $e,d$ contractions of 00000. Step one at 01100, 10010 and 11000 determines 01010, 10001 and 10100. Step four kills 01111. Step one at 11101 determines 11011. This gives $E_0$ up to the free 11110 contribution.
* Odd degree, odd weight. Step one kills 00010 and 01000, then 00111, 01101 and 10011, and identifies 10110 and 11001. Step three at 11111 kills the high $e$ contraction of 10110. Step one at 11111 gives $\partial_e W_{11100}=\partial_d W_{11001}$. Separating the last high count in 11100 gives $O$.

Substitution verifies the rows in the other direction. The action on $E_0$ was checked in §4. On $E_1$ and the full readings even orders are digitwise. In $O$, 10110 contributes the two odd moves out of $c,d$ to 11100 and 11102 contributes the terminal pair, giving (7).

**The first lift.** For $A\in I_5(s,R)$ let $S$ raise $v_i$ to $(i+1)v_{i+1}$, zero at the end, and let $\mathcal S$ be its infinitesimal action on divided powers. Thus $\mathcal S=M_b\partial_a+M_d\partial_c$. For $g=1+tN$, conjugate $S$ by $g$. Since $[N,S]=I-P_e$ in characteristic two in rank five, where $P_e$ is the projection to the last basis vector, $[g,S]g^{-1}=t(g^{-1}-P_e)$. The infinitesimal action of positive powers of $N$ kills $A$, so
$$
 \Delta(\mathcal S A)=t(s A+P A).
$$
For odd $s$ use $V=\mathcal S A$. For even $s$, the unknown $W=V+\mathcal S A$ must satisfy $\Delta W=tA$. The possible sources and chosen $V$ are
$$
\begin{array}{c|c|c}
 R\bmod 2&A&V\\\hline
 0 &[11110]F &[11101]F\\
 1 &[11000]K+[11101]\partial_d K &[10100]K+[11110]\partial_cK .
\end{array}\tag{8}
$$
Here $F,K$ are arbitrary invariants of ranks five and four respectively. For even $R$ the all-even reading of $A$ is excluded from $X_1W$, since an output needs an odd recipient. The $E_0$ description leaves exactly the full reading. The stated $V$ works by moving one last letter. For odd $R$ the shared row identity
$$
 (X_1 W)_{10010}=W_{01010}+W_{10001}=(p_3 W)_{11000}
$$
uses the power sum $p_3=X_1^3+X_1 X_2+X_3$, hence vanishes. Thus $A_{10010}=0$. Applying the first-order rule to $A$ at step one kills 00011, 01001, 00110 and 01100 in sequence. Step three at 11110 kills 10111. Step one at 11011 and 11110 gives $\partial_e A_{11000}=0$ and $A_{11101}=\partial_d A_{11000}$. This is the displayed $K$, invariant by digit removal. Conversely odd moves from these two readings cancel. For the stated $V$ the only extra even pattern on 10100 moves odd numbers out of $c,d$ and produces $[11110]X_{q-1}\partial_dK$ at order $2q$. It cancels by (3) against the 11110 reading. At order one the output is $[11000]K$, and higher odd outputs vanish by invariance of $K,\partial_dK$. This proves (8).

An important variant will avoid freezing a free lift. If $\Delta V=t\Pi A+t^2 Z$ with $X_1 Z=0$, the same two necessity tests for even $s$ still work. Indeed $\Delta W=tA+t^2 Z$, and $p_3 W=X_1^2 A+X_1 Z=0$. Consequently an exact first lift of $A$ exists, though the given $V$ may need changing.

## 6. Image of the last equation

For odd $s$ the first lift can always be fixed to $\mathcal S A$. Any difference is an invariant and itself lifts by the odd-degree identity, so subtract a solution with zero top coordinate. For even $s$ and odd $R$, it suffices to construct a lift of every allowed source. For even $s,R$ the choice will be justified separately.

### Full reading in even weight, either degree parity

Write $\epsilon=s\bmod2$ and $A=[1111\epsilon]F$. Take $V_0=[11101]F$, $H_0=[11011]F$ when $\epsilon=0$, and $V_0=H_0=0$ otherwise. The difference between the required $\Delta H$ and $\Delta H_0$ in (6) is
$$
 t^2[1111\epsilon]\Pi F . \tag{9}
$$
For $\epsilon=0$, the first output of $H_0$ is $[11101]F$ and the two odd moves from $d,e$ give $[11110]F$ at order two. In (6), $D_2$ reads the parity of the high fifth count. For $\epsilon=1$ the order-one right side vanishes and $P+D_2$ keeps precisely the even high fifth counts. This proves (9).

For $\epsilon=0$ suppose another choice $V_0+U$ works. Then $U$ is invariant and $H+H_0$ has output $t\Pi U$ plus (9). Its quadratic coefficient has zero $X_1$ by the full first four bits. The variant at the end of §5 guarantees an exact first lift of $U$. Subtracting the corresponding solution with $A=0$ restores $V_0$.

With $V_0$ fixed, $H+H_0$ must be in $\mathscr K_5$ since only an even output is required. By the two even-weight splittings of §5, its corrected full reading $G$ must satisfy $\Delta G=t\Pi F$, and conversely $H=H_0+[1111\epsilon]G$ works. This accounts for the two $\lambda_5$ contributions in the table.

### Two unrestricted lower-rank contributions

For even $s$, odd $R$, use the second row of (8). Take
$$
 H=[10010]K+[10111]\partial_dK .
$$
Its first output is $[10100]K+[11110]\partial_cK+[11011]\partial_dK$. At order two it gives $[11101]\partial_dK$. At order three the high $X_1\partial_c K=\partial_d K$ from 10010 cancels the three odd moves on 10111. No further contributions survive by (3) and invariance. This is (6) for every $K$.

For odd $s$, even $R$ the complementary source $A=E_1(D)$, with $D$ any rank-three invariant, has
$$
\begin{aligned}
 V&=[01000]D+[10110]\partial_cD,\\
 H&=[00100]D+[10101]\partial_cD+[11010]\partial_bD .
\end{aligned}
$$
Here $V=\mathcal S A$. The first output of $H$ is $V+[11001]\partial_cD$. The two $[11100]\partial_b D$ contributions cancel. At even orders $2q$ the extra pair of odd moves from $c,e$ on 10101 cancels the term $[11010]X_q\partial_bD$ by (3). At odd orders $2q+1$ the two possible $[11100]X_q\partial_bD$ contributions again cancel. This gives (6), whose quadratic right side is zero. Thus this source contributes independently of the full reading.

### Odd $s,R$ and the reappearance of the rank-four lifting problem

Write $A=O(F,G)$ as in (7). Then $F\in I_4(u,w)$ and $\Delta G=t\Pi F$. Write $B_0=\partial_d F,\ C_0=\partial_d^2 F,\ P_0=\partial_d G$. Use exact fifth counts in the next formulas. Set
$$
\begin{aligned}
 V=\mathcal S A={}&[01110]F+[11111]\partial_c F+[11012]B_0+[11010]G,\\
 H_0={}&[01101]F+[10110]G+[10112]B_0+[11102]P_0+[11104]C_0 .
\end{aligned}
$$
The defect relative to (6) is supported entirely on 11100 and is
$$
 \Delta H_0+t(\Pi V+M_e\partial_d A)+t^2(P+D_2)A
 =t^2[11100]\Pi G+t^4[11100](1+D_2)F. \tag{10}
$$
On the right $\Pi,D_2$ use the fourth count. Here are details for checking the less immediate cancellations. In the following list the moving digits are $b,c,d$ modulo two, then the exact move out of $e$.

| Input | All nonzero low move patterns before high tests |
|---|---|
|01101|0001, 1000, 1001, 1100, 1101, 1110|
|10110|0100, 0110|
|10112|0002, 0100, 0102, 0110, 0111, 0112|
|11102|0001, 0002|
|11104|0001, 0002, 0003, 0004|

Apply (4) with $\Delta P_0=t M_d C_0$ by (3) and $\Delta B_0=\Delta C_0=0$. At order one the labels and arrays are 01110 and 10101 with $F$, 11010 with $G$, 11012 with $B_0$, 11111 with $P_0$, and 11113 with $C_0$. At order two, 10110 cancels by $F+\Pi F+M_dB_0=0$, and 11102 receives $B_0$ and two copies of $M_dC_0$. This leaves 11001 with $F$, 11102 with $B_0$, and 11100 with $G+M_dP_0$. At order three the two possible output rows vanish by $F+\Pi F+M_dB_0=0$ and $B_0+B_0+M_d C_0+M_d C_0=0$. At order four the remaining 11100 coefficient is
$\Pi F+M_dB_0+M_d^2 C_0+M_d^{[2]} C_0=(1+D_2)F$.
All higher contributions are zero. This proves (10).

A correction to $H_0$ has only even outputs, hence belongs to $\mathscr K_5$ and must be $O(U,J_0)$. By (7) it cancels (10) precisely when $U$ is invariant and
$$
 \Delta J_0=t\Pi(G+U)+t^2(1+D_2)F .
$$
The free invariant $U$ is essential. It allows **any** first lift of $F$ to replace $G$ in the last test. Therefore the possible $F$ have dimension $\mu_4(u,w)$, and for each such $F$ every $G$ with the prescribed first equation works. At $F=0$ the freedom has dimension $i_4(u,w+1)$. This proves the last row and completes (1).

## 7. Evaluating the smaller tests

For a standalone implementation, (2) and the definition of $\lambda$ suffice. For a digit-only version, §5 gives
$$
 \lambda_5(s,R)=
 \begin{cases}
 i_5(s,R)& s\text{ odd},\\
 i_5((s-4)/2,(R-6)/2)&s,R\text{ even},\\
 i_4((s-2)/2,(R-1)/2)&s\text{ even},\ R\text{ odd}.
 \end{cases}
$$
The earlier [opposite-parity proof, §§4–6](gl6-binary-lifting.md) gives the following further evaluation.

| $u,w$ modulo two | $\mu_4(u,w)$ |
|---|---|
|1,1|$\lambda_4((u-3)/2,(w-3)/2)$|
|1,0|$\lambda_3((u-1)/2,w/2)$|
|0,0|$\lambda_4((u-4)/2,(w-6)/2)$|
|0,1|$i_3((u-2)/2,(w-1)/2)$|

Here $\lambda_3=i_3$ except zero in even-even parity. For $\lambda_4$ use the same cases as for $\lambda_5$ with $i_4$ in place of $i_5$ and $i_3$ in place of $i_4$. The reason the earlier full-system tests apply is exact. For $\lambda_l$ append a new last count and form $G_0+(\partial_{l-1}F)_1$. Subscripts here denote appended counts. Its $\Delta$ output is $tF_0$ iff $\Delta G=t\Pi F$. All higher pure steps fix the appended array, since every positive coefficient for a step $h>1$ is a polynomial in the $X_j$ homogeneous of positive weight $hq\ge2$. Every such monomial kills this array. Expanding the appended letter thus recovers the full-system first lift. For $\mu_4$ put $D=F,A=G,H=J$ in the even-degree, odd-weight rank-six first-order frame of that proof with its corrected full coordinate zero. By its free-coordinate calculation, at step one the remaining equations are exactly (2), because $M_d^{[2]}\partial_d^2=D_2$. Conversely those step-one equations kill the entire polynomial on that frame, so the coinvariant argument of §2 gives all the other steps. Thus the table is an application of the previous result, independent of the numerical cross-checks.

## 8. Exact controls and reproduction

**Smallest extra obstruction in this filtration.** Set $A=E(1,1,1,1,0)$, $V=E(1,1,1,0,1)$ and $H=E(1,1,0,1,1)$. This is the even full case of (9) with scalar high array. Its defect on the entire rank-six group is
$$
 t_1^4 E(3,3,3,3,0,0)
$$
on a six-term input $\Psi(A,V,H)$. The full kernel in bidegree $(12,22)$ is zero on 184 columns. The scalar high array cannot lift, since the only degree-zero correction at weight one is zero. The image formulas agree with the first test for all $0\le s<4$ and all weights except possibly the odd-odd row. There $s<3$ has no source, while $s=3$ gives $u=0$ and only $G$ can contribute since $\lambda_4(0,w)=0$. Thus no earlier degree gives such a failure. This statement concerns the top coordinate after splitting $\sigma$.

**A realized terminal-four contribution.** Use the odd-odd construction of §6 with $F=E(3,1,1,1)$, $G=0$, $U=0$, $J_0=E(1,3,1,1)$. The resulting $\Psi(A,V,H_0+O(0,J_0))$ in degree 34 and weight 44 has 25 terms. The replay checks its full multivariate action. The direct move $111104\to111100$ at $X_4$ contributes nontrivially. The two-step path through 111102 has zero composite as explained after (5). A path in the low graph is only a possible chain of individual contributions.

Save the code below as `gl6_even_even.py` and run `python3 gl6_even_even.py` with Python 3.9 or newer, using the standard library. The checks include 4,032 raw frame operator identities, smaller-rank eliminations in 662 sectors, and 116 direct rank-six comparisons on 6,691 columns. The direct comparisons use every pure step and positive coefficient on unrestricted columns, compare the kernel span to the model, and expand all five independent parameters on each proposed generator. The multivariate check distributes input letters among all allowed destinations, keeping disjoint binary digits at each recipient for the multinomial coefficient. The small calculations verify the formulas in the stated ranges. The general proof is the coefficient argument above.

This result concerns algebraic representation spaces with the specified Jordan grading. It does not assign a geometric or arithmetic meaning to individual readings.

An independent coefficient check gave rank 184 on 184 columns in the first obstruction and verified its single order-four defect. The remaining odd-odd recurrence is in [the companion note](gl6-binary-odd-odd.md).

```python
#!/usr/bin/env python3
"""GL6 at 2. Run with Python >=3.9. Only standard library imports."""
from itertools import product
from collections import defaultdict
from math import comb


def check(ok, *msg):
    if not ok:
        raise AssertionError(msg)



def full(t):
    return all(x%2 for x in t[:5])


def label(t):
    return (t[0]%2,)+tuple(x if x<2 else 2+x%2 for x in t[1:5])+(t[5],)


def states():
    # Nonfull forces f<=4 by the staircase. First coordinate parity
    # suffices since it is never shifted out. Keep b,c,d,e below 2 exactly.
    def successors(t,h,i,j):
        z=list(t)
        z[i]-=1
        z[i-h]+=1
        if z[j-h]%2==0:return
        z[j-h]-=1
        z[j]+=1
        # Only one coordinate can cross below 2 apart from an overlap
        # of decreases, but cover all possibilities uniformly.
        choices=[[x,x+2] if 0<k<5 and t[k]>=2 and x<2 else [x]
                 for k,x in enumerate(z)]
        for y in product(*choices):yield label(y)

    def admissible(t,live):
        for h in range(1,6):
            for i in range(h,6):
                if t[i] and not t[i-h]%2:
                    if not any(u in live for j in range(h,6) if j!=i
                               for u in successors(t,h,i,j)):
                        return False
        return True

    live={t for t in product(range(2), *[range(4) for _ in range(4)],range(5))
          if not full(t) and all(x%2 for x in t[:t[5]])}
    sizes=[len(live)]
    while True:
        old=live
        live={t for t in old if admissible(t,old)}
        if live==old:break
        sizes.append(len(live))
    print("nonfull states",sizes)
    return live


def tag(t):
    return ''.join(str(x%2) for x in t[:5])+str(t[5])


def edges(live):
    out=set()
    for t in live:
        for h in range(1,6):
            for bits in product(*(range(min(1,t[i])+1) for i in range(h,5)),
                                range(t[5]+1)):
                if not sum(bits) or sum(bits)%2:continue
                u=list(t)
                for i,b in enumerate(bits,h):
                    if (b&1) and (u[i-h]&1):break
                    u[i-h]+=b
                    u[i]-=b
                else:
                    out.add((tag(t),h,bits,tag(u)))
    return out

def moves(t,h,q,p):
    if q==0:
        yield t,1
        return
    if h>=len(t):return
    a=list(t)
    def go(i,left,value):
        if i==len(t):
            if not left: yield tuple(a),value
            return
        for k in range(0 if i<len(t)-1 else left, min(left,t[i])+1):
            # the recipient i-h may have shifted out
            b=value*comb(a[i-h]+k,k)%p
            if not b: continue
            a[i]-=k
            a[i-h]+=k
            yield from go(i+1,left-k,b)
            a[i-h]-=k
            a[i]+=k
    yield from go(h,q,1)


def pure(v,h,q):
    out=set()
    for t in v:
        for dst,_ in moves(t,h,q,2):
            out.symmetric_difference_update([dst])
    return out


def wt(t):
    return sum(i*x for i,x in enumerate(t))


def raw(s,t):
    return tuple(int(bit)+2*x for bit,x in zip(s,t+(0,)*(6-len(t))))


def inflate(s,v):
    return {raw(s,t) for t in v}


def lower(v,i):
    return {t[:i]+(t[i]-1,)+t[i+1:] for t in v if t[i]}


def raise_dp(v,i):
    return {t[:i]+(t[i]+1,)+t[i+1:] for t in v if t[i]%2==0}


def words(m,n):
    if n==1:
        yield (m,)
    else:
        for i in range(m+1):
            for t in words(m-i,n-1):
                yield (i,)+t


def full_action(v):
    # Direct expansion with independent parameters for the whole group.
    # Allocate each input letter to all possible lower letters. For each
    # recipient the multinomial coefficient is odd iff the contributions
    # have pairwise disjoint bits. No low-state sieve is used here.
    out=set()
    for t in v:
        n=len(t)
        acc={((0,)*n,(0,)*(n-1))}
        for i,num in enumerate(t):
            nxt=set()
            for dist in words(num,i+1):
                for dst,exps in acc:
                    if any(x&y for x,y in zip(dist,dst)):continue
                    u=tuple(x+y for x,y in zip(dist+(0,)*(n-i-1),dst))
                    j=tuple(x+y for x,y in zip(dist[-2::-1]+(0,)*(n-i-1),exps))
                    nxt.symmetric_difference_update([(u,j)])
            acc=nxt
        out^=acc
    return out


def defects(v):
    return {(t,a) for t,a in full_action(v) if any(a)}


def basis(m,r,rank=6):
    # Exact Gaussian elimination in F2. All columns in this weight,
    # every positive pure coefficient, including non-powers.
    cols=fast(m,r,rank)
    piv={}
    ker=[]
    for t in cols:
        a={(h,q,u) for h in range(1,rank) for q in range(1,sum(t[h:])+1)
                    for u,z in moves(t,h,q,2)}
        v={t}
        while a:
            j=min(a)
            if j not in piv:
                piv[j]=a,v
                break
            a^=piv[j][0]
            v^=piv[j][1]
        if not a:ker.append(v)
    return len(cols),ker




def append(v,i):
    return {t+(i,) for t in v}


def fast(m,r,rank):
    def recur(i,n,w):
        if i==0:
            if not w:yield (n,)
        else:
            for j in range(max(0,w-n*(i-1)),min(n,w//i)+1):
                for z in recur(i-1,n-j,w-i*j):yield z+(j,)
    return list(recur(rank-1,m,r))


def shift(t,idx,j=1):
    z=list(t)
    z[idx]+=j
    return tuple(z)


def mr(v,i,k=1):
    if i<0:return set()
    return {shift(t,i,k) for t in v if not t[i]&k}


def equations(v):
    if not v:return set()
    t=next(iter(v))
    return {(h,q,u) for h in range(1,len(t)) for q in range(1,sum(t)+1)
            for u in pure(v,h,q)}


def solve(col,cols,target):
    piv={}
    for t in cols:
        eq=col({t})
        z={t}
        while eq:
            h=min(eq)
            if h not in piv:
                piv[h]=eq,z
                break
            eq^=piv[h][0]
            z^=piv[h][1]
    z=set()
    while target:
        h=min(target)
        if h not in piv:return None
        target^=piv[h][0]
        z^=piv[h][1]
    return z


def lift(v):
    if not v:return set()
    t=next(iter(v))
    l=len(t)
    rhs={(1,1,x) for x in v}
    for h in range(1,l+1):
        rhs^={(h,1,x) for x in mr(lower(v,l-1),l-h)}
    return solve(equations,fast(sum(t),wt(t)+1,l),rhs)


def raising(V):
    out=set()
    if V:
        for i in range(0,len(next(iter(V)))-1,2):
            out^=raise_dp(lower(V,i),i+1)
    return out


def even(D,par):
    if par:
        return inflate("10000",D) | inflate("11010",lower(D,2))
    b,c=lower(D,1),lower(D,2)
    return (inflate("00000",D) | inflate("01010",c) | inflate("10001",c) |
            inflate("11011",lower(c,2)) | inflate("10100",b) |
            inflate("11110",lower(c,1)))


def odd(A,H,par):
    P=lower(A,3)
    if par:
        return (inflate("10110",A) | inflate("11001",A) | inflate("11102",P)
                | inflate("11100",H))
    return (inflate("01100",A) | inflate("10010",A) | inflate("10111",P)
            | inflate("11002",P) | inflate("11103",lower(P,3)) | inflate("11000",H)
            | inflate("11101",lower(A,2)^lower(H,3)))


def sigma(D):
    return {t+(0,) for t in even(D,0)}


def frame(A,V,H):
    B=lower(A,4)
    J=lower(A,3)^lower(V,4)
    return (inflate('011110',A)|inflate('101101',A)|inflate('110011',A)|
            inflate('110110',V)|inflate('111001',V)|
            inflate('110112',B)|inflate('111003',B)|
            inflate('111102',J)|inflate('111104',lower(B,4))|
            inflate('111100',H))


def X(v,q):
    return pure(v,1,q) if q>=0 else set()


def formula(A,V,H,Q):
    B=lower(A,4)
    C=lower(B,4)
    J=lower(A,3)^lower(V,4)
    return (X(A,Q),X(V,Q)^X(A,Q-1)^mr(X(B,Q-1),4),
            X(H,Q)^X(V,Q-1)^X(A,Q-2)^mr(X(B,Q-2),4)
            ^mr(X(J,Q-1),4)^mr(X(C,Q-2),4,2))


def check_formula():
    count=0
    for j in range(5):
        for t in words(j,5):
            for i in range(3):
                cols=[{t} if k==i else set() for k in range(3)]
                v=frame(*cols)
                for h in range(1,6):check(not pure(v,h,1),t,i,h)
                for q in range(1,2*j+5):
                    w=frame(*formula(*cols,q//2)) if q%2==0 else set()
                    check(X(v,q)==w,'raw',t,i,q,X(v,q)^w)
                    count+=1
        for t in words(j,3):
            for q in range(1,2*j+1):
                check(X(sigma({t}),q)==(set() if q%2 else sigma(X({t},q//2))))
    print("raw X frame checks",count)


def xs(v):
    if not v:return set()
    return {(q,u) for q in range(1,sum(next(iter(v)))+1) for u in X(v,q)}


def tagged(j,v):
    return {(j,t) for t in v}


def pi(v):
    return {t for t in v if not t[-1]%2}


def test(A,V,H):
    check(not xs(A))
    check(xs(V)==tagged(1,pi(A)),A,V)
    target=tagged(1,pi(V)^mr(lower(A,3),4))^tagged(2,{t for t in A if t[4]%4 in [1,2]})
    check(xs(H)==target,"H discrepancy",A,V,H,xs(H)^target)


def base_full(F,par,G):
    A=inflate("1111"+str(par),F)
    V=inflate("11101",F) if not par else set()
    H=inflate("1111"+str(par),G)
    if not par:H^=inflate("11011",F)
    return A,V,H


def base_EO(K):
    B=lower(K,3)
    A=inflate("11000",K)^inflate("11101",B)
    V=inflate("10100",K)^inflate("11110",lower(K,2))
    H=inflate("10010",K)^inflate("10111",B)
    return A,V,H


def base_OE(D):
    A=even(D,1)
    V=raising(A)
    H=inflate("00100",D)^inflate("10101",lower(D,2))^inflate("11010",lower(D,1))
    return A,V,H


def base_OO(F,G):
    A=odd(F,G,1)
    B=lower(F,3)
    H=(inflate('01101',F)^inflate('10110',G)^inflate('10112',B)
       ^inflate('11102',lower(G,3))^inflate('11104',lower(B,3)))
    return A,raising(A),H


def high_test():
    counter=[0]*5
    for n in range(10):
        for w in range(4*n+1):
            for rank in [3,4,5]:
                for K in basis(n,w,rank)[1]:
                    if rank==3:
                        test(*base_OE(K))
                        counter[0]+=1
                    elif rank==4:
                        test(*base_EO(K))
                        A,V,H=base_OO(set(),K)
                        test(A,V,H^odd(K,set(),1))
                        counter[1]+=1
                        G=lift(K)
                        if G is not None:
                            A,V,H=base_OO(K,G)
                            err=xs(H)^tagged(1,pi(V)^mr(lower(A,3),4))^tagged(2,{t for t in A if t[4]%4 in [1,2]})
                            check(err==tagged(2,inflate('11100',pi(G)))^tagged(4,inflate('11100',K^mr(lower(lower(K,3),3),3,2))),K,G,err)
                            counter[2]+=1
                    else:
                        G=lift(K)
                        if G is not None:
                            for par in (0,1):
                                test(*base_full(K,par,G))
                                counter[3+par]+=1
    print("section and residual checks",counter)
def graph():
    live=states()
    tags=sorted({tag(t) for t in live if not (sum(t)%2 or wt(t)%2)})
    check(tags=='000000 010100 011110 100010 101000 101101 110011 110110 110112 111001 111003 111100 111102 111104'.split())
    for t in live:
        if tag(t) in {'000000','010100','100010','101000'}:check(max(t[3:5])<2)
    print("even-even labels",tags)
    ar=edges(live)
    pr=sorted((x,''.join(map(str,u)),y) for x,h,u,y in ar
                if h==1 and y in ['000000','011110','111001','111100'])
    print("incoming X patterns",pr)
    check(len(pr)==9)


def ispace(s,r,n):
    return [] if min(s,r)<0 or r>s*(n-1) else basis(s,r,n)[1]


def dim(s,r,n):
    return len(ispace(s,r,n))


def L(s,r,n):
    if min(s,r)<0:return 0
    if n==3:return dim(s,r,3) if s%2 or r%2 else 0
    if s%2:return dim(s,r,n)
    if r%2:return dim((s-2)//2,(r-1)//2,n-1)
    return dim((s-4)//2,(r-6)//2,n)


def mu4(s,r):
    if min(s,r)<0:return 0
    if s%2 and r%2:return L((s-3)//2,(r-3)//2,4)
    if s%2:return L((s-1)//2,r//2,3)
    if r%2:return dim((s-2)//2,(r-1)//2,3)
    return L((s-4)//2,(r-6)//2,4)


def top(s,r):
    if min(s,r)<0:return 0
    if s%2 and r%2:
        u,w=(s-3)//2,(r-5)//2
        return dim(u,w+1,4)+mu4(u,w)
    if s%2:return dim((s-1)//2,r//2,3)+L((s-5)//2,(r-10)//2,5)
    if r%2:return dim((s-2)//2,(r-1)//2,4)
    return L((s-4)//2,(r-6)//2,5)


def prediction(s,r):
    return dim(s+2,r+5,3)+top(s,r)+L(s,r+1,5)+dim(s,r+2,5)


def elimination(s,r,n,steps):
    # Source image by elementary multipliers. Rank four's third row
    # differs from rank five's. No restriction on any coefficient space.
    if s<0:return []
    piv={}
    save=[]
    for i in range(steps-1,-1,-1):
        if r+i<0:continue
        for t in fast(s,r+i,n):
            eq={(i,q,u) for q,u in xs({t})}
            if i<steps-1 and t[-1]%2==0:eq.add((i+1,1,t))
            if steps==3 and i==0:
                if n==5:
                    if t[3] and not t[4]%2:eq.add((2,1,shift(shift(t,3,-1),4)))
                    if t[4]%4 in (1,2):eq.add((2,2,t))
                else:
                    check(n==4)
                    if t[3]%4<2:eq.add((2,2,t))
            v={(i,t)}
            while eq:
                j=min(eq)
                if j not in piv:
                    piv[j]=eq,v
                    break
                eq^=piv[j][0]
                v^=piv[j][1]
            if not eq and not i:
                save.append(tuple({u for k,u in v if k==j} for j in range(steps)))
    return save


def smaller_tests():
    count=active=0
    for n,maxdeg in [(3,11),(4,13),(5,10)]:
        for s in range(maxdeg+1):
            for r in range((n-1)*s+1):
                check(len(elimination(s,r,n,2))==L(s,r,n),n,s,r)
                if n==4:check(len(elimination(s,r,n,3))==mu4(s,r),n,s,r)
                if n==5:
                    sol=elimination(s,r,n,3)
                    check(len(sol)==top(s,r),n,s,r,len(sol),top(s,r))
                    active+=len(sol)
                    for args in sol:test(*args)
                count+=1
    print('smaller rank elimination sectors',count,'rank-five top dimensions summed',active)


def direct():
    cases=[(m,r) for m in range(0,13,2) for r in range(0,5*m+1,2)]
    cases+=[(14,20),(14,30),(16,22),(18,24)]
    columns=dimtotal=0
    for m,r in cases:
        s,R=(m-4)//2,(r-10)//2
        n,k=basis(m,r,6)
        columns+=n
        dimtotal+=len(k)
        pred=prediction(s,R)
        check(len(k)==pred,m,r,n,len(k),pred)
        model=[sigma(D) for D in ispace(s+2,R+5,3)]
        model.extend(frame(*z) for z in elimination(s,R,5,3))
        model.extend(frame(set(),*z) for z in elimination(s,R+1,5,2))
        model.extend(frame(set(),set(),H) for H in ispace(s,R+2,5))
        check(len(model)==len(k))
        piv={}
        for v in model+k:
            x=v
            while x:
                i=min(x)
                if i not in piv:
                    piv[i]=x
                    break
                x=x^piv[i]
        check(len(piv)==len(model),m,r)
        for v in model:check(not defects(v),'mixed parameter fail',m,r)
        if (m,r) in [(12,22),(14,20),(16,22),(18,24)]:
            print("direct sector",m,r,"columns",n,"dimension",len(k),"top",top(s,R))
    print("direct GL6",len(cases),"sectors",columns,"columns",dimtotal,"kernel dimension sum")


def controls():
    A,V,H=base_full({(0,0,0,0,0)},0,set())
    w=frame(A,V,H)
    print("bad candidate",sorted(w),"defects",sorted(defects(w)))
    check(defects(w)=={((3,3,3,3,0,0),(4,0,0,0,0))})
    check(len(w)==6)
    check(not elimination(4,6,5,3))
    check(not elimination(5,5,5,3))
    check(X(w,4)==inflate("111100",A))
    for s in range(4):
        for r in range(4*s+1):
            check(top(s,r)==L(s,r,5))
    F={(3,1,1,1)}
    A,V,H=base_OO(F,set())
    H^=inflate('11100',{(1,3,1,1)})
    test(A,V,H)
    big=frame(A,V,H)
    check(max(t[5] for t in big)==4)
    source={t for t in big if tag(t)=='111104'}
    step={t for t in X(source,2) if tag(t)=='111102'}
    check(step and not {t for t in X(step,2) if tag(t)=='111100'})
    check({t for t in X(source,4) if tag(t)=='111100'})
    check(len(big)==25 and all(sum(t)==34 and wt(t)==44 for t in big))
    check(not defects(big),'terminal-four')
    print('terminal four full action',sum(next(iter(big))),wt(next(iter(big))),len(big))
    for q in (2,4):
        print('terminal contributions at X',q,sorted({(tag(t),tag(u)) for t in big if t[5]==4 for u in X({t},q)}))


if __name__=='__main__':
    graph()
    check_formula()
    high_test()
    controls()
    smaller_tests()
    direct()
    print("PASS")
```
