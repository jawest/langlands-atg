# How large is the fibre of one Jacquet–Langlands parameter?

**Research draft, not independently refereed.** A consequence of the proposed signed-seed calculation in [Realizing monodromy after Jacquet–Langlands transfer, §9](jl-monodromy/jl-monodromy.pdf). The arithmetic input to check first is that section's vanishing at twist three and surjectivity of its cup product at every higher odd twist. This note parameterizes actual representations with fixed semisimplification and Frobenius-semisimplified Weil–Deligne data; not automorphic multiplicities or representations with fixed Hodge filtrations.

There is much more freedom than the sparse example suggests. At **each** of the two bad primes one can choose an entire local matrix of the prescribed kind. The two choices need not be related. After they and the adjacent extensions are fixed there are still **two global parameters per nonadjacent pair of constituents**, even if higher obstruction groups do not vanish.

## The chart

Fix the signed seed $R_0$ of §9, $E_0=\mathbf Q_3(i)$, and any finite extension $E/E_0$. Write $G=G_{\mathbf Q,S}$ for $S=\{2,3,5,17,\infty\}$, $W=\mathrm{Ad}^0 R_0$. Use exactly the realizations in Theorem 1 of the paper: crystalline at three, unramified outside $S$, constituents $R_0(j)$ for $0\le j<k$, $k\ge3$, and the indicated finite-place parameters. In particular at five and seventeen we require the two strings of length $k$ starting in consecutive degrees.

Write $\kappa_q$ for the Kummer class of $q$. Restrict to the chart on which, after identifying the graded factors, the adjacent extensions from slot $i$ to slot $i+1$ are
$$
            c_i I=(\kappa_5+t_i\kappa_{17})I,\qquad 0\le i\le k-2 .
$$
Here $t_i$ is nonzero. There is a finite exceptional set $D_k\subset E_0$ disjoint from the valuation ring, defined below; for now simply take any $0\ne t_i\in\mathcal O_E$. The slopes need not coincide.

Define $X_k$ by the following test on $k-2$ entries $w_0,\ldots,w_{k-3}$:
$$
 f_1=1,\quad f_2=2,\quad f_{i+3}=2f_{i+2}+(w_i-1)f_{i+1},
 \qquad w_i\ne1,\quad f_k=0.
$$

**Claim.** For $t_i\in E^\times\setminus D_k$, the isomorphism classes on this chart admit coordinates
$$
  (t_0,\ldots,t_{k-2}),\quad w^{(5)},w^{(17)}\in X_k(E),\quad
                 u\in E^{(k-1)(k-2)} .
$$
The first three entries are intrinsic with the specified Kummer normalizations. The last vector is not canonical. It can be chosen by successive linear solves, rationally on open patches of the slope space. All these classes are absolutely uniserial (their subobjects form a chain) and remain pairwise distinct over every finite extension of the base or coefficient field.

In particular this gives a **$k^2-5$ parameter family** over the same field in every length: $k-1$ slopes, two copies of $k-3$ local coordinates, and $(k-1)(k-2)$ further coordinates. This is a parameter count on one chart, not a dimension assertion about an entire deformation scheme. Without the signed-seed input one still has the argument below wherever the indicated vanishing and rank conditions hold.

## Reading the first coordinates

The paper's ordered filtration theorem (§8) gives intrinsic slots, with greater indices subobjects. In fact the trace-zero adjacent class vanishes. It is crystalline at three and locally zero at $2,5,17$ by local duality and the local Euler characteristic for $W(1)$ (neither $W(1)$ nor $W$ has invariants there). The dual finite Selmer group for $W$ vanishes by [Newton–Thorne, Theorem B(1)](https://arxiv.org/pdf/1912.11265#page=2): the seed is non-CM since special at five. The finite Selmer dimension difference for $W(1)$ and $W$ is zero by Poitou–Tate: no global invariants, contributions $2,-2$ from the de Rham quotient at three and the real invariants respectively, zero elsewhere. The scalar class is Kummer; crystallinity excludes valuation at three and zero monodromy excludes valuation at two. Thus the chart only requires both Kummer coefficients nonzero and the slope exclusions. Independent changes of scalar on the slots normalize the coefficients at the prime five to one, leaving only one common scalar.

