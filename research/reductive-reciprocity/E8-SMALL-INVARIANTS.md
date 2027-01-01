# Small invariants lift even at a full dihedral place

**Proposed alternative proof for review.** The [mixed reflection argument](E8-MIXED-REFLECTION-TOWERS.md) can be tested without specializing through a changing finite packet. The key is to ask for a nonzero binary test **near the identity in the invariant quotient**, not for a specified Whittaker smoothing matrix on the long polygon. A local root then lifts every invariant in its support, even in residue characteristic $2$ or $p$.

The local power calculation is elementary. The distribution argument uses the two wave-front statements of XXII. The global consequence uses the singleton reduction and the archimedean path comparison of the linked draft. All manuscript inputs are conditional. No numerical phase formula for arbitrary prescribed tests is deduced.

## 1. Use the binary comparison twice, over different fields

Let $G$ be split $E_8$, $L/F$ dihedral of order $2p$ for an odd prime $p$, $B/F$ its quadratic orientation field and $K=L^i$ a reflection field. Start with an **occurring** full bounded ordinary position $q$ over $F$. Choose a common cut on $F$, including infinity and at least one finite place, and take all places above it for every comparison. Enlarge first as needed.

* The **supply** comparison is the repeat with edge $B$ and ground $F$. By [XXII, mixed identity](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L134730-L134765), the pinned upper tensor has a nonzero period for some sector: the positive lower cut square gives a strict descent, and the pin products can be separated. Keep this sector on both sides of that repeat, with identical charts.
* The **obstruction** comparison is the repeat with edge $L$ and ground $K$. If the pinned count on $K$ is zero, the singleton coefficient is zero for every regular test. The [fixed-cut argument](E8-FIXED-CUT-VANISHING.md) kills the first period in the cross comparison on $L/F$.

To contradict absence it suffices to get a nonzero cross tensor on $L/F$. For this we will carry the scalar orbital functions from the supply comparison to the cross comparison. The two have the same ground, orientation character and ground parameter. This is not a comparison of upper packets.

## 2. Force arbitrarily small finite invariants without losing the binary period

Fix in each finite cut slot a compact open neighborhood $\Omega_v$ of the identity class in the binary invariant quotient. It can be as small as desired. We claim that a product of regular binary tests with invariant supports inside these neighborhoods can have nonzero selected value.

First work with the **selected spectral sum**, defined independently of any geometric matching for singular inputs. Take the nonzero period from §1, with the outside spherical vectors fixed. At the archimedean cut blocks prescribe positive rank-one evaluations on the relative form spaces using [regular access](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130095-L130111). Choose the vectors and packet labels from a pure tensor on which the period is nonzero. At each finite cut block use the normalized subgroup idempotent $e_{J_v}$ for a compact open subgroup so small that it fixes the chosen local vector and its entire support maps into $\Omega_v$. Here the group is the local edge group of the binary comparison, not the vertex group.

The resulting selected value is positive. In fact on each finite block the operator is orthogonal projection onto the fixed vectors. Expand it in an orthonormal basis of that finite-dimensional space. Together with the archimedean prescriptions this gives a sum of squared absolute values with positive weights, not all zero. The same smooth period expansion and uniform finite lists used in [XXII, proof of Proposition 246.7](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130887-L130968) apply. No trace identity on an idempotent with singular support is being assumed.

Now regularize the finite slots **one at a time**. Freeze all other factors. The selected value is a distribution $D$ in the remaining slot, bi-invariant under the two vertex groups and finite under the Bernstein center. Indeed it is a finite linear combination of relative matrix distributions from a fixed finite list of irreducibles, even when the test level changes. It is nonzero on the current idempotent. Let $c$ denote the invariant map. Put
$$
                 D_\Omega(f)=D((1_{\Omega_v}\circ c)f).
$$
This is still nonzero on the idempotent and is still bi-invariant. The cutoff is locally constant. It therefore adds no wave-front directions: locally the distribution is either unchanged or zero. Use [nilpotent wave front](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L129944-L129961) on $D$ **before the cutoff**, and [regular determination](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130021-L130094) on $D_\Omega$ **after it**. The latter needs nilpotent wave front, not center finiteness of the cut distribution. We do not claim the cutoff commutes with the Bernstein center.

Consequently some regular test has nonzero $D_\Omega$ value. Multiply the test by the cutoff and replace this one idempotent. The full value is still nonzero. Positivity is no longer needed: at the next slot, nonvanishing on its still unchanged idempotent is enough. Induction proves the claim. [Normalization](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L126192-L126213) preserves the relative distributions and the invariant support.

This step does not claim that all relative matrices can be prescribed arbitrarily near the identity, or that relative characters are locally integrable.

## 3. Uniform lifting on the invariant quotient

Let $k=F_v$ be nonarchimedean, $l=B\otimes_F k$ quadratic étale, with involution $\tau$. A neutral binary label $x\in G(l)$ has geometric return
$$
                       h=x\,\tau(x)^{-1},\qquad \tau(h)=h^{-1}.
