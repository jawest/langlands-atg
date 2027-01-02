# Three kernel fields on a projective line

**Conditional rank calculation for review.** Use the [projective family](INNER-SPEH-SAME-FIELD.md), with $m=3$, $E=\mathbf Q_3(i)$ and $C_3=E^3$. In addition to the list argument we use the signed tangent calculation of [§9 of the paper](jl-monodromy/jl-monodromy.pdf), wild normalization and Kummer independence from §7, and injectivity of the [first two relative cup maps](INNER-SPEH-RELATIVE-RANK.md). The result does not require the higher periodic tests.

For $T=U_3\oplus U_3(1)$ put $N_T=\ker T$, and write $K_T$ for its fixed field. Write $z,w$ for the common trace-free coordinates $Z_1,Z_2$ in the [entry formula](INNER-SPEH-SAME-FIELD.md#what-survives-on-the-kernel). A nonzero sum-zero triple gives one point of the projective line of nonsplit extensions of $U_3$ by $U_3(1)$.

| Projective triple | Coordinates retained | Conditional rank over $K_T$ |
|---|---|---:|
| $[1:-2:1]$ | $c,z,u$ | 5 |
| $[1:0:-1]$ | $c,z,w$ | 7 |
| Every other point | $c,z,w,u$ | 8 |

Rank here is the $\mathbf Z_3$-rank of the compact additive Galois group. The proof must work over $\mathbf Q_3$, not merely after taking $E$-linear spans. It has two steps: establish a rational upper bound by a symmetry of the signed data, and obtain the matching lower bound by acting on a single nonzero Kummer direction. The [equality of the generic fields and the intersection argument](INNER-SPEH-SAME-FIELD.md) do not require either step.

## 1. Seed descent follows from the signed tangent computation

Exact $\mathbf Q_3$-ranks require an upper bound on the coefficient spaces. Here is a direct descent argument.

Let $\sigma$ be the nontrivial automorphism of $E/\mathbf Q_3$, let $\eta$ be the quadratic character of $\mathbf Q(\sqrt{-2})$, and write
$$
 r=\begin{pmatrix}0&-1\\1&0\end{pmatrix},
 \quad s=\begin{pmatrix}1&0\\0&-1\end{pmatrix},
 \quad H=rs.
$$
Normalize the seed $R$ on wild inertia at two to the integral dihedral representation of §2. Define
$$
                 R^\dagger=\eta H R^\sigma H^{-1}.
$$
Then $R^\dagger$ has the same residual representation, determinant and wild normalization as $R$.

Indeed $H$ anticommutes with both $r$ and $s$, and $\eta$ has value $-1$ on both. At two this works on the whole prescribed local representation, since its remaining scalar twist is rational.

At three $\eta$ is trivial. At seventeen it is trivial as well. At five it is the nontrivial unramified quadratic character, exactly compensating for $\sigma(i)=-i$ in the prescribed special quotient. The ordinary and both ordered special conditions are therefore preserved.

The zero tangent kernel in `jl-monodromy.tex`, lines 1590–1619, proves uniqueness in this normalization. For completeness, suppose the two lifts agree modulo $3^a$. Their next difference is a trace-free residual cocycle. At each special prime diagonalize a fixed Frobenius in both lifts using congruent ordered eigenbases, possible because the eigenvalues are distinct modulo three. The difference has zero diagonal and upper tame direction. At three choose an element separating the two residual characters. Its ordered eigenlines lift across each congruence by the unit eigenvalue difference, so the ordinary subline is unambiguous. Equivalently, any first difference of such sublines would give a residual intertwiner between distinct characters. The ordinary difference is upper with unramified diagonal. These basis adjustments only change the residual difference by local coboundaries.

The tangent calculation makes the global difference a coboundary. Its zero-cochain centralizes wild inertia at two, since the two lifts coincide there. This centralizer consists of scalars, so the difference is zero. Induction gives
$$
                         R^\dagger=R.
 \tag{1}
$$

In particular the involution
$$
                  \tau(A)=HA^\sigma H^{-1}
$$
commutes with the adjoint action. Its fixed trace-free space
$$
          \mathfrak s=\mathfrak{sl}_2(E)^\tau
                 =\mathbf Q_3 H\oplus\mathbf Q_3 ir
                                      \oplus\mathbf Q_3 is
$$
has dimension three over $\mathbf Q_3$. The scalar fixed space is $\mathbf Q_3I$.

## 2. Descent through degree two

Write the parity variable as $x$, so that the underlying polynomial ring is $E[x]/x^3$.

Normalize the determinant-one parity correction to be trivial on wild inertia at two. This is possible by the local construction. In this normalization there is no residual ambiguity from global polynomial gauges. A gauge preserving the normalization centralizes the dihedral plane coefficientwise, hence is scalar. Its determinant is one and its constant term is the identity, so it is the identity.

Apply $\tau$ to the first two parity corrections. Equation (1) ensures that the transformed corrections satisfy the same deformation equations. The free first local classes are preserved. To see this directly, use a Frobenius eigenbasis with upper tame logarithm $N_0$. The linear coefficient $L$ in the free model is the unique map in the opposite off-diagonal line satisfying $N_0L+LN_0=I$. The involution commutes with the adjoint action, preserves both lines (the Frobenius ratios $q,q^{-1}$ are rational and distinct), and fixes $N_0$ since the quadratic twist is unramified there. It therefore fixes $L$. The free logarithm $N_0+xL$ with unmodified Frobenius is preserved. At degree two the special rational cohomology groups vanish.

Fullness of $C_2$ fixes the first correction uniquely up to a global gauge by the injectivity of
$$
 B_1\longrightarrow H^2(G,G_3;W(3)),\qquad
                       y\longmapsto[y\smile c].
$$
With that correction fixed, fullness of $C_3$ fixes the second in exactly the same way using $B_2\to H^2(G,G_3;W(5))$. The difference of two second corrections enters the obstruction with the endpoint factor $s_0-s_2$, which is nonzero on some lists.

These are precisely the first two instances of `INNER-SPEH-RELATIVE-RANK.md`, lines 9–23. No later instance is required.

The normalized parity correction consequently descends under $\tau$. Choose the Kummer generator with rational coefficients as in [the mixed calculation](INNER-SPEH-THREE-BOUND.md). Uniqueness of cocycles zero at three then gives
$$
             c,u\in\mathbf Q_3,\qquad z,w\in\mathfrak s
 \tag{2}
$$
as cochain values.

This yields the upper bound eight for the actual rational rank.

**The descent issue is substantive.** An $E$-span of dimension eight alone would not give that upper bound. Even keeping $c$ rational, without further information the other three coordinates could occupy up to fourteen rational dimensions. The signed tangent calculation and the two relative cup injections provide a way to close that gap.

## 3. The rational Lie algebra gives all eight directions

Let
$$
 \mathcal V=\mathrm{span}_{\mathbf Q_3}
       \{(c(g),z(g),w(g),u(g)):g\in N_T\}.
$$
Work in total degrees at most two: the monomial $X^{h-j}Y^j$ acts on the $j$-th entry of a window of length $h+1$. Though the rank question concerns the sum-zero line family, take the simultaneous coordinates from **all** positive lists in $C_3$ before imposing the local sum criterion. This makes the coefficient identification injective. Via the [simultaneous entry formula](INNER-SPEH-SAME-FIELD.md#what-survives-on-the-kernel), regard it as a subspace of
$$
 \mathbf Q_3 I
 \oplus(X-Y)\mathfrak s
 \oplus(X^2-Y^2)\mathfrak s
 \oplus(X-Y)^2\mathbf Q_3I .
 \tag{3}
$$

There is a nonzero constant reading in $\mathcal V$. This is the only initial independence input. The dihedral averaging argument of `jl-monodromy.tex`, lines 981–1012, gives
$$
                    (\kappa_5,\kappa_{17})(N_T)=\mathbf Z_3^2.
$$
In particular $c(N_T)\ne0$. Choose $v\in\mathcal V$ with constant coefficient $I$, allowing rational rescaling.

The simultaneous cocycle restriction is equivariant under conjugation by $G$. On a special inertia logarithm $A(x)$, the resulting infinitesimal operation is
$$
               \mathscr D_A M=A(X)M-MA(Y).
 \tag{4}
$$
There is no cyclotomic differentiation term, since special inertia and every conjugate of it have cyclotomic value one. The same holds for their Lie brackets.

Indeed the off-diagonal cocycle obeys $H_s(gvg^{-1})=g\cdot H_s(v)$ for $v\in N_T$. For special inertia the action on the positive matrices is left multiplication by $\exp(A(X))$ and right multiplication by $\exp(-A(Y))$. The same holds for conjugates, whose logarithms are still defined over the rational form by descent. These are operations on the actual rational span. For instance differentiate the integer powers of a special inertia element, whose action here is a finite polynomial in the exponent. Its derivative belongs to the rational span of finitely many evaluations by interpolation. We also have
$$
                [\mathscr D_A,\mathscr D_B]
                         =\mathscr D_{[A,B]}.
 \tag{5}
$$

Let $\mathfrak l\subset\mathfrak s[x]/x^3$ be the rational Lie algebra generated by the special logarithms and their conjugates.

### The key identity

For a trace-free two-by-two matrix $A$ with $A^2=xI$, direct multiplication gives
$$
 [A,[A,[A,B]]]=4x[A,B].
 \tag{6}
$$
Indeed the expansion is $A^3B-3A^2BA+3ABA^2-BA^3$, and substituting $A^2=xI$ gives the result in the truncated polynomial ring. In a rescaled local model with $A^2=\lambda x I$, the right side is $4\lambda x[A,B]$, and any nonzero rational $\lambda$ works.

Select a special inertia logarithm $A$ and a conjugate $B$ such that $A_0,B_0$ have different kernel lines. Such a conjugate exists by absolute irreducibility of the seed. Two nonzero nilpotents with different kernel lines generate $\mathfrak{sl}_2$ after scalar extension. Since they belong to $\mathfrak s$, their rational Lie algebra is already $\mathfrak s$. Accordingly
$$
                  \mathrm{gr}_0\mathfrak l=\mathfrak s.
$$

By (6), $\mathfrak l$ contains $x[A,B]$. Its leading coefficient $[A_0,B_0]$ is nonzero. Bracketing with degree-zero lifts shows that $\mathrm{gr}_1\mathfrak l$ contains a nonzero adjoint-stable subspace of $\mathfrak s$. Since this rational Lie algebra is simple,
$$
                  \mathrm{gr}_1\mathfrak l=\mathfrak s.
$$
Brackets of these degree-one elements then give
$$
                  \mathrm{gr}_2\mathfrak l=\mathfrak s.
$$
In particular $\mathfrak l$ contains every $x^2D$ with $D\in\mathfrak s$, and contains a lift $xD+x^2D'$ of every degree-one coefficient.

This argument avoids any assertion about a general Galois image or a Lie algebra containing the full ambient restriction of scalars.

### Separate scalar and trace-free outputs

Apply (4) to the chosen $v$ of constant coefficient $I$.

For every $D\in\mathfrak s$, the pure degree-two operator gives exactly
$$
                \mathscr D_{x^2D}v=(X^2-Y^2)D.
 \tag{7}
$$
This provides all three pure $w$-directions.

Choose a degree-one lift $A=xD+x^2D'$ with $D^2\ne0$. Two applications yield exactly
$$
 \begin{aligned}
 \mathscr D_A^2v
  &=X^2D^2-2XYD^2+Y^2D^2\\
  &=(X-Y)^2D^2.
 \end{aligned}
 \tag{8}
$$
Every higher contribution disappears under truncation. Since $D$ is trace-free, $D^2$ is scalar. One can take $D=H$, whose square is $I$. Thus this gives the pure scalar $u$-direction over $\mathbf Q_3$, independently of (7).

One application of each degree-one lift has leading term
$$
                       (X-Y)D.
$$
Its degree-two errors can now be removed using (7)–(8). This gives the three pure $z$-directions. Finally subtract the positive-degree entries from $v$ to obtain the constant direction.

We have proved equality in (3), over $\mathbf Q_3$, with independent summands of dimensions
$$
                           1+3+3+1=8.
 \tag{9}
$$

In particular the two degree-two outputs do separate. A single application of a quadratic logarithm produces the trace-free direction, whereas a repeated linear logarithm produces the scalar direction. Both use only the Lie algebra generated by conjugates of special inertia with zero cyclotomic derivative.

## 4. From rational spans to fields

The image of $N_T$ under the simultaneous homomorphism is compact and additive, hence a closed $\mathbf Z_3$-submodule of the rational space in (3). By (9) it is a full lattice there.

Projecting to the coordinate sets in the entry formula gives ranks
$$
 \begin{aligned}
 \mathrm{rank}(c,z,u)&=1+3+1=5,\\
 \mathrm{rank}(c,z,w)&=1+3+3=7,\\
 \mathrm{rank}(c,z,w,u)&=8.
 \end{aligned}
$$
These projected compact groups are free over $\mathbf Z_3$. Each is the quotient of $N_T$ by the corresponding kernel, hence the Galois group over $K_T$ of the indicated field.

The common quotient on $(c,z)$ has rank four. The full lattice contains nonzero multiples of every pure direction, so each exceptional kernel contains elements detected by the other exceptional list. Both inclusions into the generic field are strict and of infinite degree.


Let $K_j$ denote the field of rank $j$ over $K_T$, including $K_4$ cut out on $N_T$ by $(c,z)$. By the [integral averaging argument](INNER-SPEH-SAME-FIELD.md#the-intersection-is-exact-even-before-computing-ranks),
$$
                  K_5K_7=K_8,\qquad K_5\cap K_7=K_4.
$$
In particular the Galois group of $K_8/K_T$ is the fibre product of the two exceptional groups over the common rank-four quotient: projections are injective jointly, and two lifts agreeing on $K_4$ differ by a sum of elements in the two exceptional kernels. This gives surjectivity, and compactness gives the topological isomorphism. Each individual field over $K_T$ is everywhere locally split.

After finite base change the ranks persist, since the restricted simultaneous image has finite index. We make the exact intersection assertion above over the original $K_T$ only: for an arbitrary finite base change one must check the required dihedral stability anew. The computation of the ranks is a paper argument, not a Lean result.