Represent extensions by strictly triangular corrections to the diagonal action, graded by distance between slots. At distance one fix actual scalar cocycles. At distance two the product of two such entries is scalar, so the trace-zero data are classes $y_i\in H^1(G,W(2))$. They are independent of the choice of scalar representatives: the changes of basis in degree one are scalar, hence contribute only scalar products in degree two. There is no residual degree-one invariant. At $q=5,17$ put
$$
    a_{i,5}=1,\qquad a_{i,17}=t_i,\qquad
    w_i^{(q)}=\frac{L_q(y_i)}{a_{i,q}a_{i+1,q}},
$$
where $L_q$ is the lower-left tame derivative in a basis with seed monodromy the upper matrix unit and $\kappa_q$ of tame value one.

Indeed the local model in the higher and lower copies of slot space is
$$
 N_q=\begin{pmatrix} A&I\\ B&A\end{pmatrix},\qquad
 A p_i=a_{i,q}p_{i+1},\quad Bp_i=L_q(y_i)p_{i+2}
$$
with absent slots zero. Use the graded Frobenius and exponentiate on tame inertia. This matches the adjacent classes, and after scalar normalization in distance one its distance-two trace-zero derivative is precisely $L_q(y_i)$. Scalar local $H^1$ in distance two vanishes, and all local $H^1$ at higher distances vanish by the calculation on the monodromy line in §§3–5. Thus the model matches up to local conjugacy by induction through the kernels.

Rescale the slots locally so all one-step entries become one. The two-step entries are now $w_i^{(q)}$. The kernel of $N_q$ is the graph of $-A$ on $\ker(B-A^2)$, so it has dimension two exactly when all $w_i^{(q)}\ne1$. In those coordinates $f_j$ is the higher-copy coefficient after $j$ steps from the lowest vector of the lower copy, by eliminating the lower coordinate. The only possible entry of $N_q^k$ is $f_k$. This proves the test for the two strings; their starting degrees then follow from the graded multiplicities.

The recurrence runs backwards when $w_i\ne1$. At a solution $f_{k-1}\ne0$ by invertibility and $f_{k-2}\ne0$ by the last equation. Hence
$$
                    w_{k-3}=1-2f_{k-1}/f_{k-2}.
$$
So $X_k$ is a nonempty open in affine $(k-3)$-space: require the first $k-3$ entries to avoid one, and $f_{k-2}f_{k-1}\ne0$. For instance use $(-k/(k-2),0,\ldots,0)$; then $f_j=j+(j-2)w_0$ for $j\ge2$. At $k=3$ the local space is just $w_0=-3$.

## Why the global count comes out exactly

Write $B_r=(E\oplus W)(r)$. The distance-$r$ kernel consists of $k-r$ copies of $B_r$. Once a solution at smaller distances is fixed, lifting means killing the multiplicativity defect in $H^2$; when this is possible the choices modulo degree-$r$ basis changes form a torsor under $H^1$. There is no hidden quotient from earlier unipotent stabilizers: their first nonzero distance would be invariant, whereas $H^0(G,B_r)=0$ for every $r>0$. The remaining common scalar acts trivially.

For $r\ge2$ the scalar $H^2(G,E(r))$ vanishes by the elementary residual argument in [Two local strings, §1](INNER-SPEH-TWO-COORDINATES.md) (in odd distance subtract the global torsion before reducing). Set $b_r=\dim H^2(G,W(r))$. Global Euler characteristic gives
$$
      \dim H^1(G,B_r)=2+b_r,
$$
since exactly two of the four endomorphism coordinates have negative real sign in either parity. By §§3 and 9 of the paper, $b_2=2$, $b_3=0$, and $b_r=0$ for even $r\ge4$. At distance two only the scalar obstruction can occur, hence it vanishes. By §5 the two independent local prescriptions give an onto map to $E^2$ per slot, leaving **two** free coordinates there.

For each odd $5\le m<k$ let $D_{k,m}$ consist of the slopes $t$ where
$$
 (\kappa_5+t\kappa_{17})\smile-:
 H^1(G,W(m-1))\longrightarrow H^2(G,W(m))
