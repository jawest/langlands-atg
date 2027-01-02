# Which of the 24 residual companions survive modulo nine?

**Exactly six, under the signed first-order inputs.** The [residual example](INNER-SPEH-RESIDUAL-24.md) has four diagonal sign types and six Kummer markings per type. Only the original diagonal type lifts with the prescribed image, kernel and local conjugacy. After recovering the seed by traces, one square suffices to exclude the other three types: subtract the identity and square. The result is zero modulo nine before the sign change, but nonzero afterwards.

We count **classes downstairs which admit a lift**, not all classes upstairs. The argument does not assume the image contains an entire congruence subgroup.

## 1. Statement and normalization

Use the [signed seed](INNER-SPEH-EXPLICIT-SIGN.md) over $\mathcal O=\mathbf Z_3[j]$, $j^2=-1$, with $k=\mathbf F_9$. Take the reviewed length-four lattice and correction parameters
$$
                         A=1+j,\qquad B=-1-A.
$$
Write $\mathscr H_2,\mathscr H_1$ for the actual images modulo nine and three of the fixed integral shear representation.

By a lift we mean a representation over $\mathcal O/9$ with the same literal matrix image and kernel as the original at that precision, conjugate to it by one ambient linear map per decomposition group, whose reduction is in the desired global isomorphism class. Equality of image and kernel identifies any such representation with a new marking of the image.

Suppose $\alpha$ is an automorphism of $\mathscr H_2$ for which the marked representation is locally ambient-conjugate on every decomposition group. Finite Chebotarev implies that $\alpha(g)$ is ambient-conjugate to $g$ for every $g\in\mathscr H_2$. In particular the reduction kernel is preserved, and $\alpha$ induces an automorphism of $\mathscr H_1$.

By the preceding residual classification, after inner conjugation its reduction fixes the complement $Q=\Delta\times C_2$ and acts by
$$
               (X_s+X_H+X_r,z)\longmapsto
               (\eta_sX_s+\eta_HX_H+\eta_rX_r,\mathcal Bz).
$$
Here the $\eta_i$ are signs.

We may additionally assume that $\alpha$ fixes the actual wild dihedral subgroup **pointwise modulo nine**. Indeed its image and the original subgroup are complements over the same residual dihedral subgroup in a group with a normal 3-group kernel. Schur–Zassenhaus conjugates them using the reduction kernel. Their elements then agree pointwise because reduction identifies the two complements.

This normalization uses only inner conjugations lifting to the actual image. It does not assume that an arbitrary residual ambient conjugator lifts.

## 2. The available first-order seed and correction coordinates

Write $S=s,\ H=rs,\ R=r$ for the three matrix axes. On the kernel of the residual seed and cyclotomic character put
$$
 \varepsilon(g)=1+3\lambda(g),\qquad
 R_0(g)=I+3\left(D(g)+\frac{\lambda(g)}2I\right)\pmod9,
$$
with $D$ trace-free.

The signed derivative in [INNER-SPEH-EXPLICIT-SIGN.md](INNER-SPEH-EXPLICIT-SIGN.md), lines 65–72, with $\sigma=-1$ from [INNER-SPEH-RELATIVE-RANK.md](INNER-SPEH-RELATIVE-RANK.md), lines 25–29, gives the following pairs of prime-field cohomology coefficients:
$$
\begin{array}{c|cc}
 &D&p\\ \hline
 S&j(1,-1)&-(1,1)\\
 H&-(1,1)&(1-j)(1,1)\\
 R&j(1,1)&(-1+j)(1,-1).
\end{array} \tag{1}
$$
The $D$ column is the seed derivative after removing the determinant contribution. The $p$ column is the residual parity correction. The basis vectors are the ordered prime-field Kummer classes of §9.1 of [the main paper](jl-monodromy/jl-monodromy.pdf).

On each of the two outer axes, the seed and correction readings are independent. On the middle axis they are proportional. These are statements about the actual joint additive image:

- The quotient by the residual seed and cyclotomic kernel has order sixteen, so restriction remains injective on the relevant residual cohomology.
- The two prime-field coordinate classes on each outer axis are independent even after restriction.
- The wild dihedral idempotents separate the three axes and kill the scalar $\lambda$ coordinate.

Consequently we can prescribe, simultaneously,
$$
 \boxed{
 \begin{aligned}
 \lambda&=0,\\
 X=\bar p&=-S+(1-j)H+(-1+j)R,\\
 D&=juS-H+jvR
 \end{aligned}} \tag{2}
$$
for arbitrary $u,v\in\mathbf F_3$.

We can moreover set the shear coordinate to zero, even modulo nine, by the original integral Kummer independence theorem. This last step does not alter the seed or correction coordinates.

No choice of the unknown next digit of the parity correction is needed.

## 3. Frobenius traces recover the seed matrix modulo nine

