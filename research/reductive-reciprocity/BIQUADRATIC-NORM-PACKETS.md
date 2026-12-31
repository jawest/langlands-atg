# Biquadratic norm packets — the sector that loses cuspidality

At 80c99b642518007da775aa46694cf344ce7799b4. Companion to
[Full knot, §§2–4](FULL-KNOT-CUSPIDAL-MULTIPLICITY.md) and
[Cyclic descent](CYCLIC-NORM-PACKET-DESCENT.md). All the occurrence results
below are classical, including for nonalgebraic cusps. No Galois avatar
of a cuspidal block, pinned GL conjecture or noncyclic descent theorem
is assumed.

## 1. Verdict and range

Take $F=\mathbf Q$, $K=F(\sqrt{13},\sqrt{17})$, $n=4$, $T=R^1_{K/F}\mathbf G_m$,
$H=(\mathrm{SL}_4\times T)/\{(zI,z):z^4=1\}$. Work at trivial central
character. For a GL cusp in the trivial left sector the table gives
the **total cuspidal multiplicity of each right constituent it contributes**.
It does not count abstract constituents killed by the support projection.

| GL base change to $K$ | multiplicity |
|---|---:|
| one cusp | 1 |
| $\tau\boxplus\tau$, $\tau$ cuspidal of rank two | **1** |
| two distinct conjugate cusps | 1 or 2, exact finite test in §5 |
| four distinct conjugate characters | **2** |

In particular the conjectured exclusion holds. In the repeated row the
other sector forces a sum of noncuspidal type, even before the local member
test. In the third row even the global obstruction and the unramified tests
together can miss a local failure. Section 6 constructs examples.

More generally let $K/F$ be a number field extension with
$A=\operatorname{Gal}(K/F)=C_p^2$ for a prime $p$, **all decomposition
groups cyclic**, and $n=p^2 r$. Use $H$ with coupling $z^r$ and the same
trivial centre character. The four rows become respectively one cusp,
$p$ identical copies of an invariant cusp, $p$ distinct blocks, and a
free orbit of $p^2$ blocks. Their answers are $1$, **$p-1$**, the local
sum in §5, and **$p$**. One can start from any contributing sector by
using ratios of the corrections. The answer is the same for every
contributing member of that packet. The finite reduction in §5 is specific
to $p=2,n=4$. We give a rank-nine instance of the $p-1$ phenomenon.

## 2. What a common right representation forces

Write $J_E$ for idèles, $N=N_{K/F}$, $G=\mathrm{GL}_n$, and set
$$
 D=(F^\times\cap NJ_K)/NK^\times,\quad
 B=\{g\in G(\mathbf A_F):\det g\in NJ_K\},\quad
 \Gamma=G(F)\cap B,\quad \Gamma'=\det^{-1}(NK^\times)\cap G(F).
$$
Here $|D|=p$ by Tate's knot theorem (references in §7), since the
local exterior squares vanish and $\bigwedge^2 A=C_p$. We compute the
actual pairing below. In our rational example the odd ramified primes
split in the other quadratic field by $17\equiv4\bmod13$ and reciprocity,
2 is unramified and infinity splits.

Represent $H$ by pairs $(g,t)$ with $Nt=\det g$, modulo $(aI,a^r)$.
Indeed divide by a geometric $n$th root of the determinant. Hilbert 90
for the split scalar kernel gives representatives over fields and integral
lifting at good places gives them adelically. Modulo the centre the matrix
image is $B$ modulo scalars, with rational image from $\Gamma'$.
Rational scalars lie in $\Gamma'$ and adelic scalars in $B$. Thus the
trivial-central-character cusp space is that of left $\Gamma'$-invariant
cusps on $B$ trivial on scalars. Integrate modulo centre, choosing compatible
quotient measures. The maps are open by local norm openness and integral
unit norms almost everywhere. Unipotent radicals are unchanged and
rational parabolics of a given type are conjugate under $\mathrm{SL}_n(F)$
by determinant adjustment.

The left quotient $\Gamma/\Gamma'=D$ acts by positive evaluation. For
$l\in D^\vee$ choose a continuous unitary character $\lambda$ of $J_F$
restricting to $l$ on $F^\times\cap NJ_K$ (closed discrete subgroup,
then character extension). Take $1$ for the trivial sector. Put
$$
                         \mu=\lambda\circ N .
$$
This is an $A$-invariant Hecke character on $K$ since $\lambda$ kills
$NK^\times$. In general $\lambda$ is **not** Hecke. Dividing a form
in sector $l$ by $\lambda(\det g)$ gives $\Gamma$-invariance and scalar
character $\lambda^{-n}$, Hecke because $a^n=N(a^r)$ for $a\in F^\times$.
In particular the other GL space in rank four has scalar
**$\lambda^{-4}$**, even though we started with trivial centre.

