# How large can the odd obstructions be?

Working calculation for the [Jacquet–Langlands note, §8](jl-monodromy/jl-monodromy.pdf). This file concerns the specific weight-two seed of that note, not general adjoints. No numerical vanishing of the remaining exceptional groups is assumed.

Fix the seed $R_0$, $W=\mathrm{Ad}^0 R_0$, $S=\{2,3,5,17,\infty\}$, $G=G_{\mathbf Q,S}$. Let $E$ be a finite coefficient extension with ring of integers $\mathcal O$, uniformizer $\varpi$, absolute ramification index $e$, residue field $\kappa$. Use a stable lattice in the seed reducing to the prescribed dihedral plane. Let $T$ be its trace-zero endomorphisms and put $b_m=\dim_E H^2(G,W(m))$.

**Claims for review.**

* At even twists the calculation in §3 gives $b_2=2$ and $b_m=0$ for **all** other even integers, including zero and negative twists. Indeed the residual dual injection is unchanged, and the local invariant test at $5,17$ fails only at $m=2$. This extension of §3 concerns $H^2$, not the filtration assertion about $H^1_f$.
* For every odd $m\ge 3$ one has **$b_m\le 1$**. This uses a second residual computation, not an Euler-system estimate.
* Only finitely many odd integers can have $b_m>0$. More precisely, put $D=\mathrm{length}_{\mathcal O}H^2(G,T(1))$. Then $D$ is finite and
$$
        \sum_{\substack{m\ {\rm odd}\\m\ne1}}
                     b_m(1+v_3(m-1))\ \le\ D/e .
$$
This uses Newton–Thorne and local indecomposability at the untwisted adjoint. The argument is an elementary one-variable specialization; it does not use a residual big-image hypothesis at 3.

Consequently any drop of the two-dimensional local image in the sparse construction of §8 is by **one** dimension. A single exceptional twist does not by itself rule out that construction. We have not computed $D$, located an exceptional integer or proved the required line survives.

## A one-dimensional bound from the residual adjoint

Write $n=1-m$ for $m$ odd and at least three. Set $U=T(n)$. The trace pairing is perfect as 2 is a unit. Local $H^0(W(n))$ is zero at all finite places in $S$: use wild irreducibility at 2, the monodromy line of character $\varepsilon^{n+1}$ at $5,17$, and the strictly positive filtration jumps $-n-1,-n,1-n$ at 3. Thus Poitou–Tate identifies $b_m$ with the dimension of the kernel of rational localization in $H^1(G,W(n))$ (modified terms at infinity).

Let $P$ be the inverse image of this kernel in $H^1(G,U)$. This latter module is finite free over $\mathcal O$, since $\bar U$ has no global invariants. The inverse image is saturated, so
$$
             P/\varpi P\hookrightarrow H^1(G,\bar U).
$$
At three the image of $P$ is torsion. By the local long exact sequence the $\varpi$-torsion of $H^1(\mathbf Q_3,U)$ has dimension one: among the three residual quadratic characters exactly that of $\mathbf Q(\sqrt{-2})$ is trivial there. Hence the reduction of this local torsion in $H^1(\mathbf Q_3,\bar U)$ has dimension at most one. It remains to prove **injectivity at three on the indicated subspace**. We do not assert injectivity on full residual $H^1$.

### The two tame conditions

At $q=5,17$ the residual inertia is trivial and the Frobenius eigenvalue ratio is $q\equiv-1\bmod3$. Choose an integral Frobenius eigenbasis (the eigenvalues are distinct modulo $\varpi$). The inertia matrices are upper unipotent in the order placing the monodromy image first. A local integral class vanishing rationally is represented by $g\mapsto(g-1)v$ for $v\in W(n)$. Its two off-diagonal coordinates in $v$ are integral, since their Frobenius factors minus one are $q^{n\pm1}-1$, both units. Subtracting an integral coboundary leaves a diagonal $v$. The resulting inertia values are multiples of the upper nilpotent matrix. The reductions are independent of the representative since inertia is residually trivial.

Write $\bar U=\eta_1\oplus\eta_2\oplus\eta_3$ after extending scalars, with radicands $3,-2,-6$. All three character axes in the trace-zero dihedral plane consist of invertible matrices apart from zero: take the rotation, the reflection and their product. The nilpotent inertia line is in the minus eigenspace of residual Frobenius, so it has **both** coordinates nonzero in that two-axis plane. Consequently on a class from $P$ the vanishing of either indicated tame coordinate forces the other to vanish:
$$
       q=5:\quad \eta_1\ \longleftrightarrow\ \eta_2,
       \qquad
       q=17:\quad \eta_1\ \longleftrightarrow\ \eta_3 .
$$
Here the two signs follow by evaluating the three radicands. No particular choice of Steinberg eigenline is needed.

### The computation at three

Suppose the reduction of our class vanishes at three. By Kummer theory its components are anti-invariant $S$-units modulo cubes in the quadratic fields cut out by $\eta_i\omega$, not $\eta_i$, where $\omega$ is the mod-three cyclotomic character. For $[x]=x/\bar x$ the bases are:

| Component | Field | Split primes of $S$ | Basis |
|---|---|---|---|
| $\eta_1$ | $\mathbf Q(i)$ | $5,17$ | $[2+i],[4+i]$ |
| $\eta_2$ | $\mathbf Q(\sqrt6)$ | $5$ | $[5+2\sqrt6],[1+\sqrt6]$ |
| $\eta_3$ | $\mathbf Q(\sqrt2)$ | $17$ | $[1+\sqrt2],[5+2\sqrt2]$ |

