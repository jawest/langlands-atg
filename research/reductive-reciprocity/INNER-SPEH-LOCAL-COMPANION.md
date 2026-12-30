# A companion-matrix construction of every inner Speh local monodromy shape

**Status:** mathematical local linear-algebra theorem, with independent finite-field regression checks. The construction simplifies the Hessenberg proof in [Neon's review note](https://github.com/jawest/langlands-atg/blob/0da4be5ecc815ea6d9c27c5f0edcaea6fd7f08a1/research/reductive-reciprocity/INNER-SPEH-MONODROMY-REALIZATION.md#41-complete-universal-arbitrary-b-k-local-theorem-over-ex-xk). It does not construct a global geometric representation or prove end-to-end reciprocity or Lean verification.

## 1. Statement and construction

Fix positive integers \(b\) and \(s\ge2\), and write \(b=qs+r\), \(0\le r<s\). Consider a single normalized Weil–Deligne seed block \(\tau\boxtimes S_b\) and its \(s\) successive norm twists. The underlying Weil representation has a grading of dimensions given by \(V=(E[x]/x^s)^b\) with \(\deg(x^d e_j)=b-1-j+d\) for \(0\le j<b\), and the additional factor for the Weil type \(\tau\) understood. Each unit of degree multiplies the original Frobenius eigenvalue by \(q_v^{-1}\). The goal is a degree-one nilpotent with the intrinsic inner block lengths and centers of [formula (6)](inner-gl-speh.md#31-finite-places).

If \(r=0\), use the original nilpotent \(e_b\), the matrix with ones on the superdiagonal: no monodromy change is necessary. Otherwise, choose a primitive \(2s\)-th root \(\xi\) and take the \(r\) roots
\[
z_i=\xi^{2i-(r-1)},\qquad 0\le i<r .
\]
Their sum \(\sigma\) is nonzero: it is a geometric series with nonzero numerator and denominator. Set \(\lambda_i=b z_i/\sigma\). Their sum is \(b\), and all \(\lambda_i^s\) equal the same nonzero scalar \(\gamma\). Thus \(P(Y)=\prod_i(Y-\lambda_i)\) divides \(Y^s-\gamma\). Work over the real cyclotomic coefficient field of these symmetric roots, or its extension in the desired characteristic-zero coefficient field. In particular when \(r=s-1\) the roots are exactly those of \(Z^s=(-1)^{s-2}\) with \(-1\) omitted, and \(\sigma=1\).

Put \(\mathcal P(Y)=Y^{qs}P(Y)\), monic of degree \(b\). Its trace coefficient is \(-b\). Write
\[
\mathcal P(t+1)=t^b+\sum_{m=2}^{b} h_m t^{b-m}.
\]
Define \(B=e_b-\sum_{m=2}^{\min(b,s-1)} h_m E_{m-1,0}\), where \(E_{i,j}\) is the elementary matrix in zero-based indices. **No nonlinear triangular system needs to be solved.** Indeed its determinant is identically
\[
\det(tI-B)=t^b+\sum_{m=2}^{\min(b,s-1)}h_m t^{b-m}.
\]
This follows by expansion along the first column (or by the usual companion matrix formula). Now take
\[
 N=x I_b+e_b-\sum_{m=2}^{\min(b,s-1)} h_m x^m E_{m-1,0}.
\tag{1}
\]
This is a degree-one \(E[x]/x^s\)-linear operator; in particular its constant term is the original nilpotent and its linear term is scalar. Over \(E(x)\) it is conjugate by \(\mathrm{diag}(1,x,\ldots,x^{b-1})\) to \(x(I+B)\). Hence its characteristic polynomial in \(R[T]\), \(R=E[x]/x^s\), is
\[
\chi_N(T)=T^{qs}\widetilde P(T,x),
\qquad \widetilde P(T,x)=x^r P(T/x).
\tag{2}
\]
To see why truncation is exact, replacing \(t\) by \(Y-1\) affects only coefficients of index \(m\) and higher; the omitted terms have index at least \(s\). Upon homogenization they are multiples of \(x^s\). This applies also when \(b\ge s\).

## 2. Graded cyclic module and full WD centers

Modulo \(x\), the vectors \(e_{b-1},Ne_{b-1},\ldots,N^{b-1}e_{b-1}\) give the reversed standard basis, so they are a basis over the local Artin ring \(R\) by Nakayama. Their degrees are \(0,\ldots,b-1\). Cayley–Hamilton and rank comparison identify the entire graded module as
\[
 V\simeq E[x,T]/(x^s,T^{qs}\widetilde P(T,x)),
 \qquad \deg T=\deg x=1.
\tag{3}
\]
Since \(\widetilde P\) divides \(T^s-\gamma x^s\), \(T^{(q+1)s}=0\). Multiplication by \(T^{qs}\) gives a submodule isomorphic to \(E[x,T]/(x^s,\widetilde P)\), shifted by \(qs\); the equality of annihilator ideals follows from coprimality of \(T^{qs}\) and \(x^s\) in the polynomial domain. This submodule has dimension \(rs\), annihilator \(T^s\), and quotient by \(T\) of dimension \(r\), with degrees \(qs,\ldots,qs+r-1\) because the constant coefficient of \(P\) is nonzero. Homogeneous Jordan chains therefore give precisely \(r\) long blocks of length \((q+1)s\) in \(V\), starting in degrees \(0,\ldots,r-1\).

For \(q>0\) the quotient by \(T^{qs}V\) is \(E[x,T]/(x^s,T^{qs})\), free of rank \(s\) over \(E[T]/T^{qs}\), with starting degrees \(0,\ldots,s-1\). Removing the truncated long blocks gives the other \(s-r\) blocks in \(V\), all of length \(qs\), starting in degrees \(r,\ldots,s-1\). For \(q=0\) there are no short blocks. This argument computes the **graded** Jordan form, not just the ungraded partition.

The starting Weil eigenvalue at degree zero is the top value of the seed block, \(\tau q_v^{(b-1)/2}\) in geometric-Frobenius coordinates. A block of length \(L\) starting in degree \(j\) has norm center \(j+(L-1)/2-(b-1)/2\). Substitution yields exactly the centers \((s-1)/2+X_r\) for the long blocks and \((s-1)/2+X_{s-r}\) for the short ones, where \(X_n=\{-(n-1)/2,\ldots,(n-1)/2\}\). The tensor factor \(\tau\) and any common norm twist are carried unchanged.

For arbitrary compatible global Speh length \(k=sh\), split its \(k\) successive twists into \(h\) consecutive groups of \(s\) twists. Use (1) on each group, shifting its degree by \(0,s,\ldots,(h-1)s\). The resulting centers are \((k-1)/2+sy+z\), \(y\in X_h\) and \(z\in X_r\) or \(X_{s-r}\), which is exactly formula (6). Apply the construction independently to every original Weil–Deligne block, including repetitions and arbitrary irreducible Weil types. If \(s\mid b\), leave each original block and its twists unchanged. Thus **every compatible intrinsic inner WD shape is realizable on the correctly graded underlying Weil space by a local operator**, with no restriction on the original block length or division degree. This does not say one global scalar shift or one global extension cocycle realizes all operators simultaneously.

## 3. A simpler global cohomological observation

For the Eisenstein seeds in [the degree 3–6 note](INNER-SPEH-EISENSTEIN-465.md), write \(W=\operatorname{Ad}^0(R_0)\). The verified residual localization injection at \(\ell\) for the Tate dual of \(W(2)\), together with \(H^0_\ell(\bar W(-1))=0\), directly proves that \(H^2(G_{\mathbf Q,S},W(m))=0\) for all **positive even** \(m\ge4\) congruent to 2 modulo \(\ell-1\). There is no need to assert that purity kills invariants on restriction to an infinite unramified cyclotomic extension.

In detail let \(L\) be an integral lattice in \(W(1-m)\). Its reduction is the same residual module as for \(m=2\). The kernel of the localization map on \(H^1(G_{\mathbf Q,S},L)\) lies in \(\varpi H^1\), by the residual localization injection and the coefficient exact sequence. Local \(H^1(G_{\mathbf Q_\ell},L)\) has no \(\varpi\)-torsion because the residual invariants vanish. Thus if a kernel class is \(\varpi y\), \(y\) is again in the kernel. Finite generation over the coefficient DVR and Nakayama imply the kernel is zero. After inverting \(\ell\), localization is still injective. At all finite places the Tate-dual local invariants of \(W(m)\) vanish: at \(\ell\) by the residual test, and at the Steinberg and principal-series places by the actual rank-two Weil weights for \(m\ge4\). Poitou–Tate now proves the assertion. Together with the previously verified \(m\equiv4\pmod6\) criterion this covers two of three even residue classes for the level-465 seed. The class \(m\equiv0\) remains an actual gap; the present argument does not give an all-degree global theorem.

## 4. Replay and limitations

Run `node checks/check_inner_speh_companion.js` (from this directory). It independently constructs the root set and companion coefficients over finite fields of characteristics prime to \(2s\) and greater than \(b\), and compares ranks of every power of \(N\) separately by degree with the prescribed Jordan chains for 104 pairs \(2\le s\le9\), \(1\le b\le2s+2\). These finite-field regression tests supplement the characteristic-zero proof; they are not Lean or global arithmetic verification.
