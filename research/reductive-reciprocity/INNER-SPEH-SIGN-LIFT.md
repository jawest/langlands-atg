# Choosing a Steinberg sign to kill the first odd obstruction

Research draft, 2 January 2027. A proposed refinement of the seed in [Realizing monodromy after Jacquet–Langlands transfer](jl-monodromy/jl-monodromy.pdf), not a claim about every form of that level. Uses the notation and residual computations of [the odd-twist note](INNER-SPEH-ODD-OBSTRUCTIONS.md). The idea is to **choose a sign before lifting**, and then compare the first derivative of the resulting modular lift with a putative locally trivial class. In particular one should not assume that a theorem prescribing inertial types fixes the desired sign.

**Claim for review.** One can take the seed of Theorem 2 over $E=\mathbf Q_3(i)$, $i^2=-1$, with
$$
         H^2(G,W(m))=0\qquad(m\ge3\text{ odd},\ 3\mid m).
$$
In particular $m=3$ is removed entirely, not just its cup on a subspace. The [two-coordinate calculation](INNER-SPEH-TWO-COORDINATES.md) then needs no condition at distance three. We do **not** deduce the vanishing at five. Here $G=G_{\mathbf Q,S}$, $S=\{2,3,5,17,\infty\}$, $W=\mathrm{Ad}^0 R_0$, $\mathcal O=\mathbf Z_3[i]$ and $F=\mathbf F_9$.

## Residual coordinates

Use the dihedral plane of §2 of the paper. In $\bar W$ denote the quadratic character axes of radicands $3,-2,-6$ by $1,2,3$ in that order (these are labels, not exponents). Write $\omega$ for the mod-three cyclotomic character. Set
$$
       \lambda=\frac{\varepsilon/\widetilde\omega-1}{3}\bmod 3,
$$
where the tilde denotes the Teichmüller lift. Thus $\lambda$ is ramified at three, nonzero unramified at five, zero at seventeen since $17\equiv-1\bmod9$.

The six Kummer coordinates of $H^1(G,\bar W)$, extending scalars to $F$, are as follows. As in the odd-twist calculation, brackets mean the ratio with the quadratic conjugate.

| Axis | Field | First | Second |
|---|---|---|---|
| 1 | $\mathbf Q(i)$ | $[2+i]$ | $[4+i]$ |
| 2 | $\mathbf Q(\sqrt6)$ | $[5+2\sqrt6]$ | $[1+\sqrt6]$ |
| 3 | $\mathbf Q(\sqrt2)$ | $[1+\sqrt2]$ | $[5+2\sqrt2]$ |

Here are the extra local calculations we need.

* On axis 2 the kernel of restriction to seventeen is exactly the line of equal coordinates: in $\mathbf F_{17^2}$, with $s^2=6$, the sixth powers of the two ratios are $8+6s,8-6s$, inverse nontrivial cube roots of unity. The ratios have norm one, and cubeness in the norm-one group is equivalent to cubeness in the full group since $3\nmid16$. Restriction to the quadratic field detects classes by corestriction.
* This same line restricts at three to the line of $\lambda$, not the unramified line. Indeed the product of the ratios is $4+s\bmod9$. The completion contains $\mu_3$ since $-2$ is a square in $\mathbf Q_3$, and a primitive cube root $(-1+s/\sqrt{-2})/2$ reduces to $4+s$ for a choice of sign. Units congruent modulo nine differ by a cube (logarithm on $1+3\mathcal O_{\mathbf Q_3(s)}$). Adjoining a cube root of that root of unity gives the cyclotomic cubic step. The two middle coordinates are independent at three by the earlier calculation.
* On axis 3 the kernel of restriction to five is the second coordinate line: with $t^2=2$, the squares of the two ratios modulo five are $2+2t,1$. Again the norm-one test applies. At three both coordinates individually have nonzero image: the eighth powers are $1+6t,1+3t\bmod9$. On axis 1 both coordinates also have nonzero image at three (eighth powers $1+3i$ in both cases).

