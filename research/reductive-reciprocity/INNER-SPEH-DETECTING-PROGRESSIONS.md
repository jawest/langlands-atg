# Which arithmetic progressions detect integral companions?

**Draft for review.** Keep the fixed modular seed, arithmetic inputs and meaning of integral companionship of the [parity criterion](jl-parity-criterion/jl-parity-criterion.pdf). We compare one Frobenius at a time, on **one pair of fixed stable lattices**. The distinction between a large set of primes and the right set of primes is sharp here.

* Almost all primes splitting completely in **any** fixed finite extension of $\mathbf Q$ suffice. The comparison then holds element by element on the **original** lattices, not merely on a replacement pair.
* Among reduced progressions $p\equiv a\bmod M$, the exact universal test is
$$
              a\equiv1\pmod {M_*},\qquad
              M_*=2^{\min(v_2(M),3)}3^{v_3(M)}.
$$
More generally, a nonempty union of reduced classes for a single modulus works exactly when it contains such a class.
* One fixed pair of noncompanions in dimension eight agrees on **every good prime outside** $p\equiv1\bmod 8\cdot 3^n$, for each $n\ge1$. The lattices may change with $n$, not with the prime.

Here a test works if, for every allowed pair of realizations and every fixed pair of stable lattices, agreement on a subset of relative natural density one forces integral conjugacy for every group element on those lattices. Positive statements hold for every length $k\ge3$. The converse is universal over the family, allowing finite coefficient extension; it does not assert a counterexample at every length or over every coefficient field. A single progression has positive density, so relative density one on a finite union implies the same on each constituent.

**Example.** Modulo 24 the class 1 alone suffices, while the other seven classes together do not. Modulo 5, *any* reduced class suffices. The reason is not the sizes of the sets but the intersection of the comparison field with the cyclotomic field.

## 1. Why comparison on an open subgroup is enough

Use the full absolute Galois group, so the auxiliary field need not be unramified outside the seed's set. Write $\Gamma$ for the compact joint matrix image of $V,V'$. The subset admitting an integral intertwiner on the fixed lattices is closed by compactness of the lattice isomorphisms and invariant under conjugation.

Suppose this subset contains an open subgroup of $\Gamma$. Choose $N>0$ such that all $N$th powers lie in that subgroup, using its finite-index normal core. If the common graded eigenvalues of $V(g),V'(g)$ have pairwise distinct $N$th powers, polynomial interpolation gives **the same** $f$ over an algebraic closure with
$$
   V(g)=f(V(g)^N),\qquad V'(g)=f(V'(g)^N).
$$
Indeed both matrices then have simple spectrum. An integral intertwiner for the powers is already one for the original matrices. No integrality of the polynomial is needed.

Such $g$ are dense even in each open coset. Write $R$ for the seed plane and $\varepsilon$ for the cyclotomic character. First make the two seed eigenvalues have distinct $N$th powers. Multiply on the left by deep powers of a special unipotent, or a conjugate, with seed image $I+tH$ and cyclotomic value one. If $R(g)$ is scalar first make it nonscalar this way. Then choose $H$ with $\mathrm{tr}(HR(g))\ne0$, possible since these conjugates span the trace-free plane endomorphisms (parity criterion, §2). The determinant stays fixed and the trace is nonconstant affine in $t$. A ratio in $\mu_N$ would give only finitely many trace-square values. Avoid them using integer multiples of any specified positive exponent.

Second, multiply by deep powers of the element $s$ with scalar seed image and $\varepsilon(s)$ of infinite order. This preserves the seed ratio and avoids all remaining collisions between different twists, since each would specify one of finitely many values for a nonzero power of $\varepsilon(g)$. All perturbations can be taken in the given open neighborhood of the identity. Closedness proves the assertion.

For a finite extension take its normal closure. If comparison failed at an element above the identity of its Galois group, it would fail on an entire conjugacy class in a finite joint quotient refining this extension. Chebotarev would give positive relative density of failures among completely split primes. Hence comparison holds on the image of the splitting subgroup, which is open. This also proves the contrapositive: for any failing lattice pair and **every** finite extension, one finite precision detects failure at positive relative density among its split primes. The precision may depend on the extension and the lattices.

