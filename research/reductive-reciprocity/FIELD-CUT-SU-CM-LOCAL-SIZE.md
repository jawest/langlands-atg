# Wild determinant stabilizers and actual multiplicity on definite SU(9)

## 1. Result

There is a CM quadratic extension $E/F$ unramified at all finite places, with $[F:\mathbf Q]=4$, and a regular tempered nine-line global parameter for the definite group $G=U(I_9)$ with the following properties for each choice of tame set. Write $H=SU(I_9)$. At a specified inert $v\mid3$ with residue field $\mathbf F_9$ the parameter translations form $P=C_3^2$. All nonidentity translations are wild. The **actual** generic local representation has all nine determinant self-twists. Its restriction to $H_v$ has **nine inequivalent summands, each once**.

With trivial archimedean representation and trivial center, each of these nine choices, keeping the other restricted factors fixed as below, has full cuspidal multiplicity **one**. With two further tame places of norm 89 and the specified other choices, each instead has full multiplicity **nine**. More generally with $k$ tame edge places the multiplicity for any one of the nine choices is
$$
 M_0(k)=\frac1{256}\sum_{r=0}^4 {9\choose 2r}(9-4r)^k.
$$
In particular a nine-element stabilizer does not multiply the fixed-tensor count by nine. A mechanism that predicted nine copies even at $k=0$, or a single local summand of multiplicity three, would fail these tests.

