# The regular unipotent anchor: matching rational orbits and their phases near one

**Local result for review.** Take split $G=E_8$ at a finite place $k$ of a number field. Compare the two-edge polygon with the $2p$-edge dihedral polygon ($p$ an odd prime) having the same quadratic orientation algebra, as in [Small invariants](E8-SMALL-INVARIANTS.md). Allow the full local dihedral image and residue characteristic dividing $2p$. Use the regular gerbe, phase and measure conventions of the pinned XXII, taken as hypotheses.

There is a neighborhood $U$ of the identity **invariant** on which regular semisimple orbits on the two sides can be paired, with the same rational twist label. One regular test on the long polygon can reproduce **all the individual unweighted orbital integrals** of a given regular binary test supported over $U$. Consequently it reproduces the phased sums for all markings simultaneously **after division by the phase of a chosen reference orbit on each side**. For any fixed finite list of markings, the reference phases themselves can be normalized to one for auxiliary arguments sufficiently close to one.

The distinction between an identity label and an identity invariant matters. The tuple of identity labels is singular. A regular unipotent label lies above the same quotient point but admits a local section. This also gives a shorter proof of the finite lift for the identity marking, with no extraction of roots.

## 1. A rational anchor through the discriminant

Let $l/k$ be the orientation algebra, with involution $\tau$. Choose an invertible $d\in l$ with $\tau d=-d$; for the split algebra use $(1,-1)$. Choose a rational principal nilpotent $N$ in the split Lie algebra, for instance the sum of the pinned simple root vectors. Its exponential is a finite unipotent polynomial in characteristic zero. On the circle of length $2m$ put
$$
          a_m=\exp(dN/(2m))
