# Kernel fields on maximal signed towers

**Conditional paper proof for scrutiny, 2 January 2027.** The argument of [INNER-SPEH-THREE-FIELDS](INNER-SPEH-THREE-FIELDS.md) extends to arbitrary fixed blocks. Here are the counts for nonsplit middle terms.

**For list length at least three and every admissible parameter $t$, including the two repeated roots and the constant-interior boundary, the sum-zero projective line has exactly three kernel fields. The unrestricted projective plane has exactly four.** The repeated roots can cause further coordinate losses but do not increase the number of fields.

These statements are conditional on the signed arithmetic inputs below. The rational-rank calculation can be proved using the cubic adjoint identity throughout.

## 1. Statement and scope

Use the signed seed over $E=\mathbf Q_3(i)$ and a compatible maximal parity tower with
$$
 C_n=L_n(t),\qquad
 t(s_i-s_{i+3})=s_{i+1}-s_{i+2}.
 \tag{1}
$$
For $t\ne0$ put $\lambda=t^{-1}-1$. Assume that the roots of
$$
                 Z^2-\lambda Z+1
$$
are either repeated or are distinct and not roots of unity. These are precisely the cases remaining after the conditional periodic exclusions in [INNER-SPEH-MAXIMAL-TOWERS](INNER-SPEH-MAXIMAL-TOWERS.md).

The proof for an individual tower uses the following inputs.

* The list injection, local splitting criterion, windows and alternating adjoint pairing of [INNER-SPEH-LOCAL-SPLITTING](INNER-SPEH-LOCAL-SPLITTING.md).
* Signed seed descent and wild normalization as in [INNER-SPEH-THREE-FIELDS](INNER-SPEH-THREE-FIELDS.md), §§1–2.
* Relative cup injectivity in the degrees needed to uniquely determine the normalized corrections when proving descent.
* Kummer independence on the kernel of the fixed blocks, proved by dihedral averaging in the paper.

The periodic obstruction computation is only needed to assert that these cases exhaust all maximal signed towers. It is not used again in the image calculation.

Fix
$$
               T=U_m\oplus U_m(1),\qquad N=\ker T.
$$
In the two extension directions, use the following list lengths:
$$
\begin{array}{c|c|c}
\text{Quotient}&\text{Subobject}&\text{Lists}\\ \hline
U_m&U_m(1)&n=m,\quad \sum s_i=0\\
U_m(1)&U_m&n=m-1,\quad\text{unrestricted}.
\end{array}
$$
Write $d=n-1$. All ranks below are actual $\mathbf Z_3$-ranks over $K_T$.

## 2. The simultaneous coordinates in every degree

For $1\le h\le d$, define the vector of endpoint differences
$$
 A_h(s)_j=s_j-s_{j+h},\qquad 0\le j\le d-h.
$$
For $2\le h\le d$, define
$$
 S_h(s)_j=s_j-s_{j+1}-s_{j+h-1}+s_{j+h}.
 \tag{2}
$$
Choose the positive cocycles to vanish on the decomposition group at three, and use the rational normalized Kummer class $c$.

There are common additive maps on $N$,
$$
 Z_h:N\longrightarrow\mathfrak{sl}_2(E),\qquad
 u_h:N\longrightarrow E,
$$
such that the matrix entry beginning at index $j$ and spanning $h$ steps is
$$
 \begin{cases}
 s_jcI,&h=0,\\
 A_1(s)_j Z_1,&h=1,\\
 A_h(s)_jZ_h+S_h(s)_ju_hI,&h\ge2.
 \end{cases}
 \tag{3}
$$

To prove this, take the farthest entry on the whole space $C_{h+1}$. Reversal acts on its trace-free component by minus one and on its scalar component by plus one. The constant list contributes neither. For $h\ge2$ the antisymmetric space has dimension one and the symmetric space modulo constants has dimension one.

The endpoint functional is nonzero on the antisymmetric space by the nonresonance hypothesis and the repeated-root descriptions in [INNER-SPEH-MAXIMAL-TOWERS](INNER-SPEH-MAXIMAL-TOWERS.md). Nonvanishing of the second functional follows from the elementary polynomial argument in §5 below.

The shorter entries are the same maps on the corresponding windows by uniqueness of the normalized representative. The argument uses all of $C_n$ before imposing the sum-zero condition.

Call $Z_h$ active if $A_h(s)\ne0$, and $u_h$ active if $S_h(s)\ne0$. Every nonzero list activates $c$.

