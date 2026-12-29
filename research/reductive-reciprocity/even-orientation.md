# Recovering orientation in even orthogonal similitude groups

*Companion to the [conditional GSpin descent note](gspin-descent.md). This is an invariant-theoretic comparison, not an automorphic construction.*

**One additional Pfaffian value resolves the orientation ambiguity for a semisimple element.** It works beyond the regular semisimple locus. A polarized version also resolves the simultaneous ambiguity for absolutely irreducible representations, even when every individual Pfaffian vanishes. These constructions have classical invariant-theory precedents.

## 1. The one-element invariant

Work over an algebraically closed field of characteristic zero. Fix a symmetric invertible $2n\times2n$ matrix $J$ and an ordered volume basis. Write
$$
G=\mathrm{GO}(J),\qquad G^\circ=\mathrm{GSO}(J),\qquad
\epsilon(h)=\frac{\det h}{\nu(h)^n}\in\{\pm1\}.
$$

For $g\in G$ with multiplier $\mu=\nu(g)$, define
$$
\boxed{P_J(g)=\operatorname{Pf}\bigl(J(g-\mu g^{-1})\bigr)
=\operatorname{Pf}(Jg-g^tJ).}
$$

The second expression shows that this is a degree-$n$ polynomial in the matrix entries. Its argument is skew-symmetric.

**Transformation law.** Put $A(g)=Jg-g^tJ$. Since $Jh=\nu(h)h^{-t}J$,
$$
A(hgh^{-1})=\nu(h)h^{-t}A(g)h^{-1}.
$$
The Pfaffian congruence identity now gives
$$
P_J(hgh^{-1})
=\frac{\nu(h)^n}{\det h}P_J(g)
=\epsilon(h)P_J(g).
$$

Thus $P_J$ is invariant under connected conjugation and changes sign under outer conjugation. The multiplier factor in this computation is essential.

Its square is already determined by the standard representation and multiplier:
$$
P_J(g)^2
=\det(J)\det(g)^{-1}\det(g^2-\mu I).
$$

In particular, the extra information is one choice of sign whenever this square is nonzero.

## 2. Exact semisimple classification

For semisimple $g\in G^\circ$, the triple
$$
\bigl(\operatorname{charpoly}(g),\nu(g),P_J(g)\bigr)
$$
determines its $G^\circ$-conjugacy class.

Indeed, the bilinear form pairs the $\lambda$-eigenspace perfectly with the $\mu/\lambda$-eigenspace. Each eigenspace with $\lambda^2=\mu$ is nondegenerate. These data show that the characteristic polynomial and multiplier determine the full $G$-conjugacy class.

An index-two orbit splits into two connected conjugacy classes precisely when its centralizer contains no element of the other component.

| Locus | Pfaffian | Connected classes in the full orbit |
|---|---:|---:|
| No eigenvalue satisfies $\lambda^2=\mu$ | Nonzero | Two |
| Some eigenvalue satisfies $\lambda^2=\mu$, semisimple | Zero | One |
| Repeated eigenvalues away from $\lambda^2=\mu$ | Nonzero | Two |

For the first row, the transformation law forbids an orientation-reversing centralizer. For the second, reflect in a nonisotropic vector of the nondegenerate pinned eigenspace. This reflection centralizes $g$ and has determinant $-1$.

The entire disconnected component of $G$ is on the zero locus. After scaling to an isometry, determinant $-1$ in even dimension forces both $1$ and $-1$ as eigenvalues.

**Minimality.** One bit is necessary and sufficient on each split fiber. There is also a polynomial degree bound. On the multiplier-one torus with coordinates $x_i,x_i^{-1}$, an outer-anti-invariant polynomial must change sign under inversion of each individual $x_i$. Every surviving Laurent monomial therefore has nonzero exponent in every coordinate, forcing total matrix-entry degree at least $n$. The Pfaffian attains this bound.

## 3. Rank-two checks

Use antidiagonal $J$ in dimension four. For
$$
t=\operatorname{diag}(a,b,\mu/b,\mu/a)
$$
the chosen orientation gives
$$
P_J(t)=(\mu/a-a)(\mu/b-b).
$$

| $t$ | $P_J(t)$ | Result |
|---|---:|---|
| $\operatorname{diag}(2,3,1/3,1/2)$ | $4$ | Two classes |
| $\operatorname{diag}(2,1/3,3,1/2)$ | $-4$ | Opposite class, identical GL data |
| $\operatorname{diag}(2,1,1,1/2)$ | $0$ | One class |
| $\operatorname{diag}(2,2,1/2,1/2)$ | $9/4$ | Two classes despite repeated eigenvalues |

The third example is particularly useful. It is regular semisimple in $\mathrm{SO}_4$ even with its repeated eigenvalue $1$. The middle-coordinate interchange centralizes it and reverses orientation. Thus regular semisimplicity alone does not guarantee splitting.

## 4. Nonsemisimple degeneration

The zero locus has a finer classification for arbitrary elements.

