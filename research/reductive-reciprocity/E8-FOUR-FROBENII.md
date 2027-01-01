# Four Frobenius lifts are necessary and sufficient for the principal $E_8$ frame

**Theorem.** Fix a coefficient place $\lambda\mid\ell$ and work over $k=\overline{\mathbf Q}_\ell$. In the principal-frame Galois fibre of 256 maps, take the following four good rational primes. Use the alternative in a row if the first prime equals $\ell$.

| Weyl mask | first prime | alternative |
|---:|---:|---:|
|177|73|173|
|210|13|137|
|116|53|409|
|232|3|7|

Choose **one common ordered list** of Frobenius lifts in $\Gamma_{\mathbf Q}$ above these primes. For every such choice the 256 image quadruples are pairwise distinct modulo simultaneous conjugation by $E_8(k)$. Each quadruple generates a Zariski-dense subgroup of the same full inverse image of the mask group in the torus normalizer. Any three Galois elements whatsoever yield at most **32** simultaneous classes, and this bound is sharp for suitable Frobenius lifts. Thus four is optimal.

There is an explicit separating map given by 16 regular invariant functions on $E_8^4$, independent of the lift choices and of $\ell$. They recover eight bits by comparisons with a reference quadruple. A single regular invariant for any fixed list follows by a finite search in one scalar variable. These statements concern one simultaneous orbit problem. They do not identify an ordered tuple of independent Frobenius conjugacy classes with a simultaneous orbit.

