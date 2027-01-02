# A residual recurrence for periodic windows

**Conditional paper argument, 2 January 2027.** Fix the signed seed and a compatible parity tower over $E=\mathbf Q_3(i)$, not over an arbitrary extension of $E$. Assume the [signed seed](INNER-SPEH-EXPLICIT-SIGN.md), the [list and palindrome properties](INNER-SPEH-LOCAL-SPLITTING.md), the [integral restriction and signed cubic inputs](INNER-SPEH-RELATIVE-RANK.md) and the [first two exceptional choices](INNER-SPEH-THREE-BOUND.md), including the [scalar readings](INNER-SPEH-THIRD-CORRECTION.md). This is a research proof subject to those inputs and further scrutiny, not an end-to-end Lean theorem.

**Claim.** None of the eight exceptional traces in [the maximal tower classification](INNER-SPEH-MAXIMAL-TOWERS.md) admits a maximal tower over $E$. For a primitive ratio of order $M=4,5,6,8,10$, the first failure comes at length $M+1$: the extension-list dimensions at lengths $M,M+1,M+2$ are $3,2,1$, and only constants survive thereafter. This concerns the *forced* lower choices preserving maximality up to length $M$, not arbitrary deformations. The [order-four proof](INNER-SPEH-ORDER-FOUR.md) gives a separate comparison.

The obstruction is global, but its calculation reduces to two series, one at each special prime. We first control denominators **before** using the nonlinear identities. Each new coefficient pair is then forced until the first periodic window, where it drops out altogether. Sections 6–8 check the remaining defect for orders prime to three. Section 9 treats order six by retaining a nilpotent that would disappear in the residue field.

## 1. Replace the two-variable cochain by one geometric comparison

Let $r$ have order $M\in\{4,5,8,10\}$. Use $m$ below for a series, not the order. Extend the unramified coefficient field temporarily to contain $r$. Use the variable $X$ of [the mixed calculation](INNER-SPEH-THREE-BOUND.md), whose free logarithm in the integral basis is $3T+XL$. Set $X=3x$. Equivalently the original parity variable of the [paper](jl-monodromy/jl-monodromy.pdf) is $9x$, not $3x$.

Suppose the geometric list $1,r,\ldots,r^M$ lifts. The two-variable cocycle of `INNER-SPEH-THREE-BOUND.md`, specializes to a single cochain
$$
 H_{gh}(x)=H_g(x)+
 F_g(x)\,gH_h(x)\,F_g(rx)^{-1}.
 \tag{1}
$$
Here the action on the argument is $x\mapsto\varepsilon(g)^2x$, and the additional coefficient twist is one.

Conversely the normalized geometric windows give this equation coefficient by coefficient. This follows from uniqueness of the representatives vanishing at three. The lower windows of the geometric list are scalar multiples of one another.

At resonance, proving failure of (1) suffices. Since $1,r,r^{-1}$ are distinct, a lift and its reversal together with the constant list force full spaces through length three. The symmetric combination of the two geometric lists lifts by the palindrome argument. Their antisymmetric combination, divided by $r-r^{-1}$ in characteristic zero, is precisely the first test in `INNER-SPEH-MAXIMAL-TOWERS.md`.

The usable feature of (1) is that the newest correction appears with factor $1-r^n$ in degree $n$. This factor is a unit for $1\le n<M$ and zero at $n=M$.

## 2. Local normal form for all degrees

Use an integral special basis with $T=E_{12}$, $L=E_{21}$, and original inertia logarithm $3T$.

After rescaling, the free local logarithm is $3(T+xL)$. A diagonal gauge turns it into
$$
 3A(x),\qquad A(x)=a(x)T+\frac{x}{a(x)}L,\qquad a(0)=1.
 \tag{2}
$$
The corresponding Frobenius correction is exactly
$$
 \mathrm{diag}\left(
 \sqrt{\frac{a(x)}{a(q^2x)}},
 \sqrt{\frac{a(q^2x)}{a(x)}}\right).
 \tag{3}
$$
The square roots have constant coefficient one.

Use $a(x)$ for this series at five and $b(x)$ at seventeen. In the rest of this report their displayed coefficients are residual coefficients. The corrected first two choices give
$$
 a=1-x+0x^2+\cdots,\qquad
 b=1+0x-x^2+\cdots .
 \tag{4}
$$
For instance the first two coefficients of the upper exponential at five are $-2V\cdot3$ and $9(-2D+2V^2)$ in the notation of `INNER-SPEH-THIRD-CORRECTION.md`. These give $-1,0$ residually. The corresponding second coefficient at seventeen is $-1$.

The exact form (2) is important. It implies the identity
$$
 A(x)^2=xI
$$
through all degrees, including the degrees divisible by three.

## 3. The integral induction

Here is the device which avoids successively larger scalar poles.

Start with the rational solution of (1) through the desired degree. Take
$$
 K(x)=\tfrac12\mathrm{tr} H_{\tau_{17}}(x),
 \qquad J_g(x)=H_g(x)/K(x).
$$
Since $c(\tau_{17})=1$, this is a valid formal division. It gives the equation
$$
 J_{gh}=J_g+\chi_gF_g(x)\,gJ_h\,F_g(rx)^{-1},\qquad
 \chi_g=\frac{K(\varepsilon(g)^2x)}{K(x)}.
 \tag{N0}
$$
The scalar tame entry of $J$ at seventeen is now identically one. Write $\chi_q$ for the multiplier at an arithmetic Frobenius lift. At seventeen take the lift with $c(\Phi_{17})=0$ by composing with tame inertia; at five normalize $c$ by a local integral coboundary before reading the Frobenius terms. The corresponding full coboundary for $J$ uses the action in (N0), including $\chi$; its effect on the scalar tame coefficient is divisible by nine once the matrix coefficients are scaled as below. The scalar multiplier $\chi$ is a crossed character for substitution of the variable.

Write
$$
 F_g=I+3P_g,\qquad J_g=C_gI+3Z_g,\qquad \mathrm{tr}Z_g=0.
$$
The intended integral normalization, through every preceding degree, is
$$
 \begin{split}
 &P,Z,C\ \text{integral},\qquad
 \bar C=c,\qquad \chi_g\equiv1\pmod3,\\
 &C_{\tau_{17}}\equiv1\pmod9,\qquad
 C_{\tau_5}/3\equiv-1\pmod3.
 \end{split}
 \tag{6}
$$
The last two equalities are statements of power series, with constant right sides. They remain true after integral scaled local matrix gauges because the change of the scalar part starts in $9\mathcal O$.

For the detailed matching proof see [integral classes and transport](INNER-SPEH-PERIODIC-GAUGES.md). Sections A–C there justify the determinant and the two separate local representatives, D gives the normalized geometric cochain directly from the lifted list, and E–H track the remaining error through the division by three, including order six.

### Two kinds of gauge

There are two different gauges in the local argument.

