# Reverse type-A descent when the splitting degree has at most one factor of 2

**Review draft, 30 December.** This is a conditional extension of the construction in [Neon's reverse descent, §4.2](https://github.com/jawest/langlands-atg/blob/1a24cb3d56e7eab92efff940bd35536386a2d2fd/research/reductive-reciprocity/REVERSE-MIXED-PARITY-DESCENT.md), with the trace condition discharged by the [reviewed cycle-trace lemma](CONNECTED-CYCLE-TRACE.md). The claimed new arithmetic scope is a splitting field of degree twice an odd integer, with connected dual center (more generally odd component group). The argument below needs independent review, particularly the twisted inert-square comparison.

## Proposed theorem

Retain the hypotheses of the reverse mixed-parity problem: a totally real F, connected reductive H with adjoint group a product of restrictions of scalars of split PGL groups from totally real fields, a cuspidal L-algebraic π_H, derived-tempered at infinity, and the fixed ambient lift with connected absolutely projectively irreducible projective monodromies. Use the classical interpretation of the pinned gln weak/strong statements, the same classical restriction, torus and auxiliary-CM inputs as in the cited construction. Write C=Z(Ĥ), G=Gal(F_H/F), where F_H splits the relevant root and torus data. Suppose:

* a Sylow 2-subgroup of G has order at most 2;
* the component group π₀(C) has odd order (in particular, H_der simply connected makes C connected).

Then the conditional reverse construction has no further mixed-parity or weak-approximation obstruction: it gives a geometric Ĥ-valued L-parameter matching on density one (weak GL tier), and under the strong finite WD and restriction-defined packet inputs, matching at every finite place, including the full nilpotent operator. The exact weak ambiguity on the fixed projective locus is the cyclically trivial subgroup Sha¹_ω(G,C); the strong ambiguity is its subgroup satisfying the simultaneous local WD self-twist comparisons. No enhanced-packet correspondence or uniqueness beyond that kernel is asserted.

The odd-degree part was already proved without the odd component-group restriction. The new part here is v₂(|G|)=1.

## 1. Remove the first obstruction

For an admissible quadratic CM extension E/F, disjoint from F_H, the cited construction produces a geometric parameter φ_E and a proposed lift of the other coset. The first obstruction [c] lies in H¹(G,C), is killed by 2 (compare conjugation twice), and is trivial on all cyclic subgroups (twisted central cancellation, fixed-point surjectivity of Q̂₁ → R̂, and the connected cycle-trace theorem).

Let P be a Sylow 2-subgroup. Since P is cyclic, res_P[c]=0. The restriction–corestriction identity in abelian group cohomology gives [G:P][c]=0. This index is odd. As 2[c]=0, we have [c]=0. This works for arbitrary C and in fact for any cyclic Sylow 2-subgroup.

Now adjust the chosen lift T so that conjugation agrees on Γ_E. The remaining defect z₀ = T²φ_E(s²)⁻¹ is in C^G. It must be made a square in C^G.

## 2. Twisted inert square at an involution of G

Suppose P=<θ> has order two; choose a good prime v inert in E, split in a second admissible auxiliary CM field E₂, and with Frobenius θ in G (the data specify a positive-density conjugacy class of the finite quotient). Choose it so that all cycle-product traces needed for the square are nonzero. The connected cycle-trace lemma gives simultaneous density-one nonvanishing of the traces of return products and their positive powers within this Frobenius class; in particular for g² where g maps to θ, the G-action is trivial.

Define the provisional set-theoretic map on Γ_F by φ̃|Γ_E=φ_E and φ̃(sg)=Tφ_E(g) for g∈Γ_E (with the evident L-group components). Since T implements the conjugation action, the failure of multiplicativity on two elements outside Γ_E is exactly the central element z₀, invariant under the full G-action. Thus φ̃(g)²=z₀φ_E(g²).

At the chosen v, the projective semisimple class of φ̃(Frob_v) matches that of t(π_H,v), by matching at a degree-one prime of E₂. Lift a projective conjugator to Ĥ; after conjugation, write the first element as u·t with u∈C and t the prescribed Satake element in the L-group (Frobenius component θ). Squaring gives (u·θ(u))t². The powered class of φ_E(Frob_v²) matches t² by the unramified comparison over E. Since θ²=1, the square has trivial action on all Ĥ coordinates, so ordinary central cancellation applies to it: the simultaneous nonzero traces of the GL coordinates of t² force
    z₀ = u θ(u).
Care is needed here with Frobenius-semisimplification: work with the semisimple parts in the finite-action L-group, whose powers agree with the semisimple parts of powers; the central defect is semisimple.

In other words, the defect lies in the image of the involution norm C → C^P.

## 3. Square-root lemma and transfer

For a connected algebraic torus A and an involution θ, the image of x↦xθ(x) is a connected subtorus of (A^θ)^0. Every element of this image is a square in A^θ (the square map is onto on connected tori).

More generally if A is diagonalizable and π₀(A) has odd order, the quotient of the norm image by the image of A⁰ has odd exponent. Its image in A^θ/(A^θ)², an exponent-two group, is zero, since the latter kills the connected image. Thus every involution norm is still a square in A^θ.

Apply this to z₀ ∈ C^G. Choose v∈C^P with v²=z₀. The multiplicative norm over left cosets of P in G is defined for P-fixed v:
    w=∏_{gP∈G/P} g(v) ∈ C^G,
    w²=z₀^[G:P].
As the index is odd, write it as 2k+1; then (w z₀^−k)²=z₀. This kills the defect even if C^G is disconnected. The trivial P case is the previous odd-degree argument.

Consequently the parameter extends geometrically across every admissible auxiliary quadratic CM extension as in the cited proof.

## 4. Patch after extension (no odd-order restriction here)

The patching formula used in the odd-degree case actually needs no assumption of odd order once every individual extension exists. For any abelian G-module C and V=C₂×C₂ acting trivially, every cocycle on G×V is uniquely a product of its two restrictions: the restriction to V is a homomorphism V→C^G, by the relation between commuting factors; coboundaries affect only the restriction to G. Hence
    H¹(G×V,C) ≅ H¹(G,C) ⊕ Hom(V,C^G[2]).
This decomposition is canonical even if H¹(G,C) has 2-torsion. It should not be called an odd/even-primary decomposition in this generality.

With E_a,E_b linearly disjoint from F_H, the ratio class of the two extended parameters is in this group (vanishes on Γ_{F_HE_aE_b} by split-place central cancellation). Twisted Satake comparison on the elements (θ,1), together with the reviewed cycle-trace lemma and H¹ injectivity, places its G-restriction in Sha¹_ω(G,C), without regard to order. Absorb that restriction in the second parameter as a central twist; it is locally a coboundary at every cyclic decomposition group. Split the V-part into its two quadratic characters and patch using any number of independent E's exactly as in the existing density-one proof.

For the all-finite-place comparison, choose the first E split at the finite set of noncyclic decomposition places of F_H/F, retaining admissibility and independence. The resulting canonical patch differs from the first extended parameter only by its own quadratic character, trivial at those places. For every other place v choose a third E split at v; the difference class is a cyclically trivial G-class times a character of Gal(E/F), hence trivial locally there. Apply the stated simultaneous WD comparison from each auxiliary extension. This proves existence, not extra uniqueness.

## 5. Boundary: component-group hypothesis cannot simply be dropped

For the abstract finite diagonalizable coefficient module A=(Z/4)² (additive notation), let θ(a,b)=(a+2b,b), an involution. The invariant subgroup is {(a,b): b even}. Take z=(0,2). Then z is invariant, is a square (twice (0,1)) in A, and is an involution norm: (1,1)+θ(1,1)=(1,1)+(3,1)=(0,2). But twice every invariant has second coordinate zero, so z∉2A^θ.

This is a finite counterexample to the bare square-root inference, not an actual Langlands parameter and not a counterexample to reciprocity. The arithmetic structure of C may further constrain such examples. The cyclic Sylow group of order four and larger even splitting degrees are not covered by this argument; their norm and global descent problems remain to be attacked separately.

## Review checklist

1. Verify the twisted inert-square identity, including the choice of compatible lifts and semisimple Jordan parts, when the G-action is an involution on all coordinates. CT must cover the traces of t², which are powers of, or individual, return products.
2. Confirm that the full central ratio really factors through G×V, and the splitting of H¹ works also for two-primary G-classes. In particular no use of an odd/even primary distinction survives in the patch.
3. Check that a torus with odd component group satisfies the norm lemma exactly, and verify the finite boundary example. Investigate whether the structure of centers of the relevant type-A groups rules out the boundary example.
4. Scope strong statements to restriction-defined local packets unless a conventional LLC comparison is independently available. No Lean verification of the global argument is claimed.


## 6. New boundary for cyclic Sylow order four (connected center)

The following exact counterexample rules out a tempting extension of §3 even for a connected torus: requiring the invariant defect to lie in the image of every two-term norm associated to a power of the generator does **not** imply it is a square in the fixed group.

Let $C=(k^\times)^4$ over an algebraically closed field of characteristic zero, and let the generator $\theta$ of $P=C_4$ act by
$$
\theta(t,s,a,b)=(ta,s^{-1}a,b,a^{-1}).
$$
Then $\theta^2(t,s,a,b)=(tab,sb/a,a^{-1},b^{-1})$, and $\theta^4=1$ with $\theta^2\ne1$.

Take $z=(-1,-1,1,1)$. It is fixed by $\theta$. For $u=(1,1,-1,-1)$, we have $\theta(u)=(-1,-1,-1,-1)$, so $u\theta(u)=z$. For $v=(i,i,1,1)$ with $i^2=-1$, $\theta^2(v)=v$, and $v\theta^2(v)=z$. Thus both relevant two-term norm tests pass, and $z$ is a square in $C$. (The remaining generator $\theta^3$ has the same norm image as $\theta$.)

But a fixed point satisfies $ta=t$, hence $a=1$, and then $b=1$ and $s=s^{-1}$. Consequently
$$
C^P=\{(t,\pm1,1,1):t\in k^\times\},
$$
whose squares all have second coordinate $+1$. Hence $z\notin(C^P)^2$.

The exponent matrix is the integral matrix
$
\begin{pmatrix}
1&0&1&0\\0&-1&1&0\\0&0&0&1\\0&0&-1&0
\end{pmatrix}.
$
Its fourth power, invariance of the displayed defect and both norm identities were checked independently by exact integer arithmetic. This is a **connected-torus proof-method obstruction** for $C_4$, not a counterexample to reciprocity or to the existence of a compatible global parameter. The actual arithmetic construction could force additional conditions beyond the two-term norm tests. Finding and using such conditions is now a concrete goal for the cyclic order-four case.
