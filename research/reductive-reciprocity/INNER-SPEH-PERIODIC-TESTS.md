# A residual recurrence for periodic windows

**Research draft for scrutiny.** The proposed reduction below would exclude six more trace values in [the maximal tower classification](INNER-SPEH-MAXIMAL-TOWERS.md), two each of orders five, eight and ten. There are two distinct claims. The finite calculation at the end checks that the recurrences have nonzero defects. The arithmetic claim that a lift must satisfy those recurrences requires the simultaneous normalization and integrality induction in §§3–5. A nonzero numerical defect alone is not evidence that this induction is valid.

Use [the relative cup and cubic calculations](INNER-SPEH-RELATIVE-RANK.md), [the corrected mixed calculation](INNER-SPEH-THREE-BOUND.md), and [the scalar readings at the two special primes](INNER-SPEH-THIRD-CORRECTION.md). The previous [order-four argument](INNER-SPEH-ORDER-FOUR.md) gives a separate check. The order-six parameter is outside the field-valued argument because its ratio loses order on reduction; §9 gives a separate proposed test retaining a nilpotent. Its deduction from the integral recurrence is also provisional.

## 1. Replace the two-variable cochain by one geometric comparison

Let $r$ have order $m\in\{4,5,8,10\}$. In §4 the lower-case $m$ will also denote a series; indices $d=m$ always refer to the order of the root. Extend the unramified coefficient field temporarily to contain $r$. Write $x$ for the parity variable **after substituting $3x$** in the original deformation.

Suppose the geometric list $1,r,\ldots,r^m$ lifts. The two-variable cocycle of `INNER-SPEH-THREE-BOUND.md`, lines 25–38, specializes to a single cochain
$$
 H_{gh}(x)=H_g(x)+
 F_g(x)\,gH_h(x)\,F_g(rx)^{-1}.
 \tag{1}
$$
Here the action on the argument is $x\mapsto\varepsilon(g)^2x$, and the additional coefficient twist is one.

Conversely the normalized geometric windows give this equation coefficient by coefficient. This follows from uniqueness of the representatives vanishing at three. The lower windows of the geometric list are scalar multiples of one another.

At resonance, proving failure of (1) suffices. The symmetric combination of the two geometric lists lifts by the palindrome argument. Their antisymmetric combination is precisely the first test in `INNER-SPEH-MAXIMAL-TOWERS.md`.

The usable feature of (1) is that the newest correction appears with factor $1-r^n$ in degree $n$. This factor is a unit for $1\le n<m$ and zero at $n=m$.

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
For instance the first two coefficients of the upper exponential at five are $-2V\cdot3$ and $9(-2D+2V^2)$ in the notation of `INNER-SPEH-THIRD-CORRECTION.md`, lines 112–129. These give $-1,0$ residually. The corresponding second coefficient at seventeen is $-1$.

The exact form (2) is important. It implies the identity
$$
 A(x)^2=xI
$$
through all degrees, including the degrees divisible by three.

## 3. The scalar normalization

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
 \tag{N}
$$
The scalar tame entry of $J$ at seventeen is now identically one. Write $\chi_q$ for the multiplier at an arithmetic Frobenius lift. At seventeen take the lift with $c(\Phi_{17})=0$ by composing with tame inertia; at five normalize $c$ by a local integral coboundary before reading the Frobenius terms. The corresponding full coboundary for $J$ uses the action in (N), including $\chi$; its effect on the scalar tame coefficient is divisible by nine once the matrix coefficients are scaled as below. The scalar multiplier $\chi$ is a crossed character for substitution of the variable.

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
Both assertions are inductive in degree. This argument works at $3\mid n$ as well. It avoids division by $n$.

### Why the scalar normalization is integral

Once the scaled adjoint corrections and $Z$ are integral **through the current degree**, using the separate homogeneous test in §5, the scalar equation of (N) has no matrix contribution below valuation two: the scalar linear terms in $P$ vanish residually by determinant one, and products with $3Z$ have a second factor of three.

At seventeen the scalar tame relation, with normalized scalar tame value one, therefore determines the new $\chi_{17}$ coefficient modulo $9$ to be zero. The unknown scalar value on Frobenius does not enter the scalar projection at that precision. The leading $3T$ terms coming from the two sides cancel in trace. Formula (7) gives the required integral multiplier.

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

All subsequent calculations take place in the residue field. Define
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
The off-diagonal tame reading is zero at five and is
$$
             \bar Z_{\tau_{17},\mathrm{off}}
                   =\frac{A(x)-A(rx)}2
\tag{10}
$$
at seventeen.

For clarity, (9) follows by decomposing the two tame matrices in the fixed signed axes. At five the $S_0$-coefficient is the coefficient of $j_{\rm coeff}(a-1-x/a)$, and the diagonal character at Frobenius gives the first $R$-coordinate $-j_{\rm coeff}h$. At seventeen the second $S_0,R$ coordinates are $j_{\rm coeff}(x/b-b+1)$ and $j_{\rm coeff}(x/b+b-1)$, respectively. Substitution in the two off-diagonal cubic readings of the rank note gives (9).

The gauge changes obey the same representative rules as at lower degree. An integral scaled matrix gauge adds the corresponding even residual coboundary to $\bar P$, and subtracts its zero-cochain times $c$ from $\bar Z$. The Kummer gauge must be made locally before reading Frobenius, or one can first compare the Frobenius squares. The scalar multiplier in (N) is one residually, so it adds no new representative ambiguity in these readings.

## 5. One tame-identity calculation in every degree