This extends the cyclic computation in [SU other fields, §§3–5](https://github.com/jawest/langlands-atg/blob/2ee359fff37a0f83bfe627211d17bed7e724d1fc/research/reductive-reciprocity/FIELD-CUT-SU-OTHER-FIELDS.md). We use the determinant-fibre method of [the global projector note](https://github.com/jawest/langlands-atg/blob/2ee359fff37a0f83bfe627211d17bed7e724d1fc/research/reductive-reciprocity/FIELD-CUT-UNITARY-GLOBAL-PROJECTOR.md), supplying a separate exhaustion argument for a two-dimensional array of characters. Here a packet means the indicated unitary packet and its restrictions. We need no classification conjecture for special unitary groups.

**Inputs.** For local correspondence use [Chen–Zou, Theorem 2.5.1(2),(5),(6),(9) and Theorem 2.5.5](https://arxiv.org/pdf/2008.01771#page=6), including the transport of enhancements, and [Ichino, §5.3.1](https://arxiv.org/pdf/2002.09148#page=12) for the real convention. For weak transfer and generic global multiplicity use [Chen–Zou, JEMS 27 (2025), Theorems 2.1, 2.6 and Remark 2.5](https://ems.press/content/serial-article-files/51452?nt=1#page=12). Spectral conclusions use those published results with their quasi-split trace formula dependencies as discussed on pp. 4771–72. This is not an independent verification of those foundations. We do not invoke a nongeneric multiplicity theorem, a Galois correspondence or any December manuscript.

## 2. A field with two usable places over 3

Put
$$
 K=\mathbf Q(\sqrt5),\quad u=(1+\sqrt5)/2,\quad
 A=3+4u,\quad B=11+4u,\quad
 F=K(\sqrt{AB}),\quad E=F(\sqrt{-A}).
$$
Both $A,B$ are totally positive of norms 5 and 149. Thus they generate distinct prime ideals, $F$ is totally real quartic and $E=K(\sqrt{-A},\sqrt{-B})$ is CM. At each odd prime of $K$ at least one of the radicands $-A,-B$ is a unit, so adjoining that square root to $F$ is unramified or split and suffices. At 2 both radicands are $1\bmod4$ and the integral half-shifted generators have odd discriminant. This proves the finite unramified assertion.

At 3 the polynomial $X^2-X-1$ is irreducible. The norms to $\mathbf F_3$ of both reduced negative radicands are $2$, so both are nonsquares in $\mathbf F_9$ and their product is square. Consequently 3 gives two degree-two places $v,v'$ of $F$ inert in $E$, each unramified over $\mathbf Q_3$. Use either as $v$ and leave $v'$ scalar. At 89 take $u\equiv10$. Then $A,B\equiv43,51$, $AB\equiv18^2$, while $-43,-51$ are nonsquares modulo 89 by Euler's criterion. Take $\sqrt{AB}\equiv\pm18$ for the two tame places. Both are inert, with norm-one residue group of order 90. For arbitrarily many such places of norm $-1\bmod9$, apply Chebotarev over $F$ to the complex conjugation class of $E(\mu_9)/F$, omitting primes over 3.

There is a small minimality check. For finite-unramified CM extensions the quadratic idèle character on $-1$ gives $(-1)^{[F:\mathbf Q]}=1$. In real degree two a residue-degree-two place over 3 would be the ideal $(3)$, necessarily split in such an extension by the totally positive principal generator and global reciprocity. Thus degree four is minimal for this inert test. Also an order-nine translation group acting on a set of distinct characters acts freely, so nine lines are minimal for this group.

## 3. Globalizing two independent wild directions

Take $T=U(1)$ and $q(x)=x/\bar x$. The residue part of $T_v$ has order 10. Write $T_v^i$ here for the intersection with $1+3^i\mathcal O_{E_v}$ for $i\ge1$. The quotient
$$
 T_v^1/T_v^2\simeq\ker(\mathrm{Tr}_{81/9}:\mathbf F_{81}\to\mathbf F_9)
                   \simeq\mathbf F_9^+
$$
uses $1+3x\mapsto\bar x$ with bar in this formula meaning reduction. Surjectivity follows by applying $q$ to principal units, since $x-x^9$ fills the kernel. Divide by a nonzero trace-zero generator to get coordinate $y\in\mathbf F_9$. Use the two characters
$$
 \xi(y)=\exp(2\pi i\mathrm{Tr}_{9/3}(y)/3),\qquad
 \upsilon(y)=\exp(2\pi i\mathrm{Tr}_{9/3}(uy)/3).
$$
Extend trivially on Teichmüller torsion. The trace pairing proves independence, and each nonzero combination has conductor exponent two, also after pullback by $q$. The eight nontrivial lines have total standard Artin conductor exponent 16 over $E_v$, with zero Deligne operator. This is a parameter conductor, with no inference about a principal congruence level.

Fix $k$ distinct tame places as in §2. We construct two characters $X,Y$ of $[T]=T(F)\backslash T(\mathbb A_F)$ as follows.

* At $v$ take $\xi,\upsilon$. At each chosen tame place take $\omega,\omega^3$ for a residue character of exact order nine.
* At all other finite nonsplit places take trivial characters, and at split places prescribe triviality on units.
* At each real place identify the torus with the circle using a CM embedding and take $t,t^3$ as the two characters. Over each embedding of $K$, choose the two embeddings above the two real extensions to $F$ with opposite restrictions to $E_0=K(\sqrt{-A})$.

Here $E_0=\mathbf Q(\zeta_5)$ since $A=u^2(5+\sqrt5)/2$ and $(\zeta_5-\zeta_5^{-1})^2=-(5+\sqrt5)/2$ for a suitable choice of $\zeta_5$. All roots of unity in $E$ belong to $\mu_{10}$. Indeed $[E:\mathbf Q]=8$, it contains $\mu_5$, and it is unramified over $\mathbf Q$ at 2 and 3, excluding orders 4 and 3. Any further prime order would give cyclotomic degree greater than eight in combination with 5. Thus the prescribed compact characters kill the diagonal roots of unity, by opposite embeddings at infinity and orders prime to ten at the chosen primes.

For clarity the product of all the prescribed subgroups is an open compact subgroup $U$ of the adelic torus. Its intersection with $T(F)$ is exactly $\mu(E)$ by integrality and absolute value one at every embedding. Extend by one on $T(F)$, then extend to the whole torus. The quotient by $T(F)U$ is finite by compactness of $[T]$. To see finiteness directly, orient the split prime pairs and map a valuation vector to the ordinary ideal class of the product of the oriented primes with those exponents. A principal such product with generator $x$ gives exactly the prescribed vector under $q(x)$. Roots in the circle extend a character across each finite cyclic step. No claim that the unramified values at split uniformizers remain fixed as $k$ varies is needed.

Write $\lambda=X\circ q,\ \mu=Y\circ q$ on the idèles of $E$. We need only bounded independence
$$
 \lambda^a\mu^b=1,\quad |a|,|b|\le8\quad\Longrightarrow\quad(a,b)=(0,0).
 \tag{1}
$$
Indeed $a+3b=0$ at infinity and $3\mid b$ at $v$. A nonzero solution has $|a|\ge9$. Full independence would be false since $Y/X^3$ has trivial infinity type and finite order.

## 4. Three kinds of actual local restriction

Take the nine unitary conjugate-orthogonal lines
$$
 L_{ab}=\lambda^a\mu^b,\qquad -1\le a,b\le1,\qquad j=a+3b+4.
$$
Their product is one. At each real place the half-angular exponents run once through $-4,\ldots,4$, the infinitesimal character of the trivial compact representation. This is regular even though the highest weight is zero. The signed determinant is $+1$, so the chosen pure space is quasi-split at all finite places. The compact label has alternating bits in the indicated order with minus signs at odd $j$. All four real contributions cancel. The generic global character is trivial in the cited multiplicity formula.

At $v$ the line set is the group $P=\langle\xi,\upsilon\rangle$ pulled back along $q$. The component group before central quotient has one orthogonal reflection per line. Positive relevance amounts to even total weight on the label $f\in\mathbf F_2^9$. Determinant twisting translates this function on the affine plane $\mathbf F_3^2$ by Chen–Zou (9), with no extra sign. Since the list contains the identity its translation stabilizer is exactly $P$. For an individual local member the stabilizer is
$$
             S_f=\{t\in P:f(x+t)=f(x)\ \forall x\}.
$$

| label | number of labels | order of $S_f$ | orbit size | restricted irreducibles per member |
|---|---:|---:|---:|---:|
| zero | 1 | 9 | 1 | 9 |
| complement of an affine line | 12 | 3 | 3 | 3 |
| remaining even labels | 243 | 1 | 9 | 1 |

Indeed invariance by a line makes the support a union of cosets. Evenness allows zero or two cosets. Each nonempty such support determines its direction. Full invariance leaves only zero. These are all the actual self-twists since $q$ is onto. The sole member with noncyclic stabilizer is Whittaker generic by Chen–Zou (6).

To prove the last column, at any finite place $G_w/(Z_G(F_w)H_w)=T_w/(T_w)^9$ is finite by the local unit filtration, with powers in the denominator. Conjugation on the bounded $H_w$-commutant of an irreducible unitary $\pi_w$ factors through this quotient. Each eigenspace is a determinant intertwiner space, hence has dimension one for a self-twist and zero otherwise. If the stabilizer is cyclic, powers of a unitary generator span and commute. At the noncyclic member choose a Whittaker functional $\ell$. It is unique up to scalar by [Matringe–Trias, Theorem 4.1](https://arxiv.org/pdf/2209.15353#page=6), with the complex case also recalled there. Every intertwiner preserves smooth vectors and takes $\ell$ to a multiple of itself since determinant is one on the maximal unipotent. Normalize $\ell A_t=\ell$. Then $A_t A_s=A_{t+s}$ by uniqueness in the eigenspace. This excludes a nontrivial alternating commutator. The normalized operators are unitary since they have finite order and are scalar multiples of unitaries. Thus
$$
                e_\nu=\frac19\sum_{t\in P}\nu(t)^{-1}A_t,\qquad \nu\in\widehat P
$$
are nine nonzero minimal projections by linear independence and finite Fourier inversion. The ranges are inequivalent irreducibles with no repeats by the commutant criterion. The trivial index carries the chosen Whittaker functional. Genericity was needed only at one member.

Two restrictions intersect precisely for determinant twists. Indeed equal action on $T_w[9]$ lets the ratio of central characters descend through ninth powering and then extend from the power subgroup to $T_w$. Align centers with this twist and decompose the nonzero derived intertwiner space under the same finite quotient. An eigenvector supplies the required twist. Conversely twists restrict identically. Thus the table gives $9+4\cdot3+27=48$ distinct restricted representations from the positive packet.

At each tame place the translation group is cyclic of order nine acting by rotation of $j$. Use the nine marks $e_j+e_{j+1}$, indices modulo nine, one orbit with trivial stabilizer. All give the same irreducible restriction. At every other nonsplit finite place the parameter is scalar with a single positive label and trivial translation stabilizer. At a split place the GL list is unramified. Any preserving translation is unramified and lies in a finite cyclic group, so restriction is again multiplicity-free. Take the spherical constituent. It is unique since an extra $SL_9(\mathcal O)$-fixed line transforming by a nontrivial determinant-unit character would make a ramified twist spherical after character extension, impossible by inertia. Ordinary spherical uniqueness handles the trivial character. No assumption that split stabilizers are trivial is made.

## 5. One tensor and an exact spin sum

Fix one orbit $O$ from the wild table and one of its restricted irreducibles. Keep that constituent fixed across all translates. Take the indicated tame, scalar, split and real choices. The scalar action upstairs for each occurring tensor is trivial since at good places its pullback by $q$ is $\prod L_{ab}=1$, hence globally trivial by uniqueness of Hecke characters and Hilbert 90. Each wild mark occurs for some number of tame edges since cycle boundaries span the even subspace. Any particular tame edge can be included by adding compensating edges at fresh places. This certifies the same local central action for the zero tests as well. At split places it follows directly from the product.

The restricted tensor is irreducible and occurs once in the abstract restriction of each relevant upstairs tensor. Indeed almost all embeddings take spherical vectors to spherical vectors. Finite tensor blocks have scalar commutant, and compression to each block with fixed reference tail proves irreducibility on the dense union. Any copy must lie in every local isotypic projection by slicing, and their intersection is exactly the chosen tensor space.

Localization of global signs reads off the corresponding bits. Thus the upstairs occurrence test, with multiplicity one, is
$$
                 f+\sum_{\ell=1}^k(e_{j_\ell}+e_{j_\ell+1})=0,\qquad f\in O.
$$
There is no weight $|S_f|$. We prove exhaustion below. With spins $s_j=\pm1$ modulo simultaneous reversal the exact count is
$$
 M_O(k)=\frac1{256}\sum_{s/\pm1}
 \left(\sum_{f\in O}\prod_{j:f_j=1}s_j\right)
 \left(\sum_{j=0}^8s_js_{j+1}\right)^k.
 \tag{2}
$$
This follows by character orthogonality on even vectors, with zeroth powers one. For $O=\{0\}$, spins with $2r$ changes have energy sum $9-4r$ and there are $\binom9{2r}$ such classes. This gives §1. For every orbit the leading term is $|O|9^k/256$ with error $O(7^k)$ since the odd cycle has no fully alternating spin. The stabilizer changes the number of translates and the number of different restricted tensors in opposite ways.

| wild support representative | $k=0$ | 1 | 2 | 3 | 4 |
|---|---:|---:|---:|---:|---:|
| empty | 1 | 0 | 9 | 0 | 225 |
| $0,\ldots,5$ | 0 | 0 | 0 | 18 | 0 |
| $0,1$ | 0 | 6 | 6 | 150 | 276 |

For the second row at $k=3$, each of three translates gives six consecutive vertices and a unique matching by three cycle edges, in $3!$ orders. For the third at $k=1$, only six plane translates are also cyclic edges. This distinguishes the two translation actions. A direct check uses bit masks in order $j$.

```python
from collections import Counter
from itertools import product
I=list(product(range(3),repeat=2))
def orbit(mask):
    return {sum(1<<(3*((b+y)%3)+(a+x)%3)
                for a,b in I if mask>>(3*b+a)&1) for x,y in I}
print(Counter(len(orbit(m)) for m in range(512) if m.bit_count()%2==0))
D=Counter({0:1})
for k in range(7):
    print(k,*[sum(D[t] for t in orbit(m)) for m in (0,63,3)])
    R=Counter()
    for b,r in D.items():
        for i in range(9):
            R[b^(1<<i)^(1<<((i+1)%9))]+=r
    D=R
```

## 6. From unitary words to full special-unitary multiplicity

Write $[J]=J(F)\backslash J(\mathbb A_F)$ with probability measure. The groups are anisotropic so the spectrum is discrete and cuspidal. For smooth finite-level, finite-real-type vectors $g_1,g_2$ upstairs integrate
$$
 D(z)=\int_{[H]}g_1(hs(z))\overline{g_2(hs(z))}\,dh,
 \qquad s(z)=\mathrm{diag}(z,1,\ldots,1).
$$
Changing the representative by a rational torus element induces rational conjugation on $[H]$. The section and kernel disintegrate invariant probability, so the Fourier coefficient for $\eta\in\widehat{[T]}$ is the inner product upstairs against the determinant twist of $g_2$. This expansion is finite by the level and the real types. The value at 1 is the restricted inner product. In particular one need not assign positive measure upstairs to a single fibre.

A twist relating any two chosen words preserves their common standard list at good places. By uniqueness for isobaric sums of characters it translates the global list into itself. Such a translation has finite order by permutation, and is a ratio of list entries since the identity belongs. Every nonidentity such ratio has nonzero infinity exponent since $a+3b$ separates the nine entries. Thus the twist is trivial by Hilbert 90. Fourier inversion gives an isometry on each occurring copy and orthogonality across distinct words. In particular all nine local summands survive simultaneously for an admitted generic wild mark.

For the upper bound the restrictions of the algebraic spectral sum are dense. Indeed $[H]$ embeds as a closed fibre of the compact quotient, so continuous functions extend, and finite-level compact-real-type approximations converge uniformly by averaging and Peter–Weyl. Such fixed-level fixed-type spaces are finite dimensional by the finite double coset decomposition. On any individual irreducible automorphic copy the restriction extends boundedly by the Fourier identity and finiteness of the automorphic self-twist group ([Labesse–Schwermer, Lemma 5.1.1](https://arxiv.org/pdf/1812.03033v2)). Consequently a missing copy would force a competing upstairs tensor with local overlaps everywhere, by orthogonal projection and local slicing. All its components agree with the chosen ones up to determinant twist in the sense of §4, including at infinity by the surjectivity of ninth powering on the circle.

Apply Chen–Zou Theorem 2.1 to this competitor. At good places over $E$ the standard lists agree up to scalar. At a good split place no longer string can occur because even one such string gives different absolute values in the evaluated list. Thus its support consists of $r\le9$ distinct unitary cuspidal blocks $\Pi_i$ of total degree nine. Here is a way to force the exact array without assuming a global twist or a freeness property of the character lattice.

Let $I=\{-1,0,1\}^2$, $D=I-I$, $L_h=\lambda^{h_1}\mu^{h_2}$ and omit a fixed finite bad set $S$ of places of $E$. For each $h\in D\setminus\{0\}$ cancel the unknown local scalars in the tensor product with the dual. This gives
$$
 \prod_{i,j} L^S(s,\Pi_i\times(\Pi_j^\vee\otimes L_h^{-1}))
   =\prod_{x,y\in I} L^S(s,L_{x-y-h}).
$$
The right side has pole order exactly $(3-|h_1|)(3-|h_2|)$ at one. Indeed all other difference vectors have coordinates bounded by four and both their character and its square are nontrivial by (1). For such a unitary character $\nu$, nonvanishing at one follows from the nonnegative Euler logarithm of
$\zeta_E^S(s)^3 |L^S(s,\nu)|^4 |L^S(s,\nu^2)|$
for real $s>1$ by $3+4\cos t+\cos(2t)\ge0$, Hecke holomorphy and the simple zeta pole.

By the Rankin–Selberg pole theorem ([Cogdell, Lecture 4, Theorem 4.2, p. 44](https://people.math.osu.edu/cogdell.1/pcmi-www.pdf#page=48), [Brumley, §1](https://arxiv.org/pdf/math/0306052#page=6)) the left pole order is at most the number of pairs with $\Pi_i\simeq\Pi_j\otimes L_h$. Removing finitely many local factors cannot increase it. Each $L_h$ for this test has nonzero infinity exponent because $|h_i|\le2$. Thus no diagonal pair qualifies, by central characters. For two different tests a common ordered pair would give a finite-order self-twist by $L_{h-h'}$. This last inference needs care because the infinity exponent can now vanish. We give the counting argument with that possibility retained.

Let $m_i$ be the degree of $\Pi_i$. For a fixed pair of equal degree $m$ the qualifying tests differ by characters whose $m$th powers are trivial. For any one fixed exponent $h_1+3h_2$, the box $[-2,2]^2$ has at most two representatives, differing if distinct by $\pm(3,-1)$. Their ratio has order divisible by three at $v$. Thus for $3\nmid m$ there is at most one test, and for $3\mid m$ at most two. In particular each pair contributes at most $m_i m_j$ across the tests. We obtain
$$
 72=\sum_{h\ne0}(3-|h_1|)(3-|h_2|)
      \le\sum_{i\ne j}m_i m_j=81-\sum_i m_i^2\le72.
$$
Equality forces nine lines and every ordered off-diagonal ratio to equal one of the tested characters.

Divide the lines by one fixed line, representing the results by nine distinct vectors in $D$ including zero. All their pairwise vector differences actually lie in $D$, since subtracting the corresponding tested vector gives a relation of size at most six, excluded by (1). Hence each coordinate range has length at most two. Nine distinct points force a full translated three-by-three square. The character at its center is a conjugate-orthogonal line by odd-rank generic parity, thus trivial on base idèles and pulled back through $q$ from an automorphic character of $T$ by Hilbert 90. Untwist the competitor by this character. Multiplication does nothing on the identity fibre. The aligned packet now permits exactly the orbits listed in §§4–5, by the local twist criterion. The generic multiplicity theorem and abstract multiplicity one already counted every such word. This proves (2) as a **full** multiplicity, without fixing an upstairs central channel in the upper bound.

## 7. Scope of the spin and multiplicity tests

For a separate check in the literal spin double cover, the adjoint action of $\mathrm{PGL}_9(\mathbf C)$ on $\mathfrak{sl}_9$ preserves the trace form. It lifts to $\mathrm{Spin}_{80}$ since the lift from the simply connected $\mathrm{SL}_9$ kills the odd center in the two-element kernel. The pinned outer action is conjugate to negative transpose, with negative eigenspace the 44-dimensional symmetric traceless part. Its determinant is positive and an orthonormal Clifford product of 44 vectors squares to $(-1)^{44\cdot43/2}=1$. Hence this lift extends to the semidirect product with conjugation, since the two lifts of the conjugation relation on the connected group agree at identity. This algebraic check supplies no identification of a spin lift with a representation intertwiner. The latter commutator was computed on actual Whittaker functionals in §4.

The calculation concerns Hermitian spaces and this specific family. It does not infer multiplicity-freeness for a nongeneric representation with noncyclic stabilizer in other ranks. Here the table proves such a member never arises. The comparison as $k$ varies fixes the wild component but allows split uniformizer values to vary. No level dimension or parameter count has been substituted for the multiplicity of one adelic representation.
