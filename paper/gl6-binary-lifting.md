# Binary GL₆ regular centralizer: a corrected projection and a second lifting obstruction

## Results

Let $k$ be any field of characteristic two, $Nv_i=v_{i-1}$ with $Nv_0=0$, and $U_l=1+\sum_{h=1}^{l-1}t_hN^h$ in rank $l$. Use the **algebraic** action with independent indeterminates. Write $I_l(m,r)$ for the weight-$r$ invariant subspace of $\Gamma^m k^l$ under $U_l$. In the basis of sums $E(t)$ of distinct words with counts $t=(t_0,\ldots,t_{l-1})$, the weight is $\sum i t_i$. Degree and weight outside the possible range give zero. The grading follows by conjugating by the diagonal torus of weights $0,\ldots,l-1$.

* The necessary cross-reading graph in rank six has 39 nonfull labels, two full labels, 85 step-and-move patterns and 48 distinct directed edges. Its longest paths have length three. All edges on both longest paths occur individually on one weight-35 invariant in degree 24. Their composites vanish.
* In **both** parity sectors admitting a full label, a single correction $\partial_c\partial_d D$ splits the full reading on the entire first-order kernel. The raw projection first fails in degree 17.
* In odd degree and even weight the remaining invariant problem is just rank four. In even degree and odd weight it is a three-array problem. Passing the first lift and even the first-order equations for the final array does **not** suffice. A six-term example in degree four and weight five has a single order-four defect and no possible repair with its source fixed.
* We give a complete smaller-rank criterion for this last obstruction, using the lifting image from the binary rank-five calculation. No classification of the invariant spaces in the two same-parity sectors is claimed. The graph computation covers those sectors as well.

## 1. Operators

