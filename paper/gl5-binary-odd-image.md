# The exact odd-weight lifting image and sharp binary support 48 in GL₅

Work over any field of characteristic two. Let $Nv_i=v_{i-1}$ for $i>0$ and $Nv_0=0$. We take invariants of the algebraic unipotent factor $U_n=1+\sum_{h=1}^{n-1}s_h N^h$ of the regular centralizer. The parameters are independent indeterminates. Write $E(t)$ for the sum of **distinct** words with counts $t$ in $\Gamma^m(k^n)$. Its weight is $\sum i t_i$. The normalizing torus grades the invariant space. Write $I_n(m,r)$ for its degree-$m$, weight-$r$ part, and use zero for invalid degrees or weights.

In rank five the counts are $(a,b,c,d,e)$. Let $P$ retain precisely the terms with $a,b,c,d$ all odd. These are the full terms.

**Main result.** For odd $r$, put $m=2n+\epsilon$ with $\epsilon\in\{0,1\}$ and set
$$
 s=n-1,\qquad R=(r-3-2\epsilon)/2.
$$
Project to the array $A$ obtained by reading low label 01100 in even degree and 10110 in odd degree, then halving off the four low bits as specified in §1. This gives a split exact sequence of vector spaces
$$
 0\longrightarrow I_4(s,R+1)\longrightarrow I_5(m,r)
 \stackrel{A}{\longrightarrow} J(s,R)\longrightarrow 0.
$$
Within $I_4(s,R)$ the image is precisely
$$
 J(s,R)=
 \begin{cases}
 I_4(s,R) &s\text{ odd},\\
 {}[1111]I_4((s-4)/2,(R-6)/2)&s,R\text{ even},\\
 {}[1100]I_3((s-2)/2,(R-1)/2)&s\text{ even},\ R\text{ odd}.
 \end{cases} \tag{1}
$$
The last line is exactly the subspace supported at fourth count zero. For invariant $A$, solvability of the first-order equations on the second array suffices for **existence** of an all-order lift. A chosen first-order solution can still fail. In the one case needing a correction to the natural leading reading we give a single contraction formula and a degree-16 example with an order-four defect before correction.

**Support consequence.** Over all degrees the smallest uniform upper bound on the largest number of orbit sums in a basis vector of $(\Gamma^m k^5)^{U_5}$ is **48**. In degree 424 the weight-297 space is a line supported on 48 terms. We give the upper and lower arguments below, including the smaller-rank and even-weight ingredients. All statements concern the specified algebraic action and the Jordan basis.

## 1. Operators and readings