By global reciprocity $G(F)B$ is the kernel of the determinant Artin map
to $A$. Extension by zero identifies this divided space with ordinary
GL cusps of that scalar character supported on this kernel modulo $G(F)$.
Indeed on $G(F)B$ move the rational left multiplier through a constant
term, conjugating its radical. Elsewhere the extension's constant terms
vanish by determinant. The support is clopen. On the right multiply the
restriction to $B$ back by $\lambda\circ\det$.

Here are the member and uniqueness details needed below.

1. The support projector is the average of multiplication by
   $\beta\circ\det$ over $\beta\in A^\vee$. GL cuspidal multiplicity
   one identifies the fixed space of each twisting orbit with the fixed
   space in one summand under its stabilizer $S_\pi\subset A^\vee$.
   The remaining coordinates are its translates. In particular there
   is no factor equal to the size of the orbit.
2. At $v$ write $D_v\subset A$ for the decomposition group, so
   $G(F_v)/B_v=D_v$ by local reciprocity. The bounded commutant on
   restriction splits under this finite abelian quotient into twist
   intertwiners, each of dimension at most one by Schur. Normalize the
   nonzero ones to preserve a fixed local Whittaker functional for a
   single global datum. This gives a unitary group law by uniqueness
   (start with a unitary intertwiner and use its finite power). The
   commutant is therefore the group algebra of the local self-twists
   through $D_v$. The simultaneous eigencharacters label inequivalent
   constituents, each once. A local overlap of two restrictions forces
   a twist by a character of $D_v$ by the same decomposition on Hom.
3. The trivial label contains the spherical line almost everywhere.
   Use a factorizable vector with nonzero global Whittaker coefficient
   at the identity. The intertwiners preserve the spherical line at
   good places and holding the other factors fixed forces eigenvalue
   one there. Expanding finite tensors now gives the Hilbert direct sum
   of the choices with trivial label almost everywhere. Each restricted
   product is irreducible since the finite factor algebras generate all
   matrices on each finite tensor product in the weak closure, and
   testing on finite tensors with common reference tail makes their
   joint commutant scalar. Distinct labels differ locally.
4. Global multiplication by a stabilizing character on $\pi$ equals
   the restricted tensor of the normalized intertwiners. The scalar
   between them is one by the global Whittaker functional, fixed by
   both. Thus precisely the labels whose product restricts trivially
   to $S_\pi$ survive. The all-trivial member survives with nonzero
   global coefficient, since the translates in the support average
   all preserve that coefficient. Division and restoration of sector
   characters are trivial along the unipotent.
5. In one sector an overlap forces the sums over **all** $A^\vee$ twists
   of the GL cusps to agree at good places, since every local quotient
   character extends to $A$. Isobaric uniqueness gives the same orbit.
   Thus each sector supplies at most one copy.

In comparing the trivial sector $\pi$ with sector $l$ represented by
$\pi_l$, a common right constituent therefore forces, at **every** place,
$$
 \pi_{l,v}\otimes\lambda_v\simeq\pi_v\otimes\beta_v,\qquad
 \beta_v\in D_v^\vee,\qquad \omega_{\pi_l}=\lambda^{-n}.
 \tag{1}
$$
Twists of GL forms always mean by determinant. Write $\mathrm{BC}_K$
for base change from $F$ up a tower of two prime cyclic steps. The result
is tower-independent by the good-place calculation and isobaric uniqueness.
By restriction of local parameters and cancellation of $\beta_v$ over $K$,
$$
         \mathrm{BC}_K\pi_l=(\mathrm{BC}_K\pi)\otimes\mu^{-1}.
 \tag{2}
$$
This uses global uniqueness **over $K$**, never automorphy of
$\pi\otimes\lambda^{-1}$ over $F$. Conversely when the local comparisons
in (1) hold, the scalar identity follows too since all $\beta_v^n=1$.
Local identifications respect the normalized labels by Whittaker uniqueness,
as determinant twists leave the unipotent unchanged. When the global
stabilizers agree, the same surviving members therefore occur in both
sectors. The comparison from any starting sector uses
$\lambda=\lambda_{\rm target}/\lambda_{\rm start}$ and scalar ratio
$\lambda^{-n}$ in (1).

## 3. The knot-to-commutator map with its orientation

Choose a basis $s,t$ of $A$, $U=\langle s\rangle$, $L=K^U$,
$\theta=t|_L$, and $\eta$ the Hecke character cutting out $K/L$
with $\eta(s)=\zeta_p$ in Artin coordinates. Use arithmetic Artin for
the following character calculations and write $\nu^\theta(x)=\nu(\theta x)$.
Use this pullback convention also for forms. The character $\eta$ is
$\theta$-invariant and extends in the sense of base change from a character
in $A^\vee$ by norm functoriality.

For an $A$-invariant unitary cusp $\tau$ over $K$, descend it cyclically
to $\sigma$ over $L$. Its descents are the $p$ **distinct**
$\sigma\otimes\eta^j$, by cyclic cuspidality and the fibre theorem.
Consequently there is a unique $e=e_{t,s}(\tau)\in\mathbf F_p$ such that
$$
                     \sigma^\theta=\sigma\otimes\eta^e .
 \tag{3}