* The diagonal gauge that defines the local model need not be congruent to the identity modulo three. For a series $a_q$ with constant term one it is
  $$
  G_{a_q}=\mathrm{diag}(a_q^{-1/2},a_q^{1/2}).
  $$
  It gives the inertia logarithm and Frobenius correction in (2)–(3).
* The comparison gauge transporting an integral global scaled deformation to the chosen integral local model can be taken congruent to the identity modulo three, once the local torsion direction has been matched. This follows degree by degree from equality of the scaled local cohomology classes up to integral coboundary.

For the second gauge, writing $G=I+3X$, one has
$$
\bar P^{\,\rm new}=\bar P+d\bar X,\qquad
\bar Z^{\,\rm new}=\bar Z-(\bar X(x)-\bar X(rx))\bar c.
\tag{A}
$$
These follow by multiplying $G^{-1}F\,gG$ and $G(x)^{-1}JG(rx)$.

The scalar part of the latter changes by a multiple of nine when $P,Z,C$ are integral. Here the determinant condition implies $\mathrm{tr}X\in3\mathcal O[[x]]$.

A pure new global degree-$d$ gauge has an additional useful property, valid even before its integrality is known. Its change to $H_d$ is a trace-free matrix times $(1-r^d)c$. Thus it leaves $K$ unchanged through degree $d$. This permits the degree-$d$ adjoint correction to be put into a convenient representative before the new scalar coefficient is bounded.

Assume the normalization through degree $d-1$. The correct order for the next step is
$$
\boxed{
\text{integral base for }P_d
\ \longrightarrow\ P_d,Z_d
\ \longrightarrow\ \chi_d
\ \longrightarrow\ C_d
\ \longrightarrow\ C_{\tau_5,d}/3.
}
$$

### The adjoint equation first

Start with $d=1$ from the known first correction: substituting $3x$ gives $P_1$ integral, and the normalized first extension primitive is integral after the division by three, by §2 of [the mixed calculation](INNER-SPEH-THREE-BOUND.md). For $d\ge2$ the determinant condition gives
$$
\mathrm{tr}P=-3\det P.
$$
Consequently the degree-$d$ equation for the trace-free new deformation coefficient has an integral right side divisible by three, determined by the lower degrees.

Extend the preceding local series arbitrarily by integral degree-$d$ coefficients. These give integral local solutions of the scaled deformation equation. The integral obstruction injection and restriction argument of [THIRD-CORRECTION](INNER-SPEH-THIRD-CORRECTION.md) applies with dual twist $1-2d$. It gives an integral global base $P_d^0$.

The actual correction, up to global gauge, is
$$
P_d=P_d^0+x_db_{5,d}+y_db_{17,d}.
$$
Initially $x_d,y_d$ are rational. To see that an integral change of either coefficient can be absorbed in the local series, change $a_q$ by $t x^d$ at fixed lower orders. The ratio of the model gauges has new coefficient $-tH_q/2$, so the change in $P_d$ is $(-t/2)d_{2d}(H_q/3)$. This varies the local torsion generator by a unit multiple of $t$. Only after this matching do we use an integral scaled comparison gauge.

For the geometric comparison, trace-free projection of the new equation divided by three gives
$$
d_{2d+1} Z_d
=-(1-r^d)P_d^{\rm tf}\smile c+M_d,
\qquad M_d\in3C^2(G,\mathcal T(2d+1)).
\tag{B}
$$

Crucially, neither $C_d$ nor $\chi_d$ enters (B). Each multiplies a scalar constant term before projection. The remaining lower-degree terms have an additional factor of three by the induction hypothesis.

### A denominator test independent of the nonlinear identities

Suppose $3^e$, $e>0$, is minimally needed to clear $x_d,y_d$. Write
$$
X=3^ex_d,\quad Y=3^ey_d,\quad Z_*=3^eZ_d,\quad u_d=1-r^d.
$$
The normalized odd-twist injection at three makes $Z_*$ integral.

The residual equation is the cubic primitive equation for
$$
\bar u_d(\bar Xb_{5,d}+\bar Yb_{17,d}).
$$
Use normalized local Kummer representatives, and put
$$
V=Z_*+u_d(X_qH_q/3)c,\qquad X_5=X,\quad X_{17}=Y.
$$
The divided diagonal tame identity is
$$
\frac{\delta_q\mathscr E_q(dV)}{3q}
=
\frac{q^{2d}-1}{3}\delta_qV_\tau
-\frac{q-1}{2}\delta_q[T_q,V_\tau]
-\delta_q[T_q,V_\Phi].
\tag{C}
$$
It holds before reduction. The possible diagonal denominator three does not enter the commutator readings.

The divided right side vanishes modulo three. The lower error in (B) is divisible by three before scaling. For the base term, the residual Kummer representative is zero at five. At seventeen the residual base Frobenius correction is zero, the base inertia is off diagonal, and $c(\Phi_{17})=0$. Thus the base term also has zero residual tame diagonal after the possible single division by three.

The cubic readings of [RELATIVE-RANK](INNER-SPEH-RELATIVE-RANK.md) now give

$$
\begin{array}{c|cc}
&\delta Z_{*,\tau}&(Z_{*,\Phi})_{21}\\\hline
5&\bar u_d\bar Y&-\bar u_d\bar Y\\
17& * &\bar u_d(1+d)\bar X .
\end{array}
$$
The tame off-diagonal component at five is zero and at seventeen is upper.

At five, using $c(\tau_5)/3=-1$ and $(5^{2d}-1)/3=-d\bmod3$, equation (C) gives
$$
\bar u_d\big(d\bar X+(1-d)\bar Y\big)=0.
$$
At seventeen the fractional diagonal contributes through
$$
(17^{2d}-1)/9=-d\bmod3.
$$
The result is
$$
\bar u_d\big(-(1+d)\bar X-d\bar Y\big)=0.
$$

Combining the equations gives precisely
$$
\bar u_d
\begin{pmatrix}
-(d+1)&-d\\
-d&d-1
\end{pmatrix}
\binom{\bar X}{\bar Y}=0.\tag{13}
$$
The determinant of the matrix is $1+d^2$ in characteristic three. For $d<M$ the prefactor is a unit in the common prime-to-three setting, giving the desired contradiction.

Thus $P_d$ is integral and (B) then makes $Z_d$ integral. At $d=M$, the actual new deformation coefficient can be replaced by the integral base because its multiplier is zero. The same argument gives integrality of the new primitive if it exists.

This proves the denominator step without making an assumption about the scalar projection at the current degree.

### Scalar normalization and Kummer representatives

At five let the new local Kummer representative be $c'=c+d_1e$, normalized to vanish on $\Phi_5$. The corresponding **full** local change of $J$ is
$$
\Delta J_g=\varepsilon(g)e\,\chi_g
F_g(x)F_g(rx)^{-1}-eI.
\tag{D}
$$
Its residual scaled trace-free effect is
$$
\Delta\bar Z_g=\Delta\bar P_g\,\varepsilon(g)\bar e.
$$
The unknown coefficient $\chi_d$ multiplies a scalar constant matrix here and disappears from that projection.

