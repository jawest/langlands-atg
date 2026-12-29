# A classical norm-one torus ambiguity in reconstruction

Let
\[
F=\mathbf Q,\qquad E=\mathbf Q(\sqrt{13},\sqrt{17}),\qquad
\Gamma=\operatorname{Gal}(E/F)=\mathbf F_2^2,
\]
and let \(T=R^1_{E/F}\mathbf G_m\). Its complex dual torus is
\[
D=\widehat T(\mathbf C)
=(\mathbf C^\times)^\Gamma/\mathbf C^\times,
\]
where the denominator consists of constant functions and
\((gf)(x)=f(x+g)\).

**Proposition.** There are two globally nonconjugate sections of
\(D\rtimes\Gamma\to\Gamma\) which are conjugate on every decomposition
group. Their composites with every finite-dimensional algebraic
representation of \(D\rtimes\Gamma\) are individually isomorphic.
The corresponding global Weil parameters give the same automorphic
character of \(T\).

## The finite cocycle

Define
\[
A_g(x)=(-1)^{x_1g_2},\qquad a_g=[A_g]\in D.
\]
A direct calculation gives
\[
A_g(x)A_h(x+g)=(-1)^{g_1h_2}A_{g+h}(x).
\]
Thus \(a\) is a cocycle in \(D\). The two sections are
\[
s_0(g)=(1,g),\qquad s_a(g)=(a_g,g).
\]

The connecting class of \(a\) for the diagonal quotient is represented
by the scalar cocycle
\[
\beta(g,h)=(-1)^{g_1h_2}.
\]
It is asymmetric on the two standard generators. Every scalar
coboundary is symmetric because \(\Gamma\) is abelian and acts
trivially on the scalars. Consequently \(a\) is globally nontrivial.

In fact Shapiro's lemma gives
\[
H^1(\Gamma,D)\simeq H^2(\Gamma,\mathbf C^\times)
\simeq \operatorname{Hom}(\wedge^2\Gamma,\mathbf C^\times)
\simeq \mathbf Z/2.
\]
The middle identification uses divisibility of \(\mathbf C^\times\).
The displayed cocycle represents the nonzero class.

## Local triviality

The quadratic subfields have discriminants \(13,17,221\). Only \(13\)
and \(17\) ramify.

At \(13\), the congruence \(17\equiv2^2\bmod13\) makes \(17\) a local
square by Hensel's lemma. At \(17\), the congruence
\(13\equiv8^2\bmod17\) does the same for \(13\). Both ramified
decomposition groups therefore have order two. All unramified
decomposition groups are cyclic, including at \(2\), and the real
decomposition group is trivial.

Write \(i^2=-1\). Explicit cochains for the three nontrivial cyclic
subgroups are
\[
t_{10}(x)=1,\qquad
t_{01}(x)=(-1)^{x_1x_2},\qquad
t_{11}(x)=i^{x_1}.
\]
For each generator \(g\),
\[
a_g=\left[x\mapsto\frac{t_g(x+g)}{t_g(x)}\right].
\]
For \(g=(1,1)\) the ratio is \(iA_g(x)\), which has the same image in
the diagonal quotient. Each cochain works on its entire cyclic subgroup.

Inflation to the global Galois group or the relative Weil group
preserves global nontriviality, since the kernel of the quotient acts
trivially on \(D\). The inflated classes are locally trivial everywhere.

## General linear comparisons

Each pair \(s_0(g),s_a(g)\) is conjugate. For every finite-dimensional
algebraic representation \(r\) of \(D\rtimes\Gamma\), the finite-group
representations \(r\circ s_0\) and \(r\circ s_a\) have equal characters
and hence are isomorphic.