$$
It is independent of the descent. It vanishes exactly when $\tau$
descends cuspidally to $F$, by applying cyclic descent again. In one
direction if a cusp over $F$ has cuspidal base change over $K$, its
intermediate base change must still be cuspidal by additivity.

Apply this first to $\mu=\lambda N$, using a character descent $\nu$
to $L$. Put $b_l=e_{t,s}(\mu)$. The following explicit identity gives
more than nonvanishing. Choose $x\in J_L$ with Artin symbol $s$ for $K/L$.
Since $\eta(\theta x/x)=1$, write
$$
        \theta x/x=c\,N_{K/L}y,\qquad c\in L^\times,\ y\in J_K .
$$
Then $N_{L/F}(c)^{-1}=Ny$ and
$$
 \boxed{\quad
 \zeta_p^{b_l}=\nu(\theta x/x)=\mu(y)=l([N_{L/F}(c)^{-1}]).
 \quad} \tag{4}
$$
If $b_l=0$, $\nu$ descends to a Hecke character $\gamma$ of $F$.
Then $\lambda/\gamma$ is trivial on $NJ_K$, forcing $l=1$.
Conversely if $l=1$, $\lambda|_{NJ_K}$ factors through the open
finite-index subgroup $F^\times NJ_K/F^\times$ of the idèle class group
and extends to a Hecke character of $F$. Thus $l\mapsto b_l$ is
well-defined, additive by multiplication of descents and bijective.
In particular (4) gives a generator of $D$, independent of the choices
for this ordered basis, and
$$
                     e_{t,s}(\tau\otimes\mu^{-1})=e_{t,s}(\tau)-b_l .
 \tag{5}
$$

**Why this is the alternating commutator.** In the relative Weil
extension $1\to C_K\to W_{K/F}\to A\to1$ take lifts $T_0,S_0$ of $t,s$.
The preimage of $U$ is the relative extension for $K/L$ by restriction
of the fundamental class. Its abelianization is $C_L$ by transfer, with
$C_K$ mapping by $N_{K/L}$ and quotient to $U$ by Artin (choose matching
reciprocity conventions). Conjugation by $T_0$ acts there by $\theta$
by naturality of transfer. Thus for $x$ the class of $S_0$,
$$
 \mu([T_0,S_0])=\nu(\theta x/x)=\zeta_p^{b_l},
 \qquad [T_0,S_0]=T_0S_0T_0^{-1}S_0^{-1}.
$$
Indeed the first commutator belongs to $C_K$ and its norm represents
$\theta x/x$ in $C_L$. For an elementary verification of the transfer
identification, transfer on the kernel is norm, and on a lift of $s$
is its $p$th power, of Artin symbol $s$ by cyclic periodicity with
the fundamental class. This gives surjectivity. The kernel inside
$(C_K)_U$ is zero by $\widehat H^{-1}(U,C_K)=0$ (cyclic class formation).
Since $\mu$ is invariant, pushing out by it makes the kernel central,
so this pairing is alternating and bilinear on $A$.

For a general $\tau$, choose $l$ with $b_l=e_{t,s}(\tau)$.
Then $\tau=\mathrm{BC}_K(\tau_0)\otimes\mu$ for a cusp $\tau_0$ over
$F$ by (5). This realizes its obstruction by the preceding central
extension. For any other basis the untwisted part again has exponent
zero, so (3) gives exactly the values of the **same** alternating pairing
on every ordered basis. This is a classical descent obstruction, with
the convention of evaluating the scalar character on a commutator of
lifts. The compensating projective multiplicity action uses the inverse
pairing if the scalar factor is moved to the other side. We are not
asserting a noncommuting action of field automorphisms on Whittaker
functions. Those pullbacks commute. No speculative global Langlands group
is needed.

**Numerical generator.** Take $L=\mathbf Q(\sqrt{221})$ in (4).
At 5 both 13 and 17 are nonsquares, so 5 splits in $L$ and is vertically
inert at both places. Put a uniformizer in $x$ at one and 1 elsewhere.
The vertical symbols of $\theta x/x$ agree with those of $c=5$.
At 13 and 17 the vertical extension splits because inertia projects
nontrivially to $L$, and elsewhere away from 5 the unit test applies,
including at 2. Thus $[25^{-1}]=[25]$ generates the knot. In particular
$\lambda(25)=-1$ for the other sector, explaining concretely why
$\lambda$ cannot be treated as a Hecke character.

## 4. Two cyclic steps and the exact count for repeated blocks

