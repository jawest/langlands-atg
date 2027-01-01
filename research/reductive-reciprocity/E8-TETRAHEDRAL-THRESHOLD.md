# The tetrahedral test: three different thresholds for a missing E₈ transfer

**Finite-dimensional diagnostic, not a proof of automorphic occurrence or a counterexample to it.** Over a specific totally imaginary quartic, a vanishing pinned count requires at least **3** copies on the normal closure by cyclic traces. Imposing a simultaneous biquadratic Gram comparison raises the minimum to **9**. If its vectors also transform naturally under the cyclic permutation of the three periods, the minimum rises to **15**. The last two inputs are extra hypotheses for the arithmetic position. The distinction is important: equivariance costs much more here than positivity of a matrix.

## The field eliminates two distractions

Take $K=\mathbf Q[X]/(X^4+2X^2+4X+10)$ with splitting field L. The polynomial is Eisenstein at 2 and positive on the real line since it equals $X^4+2(X+1)^2+8$. Its discriminant is $246016=496^2$. The cubic resolvent
$$
  Y^3-2Y^2-40Y+64
$$
is irreducible (modulo 3 its values at $0,1,-1$ are $1,2,2$). Thus the transitive group lies in $A_4$ and has order divisible by three, so it is $A_4$. A point stabilizer $C_3$ is maximal; K is primitive and not CM. It has no real place, hence no E₈ inner-form choice. On the other hand $R=L^{V_4}$ is totally real: complex conjugation is a double transposition. Consequently all the comparisons for the three involutions can start from a **known unit count** over R. The missing transfer is to K, which is not one of the three reflection fields.

Take a full bounded ordinary E₈ position over $\mathbf Q$ regular integral on the roots. Subject to [XXVI.A, Proposition 33.4](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L38910-L38929), its pinned count is one over $\mathbf Q$ and R. Write
$$
 d=m_L,\quad x=m_{L^{C_2}},\quad z=m_K .
$$
The three choices of involution give the same x by conjugacy. [Cyclic return](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10940-L10981) gives $x\ge1$ odd, $d\equiv x\bmod 2$, and $d\equiv z\bmod 3$. Therefore if $z=0$, d is a positive odd multiple of three. Do not identify $m_R$ with the dimension of $V_4$-invariants in the upper space.

## Add the hypotheses one at a time

Use a joint deck action on the d-dimensional space with the given traces, normalized by the trace character and the local Whittaker lines. For $z=0$, the four irreducibles of $A_4$ occur with multiplicities $(a,a,a,c)$: the three characters through $C_3$ have equal coefficients by the trace at a 3-cycle, and the standard three-dimensional representation has trace zero there. Hence
$$
 d=3(a+c),\qquad x=3a-c,\qquad \dim V_L^{A_4}=a .
$$

**Gram hypothesis.** Suppose there are vectors w and $v_i$ for the three involutions with
$$
 \|w\|^2=d,\qquad w^*v_i=\|v_i\|^2=x,\qquad v_i^*v_j=1\quad(i\ne j).
$$
These are the entries suggested by [XXVI.A, primitive inner products](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39730-L39752). Its stated Weil-position hypotheses do **not** include our dense arithmetic position. A proof of nonzero cross terms alone would not give these values. Cauchy on $w$ and the sum gives $3x^2\le d(x+2)$. For $d=3$ one must have $x=3$, impossible. For $d=9$ the only viable x is 1: the other positive options 5 and 9 fail the inequality. Thus $a=1$ and $c=2$.

**Equivariance hypothesis.** Suppose in addition that w is fixed and $g v_i=v_{g i g^{-1}}$ for the deck action. At $d=9$ all three columns coincide since $x=1$. Their common nonzero value is fixed and independent of w since $9\cdot1>1^2$. But there is only one invariant line. This excludes nine. Therefore **a bound $d<15$ would suffice for occurrence** under these hypotheses. At 15 the surviving possibility is $(a,c,x)=(2,3,3)$: the options 7 and 11 and 15 fail the inequality.

There is a useful weaker formulation. It suffices that the span of the columns at $x=1$ be stable. Its action must be trivial because its scalar product with the fixed w is nonzero. In a period construction the dangerous choice is a sector or smoothing test not preserved by deck transport. Having one normalized Gram matrix is not by itself a proof of this stability.

## Sharpness on the entire field lattice

Here are three abstract systems. In each case write $H_T$ for the image in $A_4$ of the absolute Galois group of any finite field extension $T/\mathbf Q$ in a common closure. Give T a representation of $N(H_T)/H_T$, with conjugate choices transported together.

| $H_T$ | Traces alone | Traces and Gram | Traces, Gram and equivariance |
|---|---:|---:|---:|
| $A_4$ or $V_4$ | 1 | 1 | 1 |
| $C_3$ | 0 | 0 | 0 |
| $C_2$ | 3 | 1 | 3 |
| 1 | 3 | 9 | 15 |
| bottom $(a,c)$ | (1,0) | (1,2) | (2,3) |

Use trivial lines in the first row. For $C_2$ the quotient is of order two; take a trivial line plus $(x-1)/2$ regular modules. For 1 use the specified $A_4$-module. For any finite Galois $T/U$, pull back via the deck action onto $H_U/H_T$. A deck element lifting to g has fixed field with subgroup $\langle H_T,g\rangle$. The indicated characters give precisely the dimension on that field: for $H_T=C_2$ a nontrivial coset generates $V_4$ together with $H_T$, and for $H_T=1$ these are the two character values x and zero. The other checks are immediate. Every totally real or CM field gets dimension one: all its subfields are totally real or CM, excluding K, L and the three sextics (each has both real and nonreal embeddings by the action of a double transposition on the six cosets).

For the Gram columns on any upper field T label a deck involution by its image in $N(H_T)/H_T$. Trivial images use w. When $H_T=1$ and $d=9$, assign a common unit column e to all nontrivial images with $w^*e=1$ and $\|w\|=3$. This realizes the numerical matrix, **not** deck equivariance. For $d=15$, the three columns have matrix $2I+J$, with J the all-ones matrix. Their permutation module is the regular module of the quotient $C_3$. Together with w the required positive definite matrix affords two trivial lines and one each of the two other linear characters. These fit equivariantly in the specified module. When $H_T=C_2$ and $x=3$, take w and one unit vector e with $w^*e=1$ in the two-dimensional invariant space, assigning e to the nontrivial image. In dimension one all columns equal w, and in dimension zero all are zero. In every case the paired entry is the dimension indexed by adjoining both images to $H_T$. This includes repeated pairs and arbitrary extensions giving the same image twice.

These models do not prescribe automorphic distributions, comparisons at other groups, or the full constraints of the manuscripts. They show exactly what the indicated dimension, trace and vector data alone leave undecided. In particular the sharpness at fifteen is no evidence for fifteen actual copies.

**Research question.** Can one establish equivariance on the single orbit of three vertex sectors over R? Transport one sector around the order-three action and compare two representatives of a single column by a repeated-pair identity. Then target the missing order-three trace by a different period. Further involution inequalities of exactly the above kind cannot in themselves finish this example.