Since scalar and trace-free projections are disjoint, the kernel is exactly
$$
 \boxed{
 \ker V_s
  =\ker c
    \cap\bigcap_{A_h(s)\ne0}\ker Z_h
    \cap\bigcap_{S_h(s)\ne0}\ker u_h
       \quad\text{inside }N.
 }
 \tag{4}
$$
In particular equal active sets give identical fields, without any image or rank assumption. The converse uses the rational lattice argument in §3.4. The coordinate maps are common to both lengths for fixed $T$: the shorter positive module is obtained by deleting the last source and first target and untwisting. The common normalization at three determines the same window entries.

## 3. Exact rational rank theorem

Assign the following weights to the coordinates:
$$
\begin{array}{c|c|c}
\text{Coordinate}&t\in\mathbf Q_3&t\notin\mathbf Q_3\\ \hline
c&1&1\\
Z_1,Z_2&3&3\\
Z_h,\ h\ge3&3&6\\
u_2,u_3&1&1\\
u_h,\ h\ge4&1&2.
\end{array}
\tag{5}
$$
Only include coordinates within the chosen length.

Then
$$
 \boxed{
 \mathrm{rank}_{\mathbf Z_3}\mathrm{Gal}(K_s/K_T)
 =1+\sum_{A_h(s)\ne0}\mathrm{wt}(Z_h)
        +\sum_{S_h(s)\ne0}\mathrm{wt}(u_h).
 }
 \tag{6}
$$
Two lists, including lists in the two different directions for the same $T$, give the same field if and only if they have the same active coordinates.

More generally field inclusion is exactly inclusion of the active sets. Every strict inclusion obtained this way is of infinite degree.

### 3.1. Rational upper bounds

Let $\tau(A)=HA^\sigma H^{-1}$ and
$$
 \mathfrak s=\mathfrak{sl}_2(E)^\tau,
$$
as in [INNER-SPEH-THREE-FIELDS](INNER-SPEH-THREE-FIELDS.md). This is a three-dimensional rational form of $\mathfrak{sl}_2$. The signed tangent argument gives the seed identity
$$
                 R=\eta H R^\sigma H^{-1}.
$$

Normalize the polynomial corrections to be trivial on wild inertia at two. Global determinant-one gauges preserving this condition are trivial, by the scalar centralizer of the dihedral plane.

The involution takes a normalized parity construction with parameter $t$ to one with parameter $t^\sigma$. It preserves the free local first correction. In higher degrees the special local rational cohomology targets vanish. The relative cup injection and the nonzero endpoint difference of the desired antisymmetric line imply uniqueness of each correction class with the preceding corrections fixed, exactly as in [INNER-SPEH-MAXIMAL-TOWERS](INNER-SPEH-MAXIMAL-TOWERS.md).

Thus, when $t$ is rational, all normalized corrections descend. The unique normalized cocycles consequently have
$$
                       Z_h(N)\subseteq\mathfrak s,\qquad
                       u_h(N)\subseteq\mathbf Q_3.
 \tag{7}
$$

For nonrational $t$, the first two corrections still descend, because they are the unique exceptional choices making $C_2,C_3$ full. This proves the asserted upper bounds through degree two.

The extra rational scalar at degree three deserves separate attention. The palindrome
$$
                            (1,0,0,1)
$$
belongs to every $L_4(t)$. Its endpoint difference is zero, and its $S_3$-reading is $2$. Consequently the unknown third parity correction cancels from its degree-three equation. All lower inputs descend. Applying $\tau$ and using uniqueness of the normalized scalar primitive shows
$$
                             u_3(N)\subseteq\mathbf Q_3.
$$
Equivalently, compare its equations for the two conjugate towers. They agree through the top entry because the only new correction term is multiplied by the endpoint difference. Their difference is a normalized scalar cocycle zero at three and hence zero.

For $Z_h$ with $h\ge3$ and $u_h$ with $h\ge4$, the ambient $E$-spaces themselves give the remaining upper bounds in (5).

### 3.2. Polynomial realization of the lower bound

Let
$$
 R'=E[X,Y],\quad D=X-Y,\quad P=XY,\quad S=X+Y,
$$
and put
$$
             Q_t=t(X^2+XY+Y^2)-XY=tS^2-(t+1)P.