We use Henniart's cyclic theorems as stated in §7. In a prime cyclic
step a cusp stays cuspidal or gives $p$ distinct conjugate cusps.
A stable single cusp descends in a free twisting orbit, and a full
$p$-orbit descends to one cuspidal induction fixed by the cyclic twists.
All base changes here are sums of unitary cusps. Applying this twice
gives a single transitive $A$-orbit of blocks with uniform multiplicity.
Indeed the upper fibres of the lower conjugates are translates of a
single $U$-orbit, and the sum is invariant by good-place base change.
If both steps split, the last blocks have trivial $U$-stabilizer, so
the orbit size is $p$ or $p^2$. In the former case choose instead the
line fixing a block as $U$. The upper step cannot then split any block,
so there are at most $p$ blocks counted with multiplicity, excluding
$p^2$. This proves the four-shape list.

**Invariant block.** If $\mathrm{BC}_K\pi=\tau^{\boxplus p}$ then the
lower step must split, since the upper step alone gives distinct blocks.
The $p$ lower blocks are descents of $\tau$ and are distinct conjugates,
so (3) has $e\ne0$. Conversely if $e\ne0$ the cyclic induction
$\mathrm{AI}_{L/F}\sigma$ is cuspidal with exactly this base change.
It is unique since the $p$ descents of $\tau$ are a single conjugacy
orbit. It is fixed by all $A^\vee$, since those twists do not affect
the base change. If $e=0$, the $p$ descents to $L$ are each fixed by
$\theta$. No cusp can have this repeated base change. For example the
induction of a fixed descent is the isobaric sum of the $p$ twists of
a lower descent, by the cyclic theorem or the unramified induction
identity and isobaric uniqueness. This is failure of **cuspidality**,
without a claim that a local GL representation is reducible.

By (2) and (5) the possible target sectors for a repeated block are
precisely those with $b_l\ne e$, subject so far to local and determinant
tests. For a **single** invariant cuspidal block the test is instead
$b_l=e=0$, so only the starting sector contributes.

**Free orbit.** If the $p^2$ blocks form a free orbit, any one block
can be induced down the two steps. Its $U$-orbit descends uniquely,
and the $p$ resulting intermediate conjugates are distinct since their
base changes have disjoint supports. The final descent is again a unique
cusp, fixed by $A^\vee$. The orbit remains free under twisting by
$\mu^{-1}$. Thus every sector is a candidate.

**All places and determinant.** In both the repeated and free cases
every candidate just constructed satisfies
$$
                       \pi_{l,v}\otimes\lambda_v\simeq\pi_v
                       \quad\text{for all }v . \tag{6}
$$
Indeed (2) identifies the restrictions of the two local parameters to
$K_w$ for any $w\mid v$, by all-place cyclic base change twice and local
norm compatibility. Both parameters are fixed by every character of
$D_v$, by global $A^\vee$-invariance and extension of characters.
For each parameter $P$, induction of restriction is therefore
$\bigoplus_{\beta\in D_v^\vee}P\otimes\beta=P^{\oplus |D_v|}$.
Cancel in the semisimple parameter category, keeping the Deligne
$\mathrm{SL}_2$ at finite places. This also works at real places.
It proves (6), including the required scalar identity
$\omega_{\pi_l}=\omega_\pi\lambda^{-n}$. No global twisting by a
non-Hecke character was used. Together with the identical full stabilizers
this proves the counts $p-1$ and $p$ for **every surviving label**.
In particular for $p=2$ the sole nonidentity sector cancels the repeated
block's nonzero commutator.

## 5. Intermediate orbits and a finite criterion in rank four

Suppose the base change has $p$ distinct blocks. Take $U$ to be their
common stabilizer, $L=K^U$. Then $\mathrm{BC}_{L/F}\pi$ is the full
orbit of a cusp $\sigma$ with cuspidal upper base change $\tau$.
Indeed splitting in the upper step would move the blocks under $U$.
Thus $\pi=\mathrm{AI}_{L/F}\sigma$. Every sector has a candidate
$$
                       \pi_l=\mathrm{AI}_{L/F}(\sigma\otimes\nu^{-1}).
$$
The intermediate conjugates remain distinct by base change to $K$.
All choices giving (2) are the same up to $A^\vee$ since descents of
$\tau\mu^{-1}$ differ by powers of $\eta$, pulled back from $A^\vee$.
The stabilizer for each candidate is exactly $U^\perp$. A twist nontrivial
on $U$ could only preserve the induction by preserving $\sigma\otimes\nu^{-1}$
itself, since the distinct conjugates have distinct upper base changes,
and this is impossible by upper cuspidality.

If $D_v\ne U$ then $U^\perp$ restricts onto $D_v^\vee$ by local cyclicity,
and the proof of (6) applies. If $D_v=U$, then $v$ splits completely in
$L$. Write $w_i=\theta^iw_0$ and let $P_i$ be the parameters of $\sigma$
at $w_i$, identified over $F_v$. Write $\eta_v^*$ for the common vertical
character at these places, transported to $F_v$. The ratios
$\nu_{w_i}/\lambda_v$ are powers of $\eta_v^*$ since their upper pullbacks
agree. By (3) for $\mu$ their exponents progress by $b_l$ per step.
Using the split-place sum and absorbing the starting exponent, (1) becomes
$$
 \bigoplus_{i=0}^{p-1} P_i\otimes(\eta_v^*)^{-i b_l}
     \simeq \left(\bigoplus_{i=0}^{p-1} P_i\right)\otimes(\eta_v^*)^{j_v}
               \quad\text{for some }j_v\in\mathbf F_p . \tag{7}
