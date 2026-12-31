# Arithmetic referee report — norm powers, index 1,024 and determinant-one seeds

Reviewed at 2944652eb0638cb4cdc4f61d5ef93676653335d3, especially
[Power](ABELIAN-NORM-POWER-DEFECT.md) and [No gaps](ABELIAN-NORM-NO-GAPS.md).
**Accept the arithmetic conclusions. Replace the independent cyclic-tower check in Power §5.**
The first degree in that check depends on the entire decomposition group.
The error can change the local Artin calculation. It does not affect the Weil-extension proof.

The rational index, simultaneous symbols and seed constructions below are unconditional.
The translation into numbers of closed spectral copies and the universal bound on
self-twists of *arbitrary* cusps are outside this report. No conjectural GL input is used.
Sections 1–3 suffice for the example and its power-of-two family, independently of §§4–5.

## 1. A short independent proof of the index

Let $K/F$ be abelian over number fields, $A$ its group, $m$ its exponent,
$n=|A|/m\ge2$. Write $J$ for idèles and
$\mathcal K(K/F)=(F^\times\cap N J_K)/N K^\times$.
The rational adjoint index of
$H=(\mathrm{SL}_n\times R^1_{K/F}\mathbf G_m)/\{(zI,z):z^n=1\}$
is the order of the image of $a\mapsto[a^m]$ in this knot group.
Indeed present $H$ by pairs $(M,t)$ with $Nt=(\det M)^m$ modulo
$(zI,z)$ for arbitrary scalars. Dividing by a geometric $n$th root of the
determinant proves the presentation and Hilbert 90 for the scalar kernel
gives representatives over the ground field. Projective matrices likewise lift
to matrices. Changing one multiplies the test by a norm since $nm=[K:F]$,
and diagonal matrices realize all determinants. Local symbols die under $m$.
This also gives adelic surjectivity by unit norm lifts in unramified extensions
almost everywhere (and openness by smoothness and integral surjectivity there).

We use the following consequence of reciprocity repeatedly. In an abelian
extension the symbol lists of ground-field elements are **all** finite-support
lists $x_v\in D_v$ of sum zero in the global group, with $D_v$ the decomposition
group. Lift each entry by local reciprocity, using 1 elsewhere. The resulting
idèle lies in the kernel of global reciprocity, precisely the product of
principal idèles and idèlic norms. Its principal factor works even at the
unspecified places. For a cyclic extension the kernel on elements consists
of global norms by the cyclic Hasse norm theorem.

**Lower bound by biquadratic tests.** Now take $A=\mathbf F_2^d$.
For any coordinate pair $i,j$ with locally cyclic biquadratic quotient $P/F$,
write $(x_v,y_v)$ for the two symbol bits of $a\in F^\times$. Then

$$
 a^2\in N_{P/F}P^\times \quad\Longleftrightarrow\quad
 L_{ij}(a):=\sum_v x_v y_v=0\quad\text{in }\mathbf F_2 .
$$

Indeed over the first quadratic field $E$, all preimages under $N_{E/F}$ of
$a^2$ have the form $a z/\sigma z$ by Hilbert 90. At a place split in $E$
the two symbols of $z$ for $P/E$ must sum to $y_v$ to make this a local
norm at both places. Either bit can be prescribed when the vertical extension
is nonsplit, and otherwise both and $y_v$ are zero. At nonsplit places of
$E/F$ the vertical extension splits by local cyclicity. Thus reciprocity
over $E$ gives exactly $\sum_{v\ {\rm split\ in}\ E}y_v=0$, also sufficient
by the preceding list assertion and cyclic Hasse. This equals the displayed
condition since $\sum y_v=0$ and at a nonsplit place the only possible
nonzero pair has first bit one.