At three take the residual upper line to be the character $\psi\omega$ of the ordinary subobject, with quotient $1$. At $q=5,17$ order the residual Frobenius eigenlines so the first will be the subobject of a special representation. There are two choices at each prime; fix either at five. Let $H_v=\mathrm{diag}(1,-1)$ in these bases. The diagonal axes are respectively $2,3,2$ at $3,5,17$. The remaining two axes at each place have the same nontrivial local character, and either off-diagonal matrix line has both coordinates nonzero because the three global axes consist of invertible matrices away from zero.

### The sign choice

Impose the following linear conditions on residual classes:

1. At three, upper triangular with unramified diagonal.
2. At five and seventeen, upper nilpotent on tame inertia and zero diagonal class.

For condition 2 the diagonal is unramified, and the other two local coordinates are detected on inertia since Frobenius acts by $-1$. The diagonal test at seventeen forces axis 2 to be cyclotomic at three, hence zero by condition 1. The tame condition at five now kills the first coordinate of axis 1. Its diagonal condition kills the first coordinate of axis 3. Only the two ratios supported at seventeen (the second coordinates of axes 1 and 3) remain.

Restriction of their span at three is an isomorphism onto the two off-diagonal directions: each axis has nonzero image in its own one-dimensional local $H^1$ (the local character is $\psi\omega$, neither $1$ nor $\omega$). Hence the upper condition singles out a line there. Restriction of the same span to tame inertia at seventeen is also an isomorphism onto the two off-diagonal directions by valuations. **Choose the ordering at seventeen for which the upper line is different from the transported line.** At least one works, since the two choices give distinct lines. This proves that the space satisfying conditions 1 and 2 is zero. All these tests are over $F$.

## Construction with that sign

We include the lifting argument since dropping the ordering at seventeen would lose the preceding calculation. Fix determinant $\psi\varepsilon$ throughout.

At two keep the fixed lift in §2 of the paper. At five and seventeen impose a triangular special shape with arithmetic Frobenius $\vartheta_q\mathrm{diag}(q,1)$, where $\vartheta_q^2=\psi(q)$ and the second eigenvalue lifts the chosen quotient. Allow a free upper tame coefficient, zero modulo three. This shape lifts from one power of three to the next simply by lifting that coefficient. At three impose an ordinary upper triangular lift with unramified quotient $\chi\equiv1$, and subcharacter $\psi\varepsilon\chi^{-1}$. The quotient lifts freely; after choosing it, the extension cocycle lifts because $H^2(\mathbf Q_3,F(\psi\omega))=0$ by local duality. These local prescriptions are up to conjugation reducing to the identity, and a change of basis at any finite level can itself be lifted.

Here is the tangent count explicitly. At two all residual adjoint cohomology vanishes by wild irreducibility (wild inertia is pro-two). At three the full local $H^1$ has dimension four and the allowed variations have dimension two: the unramified diagonal and the upper extension. At each special prime the full dimension is three and the allowed variations have dimension one, the chosen tame line. These counts follow either in coordinates or from local duality and Euler characteristic. Thus restriction to the sum of the local quotients is a map between six-dimensional spaces, injective by the sign choice, hence bijective.

At each stage the global fixed-determinant lifting obstruction lies in $H^2(G,\bar W)$: lift matrices continuously with the chosen determinant and take the multiplicativity defect in the square-zero trace-free kernel. Its localizations vanish by the local lifts. Localization on this $H^2$ is injective by Poitou–Tate, because the dual residual $H^1(G,\bar W(1))$ injects at three by §3 of the paper. The real term is modified, as throughout. Thus a global lift exists before imposing the shapes. Differences of lifts modulo infinitesimal conjugation are $H^1$ classes. Adjust by the bijection above to attain the local shapes: the allowed directions are realized by varying the local lifts, not just tangent upper bounds. This works at each step since the differences at that step see only the residual action. Taking the inverse limit gives $R_0$ over $\mathcal O$; one can take compatible local bases by compactness.

