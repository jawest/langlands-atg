# When is the space of locally split extensions as large as possible?

**Conditional worksheet, 2 January 2027.** This separates an elementary classification of list spaces from their arithmetic realization. It uses the signed seed over $E=\mathbf Q_3(i)$, not a varying coefficient field. The [Lean classification](../../lean/reductive-reciprocity/ReductiveReciprocity/JLMaximalWindows.lean) proves the list-space characterization under the dimension, palindrome and excluded-vector hypotheses. It does not prove the arithmetic inputs.

**Conditional classification.** For the fixed signed seed over $E=\mathbf Q_3(i)$, the maximal list spaces form a one-parameter family with exactly eight parameters removed. The quadratic lists are just one example. This statement combines the existence argument below with the [periodic obstruction calculation](INNER-SPEH-PERIODIC-TESTS.md), including its [global-to-local transport lemma](INNER-SPEH-PERIODIC-GAUGES.md). It is a paper proof under the stated arithmetic inputs, not an end-to-end Lean proof. It classifies list spaces, not isomorphism classes of towers or automorphic representations.

## Hypotheses and conclusion

Take $C_n\subset E^n$ as in [the positive coefficient module](INNER-SPEH-LOCAL-SPLITTING.md). These scalar lists record locally split extension classes between two fixed parity blocks. Call a compatible tower maximal if $\dim C_n=\min(n,3)$ for all $n\ge1$. Use the following inputs.

1. Constants survive; windows survive; reversal preserves $C_n$. Of the lists whose first and last length-$(n-1)$ windows survive, all palindromes lift. See [the pairing argument](INNER-SPEH-LOCAL-SPLITTING.md).
2. The [relative cup isomorphisms](INNER-SPEH-RELATIVE-RANK.md) hold and all correction classes with fixed local models are available at each stage. In particular one can arrange $C_2$ and $C_3$ full.
3. When these two spaces are full, $(0,1,-1,0)$ does not lift. This is precisely the [mixed obstruction](INNER-SPEH-THREE-BOUND.md), not a consequence of relative rank alone.

Then for any maximal tower there is a unique $t\in E$ such that $C_n=L_n(t)$, where $L_n(t)$ consists of the lists satisfying
$$
             t(s_i-s_{i+3})=s_{i+1}-s_{i+2}
             \qquad(0\le i\le n-4).                         \tag{1}
$$
There are no equations for $n<4$. Conversely such a tower exists for $t=0$, and for $t\ne0$ whenever $\lambda=t^{-1}-1$ is outside the set
$$
              0,\quad 1,\quad \pm\sqrt 2,\quad
              \frac{1\pm\sqrt5}{2},\quad \frac{-1\pm\sqrt5}{2}. \tag{2}
$$
For each trace in (2) the construction still works up to the first periodic test. Under the additional signed localization and cubic-reading hypotheses of [the periodic calculation](INNER-SPEH-PERIODIC-TESTS.md), that test fails in every case. Thus outside (2) is both necessary and sufficient for nonzero $t$.

## A fourth window and a single adjustable direction

At length four the palindromes occupy two dimensions. Every antisymmetric vector is $(a,b,-b,-a)$. By input 3 the surviving antisymmetric line of a maximal tower has $a\ne0$ and therefore a unique generator $(1,t,-t,-1)$. Together with the palindromes this gives (1). Taking windows gives $C_n\subseteq L_n(t)$. For $t\ne0$ the first three values determine a unique continuation. For $t=0$ only the interior is constrained to be constant. In either case $\dim L_n(t)=3$ for $n\ge3$, proving necessity.

For sufficiency start with $C_3$ full. At length $d+1$ the antisymmetric obstruction of a candidate with both windows surviving takes values in $H^2(G,G_3;W(2d+1))$. Indeed the adjoint acts as minus one on the omitted trace-free entry and plus one on scalars. Varying the degree-$d$ correction by $h\in B_d$ changes this obstruction, up to the common sign convention, by
$$
                   (s_0-s_d)[(h\smile c,0)].                \tag{3}
$$
Only the two pure terms of degree $d$ can use the new correction in the [cochain equation](INNER-SPEH-THREE-BOUND.md); each acts on a scalar endpoint, with opposite signs from the inverse on the right. The lower windows are unchanged. Thus at $d=3$ there is exactly one choice of correction class for the desired line, because the endpoint difference is two. Input 3 rules out an extra direction.

Thereafter the two windows together impose exactly (1). The candidate space has two palindromic dimensions and one antisymmetric dimension, as seen below. So the same construction works whenever the antisymmetric line has unequal endpoints. Uniqueness at a step means uniqueness of the correction class with all lower choices fixed, not uniqueness up to arbitrary tower isomorphism.