$$
is not onto. First work over $E_0$. The signed-seed proof in §9 applies to every integral $t$: at three the **reduction modulo three** of $\kappa_{17}$ vanishes since $17$ is a cube in $\mathbf Q_3$ (this does not say its rational Kummer class vanishes); at five the tame value stays one; at seventeen the diagonal comparison still gives zero on both sides. The denominator argument uses only the integrality of this Kummer cocycle. The target has dimension at most one by [the residual bound](INNER-SPEH-ODD-OBSTRUCTIONS.md) (equivalently, primitive classes in the strict dual kernel inject after reduction into the reduction of local torsion at three by §9.4, and that torsion is cyclic since the residual invariant space is one-dimensional), so failure means a single linear pencil of functionals vanishes identically at that slope. Since it is onto at zero, there is at most one bad slope, necessarily already in $E_0$ even upon scalar extension. This proves the assertion over all $E$, with $D_k$ the union of these sets. In particular for $k\le5$ no slope exclusion is needed.

Now group distances $m-1,m$ in pairs for odd $m\ge5$. The even lift always exists. Vary its entries by classes $z_i\in H^1(G,W(m-1))$. The change of the odd obstruction at the slot starting at $i$ is
$$
             c_{i+m-1}\smile z_i-c_i\smile z_{i+1},
                 \qquad 0\le i\le k-m-1.
$$
Only products with distance one enter the change and the minus sign is graded commutativity with a scalar. This map is onto: fix $z_0=0$ and choose $z_{i+1}$ successively. The obstruction imposes exactly $(k-m)b_m$ independent affine equations on the even choices. The odd lift then contributes $(k-m)(2+b_m)$ free entries. The surplus cancels **exactly**. Distance three already contributes two per slot; so does a final unpaired even distance. Summing $2(k-r)$ for $2\le r<k$ gives the claimed count.

For precision about coordinates: choose cocycle representatives linearly, and linear primitives on coboundaries. In each distance the defect is polynomial in earlier entries. For fixed $k$ only finitely many cochains occur as coefficients, so such choices need only be made on finite-dimensional spans (intersect the defect span with the coboundaries first). Solve the displayed full-rank equations on patches with a fixed nonzero pivot minor. This gives continuous actions with rational dependence on the coordinates, and recursive recovery of the coordinates modulo basis change.

At two all local higher $H^1$ vanish and the adjacent classes split. At three adjacent classes are crystalline since both Kummer generators are units. Apply §5's crystalline argument to every contiguous interval of slots: the restriction to the shorter tail is crystalline by induction, finite local $H^1$ maps onto finite $H^1$ of the quotient on crystalline coefficients, and all of $H^1(\mathbf Q_3,B_r)$ is finite for $r\ge2$ by the weights and absence of dual invariants. At the other primes outside $S$ only Frobenius semisimplification is prescribed. Thus no omitted local condition reduces the count.

Finally all adjacent extensions remain nonsplit on every open subgroup by restriction and corestriction. The graded factors stay absolutely irreducible and pairwise distinct by the paper's filtration theorem. Any subobject containing slot $i$ as a constituent must therefore contain slot $i+1$, so all subobjects are the terminal segments. An isomorphism on an open normal subgroup, normalized to act identically on slot zero, is unique: adjacent nonsplitting propagates the scalar and positive-distance invariants vanish. Conjugating by the full group preserves that normalization, giving descent. For a nonnormal extension take its normal core. Scalar descent follows by the same uniqueness. This proves the final assertion.

## A finite check of the local coordinates

This tests only the recurrence and its inversion, not the Selmer calculations. Across all 335,922 admissible input lists before the final equation for $3\le k\le9$ over $\mathbf F_7$, the counts after that equation are $1,5,25,161,985,5825,34921$.

~~~python
from itertools import product
for k in range(3, 10):
    seen = set()
    for w in product((0, 2, 3, 4, 5, 6), repeat=k-2):
        u, v = 1, 2
        for x in w:
            u, v = v, (2*v + (x-1)*u) % 7
        h, l = [0]*k, [1]+[0]*(k-1)
        for _ in range(k):
            h, l = ([(l[j]+(h[j-1] if j else 0)) % 7 for j in range(k)],
                    [((l[j-1] if j else 0)+(w[j-2]*h[j-2] if j>1 else 0)) % 7
                     for j in range(k)])
        assert h[-1] == v
        if v == 0:
            assert u and w[:-1] not in seen
            seen.add(w[:-1])
    print(k, len(seen))
~~~
