# Cubing the Satake ratio: nonautomorphy and a zero discrepancy for one form

**Research draft for independent review.** The extra adjoint in the [two-form test](CUBIC-RATIO-ZERO-DISCREPANCY.md) is unnecessary for the zero discrepancy. Nor do real discrete-series places have to be excluded. There are two changes:

1. Pair a hypothetical rank-two lift with the original adjoint, then pair the result with the normalized fourth. A pole would force a partition $6=5+1$ which the tensor transfer forbids.
2. For the converse theorem, **add the trivial character before twisting**. This repairs the virtual parameter at infinity. In rank three the $n-2$ converse theorem still needs only twists by characters. Prescribed ramification prevents the added character from introducing a pole.

The [referee's real-place calculation](https://github.com/jawest/langlands-atg/blob/45d634236b49bfcd07fc03c5eace0877829bd6a9/research/reductive-reciprocity/CUBIC-RATIO-REFEREE.md#3-removing-the-archimedean-restriction-it-cannot-be-done-by-this-method) concerns a direct degree-two completion. We change the degree, not the gamma factors of a purported two-dimensional parameter.

## Statement

Let $\pi$ be a unitary cuspidal representation of $\mathrm{GL}_2$ over a number field $L$. Assume that the two normalized lifts
$$
A=\mathrm{Ad}\,\pi,\qquad B=\mathrm{Sym}^4\pi\otimes\omega_\pi^{-2}
$$
are cuspidal with the indicated local parameters at good finite places and at infinity. In particular $A,B$ are unitary self-dual of degrees 3 and 5 and have trivial central characters. No assertion about ramified finite compatibility is needed. Write $d_v$ for the good Satake ratio, up to inversion.

**I.** Neither of the following multisets is the good Satake system of an automorphic representation, even allowing noncuspidal representations and ignoring finitely many places:
$$
D_v=\{d_v^3,d_v^{-3}\},\qquad R_v=\{1,d_v^3,d_v^{-3}\}.
$$

**II.** Let $S$ be a **nonempty** finite set of finite places containing the bad ones. For every unitary Hecke character $\eta$ sufficiently highly ramified at each place of $S$, some unitary Hecke character $\chi$ unramified throughout $S$ gives $\nu=\eta\chi$ and a point $0<\Re z<1$ at which
$$
\boxed{\quad
 \mathrm{ord}_z\Lambda(s,\nu)+
 \mathrm{ord}_z\Lambda(s,A\times(B\otimes\nu))
 <
 \mathrm{ord}_z\Lambda(s,A\otimes\nu)
 +2\,\mathrm{ord}_z\Lambda(s,B\otimes\nu).
\quad}
$$
Here $\Lambda$ denotes completed functions, and orders count zeros positively. Thus even **after** allowing zeros of the extra Hecke factor on the left, the right-hand multiplicity is not always accounted for. This says neither which twist works nor that a denominator zero is entirely absent on the left.

The result does not need $K/F$, a conjugate form, a common fourth, a Ramanujan hypothesis, or the general reciprocity conjecture. In particular **this discrepancy alone cannot distinguish coincidence**. The pole against a distinct adjoint in the earlier note is more specific.

## 1. Why no lift exists

Use $[m]=\{d^j:-m\le j\le m\}$ with multiplicities at one good place, so that $A=[1]$ and $B=[2]$. Suppressing place subscripts, multiplication gives
$$
 A\otimes B=A\oplus B^{\oplus 2}\oplus D. \tag{1}
$$
This is an identity of multisets, not merely traces. For standard, pair and partial functions below use [Rankin–Selberg theory](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/90ABA4CD3FEBF0C06BA208EC7036AF3D/S0008414X00001607a.pdf/nonvanishing-of-l-functions-the-ramanujan-conjecture-and-families-of-hecke-characters.pdf#page=13) and [nonvanishing at one](https://www.math.purdue.edu/~fshahidi/articles/Shahidi%20%5B1980%2C%203pp%5D---On%20nonvanishing%20of%20L-functions.pdf). Finite omissions for unitary cuspidal pairs preserve the order at one by the strict local half-bounds. We use the [cuspidal support theorem, Lecture 9 §8](https://people.math.osu.edu/cogdell.1/fields-www.pdf#page=79) at almost all places.

**Real shifts.** For either proposed system all constituents in the cuspidal support would be unitary. Indeed, write each as a unitary cusp times a real norm power. A nonzero power of absolute size $a$ forces, by its determinant, a root of modulus at least $q_v^a$ or at most $q_v^{-a}$ at every good place. Reciprocity of the multiset then gives $\max(|d_v|,|d_v|^{-1})\ge q_v^{a/3}$. Thus $|\mathrm{tr}\,A_v|\ge q_v^{a/3}-1-q_v^{-a/3}$ at **every** sufficiently large good place. This contradicts convergence of $\sum_v|\mathrm{tr}\,A_v|^2q_v^{-s}$ for all real $s>1$, by the diagonal Rankin logarithm (e.g. take $s=1+a/3$). Here $q_v$ denotes the residue cardinality.

**Rank two.** Suppose $D$ is realized by a unitary isobaric $\tau$. It is self-dual by almost-everywhere uniqueness. Form $P=\tau\boxtimes A$ on $\mathrm{GL}_6$. If $\tau$ is cuspidal, [Kim–Shahidi, Theorem A](https://arxiv.org/pdf/math/0409607#page=2) gives a unitary isobaric transfer **all of whose cuspidal summands have degree greater than one**. If $\tau$ is a sum of two characters, take the corresponding sum of two twists of $A$, with the same conclusion. Multiply (1) by $D$ to get
$$
 L^S(s,P\times B)=
 L^S(s,\tau\times A)\,L^S(s,\tau\times B)^2\,
 L^S(s,\tau\times\tau).
$$
The first two products are regular and nonzero at one by the different ranks of the constituents. The last has a pole since $\tau$ is self-dual. Therefore $P$ contains $B$ as a cuspidal summand. Its remaining degree is one, a contradiction.

**Rank three.** If $R$ were automorphic, its good standard function would be
$$
 L^S(s,R)=\zeta_L^S(s)
 \frac{L^S(s,A\times B)}{L^S(s,A)L^S(s,B)^2}.
$$
This has a simple pole at one. By unitarity of its cuspidal support the trivial character must occur. Removing it realizes $D$ in degree two, already impossible.

## 2. Why the completion works at every infinite place

Write the new local equality in degree sixteen:
$$
 1\oplus(A\otimes B)=A\oplus B^{\oplus2}\oplus R . \tag{2}
$$
For a sum of two characters at infinity take $d$ to be their ratio and apply (1) to characters. This covers all complex places and the reducible real Weil parameters.

For an irreducible real Weil parameter, an irrelevant common twist aside, write it as the induction of $(z/|z|)^m$, $m\ge1$. Write $J_r$ for the induction of $(z/|z|)^{2rm}$ and $\epsilon$ for the sign character. Then
$$
 A=\epsilon\oplus J_1,\quad B=1\oplus J_1\oplus J_2,\quad
 R=\epsilon\oplus J_3.
$$
Indeed $\epsilon J_r=J_r$, $J_1^2=1+\epsilon+J_2$ and $J_1J_2=J_1+J_3$. This proves (2) and $\det R=1$. The old virtual remainder $J_3+\epsilon-1$ has become a genuine parameter. This is a local identity for **all** character twists, not just an identity of infinitesimal characters.

## 3. Why cancellation must fail

Choose the admissible restricted product $T$ on $\mathrm{GL}_3$ with the parameters $R$ just specified, spherical at good finite places, and with parameter $1^{\oplus3}$ at $S$. Its central character is trivial. At a reducibility point use the Langlands quotient with the standard-module factors, not an assertion that the spherical constituent is generic. We only need almost-everywhere Satake agreement in the converse theorem. The initial Euler products converge absolutely far right (for instance [Blomer–Brumley, Theorem 1](https://arxiv.org/pdf/1003.0559#page=2) gives $|d_v^{\pm3}|\le q_v^{21/32}$).

For $\nu$ as in II, form
$$
 Z_\nu(s)=\frac{\Lambda(s,\nu)\Lambda(s,A\times(B\otimes\nu))}
 {\Lambda(s,A\otimes\nu)\Lambda(s,B\otimes\nu)^2}.
$$
Identity (2) supplies all local $L$- and epsilon-factor comparisons outside $S$ by multiplicativity and local Langlands for pairs, even where $\nu$ is ramified. At $S$ the two sides of (2) using the chosen $T$ have dimension sixteen and the same determinant, though they need not be isomorphic. Under sufficiently high common twist the $L$-factors and dual factors become 1, and the epsilon factors agree by [Deligne stability, Cogdell–Shahidi–Tsai §3.3](https://people.math.osu.edu/cogdell.1/CST-www.pdf). The threshold survives unramified twists. Consequently $Z_\nu$ continues the standard completion for $T\otimes\nu$ and has precisely its functional equation with dual $Z_{\nu^{-1}}$.

Fix $\eta$. If the asserted strict inequality never held, every $Z_{\eta\chi}$ would be entire: $\nu$ is ramified at a place of $S$, so its Hecke completion is entire; the pair has unequal ranks; the completed denominator has no zeros outside the open critical strip by nonvanishing and reflection. The dual is then entire by the functional equation. The same finite-order argument as in [the two-root test, §2](CUBIC-RATIO-ZERO-DISCREPANCY.md) applies: an entire quotient of finite-order entire functions has finite order, the completed products are bounded on a far right line by Stirling and absolute convergence, reflection controls the left line, and Phragmén–Lindelöf fills the strip. Nonunitary character twists follow by translation of $s$.

Now apply [Cogdell, Fields lectures, Theorem 10.2(ii) and §6](https://people.math.osu.edu/cogdell.1/fields-www.pdf#page=82) to $T\otimes\eta$ with central character $\eta^3$. This is the **$n-2$** theorem, not Theorem 10.1: here $3-2=1$, so the characters unramified on $S$ suffice. The conclusion gives a weak automorphic realization of $R$ after untwisting, contrary to I. This proves II.

## Replay and scope

The following exact check is for the local identities only. The analytic inputs, especially the weak converse theorem with standard modules, require independent review.

~~~python
from collections import Counter as C
from itertools import product
a=[-1,0,1]; b=list(range(-2,3)); d=[-3,3]; r=d+[0]
def mul(*f): return [sum(p) for p in product(*f)]
assert C(mul(a,b)+[0])==C(a+b+b+r)
assert C(mul(d,a,b))==C(mul(d,a)+mul(d,b)*2+mul(d,d))
def J(n): return [(n,0)]
# J_n = induction of weight 2nm; (0,p) denotes sign to power p
def tp(x,y):
    n,a=x; m,b=y
    if n*m==0: return J(n+m) if n+m else [(0,(a+b)%2)]
    return J(n+m)+(J(abs(n-m)) if n!=m else [(0,0),(0,1)])
p=[(0,1)]+J(1); q=[(0,0)]+J(1)+J(2)
assert C(sum([tp(x,y) for x,y in product(p,q)],[])+[(0,0)])==C(p+q+q+J(3)+[(0,1)])
~~~

This is a statement about zeros of classical automorphic $L$-functions. It is not an exclusion of fourth-power coincidence, a new case of reductive reciprocity, or a Lean proof.