Use $T_{h,q}$ for the coefficient of $t^q$ on $1+tN^h$ and $X,Y,Z$ for steps $1,2,3$. Order zero is identity. Positive orders beyond the available steps are zero. Shifting $u_i$ letters from $i$ to $i-h$, for $h\le i<l$, gives
$$
 t'_j=t_j-u_j+u_{j+h},\qquad
 q=\sum u_i,\qquad \text{coefficient}=\prod_{i\ge h}\binom{t'_{i-h}}{u_i}. \tag{1}
$$
Here $0\le u_i\le t_i$ and unused indices are zero. The coefficient counts preimages of a fixed output word. The pure curves generate the group by triangular elimination. It suffices to test their positive power-of-two orders. Indeed, induct downwards on $h$ on the common fixed space of the higher steps. This space is stable by commutativity. The step-$h$ curve acts additively there since its multiplication defect lies in the higher steps. For an additive curve binary digits combine without carries to give all coefficient operators.

Use $\partial_i$ to lower a count by one with coefficient one, zero if unavailable. Use $M_i^{[j]}$ to add $j$ to the count with coefficient $\binom{t_i+j}j$, writing $M_i=M_i^{[1]}$. Set $M_i^{[j]}=0$ for missing positions and $j>0$. We use letters $a,b,c,d,e,f$ in order starting at position zero. Then $M_i^2=0$, $\partial_i M_i=1+M_i\partial_i$, and
$$
 \partial_iT_{h,q}=T_{h,q}\partial_i+T_{h,q-1}\partial_{i+h}\quad(q>0)
 \tag{2}
$$
with missing contractions zero. This follows by applying the covector at one tensor position. In particular the last contraction commutes with the action.

Write $K$ for the common kernel of $T_{h,1}$. It is stable, and all odd coefficients vanish on it. Indeed the derivative of the action of $g(t)=1+tN^h$ at any $t$ is the action of $g(t)$ times the infinitesimal action of $g(t)^{-1}N^h$, a linear combination of positive powers of $N$. Thus weight parity on $K$ is stable.

## 2. The finite graph in all degrees

A term in $K$ with at least $j$ terminal letters has its first $j$ counts odd, for $j<l$. Induct on $j$ by moving a terminal letter to position $j-1$. A nonzero move would need a competing input with one fewer terminal letter and a previously odd count decreased by one, contrary to induction.

In rank six call the first five counts all odd **full**. At a full input every contributing move count is even, by (1) in increasing order of the moving position. Thus a full reading $[11111\eta]V$ with $\eta\in\{0,1\}$ has the rank-six action on high digits at half orders by Lucas. In general $[s]E(t)=E(2t+s)$ with shorter high tuples padded on the right by zeros. For a nonfull input record the parities of $a,b,c,d,e$ and the **exact** terminal count $f\le4$. The nonfull arrays have at most five high counts. A string such as 110002 uses exactly two final letters.

Here is the finite necessary test, implemented by the functions states and edges in the replay.

1. For nonfull terms keep $a$ modulo two, $b,c,d,e$ exactly below two and otherwise by representative 2 or 3, and $f$ exactly. Apply the terminal rule. Each nonzero order-one move from $i$ of step $h$ to output $u$ needs a competitor $u-\mathbf e_{j-h}+\mathbf e_j$ with $j\ne i$ and $u_{j-h}$ odd. When an originally large representative drops below two, also allow the option with two added. The net change is at most two, and the first count never moves out. This covers all actual competitors. Full inputs cannot compete. Deleting states with an unopposed move until stabilization gives nonfull counts **912, 652, 512, 488, 472**. By induction on rounds no supported term of $K$ is lost.
2. Retain the low bits of moves from positions $h,\ldots,4$ and the whole move from position 5. Test positive even sum, availability at the representative, and, for each odd move, an even recipient after its own outgoing move. This is necessary by (1). Test no further high bits. The zero pattern is diagonal. Deduplicate source, step, move pattern and destination, then forget step and move to get the directed graph. The replay prints the entire list.

| Degree, weight parity | Nonfull labels |
|---|---|
| 0,0 | 000000 010100 011110 100010 101000 101101 110011 110110 110112 111001 111003 111100 111102 111104 |
| 0,1 | 001100 010010 011000 100001 100100 101011 101110 110000 110002 110101 111010 111012 |
| 1,0 | 011100 100000 101010 110001 110100 111011 |
| 1,1 | 101100 110010 110111 111000 111002 111101 111103 |

There are 48, 17, 2 and 0 paths of lengths one through four. The two longest paths are
$$
\begin{aligned}
001100&\to011000\to101110\to111010,\\
010010&\to100100\to101110\to111010 .
\end{aligned}
$$
The initial readings have exact $e<2$ by the sieve. The first edges have no high fifth count in their output, whereas both middle edges require borrowing one high fifth count. This kills the composites for every order. Section 7 checks the individual contributions, using a single actual invariant.

## 3. Full projection and the odd-degree sector

The full label 111110 has odd degree and even weight. The full label 111111 has even degree and odd weight. Work only in these parity sectors from now on. In both, set $B=\partial_dD,\ C=\partial_d^2D$ for the rank-four source $D$ below. The full high array is
$$
 F+\partial_c B \tag{3}
$$
where the contraction term is padded to rank six. The new free variable $F$ is the corrected reading.

For $m=2s+1,\ r=2R$, the nonfull readings of $K$ are precisely

| Label | Array |
|---|---|
|100000|$D$ of degree $s$ and weight $R$|
|011100|0|
|101010, 110001|$B$|
|110100|$\partial_c D$|
|111011|$C$|

Indeed all high fifth counts are zero by the sieve. The first-order equations identify the 101010 and 110001 readings. Their sum equals 011100 by step three. Step one then gives the three contractions shown. Substitution into (1) gives all remaining first-order equations.

For $m=2s+2,\ r=2R+5$, use rank-four arrays $D,A,H$ of degree $s$ and weights $R,R+1,R+2$. With $V_j$ denoting the array $V$ appended with a **high** fifth count $j$, put
$$
 P=\partial_d A,\quad \widetilde A=A_0+B_1,\quad
 \widetilde H=H_0+P_1+C_2 .
$$
The nonfull readings of $K$ are precisely

| Label | Array |
|---|---|
|001100, 010010, 100001|$D$|
|011000, 100100|$\widetilde A$|
|110000|$\widetilde H$|
|101011, 110002|$B$|
|110101|$\partial_c D$|
|111012|$C$|
|101110|$\partial_d\widetilde A+(\partial_c D)_0$|
|111010|$(\partial_b D)_0+\partial_c\widetilde A+\partial_d\widetilde H$|

Here the sieve forces high fifth count zero on the $D,B,\partial_c D,C$ labels. For verification, the step-one equations identify the three $D$ readings and the two $\widetilde A$ readings, give $\partial_e\widetilde A=B$, the entries at 101011, 110002, 110101 and 111012, and the last two rows with $\partial_e\widetilde H$ in place of $\partial_d\widetilde A$. Step three gives $\partial_e\widetilde H=\partial_d\widetilde A$. These identities give the displayed arrays uniquely, and substitution in (1) kills all first-order rows. The free coordinates are unrestricted in the stated bidegrees.

**Why the same correction works twice.** In order $2Q$, $Q\ge1$, the full block receives three nondiagonal patterns, all at step one. In order of the moves from $b,c,d,e,f$ they are

| Moves | Source for $m$ odd | Source for $m$ even | High input after borrowing |
|---|---|---|---|
|01100|101010|101011|$\partial_dB$|
|00101|110001|110002|$\partial_dB$|
|00011|111011|111012|$C$|

Each continues by $X_{Q-1}$, by (1) and Lucas. Thus the three contributions add to $X_{Q-1}C$. In either sector $D$ has no incoming edges and transforms by $T_{h,Q}$. Formula (2) gives
$$
 \partial_c\partial_d T_{h,Q}D
 =T_{h,Q}\partial_c\partial_d D+
 \mathbf1_{h=1}X_{Q-1}C .
$$
Consequently $F$ in (3) transforms independently by $T_{h,Q}$. On $K$ the corrected projection is the raw full projection plus $[11111\eta]\partial_c\partial_dD$, with $\eta=1-(m\bmod2)$. It is identity on the full subspace. For an invariant the raw projection is invariant **iff** $C=0$, by order two and the displayed formula.

In odd degree these are all the free coordinates. Therefore
$$
 I_6(2s+1,2R)\simeq I_6(s-2,R-5)\oplus I_4(s,R). \tag{4}
$$

## 4. The exact equations in even degree and odd weight

For a rank-$l$ invariant $V$ let $\mathcal L_l$ denote the subspace of such $V$ admitting an array $G$ of the same degree and weight one higher solving
$$
 T_{h,1}G=\mathbf1_{h=1}V+M_{l-h}\partial_{l-1}V,\qquad
 T_{h,Q}G=0\quad(Q>1),\qquad 1\le h\le l. \tag{5}
$$
The final step has zero left side. Equivalently adjoin a letter and form $G_0+(\partial_{l-1}V)_1$. Its only positive pure output is allowed to be $X_1$ with value $V_0$. This follows by moving the appended letter, using invariance of the last contraction. For $l=4$ these are precisely the lifting equations of the rank-five odd-weight calculation.

In rank six $D\in I_4(s,R)$ is necessary. Reading the 011000 coordinate and retaining high fifth count zero gives (5) for $V=D,G=A$. Indeed the only extra input to 011000 is 001100 with step-one moves 01100, giving $X_{Q-1}D$. The high action on $\widetilde A$ gives $T_{h,Q}A+M_{4-h}T_{h,Q-1}B$ in fifth count zero. Thus $D\in\mathcal L_4$ is the first test.

Once this holds, the last equations on $H$ are
$$
\begin{aligned}
 T_{h,1}H&=\mathbf1_{h=1}A+\mathbf1_{h=2}D+M_{4-h}P+M_{5-h}B,\\
 T_{h,2}H&=\mathbf1_{h=1}D+M_{4-h}^{[2]}C,\\
 T_{h,Q}H&=0\quad(Q>2).
\end{aligned}\tag{6}
$$
Indices on the right refer to rank four so $M_4=0$. **The divided insertion $M^{[2]}$ cannot be replaced by $M^2$.**

For a direct derivation, read the high fifth-count-zero output at 110000 under $T_{h,2Q}$. Its own reading gives
$$
 T_{h,Q}H+M_{4-h}T_{h,Q-1}P+
 M_{4-h}^{[2]}T_{h,Q-2}C
$$
with negative orders omitted. All appended letters must move to reach this coordinate. The only extra terms, from 011000, 001100 and 110002, are
$$
 \mathbf1_{h=1}(X_{Q-1}\widetilde A)_{e=0}
 +\mathbf1_{h=2}Y_{Q-1}D+M_{5-h}T_{h,Q-1}B.
$$
In the first term take **high** fifth count zero. By (5) this term at step one gives $A,D,0,\ldots$ in successive $Q$. Also $T_{h,1}P=M_{4-h}C$ by (2) and (5), as the two copies of $B$ at step one cancel. Hence $M_{4-h}T_{h,1}P=0$ and higher operators kill $P$. This proves (6). Since $K$ is stable and its coordinates have been fully recovered, checking $F,D,A,H$ suffices. Equivalently for sufficiency we can restrict (5) and (6) to power-of-two $Q$ using the rank-six pure-curve argument.

## 5. Smaller-rank inputs

We give details of the lower-rank tests to specify the recursion over arbitrary binary fields. In rank four write the counts $(a,b,c,d)$. Let $\Pi$ keep the terms of even $d$. Then $X_1G=\Pi V$ in (5). At bidegree $(s,R)$ the following table gives all possible $V$ in $\mathcal L_4$ and a choice of $G$. In each row $F$ is an arbitrary invariant of the rank dictated by its subscript, with degree and weight given by removing the indicated low bits.

| $s,R$ mod 2 | $V$ | $G$ |
|---|---|---|
|1,1|$[1110]F_4$|$[1101]F_4$|
|1,0|$[1000]F_3+[1101]\partial_c F_3$|$[0100]F_3+[1110]\partial_b F_3$|
|0,0|$[1111]F_4$|0|
|0,1|$[1100]F_3$|$[1010]F_3$|

In both odd-degree rows $\mathcal L_4=I_4$. In every row, solvability of the order-one part of (5) on invariant $V$ already suffices for existence of a solution in all orders.

Here is a proof. At $d>0$ we have odd $a$, at $d\ge2$ odd $b$, at $d\ge3$ odd $c$. At $d=1$ odd $c$ forces odd $b$, as otherwise the $c\to b$ move has no competitor. The competing $b\to a$ input has even $a$ and the $d\to c$ move has even recipient. At $d=0$ with even $a$ and positive $c$, step two requires a partner $(a+1,b-1,c-1,1)$ with $b$ odd, hence $c$ odd by the preceding observation. Use $a+c\equiv s-R,\ b+d\equiv R$.

* For odd $s,R$, only 1110 remains. A possible pure term with even $a$ has odd $b$ and an uncanceled $b\to a$ move.
* For odd $s$ and even $R$ the only readings are 1000 at $d=0$ and 1101 at $d=1$, tied by the $c\to b$ and $d\to c$ moves as in the table. Even orders use only even moves, giving the invariant $F_3$. This description also holds on the order-one kernel with arbitrary $F_3$. For odd $s,R$ the analogous statement holds with arbitrary $F_4$.
* For even $s,R$ all positive $d$ terms are 1111. At $d=0$ even $a$ implies $c=0$, giving an all-even term outside the image of $X_1$. If $a,c$ are odd there, the $c\to b$ move needs just such an all-even partner. This proves the image test. Before imposing that test, the only extra terms on the order-one kernel are pure or have $c=1,d=0$ with odd $a$. Their even moves cannot enter 1111, since $d=0$.
* For even $s$ and odd $R$, positive $d$ implies odd $a$, even $c$, $d\le2$. At $d=1$ the second count is even. The $Z_1G=M_1\partial_dV$ equation forces the same coefficient in $G$ at $(a-1,b+1,c,1)$. This gives a forbidden $X_1G$ output at $(a,b,c,1)$ with no competitor since the other two recipients are even. Eliminating $d=1$ eliminates $d=2$ by its $d\to c$ move, and eliminates even $a$ at $d=0$ by step two. The remaining 1100 reading has exact $d=0$ and even orders are digitwise.

The table's solutions follow by (1). In the two rows with $G=[1101]F_4$ or $[1010]F_3$, the only possible odd move is respectively $d\to c$ or $c\to b$ at step one, giving the indicated $V$ at order one. For $[0100]F_3$ the first two steps at order one give $[1000]F_3$ and $[1110]\partial_c F_3$. At $X_{2Q}$ the only extra pattern moves odd numbers of both $b,c$, contributing $[1110]X_{Q-1}\partial_c F_3$. It is canceled by $[1110]\partial_b F_3$ by (2). This verifies all needed powers of two and hence (5), applying the pure-curve criterion to the appended array with its prescribed linear output. Explicitly the higher steps fix it, so step one is additive on it and its translates, and $X_1$ lands in an invariant.

Finally $\mathcal L_3(u,w)=I_3(u,w)$ unless $u,w$ are both even, when it is zero. For even $w$ the middle count is even, so $c\le1$ and $c=1$ requires a pure all-even partner excluded by $X_1G$. Odd degree then allows just the pure $[100]F_2$, solved by $[010]F_2$. For odd $w$ all terms have odd $a,b$, since a pure term with even $a$ has an unopposed first move. The block 111 is solved with zero, and 110 by $[101]F_3$ from $V=[110]F_3$. Here full-digit removal gives invariant high arrays. This proves the assertion.

## 6. The second lifting image

Let $J(s,R)$ be the image of the source $D$ on rank-six invariants at $(2s+2,2R+5)$. In the four rows of the rank-four table in §5, take $V=D$ and the displayed $G$ as the first lift $A$. The following **additional** conditions on the high array $F_l$ are necessary and sufficient.

| $s,R$ mod 2 | High bidegree $(u,w)$ | Allowed high array |
|---|---|---|
|1,1|$((s-3)/2,(R-3)/2)$|$\mathcal L_4(u,w)$|
|1,0|$((s-1)/2,R/2)$|$\mathcal L_3(u,w)$|
|0,0|$((s-4)/2,(R-6)/2)$|$\mathcal L_4(u,w)$|
|0,1|$((s-2)/2,(R-1)/2)$|$I_3(u,w)$|

Consequently, writing $i_l=\dim I_l$ and $\lambda_l=\dim\mathcal L_l$,
$$
 i_6(2s+2,2R+5)=i_6(s-2,R-5)+i_4(s,R+2)
 +\lambda_4(s,R+1)+\dim J(s,R). \tag{7}
$$
Indeed $F$ from (3) is free on its own invariant space. With $D=0$, the $A$ coordinate must be invariant and (6) becomes exactly (5) for $A$ lifted by $H$. With both $D,A$ zero the remaining $H$ is invariant.

**Choice of the first lift.** Two possible $A$ differ by $K'\in I_4(s,R+1)$. In odd degree $s$, every such $K'$ admits (5) by §5, so subtracting a solution with $D=0$ reduces to our stated $A$. For even $s,R$, our stated $A=0$ gives zero right sides at order one in (6). Thus any alternative that works must satisfy the order-one lift test for $K'$ and again admits (5). For even $s$, odd $R$ we only need to exhibit a solution. Hence no exclusion below relies on arbitrarily freezing a free reading.

**Equal parities.** Write $\rho=1110$ for odd $s,R$ and $\rho=1111$ for even $s,R$. Then $D=[\rho]F_4$ and $C=[\rho]\partial_d F_4$. Substituting the stated $A$ in (6) gives zero right sides at order one. For instance at odd $s,R$, $P=[1100]F_4$, $M_3P=A$, $M_2P=D$ and $M_3 B=0$. At even $s,R$, $M_3 B=D$. Thus $H$ is in the rank-four order-one kernel at $(s,R+2)$. Its $\rho$ reading is $[\rho]G$ and is isolated at even orders by §5. The divided insertion by two there is ordinary $M_i$ on the high counts by Lucas. Hence the order-two and higher even equations on this block are precisely (5) for $F_4,G$. Conversely $H=[\rho]G$ solves every equation if (5) holds. This is the second lifting test.

**Even $s$, odd $R$.** Set $H=[0110]F_3$. The first two steps at order one give $A$ and $D$. The only extra even pattern is an odd move each from $b,c$ in step one, giving $[1100]X_{Q-1}F_3$ at order $2Q$. This is $D$ at $Q=1$ and vanishes thereafter. Here $B=P=C=0$, so (6) holds.

**Odd $s$, even $R$.** Write $V=F_3$, $W=\partial_c V$. Now $B=[1100]W$, $C=P=0$. The required first outputs of $H$ are $A,[1000]V,[1110]W,0,0$ in order of steps. All solutions of those first equations are
$$
 H=[0010]V+[0111]W+[1000]J+[1101]\partial_c J,\qquad
 J=G_0+W_1, \tag{8}
$$
where here the appended high count is $d$ and $G$ is an arbitrary rank-three array of degree $u$ and weight $w+1$. To see this, $[0010]V$ gives $A$ and $[1000]V$ at the first two steps. Under steps one and two the $[0111]W$ outputs $[1011]W,[1101]W$ cancel the $d$-moves from $[1000]J$. The other first moves in the last two summands cancel each other. Step three on $[0111]W$ gives $[1110]W$. Differences of solutions are exactly the order-one kernel at odd $s$, even $R+2$ in §5, proving exhaustiveness.

At order $2Q$ the only extra low pattern in (8) is from $[0111]W$, odd moves from both $b,c$ in step one, giving $[1101]X_{Q-1}W$. In particular $[0010]V$ gives no such term, since an odd move out of its even $b$ blocks an odd move from $c$. The high $[1000]$ equations force $X_1 J=V_0$, with every other positive pure coefficient of $J$ zero. By the appended-letter version of (5) this is exactly the $\mathcal L_3$ test on $V$. Conversely that test gives the required $[1000]$ terms. The $[1101]$ terms work too, since $X_1\partial_cJ=\partial_c V_0+\partial_d J=0$, all other positive coefficients on $\partial_cJ$ vanish by (2), and the extra pattern gives $[1101]W$ only at $Q=1$. Together these give $X_2H=D$ and the rest of (6) at powers of two. This proves (7) and the table.

## 7. Exact tests and scope

**First second-stage failure.** For $(m,r)=(4,5)$ take $D=E(1,0,0,0)$, $A=E(0,1,0,0)$, $H=E(0,0,1,0)$, with corrected full coordinate zero. These satisfy (5) for the first lift and the first row of (6). They violate $X_2H=D$, since $H$ has degree one. The first lift is forced by $X_1A=D$. In original rank six the sum of the six terms
$$
 (0,3,1,0,0,0),\ (1,1,2,0,0,0),\ (1,2,0,1,0,0),\
 (2,0,1,1,0,0),\ (2,1,0,0,1,0),\ (3,0,0,0,0,1)
$$
has exactly the defect $t_1^4 E(3,1,0,0,0,0)$ under the full five-parameter action. The unrestricted kernel has dimension zero on six columns. This is the least degree with a nonzero $D$ passing the first lift but failing the second in this filtration. In degree two the only possible nonzero $D$ is scalar, already failing (5). For a positive control at $(6,7)$ take $D=E(1,1,0,0)$, $A=E(1,0,1,0)$ and $H=E(0,1,1,0)$.

**First raw-projection failure.** The unrestricted rank-four kernels through degree eight have no term with $d\ge2$ until degree eight and weight nine. There the replay finds
$$
 D=E(2,3,3,0)+E(3,2,2,1)+E(3,3,0,2).
$$
This finite check uses all columns, with (1) at every positive order. Thus (3) excludes earlier raw failures in either sector. Formula (4) with corrected coordinate zero gives a degree-17, weight-18 invariant of support 11. The full projection alone has defect $t_1^2E(7,7,1,1,1,0)$.

**A simultaneous control for both longest paths.** Use the odd-odd row of §6 with $F_4=E(1,1,1,1)$, so $D=E(3,3,3,2)$, $A=E(3,3,2,3)$, $H=0$. Set the corrected full coordinate zero. The resulting invariant at $(24,35)$ has 17 terms. Its raw full projection has defect $t_1^2E(7,7,7,1,1,1)$. The replay applies $X_2$ to each separate label and checks all six edges in §2, then checks directly that following either first edge by the middle edge gives zero. Thus longer paths in the necessary graph do not by themselves measure a higher obstruction.

**Replay.** Save the code below as `gl6_binary_lifting.py` and run `python3 gl6_binary_lifting.py` with Python 3.9 or newer, standard library only. It prints the full graph, using step followed by move string and destination. Separate tests expand the multivariate action by allocating letters among all recipients with disjoint binary contributions. Gaussian elimination uses (1) over $\mathbf F_2$, valid over every binary field by extension of scalars. It checks the lower-rank lifting dimensions in 247 bidegrees per rank and (4), (7) in 198 unrestricted rank-six sectors through degree 12, totaling 9,240 columns. It tests 95 constructed sections across a further range. The other 29 high-array trials in that test are skipped by the criterion, not separately certified as nonliftable by that trial. The all-degree conclusions come from the proof and finite low-state certificate above. These calculations concern representation spaces alone.

Independent checks recovered the finite-state counts, all 48 edges and 85 patterns, and rank six on the six columns of the first second-stage obstruction. See [the lower-rank lifting calculation](gl5-binary-odd-image.md) for its rank-five predecessor.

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


def model(par,D,A0,H0,F):
    # par is the degree parity, weight has opposite parity.
    B=lower(D,3)
    C=lower(B,3)
    if par:
        assert not A0 and not H0
        terms={'100000':D,'101010':B,'110001':B,
               '110100':lower(D,2),'111011':C}
    else:
        A=append(A0,0)^append(B,1)
        H=append(H0,0)^append(lower(A0,3),1)^append(C,2)
        terms={x:D for x in ('001100','010010','100001')}
        terms.update({'011000':A,'100100':A,'110000':H,
            '101011':B,'110002':B,'110101':lower(D,2),'111012':C,
            '101110':lower(A,3)^append(lower(D,2),0),
            '111010':append(lower(D,1),0)^lower(A,2)^lower(H,3)})
    terms['11111'+str(1-par)]=F^append(append(lower(B,2),0),0)
    return set().union(*(inflate(s,v) for s,v in terms.items()))


def read(v,s):
    return {tuple(x//2 for x in t[:4]) for t in v if tag(t)==s and t[4]<2}


def proj(v):
    return {t for t in v if full(t)}



def formulas(D,A,H,h,Q):
    B,P=lower(D,3),lower(A,3)
    C=lower(B,3)
    z=pure(D,h,Q)
    a=pure(A,h,Q)^mr(pure(B,h,Q-1),4-h)
    w=pure(H,h,Q)^mr(pure(P,h,Q-1),4-h)
    if Q>=2:w^=mr(pure(C,h,Q-2),4-h,2)
    if h>1:w^=mr(pure(B,h,Q-1),5-h)
    if h==2:w^=pure(D,h,Q-1)
    if h==1:
        a^=pure(D,h,Q-1)
        w^=pure(A,h,Q-1)
        if Q>=2:w^=mr(pure(B,h,Q-2),3)
    return z,a,w


def test():
    for j in range(5):
        for t in words(j,4):
            for par,idx in [(1,0),(0,0),(0,1),(0,2)]:
                v=model(par,*[{t} if i==idx else set() for i in range(3)],set())
                for h in range(1,6):
                    for q in range(1,2*j+4):
                        w=pure(v,h,q)
                        if q%2:check(not w,t,par,idx,h,q,w)
                        if par:check(w==(set() if q%2 else model(1,pure({t},h,q//2),set(),set(),set())),t,par,h,q)
                        else:
                            y=model(0,*[read(w,x) for x in ('001100','011000','110000')],set())
                            check(y==w,t,par,idx,h,q,y^w)
                            if q%2==0:
                                z=formulas(*[{t} if i==idx else set() for i in range(3)],h,q//2)
                                check(model(0,*z,set())==w,t,idx,h,q,z)
    print('model passed')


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


def sections(x,y,F):
    C=lower(F,len(next(iter(F)))-1)
    if x==y:
        low='1110' if x else '1111'
        D=inflate(low,F)
        A=inflate('1101',F) if x else set()
        G=lift(F)
        H=None if G is None else inflate(low,G)
    elif x==0:
        D=inflate('1100',F)
        A=inflate('1010',F)
        H=inflate('0110',F)
    else:
        D=inflate('1000',F)^inflate('1101',C)
        A=inflate('0100',F)^inflate('1110',lower(F,1))
        G=lift(F)
        H=None
        if G is not None:
            J=append(G,0)^append(C,1)
            H=inflate('0010',F)^inflate('0111',C)^inflate('1000',J)^inflate('1101',lower(J,2))
    return D,A,H


def section_checks():
    hits0=0
    reject=0
    for x,y in product(range(2),repeat=2):
        rank=4 if x==y else 3
        for m in range(10):
            for r in range((rank-1)*m+1):
                for F in basis(m,r,rank)[1]:
                    D,A,H=sections(x,y,F)
                    if H is None:
                        reject+=1
                        continue
                    v=model(0,D,A,H,set())
                    err=equations(v)
                    check(not err,x,y,F,A,H,sorted(err)[:4])
                    hits0+=1
    print('section checks',hits0,'rejected by criterion',reject)


def hits(v,h=1,q=2):
    return {(s,tag(t)) for s in set(map(tag,v)) for t in pure({z for z in v if tag(z)==s},h,q) if tag(t)!=s}


def graph():
    live=states()
    labels=defaultdict(set)
    for t in live:
        m,r=sum(t)%2,wt(t)%2
        labels[m,r].add(tag(t))
        if (m,r)==(1,0):check(t[4]<2)
        if (m,r)==(0,1) and tag(t) in ['001100','010010','100001','101011',
                                       '110002','110101','111012']:check(t[4]<2)
    graph=edges(live)
    check(len(graph)==85 and len(live)==472)
    for z in product(range(2),repeat=2):
        print("sector",z,"labels",*sorted(labels[z]))
        for x in sorted(labels[z]):
            dest=['%d:%s>%s'%(h,''.join(map(str,u)),t)
                  for s,h,u,t in sorted(graph) if s==x]
            if dest:print(' ',x,*dest)
    paths={(x,y) for x,h,u,y in graph}
    for i,cnt in enumerate((48,17,2,0),1):
        check(len(paths)==cnt)
        if i==3:longest=paths
        paths={p+(y,) for p in paths for a,h,u,y in graph if p[-1]==a}
    print("two longest formal paths",sorted(longest))
    return longest


def direct_checks(paths):
    D={(1,0,0,0)}
    v=model(0,D,{(0,1,0,0)},{(0,0,1,0)},set())
    print('first extra failure',sorted(v),defects(v))
    check(defects(v)=={((3,1,0,0,0,0),(4,0,0,0,0))})
    for m,r,size in [(4,5,0),(6,7,1),(8,11,0),(12,11,1),(17,18,1)]:
        n,k=basis(m,r)
        print('direct rank-six sector',m,r,'columns',n,'kernel',len(k))
        check(len(k)==size)
    small=model(0,*sections(0,1,{(0,0,0)}),set())
    check(not defects(small) and read(small,'001100')=={(1,1,0,0)})
    line={(2,3,3,0),(3,2,2,1),(3,3,0,2)}
    check(not defects(line))
    for s in range(9):
        for r in range(3*s+1):
            for v in basis(s,r,4)[1]:
                if lower(lower(v,3),3):
                    check((s,r)==(8,9) and v==line)
    x=model(1,line,set(),set(),set())
    check(not defects(x) and len(x)==11)
    check(defects(proj(x))=={((7,7,1,1,1,0),(2,0,0,0,0))})
    y=model(0,*sections(1,1,{(1,1,1,1)}),set())
    check(not defects(y) and len(y)==17)
    check(defects(proj(y))=={((7,7,7,1,1,1),(2,0,0,0,0))})
    for v in [x,y]:
        print('raw projection fails',sum(next(iter(v))),wt(next(iter(v))),
              'support',len(v),'full defect',defects(proj(v)))
    for path in paths:
        check(set(zip(path,path[1:]))<=hits(y))
        z={t for t in y if tag(t)==path[0]}
        for i,s in enumerate(path[1:3]):
            z={t for t in pure(z,1,2) if tag(t)==s}
            check(bool(z)==(i==0))
    print("all longest-path edges individually present at X2, both composites die")


def dimL(s,r,n):
    # Solve the small L_n lifting system with both unknowns, subtract
    # kernel of projection. No extension assumptions on basis elements.
    if s<0 or r<0:return 0
    piv={}
    img=0
    for src in [False,True]:
        for t in fast(s,r+int(not src),n):
            eq={(src,h,q,u) for h,q,u in equations({t})}
            if src:
                eq^={(False,1,1,t)}
                for h in range(1,n+1):
                    eq^={(False,h,1,u) for u in mr(lower({t},n-1),n-h)}
            while eq:
                j=min(eq)
                if j not in piv:
                    piv[j]=eq
                    break
                eq^=piv[j]
            if src and not eq:img+=1
    return img


def dimI(s,r,n):
    if min(s,r)<0:return 0
    return len(basis(s,r,n)[1])


def image_dim(s,r):
    if min(s,r)<0:return 0
    if s%2 and r%2:return dimL((s-3)//2,(r-3)//2,4)
    if s%2:return dimL((s-1)//2,r//2,3)
    if r%2:return dimI((s-2)//2,(r-1)//2,3)
    return dimL((s-4)//2,(r-6)//2,4)



def small_lifts():
    cnt=0
    for s in range(13):
        for r in range(3*s+1):
            if s%2:pr=dimI(s,r,4)
            elif r%2:pr=dimI((s-2)//2,(r-1)//2,3)
            else:pr=dimI((s-4)//2,(r-6)//2,4)
            check(pr==dimL(s,r,4),s,r,pr)
            check(dimL(s,r,3)==(dimI(s,r,3) if s%2 or r%2 else 0),s,r)
            cnt+=1
    print('smaller-rank tests per rank',cnt)


def independent_count():
    # Independent exact rank-six kernels with unrestricted columns.
    tests=cols=0
    for m in range(1,13):
        for r in range(1-m%2,5*m+1,2):
            n,k=basis(m,r)
            tests+=1
            cols+=n
            if m%2:
                s=(m-1)//2
                R=r//2
                pred=dimI(s-2,R-5,6)+dimI(s,R,4)
            else:
                s=(m-2)//2
                R=(r-5)//2
                pred=(dimI(s-2,R-5,6)+dimI(s,R+2,4)
                      +dimL(s,R+1,4)+image_dim(s,R))
            check(pred==len(k),m,r,pred,len(k))
            for v in k:
                x='100000' if m%2 else '001100'
                d=read(v,x)
                G=proj(v)^proj(model(m%2,d,set(),set(),set()))
                check(not equations(G),m,r)
    print("unsieved GL6 checks",tests,"columns",cols)


if __name__=='__main__':
    p=graph()
    test()
    direct_checks(p)
    section_checks()
    small_lifts()
    independent_count()
    print("PASS")
```
