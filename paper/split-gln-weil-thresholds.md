# Split GLₙ • the signed two-leg comparison and arithmetic detection on geometric Hom

This note extends the [split GL₃ comparison](https://github.com/jawest/langlands-atg/blob/b4d05a0a624a9cbe289fe21bb32ce04acdd9c82c/paper/gl3-two-leg-weil.md). The new issues are the component sign, transport on arbitrary geometric inputs and the interpretation of sharp residue tests under actual extension of the field of definition.

## 1. Claim and conventions

Fix a split connected reductive group over $\mathbf F_q$ with split torus, Borel, Iwahori and curve coordinate. Work on the geometric categories with $k=\overline{\mathbf F}_\ell$, $\ell\nmid q$. Take $F$ to be $k$-linear Galois transport with Weil arrows $w_X:FX\to X$ in the convention giving **arithmetic** Frobenius on stalks, hence cyclotomic character $q$ on $\mathbf Z_\ell(1)$. Invert the action for geometric Frobenius. Use $\star_s,\star,\star^0$ for spherical, flag and regular quotient convolution, $Z$ for the central functor and $\Pi$ for regular projection.

For $\mathrm{GL}_n$ put $A=k_{\mathbf P^{n-1}}[n-1]$ on the standard minuscule orbit with the split Weil structure, $J=\Pi Z(A)$ and $L=\ker(m_J-1)$ for projected monodromy. Use the induced Weil structure on $L$. Define
$$
 D_m=\bigcap_{i=1}^{m-1}\ker(c_i-1)\ \subset J^{\star^0 m},
 \qquad \mathcal H_{n,m}=
 \operatorname{Hom}_{\mathcal P^0}(L^{\star^0m},D_m).
$$
Here $c_i$ is the corrected adjacent commutor, and the zeroth power is the unit. All tensors, kernels and intersections take their induced Weil structures. These are geometric Hom spaces with a Frobenius operator. Taking just morphisms of Weil objects would retain only the fixed subspace.

**Theorem.** The monoidal pullback on the BRR quotient preserves its transported symmetry. For two standard legs, if $s$ denotes the raw swap in the fusion convention of the Achar–Riche book (1.3.5), the map corresponding to the commutor is
$$
                         (-1)^{n-1}s.
$$
With the choices above arithmetic Frobenius on $\mathcal H_{n,m}$ is dual to inverse substitution
$$
 \mathcal H_{n,m}\cong B_{m,n}^{*},\qquad
 B_{m,n}=\left(k[x_1,\ldots,x_m]/(x_i^n,e_1,\ldots,e_m)\right)_{\mathfrak S_m},
 \qquad A_q=(\sigma_q^{-1})^*,\quad \sigma_q(x_i)=(1+x_i)^q-1 .
$$
The $e_i$ are elementary symmetric functions and the final coinvariants are a vector-space quotient. For geometric Frobenius this becomes the dual of forward substitution. The formula uses a geometric marking by a regular block. It identifies the whole operator. In particular the published detection tests give the Hom thresholds in §5.

## 2. Transport of the actual maps

The references AR, Book and BRR are listed below. Book §5.3.1 explicitly carries the Chapters 2–4 arguments into the étale setting and Remark 5.3.1 records the perverse tame-unipotent qualification. Work over finite coefficient fields and pass to their union as in BRR §4.1 and Book §9.5.1.

Choose one lift of arithmetic Frobenius fixing compatible prime-to-characteristic roots of the parameter, by first acting on constants on the tame extension and then lifting. Use this lift everywhere, including both factors in a relative product (Book (9.5.2)–(9.5.3), Remark 9.5.1). There are transport maps
$$
 b_{X,Y}: F(X\star Y)\longrightarrow FX\star FY,\quad
 b^s_{A,B}: F(A\star_s B)\longrightarrow FA\star_s FB,\quad
 z_A:FZ(A)\longrightarrow Z(FA).
$$
These are isomorphisms on **geometric inputs**, without a choice of $FA\simeq A$. For convolution, pull back the external product on the torsor diagram, descend the twisted product and push forward under multiplication. The diagrams at finite jet level are defined over the split base. Transport commutes with all three operations. The triple-modification diagram gives coherence by transitivity, and the trivial modification gives the unit. For $z_A$, transport the nearby-cycles diagram, lifting the base action on the geometric generic point as above. Pullback by these isomorphisms commutes with restriction and derived direct image. This gives $z_A$ functorially, with the twisted inertia action. For an input with a Weil arrow use $Z(w_A)z_A$.

Write $\phi_{A,B}: Z(A\star_s B)\to Z(A)\star Z(B)$ in the BRR Theorem 4.2(4) direction. The identity needed is
$$
 (z_A\star z_B)b_{Z(A),Z(B)}F(\phi_{A,B})
 =\phi_{FA,FB}\,Z(b^s_{A,B})\,z_{A\star_s B}. \tag{1}
$$
To see this for the specified map, invert the Book Theorem 3.4.1 construction. Diagram (3.4.2) is the change from two modifications at one moving point to the spherical convolution family via translation, all over the split field. Apply nearby cycles using Corollary 2.4.3. On the smooth torsors of (2.4.4) use smooth base change. In Lemma 2.4.2 the relative Künneth map before inversion goes from the product of nearby cycles to nearby cycles of the relative product, with the relative $[-1]$ shift. The external product comparison followed by restriction along the diagonal is natural under simultaneous transport of the geometric generic point. This follows from the adjunction and base-change construction in Proposition 9.1.6(3), Remark 9.1.7 and its étale counterpart in §9.5.2. Descent on the torsors and the proper pushforward comparison (2.4.6) commute with the same transport. This proves (1). A pair of independent lifts on the factors would not justify this step.

Transport preserves the split Iwahori strata (use $z^\lambda\dot w$ with split Weyl representatives), lengths, perverse cohomology and the positive-length IC Serre subcategory. Thus $F$ descends. BRR Lemma 5.1 and Proposition 5.2 give $b^0$ by applying $\Pi\,{}^pH^0$ to $b$, with associativity induced by the triple convolution. This proves strong monoidality on the quotient.

### Which two-leg swap?

Write $\epsilon(\lambda)=\langle2\rho,\lambda\rangle\bmod2$ for a Grassmannian component. It is well defined modulo coroots by Book §1.2.1.6. On components of parities $a,b$, Book (1.3.4)–(1.3.5) and §1.3.3 give
$$
 c^s_{A,B}=(-1)^{ab}\sigma^{\rm Fus}_{A,B}.
$$
The raw fusion swap uses the **derived** exchange of $A,B$ on distinct positions and the identity identification of the one constant base factor $k[2]$ under coordinate exchange. Including another Koszul sign for interchanging two separate base shifts $[1]$ would change this convention. The exchange, intermediate extension, restriction to the diagonal and identification with spherical convolution all commute with transport. The last identification uses proper base change for the two-modification convolution map and the uniquely extended identification on the disjoint open. Since split transport preserves components and the scalar sign, we have
$$
 b^s_{B,A}F(c^s_{A,B})=c^s_{FA,FB}b^s_{A,B}. \tag{2}
$$

To match the simultaneous-cycle permutation literally, take in AR §4.3 the fixed flag unit and two moving objects. On nonzero positions extend $\delta_{\rm Fl}\boxtimes A\boxtimes B\boxtimes k_{\rm conf}[2]$ by intermediate extension across the moving diagonal. Let $T_{A,B}$ be its simultaneous specialization to zero. The coordinate swap fixes that fiber and exchanges the indices of the two auxiliary local systems. It induces $s:T_{A,B}\to T_{B,A}$. Use AR (3.9) with the pointed maps merging the nonzero legs and then sending the merged leg to zero. This gives
$$
 d_{A,B}:T_{A,B}\longrightarrow Z(A\star_s B),\qquad
 d_{B,A}s= Z(\sigma^{\rm Fus}_{A,B})d_{A,B}. \tag{3}
$$
Here are the arithmetic checks for (3).

* In the stabilized $\,{}^pH^{-2}i_0^* Rj_*$ formula of AR §3.2, $j$ admits both nonzero positions. The diagonal comparison uses the unit of diagonal restriction and direct image on that open, then the map $\mathcal L_r\otimes\mathcal L_s\to\mathcal L_{r+s-1}$ of (3.11). This is pointwise multiplication on functions by AR Lemma 2.2(6), §2.6 and (2.11), equivariant and commutative even in small characteristic. One needs no nonzero coefficient on top associated quotients. The position swap commutes with this unit and multiplication.
* On the nonzero diagonal the fixed leg factors off by disjointness. The shifted restriction $[-1]$ is the fused input with base shift $[1]$ by AR Example 3.10 and Book Lemma 3.5.3. The remaining $\,{}^pH^{-1}$ computes one-variable unipotent cycles by AR Example 3.11(1), with the unit removed by Book Proposition 3.2.1(2). These cycles are full by BRR Proposition 4.4(2) and Book Remark 5.3.1. In the trait description the degree-zero inertia invariants of nearby cycles tensored with the auxiliary function module identify stably by evaluation at zero. The inverse on the unipotent part sends $v$ to $t\mapsto m(t)v$ for translation $f(z)\mapsto f(z-t)$, a finite binomial expansion. The Kummer origin is fixed by our lift. This explains both the Weil identification and the inverse convention for the auxiliary translation.
* AR §4 is over an algebraically closed field. Use Theorem 4.2 for geometric stabilization and invertibility, with the comparisons already equivariant at the finite stages. Remark 4.4(2) locates the permutation. Book §3.5.8, (3.5.10)–(3.5.12), tracks the total swap, the raw diagonal swap and the exchange of the two specialization orders. One cannot hold the order fixed when interchanging coordinates.

Put $K_{A,B}=\phi_{A,B}d_{A,B}$. BRR §3.1(1), Theorem 4.3 and Book Theorem 3.5.1 now give
$$
 K_{B,A}\,((-1)^{ab}s)\,K_{A,B}^{-1}
 =\phi_{B,A} Z(c^s_{A,B})\phi_{A,B}^{-1}
 =\sigma_{A,Z(B)} . \tag{4}
$$
The correction occurs **once** along either route. Book §3.5.1 also corrects the raw one-parameter centrality map of Proposition 3.2.1 and Theorem 3.2.3 by the same rule using the projected flag component. Indeed the Wakimoto filtration (BRR §4.5 property (3), Theorem 4.8 and (4.7)) has labels in the component of $B$, since its weights are in the same coroot coset and the Weyl action preserves that coset. The two orders of modification at $y$ and $0$ in Book (3.2.3) give an independent Weil check on this raw map by the same Corollary 2.4.3. Equations (1) and (2) alone suffice for transport of the right side of (4).

For $\mathrm{GL}_n$, $2\rho=(n-1,n-3,\ldots,1-n)$, so a component of determinant degree $r$ has parity $(n-1)r$. Both standard components have degree one. This proves the sign in §1, including its collapse in characteristic two.

## 3. The finite generator test for split groups

Assume the hypotheses of BRR Theorem 5.4. Namely, either $X^*(T)/\mathbf ZR$ is free and $X_*(T)/\mathbf ZR^\vee$ has no $\ell$-torsion, or $\ell$ is very good, and in either case $\ell$ exceeds each applicable entry of Figure 5.1. For $\mathrm{GL}_n$ both lattice quotients are free of rank one and the type A bound is $\ell>1$. Rank one itself is toral.

By BRR Lemma 5.6 the right side of (4) projects to the centrality arrow of $Z^0=\Pi Z$. The products here are already perverse. Use the symmetry from the monoidal reconstruction of BRR Proposition 3.1 applied in Proposition 5.8 and extended to the whole quotient by Corollary 9.3. Its comparison with restriction is monoidal and ordinary restriction preserves flips. Thus (4) projects precisely to that symmetry on pairs in the image. For the free-lattice branch Proposition 9.4 identifies the reconstructed subgroup with the full regular centralizer. BRR §9.3 treats the other branch by isogeny. The symmetry check only needs the reconstruction with the subgroup and Corollary 9.3.

Let $A_i$ be a finite collection of geometric Satake inputs whose dual-group modules have scheme-theoretically faithful direct sum (a closed immersion in a general linear group). One may split by components first. Put $X_i=Z^0(A_i)$. The following finite test suffices for symmetry of the monoidal pullback, and follows for these $X_i$ by (1), (2) and (4):
$$
 b^0_{X_j,X_i}F(c_{X_i,X_j})=c_{FX_i,FX_j} b^0_{X_i,X_j} .
$$
Indeed identify $FX_i$ with $Z^0(FA_i)$ via $\Pi z_{A_i}$, cancel the tensorators using (1), and apply (2) in the middle. This compares a pair with its transported pair. No isomorphism $FA_i\simeq A_i$ is required.

Agreement of the two symmetries propagates to words by the hexagon and to dual letters by the evaluation and coevaluation identities, which uniquely determine crossings with duals. It propagates to sums and subquotients by naturality and exactness in both variables. These operations generate the category. For the reconstructed subgroup $H$, coefficients of the faithful direct sum and its dual generate $k[H]$ as an algebra. Each comodule embeds by its coaction into a finite sum of regular comodules. The finitely many coefficients needed in this embedding lie in a sum of matrix-coefficient spaces of tensor words, each a quotient of copies of a word. This proves generation even in modular characteristic. For $\mathrm{GL}_n$ the standard self-pair suffices.

This is a statement about pullback on the **geometric** quotient. It supplies no equivalence of arithmetic Serre quotients and no arbitrary compatible system of Weil lifts.

## 4. What is normalized

Book (9.5.3) first describes the natural lift. Its subsequent half twist for Verdier duality and the mixed conventions of §5.3.2 concern characteristic-zero coefficients. Here use the natural perverse nearby cycles on $A\boxtimes k[1]$ with no extra Tate factor. A Tate twist $(r)$ on the starting standard object multiplies its arithmetic arrow by $q^r$. Even a chosen half twist merely changes this arrow by a scalar if propagated tensorially. A fixed extra twist on **each application of the functor** $Z$ would put one twist on the fused side of (1) and two on the other. It cannot be inserted in that monoidal diagram without additional compensation. The component sign is a change of braiding, independent of a twist.

Now take $\mathrm{GL}_n$. Use the fiber functor $\omega$ of the geometric equivalence with $\operatorname{Rep}_k(C)$ for $C=Z_{\mathrm{GL}_n}(u)=\mathbf G_m\times U_n$, $u=1+N$ regular. Since $F$ is symmetric, a tensor isomorphism $\iota:\omega\to\omega F$ exists over $k$ by neutral Tannakian duality (the isomorphism torsor has finite type over an algebraically closed field). Put $P=\omega(w_J)\iota_J$. BRR Proposition 5.8 gives $\omega(m_J)=u$. The tame action gives
$$
 w_JF(m_J)w_J^{-1}=m_J^q,\qquad PuP^{-1}=u^q .
$$
Inverting the tame generator throughout leaves the exponent $q$ unchanged. BRR (4.3) and Remark 5.9 distinguish nearby monodromy from inverse loop rotation. No logarithm is used.

The sum $1+u+\cdots+u^{q-1}$ is invertible since its constant at $N=0$ is $q$. Thus $L$ inherits $w_L$ by restriction. Write $\lambda$ for $P$ on $\ker N$ relative to $\iota$. The action $f\mapsto w_{D_m}F(f)(w_L^{\star^0 m})^{-1}$, including the tensorators, becomes
$$
 \mathcal H_{n,m}\simeq(\Gamma^m W_n)^{U_n},\qquad
 A_q=\lambda^{-m}P^{\otimes m}\big|_{(\Gamma^m W_n)^{U_n}},
 \quad U_n=1+\sum_{i=1}^{n-1}t_iN^i.
$$
Indeed $L$ is the scalar character of weight one and $D_m$ uses ordinary tensor permutations after transport. A change in $\iota$ contributes a centralizer element, whose unipotent part acts trivially and whose scalar cancels. The same cancellation applies to any scalar change on $J$ propagated to both sides. The actual kernel line is essential. No eigenvalue is inferred from cohomology on the original minuscule orbit. Replacing the intersection of kernels by the cokernel of the sum of the adjacent differences gives ordinary symmetric powers with their induced structures. The thresholds below use divided powers only. Neither operation requires averaging. One may form them already in Satake and then project by exactness with (4). An independently normalized standard or costandard Weil model would require checking its identification with this induced structure.

For the substitution formula take $W_n=k[x]/x^n$, $N=x$ acting by multiplication. Substitution by $(1+x)^q-1$ is a conjugator with kernel scalar $q^{n-1}$. Pair tensor polynomials by the coefficient of $\prod x_i^{n-1}$ in their product. The common annihilator of the $e_i$ is the $U_n$-invariant space, since multiplication by $\prod (1+t x_i)$ already tests the $e_i$ and every positive parameter coefficient of the full action is symmetric of positive degree. Taking permutation invariants of the dual gives $B_{m,n}^*$. The adjoint of substitution is inverse substitution on the test argument times a symmetric multiplier whose constant is $q^{m(n-1)}$, obtained by testing the top monomial. Its positive part dies in the quotient and its constant cancels against the source. This gives §1, in the conventions of the [coinvariant model](https://github.com/jawest/langlands-atg/blob/cfba8d37f49795f976dc585ad93464ebfc22cfa6/paper/monodromy-coinvariant-model.md) and [substitution theorem](https://github.com/jawest/langlands-atg/blob/d0606f455a140a799931b2bb4fe03cd9cb904f1c/paper/monodromy-frobenius-substitution.md).

## 5. Sharp arithmetic consequences

Use $h=v_\ell(q-1)\ge1$, $R=\ell^h$, so $q=1+cR$, $\ell\nmid c$. Compare with the identity operator. There is no field of size one. The following are consequences of the [binary threshold](https://github.com/jawest/langlands-atg/blob/a89786c58d25734443ba2e922b5ab4dfac6e63eb/paper/binary-monodromy-first-detection.md) and [odd threshold](https://github.com/jawest/langlands-atg/blob/54e4d1a4b0007fa3e2327fc47c88951bbd4e1e29/paper/odd-monodromy-first-detection.md), applied to the operator just identified.

| Coefficients | No detection in any degree | Minimum detecting rank | First detecting degree at each admissible rank |
|---|---|---|---|
| $\ell=2$ | $n\le R$ | $R+1$ | $R+2$ |
| $\ell$ odd | $n\le R$ | $R+1$ | $R+1$ |

The binary result includes $n=m-1$. At the first degree only the leading principal digit matters because each $x_i^m=0$ as well as $x_i^n=0$. In odd characteristic the signed witness has $A_q w=w+2c\,v$. In binary characteristic it has $A_q w=w+v$. The stable binary [exponential block lower bound](https://github.com/jawest/langlands-atg/blob/ed54b40fb956869f790b78a84a06201afeaf0612/paper/binary-frobenius-exponential-jordan-bound.md) therefore also applies for actual $q$ with $h\ge2$ and $n\ge m=R+2$, since $q\equiv1+R\bmod 2R$ and $m\le2R$.

**Exact extension period.** Through divided degree $M\ge0$ at fixed rank $n$, use $\bigoplus_{m=0}^{M}\mathcal H_{n,m}$. For odd $\ell$ the action is trivial if $M<\ell$ or $n=1$. In all other odd cases take $t$ least positive with $\ell^t\ge\min(n,M)$. For $\ell=2$ take $t$ least positive with $2^t\ge\min(n,M-1)$, also valid when $M<4$. Then
$$
 \boxed{\quad \text{least }d\ge1\text{ giving identity after base extension to }\mathbf F_{q^d}
 =\operatorname{ord}_{\ell^t}(q).\quad}
$$
In the trivial odd cases the period is one. Indeed compatible extension uses powers of the same lift, giving $A_q^d=A_{q^d}$. For odd coefficients $q^d\not\equiv1\bmod\ell$ is detected first at $m=\ell$ for $n\ge2$, by the weight-one eigenvalue $(q^d)^{-1}$. For $q^d\equiv1\bmod\ell$, the table gives identity through $M$ exactly when $\ell^{v_\ell(q^d-1)}\ge\min(n,M)$ for odd $\ell$, or $2^{v_2(q^d-1)}\ge\min(n,M-1)$ for binary coefficients. This proves the period.

In a common marked model the same tests distinguish $q,q'$ through $M$ exactly when their residues modulo $\ell^t$ differ, outside the trivial odd cases. Use the ratio modulo a sufficiently high $\ell$-power. This compares actual operators. It gives neither separation up to independent conjugations nor persistence in every higher individual degree. The period formulation compares iterates on a single geometric space without choosing any identification across base characteristics.

## 6. Exact controls

* **Sign.** For $n=2,\ell=3,q=2$ write $Nv_1=v_0$. For the substitution conjugator, the normalized action on the letters is diagonal $(1,2)$. On the algebraic fixed part of the tensor square, corrected symmetry selects $v_0^{\otimes2}$ with eigenvalue $1$. Using the raw swap instead selects $v_0\otimes v_1-v_1\otimes v_0$ with eigenvalue $2$. Indeed the invariant equations on coordinates are $a_{01}+a_{10}=a_{11}=0$. A scalar twist on both legs cannot repair the wrong sign.
* **Inversion and extension.** For $n=m=4,\ell=3$, write $E$ for a sum over distinct tensor words, and take $w=-E(0013)-E(0022)+E(0112)$, $v=E(0011)$. Over fields of sizes $4,16,64$, respectively, the changes of $w$ are $-v,+v,0$. The geometric Hom has dimension three. The first two operators have the same Jordan type, so this is also a signed test for using the inverse on the dual.
* **Binary rank boundary.** For $\ell=2,q=5$, degree six has Hom dimension six and difference rank one at $n=5$, dimension ten and difference rank two at $n=6$. The action squares to identity in both cases. There is no detection at degree five in those ranks or at degree six in rank four. For $n=m=4,\ell=2$, the difference rank is one for $q=3$ and zero for $q=9$.

Run the Python replay in the appendix with Python 3.9 or later and assertions enabled. It works directly in orbit words, expanding **all independent parameters** of $U_n$, checking arithmetic conjugation, and taking ranks of stacked linear equations. For constraints $C$ and normalized difference $D$, the rank on the kernel is $\operatorname{rank}[C;D]-\operatorname{rank}C$. The script also checks preservation, square-zero on the indicated kernels and signed vectors. The geometric comparison is the proof above, independent of these finite checks.

## Primary texts checked

* [Achar–Riche, Higher nearby cycles and central sheaves on affine flag varieties, v2](https://arxiv.org/pdf/2305.11696v2), Lemma 2.2, §§2.6, 3.2, 3.7, Examples 3.10–11, Theorem 4.2 and Remark 4.4.
* [Bezrukavnikov–Riche–Rider, Modular affine Hecke category and regular unipotent centralizer, v2](https://arxiv.org/pdf/2005.05583v2), §§3.1, 4.1–4.3, 4.5–4.6, 5.1–5.4, Proposition 3.1, Theorem 5.4, Corollary 9.3, Proposition 9.4 and §9.3.
* [Achar–Riche, Central sheaves on affine flag varieties](https://lmbp.uca.fr/~riche/central.pdf), §§1.2.1.6, 1.3.3, 2.4, 3.2, 3.4, 3.5, 5.3.1–2, 9.5.1–2. The consulted draft has SHA-256 f3a0fea7fc1e015475024c2e1783ecdc056d763d80cff0483f6735c600fd21cc.

## Appendix: executable algebra controls

```python
"""Independent orbit-word controls for split GL_n. Python 3.9+, no packages.
This checks the algebra after transport, not the sheaf-theoretic comparison.
"""
from itertools import combinations_with_replacement as multisets
from math import comb


def rank(rows, p):
    pivots = {}
    for row in rows:
        r = {i: c % p for i, c in row.items() if c % p}
        while r:
            j = min(r)
            if j not in pivots:
                u = pow(r[j], -1, p)
                pivots[j] = {i: u * c % p for i, c in r.items()}
                break
            f = r[j]
            for i, c in pivots[j].items():
                v = (r.get(i, 0) - f*c) % p
                if v:
                    r[i] = v
                else:
                    r.pop(i, None)
    return len(pivots)


def matrices(n, m, p, q):
    # v_i = x^(n-1-i). Tensor coordinates are coefficients per distinct word.
    words = list(multisets(range(n), m))
    pos = {w: i for i, w in enumerate(words)}
    # Expand S_q(v_j) = ((1+x)^q - 1)^(n-1-j) modulo x^n.
    power = [1] + [0]*(n-1)
    S = [{} for _ in range(n)]
    for j in reversed(range(n)):
        for i, c in enumerate(reversed(power)):
            if c:
                S[i][j] = c
        power = [sum(power[d-a]*comb(q, a) for a in range(1, d+1)) % p
                 for d in range(n)]
    assert S[0][0] == pow(q, n-1, p)
    # Check arithmetic conjugation on the individual letters.
    for i in range(n):
        for j in range(n):
            lhs = S[i].get(j, 0) + S[i].get(j-1, 0)
            rhs = sum(comb(q, h-i)*S[h].get(j, 0) for h in range(i, n))
            assert (lhs-rhs) % p == 0

    # Fix an output word and enumerate input letters independently.
    # A row in an orbit-sum basis counts all contributing words once.
    constraints, diff = [], []
    scale = pow(S[0][0], -m, p)
    for row, w in enumerate(words):
        # All formal parameters of I + sum_{i>=1} t_i N^i are independent.
        acc = {((), ()): 1}
        for i in w:
            nxt = {}
            for (u, mon), v in acc.items():
                for j in range(i, n):
                    key = (tuple(sorted(u+(j,))),
                           tuple(sorted(mon+(j-i,))) if j != i else mon)
                    nxt[key] = (nxt.get(key, 0) + v) % p
            acc = {h: v for h, v in nxt.items() if v}
        pol = {}
        for (u, mon), v in acc.items():
            if mon:
                pol.setdefault(mon, {})[pos[u]] = v
        constraints.extend(pol.values())

        terms = {(): scale}
        for i in w:
            next_terms = {}
            for u, v in terms.items():
                for j, c in S[i].items():
                    key = tuple(sorted(u+(j,)))
                    next_terms[key] = (next_terms.get(key, 0)+v*c) % p
            terms = next_terms
        f = {pos[u]: v for u, v in terms.items()}
        f[row] = (f.get(row, 0)-1) % p
        diff.append({j: v for j, v in f.items() if v})
    return pos, constraints, diff


def case(n, m, p, q, expected_rank, pair=None):
    pos, C, F = matrices(n, m, p, q)
    r = rank(C, p)
    h = len(pos) - r
    def compose(rows):
        for row in rows:
            out = {}
            for j, v in row.items():
                for i, c in F[j].items():
                    out[i] = (out.get(i, 0)+v*c) % p
            yield out
    assert rank(C+list(compose(C)), p) == r
    delta = rank(C+F, p) - r
    assert delta == expected_rank
    assert rank(C+list(compose(F)), p) == r  # square-zero on the kernel
    if pair:
        w, coeff, v = pair
        vec = {pos[tuple(map(int, s))]: c % p for s, c in w.items()}
        col = pos[tuple(map(int, v))]
        def test(rows):
            return [sum(c*vec.get(i, 0) for i, c in z.items()) % p for z in rows]
        assert not any(test(C)) and all(row.get(col, 0) == 0 for row in C+F)
        assert test(F) == [coeff % p if i == col else 0 for i in range(len(pos))]
    print((n,m,p,q), "dimension", h, "difference rank", delta)


def sign_test():
    # (n,m,p,q)=(2,2,3,2). Basis 00,01,10,11. All matrices row by row.
    # t, t^2 coefficients of (1+tN)^tensor 2 minus identity.
    C = [{1:1,2:1}, {3:1}, {3:1}, {3:1}]
    P = [1, 2, 2, 1]  # normalized arithmetic action
    for sign, ev in [(1, 1), (-1, 2)]:
        constraints = C + [{1:1, 2:-sign}] + ([] if sign==1 else [{0:1},{3:1}])
        assert rank(constraints, 3) == 3
        assert rank(constraints+[{i:a-ev} for i,a in enumerate(P)], 3) == 3
    print("GL2 corrected, raw eigenvalues 1, 2")


if __name__ == "__main__":
    sign_test()
    ternary = {"0013": -1, "0022": -1, "0112": 1}
    for q in [4, 16, 64]:
        case(4, 4, 3, q, int(q!=64), (ternary, 2*((q-1)//3), "0011"))
    case(4, 3, 3, 4, 0)
    case(3, 4, 3, 4, 0)
    binary = dict.fromkeys(("000114", "000123", "000222", "001113", "001122"), 1)
    for n in [5,6]:
        case(n, 5, 2, 5, 0)
        case(n, 6, 2, 5, 2 if n==6 else 1, (binary, 1, "000111"))
        case(n, 6, 2, 25, 0)
    case(4, 6, 2, 5, 0)
    case(4, 4, 2, 3, 1)
    case(4, 4, 2, 9, 0)
```