In fact one can choose a detecting set of density zero. In the absolute Galois group choose a countable basis of open sets in the splitting subgroup and one good prime whose Frobenius class meets each set. By Chebotarev the $i$th prime can be chosen increasing and larger than $2^i$. Agreement at all of these primes suffices by closedness and conjugacy invariance.

## 2. Why only eight and powers of three matter

Let $K$ be the field cut out by the joint image. Then
$$
                 K\cap\mathbf Q(\zeta_M)=\mathbf Q(\zeta_{M_*}).
$$
To see this, consider inertia in the finite abelian intersection quotient.

* At $5,17$ the prescribed inertia is unipotent, with finite quotients of 3-power order. In an abelian quotient the tame relation also forces its order to divide $p-1$, prime to three at both places.
* At two the prescribed monodromy is zero. On inertia both representations are sums of the same finite dihedral seed action (twists are unramified). The joint inertia therefore has abelian image of exponent at most two. Every quadratic character of $\mathbf Z_2^\times$ factors modulo eight, since $1+8\mathbf Z_2$ consists of squares.
* No other finite prime except three can ramify.

Equivalently, in the product decomposition of the cyclotomic Galois group all factors away from two and three act trivially on the intersection, and the factor at two acts through reduction modulo eight.

For the reverse inclusion, the graded actions on $R$ and $R(1)$ recover $R$ and $\varepsilon$. Thus $K$ contains all three-power roots of unity and the residual dihedral seed field. By [§2 of the main paper](jl-monodromy/jl-monodromy.pdf) the latter contains $\sqrt 3$ and $\sqrt{-2}$. Together with $\sqrt{-3}$ from the third roots of unity this gives $i$ and $\sqrt 2$, hence $\zeta_8$. This proves equality, and by Kronecker–Weber the maximal abelian subextension of $K$ is exactly
$
                 C=\mathbf Q(\zeta_8,\mu_{3^\infty}).
$

If $a=1\bmod M_*$, its cyclotomic automorphism fixes the intersection. It thus has a lift acting trivially on $K$. Consequently the image in $\Gamma$ of the entire cyclotomic fibre over $a$ is the same open subgroup as for the identity fibre. Apply finite Chebotarev as above to that fibre and then §1. The parity criterion now applies, including its distinction between elementwise conjugacy on the original lattices and simultaneous local conjugacy on suitable lattices.

## 3. A single pair that evades the other progressions

**Construction.** Start with the split parity action of [the main paper, §8](jl-monodromy/jl-monodromy.pdf), $k=4$. The positive entries after factoring out the graded action are $X:0\to2$ and $Y:1\to3$. Write $W=\mathrm{Ad}^0 R$. Choose nonzero classes with integral cocycle representatives
$$
       z\in Z^1(G,\mathbf Q_3(3)),\qquad
       w\in Z^1(G,W(3))
$$
over the indicated scalar field and the seed field $E_0$, respectively. Here $G=G_{\mathbf Q,S}$ as in the paper. The first group of classes has dimension one (§8); the second has dimension at least one by global Euler characteristic, as complex conjugation on $W(3)$ has a one-dimensional minus space. Integral representatives follow by scaling compact images. Enlarge $E_0$ first to contain the fourth roots of unity. In an unramified quadratic extension $E/E_0$ take a unit $t$ with residue outside the smaller residue field.

Add one entry at $0\to3$, respectively
$$
                         Z_\pm=zI\pm t w .
$$
This gives representations because products of the three positive positions vanish. At $2,5,17$ the new class is locally zero by the weight-three local vanishing of the main paper (§8 and the scalar local duality calculation). At three every class in $\mathrm{End}(R)(3)$ is crystalline: the weights in the paper's convention lie between two and four, the dual twisted by one has no invariants, and the local Euler and Bloch–Kato dimensions agree. Square-zero multiplication makes the $B_{\rm cris}$ change of basis removing this top class independent of the other entries. Thus the entire action is crystalline; exactness of $D_{\rm cris}$ gives the same Frobenius semisimplification. Elsewhere the action is unramified and Frobenius semisimplification is unchanged. Thus these are genuine realizations with the prescribed strings under the same arithmetic inputs.

