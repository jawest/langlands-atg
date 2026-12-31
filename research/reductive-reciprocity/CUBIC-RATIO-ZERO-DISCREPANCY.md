# A two-root obstruction and an uncancelled zero

**Review draft.** The mixed pole calculation in the [analytic report, §4](https://github.com/jawest/langlands-atg/blob/ce791a5bbe7666ac1613fbf8a7cdd417b593be01/research/reductive-reciprocity/DEGREE35-ANALYTIC-INPUT.md) has a smaller consequence. Two distinct adjoints with the same normalized fourth suffice. For this discrepancy no third form, cyclic descent, prime-density estimate or continuation of a degree-35 product is needed.

The conclusion is a **necessary zero discrepancy**, not an exclusion of coincidence. A quotient of known entire functions need not be entire. Here some character twist of one particular quotient **must** have a pole.

## 1. A simple pole against the wrong adjoint

Over a number field $L$ let $\pi_i,\pi_j$ be unitary cuspidal representations of $\mathrm{GL}_2$. Assume their adjoints $A_i,A_j$ are **distinct cusps** and their normalized fourths $\mathrm{Sym}^4\pi\otimes\omega_\pi^{-2}$ agree as a single cusp $B$ of degree five. We use the usual good-place parameters. The adjoints and $B$ are self-dual with trivial determinants.

At a good place let $d$ be the Satake ratio of $\pi_i$, up to inversion. Define $D_i=\{d^3,d^{-3}\}$, not the fifth-power pair of the [orbit tests](CUBIC-ORBIT-EULER-TESTS.md). Write $E=\wedge^2B$ locally. As actual multisets,

$$
E=A_i\oplus B\oplus D_i,\qquad
A_i\otimes B=A_i\oplus B^{\oplus2}\oplus D_i,\qquad
E\otimes A_j=B\oplus (B\otimes B).
$$

Indeed writing $[m]=\{d^r:-m\le r\le m\}$ with multiplicity, $A_i=[1]$, $B=[2]$, $E=[1]\oplus[3]$. For the last identity use **the other ratio**, that of $\pi_j$: $E=A_j\otimes B-B$ and $A_j^{\otimes2}=1+A_j+B$ in the representation ring. Equality of the fourths is what permits the change of ratio.

It follows for good Euler products that

$$
L^S(s,D_i\times A_j)=
\frac{L^S(s,B)L^S(s,B\times B)}
{L^S(s,B\times A_j)L^S(s,A_i\times A_j)} .
$$

At one the numerator has a simple pole and neither denominator factor has a pole or a zero. For $j=i$ the pole instead cancels. This is a rank-two list of roots whose product with a degree-three cusp has a simple pole **precisely for the other adjoint** within this pair. In particular no automorphic representation of $\mathrm{GL}_2$ has good parameters $D_i$ almost everywhere: even an isobaric sum with shifts has only constituents of degree at most two, whose products with $A_j$ are entire. One can enlarge $S$ freely. For the pole test see [Shahidi on nonvanishing](https://www.math.purdue.edu/~fshahidi/articles/Shahidi%20%5B1980%2C%203pp%5D---On%20nonvanishing%20of%20L-functions.pdf) and the [Rankin–Selberg inputs here](SYMMETRIC-FOURTH-PRIME-TAIL.md). The statement about a noncuspidal representation uses its cuspidal support at almost all places.

This also shortens the degree-seven argument for **three** distinct adjoints. A weak isobaric realization of $[3]$ for index $i$ would have a simple pole against each of the other two adjoints by dividing the $E$ pairing by $L^S(A_i\times A_j)$. Each must be a constituent: the only possible alternative real shift from the completed diagonal pole at zero has absolute value one, whereas the determinant of any constituent bounds its absolute real shift by $3\cdot7/32<1$ at good primes ([Blomer–Brumley, Theorem 1](https://arxiv.org/pdf/1003.0559#page=2)). This requires two copies of the eigenvalue 1, whereas $[3]$ has just one wherever $|d|\ne1$. The [forced tail](SYMMETRIC-FOURTH-PRIME-TAIL.md) supplies infinitely many such primes in the three-conjugate setting. No swap density is needed for this version.

## 2. Where cancellation has to fail

Add the following **archimedean hypothesis** for $i$: at every infinite place the parameters of $A_i,B$ are $[1],[2]$ for a local character $d$ (powers now mean characters of the local Weil group), and $d^3\oplus d^{-3}$ gives a generic local representation. This includes the compatible principal-series case with irreducible indicated induction. Do not apply the argument unchanged at real discrete series places. We impose no such condition at bad finite places.

Let $S$ be a finite set of finite places containing the bad finite places. Let $\eta$ be any unitary Hecke character sufficiently highly ramified at every place of $S$, in the stability sense below. For **some** unitary Hecke character $\chi$ unramified throughout $S$, put $\nu=\eta\chi$. Then at some $z$ with $0<\Re z<1$,

$$
\mathrm{ord}_z\Lambda(s,A_i\times (B\otimes\nu))
<
\mathrm{ord}_z\Lambda(s,A_i\otimes\nu)
+2\,\mathrm{ord}_z\Lambda(s,B\otimes\nu).
$$

Here orders count **zeros positively**, $\Lambda$ denotes completed functions, and the inequality concerns multiplicities. It need not exhibit a zero missed entirely by the numerator. Nor does it say that $\nu=1$ works.

**Proof.** Form an admissible restricted product $T$ of degree two with the indicated reciprocal pair outside $S$, including at infinity. At finite places in $S$ choose the unramified parameter $1\oplus1$. At the good finite places use the spherical local representation, not a global lift. Its central character is trivial; its Euler product converges far to the right by the ratio bound. Define

$$
Q_\nu(s)=\frac{\Lambda(s,A_i\times(B\otimes\nu))}
{\Lambda(s,A_i\otimes\nu)\Lambda(s,B\otimes\nu)^2}.
$$

Outside $S$ this quotient has the local factors of $T\otimes\nu$ by the second multiset identity, also after ramified character twists. The same holds for epsilon factors by multiplicativity and local Langlands for pairs. At $S$, compare the two Weil–Deligne parameters
$$
A_i\otimes B,\qquad A_i\oplus B\oplus B\oplus T .
$$
Both have dimension 15 and determinant 1. After sufficiently high common character twist their local $L$-factors and dual factors are 1 and their epsilon factors agree, by [arithmetic stability, Cogdell–Shahidi–Tsai §3.3](https://people.math.osu.edu/cogdell.1/CST-www.pdf). Indeed high twist removes inertia invariants, so the monodromy correction disappears. The conductor threshold is unchanged by unramified twists. Thus $Q_\nu$ continues the completed standard product and obeys exactly its required functional equation with the contragredient product $Q_{\nu^{-1}}$.

Suppose every such quotient were entire. All three completed functions are entire of finite order by [Rankin–Selberg theory, Blomer–Brumley §3](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/90ABA4CD3FEBF0C06BA208EC7036AF3D/S0008414X00001607a.pdf/nonvanishing-of-l-functions-the-ramanujan-conjecture-and-families-of-hecke-characters.pdf#page=13) (the pair has unequal ranks). An entire quotient is again of finite order by the quotient inequality for the Nevanlinna characteristic. On a sufficiently far right vertical line the quotient is bounded by absolute convergence and Stirling for the two remaining gamma factors. On the reflected line use the functional equation and the same bound for the dual on the right. Phragmén–Lindelöf now gives boundedness in each finite vertical strip. Absolute-value powers of the twisting character just translate the variable.

Apply [Cogdell, Theorem 3.2 and §2](https://people.math.osu.edu/cogdell.1/PSCT-www.pdf) in rank two to $T\otimes\eta$ with all character twists unramified on $S$. Its central character $\eta^2$ is automorphic. We obtain an automorphic representation agreeing outside $S$; untwisting contradicts §1. Therefore some quotient has a pole. The denominator has no zeros on or to the right of the line one, nor on or to the left of the line zero by the dual functional equation. This proves the assertion.

## 3. What to retain from the analytic report

* The [146 checks](https://github.com/jawest/langlands-atg/blob/ce791a5bbe7666ac1613fbf8a7cdd417b593be01/research/reductive-reciprocity/check_degree35_analytic.py) replay. The maximum weight nine is for the **enumerated split Levi inputs**, with the excluded exceptional blocks assigned zero. It rules out a direct same-variable local factorization from that menu at an agreement prime with non-tempered ratio (compare all powers), not every analytic estimate. The sign-symmetric models test specified means, not all possible correlated twists.
* Correct §1.3: for $C_k=C\otimes\xi^k$, the **whole** double exterior square scales by $\xi^{4k}=\xi^k$. Its factors are $L(C,\wedge^2\otimes\xi^k)$ and $L(C,H\otimes\xi^k)$, not $\xi^{2k}$ on the first. The exterior square of $C_k$ *alone* scales by $\xi^{2k}$. At the identity matrix scaled by a primitive cube root $z$, compare $45z$ with $35z+10z^2$. The degree-40 and degree-50 invariances survive.
* The Siegel radical for split $\mathrm{SO}_{20}$ is abelian (skew matrices); exterior square is its only nonzero grade, not a second grade. Lack of a direct construction does not prove a degree-ten lift is logically necessary.
* Retain the continuation from the right **without real poles above one**, not just regularity at one, in all uses of the [Landau test](https://github.com/jawest/langlands-atg/blob/48c3992f1074e3661231a8853488d550afbdf5e5/research/reductive-reciprocity/SYM4-TAIL-AND-DESCENT.md). For the exact inert bounds see [the separate certificate](CUBIC-INERT-SPECTRUM.md).

The zero discrepancy uses only standard products and a converse theorem. It supplies neither the missing holomorphy nor a transfer of the cube of a Satake ratio. No general Maass exclusion or Lean verification is claimed.