After scaling $g$ by a square root of $\mu^{-1}$, inspect its Jordan blocks at $+1$ and $-1$. Equivalently, inspect the original blocks at $\lambda^2=\mu$.

**The full orbit splits if and only if every Jordan block at every pinned eigenvalue has even size.** The condition includes the case of no pinned eigenvalues.

To see this, paired nonpinned generalized eigenspaces contribute determinant $1$ to any centralizing isometry. On a pinned primary space, take the logarithm $N$ of its unipotent part. The orthogonal nilpotent decomposition has multiplicity spaces $M_d$ for the size-$d$ Jordan blocks. The reductive centralizer acts through
$$
\prod_{d\ {\rm odd}}\mathrm O(M_d)
\times
\prod_{d\ {\rm even}}\mathrm{Sp}(M_d).
$$
Its determinant on the original space is $\prod_d\det(A_d)^d$, and the unipotent radical has determinant one. An odd-sized block therefore permits an orientation reversal. Exclusively even blocks forbid one. Passing from isometries to similitudes does not change the component test because scalar matrices belong to $G^\circ$.

For a concrete rank-two counterexample to extending the semisimple criterion, take $V=k^2\otimes k^2$ with the symmetric tensor product of two alternating forms and
$$
g=\begin{pmatrix}1&1\\0&1\end{pmatrix}\otimes I_2.
$$
Its partition is $(2,2)$. The Pfaffian vanishes, yet its full orthogonal orbit splits into two special-orthogonal orbits. Both specialize to the identity. Consequently no regular conjugation-invariant polynomial can distinguish these two nonclosed orbits.

This is the familiar very-even phenomenon. See [Panyushev–Yakimova, Example 2.6(b), p.6](https://arxiv.org/pdf/1601.03264#page=6).

## 5. Positive result for simultaneous conjugacy

Let $\rho:\Gamma\to G$ be absolutely irreducible, with fixed multiplier. Its standard GL-conjugacy class and multiplier determine one $G$-orbit by uniqueness of the equivariant symmetric form up to scalar. Schur’s lemma makes the simultaneous centralizer scalar, so this orbit always splits into two $G^\circ$-orbits.

If some $\gamma$ satisfies $P_J(\rho(\gamma))\ne0$, one evaluation selects the orientation.

If every individual evaluation vanishes, use the mixed invariant
$$
Q_J(X_1,\ldots,X_n)
=[t_1\cdots t_n]\,
\operatorname{Pf}\!\left(
\sum_i t_i(JX_i-X_i^tJ)
\right).
$$
It has the same outer sign under simultaneous conjugation.

**A nonzero witness always exists for absolutely irreducible $\rho$.** Burnside’s theorem gives
$$
\operatorname{span}\rho(\Gamma)=\operatorname{End}(V).
$$
The linear map $X\mapsto JX-X^tJ$ surjects onto alternating matrices. Hence some finite linear combination of the projected image matrices is invertible. Its Pfaffian is nonzero. Polarization and multilinearity imply
$$
Q_J(\rho(\gamma_1),\ldots,\rho(\gamma_n))\ne0
$$
for some tuple, allowing repetitions. A single such mixed value separates the two simultaneous orientations.

This distinction is real. The adjoint representation of $\mathrm{SL}_3$ on $\mathfrak{sl}_3$ is irreducible of dimension eight and preserves the Killing form. Every group element acts with eigenvalue $1$, so all its one-element Pfaffians vanish. Nevertheless its simultaneous orientation splits by Schur’s lemma.

## 6. Prior art and scope

The underlying invariant theory is established.

- [Aslaksen–Tan–Zhu, *Invariant Theory of Special Orthogonal Groups* (1995)](https://msp.org/pjm/1995/168-2/pjm-v168-n2-p01-s.pdf) prove generation by traces and polarized Pfaffians of skew projections.
- [Sikora, Proposition 10, p.4](https://arxiv.org/pdf/1106.4837#page=4) identifies the polarized invariant and relates the single Pfaffian to a difference of two representation characters.
- [Sikora, Lemma 13, p.7](https://arxiv.org/pdf/1303.7181#page=7) proves its outer sign transformation for orthogonal groups.
- [Sikora, Theorem 2 and Proposition 3, p.3](https://arxiv.org/pdf/1503.08279#page=3) addresses the distinction between generalized trace information and simultaneous conjugacy.

The useful conclusion for even GSpin is a precise algebraic repair of standard-plus-multiplier reconstruction. One extra nonzero orientation-sensitive value suffices under the stated hypotheses. It requires an actual choice of oriented data on the automorphic side. For a single semisimple element, the ordinary GL characteristic polynomial and multiplier determine the square, not the sign. The mixed invariant instead needs simultaneous data about a tuple; an unordered collection of unramified local standard parameters is not an automorphic construction of that datum. This establishes neither a canonical orientation nor global packet selection, multiplicity, or automorphic realization of a prescribed orientation.

These invariant-theory results are used here as an application, without a priority claim.
