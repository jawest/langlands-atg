# Two smaller weights instead of weight twenty

**Alternative calculation for review, 2 January 2027.** In the [nonunit proof](INNER-SPEH-NONUNIT-DEPTH.md), retain the sextic argument of §1 and the matching in §4. The purpose of §§2–3 is to produce a trace-free adjoint cocycle modulo 27 whose diagonal at the chosen squared Frobenius at three is 18, with tightly prescribed local shapes. Here is a shorter-precision route to that same type of cocycle. No interpolation of a family is required.

## Cancel the defects instead of lifting so far

Let $R$ be the signed weight-two seed, $\rho=\mathrm{Ad}(R)$ and $e=\varepsilon/\widetilde\omega$. Put $t_2=3,t_3=9$. For $d=2,3$ construct $R_{2+2d}$ by the same signed induction and modularity inputs as in the [weight-twenty argument](INNER-SPEH-NONUNIT-DEPTH.md#2-why-weight-twenty), starting with $R$ modulo $t_d$. Use determinant $\psi\varepsilon^{1+2d}$. Its ratio to the original is $e^{2d}\equiv1\bmod t_d$. At two use $e^dR$; at $q=5,17$ multiply the special unramified quotient by $(-q)^d\equiv1\bmod t_d$, preserving the ratio $q$. At three preserve the ordinary quotient and extension only modulo $t_d$, allowing both to vary at subsequent lifts; the residual dual invariant test is unchanged, and in characteristic zero the ordinary extension coefficients have weights five and seven. These are the same small-extension and local compatibility requirements as before.

After identifying the Hecke eigenvalues, put
$$
 R^{[d]}=e^{-d}R_{2+2d},\qquad
 D_d(g)=\frac{R^{[d]}(g)R(g)^{-1}-1}{t_d}.
$$
The corrected determinant is exactly $\det R$. If $D'= \rho(g)D(h)$ and $\Delta D=D(gh)-D(g)-D'$, then
$$
 \Delta D_d=t_dD_d(g)D_d',\qquad
 \mathrm{tr}(D_d)=-t_d\det D_d .
$$
Thus neither matrix difference need be an adjoint cocycle to precision 27. Each is one after reduction modulo three.

The residual classes have zero special diagonals, ordinary upper-triangular shape and opposite nonzero ordinary diagonal readings on inertia: at $e=4$ the two upper character differences divided by $t_d$ are $(4^2-1)/3$ and $(4^3-1)/9$, respectively $2$ and $1$ modulo three. The unramified quotient makes no contribution at this digit by the table below. By the signed tangent-line calculation in §4 of the nonunit note the classes are opposite. Before making any local basis changes, a global strict change of basis of one comparison makes $\bar D_2=-\bar D_3$ as cochains. Then
$$
 B=D_3-3D_2\bmod27,\qquad
 \Delta B=9(D_3D_3'-D_2D_2')=0\bmod27 .
$$
The same cancellation on determinants gives $\mathrm{tr}(B)=0\bmod27$. Its reduction generates the required line.

## Why this also works in the local bases

In an ordered eigenbasis of $R(\Phi)$ at three or a special prime, use a change $I+t_dX_d$ whose columns are the corresponding lifted eigenvectors, with their old diagonal coordinates normalized to one. The eigenvalue differences are units. Thus $\bar X_d$ has zero diagonal and off-diagonal entries depending linearly on $\bar D_d(\Phi)$, so $\bar X_2=-\bar X_3$. Indeed the off-diagonal first-order equations are those of
$D_d(\Phi)+\rho(\Phi)X_d-X_d$.

Under this change write $X'=\rho(g)X_d$. The transformed difference through the quadratic terms is
$$
 D_d+X'-X_d+t_d(X_d^2-X_dD_d+D_dX'-X_dX')\pmod{t_d^2}.
$$
This is obtained by expanding $(I+t_dX_d)^{-1}(I+t_dD_d)(I+t_dX')$. In the combination for $B$ the quadratic terms cancel modulo 27 and the omitted terms vanish, since $9^2$ and $3\cdot3^2$ are divisible by 27. The only change is an integral coboundary. The two special diagonals in this basis are zero because the correcting twist exactly undoes the quotient multiplier and the ratio is fixed. At three the comparison is upper triangular. Thus the fractional-primitive matching uses the same local hypotheses as before; the adjustments here are integral adjoint coboundaries, not divisions of fractional primitives.

## The smaller readings

The entries below are finite-computation inputs, reduced at the indicated precision. Both involution signs gave these values in the initial modular-symbol runs. As with the weight-twenty computation, only necessity for the ordinary eigensymbol is used; identifying that symbol with a modular lift is an external step. For the special operators use $U_{17}=-(-17)^d$ and $U_5^2=-5^{2d}$. The ordinary quotient is the unit root of $X^2-a_3X-3^{1+2d}$.

| Weight | Modulus | $a_3$ | $a_7$ | $a_{11}$ | Ordinary root |
|---|---:|---:|---:|---:|---:|
| 2 | 243 | 142 | 0 | 199 | 37 |
| 6 | 27 | 19 | $12U_5$ | 4 | 19 |
| 8 | 243 | 37 | $126U_5$ | 82 | 37 |

At the chosen $\Phi_3$ with $\varepsilon(\Phi_3)=1$ use the square. Since $\alpha_8/\alpha_2=1\bmod243$ and $\alpha_6/\alpha_2=10\bmod27$, the diagonal is
$$
 B_H(\Phi_3^2)=
 \frac{(\alpha_8/\alpha_2)^{-2}-1}{9}
 -\left((\alpha_6/\alpha_2)^{-2}-1\right)
 \equiv0-(10-1)=18\bmod27.
$$
Here $10^{-2}=10\bmod27$. The quotient by nine in the first term is why the calculation still needs 243. The second contribution comes from multiplying the divided difference back by three.

This does not contradict [the loss of information at 243](../../lean/reductive-reciprocity/ReductiveReciprocity/JLNonunitDigits.lean) for the single weight-twenty test. The new test uses additional data at two different weights and cancels a quadratic error before attempting the comparison. It is not a Lean verification of the Hecke data or of the Galois matching.

## Reproduction

Work in a fresh copy of [the replay folder](jl-monodromy/nonunit729/REPLAY.md) at this revision. Check its hashes first. The following generator uses the original weight-twenty moment calculation, changing the degree, special operators, working modulus and number of lifting steps. It removes the final check against the old weight-twenty answer, not any residual, lifting or full-space consistency test. Compare the computed output to the matrices below. The four evaluation directions are still independent in degrees four and six: on the four projective points the moments with indices $0,1,2,k-2$ separate the three affine points by quadratic interpolation and the fourth point by the last coordinate.

~~~python
from pathlib import Path
import re

s = Path("weight20.py").read_text()
for d, N in [(2, 27), (3, 243)]:
    t = s.replace("(-17)**9", f"(-17)**{d}")
    t = t.replace("5**18", f"5**{2*d}")
    for a, b in [(19, 2*d+1), (18, 2*d), (729, N)]:
        t = re.sub(rf"\b{a}\b", str(b), t)
    digits = [3, 9] if d == 2 else [3, 9, 27, 81]
    t = t.replace("[3,9,27,81,243]", str(digits))
    t = re.sub("assert a.tolist.*", "", t)
    t = t.replace("weight20.py", f"weight{2*d+2}.py")
    t = t.replace("weight 20", f"weight {2*d+2}")
    Path(f"weight{2*d+2}.py").write_text(t)
~~~

~~~bash
g++ -O3 -march=native -shared -fPIC elim.cpp -o elim.so
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1
for w in 6 8; do
  python3 -u weight$w.py
  python3 -u weight$w.py minus
done
~~~

Expected outputs, rows indexed by $3,7,11$ in the basis $1,U_5$:

~~~text
6    [[19,0],[0,12],[4,0]]
8    [[37,0],[0,126],[82,0]]
~~~

The weight-two values were reduced from the existing computation, not obtained by a new weight-two run. The reduction in required precision concerns the mathematical argument, not the precision at which every supporting file happened to be run.
