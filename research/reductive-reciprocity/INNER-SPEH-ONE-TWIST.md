# At most one exceptional twist in each of two progressions

**Correction and working draft for independent review, 2 January 2027.** The first version claimed at most one twist overall. That conclusion depended on an inverted cube root of unity in the [sign calculation](INNER-SPEH-EXPLICIT-SIGN.md). At three the derivative actually has zero upper class. One must allow a larger local denominator. The following comparison retains the single-exception bound on the unit progression and gives another such bound on the nonunit progression. It does not use cup surjectivity.

## Statement

Use the specified signed seed of [the monodromy draft, §9](jl-monodromy/jl-monodromy.pdf) with quotient sign $-1$ at seventeen. Put $b_m=\dim_E H^2(G,W(m))$. The revised proposed bound is
$$
                          \sum_{m\ge3} b_m\le 2.
$$
At most one contributing twist can be $5\bmod6$, at most one can be $1\bmod6$, and there are no others. There is **no** assertion that either exists.

There is a more precise integral statement. Put $\mathcal O=\mathbf Z_3[i]$, $E=\mathbf Q_3(i)$, $T=\mathrm{Ad}^0$ of the chosen lattice, $W=T[1/3]$, $G=G_{\mathbf Q,S}$, $S=\{2,3,5,17,\infty\}$. For a negative even integer $n$ put
$$
 D_n=\ker\left(H^1(G,W(n)/T(n))\longrightarrow
             \bigoplus_{q=2,3,5,17}H^1(\mathbf Q_q,W(n)/T(n))\right).
$$
Let $a$ be the depth of the ordinary extension at three as defined below, with $a\ge2$. For each $r\ge1$ and each progression separately, the negative even $n$ for which $D_n$ contains a class of order $3^r$ satisfy the following restrictions.

* Unit progression: $n\equiv-1\bmod3$, at most one residue class modulo $3^r$.
* Nonunit progression: $v_3(n)=a-1$ and at most one residue class of $n/3^{a-1}$ modulo $3^r$. If $a=\infty$ this progression is empty.

These are necessary restrictions. In the unit progression the first digit really occurs at depth one. Surviving one test does not imply survival at every depth.

## 1. Finite certificates

Write $\rho_n$ for the action on $W(n)$, using the same underlying lattice at all twists. The distinguished feature of even $n$ is that the residual action is fixed and the twist uses only the pro-three part of the cyclotomic character. There are no global residual invariants, hence no global invariants of $W(n)/T(n)$ by taking elements of order three. The sequence for multiplication by $3^r$ therefore identifies
$$
 H^1(G,T(n)/3^r)\ \simeq\ H^1(G,W(n)/T(n))[3^r],
$$
where the map on coefficients divides by $3^r$ modulo the lattice. Exact order $3^r$ means that the reduction of the cocycle is nonzero **in cohomology**.

Consequently a certificate at depth $r$ is an integral cochain $A$ satisfying the cocycle equation modulo $3^r$, nonzero in cohomology modulo three, with local expressions
$$
       A(g)\equiv (\rho_n(g)-1)V_q\pmod {3^rT}\quad(g\in G_q),
       \qquad V_q\in W,\quad (\rho_n(g)-1)V_q\in T. \tag{1}
$$
Here $V_q$ is $3^r$ times a lift of a local primitive in the discrete quotient. The exact integral coboundary in (1) may have a nonintegral primitive. Ignoring those denominators would give the wrong finite test. At infinity use modified terms, which vanish.

Use local bases of §9, with $H_q=\mathrm{diag}(1,-1)$, and write $\beta$ for the global derivative class there. Let $\lambda=(\varepsilon/\widetilde\omega-1)/3\bmod3$.

* At 2 every such primitive is integral by absence of residual invariants.
* At 5 and 17 the denominator is at most three. Indeed only the diagonal is residually invariant at each place. The defect of lifting $H_q/2$ divided by three has class
$$
       n\lambda H_q/2 + [\beta_q,H_q/2].
