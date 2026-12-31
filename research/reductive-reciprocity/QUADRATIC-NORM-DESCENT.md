# Quadratic determinant norms — which cusps survive restriction?

At b05e27b898006b8d50e9ceaf2ef7b4ac41cfc426, a companion to
[the determinant torus](TYPE-A-DETERMINANT-TORUS.md). Number fields throughout.

**Answer for rank four, also valid for every even rank including two.**
Every cuspidal constituent that occurs has multiplicity one. If the GL cusp
has the global quadratic self-twist, precisely the choices with an even
number of local minus signs occur. Otherwise every restricted choice occurs,
even when there are local self-twists. The sign convention is Whittaker
normalization for one global datum. In particular a single flip in the
self-twisted case gives an abstract constituent absent from the cusp space.

Sections 1–4 are unconditional. Sections 5–8 give a conditional arithmetic
comparison in **L-normalization**, including an argument for the determinant
sign when an algebraic auxiliary character need not exist over the base.
The unenhanced arithmetic object corresponds to a packet. A member requires
local labels. No priority claim, independent verification of the GL package,
residual-spectrum assertion or general inner-form LLC is intended.

## 1. The subgroup and the two quotients

Let $K/F$ be quadratic with involution $\sigma$, $\eta$ its quadratic
Hecke character, $n=2r$ ($r=2$ for rank four), $T=R^1_{K/F}\mathbf G_m$,
$u(z)=z^r$, and
$$
 H=(\mathrm{SL}_n\times T)/\{(zI,u(z)):z^n=1\}.
$$
In the notation of the determinant-torus note,
$$
 P=(\mathbf G_m\times T)/\{(z^{-1},u(z))\}
   \xrightarrow{\sim} R_{K/F}\mathbf G_m,\qquad [s,t]\mapsto s^r t.
$$
Indeed the map before quotient has exactly the displayed kernel by taking
norms and is onto geometrically by extracting an $n$th root of the norm.
Thus $\delta=N$, $j(s)=s^r$ on the diagonal. Write $J_E=\mathbf A_E^\times$,
$G=\mathrm{GL}_n$, $Z$ its centre, and
$$
 J=\{(g,p):\det g=Np\},\quad
 H=J/\{(sI,s^r)\},\quad
 B_v=\ker(\eta_v\circ\det),\quad
 B=\{g\in G(\mathbf A_F):\det g\in NJ_K\}.
$$
The formula $[s^{-1}g,t]$ for $p=s^rt$ proves the presentation of $H$.
Hilbert 90 for its split scalar kernel gives representatives over fields
and also adelically (integrally at good places by the same torsor over a
local integer ring). Projection of $J$ to matrices has image $B_v$ locally
and $B=\prod'_v B_v$ adelically, by local reciprocity and unramified unit
norms. The group $B$ contains $Z(\mathbf A_F)$ and is open, with discrete
quotient the **direct sum** of local order-two quotients at nonsplit places.
There are infinitely many inert primes. Thus (L) fails badly.

Set $\Gamma=G(F)\cap B$. Cyclic Hasse gives
$\det\Gamma=F^\times\cap NJ_K=NK^\times$ and $\Gamma$ is exactly the
matrix image of $J(F)$. In particular the old group
$\{p\in J_K:Np\in F^\times\}/K^\times$ is just $T(\mathbf A_F)/T(F)$.
The full rational determinant quotient $F^\times/NK^\times$ instead maps
isomorphically onto the finite-support **even** lists of local bits.
Indeed any such idèle has trivial global Artin image, hence lies in
$F^\times NJ_K$, and the kernel assertion is Hasse. Consequently
$$
 G(F) B=\ker(\eta\circ\det)\subset G(\mathbf A_F)
$$
has index two. Confusing this kernel with $B$ would lose all the independent
local choices.

Fix a unitary automorphic character $\omega$ of $T$. Choose a unitary
Hecke character $\xi$ of $K$ extending it. Such an extension exists by
Pontryagin duality since $T(\mathbf A_F)/T(F)$ is compact and embeds in
$J_K/K^\times$. Two choices differ by $\gamma\circ N$ for a unitary Hecke
character of $F$, unique up to $\eta$. Indeed their ratio factors through
$NJ_K/NK^\times$ by the open norm map and this is the closed index-two
subgroup of $J_F/F^\times$ above. Put
$\chi=(\xi j)^{-1}=(\xi|_{J_F})^{-r}$.

## 2. Identify the actual Hilbert space

Use right translations and positive evaluation. On representatives put
$$
 \phi([g,p])=\xi(p) f(g),\qquad g\in B .