At inertia $\varepsilon=1,\chi=1$, so the scalar projection of (D) changes the tame scalar by a multiple of nine once the scaled matrix coefficients are integral.

At seventeen choose a Frobenius lift with $c(\Phi_{17})=0$. The global normalization and integral local comparison gauge give
$$
C_{\tau_{17}}=1\bmod9.
$$

The scalar tame identity modulo nine therefore gives
$$
17\chi_{17}C_{\tau_{17}}(17^2x)
=17C_{\tau_{17}}(x)\pmod9.
$$
The new unbounded $C_{\Phi,d}$ cannot contribute because the constant inertia operator acts trivially on scalar matrices. Hence $\chi_{17}=1\bmod9$, including the integrality assertion for its new coefficient.

### Why the multiplier transfers from seventeen to five

Put
$$
 \ell(g)=\frac{\varepsilon(g)^2-1}{3}\bmod3.
$$
The group $1+3\mathbf Z_3$ is generated topologically by $5^2$, and $17^2=(5^2)^z$ for $z\in3\mathbf Z_3^\times$ with $z/3\equiv1\bmod3$.

If the lower coefficients of $\chi_5-1$ are divisible by three, then in degree $n$ the product of the three consecutive substitutions has linear coefficient
$$
 (1+5^{2n}+5^{4n})[x^n](\chi_5-1).
$$
The factor in parentheses is $3\bmod9$. The products of two lower increments are divisible by $27$ in the threefold product, since there are three pairs with the same residual contribution. Products of three increments are already divisible by $27$.

The same coefficient argument for a unit power of this threefold product gives
$$
 \chi_{17}\equiv1\bmod9
 \ \Longrightarrow\ \chi_5\equiv1\bmod3,\qquad
 \frac{\chi_{17}-1}{9}\equiv\frac{\chi_5-1}{3}\pmod3 .
 \tag{7}
$$
More explicitly, write $z=3v$, $v\equiv1\bmod3$. The product for the generator $25^3$ is the crossed power of $\chi_{17}$ by $v^{-1}$, defined by continuity from integer powers. It is thus one modulo nine in the current degree, with the same divided residual value as $\chi_{17}$. In the triple product the coefficient multiplying the new unknown has valuation exactly one; the lower contributions are zero modulo 27. This proves both assertions inductively. By the same continuity, every multiplier is then one modulo three. This argument works at $3\mid n$ as well. It avoids division by $n$.

Consequently in positive degree $n$ the scalar differential is integral and divisible by three. The local normalization at seventeen controls its tame value. At two, use an integral scaled local gauge killing the parity deformation successively, by wild irreducibility. The scalar component is then locally a rational coboundary: filter by degree, since the successive rational scalar twists have zero local degree one at two. Its tame reading is zero. Changing back alters the scalar by a multiple of nine.

If the new scalar coefficient had a denominator, a minimal scaling would therefore yield a residual scalar cocycle trivial at three with zero valuation readings at two and seventeen. These already suffice. The only possible remaining Kummer classes are those of three and five, and restriction at three detects the valuation of three and the logarithm of five independently. The residual cocycle must be a coboundary, and its zero normalization at three forces it to vanish as a cochain. This contradicts minimality. The same argument without scaling shows that its residual cochain is zero.

There is a useful second application. The coefficient of $C-c$, divided by three, solves an equation of the form
$$
 d_1v=-\mu\smile c,\qquad
 \mu=[x^n](\chi-1)/3\bmod3,
 \tag{8}
$$
because all preceding positive scalar coefficients are already zero residually. The crossed character condition makes $\mu$ a multiple of $\ell$.

An explicit reference solution of this equation comes from the existing second-degree scalar primitive. Indeed
$$
 v_*=(U-c/2)/3,\qquad U=9u
$$
is integral by $2\bar U=\bar c$. Its differential modulo three is a nonzero scalar multiple of $\ell\smile c$, since
$$
 d_5U\equiv0\bmod9,\qquad
 (d_5-d_1)c=(\varepsilon^4-1)\smile c
$$
with the indicated twist on the second factor. At five,
$$
 v_*(\tau_5)=0\bmod3
$$
by $U(\tau_5)/3=1$ and $c(\tau_5)/3=-1$. It is zero at three. At two only the tame reading of $v_*$ must vanish. Kill $p$ there by an integral first gauge using wild irreducibility. This changes $u$ by an integral cochain since $z,c$ and the gauge are integral. The transformed equation is homogeneous in twist five, with zero rational local first cohomology. A scalar coboundary in this twist is zero on inertia. Thus $3u(\tau_2)=0\bmod3$ and $c(\tau_2)=0$, giving $v_*(\tau_2)=0\bmod3$. This does **not** make $v_*$ a local cocycle: its differential need not vanish for the original Kummer representative. Only after cancelling the differential do we have a cocycle, unramified at two and hence locally trivial since the residual scalar Frobenius eigenvalue is $-1$. A multiple of $c$ can adjust its seventeen valuation without changing its five reading.

Subtract the corresponding multiple of $v_*$ and adjust by $c$ at seventeen. The preceding Kummer injection again applies. Thus every positive degree of $C_{\tau_5}/3$ vanishes residually. This proves the last assertion of (6).

This is the step that removes the problematic scalar coefficients at degrees three, six and nine. Treating an arbitrary residual scalar series as constant without this argument would be unjustified.

## 4. Four residual functions from the two local deformation series

In this section work in the residue field. Define
$$
\begin{aligned}
 m&=a-x/a,& n&=a+x/a,& h&=-Da/a,\\
 l&=b-x/b,& k&=b+x/b,& j&=-Db/b,
\end{aligned}
\qquad D=x\frac{d}{dx}.
$$
Here $j$ denotes a series, unrelated to the coefficient square root of $-1$ in the sign note.

Use
$$
 \Delta f=f(x)-f(rx),\qquad \Sigma f=f(x)+f(rx).
$$
Write $V_q=\delta\bar Z_{\tau_q}$ and $W_q=\bar Z_{\Phi_q,\mathrm{off}}$, with $\delta$ the half-difference of diagonal entries.

The residual equation in each degree is the same cubic primitive equation as in the relative-rank note. The input is the respective coefficient of $\Delta \bar P$. The sign table there gives simultaneously
$$
\begin{aligned}
 V_5&=\Delta k,&
 W_5&=-\Delta l\,(L-T),\\
 (W_{17})_{21}&=\Delta(m-h),&
 (W_{17})_{12}&=\tfrac12\Delta(m+h).
\end{aligned}
\tag{9}
$$
Write $\iota^2=-1$ for the coefficient-field square root, reserving $j$ for the series. Work in characteristic three.

