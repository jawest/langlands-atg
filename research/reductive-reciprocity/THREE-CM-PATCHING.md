# Three-CM patching before descent: a proposed general nonsplit reverse type-A argument

**Review draft, 30 December.** Rather than killing the individual quadratic-descent obstructions for $C=Z(\widehat H)$, patch the already constructed parameters over three distinct quadratic CM extensions directly. This is a candidate extension of [reverse mixed-parity descent, §4.2](https://github.com/jawest/langlands-atg/blob/1a24cb3d56e7eab92efff940bd35536386a2d2fd/research/reductive-reciprocity/REVERSE-MIXED-PARITY-DESCENT.md). It has not yet been independently refereed or formalized in Lean.

## Proposed theorem and exact inputs

Retain the nonsplit type-A reverse setup of the cited note: $F$ totally real, $H$ connected reductive with adjoint group a product of restrictions of scalars of split PGL groups from totally real fields, an L-algebraic cuspidal $\pi_H$ tempered on the derived group at infinity, and a fixed ambient cuspidal lift whose projective monodromies are connected and absolutely projectively irreducible. Write $G=\mathrm{Gal}(F_H/F)$ for the finite group splitting the relevant root and torus data and $C=Z(\widehat H)$, with $G$-action.

Assume the classical weak GL reciprocity interpretation of pinned gln, classical algebraic torus reciprocity and the auxiliary-CM and ambient restriction construction of the cited notes. In particular, the **pre-descent** construction for every admissible CM extension $E/F$ produces an actual geometric $L$-parameter $\phi_E$ over $E$, whose adjoint projection is literally the restriction of the same normalized global adjoint parameter $\beta$, and whose semisimple class at each good place over an $F$-prime splitting in $E$ agrees with the ambient Satake datum of $\pi_H$. For the strong finite tier assume the corresponding full local WD comparison at split places, as a restriction-defined packet statement in general.

Under these precise inputs, the proposed conclusion is **reverse existence for arbitrary finite splitting group $G$ and arbitrary dual center $C$**, without any weak approximation assumption. Weak matching is on density one; with the strong finite input, match at every finite place retaining monodromy. The exact weak ambiguity on the fixed projective locus is $\Sha^1_\omega(G,C)$; strong ambiguity is its subgroup satisfying the simultaneous local WD self-twist comparison. No global automorphic existence in the forward direction, enhanced packet classification, or Lean verification is asserted.

The novelty is that neither of the individual extension obstructions of the previous note is required to vanish *for the original unmodified* $\phi_E$. Instead central twists of the $\phi_E$ are chosen simultaneously before extension. The rank-four cyclic-four norm counterexample is therefore not a counterexample to this approach.

## 1. Pairwise comparison before extension

Let $\Gamma=\mathrm{Gal}(\overline F/F)$, $\Gamma_i=\mathrm{Gal}(\overline F/E_i)$. Choose three admissible quadratic CM extensions $E_1,E_2,E_3$ with compositum linearly disjoint from $F_H$ and degree eight over $F$; these can be chosen from rational imaginary quadratic extensions with any prescribed finite set of split places, as in the cited construction. Put $\Delta_{ij}=\Gamma_i\cap\Gamma_j$, and normalize all adjoint projections literally to $\beta$.

On $\Delta_{ij}$ define $d_{ij}(g)=\phi_{E_i}(g)\phi_{E_j}(g)^{-1}\in C$. It is a central 1-cocycle for the action through $G$. **Claim:** it factors literally through $G$ and its class lies in $\Sha^1_\omega(G,C)$.

* For primes split in $F_H E_i E_j$, both parameters match the same degree-one Satake datum. At a density-one subset of these primes the ordinary GL-coordinate traces needed for central cancellation are nonzero. The cycle-trace lemma supplies the simultaneous nonvanishing; even ordinary connectedness suffices at split Frobenius. Ordinary central cancellation therefore gives $d_{ij}(\mathrm{Frob})=1$. Chebotarev in the finite compositum and continuity imply $d_{ij}=1$ on $\Gamma_{F_H E_i E_j}$. In applying Chebotarev, triviality on a Frobenius conjugacy class in this kernel is well defined because the restriction is a homomorphism with trivial coefficient action and conjugation in $\Delta_{ij}$ transports its value by the coefficient action. Equivalently use primes of the compositum of relative residue degree one; the other primes have density zero. Hence $d_{ij}$ descends to an actual cocycle in $Z^1(G,C)$.
* For any $\theta\in G$, take good $F$-primes split in $E_iE_j$ with Frobenius $\theta$ in $G$. Both degree-one local values match the same twisted Satake class. The independently reviewed cycle-trace nonvanishing lemma supplies all required nonzero return traces simultaneously. The twisted central cancellation and fixed-point injectivity of the cited Lemma 4.4.0 then give $[d_{ij}]|_{\langle\theta\rangle}=0$. This step uses exactly the cyclic-local comparison from the older proof, but needs neither parameter over $\Gamma$.

Thus $d_{ij}$ is a literally defined inflated cocycle and cyclically trivial as a class. For triple intersections $d_{ij}d_{jk}=d_{ik}$ as cocycles, not merely classes: the equality is elementary on the common domain and that domain surjects onto $G$ by disjointness.

## 2. Choose compatible representatives on the three subgroups

Set $\psi_1=\phi_{E_1}$, $\psi_2=d_{12}\phi_{E_2}$, $\psi_3=d_{13}\phi_{E_3}$, where the $d$ are inflated along the restriction $\Gamma_i\to G$. These are geometric $L$-parameters: multiplying by a finite-image-domain central cocycle gives a continuous homomorphism, and after a finite extension the twist is trivial, so geometricity is unchanged (at most finitely much additional ramification, and de Rham is detected after finite extension). Their adjoint projections remain $\beta$.

By the triple cocycle identity, $\psi_i=\psi_j$ **literally** on every pairwise intersection $\Delta_{ij}$. The class of each twist is cyclically trivial, so it preserves Satake matching at all good cyclic-decomposition places of $F_H$ whenever the corresponding auxiliary extension splits there.

## 3. A general three-subgroup gluing lemma

Let $\Gamma$ be any group, surjecting onto $V=(\mathbb Z/2)^3$, and let $\Gamma_i$ be the inverse images of the three coordinate hyperplanes. Let $K$ be the kernel. Suppose maps $s_i:\Gamma_i\to\mathcal E$ are homomorphic sections of a group homomorphism $p:\mathcal E\to\Gamma$ over these subgroups, agreeing on pairwise intersections. There is a **unique** homomorphic section $s:\Gamma\to\mathcal E$ extending all three. For topological groups with open $\Gamma_i$ and continuous $s_i$, the extension is continuous.

Proof. Put $S=s_i(K)$, independent of $i$, and let $J$ be the subgroup generated by the three section images. Since $K\lhd\Gamma$, $S$ is normal in every section image and therefore in $J$. Each section induces an embedding $\Gamma_i/K\hookrightarrow J/S$: its kernel is exactly $K$. Each coordinate generator of $V$ lies in two hyperplanes, so their images in $J/S$ agree. The three resulting elements of $J/S$ generate it, square to the identity and commute pairwise: any two coordinate generators lie in a *common* hyperplane, whose section is a homomorphism. They define a surjection $V\to J/S$ inverse to the projected map $J/S\to V$ on generators. Thus $J/S\cong V$. The map $p:J\to\Gamma$ is onto (the hyperplanes generate), and if $p(j)=1$, $j$ lies in $S$ and hence is the identity. The inverse is the desired section. Uniqueness follows from generation; continuity from continuity on one open subgroup and translation on its finitely many cosets. QED.

This is an elementary group-presentation argument. Two hyperplanes alone do not impose the cross-commutator relation. For example the two independent generators of $C_2^2$ can lift to two involutions in the dihedral group of order eight whose product has order four.

Apply the lemma to the pullback group of the global adjoint parameter:
$$
\mathcal E=\{(g,h)\in\Gamma\times {}^L H : \mathrm{ad}(h)=\beta(g),\ h\text{ has the prescribed Galois component of }g\},
$$
with section $g\mapsto(g,\psi_i(g))$. The resulting global parameter $\phi$ restricts exactly to each $\psi_i$. In particular it is geometric because its restriction to the open subgroup $\Gamma_1$ is the original geometric $\phi_{E_1}$.

## 4. All additional CM fields; weak and strong matching

For any fourth admissible CM extension $E_j$ independent of the previous three and $F_H$, define $\psi_j=d_{1j}\phi_{E_j}$. Triple comparison, now using $(E_1,E_2,E_j)$, shows $\psi_j=\psi_1$ on $\Gamma_1\cap\Gamma_j$ and $\psi_j=\psi_2$ on $\Gamma_2\cap\Gamma_j$. Those two intersections generate $\Gamma_j$: their images are distinct index-two subgroups of its quotient by $\Gamma_1\cap\Gamma_2\cap\Gamma_j$, which is $C_2^2$. Hence $\phi|_{\Gamma_j}=\psi_j$ literally. This comparison applies to arbitrarily many jointly independent auxiliary fields.

* Weak tier: for a prime unramified in $F_H$ and split in any of $m$ independent auxiliary CM extensions, cyclic triviality of each $d$ and local comparison give matching except at the finitely many bad primes of those $m$ constructions. The uncovered primes have upper density at most $2^{-m}$. Let $m$ tend to infinity.
* Strong finite tier: choose the **unmodified** first auxiliary CM extension split at every finite noncyclic decomposition place of $F_H/F$. At each such place, $\phi|_{\Gamma_v}=\phi_{E_1}|_{\Gamma_v}$ exactly. At each remaining finite place choose an additional independent CM extension split at that place; $\phi$ is a local $C$-conjugate of $\phi_{E_j}$ since $[d_{1j}]$ is cyclically trivial. Use the assumed degree-one full WD comparison, retaining $N$. This is not a claim of conventional LLC for groups beyond the verified restriction-defined scope.

Strong local comparisons at archimedean places are separate; the strong statement here deliberately concerns only finite places.

## 5. Ambiguity and falsification gates

Two global parameters in the fixed projective locus differ by a central cocycle. If both have density-one Satake matching, the same split-prime cancellation as in §1 forces their ratio to factor through $G$ and cyclic comparison places its class in $\Sha^1_\omega(G,C)$. Conversely such twists preserve density-one matching. The global projective centralizer is trivial by projective irreducibility, so different classes are not globally conjugate; for restriction-of-scalars factors this means the invariant centralizer of the full induced projective parameter, verified by evaluating each coordinate on its stabilizer. Strong ambiguity is the global intersection of the local full-WD centralizer images as in the reviewed local criterion; no extra assertion is made about archimedean comparisons.

The crucial review gates are:
1. Does the pre-descent nonsplit construction actually produce all three $\phi_{E_i}$ with the same literal global $\beta$? Check no individual quadratic extension step has been smuggled in.
2. Verify literal cocycle factorization on pairwise intersections and cyclic triviality on $G$, without extending either parameter to $\Gamma$. Check the Chebotarev conjugacy/density argument and the fixed-point injectivity.
3. Verify the section gluing proof for arbitrary noncentral group extensions, including the topology and the compatibility of the three embeddings.
4. Check the ability to impose the finite splitting restrictions and all independence conditions simultaneously. Check geometry, de Rham at the original places, and full WD local comparison. Distinguish the density-one result from all-finite-place compatibility.
5. Attempt counterexamples: an extension of $C_2^3$ with a nontrivial commutator or square must already fail to admit compatible sections over at least one coordinate hyperplane. The cyclic-four norm counterexample and quaternion degree-one descent obstruction therefore do not invalidate this **direct three-subgroup** argument, but real arithmetic inputs still require independent review.

### Exact finite regression
Enumerated all 64 central extensions of the three-dimensional binary vector space by a binary central group using normal-form bilinear cocycles (three generator-square bits and three commutator bits). Exactly one allows sections over all three coordinate hyperplanes. Its eight compatible triples of plane sections each glued uniquely, with all 64 multiplication relations checked for every glued section. With a single nonzero cross-commutator bit, two coordinate planes each had four sections but the third had none. This is an exact finite check of the presentation mechanism, not a substitute for the general proof or its arithmetic inputs.


## 6. Stronger existence proof: finite menu of central twists, no twisted trace comparison

**Priority for referee review.** The cyclic-triviality conclusion in §1 and its use in §4 are unnecessary for existence. Keep them only for the exact ambiguity statement of §5. The following replacement separates the existence proof even further from the arithmetic comparison at nonsplit primes.

### 6.1 One finite quotient for all pairwise comparisons

Use any fixed finite Galois field $F_*$ containing $F_H$ and the normal closures of the component fields of the fixed projective coordinate monodromies. Write $G_*=\mathrm{Gal}(F_*/F)$. Maintain joint linear independence of each chosen collection of auxiliary CM fields over $F_*$. This is harmless on the stated connected locus: one can take $F_*=F_H$.

At completely split primes of $F_* E_i E_j$, all coordinate Galois actions are trivial and projective Frobenius values belong to the identity components. The projective trace-zero condition is a proper closed set on each identity component, since the identity has nonzero trace. The simultaneous nonvanishing needed for ordinary central cancellation follows by algebraic Chebotarev there. It follows exactly as in §1 that the literal pairwise cocycle $d_{ij}$ factors through this same $G_*$ for every pair. In this argument **no comparison at nonsplit Frobenius elements is used**, and no cyclic-local vanishing is required.

This observation about trace nonvanishing alone does not furnish the common literal projective parameter or genuine pre-descent parameters on any larger monodromy locus. All corresponding arithmetic hypotheses of the construction are retained.

### 6.2 Glue the original three, then retain a finite menu

Use §§2–3 with $G_*$ and arbitrary $d_{ij}\in Z^1(G_*,C)$. The identities on pairwise and triple intersections still hold literally. The glued parameter $\phi_0$ is geometric. For every further independent admissible $E_j$, the comparison from §4 proves
$$
\phi_0|_{\Gamma_j}=d_{1j}\phi_{E_j}.
$$
Consequently the global central twist $d_{1j}^{-1}\phi_0$ agrees literally with $\phi_{E_j}$, and in particular matches its degree-one local input whenever $E_j$ splits at the place. This even gives an individual extension of each original auxiliary parameter **after** the global patch, without any assumption of vanishing of its two individual descent obstructions.

Only finitely many global twists up to $C$-conjugacy occur. Indeed $H^1(G_*,C)$ is finite. For $T=C^0$, the $n$-power map on $T$ is onto, with finite kernel $T[n]$, where $n=|G_*|$. The long exact sequence and the fact that positive finite-group cohomology is annihilated by $n$ give a surjection $H^1(G_*,T[n])\twoheadrightarrow H^1(G_*,T)$. The domain is finite. The exact sequence $1\to T\to C\to\pi_0(C)\to1$ gives finiteness of $H^1(G_*,C)$, because $\pi_0(C)$ is finite. Coboundaries give $C$-conjugate parameters and therefore identical matching properties. Let $\mathcal M$ be the finite menu of globally conjugacy classes represented by these twists (one may take all of $H^1(G_*,C)$, not necessarily only twists already encountered). All menu members are geometric.

### 6.3 Weak tier by pigeonhole; strong finite tier by finite intersection

* **Weak existence:** take an infinite sequence of independent admissible auxiliary CM fields, each independent of the fixed first three and $F_*$. Some fixed cohomology class of $d_{1j}^{-1}$ occurs infinitely often. The one corresponding global parameter matches at good primes split in any of $m$ fields in this subsequence, except for their finite bad sets. Common inert primes have density $2^{-m}$. As $m$ is arbitrary, this gives natural and Dirichlet density-one matching.
* **Strong finite-place existence:** for each finite set $S$ of finite places choose an additional admissible CM field split at every place of $S$ and independent of the first three and $F_*$. This is the same finite splitting and disjointness choice used in the prior literature-based construction, now made for arbitrary finite $S$. Some member of $\mathcal M$ agrees simultaneously at all places of $S$ with the degree-one strong local input, including the nilpotent operator. For each finite $v$ let $\mathcal M_v\subseteq\mathcal M$ be the classes satisfying its full local WD comparison. Every finite intersection of these sets is nonempty, hence $\bigcap_v\mathcal M_v\ne\varnothing$ by finiteness. Any member of this intersection has all-finite-place matching. No uniform bound on the finite bad sets or effective procedure to identify the winning class is claimed.

Thus the existence-only theorem under the pre-descent arithmetic inputs does not require (CT), twisted central cancellation, the cyclic triviality of the pairwise cocycles, local self-twist computations, restrictions on the splitting degree, or a weak-approximation condition. The exact ambiguity theorem in §5 still uses the cyclic comparison on the connected irreducible locus; removing it from existence does not identify the ambiguity with the original smaller cohomology group on other loci. Strong matching is restricted to the stipulated full **finite-place** WD inputs and the restriction-defined packets.

### 6.4 Updated critical gate

Referee the finite-menu existence proof first. Its main exposure is now the genuine upstairs pre-descent construction with a common literal global adjoint parameter and uniform split-place matching, not the cyclic-Frobenius trace lemma or an individual norm computation. Distinguish the abstract finite-menu argument, the arithmetic assumptions, and the separate exact uniqueness/ambiguity problem.
