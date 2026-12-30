# Supplement. Indecomposable $\mathbf Q_{19}$ realizations of one Howe–Piatetski–Shapiro member

This initial example is complemented by the stronger [exact HPS Kummer fibre](hps-kummer-fibre.md), which gives the three-dimensional classification on its stated locus.

This supplement to the [CAP note](split-gsp4-cap-kummer.md) proves an explicit construction. **The classification of the full fibre remains under review and is outside this statement.**

## 1. Result

Let $F=\mathbf Q$, $\ell=19$, $L=\mathbf Q(\sqrt5)$, $\chi$ the quadratic Galois character of $L/\mathbf Q$ and $\varepsilon=\varepsilon_{19}$ the cyclotomic character. For $a\in\mathbf Q^\times$ let $W_a$ be the extension of $\mathbf Q_{19}(-1)$ by $\mathbf Q_{19}$ obtained by twisting the Kummer extension of $a$ by $-1$. Equip
\[
V_0=W_{33}\oplus\chi W_3
\]
with the orthogonal sum of the determinant forms using the natural identifications of their determinant lines with $\mathbf Q_{19}(-1)$. Under the packet inputs in the CAP note, $V_0$ gives the finite ordinary parameters of the cuspidal member of $1[2]\boxplus\chi_5[2]$ with negative places $\{3,11\}$ in arithmetic shift $|\operatorname{sim}|^{-1/2}$.

**Proposition.** For every $t\in1+19\mathbf Z_{19}$ the construction below gives a continuous geometric
\[
r_t:\Gamma_{\mathbf Q}\longrightarrow\mathrm{GSp}_4(\mathbf Q_{19})
\]
with multiplier $\varepsilon^{-1}$. At every place of $\mathbf Q$ it is conjugate to $V_0$ by an element of $\mathrm{Sp}_4(\mathbf Q_{19})$, depending on the place. Globally it is absolutely indecomposable. Distinct parameters in this set give inequivalent representations even after extending coefficients and allowing scalar twists. In particular $1$ and $20$ work, as does the infinite sequence $1+19n$ for nonnegative integers $n$.

Local conjugacy here concerns Galois restrictions themselves, including at $19$. It implies the ordinary finite Weil–Deligne comparison of the CAP note. At infinity it concerns the real decomposition group of order two. It asserts no recovery of the full real automorphic parameter.

## 2. A symmetric extension matrix

