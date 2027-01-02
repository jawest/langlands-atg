# At most one exceptional twist for the signed seed

**Research draft for independent review, 2 January 2027.** This uses the common-root computation in [Which sign at 17?](INNER-SPEH-EXPLICIT-SIGN.md) and the local models of [Realizing monodromy after Jacquet–Langlands transfer, §§2, 3, 9](jl-monodromy/jl-monodromy.pdf). It does not use the cup-product surjectivity in §9. The improvement over the earlier [finite budget](INNER-SPEH-ODD-OBSTRUCTIONS.md) is from comparing **two possible obstructions** instead of bounding an Iwasawa determinant.

## Statement

For the indicated signed seed, set $b_m=\dim_E H^2(G,W(m))$. Then the proposed bound is
$$
                          \sum_{m\ge3} b_m\le 1.
$$
The only possible contributing integer is $m\equiv5\bmod6$. The assertion is uniform in the length of the Jacquet–Langlands string. It does **not** assert that an exceptional integer exists.

There is a more precise integral statement. Put $\mathcal O=\mathbf Z_3[i]$, $E=\mathbf Q_3(i)$, $T=\mathrm{Ad}^0$ of the chosen lattice, $W=T[1/3]$, $G=G_{\mathbf Q,S}$, $S=\{2,3,5,17,\infty\}$. For a negative even integer $n$ put
$$
 D_n=\ker\left(H^1(G,W(n)/T(n))\longrightarrow
             \bigoplus_{q=2,3,5,17}H^1(\mathbf Q_q,W(n)/T(n))\right).
$$
For each $r\ge1$, the negative even $n$ for which $D_n$ has an element of order $3^r$ form **at most one residue class modulo $3^r$**, intersected with the indicated integers. At $r=1$ it is exactly $-1\bmod3$. These classes are nested while nonempty. Thus the first finite test that comes out empty rules out every rational exception. Even if all tests are nonempty, the resulting 3-adic integer need not be an ordinary negative even integer.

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
* At 3 and 5 it has denominator at most three. Indeed the only residual invariant is the diagonal line. The defect of lifting $H_q/2$ divided by three has class
$$
       n\lambda H_q/2 + [\beta_q,H_q/2].
$$
Its upper component is nonzero at both places by the sign calculation, so there is no invariant lift modulo nine. Clearing a larger denominator would give one.
* At 17, in a Frobenius basis, off-diagonal denominators are excluded by the units $17^{n\pm1}-1$. The diagonal part reduces to an unramified class, and the tame part to an upper class. When $3\nmid n$ the denominator is at most nine since $v_3(17^n-1)=2$. In fact for these $n$ the defect of $H_{17}/2$ is divisible by nine and, divided by nine, has **nonzero diagonal** in residual cohomology: use the tame coefficient divisible by nine and the Frobenius valuation just computed.

## 2. The first digit

Recall three facts proved by the six-coordinate calculation in the sign note. For residual global classes with diagonal $d_q\lambda H_q/2$ and upper off-diagonal at $q=3,5$, the diagonal at 17 is automatically zero (the equal-coordinate line on axis 2). Impose also the upper tame condition there. The resulting space $P$ has coordinates $(d_3,d_5)$. In units of the nonzero upper classes of $\beta$ at 3 and 5 its two upper readings are
$$
                         (d_3+d_5)/2,\qquad d_3.
$$
Indeed in the notation of that calculation $x=-j\sigma d_3$, $z=-j\sigma d_5$, and the first reading is proportional to $(x+z)/2$. Finally vanishing of the **entire** restriction at 17 means $d_3=d_5$, since $y=v=(z-x)/2$ there.

Apply this to $\bar A$ in (1). At 3 and 5 write $V_q=a_q H_q/6$ modulo integral matrices, with $a_q$ read modulo three. We get
$$
        d_q=n a_q,\qquad (d_3+d_5)/2=-a_3,\qquad d_3=-a_5 .
