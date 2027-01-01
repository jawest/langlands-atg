# Odd-cycle multiplicities over every CM pair

## 1. Statement

Let $E/F$ be any CM quadratic extension of a totally real field of degree $d$, $n=2m+1\ge3$, and $H=SU(V)$ for an $n$-dimensional Hermitian space definite at every real place. Write $\mathbb A=\mathbb A_F$. Fix any finite set $B_0$ of finite places of $F$, for instance all places above $2n$, all ramified places and the split places where a comparison is desired.

**Proposed theorem for review under the unitary packet inputs below.** There exist one auxiliary inert prime $a\notin B_0$, a positive-density supply $\mathcal P$ of further inert primes, and for every finite $S\subset\mathcal P$ an irreducible tempered tensor $\sigma_S$ on $H(\mathbb A)$ such that

* the real components and the action of the adelic center are trivial,
* all components at $B_0\cup\{a\}$ are fixed independently of $S$, including the full local representations at specified split primes,
* outside $S\cup\{a\}$ and the ramified places of $E/F$ the tensor is spherical for the unramified choices of hyperspecial subgroups,
* with $k=|S|$, its cuspidal multiplicity is
$$
 \boxed{\quad
 M_n(k)=4^{-m}\sum_{j=0}^m(-1)^j\binom mj(n-4j)^k.
 \quad}                                                        \tag{1}
$$

This is the multiplicity of a single adelic irreducible. It is zero for $k<m$, equals $m!$ for $k=m$, and is $n^k/2^{n-1}+O_n((n-2)^k)$. The group and the prescribed auxiliary components remain fixed as ramification grows. Along a nested sequence of sets one may moreover arrange that **every fixed finite component eventually stops changing**, including at primes selected earlier in the sequence.

The single auxiliary place serves two purposes. Its character compensates the roots of unity, and its packet member corrects for the number of real places. Without the latter correction the natural target in even field degree is zero and one obtains a different exact formula, given in §5. Another difference from the Gaussian field is that an unramified character at a split prime can have finite order dividing $n$. We allow the resulting splitting on restriction, and give an explicit order-three example in §6.

### Scope and sources