Each $L_{ij}$ is additive on products since on a local line the product of
the bits is linear. It factors through the square image by norm transitivity.
For each such pair prescribe symbols $e_i,e_j,e_i+e_j$ at three distinct
unramified places with these Frobenii (Chebotarev), zero elsewhere.
The list assertion gives a unit vector in the collection of all these tests.

**Matching upper bound by one quadratic layer.** For clarity, this bound
uses neither the knot formula nor its dual. Peel off $C=\langle e_d\rangle$,
put $E=K^C$, $B=A/C$. Map $\mathcal K(K/F)$ to $\mathcal K(E/F)$ by
the same element of $F^\times$. Kernel representatives are $N_{E/F}u$
with $u\in E^\times$. Put
$$
 X=\bigoplus_{w\ {\rm of}\ E}D_w(K/E),\qquad
 Y=\ker(\textstyle\sum:X\to C).
$$
The nonzero summands are copies of $C$, permuted by $B$ since $A$ is abelian.
Symbols identify $E^\times/N_{K/E}K^\times$ with $Y$. By local norm
functoriality the symbol of $N_{E/F}u$ at $v$ is the sum in $C\subset A$
over $w\mid v$. Vanishing of every fibre sum cuts out exactly $I_B X$,
where $I_B$ denotes augmentation differences, since each fibre is transitive.
Moreover $I_B Y$ contributes trivially under the element norm ($\sigma u/u$
has norm one). Thus the kernel is a **quotient** of
$I_B X/I_B Y$. Choose $t\in X$ of sum one, available by Chebotarev.
Then
$$
 B\longrightarrow I_B X/I_B Y,\qquad \sigma\longmapsto(\sigma-1)t
$$
is independent of $t$, additive since $(\sigma-1)(\tau-1)t\in I_B Y$,
and onto by the generators of $I_B X$. Hence the kernel costs at most
$d-1$ bits. Starting with cyclic Hasse gives at most $\binom d2$ bits
for the **whole knot**.

Consequently for locally cyclic $K/F$ the squares fill the knot, with
independent coordinates $L_{ij}$, and the index is $2^{\binom d2}$.
In fact, if $D_v$ contains $C$ then a basis vector over $v$ can serve as
$t$, so the projection of $D_v$ to $B$ costs no bits. This strengthens
the induction for the graphs in §6.

## 2. Ten explicit generators

Over $\mathbf Q$ start with $p_1=13,p_2=17$ and take each subsequent prime
$1\bmod 8\prod_{i<l}p_i$ at step $l$ (Dirichlet). All primes are $1\bmod4$
and all mutual Legendre symbols are positive, including $(17/13)=1$.
Take the first $d$ square roots. Independence follows by valuations.
At each odd ramified prime only its own quadratic factor remains.
At 2 the extension is unramified, **not necessarily split**, and at infinity
it splits. All other decomposition groups are cyclic as well.

For $d=5$ one actual list is
$$
 13,\quad17,\quad12377,\quad65647609,\quad4309608501769273 .
$$
Here $m=2,\ n=16$. In lexicographic pair order take
$$
 41,\quad359,\quad47,\quad67,\quad3,\quad23,\quad677,\quad257,\quad179,\quad103 .
$$
Each prime $r$ has exactly the indicated two negative symbols $(p_i/r)$.
Its symbol at $r$ is $e_i+e_j$, and at the ramified primes only $p_i,p_j$
contribute, with $e_i,e_j$ respectively by reciprocity. Thus the projective
classes of $\operatorname{diag}(r,1,\ldots,1)$ generate **exactly 1,024**
cosets. This is a rational index computation before any spectral argument.

## 3. Actual cuspidal seeds

For $k=2^s\mid n=2^{d-1}$ choose $2s$ independent quadratic bits,
$r\le\min(d,2s)$ of them a basis of any desired $r$-space in the first
$d$ dual coordinates and the rest new primes of the sequence. Pair them.
For bits of square classes $a,b$ the section $i^x j^y$ of
$Q_8\to C_2^2$ has central factor exponent
$xx'+yy'+yx'$. Thus the pulled-back class in
$H^2(G_{\mathbf Q},\mu_2)=\mathrm{Br}(\mathbf Q)[2]$ is
$$
 (a,-1)+(b,-1)+(a,b)