$$
If $3\mid n$ then $\bar A=0$ in cohomology. Otherwise at 17 the nonzero diagonal of the defect divided by nine, together with the zero diagonal of the class, forces $V_{17}$ to have denominator at most three. Its reduced coboundary is therefore zero. It follows that $d_3=d_5\ne0$, $a_3=a_5\ne0$ and $n\equiv-1\bmod3$. In particular the space of residual solutions is at most one-dimensional.

Conversely at $n\equiv-1$ the class $\beta$ satisfies exactly these conditions with $a_3=a_5=-1$, and is locally zero at 17 and 2. It is a depth-one certificate. This proves the first digit and the one-dimensional bound.

## 3. Why two distinct next digits are impossible

Suppose $n,n'$ admit depth-$r$ certificates $A,A'$, but $d=v_3(n'-n)<r$. By §2, $d\ge1$. Scale by units to give both classes $a_3=a_5=1$ modulo three. At all decomposition groups and globally the two actions agree modulo $3^{d+1}$, since their ratio is $\varepsilon^{n'-n}$. At 17 they even agree modulo $3^{d+2}$.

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

Now take $e=d$ and $\delta=(n'-n)/3^d\bmod3\ne0$. The second term of (2) vanishes at 17, since $V'_{17}$ has denominator at most three. At 3 and 5 it gives **exactly**
$$
                       \delta\lambda H_q/2.
$$
Indeed $(\varepsilon^{n'-n}-1)/3^{d+1}\equiv\delta\lambda$ and $3V'_q$ reduces to $H_q/2$, fixed by the residual action. In particular the extra term has no upper component.

Denote by $a,b$ the diagonal primitive coefficients at 3 and 5 for the first term of (2), in the units of §2. The residual class of $B$ belongs to $P$ with
$$
                     d_3=-a+\delta,\qquad d_5=-b+\delta .
$$
The diagonal at 17 is again forced to vanish, hence the entire restriction there vanishes as before. So $d_3=d_5$. But the upper coordinate at five is still $-b$, which says $d_3=-b$. Comparing with $d_5$ gives $\delta=0$, a contradiction. No choice of a second digit survives.

Conversely if $n'\equiv n\bmod3^r$, the same cochain and primitives work at depth $r$ for $n'$ by (2) without dividing: the change of action absorbs the denominators. This proves the residue-class assertion.

## 4. From the finite test to rational obstructions

For $m\ge3$ odd and $n=1-m$, the dual local invariants of $W(n)$ vanish as in §9. Poitou–Tate identifies $b_m$ with the dimension of the strict rational kernel in degree one at twist $n$. Its inverse image in $H^1(G,T(n))$ is finite free and saturated (no residual global invariants; the target is a vector space). Its reduction therefore injects into the solution line of §2. Each primitive element in that inverse image gives certificates at **all** depths by reducing a single integral cocycle with rational local primitives. Two different contributing twists would be congruent at every depth. The even twists $m\ge4$ vanish by §3 of the paper. This proves the sum bound without any uniform choice of cocycle across twists.

**Consequence for the [fibre chart](INNER-SPEH-FIBRE-CHART.md).** Subject to the signed-seed and cup calculations there is at most **one** excluded slope in the union over *all* string lengths, not one for each odd obstruction. If present it is nonintegral. This is a sufficient chart, not an assertion of nonexistence at an omitted slope.

**Next falsification test.** Try $n\equiv 2,5,8\bmod9$, using even lifts. For each solve (1) at depth two, retaining the denominators at 3 and 5. At 17 a primitive of denominator three contributes to the second digit even though its first digit is zero. At most one of the three tests can pass. No depth-two result is assumed here.

Reference for the duality step: J. Neukirch, A. Schmidt and K. Wingberg, *Cohomology of Number Fields*, 2nd ed., Springer, 2008, ch. VIII. All uses of the signed seed and the local Kummer bases are as specified in the linked draft and sign addendum.
