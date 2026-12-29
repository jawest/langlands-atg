# A finite companion criterion for \(F_4\) recognition

There is a useful improvement over the existing infinite-image recognition result.

**Proposition.** Suppose a degree-26 irreducible geometric representation \(V\) has almost-everywhere \(F_4\)-type Satake classes. Require one semisimple \(F_4\) conjugacy class at each good place that simultaneously supplies the degree-26 characteristic polynomial and those of the GL companions in degrees \(52,273,324,2652\). Write their semisimple Galois partners as \(A,Y,B,C\), respectively.

Assume:

- \(A\) and \(Y\) are irreducible.
- Neither \(B\) nor \(C\) contains \(A\).

Then \(V\) admits an \(F_4\) reduction, unique up to \(F_4\)-conjugacy. The assertion includes finite-image \(V\). The companion hypotheses are necessary inputs to this deduction, not conclusions.

### Proof

The relevant character identities are
\[
\begin{aligned}
\Lambda^2V_{26}&=V_{52}\oplus V_{273},\\
\operatorname{Sym}^2V_{26}&=1\oplus V_{26}\oplus V_{324},\\
\operatorname{Sym}^3V_{26}
&=1\oplus V_{26}\oplus V_{324}\oplus V_{273}\oplus V_{2652}.
\end{aligned}
\]
See [Gandhi–Savage–Zainoulline](https://arxiv.org/pdf/2107.12464#page=19) for the tensor-square decomposition. We recomputed all three identities by signed Weyl-denominator extraction using the doubled short roots, the two zero-weight slots, \(2\rho=(11,5,3,1)\), and the 1,152 Weyl elements.

The resulting highest-weight labels and multiplicities were

| Construction | Highest-weight labels, each once |
|---|---|
| \(\Lambda^2\) | \(1000,\ 0010\) |
| \(\operatorname{Sym}^2\) | \(0000,\ 0001,\ 0002\) |
| \(\operatorname{Sym}^3\) | \(0000,\ 0001,\ 0002,\ 0010,\ 0003\) |

Chebotarev transfers these identities to the attached representations.

Let \(H\) be the algebraic monodromy of \(V\). The symmetric-square identity gives an invariant nondegenerate symmetric form \(b\). The cubic identity provides a nonzero invariant cubic \(c\). Via \(b\), identify
\[
\mathfrak{so}(V,b)=\Lambda^2 V=A\oplus Y .
\]

The derivative of the action on the cubic gives an \(H\)-equivariant map
\[
d_c:\mathfrak{so}(V,b)\longrightarrow\operatorname{Sym}^3 V^\vee.
\]

By hypothesis its target has no constituent isomorphic to \(A\). Hence \(A\subseteq\ker d_c\).

The kernel is the Lie algebra \(\mathfrak l\) of the orthogonal stabilizer of \(c\). Since \(Y\) is irreducible, the only possibilities are \(A\) and the entire orthogonal algebra. The latter is impossible because \(-I\in SO_{26}\) acts by \(-1\) on cubics. Thus
\[
\mathfrak l=A,\qquad \dim\mathfrak l=52.
\]

Let \(L\) be the connected stabilizer. Its unipotent radical is normalized by \(H\), so its fixed space in \(V\) is nonzero and \(H\)-stable. Irreducibility makes that radical trivial. Thus \(L\) is reductive.

Its Lie center is \(H\)-stable. By irreducibility of \(A\), a nonzero center would make \(L\) a 52-dimensional torus inside \(SO_{26}\), whose rank is 13. Therefore \(L\) is semisimple.

The simple factors are permuted transitively by \(H\). Their common dimension divides 52. The classification of complex simple Lie algebras excludes dimensions \(2,4,13,26\), and the only simple type of dimension 52 is \(F_4\). Hence \(L\) is of type \(F_4\).

The smallest nontrivial representation of \(F_4\) has degree 26, so its action is the minimal representation. Finally \(H\) normalizes \(L\). The normalizer in the orthogonal group is \(\{\pm1\}L\), since \(F_4\) has no outer automorphisms and the module is irreducible. The nonzero fixed cubic removes the negative scalar coset. Thus \(H\subseteq L\).

For uniqueness, any other containing copy preserves a scalar multiple of the same quadratic form by Schur’s lemma. Its Lie algebra is then a 52-dimensional \(H\)-stable subspace of \(A\oplus Y\), necessarily \(A\). The connected subgroup is determined by its Lie algebra in characteristic zero. Its normalizer acts on it by inner automorphisms, so the induced parameter is unique up to \(F_4\)-conjugacy. If the reduction is framed inside \(\mathrm{GL}(V)\), a scalar choice remains. The recovered degree-26 and degree-52 representations and the identities \(\wedge^2 V_{26}=V_{52}\oplus V_{273}\), \(\wedge^2V_{52}=V_{52}\oplus V_{1274}\) determine the four fundamental characters. These characters determine the semisimple \(F_4\) class and recover the original simultaneous classes. ∎

This gives an explicit finite substitute for the all-cuspidal KLV hypothesis in this exceptional case.

### Stress test against the finite PSL₂(25) obstruction

The [existing finite counterexample](https://github.com/jawest/langlands-atg/blob/main/research/reductive-reciprocity/f4-finite-counterexample.md) fails even the existence of a compatible adjoint GL companion.

The forced character values in orders \(1,2,3,4,5,6,12,13\) are
\[
\begin{aligned}
V&=(26,2,-1,-2,1,-1,1,0),\\
A&=(52,-4,7,4,2,-1,1,0).
\end{aligned}
\]
Using the class totals from the finite calculation gives
\[
\langle A,V\rangle
=\frac{1352-2600-4550-5200+1248+650+1300}{7800}
=-1.
\]

A genuine semisimple adjoint Galois companion must factor through the same finite quotient. Indeed, its image on the kernel consists entirely of unipotent elements by the joint characteristic-polynomial condition. The resulting normal unipotent subgroup of reductive monodromy is trivial.

The order-three and order-six spectra must be evaluated as powers of the lifted order-twelve elements. This resolves the ambiguity that would arise by choosing unrelated torus witnesses at those orders.

The negative inner product rules out an actual degree-52 character. Consequently the compatible GL family strictly improves upon standard characteristic-polynomial recognition.

This is a Galois-side recognition theorem under simultaneous companion hypotheses. No automorphic descent, nonvacuous finite-image family satisfying all the hypotheses, or end-to-end Lean proof is claimed. For a separate automorphic example with reducible standard representation, see [Shan’s compact-at-infinity theta family](compact-f4-theta-parameter.md).
