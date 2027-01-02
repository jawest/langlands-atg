# A maximal everywhere-split extension from the parity construction

**Research draft, 2 January 2027.** A strengthening of the field assertion in [Realizing monodromy after Jacquet–Langlands transfer, §10](jl-monodromy/jl-monodromy.pdf#page=17). The argument is elementary once the local types and a central symmetry are specified. It does not require the signed deformation of §9. There is no priority claim.

The split extension in that example is not an arbitrary choice among many: it is the **entire unramified abelian pro-three extension with cyclotomic conjugation**. Its first layer is obtained simply by taking a cube root of 17. The qualification about the action is essential: we are not computing an unrestricted class group.

## A general calculation

Let $p$ be odd, $K/\mathbf Q$ Galois, containing $\mu_{p^\infty}$. Write $G=G_{\mathbf Q}$, $H=G_K$, $\Gamma=G/H$, and $\chi$ for the $p$-adic cyclotomic character. Fix decomposition and inertia groups $D_v,I_v$ in $G$. Suppose:

1. There is $z\in D_p$ with image central in $\Gamma$ and $\chi(z)\not\equiv1\bmod p$.
2. For a finite nonempty set $S$ of rational primes different from $p$, each $q\in S$ has all its $p$-power roots in the local algebraic extension fixed by $D_q\cap H$ inside $\overline{\mathbf Q}_q$.
3. For every other finite $q\ne p$ the image of $I_q$ in $\Gamma$ is finite of order prime to $p$.

Consider the compositum $L$ of abelian pro-$p$ extensions of $K$ which are Galois over $\mathbf Q$, unramified at every finite place of $K$, and on whose Galois groups over $K$ conjugation by $g\in G$ acts as the scalar $\chi(g)$. For an infinite base we use the images of $I_v\cap H$ for inertia, and $D_v\cap H$ for decomposition. Set
$$
     \lambda_q=\log_p(q)/p,\qquad
     e=\min_{q\in S} v_p(\lambda_q).
$$
Use the logarithm zero on roots of unity. The entries are nonzero since a positive prime is not a root of unity.

**Claim.** Every finite place splits completely in $L/K$, and as a module with the specified action,
$$
 \mathrm{Gal}(L/K)\simeq
 \left(\mathbf Z_p^{S}/\mathbf Z_p(\lambda_q)_{q\in S}\right)(1)
 \simeq \big(\mathbf Z_p^{|S|-1}\oplus\mathbf Z/p^e\big)(1).
$$
The summand for $e=0$ is zero. The vector in the first quotient need not be primitive; replacing the line by its saturation would lose finite layers.

### Why every character comes from a rational number

Take $A=\mu_{p^r}$, written additively. Then restriction gives
$$
       H^1(G,A)\ \xrightarrow{\sim}\
       \mathrm{Hom}_{\Gamma,\mathrm{cts}}(H,A).
$$
Here equivariance means $f(ghg^{-1})=\chi(g)f(h)$. For an explicit inverse put
$$
                      c(g)=\frac{f([z,g])}{\chi(z)-1},
               \qquad [z,g]=zgz^{-1}g^{-1}.
$$
The commutators lie in $H$, the denominator is a unit, and the commutator product rule gives the cocycle identity. On $H$ the formula recovers $f$. For injectivity, an inflated cocycle on $\Gamma$ is a coboundary by comparing its values on $zg$ and $gz$. The identical proof works on $D_p$ with $H\cap D_p$. This is the central-element argument in a form which also handles finite coefficients.

Kummer theory identifies the left side with $\mathbf Q^\times/\mathbf Q^{\times p^r}$; see [Stacks Project, §59.28](https://stacks.math.columbia.edu/tag/03PK). We now test such a class for unramified restriction to $H$.

### At the coefficient prime

If its restriction $f$ kills $I_p\cap H$, it kills $D_p\cap H$: for $h$ in this latter group, $[z,h]\in I_p\cap H$ since $D_p/I_p$ is abelian, but $f([z,h])=(\chi(z)-1)f(h)$. By the local injection just proved, the original class is already **zero over $\mathbf Q_p$**. This is stronger than requiring valuation zero. Conversely local triviality certainly suffices.

### Away from the coefficient prime

At $q\notin S\cup\{p\}$ a nonzero valuation modulo $p^r$ gives nonzero tame Kummer inertia, which cannot factor through an inertia image of order prime to $p$. Here inertia acts trivially on $A$. At $q\in S$ the uniformizer part already vanishes on $D_q\cap H$ by hypothesis.

At **every** $q\ne p$ the unit part vanishes on $D_q\cap H$. In fact compatible $p$-power roots of local units lie in the unramified tower, by Hensel lifting. Their integral Kummer cocycle on the procyclic unramified quotient is a rational coboundary since Frobenius acts by $q\ne1$ on $\mathbf Q_p(1)$. It is therefore zero on the kernel of $\chi$, also integrally and after reduction. This last argument matters at primes $q\equiv1\bmod p$, where unit classes over $\mathbf Q_q$ itself need not vanish.

### Counting and recovering the extension

Since $p$ is odd the sign in a rational number contributes nothing. Exactly the classes
$$
       \prod_{q\in S} q^{a_q},\qquad
       \sum_{q\in S}\lambda_q a_q=0\bmod p^r,
       \qquad a_q\in\mathbf Z/p^r
$$
survive: the second condition is precisely the remaining unit test at $p$ by $\log_p:1+p\mathbf Z_p\simeq p\mathbf Z_p$. In particular every admissible character kills all decomposition groups.

To see the quotient directly, take the simultaneous Kummer map $H\to\mathbf Z_p(1)^S$. It is onto: otherwise its closed image would be killed by a nonzero linear functional modulo $p$ (apply Nakayama to the cokernel), contrary to the global restriction injection and the independent prime valuations. Every admissible finite character factors through this map, and its coefficient vector kills the displayed logarithm vector. Conversely every such finite character cuts out an allowed extension because it is equivariant. Finite characters separate points of a profinite abelian pro-$p$ group; on a quotient with cyclotomic action all homomorphisms to $A$ are automatically equivariant. This proves the quotient description. The last isomorphism follows by choosing a coordinate of minimum valuation.

## The Jacquet–Langlands tower

Here $p=3$, $S=\{5,17\}$. Take the field $K=K_T$ cut out by the parity action $T$ before the final odd-to-even shear. This works in every even length $k\ge4$. It works also with the smaller field cut out by $R_0\oplus R_0(1)$, or with the union for a compatible parity tower.

* The first two graded pieces see $R_0$ and $R_0(1)$, hence the cyclotomic character. At three choose $z_0$ with $\chi(z_0)=-1$ and $\psi(z_0)=-1$, possible by total ramification of the cyclotomic tower and the unramified quadratic character there. Then $\bar R_0(z_0)=I$. On polynomials the action of $z_0$ is an even matrix polynomial times the involution $D_{-1}:x\mapsto-x$. The two commute. The first factor has powers $3^j$ tending to the identity: scale $x$ at the given finite length to put all positive coefficients in the maximal ideal, leaving a principal congruence matrix. Thus any cluster point of $z_0^{3^j}$ in $D_3$ acts by $D_{-1}$, central in the entire image. For the union, the same limit works at every finite length.
* At 5 and 17 the special seed contains a nonzero extension of the trivial character by the cyclotomic character up to a common unramified twist. On the local kernel of $T$ the quotient character and the seed are trivial. The resulting extension cocycle vanishes there, and rational local Kummer theory is one-dimensional, generated by the uniformizer. The uniformizer cocycle therefore vanishes on this kernel also integrally. Since the kernel fixes all roots of unity of three-power order, this gives the second hypothesis.
* At two the parity correction is locally conjugate to the trivial one, and the inertial image of the seed is dihedral of order eight. For the union, the inertia kernels are identical because the seed is itself a graded piece. Elsewhere outside $S\cup\{3\}$ there is no ramification.

Write $L_5=\log_3 5$, $L_{17}=\log_3 17$. Their valuations are one and two. The quotient is consequently a single copy of $\mathbf Z_3(1)$, realized by
$$
              (\kappa_5,\kappa_{17})\longmapsto
                  \kappa_{17}-(L_{17}/L_5)\kappa_5 .
$$
This has precisely the kernel of the globally nonsplit, everywhere locally split extension in §10: its scalar class is a nonzero multiple of this one, and the odd-to-even operator is nonzero. The unique degree-three subextension is $K(\sqrt[3]{17})$. More generally the degree-$3^r$ layer is obtained by adjoining a $3^r$-th root of $17\cdot 5^{-b_r}$, where $b_r\equiv L_{17}/L_5\bmod3^r$ is any integral representative.

For example the **first five layers** all come from the single radicand $17/5^{12}$. To check this without logarithm software solve $5^{2b_r}\equiv17^2\bmod3^{r+1}$; squaring kills the signs, and $5^2$ generates the principal unit group at each level. The least nonnegative solutions for $r=1,\ldots,6$ are $0,3,12,12,12,255$. Thus the same radicand does not give the sixth layer of this everywhere-split tower.

Thus the same radical tower, after base change from the smallest field above, works at every even length. Neither a uniqueness assertion for arbitrary extensions without the specified action nor a uniqueness assertion for all representation-theoretic extensions follows from this calculation.