$$
by Kummer cup product and $(a,a)=(a,-1)$. It vanishes. Reduce bilinearly
to primes. At odd primes use the mutual residues and $-1$ square at each
support prime, at 2 the odd-unit formula (the primes are $1\bmod4$), at
infinity positivity, then Brauer local-global injectivity. A continuous
cochain trivializing the class corrects the section to a homomorphism.
The joint map onto $Q_8^s$ is surjective since it is so modulo the product
of centres, the Frattini subgroup. This also rules out dependencies from
the choices of lifts.

Use the external product of the two-dimensional representations
$i\mapsto\operatorname{diag}(\sqrt{-1},-\sqrt{-1})$,
$j\mapsto\left(\begin{smallmatrix}0&1\\-1&0\end{smallmatrix}\right)$.
Each has determinant one and trace zero off the centre, with values
$\pm2$ on it. Its character has norm one and all four linear twists fix
it. The tensor $\rho_0$ is irreducible of degree $2^s$ and determinant one
by the tensor determinant rule (empty product trivial). Every self-twist
is trivial on the kernel of the joint quotient, by evaluating there.
Thus the complete twist group is exactly the $2s$-dimensional span,
even though the tensor itself can have central kernel.

Apply [Arthur–Clozel, *Simple Algebras, Base Change, and the Advanced Theory
of the Trace Formula*, III Thm 7.1, p. 220](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=236)
to this finite nilpotent quotient. The resulting GL cusp has the prescribed
Frobenius polynomials almost everywhere. Its central character is trivial
by degree-one uniqueness. The quadratic self-twists agree exactly by GL
strong multiplicity one in one direction and class field theory, Chebotarev
in the joint finite quotient and character equality in the other.
This avoids any spectral upper bound on twists for these examples.

For $d=5$ take the first four bits for rank 4, the first eight for rank 16.
Their twist intersections with $A^*$ have dimensions 4 and 5 respectively,
so the annihilators have zero exterior square in both cases. The separate
counting formula would give 1,024 at length 4 and at length 1. In general
the same calculation gives exponent $\binom d2-\binom{d-r}2$ under that
formula. The first possible $s$ in this construction covering all pairs
is $\lfloor d/2\rfloor$.

## 4. Replacement for Power §5, including noncyclic places

Let $A=C_m^2$ with additive coordinates modulo $m$. At $v$ let
$(x,y)$ be the symbol of $a$. The correct numbers for the first cyclic
field $E/F$ and the remaining extension are
$$
 h=|\operatorname{pr}_1D_v|,\quad g=m/h,\quad
 b=|D_v\cap(0\times C_m)|,\qquad |D_v|=hb.
$$
The draft uses $\operatorname{ord}(x)$ for $h$. Already for
$\mathbf Q(\sqrt{13},\sqrt{17})$ at 5 and $a=25$ the symbol is zero
but both primes are nonsquares modulo 5, so $h=2$, not 1. This is
smallest for a wrong place count ($m=2$).

Even a **nonzero** symbol can give a wrong vertical symbol. Take the
compositum of the cyclic quartic fields of conductors 5 and 101.
They are independent by ramification and split at each other's conductor
since $101\equiv1\bmod5$ and $5^{25}\equiv1\bmod101$. Thus all local groups
are cyclic. At 29 the Frobenius is $(2,1)$ in suitable coordinates
($29\equiv-1\bmod5$ and $29^{50}\equiv-1\bmod101$). For $a=29^2$
one gets $(0,2)$. The true $h=2$ gives vertical symbol $hy=0$, whereas
the draft gives 2. This is minimal in $m$ for a nonzero symbol in a cyclic
local group, since at prime exponent it generates that group.