$$
The multiplicity is exactly the number of $b_l$ passing (7) everywhere.
This includes the scalar test by (1). In fact the twist discrepancies
in (7) have trivial determinant because $p\mid n/p$. The passage from
local equivalence to actual shared members follows from §2 and equality
of the stabilizers.

**Rank four.** Now $p=2,n=4$. Cancelling a common summand for the two
possible values of $j_v$ gives the particularly simple second-sector test
$$
 \text{at each }v\text{ with }D_v=U,\quad
 \sigma_{w_0}\simeq\sigma_{w_0}\otimes\eta_v^*
 \quad\text{or}\quad
 \sigma_{w_1}\simeq\sigma_{w_1}\otimes\eta_v^* . \tag{8}
$$
It is enough to check a global relation and finitely many places.
Let $X$ be the group of Hecke self-twists of $\sigma$ over $L$,
including 1. Its elements are quadratic or trivial by central characters,
and $\eta\notin X$. Then multiplicity two is equivalent to

* $\eta\in X X^\theta$, and
* (8) at the finitely many places with $D_v=U$ where one of the
  characters $\delta,\epsilon^\theta$ in a chosen factorization
  $\eta=\delta\epsilon^\theta$, $\delta,\epsilon\in X$, is ramified
  above $v$, and at archimedean places of this type.

Indeed, elsewhere the two unramified local quadratic characters at $w_0$
multiply to the nontrivial $\eta_v^*$. One is that character and supplies
the required self-twist there or at $w_1$. The test works for any such
factorization. The global relation alone is equivalent to (8) outside
a finite set, as follows.

**Necessity by a pole comparison.** Put $C=1\boxplus\operatorname{Ad}\sigma$
on GL$_4/L$. This is a unitary isobaric sum. At good places it is the
endomorphism parameter, by Gelbart–Jacquet or the dihedral formula below.
If (8) holds almost everywhere then
$$
 L^S(s,C\times (C^\theta)^\vee)
   =L^S(s,C\times ((C^\theta)^\vee\otimes\eta))
 \tag{9}
$$
for sufficiently large finite $S$ of places of $L$. At a place where
$\eta$ is nontrivial, local cyclicity forces the place below to have
$D_v=U$. Thus one of the two endomorphism parameters is unchanged by
$\eta$ (twist just one tensor factor), giving equality of Euler factors.
At other places the equality is automatic. By Rankin–Selberg poles and
nonvanishing at one, (9) equates the inner products of cuspidal
multiplicity lists
$$
                    \langle C,C^\theta\rangle
                 =  \langle C,C^\theta\otimes\eta\rangle .
$$
The left side counts at least the common 1. The character constituents
of $C$ are exactly $X$, each once. This also follows by comparing
$L^S(s,C\otimes\delta^{-1})$ with the Rankin product of $\sigma$ and
$(\sigma\otimes\delta)^\vee$.

If $X=1$, the adjoint is cuspidal of rank three with trivial central
character by Gelbart–Jacquet. It cannot match the twisted conjugate
whose central character is $\eta$. The right side would vanish.
Otherwise for a nontrivial $\delta\in X$, $\sigma$ is dihedral,
induced from a character $\kappa$ of the quadratic field cut out by
$\delta$ over $L$. With $a$ its involution,
$$
 C=1\boxplus\delta\boxplus\mathrm{AI}(\kappa/\kappa^a).
$$
This follows by decomposing the endomorphisms of a degree-two induction
at good places. The last term is a cusp of central character $\delta$
or splits into characters. In the latter case both lists consist entirely
of characters and the required common character follows. In the former
case a match of the rank-two terms on the right forces
$\delta=\delta^\theta$ by determinants. But then the left side already
counts $1,\delta$, whereas a single rank-two match contributes only one.
Thus a character match on the right is necessary in every case, exactly
$\eta\in XX^\theta$. This proof uses no functorial tensor-product
conjecture.

## 6. Examples at trivial central character

**Repeated, rank four.** There is a $Q_8$ extension over the given
biquadratic field in the sense that its central fixed field is $K$.
For the section $i^xj^y$ the central factor exponent is
$xx'+yy'+yx'$. Thus the obstruction to lifting the two quadratic bits
is $(13,-1)+(17,-1)+(13,17)$ by Kummer cup product. All three vanish by
the local Hilbert formulas and Brauer injectivity. At the two odd support
primes use the mutual squares and $-1$ square, at 2 both primes are
$1\bmod4$, and at infinity both are positive. A continuous cochain
corrects the section and the lift surjects since no proper subgroup
surjects modulo the centre.

