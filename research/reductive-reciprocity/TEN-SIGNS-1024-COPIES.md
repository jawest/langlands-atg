# Ten signs, 1,024 copies

**Worked example for review.** A representation can have multiplicity one on an adjoint group and acquire 1,024 copies after pullback. The local groups have not grown modulo centre. What changed is the group of **rational** points acting on the left.

We give a direct argument with explicit primes. It does not assume the general norm-power formula, the signed isobaric test, or the proposed GL reciprocity package. It uses classical results listed where they enter. The claim concerns complex automorphic representations and has separate [arithmetic](https://github.com/jawest/langlands-atg/blob/cafc6aab46447903e412e142d7e1bacb6b6e539d/research/reductive-reciprocity/NORM-POWER-REFEREE.md) and [spectral](https://github.com/jawest/langlands-atg/blob/1f5e824dd3b4c944cbac44148d3009637f1e63c4/research/reductive-reciprocity/NORM-SPECTRUM-REFEREE-REPORT.md) model reviews. Their conclusions cited here concern only the example at trivial central character. For a correction to the extension argument in the spectral report §4.2 and a contrasting length-four maximum of 128 see [the fixed-centre calculation](FIXED-CENTRE-SIGN-SPECTRUM.md).

## The example

Let
$$
 (a_1,a_2,a_3,a_4,a_5)=(37,157,173,197,233),\qquad
 K=\mathbf Q(\sqrt{a_1},\ldots,\sqrt{a_5}),
$$
and put
$$
 T=R^1_{K/\mathbf Q}\mathbf G_m,\qquad
 H=(\mathrm{SL}_{16}\times T)/\{(zI,z):z^{16}=1\},
 \qquad p:H\to\mathrm{PGL}_{16}.
$$
**Claim.** In the trivial-central-character discrete spectrum of this one $H$ there are a cuspidal representation of multiplicity 1,024 and a different, residual representation of multiplicity 1,024. Both come by pullback along $p$. No discrete multiplicity in this central-character space is larger.

Three facts explain the number:

1. Ten independent binary tests distinguish rational matrices that lift from those that do not.
2. All products of the tests give distinct left eigenspaces of functions. The right translations see only a local quadratic twist.
3. Four quadratic self-twists suffice to absorb all ten tests, because any pair of indices from five meets the first four.

## 1. See exactly one failed test at a time

The five independent square classes give a degree-32 field. The primes are $1\bmod4$ and each is a square modulo each other one. For a quick check the square roots of the later primes modulo the earlier prime, in order, can be taken to be
$$
 (3,5,7,14),\quad(4,36,62),\quad(71,38),\quad(6).
$$
Use quadratic reciprocity for the reverse direction. Thus at each ramified prime only one quadratic factor is nonsplit. All other finite places, including 2, are unramified; the field is totally real. Every decomposition group is cyclic of order at most two.

On field points, a matrix $M$ representing a projective class lifts iff
$$
                     (\det M)^2=N_{K/\mathbf Q}(t).
$$
Indeed the group has the model of pairs $(M,t)$ satisfying this equation, modulo $(zI,z)$ for arbitrary scalars. Geometrically divide both entries by a sixteenth root of $\det M$; the two norms agree because $[K:\mathbf Q]=32$. Hilbert 90 for the split scalar kernel justifies the pointwise test. Locally every square is a norm: in a product of quadratic factors put the scalar in one factor and 1 in all others, and in the split case put the square in one coordinate. These lifts are integral for units at good primes. The local maps are open by smoothness and the integral unit lifts give openness for the restricted product. Thus $H(\mathbf A)/T(\mathbf A)\simeq G:=\mathrm{PGL}_{16}(\mathbf A)$.

Let $\chi_i$ be the quadratic idèle class character of $\mathbf Q(\sqrt{a_i})$. For $i<j$ define a sign $\lambda_{ij}$ of the idèles by using $\chi_{i,v}$ at the places where **both** quadratic factors are nonsplit, and 1 elsewhere. Where used, $\chi_{i,v}=\chi_{j,v}$ since the decomposition group is cyclic. The signs are unramified at every finite place and trivial at infinity. They are **not** Hecke characters: on the following positive rational primes the indicated sign is $-1$ and every other sign is $+1$.

| Pair | 12 | 13 | 14 | 15 | 23 | 24 | 25 | 34 | 35 | 45 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| Prime | 23 | 19 | 13 | 257 | 7 | 229 | 41 | 71 | 127 | 67 |

For example, at 23 exactly 37 and 157 are nonsquares. To replay the whole table, for each prime $p$ evaluate $a_l^{(p-1)/2}\bmod p$ for $1\le l\le5$. The ten rows of bits, with 1 denoting a nonsquare, are
`11000 10100 10010 10001 01100 01010 01001 00110 00101 00011`.

**Why a rational lift passes every test.** If $a^2$ is a norm from $K$, it is a norm from each biquadratic subfield by transitivity. Write $L=\mathbf Q(\sqrt{a_i})$, $b=a_j$. Taking the intermediate norm in $L(\sqrt b)/L$ yields, by Hilbert 90, a norm of the form $y=a z/\bar z$ with $z\in L^\times$. At a place $v$ split in $L$ the local Hilbert symbols give
$$
               1=(y,b)_w=(a,b)_v(z,b)_w(z,b)_{\bar w}.
$$
At nonsplit places $b$ is square over $L_w$ by local cyclicity. Multiplying and using reciprocity over $L$ gives $\prod_{v\text{ split in }L}(a,b)_v=1$. By reciprocity over $\mathbf Q$ the complementary product is also 1. This is $\lambda_{ij}(a)$, as claimed.

Put $\Gamma=\mathrm{PGL}_{16}(\mathbf Q)$ and $\Gamma'=p(H(\mathbf Q))$. The ten signs of the determinant are well defined on projective classes. The table, applied to diagonal matrices with one prime entry, shows $[\Gamma:\Gamma']\ge2^{10}$. For the reverse bound the square of the determinant maps $\Gamma/\Gamma'$ injectively into the Hasse norm obstruction group. Its dual, by [Tate's theorem as stated in Frei–Loughran–Newton, Theorem 6.1](https://arxiv.org/pdf/1508.02518#page=34), is the kernel of restriction on $H^3(A,\mathbf Z)$ to the decomposition groups, $A=C_2^5$. Those local groups are cyclic, so their third cohomology vanishes. The global group has order $2^{10}$: by dimension shifting it is $H^2(A,\mathbf Q/\mathbf Z)$, the alternating pairings on $A$ by divisibility. This proves equality. Only the **order** of the obstruction group is needed here.

## 2. Why ten bits count copies rather than merely parameters

Normalize the compact fibre $T(\mathbf Q)\backslash T(\mathbf A)$ to volume one (the norm-one torus is anisotropic). The trivial-central-character space is $L^2(\Gamma'\backslash G)$. The ten signs on $\Gamma$ and all their products exhaust the characters of the deck group $\Gamma/\Gamma'$. Write $\Lambda$ for any product of the corresponding adelic determinant signs. Multiplication by $\Lambda$ maps ordinary functions on $\Gamma\backslash G$ to functions in that left eigenspace, with inverse division. With compatible measure normalization this gives the right-module decomposition
$$
 L^2(\Gamma'\backslash G)
   \simeq\bigoplus_\Lambda L^2(\Gamma\backslash G)\otimes\Lambda.
$$
Constant terms are unaffected apart from the same sign, since unipotent elements have determinant one and the unipotent radicals lift isomorphically. Thus this works for cuspidal and residual parts separately. Each summand has discrete multiplicity at most one by GL multiplicity one and [Mœglin–Waldspurger](https://www.numdam.org/item/ASENS_1989_4_22_4_605_0/), at trivial GL central character.

Suppose a discrete adjoint representation $\pi$ is fixed by the four global twists $\chi_1,\ldots,\chi_4$ through determinant. At every place each pair sign is either trivial or the restriction of one of those four twists: a pair always contains an index $\le4$. Hence $\pi_v\otimes\Lambda_v\simeq\pi_v$ for all $v$. Normalize intertwiners on spherical lines almost everywhere to assemble the global isomorphism. Thus **every summand contains the same right representation once**. The 1,024 left characters distinguish the copies.

This is the point of using *local* self-twists. No nonidentity $\Lambda$ in the table is trivial on $\Gamma$, so multiplying functions by it on the original rational quotient would not work.

## 3. Two representations that pass the test

For each row the three displayed norm certificates give a quaternion extension with the indicated biquadratic quotient.

| $(a,b)$ | $a$ | $b$ | $x^2-ay^2=bz^2$ |
|---|---|---|---|
| $(37,157)$ | $1^2+6^2$ | $6^2+11^2$ | $31^2-37\cdot3^2=157\cdot2^2$ |
| $(173,197)$ | $2^2+13^2$ | $1^2+14^2$ | $763^2-173\cdot58^2=197$ |
| $(5,29)$ | $1^2+2^2$ | $2^2+5^2$ | $7^2-5\cdot2^2=29$ |
| $(13,17)$ | $2^2+3^2$ | $1^2+4^2$ | $15^2-13\cdot4^2=17$ |

Indeed the obstruction for $Q_8\to C_2^2$ is $(a,-1)+(a,b)+(b,-1)$ in the 2-torsion Brauer group. The two lifts of basis generators square to $-1$ and their commutator is $-1$, giving the three cup-product terms. The certificates kill each term. The independent square classes force a joint $Q_8^4$ quotient, since the image is full modulo the Frattini subgroup.

Take the external tensor product of the faithful two-dimensional determinant-one representations of the first two factors, or of all four. Both are irreducible, of ranks four and sixteen respectively. The unique two-dimensional irrep of each $Q_8$ is unchanged under every one-dimensional twist of that factor. This supplies the first four required self-twists in both cases. By [Arthur–Clozel, Chapter III, Theorem 7.1 and Proposition 7.2](https://www.claymath.org/library/cw/arthur/pdf/30.pdf), these finite nilpotent representations give cuspidal GL representations $\sigma_4,\sigma_{16}$. Good-place comparison and strong multiplicity one give the asserted twists and trivial central characters.

* **Cuspidal:** descend $\sigma_{16}$ to the adjoint group and pull back to $H$.
* **Residual:** do the same with $\mathrm{Speh}(\sigma_4,4)$. The twists preserve its defining quotient and its central character is trivial.

Section 2 gives 1,024 copies of each. The two representations are different, but the field, group and central character are all the same.

**Scope.** This example counts actual discrete copies, not an everywhere locally indistinguishable Galois fibre. For the distinction see [the dual-centre argument](ABELIAN-NORM-PARAMETER-FIBRES.md); for the wider conjectured range under review see [the fixed-field calculation](ABELIAN-NORM-MULTIPLICITY-SPECTRUM.md) and [varying-field result](ABELIAN-NORM-NO-GAPS.md).
