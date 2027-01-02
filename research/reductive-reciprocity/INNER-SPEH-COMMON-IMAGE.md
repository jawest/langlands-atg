# One matrix group, many local identifications

**Supplement to [One kernel at every precision](jl-integral-companions/jl-integral-companions.pdf).** Use Theorem 1 there. Keep the split diagonal representation $T=T_0\oplus T_1$ and a primitive matrix $A$ from the second block to the first. Write $u(z)=1+zA$, $\Gamma=T(G)$ and $N=\ker T$. Thus $A^2=0$ and conjugation by $T(g)$ scales $A$ by $\varepsilon(g)$. The two integral Kummer coordinates $x,y$ of 5 and 17 map $N$ onto $\mathbf Z_3^2$. All conjugacies here are linear over the indicated coefficient ring.

## What is identical?

For $t$ reducing outside $\mathbf F_3$ put $L_t=\mathbf Z_3+\mathbf Z_3t$. Then the image of $V_t(g)=u(x(g)+t y(g))T(g)$ is **literally**
$$
 H_t=u(L_t)\rtimes\Gamma,\qquad
 (z,\gamma)(w,\delta)=(z+\chi(\gamma)w,\gamma\delta).
$$
Here $\chi(T(g))=\varepsilon(g)$. Indeed $V_t(N)=u(L_t)$, so one can remove the shear from each $V_t(g)$ inside the image. The diagonal blocks determine the second factor, and a unit entry of $A$ determines the first. The same proof works at every precision: modulo $\varpi^r$ the character is determined modulo $3^{\lceil r/e\rceil}$ by the action on $A$. The reduced lattice is free of rank two over $\mathbf Z/3^{\lceil r/e\rceil}$ by the valuation identity in the companion.

In particular, **when $E=\mathbf Q_3(i)$, $i^2=-1$, every allowed parameter gives exactly the same matrix group**. This is because $(1,t)$ is an integral basis of $\mathcal O=\mathbf Z_3[i]$. For general $E$ one must fix $L_t$ for literal equality; equality of kernels alone does not imply this.

For the remainder work in the unramified quadratic case. Use $D=\mathbf Z_3$, $R=\mathcal O$, or $D=\mathbf Z/3^r$, $R=\mathcal O/3^r$, and reduce $\Gamma,T,u$ accordingly. Write $H=u(R)\rtimes\Gamma$.

## An elementary control in dimension two

To separate the transfer input from the group theory take $T=\mathrm{diag}(\varepsilon,1)$ and $A=E_{12}$ over $\mathbf Z_3[i]$. Inertia at 5 and 17 lies in $\ker T$. At either place adjoining a $3^r$-th root of the uniformizer has degree $3^r$ over the maximal unramified field, by the valuation criterion. The roots of unity of this order are already there, as are compatible roots of the other prime. Thus the two inertia groups supply the two Kummer basis directions at every depth, and compactness gives the full surjection. The common field at depth $r$ is exactly
$$
              \mathbf Q(\mu_{3^r},5^{1/3^r},17^{1/3^r}).
$$
The count $6\cdot9^{r-1}$, identical image, integral local isomorphisms and residual absolute indecomposability already occur here: a single nontrivial unipotent Jordan block rules out a residual decomposition. The Jacquet–Langlands application adds the prescribed pair of long monodromy strings. The elementary count alone is not evidence of a new transfer theorem.

## Three meanings of conjugacy

Every $D$-linear automorphism $B$ of $R$ acts by
$$
                  \Phi_B(z,\gamma)=(Bz,\gamma).
$$
This is a group automorphism since $\chi$ takes values in $D^\times$. The transition $V_t\to V_{t'}$ uses $B(1)=1,\ B(t)=t'$. There are three different tests.

* **On each decomposition group.** One ambient matrix conjugates the representations simultaneously there. In fact it can be taken in the normalizer of $H$: the unit block scaling preserves $u(R)$ and the correcting shear belongs to $H$. The proof of Theorem 1 works also for any basis change $B$, by factoring out its unit first coefficient.
* **On the whole group by one ambient matrix.** If $P$ implements $\Phi_B$, then $PAP^{-1}=B(1)A$. Applied to $zA$ this forces $B(z)=zB(1)$ because $A$ is primitive. Conversely unit multiplication is realized by a block scaling. Thus no distinct normalized pair is conjugate this way.
* **Conjugacy inside the image itself, even one element at a time.** The conjugates of $u(z)$ in $H$ are $u(az)$ for $a\in\chi(\Gamma)$. A class-preserving $B$ must therefore send $1,t,1+t$ to rational unit multiples of themselves. Comparison in the basis $(1,t)$ forces a common scalar in $D^\times$. For a normalized transition this forces the identity.

In particular the transitions preserve every individual **ambient** matrix conjugacy class, by the valuation identity, but they are not nontrivial class-preserving automorphisms of the finite image. Even the two pure basis vectors and their sum suffice to distinguish these notions.

## Exhaustion with fixed diagonal

Suppose $\Gamma$ contains a central element $j$ with $\chi(j)=-1$. Then there is an exact classification which does not prescribe a Kummer formula in advance.

**Proposition.** Among continuous representations $W:G\to H$ with the same kernel as $V_t$ and diagonal blocks exactly $T$, the ambient conjugacy classes are precisely the normalized $V_{t'}$ with $\bar t'\notin\mathbf F_3$. At precision $r$ there are $6\cdot9^{r-1}$ classes. One need not assume in advance that the image of $W$ is all of $H$ at finite precision; at infinite precision require surjectivity.

**Proof.** Factoring by the common kernel identifies $W$ with an injective endomorphism of $H$, surjective by finiteness or hypothesis. It induces the identity on $\Gamma$. Its restriction to the kernel of the diagonal projection is a continuous additive automorphism $B$ of $R$, automatically $D$-linear by integral linearity and continuity. Hence the endomorphism is
$$
                   (z,\gamma)\longmapsto(Bz+d(\gamma),\gamma)
$$
with $d$ a crossed homomorphism for $\chi$. Evaluating $d(j\gamma)=d(\gamma j)$ gives
$$
                     2d(\gamma)=(1-\chi(\gamma))d(j).
$$
Conjugation by a single shear removes this term, since two is a unit. Now $B(1)$ is a unit and $B(1),B(t)$ form a basis. Scaling the first block gives the normalized parameter $B(t)/B(1)$. The two-element test in the companion distinguishes these parameters. This proves the claim.

**Why the central sign exists in the parity example.** The residual seed field has quadratic subfields of radicands $3,-2,-6$, so the residual kernel still maps onto $\mathrm{Gal}(\mathbf Q(\zeta_3)/\mathbf Q)$. Choose $g$ trivial on the residual seed and with $\bar\varepsilon(g)=-1$. On any stable even-block lattice the reduction of $T_0(g)$ is unipotent: its graded constituents are the residual seed with even twists. Consequently $T_0(g)^{3^n}\to I$ (a power of three first puts it in the principal congruence subgroup). Since $T_1$ is a cyclotomic twist of $T_0$ and $\varepsilon(g)^{3^n}\to-1$, closedness gives $j=\mathrm{diag}(I,-I)$. This argument survives reduction at every precision.

This is a fixed-diagonal classification, **not** a classification of all representations with these local parameters. The application assumes the parity and Kummer independence arguments of [the main Jacquet–Langlands draft](jl-monodromy/jl-monodromy.pdf).