$$
The central character removes exactly the ambiguity in $p$, scalar
invariance imposes $f(zg)=\chi(z)f(g)$, and left rational invariance
imposes exactly $\Gamma$-invariance. Conversely these conditions suffice.
Modulo centre the measure spaces are identified by
$$
 H(F)T(\mathbf A_F)\backslash H(\mathbf A_F)
 \simeq \Gamma Z(\mathbf A_F)\backslash B
 \simeq \{[g]\in G(F)Z(\mathbf A_F)\backslash G(\mathbf A_F):
                        \eta(\det g)=+1\}.
$$
For the second map use $G(F)B$ above and $Z(\mathbf A_F)\subset B$.
For the first, the projective kernel is precisely the centre and the two
projective images are those already computed. These are quotient
homeomorphisms by the open local maps and integral lifting almost everywhere.
Use compatible invariant measures, or rescale by a common constant. The
formula is unitary with these measures, with the right action on $J$ given
by right matrix translation times $\xi(p)$.

Extension by zero identifies this space of cusps with
$$
 P_+\mathcal C_\chi,\qquad
 \mathcal C_\chi=L^2_{\rm cusp}(G(F)\backslash G(\mathbf A_F),\chi),
 \quad P_+=(1+D)/2,\quad (Df)(g)=\eta(\det g)f(g).
$$
Here and below integrate modulo the adelic centre. To check cuspidality,
standard parabolic radicals agree via $x\mapsto(x,1)$ and all rational
parabolics in each type are conjugate by rational $\mathrm{SL}_n$
(adjust the determinant in the parabolic). On the plus component write
$g=\gamma b$ with $\gamma\in G(F)$ and move $\gamma$ through the constant
term, obtaining a rational conjugate radical on $B$. On the other component
the constant term of the extension is zero. Restriction gives the converse.
One can first do this for smooth forms and then take Hilbert completions.
The components are open and closed, so extension introduces no boundary
condition. Equivalently the argument uses vanishing of the radical averages
almost everywhere. This support projection is the step connecting abstract
restriction to genuine occurrence.

## 3. The precise packet and multiplicity calculation

Run over unitary GL cusps $\pi$ of central character $\chi$, modulo
$\pi\sim\pi\otimes\eta$ (twists on matrices use determinant). Define
$$
 S(\pi)=\{v:\eta_v\ne1,\ \pi_v\simeq\pi_v\otimes\eta_v\}.
$$
Fix a nontrivial additive character of $F\backslash\mathbf A_F$ and the
standard simple-root Whittaker character $\psi$ it defines.

* At $v\notin S(\pi)$ take the single restriction to $B_v$.
* At $v\in S(\pi)$ take either eigenspace of the self-intertwiner $A_v$
  satisfying $A_v\pi_v(g)=\eta_v(\det g)\pi_v(g)A_v$, normalized to
  preserve a $\psi_v$ Whittaker functional. Call the eigenvalue $s_v$.
* Take $s_v=+1$ almost everywhere. On $J(F_v)$ multiply the selected
  representation by $\xi_v(p)$ and descend by the scalar relation.

**Theorem.** For these right representations of $H(\mathbf A_F)$ the
cuspidal multiplicity at $\omega$ is
$$
 m_{\rm cusp}(\pi,s)=
 \begin{cases}
 1 & \pi\not\simeq\pi\otimes\eta,\\
 (1+\prod_{v\in S(\pi)}s_v)/2 & \pi\simeq\pi\otimes\eta .
 \end{cases}
$$
There are no other cusps, and no other identifications for fixed $\xi$.

**Proof.** For an index-two normal subgroup conjugation by an outside
element acts on the bounded commutant of the restriction as an involution.
Its fixed part consists of scalars, its negative part consists of
intertwiners with the quadratic twist and has dimension zero or one by
Schur. A unitary intertwiner exists in the latter case. Local Whittaker
uniqueness makes the stated normalization possible, and its square is one
by Schur and evaluation on the functional. Equivalently first normalize
the unitary operator to square one and choose its sign. Both eigenvalues
occur since an outside element interchanges them. The commutant calculation
gives two inequivalent irreducibles, each once. The split case is immediate.
A common constituent for two local restrictions implies equality up to that
twist, by decomposing a nonzero bounded subgroup intertwiner into the same
two parts.