The two global classes cannot be isomorphic. The filtration is unique, its graded automorphisms are scalar, and a filtration change preserving the zero adjacent entries has zero adjacent blocks (there are no intertwiners between distinct twists). The top classes would have to be proportional, but their nonzero scalar parts coincide and their nonzero trace-free parts have opposite signs. By the all-split-adjacent case of the parity theorem they are not integral companions on any lattices.

**Choose lattices, not new representations.** Start with the same seed lattice in each slot. Clear the denominators of $X,Y$ once by rescaling their targets, and choose the integral top representatives afterwards. For cutoff $n\ge1$ enlarge both odd-slot lattices by $3^{-n}$ on each side. The two even-distance arrows are unchanged in adapted coordinates, while the top entries become $3^n(zI\pm tw)$.

**Away from the cyclotomic identity.** Let $e=\varepsilon(g)$ and $v_3(1-e)<n$. Multiply all odd slots by $-1$. The remaining top difference is $2\cdot3^n z(g)I$, removable by a scalar top shear with denominator $1-e^3$. This is integral: for $e=-1\bmod3$ the denominator is a unit, and for $e=1\bmod3$ its valuation is $v_3(1-e)+1\le n$.

**Near the identity with noncentral residual seed.** Suppose $e=1\bmod3$ and $\bar R(g)$ is noncentral in the residual dihedral group. Its eigenvalues are distinct in the residue field of $E_0$. Choose an integral eigenbasis over $E_0$ by lifting the simple roots and using their projectors. On each of the three positive positions remove components crossing between eigenlines: the differences of the corresponding graded eigenvalues are units and no products of positive positions occur. The remaining entries at distance two are identical. Each top reading has form $3^n(u\pm tv)$ with $u,v\in E_0$. The residue choice gives
$$
                      |u+tv|=|u-tv|=\max(|u|,|v|).
$$
So on each eigenline independently an odd-slot unit scaling carries one reading to the other, using one at common zeros. This preserves the distance-two entries. The basis changes can depend on $g$ but the lattices do not.

**Which primes are left?** By §2 of the main paper, the quadratic subfields of the residual dihedral field have radicands $3,-2,-6$. For $p=1\bmod3$ we have $(3/p)=(-1/p)$ by quadratic reciprocity. Thus $(3/p)$ and $(-2/p)$ are both $+1$ exactly for $p=1\bmod8$. Their common kernel in the dihedral group is its center. Hence the two comparisons cover every good prime outside
$$
                         p\equiv1\pmod{8\cdot3^n}.
$$
If a union contains no detecting class, take $n\ge\max(1,v_3(M))$. Every prime in the union is outside this last progression. This proves necessity. The omitted set has density $1/(8\cdot3^{n-1})$, tending to zero. There is no single fixed lattice pair that passes on all of these increasing sets.

## 4. Any finite abelian extension

Let $F/\mathbf Q$ be finite abelian, $F_0=F\cap C$, and $A$ a nonempty subset of $\mathrm{Gal}(F/\mathbf Q)$. Among good primes unramified in $F$, the condition $\mathrm{Frob}_p\in A$ is a universal test precisely when
$
                  A\cap\mathrm{Gal}(F/F_0)\ne\varnothing .
$
Indeed $K\cap F=F_0$ for every pair. A member fixing $F_0$ therefore gives an open subgroup as in §2. Conversely choose $n\ge1$ so $F_0$ is contained in $\mathbf Q(\zeta_{8\cdot3^n})$. If no member fixes $F_0$, no selected prime can be $1$ modulo $8\cdot3^n$. The same fixed pair from §3 works.

The obstruction uses dimension eight, not a claim about arbitrary automorphic representations or a positive-density form of strong multiplicity one. The comparison is integral similarity, not equality of traces: the two graded actions were identical from the start.