The signed matrices from [THREE-BOUND](INNER-SPEH-THREE-BOUND.md) are
$$
\begin{array}{c|ccc}
q&H_q&T_q&L_q\\\hline
5&\iota R&\iota S_0-RS_0&-\iota S_0-RS_0\\
17&RS_0&-\iota(S_0+R)&\iota(S_0-R).
\end{array}
$$

In the following formulas the six coordinates are the Kummer basis in the order
$$
(S_0: x_1,x_2),\quad (RS_0:y_1,y_2),\quad (R:z_1,z_2).
$$
The residual primitive equation is
$$
d\bar Z=-\Delta\bar P\smile\bar c.
$$

### The six input coordinates

From the exact tame model,
$$
\begin{aligned}
\bar P_{\tau_5}
&=(a-1)T_5+(x/a)L_5\\
&=\iota(m-1)S_0-(n-1)RS_0,\\
\bar P_{\tau_{17}}
&=(b-1)T_{17}+(x/b)L_{17}\\
&=-\iota(l-1)S_0-\iota(k-1)R.
\end{aligned}
$$
The diagonal Frobenius at five is $hH_5$, while the residual diagonal at seventeen is zero.

Use the tame valuations at both primes, the signed diagonal evaluation at five, and the equal-coordinate condition at seventeen. The resulting coordinates of $\Delta\bar P$ are
$$
\boxed{
(x_1,x_2)=(\iota\Delta m,-\iota\Delta l),\qquad
(y_1,y_2)=(-\Delta n,-\Delta n),\qquad
(z_1,z_2)=(-\iota\Delta h,\iota\Delta k).
}
\tag{G}
$$
The sign of $z_2$ incorporates the valuation $-1$ of the second $R$-axis ratio at seventeen. The sign of $z_1$ follows from the squared-Frobenius Kummer reading at five.

### The individual cubic functionals

The full cubic calculations in [RELATIVE-RANK](INNER-SPEH-RELATIVE-RANK.md) give, for any input on the equal-middle-coordinate locus,
$$
\begin{aligned}
\bar Z_{\Phi_5,\mathrm{off}}&=x_2S_0,\\
\delta_5\bar Z_{\tau_5}&=z_2/\iota,\\
\bar Z_{\Phi_{17},\mathrm{off}}
&=(x_1S_0-z_1R)/2 .
\end{aligned}
\tag{H}
$$

The first and third coordinates supported at five give respectively the square readings $\zeta,\zeta^{-1}$ at seventeen. Both second-coordinate witnesses give zero there. At five the second $S_0$-axis witness gives the square reading $\zeta^2$, and the corrected $R$-axis witness contributes diagonal tame coefficient $+1$ per unit of the input coordinate in the $R$-basis. The equal-middle-coordinate witness gives zero five off-diagonal reading.

In particular (H) uses more than the lower-entry minor in the rank note. Its upper-entry formula follows from the individual signed cubic evaluations.

The local change rules are also necessary here. One first normalizes $c$, or reads on $\Phi^2$, where an input off-diagonal coboundary correction disappears. Once $c(\Phi)=0$, the residual primitive equation gives $\bar Z(\Phi^2)_{\rm off}=2\bar Z(\Phi)_{\rm off}$. Residual global coboundaries cannot change these off-diagonal Frobenius readings or the five tame diagonal.

Substitution of (G) in (H) gives
$$
V_5=\Delta k,\qquad W_5=-\iota\Delta l\,S_0
=-\Delta l(L-T).
$$

At seventeen,
$$
W_{17}=\tfrac{\iota}2(\Delta m\,S_0+\Delta h\,R).
$$
Writing $P=L_{17}$, $J_0=T_{17}$, one has
$$
\iota S_0=P/2+J_0,\qquad
\iota R=-P/2+J_0.
$$
Since $1/4=1$ in characteristic three,
$$
(W_{17})_{21}=\Delta(m-h),\qquad
(W_{17})_{12}=\tfrac12\Delta(m+h).
$$
This proves (9).

### Off-diagonal tame values

The first-order tame relation for the off-diagonal trace-free coefficient is
$$
(1-q)\bar Z_{\tau,\mathrm{off}}
=\binom q2\bar C_\tau(A-B).
$$
The off-diagonal Frobenius action in the odd residual twist is trivial. At five $\bar C_\tau=0$. At seventeen $\bar C_\tau=1$, and $-q/2=1/2$. Thus
$$
\boxed{
\bar Z_{\tau_5,\mathrm{off}}=0,\qquad
\bar Z_{\tau_{17},\mathrm{off}}=(A-B)/2.
}
\tag{10}
$$

## 5. Tame projections before division

The key precision here is modulo 27, before dividing by nine.

At a fixed special place write $A=A(x)$, $B=A(rx)$. Let $\mathcal M_g$ denote the action operator on the second factor of (N0). The group relation gives
$$
\mathcal M_\Phi J_\tau
=\sum_{i=0}^{q-1}\mathcal M_\tau^iJ_\tau+
(\mathcal M_\tau^q-1)J_\Phi.
\tag{I}
$$

Write $s(X)=\mathrm{tr}(X)/2$ and $\delta(X)=(X_{11}-X_{22})/2$. Put $V=\delta Z_\tau$ and $W=\bar Z_{\Phi,\mathrm{off}}$.

### Frobenius side

Write the diagonal upper entry of $F_\Phi(x)$ as $f(x)$ and set
$$
t=f(x)/f(rx),\qquad
c_t=(t+t^{-1})/2,\qquad h_t=(t-t^{-1})/2.
$$
The following are exact:
$$
\begin{aligned}
s(\mathcal M_\Phi J_\tau)
&=q\chi_q\left(c_tC_\tau(q^2x)+3h_tV(q^2x)\right),\\
\delta(\mathcal M_\Phi J_\tau)
&=q\chi_q\left(h_tC_\tau(q^2x)+3c_tV(q^2x)\right).
\end{aligned}
\tag{J}
$$

The off-diagonal entries of $J_\tau$ have no effect on either expression because both Frobenius factors are diagonal in this basis.

At five,
$$
h_t\equiv3\Delta h\bmod9,\qquad c_t\equiv1\bmod9.
$$
At seventeen,
$$
h_t\equiv9\Delta j\bmod27,\qquad c_t\equiv1\bmod81.
$$
These follow directly from the square-root ratio (3), using the first-order substitution expansion for $a_q(q^2x)$.

### Inertia side

For either projection the expansion modulo 27 is
$$
\begin{aligned}
\mathcal M_\tau^i(CI+3Z)
={}&CI+3Z+3iC(A-B)\\
&+9i(AZ-ZB)\\
&+9i^2C\big((x+rx)I/2-AB\big).
\end{aligned}
\tag{K}
$$
The displayed equality is asserted after scalar or diagonal projection. Cubic exponential terms have valuation two, but they are off diagonal on $CI$. Their products with $3Z$ vanish modulo 27. Terms of total exponential degree at least four have valuation at least three.