$$
Under the convention that $X^{h-j}Y^j$ reads the $j$-th entry of a window, the full annihilator ideal of the list spaces is
$$
                             (D Q_t).
 \tag{8}
$$
Indeed the generating cubic is precisely (1), and its shifts give all defining equations. In degree $h$ use the quotient by this ideal. The conjugation operations descend before any coordinates are chosen: multiplication by powers of $X$ or $Y$ is evaluation on shorter contiguous windows and thus preserves the annihilator ideal.

The two higher-coordinate polynomials are
$$
             a_h=X^h-Y^h,\qquad
             b_h=(X-Y)(X^{h-1}-Y^{h-1}).
 \tag{9}
$$
They represent $A_h,S_h$ respectively. In degree one only $a_1$ occurs.

Take the simultaneous homomorphism on $N$ with all these coordinates, and let $\mathcal V$ be the **$\mathbf Q_3$-linear span** of its image, realized via (9) in the matrix polynomial quotient through degree $d$.

Kummer independence gives $v\in\mathcal V$ with constant coefficient $I$.

As in the length-three proof, conjugation by special inertia and its conjugates gives the operators
$$
                 \mathscr D_A M=A(X)M-MA(Y).
 \tag{10}
$$
They preserve the actual rational span by polynomial interpolation on integral powers of the inertia element. The cyclotomic derivative is zero throughout. Moreover,
$$
                  [\mathscr D_A,\mathscr D_B]
                           =\mathscr D_{[A,B]}.
$$

Take a special logarithm $A$ with $A^2=xI$, and a conjugate $B$ having a different constant kernel line. Then
$$
                  [A,[A,[A,B]]]=4x[A,B].
 \tag{11}
$$
One chooses $A$ from special inertia and $B$ from a conjugate moving its kernel line, possible by absolute irreducibility of the seed. The constant terms of $A,B$ generate $\mathfrak s$ rationally. Identity (11) gives a nonzero rational degree-one leading coefficient. Bracketing with constant lifts and using simplicity of $\mathfrak s$ supplies all degree-one rational leading coefficients. Inductively,
$$
                     [x\mathfrak s,x^{h-1}\mathfrak s]
                         =x^h\mathfrak s
$$
on the associated graded.

It follows that for each $h$ and every $M\in\mathfrak s$ we have an operator with leading logarithm $x^hM$. Higher coefficients can lie in $E$ and need not descend when $t$ is nonrational. This causes no difficulty because we work in the degree filtration.

Acting on $v$ gives the leading terms
$$
 \begin{aligned}
 \mathscr D_{x^hM+\cdots}v
      &\equiv a_h M,\\
 \mathscr D_{xM+\cdots}\mathscr D_{x^{h-1}M+\cdots}v
      &\equiv b_h M^2.
 \end{aligned}
 \tag{12}
$$
The congruences are modulo terms of degree greater than $h$. Choose $M^2\ne0$ in the second line. Thus every trace-free coordinate contributes at least three rational dimensions and every scalar coordinate at least one.

For rational $t$, this already matches every upper bound.

### 3.3. Nonrational $t$ produces a second rational direction

Here is the extra step needed for the nonrational case. An $E$-linear generation statement would not suffice.

The rational form $\mathfrak s$ has an orthogonal basis of invertible trace-free matrices $H,ir,is$, pairwise anticommuting. If a leading trace-free term is $p(X,Y)B$, then applying a degree-one operator with $A$ anticommuting with $B$ gives
$$
                p(X,Y)(X+Y)AB.
 \tag{13}
$$
Varying the orthogonal pair spans the rational trace-free form again.

Starting with $a_1$ and $a_3$ from (12), repeated applications of (13) produce, in every degree $h\ge3$, the two rational subspaces
$$
 \begin{aligned}
             DS^{h-1}\mathfrak s,\qquad
             (X^3-Y^3)S^{h-3}\mathfrak s.
 \end{aligned}
 \tag{14}
$$
In the quotient (8),
$$
 \begin{aligned}
 (X^3-Y^3)S^{h-3}
  &=D(S^2-P)S^{h-3}\\
  &=\frac1{t+1}DS^{h-1}.
 \end{aligned}
 \tag{15}
$$
For nonrational $t$, $t+1\ne0$, the ratio $1/(t+1)$ is nonrational, and the first polynomial is nonzero. The latter follows, for example, because $Q_t$ cannot divide a power of $S$ unless $t=-1$.