The same conclusion holds for representations of the Weil-form
\(L\)-group algebraic on \(D\). Decompose the representation into
\(D\)-weight spaces. On each orbit of weights choose nonzero scalars
\(b_\lambda\) satisfying
\[
b_{g\lambda}/b_\lambda=(g\lambda)(a_g).
\]
Such a choice exists because the cocycle identity gives consistency
under composition, and cyclic triviality gives
\(\lambda(a_g)=1\) whenever \(g\lambda=\lambda\). Multiplication by
\(b_\lambda\) on each weight space provides the required intertwiner.

These isomorphisms cannot be chosen as a natural tensor isomorphism
between the two restriction functors on
\(\operatorname{Rep}(D\rtimes\Gamma)\). By Tannakian reconstruction,
such an isomorphism would give a single element of \(D\rtimes\Gamma\)
conjugating the two sections. Since \(\Gamma\) is abelian, conjugating
the trivial section by such an element produces a coboundary. This
contradicts global nontriviality.

## The classical global kernel

For the relative Weil group \(W_{E/F}\), Langlands's global theorem
gives a surjection
\[
H^1_c(W_{E/F},D)\longrightarrow
\operatorname{Hom}_{\rm cont}
(T(\mathbf A_F)/T(F),\mathbf C^\times)
\]
whose finite kernel consists precisely of the locally trivial classes.

Here the kernel is exactly \(\mathbf Z/2\). Indeed, any locally trivial
class restricts trivially to each local multiplicative group inside the
idèle class group \(C_E\). Their generated subgroup is dense in \(C_E\),
so continuity makes the restriction trivial on all of \(C_E\).
Inflation-restriction then places the class in \(H^1(\Gamma,D)\).
Both elements of that group are locally trivial by the preceding
calculation.

Equivalently, in the finite-order Galois formulation, Kottwitz's
duality identifies the localization kernel for \(D\) with the
Pontryagin dual of
\[
\Sha^1(F,T)=
\ker\left(H^1(F,T)\longrightarrow\prod_v H^1(F_v,T)\right)
\simeq
\frac{F^\times\cap N_{E/F}\mathbf A_E^\times}{N_{E/F}E^\times}.
\]
The last identification follows from Hilbert 90 and the norm exact
sequence. This particular biquadratic field is a classical failure of
the Hasse norm principle.

Thus the two parameters both give the trivial automorphic character.
The example illustrates a classical obstruction to reconstructing an
individual global parameter from its collection of general linear
companions. The global torus correspondence already accounts for the
ambiguity.

### References

1. R. P. Langlands, [Representations of Abelian Algebraic Groups,
   Theorem 2(b)](https://publications.ias.edu/sites/default/files/representations-of-abelian-algebraic-groups_rpl.pdf#page=2).
2. R. E. Kottwitz, [Stable Trace Formula: Cuspidal Tempered Terms,
   §§3.4.4–3.4.5](https://math.uchicago.edu/~drinfeld/langlands/Kottwitz.pdf#page=12),
   Duke Mathematical Journal 51 (1984), especially equations
   (3.4.5.1) and (3.4.5.2).
3. T. D. Browning and R. Newton, [The Proportion of Failures of the
   Hasse Norm Principle, p. 5](https://arxiv.org/pdf/1411.7775#page=5),
   for this specific biquadratic extension and its norm obstruction.

### Formal verification boundary

The accompanying `NormOne.lean` verifies the finite cocycle identity,
the explicit cyclic trivializations and the impossibility of a global
trivialization with arbitrary coefficient units in a commutative group
containing a primitive fourth root.

The decomposition-group calculation, character-theoretic comparison,
Tannakian argument and global duality are mathematical arguments outside
the Lean replay.

The finite cocycle identities are checked separately in [Lean](../../lean/reductive-reciprocity/examples/norm-one-torus/NormOne.lean). Run [the audit script](../../lean/reductive-reciprocity/examples/norm-one-torus/check.sh) against the pinned built Mathlib 4.19 checkout. The arithmetic decomposition groups and the classical duality statements are paper arguments, not Lean theorems.
