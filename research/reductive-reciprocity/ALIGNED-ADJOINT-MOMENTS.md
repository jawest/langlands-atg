# Aligned adjoints in rank nine — a finite pole test

Companion to [Unrelated cubic blocks, §§4,7](UNRELATED-CUBIC-BLOCKS.md)
at [9c5ed85a](https://github.com/jawest/langlands-atg/commit/9c5ed85a4685f1601d8192925cc297e73f6c93c3).
The general Maass case is open here. There is an unconditional extra
moment, a sharp cutoff for one finite moment method, and a density
theorem where the lifts are available.

## 1. Statements

Let $K/F$ be locally cyclic with group $C_3^2$, $U$ a line, $L=K^U$,
$\theta$ a generator over $F$, and $\eta$ a cubic character of $L$
cutting out $K$. Let $\pi$ be a unitary GL$_2/L$ cusp with cuspidal
adjoint and cuspidal normalized symmetric fourth. Put
$\pi_i=\pi^{\theta^i}$, $A_i=\mathrm{Ad}(\pi_i)$, $\sigma_i=\lambda^{\theta^i}A_i$
for a unitary Hecke character $\lambda$. Assume the three $\sigma_i$
are pairwise unrelated by Hecke twisting and have pairwise distinct
cuspidal base changes to $K$. Fix $b=1$ or $2$ and suppose
$\lambda^\theta/\lambda=\eta^{-b}$.

At a good place $w$ of $L$ write $X_i=X_i(w,k)$ for the trace of
the $k$th power of the Satake parameter of $A_i$. We seek primes
with $\eta(w)\ne1$ and pairwise distinct $X_i(w,1)$. These are exactly
the good failures in [test (7)](BIQUADRATIC-NORM-PACKETS.md#5-intermediate-orbits-and-a-finite-criterion-in-rank-four)
above $v$ with $D_v=U$. Indeed local cyclicity makes $v$ split in $L$.
After cancelling one translated block as in §2 of the companion, the
two remaining blocks must match up to the specified twist or both be
cubic-fixed. Alignment cancels the twist, and a cubic-fixed trace is
zero. The determinant-one adjoint polynomial is $t^3-Xt^2+Xt-1$,
so two equal traces suffice and stay equal at every power.

Write $Q_{r,i}$ for the **local prescription**
$\mathrm{Sym}^{2r}\pi_i\otimes\omega_{\pi_i}^{-r}$, rank $2r+1$.
The assertion $C_r$ means it has a unitary cuspidal automorphic
realization over $L$ matching outside finitely many places for $i=0$,
hence for all three. $C_1,C_2$ are part of the setup.

**Theorem.**

1. Without further assumptions, the vertical logarithmic mean of
   $X_0X_1X_2$ is zero, with all powers included (§3).
2. Assume $C_3,C_4,C_5,C_6$. It suffices for positive lower relative
   Dirichlet density of good failures that the following **one**
   formal partial Euler quotient continue holomorphically along the
   real ray $[1,\infty)$, with no pole there. It can have zeros.
   Put $D_a(s)=L^S(s,Q_{7,0}\times Q_{7,1}^\vee\otimes\eta^a)$ using
   just the good parameters. The quotient is
   $$
                             D_0(s)^2/(D_1(s)D_2(s)).             \tag{1}
   $$
   In fact a one-sided moment bound suffices (§5). No individual
   continuation of the three factors is needed.
3. In particular $C_3$ through $C_7$ imply the conclusion of part 2, with **no**
   extra inequivalence, self-twist, or pole hypotheses. No lifts beyond
   symmetric degree 14 occur in this finite theorem.
4. Unconditionally, the relative Dirichlet density is **one** for
   non-CM Hilbert modular $\pi$ of discrete series type at every real
   place over totally real $L$, including arbitrary unitary character
   twists. The same conclusion holds for their base changes through
   prime cyclic towers ending at $L$ (then $L$ need not be totally real),
   whenever the stated packet hypotheses hold. Section 7 gives a purely
   automorphic deduction from Newton–Thorne. It does not claim that
   these arithmetic examples lie outside the scope of all avatar methods.

Thus the indicated sector cannot occur in these cases. The note
makes no converse assertion from almost-everywhere passage to actual
occurrence. There is no general symmetric-power assumption in parts
1 and 4.

## 2. The measure and the pole dictionary

Delete a finite set $S$ including all bad places, stable under $\theta$.
For $s>1$ tending to one use the positive sums
$$
 E_s f=\frac{1}{2\log(1/(s-1))}
  \sum_{w\notin S}\sum_{k\ge1}
  \frac{|1-\eta(w)^k|^2 f(w,k)}{k(Nw)^{ks}} .                     \tag{2}
$$
Write $E$ for a limit when proved. Then $E1=1$ by the Hecke pole
test. The sums are cyclically symmetric. For bounded indicators the
terms with $k>1$ have vanishing normalized mass, since
$\sum_{w,k\ge2}(Nw)^{-k}<\infty$. For **unbounded polynomials** all
powers are retained. Pairwise distinction at a powered triple implies
distinction at the underlying prime. Each contributing $v$ has three
$w$ of the same norm, and $|1-\eta(w)|^2=3$. Thus (2) on prime
indicators measures relative Dirichlet density among the type-$U$
places (absolute density of that type is $2/9$).

For Satake ratio $u=\alpha/\beta$ of $\pi_i$ raised to the given power,
$$
 X=1+u+u^{-1},\qquad q_r(X)=\sum_{j=-r}^r u^j,\quad
 q_0=1,\ q_1=X,\ q_{r+1}=(X-1)q_r-q_{r-1}.
$$
Unitarity gives $X+1=|\alpha^k+\beta^k|^2$ when $\alpha,\beta$
denote the original parameters. In particular $X\ge-1$ even for
complementary series. The trace of powered $Q_r$ is $q_r$.
We use $q_i q_j=\sum_{a=|i-j|}^{i+j}q_a$ at the same variable.

For unitary cusps $P,R$ the mean of the powered trace of $P$ times
the conjugate powered trace of $R$ is
$$
 [P=R]-\tfrac12[P=R\otimes\eta]-\tfrac12[P=R\otimes\eta^2].      \tag{3}
$$
This follows by expanding $2-\eta^k-\eta^{2k}$ at each prime and
using the partial Rankin–Selberg poles and nonvanishing in §9.
Without the weight and the factor 2 only the first term occurs.
Diagonal logarithms converge absolutely for real $s>1$ by
nonnegativity and Landau's theorem, starting far to the right.
Cauchy–Schwarz gives the mixed convergence. Removing finitely many
Euler factors is harmless on this ray through one by the strict
half-bound for unitary generic GL exponents. The same argument with
one factor trivial handles standard logarithms.

All realized $Q_r$ are self-dual with determinant one by good-place
uniqueness. If two self-dual cusps agree up to a cubic twist, dualizing
gives the inverse twist as well, forcing a self-twist and actual
equality. There is no vertical self-twist for $A_i$ by upper
cuspidality or for $B_i=Q_{2,i}$ by rank five. Thus the first four
marginal moments of $X$ are $0,1,1,3$ by (3) and $X^2=1+X+q_2$.
For different indices $X,Y$,
$$
 E XY=E X^2Y=0,\qquad E X^2Y^2=1+[B_i=B_j].                     \tag{4}
$$

## 3. An extra triple moment from two degree-six transfers

Let $i,j,k$ be distinct, using $k$ here as an index. The transfers
$P_{ij}=\pi_i\boxtimes A_j$ and $P_{ik}=\pi_i\boxtimes A_k$ are
cuspidal by Kim–Shahidi and Ramakrishnan–Wang Theorem A. Indeed $\pi_i$
is nondihedral and neither $A_j$ nor $A_k$ is a twist of $A_i$.
There is no vertical self-twist of $P_{ij}$ since
$E(1+X_i)X_j^2=1$ by (4). The two transfers are self-dual up to the
same character $\omega_{\pi_i}^{-1}$ in the contragredient formula.
Consequently a vertical twist equivalence would be an equality by
the same argument as in §2. By (3),
$$
 E X_0X_1X_2=E(1+X_i)X_jX_k=[P_{ij}=P_{ik}].                     \tag{5}
$$

Here is a proof that the equality on the right is impossible. It
would hold for every cyclic rotation. Write $a,b',c$ for $1+X_i$,
$1+X_j$, $1+X_k$, respectively. At every good power $a>0$ would
imply $b'=c$ by cancellation of the GL$_2$ trace. Hence only triples
$(t,t,t)$ and permutations of $(t,0,0)$ are possible. If two $B$'s
are equal all are equal by rotation. In that case $X=-1$ for one
index forces $X=-1$ for all, since the spectrum of $Q_2$ generates
the group generated by $u$, here of order three. Thus all triples
are constant, contradicting $E(X_i-X_j)^2=2$.

Otherwise put $S_1=a+b'+c$ and $P=ab'$. On the indicated support
$P$ is the same for any pair. From (4) and the marginal moments,
$$
 ES_1=3,\quad ES_1^2=12,\quad EP=1,\quad EP^2=4,
 \qquad E(S_1P)=3E(a^2 b')=6 .
$$
So $E(S_1-P-2)^2=0$. On the constant triples the mean contribution
of $a^2(a-2)$ is zero, since on the whole support
$a^2 b'-2ab'$ equals this quantity on constant triples and vanishes
elsewhere. On the remaining triples $a^2(a-2)=a^2(S_1-P-2)$, with
mean contribution tending to zero by Cauchy–Schwarz and $Ea^4=14$.
This contradicts $E(a^3-2a^2)=5-4=1$. All uses of zero mean here
are limits of the positive sums (2). This proves part 1 and also
excludes the accidental degree-six match without any large lift.

## 4. Accidental higher matches

Assume $C_3$ through $C_6$. For $r\le6$ only $Q_4$ has a rank
divisible by three besides $A$. A vertical self-twist would make
$q_4(X)=0$ on the support of (2), hence $q_5(X)=-q_3(X)$ there.
This contradicts (3) for ranks eleven and seven, whose squared
means are one and mixed mean zero. It follows that
$$
                  E q_r(X)=0\qquad(1\le r\le12).                \tag{6}
$$
Indeed through six use standard functions. For larger $r$ use
$q_6 q_{r-6}$ and subtract the lower terms, remembering the constant
term and the diagonal pole when $r=12$.

We prove inequivalence across conjugates through index five.
Suppose $t$ is the first index of an equality. By cycling all three
coincide there. For two different indices write
$D_j=q_j(X)-q_j(Y)$. The **unweighted** logarithmic inner products of
$D_i,D_j$ are zero for distinct indices and two on the diagonal
below $t$, by rank and minimality. Here $t\ge2$.
At every powered pair with the same $Q_t$ spectrum the corresponding
product in the following table is zero.

| $t$ | first factor | second factor |
|---|---|---|
| 2 | $D_1$ | $D_1+D_3$ |
| 3 | $-D_1+D_2$ | $D_2+D_4$ |
| 4 | $-D_1+D_2-D_3$ | $D_2-D_3$ |
| 5 | $-D_1+D_2-D_3+D_4$ | $D_4+D_6$ |
| 6 | $D_1-D_2+D_3-D_4+D_5$ | $D_5+D_7$ |
| 7 | $D_1-D_2+D_3-D_4+D_5-D_6$ | $D_4-D_5$ |

To verify the finite calculation, the ratio generators $u,v$ generate
the same group because each occurs in its own spectrum. In infinite
order $v=u^{\pm1}$. In finite order $m$, write $v=u^h$ for a unit
modulo $m$. If $m\ge2t+2$, the consecutive interval $[-t,t]$ in the
cyclic group intersects its unit translate in $2t$ points. A preserving
multiplier takes this shift to $h$. For interval length $n=2t+1$,
the intersection size is
$\max(0,n-h)+\max(0,n-m+h)$ for $0<h<m$. Thus for $m\ge n+2$
only $h=\pm1$ works. The boundary $m=n+1$ **must be included** in
the finite calculation. For $3\le m\le2t+2$ test equality of the
two exponent multisets modulo $m$, then reduce the factors modulo
$\Phi_m$ using $D_j=\sum_{a=-j}^j(u^a-u^{ha})$.
The replay checks each case. Orders one and two are immediate.
The inner product of the displayed factors is respectively
$2,2,4,2,2,-4$, a contradiction as soon as the indices used are
available. Thus through $C_6$ only a match at six still needs
attention. With $C_7$ the last two rows dispose of both.

**Equality at six without $C_7$.** There is already positive density
in this case. Consider
$$
            H=\tfrac12\sum_{j=1}^6(D_j-D_{j-1})^2 .
$$
Here $D_0=D_6=0$, and (3) gives $EH=10$. At a mismatch write
$f_j=u^j+u^{-j}-v^j-v^{-j}$. Then $H=\tfrac14\sum_{j=-6}^6 f_j^2$.
For equal sixth spectra and $X\ne Y$, the finite check gives
$H\in\{12,13,14\}$. Equivalently, for each eligible $m$ reduce
this Laurent polynomial as above. Thus the lower weighted probability
of pair mismatch is at least $5/7$. By cycling and the bound of two
unequal pairs on a repeated triple, the lower weighted probability of
all distinct is at least $3(5/7)-2=1/7$. Section 2 transfers this
to prime density. We may henceforth take the index-six lifts distinct.

## 5. A positive certificate on the repeated locus

The proposed kernel has $K_d(x,x)=\sum_{j=0}^d q_j(x)^2$. Its
squared mean for a pair would be $d+1$ given all the product moments
from expanding $q_i q_j$ through $2d$ in each variable. This bound
alone is costly. At $x=0$ the sequence is $1,0,-1$ periodically,
so even $d=7$ gives $8/5^2>1/3$ and uses index 14. I instead bound
coverage directly using **symmetrized pairs** and (5).

For three real numbers write $M_{ij}$ for the average of
$q_i(X_l)q_j(X_m)$ over six ordered pairs $l\ne m$, and
$T=X_0X_1X_2$. In particular $M_{i0}$ is a marginal. Define
$$
                 P=\sum c_{ij}M_{ij}+360097408\,T .
$$
The nonzero coefficients in order are

| indices | integers |
|---|---|
| $(0,0)$ | $-2353470$ |
| $(i,0)$ for $i=1,\ldots,4$ | $-181153198,-225170480,164064314,-2699476$ |
| $(i,0)$ for $i=5,\ldots,8$ | $120930614,74063854,70795492,36429814$ |
| $(i,0)$ for $i=9,\ldots,12$ | $66518550,6798518,31449688,14090724$ |
| $(i,i)$ for $i=1,\ldots,4$ | $760238458,666673298,714384076,528001518$ |
| $(i,i)$ for $i=5,6,7$ | $358573532,232506668,102442526$ |
| $(3,2),(4,3),(5,4)$ | $442455978,342369418,172397372$ |

**Exact inequality.** $P(x,x,y)\ge0$ for all $x,y\ge-1$. Here is
a finite integer proof, with the four matrices in the
[replay](check_aligned_adjoint_moments.py). For $a,b'\in\{0,1\}$
make a column $V_{ab'}$ of $q_i(x)q_j(y)$ ordered by $(i+j,i)$ for
nonnegative $i,j$ satisfying
$$
 2(i+j)+a+b'<14,\qquad 5(2i+a)+7(2j+b')\le84,
$$
also admitting $(i,j,a,b')=(7,0,0,0),(3,3,1,1)$. In lexicographic
order of $(a,b')$ the Gram matrices $G_{ab'}$ stored by lower triangle
have sizes $29,26,26,22$. They obey
$$
 3P(x,x,y)=\sum_{a,b'}(1+x)^a(1+y)^{b'} V_{ab'}^t G_{ab'}V_{ab'}.
$$
For an explicit coefficient check, $3M_{ij}$ here is
$q_i(x)q_j(x)+q_i(x)q_j(y)+q_i(y)q_j(x)$. Expand each same-variable
product by the interval rule of §2, including $1+x=q_0+q_1$.
The difference of the two sides has all coefficients zero.
Fraction-free symmetric elimination gives strictly positive leading
minors in each matrix. The function `gram_check` checks both assertions
using integers only. The matrices were found by semidefinite optimization
and rational correction. The proof uses only the supplied integers.
This is why large non-tempered traces require no truncation.

On the entire triple domain $[-1,\infty)^3$ the polynomial is bounded
below by some $-C$, $0<C<\infty$. Indeed set
$R=\max(4,X_0,X_1,X_2)$. For $-1\le x\le3$, $|q_j(x)|\le2j+1$.
For $x>3$ the ratio can be taken real in $(1,x)$ and $q_j(x)>0$.
Thus the negative parts of $M_{66},M_{77}$ are $O(R^7)$.
The positive coefficient of $M_{12,0}$ supplies growth at least a
positive constant times $(R-2)^{12}$ as $R\to\infty$, up to a
bounded subtraction. Every remaining term has degree at most 11.
Continuity on bounded sets finishes the proof.

**Exact moment test.** It suffices that (6) hold, that $E T=0$,
that all mixed entries from the table except $(7,7)$ tend to zero,
and that
$$
        \limsup_{s\downarrow1} E_s M_{77}
            < \frac{2353470}{102442526}=\frac{1176735}{51221263}.    \tag{7}
$$
Here and below $(7)$ in this note is the moment bound, distinct from
the packet test. Assume convergence of the indicated sums for $s>1$
near one. Then $\limsup E_s P<0$. Pointwise
$P\ge-C\,1_{\text{all distinct}}$, giving a positive lower density
by §2. The moments are explicitly finite in number, and linearity
even allows replacing their separate targets by the single strict
inequality for the weighted sum of coefficients.

## 6. Justifying the pole inputs

Without any extra assumption the available marginal means through
four, the $(1,1)$ test and the triple moment are proved in §§2–3.
The $(2,2)$ test has exactly the ambiguity (4). With $C_3$ through
$C_6$ the marginal terms through twelve follow by (6), and the mixed
terms required below index seven by (3) and §4, unless we are
already done by the index-six mismatch bound. In particular there is
no need to assume an absence of exceptional higher coincidences.

For the last term alone, by symmetry $E_s M_{77}$ equals the mean
for the pair $0,1$ since $\theta$ cycles the unordered pairs.
In the far right half-plane the numerator series before division by
$2\log(1/(s-1))$ is precisely the logarithm of (1). This follows
term by term at each $k$. The formal Euler products converge there
by any crude local unitary GL$_2$ bound.

Here is why the one-sided continuation hypothesis suffices. The
negative part of the series converges absolutely for $s>1$ because
a negative product has one bounded factor and the other is
$O(1+|X|^7)$, controlled by $1+q_6(X)^2$ and the diagonal Rankin
series. If the positive part had abscissa $s_0>1$, the quotient could
not vanish at $s_0$ since its logarithm is bounded below approaching
from the right. It is positive on the ray of convergence by exponentiation
and uniqueness. Hence under the hypothesis it has a local logarithm
at $s_0$, contradicting Landau for the positive part. The whole
logarithmic series therefore converges absolutely for real $s>1$.
Holomorphy at one gives a bounded upper logarithm there, proving
(7). More generally, if the quotient is meromorphic near one and
regular on the open real ray, an almost-everywhere pass under the
lower lift hypotheses would force an actual pole at one.
When the individual factors are meromorphic near one, the
signed order in pole convention is
$2p_0-p_1-p_2$, where zeros give negative $p_a$.
This is the exact extra pole combination.

If $C_7$ holds there is no need for such a continuation assumption.
The diagonal series ensures convergence. The last rows of §4 exclude
equality, and self-duality excludes vertical twist equivalence.
Formula (3) gives zero. Even a hypothetical self-twist of $Q_7$
itself need not be ruled out for this step. This proves the finite
parts of the theorem.

## 7. An unconditional density-one application

Suppose first that all $C_r$ hold. No nontrivial character can fix
$Q_r$ by twisting. Indeed at good places
$\mathrm{End}(Q_r)=\bigoplus_{j=0}^{2r} Q_j$ on parameters.
Comparing partial Rankin logarithms after any character twist with
the sum of standard logarithms shows that only the trivial twist
gives a pole at one. All the positive-index terms are cuspidal of
rank greater than one.

Under (2) the marginal distribution of each $X$ tends weakly to
the pushforward of $(2/\pi)\sin^2 t\,dt$ on $[0,\pi]$ by
$1+2\cos(2t)$. Indeed $q_j=\sin((2j+1)t)/\sin t$ there, and
all its positive-index means vanish, as they do by the standard
pole tests. These polynomials span all polynomials. For clarity,
normalize (2) by its total mass tending to one. Bounded second
moments give tightness and higher even moments give uniform
integrability for each fixed polynomial. Every subsequential limit
has the indicated moments, which determine the measure by compact
support (even moments force support in $[-3,3]$). This argument
does not presume temperedness.

A match $Q_{r,i}=Q_{r,j}$ would imply that different adjoint traces
are confined to the finite orders $m\le2r+2$ by the interval
argument of §4. The powered pairs would then match off a finite set
of possible trace values. The limiting marginal law is atomless
and the differences on that finite set bounded, contradicting
$E(X_i-X_j)^2=2$. Twisted matches by $\eta$ are excluded too.
Thus (3) gives the product law for every pair by the same moment
argument (tightness and uniform integrability follow from the
marginals). The closed diagonal has product measure zero, proving
relative density one by a union bound and §2.

Newton–Thorne Theorem A supplies the lifts for non-CM Hilbert forms
over a totally real field, discrete series up to twist at all infinite
places. Normalize the lifts by determinant powers, which also makes
arbitrary character twists of the original GL$_2$ irrelevant.
For prime cyclic base change the entire family remains cuspidal by
absence of self-twists and the cyclic fibre theorem. Good-place
restriction identifies it with the required symmetric powers there.
Repeat the endomorphism argument over each new field. This proves the
tower assertion. No analogous Newton–Thorne assertion is invoked for
general Maass forms, arbitrary GL$_2$ over CM fields or weight one. The proof does not
need $K$ to be totally real to use a twist by $\eta$ in (3).

## 8. Sharpness, missing input and next attack

The companion's 14-atom model survives §3, but its marginal masses
$1/3,1/2,1/6$ at $-1,0,2$ give $E q_5=-1$ and $E q_6=1$.
So it fails higher marginal tests. A different model is needed.
The replay gives three exact positive laws on permutations of
$(x,x,y)$. Each listed pair stands for a uniform permutation of the
triple, with weight obtained by solving a specified square rational
system. Here “pair rectangle $d$” means all $E M_{ij}=0$ for
$1\le i,j\le d$, and “marginals $m$” means $E q_i=0$ for
$1\le i\le m$.

| orbits | support | constraints attained |
|---:|---|---|
| 34 | $[-1,3]$ | pair rectangle 6, marginals 12 |
| 35 | $[-1,51/16]$ | pair rectangle 6, marginals 12, $E T=0$ |
| 42 | $[-1,27/8]$ | pair rectangle 7 **except** $(7,7)$, marginals 14 |

The second law matches even the full list of same- and different-index
Rankin inner products for $q_0,\ldots,q_6$ and the unconditional
triple moment, yet has full coverage. In particular the seventh
index in §5 is optimal for this hierarchy on the **whole** range.
The last law explains the cost of using only pair moments. The
replay uses exact elimination, checks every weight is strictly
positive and verifies every target again. These are obstructions to
deduction from the stated limiting moments, with no local-to-global
realization claimed. They do not model arbitrary Euler identities
at all powers of a fixed prime.

For a general GL$_2$ cusp over a general number field, the first
unavailable lifting input in the finite theorem is $C_3$, the
cuspidal symmetric sixth. In particular the symmetric fourth cannot
just be declared inequivalent to its conjugate. A coincidence
would itself force repeated traces. The calculation at $t=2$ shows
that at each good place either the traces all agree or they belong to
the two order-five trace values. The first row of the table in §4
explains exactly what new orthogonality would disprove that case.
Even without this coincidence, (3) for known lifts alone does not
give the higher entries in §5. Neither a general construction of
$C_3,\ldots,C_6$ nor a general proof of (1) is supplied here.

**One smaller next target.** Remove the symmetric-fourth accident
without constructing the full sixth lift. For the *unweighted*
Rankin logarithmic measure it suffices to show
$$
               \liminf E^{\rm plain}_s D_1 D_3 > -2 .
$$
Indeed a fourth-power match forces $D_1D_3=-D_1^2$ pointwise, with
mean $-2$. Write $q_3=(X-1)q_2-X$. The same-place term $Xq_3$
has mean zero by the known marginal moments through four. For the
different-place term the only new expression after expansion is
$X_i X_j q_2(X_j)$, as $E^{\rm plain} X_i q_2(X_j)=E^{\rm plain}X_i X_j=0$.
Thus it suffices to bound the limsup of the symmetrized mixed mean
of $X_i X_j q_2(X_j)$ strictly below one. This is a
logarithmic coefficient problem for ranks $3,3,5$ with the last
two factors built from the same form. One can instead try to use the rigidity of a
match of normalized fourth powers. The finite collision list confines
all adjoint discrepancies in this case to projective order five.
No such mixed estimate is inferred from the degree-six transfers.

## 9. Inputs and replay

* [Gelbart–Jacquet, Thm 9.3](https://numdam.org/item/10.24033/asens.1355.pdf),
  Kim, *Functoriality for the exterior square of GL4 and the symmetric
  fourth of GL2*, JAMS 16 (2003), and [Kim–Shahidi, Thm 3.3.7](https://www.math.purdue.edu/~fshahidi/articles/Kim%20%26%20Shahidi%20%5B2002%2C%2021pp%5D---Cuspidality%20of%20symmetric%20powers%20with%20applications.pdf#page=10)
  for the adjoint and fourth and the solvable polyhedral exceptions.
  The assumptions exclude the three solvable polyhedral exceptions. They do not by themselves
  exclude exceptional behavior of higher powers.
* [Kim–Shahidi, Thm A](https://arxiv.org/pdf/math/0409607#page=2)
  and [Ramakrishnan–Wang, Thm A](https://www.its.caltech.edu/~dinakar/papers/cusp-coh.pdf#page=2)
  for the two cuspidal GL$_6$ transfers in §3.
* Jacquet–Shalika, *On Euler products and the classification of
  automorphic forms I*, Amer. J. Math. 103 (1981), 499–558,
  [II, §4](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf)
  and [Shahidi, *On nonvanishing of L-functions*, p. 462](https://www.math.purdue.edu/~fshahidi/articles/Shahidi%20%5B1980%2C%203pp%5D---On%20nonvanishing%20of%20L-functions.pdf)
  for the standard pole, uniqueness and nonvanishing tests. The
  Landau argument used here can also be seen by expanding at a point
  just right of an alleged regular abscissa in powers of $s_0-s$.
  Nonnegative coefficients permit summation past the abscissa by
  Tonelli, a contradiction.
* [Newton–Thorne, *Symmetric power functoriality for Hilbert modular
  forms*, Theorem A](https://arxiv.org/pdf/2212.03595#page=1)
  ([Annals 203 (2026), 283–347](https://annals.math.princeton.edu/2026/203-1/p04))
  and [Henniart, Thms 1–4](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=5)
  for §7.
* Run `python3 -I check_aligned_adjoint_moments.py` in this directory.
  No numerical optimizer or third-party package is needed for replay.
  The finite calculations check algebraic certificates and laws only.