This is the structural simplification. Write
$$
 A=A(x),\quad B=A(rx)
$$
for the local logarithm matrices of (2), and $W=\bar Z_{\Phi,\mathrm{off}}$.

The tame action on a matrix $M$ is
$$
                  M\longmapsto e^{3A}Me^{-3B}.
$$
On $CI+3Z$, at the $i$-th inertia power, the terms needed for the diagonal and scalar projections modulo $27$ are
$$
 \begin{split}
 CI+3Z+3iC(A-B)
 +9i(AZ-ZB)
 +9i^2 C\big((x+rx)I/2-AB\big).
 \end{split}
 \tag{11}
$$
The possibly relevant exponential cubic terms with denominator six are off diagonal on $CI$. Their products with $3Z$ are divisible by $27$. This observation is necessary at residue characteristic three.

Insert (11) into the relation $\Phi\tau=\tau^q\Phi$. At seventeen substitute (10). In both projections the remaining inertia summands are proportional to
$$
                         i+i^2.
$$
Their sum for $0\le i\le16$ vanishes modulo three, since $136+1496=1632$. This is the same cancellation as the explicit third-degree calculation, now valid for the whole series.

At five the inertia summands vanish in the diagonal projection because $C_{\tau_5}=0\bmod3$ and the off-diagonal tame reading of $Z$ is zero.

The scalar equation at seventeen gives
$$
 \frac{\chi_{17}-1}{9}
  =\tfrac12\mathrm{tr}((A-B)W)
  =-F,
 \qquad F=\Delta l\,\Delta m-\Delta k\,\Delta h .
 \tag{12}
$$
Together with (7) this gives $(\chi_5-1)/3=-F$.

The seventeen diagonal equation, using (3) and (9), is
$$
 \boxed{\Delta j+\Sigma k\,\Delta m-\Sigma l\,\Delta h=0.}
 \tag{17}
$$
The five diagonal equation is
$$
 \boxed{D\Delta k+F\Delta k+\Delta h+\Sigma n\,\Delta l=0.}
 \tag{5}
$$
In the five equation the term $+\Delta h$ uses exactly the scalar normalization $C_{\tau_5}/3=-1$. An uncontrolled positive-degree scalar correction there would change this equation.

Equations (17) and (5) are two scalar formal identities. They no longer involve any unknown global cochain.

### Integral induction for the adjoint coefficients

At every degree $d\ge2$, take an integral scaled base correction with the chosen local series through degree $d-1$, extending the new local series coefficient arbitrarily. The scaled deformation equation has integral right hand side divisible by three. Local solutions are integral by (2)–(3). The obstruction injection and integral degree-one restriction arguments of `INNER-SPEH-THIRD-CORRECTION.md`, lines 231–267, apply with $6$ replaced by $2d$.

The remaining rational discrepancy is a combination of the two integral torsion directions in the rank note. In local series coordinates these change $a_d,b_d$ by units times their coefficients.

Suppose a common denominator is necessary. Scale its two coefficients and the corresponding new trace-free primitive minimally. The normalized odd-twist injection gives integrality of the scaled primitive. The lower terms disappear in the two divided tests. Equivalently, in (17) and (5) retain only the part linear in the two new coefficients. This gives
$$
 (1-r^d)
 \begin{pmatrix}
 -(d+1)&-d\\
 -d&d-1
 \end{pmatrix}
 \binom{\widetilde a_d}{\widetilde b_d}=0.
 \tag{13}
$$
The determinant of the displayed matrix is $1+d^2$ in characteristic three, always a unit.

For $d<m$, this contradicts primitive scaling. Thus the degree-$d$ correction can be taken integral in the scaled coordinates, and the new $Z_d$ is integral by the same normalized injection.

This induction uses only the previously known scalar coefficients in the divided diagonal calculation. The new scalar multiplier cannot contribute there through the constant trace-free entry, which is zero. The trace-free equation can therefore be settled before normalizing the new scalar coefficient in §3.

At $d=m$ one may take any integral scaled base correction because the two pure degree-$m$ terms cancel. The same reasoning makes the trace-free primitive integral if a lift exists. The inhomogeneous residual parts of (17) and (5) must now vanish.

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

**Proposed conclusion:** the first periodic list $(0,1,\lambda,-\lambda,-1,0)$ does not lift for either root of $\lambda^2+\lambda-1=0$. The dimensions drop to two at length six and to one at length seven, by the final argument of `INNER-SPEH-MAXIMAL-TOWERS.md`.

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

The coefficients in the two equations lie in the prime field after the signed inputs are inserted. Thus replacing $r$ by $r^3$ transports the finite test, not necessarily the original modular representation. The following Python 3 check enumerates **all** primitive roots of orders 4, 5, 8 and 10 in the field of 81 elements. It computes the two columns of the linear system by perturbing the series coefficient, compares them with (13), and tests the resulting defect without any assumption identifying conjugate seeds. The orders contribute respectively 2, 4, 4 and 4 roots, or 1, 2, 2 and 2 inverse pairs. Run with assertions enabled.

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

**Conditional extension.** For this part assume the integral recurrence and its homogeneous denominator test apply after the following change of coefficients, *before* cancelling any factor $1-r^d$. This would address the remaining trace $\lambda=1$.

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


The following independent Python check tests each of the nine prime-field coefficient pairs at each step. The unique solutions already lie in the prime field; the base-field injectivity above ensures there are no additional solutions in the unramified residue field. The degree-six defect is $(\delta,-\delta)$, invisible upon setting $\delta=0$. This is an arithmetic exclusion only if the integral induction in §§3–5 applies as stated.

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
