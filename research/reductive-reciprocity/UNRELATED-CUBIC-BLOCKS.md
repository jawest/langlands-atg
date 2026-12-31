# Unrelated cubic blocks in rank nine

## 1. Verdict and conventions

Use [test (7), §5 at 4c855bd](https://github.com/jawest/langlands-atg/blob/4c855bd27a7635156515399b830062d262ac37d0/research/reductive-reciprocity/BIQUADRATIC-NORM-PACKETS.md#5-intermediate-orbits-and-a-finite-criterion-in-rank-four)
and [the question in §7 at a3cfb42](https://github.com/jawest/langlands-atg/blob/a3cfb42/research/reductive-reciprocity/RANK-NINE-ANALYTIC-CRITERIA.md).
Let $K/F$ be a locally cyclic $C_3^2$-extension of number fields,
$U=\mathrm{Gal}(K/L)$ of order three, $\theta$ a generator for $L/F$,
$\eta$ a cubic Hecke character for $K/L$. It is $\theta$-invariant.
Write $\sigma_i=\sigma^{\theta^i}$ with pullback convention
$\chi^\theta(a)=\chi(\theta a)$. The $\sigma_i$ are unitary GL$_3$
cusps over $L$, pairwise unrelated by Hecke twisting, with pairwise
distinct cuspidal base changes to $K$. Fix $b=1$ or $2$.

The meaning of **monomial** matters. Theorem A in the analytic note uses
cyclic cubic induction. Absence of such induction is equivalent to
absence of a nonidentity Hecke self-twist. In the broader convention
including induction from a **nonnormal** cubic field (compare
[Ramakrishnan–Wang, Theorem A and §9](https://www.its.caltech.edu/~dinakar/papers/cusp-coh.pdf)),
the exclusion is stronger. I give results for both readings.

* **No cyclic cubic induction.** The assertion of infinitely many failures
  is false. For either prescribed $b$ there is an everywhere passing
  example with no self-twists, no twists between conjugates and trivial
  determinant. It gives actual multiplicity two. It is induced from a
  nonnormal cubic field and so does not answer the broader exclusion.
* **No cubic induction of either kind.** The general assertion remains
  open here. I prove infinite failure for primitive finite Artin blocks
  and their arbitrary Hecke twists (§6). Independently, for
  $\sigma=\lambda\otimes\mathrm{Ad}(\pi)$ with $\pi$ a unitary GL$_2$
  cusp and cuspidal symmetric fourth, an almost-everywhere pass forces
  $\lambda^\theta/\lambda=\eta^{-b}$ (§4). This excludes both sectors
  for the untwisted adjoint, and at least one for every such twist.
  The proof needs no arithmetic avatar. Section 3 gives a power-saving
  necessary condition for arbitrary blocks on the locus of the question.

Neither [the six-twist proof](SIX-TWIST-TEST.md) nor [the connected
component proof](INTERMEDIATE-ORBIT-SHEAR-OR-SIGN.md) treats the example.
The three blocks have different projective kernels, and their connected
restrictions are reducible.

## 2. Exactly two local alternatives

At $D_v=U$ let $P_i$ be the full local parameters at $\theta^i w$
transported to $F_v$, and $T$ twisting by the vertical cubic character.
In the free group on indecomposable Frobenius-semisimple Weil–Deligne
blocks, use positive rank and cancellative direct sum. Equivalently
retain the Deligne $\mathrm{SL}_2$ throughout. For the translating
exponent $j=-tb$, (7) is
$$
  \bigoplus_i T^{-ib}P_i\simeq T^{-tb}\bigoplus_i P_i .
$$
Normalize by $T^{tb}$ and cancel $P_t$. The result is
$$
 (T^b-1)(P_{t-1}-T^{-b}P_{t+1})=0 .
$$
If the difference is nonzero, its positive and negative parts are
nonzero of equal rank and separately invariant. Each orbit of length
three has rank at least three in total. A fixed indecomposable has
rank divisible by three by its determinant. Both parts therefore have
rank three and exhaust the two parameters. Conversely either equality
or individual invariance suffices. Thus some oriented edge $i\to i+1$
(where $i=t+1$) must satisfy
$$
 P_{i+1}\simeq T^{-b}P_i
 \quad\text{or}\quad TP_i\simeq P_i,\quad TP_{i+1}\simeq P_{i+1}.       \tag{1}
$$
This proves the proposed lemma including ramified places.

At every good place $w$ of $L$ use the three local blocks of
$\sigma_i$. If $\eta_w$ is nontrivial, local cyclicity forces $D_v=U$
and $v$ splits in $L$. Cycling the choice of $w$ preserves the union.
For each $k\ge1$, evaluate the three Satake parameters at the $k$th
power and put $z=\eta(w)^k$. When $z\ne1$, the same edge in (1)
either gives equality up to $z^{-b}$ or has **both traces zero**.
The latter follows by twisting the trace. When $z=1$ our weights vanish.
In particular nothing requires dropping places of high residual degree
or dropping prime powers.

## 3. Separating edges by a weight

Write $a_i=\mathrm{tr}(P_i^k)$ at a good $w$, with powers taken on
Satake matrices. All character values below are at $(w,k)$, meaning the
$k$th power of the uniformizer value. Put $d_i=\omega_{\sigma_{i+1}}/
\omega_{\sigma_i}$ and for a fixed edge $i$ set
$$
 W_i=|1-z|^2\prod_{j\ne i}|1-d_j(w)^k|^2 .
$$
On its positive set the only possible equality edge is $i$, by
determinants. If another edge gives double invariance, it meets edge
$i$ in a zero trace. Consequently almost-everywhere passage implies
$$
 W_i z^b a_{i+1}\overline{a_i}=W_i|a_i a_{i+1}|                  \tag{2}
$$
outside a fixed finite set $S$ at **all powers**. There is no
assertion that determinants detect the invariant pairs.

In fact there exists $\delta>0$ such that
$$
 \sum_{w\notin S,k\ge1}
 \frac{W_i |a_i a_{i+1}|}{k(Nw)^{k(1-\delta)}}<\infty .             \tag{3}
$$
Indeed the series at variable $s$ on the left is, by (2), a finite
linear combination of logarithms of partial Rankin–Selberg functions
of $\sigma_{i+1}$ against the dual of $\sigma_i$ with Hecke twists.
No pair matches, so these functions are regular and nonzero at one.
For precision, the diagonal log series with coefficients $|a_i|^2/k$
converges for real $s>1$ by Landau's theorem, starting far right and
using regularity and nonvanishing along that interval. Cauchy–Schwarz
then gives absolute convergence of the mixed series there. Local
factors removed at finitely many places are regular and nonzero on
the real interval $[1,\infty)$ by the strict half-bound for unitary
generic GL parameters. Thus continuation of the logarithms through
one and nonnegativity give (3), again by Landau. One elementary form
of the last argument expands about a real point just to the right of
one in powers of $s_0-s$. The Taylor coefficients are nonnegative,
so Tonelli sums the exponential series at a point left of one inside
the disc of regularity.

This is stronger than cancellation in an unweighted second moment.
It still allows a pair of disjoint trace supports. If the central
characters all agree, these particular weights are identically zero.

## 4. An unconditional adjoint obstruction

Let $A_i=\mathrm{Ad}(\pi^{\theta^i})$ be cuspidal, with
$\sigma_i=\lambda_i A_i$, $\lambda_i=\lambda^{\theta^i}$, and assume
the normalized symmetric fourth
$B_i=\mathrm{Sym}^4(\pi^{\theta^i})\otimes\omega_{\pi^{\theta^i}}^{-2}$
is cuspidal. Both $A_i,B_i$ are self-dual with determinant one.
The unrelatedness hypothesis applies to the $A_i$ as well.

**Theorem.** If (7) passes almost everywhere, then
$$
                         \lambda^\theta/\lambda=\eta^{-b}.       \tag{4}
$$
Under (4) the remaining good-place condition is exactly that some two
of the three **untwisted adjoint traces coincide** at each good vertical
prime. Indeed the three scalar ratios are now $z^{-b}$, and an
unramified determinant-one self-dual triple is determined by its trace
(the polynomial has coefficients $1,-X,X,-1$ in descending order).
Two invariant blocks have zero traces.

**Proof.** At $(w,k)$ let $X_i$ be the real trace of the powered $A_i$.
Replace $d_j$ in $W_i$ by $c_j=\eta^b\lambda_{j+1}/\lambda_j$, calling
the result $W$. This works because an equality edge with nonzero trace
requires $c_j(w)^k=1$. Indeed the scalar relating the two adjoint
matrices is a cube root by determinant and is real by the nonzero
traces. Thus when $W>0$, writing $X=X_i,Y=X_{i+1}$, we have
$$
                     XY=0\quad\text{or}\quad X=Y.               \tag{5}
$$
This is a union, with no choice of a fixed matching pair at the primes.

If (4) fails, some such $W$ has positive constant coefficient $m$ in
the group ring of Hecke characters. To see this choose an idèle class
on which $\eta$ and $c_0$ are both nontrivial (two proper subgroups
cannot cover a group). As $\prod c_j=1$, at least two $c_j$ are
nontrivial there. Choose $i$ omitting neither of these two in the
product. The weight is the squared modulus of a nonzero character
polynomial, so its constant coefficient is positive.

Use the weighted sums
$$
 E_s f=\frac{1}{m\log(1/(s-1))}
 \sum_{w\notin S,k\ge1}\frac{W f}{k(Nw)^{ks}},\qquad s\downarrow1.
$$
Then $E_s1\to1$ and $E_s XY\to0$ by the Hecke and mixed pole tests
of §3. Write $f(X)=X^2-X=1+\mathrm{tr}(B_i^k)$ by the elementary
symmetric-power identity. Hence $E_s f(X), E_s f(Y)\to1$ and
$$
                    \lim E_s (f(X)-f(Y))^2\le2 .                 \tag{6}
$$
Here are the details behind (6). Each $B_i$ has no nontrivial
self-twist. Otherwise a quintic self-twist would split it into five
distinct characters upon cyclic quintic base change. The base change
of $A_i$ stays cuspidal by rank. At good places its endomorphism
parameter is $1\oplus A_i\oplus B_i$, with all terms base changed.
Each of the five characters would therefore be a self-twist of the
base-changed $A_i$, by twisting by its inverse and comparing poles
of the partial Rankin product with the factored partial standard
functions. In fact these five and 1 are precisely the entire
self-twist list, since the other standard factor is cuspidal of rank
three. Repetition of 1 is impossible by simplicity of the diagonal
pole. But a group of order six cannot have exponent dividing three,
as the determinant requires. This proves the assertion.
Also any twist relating two $B$'s has fifth power trivial by
determinants and square trivial by self-duality and absence of
self-twists. Thus the diagonal log moments of the $B$ traces tend to
one, and the mixed one to zero or one according as the $B$'s are
distinct or equal. This gives (6) without a cuspidality assertion
for any GL$_3$ tensor product.

Here and below a squared trace at a powered Satake parameter uses
the corresponding Rankin logarithm with **the same** $k$ on both
factors. These are limiting weighted moments, with no claim about
replacing them by prime-only moments.

On (5) we have pointwise
$$
 |f(X)-f(Y)|\ \ge\ f(X)+f(Y)-2XY-2\sqrt{XY}.
$$
For $XY=0$ this is the absolute-value inequality, and for $X=Y$ the
right hand side is $-2X-2|X|$. Positivity and Cauchy–Schwarz give
$E_s\sqrt{XY}\to0$ on the support of the weights. Thus the lower
limit of $E_s|f(X)-f(Y)|$ is at least two, contradicting (6) by
Cauchy–Schwarz. This proves (4). In particular no inference from a
small first moment to a small second moment of an unbounded trace
was used.

**Scope and nonvacuity.** The symmetric fourth condition follows, for
example, when $A_0$ stays cuspidal in every solvable tower, by
Kim–Shahidi Thm 3.3.7. The dihedral, tetrahedral and octahedral
exceptions respectively prevent adjoint cuspidality, give an adjoint
self-twist, or give one after quadratic base change. In fact on the
broader nonmonomial locus the last possibility is also excluded for
these adjoints. Here is the argument. Over the quadratic field $D$
the adjoint remains cuspidal by rank, and a cubic self-twist gives a cyclic cubic inducing field
$M/D$. The self-twist group over $D$ is elementary abelian of exponent
three by determinant and finite (e.g. its characters have bounded
order and are unramified away from the conductor). The involution
therefore preserves some line. Use that line to choose $M$, now Galois
over $L$. If the involution acts trivially on the line, its generator
descends to a character of $L$ by cyclic descent. Twisting downstairs
then preserves the adjoint up to the quadratic fibre character, giving
a nontrivial self-twist downstairs. Otherwise the group is $S_3$.
An involution in this group fixes one of the three inducing characters over
$M$ since their orbit is stable. That character descends to the
involution's cubic fixed field. Induce it from there to $L$.
The resulting degree-three Weil representation is irreducible already
on restriction to $D$, by the three distinct inducing characters.
Its automorphy follows from the cubic induction argument in §5.
Over $D$ it gives exactly the original base change by the coset formula
and good-place uniqueness. Thus the original adjoint is a quadratic
fibre twist of this nonnormal cubic induction, itself monomial.

For examples on the strict locus choose a finite place split completely
in $K$, and a GL$_2/L$ cusp Steinberg at one place above it and
spherical at the other two. One construction uses a quaternion division
algebra ramified just at the chosen place and one auxiliary finite
place. On its projective unit group take invariants under both whole
division groups and the two specified split maximal compacts. The
compact automorphic quotient still has non-character spectrum with
these invariants. Indeed at another split place a nonidentity element
of $\mathrm{PSL}_2$ moves the identity coset on that partial quotient because
a rational compensating projective element would be identity at
infinity and hence everywhere. Continuous functions separate the
points, whereas characters kill the local derived group. Use discrete
decomposition and Jacquet–Langlands to obtain the required cusp.
Steinberg monodromy persists through cyclic base change, precluding a
split into characters at any step. Its adjoint thus stays cuspidal
through solvable towers by Gelbart–Jacquet and good-place compatibility.
This excludes induction even from a nonnormal cubic field since
base change to its normal closure would be a sum of three characters. The three adjoints cannot be twists because the
places of nonzero monodromy in the chosen triple differ (use local
adjoint compatibility at special and unramified places). The same
places split over $K$. Taking $\lambda=1$ excludes both nonzero sectors.


## 5. An everywhere example outside the cyclic-induction case

The distinction between cubic inductions is substantive. The following
construction realizes the variable-pair obstruction to any proof based
just on absence of self-twists.

Let $V=\mathbf F_2^2$, $S=\mathrm{GL}_2(2)=S_3$, and
$N=V^3\rtimes S$ with diagonal action. Each coordinate gives a quotient
$V\rtimes S=S_4$ acting on the four affine points. Write $R_i$ for
its standard three-dimensional representation times sign, of determinant
one. It is irreducible since on $V$ it contains the three nonidentity
characters once and $S$ permutes them transitively. Thus it is induced
from the one-dimensional action of a line stabilizer of index three,
whose permutation quotient is $S_3$. This is **nonnormal** cubic induction.
It is projectively faithful on $S_4$ since faithful with centreless
image. Its three pullbacks to $N$ have distinct projective kernels.

Adjoin independent commuting elements $x,z$ of order three to $N$ by
direct product. Let $s$ of order three act by cycling the coordinates
in the order $R_i^s=R_{i+1}$ (pullback by conjugation), fixing $S,z$
and carrying $x$ to $xz$. Define
$$
 G=(N\times\langle x,z\rangle)\rtimes\langle s\rangle,\quad
 G_L=N\times\langle x,z\rangle,\quad G_K=N\times\langle z\rangle .
$$
Here the subscripts denote finite subgroups for a Galois realization.
Then $G/G_K=C_3^2$, with $U$ generated by the image of $x$.
Choose $\eta(x)=\zeta$ a primitive cube root, trivial on $G_K$, and
$\lambda(z)=\zeta^{-b}$ trivial on $N,x$. Thus
$\lambda^s/\lambda=\eta^{-b}$. Take the degree-three Artin block
$R_0\otimes\lambda$.

**Fields.** Realize $G$ everywhere unramified over some number field
$F$. For completeness embed $G$ in a symmetric group by its regular
action, realize the symmetric group over the rationals and pass to
the fixed field of $G$. The symmetric group follows from a monic
polynomial with squarefree reductions of types $(m),(m-1,1)$ and
$(2,1,\ldots,1)$ at three large primes by CRT. Transitivity and
the long cycle fixing one point give double transitivity, and the
transposition finishes. For the resulting Galois extension $B/A$
with group $G$, take an auxiliary extension $F/A$ of even degree
divisible by every ramified local degree. At each finite ramified
place prescribe a local field of that degree containing a completion
of $B$, and at a fresh completely split place prescribe a field of
full degree. Make all real places complex. A single monic polynomial
exists by weak approximation and Krasner's lemma, and is irreducible
by the fresh local prescription. The fresh place also forces
$B\cap F=A$, since it splits completely in the intersection and has
only one place above it in $F$. The compositum over $F$ has group $G$,
is split at the previously ramified places and unramified elsewhere.
Take $L,K$ as indicated. This deliberately allows $F$ to vary.

**Automorphy and upper cuspidality.** An irreducible unitary degree-three
Weil induction of a character from a cubic field gives a cusp by
JPSS Thm 14.2. Indeed every Hecke twist has completed $L$-function
that of the inducing character times the pulled-back twist. The
product character cannot be trivial (or a pure module power) since
then the induction would be reducible. Hecke theory gives entireness
and boundedness in vertical strips. At unramified places one gets
exactly the three Frobenius eigenvalues by the same theorem.
Apply this to our block and also to its restriction to $G_K$,
still irreducible and induced by the same line construction. The
latter cusp is the cyclic base change by unramified comparison.
The projective kernels remain distinct over $K$. Equality of two cusps
would imply equality of the finite characters of the representations
by Chebotarev, contradicting those kernels. Any Hecke twisting relation over $L$ has cubically
trivial character by determinants. By class field theory and
Chebotarev it would give a finite representation twisting relation,
impossible between different kernels. For a self-twist the character
must kill the kernel of the linear representation and all elements
acting by scalars. It would thus factor through $S_4$, which has no
cubic quotient. In particular there is no cyclic cubic induction.

**Every place.** In any one fibre of $S_4\to S_3$ there are at most
two cycle types. Above identity they are identity and double
transposition, above a transposition they are transposition and
four-cycle, above a three-cycle only three-cycle. Therefore two of
the three $R_i$ are isospectral at each element of $N$. At any
vertical place a Frobenius in $G_L$ gives a common scalar times
$$
                        T^{-ib} R_i ,\qquad i=0,1,2 .
$$
Two equal $R$ spectra give (1), since any unordered pair is an
oriented cyclic edge. Every finite place is unramified, and no
infinite place is vertical. The matching edge varies. Putting a single nonzero
translation in any one coordinate above identity in $S_3$ forces
the other two to be the matching pair. Conversely the other nonzero sector fails at the Frobenius
class of $x$, with all $R_i$ identity and three distinct scalar
labels, by (1). This class occurs infinitely often by Chebotarev.

Finally $\det(R_0\otimes\lambda)=1$. The rank-nine cyclic induction
is cuspidal by distinctness, with determinant one by the cyclic
permutation sign and scalar restriction. By [Packets §§2,5](BIQUADRATIC-NORM-PACKETS.md)
the trivial-sector member with trivial Whittaker labels occurs, and
its exact multiplicity on the determinant-norm quotient at trivial
centre is two. This last step uses **every** local test.
## 6. All primitive finite Artin blocks, including Hecke twists

**Theorem.** Suppose the good parameters of $\sigma$ are those of
$\lambda R$ for a Hecke character $\lambda$ and an irreducible
primitive three-dimensional complex Artin representation $R$ of the
absolute Galois group of $L$. Then there are infinitely many failures
for each $b$, in fact a positive lower Dirichlet density over $L$.
Here primitivity excludes systems of three permuted lines. This is
a theorem about a specified subclass, with no assertion that general
cusps have such parameters. If an irreducible finite block is imprimitive
it is induced from the stabilizer of a line and JPSS applies as in §5.

Work in one finite quotient $\Gamma$ over $L$ carrying the three
conjugates $R_i$ and $\eta$, stable under the lift of $\theta$ by taking
a core. Conjugation by the lift cubes to an inner automorphism.
Projectively equivalent maps would differ linearly by a character,
contrary to unrelatedness by class field theory and strong multiplicity
one. We use the classical list of primitive finite projective groups
in dimension three (references below).

**Simple images.** They are $A_5,\mathrm{PSL}_2(7),A_6$. If two
projective kernels agree all three agree by cycling. The automorphism
induced on the common quotient is inner, since the outer groups have
orders $2,2,4$ and the cube is inner. This contradicts unrelatedness.
With distinct kernels the joint projective image is the full triple
product. Indeed each pair surjects by simplicity and Goursat's lemma,
then a simple quotient of the first two factors must come from one
factor. The product is perfect, so we may prescribe $\eta\ne1$
independently. Choose projective orders $1,2,5$ (use 7 in place of 5
for $\mathrm{PSL}_2(7)$). No pair can be scalar translates and none
can be cubic-fixed, since the latter would have projective order three.
This works for arbitrary scalar twists.

**Solvable images.** Write each projective image as
$V\rtimes H$, $V=\mathbf F_3^2$, with natural action of
$H=C_4,Q_8$ or $\mathrm{SL}_2(3)$ in $\mathrm{SL}_2(3)$.
Here are details of the linear phases, which matter even though
the projective images suffice in the simple case.

The commutator of lifts of $V$ is a nondegenerate alternating form
with values in $\mu_3$. It is scalar with determinant one. If trivial,
the joint eigenspaces of the commuting lifts would give an imprimitivity
system or all lifts would be scalar (normality and irreducibility).
Choose symplectic bases using a common generator of $\mu_3$.
Up to projective conjugacy the two basis matrices are shift and clock
on three coordinates. Indeed rescale their cubes to one and follow an
eigenvector round the other generator's orbit. The same argument
implements every symplectic identification by conjugacy. The projective
centralizer of $V$ is exactly $V$, since commutation up to scalars
defines a character of $V$, realized by an element of $V$, and the
linear centralizer is scalar.

Write $h_i:\Gamma\to H$ for the linear parts and
$W=\bigcap_i\ker h_i$. On $W$ the three translations
$p_i:W\to V$ are surjective. Indeed $\Gamma/W$ embeds in $H^3$
and has a normal 2-subgroup with abelian quotient of exponent dividing
three (use $Q_8\triangleleft\mathrm{SL}_2(3)$ in the last case).
It cannot surject onto $V\rtimes H$, which has no nontrivial normal
2-subgroup since such a subgroup would centralize $V$. The image of
$W$ in each factor is therefore nonzero, hence full by irreducibility
of $V$. The subgroup $W$ is stable under cycling, since the translation
subgroups are the largest normal 3-subgroups in their factors.

Pass to the elementary abelian joint image of the $p_i$. The dual
planes $p_i^*V^*$ are irreducible $\Gamma$-modules, so are equal or
intersect trivially. They cannot be equal. Otherwise by cycling all
are equal and at least two of the three pulled-back alternating forms
are equal (there are only two nonzero forms on that plane). For that
pair conjugate to identify the maps on $W$ by the symplectic
identification above. Their actions on $V$ then agree. The discrepancy
of the projective maps belongs to the centralizer $V$ and is a
1-cocycle on $\Gamma/W$. It is a coboundary. Indeed on the normal
2-subgroup just described, averaging gives a coboundary. After
subtracting it the remaining values are fixed by this subgroup,
whose projection contains $-I$ because its quotient is a 3-group.
Thus all remaining values vanish. Conjugating by a translation
would give equivalent projective maps, a contradiction.

The three pulled-back alternating forms are linearly independent.
A combination of two with both coefficients nonzero has rank four
by disjointness of the dual planes, whereas the third has rank two.
Therefore on $[W,W]$ the three scalar characters jointly map **onto**
$\mu_3^3$ since values on commutators are the three form evaluations and
these span by independence. All such corrections preserve $\eta$.

We next find $g$ with $\eta(g)\ne1$ for which every $h_i(g)-I$ is
invertible. For $C_4,Q_8$ the only bad value is identity. Each linear
part is uniform on a fixed nonidentity $\eta$-fibre by coprime orders,
so the union bound is at most $3/4$.
For $H=\mathrm{SL}_2(3)$ the joint linear image contains
$(-I,-I,-I)$ in its normal 2-subgroup $B$ obtained by intersecting
with $Q_8^3$. Indeed $B$ maps onto each $Q_8$. On its image in
$(Q_8/\{\pm I\})^3$ repeat the dual-plane argument over $\mathbf F_2$.
Each dual plane is irreducible since the respective quotient $C_3$
cycles its three nonzero vectors. Equal planes have identical
commutator forms (only one nonzero alternating form), and distinct
ones have independent forms by the same rank-four argument. Thus
products of commutators realize the nonidentity central sign
simultaneously, including when planes coincide. Take a 3-power-order
element with nontrivial $\eta$ (use a Sylow subgroup), then multiply
by a lift of those commutators in $\ker\eta$. Its linear parts are
negatives of unipotents, as required.

Each $R_i(g)$ now has nonzero trace. Conjugation on endomorphisms
permutes the nine lines of the matrices lifting $V$ according to
$h_i(g)$. These matrices are a basis by their distinct conjugation
characters under $V$. Only the identity line is fixed, with eigenvalue
one, so $|\mathrm{tr}R_i(g)|^2=1$.

If $\lambda^\theta/\lambda$ has finite order, enlarge $\Gamma$ at
the outset to carry all scalar ratios. At $g$, after dividing out
the common scalar, use the three independent central corrections
to spoil **all** equalities of traces in (1). Fix the first phase,
avoid at most one choice for the second and at most two for the
third. This is possible among three phases and the corrections are
commutators, invisible to the scalar ratios. No trace vanishes.
Chebotarev gives the claimed positive density. For an infinite-order
ratio, all adjacent ratios have infinite order. On the Frobenius
class of $g$ each equality would require such a ratio to have a
specified value. Each such set has Dirichlet density zero over $L$
since all nonzero integral powers have bounded prime log sums at one by
Hecke nonvanishing (higher powers are absolutely summable for unitary
characters), so the phases are Haar distributed in Dirichlet weight.
This also proves the claim here. The places counted lie over vertical
places of $F$ by local cyclicity.

## 7. What remains

Even in §4 one can impose (4) on a completely unrelated triple of
adjoints by twisting the initial block by a character from cyclic
descent of a nontrivial knot character, with the appropriate power
([Packets §3](BIQUADRATIC-NORM-PACKETS.md)). Such a twist preserves
the nonmonomial and unrelatedness hypotheses. One would then need
to prove that the three untwisted adjoint traces are pairwise
distinct at infinitely many vertical primes. No separation of nine
cubed eigenvalues is required. Below is an obstruction to a purely
moment-based proof at the orders used above. It is not an automorphic
counterexample.

Consider a symmetric probability law on $(X_0,X_1,X_2)$ supported
on permutations of $(x,x,y)$, with $-1\le x,y\le3$. The replay
uses weights $8,54,6,12,27,1$ divided by 108 on the pairs
$(-1,-1),(0,-1),(2,-1),(-1,2),(0,2),(2,2)$ respectively before
symmetrizing. This gives marginal moments of orders 1 through 4 equal
to $0,1,1,3$, off-diagonal moments of bidegrees $(1,1),(2,1),(2,2)$
equal to $0,0,1$, and triple product moment zero. Thus even the
orthogonality of all the functions $1,X_i,X_i^2-X_i-1$ (each of
norm one) and this extra triple moment are consistent with the
union. These are genuine tempered adjoint trace values. The model
only matches the indicated numerical constraints.

For general unrelated cusps the earlier missing implication is
to rule out (3) when the determinant weights are nonzero, or
otherwise control the union without an edge selected by a
character. The fourth-moment argument above uses the actual
symmetric fourth and the real traces in an essential way. No
general GL$_3$ tensor lift or Galois parameter is posited.

## 8. Inputs and checks

* [Jacquet–Piatetski-Shapiro–Shalika, *Automorphic forms on GL(3) II*,
  Thm 14.2, pp. 253–255](https://www.math.columbia.edu/~hj/Automorphic%20forms%20on%20GL%283%29%20II.pdf#page=43)
  for §5 and the cubic induction in §4. For cyclic fibres and
  compatibility use [Henniart, *Induction automorphe globale pour les
  corps de nombres*, Thms 1–5](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=5).
* [Gelbart–Jacquet, §§3,9, Thm 9.3](https://numdam.org/item/10.24033/asens.1355.pdf),
  Kim, *Functoriality for the exterior square of GL4 and the symmetric
  fourth of GL2*, JAMS 16 (2003), 139–183, and
  [Kim–Shahidi, Thm 3.3.7](https://www.math.purdue.edu/~fshahidi/articles/Kim%20%26%20Shahidi%20%5B2002%2C%2021pp%5D---Cuspidality%20of%20symmetric%20powers%20with%20applications.pdf#page=10).
  For the division algebra example see Jacquet–Langlands,
  *Automorphic Forms on GL(2)*, LNM 114, §§15–16.
* For the logarithmic tests see Jacquet–Shalika, *On Euler products
  and the classification of automorphic forms I*, Amer. J. Math. 103
  (1981), 499–558 and [Shahidi, *On nonvanishing of L-functions*,
  p. 462](https://www.math.purdue.edu/~fshahidi/articles/Shahidi%20%5B1980%2C%203pp%5D---On%20nonvanishing%20of%20L-functions.pdf).
  Use also [Jacquet–Shalika II, §4](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf)
  for isobaric uniqueness.
* For the classical Blichfeldt list see [Calbetó, §5.2 Table 2](https://arxiv.org/pdf/2510.00718#page=34),
  Blichfeldt, *Finite Collineation Groups* (1917), and the
  *Atlas of Finite Groups* (Conway et al., 1985), entries for
  $A_5,L_2(7),A_6$ for the outer group orders. Other classical
  inputs include global class field theory, Chebotarev, Hecke's
  theorem, Krasner's lemma and weak approximation.
* Run **python3 -I check_unrelated_cubic_blocks.py** beside this
  note. [Exact checks](check_unrelated_cubic_blocks.py) cover the
  rank-three cancellation with fixed and moving indecomposables,
  the affine group spectra and sectors, the adjoint inequality,
  the moment example and the phase choice. They do not certify
  global automorphy or analytic continuation.
