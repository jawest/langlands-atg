# Two walls and five factors for real GL₄

**Research draft for independent review.** This gives a proposed proof of the regular separated case of [Dipendra Prasad, *Reducible principal series representations, and Langlands parameters for real groups*, §6, Conjecture 3(1)](https://arxiv.org/pdf/1705.01445#page=10). I have not established whether it has been proved elsewhere. In particular Prasad already mentions possible overlap with Speh's thesis. The formula is his. The argument arose in checking the [quaternionic step](INNER-SPEH-REAL-WALL.md) in the split-companion problem. That step needs only the middle wall, not the full decomposition here.

**Idea.** On one wall the induction becomes indistinguishable from a two-factor Speh calculation. On a different face it breaks into four distinct products of unitary representations. These counts overlap in just one factor. Why can't there be more factors invisible on both faces? Move just the largest coordinate very far out. Every compact type in the induction then carries a high rotation weight. A Langlands quotient leaving that coordinate on a one-dimensional block would still contain a fixed small compact type.

## Statement

Write $D(u,v)$ for the essentially discrete series of $\mathrm{GL}_2(\mathbb R)$ with infinitesimal coordinates $u,v$, where $u-v$ is a positive integer. Its two-dimensional Weil parameter restricts on $\mathbb C^\times$ to $z^u\bar z^v$ and the character with the exponents interchanged. Use normalized induction $\times$, $\nu=|\cdot|$ and $\omega=\mathrm{sgn}$. Take four distinct coordinates $a>b>c>d$ in the same coset of $\mathbb Z$ in $\mathbb C$; inequalities compare real parts. Set
$$
 A=D(a,b)\times D(c,d),\quad
 B=D(a,c)\times D(b,d),\quad
 C=D(a,d)\times D(b,c).
$$
Use $J$ for the Langlands quotient of a list reordered into standard position. In the finite-length Harish-Chandra category the proposed identity is
$$
 [A]=[J(A)]+[J(B)]+[C]+
 \sum_{\substack{e,f\in\{0,1\}\\ e+f\equiv b-c+1\pmod 2}}
 \left[J\left(D(a,d),\nu^b\omega^e,\nu^c\omega^f\right)\right].
$$
Here $C$ is irreducible, all five terms are distinct, and all multiplicities are one. In addition $[B]=[J(B)]+[C]$. Brackets denote classes, not direct sum splittings.

## 1. Translation rules and the upper bound

Use [Adams–van Leeuwen–Trapa–Vogan, (16.8), Corollary 16.9 and (16.10)](https://math.mit.edu/~dav/hermitianFormsSMFref.pdf#page=105). Translation to a wall is exact. It takes a simple to a simple or zero, with distinct surviving simples remaining distinct. It takes standards to weak standards. In this calculation shift the ordered coordinates of the pairs as indicated; a collapsed real pair $D(t,t)$ means $\nu^t\times\nu^t\omega$, not zero. See also [Badulescu–Renard, p. 26](https://arxiv.org/pdf/0905.4143#page=26). One-dimensional entries translated by an integer shift may change sign parity, but they remain one-dimensional when the character is regular.

Within a regular chamber the correspondence on simples is bijective and preserves the multiplicities in the correspondingly translated standards. A common complex twist has no effect. We may therefore calculate at $(3,2,1,0)$, or vary the gaps while keeping them positive integers. For the latter assertion one may go by way of a simultaneous regular lift with larger gaps, using (16.10) for each translation. Pairing patterns upstairs and downstairs agree since no coordinates coalesce.

**Neither extreme coordinate can be a singleton.** If $a$ were a singleton in a factor of $A$, specialize the regular calculation to $(3+2N,2,1,0)$ for arbitrarily large $N$. The corresponding quotient is still labelled by a singleton at the largest coordinate. In its own standard representation the restriction to $K=\mathrm O(4)$ has one of finitely many possibilities, independent of $N$: use the compact picture of induction. The exponent on that singleton is invisible on $\mathrm O(1)$, its sign has two choices, and the remaining three coordinates are fixed. Reordering is immaterial on $K$. By [AVTV, Proposition 6.6(2)](https://math.mit.edu/~dav/hermitianFormsSMFref.pdf#page=33), the lowest $K$-types of the standard representation occur in its Langlands quotient. Thus a type from a fixed finite set occurs for arbitrarily large $N$.

On the other hand, by compact Frobenius reciprocity any such type in $A$ must on the first rotation circle carry a weight of absolute value at least $2+2N$: the discrete series $D(3+2N,2)$ has lowest absolute rotation weight $(3+2N)-2+1$. A finite set of compact types has bounded weights. Restriction to $K$ is exact, so this is impossible. Moving $d$ to $-2N$ and using the second circle excludes the other extreme.

Consequently a factor either pairs all four coordinates, giving just the three matchings, or pairs the two extremes together and leaves the middle two as characters. The action of $-I$ on $D(u,v)$ is $(-1)^{u-v+1}$. Comparing central signs gives exactly the parity condition in the statement. This bounds the number of **distinct** factors by five, not their multiplicities.

## 2. The middle wall retains two factors

At $(3,2,1,0)$ the representation $C$ is irreducible since after subtracting the centre $3/2$ it is a product of unitary discrete series. Also $[B]=[J(B)]+[C]$: specialize the Johnson resolution in [Arancibia–Mœglin–Renard, (6.2.2)–(6.2.4)](https://arxiv.org/pdf/1507.01432#page=18) to $n=p=2$. The identity and transposition give precisely $B,C$ after restoring the centre, with the remaining irreducible the Speh representation. It is $J(B)$ by the Langlands classification. This calculation and regular translation also give the asserted irreducibility of $C$ and the formula for $B$ throughout the chamber.

Translate by $T$ to $(2,1,1,0)$, using the dual of the exterior square of the defining representation. The shift subtracts $(1,1,0,0)$. Then
$$
 [TA]=[TB]=[D(2,1)\times D(1,0)],\qquad
 [TC]=[D(2,0)\times D(1,1)] .
$$
Subtracting the common centre $1$ makes $TC$ irreducible tempered, whereas $TB$ has a nontempered Langlands quotient with exponents $1/2,-1/2$. Hence $TJ(B)$ is nonzero. Both factors of $B$ survive and their images are distinct. Since $[TA]=[TB]$, both occur once in $A$. The unitary product assertions here and below use [Badulescu–Renard, §§7, 12](https://arxiv.org/pdf/0905.4143).

## 3. The two outer walls retain four factors

Translate instead by $U$ to $(1,1,0,0)$, subtracting $(2,1,1,0)$ by (16.8). This is not a minuscule shift; it is the standard translation functor, not a rule to count all weights of a tensor factor. We have
$$
 [UB]=[UC]=[D(1,0)\times D(1,0)],\qquad
 [UA]=[D(1,1)\times D(0,0)].
$$
In particular $UJ(B)=0$. Expand the two collapsed pairs in $UA$ and regroup into the principal series $\nu\times1$ and $(\nu\omega)\times\omega$. Reordering is legitimate **in the Grothendieck group** by [Badulescu–Renard, Proposition 2.4](https://arxiv.org/pdf/0905.4143#page=9). The [real rank-one calculation in Prasad, pp. 2–3](https://arxiv.org/pdf/1705.01445#page=2) gives
$$
 [UA]=([D(1,0)]+[P_+])\,([D(1,0)]+[P_-]),
 \qquad
 P_+=|\det|^{1/2},\quad P_-=P_+\,\mathrm{sgn}(\det)
$$
where multiplication denotes induction. Indeed the quotient in either pair is its indicated character on $\mathrm{GL}_2$; the two discrete series are identical since a determinant sign twist preserves $D(1,0)$.

Subtracting the common centre $1/2$ makes every inducing factor unitary, so all four products are irreducible. They are distinct: their standard lists contain respectively two discrete pairs, one discrete pair and two positive-sign characters, one discrete pair and two negative-sign characters, or four characters. To read off these lists use property U(4) in [Badulescu–Renard, §7.2](https://arxiv.org/pdf/0905.4143#page=15): the quotient for the union occurs in the product and the product is irreducible.

Thus $UA$ has four different constituents, once each. At most five distinct factors were available before translation, and $J(B)$ dies under $U$. All four other candidates must therefore occur and survive, each with multiplicity one. The missing multiplicity, that of $J(B)$, was one by the middle-wall computation. Transport back through the regular chamber. The two sign choices remain distinct and exhaust the two permitted by the central character. This proves the identity.

## 4. Another check on the translation rules

For the two translations one can check the standard classes by tensoring on the inducing Levi. If $\lambda$ is the source and $\mu$ the destination in decreasing order, a weight $\zeta$ of the tensor factor giving the desired central infinitesimal character must have $\lambda+\zeta=w\mu$ for a permutation $w$. Hence
$
 \|\zeta\|^2=\|\lambda\|^2+\|\mu\|^2-2\langle\lambda,w\mu\rangle
                  \ \ge\ \|\lambda-\mu\|^2.
$
Every weight lies in the convex hull of the extremal weights of norm $\|\lambda-\mu\|$, and $\lambda$ is strictly decreasing. Thus $w\mu=\mu$ and the only possible weight is $\mu-\lambda$, with multiplicity one. Permute coordinates simultaneously to read this weight on each inducing pair. Its Levi constituent is generated by the extremal weight line. This is the weight check behind the standard-module translation, not a claim that the extremal line is a Levi subrepresentation.

In particular for $UA$ the two subtractions on the pairs are $(2,1)$ and $(1,0)$, respectively. After determinant twists both are the single rank-one translation taking difference one to zero. For a direct check on the resulting limit, restrict to the identity component modulo the positive centre. The two discrete strings of compact weights $\pm(2+2j)$, $j\ge0$, tensor with weights $\pm1$; the outward discrete series has strings starting at $\pm3$, leaving one copy of each odd weight in the inward translation. The other component exchanges the positive and negative limits. This gives the opposite-sign principal series at equal exponents, not a character.

## Checks and scope

* The two length counts are $2$ and $4$ with one common survivor, $C$. Equality of the middle-wall images alone would not establish the five-term formula.
* The outer walls use **real**, not quaternionic, rank-one limits. Substituting zero at a collapse would invalidate the argument.
* The inequalities for arbitrary-rank quaternionic transfer only require $[A]\ge[B]\ge[C]$. This calculation does not claim the general real subquotient criterion in Conjecture 4 of Prasad, or deal with every convention at singular endpoints in Conjecture 3(2).