## Why some ratios are exceptional

For $t\ne0$ the successive differences satisfy $r_{i+2}-\lambda r_{i+1}+r_i=0$. Write $\alpha,\alpha^{-1}$ for the roots of $Z^2-\lambda Z+1$. The following descriptions hold for $d\ge3$; one may extend scalars to check ranks.

| Case | General entry $s_i$ | One antisymmetric generator |
|---|---|---|
| $t=0$ | Free endpoints, constant interior | $e_0-e_d$ |
| $\lambda=2$ | $A+Bi+Ci^2$ | $i-d/2$ |
| $\lambda=-2$ | $A+(B+Ci)(-1)^i$ | $(-1)^i$ for odd $d$, $(i-d/2)(-1)^i$ for even $d$ |
| Distinct roots | $A+B\alpha^i+C\alpha^{-i}$ | $\alpha^i-\alpha^{d-i}$ |

In the last row reversal swaps the two geometric lines up to scaling and fixes constants. The generator is nonzero even when $\alpha^d=1$, since $\alpha\ne\pm1$. Its endpoint difference is $2(1-\alpha^d)$. In all other rows the difference is nonzero. The obstruction is therefore adjustable over $E$ itself, except at multiples of the order of a distinct root of unity. This includes no exception for the double root $-1$: the extra linear factor in the solution matters.

**Counting the exceptions over the actual field.** The residue field of $E$ has nine elements, since $Z^2+1$ is irreducible modulo three. A root with trace $\lambda\in E$ is in $E$ or a quadratic extension, and in the latter case its conjugate is its inverse. Prime-to-three roots of unity reduce injectively and lift uniquely by Hensel's lemma.

* Inside $E$ the order divides eight. In the unramified quadratic extension the nontrivial conjugation raises roots of unity to the ninth power, so the order outside $E$ divides ten.
* In a ramified quadratic extension the prime-to-three part is fixed and hence has order at most two. The three-part has order at most three: $\Phi_{3^a}(1+X)$ is Eisenstein over $E$ of degree $2\cdot3^{a-1}$. The same calculation excludes nontrivial three-parts in the unramified cases.
* Conversely all divisors of eight occur in $E$, and all divisors of ten occur in the unramified quadratic extension with trace in $E$, by cyclicity of the residue multiplicative groups. Adjoining a cube root of unity gives orders three and six. Discard orders one and two (double roots) and three ($\lambda=-1$ is not $t^{-1}-1$).

The possible orders are therefore $4,5,6,8,10$. Pairing primitive roots by inversion gives respectively $1,2,1,2,2$ distinct traces. Dividing their cyclotomic polynomials by the middle power of $Z$ gives respectively $\lambda,\lambda^2+\lambda-1,\lambda-1,\lambda^2-2,\lambda^2-\lambda-1$, yielding exactly (2).

## First failure in each exceptional case

For order $m$ the first test occurs at length $m+1$ on the list
$$
 v_i=\frac{\alpha^i-\alpha^{-i}}{\alpha-\alpha^{-1}}
 \quad(0\le i\le m).
$$
It is defined over $E$ by the recurrence with $v_0=0,v_1=1$. Its endpoints are zero. Equation (3) therefore gives no way to alter the test. The periodic calculation instead tests the geometric list $(1,\alpha,\ldots,\alpha^m)$ after extension of coefficients. The symmetric component lifts automatically; the antisymmetric component is a nonzero scalar multiple of the list above. Nonvanishing of the computed defect rules out its lift.

| Order $m$ | Trace $\lambda=t^{-1}-1$ | First length with dimension 2 after maximal growth | Constant lists only from length |
|---:|---|---:|---:|
| 4 | $0$ | 5 | 6 |
| 5 | $(-1\pm\sqrt5)/2$ | 6 | 7 |
| 6 | $1$ | 7 | 8 |
| 8 | $\pm\sqrt2$ | 9 | 10 |
| 10 | $(1\pm\sqrt5)/2$ | 11 | 12 |

The table assumes the corrections maintaining the maximal dimensions at every preceding step. The [order-four argument](INNER-SPEH-ORDER-FOUR.md) is an independent route in the first row. The order-six row uses the full reduction modulo three, not the residue field: the latter loses the obstruction. In that argument the deformation coefficients themselves must remain over the unramified base.

If the first failure occurs at degree $d$ divisible by $m$, then the dimension drops from three to two at length $d+1$ and to one thereafter. Indeed only the palindromes survive at length $d+1$. At the next length both overlapping windows must be palindromes. Composing the two reflections forces $s_i=s_{i+2}$ for $0\le i\le d-1$. A two-periodic solution of (1) is constant unless $t=-1$, which has already been excluded here. Windows and the constant line finish the argument.
