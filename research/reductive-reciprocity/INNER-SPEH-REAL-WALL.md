# A middle-wall argument at the quaternionic places

**Proposed proof for independent review.** This addresses the remaining real-place step in [the split-companion note](INNER-SPEH-GENERAL-COMPANION.md). The finite-place conclusion there does not depend on this argument. The point to check is an inequality of **standard-module classes**, stronger than the appearance of one desired irreducible and weaker than an embedding. No new claim about multiplicities in the automorphic spectrum is intended.

Write $[X]\ge[Y]$ if $[X]-[Y]$ is a nonnegative sum of irreducible classes in the finite-length Harish-Chandra category. Normalized parabolic induction preserves this order in each argument, and reordering factors does not change a class. We use [Badulescu–Renard (BR), Proposition 2.4 and §§6–9](https://arxiv.org/pdf/0905.4143). Let $S'$ denote a standard module for $\mathrm{GL}_n(\mathbb H)$ and $M(S')$ the standard module for $\mathrm{GL}_{2n}(\mathbb R)$ obtained by replacing each $\mathbb H^\times$ factor with its essentially discrete-series correspondent. Denote the standard module with quotient $\tau'$ by $S'(\tau')$.

**Claim.** For each irreducible constituent $\tau'$ of $S'$,
$$
                [M(S')]\ \ge\ [M(S'(\tau'))].
$$
This is a separate inequality for each $\tau'$, not one inequality summing over all $\tau'$. In particular $Q(\tau')$, the Langlands quotient on the right, occurs on the left.

## 1. The four-coordinate calculation

Use $D(x,y)$ for the real essentially discrete series with infinitesimal coordinates $x,y$, $x-y$ a positive integer; the corresponding quaternionic factor has dimension $x-y$. Fix $a>b>c>d$ in a single coset of the integers, comparing real parts. Write
$$
 \begin{aligned}
 A&=D(a,b)\times D(c,d),\\
 B&=D(a,c)\times D(b,d),\\
 C&=D(a,d)\times D(b,c).
 \end{aligned}
$$
We prove $[A]\ge[B]\ge[C]$. This is close to [Prasad, §6, Conjecture 3](https://arxiv.org/pdf/1705.01445#page=10). We do **not** take his conjecture as input, or need the complete list of factors of $A$.

We use the translation principle in [Adams–van Leeuwen–Trapa–Vogan (AVTV), (16.8), Corollary 16.9 and the following multiplicity comparison](https://math.mit.edu/~dav/hermitianFormsSMFref.pdf#page=105). Translation from a regular point to a face of the same chamber is exact, sends standard modules to weak standard modules and sends irreducibles to zero or to irreducibles. Distinct irreducibles that survive have distinct images. In a regular integral chamber we can therefore transport the calculation to
$$
                (a,b,c,d)=(3,2,1,0).
$$
First remove a common shift by twisting. Then all coordinates differ from the displayed point by integral shifts; equivalently translate from the given strictly decreasing integral list with last entry zero down to this one. No wall is crossed, and the pair labels translate coordinate by coordinate.

At this regular point $C$ is irreducible: after subtracting the common centre $3/2$ it is a product of unitary discrete series. Moreover
$$
                    [B]=[C]+[J]
$$
with $J$ irreducible. Indeed after the same twist this is the two-term Johnson resolution for the length-two Speh representation on the weight-three discrete series. In [Arancibia–Mœglin–Renard, (6.2.2)–(6.2.4)](https://arxiv.org/pdf/1507.01432#page=18) take $n=p=2$, so $p>n-1$. The identity permutation gives the pairs $(3,1),(2,0)$ after restoring the centre; the transposition gives $(3,0),(2,1)$. This uses only the character identity, so the submodule versus quotient convention makes no difference.

Now translate to $(2,1,1,0)$, using the dual of the exterior square of the defining representation and projection to the indicated infinitesimal character. Call this exact functor $T$. Its effect on classes is
$$
 \begin{aligned}
 [TA]=[TB]&=[D(2,1)\times D(1,0)],\\
 [TC]&=[D(2,0)\times D(1,1)].
 \end{aligned}
$$
In the second line, $D(1,1)$ means the **real limit**, the product of the two characters $\nu$ and $\mathrm{sgn}\,\nu$ with $\nu$ the absolute value, not zero. See [BR, p. 26, convention for equal coordinates](https://arxiv.org/pdf/0905.4143#page=26) for this convention. One can also read off the shifts: among the six weights subtracting one from two distinct coordinates, only subtraction from $3,2$ gives the required multiset. On $A$ both belong to the first pair, on $B$ one to each pair, and on $C$ the second pair collapses.

After twisting by $|\det|^{-1}$, $TC$ is a nonzero tempered irreducible by unitary irreducibility. But $TB$ has a nontempered quotient: the two discrete-series exponents after twisting are $1/2,-1/2$. Thus $TJ$ cannot be zero. **Both** constituents of $B$ survive. Since $TA$ and $TB$ have the same class, uniqueness of the regular irreducible lifting each surviving constituent forces both constituents of $B$ to occur in $A$. This proves the two inequalities. It would not suffice to argue that the translations are equal without checking survival.

## 2. From four coordinates to arbitrary rank

First suppose the infinitesimal character of the quaternionic induction is regular. By BR, Proposition 6.1, Definition 9.9 and the integral root description preceding it, the label of a constituent is reached from the inducing label by a sequence of elementary moves. The quaternionic labels are matchings into pairs of distinct entries of integral difference. A move exchanges two entries in different pairs, in one integral class. The two entries are adjacent in that class and their partners occur in the same decreasing order as the entries themselves.

For completeness, on the four entries involved there are just three matchings, in the order $A,B,C$ above. In $A$ the middle two can be exchanged, giving $B$. In $B$ the top two or bottom two can be exchanged, giving $C$; the middle pair has partners in reversed order. In $C$ no such move is possible. Other entries can prevent adjacency but cannot create a new kind of move. Therefore after applying $M$ each elementary step **decreases the whole standard class** by §1 and positivity of induction on the other factors. The inequalities compose. This is not an appeal to transitivity of occurrence in real standard modules.

For singular infinitesimal character use AVTV, equation (16.10) following Corollary 16.9, on the quaternionic group. Choose a regular shift as in (16.8), for instance the sum of positive roots in an ordering making the original character real dominant, ordering ties once. Lift the two quaternionic Langlands labels by the regularization in that corollary. The regular standard module for the lifted source contains the lifted irreducible target with the original multiplicity.

Use the regular inequality just proved, then apply exact translation **on the split group** back to the given infinitesimal character. Why does this recover the two desired split standard classes? The groups have the same complex root system and the shifts can be taken algebraic on both. For either lifted label, unshifting its paired entries gives the original quaternionic pairs by AVTV 16.9(6)–(8). No such pair collapses, since the original pairs have strictly positive differences. Classical transfer keeps both infinitesimal coordinates of each pair. On the split side the weak standard module obtained by translation thus has precisely the real discrete-series factors with the original coordinates. Pairs may reorder, but the class is unchanged. In particular we are **not** asserting that transfer commutes with translation on every irreducible or for a collapsing pair: on the compact quaternionic factor a collapse gives zero, whereas on the split factor it gave the nonzero limit in §1. This proves the claim.

## 3. Consequence for the global argument

At a quaternionic real place take the inducing factors $\pi'_i\nu^{x_i}$ of §3 of the companion note. Combine their quaternionic standard lists into one standard module $S'$. The constituent $\pi'_v$ occurs in $S'$ by exact induction and reordering. The argument of §4 of that note, applied separately to the discrete transfers of the cuspidal factors, gives
$$
                       [Y_v]\ge [M(S')].
$$
Indeed its pairings of successive real characters produce entire rank-two discrete factors as subquotients, **before** taking any final Langlands quotient. Inducing all the factors preserves the inequality, including when there are repeated entries. The claim therefore gives
$$
                 [Y_v]\ge[M(S'(\pi'_v))]\ge[Q_v(\pi'_v)] .
$$
This would remove the last restriction on infinity in the companion statement: the pointwise ordinary-parameter injection would preserve automorphy over every number field, including arbitrary automorphic constituents of quaternionic inner forms. It does not identify the discrete transfer with that injection.

**Referee priorities.** Verify the precise weak standard at the middle wall and the use of simultaneous regular lifts for singular quaternionic parameters. The input on elementary moves is only the necessary direction of the quaternionic order. There is no use of the converse for the real split group, no conjectural Langlands input, and no deduction that a nonsemisimple global Galois extension exists.