**Repair.** Write a candidate first norm preimage of $a^m$ as
$a z/\sigma z$ as in §1. The symbol of $a$ over each place of $E$ above
$v$ is $hy$ by norm functoriality ($a$ has local norm $a^h$).
Number the $g$ places successively by $\sigma$. Then the symbols of $z$
must be $t-i h y$ for $0\le i<g$, with $t$ arbitrary in the vertical
subgroup $(m/b)C_m$. The step lies there and the progression closes.
Their sum is
$$
 g t-h y\binom g2.
$$
The adjustable sums at this place form $(m^2/|D_v|)C_m$. Therefore the
only obstruction is the sum of the constant terms modulo
$k=\gcd(m,\{m^2/|D_v|\}_v)$. Indeed only finitely many places are needed
to adjust the total, and now the list assertion over $E$ and cyclic Hasse
for $K/E$ give sufficiency. This also explains why one cannot discard the
starting symbols in general. Chebotarev supplies $|D_v|=m$ somewhere.

Put $c=\binom m2$. Locally
$$
 -hy\binom g2=-m(g-1)y/2\equiv c(xy-y)\pmod k.
$$
Both sides vanish for odd $m$ or if $k$ loses a factor of 2 from even $m$.
Otherwise $m$ is even and $v_2(hb)\le v_2(m)$. If $g$ is even then $x$
is even and both sides equal $(m/2)y$ modulo $m$. If $g$ is odd then $b$
is odd, so parity of $y$ factors through the first projection and even $x$
forces even $y$ (the first projection is generated by odd $g$).
Both sides then vanish. Summing cancels the linear term. Thus the test is
$c\sum_v x_v y_v=0\bmod k$, equal by polarization to the alternating
pair-sum test. The draft's erroneous substitution can preserve the final
congruence. Testing that congruence alone misses the defect.

## 5. General abelian image and the actual maps

For arbitrary $A$ as in §1 set
$$
 Q=\bigwedge^2_{\mathbf Z}A \big/ \sum_v\operatorname{im}(\bigwedge^2 D_v).
$$
Under the commutator identification with $\mathcal K(K/F)$ one has
$$
 [a^m]=c\sum_{v<w}x_v\wedge x_w,\qquad
 \operatorname{im}(a\mapsto[a^m])=cQ.
$$
Here $x_v\in D_v$ denotes the entire symbol. The following checks are
important because an abstract isomorphism or group order would not compute
this map.

1. Let $C_K=J_K/K^\times$ and choose the relative Weil extension $W$ of
   $A$ by $C_K$ from the global class of invariant $1/|A|$. Use Artin
   reciprocity inverse to the isomorphism given by cup product in degrees
   $-2\to0$, uniformly locally and globally. By Hilbert 90,
   $C_K^D=C_{K^D}$ for every subgroup $D$. In $W/I_A C_K$ the kernel
   $(C_K)_A$ is central. Its **norm kernel**, not necessarily the entire
   coinvariant group, is killed by $m$. Indeed
   $H_2(A,\mathbf Z)=\widehat H^{-3}(A,\mathbf Z)$ maps isomorphically
   onto $\widehat H^{-1}(A,C_K)$ by Tate's theorem. The exterior generator
   $x\wedge y$ corresponds to the bar shuffle $[x|y]-[y|x]$
   (cross product on cyclic factors and Künneth). Evaluating the factor
   set on this cycle gives the ratio of the two factor-set values in
   coinvariants, the commutator of lifts, up to overall sign. There is
   no extra factor two.

