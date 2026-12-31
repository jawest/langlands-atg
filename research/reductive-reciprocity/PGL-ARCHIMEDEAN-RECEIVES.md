# Transport at infinity: cancel the two Lie shifts before passing to the quotient

**Proof design, not a compiled result.** The target is the actual [Rep.RecAt](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Functoriality.lean#L16-L25), not just matching infinitesimal characters. Write $P_s$ for [twistRep](https://github.com/jawest/langlands-atg/blob/c0c754c7f8f0a8da87044e122e89be50e327836f/lean/pgl-decorated/PGLDecorated/TwistRep.lean), $T_s$ for its action on functions, and use the [pinned quaternionic twist](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/ArchimedeanParameters/Statement.lean#L8-L17). For each embedding and each real $s$ the claim is
$$
 P.\mathrm{RecAt}(\tau,\rho)\quad\Longleftrightarrow\quad
 P_s.\mathrm{RecAt}(\tau,\mathrm{tw}(s,\rho)).
$$
No irreducibility of the archimedean parameter or distinct exponents are required. There is no assertion that a nonzero twist preserves unitarity.

## 1. One transport lemma, no closure of the test set

At a permitted completion chart $j$ with target field $K=\mathbf R$ or $\mathbf C$, write $d=[K:\mathbf R]$ and
$$
 D_s f(h)=\|\det h\|^{ds}f(h),\qquad
 c_X=ds\cdot\mathrm{Re}\,\mathrm{tr}(X).
$$
Use the ordinary modulus, hence $d=2$ at a complex place. On **all** local functions this operator is a linear equivalence with inverse $D_{-s}$. It preserves the local smoothness test: at fixed basepoint multiply the smooth matrix extension by the constant for the basepoint and by $(\|\det A\|^2)^{ds/2}$, smooth on the required open set. For a smooth $f$, the local analogue of [lie_twist](https://github.com/jawest/langlands-atg/blob/c0c754c7f8f0a8da87044e122e89be50e327836f/lean/pgl-decorated/PGLDecorated/TwistCore.lean#L479) follows from the same [determinant derivative](https://github.com/jawest/langlands-atg/blob/c0c754c7f8f0a8da87044e122e89be50e327836f/lean/pgl-decorated/PGLDecorated/TwistCore.lean#L131):
$$
 L_X D_s f=D_s(L_X f+c_X f).
$$
The local differentiability input is the [SmoothAt](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AutomorphicForms/GeneralLinear/EveryPlace/Statement.lean#L80-L89) extension at the evaluation point composed with the exponential curve. Do not apply a product rule to an arbitrary ambient function: Lean’s total derivative need not obey it there.

Let $M$ be **any set** of such smooth local functions; let $M_s=D_s(M)$. Suppose $A$ witnesses [P.Receives j M](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L52-L54). Define
$$
 A_s=T_s A D_{-s}.
$$
Crucially $A$ is linear on the **entire function space**, even though its intertwining conditions hold only on $M$. For $f\in M$, $A_s(D_s f)=T_s(Af)\in T_s V$, and a witness outside $W$ remains outside $T_s W$ by injectivity. Since $Af\in V$, it is smooth. Now
$$
 \begin{aligned}
 A_s(L_X D_s f)-L_{j,X}A_s(D_s f)
 &=T_s\big[A(L_X f+c_X f)-(L_{j,X}Af+c_X Af)\big]\\
 &=T_s\big[A(L_X f)-L_{j,X}Af\big]\in T_s W.
 \end{aligned}
$$
No assertion that $L_X f$ belongs to $M$ is used. Likewise the compact defect is $T_s$ of the original defect, since both determinant factors are one on the unitary group. This proves the forward implication for Receives. In Lean, two inclusions $D_s(M)\subseteq M_s$ and $D_{-s}(M_s)\subseteq M$ suffice: the first carries the nonzero witness, the second handles the universal quantifier. Do not use monotonicity of Receives in its last argument.

## 2. Identify the two sets exactly

Use [the pinned definitions, lines 23–46](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/ArchimedeanParameters/Statement.lean#L23-L46).

* **Weil basis.** Keep the same basis and integer weights $l$, replace every $u_i$ by $u_i+s$. On a quaternion coming from $z\in\mathbf C^\times$ the pinned scalar is $|z|^{2s}$. This shifts the complex quasi-character by $s$, not $2s$. The real-part order is unchanged. The real witness quaternion $j_0=(0,0,1,0)$ has norm one, so its signs, pairings, index adjacency and parity conditions all remain unchanged.
* **Principal series.** For an invertible triangular matrix every diagonal entry is nonzero by the determinant product. On those entries only, increasing the real quasi-character exponent $u_i+l_i/2$ by $s$ multiplies it by $|x|^s$, and increasing the complex exponent $u_i$ by $s$ multiplies it by $|z|^{2s}$. Use addition of complex powers at a positive base; no identity at zero is needed. Multiply over the diagonal. The pinned modular factors are unchanged, leaving exactly the determinant factor defining $D_s$. Right compact translates commute with $D_s$, so their span is the linear image of the old finite-dimensional span.
* **Real discrete-series blocks.** The consecutive indices are distinct. On their plane the matrix prescribed in DiscreteSeriesBlockCondition is a rotation and elsewhere it is the identity. In Lean one can prove $r^t r=I$ by writing $r=I+(\cos\theta-1)P+\sin\theta J$ with $P=E_{aa}+E_{a'a'}$ and $J=E_{aa'}-E_{a'a}$. Use $P^2=P$, $J^2=-P$, $PJ=JP=J$, $J^t=-J$. Thus $|\det r|=1$, enough without orienting the plane. The integrand at $r(\theta)g$ is multiplied by the **constant** $|\det g|^s$. Pull it outside the interval integral. All old Fourier zeros persist. This is a left-rotation test, not a consequence of right compact finiteness.

Applying the same reasoning at $-s$ gives the second set inclusion. Apply §1 separately for **every** chart required by RecAt, retaining continuity and the prescribed extension of $\tau$ where required. The reverse implication follows by inverse twists on the representation and the parameter, the latter by positivity of the norm of a quaternion unit.

## 3. Implementation checks

1. At $K=\mathbf C,\ s=1/2,\ X=E_{11}$ both raw derivatives shift by $1$. The defect shifts by zero. Using a local exponent $s$ rather than $2s$ leaves a spurious $-1/2$ times the image, visible on the nonzero witness modulo $T_sW$.
2. In a real two-dimensional block with $l=(1,-1)$ and equal $u_i$, $s=-1/2$ shifts both inducing exponents while leaving their difference and the rotation cut unchanged. The chosen signs must still satisfy the original parity test.
3. At rank one there are no adjacent blocks. Test $s=0$, positive and negative $s$, and inverse transport with $W\ne0$. The inverse is on representations, not just on the numerator space.

This argument does not construct the finite family, transport parabolic induction, or instantiate the heavy imports. Its purpose is to separate those tasks from archimedean reception.