Take its faithful two-dimensional representation $Q$ and the standard
two-dimensional representation $S$ of the splitting field of $X^3-2$.
The latter has group $S_3$ by Eisenstein and discriminant, with quadratic
field $\mathbf Q(\sqrt{-3})$. The fields are disjoint since any common
nontrivial quotient would be quadratic and the three quadratic subfields
of the quaternion extension are real. Then $Q\boxtimes S$ is irreducible,
determinant one ($\det Q=1$, $(\det S)^2=1$), and induced from a character
of $C_4\times C_3$ in $Q_8\times S_3$ by the elementary character tables.
That normal subgroup has quotient $C_2^2$, hence a cyclic-factor chain.
Arthur–Clozel III Prop. 7.2 gives a cusp $\pi$ of central character one
by determinant comparison. On restriction over $K$ the representation is
two copies of the standard $S_3$ block twisted by the nontrivial central
character $\mu_*$ of $Q_8$. That block is irreducible monomial and gives
a cusp $\tau$ by the same theorem. Good Frobenius polynomials and
isobaric uniqueness give $\mathrm{BC}_K\pi=\tau\boxplus\tau$.

One can see the cancellation here on the nose. The central character
$\mu_*$ over $K$ is invariant and descends locally to $F_v$ at every
place because the quaternion preimage of a cyclic decomposition subgroup
is cyclic of order four or central of order two. Extend it on these
preimages and use local reciprocity, choosing the same extension under
transport to conjugate places. This gives an idèle character $\lambda$
of order dividing four, unramified almost everywhere, with
$\lambda N=\mu_*$. In fact conjugating the chosen place does not change
the required character on the central subgroup. The character cannot
descend globally to a Hecke character of $F$. Any such descent has
finite order since its square kills the finite-index norm subgroup of
the idèle class group. The corresponding Galois character would kill
the kernel of the $Q_8$ quotient by its prescribed restriction over
$K$, and every character of $Q_8$ kills the centre.
Thus (4) gives $\lambda(25)=-1$. The corrected block is just the
restriction of $S$, with zero obstruction. Even with
$\lambda^{-4}=1$ the other sector fails. Replacing $\lambda$ by
$\lambda|\cdot|^{it}$ for real $t\ne0$ leaves the sector alone and
changes the required GL scalar to $|\cdot|^{-4it}$, illustrating why
the formula must retain it. The all-trivial Whittaker member occurs
once, as does every other label passing the $A^\vee$ test.

**Character prescription used next.** In a Galois extension $M/E$ one
may prescribe a unitary character on scalar idèle classes $C_E\subset C_M$
and compatible characters on the product of local units above finitely
many places. The intersection is the diagonal local units. Indeed a
principal discrepancy must be invariant under the Galois group by looking
away from the prescribed primes, hence belongs to $E^\times$. The scalar
inclusion has closed image (compact norm-one classes and the proper power
map on the positive module). The product with the compact units is closed
and the consistent character is continuous, hence extends by character
extension. For a finite set of entire local multiplicative groups the
same argument works when their product modulo diagonal scalars is compact,
as for one nonsplit quadratic completion at each selected place. In this
case the product map is open onto its closed image by the open mapping
theorem for locally compact second countable groups. All prescriptions
below are existence constructions with unspecified ramification elsewhere.

**Single, rank four.** For completeness take $E=\mathbf Q(\zeta_5)$,
cyclic quartic and disjoint from $K$ since its quadratic subfield is
$\mathbf Q(\sqrt5)$. Prescribe the regular permutation sign of $E/F$
on scalars and the four powers $1,-1,2,-2$ of an order-40 residue
character on units over the split prime 41. The product on the diagonal
is trivial there, as required. Induce in two quadratic steps. The
regular sign cancels the scalar restriction, and the four distinct
inertia labels ensure cuspidality even over $K$ by unramified unit norm
surjectivity at 41 and disjoint base change. Explicitly the further
induction from $EK/K$ has these four distinct labels at each place
of $K$ above 41, so its two cyclic steps stay cuspidal. It equals the
base change of the original induction by comparing good parameters.

**Free, rank four.** At 43 both radicands are squares. On the four
unit groups above it in $K$ prescribe powers $1,-1,2,-2$ of a residue
character of order 42 and take trivial scalar restriction. The character
has free orbit by the distinct labels. Induce in two steps. The central
character is one since the regular permutation sign of $C_2^2$ is one.
Here and below the determinant formula for a degree-$d$ induction of
a rank-$m$ input is the regular permutation sign to the $m$th power
times the input central character on scalar idèles, by the cycle formula
on good parameters, transfer and GL$_1$ uniqueness. Iterating gives the
same formula for the tower. The other sector uses the inducing character
times $\mu^{-1}$, with scalar $\lambda^{-4}$. Section 4 gives two copies
of the same all-trivial member, and of each surviving member.

