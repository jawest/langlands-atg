# Which discrete multiplicities occur? A sharp self-twist bound and its converse

**Research draft, for independent review.** This is a spectral calculation, proposed on the basis of classical theorems and the companion proofs linked below. It does not require a conjectural Galois-to-automorphic correspondence for general representations. It does not claim priority or Lean verification.

**Example.** On one fixed group with derived group $\mathrm{SL}_{16}$ over $\mathbf Q$, a cuspidal representation can occur **1,024 times**. On the same group, in the same trivial-central-character space, a residual representation built from a rank-four seed can also occur 1,024 times. No discrete representation there can occur more often. The example uses a single norm-one centre of dimension 31. The general answer below gives every possible multiplicity, not just the maximum.

For a proposed refinement at **each fixed character** on the locally cyclic positive multiquadratic family, see [the depth table](FIXED-CENTRE-DEPTH-TABLE.md).

## 1. The spectrum in terms of an alternating map

Let $K/F$ be a finite abelian extension of number fields with group $A$ of exponent $m$, $n=|A|/m\ge2$. Set
$$
 H=(\mathrm{SL}_n\times R^1_{K/F}\mathbf G_m)/\{(zI,z):z^n=1\}.
$$
Write $D_v\subset A$ for the decomposition groups. Use the [power formula](ABELIAN-NORM-POWER-DEFECT.md), the [central-character reduction](ABELIAN-NORM-CENTRAL-CHARACTERS.md#2-spectral-proof) and the [Speh cancellation rule (S)](TYPE-A-DETERMINANT-SPECTRUM.md#5-changing-sector-only-the-seed-matters). Put
$$
 Q=\bigwedge\nolimits^2_{\mathbf Z} A\big/\sum_v\mathrm{im}\big(\bigwedge\nolimits^2_{\mathbf Z} D_v\big),\qquad
 c=\binom m2,\qquad U=cQ,\qquad V=A/2A,
$$
and $b(\bar x,\bar y)=c(x\wedge y)$ in $U$. Thus $U,V$ are vector spaces over $\mathbf F_2$ and $b$ is alternating with values spanning $U$. For $R\le V$ let $W_R$ be the **span** of all $b(x,y)$ with $x,y\in R$.

Consider the discrete spectrum with fixed unitary central character, allowing that character to vary when listing the possibilities. By the sector description a discrete term comes from a unitary GL cusp $\sigma$ of rank $k\mid n$ and its Speh string of length $h=n/k$. This includes the cuspidal case $h=1$. The length is independent of the presentation by (S).

**Proposed theorem.** With $s=v_2(k)$, the set of discrete multiplicities at that length is exactly
$$
 \boxed{\displaystyle
       \left\{\ 2^{\dim U-\dim W_R}:
       R\le V,\quad \mathrm{codim}_V R\le 2s\ \right\}.} \tag{1}
$$
Every value is attained at a unitary central character. The upper bound holds at each central character separately. For the family in §5 the entire set is attained with **trivial** central character.

For example let $t$ be the largest dimension of a simultaneous totally isotropic subspace for $b$, i.e. $W_R=0$. All $|U|$ sectors can contribute the same representation at seed rank $k$ iff $2v_2(k)\ge\dim V-t$. A *single* subspace must annihilate every component of $b$. Minimizing one scalar form at a time does not suffice.

For the sharp range as the field varies, including simultaneous attainment at trivial central character for every divisor of any $n$, see [No gaps between the powers of two](ABELIAN-NORM-NO-GAPS.md).

## 2. Upper bound: two dimensions per factor of two

For a unitary cuspidal representation $\sigma$ of $\mathrm{GL}_k(\mathbf A_F)$ write $X$ for its quadratic determinant self-twists among characters through $V$, including the identity. The companion formulas give
$$
                     m_{\rm disc}=|U/W_{X^\perp}|. \tag{2}
$$
To recall the logic, the left sectors form a torsor under $U^\vee$. Changing sector twists the GL coordinate by a collection of local signs that need **not** form a Hecke character. The Speh length is recovered from the largest unramified Satake modulus and the common string cancels at every place. On the cuspidal seed the [signed isobaric calculation](RANK-ONE-GRAPH-MULTIPLICITY.md#3-when-is-a-patchwork-of-local-signs-automorphic) says the resulting twist is cuspidal precisely when the quadratic sign is linear on $X^\perp$, or equivalently its polarization vanishes there. For odd $k$ the only allowable sector change is trivial by the central character of the seed; in this case $X=0$ and (2) still holds.

In fact **any** finite elementary group of quadratic self-twists of a GL cusp has dimension at most $2v_2(k)$. Here and below use [Arthur–Clozel, *Simple Algebras, Base Change, and the Advanced Theory of the Trace Formula*, Ch. III, Theorem 4.2(b), pp. 202–203](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=218). For odd $k$ compare central characters. Otherwise if the group is nontrivial choose one nontrivial self-twist cutting out a quadratic field $L/F$. Base change is the isobaric sum of two **distinct** conjugate cusps of rank $k/2$ over $L$. Every self-twist restricts to a character permuting those two cusps by base change at good places and isobaric uniqueness. The subgroup fixing the two summands has index at most two. Its restriction kernel has order at most two by class field theory, and the restricted group fixes one cusp of rank $k/2$. Induction gives
$$
                 \dim X\le1+1+2v_2(k/2)=2v_2(k).
$$
This proves the upper inclusion in (1). No choice of simultaneous commuting intertwiners is needed.

## 3. Any prescribed intersection of self-twists can be realized

Fix $R$ on the right of (1) and set $Y=R^\perp\le V^*$. We construct a cuspidal seed of rank $k$ whose self-twists through $V$ are **exactly** $Y$. Write $k=2^s q$ with $q$ odd.

**Supply $2s$ independent signs.** Complete a basis of $Y$ to $2s$ independent quadratic characters of $F$ with span $Y'$ satisfying $Y'\cap V^*=Y$. Choose the new square classes independently modulo the old ones, for instance by prescribing valuations at fresh odd primes. Let $C$ be their joint Galois quotient, elementary abelian of dimension $2s$. For $s=0$ use the trivial one-dimensional representation below.

On a space with basis indexed by $\mathbf F_2^s$ use translations $P_x$ and diagonal signs $D_y e_z=(-1)^{y\cdot z}e_z$. The products $P_xD_y$ give a projective representation of $C$ after choosing coordinates $(x,y)$. Their scalar commutator is
$$
                    (-1)^{y\cdot x'+y'\cdot x}.
$$
This pairing is perfect. Diagonal signs separate the basis lines and translations permute them transitively, hence the matrices act irreducibly. Conjugation by these same products realizes **every** character of $C$ as a self-twist.

The factor set is sign-valued. Inflate to $G_F$ and use Tate's vanishing $H^2(G_F,\mathbf Q/\mathbf Z)=0$ for **trivial** action ([Patrikis, introduction and Corollary 3.12](https://arxiv.org/pdf/1604.05821#page=3)). A continuous scalar correction with values in discrete roots of unity has finite image by compactness. This gives a genuine irreducible finite representation $\rho_0$ of dimension $2^s$, still with all these self-twists. Its image is a central extension of an abelian group and is nilpotent. This step does not prescribe its determinant or assert a lift to the special linear group.

**Supply the odd factor without losing any signs.** If $q=1$ take $\rho=\rho_0$. Otherwise choose a cyclic extension $L/F$ of degree $q$, for example by adjoining a degree-$q$ subfield of a prime cyclotomic field with prime conductor unramified in $F$ and congruent to one modulo $q$. Total ramification at that prime gives disjointness over $\mathbf Q$. The restriction of $\rho_0$ to $G_L$ is irreducible because $G_L$ still surjects onto the 2-group $C$.

Choose a fresh odd prime of $F$ split completely in $L$ and unramified for $\rho_0$. Take a quadratic character $\nu$ of $L$ ramified at exactly one of the primes above this chosen prime and unramified at its other conjugates. This follows by prescribing a uniformizer square class at one and square units at the others; other primes away from that orbit are unrestricted. The conjugates of $\rho_0|_{G_L}\otimes\nu$ are pairwise inequivalent by their distinct ramification in that orbit. Hence
$$
       \rho=\mathrm{Ind}_{G_L}^{G_F}(\rho_0|_{G_L}\otimes\nu)
$$
is irreducible of degree $k$ by the normal-subgroup induction criterion. It retains every twist in $Y'$ by the projection formula.

**Automorphy with classical inputs.** In the pure 2-power case use [Arthur–Clozel, Ch. III, Theorem 7.1 and Proposition 7.2, pp. 220–221](https://www.claymath.org/library/cw/arthur/pdf/30.pdf). In the odd-factor case the whole image need not be nilpotent. To check the hypothesis of Proposition 7.2 directly, take the subextension $M/F$ of degree $2^s$ corresponding to a maximal isotropic subgroup of $C$ for the commutator pairing. Above the subgroup the matrices commute and the restriction has a character constituent. By Frobenius reciprocity and dimension $\rho_0$ is induced from that character of $G_M$. Since $M$ and $L$ are disjoint, restriction to $G_L$ gives induction from $G_{ML}$. Twisting and transitivity now exhibit $\rho$ as induction of a character from $ML/F$, an abelian extension. Take the quotient by the intersection of the conjugates of the kernel of this inducing character. The inducing subgroup is then abelian (it embeds in the product of the character images) and normal with abelian quotient, so the finite Galois quotient is solvable. This is exactly the subnormal cyclic-series situation of Proposition 7.2, not a tensor-product functoriality assumption.

We obtain a cuspidal $\sigma$ with the prescribed almost-everywhere Frobenius data. Its central character is finite order by determinant comparison at good primes and Hecke character uniqueness, so it is unitary. Every twist in $Y'$ fixes $\sigma$ by strong multiplicity one. The bound in §2 shows there are no further quadratic self-twists: any extra one would generate with $Y'$ a finite elementary group of dimension $2s+1$. Thus $X=Y$ as required.

## 4. Putting the seed on the actual group

The central character of $\mathrm{Speh}(\sigma,h)$ is $\omega_\sigma^h$. In the [matrix description](ABELIAN-NORM-CENTRAL-CHARACTERS.md#2-spectral-proof) we require a Hecke character $\Psi$ of $K$ restricting on scalar idèles of $F$ to $\omega_\sigma^{-h}$. Then the formula on $H$ is
$$
          [M,t]\longmapsto \Psi(t)\,\mathrm{Speh}(\sigma,h)(M),
          \qquad N_{K/F}t=(\det M)^m .
$$
The scalar relation is exact. This realizes the term in a left sector, with central character $\Psi|_{T(\mathbf A_F)}$ for $T=R^1_{K/F}\mathbf G_m$.

**Why a unitary extension exists.** The scalar map $J_F/F^\times\to J_K/K^\times$ is injective, since $K^\times\cap J_F=F^\times$. It is a closed embedding: the idèlic modulus on the target restricts to the $[K:F]$th power of the source modulus, whose kernel is compact. Thus the map is proper. Extend the unitary character of this closed subgroup by Pontryagin duality. This proves the lower inclusion in (1).

A finite-order extension is **not** a formal consequence. At a real place becoming complex in $K$, a finite-order character of $\mathbf C^\times$ is trivial on the entire connected group and cannot extend the sign of $\mathbf R^\times$. Accordingly (1) is stated for the unitary spectrum with the central character allowed to vary. The next construction avoids this issue entirely.

## 5. A simultaneous sharp family with trivial central character

Choose an infinite sequence of distinct primes starting with $13,17$ and taking each subsequent prime congruent to one modulo eight times the product of the earlier primes, by Dirichlet. Let $K/\mathbf Q$ be generated by square roots of the first $d$ primes of this sequence, $d\ge2$. Thus $A=V=\mathbf F_2^d$, $n=2^{d-1}$. Every decomposition group is cyclic: each ramified odd prime splits in every other quadratic factor by quadratic reciprocity, including the first pair since $17\equiv4\bmod13$. The prime 2 is unramified. Thus $U=\bigwedge^2 V$ and $b$ is the universal wedge.

We now realize §3 with determinant one. Use the same supply of primes also for any auxiliary characters beyond $V^*$. For square classes $a,b$ in their span, the quaternion classes $(a,-1),(a,b),(b,-1)$ vanish over $\mathbf Q$. For the first and last use the sum-of-two-squares theorem and bilinearity. For the middle one reduce to pairs of primes. Distinct primes split in each other's quadratic field, are positive at infinity and congruent to one modulo four at 2, so every Hilbert symbol is one. The repeated-prime case follows from $(p,p)=(p,-1)$.

For each pair in a basis of $Y'$ take the faithful two-dimensional quaternion representation as in the [rank-one construction](RANK-ONE-CENTRAL-MULTIPLICITY.md#3-count-the-copies-not-just-the-parameters). Indeed the obstruction to a $Q_8$ lift of the two bits is $(a,-1)+(a,b)+(b,-1)$, just shown to vanish. Every lift surjects since no proper subgroup maps onto the biquadratic quotient. The joint image surjects onto $Q_8^s$: its image modulo the Frattini subgroup is full by independence, and every proper subgroup of a finite 2-group is contained in an index-two subgroup. The external tensor product is irreducible with determinant one. Each factor is fixed by all four twists from its two bits, and §2 excludes extra quadratic twists. Here $k=2^s$, so the odd-factor step is not needed. For $s=0$ use the trivial character. We can take $\Psi=1$ in §4 for every seed and every length.

In particular, **for this same group at trivial central character**, at length $h=n/2^s$ the distinct multiplicities are
$$
 \left\{2^{\binom d2-\binom{d-r}2}:
           0\le r\le\min(2s,d)\right\}. \tag{3}
$$
Here $r=\dim X$. The last two exponents coincide if both $d-1,d$ are permitted. The maximum is $2^{\binom d2-\binom{\max(d-2s,0)}2}$. The first seed rank giving full multiplicity is $2^{\lfloor d/2\rfloor}$, since for a universal wedge one residual dimension already contributes zero. When $d\ge3$, this is still a proper divisor of $n$, so the full multiplicity is attained in **both** the residual and cuspidal spectrum. No representation can be both: the assertions concern different lengths.

| $d$ | $n$ | Maximum for $k=2$ | Maximum for $k=4$ | Least seed rank reaching all sectors | Maximum for cusps |
|---:|---:|---:|---:|---:|---:|
| 3 | 4 | 8 | 8 | 2 | 8 |
| 4 | 8 | 32 | 64 | 4 | 64 |
| 5 | 16 | 128 | 1,024 | 4 | 1,024 |
| 6 | 32 | 512 | 16,384 | 8 | 32,768 |
| 7 | 64 | 2,048 | 262,144 | 8 | 2,097,152 |
| 8 | 128 | 8,192 | 4,194,304 | 16 | 268,435,456 |

The cusp maximum is $2^{\binom d2}=n^{(1+\log_2 n)/2}$. This is faster than any fixed power of $n$ **as the group varies**. The centre has dimension $2n-1$, and the full group dimension is $n^2+2n-2$. It is not a claim of unbounded multiplicities on one fixed group. Nor is it an estimate of a Galois fibre obtained by counting locally invisible parameters: the calculation counts actual copies by the left action on automorphic functions.

## 6. Checks and scope

For $2\le d\le8$ enumerate each subspace $R\le\mathbf F_2^d$ once by its unique reduced row-echelon matrix. The counts by ambient dimension are 5, 16, 67, 374, 2,825, 29,212 and 417,199. In each case row-reduce the vectors of two-by-two minors from all pairs of basis rows. Their binary rank is $\binom{\dim R}2$ on all 449,698 subspaces. Looping over $0\le s<d$ and retaining $\mathrm{codim}\,R\le2s$ gives 2,565,329 admissible subspace/rank pairs. This checks the finite wedge calculation, not class field theory or the analytic input.

The proof depends on the companion norm-power identification, the finite-cover spectral argument, the signed isobaric test and the local Speh cancellation. Each should be refereed together with this draft. The Artin representations here are a source of actual cuspidal seeds via classical solvable induction; no hypothesis of general functoriality for tensor products, arithmetic reciprocity for arbitrary groups, or equivalence of an upstream formal statement with these arguments is required.