For $\gamma\notin\mathbf Q_3$, one has $\mathfrak s\cap\gamma\mathfrak s=0$: apply the semilinear involution to a vector in the intersection and subtract. The two spaces in (14) therefore span the entire six-dimensional rational space of the trace-free coordinate. This proves the doubling for $Z_h$, $h\ge3$.

Apply one more degree-one operator with the same matrix as the trace-free output. It replaces the polynomial factor by $D$ times that factor and makes the matrix scalar. In every degree $h\ge4$ this supplies two scalar directions with the same nonrational ratio. They are nonzero, since $Q_t$ shares neither the factor $D$ nor the factor $S$ for nonrational $t$. Thus the scalar coordinate has rational dimension two.

This is exactly the remaining doubling in (5).

### 3.4. Why this proves equality of kernels as well as ranks

In each filtration degree we have produced the full predicted rational subspace, with no lower-degree terms. The independent graded dimensions sum to the ambient upper bound. Hence the actual simultaneous rational span is the direct sum of the predicted coordinate spaces.

The compact additive image is therefore a full $\mathbf Z_3$-lattice in that rational direct sum. In particular it contains a nonzero multiple of each pure coordinate direction. Removing any coordinate genuinely enlarges the kernel, even when other coordinates have coefficients in the same copy of $E$.

Equation (4) consequently gives the asserted equivalence between fields and active sets, in both directions. The same reasoning applies to the two list lengths simultaneously, by using the common coordinates through the longer length before imposing either splitting criterion.

This argument does not assume that restriction from global cohomology to $N$ is injective. It establishes precisely the independence of the restricted coordinates that is needed here.

## 4. Generic ranks

For $d\ge1$, let $R_d$ be the rank when every available coordinate is active. Summing (5) gives
$$
 R_d=
 \begin{cases}
 4d,&t\in\mathbf Q_3,\\
 4d+3\max(d-2,0)+\max(d-3,0),&t\notin\mathbf Q_3.
 \end{cases}
 \tag{16}
$$
In particular the nonrational generic rank is $8d-9$ for $d\ge3$.

For $d=0$ every nonzero list is constant and the rank is one.

## 5. Exactly which active sets occur

Assume $d\ge2$. There is a short way to classify all the exceptional lists without choosing roots in the coefficient field.

Put
$$
                    r_i=s_i-s_{i+1},\qquad 0\le i<d.
$$
Modulo constants the list space is two-dimensional. Its difference sequences satisfy
$$
              t r_i+(t-1)r_{i+1}+t r_{i+2}=0.
 \tag{17}
$$
The unrestricted projective plane, away from the constant point, projects to the projective line of nonzero difference sequences.

The sum-zero plane is a linear complement to constants, since $d+1\ne0$ in $E$. Thus its projectivization maps isomorphically to that same difference line. Every nonconstant active pattern occurs in both families.

In these coordinates,
$$
 \begin{aligned}
 A_h(s)_j&=r_j+\cdots+r_{j+h-1},\\
 S_h(s)_j&=r_j-r_{j+h-1}.
 \end{aligned}
 \tag{18}
$$
The two filters have homogeneous polynomials
$$
 f_h=\frac{X^h-Y^h}{X-Y},\qquad
 g_h=X^{h-1}-Y^{h-1}.
 \tag{19}
$$
Their common recurrence is $Q_t$.

### Interior readings

Suppose $h<d$. There are at least two consecutive readings of each filter. Their vanishing is equivalent to annihilation of the difference sequence by that filter.

For $t\ne0$ this is the ordinary companion-matrix calculation. The output sequence satisfies the same reversible order-two recurrence, so two consecutive zeros imply all its terms vanish. A filter coprime to $Q_t$ acts invertibly; a simple common factor in the repeated-root case kills precisely the corresponding eigenline.

The boundary $t=0$ can be checked directly below.

There are three possibilities.

**Distinct nonperiodic roots.** Neither $f_h$ nor $g_h$ has a common root with $Q_t$. Every interior coordinate is active for every nonconstant list.

**Double root $+1$, or $t=1/3$.** The filter $f_h$ takes the value $h$ at one. The filter $g_h$ has a simple zero there. All trace-free interior readings survive, and an interior scalar reading vanishes precisely when the difference sequence is constant, equivalently when $s_i=A+Bi$. On that line every scalar reading vanishes.