At seventeen use
$$
A\bar Z_{\tau,\mathrm{off}}-
\bar Z_{\tau,\mathrm{off}}B
=(A^2+B^2)/2-AB.
$$
The inertia-sum corrections are therefore multiples of
$$
\sum_{i=0}^{16}(i+i^2)=1632,
$$
which vanishes modulo three. At five both terms in question have zero projected correction since $\bar C_\tau=0$ and $\bar Z_{\tau,\mathrm{off}}=0$.

Thus in both projections
$$
\sum_{i=0}^{q-1}\mathcal M_\tau^iJ_\tau
\equiv qJ_\tau\pmod{27}.
\tag{L}
$$

For the last term of (I), expansion (K) gives
$$
(\mathcal M_\tau^q-1)J_\Phi
\equiv 9q(AW-WB)
\pmod{27}
\tag{M}
$$
after either projection.

Here are the specific reasons why the omitted terms vanish:

* The linear term in $C_\Phi$ is off diagonal.
* The quadratic scalar term has a factor $9C_\Phi$, and $\bar C_\Phi=0$ after local Kummer normalization.
* The diagonal part of $Z_\Phi$ multiplied by $A$ or $B$ is off diagonal.
* Higher terms are negligible by the same factorial and parity bounds as in (K).

This establishes that the unknown Frobenius scalar and the unspecified Frobenius diagonal of $Z$ do not affect the divided equations.

### Deriving (12) and (17) at seventeen

At seventeen use the established normalization (6), (J), (L), and (M). The scalar equation is
$$
q\chi_q C_\tau(q^2x)-qC_\tau(x)
=9q\,s(AW-WB)\pmod{27}.
$$
Although $C_\tau$ is only specified modulo nine in this local gauge, the unknown error cancels: if $C_\tau=1+9E$, then
$$
9(E(17^2x)-E(x))\equiv0\pmod{27}.
$$
The cross term $3h_tV$ in (J) is divisible by 27.

After division by $9q$,
$$
\nu=s(AW-WB)=\tfrac12\mathrm{tr}((A-B)W).
$$

The diagonal equation is
$$
9q\Delta j+3q(V(17^2x)-V(x))
=9q\,\delta(AW-WB)\pmod{27}.
$$
The substitution difference in the second term is divisible by nine. Consequently
$$
\Delta j=\delta(AW-WB).
$$

For a general off-diagonal matrix $W$ with $W_{21}=w_-,W_{12}=w_+$, and $A=bT+(x/b)L$, one has
$$
\begin{aligned}
s(AW-WB)&=\tfrac12(\Delta b\,w_-+\Delta(x/b)\,w_+),\\
\delta(AW-WB)&=\tfrac12(\Sigma b\,w_- -\Sigma(x/b)\,w_+).
\end{aligned}
\tag{N}
$$
Substitute
$$
w_-=\Delta m-\Delta h,\qquad
w_+=(\Delta m+\Delta h)/2.
$$
Using $1/2=-1$ in characteristic three gives
$$
\begin{aligned}
s(AW-WB)
&=-\Delta l\,\Delta m+\Delta k\,\Delta h,\\
\delta(AW-WB)
&=-\Sigma k\,\Delta m+\Sigma l\,\Delta h.
\end{aligned}
$$

Hence
$$
\boxed{\nu=-F,\qquad F=\Delta l\,\Delta m-\Delta k\,\Delta h,}
\tag{12}
$$
and
$$
\boxed{\Delta j+\Sigma k\,\Delta m-\Sigma l\,\Delta h=0.}
\tag{17}
$$

The multiplier transfer (7) now gives $\mu=-F$.

### Deriving (5) at five

At five use $C_\tau/3=-1\bmod3$, $h_t=3\Delta h\bmod9$, and $c_t=1\bmod9$ in the diagonal identity (J).

Subtract $3qV(x)$ from the inertia sum and divide by $9q$. The result is
$$
-\Delta h+
\frac{V(25x)-V(x)}3+
\mu V
=\delta(AW-WB)\pmod3.
$$
Here
$$
\frac{25^d-1}{3}\equiv-d\bmod3
$$
in every degree. Thus
$$
-\Delta h-DV+\mu V=\delta(AW-WB).
$$

Use the five entries of (9),
$$
V=\Delta k,\qquad W=-\Delta l(L-T).
$$
Applying the diagonal formula (N), with $a$ in place of $b$, gives
$$
\delta(AW-WB)=-\tfrac12\Sigma n\,\Delta l
=\Sigma n\,\Delta l.
$$
Consequently
$$
-\Delta h-D\Delta k-F\Delta k=\Sigma n\,\Delta l,
$$
or
$$
\boxed{D\Delta k+F\Delta k+\Delta h+\Sigma n\,\Delta l=0.}
\tag{5}
$$

The positive sign preceding $\Delta h$ in the final equation depends on the stronger five scalar normalization. Residual vanishing of $C_\tau$ alone would not imply this identity.

**Solving the equations.** Holding all lower coefficients fixed, the coefficient pair $(a_d,b_d)$ contributes to the two left sides in the order (17), (5) by the matrix in (13), with its factor $1-r^d$. Indeed $m,n$ vary by $a_d$, $l,k$ by $b_d$, and $h,j$ by $-d a_d,-d b_d$ in degree $d$. All differences have zero constant term. Thus the new coefficients are forced through degree $M-1$, and irrelevant in degree $M$. We use these equations only as necessary conditions.

## 6. Order five

Let $r$ be a primitive fifth root and $\lambda=r+r^{-1}$. Work in $\mathbf F_{81}$, with $r$ a root of $\Phi_5$. The first three coefficients obtained from (13) and the inhomogeneous terms are
$$
 a=1-x-x^3+A x^4+\cdots,\qquad
 b=1-x^2+(\lambda-1)x^3+B x^4+\cdots.
$$
The fourth coefficients will not be needed to decide (17).

Put $c_3=\lambda-1$. At degree five the term $\Delta j$ vanishes because $r^5=1$. The remaining terms of (17) simplify to
$$
 \begin{aligned}
 [x^5](\Sigma k\,\Delta m-\Sigma l\,\Delta h)
 &=c_3\big((1+r^3)(1-r^2)+(1+r^4)(1-r)\big)\\
 &=(\lambda-1)(r^3+r^4-r^2-r)\\
 &=r^2-r^3 .
 \end{aligned}
$$
The last equality uses $1+r+r^2+r^3+r^4=0$ in characteristic three.

This is nonzero for every primitive fifth root. In particular it does not require choosing between the two traces in $E$.

**Conclusion under these inputs:** the first periodic list $(0,1,\lambda,-\lambda,-1,0)$ does not lift for either root of $\lambda^2+\lambda-1=0$. The dimensions drop to two at length six and to one at length seven, by the final argument of `INNER-SPEH-MAXIMAL-TOWERS.md`.