By the GL Whittaker expansion, GL cusps have a nonzero global $\psi$ coefficient $W$ at the identity
as a functional, and local models are unique. In particular $W$ is fixed
by each normalized $A_v$ acting in one slot, by holding the other slots
fixed. On a factorizable smooth vector with nonzero coefficient the
spherical lines occur almost everywhere. At good nonsplit places
$G(\mathcal O_v)\subset B_v$, and the intertwiner preserves the unique
spherical line. The nonzero coefficient forces its sign there to be plus
almost everywhere. These uses of $W$ may be made on smooth restricted
tensors, using continuous Whittaker functionals at infinity.

Thus abstract restriction is the orthogonal sum of the indicated finite
modifications, each once. Indeed expand a dense set of finite tensors.
Each resulting restricted tensor is irreducible since the finite sets of
factors generate the full bounded operators there by the bicommutant
theorem, and operators commuting with all such finite matrices are scalar
(check matrix entries on finite tensors with common reference tail).
Different choices are disjoint already at a differing place. Pullback
along the surjection to $B$ and multiplication by the same character
preserve these assertions.

By GL cuspidal multiplicity one, $D$ exchanges the two cusp spaces in
a two-element orbit. Projection onto its fixed graph identifies that graph
unitarily with **one** whole restriction by $f\mapsto(f+Df)/\sqrt2$.
For a singleton orbit every nonsplit place lies in $S(\pi)$. On this
GL space $D$ equals $\bigotimes A_v$ (identity elsewhere). Both operators
intertwine with the global twist and their ratio is scalar. Both preserve
$W$, the former since the unipotent has determinant one, the latter by
the finite-tensor calculation. This fixes the scalar to $+1$ and proves
the parity test. In particular there is no unspecified global root number.

Finally, a coincidence from different orbits would give locally
$\pi'_v\simeq\pi_v$ or $\pi_v\otimes\eta_v$ everywhere. Consequently
$$
 \pi'\boxplus(\pi'\otimes\eta)=\pi\boxplus(\pi\otimes\eta)
$$
by isobaric uniqueness from almost all places, forcing the same orbit
with multiplicities. This argument even works with almost-everywhere
local coincidence. Varying $\xi$ by $\gamma\circ N$ changes $\pi$ by
$\gamma^{-1}$, so the right action and Whittaker labels are unchanged.
This proves the theorem.

**Rational check.** Conjugation by a matrix of determinant $a\in F^\times$
flips precisely the signs with $\eta_v(a)=-1$ in $S(\pi)$. All even lists
are available by §1. If a nonsplit place is missing from $S(\pi)$ it can
absorb the parity of any prescribed finite list. Such a place must exist
in the non-self-twisted case by GL uniqueness. Thus the occurring choices
are exactly the rational conjugates of the all-plus member. The latter
has the specified global Whittaker coefficient by the proof (in the
two-element case use $W(f+Df)=2W(f)$). This also explains how changing
the rational Whittaker datum relabels the packet.

## 4. Rank four and rank two without conjectural inputs

Take $F=\mathbf Q$, $K=\mathbf Q(\sqrt{13})$, $\xi=\omega=1$.
Use the pairs $(13,17)$ and $(41,73)$. Each pair gives a $Q_8$ quotient
with those two quadratic bits. Indeed the section $i^xj^y$ has factor
exponent $xx'+yy'+yx'$, so the lifting class is
$(a,-1)+(b,-1)+(a,b)$ by Kummer theory. The primes are $1\bmod4$,
$17\equiv4\bmod13$, $73\equiv32\bmod41$ and $2$ is a square modulo 41.
Quadratic reciprocity, the odd-unit formula at 2 and positivity give zero
local quaternion classes everywhere, hence zero globally by Brauer
injectivity. Correct the section by a continuous cochain. Independence
by valuations gives joint surjectivity onto $Q_8^2$ since the product
of the centres is its Frattini subgroup.

Use the faithful degree-two representation of the first factor for $n=2$,
and the external tensor of the two faithful representations for $n=4$.
The matrices $\mathrm{diag}(i,-i)$ and
$\left(\begin{smallmatrix}0&1\\-1&0\end{smallmatrix}\right)$ give
determinant one and character supported on the centre. Accordingly these
are irreducible with trivial determinant and the first quadratic bit is
a self-twist. Arthur–Clozel III Thm 7.1 for finite nilpotent groups gives
GL cusps, with central character and self-twist as stated by uniqueness.
At 2 and 5 the extension $K$ is inert ($13\equiv5\bmod8$ and
$13\equiv3\bmod5$). With every other sign plus, the choices at $(2,5)$
are therefore

| signs | abstract copies | cuspidal copies |
|---|---:|---:|
| $++$ | 1 | 1 |
| $+-$ | 1 | 0 |
| $-+$ | 1 | 0 |
| $--$ | 1 | 1 |

