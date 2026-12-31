# The determinant twist: differentiate one column, not the exponential

**Implementation note for [§5 of the PGL bridge](PGL-PINNED-CENTRAL-BRIDGE.md#5-the-norm-twist-directly-on-the-pinned-operators).** The shift formula there is already known. Here is a smaller proof obligation for Lean: replace a general determinant-of-exponential identity by one column update at the identity. This is separate from the [integer-weight character calculation](PGL-ANCHOR-CHARACTER.md). The exponent $s$ in $T_s f(g)=|\det g|_{\mathbf A}^s f(g)$ must be **real**: at rank two the needed exponent is $1/2$, even though $ns=1$.

## A first derivative suffices

At an infinite place identify the completion with $K=\mathbf R$ or $\mathbf C$ by an allowed chart. Put $d=[K:\mathbf R]$ and $B(A)=(|\det A|^2)^{ds/2}$. The base of this real power is a real polynomial in the real coordinates of $A$, positive near $I$. Hence $B$ is smooth there even for negative $s$; see [the pinned real-power rules](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/Analysis/SpecialFunctions/Pow/Deriv.lean#L636-L650). Use the squared modulus, not a complex logarithm. In the allowed charts the absolute value is unchanged: a real field automorphism is the identity by order; a continuous complex one fixes the reals and sends $i$ to $\pm i$.

Write $X=\sum_b X_b$ where $X_b$ retains only column $b$. The determinant of $I+tX_b$ is exactly $1+tX_{bb}$ for real $t$: apply [Matrix.det_updateCol_sum](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/LinearAlgebra/Matrix/Determinant/Basic.lean#L433-L439) to $I$ with coefficients $c_i=\delta_{ib}+tX_{ib}$. In particular no case split on elementary off-diagonal exponentials is required. The squared modulus is
$$
 1+2t\,\mathrm{Re}(X_{bb})+t^2|X_{bb}|^2.
$$
By [HasDerivAt.rpow_const](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/Analysis/SpecialFunctions/Pow/Deriv.lean#L698) at base one, the derivative is $ds\,\mathrm{Re}(X_{bb})$. Sum using real linearity of the differential of $B$ at $I$. Finally $t\mapsto\exp(tX)$ has value $I$ and derivative $X$ at zero by [hasDerivAt_exp_real_smul](https://github.com/jawest/langlands-atg/blob/bc14bdba60a61fcb7cf1a799851028c535addeba/lean/pgl-decorated/PGLDecorated/CapelliSlice.lean#L140-L149). Composing with the same differential gives
$$
 \left.\frac{d}{dt}B(\exp(tX))\right|_{0}=ds\,\mathrm{Re}\,\mathrm{tr}(X).
$$
Use the same matrix norm instance for both curves and the differential. This compares first derivatives, not functions at nonzero $t$.

## From the chart to a representation

1. Put $D_s(g)=|\det g|_{\mathbf A}^s$. Prove positivity and multiplicativity on invertibles first. The local curve factor is $D_s(g)B(\exp(tX))$, by the determinant in each coordinate of the single-place inclusion. Apply the product rule using [exists_lie_linear](https://github.com/jawest/langlands-atg/blob/bc14bdba60a61fcb7cf1a799851028c535addeba/lean/pgl-decorated/PGLDecorated/CapelliSlice.lean#L151-L192) for the smooth input $f$. This gives
   $$
   \mathrm{lie}_X(T_s f)=T_s(\mathrm{lie}_X f+ds\,\mathrm{Re}\,\mathrm{tr}(X)f).
   $$
   This needs neither smoothness of an arbitrary ambient function nor a new proof of linearity for the twisted function.
2. Substitute $X=E_{ab}$ and $X=iE_{ab}$ in [eld_eq](https://github.com/jawest/langlands-atg/blob/bc14bdba60a61fcb7cf1a799851028c535addeba/lean/pgl-decorated/PGLDecorated/CapelliSlice.lean#L261-L266). The imaginary contribution to the shift is zero, and the divisor is $d$. Hence the elementary shift is $s\delta_{ab}$ at **both** kinds of place. For a real place the designated imaginary unit is zero.
3. For [the ordered fold](https://github.com/jawest/langlands-atg/blob/bc14bdba60a61fcb7cf1a799851028c535addeba/lean/pgl-decorated/PGLDecorated/CapelliSlice.lean#L285-L306), induct from the inner tail. Maintain the joint assertion that the untwisted tail at $u+s$ is in $V$ and that its twist equals the twisted tail at $u$. Lie stability of $V$ proves membership for the next tail. This supplies the smoothness needed for every product rule. Summing with the original permutation signs gives $\mathrm{capelli}(u)T_s=T_s\mathrm{capelli}(u+s)$ on $V$.
4. **Use $T_s(U\cap V)$, not automatically $T_sU$.** The [pinned centre witness](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L26-L45) $U$ need not consist of smooth automorphic functions, nor be stable under individual Lie derivatives. The intersection contains $f$ and is stable under each **complete** Capelli operator. Intermediate tails need only lie in $V$. This is the distinction that permits the same witness to serve all parameters and charts.

## Remaining checks for the first implementation

* Transport the two spaces $W,V$ by inverse twists $T_{\pm s}$. The identities for Lie and right translation work on every intermediate subspace of $V$; transport stability in both directions before using irreducibility. For right translation the scalar factor is $D_s(h)$, not its inverse.
* For the full smooth chart use the product of the positive squared-modulus powers over infinite places on the open determinant-unit locus. For the finite level intersect the original stabilizer with the kernel of the finite determinant norm. This kernel contains an open identity neighbourhood by the restricted-product unit condition applied to determinant and inverse determinant. For compact finiteness, the archimedean unitary determinant has modulus one.
* For growth put $H=\mathrm{height}(h)$ and $d_F=[F:\mathbf Q]$. The Leibniz bound on both $h$ and $h^{-1}$ gives the extra factor at most $(n!)^{d_F|s|}H^{\lceil nd_F|s|\rceil}$, in addition to $D_s(g)$ for fixed $g$. The second matrix is essential when $s<0$.
* Use the principal product formula for rational invariance. For vanishing constant terms the unipotent determinant is one; factor $D_s(g)$ out of the integral.
* **Tests:** $n=1$ over $\mathbf C$, $s=1/2$: the real radial derivative is $1$, the elementary shift $1/2$, and the imaginary radial derivative zero. Check $s=-1/2$ and a strictly off-diagonal direction. At $n=2$, $s=1/2$ check the central exponent is $1$ on scalar matrices. Test the inverse on a nonzero denominator as well.

A build through these checks would address the automorphic representation part. Induction, family normalization, spectral labels and integration with the heavy imports require separate proofs. No new Lean build is claimed here.