## 7. Order ten and the common finite test

Write $r=-z$ with $z$ a primitive fifth root. Solve the same recurrence in
$$
             \mathbf F_3[z]/(z^4+z^3+z^2+z+1).
$$
The coefficients in degrees one through nine are

| Degree | $a_d$ | $b_d$ |
|---:|---|---|
| 1 | $-1$ | $0$ |
| 2 | $0$ | $-1$ |
| 3 | $-1$ | $-z^2-z^3$ |
| 4 | $z^2+z^3$ | $z^2+z^3$ |
| 5 | $0$ | $-1-z^2-z^3$ |
| 6 | $1-z^2-z^3$ | $z^2+z^3$ |
| 7 | $1+z^2+z^3$ | $-1+z^2+z^3$ |
| 8 | $-1-z^2-z^3$ | $z^2+z^3$ |
| 9 | $-1+z^2+z^3$ | $1-z^2-z^3$ |

At degree ten the two residual defects, in the order (17), (5), are
$$
                        -1+z+z^2,\qquad z^2-z^3.
$$
Both are nonzero.

The order-five and order-ten calculations are consequently coupled by the same pair of identities, using the two substitutions $r=z$ and $r=-z$. The second order-ten defect coincides with the first order-five defect in the displayed normalization.

As checks on the mechanism, using a primitive fourth root $i$ gives defects $(0,i)$, recovering the known failure. A primitive eighth root $1+i$ gives $(0,1-i)$, also nonzero.

## 8. Finite verification, independent of the arithmetic reduction

The coefficients in the two equations lie in the prime field after the signed inputs are inserted. Thus replacing $r$ by $r^3$ transports the finite test, not necessarily the original modular representation. The [Lean certificate for orders five and ten](../../lean/reductive-reciprocity/ReductiveReciprocity/JLPeriodicFive.lean) checks the finite coefficient witnesses and terminal incompatibility under the row-reduced first-disagreement law from (13); the law and its arithmetic justification are not supplied by that certificate.

The following Python 3 check enumerates **all** primitive roots of orders 4, 5, 8 and 10 in the field of 81 elements. It computes the two columns of the linear system by perturbing the series coefficient, compares them with (13), and tests the resulting defect without any assumption identifying conjugate seeds. The orders contribute respectively 2, 4, 4 and 4 roots, or 1, 2, 2 and 2 inverse pairs. Run with assertions enabled.

~~~python
"""Check the finite recurrence only. No Sage or third-party packages."""
from itertools import product