$$
We read $h$ in both components in the split case. We want to preserve its invariant on the longer circle. The natural repetition of the two labels would give $h^p$, which is generally wrong.

Let $r$ be the residue characteristic and normalize the valuation by $v(r)=1$. Take $c_0>1/(r-1)$. Choose $\Omega_v$ so small that for every regular semisimple return over it, every root value $\alpha(h)$ satisfies
$$
                 v(\alpha(h)-1)> c_0+v(2p).
$$
This is a condition on the invariant, not on the size of the matrix $h$ in a particular basis. Indeed, the characteristic polynomial of the adjoint representation is a function on the quotient, unchanged under inversion. At the identity all its roots equal one. For a monic polynomial translated by one, requiring the coefficient of $X^{n-j}$ to have valuation greater than $j(c_0+v(2p))$ for all $j>0$ forces every root into that ball by the ultrametric inequality. Shrink to a compact open neighborhood inside these conditions.

The torus $T=Z_G(h)$ is stable under $\tau$ because $h$ and its inverse have the same centralizer. Over a splitting field define $a\in T$ by
$$
             \chi(a)=\exp\left(\frac{\log\chi(h)}{2p}\right)
                        \quad\text{for every }\chi\in X^*(T).
$$
The roots generate the full character lattice for $E_8$, so the stated bound holds for every character. On these balls logarithm and exponential are inverse homomorphisms and the displayed values are compatible with products and Galois action. Thus $a\in T(l)$, $\tau(a)=a^{-1}$ and $a^{2p}=h$. For split $l$ this means the two components are inverse. There is no need for a single rational splitting field of all tori or a global choice of roots.

Assign $a$ to each odd edge and $\tau(a)$ to each even edge in the alternating circuit convention. Rotation preserves parity and a reflection interchanges it. Hence this is a descended tuple, including when the whole local decomposition group is dihedral: it is induced from the orientation algebra, not chosen independently on the sheets. By [the circuit formula](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123662-L123707) its return is
$$
                  (a\,\tau(a)^{-1})^p=a^{2p}=h .
$$
It is regular and has exactly the desired invariant. As a finite label check, alternating the two right reflections visits all edges and gives exponent $2p$ for each of the 1,454 ordered pairs of distinct reflections across $p=3,5,7,11,13,17,19,23$. This proof is specific to the neutral finite charts available here. It neither requires nor implies global surjectivity of a norm.

## 4. From pointwise lifts to one regular response

Apply §2 with the neighborhoods of §3. For each finite slot let $O$ be the binary scalar orbital function of the resulting regular test. Its support is compact on the regular quotient. At identity marking take the split lift, so [the orbital phase is one](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L124136-L124144). Every invariant where $O$ is nonzero has a binary orbit and therefore a long orbit by §3.

At each such long orbit a nonnegative regular bump nonzero at a point has strictly positive scalar orbital integral there. The scalar orbital functions are locally constant on the regular quotient. Since $O$ is locally constant with compact support, finitely many such bumps suffice. On a disjoint compact-open refinement multiply each bump by the pullback of $O$ divided by its own scalar orbital function on that piece, zero elsewhere. The sum has scalar orbital function $O$. The quotient already includes the discriminant and orbit measures. No equality of orbit counts, stabilizer masses or Jacobians under the power map is required. Normalize separately.

Use the same split auxiliary torus, pinning, trace characters, orientation twist and ground parameter for both polygons. At identity marking the geometric central character is trivial; the spectral character includes the orientation correction, making the [central average](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130722-L130761) the same. At cut places the matching denominator is one. By [regular matching](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L126255-L126313) use the same constant-order gauged output on the common fibre. Rebuild higher jets separately. Thus the finite scalar responses at motion one agree in the singleton comparison, up to the same harmless choices of nonzero normalization. The argument uses the **same** locally twisted problem on both sides. It does not replace that problem by an untwisted stable trace when orientation is nontrivial.

At reversing infinite places use the [path comparison](E8-REFLECTION-LOCAL-TEST.md). At split infinite places both diagrams contract by alternating multiplication to ordinary conjugacy, realizing the same scalar orbital input using compact bumps of integral one in the free coordinates. Use the same endpoint sectors, globalizing as in [the mixed report](E8-MIXED-REFLECTION-TOWERS.md). Apply the singleton identity after restoration of the selectors on each ground. The supply comparison is nonzero, so the cross comparison is nonzero, contradicting §1 in the absence case.

**Scope of the proposed shortcut.** This replaces the finite specialization route for support of an existing full position, even when the local image is all of $D_{2p}$ and the parameter has nonzero monodromy. It still requires the selected comparison, the motion-one identification, and the binary mixed-period input. It proves no numerical Gram identity and does not supply a source from arbitrary Galois data. The main independent check is the passage from normalized scalar orbital functions to the same identity-marking spectral response for two different polygons. The argument never compares nonidentity markings.