**Double root $-1$, or $t=-1$.** At $-1$, the filter $f_h$ has a simple zero exactly for even $h$, while $g_h$ has a simple zero exactly for odd $h$. Each affected interior reading vanishes precisely on the alternating difference eigenline. Equivalently the list is
$$
                         s_i=A+B(-1)^i.
$$
On that line every even $Z_h$ and every odd $u_h$ disappears.

These are the only possible interior losses.

### The final two readings

For $h=d$ there is just one reading of each type. They are
$$
 \begin{aligned}
 A_d(s)&=s_0-s_d,\\
 S_d(s)&=s_0-s_1-s_{d-1}+s_d.
 \end{aligned}
 \tag{20}
$$
Both are nonzero functionals modulo constants and their zero lines are different.

For the first assertion one can use the endpoint test of the maximal-tower note. For the second, in the difference description $g_d$ does not vanish identically on the entire two-dimensional solution space. Even when it shares a repeated-root eigenvalue, its zero is simple, so it does not annihilate the generalized solution.

Alternatively use reversal. The first functional is antisymmetric and the second symmetric. Their independence follows immediately once both are nonzero.

Define the two exceptional difference directions
$$
      P_A:\ A_d=0,\qquad P_S:\ S_d=0.
 \tag{21}
$$
They are exactly the palindromic line modulo constants and the antipalindromic line modulo constants, respectively. On the sum-zero section their representatives are genuinely palindromic and antipalindromic.

The interior exceptions above coincide with one of these two directions. For the double root $+1$, the linear list belongs to $P_S$. For the double root $-1$, the alternating list belongs to $P_A$ when $d$ is even and to $P_S$ when $d$ is odd.

Thus there are never additional exceptional difference points.

### The constant-interior boundary $t=0$

Here write the list as
$$
                       (a,b,\ldots,b,e).
$$
Its difference sequence has only the possible nonzero entries
$$
                         r_0=a-b,\qquad r_{d-1}=b-e.
$$
Every interior $A_h$ detects at least one of these two entries if the list is nonconstant. The same is true of every interior $S_h$. For $h<d$, the first and last windows give the two endpoint deviations separately.

The final readings are
$$
                      A_d=a-e,\qquad S_d=a+e-2b.
$$
Their kernels are different. There is no extra loss at this boundary, including $d=2$.

This direct calculation also establishes the nonzero symmetric functional used in (3) for this case.

## 6. Complete table of exceptional ranks

Write $\mathcal A_d$ for the full coordinate set
$$
                \{c,Z_1,\ldots,Z_d,u_2,\ldots,u_d\}.
$$
Every generic nonconstant list has this set. The following table gives exactly the omitted coordinates at the two exceptional points.

| Parameter | At $P_A$ | At $P_S$ |
|---|---|---|
| Distinct nonperiodic roots, or $t=0$ | $Z_d$ | $u_d$ |
| $t=1/3$ | $Z_d$ | All $u_h$, $2\le h\le d$ |
| $t=-1$, $d$ even | All even $Z_h$ and odd $u_h$ | $u_d$ |
| $t=-1$, $d$ odd | $Z_d$ | All even $Z_h$ and odd $u_h$ |

All odd $u_h$ in the table begin at $h=3$.

For the first row the ranks are
$$
 \boxed{
       R_d-\mathrm{wt}(Z_d),\quad
       R_d-\mathrm{wt}(u_d),\quad R_d .
 }
 \tag{22}
$$
For the repeated roots the ranks simplify to the following.

| Parameter | $P_A$ rank | $P_S$ rank | Generic rank |
|---|---:|---:|---:|
| $t=1/3$ | $4d-3$ | $3d+1$ | $4d$ |
| $t=-1,\ d$ even | $2d+1$ | $4d-1$ | $4d$ |
| $t=-1,\ d$ odd | $4d-3$ | $2d+2$ | $4d$ |

The constant point, when permitted, has rank one.

Distinct fields need not have distinct ranks. For example, at $t=1/3$, $d=4$, both exceptional fields have rank thirteen. They are still distinct and incomparable because their omitted coordinates are different. At $t=-1$, $d=3$, the ranks are instead nine and eight.

These examples are useful checks against arguments that attempt to infer equality just from dimensions.

## 7. Exact field counts and fibres

For every $d\ge2$, the projective sum-zero family has precisely the following fibres.

* The single point $P_A$.
* The single point $P_S$.
* Their complement in $\mathbf P^1(E)$, all giving one generic field.