The inputs are [Galois fibre](https://github.com/jawest/langlands-atg/blob/b0c5b09d240e5f29f7fc20eedf7418cb2c564534/research/reductive-reciprocity/E8-GALOIS-FIBRE.md), [Galois referee §§2–9](https://github.com/jawest/langlands-atg/blob/b0c5b09d240e5f29f7fc20eedf7418cb2c564534/research/reductive-reciprocity/E8-GALOIS-REFEREE.md#L25-L192), [Principal frame](https://github.com/jawest/langlands-atg/blob/b0c5b09d240e5f29f7fc20eedf7418cb2c564534/research/reductive-reciprocity/E8-PRINCIPAL-FRAME.md) and [Four copies §§2–4](https://github.com/jawest/langlands-atg/blob/b0c5b09d240e5f29f7fc20eedf7418cb2c564534/research/reductive-reciprocity/E8-FOUR-COPIES.md#L58-L140). We give the details needed for the result below. It is unconditional and uses no automorphic multiplicity comparison.

## 1. Set-up and the relevant Galois data

In the split group $D=E_8$ take the diagonal torus $T$ for an orthogonal root frame $e_0,\ldots,e_7$, with $(e_i,e_j)=2\delta_{ij}$. We identify roots and coroots. In frame coordinates
$$
 \Lambda=X_*(T)=\mathbf Z^8+\tfrac12 C,\qquad
 C=\mathrm{RM}(1,3),\qquad p_i=(1,i_0,i_1,i_2)^t
$$
where $i_0,i_1,i_2$ are the low-to-high bits of $i$. The code is the row space with columns $p_i$. It is self-dual since it is doubly even of dimension four. The roots are precisely the 16 signed axes and the 224 signed half-sums on the 14 affine planes, by squared length. A mask is the binary support of a sign change, written as an integer with bit $i$ in position $i$. Addition of masks means XOR.

The field $M=\mathbf Q(\sqrt{-1},\sqrt{17},\sqrt{89},\sqrt{257})$ has radical flips acting by $j=255,a=177,b=210,c=116$. Write $G$ for their span, $\gamma:\Gamma_{\mathbf Q}\to G$ for this quotient and $\chi_i(m)=(-1)^{m_i}$ for the sign in position $i$. The proposed ordered basis is
$$
 \mathcal B=(a,b,c,d),\qquad d=j+a+b+c=232.
$$
Its first four columns form the identity, and its remaining four columns are the four weight-three columns. Thus each coordinate is fixed by at least one basis mask. The eight characters are distinct, exactly the ones odd on inversion $j$. The masks in $G-\{0,j\}$ have four points. On each such mask the matrix $D_m$ with rows $p_i^t$ on the support has odd determinant (the small integer check is in §8). In particular neither the mask nor its complement is an affine plane.

We recall the small amount of the arithmetic construction needed to specify the maps and prove the valuation test. Column $i$ cuts out the imaginary quadratic field $E_i=\mathbf Q(\sqrt{-d_i})$, with
$$
 (d_i)=(17,89,257,1,388841,4369,22873,1513),\qquad
 (k_i)=(1,5,5,5,5,7,19,27).
$$
Use geometric reciprocity. The inducing algebraic Hecke character has complex exponents $A_i=(1+k_i)/2$, $B_i=(1-k_i)/2$. Its finite part on principal elements is $\alpha^{-A_i}\bar\alpha^{-B_i}$. One construction starts with the angular character $(z/|z|)^{k_i}$, the residue quadratic characters on units above odd primes dividing $d_i$, and the character $i_{\rm Gauss}\mapsto i_{\rm Gauss}^{-k_i}$ of the four units modulo $(1+i_{\rm Gauss})^3$ in the dyadic completion $\mathbf Q_2(i_{\rm Gauss})$, where $i_{\rm Gauss}^2=-1$. Match the global Gaussian unit when $d_i=1$. Use trivial unit characters elsewhere. This kills the global units, including the Gaussian fourth roots, and extends to idèle classes by choosing the required roots on cyclic generators of the finite ideal class group. Its rational restriction is the quadratic character of discriminant $-4d_i$ by the unit restrictions and rational principality. Multiply by the half-power of the idèle norm to get the stated integral exponents.

The $\ell$-adic avatar is obtained by multiplying the embedded finite part by the two labelled powers $A_i,B_i$ on the $\ell$-components. This kills principal idèles and gives a continuous Galois character. The finite values belong to a number field by the principal-element formula, roots of unity on units and finitely many class group choices. See [Johansson, Theorem 9](https://arxiv.org/pdf/1307.6478#page=7) for the character correspondence. The eight quadratic inductions have equal determinant by the permutation sign and transfer, since the quadratic restriction cancels the sign and the remaining norm and labelled correction are common. Compose the eight matrices with the map to $D$ obtained by dividing by a common square root of their determinant and using the commuting frame $\mathrm{SL}_2$ groups. This is well defined algebraically since simultaneous $-I$ dies by the all-ones codeword. In particular there is no choice of a Galois character square root. Denote the resulting map by $r$.

The properties we use are as follows.

1. The image normalizes $T$ with Weyl projection $\gamma$. Each image element comes from eight determinant-one monomial matrices. On a diagonal coordinate the root evaluation is the ratio of the two original entries. The other seven factors are orthogonal to that root.
2. At a good prime $p\notin\{2,17,89,257,\ell\}$ the mask is the sum of the radical masks with nonsquare radicands modulo $p$. Thus the table follows by Euler's criterion. If different finite auxiliary ramification is allowed in the inducing characters, require the chosen primes to be good for that model as well. The displayed choices work for the conductor prescription above.
3. All twists under consideration are $r_z(g)=z(\gamma g)r(g)$ with $z:G\to P$ additive, where $P\subset T[2]$ is generated by $e_i(-1)$. The signs fix $P$ pointwise. We justify the count and the equivalences below.

## 2. A valuation lemma for a partly split prime

Write $g_m=r(\sigma_m)$ for a chosen Frobenius over a prime $p_m$ of mask $m$. The square $s_m=g_m^2$ lies in $T$ and is identical for all twists, since $z(m)$ is fixed by $m$ and has order dividing two. For the root character $e_i$ we have
$$
 e_i(s_m)=1\quad (i\in m),\qquad
 v_{p_m}(e_i(s_m))=\pm2k_i\quad (i\notin m)
 \tag{1}
$$
with $v_{p_m}(p_m)=1$ at any extension of that valuation to the algebraic values. All these evaluations are units at other rational primes.

Indeed in a flipped coordinate the determinant-one antidiagonal matrix squares to $-I$ and the root sees ratio one. In a fixed coordinate $p_m$ splits in $E_i$. Both diagonal entries before determinant correction are smooth finite character values at the two split primes, in some order. Raise one of these prime ideals to a principal power $(\alpha)$. At the chosen valuation exactly one of $\alpha,\bar\alpha$ has valuation that power and the other has valuation zero. Finite unit values are roots of unity. The principal-element formula gives valuations $-A_i,-B_i$ on the two lines, with no contribution at other rational primes. The difference is $\pm k_i$, doubled in the square. The same argument works for inverse Frobenius. Changing the prime above $p_m$ may exchange the two lines. Conjugation by an arbitrary Galois element acts on the square through the sign group alone, so **no choice of lift affects the nonvanishing**.

The valuations in (1) are of algebraic eigenvalue ratios viewed in a number field. They are not $\ell$-adic valuations at the coefficient place. The axes span a finite-index sublattice of the character lattice. Thus all characters of the squares are algebraic, in each case after a finite extension if necessary. This does not require the off-diagonal entries of all raw Frobenius lifts to be algebraic over $\mathbf Q$.

## 3. The four squares already suffice to force the conjugator into the torus

Put $s=\prod_{m\in\mathcal B}s_m$. For any root $\alpha$ the $p_m$-valuation of $\alpha(s)$ receives contributions only from $s_m$. Each axis has nonzero valuation somewhere by (1). For a signed half-root on a plane $A$, its $p_m$-valuation is a signed sum of the $k_i$ on $A\setminus m$. Both $m$ and its complement are nonplanes, so this set has one, two or three points. Odd size cannot give zero since all $k_i$ are odd. At size two only an equal pair can cancel.

| $m$ | fixed coordinates | possible cancelling plane masks, allowing arbitrary signs |
|---:|---|---|
|177|1,2,3,6|170,60,150|
|210|0,2,3,5|204|
|116|0,1,3,7|90|
|232|0,1,2,4|102,90,60|

For example the fixed entries of 210 have just the repeated pair $2,3$. The plane must consist of this pair and two points in $210$ of the same binary difference, uniquely $6,7$, giving 204. For 116 the analogous pair $1,3$ completes with $4,6$, giving 90. These two exceptional sets already have empty intersection. This proves that **every root** has a nonzero valuation at some selected prime, uniformly over all choices of signs, including the four repeated windings.

Hence $s$ is regular semisimple and $Z_D(s)=T$. To see the full centralizer assertion directly, the Lie centralizer is the Cartan, so any centralizer element normalizes $T$. Its Weyl image fixes the four valuation vectors of $s$. Their real span has a regular point, by avoiding the finitely many root hyperplanes, so the Weyl image is trivial. A simultaneous conjugator between two image quadruples must fix $s$ and therefore lies in $T$. The four masks are a basis, so matching the corrections on these generators by a single torus coboundary matches them on all of $G$. This proves separation once we identify the 256 classes.

The squares are identical across twists. They pin down the torus in the conjugacy test, and the **unsquared** elements detect the differences.


## 4. Restriction dimensions and the optimal lower bound

Write $P$ additively. It identifies with $\mathbf F_2^8/C$ by the signs, and then with $\mathbf F_2^4$ by the syndrome $\sum_i b_i p_i$. In particular every mask $m\ne0,j$ supplies a basis of $P$ consisting of its four axis signs.

Here is a check that $P$-valued linear maps cover the entire cohomology in the stated Galois fibre. On $T[2]=\Lambda/2\Lambda$, taking twice a lattice representative modulo two in frame coordinates gives the quotient by $P$ with image $C$. The operator $1-m$ on $T[2]$ induces $C\to P$ by restriction to $m$ followed by syndrome, with matrix $D_m^tD_m$. It is invertible for $m\ne0,j$. For any torus cocycle kill its value at $j$ by divisibility and use commutation with $j$ to put the other values in $T[2]$. The order-two equation at $a$ puts that value in the kernel $P$ of $1-a$ on $T[2]$. Kill it by a residual $T[2]$ coboundary. Commutation with $a$ then puts all values in $P$. The residual conjugators are $P$ and act trivially. In particular $z(j)=z(a)=0$ leaves two arbitrary values in $P$. These are the $16^2$ maps in [Galois referee §7](https://github.com/jawest/langlands-atg/blob/b0c5b09d240e5f29f7fc20eedf7418cb2c564534/research/reductive-reciprocity/E8-GALOIS-REFEREE.md#L127-L146). The proof here needs no further hypothesis on a competing representation.

For restriction and for explicit invariants it is better to leave all four values free initially. Let $H\le G$ have rank $r$. Every linear map $H\to P$ extends to $G$. The coboundaries among these maps are exactly
$$
 m\longmapsto \sum_{i\in m}\epsilon_i p_i,\qquad \epsilon_i\in\mathbf F_2.
 \tag{2}
$$
Indeed write a torus element as $\prod e_i(u_i)$ with $u_i\in k^\times$, possible by the frame isogeny. Its coboundary on $m$ is $\prod_{i\in m}e_i(u_i^2)$. If it lies in $P$, root evaluation gives $u_i^4=1$ on each active coordinate. The sign $u_i^2=(-1)^{\epsilon_i}$ gives (2), and every assignment is possible.

For $r\ge2$ choose a basis avoiding $j$ (replace $j$ by its sum with another basis vector if needed). On each row the syndrome columns are independent. Thus (2) has dimension equal to the number of active coordinates, i.e. eight when $j\in H$, and $8-2^{3-r}$ when $j\notin H$. In the latter case the odd linear forms vanishing on $H$ are exactly $2^{3-r}$ in number, by extension from $H+\langle j\rangle$. At rank one all corrections are coboundaries, also for $j$ alone by doubling. We obtain the following exact sizes for the **image of restriction** modulo torus coboundaries.

| rank | $j\in H$ | $j\notin H$ |
|---:|---:|---:|
|1|1|1|
|2|1|4|
|3|16|32|
|4|256|impossible|

For rank at least two the formula is $2^{4r-\#\mathrm{active}}$. In rank zero the size is one. A torus coboundary on $H$ conjugates the maps on its entire inverse image. Any three elements project into a group of rank at most three, so no triple gives more than 32 orbits. This argument also covers arbitrary words in three chosen elements. It does not require a classification of the full cohomology for subgroups missing inversion.

## 5. Axis extraction, density and sharpness for triples

For an ordered input $X=(X_m)_{m\in\mathcal B}$ let $w_h(X)$ be the product, in basis order, with binary exponents expressing $h\in G$. Fix any order on $G$ for the next product. For each coordinate $i$ take the first basis mask $m(i)$ fixing $i$ and define the word
$$
 Y_i(X)=\prod_{h\in G}w_h(X) X_{m(i)}^{\,2\chi_i(h)} w_h(X)^{-1}.
 \tag{3}
$$
On a tested tuple the factors commute inside $T$. Character orthogonality gives
$$
 Y_i=e_i(q_i),\qquad q_i=e_i(s_{m(i)})^8,
 \tag{4}
$$
where the outer $e_i$ is a cocharacter and the inner one a root character. Indeed $\sum_h\chi_i(h)h$ is 16 times the axis projection on cocharacters, and $\langle e_i,e_i\rangle=2$. This proves the identity as a torus endomorphism, including on torsion. Every $q_i$ has infinite order by (1), and the words have identical values on all twists. Powers of $Y_i$ are Zariski dense in its one-dimensional torus. These eight tori generate $T$, so the quadruples generate the full inverse image of $G$ in the normalizer up to Zariski closure. This gives another proof of the conjugator test. In fact the word method works for any basis with no common flipped axis, using good lifts with nonzero fixed-coordinate valuations, even without the half-root calculation.

**The bound 32 is attained.** Use the first three rows $a,b,c$ and their indicated primes. Now $H=\langle a,b,c\rangle$ misses $j$. The eight restricted signs on $H$ are distinct since a character trivial on $H$ and on $j$ is trivial on $G$. Exactly one axis, number 4, is flipped by all three. Formula (3) with $H$ in place of $G$ and exponent 4 in (4) recovers the other seven tori, including the axis fixed by all three. We need one further non-torsion projection.

Write the first two lifts as $\sigma_a,\sigma_b$. Allow the first to be replaced by $\tau\sigma_a\tau^{-1}$, where $\tau$ is a good split Frobenius at 157, or at 373 if $\ell=157$. Both primes split in $M$. Put $t=r(\tau)\in T$. Then $e_4(t)$ has nonzero valuation at the split prime by the same principal-ideal calculation. The two alternatives for the commutator $[X_a,X_b]=X_a X_b X_a^{-1} X_b^{-1}$ lie in $T$ and are identical across twists for each choice. Under this replacement the commutator is multiplied by $(1-b)(1-a)t$ in additive torus notation, hence its evaluation at $e_4$ changes by the factor $e_4(t)^4$. At least one alternative therefore has infinite order on this axis. The sign projection using $H$ on that commutator recovers the last torus. This changes the chosen prime above the first rational prime if needed. Only three lifts are included in the test.

For this choice the common words force any simultaneous conjugator into $T$. Hence exactly the 32 restriction classes remain. Sharpness here is an existence statement at a fixed coefficient place. The four-lift result holds for every common choice.

## 6. A separating regular invariant built from the adjoint action

The following construction is explicit on **all** $D^4$. The general relevance of invariants on several entries is explained in [Weidner, Theorem 2.12, after V. Lafforgue](https://arxiv.org/pdf/1809.03644#page=5). No existence theorem for generators of the invariant ring is needed here. In particular, ordinary traces of arbitrary group words cannot solve this test. The value of a word is evaluated at one Galois element, and a correction on its cyclic mask is always a coboundary.

### Eight incidence differences

For each $m\in\mathcal B$ write the syndrome of $z(m)$ uniquely as
$$
 z(m)=\sum_{i\in m} b_{m,i}p_i .
$$
By (2) a coboundary toggles all entries in a given column together. Coordinates 0 through 3 occur once, so carry no invariant. Each of 4 through 7 occurs three times. Compare the first incidence with each of the other two in basis order. The eight differences $b_{m,i}+b_{n,i}$ so obtained are complete independent bits on the quotient.

For an incidence $(m,i)$ there is a unique affine codeword $A_{m,i}$ whose restriction to $m$ is the indicator of $i$, by $D_m$. It is an affine plane since that restriction is nonconstant. Here are all the ones needed (the entries are decimal plane masks).

| $i$ | first $(m,A_{m,i})$ | second | third |
|---:|---|---|---|
|4|177, 90|210, 60|116, 153|
|5|177, 102|116, 170|232, 51|
|6|210, 105|116, 195|232, 85|
|7|177, 204|210, 165|232, 150|

On every half-root space of this plane, $z(m)$ acts by the identical scalar $(-1)^{b_{m,i}}$. This is because the pairings with the supported axes are odd precisely on the intersection $A_{m,i}\cap m=\{i\}$.

### Extract the plane without choosing root vectors in the invariant

Let $\mathfrak d=\mathrm{Lie}D$, $\kappa$ its Killing form, and $\mathrm{ad}$ and $\mathrm{Ad}$ the Lie and group actions. For any of the planes above define in increasing index order
$$
 L_A(X)=\prod_{s\in A}
 \bigl(\mathrm{Ad}(Y_s(X))+\mathrm{Ad}(Y_s(X)^{-1})-2I\bigr).
$$
On a tested tuple this is a nonzero scalar times projection onto the 16 half-root spaces of plane $A$, whose sum we denote by $V_A$. Indeed any other root misses a coordinate of $A$ and the Cartan is killed too. On $V_A$ each factor is the same for the two signs and equals $q_s+q_s^{-1}-2\ne0$. Thus a polynomial in operators replaces all interpolation at individual eigenvalues.

Define $F_{m,i}(X)\in\mathfrak d$ by the nondegenerate pairing
$$
 \kappa(F_{m,i}(X),Z)=
 \mathrm{Tr}_{\mathfrak d}\bigl(
 \mathrm{Ad}(X_m)\,L_{A_{m,i}}(X)\,\mathrm{ad}(Z)\bigr)
 \qquad(Z\in\mathfrak d).
 \tag{5}
$$
Products, inverses on the algebraic group, trace and the fixed inverse Killing matrix are regular in characteristic zero. Formula (5) is equivariant for simultaneous conjugation, even away from the tested tuples. On them twisting multiplies $F_{m,i}$ by $(-1)^{b_{m,i}}$, since $X_m$ preserves $V_A$ and (3) is unchanged.

**Nonvanishing with both root components.** Under the frame group $\mathrm{SL}_2^8$, $V_A$ is the tensor of the four standard modules for $s\in A$, trivial on the rest. Its 16 weights are exactly the sign choices on $A$. The all-positive weight vector generates this module by the four commuting lowering operators, since each coordinate has highest weight one. Write $X_m$ using the determinant-one frame matrices $U_s$. Then $U_i$ is antidiagonal, and for $s\in A-\{i\}$ the matrix $U_s$ is diagonal with nonzero trace. Trace zero would force the diagonal ratio to be $-1$, contradicting (1).

Only the compression of $\mathrm{ad}(Z)$ to $V_A$ matters in (5). Half-root vectors give zero compression since a difference of two roots on that plane has integral coordinates. The remaining summands are the frame $\mathfrak{sl}_2$ algebras, including the Cartan. For a summand other than $i$ the trace vanishes by $\mathrm{tr}(U_i)=0$ or the trivial action. For $Z\in\mathfrak{sl}_{2,i}$ the right side is a nonzero scalar times
$$
 \mathrm{tr}(U_i Z)\prod_{s\in A-\{i\}}\mathrm{tr}(U_s).
$$
The Killing form restricted to this summand is a nonzero multiple of the matrix trace form. The frame summands are mutually orthogonal, and orthogonal to all half-root spaces. It follows that $F_{m,i}$ is a nonzero multiple of the traceless antidiagonal $U_i$ in this Lie algebra. Both its $e_i$ and $-e_i$ root components are nonzero. This calculation only proves properties of (5), whose definition uses no chosen preimage in the frame product.

### The invariant and the decoding rule

For each of the eight comparisons take the ordered pair of regular invariant functions
$$
 I_{mn,i}^{(t)}(X)=
 \kappa\bigl(F_{m,i}(X),\mathrm{Ad}(Y_i(X))^t F_{n,i}(X)\bigr),
 \qquad t=0,1.
$$
In each pair the two entries cannot vanish simultaneously. The two values have the form $u+v,\ q_i^2u+q_i^{-2}v$ up to interchanging $u,v$, with $u,v$ both nonzero by the two root components and perfect opposite-root pairing. The determinant is nonzero since $q_i^4\ne1$. Therefore for the base tuple $X$ and any twist $X^z$,
$$
 (I^{(0)},I^{(1)})_{mn,i}(X^z)=
 (-1)^{b_{m,i}+b_{n,i}}(I^{(0)},I^{(1)})_{mn,i}(X).
$$
Equality or negation relative to the base tuple reads off that bit. This proves separation by 16 functions defined over $\mathbf Q$, also when the coefficient characteristic is 2-adic. Reduction to characteristic two would invalidate the argument.

For a single scalar polynomial combination at a fixed list, concatenate the pairs in table order (first versus second, then first versus third), obtaining $I_0,\ldots,I_{15}$. Take $\sum_{s=0}^{15}N^s I_s$ with the first integer $N$ from 0 through $15\binom{256}{2}=489600$ giving distinct values on the 256 sign patterns of the reference vector. Such an integer exists by the root bound for each nonzero difference polynomial. The vector of functions itself needs no search or lift-dependent coefficients.


## 7. What is independent of the lifts

The primes specify individual conjugacy classes in the unramified quotients. Fixing a prime above each rational prime fixes its decomposition group. Moving a lift inside that group by inertia does not change the images at a good prime. Changing the primes above the rational primes independently conjugates the four entries separately. Statements (1)–(5) prove that for **any common choice made across the family**, all the simultaneous orbits remain distinct and all the decoded signs are the same. In particular no genericity or probabilistic assumption on the four relative positions was used.

The unnormalized invariant values need not stay fixed. For example conjugate just the $m$ lift by a split Frobenius power $\tau^h$ as in §5. The squares, hence the $Y_s$, stay fixed. The $F_{m,i}$ entry is conjugated by $t^h$, and the others are unchanged. For an incidence comparison involving it the first pairing now has the form $u e_i(t)^h+v e_i(t)^{-h}$ with $u,v\ne0$. This is nonconstant as $h$ varies. Consequently raw simultaneous values are not functions of the four rational primes alone. The test fixes the same source elements before comparing maps. It makes no assertion about an equivalence relation allowing separate source choices for each map.

## 8. Reproducible checks

The following Python 3 code checks the prime table, every possible signed half-root cancellation, the supported syndrome isomorphisms, and the sign decoding on all 256 normalized twists. It also tests the two-term algebra when the first contraction cancels. No large group computation or random choice is involved.

~~~python
from itertools import product, permutations
from math import isqrt
from functools import reduce
from operator import xor

def span(rows):
    L = [0]
    for r in rows:
        L += [v^r for v in L]
    return L

def bit(m,i):
    return (m>>i)&1

def support(m):
    return [i for i in range(8) if bit(m,i)]

def syn(m):
    return reduce(xor,(1+2*i for i in support(m)),0)

B = [177,210,116,232]
G = span(B)
C = span([255,170,204,240])
planes = [m for m in C if m not in (0,255)]
k = [1,5,5,5,5,7,19,27]
assert len(set(G))==16 and reduce(xor,B)==255
assert all(any(not bit(m,i) for m in B) for i in range(8))
assert set(C)=={b for b in range(256) if not syn(b)}
for m in G:
    if m in (0,255):
        continue
    D = [[1,i&1,(i>>1)&1,i>>2] for i in support(m)]
    assert len(D)==4
    det = sum((-1)**sum(s[i]>s[j] for i in range(4) for j in range(i+1,4))
              for s in permutations(range(4))
              if all(D[i][j] for i,j in enumerate(s)))
    assert abs(det)==1
    assert len({syn(m&c) for c in C})==16

def prime(p):
    return p>=2 and all(p%d for d in range(2,isqrt(p)+1))

for m,pair in zip(B+[0],[(73,173),(13,137),(53,409),(3,7),(157,373)]):
    for p in pair:
        assert prime(p) and p not in (2,17,89,257)
        g = 0
        for q,h in zip([-1,17,89,257],[255,177,210,116]):
            if pow(q,(p-1)//2,p)==p-1:
                g ^= h
        assert g==m

def cancel(A,m):
    a = [k[i] for i in support(A & ~m)]
    return any(sum(s*x for s,x in zip(sg,a))==0
               for sg in product([-1,1],repeat=len(a)))

bad = [{A for A in planes if cancel(A,m)} for m in B]
assert bad==[{170,60,150},{204},{90},{102,90,60}]
assert not set.intersection(*bad)

rows = [[m for m in B if bit(m,i)] for i in range(4,8)]
def plane(m,i):
    A, = [h for h in planes if h&m==1<<i]
    return A
assert [[plane(m,i) for m in row] for i,row in enumerate(rows,4)] == [
    [90,60,153],[102,170,51],[105,195,85],[204,165,150]]

inv = {m:{syn(b):b for b in range(256) if b&m==b} for m in B}
out = set()
for x,y in product(range(16),repeat=2):
    # z(j)=z(a)=0, z(b)=x, z(c)=y, z(d)=x+y
    vals = {m:inv[m][s] for m,s in zip(B,[0,x,y,x^y])}
    out.add(tuple(bit(vals[row[0]]^vals[m],i)
                  for i,row in enumerate(rows,4) for m in row[1:]))
assert len(out)==256

# First pairing can cancel. Second detects the opposite-root terms.
u,v,q = 1,-1,2
assert u+v==0 and q**4*u+v!=0
~~~

The result replaces the extra split probe of [the five-lift test](https://github.com/jawest/langlands-atg/blob/b0c5b09d240e5f29f7fc20eedf7418cb2c564534/research/reductive-reciprocity/E8-GALOIS-REFEREE.md#L172-L186) by the information in the four squares. It concerns characteristic-zero Galois maps. It neither distinguishes automorphic copies by Hecke eigenvalues nor requires a global trace formula.