No unramified hypothesis on the GL forms at 2 or 5 is needed. As a
non-self-twisted control keep the same GL forms and use $\mathbf Q(\sqrt2)$
instead. This bit cannot fix either finite representation since a fixing
character must be trivial on the kernel of the finite quotient. Chebotarev
transfers this exclusion to GL. Every available sign choice now occurs.

**Prior results.** Labesse–Langlands, [*L-indistinguishability for SL(2)*,
§6, proof of Prop. 6.5](https://publications.ias.edu/sites/default/files/l-indistinguishability-for-sl2_rpl_0.pdf#page=42),
already use exactly the norm-determinant group in rank two and the
Whittaker obstruction to occurrence on both sides. Compare also their
Cor. 6.3. Labesse–Schwermer, [*Central morphisms and cuspidal automorphic
representations*, §§5.2–5.4](https://arxiv.org/pdf/1812.03033), especially
Thm 5.3.4 and Remarks 5.3.5, distinguish packet transfer from actual
automorphy of conjugates. Their §5.4 imposes injectivity. Here the
matrix projection from $J$ has kernel $T$. The direct support computation
and the two-term isobaric sum give the specific member-by-member result.

## 5. Conditional arithmetic statement, with and without labels

Fix $\ell$, a coefficient identification with $\mathbf C$, geometric
Frobenius conventions on both sides and an algebraic unitary $\omega$.
Use exactly the GL inputs specified in §8. Write
$$
 \Omega(x)=\omega(x/\sigma x)=\xi(x)/\xi(\sigma x)\quad(x\in J_K).
$$
It is an algebraic unitary Hecke character, trivial on $J_F$.
Let $\alpha$ be its $\ell$-adic avatar on $G_K$ (now $G_E$ denotes the
absolute Galois group of $E$). Then $\alpha^\sigma=\alpha^{-1}$.
For $\tau\in G_F-G_K$, $\alpha(\tau^2)=1$ by transfer and the trivial
restriction to $J_F$. In particular a cocycle $q$ for the inversion action
with $q|_{G_K}=\alpha$ and $q(\tau)=1$ exists. Any other value at $\tau$
is obtained by a coboundary since scalars have square roots. This is the
torus parameter for $\omega$ by functoriality under $x\mapsto x/\sigma x$,
or directly by Hilbert 90 locally and globally. There is no additional
everywhere invisible torus class, by restriction and Chebotarev.

In the scalar presentation of the dual group put $R=M e_1$, $q=e_1/e_2$.
Explicitly the dual of the determinant relation divides out
$(z^{-1}I,z,z)$ and the scalar kernel imposes
$\det M(e_1e_2)^r=1$. Thus
$$
 \widehat H=\{(R,q):\det R=q^r\},\qquad
 \sigma(R,q)=(q^{-1}R,q^{-1}).
$$
This is connected with derived group $\mathrm{SL}_n$. The first coordinate
of a cocycle is a matrix function satisfying
$$
 R(gh)=R(g)R(h)q(h)^{-e(g)},\qquad e(g)=1_{g\notin G_K}. \tag{1}
$$
Here $q$ also denotes the fixed projection cocycle. Call the parameter
irreducible if all $R(g)$ preserve no common proper nonzero subspace.
Require continuity, finite ramification and de Rhamness after splitting
(the ordinary representations $R|_{G_K}$ and $\alpha$ are geometric).
Use $\widehat H$-conjugacy. Aligning $q(\tau)$ uses the square map above.
After alignment conjugation by $(X,b)$ allows $b=\pm1$, acts by ordinary
matrix conjugation and also multiplies the outside matrices by $b$.
Any matrix conjugator is available since one can scale $X$ to have
determinant $b^r$. In particular the outside sign **is invisible**.

**Conditional theorem.** These irreducible geometric classes correspond
bijectively to the $\eta$-orbits in §3 giving L-algebraic cusps. A class
gives its whole packet, with precisely the members of §3. Its restriction
to $G_K$ in matrix coordinates is irreducible exactly in the unrestricted
choice case. In the parity case it is the sum of two distinct irreducibles
exchanged by the twisted conjugation below. At finite places the comparison
uses full Frobenius-semisimple WD, including monodromy, at infinity the
weights and involution comparison described in §7. This is a transported
packet rule. A bijection with individual cusps requires admissible local
signs as additional data.

**Proof up to a single determinant bit.** Set
$$
 \Sigma=\mathrm{BC}_{K/F}(\pi)\otimes\xi .
$$
This is invariant under the simultaneous change in §3. With
$\omega_\pi=\chi$ it satisfies
$$
 \det\Sigma=\Omega^r,\qquad \Sigma^\sigma=\Sigma\otimes\Omega^{-1}.
 \tag{2}
$$
Indeed $(\xi|_{J_F})\circ N=\xi\xi^\sigma$. The same equations hold
if $\omega_\pi=\chi\eta$. Here determinant on GL forms means central
character. In taking $\xi$ unitary we have made **no algebraicity
assumption on it**. At a labelled embedding the pair of infinitesimal
weights $(\lambda;u_1,u_2)$ of $(\pi,\xi)$ satisfies
$\sum\lambda_i+r(u_1+u_2)=0$. In the character lattice modulo
$(-\mathbf1;1,1)$ its integral test is exactly integrality of
$\lambda_i+u_1$ and $u_1-u_2$, by setting the first torus weight to zero.
Restriction to the open subgroup does not change infinitesimal character.
Thus with $\omega$ algebraic, H L-algebraicity is exactly L-algebraicity
of $\Sigma$, using the two embeddings over each base embedding.

By quadratic base change, $\mathrm{BC}(\pi)$ is an invariant cusp or
a pair of distinct conjugate cusps, the second case exactly for the
self-twist. Conversely untwisting $\Sigma$ by $\xi$ in either such case
gives a unique orbit of cuspidal descents. By (2) its central character
can so far be either $\chi$ or $\chi\eta$ since the kernel of character
base change is $\{1,\eta\}$. Twisting the descent by $\eta$ **cannot**
change this choice since $n$ is even.

On the Galois side set $V=R|_{G_K}$ and $A=R(\tau)$. Temporarily omit
the determinant outside $G_K$. Equation (1) is equivalent to
$$
 A V(h) A^{-1}=\alpha(h)V(\tau h\tau^{-1}),\qquad A^2=V(\tau^2).
 \tag{3}
$$
Indeed $R(h\tau)=V(h)A$, and substitution on the two cosets proves
sufficiency using $\alpha(\tau^2)=1$. For an irreducible system choose
an irreducible $G_K$-submodule $U$. Then $U+AU$ is stable and hence all.
If the summands are distinct subspaces they are disjoint. They cannot
be equivalent as modules. Otherwise on the isotypic space $A$ is a fixed
intertwiner on the irreducible factor times a matrix on the multiplicity
space, and an eigenline gives a proper stable subspace.

Conversely let $V$ be irreducible fixed by the operation
$U\mapsto\alpha\otimes U^\tau$ or a sum of two inequivalent irreducibles
exchanged by it, where $U^\tau(h)=U(\tau h\tau^{-1})$.
An intertwiner in (3) exists. Its square times $V(\tau^2)^{-1}$ commutes
with $V$ and $A$ and is scalar, since in the two-block case $A$ exchanges
the blocks. Rescale to make that scalar one. The result is irreducible.
Two such choices differ in the first case by sign, in the second by
block scalars with product one, absorbed by block conjugation. Thus for
fixed $V$ there is just one class allowing the outside sign. Since
$\det V=\alpha^r$, the defect
$$
                 \Delta=\det R/q^r
$$
is a character by (1) and $n=2r$, trivial on $G_K$, hence $1$ or $\eta_\ell$.
The sign ambiguity cannot change $\Delta$.

Now apply isobaric GL reciprocity **over $K$** to $\Sigma$ or $V$.
Twists, conjugation, determinants and decomposition match by good primes,
Chebotarev and isobaric uniqueness. Thus (2) gives precisely the two
possibilities for (3) with the indicated determinant on $G_K$, and conversely.
In the reverse direction the constituents of $\Sigma$ are unitary.
Indeed they are essentially unitary, their real norm exponents agree by
twisted conjugacy, and the product determinant is unitary. We have reduced
the comparison to proving
$$
       \Delta=(\omega_\pi\,\xi j)_\ell . \tag{4}
$$
Only the product on the right is being given an avatar. It is $1$ or $\eta$.
Good primes split in $K$ cannot settle (4).

## 6. Recovering the determinant bit by a second quadratic field

Here is a way to prove (4) even for mixed infinity types. It uses the
same GL dictionary over an auxiliary field. In comparing a tentative
system with a nontrivial defect, work in the larger group of all pairs
$(R,q)$ with the same Galois action and no determinant constraint.

**Preserve the blocks.** Take $L=F M$ for an imaginary quadratic
$M/\mathbf Q$, with $[L:F]=2$, $L\ne K$, and put $E=KL$. Choose it so
that the irreducible constituents of $V$ remain irreducible and inequivalent
over $E$. Indeed for each pair $U_i,U_j$ (including equal indices) a new
intertwiner on restriction would imply
$U_i\simeq U_j\otimes\eta_{E/K}$ by index-two induction or by splitting
the Hom space under the outside involution. Only finitely many such
quadratic characters are possible, since each is a simple submodule
of a fixed finite-dimensional Hom representation. There are infinitely
many possible $E/K$, even requiring a given finite place $v$ of $F$ to
split in $L$. For the rational prime $l$ below $v$, take
$M=\mathbf Q(\sqrt{-p})$ for varying primes $p\equiv-1\bmod 8l$.
Then $-p$ is a square in $\mathbf Q_l$, including when $l=2$.
A fixed finite extension contains only
finitely many quadratic fields. The twisted exchange, when present,
persists since an outside element of $G_L$ is in $G_K\tau$.

**Make an algebraic extension over $L$.** Put $\xi_E=\xi\circ N_{E/K}$.
Write $w_i$ for the integral weights of $\Omega\circ N_{E/K}$ at the
embeddings $i$ of $E$. These change sign under the nonidentity $s$ of
$E/L$ and under every conjugate $c$ of complex conjugation. For the latter,
the monomial has finite image on units by compactness of the finite units.
Conjugate the resulting roots of unity and apply Dirichlet's unit theorem
to the logarithms. This makes $w_i+w_{ci}$ constant in $i$, and its mean
is zero by the $s$ symmetry. Let $\epsilon_i=\pm1$ according to the
embedding of $M$ and choose
$$
 a_i=(w_i+\epsilon_i(w_i\bmod 2))/2
$$
with remainder in $\{0,1\}$. Then $a_i-a_{is}=w_i$ and $a_{ci}=-a_i$.
Thus the monomial $P$ with weights $a_i$ is unitary, and has finite image
on units by Kronecker since all conjugate absolute values are one.

On $E_\infty^\times$ the ratio $\xi_{E,\infty}/P$ factors through
$N_{E/L}$, because $L$ is totally imaginary and on each pair of complex
factors the ratio is invariant under interchange. Call the resulting
unitary character $\gamma_\infty$ on $L_\infty^\times$. Its values on
global units have finite image since their **squares** are the ratio
evaluated on the diagonal units, and both terms there have finite image.
By [Chevalley, Théorème 1](https://doi.org/10.2969/jmsj/00310036) take a
finite unit level whose intersection with the global units lies in the
kernel. Prescribe $\gamma_\infty$ at infinity, 1 on this level and on
$L^\times$. This is consistent by the unit test, continuous on the resulting
open subgroup, and extends to a unitary Hecke character $\gamma$ by
divisibility of the circle. Hence
$$
 \xi'=\xi_E/(\gamma\circ N_{E/L}),\qquad
 \pi'=\mathrm{BC}_{L/F}(\pi)\otimes\gamma
$$
have $\xi'$ algebraic and
$\mathrm{BC}_{E/L}(\pi')\otimes\xi'=\mathrm{BC}_{E/K}\Sigma$.
In particular $\pi'$ is L-algebraic by restriction of the infinity
parameters, since twisting by $\xi'$ is integral and all embeddings lift.
It can be isobaric. Its central product satisfies
$$
 \omega_{\pi'}\,(\xi'|_{J_L})^r=(\omega_\pi\,\xi j)\circ N_{L/F},
$$
because the factors $\gamma^n$ and $\gamma^{-2r}$ cancel.

**Compare.** Attach the ordinary matrix representation $\rho'$ to $\pi'$
over $L$ and the induced-torus cocycle $(e_1,e_2)$ to $\xi'$ by Shapiro,
ordering the coordinates so that $e_1|_{G_E}$ is the avatar of $\xi'$.
Then $(R',q')=(\rho'e_1,e_1/e_2)$ satisfies (1) over $L$ and its defect
is $\det\rho'(e_1e_2)^r$, exactly the avatar of the last displayed product
by transfer. Also $q'|_{G_E}=\alpha|_{G_E}$. Align $q'$ with $q|_{G_L}$
by a scalar coboundary, which leaves the defect and the restriction of
the matrix to $G_E$ unchanged. That restriction is isomorphic to $V|_{G_E}$
by good-place comparison with $\mathrm{BC}_{E/K}\Sigma$. Restrictions of
semisimple representations to these finite-index normal subgroups are
semisimple by the sum-of-translates argument.

By the preserved block pattern and uniqueness in (3), the two systems
over $L$ agree up to conjugacy and the outside sign. In the exchanged
case both must exchange the blocks since they remain inequivalent.
Their defects therefore agree. Restriction to $G_L$ distinguishes $1$
from $\eta_\ell$ since $L\ne K$. This proves (4), in **both** directions.
In particular the actual determinant condition cuts out exactly the desired
central character. Together with §5 this proves the conditional packet
bijection. No half-integral GL character over $F$ has been assigned a
geometric avatar.

## 7. Local meaning and the lost information

**Finite comparison.** At any place form the local packet parameter from
the local GL parameter and the two-coordinate Shapiro cocycle of $\xi_v$
by the quotient of §5. This rule is independent of the auxiliary character.
Indeed extensions differ locally by a character through norm (extend from
the open subgroup), which cancels by the scalar relation. The possible
extra local quadratic matrix twist is absorbed by $b=-1$ when nonsplit.
Conversely with the torus lift fixed, a conjugacy of pairs must preserve
the projection cocycle and allows exactly this ambiguity at a nonsplit
place, only ordinary conjugacy at a split place. For WD parameters the
matrix conjugator must also intertwine the monodromy.

For finite $v$, repeat §6 with $v$ split in $L$. At either chosen place
above $v$ the comparison over $L$ is ordinary GL plus torus comparison
since $\pi'$ and $\xi'$ are algebraic. In the quotient their local data
are exactly the data over $F_v$, by the split-place base-change identity
and cancellation of $\gamma$. The agreement of the two Galois systems
over $L$ up to sign and conjugacy is actual dual conjugacy by §5 now
that (4) holds with trivial defect. Passing to WD commutes with these
algebraic operations (equivalently apply the comparison to tensor
constructions after splitting and keep the descent action). For example an explicit faithful linear model
of the disconnected dual group is induced from the first coordinate
$R$ on the connected group, with blocks $R$ and $q^{-1}R$ interchanged
by the outside involution. These are algebraic matrix operations.
Thus one gets the full packet parameter at $v$, including at $v\mid\ell$, with
its raising operator. The argument does not recover a raw local
$\ell$-adic representation from WD.

**Infinity.** The labelled weights are those of $V$ and $\alpha$ in the
coordinates of §5, by the comparison over $K$. At a split real place
the real involution follows there too. At a nonsplit real place align
$q(c)=1$ at complex conjugation and $q(j_{\mathbf R})=1$ at the real
Weil generator separately. Then $R(c)$ and the matrix $R_\infty(j_{\mathbf R})$
of the packet are involutions. For the latter, its square is the value
at $-1$ of the parameter over $\mathbf C$ of $\Sigma$, which is one
since its unitary L-algebraic characters have weights $(a,-a)$ with
integers $a$. Only conjugacy up to overall sign is meaningful.

Here one additional pinned GL clause suffices. Lift $\pi$ by the algebraic
representation on $\operatorname{End}(\mathbf C^n)$ acting by conjugation.
This is unitary isobaric and L-algebraic since the differences of matrix
weights are integral. Its attached representation equals the action by
conjugation of $R$ on endomorphisms by the finite comparison and Chebotarev.
This action is genuine by (1), geometric after restriction and finite
descent, and semisimple since $V$ is semisimple (its algebraic monodromy
is reductive, then use finite index). The pinned GL sign comparison in
weight zero gives
$$
  \iota(\operatorname{tr} R(c))^2
    =(\operatorname{tr} R_\infty(j_{\mathbf R}))^2.
$$
Indeed conjugation removes the torus scalar, the trace on endomorphisms
is trace times inverse trace, and on real Weil constituents the trace
of $j_{\mathbf R}$ is zero on the two-dimensional inductions and the
sign on the characters. This proves exactly the asserted involution
comparison since the trace of an involution determines the two
multiplicities. This is a comparison of weights and of involutions, not
a reconstruction of an archimedean Weil parameter from a Galois
involution alone.

**Component groups and labels.** For the global Galois parameter, or a
local Weil parameter (including the monodromy condition), take components
of its dual centralizer modulo the invariant dual centre. At a nonsplit
place or globally a centralizing $(X,b)$ has $b^2=1$ and intertwines
the matrix system with its twist by $b^{e(g)}$. Both the determinant
constraint and any scalar discrepancy on conjugators can be handled by
scaling $X$. The $b=1$ kernel after dividing by the invariant centre is
the ordinary matrix commutant's unit group modulo scalars. It is connected,
since the units are a nonempty open subset in a linear space. At a split
place all $b$ are allowed in the invariant centre and the same connectedness
argument applies. At nonsplit places the extra component exists exactly
at $S(\pi)$ by GL local twist compatibility. Globally it exists exactly
in the two-block case by Schur in the irreducible case and the operator
$+1,-1$ on the exchanged blocks in the other. The global nonidentity
component then maps to the nonidentity component at each nonsplit place,
as seen directly on $b$.

Label the trivial local character by the Whittaker member, the other by
the minus member. Triviality of the product on the global component group
is precisely §3. This identifies the enhancement rule by calculation,
without assuming endoscopic character identities. In particular no rule
that assigns just **one** right representation to each plain geometric
class can be inverse to this packet map. Even the two occurring choices
in §4 share the same class. The global Whittaker datum can select a
preferred member but cannot delete the other copies of the packet.

For clarity there is no hidden quotient by everywhere locally trivial
central cocycles here. In the original coordinates the dual centre is
$\ker[(e_1,e_2)\mapsto(e_1e_2)^r]$, by removing scalar matrices.
The map onto the scalar torus is onto on invariant points by taking
$n$th roots diagonally. Thus central $H^1$ injects into the induced
torus $H^1$ globally and locally, and the latter has zero local-global
kernel by Shapiro and Chebotarev.

## 8. Inputs and scope of the implication

* Classical ingredients for §§1–4 are local and global reciprocity with
  the idèlic norm kernel, cyclic Hasse (e.g.
  [Milne, *Class Field Theory*, VIII Thm 3.1](https://www.jmilne.org/math/CourseNotes/CFT.pdf#page=243)),
  Hilbert 90, character extension for closed subgroups of locally compact
  abelian groups, and Brauer local-global injectivity. For the GL cusp
  theorem and Whittaker argument see [Shalika, *The multiplicity one
  theorem for GL n*, Ann. Math. 100 (1974), 171–193](https://doi.org/10.2307/1971071),
  Gelfand–Kazhdan, *Representations of the group GL(n,K) where K is
  a local field*, 1975, pp. 95–118, and for the independence argument
  [Jacquet–Shalika, *On Euler products and the classification of automorphic
  forms II*, Thm 4.2 and §4.4](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf).
  The example uses [Arthur–Clozel, *Simple Algebras, Base Change, and the
  Advanced Theory of the Trace Formula*, III Thm 7.1, p. 220](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=236).
* For the dichotomy and fibres used in §5 see [Arthur–Clozel III Thm
  4.2(a),(b),(d),(e), pp. 202–203](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=218)
  for prime cyclic **weak** lifting. The use of auxiliary imaginary
  quadratic fields for mixed parity has important precedents, including
  [Patrikis, Thm 4.4](https://arxiv.org/pdf/1306.1242) and
  [Dembélé–Loeffler–Pacetti, Thms 3.2 and 3.5](https://arxiv.org/pdf/1612.06625).
  Those results have their own hypotheses and targets. Here the point
  of the auxiliary field is to check the otherwise undetected sign in
  (4) and to split any specified finite place.
* Conditional GL inputs use the classical interpretation at
  [9924a353b78b2920c20fdf585ae0e302d6206451](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451).
  In [Results/Main.lean](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Main.lean#L190-L194)
  use **automorphic_to_galois**, specifically
  [IsobaricReciprocityFor](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/AutomorphicForms/IsobaricReciprocity/Statement.lean),
  fields *galois*, *automorphic*, *form_unique*, *representation_unique*,
  *compatible*. The [definitions of Matches and IsExact](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/GaloisRepresentations/IsobaricSums/Defs.lean#L27-L47)
  distinguish almost-all-place matching from finite WD, weights, sign
  and irreducible summands. Use ordinary rank-one reciprocity with the
  same normalization throughout.
* For the exact GL base-change statements, including infinity and
  unitarity, use **base_change_induction_strong_artin**, conjunct
  [Transfers, especially IsBaseChange, BaseChange, Galois, Cyclic and Descent](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/AutomorphicForms/Transfer/Statement.lean).
  Only the nonsplit real involution argument additionally uses
  **functoriality_all_representations**, conjunct
  [FunctorialLifts.Result, OverField and Lifts](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Lifts/Statement.lean#L34-L40)
  for the endomorphism representation with
  [IsLift.fin and IsLift.inf](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Lifts/Defs.lean#L29-L32).
  None of these clauses is being read as a theorem of occurrence on $H$.

Without the conditional GL reading the general missing arithmetic input
is the two-way geometric isobaric comparison for the algebraic systems
over $K$ and the auxiliary fields (and the stronger stated comparisons
for the local refinements). With those hypotheses the determinant bit
is proved above. Without labels, the stronger implication from a plain
parameter to a **unique** occurring cusp fails already in rank two.
No assertion for C-normalization or a separately characterized
endoscopic normalization of the packet is needed here.