**Two distinct blocks, rank four.** Now take
$L=\mathbf Q(\sqrt{13})$, $b=(9+\sqrt{13})/2$, so $N_{L/F}b=17$.
Take $M=L(\sqrt b)$ and let $\delta$ be its quadratic character. Then
$\delta\delta^\theta=\eta$ for $K=L(\sqrt{17})$. At any place of
type $D_v=U=\operatorname{Gal}(K/L)$ the two conjugate local characters
are unramified except possibly at 17. Indeed $b$ is integral of norm 17,
and 2 is inert in $L/F$. At 17 one conjugate is a unit with residue 9,
so is a square. Thus at every such place one of the conjugates equals
the vertical quadratic character.

Choose $\kappa$ of $M$ restricting to $\delta$ on $C_L$.
At 373 both $L$ and $K$ split completely over $F$, and $b$ has square
residues 38 and 344. Prescribe inverse pairs of powers $\pm1$ and $\pm2$
of an order-372 residue character at the two pairs over 373, one pair
above each place of $L$. Put $\sigma=\mathrm{AI}_{M/L}\kappa$.
This is cuspidal by the distinct labels, with determinant $\delta^2=1$
and self-twist $\delta$. It remains cuspidal over $K$ since the inducing
characters over $MK/K$ are still distinct at 373. More explicitly $M$
and $K$ are different quadratic extensions of $L$ since $\delta$ is not
$\theta$-invariant. Base change of the induction equals induction of the
base-changed character by the split/disjoint Mackey formula on good
parameters and isobaric uniqueness. Its conjugate over $K$ is different
by the two different inertia pairs. Thus $\pi=\mathrm{AI}_{L/F}\sigma$
is a rank-four cusp of determinant one, with precisely the desired two
blocks. Condition (8) holds by the preceding local calculation, giving
two copies of every surviving member.

For a failure **at a ramified place despite the same global relation**,
replace $b$ by $29b$. Its norm changes by a square and 29 is a square
modulo 373, so the construction at 373 still works. At 29 the field $L$
splits and 17 is a nonsquare unit. Both local $\delta_w$ are ramified.
At each of these two places prescribe
$\kappa_w=\varphi_w\circ N_{M_w/L_w}$ with $\varphi_w^2=\delta_w$.
Such a square root exists since $4\mid28$ for the residue units, and the
uniformizer value has a square root. This is consistent with the scalar
prescription and the compact-modulo-scalars argument above applies.
The local induction is $\varphi_w\oplus\varphi_w\delta_w$ in parameters.
Neither pair is fixed by the unramified quadratic twist. Thus (8) fails
at 29 and the multiplicity is one, even though all but finitely many
local tests pass.

**An odd example with exactly two of three sectors.** Let $p=3$,
$n=9$, $F=\mathbf Q$, and $K$ the compositum of the cubic subfields
of conductors 7 and 181. They are independent by ramification and
locally cyclic since $181^2=1\bmod7$ and $7^{60}=1\bmod181$.
Choose a nonidentity sector and use $\lambda,\mu,\nu,L$ as in §3.

Here $\lambda^3$ is Hecke. To verify this directly, for $a\in F^\times$
seek a first norm preimage $a z/\theta z$ of $a^3$ in $L$ that is a
norm from $K$. At nonsplit places of $L/F$ the vertical group is trivial
by local cyclicity. At split places the three vertical symbols of $a$
are the same $y$. Prescribe for $z$ the progression $0,-y,-2y$ along
the orbit, of total zero, making all symbols of $a z/\theta z$ vanish.
These finite lists occur by global reciprocity over $L$ (lift to an
idèle and divide out an idèlic norm). Cyclic Hasse for $K/L$ finishes.
Thus $a^3\in NK^\times$.

Let $E$ be the cubic field of conductor 13, disjoint from $K$.
Choose a Hecke character of $E$ with scalar restriction $\lambda^{-3}$
and three distinct unit labels above 5 ($5^4=1\bmod13$). Their product
must be the required scalar unit character. Such labels exist since
the unit character group is infinite and the square map has finite
kernel. Induce to a rank-three cusp $\pi_0$ over $F$ of determinant
$\lambda^{-3}$, since the permutation sign is trivial. It stays cuspidal
over $K$ by disjointness and the same Mackey argument. At 5 unramified
extension preserves distinct unit labels by unit norm surjectivity.
Set
$$
 \sigma=\mathrm{BC}_{L/F}\pi_0\otimes\nu,\qquad
 \pi=\mathrm{AI}_{L/F}\sigma .
$$
Its upper block is invariant with exponent $b_l\ne0$, so $\pi$ is
cuspidal of repeated type. On scalar idèles of $F$ its determinant is
$(\lambda^{-3})^3(\nu|_{J_F})^3=1$, since
$\nu\circ N_{K/L}=\mu$ gives $(\nu|_{J_F})^3=\lambda^9$.
Sector $l$ cancels the obstruction and fails. The identity and $l^2$
give two copies of the Whittaker member. This example uses a genuinely
order-three shift, not just detection of nontriviality.

