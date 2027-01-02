# A projective line over one kernel field, apart from two points

**Working note, 2 January 2027.** A Galois representation remembers more than which elements act trivially. Here that distinction persists even if one is also told its restriction to every decomposition group.

Use the [signed seed](INNER-SPEH-EXPLICIT-SIGN.md) over $E=\mathbf Q_3(i)$ and the [compatible parity blocks](INNER-SPEH-LOCAL-SPLITTING.md). Assume the signed lifting and localization inputs of the [paper](jl-monodromy/jl-monodromy.pdf) and the [relative cup calculation](INNER-SPEH-RELATIVE-RANK.md) through its first two choices. Choose these two corrections to make $C_3=E^3$. **No periodic exclusion or infinite maximal tower is needed.**

## A pair to keep in mind

Set $T=U_3\oplus U_3(1)$, so $T$ has dimension twelve. There is a projective line of nonsplit extensions
$$
               0\longrightarrow U_3(1)\longrightarrow V_{[a:b]}
                   \longrightarrow U_3\longrightarrow0
$$
with the following properties under the stated inputs.

* Each $V$ is isomorphic to $T$ on every decomposition group.
* The middle terms are absolutely indecomposable and stay pairwise nonisomorphic after restriction to any finite extension of $\mathbf Q$.
* All points off $[1:-2]$ and $[1:0]$ cut out exactly the same extension of $\mathbf Q$, not just isomorphic fields. In particular the two points $[1:1]$ and $[1:2]$ have the same kernel and are locally isomorphic everywhere, yet do not become isomorphic over any finite extension.

Here “locally” refers to actual representations, not just Frobenius traces. All representations are nonsemisimple and the classes are for fixed end blocks. This is not a multiplicity statement about automorphic forms.

## The projective parameter

Write $G=G_{\mathbf Q,S}$ as in the paper and $N=\ker T$. In this direction the [splitting criterion](INNER-SPEH-LOCAL-SPLITTING.md) imposes precisely the sum-zero condition. Thus a class is a list
$$
                             (a,b,-a-b).
$$
Both blocks are multiplicity-free with disjoint sets of simple constituents. These constituents remain absolutely irreducible and pairwise distinct on every open subgroup: an invariant line for an open normal subgroup would have to be the unique line fixed by a nontrivial special unipotent, hence globally invariant. Use the normal core and distinguish twists by determinants. The adjacent nonsplit extensions within each block remain nonsplit by restriction and corestriction in characteristic zero.

A subobject is determined by its constituents in a multiplicity-free object. Indeed two subobjects with the same constituents have intersection with those same constituents, by the exact sequence for their sum. Thus an endomorphism of a block preserves its filtration. It acts by a scalar on each simple quotient; adjacency forces successive scalars to agree. The difference from this scalar endomorphism is zero: its restriction to the first filtration step on which it is nonzero would map a new simple quotient into earlier, disjoint constituents.

The subobject $U_3(1)$ of any such extension is therefore intrinsic. Isomorphisms induce scalar automorphisms of both endpoints, so precisely proportional nonzero lists yield isomorphic middle terms. An idempotent must induce equal scalar idempotents on the two endpoints, since otherwise the extension splits. Its remaining off-diagonal part is zero by disjointness. The same reasoning works after finite restriction and extension of scalars: restriction is injective on extension classes by the characteristic-zero transfer identity. For scalar extension, any finite family of classes independent over $E$ remains independent, as a relation by coboundaries can be projected onto an $E$-basis of the finite field containing its coefficients. This proves the first two assertions.

## What survives on the kernel

Normalize the positive cocycles by requiring them to vanish at three. Use the whole $C_3$, before imposing sum zero, to define the coordinate maps. Their uniqueness and linearity follow from the injection in the list criterion and absence of local invariants at three. For $g\in N$ the off-diagonal block $H_s(g)$ of the extension is additive in $g$ and independent of coboundaries. Write it in the three-by-three array of two-dimensional slots. For $s=(s_0,s_1,s_2)$ one has
$$
 H_s(g)=\begin{pmatrix}
 s_0 c I&0&0\\
 (s_0-s_1)Z_1&s_1 c I&0\\
 (s_0-s_2)Z_2+(s_0-2s_1+s_2)uI &(s_1-s_2)Z_1&s_2 c I
 \end{pmatrix},