At three the lift is crystalline: the character ratio $\psi\varepsilon\chi^{-2}$ has weight one, and its dual twist is nontrivial unramified by reduction. Local dimension and Bloch–Kato give $H^1=H^1_f$. Residual modularity and absolute irreducibility on $G_{\mathbf Q(\zeta_3)}$ are as in §2. Apply [Tung, Theorem 4.7](https://arxiv.org/pdf/1803.07451#page=15) and the twist argument of that section. At both special primes the tame coefficient is necessarily nonzero: otherwise the representation is unramified with Frobenius eigenvalue ratio $q$, impossible by purity at a good prime of a weight-two newform. Local compatibility therefore gives the same level and types. This construction chooses the seed, not an arbitrary embedding of a previously selected newform.

## Comparing two first derivatives

Let $P$ now be the subspace of residual global classes satisfying the upper conditions as before, with diagonal at seventeen zero, diagonal at three a multiple of $\lambda H_3/2$, and arbitrary unramified diagonal at five. Use coordinates $d_3,d_5$ for the coefficients of $\lambda H_v/2$ at three and five. The map $P\to F^2$ on these coordinates is injective by the sign choice.

In fact it is onto. Compare $R_0$ modulo nine with the finite dihedral matrices lifted integrally and twisted by $(\varepsilon/\widetilde\omega)^{1/2}$ to match determinants. Dividing their left multiplicative difference from the identity by three gives a class $\beta$. Locally the reference matrices can be put in the indicated diagonal bases since the local finite images have order prime to three and the residual characters are distinct. At the special primes the ratio of diagonal characters of the lift relative to the reference varies by $\varepsilon/\widetilde\omega$, giving diagonal $\lambda H_q/2$. At three the same holds up to an unramified diagonal class from $\chi$. But the zero diagonal at seventeen forces the axis 2 class to be purely cyclotomic at three. Thus $\beta\in P$ and $(d_3,d_5)=(1,1)$. Surjectivity follows directly from the tangent bijection: prescribe the upper-quotient conditions together with any ramified diagonal at three and diagonal at five, keeping the diagonal at seventeen zero. The axis 2 calculation again excludes any extra unramified diagonal at three.

Write $f_v$ for the upper cohomology coordinate at $v=3,5$ in any fixed generators. On $P$ we have
$$
               f_5=h d_3,\qquad f_3=p d_3+r d_5,
                 \qquad h,p\ne0 .
$$
Indeed $f_5$ is read off from the axis 2 valuation at five, nonzero on the cyclotomic line since the second coordinate has nonzero valuation there and the upper nilpotent has both axis components nonzero. To see $p\ne0$, suppose $d_5=f_3=0$. The first coordinate of axis 3 vanishes by the test at five; the second then vanishes by the test at three. The tame condition at seventeen kills the second coordinate of axis 1, and the test at three kills its first. Now the tame condition at five forces $d_3=0$.

Suppose $m\ge3$ is odd and divisible by three. Put $n=1-m$, so $n\equiv1\bmod3$. A nonzero $H^2(G,W(m))$ gives a nonzero primitive reduction $\alpha$ of a locally rationally trivial integral class in $T(n)$, by the first part of the odd-twist note. Here $T$ is the trace-zero lattice of the lift.

At $v=3,5$ the local torsion in $H^1(T(n))$ is isomorphic to $\mathcal O/3$ as an $\mathcal O$-module. Indeed its elements come from invariants in $W(n)/T(n)$, with residual invariant axis $H_v$. There is no lift of that invariant modulo nine: the diagonal of its defect divided by three has class $n\lambda H_v\ne0$. Conjugation of a diagonal matrix by an infinitesimal change has zero diagonal defect. The full connecting class at the residual level is
$$
                n\lambda H_v+[\beta_v,H_v],
$$
whose upper coordinate is $-2f_v(\beta)$ since $[E_{12},H_v]=-2E_{12}$. Consequently
$$
             f_v(\alpha)=-d_v(\alpha) f_v(\beta)/n
                    \qquad(v=3,5)
$$
once the diagonal coordinates are read as above. At seventeen only the upper tame condition is needed: the diagonal at three just found forces zero diagonal at seventeen by the axis 2 calculation. Thus $\alpha\in P$.

At five this gives $d_5=-n d_3$, so $d_3\ne0$ by injectivity. At three it gives
$$
                 p-nr=-(p+r)/n.
$$
At $n=1$ in $F$ this says $2p=0$, a contradiction. This proves the claim.

**Boundary.** At $n=-1$ in $F$ the equation is an identity. At $n=0$ the argument dividing by $n$ does not apply. These are genuine limitations of this first-order test. For example the next question at $m=5$ is not settled by this note.