## 7. Inputs, checks and boundary

* For the cyclic cuspidality, fibre, orbit and induction facts see
  G. Henniart, [*Induction automorphe globale pour les corps de nombres*,
  Bull. SMF 140 (2012), §§1.8–1.13, Thms 1–4](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=5).
  In particular §1.11 and Thm 4 identify local base change with
  restriction at every place. For local induction at the selected finite
  places use Thm 5 and §1.12. Independence of a tower, compatibility with
  twists or conjugation and disjoint induction/base-change interchange
  used above also follow by comparing unramified parameters and applying
  isobaric uniqueness. The disjoint interchange is restriction of
  induction with a single double coset, or its direct Frobenius-cycle
  version. For the finite monomial example see Arthur–Clozel,
  [*Simple Algebras, Base Change, and the Advanced Theory of the Trace
  Formula*, III Prop. 7.2, pp. 220–221](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=237).
* Compare C. S. Rajan, [*On the image and fibres of solvable base
  change*, Math. Res. Lett. 9 (2002), Thm 1 and the example on p. 501](https://intlpress.com/site/pub/files/_fulltext/journals/mrl/2002/0009/0004/MRL-2002-0009-0004-a009.pdf#page=3)
  and Clozel–Rajan, [*Solvable base change*, Thm 3](https://arxiv.org/pdf/1806.02513#page=3).
  The invariant-twist idea has this precedent. The calculation needed
  here identifies **which** twist is forced by the left character and
  tests actual occurrence including the repeated and intermediate cases.
  For the support issue in rank two compare Labesse–Langlands,
  [*L-indistinguishability for SL(2)*, proof of Prop. 6.5](https://publications.ias.edu/sites/default/files/l-indistinguishability-for-sl2_rpl_0.pdf#page=42).
* For the fundamental class, transfer and their compatibility see Tate,
  [*Number theoretic background*, §§1.1–1.2, (W1)–(W4)](https://ncatlab.org/nlab/files/TateNumberTheory.pdf),
  using mutually consistent Artin and kernel identifications (invert
  both idèle reciprocity coordinates when reversing convention).
  For the knot use Tate in Cassels–Fröhlich, *Algebraic Number Theory*,
  exercise 5.6, and [Frei–Loughran–Newton, Thm 6.1](https://arxiv.org/pdf/1508.02518#page=34).
  Even just the order suffices there because (4) computes the map.
  Other arithmetic inputs are ordinary local and global class field
  theory, cyclic Hasse, Kummer theory, Brauer local-global injectivity
  and character extension for closed subgroups of locally compact
  abelian groups.
* For GL multiplicity and Whittaker uniqueness use [Shalika, *The
  multiplicity one theorem for GL n*](https://doi.org/10.2307/1971071)
  and Gelfand–Kazhdan, *Representations of the group GL(n,K) where K
  is a local field* (1975), pp. 95–118. For isobaric independence use
  [Jacquet–Shalika, *On Euler products and the classification of
  automorphic forms II*, Thm 4.2 and §4.4](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf).
* For §5 see [Gelbart–Jacquet, *A relation between automorphic
  representations of GL(2) and GL(3)*, Thm 9.3 and §3.7](https://numdam.org/item/10.24033/asens.1355.pdf),
  the Rankin–Selberg pole theorem for unitary cusps (Jacquet–Shalika,
  *On Euler products and the classification of automorphic forms I*,
  Amer. J. Math. 103 (1981), 499–558, see also
  [Brumley, §1](https://arxiv.org/pdf/math/0306052#page=6)), and
  [Shahidi, *On nonvanishing of L-functions*, theorem on p. 462](https://www.math.purdue.edu/~fshahidi/articles/Shahidi%20%5B1980%2C%203pp%5D---On%20nonvanishing%20of%20L-functions.pdf).
  The version used is that the partial product at 1 has a simple pole
  for contragredient cusps and is regular nonzero otherwise. Removing
  further good factors does not change this by the strict half-bound
  on the exponents of unitary generic local representations.
* Run **python3 check_biquadratic_norm_packets.py** here. The
  [script](check_biquadratic_norm_packets.py) checks residue data, the
  finite quaternion model, the orientation and ranks of the finite
  alternating model, and the cancellation test in (7) for $p=2$.
  These are controls on the examples and formulas, not proofs of the
  global transfer inputs.

**Next question.** For $p=3,n=9$ in the intermediate orbit case, can
one replace the almost-everywhere part of (7) by a finite global criterion
on the three conjugate GL$_3$ blocks, analogous to $XX^\theta$ in §5?
The repeated-block commutator is already settled. The remaining choice
of a local translating exponent in (7) depends on the place.