2. Send a kernel class represented by $b\in J_K$ to $Nb$ modulo norms
   of elements. The norm is principal and augmentation differences have
   norm 1. This is onto the knot by definition. If $Nb=N\alpha$ for
   $\alpha\in K^\times$, replace $b$ by $b/\alpha$. Hence the precise
   kernel is the image of $\widehat H^{-1}(A,J_K)$. Shapiro gives the
   sum of the local groups in degree $-1$. In passing to restricted
   products the unramified unit terms vanish by cyclic Hilbert 90
   (adjust a solution's valuation by a base uniformizer), and the finite
   group has finitely many augmentation generators.

   At a chosen $w\mid v$ let $D=D_v$. The completion of $K^D$ there is
   $F_v$. Restricting the global class to $D$ gives invariant
   $[A:D]/|A|=1/|D|$. Including the local fundamental class at that **one**
   place gives the same invariant by the sum of local invariants, hence
   the same class. Under Shapiro the map from the local term is this
   coefficient inclusion followed by corestriction (in coinvariants simply
   take the single-place representative). The projection formula for cup
   product now gives corestriction on $\widehat H^{-3}(\mathbf Z)$,
   i.e. inclusion-induced $H_2(D)\to H_2(A)$, with no index multiplier.
   This proves the claimed quotient, including ramified noncyclic groups.

   In particular for $C_m^2$ the inverse image of $D_v$ in $\mathbf Z^2$
   is a lattice of index $m^2/|D_v|$. Determinants of its pairs generate
   that index ideal, so reducing modulo $m$ gives $Q=C_k$ with exactly
   the $k$ of §4.

3. For $x\in A$ of order $d$, $E=K^{\langle x\rangle}$, a lift $w$ of
   $x$ has $w^d\in C_E$. Its class modulo $N_{K/E}C_K$ corresponds to $x$.
   Indeed in the cyclic resolution the generator of $H_1$ is $x$, and
   the period-two class for this generator cups it to $1$ in degree zero.
   Pushing that class out by $1\mapsto w^d$ gives the restricted extension
   (section $1,w,\ldots,w^{d-1}$ with carry $w^d$). Thus one may prescribe
   $w^d$ **exactly** to be any class with that symbol by multiplying $w$
   by a kernel element. Transfer $W\to C_K$ on this lift is
   $\prod_{\tau\in A/\langle x\rangle}\tau(w^d)=N_{E/F}(w^d)$, by one
   coset cycle per orbit. On $C_K$ it is $N_{K/F}$, read in $C_F$.

4. For each nonzero symbol $x_v$ use this construction with $x=x_v$.
   In $E$ choose $u\mid v$. Since $x_v$ dies in $D_v/\langle x_v\rangle$,
   $a$ is the local norm of some $b_v\in E_u^\times$. Its symbol upstairs
   is $x_v$ by the injective inclusion $\langle x_v\rangle\to D_v$ and
   norm compatibility. Prescribe $w_v^d$ to be the class of this
   single-place idèle. Transfer gives the class of $a$ supported at $v$,
   while $w_v^m$ is represented by extending $b_v^{m/d}$ to $K$,
   of norm $a^m$ at $v$ and 1 elsewhere. The degree here is $d$ because
   the intermediate field was chosen **from the symbol**.

   Off the support take an idèle of $K$ of norm $a$ there and 1 on the
   support, with class $u_0$. Then $U=u_0\prod w_v\in C_K$ by the zero
   symbol sum. Its transfer is the class of the principal idèle $a$, so
   $\bar U^m=1$ in the central quotient by step 1. Collecting this power
   contributes each commutator $c$ times up to sign, while
   $u_0^m\prod w_v^m$ maps to $[a^m]$ by step 2. This proves the formula
   since $m\mid 2c$, removing order and sign ambiguity.

Finally prescribe $x,y,-x-y$ at three unramified places as in §1. This
realizes $c\,x\wedge y$ and these generate $cQ$. Thus odd $m$ gives zero,
even $m$ gives $(m/2)Q$, and the exponent of $F^\times/NK^\times$ is $m$
or $2m$ according as the image vanishes or not (a prime with Frobenius of
order $m$ and an element of valuation one give the lower divisibility).
The quadratic refinement in Power §4 also works. Its polar map
$c\,x\wedge y$ descends modulo 2 and vanishes on each local image, so the
refinement is linear there. Polarizing the zero symbol sum gives the asserted
principal signs. They descend through determinants since nonzero image
requires a noncyclic 2-part of $A$, hence even $n$.

## 6. No gaps — what survives independently

**Field construction.** For a graph on $d$ vertices give each vertex
a private prime, and for every nonedge give its endpoints a fresh pair of
partner primes. Use distinct primes $1\bmod8$, mutual Legendre symbol $-1$
exactly for partners. Successive CRT, Dirichlet and reciprocity impose
these conditions simultaneously. Let the radicands be the products by
vertex. The private primes give independence. At a prime of vertex $i$
there is the ramified quadratic coordinate $i$ and exactly one nonsquare
unit coordinate $j$ if it has a partner, none otherwise. Thus the only
noncyclic groups are precisely the coordinate planes of nonedges. At 2
and infinity everything splits. At all unramified places the groups are cyclic.

Each edge therefore has the biquadratic test of §1. In the upper-bound
induction every nonneighbor of the removed vertex is killed by a fixed
basis vector in the corresponding fibre. The projected field retains
all planes on remaining nonedges. The cost at each step is thus at most
the remaining degree of the vertex. This proves index and knot order
$2^{\#\mathrm{edges}}$ without §5, including the empty graph.

For $n=2^{d-1}b$, $b$ odd, adjoin an independent $C_b^2$ extension $O$
by two distinct new prime conductors $1\bmod 2b$, taking the unique
cyclic degree-$b$ subfields, or omit for $b=1$. Total ramification gives
independence and odd degree gives reality. Denote the multiquadratic
field by $P$. Even without §5, §4 shows $a^b$ is a norm from $O$.
Then $a^{2b}$ is a norm from $PO$ iff $a^2$ is a norm from $P$.
Necessity follows by transitivity and invertibility of odd powering
modulo norms from $P$ (the quotient is killed by $[P:\mathbf Q]$).
For sufficiency it is a norm from both, so raising it to either field
degree gives a norm from the compositum, and the degrees are coprime.
Thus the index is preserved. The full knot can have additional odd part.

**Trivial determinant at every requested rank.** For a lexicographic
prefix of $j$ edges let $r$ be the last smaller endpoint, zero for the
empty graph. The first $t=\min(r,2s)$ vertices form a clique, where
$k=2^s q\mid n$, $q$ odd. Their incident edges number
$\min(j,\binom d2-\binom{\max(d-2s,0)}2)$ by counting complete rows.
Apply §3 to these $t$ radicands and $2s-t$ fresh private primes positive
against all previous primes and each other. There are no partner pairs
across the chosen supports, so precisely the same local quaternion check
applies. The auxiliary bits are independent modulo $A^*$'s quadratic
characters by valuations.

For $q>1$ take a cyclic degree-$q$ field $L/\mathbf Q$, generator $\tau$.
At a fresh completely split odd prime unramified for $\rho_0$, choose
a quadratic character $\nu$ over $L$ ramified at just one prime **in that
orbit**, by weak approximation of a square class, with no constraint
elsewhere. Put $\chi=\nu/\nu^\tau$ and
$\rho=\rho_0\otimes\operatorname{Ind}_{G_L}^{G_{\mathbf Q}}\chi$.
The induction determinant is the permutation sign (trivial for odd order)
times $\chi$ on transfer, by the coset matrices. Transfer into $G_L^{ab}$
is fixed by conjugation from $G_{\mathbf Q}$ by naturality and invariance
under inner automorphisms of the source, so the ratio contributes one.
Hence $\det\rho=1$.

Restriction to $G_L$ gives $q$ irreducibles since $\rho_0$ retains its
full 2-group quotient by coprimality. They are distinct by the two adjacent
ramified positions in the chosen orbit, whose translates are distinct
for odd $q>1$. Transitivity proves irreducibility. A quadratic self-twist
permutes these constituents by an involution commuting with a $q$-cycle.
It must fix them all since the centralizer consists of the powers of the
cycle. Cancelling $\chi$ shows its restriction twists $\rho_0|_{G_L}$,
hence comes from the same quaternion bits by §3. The difference factors
through the odd quotient and is trivial. Conversely all these bits work.

For automorphy each quaternion representation is induced from a faithful
character of $\langle i\rangle$ (compare characters). Their tensor is
induced from the product of these cyclic subgroups. Combining with $L$
gives induction of a single character from the compositum of the inducing
field and $L$, by disjointness and the coset formula. That compositum
is abelian over $\mathbf Q$ with group $C_2^s\times C_q$. In the finite
quotient by the core of the character kernel the inducing subgroup is
abelian since its commutators lie in every conjugate kernel. The quotient
by it is abelian, so the ambient group is solvable and a cyclic-factor
subnormal series above the subgroup exists. These are exactly the hypotheses
of [Arthur–Clozel III Prop. 7.2, pp. 220–221](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=237).
The comparison in §3 applies again. For $q=1$ use §3 directly.

**Boundary of verdict.** For the coordinate twist space the quotient
by wedges of its annihilator keeps precisely the incident edges.
For a general twist space the pivot argument works because each edge on
pivot columns of a reduced basis of the annihilator has its own independent
pivot in the wedge image. Also $\dim(A/2A)\le 1+v_2(n)$ by removing the
largest cyclic 2-factor. Thus given the spectral formula and general
$\dim X\le2v_2(k)$, the proposed range and simultaneous maxima follow.
The examples require neither of these premises to establish their rational
indices, the existence of the cusps, or their exact quadratic twist spaces.
I make no independent determination of discrete multiplicities.

## Inputs and replay

* For the class-formation isomorphism see J. Tate,
  [*The higher dimensional cohomology groups of class field theory*](https://doi.org/10.2307/1969801),
  Ann. Math. 56 (1952), 294–297, and Tate, *Global class field theory*,
  Cassels–Fröhlich, **Algebraic Number Theory**, Ch. VII, especially
  “Cohomology of Idele Classes (III), The Fundamental Class” and the
  reciprocity law. For the dual knot sequence compare
  [Frei–Loughran–Newton, Thm 6.1](https://arxiv.org/pdf/1508.02518#page=34).
  Accessible normalization and local-global references are Milne,
  [*Class Field Theory*, VIII Thm 3.1](https://www.jmilne.org/math/CourseNotes/CFT.pdf#page=243)
  (cyclic Hasse), VIII §4 (Brauer exact sequence) and
  [VIII Thm 4.7 and following formulas](https://www.jmilne.org/math/CourseNotes/CFT.pdf#page=251).
* For the only automorphy inputs see the two precise Arthur–Clozel results
  linked above and Jacquet–Shalika, *On Euler products and the classification
  of automorphic forms II*, Amer. J. Math. 103 (1981), 777–815,
  [Thm 4.2](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=31) for GL
  uniqueness. All uses concern almost-all-place equality.
* Run **python3 check_norm_power_referee.py** here (Python 3.9+, no packages).
  [The script](check_norm_power_referee.py) certifies eight primes using
  the order of 2 modulo every prime divisor of each candidate, checks all
  1,024 parity vectors and the quaternion factor calculation. It enumerates
  752 subgroups with 17,794 marked elements for $2\le m\le20$ by projection
  order $h$, vertical order $b$ and lift $(m/h,j)$ with $0\le j<m/b$,
  $(m/b)\mid hj$. It checks the adjustable sums and repaired congruence,
  finding 300 cyclic marked cases with a wrong vertical symbol under the
  draft substitution, first at $m=4$. These finite tests do not establish
  reciprocity, the knot identification or automorphy.