$$
Its upper component is nonzero at both places by the corrected sign calculation. Hence there is no invariant lift modulo nine.
* At 3 choose an integral ordinary basis diagonalizing an element with distinct residual eigenvalues. Write the matrices as an upper unipotent factor of entry $b(g)$ times the diagonal. Set $a=\min_g v_3(b(g))$, allowing infinity. The derivative has zero upper class; since it vanishes on the chosen diagonal element, a coboundary in that character line must be zero. Thus $a\ge2$. For finite $a$, the reduction of $b/3^a$ is a nonzero upper cohomology class $B_3$ by the same argument.

At three the off-diagonal coordinates of $V_3$ are integral by evaluating on that element: $n$ is even. Subtracting these integral coordinates locally, write the remainder as a multiple of $H_3/2$. Its defect is the same multiple of
$$
        (\varepsilon^n-1)H_3/2-\varepsilon^n b(g)E_{12}.
$$
Thus the denominator exponent is at most $\min(a,l)$, where $l=1+v_3(n)$ since the cyclotomic image contains $1+3\mathbf Z_3$. If $l\le a$ and $V_3$ has diagonal coefficient $A_3/3^l$ in these units, the reduced diagonal reading is $(n/3^{l-1})\bar A_3$ times $\lambda H_3/2$. The reduced upper class is zero if $l<a$, and $-\bar A_3 B_3$ if $l=a$. If $l>a$ the diagonal reading is zero.

## 2. The first digit

Recall from the corrected sign note that the residual global classes with diagonal $d_q\lambda H_q/2$ and upper off-diagonal at $q=3,5$, zero diagonal and upper tame condition at 17 form a space $P$ with coordinates $(d_3,d_5)$. In the units of §9 the upper readings at three and five are
$$
                        p(d_3-d_5),\qquad h d_3,\qquad ph\ne0.
$$
Indeed $x=j\sigma d_3/2$, $z=-j\sigma d_5$ in the sign note, and the first reading is proportional to $x-z$, since $x+y=(x-z)/2$. These formulas require the relative signs, not the individual values of $p,h$.

Apply this to $\bar A$ in (1): it belongs to $P$, since $\lambda$ vanishes at seventeen. At five write $V_5=A_5 H_5/6$ modulo integral matrices. We obtain
$$
           d_5=n\bar A_5,\qquad d_3=-\bar A_5,\qquad d_5=-n d_3.
$$
In particular $d_3\ne0$, so $l\le a$. The solution space modulo three is at most one-dimensional.

If $n$ is a unit then $l=1<a$. The upper reading at three vanishes, so $d_3=d_5$ and $n\equiv-1\bmod3$. Conversely the class $\beta$ gives a depth-one certificate in this case: at three and five take $V_q=-H_q/6$; at seventeen the same choice gives its upper class with zero diagonal. At two use wild irreducibility. Integral changes of the local primitives account for residual coboundaries.

If $3\mid n$, then $d_5=0$ and the upper reading $p d_3$ at three is nonzero. It follows that $l=a<\infty$. Measuring $B_3$ in the same upper coordinate, we have
$$
               p(n/3^{a-1})\bar A_3=-\bar A_3 B_3.
$$
Since $\bar A_3\ne0$, this determines the first digit of the unit $n/3^{a-1}$ if one is possible at all.

## 3. Why two different next digits are impossible

Let $n,n'$ belong to the same progression and admit depth-$r$ certificates $A,A'$. Thus they have the same $l$. Put $d=v_3(n'-n)-(l-1)$ and suppose $d<r$. By §2, $d\ge1$. Scale by units to give both classes $\bar A_3=1$, so their reductions agree in $P$. The actions agree modulo $3^{d+l}$ everywhere, since their ratio is $\varepsilon^{n'-n}$.