For any element $g$ above the residual radical and any wild dihedral matrix $\delta$, the trace of its eight-dimensional action satisfies
$$
 \mathrm{tr}V(g\delta)
  =(1+\varepsilon+\varepsilon^2+\varepsilon^3)
                          \mathrm{tr}(R_0(g)\delta).
$$
The shear and positive correction entries do not contribute to this trace. For $\varepsilon=1+3\lambda$,
$$
            1+\varepsilon+\varepsilon^2+\varepsilon^3
                       \equiv4\pmod9.
$$
The same formula holds on the marked side: the radical is characteristic at precision one, and the two diagonal seed and cyclotomic coordinates can be read directly from the head blocks at precision two. Since $\alpha$ fixes the wild subgroup and preserves all ambient conjugacy classes, it follows that
$$
 \mathrm{tr}(R_0(\alpha(g))\delta)
                 =\mathrm{tr}(R_0(g)\delta)\pmod9.
$$
Take $\delta=I,S,H,R$. These four matrices form an integral trace-dual basis up to units, so
$$
                  R_0(\alpha(g))=R_0(g)\pmod9. \tag{3}
$$

The determinant of the seed also recovers $\varepsilon$ on this subgroup: the finite quadratic character is already trivial there.

Thus for every test element (2), the marked element has the **same** first-order seed derivative $D$ and the same vanishing $\lambda$. Its residual correction is $X^\eta$.

This is stronger than what the abstract automorphism structure of the congruence kernel alone provides.

## 4. One test element

In (2) take **$u=-1,\ v=1$**. That is,
$$
 X=-S+(1-j)H+(-1+j)R,\qquad D=-jS-H+jR .
$$
Write $N=V(g)-I$ in the order of the two heads followed by the two tails, as in [the residual calculation](INNER-SPEH-RESIDUAL-24.md). Since the cyclotomic character is one modulo nine on this element and its shear vanishes, we have modulo nine
$$
 N=
 \begin{pmatrix}
      3D_* & 0\\
      X_*+3Y_* & 3D_*
 \end{pmatrix},
 \qquad D_*=\mathrm{diag}(D,D),\quad X_*=\mathrm{diag}(X,X).
$$
Choose arbitrary lifts of the displayed residual entries. The same expression on the marked side uses the **same** $D$ by (3), the signed $X^\eta$ in place of $X$, and possibly different $Y_*$. The residual shear is still zero; a shear divisible by three is absorbed in $3Y_*$.

Squaring kills every unknown digit. The only possibly nonzero block is the lower left, equal to
$$
 3(D_*X_*+X_*D_*)\pmod9 .
$$
For traceless two-by-two matrices $DX+XD=\mathrm{tr}(DX)I$. The axes anticommute and $S^2=H^2=I,\ R^2=-I$. With $a=\eta_s/\eta_H$ and $b=\eta_r/\eta_H$, the signed reading therefore satisfies
$$
 \frac{\mathrm{tr}(DX^\eta)}{2\eta_H}
              =ja-(1-j)+(1+j)b=(b-1)+(a+1+b)j.
$$

| Relative signs $(a,b)$ | Reading in $\mathbf F_9$ |
|---|---|
| $(+,+)$ | $0$ |
| $(+,-)$ | $1+j$ |
| $(-,+)$ | $j$ |
| $(-,-)$ | $1-j$ |

In particular $N^2=0$ modulo nine. The square after any nontrivial relative sign change is **not** zero modulo nine. This contradicts ambient conjugacy on the test element. No compatibility of its conjugator with the block decomposition is required. The test uses one square after trace recovery, which itself uses the wild subgroup.

## 5. All six surviving markings lift



For each $t'\in k\setminus\mathbf F_3$, choose a lift to $\mathcal O$. The [fixed-diagonal Kummer companion construction](INNER-SPEH-COMMON-IMAGE.md) gives the corresponding automorphism on the actual image modulo nine, preserving its kernel and supplied with simultaneous integral local conjugators.

The six parameters give distinct classes already residually. Their reductions are precisely the original diagonal type with its six normalized Kummer markings.

In fact every such residual class has at least nine distinct precision-two lifts within the fixed-diagonal family, by the parameter count
$$
                              6\cdot9=54.
$$
The argument above classifies which **residual classes** lift. For the count upstairs see [the full precision-two fibre](INNER-SPEH-FULL-MOD-NINE.md): with the diagonal allowed to vary there are 729 classes above each survivor.

### Conclusion

| Residual diagonal type | Residual classes | Classes admitting compatible mod-nine lifts |
|---|---:|---:|
| Original, modulo common sign | 6 | 6 |
| First nontrivial relative sign | 6 | 0 |
| Second nontrivial relative sign | 6 | 0 |
| Third nontrivial relative sign | 6 | 0 |
| **Total** | **24** | **6** |

The proof uses the signed first-order seed derivative, the reviewed residual correction coordinates, the actual Kummer independence theorem, and wild dihedral averaging. It requires neither a saturated precision-two radical nor knowledge of any second-order global correction coefficients.

This is a conditional paper proof, independent of any claim of an end-to-end Lean verification.