The first and third class numbers are one by the Minkowski bound. In the middle field the bound is $\sqrt{24}/2<3$ and the prime of norm two is principal, generated by $2+\sqrt6$. The units in the real rows are noncubes by the local tests below. All other listed generators have opposite nonzero valuations at the specified split primes. The valuation coordinates are exactly the tests for nonzero restriction to tame inertia, by local Kummer theory.

1. Both middle-row classes are independent at three. In the ring $(\mathbf Z/9)[s]/(s^2-6)$ their ratios are $4+2s,4+5s$. Unit cubes reduce to $\pm1$ since $3a^2b+6b^3\equiv0\bmod9$ for a unit $a+bs$. The product of the two ratios is $4+s$ and their quotient has nonzero linear term too. Thus the entire $\eta_2$ component is zero.
2. The condition at five now kills the $[2+i]$ coefficient. The eighth power of $[4+i]$ reduces to $1+3i$ modulo nine, whereas the eighth power of a unit cube in this unramified quadratic completion reduces to one. Thus the $\eta_1$ component is zero.
3. The condition at seventeen kills the $[5+2\sqrt2]$ coefficient. Likewise $[1+\sqrt2]^8$ reduces to $1+6\sqrt2$ modulo nine. This kills the $\eta_3$ component.

This proves the injection and $b_m\le1$. The same proof bounds the rational localization kernel for other even dual twists as well, whenever the relevant local invariant and torsion hypotheses hold.

## A finite budget for all exceptional odd twists

First $b_1=0$. At twist one the dual is $W$. Its strict localization kernel is contained in $H^1_f(\mathbf Q,W)$, zero by [Newton–Thorne, Theorem B(1)](https://arxiv.org/pdf/1912.11265#page=2). The form is non-CM because it is special at five; the trace-zero adjoint is a direct summand of the full adjoint. At two and the two special primes there are no local invariants in $W$. At three the ordinary representation is nonsplit by [Zhao, Theorem 1](https://arxiv.org/pdf/1204.4007#page=1) ([journal version](https://doi.org/10.5802/aif.2889)): the field is $\mathbf Q$, the weight is two, the form is ordinary at three, and there is even a square-integrable finite component. Its two characters are distinct, so indecomposability makes its endomorphisms scalar. This removes the last local term. Poitou–Tate proves the assertion. In particular $H^2(G,T(1))$ is finite.

Here is the specialization argument, included to specify exactly what is gained. Write the cyclotomic character as $\varepsilon(g)=\widetilde\omega(g)4^{a(g)}$ with $a(g)\in\mathbf Z_3$. Over $\Lambda=\mathcal O[[X]]$ take $\mathcal T=T(1)\widehat\otimes\Lambda$ with additional character $(1+X)^{a(g)}$. For $x_m=4^{m-1}-1$ and $m$ odd, specialization is $T(m)$. Put $\mathcal M=H^2(G,\mathcal T)$. Then
$$
        \mathcal M/(X-x_m)\mathcal M\simeq H^2(G,T(m)).
$$
Indeed multiplication by $X-x_m$ is injective on coefficients with continuous splitting of evaluation as modules over $\mathcal O$. The long exact sequence applies, and $H^3(G,\mathcal T)=0$ by 3-cohomological dimension two and passage to the inverse limit of finite coefficients. Explicitly, the cochain transition maps are surjective by lifting locally constant maps; the cohomology groups at finite levels are finite, so the derived inverse limit term vanishes. This also gives compactness of $\mathcal M$.

Topological Nakayama gives finite generation over $\Lambda$ since $\mathcal M/X\mathcal M$ is finite. Choose generators lifting an elementary-divisor basis of that finite $\mathcal O$-module, of orders $\varpi^{d_i}$ with $\sum_i d_i=D$. Each relation $\varpi^{d_i}e_i$ belongs to $X\mathcal M$. Expressing it in the generators gives a square matrix of relations
$$
      B(X)=\mathrm{diag}(\varpi^{d_i})-X\,C(X).
$$
Its determinant has constant term of valuation $D$ in uniformizer units. At $x_m$ the cokernel over $E$ surjects onto $H^2(G,W(m))$. Consequently the determinant has a zero of order at least $b_m$ there: constant invertible row operations over $E$ make at least $b_m$ rows vanish at $x_m$. For any finite selection of these distinct roots in the open unit disk, monic linear division keeps coefficients integral. Comparing constant terms gives the claimed inequality since $v_\varpi(x_m)=e(1+v_3(m-1))$ for $m\ne1$.

Finally the connecting map for $M_d\to M_{d-1}$ in §8 lands in $H^2(G,W(d+1))$. A class at the previous level with zero connecting value lifts with the local finite condition preserved by the argument there. Thus the dimension loss in its projected local image is at most $b_{d+1}$, as asserted.

### Small reproducibility check

~~~python
from itertools import product
for d,gens in [(6,[(5,2),(1,1)]),(-1,[(4,1)]),(2,[(1,1)])]:
    def mul(x,y):
        a,b=x; c,f=y
        return ((a*c+d*b*f)%9,(a*f+b*c)%9)
    def power(x,n):
        y=(1,0)
        for _ in range(n): y=mul(y,x)
        return y
    units=[x for x in product(range(9), repeat=2)
           if (x[0]**2-d*x[1]**2)%3]
    cubes={power(x,3) for x in units}
    ratios=[mul((a,b),power((a,-b),len(units)-1)) for a,b in gens]
    for exps in product(range(3), repeat=len(gens)):
        y=(1,0)
        for x,n in zip(ratios,exps): y=mul(y,power(x,n))
        assert (y in cubes)==(not any(exps))
~~~
