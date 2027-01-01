# Two field cuts and an exact compact-spectrum test

**What goes away?** In types $G_2,F_4,E_8$, a totally imaginary base removes *all inner-form choices*, even for factors permuted by Galois. A totally real base permits a different simplification: choose the everywhere compact real form. Then no continuous or residual spectrum has to be separated. On that form a single carefully chosen infinity weight gives an **exact** automorphic count, uniform in the finite level and finite compact type. The latter assertion is a direct character-formula argument, not a claim of priority or a reciprocity theorem.

Neither cut produces a prescribed system of Frobenius classes. These observations use no December manuscripts or conjectural linear reciprocity.

## 1. Keep the quantifiers

Let $F$ be a number field. Suppose all geometric simple factors of the derived group of a connected reductive $G/F$ have types in $\{G_2,F_4,E_8\}$. Then
$$
 G \simeq Z(G)^\circ \times \prod_i \mathrm{Res}_{E_i/F} H_i
$$
where $E_i/F$ are finite extensions and each $H_i/E_i$ is absolutely simple of one of the indicated types. In fact the simply connected covers have trivial center. The central isogeny onto the derived group and then the multiplication with the connected center have trivial kernel. Descent now groups the geometric factors into permutation orbits, taking the stabilizer field and the corresponding descended factor. See [Milne, §§17.22–25](https://www.jmilne.org/math/CourseNotes/RG.pdf#page=74).

There is no diagram automorphism on an individual factor. Its forms are classified by first cohomology of the split group itself. The simply connected Hasse principle, local vanishing at finite places and surjectivity onto the real places identify these classes with tuples of real forms ([number-field theorem, §5](https://archive.mpim-bonn.mpg.de/id/eprint/1514/1/preprint_1989_90.pdf#page=67); [Garibaldi, Example 7.3 for $E_8$](https://www.maths.ed.ac.uk/~v1ranick/papers/garibaldie8.pdf#page=14)).

* If $F$ has no real embeddings, neither does any $E_i$. Each $H_i$ is **split over its own field**. The restriction need not be split over $F$. Conversely if $F$ has a real embedding one can already choose a compact real form there. Thus the no-real-places criterion is exact for eliminating these inner choices. Even over general $F$ a single base extension to $F(i)$ suffices for this purpose, after decomposing each $E_i\otimes_F F(i)$ into fields. It proves no descent.
* If $F$ is totally real and $G$ is compact modulo center at **all** real places, every $E_i$ is totally real. A complex place over a real one would contribute a noncompact complex simple Lie group. Conversely totally real $E_i$ and everywhere compact real simple factors suffice. The real prescription determines each form and the finite groups are split. Unlike bare total reality this condition survives unpacking the factors.

The first gain is genuinely field-only, the second depends on the form. Neither applies unchanged to $E_6,E_7$ or arbitrary classical groups. For example a quaternion algebra over a totally imaginary field can ramify at two finite places. And $\mathbf Q(i,\sqrt[3]{2})$ contains a CM field but is not CM: its real subfield in the displayed embedding is $\mathbf Q(\sqrt[3]{2})$, not totally real.

The automorphic quotients for a restriction and its original factor are identical, since rational and adelic points agree. One must retain the factors at **each** place over $v$, not an unordered list. See [Buzzard–Gee, after Definition 3.1.2](https://arxiv.org/pdf/1009.0785#page=16) on both algebraic normalizations, [Feng–Opdam–Solleveld, (A.19)–(A.24)](https://www.numdam.org/item/10.5802/jep.138.pdf#page=54) for the local Shapiro comparison and [the weak transfer calculation, §4](FIELD-CUT-FALSIFICATION.md). This reduction is not permission to transport unspecified packet weights. In particular, a theorem for *all* connected reductive groups over $\mathbf Q$ must confront extensions of arbitrary signature and degree.

## 2. An exact weight trick, without an auxiliary prime

Let $F$ now be totally real of degree $d$ and $H/F$ an absolutely simple group of one of the above types compact at all infinite places. Let $D=\dim H$ and $N$ be the number of positive roots, respectively $(D,N)=(14,6),(52,24),(248,120)$. Write $K$ for **any** compact open in $H(\mathbf A_{F,f})$ and $\tau$ for any irreducible smooth complex representation of $K$. Take representatives $x$ for the finite set
$$
 H(F)\backslash H(\mathbf A_{F,f})/K,\qquad
 \Gamma_x=H(F)\cap xKx^{-1},\qquad
 M_K=\sum_x\frac1{|\Gamma_x|}.
$$
These stabilizers are finite by discreteness and compactness at infinity. There are no proper rational parabolics, since already at one real place the group is anisotropic. The adelic quotient is compact by the anisotropic compactness criterion, and all automorphic constituents are cuspidal.

Choose one real embedding $v_0$. At that place take highest weight $(m-1)\rho$, where $\rho$ is the half-sum of positive roots, and $m$ is any positive multiple of the exponents of all $\Gamma_x$. Use **arbitrary** irreducible weights at the other infinite places, and denote the resulting representation at infinity by $V$. The weight is integral for our groups. Then
$$
 \boxed{\displaystyle
 \sum_{\pi_\infty\simeq V} m_{\rm cusp}(\pi)\,
      \dim\mathrm{Hom}_K(\tau,\pi_f)
 = M_K\,m^N\,(\dim\tau)\prod_{v\ne v_0,\ v\mid\infty}\dim V_v .}
$$
In particular, every such pair $(V,\tau)$ occurs. The sum is a weighted count of actual automorphic copies, not the multiplicity of an individual representation.

**Proof.** As a representation of $H(F_\infty)\times K$, the quotient space of square-integrable functions splits over the double cosets as the spaces of functions on the left quotients by the graphs $\gamma\mapsto(\gamma_\infty,x^{-1}\gamma x)$. Frobenius reciprocity and finite averaging give the sum of the dimensions of the invariants of $V\otimes\tau$ under these graphs. This is the usual finite-stabilizer calculation for algebraic modular forms.

For $1\ne\gamma\in\Gamma_x$ its $v_0$ component is noncentral by injectivity and the trivial center. Conjugate it into a compact maximal torus and call the result $t$. The Weyl character formula, with denominator cancellation in the group ring **before** evaluation, gives
$$
 \chi_{(m-1)\rho}(t)
 = e^{(m-1)\rho}(t)\prod_{\alpha>0}
     \left(1+e^{-\alpha}(t)+\cdots+e^{-(m-1)\alpha}(t)\right).
$$
Indeed the numerator is the Weyl denominator with each weight multiplied by $m$. As $t^m=1$ and at least one root is nontrivial on $t$, one factor vanishes. This works even on singular elements. At the identity the character is $m^N$. Only the identity survives in every stabilizer average. This proves the formula.

**One choice for all levels.** It suffices to take
$$
 m=\mathrm{lcm}\{a\ge1:\varphi(a)\le dD\}.
$$
Every finite order rational point acts faithfully by the adjoint representation on a rational space of dimension $dD$ after forgetting scalars. A primitive eigenvalue of order $a$ costs $\varphi(a)$ dimensions. All eigenvalue orders therefore divide $m$, and finite-order matrices in characteristic zero are semisimple. The bound is deliberately crude. At a fixed level use the actual stabilizer exponents instead. At any smaller level the old exponents still work by subgroup inclusion up to conjugation.

## 3. What can be forced, and what cannot

* Take hyperspecial level everywhere finite and trivial $\tau$. The formula gives a nonempty level-one spectrum with the indicated infinity data. Both algebraicity conditions hold: the shifted highest weights are integral since $\rho$ is, and are regular by dominance.
* Over $\mathbf Q(\sqrt5)$ take the compact form of $E_8$ and weights $((m-1)\rho,0)$ with $m>1$ as above. The exact spherical count is $M_K m^{120}$. The two infinitesimal characters have different norms. No such representation is obtained by restriction of a single rational infinity parameter with the usual base-change compatibility: both real places lie over the same real place with local degree one. More generally pairwise distinct infinitesimal-character norms rule out this origin from **any** proper subfield of a totally real field. This is a test at infinity, not a claim to have constructed Galois representations.
* One can instead impose arbitrary irreducible compact types at a finite list of places and keep spherical level elsewhere, with the same weight. This does **not** prescribe arbitrary unramified Hecke eigenvalues. To force a particular local representation one would have to know that the chosen type isolates it.
* If one wants every infinity weight without the divisibility condition, use a single auxiliary place above an odd rational prime unramified in $F$ and require the adjoint matrix to be congruent to the identity modulo that prime in a stable local lattice. This open subgroup of a compact open is torsion-free by the convergent matrix logarithm and exponential on the first congruence ideal. Hence all stabilizers are trivial and the formula with $\dim V$ in place of the displayed weight product follows directly. This says nothing about forcing invariants at the original larger level.

**The missing step.** In this compact experiment the space exists, its dimension is exact and the unramified Hecke algebra acts on a finite-dimensional space. Given a candidate Galois system it still remains to show that its proposed eigencharacter factors through the Hecke algebra **image on that space**. Nonzero dimension, even very large dimension, cannot establish that. A useful first reciprocity target is therefore one specific native family with an independent all-primes comparison, not a stronger count of unspecified eigenvectors.
