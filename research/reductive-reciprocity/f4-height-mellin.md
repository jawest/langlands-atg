# Height Mellin regularization and a natural boundary for a split F₄ Whittaker kernel

For the [height-regulated split F₄ Whittaker kernel](f4-whittaker-poincare.md), this note proves a larger initial domain of holomorphy in automorphic $L^2$ and a natural boundary for the scalar multiplier on the proposed joint Hecke eigenspace. A separate spherical Borel calculation gives a moving order-50 pole. Neither assertion is a theorem about whether the proposed automorphic representation exists.

## 1. Setup and genuine continuation

Let \(G\) be split \(F_4/\mathbf Q\), and let \(N\) be the standard maximal unipotent with nondegenerate rational character \(\psi\). Use the same two forms and dual homomorphism as before,
\[
f_1=\Delta,\qquad f_2=E_4\Delta,\qquad
j=(\operatorname{Sym}^5,\mathrm{id}):
\mathrm{SL}_2^2\longrightarrow \widehat G.
\]
Write \(t_p=j(c_{1,p},c_{2,p})\), using unitary Satake normalization.

For dominant dual weights \(\lambda=\sum m_i\omega_i\), put
\[
h(\lambda)=11m_1+21m_2+15m_3+8m_4.
\]
Let \(e_{\lambda,p}\) be the normalized spherical Whittaker coset basis, and \(H_{\lambda,p}\) the spherical Hecke operator with Satake transform \(\chi_\lambda\).

With \(F_\infty\) smooth and compactly supported modulo \(N(\mathbf R)\), the original family is
\[
P_z=P\left(F_\infty\prod_p
\sum_{\lambda\ge0}p^{-zh(\lambda)}
\chi_\lambda(t_p)e_{\lambda,p}\right).
\]