The two exceptional fields are incomparable, and their compositum is the generic field. Their omitted sets are disjoint in every row of the table.

For the unrestricted family, the constant point has its own field. The preimages of $P_A,P_S$ are two projective lines meeting at that point. Each punctured line gives one exceptional field. Their complement gives the generic field.

Consequently:

| List length $n$ | Sum-zero family | Unrestricted family |
|---|---:|---:|
| $1$ | No nonzero class | 1 field |
| $2$ | 1 field | 2 fields |
| $n\ge3$ | 3 fields | 4 fields |

The generic fibre is the complement of two points in the projective line or two intersecting lines in the projective plane. This description is uniform in every admissible parameter.

### Counting both directions for the same fixed blocks

The two list lengths are $m$ and $m-1$. When $m\ge3$, every nonzero sum-zero list of length $m$ activates at least one coordinate at degree $m-1$, by independence of the final two functionals. No shorter list can activate either of those coordinates.

The two families therefore have disjoint sets of fields. In particular, counting both directions for the same $T$, the exact totals are
$$
 \boxed{
 \begin{array}{c|c}
 m&\text{Number of distinct nonsplit kernel fields}\\ \hline
 2&2\\
 3&5\\
 m\ge4&7.
 \end{array}}
$$
The two-direction count uses $m\ge2$. These totals exclude the split representation $T$ itself.

Here the common-coordinate assertion is important. One uses the identification of the positive odd-to-even module with the shorter even-to-odd module by deleting the last source and first target and untwisting. All coordinates are then evaluated on the same $N=\ker T$. The rational image argument applies to their union.

### A shorter proof for counts alone

Suppose only that a *given* tower has maximal dimensions through the lengths being counted, with the window, reversal, palindrome and list-coordinate properties, wild dihedral normalization, Kummer independence and the special logarithm model. For the counts, as distinct from the ranks, we can dispense with the periodic exclusions and even with signed rational descent.

For lengths at least four the annihilator of the fourth window is generated in that degree by an antisymmetric cubic: the space contains all palindromes and has codimension one. Write the cubic $DQ$ for $Q$ a nonzero symmetric quadratic. Its translates give the full annihilator in every subsequent degree by dimension. For length three no cubic is needed. Work as before on the full list space before restricting to sum zero.

If $Q$ is not proportional to $S^2$, use the two functionals
$$
                 DS^{h-1},\qquad D^2S^{h-2}
$$
in place of (9), using only the first for $h=1$. They are nonzero modulo $DQ$ and have opposite reversal parity. Indeed $Q$ is coprime to $S$, since a symmetric quadratic divisible by $S$ is proportional to $S^2$. Even $Q$ proportional to $D^2$ does not divide $DS^{h-2}$. This choice handles a distinct periodic root without asking whether its period has yet been reached.

On the two-dimensional space of differences the corresponding filters are $S^{h-1}$ and $DS^{h-2}$. Multiplication by $S$ is an isomorphism between successive positive degree pieces of $E[X,Y]/(Q)$, by coprimality and dimension two. For an interior reading, the window translates multiply the filter by all monomials of degree $d-h\ge1$. Thus the first filter detects all nonzero differences. So does the second unless $Q$ is proportional to $D^2$, in which case precisely linear lists lose the scalar readings. This line already kills the terminal scalar functional. For $Q$ proportional to $S^2$ use the repeated-root calculation of §5 instead. Hence in every case there are just the two terminal exceptional points on the difference line.

To separate the fields it suffices to produce nonzero **pure terminal** vectors on the actual rational span. Project the constant terms of special inertia logarithms onto their three dihedral axes, using rational character averages of conjugates. A nonzero nilpotent has at least two nonzero projections because each individual axis has nonzero scalar square. Their bracket gives the third axis up to a nonzero coefficient. Identity (11) first produces a nonzero degree-one leading term. Projecting and bracketing with constant lifts then supplies degree-one leading terms on all three axes. The coefficients need not be rational: each operation uses rational linear combinations of operators, not arbitrary scalar multiplication by $E$.

Starting with the Kummer direction, apply a degree-one operator to get a leading factor $D$. Each further application on a distinct anticommuting axis multiplies the leading polynomial by $S$ and preserves trace-free type. A last application on the same axis instead multiplies by $D$ and gives a scalar. This produces both displayed terminal functionals separately; in top degree there are no higher errors. For $Q$ proportional to $S^2$ the same conclusion follows from the single degree-$d$ and double degree-$(d-1,1)$ operations in (12), obtained by brackets on the axes. Clearing rational denominators gives actual image elements. For degree one only the first operation is needed.