We may arrange that $A'\equiv A\bmod3^d$ as **cochains**. Here is the induction, including the possible changes of basis. If congruence holds modulo $3^e$, $0\le e\le d$, then
$$
                         B=(A'-A)/3^e\bmod3
$$
is a cocycle for the common residual action. Locally, before reduction, the difference in (1) divided by $3^e$ is
$$
   (\rho_n(g)-1)\frac{V'_q-V_q}{3^e}
       +\frac{(\rho_{n'}(g)-\rho_n(g))V'_q}{3^e}
                 \pmod {3^{r-e}T}. \tag{2}
$$
The second term is integral everywhere by the bounds above. Thus the first term is an integral coboundary with rational primitive, to which the very same denominator tests apply. For $e<d$ the second term vanishes modulo three. Hence $[B]$ lies in the residual solution line of §2. For $e=0$ its class is already zero by normalization. For $0<e<d$ subtract $3^e$ times a suitable integral scalar multiple of $A'$ from $A'$ (a unit rescaling), killing that line. Subtract $3^e$ times a lifted integral coboundary for the primed action to kill the remaining residual coboundary. These changes preserve (1) and the normalizations. This proves the induction.

Now take $e=d$ and $\delta=(n'-n)/3^{d+l-1}\bmod3\ne0$. At 17 the second term of (2) vanishes modulo three: $\varepsilon^{n'-n}-1$ gains one further power there since $17\equiv-1\bmod9$. At three that term contributes **exactly** $\delta\lambda H_3/2$, because $3^l V'_3$ reduces to $H_3/2$. In particular there is no extra upper component. The residual class of $B$ belongs to $P$.

**Unit case.** At five the extra term also gives $\delta\lambda H_5/2$, since $\bar A'_5=1$ by the normalization. Write $b$ for the primitive coefficient at five of the first term, in units $H_5/6$. Then $d_5=-b+\delta$, but the upper reading at five gives $d_3=-b$. The upper reading at three is zero since $l<a$, forcing $d_3=d_5$, impossible.

**Nonunit case.** At five the extra term vanishes since $l\ge2$. Therefore $d_5=0$. Write $u=n/3^{l-1}\bmod3$ and $b$ for the primitive coefficient at three of the first term in units $H_3/(2\cdot3^l)$. Now $d_3=ub+\delta$, but the upper reading gives
$$
                    p d_3=-b B_3=p u b
$$
by the first-digit equation. Again this is impossible.

Conversely, on either progression, changing $n$ by a multiple of $3^{r+l-1}$ preserves a certificate: the change of action is divisible by $3^{r+l}$ and absorbs all local denominators. This proves the two residue-class restrictions.

## 4. From the finite test to rational obstructions

For $m\ge3$ odd and $n=1-m$, the dual local invariants of $W(n)$ vanish as in §9. Poitou–Tate identifies $b_m$ with the dimension of the strict rational kernel in degree one at twist $n$. Its inverse image in $H^1(G,T(n))$ is finite free and saturated (no residual global invariants; the target is a vector space). Its reduction therefore injects into the solution line of §2. Each primitive element in that inverse image gives certificates at **all** depths by reducing a single integral cocycle with rational local primitives. Two different contributing twists in the same progression would therefore be congruent at every depth. The even twists $m\ge4$ vanish by §3 of the paper. This proves the sum bound.

**Consequence for the [fibre chart](INNER-SPEH-FIBRE-CHART.md).** Subject to the signed-seed and cup calculations there are at most **two** excluded slopes in the union over all lengths. Any such slope is nonintegral. This is a sufficient chart, not an assertion of nonexistence at an omitted slope.

**Next tests.** For the unit progression try $n\equiv2,5,8\bmod9$, using even lifts. For the other progression one needs the ordinary extension depth and leading upper coefficient first. No depth-two result is assumed here.

Reference for the duality step: J. Neukirch, A. Schmidt and K. Wingberg, *Cohomology of Number Fields*, 2nd ed., Springer, 2008, ch. VIII. All uses of the signed seed and the local Kummer bases are as specified in the linked draft and sign addendum.