Let \(P_b=P(F_\infty\prod_p e_{0,p})\). The twisted Satake isomorphism of [Gurevich, Theorem 5.1 and Corollary 5.2](https://arxiv.org/pdf/1307.7510#page=6) gives the exact identity
\[
\boxed{
P_z=\prod_p\left(\sum_{\lambda\ge0}
p^{-zh(\lambda)}\chi_\lambda(t_p)H_{\lambda,p}\right)P_b.
}
\tag{1}
\]

This holds initially in the ordinary absolute-convergence region \(\Re z>9/8\), by grouping the compactly supported shells.

**Proposition 1.** The right side of (1) defines a holomorphic automorphic \(L^2\)-valued continuation to
\[
\boxed{\Re z>10/11.}
\]

**Proof.** Work on the mean-zero right-$K_f$-fixed subspace of automorphic $L^2$, where the degree-zero spherical operator is the identity. The basic Poincaré series \(P_b\) is compactly supported on the automorphic quotient. Its mean is zero by unfolding against the nontrivial character. Strong approximation implies that \(L^2_0([G])\) has no \(G(\mathbf Q_p)\)-invariant vectors for any \(p\).

Use the coordinates in which the dual simple roots are
\[
e_2-e_3,\ e_3-e_4,\ e_4,\ 
(e_1-e_2-e_3-e_4)/2.
\]
The primal root system contains the four strongly orthogonal positive roots
\[
e_1\pm e_2\pm e_3\pm e_4
\]
with an even number of minus signs. Their half-sum is \(\eta=2e_1\).

By [Hee Oh, Theorem 1.1 and the nonarchimedean \(\Xi\)-formula](https://bpb-us-w2.wpmucdn.com/campuspress.yale.edu/dist/5/5177/files/2025/11/mat.pdf#page=2), the normalized Cartan-coset averaging operator at \(\mu\) on this mean-zero space has spherical norm bounded by
\[
C(1+h(\mu))^4p^{-\langle\eta,\mu\rangle}.
\]

The inverse Satake expansion in [Gross, equations (3.12), Proposition 4.4 and its following paragraph](https://people.math.harvard.edu/~gross/preprints/sat.pdf#page=9) gives
\[
H_{\lambda,p}=
p^{-h(\lambda)}
\sum_{\mu\le\lambda}P_{\mu,\lambda}(p)
\,1_{K_pa_\mu K_p},
\]
where
\[
0\le P_{\mu,\lambda}(p)
\le p^{h(\lambda)-h(\mu)}\dim V_\lambda(\mu).
\]

Combining this with the Cartan volume bound \(\operatorname{vol}(K_pa_\mu K_p)\ll p^{2h(\mu)}\) yields
\[
\|H_{\lambda,p}\|
\ll (1+h(\lambda))^4\dim V_\lambda\,p^{d(\lambda)},
\]
where
\[
d=\rho_G-\eta=(6,3,2,1).
\]
This is dominant, with values
\[
d(\omega_i)=(9,17,12,6).
\]

Since \(|\chi_\lambda(t_p)|\le\dim V_\lambda\), normal convergence in operator norm follows for
\[
\Re z>
\max\left\{\frac{10}{11},\frac{18}{21},
\frac{13}{15},\frac78\right\}=\frac{10}{11}.
\]
The same argument applies after each archimedean derivative of \(P_b\), since those derivatives commute with the finite Hecke operators. This also gives locally smooth continuation. \(\square\)

This is an unconditional improvement beyond the original abscissa.

### 2. The exact multiplier on the desired eigenspace

Let \(E_t\) be the joint spectral projection onto the prescribed finite spherical eigencharacters, with no assumption that its image is nonzero.

Equation (1) gives
\[
E_tP_z=M_t(z)E_tP_b,
\qquad
M_t(z)=\prod_p R(t_p,t_p;p^{-z}),
\tag{2}
\]
where
\[
R(t,y;X)=
\sum_{\lambda\ge0}\chi_\lambda(t)\chi_\lambda(y)X^{h(\lambda)}.
\]

The characters are real on the compact form because the longest Weyl element acts by inversion. Thus the diagonal local coefficients are squares.

**Theorem 2.** The scalar \(M_t(z)\) continues meromorphically to \(\Re z>0\). Every point of \(\Re z=0\) is a natural-boundary point for this meromorphic function.

#### 2.1. Meromorphic continuation in the open right half-plane

Work in the representation ring of \(\mathrm{SL}_2^2\). The formal local series on the diagonal is
\[
\mathcal R(X)=
\sum_{\lambda\ge0}
[V_\lambda|_j\otimes V_\lambda|_j]X^{h(\lambda)}.
\]

There is a unique recursive factorization
\[
\mathcal R(X)=
\prod_{n\ge1}\operatorname{Sym}_{X^n}(D_n),
\]
where each \(D_n\) is an integral virtual representation. Here \(\operatorname{Sym}_X(D)\) denotes the total symmetric-power series in the representation ring, extended multiplicatively to virtual representations.

Write
\[
D_n=\sum_{a,b}d_{n,a,b}\,
\operatorname{Sym}^a\boxtimes\operatorname{Sym}^b.
\]
For every \(L\ge1\), extracting the first \(L\) degrees gives
\[
M_t(z)=
\prod_{\substack{n\le L\\a,b}}
L(nz,\operatorname{Sym}^a f_1\times\operatorname{Sym}^b f_2)^{d_{n,a,b}}
\,B_L(z).
\tag{3}
\]

The residual Euler factors are holomorphic in \(|X|<1\), with expansion \(1+O_L(X^{L+1})\) uniformly on the compact source torus. Consequently \(B_L\) is holomorphic for \(\Re z>1/(L+1)\).

All the symmetric powers used here exist by [Newton–Thorne, Theorem A](https://arxiv.org/pdf/1912.11261#page=2). Their Rankin–Selberg functions have the needed meromorphic continuation and functional equations, as recorded in [Thorner, §3.2](https://arxiv.org/pdf/2002.10450#page=8). This includes the trivial representations in degree zero.

Varying \(L\) proves the claimed continuation to \(\Re z>0\).

#### 2.2. An exact interior zero of the local series

At the identity the local function is
\[
R(1,1;X)=\sum_\lambda(\dim V_\lambda)^2X^{h(\lambda)}.
\]

There is a real zero in
\[
\boxed{-0.480<X<-0.479.}
\tag{4}
\]

I checked this with exact integer Weyl-dimension arithmetic. Let \(Q\) be the polynomial obtained by truncating at height 265. The certified rational inequalities are
\[
\begin{aligned}
-0.027634&<Q(-0.480)<-0.027633,\\
 0.037975&<Q(-0.479)<0.037976,\\
66.961526&<Q'(-0.480)<66.961527,\\
14687.859890&<Q''(0.480)<14687.859891.
\end{aligned}
\]

The check can be reproduced by the following pseudocode, using rational arithmetic throughout.

```python
H = (11, 21, 15, 8)
fundamental_weights = [
    (1, 1, 0, 0),
    (2, 1, 1, 0),
    (3/2, 1/2, 1/2, 1/2),
    (1, 0, 0, 0),
]

# Positive coroots of the dual F4
C = [e[i] + s*e[j] for i in range(4)
                       for j in range(i+1, 4)
                       for s in (-1, 1)]
C += [2*e[i] for i in range(4)]
C += [(1, a, b, c) for a in (-1, 1)
                      for b in (-1, 1)
                      for c in (-1, 1)]

rho = sum(fundamental_weights)
Q = [0] * 266

for m in nonnegative_tuples_with_dot_product_at_most(H, 265):
    lam = sum(m[i]*fundamental_weights[i] for i in range(4))
    dim = product(dot(lam+rho, r)/dot(rho, r) for r in C)
    Q[dot(m, H)] += dim**2
```

For the tail, the Weyl dimension formula and arithmetic-geometric mean give
\[
\dim V_\lambda\le(1+h(\lambda)/12)^{24}.
\]
The number of tuples at height \(k\) is at most \((1+k/8)^3\). Thus, for derivatives of order \(j=0,1,2\), a majorant for the omitted terms on \(|X|\le0.48\) is
\[
\sum_{k\ge266}
(1+k/8)^3(1+k/12)^{48}k^j(0.48)^{k-j}.
\]
Its initial term is below \(7\cdot10^{-10}\) and the ratios are below \(0.59\). This proves (4), including simplicity of the zero.

By continuity, the endpoint sign change persists for \(R(t,t;X)\) with \(t\) sufficiently close to the identity. Joint Sato–Tate for the two non-CM, twist-inequivalent forms, given in [Thorner, Theorem 1.2](https://arxiv.org/pdf/2002.10450#page=3), supplies \(\gg X/\log X\) primes in \([X,2X]\) with such a local zero.

#### 2.3. Global noncancellation and natural boundary

For each such prime choose a real root \(r_p\) in (4). It gives candidate zeros
\[
z_{p,k}=
\frac{-\log|r_p|+(2k+1)\pi i}{\log p},
\qquad k\in\mathbf Z.
\tag{5}
\]

The ordinate grids for distinct primes are disjoint. Equality of two ordinates would give a rational ratio of the logarithms of distinct primes, contradicting unique factorization.

Fix any bounded open interval \(I\) on the imaginary axis. For \(p\) sufficiently large, the grid in (5) meets \(I\). We therefore have \(\gg X/\log X\) distinct candidate zeros with imaginary parts in \(I\) and real parts comparable to \(1/\log X\).

To bound possible cancellations in (3), take \(L=C\log X\) with a sufficiently large fixed \(C\). All candidate zeros lie in the residual convergence region.

Every source highest weight occurring in \(D_n\) satisfies \(a,b=O(n)\). This follows inductively from the linear bound for the restrictions of \(V_\lambda\), since tensor products add highest weights and the recursive factorization preserves the height bound. Thus there are only \(O(L^3)\) distinct extracted Rankin–Selberg functions.

Each has degree \(O(L^2)\), arithmetic conductor one, and archimedean gamma parameters real, nonnegative, and \(O(L)\), by the archimedean symmetric-power and tensor-product parameters. Their completed functions, after clearing the possible pole, are entire of order one and satisfy the self-dual functional equation.

For completeness, the required polynomial zero count follows from their Hadamard products. Symmetry around \(1/2\) gives
\[
\sum_\rho\frac{2-\Re\rho}{|2-\rho|^2}
\ll L^2\log(L+2)
\]
by the logarithmic derivative at \(2\), the Euler product bound there, and the digamma estimate for the gamma factors. Since the completed zeros lie in the critical strip, each zero with \(|\Im\rho|\ll_I L\) contributes \(\gg_I L^{-2}\). Hence each extracted function has \(O_I(L^4\log L)\) possible zeros in the relevant range.

The number of possible cancelling positions from all extracted factors is at most
\[
O_I(L^7\log L).
\]
Virtual multiplicities can increase pole orders but cannot increase the number of distinct pole locations.

The residual product retains every local zero in (5), since the finite local symmetric-power factors removed in forming \(B_L\) are nonzero for positive real part. Its normal convergence prevents any residual pole.

Thus the polynomial bound in \(\log X\) cannot cancel the \(\gg X/\log X\) distinct local zeros. Genuine zeros accumulate in every open interval of the imaginary axis. The function is nonzero in its initial real convergence region, so meromorphic continuation through any such interval is impossible. \(\square\)

### 3. Consequence for the actual automorphic target

**Corollary 3.** No meromorphic continuation of this height family in automorphic \(L^2\) can produce a nonzero Laurent coefficient in the prescribed Hecke eigenspace at zero.

Indeed, there are exactly two cases.

1. If \(E_tP_b=0\), equation (2) vanishes identically in the initial region. Any meromorphic continuation preserves that identity, so every Laurent coefficient has zero target projection.
2. If \(E_tP_b\ne0\), pairing (2) with \(E_tP_b\) produces the nonzero scalar multiple
   \[
   M_t(z)\|E_tP_b\|^2.
   \]
   Theorem 2 forbids meromorphic continuation through zero.

This argument requires no assertion that the desired \(F_4\) representation exists. It also applies after any fixed bounded projection commuting with the spherical Hecke algebra, including the cuspidal projection.

### 4. An earlier obstruction on the spherical Borel spectrum

There is a separate, explicit obstruction at **positive real part** for every nonzero spherical archimedean seed.

Use the spherical Borel Eisenstein spectral parameter \(\nu\in\mathfrak a^*\). On a compact regular Weyl-chamber patch the wave-packet transform is bounded into \(L^2(d\nu)\) by [Delorme, Theorem 6.1 and Lemma 6.2](https://arxiv.org/pdf/2006.12893#page=17).

Unfolding the basic series and applying (1) gives
\[
\mathcal BP_z(\nu)=A(\nu)\prod_pR(t_p,p^{i\nu};p^{-z}).
\tag{6}
\]
The scalar \(A\) is nonzero almost everywhere for every nonzero spherical compact Whittaker seed. The global generic coefficient is the normalized Jacquet product in [Goldfeld–Miller–Woodbury, Theorem 9.9 and equation (9.10)](https://arxiv.org/pdf/2007.13268#page=43). Injectivity of the archimedean spherical Whittaker transform follows from [Wallach, Theorem 14 and Corollary 15](https://arxiv.org/pdf/2303.11256#page=14). The holomorphic dependence of the Jacquet integral in [Wallach, Theorem 4](https://arxiv.org/pdf/2303.11256#page=6), together with compact support, gives a real-analytic transform on the regular real chamber. Injectivity makes it nonzero as a function, hence nonzero almost everywhere on that chamber.

The representation-ring extraction now includes target torus weights. A term
\[
(\operatorname{Sym}^a\boxtimes\operatorname{Sym}^b)\otimes e^\mu
\]
at height \(n\) supplies the shifted Rankin–Selberg factor with argument \(nz-i\langle\mu,\nu\rangle\). For each fixed real \(\nu\), this gives scalar meromorphic continuation to \(\Re z>0\).

On compact spectral patches it gives actual holomorphic \(L^2\)-continuation to \(\Re z>1/16\). The only extracted degrees through 15 are \(8,11,15\), corresponding respectively to \(26,52,273\). None has a source-trivial summand, so these factors are entire.

#### The height-24 calculation

Write \(U,V,W\) for the target representations of dimensions \(26,324,2652\), and \(u,v,w\) for their restrictions to the source. The exact height-24 virtual coefficient is
\[
D_{24}
=wW-uv\,UV+
\frac{u^3U^3-\psi^3(u)\psi^3(U)}3,
\]
where \(\psi^3\) denotes the third Adams operation.

The required source restriction, from [Shan, §4.7.10](https://arxiv.org/pdf/2407.05859#page=52), is
\[
u=A+B+C,\qquad
A=(8,0),\ B=(4,0),\ C=(5,1).
\]
The only invariant triple types are \(AAA,BBB,AAB,ABB,ACC,BCC\), with all repeated-factor transpositions symmetric by Clebsch–Gordan. This gives invariant tensor-cube multiplicities \(6,0,4\) for the trivial, sign and standard representations of \(S_3\), respectively.

I independently replayed the following decompositions by the signed Weyl character computation over all 1,152 Weyl elements:
\[
\begin{aligned}
\operatorname{Sym}^2U&=1+U+V,\\
\Lambda^2U&=52+273,\\
\operatorname{Sym}^3U&=1+U+273+V+W.
\end{aligned}
\]
Consequently
\[
[u^3]^1=14,\quad [\psi^3u]^1=2,\quad
[uv]^1=7,\quad [w]^1=3.
\]

At target weight \(2\omega_4=2e_1\), the 26-weight multiset consists of the short roots and two zero labels. The ordered triple sums giving \(2e_1\) consist of six permutations with zero labels of \((e_1,e_1,0)\) and 24 permutations of \((e_1,\eta,e_1-\eta)\) for the four unordered half-weight pairs. Thus
\[
[U^3]_{2\omega_4}=30,\quad
[UV]_{2\omega_4}=15,\quad
[W]_{2\omega_4}=5,\quad
[\psi^3U]_{2\omega_4}=0.
\]
It follows that
\[
\boxed{
[D_{24}]^1_{2\omega_4}
=3\cdot5-7\cdot15+\frac{14\cdot30}{3}
=50.
}
\]

The corresponding factor is
\[
\zeta(24z-2i\langle\omega_4,\nu\rangle)^{50}.
\]

#### Noncancellation

Put
\[
z_\nu=\frac1{24}+\frac{i\langle\omega_4,\nu\rangle}{12}.
\]
Among extracted degrees \(n\le24\), another factor can have constant argument along this graph only if \(\mu=n\omega_4/12\). Degree 12 is absent. At degree 24 all nontrivial source factors at argument 1 are finite and nonzero by the Rankin–Selberg pole criterion and [Thorner, Theorem 1.1](https://arxiv.org/pdf/2404.06482#page=2). The remaining exceptional sets have measure zero in \(\nu\).

The finite local residual factors cannot vanish identically on this graph either. Their original local series takes the form
\[
R(t_p,y;p^{-1/24}y^{-\omega_4/12}).
\]
Multiply by the Weyl denominator and pass to the 12-fold torus cover. A contribution to the coefficient of \(y^\rho\) requires
\[
s(\lambda+\rho)-h(\lambda)\omega_4/12=\rho
\]
for a Weyl element \(s\). Applying height after \(s^{-1}\) gives
\[
h(\lambda)+h(\rho)
\le h(\rho)+\frac{8}{12}h(\lambda).
\]
It forces \(\lambda=0\) and \(s=1\). The coefficient is one, proving non-identical vanishing.

Normal convergence of the residual product for \(\Re z>1/25\) now gives a genuine order-50 pole at \(z_\nu\) for almost every real \(\nu\).

On a sufficiently small regular spectral patch near an uncancelled point \(\nu_0\), the continued multiplier has the form
\[
B(z,\nu)(z-z_\nu)^{-50},\qquad
0<c\le|B(z,\nu)|\le C.
\]
In particular, on horizontal approach to \(z_0=z_{\nu_0}\),
\[
\boxed{
\|\mathcal BP_{z_0+\epsilon}\|_{L^2(\Omega)}^2
\asymp\epsilon^{-99}.
}
\]
This estimate concerns the continued spectral patch.

An \(L^2\)-valued meromorphic continuation would have scalar representatives meromorphic almost everywhere with poles confined to a fixed discrete set. This follows from Banach-valued Cauchy estimates on a countable cover by disks, after clearing the fixed poles. The moving family \(z_\nu\) contradicts that requirement.

Hence the spherical family cannot be continued meromorphically through any open segment of \(\Re z=1/24\) in automorphic \(L^2\). This does not assert that the entire automorphic family reaches that line from the right.

### 5. Finite Hecke operators and continuation

Every fixed finite spherical Hecke operator \(H\) is bounded on automorphic \(L^2\). Therefore
\[
\operatorname{Cont}(HP_z)=H\operatorname{Cont}(P_z)
\]
wherever the continuation exists. The same identity holds for Laurent coefficients.

There is no continuation to zero of the required kind to which one could apply this commutation statement.

In fact a nonzero finite spherical Hecke polynomial cannot remove the Borel obstruction. Its multiplier
\[
\nu\longmapsto \widehat H((p^{i\nu})_p)
\]
is a nonzero exponential polynomial. Distinct tuples of lattice weights give distinct frequencies by rational independence of the logarithms of distinct primes. Thus it is nonzero almost everywhere and the moving pole persists.

This applies in particular to the proposed eigenvalue-defect operator
\[
H_{\lambda,p}-\chi_\lambda(t_p).
\]

On the target eigenspace, any Hecke operator with nonzero target eigenvalue preserves the natural-boundary obstruction of Theorem 2. One with zero target eigenvalue annihilates the component one seeks.

**Final scope.** The height Mellin method genuinely continues the original Poincaré series beyond absolute convergence, but ordinary meromorphic continuation cannot deliver a nonzero prescribed generic \(F_4\) eigencomponent at zero. The target-component obstruction remains even if the spherical continuous spectrum is removed. These conclusions leave open regularizations involving different kernels or weaker topologies that do not commute with the relevant spectral projections. They establish neither existence nor nonexistence of the desired automorphic representation.

This is a mathematical proof; it is not a Lean formalization.
