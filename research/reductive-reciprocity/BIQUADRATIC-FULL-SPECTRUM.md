# The full cuspidal spectrum for two cyclic factors of prime order

Comparison with [c9170c98, Repeated block](https://github.com/jawest/langlands-atg/blob/c9170c98a017c70754125ff05e522d2d0b70dbc4/research/reductive-reciprocity/REPEATED-BLOCK-MISSING-SECTOR.md)
and [the packet calculation](BIQUADRATIC-NORM-PACKETS.md).

**Verdict.** The repeated-block theorem and its prescribed-determinant
construction survive. The proposed three-value spectrum fails starting
at $p=5$. A single place of ramification of the inducing character in the
intermediate orbit can select
an arbitrary subset of the sector shifts containing zero.

## 1. The theorem

Let $F$ be a number field, $K/F$ Galois with group $A=C_p\times C_p$
for a prime $p$, with cyclic decomposition groups at all places. Fix
$n=p^2r$, $r\ge1$, and
$$
 H=(\mathrm{SL}_n\times R^1_{K/F}\mathbf G_m)/
       \{(zI,z^r):z^n=1\}.
$$
Work at trivial central character. Count closed copies of an irreducible
right representation in the cuspidal Hilbert space. **For every such
fixed $F,K,n$ the set of positive multiplicities is**
$$
                            \{1,2,\ldots,p\}.
$$
The automorphic inputs are classical GL theorems. In particular it includes
nonalgebraic cusps. There is no claim about the residual spectrum.

| Base change of a contributing GL cusp to $K$ | Multiplicity of each member it contributes |
|---|---:|
| One cusp | 1 |
| One invariant cusp repeated $p$ times | $p-1$ |
| $p$ distinct conjugate blocks | Exact shift test (3) below. For odd $p$ every value $1,\ldots,p$ occurs in this row alone |
| $p^2$ distinct conjugate blocks | $p$ |

For odd $p$ the stronger realization in the third row uses the trivial
sector as origin and achieves **any** subset of the $p$ sectors containing
it. In particular the obstruction in this row need not be detected at
almost all places. For $p=2$ the two endpoints already exhaust the
spectrum. In that case (3) reduces to the either-place self-twist test
of [Packets §5](BIQUADRATIC-NORM-PACKETS.md), which also gives its finite
reduction in rank four. Examples there realize both answers in that row.

If local cyclicity is dropped and some decomposition group is all of
$A$, the spectrum instead consists of 1 alone. The knot then vanishes
and the per-sector argument below still works. The single-cusp example
in §3 still applies.

## 2. What is needed from restriction and cyclic descent

Write $J_E$ for idèles, $C_E$ for idèle classes, $N=N_{K/F}$, and
$D_v\subset A$ for a decomposition group. The knot
$D=(F^\times\cap NJ_K)/NK^\times$ has order $p$ by Tate's formula
since $\bigwedge^2 A=C_p$ and the local wedges vanish. Put
$G=\mathrm{GL}_n$, $B=\{g\in G(\mathbf A_F):\det g\in NJ_K\}$,
$\Gamma=G(F)\cap B$, $\Gamma'=\det^{-1}(NK^\times)\cap G(F)$.

We recall the occurrence argument to specify exactly what a local match
will buy. The matrix model consists of $(g,z)$ with $\det g=Nz$ modulo
$(aI,a^r)$, by dividing geometrically by an $n$th root of the determinant.
Hilbert 90 for that scalar kernel gives representatives on fields and
integral lifting at good places gives them on adèles. After killing the
centre the quotient is $\Gamma'\backslash B$ modulo adelic scalars,
with the left action of $\Gamma/\Gamma'=D$. The corresponding measure
identifications are up to harmless constants by openness and integral
unit norms almost everywhere.

For sector $l\in D^\vee$ extend $l$ on $F^\times\cap NJ_K$ to a unitary
idèle character $\lambda_l$ by character extension from a closed discrete
subgroup. Use 1 for the identity. Dividing by $\lambda_l(\det g)$ gives
$\Gamma$-invariance and scalar $\lambda_l^{-n}$, Hecke since
$a^n=N(a^r)$ on rational elements. By global reciprocity $G(F)B$ is
the kernel of the determinant Artin map onto $A$. Extension by zero
identifies the result with the subspace of GL cusps with that scalar
supported on this kernel. Indeed rational conjugation carries the radical
averages to rational radical averages, all rational parabolics of each type
are conjugate under $\mathrm{SL}_n(F)$, and the other components have zero
averages. The kernel is clopen. On the right one must twist the restriction
to $B$ back by $\lambda_l\circ\det$.

The support projector is the average of multiplication by the determinant
characters of $A^\vee$. GL cuspidal multiplicity one identifies the fixed
space in an orbit with the invariants in one summand $\pi$ under its
stabilizer $S_\pi\subset A^\vee$, the other coordinates being forced.
Locally $G(F_v)/B_v=D_v$. Decomposing bounded subgroup intertwiners under
this finite abelian quotient shows that local overlap is equivalent to
a twist by a character of $D_v$. For a restriction's commutant each
nonzero eigenspace has dimension one by Schur. Normalize its intertwiner
to preserve the local Whittaker functional of one fixed global datum.
Uniqueness gives a group law, and the normalization is unitary since an
initial unitary intertwiner has a scalar power. Thus the commutant is
the commutative group algebra of the local stabilizer and restriction
is multiplicity-free, labelled by its characters.

The trivial label contains the spherical line almost everywhere. Use a
factorizable vector with nonzero global Whittaker coefficient at identity,
holding other factors fixed. At good places the intertwiners preserve the
spherical line and the nonzero coefficient forces their eigenvalue there.
Expanding finite tensors gives the direct sum of the choices with trivial
label almost everywhere, once each. Restricted tensors are irreducible
by the finite-factor bicommutant theorem and density of finite tensors.
On a globally stabilizing twist the normalized tensor intertwiner equals
multiplication by that twist, since both preserve the nonzero global
functional and their ratio is scalar. Thus labels survive exactly when
their product on $S_\pi$ is trivial. The all-trivial member survives with
nonzero coefficient, since the orbit average preserves that functional.
Within a sector, local overlap also makes the sums over *all* $A^\vee$
twists agree at good places since local characters extend to $A$.
Isobaric uniqueness gives the same orbit. This proves the bound of one
per sector on the actual quotient.

Let $\pi$ be a starting cusp and $\pi'$ a candidate in another sector.
Write $\lambda$ for the ratio of the target and starting extensions,
$\mu=\lambda\circ N$. Only $\mu$ is necessarily Hecke. A common member
requires
$$
 \pi'_v\otimes\lambda_v\simeq\pi_v\otimes\beta_v,\quad
 \beta_v\in D_v^\vee\quad(\text{all }v),\qquad
 \mathrm{BC}_{K/F}\pi'=(\mathrm{BC}_{K/F}\pi)\otimes\mu^{-1}. \tag{1}
$$
The second assertion follows from the first by restriction and isobaric
uniqueness over $K$. Base change is through cyclic towers, independent
of the tower by good places. The first assertion already implies
$\omega_{\pi'}=\omega_\pi\lambda^{-n}$ since $\beta_v^n=1$.
It also implies equality of the global stabilizers by testing global
twists locally. After restoring the right twists the local identifications
on $B_v$ preserve normalized labels, since determinant twists are trivial
on unipotents and the Whittaker line is unique. They preserve the
reference lines almost everywhere by uniqueness of the GL spherical line
and unramifiedness of the twists there. Hence (1) at every place is
sufficient for exactly the same occurring members. In particular sector
counts for one contributing orbit are valid for every member it supplies.

Choose a line $U\subset A$, $L=K^U$, a generator $s$ of
$\operatorname{Gal}(L/F)$ and a character $\eta$ cutting out $K/L$.
Use pullback $\nu^s(a)=\nu(sa)$, and identify order-$p$ characters with
additive $\mathbf F_p$ characters after fixing a primitive root of unity.
Cyclic descent gives a Hecke character $\nu$ on $L$ pulling back to
$\mu$, and
$$
                          \nu^s/\nu=\eta^b . \tag{2}
$$
The shift $b$ is independent of the descent since $\eta$ is invariant.
It is additive in the sector change. If $b=0$, descend $\nu$ to a Hecke
character of $F$, necessarily equal to $\lambda$ on $NJ_K$, impossible
for a nonidentity sector change. Conversely, for trivial change
$\lambda|_{NJ_K}$ factors through $NJ_K/NK^\times$ **and kills the
entire rational intersection**. Thus it extends from the norm subgroup
of $C_F$ to a Hecke character of $F$. So (2) bijects the shifts with
$\mathbf F_p$. For an explicit pairing see [Packets §3](BIQUADRATIC-NORM-PACKETS.md):
if $\eta(x)=\zeta_p$ and $sx/x=cN_{K/L}y$, $c\in L^\times$, then
$\zeta_p^b=\mu(y)=\lambda(N_{L/F}c^{-1})$.

**Exhaustion.** In a prime cyclic step a cusp stays cuspidal or splits
into $p$ distinct conjugate cusps, with the fibre and converse in
Henniart's Theorems 1–3. After two steps the blocks form a transitive
$A$-orbit with uniform multiplicities, by conjugating the upper orbit
over each lower block. If a block has a nontrivial stabilizer take $U$
inside it. No upper step from a lower cusp can then split since $U$ fixes
every final block. There are at most $p$ blocks with repetitions. If
the stabilizer is trivial both steps split and there are $p^2$ distinct
blocks. This proves the list in §1.

## 3. Audit of the repeated row and the two extremes

For an invariant cusp $\tau$ over $K$, the descents to $L$ are distinct
$\sigma\otimes\eta^i$, $i\in\mathbf F_p$, since the upper base change
is cuspidal. Write $\sigma^s=\sigma\otimes\eta^e$. A single cuspidal
block downstairs with base change $\tau$ requires and admits $e=0$.
A cuspidal descent of $\tau^{\boxplus p}$ requires and admits $e\ne0$,
since the entire line must be a transitive orbit. For (1) in a target
sector the exponent is $e-b$. This already proves the single-cusp count.
For the repeated case exactly one shift fails. In the free case inducing
one upper block in two cyclic steps gives a cusp for every shift,
since the upper orbits are disjoint translates.

**Attempted local failure in c9170c98 §3.** In the repeated case the lower
base change of the candidate is the sum of the whole line twisted by
$\nu^{-1}$. At each $w\mid v$ the ratio of $\nu_w$ to
$\lambda_v\circ N_{L_w/F_v}$ is a power of $\eta_w$, by restriction to
$K$. It merely permutes this sum, counting repetitions even when the
local twists are not distinct. Thus after correcting by $\lambda_v$
the two parameters have equal restrictions to $L_w$. Equal restrictions
alone would be inadequate. Here each cusp is fixed by every character
for $L/F$ since its lower base change splits fully. These characters
surject onto the dual of the local quotient. For either local parameter
$P$, induction of its restriction is therefore $[L_w:F_v]$ copies of
$P$ by the projection formula. Cancelling proves equality, including
for ramified and archimedean places. Keep the Deligne $\mathrm{SL}_2$
in the semisimple parameter category. This proves (1) with $\beta_v=1$
and the normalized-member argument of §2 applies. For clarity the
cancellation is
$$
 \operatorname{Ind}_{W_{L_w}}^{W_{F_v}}
     \operatorname{Res}_{W_{L_w}}P
   \simeq \bigoplus_{\delta\in\operatorname{Gal}(L_w/F_v)^\vee}
                     P\otimes\delta
   \simeq P^{\oplus[L_w:F_v]} .
$$
Without the last isomorphism even distinct quotient characters have
equal restrictions. Alternatively, in
both the repeated and free cases the descent of the upper multiset is
unique among cusps by the two cyclic fibre theorems. Thus every $A^\vee$
twist fixes it, and the same cancellation works directly over $K_w$.
This also proves the free count.

The repeated-row comparison of c9170c98 holds even with a fixed
unitary automorphic central character $\omega$. Indeed extend $\omega$
to a Hecke character $\xi$ of $K$ by character extension from the compact
image of the norm-one torus quotient in $C_K$ (the kernel before taking
the quotient consists of its rational points). On matrix representatives
factor off $\xi(z)$, leaving scalar $a\mapsto\xi(a^r)^{-1}$ before
sector division. This has the same effect in every sector, and the
common right factor $\xi(z)$ cancels from the comparison. The examples
and spectrum assertion here use $\omega=1$.

**Attempted determinant failure in c9170c98 §4.** For any $k$ and any
unitary Hecke character $\chi$ of $F$ one can take a rank-$k$ unitary
cusp $\rho$ of determinant $\chi$ remaining cuspidal over $K$. For $k=1$
use $\chi$. Otherwise choose a cyclic degree-$k$ field $R/F$ disjoint
from $K$ by using the degree-$k$ subfield of a rational cyclotomic field
of fresh prime conductor $q\equiv1\bmod k$ unramified in $K$. Total
ramification survives unramified base extension. Prescribe on $C_F$
the restriction $\chi\epsilon_{R/F}^{-1}$ of the inducing character
of $C_R$, with $\epsilon$ the regular permutation sign. Above a large
prime of $F$ split in $RK$ and away from the scalar conductor prescribe
distinct unit characters with product one (inverse pairs, adding 1 in
odd degree). The map $C_F\to C_R$ is injective since a scalar idèle principal
in $R$ is principal in $F$. Its image is closed by compactness of norm-one
idèle classes and the proper power map on the positive module. Its
intersection with these local units consists of diagonal units, since
a principal discrepancy is Galois fixed by inspecting the other places.
The consistent character on the product with a compact subgroup is
continuous and extends by character extension. The labels force a free
orbit even after base change to $K$. The induced determinant is the
permutation sign times the scalar restriction, by the determinant of
induction on Frobenius cycles and degree-one uniqueness. Disjoint base
change commutes with this induction by the good-place Mackey formula.
In a tower of prime steps, disjoint upper orbits keep each step
cuspidal. This verifies the construction even for composite $k$.

For the repeated example choose $b\ne0$ in (2), $k=n/p$ and
$\chi=(\nu|_{J_F})^{-k/p}$. Then
$\sigma=\mathrm{BC}_{L/F}\rho\otimes\nu$ has cuspidal upper base change
and exponent $b$. The cusp $\mathrm{AI}_{L/F}\sigma$ has determinant
$\epsilon_{L/F}^k\chi^p(\nu|_{J_F})^k=1$. The sign is trivial for odd
$p$ and $k$ is even at two. The character prescribed here is genuinely
Hecke and the exponent integral. This resolves both proposed failure
points affirmatively.

For the single row take $k=n,\chi=1$ in the construction. For the free
row take an abelian compositum of $K$ with a disjoint cyclic degree-$r$
field and induce a character with free orbit and scalar restriction
inverse to the permutation sign, using the same unit labels. The prime
tower argument gives a cusp whose base change has $p^2$ distinct blocks
(the inducing orbit breaks into $p^2$ disjoint orbits over $K$).
The all-trivial label of §2 gives actual occurrence in each example.

## 4. The intermediate row

Suppose the upper blocks are $p$ distinct conjugates and take their
stabilizer as $U$. Then $\pi=\mathrm{AI}_{L/F}\sigma$ with
$\tau=\mathrm{BC}_{K/L}\sigma$ cuspidal and having $p$ distinct
conjugates over $F$. For every shift a candidate is
$\mathrm{AI}_{L/F}(\sigma\otimes\nu^{-1})$. It is cuspidal since the
upper conjugates remain distinct. All cusp candidates giving that upper
sum differ by an $A^\vee$ twist, since the descents of the chosen upper
block differ by powers of $\eta$, pulled back from $A^\vee$.
The stabilizer in each case is $U^\perp$. A further twist would have to
preserve the individual intermediate cusp, since its conjugates have
different upper blocks, and this contradicts upper cuspidality.

At $D_v\ne U$ the stabilizer surjects onto $D_v^\vee$, so cancellation
over $K_w$ as in §3 applies. At $D_v=U$, $L$ splits over $v$. Let $P_i$
be the parameter of $\sigma$ at $s^iw_0$ over $v$ and $x_v$ the common
vertical character from $\eta$. Write twists additively, so $P+c x_v$
means $P\otimes x_v^c$. By (2) the local ratios $\nu_{s^iw_0}/\lambda_v$
are powers of $x_v$ with exponents progressing by $b$. Absorbing their
initial exponent into a common twist, the exact test is
$$
 \bigoplus_{i\in\mathbf F_p}(P_i-i b x_v)
       \ \simeq\ \left(\bigoplus_i P_i\right)+a_v x_v
        \quad\text{for some }a_v\in\mathbf F_p .                 \tag{3}
$$
Indeed this is (1) by the split-place sum. In particular the scalar
correction is automatic when the test passes, also visibly here since
$p\mid\dim P_i$. Multiplicity equals the number of $b$ passing at all
these places. This is a classification for an individual packet. The
rest of the proof establishes the range of this test.

**Local design.** Let $p$ be odd. Fix any subset $I\subset\mathbf F_p$
containing 0. Suppose, first in rank $p^2$, that at a test place
$$
                   P_i=\bigoplus_{j\in\mathbf F_p}(H_j+i j x_v)
                                                        \tag{4}
$$
for local order-dividing-$p$ characters $H_j$. In the shifted sum the
column $j=b$ contributes $p$ copies of $H_b$, and every other column
contributes the full coset $H_j+\langle x_v\rangle$ once. Thus (3) holds
iff $H_b-H_0\in\langle x_v\rangle$. For necessity compare multisets
inside the coset of $H_0$. If the exceptional column leaves this coset,
a nonconstant multiplicity function there would have to be a translate
of a constant one. For sufficiency the two missing full cosets are the
same and one common translation matches the exceptional terms.
Let $x_v$ be unramified, and give $H_j$ trivial inertia for $j\in I$
and a fixed nontrivial inertia character otherwise. Then exactly $I$
passes. At any other place of this form with all characters unramified
every shift passes. The task is to enforce (4) globally without imposing
any extra exclusions.

## 5. Two elementary tools for globalizing (4)

Identify order-dividing-$p$ characters with continuous homomorphisms
into the trivial module $\mathbf F_p$, using class field theory with
consistent reciprocity. Write $G_D$ for the absolute Galois group of a
field $D$ in this section.

**Character prescription.** For a number field $D$ and finite set $S$
including the infinite places, allow full character prescriptions on
$D_v^\times$ at $S$, and unit prescriptions on $\mathcal O_v^\times$
outside $S$, zero almost everywhere. The image of global order-dividing-$p$
characters in this data space has finite codimension. In fact the only
test is vanishing of the prescribed functional on
$$
 V_S(D)=\{a\in D^\times:\operatorname{ord}_v a\in p\mathbf Z
                    \ (v\notin S)\}/D^{\times p}.                \tag{5}
$$
Away from $S$ evaluate on the unit part of $a$, independent of the
uniformizer because of the valuation condition. This space is finite by
the $S$-unit theorem and finiteness of class group $p$-torsion. Extend
the prescriptions to idèles by initially giving uniformizers outside
$S$ value zero. To kill the restriction on principal elements we may
add any functional of the outside valuations modulo $p$, which take
values in a direct sum. This is possible exactly on vanishing on the
kernel (5), by linear extension. The result is continuous as it has only
finitely many nonzero unit restrictions. This proves the assertion,
also giving finite codimension after discarding any of the prescriptions.

We will need the following stronger version over a cyclic degree-$p$
extension $M/F$ disjoint from $K$. With $D=M$ and $S$ arbitrary as above,
one can prescribe **all** local characters at $S$ and require no new
ramification except above primes of $F$ split in $M$ with Frobenius in
$A$ **outside $U$**. These are places where (3) is not tested.
Indeed unit functionals at the allowed extra primes span $V_S(M)^*$.
For a nonzero class of $a$, put $M'=M(\mu_p)$. It remains a nonpower by
coprime degree. In a common finite normal closure over $F$ containing
$KM'$ and $M'(a^{1/p})$, the subgroup fixing $M'$ surjects onto $A$
and onto the degree-$p$ Kummer group. The first surjection follows from
disjointness and $[M':M]\mid p-1$. Choose an element outside the two
proper subgroups given by inverse image of $U$ and kernel on the Kummer
field. Two proper subgroups cannot cover a group. Chebotarev gives a
fresh prime and a place with this Frobenius, split in $M'$ over $F$
since $M'/F$ is Galois. The unit $a$ there (avoid its support and $p$)
is a nonpower even in the residue field. This detects the class by a
unit character. Finite-dimensional duality now cancels any obstruction
in (5) with finitely many allowed unit prescriptions.

**Central cochains.** For two additive characters $d,e$ on $G_D$,
we use a continuous cochain $z$ with
$$
               z(gh)=z(g)+z(h)+d(g)e(h).                       \tag{6}
$$
It exists if the cup product vanishes locally everywhere. Indeed
$H^2(D,\mathbf F_p)$ injects into the product of the local groups by
restriction to $D(\mu_p)$, Kummer theory, Brauer local-global injectivity
and corestriction of coprime degree. Equation (6) is the resulting
coboundary equation. If both characters are unramified the local
obstruction is zero, for on the unramified quotient one can use
$d(\mathrm{Fr})e(\mathrm{Fr})\binom m2$ on the $m$th power of Frobenius
modulo $p$. We use odd $p$. Any other solution differs there by a local
character. In particular its inertia restriction is a unit character.
The triple $(d,e,z)$ is a homomorphism to the upper unitriangular
three-by-three group over $\mathbf F_p$, of exponent $p$.
On $\ker d$, $z$ is a character and
$$
               z(ghg^{-1})=z(h)+d(g)e(h)\quad(d(h)=0).          \tag{7}
$$

## 6. The two-stage construction in rank $p^2$ for odd $p$

Choose independent characters $u,x$ cutting out $K/F$ with $u$ cutting
out $L/F$, $u(s)=1$, $x|_{G_L}=\eta$. We build a cyclic degree-$p$
extension $M/F$ disjoint from $K$, and a character $\psi$ of $M$ whose
conjugates progress by $x$. A second application of (6) will give (4).

**First stage, including the ramification constraint.** Choose a finite
set $S$ of places of $F$ containing infinity, those above $p$ and all
ramification of $K$. There is an infinite-dimensional space of
characters $d$ split on $S$ and unramified outside a set $T$ of primes
split completely in $K$. For example take restrictions of the order-$p$
characters of distinct rational prime conductors $q\equiv1\bmod p$,
split completely in the normal closure of $K$ and in the field generated
by $\mu_p$ and the $p$th roots of the rational primes below the finite
places in $S$. Avoid those primes. This makes those rational primes
$p$th powers modulo $q$, and the fresh ramification proves independence.
Let $T$ be the union of the places above the chosen conductors.

For each basis character solve (6) over $F$ with $(d,e)=(d,x)$, and
extend the choice of solution $y$ linearly in $d$. At $S$ the first
character vanishes, at $T$ the second vanishes, elsewhere both are
unramified. We can choose $d\ne0$ and correct $y$ by a global character
so that

* $y$ vanishes on a fixed decomposition group at each place of $S$,
* $y$ vanishes on inertia outside $S\cup T$.

Indeed record the character at $S$ and unit restrictions elsewhere
outside $T$. These data depend linearly on $d$, have finite support on
units because the triples have finite image, and the image of global
characters has finite codimension by (5). The map from our infinite
space to this finite-dimensional cokernel has nonzero kernel. Subtract
an appropriate global character for a nonzero vector in it. This step
prevents uncontrolled ramification in the next cup product.

Let $M$ be cut out by $d$. Every nonzero choice ramifies at a fresh
prime, so $M\cap K=F$. Put $\psi=y|_{G_M}$, and choose an automorphism
$t$ with $d(t)=1$, fixing $K$. Then
$\psi^t=\psi+x|_{G_M}$ by (7). The character $\psi$ is independent of
the restrictions of $u,x$, since those are invariant under $t$ and
$x|_{G_M}\ne0$.

**Second stage.** Put $E=LM$. Over $M$ solve (6) for
$(u|_{G_M},\psi)$, writing the solution as $z$. Here it is important
that vanishing at one chosen decomposition group in the first stage
did not assert vanishing at all its conjugates. Above $S$ the local
characters $\psi$ are multiples of $x$, by (7) and splitting in $M$.
The local characters $u,x$ are proportional whenever both are nonzero,
by local cyclicity of $K/F$. Their cup therefore vanishes by skew
symmetry at odd $p$. Above $T$ the character $u$ vanishes. Elsewhere
both are unramified, verifying the second application of (6).

Set $\Theta=z|_{G_E}$, a character of $E$. Lift $s$ to fix $M$ with
$u(s)=1$. Then
$$
                \Theta^s=\Theta+\psi|_{G_E}.                   \tag{8}
$$
Also $\Theta|_{J_M}=1$ in multiplicative notation. Indeed this scalar
restriction corresponds to transfer from $G_M$ to $G_E$. An element
outside $G_E$ transfers to its $p$th power, killed under the triple in
(6). For an element inside, sum the $p$ conjugate values using (8).
Both $p$ and $\binom p2$ vanish in $\mathbf F_p$. We may add to
$\Theta$ the pullback of any order-dividing-$p$ character of $M$
without affecting (8) or this scalar restriction.

**Arrange the local values.** At a place of type $D_v=U$ the field $L$
splits. If $M$ does not split there, $x_v$ becomes trivial over $M$.
Indeed $S$ splits in $M$, $T$ splits in $K$, and elsewhere the two
nontrivial local extensions are both unramified of degree $p$. At such
a place each local induction from $E/L$ is fixed by $x_v$, so every
shift passes.

Now suppose $D_v=U$ and $M$ splits as well. Over a chosen place of $L$
the $p$ places of $E$ are indexed by $t^j$. The values of $\psi$ on the
corresponding places of $M$ form an arithmetic progression with step
$x_v$. They are all multiples of $x_v$, since above $S$ this was checked,
and elsewhere here $\psi,x_v$ are unramified with $x_v\ne0$. Start
the indexing where $\psi$ is zero. Let $H_j$ be the local characters
of $\Theta$ on that row of places of $E$. Since $s$ and $t$ commute
on $E$, (8) gives exactly (4) for the split local induction from $E/L$.
All choices of $H_j$ here are locally adjustable independently on this
one row by the allowed pullback from $M$.

Choose a fresh finite test prime $v_*$ of this type split also in
$F(\mu_p)$, and a different fresh prime $v_0$ split in $KM F(\mu_p)$.
Use Chebotarev and coprime degrees, avoiding $p$ and all current
ramification. At $v_*$ impose $H_j=0$ for $j\in I$ and a fixed ramified
order-$p$ character for $j\notin I$, available by the residue field size.
At $v_0$ impose a nonconstant inertia list on the $p$ places in one
row, for example a nonzero order-$p$ character in one column and zero
in the others. This same inertia list then holds in every row by (8)
and unramifiedness of $\psi$ there. At the finitely many other places
with $D_v=U$ and $M$ split where $\Theta$ or $K$ is ramified, impose
$H_j=0$ for all $j$. Take all these prescriptions on $M$ by differences
from the original row. Apply the stronger prescription lemma in §5.
Any new ramification lies over $D_v\ne U$, so the list is now sufficient
at **all** places. Continue to write $\Theta$ for the corrected character.

**Global cuspidality.** The $p^2$ conjugates of $\Theta$ remain distinct
after pullback to $EK$. Distinct column shifts have different inertia
lists at $v_0$, since a nonconstant list of prime length has trivial
translation stabilizer. For a row shift alone use (8) and nontriviality
of $\psi$ on $G_{EK}$ by independence of $\psi,u,x$ over $M$.
Consequently
$$
           \sigma=\mathrm{AI}_{E/L}\Theta,\qquad
           \pi=\mathrm{AI}_{L/F}\sigma
$$
are cuspidal by the cyclic orbit theorems. Over $K$ the first induction
remains cuspidal by disjoint interchange over $L$ since $E\cap K=L$.
The $p$ row translates give distinct upper blocks by their disjoint
inducing orbits. The determinant of $\pi$ is trivial by the scalar
calculation in (8) and the trivial regular sign at odd order. Thus this
is a trivial-sector example. At $v_*$ precisely $I$ passes (3), and
every other place imposes no exclusion. The member with trivial labels
occurs in exactly $|I|$ sectors, with nonzero Whittaker coefficient in
each. Every other originally surviving member occurs in exactly the
same sectors by §2. The assertion about the fixed Whittaker datum
applies only to the trivial labels.

## 7. Every permitted rank and a counterexample on a specified field

Let $r>1$. It is important that increasing the rank not erase the
obstruction at $v_*$. Choose a cyclic degree-$r$ extension $R/F$
totally ramified at a fresh prime and split at $v_*$. As in §3 use a
rational prime conductor $q$ unramified in all fields used so far,
including the normal closure of the field of $\Theta$. Additionally
require $q$ to split in $\mathbf Q(\zeta_r,l^{1/r})$ for $l$ the
rational prime below $v_*$. Then $l$ is an $r$th power modulo $q$,
so splits in the degree-$r$ cyclotomic subfield used to define $R$.
Chebotarev gives such $q$. In particular $R$ is disjoint over $F$
from $EK$ and the finite Galois extension containing all conjugates
of $\Theta$ and $EK$.

At $v_*$ denote the chosen inertia character in §6 by $h$. Choose a
Hecke character $\kappa$ of $R$ with scalar restriction
$\epsilon_{R/F}^{-1}$ and $r$ unit labels above $v_*$ in **distinct
cosets modulo $\langle h\rangle$**, with product one. Indeed the sign
is locally trivial there. Use inverse pairs and possibly 1 as in §3,
taking sufficiently high order characters of residue-characteristic
power order (the principal units have infinite pro-$l$ part, $l\ne p$).
Set
$$
  \Theta_r=(\Theta\circ N_{ER/E})(\kappa\circ N_{ER/R}),\qquad
  \sigma_r=\mathrm{AI}_{ER/L}\Theta_r,\qquad
  \pi_r=\mathrm{AI}_{L/F}\sigma_r .
$$
Use towers of prime cyclic inductions. The full $p^2r$ conjugates remain
distinct over $EKR$. Changes of $R$-index are distinguished by the
inertia cosets at $v_*$ even after passage to the unramified $K$-completion
(unit norm surjectivity). At fixed $R$-index the differences of the
$\Theta$ conjugates stay nontrivial after adjoining $R$ by disjointness.
This proves both cuspidality and the same $p$-block pattern over $K$.
The determinant is
$$
 \epsilon_{E/F}^{r}\epsilon_{R/F}^{p^2}
   (\Theta|_{J_F})^r(\kappa|_{J_F})^{p^2}=1
$$
by the product permutation action and the two scalar prescriptions.

Locally each $P_i$ in (3) is now tensored by the same local parameter
of $\mathrm{AI}_{R/F}\kappa$. This is the tensor identity for induction
from disjoint factors. To see it also at nonsplit places, the global
coset set for $ER/L$ is the product of those for $E/L$ and $LR/L$,
and the multiplier of a coset arrow is the product of the two character
multipliers by local norm compatibility. Restrict to the local Weil group
and decompose into its orbits to get the local induction sum. The second
factor at the places of (3) is the one over $F_v$ since $L$ splits
there. All these local induction statements at finite places follow
from Henniart, Thm 5, iterated with the split factors included. There
are no archimedean places of type $U$ at odd $p$.

Consequently every passing shift still passes. At $v_*$, separate the
resulting direct sums by inertia modulo $\langle h\rangle$. Each coset
contains precisely one $\kappa$ factor, since every original inertia
label lies in $\langle h\rangle$ and $x_v$ is unramified. The translating
character in (3) cannot exchange these cosets. Cancelling one character
in one coset recovers the original test. Thus no failing shift becomes
admissible. This proves the theorem for all $r$.

**First strict counterexample.** Take $p=5$, $F=\mathbf Q$, $n=25$,
and $K$ the compositum of the degree-five subfields of the cyclotomic
fields of conductors 11 and 241. They are disjoint by ramification.
Each conductor splits in the other field since
$241^2\equiv1\bmod11$ and $11^{48}\equiv1\bmod241$. Thus every
decomposition group is cyclic. Take $L$ the first subfield and use
$I=\{0,1\}$ in §6. The five columns at the test place have inertia
$0,0,h,h,h$. Exactly two shifts pass. The resulting determinant-one
cuspidal induction contributes a Whittaker member of multiplicity **2**,
outside $\{1,4,5\}$. With $I=\{0,1,2\}$ one gets **3** on the same
group. This is an existence construction with specified ground fields
and local prescriptions. The auxiliary characters are obtained by the
proved selection arguments, without numerical claims about their conductors.

## 8. Dependencies and replay

* [Henniart, *Induction automorphe globale pour les corps de nombres*,
  Bull. SMF 140 (2012), §§1.8–1.14, Thms 1–5](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=5)
  gives the cyclic block and fibre assertions, induction, local
  restriction including archimedean places and local induction at finite
  places. The cuspidality of a prime-step induction of a free orbit
  follows from Thms 1–3 together. We use transitivity of the parameter
  operations, with global identifications by almost-all-place uniqueness.
* For the GL cusp space see [Shalika, Ann. Math. 100 (1974),
  171–193](https://doi.org/10.2307/1971071), Gelfand–Kazhdan,
  *Representations of the group GL(n,K) where K is a local field*
  (1975), 95–118, and [Jacquet–Shalika, *On Euler products and the
  classification of automorphic forms II*, Thm 4.2 and §4.4](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf).
  Compare the rank-two support argument of [Labesse–Langlands,
  proof of Prop. 6.5](https://publications.ias.edu/sites/default/files/l-indistinguishability-for-sl2_rpl_0.pdf#page=42).
* For the knot see Tate in Cassels–Fröhlich, *Algebraic Number Theory*,
  exercise 5.6, and [Frei–Loughran–Newton, Thm 6.1](https://arxiv.org/pdf/1508.02518#page=34).
  For reciprocity, conjugation and transfer see [Tate, *Number theoretic
  background*, §§1.1–1.2](https://ncatlab.org/nlab/files/TateNumberTheory.pdf).
  Other standard inputs are local and global class field theory,
  Kummer theory, restriction–corestriction, the Brauer exact sequence
  (e.g. [Milne, *Class Field Theory*, VIII §4](https://www.jmilne.org/math/CourseNotes/CFT.pdf#page=248)),
  the unit and class group theorems, Chebotarev and continuous character
  extension from closed subgroups. The two controlled character choices
  are proved in §§5–6. No Grunwald theorem with restricted auxiliary
  ramification is assumed.
* Run **python3 check_biquadratic_full_spectrum.py** beside this note.
  [The finite checks](check_biquadratic_full_spectrum.py) verify the
  conductor tests, the cochain group identities, the difference between
  restriction and stabilized restriction, the repeated descent line
  and the shifted multisets including the enlarged ranks. They do not
  certify global character existence or automorphic occurrence.

This argument concerns the determinant-norm group and trivial central
character. It does not assert a prescribed subset theorem for general
central characters, residual representations or nonabelian norm groups.