Put $u=(1+\sqrt5)/2$. The conjugate of $u$ is $-u^{-1}$. Its rational Kummer class in $H^1(L,\mathbf Q_{19}(1))$ is nonzero because $u$ is a nontorsion unit, and conjugation acts on the class by $-1$. Here $H^1(K,-)$ denotes continuous Galois cohomology. By restriction and inflation, after a choice of basis in the quadratic character line, there is a unique class
\[
z\in H^1(\mathbf Q,\mathbf Q_{19}(1)\otimes\chi)
\]
restricting to $\kappa_L(u)$. Indeed the higher cohomology of the order-two quotient on rational vector spaces vanishes. The minus sign of the Kummer class is canceled by the twist. The unit and local Kummer identifications used here are [Bellaïche, Propositions 2.4, 2.9, 2.12](https://math.stanford.edu/~conrad/BSDseminar/refs/BKintro.pdf#page=33).

Write $U=\mathbf1\oplus\chi$, $D(g)=\operatorname{diag}(1,\chi(g))$ and $U'=U^\vee(-1)$. Use ordered coordinates on $U\oplus U'$ and the standard alternating matrix $J=\left(\begin{smallmatrix}0&I\\-I&0\end{smallmatrix}\right)$. For a symmetric two-by-two matrix $B$ put
\[
n(B)=\begin{pmatrix}I&B\\0&I\end{pmatrix},\qquad
d(g)=\operatorname{diag}\bigl(D(g),\varepsilon(g)^{-1}D(g)^{-t}\bigr).
\]
Choose continuous cocycle representatives for the following classes, denoting them by the same symbols. For any $t\in\mathbf Q_{19}$ set
\[
C_t(g)=
\begin{pmatrix}
\kappa(33)(g)&t z(g)\\
t z(g)&\kappa(3)(g)
\end{pmatrix},\qquad
r_t(g)=n(C_t(g))\,d(g).
\tag{1}
\]
We have $n(B)^tJn(B)=J$ and $d(g)^tJd(g)=\varepsilon(g)^{-1}J$. Conjugation by $d(g)$ acts on $B$ by $g\cdot B=\varepsilon(g)D(g)BD(g)^t$. Thus $C_t$ is a cocycle in $\operatorname{Sym}^2 U(1)$ for exactly this action. The cocycle equation proves that (1) is a homomorphism. Conjugating by $n(B)$ changes $C_t(g)$ by $B-g\cdot B$. Hence equality of symmetric cohomology classes suffices for conjugacy by a symplectic unipotent.

With the sublines first and the quotient lines second, $r_0$ is $V_0$. All $r_t$ have semisimplification $U\oplus U'$.

## 3. Local conjugacy

At a finite place away from $19$ the unit $u$ has zero rational local Kummer class over each completion of $L$. Restriction to a completion is injective on the twisted cohomology group over the ground local field, since restriction followed by corestriction multiplies by a degree at most two. This also handles the ramified prime $5$. The first cohomology of the real decomposition group vanishes. Thus the off-diagonal entries vanish locally in cohomology everywhere except possibly $19$. The conjugation in §2 gives the local assertion at all these places.

### 3.1. The coefficient prime

Since $5$ is a square modulo $19$, the character $\chi$ is locally trivial at $19$. Choose either embedding $L\hookrightarrow\mathbf Q_{19}$. The three classes in (1) are locally unit classes. The $19$-adic logarithm identifies this rational unit space with a line. In logarithmic coordinates the matrix of classes is
\[
M_t=\begin{pmatrix}\alpha&t\gamma\\t\gamma&\beta\end{pmatrix},
\qquad
\alpha=\log_{19}33,\quad\beta=\log_{19}3,\quad
\gamma=\log_{19}u .
\]
The other choice of embedding reverses the sign of $\gamma$. For a $19$-adic unit $x$ one has $18\log_{19}x\equiv x^{18}-1\pmod{19^2}$ by applying the logarithm to $x^{18}$. The square roots of $5$ modulo $361$ are $85,276$, giving $u\equiv43,319$. The residue calculation is

| $x\bmod361$ | $x^{18}\bmod361$ | $(\log_{19}x)/19\bmod19$ |
|---:|---:|---:|
| 33 | 20 | 18 |
| 3 | 343 | 1 |
| 43 | 77 | 15 |
| 319 | 286 | 4 |

Thus all three logarithms have valuation one and $\gamma^2/(\alpha\beta)\equiv3\bmod19$. For $t\in1+19\mathbf Z_{19}$,
\[
1-\frac{t^2\gamma^2}{\alpha\beta}\equiv17\equiv6^2\pmod{19}.
\]
By Hensel's lemma it has a square root $s\in\mathbf Z_{19}^\times$. With
\[
P_t=\begin{pmatrix}1&0\\ t\gamma/\alpha&s\end{pmatrix}
\]
we have $M_t=P_t M_0 P_t^t$. The symplectic matrix $\operatorname{diag}(P_t,P_t^{-t})$ commutes with $d(g)$ locally since $D(g)=I$. It takes the class of $C_0$ to that of $C_t$. A further conjugation by $n(B)$ corrects the coboundary. This proves actual local $\mathrm{Sp}_4(\mathbf Q_{19})$-conjugacy at $19$.

In particular $r_t$ is semistable at $19$ and unramified almost everywhere, since $r_0$ has these properties. It is geometric. This argument proves local equivalence even with the filtration at the coefficient prime. It uses no automorphic classification.

## 4. Global distinction and indecomposability

The four character constituents $1,\chi,\varepsilon^{-1},\chi\varepsilon^{-1}$ are pairwise distinct, also over $\overline{\mathbf Q}_{19}$. Any intertwiner from $r_t$ to $r_{t'}$ takes $U$ into $U$, because $\operatorname{Hom}_{\Gamma_{\mathbf Q}}(U,U')=0$. Its maps on $U$ and $U'$ have the form $\operatorname{diag}(a,b)$ and $\operatorname{diag}(c,d)$, respectively. The compatibility of pushforward and pullback of extension classes forces
\[
a=c,\qquad b=d,\qquad at=t'd,\qquad bt=t'c .
\tag{2}
\]
Indeed these individual equalities use the nonvanishing of $\kappa(33),\kappa(3),z$ in the four matrix positions. The first two are nonzero by valuations. Two maps with the same subspace and quotient actions coincide, since their difference factors through $\operatorname{Hom}_{\Gamma_{\mathbf Q}}(U',U)=0$.

For $t=t'\ne0$, (2) forces all four scalars equal. The absolute endomorphism algebra therefore consists of scalars. It has no nontrivial idempotent, proving absolute indecomposability. An isomorphism for nonzero $t,t'$ forces $t^2=t'^2$. The sign change is effected by taking $\operatorname{diag}(1,-1)$ on both halves. In $1+19\mathbf Z_{19}$ the negative alternative is impossible.

Even if a scalar character twist is allowed, it must preserve the four-element set of character constituents. Its action by permutation makes it finite order, and its value as a character must then be $1$ or $\chi$, since the other two constituents have infinite order. Twisting by $\chi$ interchanges the two diagonal extension classes after identifying the ordered constituents. They are not proportional, as the valuations at $11$ of $33$ and $3$ show. Thus this twist cannot identify two members of (1). This proves the proposition. $\square$

The [finite arithmetic script](gsp4_cap_finite_check.py) checks the residues, the nonsingular square-root condition and the reduced matrix congruence. Hensel lifting, Galois cohomology, conjugacy and indecomposability are paper arguments. No Lean proof is asserted. The family in (1) demonstrates nonuniqueness inside a single set of local isomorphism classes. We do not assert that this family exhausts that set.