$$
where the common additive maps $c,Z_1,Z_2,u$ are evaluated at $g$, and $Z_1,Z_2$ are trace-free. Here $c$ is the normalized Kummer class; its sign and scale do not affect the argument.

Indeed each entry depends only on the window spanned by its indices. The two shorter windows use the same linear map, because restriction to tails and passage to quotients identify the same shorter blocks. The constant list has no higher entries: it is represented by $cI$. Reversal acts on the farthest entry by alternating adjoint, which is $+1$ on scalars and $-1$ on trace-free matrices. In length two the only surviving functional modulo constants is the difference. In length three the antisymmetric functional is the endpoint difference and the symmetric functional killing constants is the second difference. This proves the formula without having to compute the higher cocycles.

On the sum-zero plane a nonzero list cannot be constant. Thus $H_s(g)=0$ forces $c(g)=Z_1(g)=0$. The remaining two equations are
$$
             (2a+b)Z_2(g)=0,\qquad -3b\,u(g)=0.
$$
No cancellation is possible between a scalar matrix and a trace-free matrix. Since $\ker V_s\subseteq N$, the kernel for every point outside the two named exceptions is exactly
$$
                      \ker c\cap\ker Z_1\cap\ker Z_2\cap\ker u
                      \quad\text{inside }N .
$$
This does not assume any independence of the restricted coordinates. On the two exceptional lines one equation disappears. The two exceptional fields generate the generic one, since intersecting their subgroups restores all four equations. Proving that the omitted equations really change the field, or computing the ranks, requires a separate image argument.

## Above the infinite split field

Let $K_T$ denote the fixed field of $N$ and $K_s$ the field of $V_s$. Then $\mathrm{Gal}(K_s/K_T)=H_s(N)$ is a compact additive subgroup of a finite-dimensional $E$-space. It is therefore a finite-rank free $\mathbf Z_3$-module. It is nonzero: the wild-inertia averaging argument of §7 of the paper gives $(c_5,c_{17})(N)=\mathbf Z_3^2$, and the leading coordinate is a nonzero linear combination of these two maps. Every decomposition subgroup upstairs is trivial because the restricted extension splits and $T$ is trivial on $N$. The base $K_T$ is infinite; there is no conflict with Chebotarev for number fields.

## The intersection is exact, even before computing ranks

Let $F$ be the common generic field and let $F_{cz}$ be the fixed field of $\ker(c,Z_1)$ inside $N$. Then the two exceptional fields have intersection exactly $F_{cz}$. This is an integral statement, not just an equality up to finite extension.

Indeed normalize the correction to be trivial on wild inertia at two as in §7. Its image on each block is then the same constant dihedral plane $\Delta$ of order eight, and the cyclotomic character is trivial on that inertia. The simultaneous compact image $\Lambda=(c,Z_1,Z_2,u)(N)$ is stable under its action: conjugation of an element of $N$ acts on the cocycle by the module action, since $N$ acts trivially on the coefficients. Here this means ordinary simultaneous matrix conjugation, leaving $c,u$ fixed.

The group average
$$
                 e=\tfrac18\sum_{\gamma\in\Delta}\gamma
$$
preserves $\Lambda$ because eight is a unit in $\mathbf Z_3$. It kills both trace-free coordinates, as the only invariant matrices are scalars. Consequently every element $(0,0,Z_2,u)$ of $\Lambda$ is the sum of $(0,0,0,u)$ and $(0,0,Z_2,0)$ **in the image itself**, by applying $e$ and $1-e$. These two subgroups are the kernels of the two exceptional projections. Their sum is the kernel of the projection to $(c,Z_1)$. Galois correspondence proves the assertion. This does not require a splitting between $Z_1$ and $Z_2$, or between $c$ and $u$.
