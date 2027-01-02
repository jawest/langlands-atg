# The unit progression: a test at two Frobenius squares

**Draft for independent review, 2 January 2027.** Assume the signed integral seed and local compatibility of [§9](jl-monodromy/jl-monodromy.pdf#page=14), with the [explicit sign conventions](INNER-SPEH-EXPLICIT-SIGN.md). We use the [finite certificate criterion](INNER-SPEH-ONE-TWIST.md#1-finite-certificates) for the strict kernels $D_n$. The number-theoretic reduction and the modular-symbol computation below are separate assertions. Neither is a Lean verification.

**Claim.** For every negative even $n\equiv-1\bmod3$, an order-nine certificate would require $a_3\equiv16\bmod27$. The [replay](jl-monodromy/jl_unit27.py) gives $a_3\equiv7\bmod27$. Consequently $D_n[9]=D_n[3]$ on this progression. In particular there is no characteristic-zero obstruction at $m=1-n\equiv5\bmod6$. The progression $m\equiv1\bmod6$ is not addressed here.

## 1. Lifting the derivative without solving another deformation problem

Put $e=\varepsilon/\widetilde\omega$, where $\widetilde\omega$ is the Teichmüller lift of the mod-three cyclotomic character, and $\lambda=(e-1)/3\bmod3$. Let $D$ denote the integral dihedral reference twisted by $e^{1/2}$ as in §9, not the division algebra. Set
$$
 L(g)=\mathrm{tf}(R_0(g)D(g)^{-1})/3\bmod9,\qquad
 \mathrm{tf}(X)=X-\mathrm{tr}(X)I/2.
$$
Its reduction is the derivative $\beta$. Lift the six residual Kummer coordinates of $\beta$ by ninth-power Kummer cocycles to a cocycle $K$ in $(\mathrm{Ad}^0 D)\otimes e\bmod9$. Indeed on an axis of quadratic character $\eta$ the ratios are anti-invariant in the quadratic field of $\eta\widetilde\omega$, giving the coefficient $(\eta\widetilde\omega)\varepsilon=\eta e$. Restriction and descent have degree prime to three. Lift the scalar coefficients and adjust by a coboundary so $\bar K=\beta$ as cochains.

Write $g\cdot X$ for the reference adjoint action and $\Delta f=f(gh)-f(g)-g\cdot f(h)$. Equal determinants make the scalar part of $R_0D^{-1}$ equal to $I$ modulo nine. Multiplying modulo 27 and taking trace-free parts gives
$$
 \Delta L=\tfrac32[\beta(g),g\cdot\beta(h)],\qquad
 \Delta K=3\lambda(g)g\cdot\beta(h)\pmod9.
$$
The first identity uses $\mathrm{tf}(AB)=[A,B]/2$ for trace-zero two-by-two matrices. The actual action on $T(n)$ is
$$
 \rho_n(g)X=g\cdot X+3[\beta(g),g\cdot X]+3n\lambda(g)g\cdot X\bmod9 .
$$
Thus $2L-K$ is a cocycle for the actual action since $n=-1$ in the residue field. By the first-digit argument in the finite certificate criterion, after rescaling and changing by a coboundary, any order-nine certificate must have the form
$$
                      A=2L-K+3Z
$$
with $Z$ a residual global adjoint cocycle.

## 2. Why we square at both places

Use the axis $H=rs$ which is the ordered diagonal at both 3 and 17 modulo three. Read its coefficient in the fixed reference axes. Take arithmetic Frobenius lifts $\phi_q$, choosing $\varepsilon(\phi_3)=1$ by total cyclotomic ramification, and put $g_q=\phi_q^2$. At three the unsquared lift has ordinary residual eigenvalues $-1,1$, **not** scalar. It is only on squaring that the following comparison is valid without off-diagonal terms.

Write the unramified ordinary quotient as $\chi(\phi_3)=1+9C\bmod27$. Its linear term vanishes by the diagonal test of §9. The upper derivative vanishes in cohomology by the explicit sign calculation; in a basis diagonalizing an ordinary element with distinct residual eigenvalues it vanishes as a cochain. Thus $R_0(g_3)$ is identity modulo nine, with diagonal $\chi^{-2},\chi^2$. The reference is identity at $g_3$. The local primitive for $A$ has at most denominator three, fractional part diagonal, by the unit hypothesis on $n$. Its defect at $g_3$ has no diagonal part and is divisible by three. Local basis changes congruent to identity modulo three do not alter this reading modulo nine. Hence
$$
               A_H(g_3)=0,\qquad (2L)_H(g_3)=-12C\bmod9 .
$$

At 17 the reference is $-17I$ and the actual eigenvalues are $289,1$. The valuation-one tame derivative fixes the fractional primitive to $-H/6$ modulo integral matrices: the commutator with this primitive recovers the upper tame derivative. The integral part has zero defect modulo nine on $g_{17}$. Since $289^n\equiv10\bmod27$,
$$
 A_H(g_{17})=-(289^n-1)/6=3,\qquad
 (2L)_H(g_{17})=(289-1)/(-17\cdot3)=6\bmod9.
$$
Again the terms being read are already divisible by three, so changing lifts of the ordered residual basis has no effect.

## 3. The middle Kummer coordinate

Use $u^2=-2$, $w^2=6$, $\zeta=(-1+w/u)/2$ and the ratio notation of the sign calculation. Put $R=[5+2w]$, $R'=[1+w]$, $S=RR'$. Then $K_H=\kappa_9(S)/2$ up to the alignment coboundary, which evaluates to zero on both squares since the reference twisted action is trivial there modulo nine.

At three take $u=5\bmod27$. Direct multiplication modulo 27 gives
$$
 R=22+20w,\quad R'=4+5w,\quad S=13+w,\quad
 \zeta=13+19w,\quad S/\zeta=1+9w,\quad R\zeta=1+3w.
$$
Write $S=\zeta B^3$ with $B\equiv1+3w\bmod9$ by the principal-unit logarithm. A cube root of $B$ has the form $1+\pi X$ with $\pi=\zeta-1$. Dividing the cubic equation by $\pi^3$ gives the separable residue equation $X^3-X=-1$, since $\pi/w\equiv1$ and $\pi^2/3\equiv-1$ in the residue field. Arithmetic Frobenius translates the root by $-1$ and its square by $-2$. The lift fixes the cyclotomic roots, so
$$
 \bar\kappa(R)(g_3)=-2,\qquad \bar\kappa(S)(g_3)=0,\qquad
 K_H(g_3)=3(-2)/2=-3\bmod9 .
$$
Here $R\zeta$ and $B$ differ by a cube because their quotient is one modulo nine.

At 17 take $u=7\bmod17$. Since $S=-(17+7w)^2/5\equiv-1$, it is a ninth power locally. Also $R^6=8+6w=\zeta^{-1}$ modulo 17, hence $R^{96}=\zeta^{-1}$ there. Thus the corresponding three readings at $g_{17}$ are $-1,0,0$. The two classes $R,S$ span the residual middle row, so **every** $Z$ satisfies
$$
                         Z_H(g_3)=2Z_H(g_{17}).
$$
But $A=2L-K+3Z$ requires $Z_H(g_3)=4C-1$ and $Z_H(g_{17})=-1$. Hence $C=-1$ in $\mathbf F_9$. The ordinary unit root $\alpha=\chi(\phi_3)$ satisfies $a_3=\alpha-3/\alpha$ since $\psi(3)=-1$. Therefore $a_3=-2+9C=16\bmod27$, as claimed.

## 4. What the computation certifies

Run **python -I jl_unit27.py** from the jl-monodromy directory with assertions enabled (Linux, Python 3.10+, NumPy, SciPy). No downloaded eigenvalue tables are used. The script has SHA-256 1e88eee90f79d40b653fb9c8db3a292ceced18f63aac943e5bd3d1cefb7b0d3d. Both involution signs passed a fresh replay.

The bridge to the calculation is classical, not part of the executable certificate. The signed weight-two newform of level $10880$ has character $\psi=(8/\cdot)$, $U_{17}=-1$, $U_5^2=-1$ by special local compatibility, and $a_3\equiv1\bmod3$ by ordinarity with the prescribed residual quotient. The residual traces $a_7=0$, $a_{11}=-2$ modulo three are obtained by counting roots of the quartic of §2 and subtracting $1+(3/q)$. By the [integration pairing and Hecke compatibility, Stein, §§8.4–8.5, Theorems 8.20 and 8.22](https://www.wstein.org/msri06/refs/stein-book-on-modular-forms.pdf#page=153), the period functional gives nonzero dual Manin symbols. Work in the full symbol space; no converse asserting that every such symbol is cuspidal is needed. The simultaneous linear equations descend by ranks to the eigenvalue field, and in the chosen embedding the tested eigenvalues lie in $E=\mathbf Q_3(i)$. Scale to a primitive integral eigenvector.

The code uses 20,736 primitive projective row representatives by CRT at $128,5,17$, weighting the discarded unit by the quadratic character. It imposes the Manin relations and sign and uses [Merel's formula, (8.3.3), Proposition 8.7](https://www.wstein.org/msri06/refs/stein-book-on-modular-forms.pdf#page=144), acting on values by right multiplication of rows. Nonprimitive output rows contribute zero, including at bad primes. It checks the relations on the free columns and their preservation by the operators.

| Dimension | Plus | Minus |
|---|---:|---:|
| Free symbols modulo 27 | 1736 | 1720 |
| Residual $T_3-1$ kernel | 78 | 74 |
| Also $U_{17}+1$ | 50 | 50 |
| Also $U_5^2+1$ | 26 | 26 |
| Also $T_7$ | 16 | 16 |
| Also $T_{11}+2$ | 2 | 2 |

For clarity, testing the candidate eigenvalues is not enough. The last two-dimensional kernel has basis $v,U_5v$ for any nonzero $v$ there, since $X^2+1$ is irreducible modulo three. Equivalently, taking a scalar coordinate of the primitive eigenvector over $\mathbf Z_3[i]$ expresses multiplication by $i$ or $-i$ via $U_5$ up to sign. Scalar normalization by units allows any nonzero initial $v$.

At the steps $q=3,9$ lift $v$ to $v+qw$. For each of $T_3,T_7,T_{11}$ allow **both** scalar corrections to its trial eigenvalue, giving two extra columns $v,U_5v$ modulo three. The trial eigenvalues are $7,0,10$ respectively. The equations for $U_{17}$ and $U_5^2$ are exact. In both signs the homogeneous solution space has dimension two with all six correction coordinates zero: the freedom in $w$ is precisely scalar normalization. The augmented system has dimension three and a solution with homogenizer one, again with all correction coordinates zero. Thus the tested digits are forced at each step for any lift, not merely realized by one eigenvector. This gives $a_3\equiv7\bmod27$ and contradicts §3.

Combining this test with the [saturated-lattice argument](INNER-SPEH-ONE-TWIST.md#4-from-the-finite-test-to-rational-obstructions) rules out the unit progression for rational strict classes, subject to the stated inputs. This calculation alone says nothing about how far a strict class can lift on the other progression.