The starting points at revision c650a0d are [the odd-cycle calculation](https://github.com/jawest/langlands-atg/blob/c650a0d539cd7ecaba91fdb58a45de0a95512f84/research/reductive-reciprocity/FIELD-CUT-SU-ODD-CYCLE.md) and [its one-pole and periodic-label refinement](https://github.com/jawest/langlands-atg/blob/c650a0d539cd7ecaba91fdb58a45de0a95512f84/research/reductive-reciprocity/FIELD-CUT-SU-ODD-REFEREE.md). The field construction, the simultaneous local control and the treatment of split torsion below do not assume a class-number-one condition or an arithmetic GL correspondence.

For occurrence use [Chen–Zou, JEMS 27 (2025), §§2.1–2.3, Case U1, Remark 2.5 and Theorem 2.6, pp. 4775–80](https://ems.press/content/serial-article-files/51452?nt=1#page=12) on **generic elliptic parameters** of unitary groups, together with [Chen–Zou, Representation Theory 25 (2021), Theorem 2.5.1(2),(5),(9), Theorems 2.5.3 and 2.5.5](https://arxiv.org/pdf/2008.01771#page=6) on the local correspondence and label transport, ordinary split GL correspondence, and [Ichino, §5.3.1, pp. 12–13](https://arxiv.org/pdf/2002.09148#page=12) at infinity. For the reverse inequality use also Chen–Zou Theorem 2.1 and the partial Rankin–Selberg pole theorem cited in §4. These are applications at the level of the stated results, including the quasi-split and trace formula dependencies discussed on [JEMS pp. 4771–72](https://ems.press/content/serial-article-files/51452?nt=1#page=3). I do not independently verify those foundations. None of the argument invokes a conjectural multiplicity formula for $H$, a nongeneric pure-inner classification, or any December manuscript. The character and restriction arguments are independent of packet occurrence.

The group in the theorem is the special unitary group of a Hermitian **space**. No division-algebra inner forms or arbitrary prescribed representations at $B_0$ are asserted.

## 2. A norm-one character with independent local changes

Write $c$ for conjugation, $T=U(1)$ and $q(x)=x/x^c$. At nonsplit finite $v$ put $K_v=T(F_v)$, and at split $v$ take its maximal compact subgroup, identified with $\mathcal O_v^\times$ by either projection. Write $K=\prod K_v$, $T_\infty=\prod_{v\mid\infty}T(F_v)$. A character on $T(F)\backslash T(\mathbb A)$ pulls back by $q$ to a character of $\mathbb A_E^\times/E^\times$ trivial on $\mathbb A_F^\times$. Hilbert 90 gives local and rational surjectivity. At unramified nonsplit places the map on units is onto, since a preimage may be multiplied by a power of a base uniformizer. This proves idèlic surjectivity as well.

Choose a CM type $\Phi$, one embedding over each real place, and in these coordinates use the infinity character $I((z_v))=\prod z_v$ on the circles. Its pullback has exponent two in the angular convention $z/|z|$. Define
$$
                   I_\Phi(\zeta)=\prod_{\tau\in\Phi}\tau(\zeta),
                   \qquad \zeta\in\mu(E).
$$

**Exact unit obstruction.** A character on $T_\infty K$ with archimedean part $I$ and finite part $\theta$ extends to an automorphic torus character exactly when
$$
                   \theta(\zeta)=I_\Phi(\zeta)^{-1}
                   \quad(\zeta\in\mu(E)).                         \tag{2}
$$
Indeed $T(F)\cap T_\infty K$ consists of norm-one global units. All their conjugates have modulus one, so they are precisely $\mu(E)$ by Kronecker. This proves necessity and permits extension by one on $T(F)$. The remaining quotient is finite: the valuations on one prime over each split place identify $T(\mathbb A)/(T_\infty K)$ with a direct sum of copies of $\mathbf Z$. A divisor on the chosen split primes which is principal, say $(x)$, is in the valuation image of $x/x^c$. Consequently the index of that image is at most the class number of $E$. Extend the character across a chain of generators of the finite quotient by taking roots of prescribed unit-circle values. The starting subgroup is open, so continuity is preserved. This proves (2) and identifies exactly where class-group choices enter. In particular omission of all finite unit factors is impossible for odd $d$ since $I_\Phi(-1)=-1$.

**Choosing $a$.** Let $w=|\mu(E)|$. Take a large unramified inert prime $a$ away from $B_0$ and $nw$, of residue cardinality $Q$, with
$$
                          (Q+1)/w>n(n+1)/2.
$$
There are infinitely many by Chebotarev. Reduction embeds $\mu(E)$ into the cyclic norm-one group of order $Q+1$, since the residual characteristic is prime to $w$. Reduction from $K_a$ is onto by finite-field Hilbert 90 and lifting a unit. The prescribed character on $\mu(E)$ has $(Q+1)/w$ extensions to this cyclic group, while the total number of characters of order at most $n$ is at most $\sum_{j=1}^n j$. Choose an extension of order strictly greater than $n$. Inflate it at $a$ and set the other compact finite factors to one. By (2) fix once and for all a resulting automorphic character $\chi_0$. For any finite $B_0$ we will preserve these particular local components, not just their conductors.

**Why killing roots of unity is not sufficient to freeze split places.** At a split place the valuation direction is noncompact. A character trivial on units can still change the value at a uniformizer. Enlarge the split part of $B_0$ to a finite set $B$ of split places whose valuation generators span the finite quotient in the proof of (2). Put
$$
 U_B=T_\infty\prod_{v\in B}T(F_v)\prod_{v\notin B,\ v\nmid\infty}K_v,
 \qquad D_B=T(F)\cap U_B.
$$
Then $T(\mathbb A)=T(F)U_B$. The group $D_B$ consists of norm-one units outside the primes over $B$, and is finitely generated, also directly by valuations into $\mathbf Z^{B}$ with kernel $\mu(E)$. For a new character at an inert prime $p$ to extend with trivial infinity, trivial full components at $B$ and trivial other compact factors, the exact condition is triviality on $D_B$ at $p$. Sufficiency follows by extending by one on $T(F)$, now **without** taking roots of character values. Thus a local factor of exact order $n$ produces an automorphic character of exact order $n$.

**Supply of primes.** Let $u_1,\ldots,u_s$ generate $D_B$ including its torsion. Form the finite Galois extension
$$
                 P=E(\mu_n,u_1^{1/n},\ldots,u_s^{1/n})/F .
$$
Normality follows because every $u_i^c=u_i^{-1}$. In a complex embedding each chosen root has modulus one. Complex conjugation $\iota$ therefore inverts the chosen roots and acts by inversion on $\mu_n$. Choose primes $p$ of $F$ with Frobenius conjugacy class that of $\iota$, excluding the finite bad set including $B_0,B,a$, primes over $n$ and the ramification of $P/F$. This set $\mathcal P$ has positive density by the classical [Chebotarev theorem](https://arxiv.org/abs/2508.09480). At a prime of $P$ over $p$ choose Frobenius equal to $\iota$. With $Q_p=|\kappa(p)|$ we have $p$ inert in $E$, $Q_p\equiv-1\bmod n$, and the reductions of the chosen roots satisfy $y^{Q_p}=y^{-1}$. They lie in the norm-one group of $\mathbf F_{Q_p^2}$, so $D_B$ reduces into its $n$th powers. Merely adjoining the roots and asking for splitting over $E$ would not specify the norm-one condition.

Choose any residue character of exact order $n$ there. It kills $D_B$ and gives an automorphic character $\chi_p$ as above. For finite $S$ set
$$
               \chi_S=\chi_0\prod_{p\in S}\chi_p,\qquad
               \lambda_S=\chi_S\circ q .
$$
Each increment is trivial on every other nonsplit local torus, the full split groups in $B$, and infinity. At $a$ the order remains greater than $n$. At each selected place it is exactly $n$, and the local character is unchanged by subsequent selections. At unprotected split places only unramified twists are possible. To obtain eventual stability at **every** place, enumerate the remaining split places and include the first $j$ in $B$ when choosing the $j$th increment, keeping all preceding increments. The finite extension for the next choice may grow. There are infinitely many candidates at each step. One can keep the initial generators when enlarging $D_B$, so the original Frobenius condition is preserved.

## 3. The packet, including split torsion

Multiplying the Hermitian form by its signed determinant inverse does not change either matrix group. In odd dimension this makes its signed determinant a norm everywhere: the original signed determinant $\Delta=(-1)^m\det V$ changes to $\Delta^{1-n}$. Thus the space is locally positive in the pure-inner sign at every finite nonsplit place, and quasi-split there. At every real place it is positive definite for even $m$ and negative definite for odd $m$. Use this pure space throughout. Take $G=U(V)$ with determinant section $s(z)=\mathrm{diag}(z,1,\ldots,1)$ in a diagonal basis.

Write $\lambda=\lambda_S$. The ordered generic elliptic lines for $G$ are
$$
                         L_j=\lambda^{m-j},\qquad 0\le j<n .
$$
Each is conjugate orthogonal and unitary, they are distinct by infinity, and their product is one. In the chosen coordinates the half-angular list is $\rho_n=(m,m-1,\ldots,-m)$, so the compact representation is trivial. By the compact formula in §1 the bits for minus signs at each real place are
$$
                       t_j=(j+m)\bmod2.
$$
Reversing the order has the same effect on this vector as retaining it since $2m$ is even. Its weight is even. Let $A$ denote the even-weight subspace of $\mathbf F_2^n$.

At the nonsplit places other than $a$ and $S$, the local character is trivial, so the parameter is scalar. Its sole orthogonal multiplicity space has odd dimension and the positive form forces the zero label. At $a$ and each $p\in S$ all $n$ lines are distinct, with one reflection bit per line and the single relevance condition of even sum. At $a$ choose
$$
                        b=(d+1)t\in A                              \tag{3}
$$
with scalar multiplication modulo two. At each $p$ choose the orbit of edges $e_j+e_{j+1}$, cyclic indices. More generally allow any rotation orbit $O_p\subset A$ and any fixed $b\in A$. The global generic product rule says precisely that the indicated list upstairs occurs once if
$$
                    \sum_{p\in S} b_p=d\,t+b,\qquad b_p\in O_p,    \tag{4}
$$
and otherwise does not occur. Each localization reads the indicated line's bit. At scalar places the only label is trivial. At split places there is just one GL member. This explains the dependence on the real degree before (3) is imposed.

**Local restriction.** The scalar map to the determinant quotient $T$ is powering by $n$, so $G_v/T_v H_v\simeq T_v/T_v^n$ is finite even at places dividing $n$, by the local unit filtration. It is trivial at real places. The bounded commutant of $H_v$ on an irreducible $G_v$-space decomposes under this finite quotient by conjugation into its determinant self-twist spaces. Each nonzero one is one-dimensional by Schur. A cyclic self-twist group of order $r$ therefore gives exactly $r$ inequivalent constituents, each once: the powers of a unitary intertwiner for a generator span the commutant, and the $r$th power is scalar. Two restrictions overlap only up to local determinant twisting. Indeed the scalar characters must agree on $T_v[n]$, so their ratio descends through powering to $T_v^n$ and extends to $T_v$. After aligning centers take any nonzero character space in the derived intertwiner space. The converse is immediate.

The local twist rule identifies a preserving translation by following $L_m=1$, so it is a power of the local ratio. At $a$ the ordered interval has length $n$ strictly less than the character order. Its stabilizer under translation is trivial, since it has a unique first point whose predecessor is outside. At $p\in S$ rotation of the lines rotates the bits by the enhancement rule, with no permutation sign. Thus the self-twist group has order $n/|O_p|$, equal to one for an edge. Different marks in this orbit have identical restrictions. At remaining nonsplit places there is no nonidentity preserving translation.

**Split places require a different argument.** Write $h_v$ for the order, possibly infinite, of the unramified local ratio in one projection. The self-twist group has order $h_v$ if $h_v$ is finite and divides $n$, and one otherwise. Indeed an interval counted modulo $h_v$ has constant multiplicity plus a consecutive excess interval of length $n\bmod h_v$. A proper nonempty excess interval has no translational symmetry. The infinite-order case is immediate. This reasoning also proves cyclicity. In particular one must not use nonzero valuation of a single conjugate-prime ratio as a proof that the full character has infinite order locally.

Select the unique spherical restricted constituent at every split place. In fact for the hyperspecial $K_G=GL_n(\mathcal O_v)$ and $K_H=SL_n(\mathcal O_v)$ the $K_H$-fixed space of the given unramified representation has dimension one. Any extra determinant-unit character in it would, after extension to $F_v^\times$, make a ramified determinant twist spherical. This is impossible because the inertias of the original standard parameter are trivial. The trivial character space has dimension one by spherical theory. Thus the spherical vector already lies in a single constituent. This avoids needing finiteness of the set of split places with self-twists.

Choose one restricted constituent at the remaining places, consistently across each orbit, and take the restricted tensor product. An individual tensor so obtained is irreducible: the commutant on each finite tensor block is scalar, and compression to the subspaces with fixed reference tail gives consistent scalars on a dense union. The chosen local embeddings give an isometric tensor embedding in the abstract restriction, since at almost all places they carry the spherical unit vector to the spherical unit vector upstairs. Multiplicity there is one. To see the upper bound, project each factor to the chosen isotypic summand. A copy must lie in the range of every such projection by local slicing, and their intersection is precisely the chosen restricted tensor product, by approximation with finite blocks. This also permits changing finitely many split constituent choices. At unramified nonsplit places the unique member is spherical, and at the selected edge places the restrictions are irreducible. All factors are tempered by bounded parameters and passage to the finite-index subgroup modulo center.

The scalar character upstairs is trivial for every occurring word by cofinite comparison of its pullback by $q$ with $\prod L_j=1$, uniqueness of Hecke characters and Hilbert 90. Even for a nonoccurring list a given nonsplit factor can be put in an occurring list by adding one fresh selected prime with any necessary even compensating label. This keeps all previous nonsplit data fixed. At split places the GL central character is trivial directly. Thus the action of $Z_H$ is trivial throughout, including the zero cases. At $B_0$ use the fixed local choices, in particular the spherical ones when split.

## 4. Actual copies in the automorphic quotient

We record the argument since a local split stabilizer could otherwise invalidate an inference from weak approximation at just the selected primes. Write $[J]=J(F)\backslash J(\mathbb A)$ with invariant probability. Definite groups here are anisotropic. Their automorphic spectrum is discrete and cuspidal. Take continuous finite-level finite-real-type vectors $f,g$ in the selected upstairs copies and average
$$
             P(z)=\int_{[H]} f(hs(z))\overline{g(hs(z))}\,dh .
$$
Rational changes of lift act by measure-preserving conjugation. The average of $P$ over $[T]$ is the ordinary inner product upstairs by invariance under the section and kernel. Its Fourier coefficient at $\eta$ is $\langle f,(\eta\circ\det)g\rangle$. The expansion is finite by the fixed level and real types.

**Eliminating global twists.** If a coefficient is nonzero the two representations agree up to the automorphic determinant twist. At good places the corresponding standard lists therefore agree after translation by $\eta\circ q$. Globally both lists were the same. Uniqueness for isobaric sums of characters (or the pole at one after twisting to test each individual line) gives
$$
                   (\eta\circ q)\{L_j\}=\{L_j\}.
$$
The translation is then a power of $\lambda$, and the interval is finite in an infinite cyclic group. This forces $\eta=1$. In particular, arbitrarily many local split self-twists cannot create a global stabilizer. Fourier inversion at the identity now gives isometry on every admitted copy and orthogonality between different admitted words, since the corresponding upstairs tensors are inequivalent. This proves the lower bound without assuming the identity fibre has positive measure.

**Exhaustion.** The identity fibre in $[G]$ is the embedded compact $[H]$. Extend continuous functions from it, average at finite level and approximate in compact real types by Peter–Weyl. These fixed-level fixed-type spaces are finite dimensional by the finite double coset decomposition. Hence restrictions of the algebraic spectral sum are dense. Restriction extends boundedly on each irreducible upstairs copy separately by the same Fourier formula: the squared norm is bounded by the number of automorphic self-twists times the original squared norm. This number is finite. The center bounds the exponent by $n$, and outside finitely many places spherical representations cannot have ramified self-twists. At split places this follows from unramified GL correspondence. At unramified inert places an unramified principal series twist which remains spherical has unramified inducing support, forcing triviality on $T_v$ by unit Hilbert 90 on a diagonal hyperbolic pair. Pull back by $q$ and use the finite local power quotients and ray class finiteness. Thus any further copy would force an upstairs competitor with local overlap everywhere by projection and local slicing.

Let $\Sigma=\boxplus_i\Pi_i$ denote the competitor's weak GL support once longer strings are excluded. Indeed all good local comparisons are up to scalar by determinant equivalence, and a longer string at a good split place would have eigenvalues of different absolute values. The blocks remaining are distinct unitary cusps. Outside a finite set $D$, cancellation of these scalars gives
$$
 \prod_{i,j}L^D(s,\Pi_i\times(\Pi_j^\vee\otimes\lambda^{-1}))
          =\prod_{r=-m}^{m}\prod_{s'=-m}^{m}L^D(s,\lambda^{r-s'-1}).
$$
The right side has pole order $n-1$ at one. For a nonzero power $\nu$ of $\lambda$ the characters $\nu,\nu^2$ are nontrivial by infinity. The Euler logarithm of $\zeta_E^D(s)^3|L^D(s,\nu)|^4|L^D(s,\nu^2)|$ is nonnegative for real $s>1$ by $3+4\cos x+\cos(2x)\ge0$. A zero at one would contradict Hecke holomorphy and the simple zeta pole.

By [Cogdell, Lecture 4 §4.2, Theorem 4.2, p. 44](https://people.math.osu.edu/cogdell.1/pcmi-www.pdf#page=48), cf. [Brumley, §1](https://arxiv.org/pdf/math/0306052#page=6), a left factor has at most a simple pole at one, requiring $\Pi_i=\Pi_j\otimes\lambda$ up to isomorphism. Omission of finitely many factors cannot increase pole order. The directed graph of these relations has in-degree and out-degree at most one and no cycle, since a cycle would make a nonzero power of $\lambda$ trivial by determinants. With $r_0$ blocks the pole order is therefore at most $r_0-1\le n-1$. Equality forces $n$ lines on one path. Its middle character is trivial on base idèles by the generic odd-rank sign and descends along $q$ to an automorphic character of $T$. Untwist by it, leaving the restrictions of functions unchanged. In the aligned packet the local overlap calculation allows exactly the indicated orbits and no further choices upstairs. Generic multiplicity one, density and the local multiplicity check prove that each specified restricted tensor has multiplicity exactly the number of words in (4).

## 5. Counts, including the even-degree alternative

For edge orbits let $w'=dt+b$. View each letter as the boundary of an edge in the $n$-cycle over $\mathbf F_2$. The two solutions for the edge parity vector are complementary, since the full cycle generates the kernel. If one has weight $r$, the exact count is
$$
 k![z^k]\left((\sinh z)^r(\cosh z)^{n-r}
              +(\sinh z)^{n-r}(\cosh z)^r\right).                \tag{5}
$$
Each position is labeled by its prime. The series prescribe odd or even numbers of uses of each edge. With (3) the target is $t$. For even $m$ pair the marked odd vertices consecutively by paths of length two. For odd $m$ use the wrap edge from $2m$ to 0 and pair the remaining marked even vertices consecutively by such paths. In both cases a solution has $m$ edges. Formula (5) becomes $k![z^k]e^z(\sinh(2z)/2)^m$, giving (1). For $k\ge m$ choose whichever of $m,m+1$ has the right parity and add doubled edges as needed.

If $d$ is even and the auxiliary label is zero, the target is zero and the exact count instead is
$$
           k![z^k]\big((\cosh z)^n+(\sinh z)^n\big).
$$
It is positive for every even $k$ and for odd $k\ge n$. For $n=3$ this is $(3^k+3(-1)^k)/4$, whereas (3) gives $(3^k-(-1)^k)/4$. In particular at one prime the first choice gives zero and the second one. At two primes the answers are three and two. With no auxiliary character and all selected factors killing the roots of unity, (2) must still be checked. For a fixed CM type with $I_\Phi=1$ on $\mu(E)$ the initial compact factors may indeed be trivial if no auxiliary mark is wanted.

## 6. A split torsion example with exact arithmetic

Take $F=\mathbf Q(\sqrt3)$, $E=F(i)=\mathbf Q(\zeta_{12})$, $n=3$. Use both embeddings over the fixed complex embedding of $\mathbf Q(i)$. Then $I_\Phi(\zeta_{12})=\zeta_{12}^{1+5}=-1$. The field has exactly twelve roots of unity, for example by its degree and quadratic subfields. Thus the torsion obstruction is real even though $d$ is even. The Minkowski bound $(4/\pi)^2(4!/4^4)\sqrt{144}<2$ gives class number one.

Choose a prime $a$ over 467. This rational prime is $11\bmod12$, so it splits in $F$ and the chosen prime is inert in $E/F$. Take exponent 78 on the cyclic norm-one residue group of order 468, meaning a faithful character raised to 78. It restricts on $\mu_{12}$ to exponent six and has order six, strictly greater than three. This satisfies the actual auxiliary requirements directly, without needing the sufficient large-size estimate to pick a character.

Let $v$ be the unique prime of $F$ over 7. It splits in $E/F$. With $\delta=\sqrt{-3}$ put
$$
               \alpha=\frac{2+\delta}{2-\delta}=\frac{1+4\delta}{7}.
$$
Its valuations over $v$ are $1,-1$, since $2+\delta$ has norm 7 in $\mathbf Q(\sqrt{-3})$ and the primes there remain inert in $E$ (the rational 7 is inert in $\mathbf Q(i)$). It is a unit at other finite places. Its two CM-type embeddings are inverse, so $I_\Phi(\alpha)=1$. Reduction at $a$ gives order 234, and the exponent-78 character on it has order three. Automorphy now forces $\chi_{0,v}(\alpha)$ to have order three. At $v$ the split local restriction therefore has **three** distinct constituents, including a unique spherical one.

For a concrete selection take one prime each over 71 and 251. They too are $11\bmod12$, and the residue norm-one orders 72 and 252 are divisible by 36. Order-three characters kill the roots of unity and kill $\alpha$, whose reduction orders are respectively 24 and 42. These are exactly the conditions needed with $B=\{v\}$ since $\alpha$ generates the valuation direction and the field has class number one. This explicit choice uses the residue criterion directly. Membership in a particular Chebotarev class is sufficient, not necessary. With $b=t$ each of the three constituents at $v$, holding everything else fixed, gives an adelic tensor of multiplicity **two**. With $b=0$ the corresponding multiplicity is **three**. This illustrates both why a no-splitting assertion would fail and why the local factor of three does not multiply the answer for one tensor.

### Reproducible tests

The first test uses arithmetic in $\mathbf F_p[\delta]/(\delta^2+3)$ at the three inert primes. The second derives the target directly and counts walks without extracting power series.


~~~python
from math import gcd, isqrt, comb
from collections import Counter

def order(p):
    assert p%12==11 and all(p%j for j in range(2,isqrt(p)+1))
    inv=pow(7,-1,p)
    x,y=1,0
    for j in range(1,p+2):
        x,y=(x-12*y)*inv%p,(4*x+y)*inv%p
        if (x,y)==(1,0):
            return j
assert [order(p) for p in (467,71,251)]==[234,24,42]
assert 468//gcd(468,78)==6 and 234//gcd(234,78)==3
for p in (71,251):
    assert (p+1)%36==0 and ((p+1)//3)%order(p)==0

for n in range(3,14,2):
    m=n//2
    t=sum(1<<j for j in range(n) if (j+m)%2)
    f=Counter({0:1})
    for k in range(12):
        assert f[t]*4**m==sum((-1)**j*comb(m,j)*(n-4*j)**k
                               for j in range(m+1))
        if n==3:
            assert f[0]*4==3**k+3*(-1)**k
        g=Counter()
        for state,count in f.items():
            for j in range(n):
                g[state^(1<<j)^(1<<((j+1)%n))]+=count
        f=g
~~~