$$
on odd edges and $\tau a_m$ on even edges. This descends: preserving orientation preserves parity and reversing it interchanges the two parities. By the [circuit formula](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123662-L123685) the return is $\exp(dN)$ in the chosen orientation, for **both** $m=1$ and $m=p$. This is [regular unipotent](https://www.numdam.org/item/PMIHES_1965__25__49_0.pdf): all simple root coordinates are nonzero. In particular its semisimple invariant is $1$. No integral exponential assertion is made.

By [smoothness on the regular locus](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123723-L123760) each quotient map is a submersion at this rational object. The local inverse function theorem gives $k$-analytic sections $s_1,s_p$ on a common neighborhood $U$ of $1$, through these objects. Every regular semisimple invariant in $U(k)$ now has an actual orbit in both neutral sectors. Smoothness, unlike regular semisimplicity, was needed at the central point. The construction also works over a number field for the **two basepoints**; the sections used below are only local.

## 2. Which orbit corresponds to which?

At $z\in U(k)$ regular semisimple, choose one geometric Cartan lift of $z$ for both polygons. Vertex transports differ from those on the returning torus by the same orientation sign in both cases. Hence the Weyl adjustments returning the chosen lift agree, and the two stabilizers identify with the same $k$-torus $J_z$ by [XXII's description](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123685-L123721). This also identifies the evaluations on the Cartan, not just the abstract isomorphism types of the tori.

With the section as origin, the orbits are classified by
$$
         \ker\big[H^1(k,J_z)\longrightarrow H^1(k,V_m)\big]
                         = H^1(k,J_z).
$$
Indeed a geometric transporter from the origin produces a stabilizer cocycle; conversely a cocycle trivial in the acting group gives a rational orbit by untwisting there. Here $V_m$ is the product of the two vertex groups, each a product of restrictions of simply connected split groups. Shapiro and the [local vanishing theorem](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39434-L39445) give the equality. Use the same convention for the cocycle on both sides, and pair the twists with identical class $a$. There is no assertion of a canonical pairing independent of the two origins.

For a common marking $\kappa_z$ take the same [retained datum and auxiliary group](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123785-L123851). The [Kummer band extension](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123979-L124014) on this fibre is the pushout of the same power map by the same character: it uses the vertex Cartan with the returning adjustment, not a $p$-fold multiple of that Cartan. For the chosen auxiliary argument $y$, write $\beta_m(a;y)$ for the phase on the corresponding orbit. By [the boundary formula](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L124145-L124152),
$$
  \frac{\beta_1(a;y)}{\beta_1(0;y)}
   =\exp(2\pi i\,{\rm inv}_k\partial_{\kappa_z}a)
   =\frac{\beta_p(a;y)}{\beta_p(0;y)} .
$$
No bound on the order of $\kappa_z$ is used in this equality. These are ratios of phases of **orbits for a fixed marking**, not the relative phase between two markings in XXII's motion frame.

## 3. One test works for the whole collection

Write $I_m(a,z;f)$ for the degree-zero part of [the single-orbit integral](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L124990-L125018), including its absolute discriminant factor and the prescribed quotient measure. Given a smooth compact regular binary test $f$ over $U$, there exists a smooth compact regular long test $g$ with
$$
              I_p(a,z;g)=I_1(a,z;f)
$$
for every regular semisimple $z$ in $U$ and every $a$, zero outside the compact invariant support.

Here are details concerning variation of the orbit labels. Near any fixed regular semisimple $z_0$, choose a splitting field and a local branch of the finite étale Cartan cover. Shrink the base so all Galois return permutations are fixed: on the finitely many disjoint local sheets these permutations are locally constant. In these coordinates $J_z$ is a constant torus, and the two section stabilizers are identified with it analytically. One can see this by locally lifting the regular returns to conjugators into the chosen Cartan by smoothness, then transporting from the initial vertex. Changing such a conjugator by the torus does not change the stabilizer identification.

Each of the finitely many classes of $H^1(k,J_{z_0})$ is represented by a cocycle on a finite splitting extension. Transport the cocycle in these coordinates. Twisting the section gives a family with a vertex torsor; this torsor has a trivialization at $z_0$, so it has a local analytic trivialization after shrinking. Indeed the space of trivializations is smooth, as is seen after the finite extension where it is the vertex group. Equivalently one solves the descent equations locally through the given trivialization by the submersion theorem. These sections give every orbit and are disjoint orbit by orbit. The labels agree in both families because both use the same Cartan branch. The [regular orbit charts](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L126202-L126250) give open saturated patches and locally constant single-orbit integrals there.

For each label choose a nonnegative bump in its long patch with positive integral at $z_0$, still positive after shrinking. It vanishes on all the other labels. Multiply it by the pullback of the desired binary integral divided by its own integral on this patch. Sum over labels and take a finite disjoint compact-open refinement over the compact image of the binary support. This proves the assertion, including all measure factors. Normalization in XXII preserves every single-orbit integral, so the higher moments can be removed separately.

Multiplying these identities by the common boundary characters and summing proves simultaneous equality of the two scalar phased sums divided by their respective reference phases. In particular at $\kappa=1$ the split lifts give literal equality with no division.

## 4. How much of the scalar ambiguity can be removed?

Fix a finite list of data with lifts chosen over the number field. At the rational unipotent basepoint of each polygon take the auxiliary argument $y=1$ in its own auxiliary space. The obstruction to lifting this particular object is a constant class in $H^2(F,\mu_n)$. Subtract that constant gerbe from the chosen lift, using [the action on lifts](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123930-L123941). This preserves geometric neutrality and the band extension. It changes local phases by constants with global product one. It does not change central covariance.

The new reference phase is one at the anchor. By [local constancy on regular objects](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L124123-L124143), not merely on regular semisimple objects, it remains one on the section for $y$ sufficiently near $1$ and $z$ its image. Take the intersection of the required base neighborhoods and the corresponding neighborhoods in each auxiliary space for the finite list. On these arguments the same $g$ matches the actual scalar phased sums. This does **not** give a uniform neighborhood for unbounded orders. Nor does it compare the two [central covariance characters](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L124195-L124207) on unrestricted translates of $y$. A global use outside the identity marking must handle those characters and the spectral selection separately. Real sectors are not covered by the finite-place $H^1$ argument.

## 5. Why not replace the neighborhood by the whole quotient?

Take a place with unramified cyclic rotation image of order $p>1$. The orientation splits there. Write $E/k$ for the corresponding unramified extension and $\sigma$ for its generating rotation. The binary polygon realizes every split regular torus element $h$. The [long return](E8-ROTATION-LOCAL-NORM.md) is conjugate to $H=Y\sigma(Y)\cdots\sigma^{p-1}(Y)$. If its invariant equals that of $h$, then $H$ is conjugate to $h$ over $E$: the centralizer of $h$ is a split torus, whose first cohomology vanishes. Twisted conjugation of $Y$ therefore makes $H=h$. Now $Y\sigma(H)Y^{-1}=H$ forces $Y$ into that split torus. Every character valuation of $h$ must consequently be divisible by $p$.

Take $h=\rho^\vee(\varpi)$ with $\rho^\vee$ the sum of fundamental coweights, integral for $E_8$, and $\varpi$ a uniformizer. Every simple root has valuation one, and no root value is one. This gives a missing regular semisimple invariant. In particular one cannot infer global equivalence of the two orbit problems merely from contraction over a reflection field: passing to the orientation field need not split the rotation action.