# F_3[z]/(1+z+z^2+z^3+z^4); irreducible since 3 has order four mod 5.
class K(tuple):
    def __new__(cls, entries):
        if isinstance(entries, int):
            entries = [entries,0,0,0]
        return tuple.__new__(cls, (e%3 for e in entries))
    def __add__(a,b):
        return K(x+y for x,y in zip(a,K(b)))
    __radd__ = __add__
    def __neg__(a):
        return K(-x for x in a)
    def __sub__(a,b):
        return a + -K(b)
    def __rsub__(a,b):
        return K(b) + -a
    def __mul__(a,b):
        v = [0]*5
        for i,x in enumerate(a):
            for j,y in enumerate(K(b)):
                v[(i+j)%5] += x*y
        return K(x-v[4] for x in v[:4])
    __rmul__ = __mul__
    def __pow__(a,n):
        assert n >= 0
        if n==0: return K(1)
        v = a**(n//2)
        return v*v*a if n%2 else v*v

zero,one = K(0),K(1)
z = K((0,1,0,0))
def test(r,N):
    def pair(a,b):
        d = len(a)-1
        def add(f,g):
            return [u+v for u,v in zip(f,g)]
        def sub(f,g):
            return [u-v for u,v in zip(f,g)]
        def mul(f,g):
            return [sum(f[j]*g[i-j] for j in range(i+1)) for i in range(d+1)]
        def inv(f):
            assert f[0]==one
            v=[one]
            for i in range(1,d+1):
                v.append(-sum(f[j]*v[i-j] for j in range(1,i+1)))
            return v
        def D(f): return [i*u for i,u in enumerate(f)]
        def diff(f): return [u*(1-r**i) for i,u in enumerate(f)]
        def both(f): return [u*(1+r**i) for i,u in enumerate(f)]
        def data(f):
            v=inv(f)
            w=[zero]+v[:-1]
            return sub(f,w),add(f,w),sub([zero]*(d+1),mul(D(f),v))
        M,U,H=data(a)
        L,V,J=data(b)
        F=sub(mul(diff(L),diff(M)),mul(diff(V),diff(H)))
        A=sub(add(diff(J),mul(both(V),diff(M))),mul(both(L),diff(H)))
        B=add(add(D(diff(V)),mul(F,diff(V))),add(diff(H),mul(both(U),diff(L))))
        assert all(t==zero for t in A[:-1]+B[:-1])
        return A[d],B[d]
    a,b=[one],[one]
    for d in range(1,N+1):
        def evaluate(x,y): return pair(a+[x],b+[y])
        s,t=evaluate(zero,zero)
        u,v=evaluate(one,zero)
        w,h=evaluate(zero,one)
        u,v,w,h=u-s,v-t,w-s,h-t
        assert (u,v,w,h)==tuple((1-r**d)*i for i in [-d-1,-d,-d,d-1])
        det=u*h-v*w
        if d==N:
            assert det==zero and (s,t)!=(zero,zero)
            assert evaluate(r,r*r)==(s,t)
            return s,t
        assert det!=zero
        a.append((w*t-h*s)*det**79)
        b.append((v*s-u*t)*det**79)
        assert pair(a,b)==(zero,zero)
    raise AssertionError

for m in [4,5,8,10]:
    defects={}
    for c in product(range(3),repeat=4):
        r=K(c)
        if r**m!=one or any(r**i==one for i in range(1,m)): continue
        defects[r]=test(r,m)
    traces={r+r**(m-1) for r in defects}
    assert len(defects)==2*len(traces)==(2 if m==4 else 4)
    if m==5: assert defects[z][0]==z**2-z**3
    if m==10: assert defects[-z]==(-1+z+z**2,z**2-z**3)
    print(m, len(defects), len(traces), 'all nonzero')
~~~

## 9. Order six: do not discard the nilpotent

For $\lambda=1$ we verify the integral recurrence after the following change of coefficients, *before* cancelling any factor $1-r^d$.

### 9.1 The coefficient ring

Let $E=\mathbf Q_3(i)$, let $\mathcal O$ be its integers, and let $E'=E(r)$ with $r^2-r+1=0$. Write $\mathcal O'$ for the integers of $E'$.

Put $\pi=r+1$. Then
$$
 \pi^2=3r.
$$
In particular $\pi$ is a uniformizer, and
$$
 \mathcal O'/3\mathcal O'
   =k[\delta]/(\delta^2),\qquad
 k=\mathbf F_9,\quad \delta=\bar\pi,\quad
 \bar r=-1+\delta.
$$
Call this ring $A$. It is a free rank-two $k$-module.

For every $d$,
$$
 \bar r^d=(-1)^d(1-d\delta).
$$
Thus the factors multiplying the successive unknown correction coefficients are

| $d$ | $1-\bar r^d$ |
|---:|---|
| 1 | $2-\delta$ |
| 2 | $2\delta$ |
| 3 | $2$ |
| 4 | $\delta$ |
| 5 | $2-2\delta$ |
| 6 | $0$ |

The factors in degrees two and four are nonzero zero-divisors. Multiplication by either is nevertheless injective **on the subspace $k\subset A$**.

This is sufficient for the unknown deformation coefficients, which are defined over $E$.

### 9.2 Why the correction coefficients remain in the base

The parity tower is fixed over $E$. Suppose its first periodic test lifts. The geometric specialization is a convenient way to combine the two $E$-valued list directions after extension of scalars. It does not change the field of definition of the tower.

In particular the two local diagonal-gauge series $a,b$, and the two coefficients of each new global deformation correction with respect to the integral torsion-direction basis, can be chosen over $E$.

There are two equivalent ways of ensuring this.

* Perform the degree-by-degree parity construction and gauge choices over $E$ before forming the geometric comparison.
* If constructing using the two geometric directions, the nontrivial automorphism of $E'/E$ exchanges $r$ and $r^{-1}$. Uniqueness of the adjustable correction class in each degree before resonance gives descent of that class. The actual representative can then be chosen over $E$.

We use the first formulation. Neither coefficient conjugation of the seed nor a self-twist assertion is needed.

The geometric extension cochain and its scalar normalization may take values in $E'$. Their deformation inputs remain base-valued.

The rational sixth-order trace is $\lambda=1$, with $t=1/2$. If the antisymmetric resonant list lifts over $E$, then the palindromic companion also lifts by the existing palindrome argument. Their span over $E'$ contains the geometric list $(r^i)_{i=0}^6$.

Explicitly,
$$
r^i=\frac{r^i+r^{-i}}2+
\frac{r-r^{-1}}2\,
\frac{r^i-r^{-i}}{r-r^{-1}}.
$$
Both displayed lists with symmetric and antisymmetric entries are base-valued. Although $r-r^{-1}$ is not a unit, the identity only multiplies the antisymmetric list by that factor. No integral division is needed.

This supplies the correct implication from existence of a maximal base-field tower to the geometric comparison used in §9.

### 9.3 Removing the apparent denominator loss

Use the scaled deformation and normalized geometric cochain of §§1–5,
$$
 F=I+3P,\qquad J=CI+3Z.
$$
The argument requires the scaled local bases, the normalized scalar comparison, and the residual cubic readings of §§1–5. The additional ramified steps are as follows.

#### Residual injection still works modulo three

All the residual cohomological injection statements used in the earlier argument remain valid with coefficients in $A$. Indeed as a Galois module an extended residual lattice is the direct sum of two copies of its original $k$-module, with basis $1,\delta$ on the coefficient factor. The same applies to the scalar Kummer injection and to the cubic primitive formulas, by linearity.

When clearing a denominator of a normalized primitive, one may consequently use a minimal power of **three** even for an $E'$-valued cochain. Its first nonzero reduction in $A$ may be a multiple of $\delta$, but it is still detected by this injection.

This point applies to the denominator arguments for $Z$ and $C$. There is no need to divide a nonzero nilpotent in $A$.

#### Homogeneous deformation test

In degree $d$, suppose the two base-valued deformation coefficients require a common denominator $3^e$, $e>0$ minimal. Clear it and denote their reduced values by $X_d,Y_d\in k$. At least one is nonzero.

Suppose the preceding degrees are normalized, let $d<6$, and put $u_d=1-r^d$. Choose the integral scaled base $P_d^0$ over $\mathcal O$ by the same globalization as in §5. Write $P_d=P_d^0+x_db_{5,d}+y_db_{17,d}$ modulo gauge, with $x_d,y_d\in E$. Its trace is fixed by the lower terms. A pure degree-$d$ trace-free gauge adds only a trace-free multiple of $c$ to the degree-$d$ extension, so does not change $K$ through that degree. Before establishing integrality of the new scalar degree, the trace-free equation has the form
$$
d_{2d+1}Z_d
=-u_d(P_d^0)_{\rm tf}\smile c
-u_d(x_db_{5,d}+y_db_{17,d})\smile c+M_d,
$$
where $M_d\in3C^2(\mathcal T(2d+1)\otimes\mathcal O')$. The unknown scalar coefficient and multiplier do not occur in this trace-free equation.

With the minimal denominator above put
$$
X=3^ex_d,\qquad Y=3^ey_d,\qquad Z_*=3^eZ_d.
$$
Here $X,Y\in\mathcal O$, and at least one has nonzero reduction in $k$. The preceding primitive argument gives integrality of $Z_*$ over $\mathcal O'$.

For the local divided calculation take
$$
V=Z_*+u_d\frac{X_qH_q}{3}c',
\qquad X_5=X,\quad X_{17}=Y.
$$
Here $c'$ is the normalized local Kummer representative (not a second-factor shorthand), and we transport the extension primitive along with it.

The tame identity is over $E'$ before reduction:
$$
\frac{\delta_q\mathscr E_q(dV)}{3q}
=
\frac{q^{2d}-1}{3}\delta_qV_\tau
-\frac{q-1}{2}\delta_q[T_q,V_\tau]
-\delta_q[T_q,V_\Phi].
$$

In degrees two and four, the possible diagonal denominator from $u_dX_qc'/3$ is only a half-unit at seventeen. It is harmless because
$$
v_3(17^{2d}-1)\ge2.
$$
At five, $c'(\tau_5)\in3\mathcal O$. The diagonal commutator ignores the potentially fractional diagonal entry in both cases.

The divided right side vanishes modulo $3\mathcal O'$. After removal of the homogeneous directions it is the original integral base and lower expression multiplied by $3^e$. The lower expression was already divisible by three. The base term has zero residual tame diagonal reading by the same vanishing of $\bar c'$ at five and the same off-diagonal tame shape and zero residual base Frobenius at seventeen as in the unramified proof.

The cubic readings, extended coefficientwise to $A$, now give
$$
(1-\bar r^d)\big(d\bar X+(1-d)\bar Y\big)=0
$$
at five and
$$
(1-\bar r^d)\big(-(1+d)\bar X-d\bar Y\big)=0
$$
at seventeen.

These give the homogeneous system, with the five equation multiplied by $-1$:
$$
 (1-\bar r^d)
 \begin{pmatrix}
 -(d+1)&-d\\
 -d&d-1
 \end{pmatrix}
 \binom{X_d}{Y_d}=0
 \quad\text{in }A^2.
 \tag{R1}
$$
The matrix has determinant $1+d^2$ modulo three, a unit in every degree.

At degree four this becomes
$$
 \delta
 \begin{pmatrix}
 1&-1\\
 -1&0
 \end{pmatrix}
 \binom{X_4}{Y_4}=0.
$$
The inner vector belongs to $k^2$. Multiplication by $\delta$ is injective on that subspace, so $X_4=Y_4=0$, a contradiction.

The same proof works at degree two, although that coefficient is already supplied integrally by the corrected first two choices. In the odd degrees the factor is a unit.

**This is the extra argument missing from the prime-to-three case.** The conclusion would fail for arbitrary $A$-valued unknowns because their $\delta$-components could lie in the annihilator of $1-\bar r^4$. The base-valued deformation removes that ambiguity.

There is an equivalent characteristic-zero interpretation. At degree four,
$$
 v_3(1-r^4)=\tfrac12.
$$
A genuine denominator of a base-valued deformation coefficient has valuation at most $-1$. The geometric difference still has negative valuation. Reversal accounts for the half-unit of divisibility but cannot hide a whole base denominator.

The base restriction matters. For example a hypothetical coefficient $1/\pi$ in the deformation itself would scale to $3/\pi=\pi/r$, a nonzero multiple of $\delta$ on reduction, and multiplication by $\delta$ would lose it. Our argument excludes no such denominators in an arbitrary ramified tower. In contrast the scalar transfer and Kummer comparison for the extension work componentwise with ideals $3,9,27$ in $\mathcal O'$ and do not require cancelling a nilpotent.

### 9.4 Residual recurrence and the finite calculation

For completeness, the two necessary identities from §§1–5 use
$$
 \begin{array}{lll}
 M=a-x/a,&N=a+x/a,&H=-Da/a,\\
 L=b-x/b,&C=b+x/b,&J=-Db/b,
 \end{array}
 \qquad D=x\,d/dx,
$$
and
$$
 \Delta f=f(x)-f(rx),\qquad \Sigma f=f(x)+f(rx).
$$
Set $F_*=\Delta L\,\Delta M-\Delta C\,\Delta H$. The two defects are
$$
 \begin{aligned}
 E_{17}&=\Delta J+\Sigma C\,\Delta M-\Sigma L\,\Delta H,\\
 E_5&=D\Delta C+F_*\Delta C+\Delta H+\Sigma N\,\Delta L.
 \end{aligned}
 \tag{R2}
$$
These expressions involve no division by $1-r^d$, so they make sense over $A$ as written.

Begin with $a_1=-1,b_1=0$. The calculation gives the following table, where the inhomogeneous columns are evaluated before setting the coefficient of the indicated degree.

| Degree | $E_{17,d}$ | $E_{5,d}$ | Required $a_d$ | Required $b_d$ |
|---:|---:|---:|---:|---:|
| 2 | $-\delta$ | $-\delta$ | 0 | $-1$ |
| 3 | 1 | $-1$ | $-1$ | 1 |
| 4 | 0 | 0 | 0 | 0 |
| 5 | 0 | 0 | 0 | 0 |
| 6 | $\delta$ | $-\delta$ | unavailable | unavailable |

In degree four, the zero inhomogeneous term together with (R1) forces the two fourth coefficients to vanish residually over the base. This is stronger than the information one gets by simply putting $r=-1$.

The two determined series through degree five are therefore
$$
                 a=1-x-x^3,\qquad
                 b=1-x^2+x^3 .
$$


The following independent Python check tests each of the nine prime-field coefficient pairs at each step. The unique solutions already lie in the prime field; the base-field injectivity above ensures there are no additional solutions in the unramified residue field. The degree-six defect is $(\delta,-\delta)$, invisible upon setting $\delta=0$. Together with the integral induction above this excludes the order-six ratio for a base-valued tower.

~~~python
from itertools import product

# F_3[delta]/delta^2
class K(tuple):
    def __new__(cls, entries):
        if isinstance(entries, int):
            entries = [entries,0]
        return tuple.__new__(cls, (e%3 for e in entries))
    def __add__(a,b):
        return K(x+y for x,y in zip(a,K(b)))
    __radd__ = __add__
    def __neg__(a):
        return K(-x for x in a)
    def __sub__(a,b):
        return a + -K(b)
    def __rsub__(a,b):
        return K(b) + -a
    def __mul__(a,b):
        b=K(b)
        return K((a[0]*b[0],a[0]*b[1]+a[1]*b[0]))
    __rmul__=__mul__
    def __pow__(a,n):
        assert n >= 0
        if n==0: return K(1)
        v = a**(n//2)
        return v*v*a if n%2 else v*v

zero,one = K(0),K(1)
z = K((0,1))
def test(r,N):
    def pair(a,b):
        d = len(a)-1
        def add(f,g):
            return [u+v for u,v in zip(f,g)]
        def sub(f,g):
            return [u-v for u,v in zip(f,g)]
        def mul(f,g):
            return [sum(f[j]*g[i-j] for j in range(i+1)) for i in range(d+1)]
        def inv(f):
            assert f[0]==one
            v=[one]
            for i in range(1,d+1):
                v.append(-sum(f[j]*v[i-j] for j in range(1,i+1)))
            return v
        def D(f): return [i*u for i,u in enumerate(f)]
        def diff(f): return [u*(1-r**i) for i,u in enumerate(f)]
        def both(f): return [u*(1+r**i) for i,u in enumerate(f)]
        def data(f):
            v=inv(f)
            w=[zero]+v[:-1]
            return sub(f,w),add(f,w),sub([zero]*(d+1),mul(D(f),v))
        M,U,H=data(a)
        L,V,J=data(b)
        F=sub(mul(diff(L),diff(M)),mul(diff(V),diff(H)))
        A=sub(add(diff(J),mul(both(V),diff(M))),mul(both(L),diff(H)))
        B=add(add(D(diff(V)),mul(F,diff(V))),add(diff(H),mul(both(U),diff(L))))
        assert all(t==zero for t in A[:-1]+B[:-1])
        return A[d],B[d]
    a,b=[one],[one]
    for d in range(1,N+1):
        def evaluate(x,y): return pair(a+[x],b+[y])
        s,t=evaluate(zero,zero)
        u,v=evaluate(one,zero)
        w,h=evaluate(zero,one)
        u,v,w,h=u-s,v-t,w-s,h-t
        assert (u,v,w,h)==tuple((1-r**d)*i for i in [-d-1,-d,-d,d-1])
        print(d,s,t)
        sol=[(x,y) for x,y in product([zero,one,-one],repeat=2)
             if evaluate(x,y)==(zero,zero)]
        if d<N:
            assert len(sol)==1
            a.append(sol[0][0]); b.append(sol[0][1])
        else:
            assert not sol and (s,t)==(z,-z)
            print(a,b)

test(-1+z,6)

~~~