These elements separate the exceptional fields from each other and from the generic field, as well as every longer nonconstant field from any shorter field. Project to the shorter truncation to make its own comparison. A positive-degree direction separates nonconstant from constant lists. This proves the counts **given maximal dimensions**, without proving which towers exist or assigning exact rational ranks.

## 8. Integral intersections and what remains separate

The field count and compositum assertions are exact, including integrally. For distinct nonperiodic roots and $t=0$, the two exceptional sets omit one trace-free and one scalar coordinate, respectively. The order-eight wild-dihedral averaging argument of [INNER-SPEH-SAME-FIELD](INNER-SPEH-SAME-FIELD.md), applies unchanged. Their intersection is exactly the field obtained by dropping both terminal coordinates.

The same integral argument works for $t=1/3$. One exceptional set omits only a trace-free coordinate, and the other omits only scalars.

For $t=-1$, the alternating exceptional field can omit a mixture of scalar and trace-free coordinates. The other exceptional field omits a single coordinate. In larger degrees the dihedral average alone does not necessarily separate the two kernels inside their sum. Rational independence still proves the predicted intersection up to a finite extension, but the exact integral intersection in this repeated-root case is a separate question. It is unnecessary for the rank formula, field counts or equality criterion.

## 9. Consequences and limitations

Each of the listed fields over $K_T$ is an everywhere completely split abelian $3$-adic extension, by the local splitting argument. The corresponding nonproportional projective classes give absolutely indecomposable, globally distinct middle terms, with these distinctions persisting after finite restriction, as in [INNER-SPEH-SAME-FIELD](INNER-SPEH-SAME-FIELD.md). The lattice argument also preserves rank and strict kernel-field distinctions under finite base change.

The substantive new steps are the rational doubling argument (14)–(15) and the difference-filter classification (17)–(21). They give an exact answer for nonrational $t$ and show that the repeated roots change the ranks but never enlarge the exceptional arrangement.

## Exact checks of the exceptional arrangements

This stand-alone JavaScript test treats each difference sequence as linear forms in two variables. It checks that every coordinate lost on a nonconstant list is lost along one of the two terminal directions, then verifies the exceptional rank formulas for 273 rational examples, including both repeated roots and the constant-interior case (null). It checks the list algebra, not the Galois image or the irrational-parameter doubling argument.

~~~js
// Exact coordinate test in JavaScript. No field or Galois inputs.
function check(d,lambda) {
  const sub = ([a,b],[c,e]) => [a-c,b-e]
  const det = ([a,b],[c,e]) => a*e-b*c
  const assert = ok => { if(!ok) throw Error([d,lambda].join(':')) }
  let r = [[1n,0n],[0n,1n]]
  if (lambda === null) r.splice(1,0,...Array(d-2).fill([0n,0n]))
  else while (r.length < d)
    r.push(sub(r.at(-1).map(x => x*lambda),r.at(-2)))
  const s = [[0n,0n]]
  for (const p of r) s.push(sub(s.at(-1),p))
  const Z=[], U=[]
  for (let h=1;h<=d;h++) {
    Z.push(s.slice(0,d-h+1).map((p,j)=>sub(p,s[j+h])))
    if (h>=2) U.push(r.slice(0,d-h+1).map((p,j)=>sub(p,r[j+h-1])))
  }
  const a=Z.at(-1)[0], b=U.at(-1)[0]
  assert(det(a,b))
  for (const rows of [...Z,...U]) {
    const x = rows.find(([u,v])=>u||v)
    assert(x)
    if (rows.every(y=>!det(x,y))) assert(!det(x,a)||!det(x,b))
  }
  function rank(x) {
    const count = f=>f.filter(row=>row.some(y=>det(x,y))).length
    return 1+3*count(Z)+count(U)
  }
  let expected = [4*d-3,4*d-1]
  if (lambda===2n) expected=[4*d-3,3*d+1]
  if (lambda===-2n) expected=d%2?[4*d-3,2*d+2]:[2*d+1,4*d-1]
  assert(rank(a)===expected[0] && rank(b)===expected[1])
}
for (let d=2;d<=40;d++)
  for (const l of [null,-2n,2n,3n,-3n,4n,-4n]) check(d,l)
~~~