Write $T_{h,q}$ for the coefficient of $s^q$ on $1+sN^h$, using $X_q,Y_q,Z_q,L_q$ for steps $1,2,3,4$. Order zero is identity, and a step beyond the module has zero positive coefficients. To move $u_i$ of letter $i$ to $i-h$ require $0\le u_i\le t_i$ for $i\ge h$ and $\sum u_i=q$, with other $u_i$ zero. The output and coefficient are
$$
 t'_j=t_j-u_j+u_{j+h},\qquad
 \prod_{i\ge h}\binom{t'_{i-h}}{u_i}.
 \tag{2}
$$
This counts which letters at each destination came from the move. The pure curves generate the group by triangular elimination.

Let $K$ be the intersection of the kernels of the four order-one operators. It is stable under the group since the group is commutative. On $K$ all odd coefficient operators vanish. Indeed, for $g(s)=1+sN^h$, its infinitesimal variation is $g(s)(1+\eta g(s)^{-1}N^h)$ with $\eta^2=0$. The tangent vector is a linear combination of the four powers of $N$, which act infinitesimally by zero on $K$. The derivative of the action on any such vector is zero, proving the claim in characteristic two. In particular weight parity on $K$ is stable.

If $e\ge j$ then the first $j$ counts of a present term in $K$ are odd, for $1\le j\le4$. To prove this inductively, the move from the terminal letter to position $j-1$ needs a competitor if its coefficient is nonzero. Such an input has one fewer terminal letter and a previously odd count lowered by one, contrary to induction. In particular nonfull terms have $e\le3$.

On full inputs every contributing move count is even by (2) in increasing order of $i$. The last low bit is $\epsilon$, so the full node $F_\epsilon$ consists of one inflated rank-five array, with high counts obtained by floor division by two. Every even-order operator there is its half-order counterpart, by Lucas.

On a nonfull input the reading label is
$$
 (a\bmod2,b\bmod2,c\bmod2,d\bmod2,e).
$$
The last count is **exact**, so final 2 and 3 are retained. The high array has four counts $\lfloor(a,b,c,d)/2\rfloor$. If $d<2$ throughout the array we may also use three counts. Denote inflation at a label $s$ by $[s]V$, extending shorter count vectors by zeros. Thus, for example, $[01010]E(i,j,k)=E(2i,2j+1,2k,1,0)$. For a full array use $[F_\epsilon]E(t)=E(2t+(1,1,1,1,\epsilon))$.

Use $\partial_j$ to lower count $j$ by one, with coefficient one and value zero when unavailable. Also use $M_j E(t)=(t_j+1)E(t+\mathbf e_j)$. We index these operators by a letter or by its position starting at zero. In particular $\partial_c$ lowers the third count. These normalizations matter for divided powers.

## 2. Finite certificate in all degrees

Here is the finite argument behind the reading list. Keep $a$ modulo two and for each other count retain $0,1$ exactly and represent larger counts by $2,3$ of the correct parity. Start with representatives satisfying the terminal observation in §1 at the represented terminal count. In testing an order-one move from $i$ of step $h$, if $t_i>0$ and $t_{i-h}$ is even, form $u=t-\mathbf e_i+\mathbf e_{i-h}$. Try every $j\ge h$ distinct from $i$ with $u_{j-h}$ odd. The only possible competing inputs are
$$
 u-\mathbf e_{j-h}+\mathbf e_j.
$$
For each originally large count whose representative drops below two, allow the alternative with two added as well. This covers all lifts because the change is at most two. The first count needs only parity since it never moves out. Repeatedly delete any state having a move without a possible distinct competitor. Induction on deletion rounds proves that no state supporting a vector of $K$ is lost. Full terms are separately killed by the order-one operators and cannot act as competitors.

The successive state counts are $240,176,156,152,148$, leaving 116 nonfull states. Here are their labels by degree and weight parity. For **even weight** the remaining fourth counts $d$ are all less than two, a further checked part of the certificate.

| $m$ parity | $r$ parity | Nonfull labels |
|---|---|---|
| even | even | 00000, 01010, 10001, 10100, 11011 |
| odd | even | 10000, 11010 |
| even | odd | 01100, 10010, 10111, 11000, 11002, 11101, 11103 |
| odd | odd | 10110, 11001, 11100, 11102 |

For even orders keep the low bits of the moves from nonterminal letters, but the **whole** move from the last letter. Test every positive even sum of these numbers bounded by the available counts. For an odd move the recipient after its own move must be even by (2). This low test is necessary for every lift, but imposes no high-bit sufficiency. The table below gives all surviving patterns with step one and no move of two terminal letters. We write the four moves in order $b,c,d,e$.

| Source | Moves | Destination | High pre-operation |
|---|---|---|---|
| 01010 | 1010 | 10100 | identity |
| 01010 | 1100 | $F_0$ | $\partial_c$ |
| 10001 | 0101 | $F_0$ | $\partial_c$ |
| 11011 | 0011 | $F_0$ | identity |
| 01100 | 1100 | 11000 | identity |
| 10110 | 0110 | 11100 | identity |
| 10111 | 0110 | 11101 | identity |

For each of these entries the high contribution at order $2Q$, $Q\ge1$, is $X_{Q-1}$ after the indicated pre-operation. Indeed only the second and third patterns borrow from a high count, each moving one $c$ out of an even count. Availability of the other moves is then the high-digit condition and all low factors are one. The output into $F_0$ has zero high fourth and fifth counts.

There are three more arrows, each with four step labels $h=1,2,3,4$:
$$
 11002\to11000,\qquad 11102\to11100,\qquad 11103\to11101.
$$
They move two terminal letters, with all other move counts even. The contribution at order $2Q$ is
$$
 M_{4-h}\,T_{h,Q-1}.
 \tag{3}
$$
Move the other letters first, then choose the two incoming letters in their final recipient. Lucas gives exactly the coefficient of $M_{4-h}$ on its high count. All remaining contributions are diagonal $T_{h,Q}$ on high arrays.

The replay verifies this list as an exact enumeration of the *necessary* low patterns. There are 19 step-labelled patterns and ten directed arrows. No destination is a source. Full-node internal changes of high terminal count are diagonal operations within that node. The strictly off-diagonal graph has square zero in this convention.

## 3. Odd weights and the two-array equations

Put $m=2n+\epsilon$ and $R=(r-3-2\epsilon)/2$ for odd $r$. Use rank-four arrays $A,H$ of degree $n-1$ and respective weights $R,R+1$. Put $B=\partial_d A$. The complete parametrization of $K$ is

| Degree parity | Readings | Array |
|---|---|---|
| even | 01100, 10010 | $A$ |
| even | 10111, 11002 | $B$ |
| even | 11103 | $\partial_d B$ |
| even | 11000 | $H$ |
| even | 11101 | $\partial_c A+\partial_d H$ |
| odd | 10110, 11001 | $A$ |
| odd | 11102 | $B$ |
| odd | 11100 | $H$ |

For verification, denote the array at label $s$ by $V_s$. For even degree the distinct order-one equations from (2) are
$$
\begin{aligned}
 V_{01100}&=V_{10010},&
 V_{10111}&=V_{11002},\\
 V_{10111}&=\partial_d V_{01100},&
 V_{11103}&=\partial_d V_{11002},\\
 V_{11101}&=\partial_c V_{10010}+\partial_d V_{11000}.
\end{aligned}
$$
For odd degree they are $V_{10110}=V_{11001}$ and $V_{11102}=\partial_d V_{11001}$. These equations account for every label from §2. In particular the parametrization involves no choices of independent opposite readings.

Since $K$ is stable, it suffices to track its two free coordinates. By §2, for $Q\ge1$ the action of $T_{h,2Q}$ has coordinates
$$
 \left(T_{h,Q}A,\quad T_{h,Q}H+
 \mathbf1_{h=1}X_{Q-1}A+M_{4-h}T_{h,Q-1}\partial_d A\right).
 \tag{5}
$$
Thus the kernel of projection to $A$ is stable and the quotient has ordinary rank-four action with Frobenius substitution. For invariance, $A$ must be invariant. Then $B$ is invariant since contraction with the last covector is equivariant. The **exact** remaining conditions are
$$
 X_1H=A+M_3B,\quad Y_1H=M_2B,\quad Z_1H=M_1B,\quad M_0B=0,
 \qquad T_{h,Q}H=0\quad(Q>1).
 \tag{6}
$$
In particular the last step-four contribution $M_0B$ vanishes automatically on invariant $A$: a positive fourth count forces an odd first count.

The first right side in (6) is the projection $\Pi A$ to even $d$. The kernel at $A=0$ is therefore precisely $I_4(s,R+1)$ via the table. All arrays here use the prescribed bidegrees, including when a zero source is paired with a nonzero kernel. A weight $R=-1$ allows a kernel even though the source is zero. Negative degrees produce zero throughout.

## 4. Proof of the image and sections

Use four-digit labels with zero padding on the right, e.g. $[1100]E(i,j,k)=E(2i+1,2j+1,2k,0)$. From here on the counts $(a,b,c,d)$ are in the **rank-four** array $A$. We use two observations from the order-one equations of $A$ itself.

* The terminal argument of §1 gives $a$ odd if $d>0$, $b$ odd if $d\ge2$, $c$ odd if $d\ge3$. Also, at $d=1$, odd $c$ forces odd $b$. Otherwise the $c\to b$ move under $X_1$ has no competitor. The possible $b\to a$ input has even first count at $d=1$, and a $d\to c$ move would have even output count $c-1$.
* At $d=0$, if $a$ is even and $c>0$, the $Y_1$ move $c\to a$ requires the partner $(a+1,b-1,c-1,1)$ with $b$ odd. Its second count is even, so $c-1$ is even by the previous observation. Thus $c$ is odd.

Since $b+d\equiv R$ and $a+c\equiv s-R$ modulo two, there are four cases. For clarity the sections are
$$
\begin{array}{c|c|l|l}
s&R&A&H\\ \hline
1&1&[1110]F &[1101]F\\
1&0&[1000]D+[1101]\partial_cD &[0100]D+[1110]\partial_bD\\
0&0&[1111]F &0\\
0&1&[1100]G &[1010]G
\end{array}\tag{7}
$$
Here the first two columns show parities. The array $F$ has rank four, and $D,G$ have rank three. Each indicated high array is invariant. All formulas are linear over the given field.

### Odd $s$, odd $R$

If $d>0$, the observations force $a,b,c$ odd and $d$ even. If $d=0$, $b$ is odd and even $a,c$ would imply $c=0$. But then the $b\to a$ move is nonzero and the possible competing $c\to b$ move has even output count $b-1$. Thus $A=[1110]F$ for $F\in I_4((s-3)/2,(R-3)/2)$ by full-digit removal. Conversely all such $F$ work.

In $H=[1101]F$, the only possible odd move is $d\to c$ under step one. The other moves are even by fullness of the first two digits. Hence the even orders are the corresponding high operators and $X_{2Q+1}H=[1110]X_QF$ by (2). Odd orders at larger steps vanish. This gives (6), since $\Pi A=A$ and $M_2B=M_1B=0$.

### Odd $s$, even $R$

Positive $d$ requires $a$ odd, $c$ even, hence $d=1$ and $b$ odd. At $d=0$, $b$ is even, so $a$ must be odd and $c$ even. Under $X_1$ the $c\to b$ and $d\to c$ moves tie these two readings exactly as in (7). At even orders all moves on these labels are even. In fact $a$ odd forces even moves out of $b$ in step one, and $d\le1$ with even total then precludes an odd pair of moves out of $c,d$ since at $d=1$ the second count is odd. For step two use the odd first count. Thus $D\in I_3((s-1)/2,R/2)$, and conversely all such $D$ give invariant $A$ by equivariance of $\partial_c$.

Write $H_0=[0100]D$. Its first outputs are $[1000]D$ under $X_1$, $[1110]\partial_cD$ under $Y_1$, and zero under $Z_1$. These are exactly the required right sides. More generally
$$
\begin{aligned}
 X_{2Q+1}H_0&=[1000]X_Q D,&
 Y_{2Q+1}H_0&=[1110]Y_Q\partial_c D,\\
 X_{2Q}H_0&=[0100]X_QD+[1110]X_{Q-1}\partial_cD &&(Q\ge1).
\end{aligned}
$$
For the extra summand the moves out of both $b,c$ are odd, borrowing one high $c$. An odd move out of $c$ alone in step one is blocked by the odd $b$. All even step-two orders just read high digits. These are direct instances of (2). Now $\partial_b X_Q=X_Q\partial_b+X_{Q-1}\partial_c$ for $Q\ge1$ on rank three, by applying the covector to $1+tN$. Also $\partial_b$ commutes with step two. Adding the full term $[1110]\partial_bD$ cancels the extra even contribution in every order with no new odd output.

### Even $s$, even $R$

At positive $d$ all counts are odd. At $d=0$ even $a$ requires $c=0$, so all four counts there are even. Such a term is outside the image of $X_1$ since every nonzero output needs an odd recipient. It is retained by $\Pi$ and hence impossible in a lift. The other $d=0$ terms have $a,c$ odd and $b$ even. Their $c\to b$ move cannot be canceled except by a term with even $a$ at $d=0$, already excluded, since a $d\to c$ move has even recipient. This leaves $[1111]F$ exactly as in (1), which has zero right sides in (6).

We record a useful fact **before** imposing liftability. The same argument allows only a pure $(a,b,0,0)$ with $a,b$ even and its possible partner with $c=1$, besides the full block. The partner has odd first count. At positive even orders it has only even moves, as do the pure and full blocks. Thus the full projection of any invariant is invariant here, and the halved pure term must itself be invariant if present.

### Even $s$, odd $R$

At $d>0$, $a$ is odd and $c$ even, so $d\le2$. Suppose a term $(a,b,c,1)$ occurs, with $b$ even. The equation $Z_1H=M_1B$ forces precisely the same coefficient at $(a-1,b+1,c,1)$ in $H$, by reading $(a,b+1,c,0)$. Its $X_1$ move from $b$ then contributes to $(a,b,c,1)$, with no competitor since the other recipients $b,c$ are even. But $\Pi A$ is zero there. This eliminates all $d=1$ terms without restrictions on other coefficients of $H$.

A $d=2$ term would now have an uncanceled $d\to c$ move in $X_1A$. At $d=0$ even $a$ would imply positive odd $c$ requiring a $d=1$ partner. Only label 1100 with exact $d=0$ remains. Its even orders are digitwise and its odd orders vanish. Hence the last line of (1), also proving the asserted equivalence with support at $d=0$. For $H=[1010]G$ the only possible odd move is $c\to b$ under step one, giving $X_{2Q+1}H=[1100]X_QG$. This solves (6).

All exclusions used only the first-order equations for $H$, while the sections solve all orders. This proves (1).

## 5. Exact controls

* At $(s,R)=(4,2)$, $E(2,2,0,0)+E(3,0,1,0)$ is invariant and fails the all-even output test. At $(4,3)$, $E(1,3,0,0)+E(2,1,1,0)+E(3,0,0,1)$ is invariant and fails the joint $Z_1,X_1$ test. The rank-five sectors $(m,r)=(10,7),(10,9)$ have respectively 11 and 18 columns with kernel dimensions 1 and 0. The first kernel is entirely killed by the projection to $A$.
* Take $D=E(1,1,1)$, giving $(s,R)=(7,6)$ and
$$
 A=E(3,2,2,0)+E(3,3,0,1),\qquad H_0=E(2,3,2,0).
$$
The first three orders on the rank-five vector from $A,H_0$ vanish. But $X_2H_0=E(3,3,1,0)$, so at rank five $X_4$ gives $E(7,7,2,0,0)$ in bidegree $(16,15)$ of the input, or $E(7,7,3,0,0)$ for $(17,17)$. The correction adds $E(3,1,3,0)$ to $H_0$. The full kernels in these two sectors are lines, with 9 and 7 supporting words respectively in the orbit basis. Thus the corrected arrays are forced for this $A$.

## 6. The smaller-rank support estimates

Here support counts nonzero coefficients of orbit sums. We include the binary estimates to make the support consequence independent of other notes.

**Rank three.** At fixed degree and weight the invariant space is at most a line with support at most two. Indeed $c>0$ forces odd $a$, and $c\ge2$ forces odd $b$ by the terminal argument. In degree $j$ and weight $w$, $a=j-w+c$ and $b=w-2c$. If any $c\ge2$ occurs then all positive $c$ terms have odd $a,b$ and the same parity of $c$. A pure term with even $a$ could not cancel its $b\to a$ move since $b$ is odd. A pure term with odd $a$ belongs to the same block. Remove one full digit and recurse. Otherwise there are only the slots $c=0,1$. If both exist as candidate terms with $a$ odd at $c=1$, the pure term has even $a$ and positive $b$, so the $X_1$ equation has at most a line of solutions. The singleton case is immediate.

**Rank four.** Each homogeneous invariant space has a basis with support at most eight per vector. For odd degree use §4, which classifies the entire source in the two odd-degree cases. Remove the full digit when the weight is odd, or use the two rank-three readings of $D$ otherwise. For even degree and even weight, use the separate full block and at most two residual terms established before imposing liftability in §4. Each full removal decreases degree. The only case left has even degree $j$ and odd weight $w$.

Embed that case in rank five by zero terminal count. Invariance is unchanged since the four-letter subspace is stable and the last step acts trivially there. In the even-degree table in §3, terminal count zero requires $\partial_d A=0$ and $\partial_d H=\partial_c A$. Thus $A$ is rank three and
$$
 H=H'+(\partial_c A)_{d=1},
$$
where $H'$ is rank three at $d=0$ and the subscript appends the indicated count. In rank four this gives two copies of $A$, one copy of $\partial_c A$, and one of $H'$. By (6), $A$ is invariant and
$$
 X_1H'=\Pi_c A,\quad Y_1H'=M_1\partial_c A,\quad
 T_{h,Q}H'=0\ (Q>1).
$$
Here $\Pi_c$ keeps even $c$. Indeed a move of the appended letter contributes $M_{3-h}T_{h,Q-1}\partial_c A$ to the $d=0$ reading for $h\le3$, zero for $Q>1$ by invariance. At step one $M_2\partial_c$ keeps odd $c$.

The right side for $Y_1H'$ vanishes. A contribution requires $c>0$ with even $b$ in $A$, so $c=1$. Its $c\to b$ move needs a pure partner with both first counts even. This is impossible in $X_1H'=\Pi_c A$. Consequently every positive $c$ in $H'$ has odd $a$. At even orders all moves on $H'$ are even, since the pure term has only one outgoing letter type and positive $c$ terms have odd first count. Thus each low block of $H'$ has invariant high digits. Its positive $c$ terms share one low block by fixed degree and weight, giving at most two such terms and at most one extra pure term.

This gives at most eight terms unless $A$ has two positive $c$ terms, which have the same parity of $c$. If odd, $H'$ itself is invariant and has at most two terms. If even, each $(a,b,c)$ of $A$ forces $(a,b-1,c+1)$ in $H'$ under $X_1$, since the other competitor has even first count at positive third count. These exhaust the two positive slots and both have third count at least three. Any pure term in $H'$ would have even first count by the fixed degree and weight, and its positive second count would give a $b\to a$ move with no $c=1$ partner and no pure target in $\Pi_c A$. This proves the eight-term estimate.

## 7. Even rank-five weights for the support comparison

Write $m=2n+\epsilon$, $r=2u$. Every element of $K$ in this bidegree has a unique expression
$$
 [F_\epsilon]F+\sigma_\epsilon(D)
$$
where $F$ has rank five, degree $n-2$, weight $u-3-2\epsilon$, and $D$ has rank three, degree $n$, weight $u$. These are arbitrary arrays at this stage. The formulas are
$$
\begin{aligned}
 \sigma_0(D)={}&[00000]D+[01010]\partial_cD+[10001]\partial_cD\\
 &+[11011]\partial_c^2D+[10100]\partial_bD
   +[F_0]\partial_b\partial_c D,\\
 \sigma_1(D)={}&[10000]D+[11010]\partial_cD.
\end{aligned}
\tag{4}
$$
The mixed contraction in the last full term of $\sigma_0$ is padded by zero fourth and fifth counts.

To verify the parametrization, write $D,A,B,C,W$ for readings $00000,01010,10001,11011,10100$. For each order-one operator the following list gives every nonzero output row before the equations are imposed. A row is set equal to zero.

| Operator | Output label | Row |
|---|---|---|
| $X_1$ | 01100 | $\partial_cD+A$ |
| $X_1$ | 11000 | $\partial_bD+W$ |
| $X_1$ | 10010 | $A+B$ |
| $X_1$ | 11101 | $\partial_cB+C$ |
| $Y_1$ | 10100 | $\partial_cD+B$ |
| $Y_1$ | 11110 | $\partial_cA+C$ |
| $Z_1$ | 11000 | $A+B$ |

Here 11110 denotes exact terminal count zero at the output. For odd degree only one equation remains, $X_1$ at 11100, equating the 11010 array with $\partial_c$ of 10000. These rows follow from (2). The full array is unconstrained at order one, so including the mixed contraction in (4) just changes the free coordinate by a linear shear.

**Why the shear works.** On rank three $\partial_c$ commutes with all pure actions. Contraction by the second covector satisfies
$$
 \partial_b X_Q=X_Q\partial_b+X_{Q-1}\partial_c
$$
by applying the covector to $1+sN$, and commutes with higher steps. Thus the arrow into 10100 supplies precisely the correction needed for $\partial_bD$. The three arrows into $F_0$ together give
$$
 X_{Q-1}(\partial_cA+\partial_cB+C)
 =X_{Q-1}\partial_c^2D.
$$
In characteristic two, three equal terms sum to one copy. This is exactly the correction for $\partial_b\partial_cD$. Consequently
$$
 T_{h,2Q}\sigma_\epsilon(D)=\sigma_\epsilon(T_{h,Q}D)
$$
in all steps, with absent steps interpreted as zero for positive order. Odd orders vanish by §1. The same intertwining holds on the separate full inflation. Thus for even weights the two spaces of invariant high arrays are independent. Inflation preserves support and the rank-three section costs at most six terms per input term.

## 8. Sharpness in rank five

**Upper bound.** Induct on degree. Section 7 handles even weights with a high rank-five problem of smaller degree and a rank-three cost of at most twelve. In odd weight the kernel part has at most two labelled copies of a rank-four invariant, hence at most 16 terms per basis vector. For the image use (7).

* Odd $s,R$ give at most eight terms in $F$ by §6. The 11101 reading vanishes because $\partial_c A=\partial_d H$. The remaining readings in §3 give at most six terms per term of $F$.
* Even $s,R$ give at most eight terms in $F$ and $H=0$, again at most six readings.
* Odd $s$ and even $R$ give at most four terms each in $A,H$ by the rank-three bound. Even $s$ and odd $R$ give at most two each. The table always costs at most $6|\operatorname{supp} A|+2|\operatorname{supp} H|$.

Taking a lifted basis together with a kernel basis proves the upper bound.

**Lower bound.** Let $V$ be the rank-four sum of the eight terms
$$
 \begin{aligned}
 &(22,23,5,0),\ (23,21,6,0),\ (23,22,4,1),\ (23,23,2,2),\\
 &(30,7,13,0),\ (31,5,14,0),\ (31,6,12,1),\ (31,7,10,2).
 \end{aligned}
$$
The finite base calculation $I_4(50,33)=kV$ is certified by the replay. For each of the 108 columns $t$ take the set of rows $(h,q,t')$ with positive $q$ and nonzero coefficient (2). Successively cancel the lexicographically first row against the earlier pivot there, recording the same symmetric differences on the unit coordinate vectors. There are 107 pivots and the unique dependence above. The replay separately checks the multivariate polynomial action on $V$. Binary ranks are unchanged by extension of the field.

Set
$$
 F=[1111]V,\qquad A=[1110]F,\qquad H=[1101]F.
$$
Then $I_4(104,72)=kF$. Indeed the only potential extra pure term has high counts $(16,36,0)$, which fail $X_1$ by the odd recipient 17. Section 4 then eliminates its possible partner. Thus $I_4(211,147)=kA$ by the odd-odd case.

Also $I_4(211,148)=0$. The odd-even case reduces this to $I_3(105,74)$. The second count there is even, excluding $c\ge2$, and $c=1$ would give even $a=32$. The remaining term $(31,74,0)$ fails $X_{32}$ since $\binom{63}{32}$ is odd. Hence the kernel cannot change the chosen lift.

It follows from (1) that $I_5(424,297)$ is exactly the line obtained from $(A,H)$ by the even-degree table of §3. Each term of $F$ has positive fourth count, so each term of $A$ has fourth count at least two. Both contractions by $d$ in the table retain all eight terms. The 11101 reading cancels. The other six readings occupy disjoint labels of eight terms each, giving 48. The replay also checks all positive pure coefficients directly on the resulting 48-term vector without using the recursion. Any basis even without a homogeneity requirement has a member with nonzero projection to this line, and projection does not increase support.

In fact the same lower bound holds in degrees $424+512j$ for all integers $j\ge0$. Add $512j$ to the first count in all weights at most 297. This is a bijection on the indicated word bases since the smaller degree already exceeds 297. Formula (2) is unchanged by Lucas since every move into the first count is at most 297. The weight-297 invariant line is thus carried to a line with the same support.

## 9. Reproduction

Save the code below as `gl5_binary_odd_image.py` and run `python3 gl5_binary_odd_image.py` with Python 3.9 or newer. Only standard-library modules are used. The state sieve in §2 and the finite rank calculation for $V$ are the finite parts of the proof. Additional independent controls compare the first-order and all-order projected kernels with (1) for all 425 sectors $0\le s\le16,\ 0\le R\le3s$, and the full rank-five kernels with the lifted model for 306 odd-weight sectors through degree 17 (13,002 columns). The latter checks also expand the independent parameters on each proposed basis element. The all-degree conclusions use the identities and induction above.

This is a representation calculation for algebraic group invariants with support measured in a chosen basis. It asserts no arithmetic or geometric identification.

An independent coefficient elimination recovered rank 107 on the 108 rank-four columns and verified every positive pure coefficient on the 48-term rank-five witness.

```python
#!/usr/bin/env python3
"""GL5 at 2. Run with Python >=3.9. Only standard library imports."""
from itertools import product
from collections import defaultdict
from math import comb


def check(ok, *msg):
    if not ok:
        raise AssertionError(msg)


def full(t, p):
    return all(a % p == p-1 for a in t[:4])


def states(p):
    # Exact quotient for first residues, finite overapproximation for support.
    # First count is tested only modulo p. Other counts are stored exactly
    # below p, modulo p with a positive high digit otherwise.
    def label(t):
        return (t[0]%p,)+tuple(x if x<p else p+x%p for x in t[1:])

    def successors(t, h, i, j):
        # Undo the j move after doing i. Inputs differ by at most two
        # in a coordinate, so adding one extra p realizes every large label.
        z=list(t)
        z[i]-=1
        z[i-h]+=1
        if z[j-h]%p == 0:
            return
        z[j-h]-=1
        z[j]+=1
        choices=[[x,x+p] if k and t[k]>=p and x<p else [x]
                 for k,x in enumerate(z)]
        for y in product(*choices):
            yield label(y)

    def admissible(t, alive):
        for h in range(1,5):
            for i in range(h,5):
                if t[i] and (t[i-h]+1)%p:
                    if not any(u in alive for j in range(h,5) if j!=i
                               for u in successors(t,h,i,j)):
                        return False
        return True

    alive=set()
    for t in product(range(p), *[range(2*p) for _ in range(4)]):
        # The first-order staircase, using only guaranteed lower bounds.
        if all(t[i]%p==p-1 for i in range(min(t[4],4))):
            alive.add(t)
    sizes=[len(alive)]
    while True:
        prev=alive
        alive={t for t in prev if admissible(t,prev)}
        if alive==prev:
            break
        sizes.append(len(alive))
    print("p =",p,"successive state counts",sizes)
    return [t for t in alive if not full(t,p)]


def tag(t):
    return ''.join(str(x%2) for x in t[:4])+str(t[4])


def edge_data():
    edges = {}
    for x,h,v,y in [("01010",1,"1010","10100"),("01010",1,"1100","11110"),
                    ("10001",1,"0101","11110"),("11011",1,"0011","11110"),
                    ("01100",1,"1100","11000"),("10110",1,"0110","11100"),
                    ("10111",1,"0110","11101")]:
        edges[x,h,tuple(map(int,v))]=y
    for x,y in [("11002","11000"),("11102","11100"),("11103","11101")]:
        for h in range(1,5):
            edges[x,h,(0,)*(4-h)+(2,)]=y
    return edges


def sieve():
    live=states(2)
    labels=defaultdict(set)
    edges={}
    for t in live:
        check(t[4]<=3)
        key=(sum(t)%2,wt(t)%2)
        labels[key].add(tag(t))
        if key[1]==0:
            check(t[3]<=1,"even-weight fourth count",t)
        for h in range(1,5):
            for bits in product(*(range(min(1,t[i])+1) for i in range(h,4)),
                                range(t[4]+1)):
                if not sum(bits) or sum(bits)%2:
                    continue
                u=list(t)
                for i,b in enumerate(bits,h):
                    if (b&1) and (u[i-h]&1):
                        break
                    u[i-h]+=b
                    u[i]-=b
                else:
                    keyedge=(tag(t),h,bits)
                    check(edges.setdefault(keyedge,tag(u))==tag(u))
    check(edges==edge_data(),edges)
    rows=["00000 01010 10001 10100 11011","01100 10010 10111 11000 11002 11101 11103",
          "10000 11010","10110 11001 11100 11102"]
    check([' '.join(sorted(labels[k])) for k in sorted(labels)]==rows)
    check(set(x for x,h,v in edges).isdisjoint(edges.values()))
    print("states",len(live),"residual labels",sum(map(len,labels.values())),
          "patterns",len(edges),"arrows",len({(x,y) for (x,h,v),y in edges.items()}))
    return live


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
    # A residual reading has four high counts. Even-weight small readings
    # have only three. The full reading may have five high counts.
    return tuple(int(bit)+2*x for bit,x in zip(s,t+(0,)*(5-len(t))))


def inflate(s,v):
    return {raw(s,t) for t in v}


def lower(v,i):
    return {t[:i]+(t[i]-1,)+t[i+1:] for t in v if t[i]}


def raise_dp(v,i):
    return {t[:i]+(t[i]+1,)+t[i+1:] for t in v if t[i]%2==0}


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


def check_edges(live):
    # Coefficient-level factorization on individual states and larger lifts.
    edge=edge_data()
    seen=set()
    tests=0
    for base in live:
        for shift in (0,2,6):
            t=tuple(x+shift if i==0 or (i<4 and x>=2) else x
                    for i,x in enumerate(base))
            s=tag(t)
            a={tuple(x//2 for x in t[:4])}
            for h in range(1,5):
                for Q in (1,2,3,4):
                    out=inflate(s,pure(a,h,Q))
                    for (x,j,bits),y in edge.items():
                        if x!=s or h!=j:continue
                        if bits[-1]==2:
                            z=raise_dp(pure(a,h,Q-1),4-h)
                        else:
                            z=a
                            for i,n in enumerate(bits,h):
                                if i<4 and n>int(s[i]):
                                    z=lower(z,i)
                            z=pure(z,h,Q-1)
                        if z:seen.add((x,h,bits))
                        out ^= inflate(y,z)
                    check(out==pure({t},h,2*Q),"edge",t,h,Q,out)
                    tests+=1
    check(seen==set(edge))
    print("single-column factorization checks",tests,"patterns exercised",len(seen))


def words(m,n):
    if n==1:
        yield (m,)
    else:
        for i in range(m+1):
            for t in words(m-i,n-1):
                yield (i,)+t


def check_forms():
    ne=no=0
    for m in range(8):
        for t in words(m,3):
            for par in (0,1):
                v=even({t},par)
                for h in range(1,5):
                    for q in range(1,2*m+par+1):
                        out=even(pure({t},h,q//2),par) if q%2==0 else set()
                        check(pure(v,h,q)==out,"even",t,par,h,q)
                        ne+=1
        for t in words(m,4):
            for par in (0,1):
                for A,H in [({t},set()),(set(),{t})]:
                    v=odd(A,H,par)
                    for h in range(1,5):
                        for Q in range(m+2):
                            # Low-order Lie equations and all even coefficients
                            # on the two-array model, without assuming invariance.
                            z=pure(A,h,Q)
                            y=pure(H,h,Q)
                            if Q:
                                if h==1:y^=pure(A,1,Q-1)
                                y^=raise_dp(pure(lower(A,3),h,Q-1),4-h)
                            check(pure(v,h,2*Q)==odd(z,y,par),"odd",t,par,h,Q,A,H)
                            check(not pure(v,h,2*Q+1),"odd order",t,par,h,Q)
                            no+=1
    print("even model checks",ne,"odd model pairs",no)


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


def basis(m,r,rank=5):
    # Exact Gaussian elimination in F2. All columns in this weight,
    # every positive pure coefficient, including non-powers.
    cols=[t for t in words(m,rank) if wt(t)==r]
    piv={}
    ker=[]
    for t in cols:
        a={(h,q,u) for h in range(1,5) for q in range(1,sum(t[h:])+1)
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


def read(v,tag):
    return {tuple(x//2 for x in t[:len(tag)]) for t in v
            if all(x%2==int(y) for x,y in zip(t,tag))}


def witness(A,s,R):
    # None means no lift. Empty H means no correction needed.
    if s%2 and R%2:
        F=read(A,'1110')
        check(A==inflate('1110',F))
        return inflate('1101',F)
    if s%2:
        D=read(A,'100')
        check(A==inflate('1000',D)|inflate('1101',lower(D,2)))
        return inflate('0100',D)|inflate('1110',lower(D,1))
    if R%2:
        if lower(A,3):return None
        G=read(A,'110')
        check(A==inflate('1100',G))
        return inflate('1010',G)
    return set() if A==inflate('1111',read(A,'1111')) else None


def vector_basis(vectors):
    piv={}
    for v in vectors:
        while v:
            key=min(v)
            if key not in piv:
                piv[key]=v
                break
            v=v^piv[key]
    return piv


def compare(span1,span2):
    a=len(vector_basis(span1))
    b=len(vector_basis(span2))
    c=len(vector_basis(span1+span2))
    check(a==b==c,a,b,c,span1,span2)


def lifted_image(s,R,one_only):
    # Impose all pure equations directly on A, and first or all orders on
    # unknown H. Eliminate H first, so the resulting basis is projected.
    piv={}
    image=[]
    for first in (False,True):
        for t in words(s,4):
            if wt(t)!=R+(not first):continue
            v={t}
            eq=set()
            for h in range(1,5):
                for q in range(1, s+1 if first or not one_only else 2):
                    eq.update((int(first),h,q,u) for u in pure(v,h,q))
                if first:
                    z=raise_dp(lower(v,3),4-h)
                    if h==1:z^=v
                    eq.update((0,h,1,u) for u in z)
            if not first:v=set()
            while eq:
                j=min(eq)
                if j not in piv:
                    piv[j]=eq,v
                    break
                eq^=piv[j][0]
                v=v^piv[j][1]
            if not eq and v:image.append(v)
    return image


def predicted(s,R,src):
    if s%2:return src
    if R%2:
        if s<2:return []
        return [inflate('1100',g) for g in basis((s-2)//2,(R-1)//2,3)[1]]
    if s<4 or R<6:return []
    return [inflate('1111',f) for f in basis((s-4)//2,(R-6)//2,4)[1]]


def check_image():
    total=passes=failures=0
    for s in range(17):
        for R in range(3*s+1):
            src=basis(s,R,4)[1]
            pr=predicted(s,R,src)
            both=lifted_image(s,R,False)
            first=lifted_image(s,R,True)
            compare(pr,both)
            compare(pr,first)
            total+=1
            passes+=len(pr)
            failures+=len(src)-len(pr)
            for A in pr:
                H=witness(A,s,R)
                check(H is not None,s,R,A)
                B=lower(A,3)
                for h in range(1,5):
                    target=raise_dp(B,4-h)
                    if h==1:target^=A
                    check(pure(H,h,1)==target)
                    for q in range(2,s+1):check(not pure(H,h,q))
    print("rank-four projected comparisons",total,"image dimensions summed",passes,
          "source codimensions summed",failures)


def check_rank_five():
    total=columns=dim=0
    for m in range(1,18):
        par=m%2
        s=m//2-1
        for r in range(1,4*m+1,2):
            R=(r-3-2*par)//2
            found,k=basis(m,r)
            total+=1
            columns+=found
            dim+=len(k)
            model=[]
            if s>=0:
                src=basis(s,R,4)[1]
                for A in predicted(s,R,src):
                    H=witness(A,s,R)
                    model.append(odd(A,H,par))
                for H in basis(s,R+1,4)[1]:
                    model.append(odd(set(),H,par))
            check(len(model)==len(k),m,r,model,k)
            compare(model,k)
            for v in model:check(not defects(v),m,r,v)
            if (m,r) in [(10,7),(10,9),(16,15),(17,17)]:
                print("GL5 sector",m,r,"columns",found,"kernel",len(k),"support",
                      [len(v) for v in model])
    print("GL5 kernel comparisons",total,"columns",columns,"dimension sum",dim)


def controls():
    for R,A in [(2,{(2,2,0,0),(3,0,1,0)}),
                (3,{(1,3,0,0),(2,1,1,0),(3,0,0,1)})]:
        check(not defects(A))
        check(witness(A,4,R) is None)
        check(not lifted_image(4,R,True))
        check(not lifted_image(4,R,False))
        print("rejected source",4,R,"kernel dimension",len(basis(4,R+1,4)[1]))
    D={(1,1,1)}
    A={(3,2,2,0),(3,3,0,1)}
    H0={(2,3,2,0)}
    H=witness(A,7,6)
    check(H==H0|{(3,1,3,0)})
    check(not defects(A) and not defects(D))
    check(pure(H0,1,2)==inflate('1110',lower(D,2))=={(3,3,1,0)})
    check(pure(H,1,2)==set())
    check(all(pure(H0,h,1)==pure(H,h,1) for h in range(1,5)))
    for par in (0,1):
        v=odd(A,H,par)
        v0=odd(A,H0,par)
        check(not defects(v))
        check(all(not pure(v0,h,q) for q in range(1,4) for h in range(1,5)))
        bad=pure(v0,1,4)
        check(bad==odd(set(),{(3,3,1,0)},par))
        print("uncorrected X4",par,sorted(bad),"corrected invariant",sorted(v))


def sharp():
    # Independent full rank-four calculation at the base weight
    n,k=basis(50,33,4)
    check(n==108 and len(k)==1 and len(k[0])==8,n,k)
    v=k[0]
    check(not defects(v))
    print("degree-50 rank-four kernel",n,len(k),sorted(v))
    F=inflate("1111",v)
    A=inflate("1110",F)
    H=witness(A,211,147)
    check(H==inflate("1101",F))
    check(all(t[3]>=3 for t in H))
    check(lower(A,2)==lower(H,3))
    lifted=odd(A,H,0)
    check(len(lifted)==48)
    check(all(sum(t)==424 and wt(t)==297 for t in lifted))
    check(len({t for t in lifted if tag(t)=="11000"})==8)
    # Verify the large example on every pure coefficient by expanding
    # all choices of moves only once per step. No digit recursion.
    for h in range(1,5):
        out=set()
        def visit(i,total):
            if i==5:
                if total:
                    out.symmetric_difference_update([(total,tuple(a))])
                return
            x=a[i-h]
            for j in range(a[i]+1):
                if not x&j:
                    a[i-h]+=j
                    a[i]-=j
                    visit(i+1,total+j)
                    a[i]+=j
                    a[i-h]-=j
        for t in lifted:
            a=list(t)
            visit(h,0)
        check(not out,h,len(out))
    print("degree 424 weight 297 support",len(lifted),"all positive pure coefficients vanish")


if __name__=="__main__":
    check_edges(sieve())
    check_forms()
    controls()
    check_image()
    check_rank_five()
    sharp()
    print("PASS")
```
