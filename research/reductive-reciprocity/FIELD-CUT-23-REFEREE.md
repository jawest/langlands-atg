# A single tame prime for definite unitary groups in every rank

A referee note on [FIELD-CUT-ONE-PRIME-23, revision 35365b6](https://github.com/jawest/langlands-atg/blob/35365b68c9436f270f6d5f28aefd43e8ae2cac14/research/reductive-reciprocity/FIELD-CUT-ONE-PRIME-23.md).

**Review draft.** The odd-rank theorem, its minimum and its counts stand. The same prime works in every even rank. Two changes matter. First, away from the selected prime one must fix the hyperspecial class to count one tensor per successful list in even rank. Second, in the self-dual lattice normalization the even-rank target has an extra **constant one**. This shifts the selected local member but does not change the collision test. The sharp minimum is 23 for every $n\ge3$ and 11 for $n=1,2$.

## 1. Precise statement

Let $F=\mathbf Q(\sqrt3)$, $E=F(i)=\mathbf Q(\zeta_{12})$, $G=U_{E/F}(I_n)$, $n\ge1$. Write $c$ for complex conjugation, $\omega=\omega_{E/F}$, and orient the two embeddings of E by $\zeta=\zeta_{12}\mapsto\zeta,\zeta^5$. Put $b=0$ for odd n and $b=1$ for even n. Fix either one place $v\mid23$. Use the stabilizers of the standard self-dual lattices at the other finite places.

**Theorem.** Add $\rho_j=(n+1-2j)/2$ to each of two arbitrary dominant integral compact highest weights, obtaining strictly decreasing lists A and B. For any permutation p of the positions there are distinct unitary Hecke characters $\chi_j$ of E such that

* $\chi_j|_{\mathbf A_F^\times}=\omega^b$, and the two complex angular exponents in powers of $z/|z|$ are $2A_j,2B_{p(j)}$.
* They are unramified off v at finite places, and of conductor exponent at most one over v.
* Their sum is a generic elliptic parameter with a cuspidal member on this G of the prescribed weights and with the fixed hyperspecial invariants off v. This member has multiplicity one.

More exactly, for **any** list with these restrictions and at most one exceptional inert place v, even of higher conductor, put
$$
 d_j=(j-1)+(p(j)-1)\pmod2,\qquad t_j=d_j+b .
$$
There is exactly one such tensor with the specified hyperspecial condition if
$$
           \chi_{j,v}=\chi_{k,v}\quad\Longrightarrow\quad d_j=d_k,
 \tag{1}
$$
and zero otherwise. Its label over v in §3 is $t_j$ on the block containing j. The odd-rank count also holds without the imposed hyperspecial condition off v. In even rank, dropping that condition entirely gives countably infinitely many tensors for each successful list. The theorem bounds the conductor of the inducing characters. It does not assert invariants of any specified depth for the selected member at v.

The only spectral reliance is on the generic packet theorem and its local inputs below, at the level of their stated results. No general GL reciprocity conjecture is needed. Rank one follows by class field theory and the torus calculation alone.

## 2. The common character and the global restriction

The absolute discriminants of F and E are 12 and 144, so the quadratic extension is unramified at all finite places. The Minkowski bounds $\sqrt{12}/2$ and $18/\pi^2$ give class number one in both fields. The fundamental unit $2+\sqrt3$ generates the totally positive units (the negative Pell equation is impossible modulo 3, and $2+\sqrt3$ is the least unit greater than one of norm one). It is the relative norm of $1+\zeta$. The norm-one units of E are exactly $\mu_{12}$ by Kronecker and the roots of unity in this cyclotomic field. Thus $\zeta,1+\zeta$ generate all E-units.

There exists a unitary Hecke character $\mu$, unramified at all finite places, with complex angular exponents $(23,5)$. Indeed on the two unit generators the angular phases are respectively
$$
        \exp(2\pi i(23+5\cdot5)/12),\qquad
        \exp(2\pi i(23+5\cdot5)/24),
$$
both one. For the second use that the arguments of $1+\zeta,1+\zeta^5$ are $\pi/12,5\pi/12$. Define the finite part on a fractional ideal by inverse infinity evaluation on any generator. On base idèles the restriction has the two real signs of $\omega$, and the ratio to $\omega$ is everywhere finite-unramified and trivial at infinity. It is trivial by the ordinary class number of F. In particular at **every** inert place the common character takes the value $-1$ on a common uniformizer. The naïve equal angular pair $(1,1)$ fails on the units.

Set
$$
          A'_j=A_j-23b/2,\qquad B'_k=B_k-5b/2 .
$$
These are integers. Every desired character has the unique form
$$
      \chi_j=\mu^b\cdot\big(\nu_j\circ(x\mapsto x/x^c)\big),
 \tag{2}
$$
where $\nu_j$ is a character of $D=U(1)$ of real weights $(A'_j,B'_{p(j)})$. Indeed the quotient is trivial on the base, and Hilbert 90 gives the assertion on rational points and on idèles. Local unit lifts exist almost everywhere. At an inert place the map on units is onto since a lift may be divided by a base uniformizer power. It is onto on each positive principal congruence group too. If a unit lift has quotient one modulo $\varpi^s$, its reduction is invariant and hence a base unit modulo $\varpi^s$ by unramified descent. Divide by a lift of that base unit. Thus the conductors in (2) agree, including at residue characteristics 2 and 3. At split places the map is just a ratio.

The class group of D for its finite maximal compacts is trivial. In fact norm-one fractional ideals are $J/J^c$ by selecting one prime from each split pair and J is principal. Hence compact and real data extend uniquely precisely when they annihilate $\mu_{12}$. The finite character over v must take $\zeta$ to $\zeta^{r_j}$, with
$$
                      r_j=-A'_j-5B'_{p(j)}\pmod {12}.
 \tag{3}
$$
Equivalently use $-A_j-5B_{p(j)}$, since the correction is $24b$. No extra unit relation on D remains. Checking only the roots of unity **before** removing the common character would miss the $1+\zeta$ relation on E.

## 3. The labels, including the even-rank offset

Use [Chen–Zou, JEMS 27, §§2.1–2.3, (2.5), Theorem 2.6, pp. 4775–80](https://ems.press/content/serial-article-files/51452?nt=1#page=7), Cases $U_1,U_0$ for odd and even rank respectively. Their theorem includes multiplicity one and the trivial generic global character. See also [Mok, Theorems 2.5.1 and 2.5.4](https://arxiv.org/pdf/1206.0882#page=32) for the quasi-split inputs. The forms give a global pure twist by the isometry torsor. The signed determinant relative to the quasi-split form is a unit norm at every inert finite place. At infinity the form is positive compact at both places. The lines are CSD by (2), with sign $(-1)^{n-1}$ by their base restrictions, and distinct globally by regularity. Thus all blocks are of the required parity with Arthur length one. Compactness at infinity excludes rational isotropy, hence the discrete occurrences are cuspidal. These applications rely on the cited classification and its endoscopic inputs, without a new verification of stabilization.

### 3.1. A coherent Whittaker choice

For odd n the datum is unique. For even n use the following global choice so the **finite** normalization is unramified. Take $\delta=i$ and the additive character obtained from the rational trace character by scaling by $(2\sqrt3)^{-1}$. Its finite base conductors are zero since $(2\sqrt3)$ is the different. In [Chen–Zou §3.5, Case $U_0$, pp. 4787–88](https://ems.press/content/serial-article-files/51452?nt=1#page=19), the last simple root on the trace-zero line $iF_v$ has functional
$$
                 ix\longmapsto \tfrac12\mathrm{Tr}(i\cdot ix)=-x .
$$
This is primitive on the integral root lattice even above 2. The other simple-root coordinates over E can be scaled independently by the diagonal torus keeping the last coordinate fixed (successively choose the ratios of adjacent diagonal entries). In particular the half-trace on those coordinates need not be primitive as written at 2. The datum has a representative with unit conductors on all simple roots. Equivalently use the norm-orbit classification in [Chen–Zou, local paper, §2.3 and Proposition 7.3.1](https://arxiv.org/pdf/2008.01771#page=30). This is the unramified datum for the hyperbolic integral model. The integral lattice for $I_{2m}$ is indeed hyperbolic at inert places. In each pair take an isotropic primitive vector $(1,u)$ with $N(u)=-1$, pair it with a vector having pairing one, and make the latter isotropic by subtracting a multiple of the first using integral trace surjectivity. This includes 2. The odd lattice has the additional unit line.

The local label zero for an unramified parameter is the spherical member for this distinguished hyperspecial. See [KMSW, Proposition 1.5.2(4)–(5)](https://arxiv.org/pdf/1409.3731#page=78) specifying the subgroup in the quasi-split theorem, or Mok Theorem 2.5.1(a,b) with the unramified normalization. Here the identification with the local quasi-split form is by an isometry, unique up to its rational unitary group. The use of KMSW here is for the explicit statement of the quasi-split convention only.

At the two real places $i$ has the same orientation but $(2\sqrt3)^{-1}$ has **opposite signs**. Thus for even n the two data correspond to opposite real Whittaker choices. See [Ichino §§5.2–5.3.1](https://arxiv.org/pdf/2002.09148#page=12) for the half-trace and orientation dictionary and [Atobe, Appendix A.3 and Theorem A.4, pp. 40–45](https://arxiv.org/pdf/1610.07794#page=45). The real positive compact type has ordered signs $(-1)^{j-1}$ for one choice and their negatives for the other. Hence the product on global line j is $(-1)^{d_j+b}$. In odd rank there is no opposite choice and one gets $(-1)^{d_j}$. In both cases the total exponent sum is even. The real Harish-Chandra shift gives exactly the weights in §1.

A useful independent normalization check takes the unscaled trace character. The real choices then agree, but among finite inert places the base different has odd valuation precisely above 3 (valuation two above 2). Changing the even-rank Whittaker class by a nonnorm twists the local character by $(-1)^{\dim\phi^a}$ on a component a, by [Chen–Zou, Proposition 7.3.1, p. 30](https://arxiv.org/pdf/2008.01771#page=30). Each line flip has dimension one. Moving this finite shift to the real side gives the same constant one. Using identical real choices **and** trivial labels for the standard spherical members everywhere away from v without this correction would exchange the two possible even-rank answers.

### 3.2. Localization and the count for a fixed list

At each inert place the characters are determined by unit restrictions since their common uniformizer value is $(-1)^b$. Partition the indices into equality classes C there. The component group has a determinant bit from $O_{|C|}$ for each C, even in even rank since each line has the required conjugate sign. The scalar element is $(|C|\bmod2)_C$. A global line flip maps to one reflection in its block. The local quasi-split labels pull back bijectively to the even-sum vectors constant within each block. This follows from the tempered packet bijection and determinant description, also [Chen–Zou, local §§2.2 and 2.5](https://arxiv.org/pdf/2008.01771#page=3). Split places have only the GL member.

Off v each inert place has one block. In odd rank only zero survives the scalar condition. In even rank the scalar is zero in this component group, so **both** zero and the all-ones vector survive. The fixed hyperspecial condition chooses zero. Consequently at v one must and can realize exactly t when (1) holds, by the generic multiplicity theorem. There is no kernel in the pullback since every block contains a global index. In even rank without the off-v condition one may change any finite set of outside inert labels, toggling the required label at v by their parity times the all-ones vector. This preserves (1), and all restricted tensors arise this way. In particular imposing only unramified inducing characters is weaker than imposing the fixed hyperspecial condition. Different lists, indexed by the strictly decreasing first weights, give different tensors by uniqueness of isobaric support at good places.

## 4. Sharpness and exact counts

The prime 23 splits in F and is inert in $\mathbf Q(i)$. At the selected place the residue norm-one group is cyclic of order 24. The reduction of $\mu_{12}$ has order 12. Take a generator g with $g^2=\bar\zeta$, possible since either square root has order 24. Send g to
$$
              \exp(2\pi i([r_j]_{0,\ldots,11}+12t_j)/24).
$$
This has restriction (3), and equality forces equality of the required bits. Replacing t by d in this **construction of the lines** also works, since the two choices just interchange the colors within each residue in even rank. The actual local label is still t. This proves the existence assertion.

**Minimum.** Take both corrected lists $A',B'$ strictly decreasing multiples of 12 and exchange positions 1 and 2. These come from integral dominant highest weights. For $n\ge3$ the vector d is nonconstant. At a split place there is no correction and all remaining inert contributions would be constant. At inert places of residue characteristic prime to 6, reduction embeds $\mu_{12}$, so $12\mid q+1$, with $q=Nv$. Below 23 this leaves 11, where the required residue uniquely determines the entire tame character. At 2 and 3 the residue norm-one groups have orders 3 and 4, respectively, and the roots of unity map onto each. All the prescribed residues are zero, forcing all local characters to coincide. This violates (1). The argument even rules out corrections from unrestricted extra scalar-block labels.

For $n=1,2$ every d is constant. Either place over 11 is inert in E/F, and its norm-one residue group is exactly the reduction of $\mu_{12}$. Thus all residues can be prescribed and (1) always holds. The only smaller residue norms in F are 2 and 3, since 5 and 7 are inert in F. A corrected list with one residue 1 (take its first $A'$ entry congruent to $-1$ and all $B'$ entries zero modulo 12) cannot be realized by a tame character at either smaller place. This proves the two exceptions.

**Higher conductor, including the small primes.** At an inert place put $D_s=\{z\in D(F_v):z\equiv1\bmod\varpi^s\}$, $s\ge1$. Put $M=(q+1)q^{s-1}$, $h_s=|\mathrm{im}(\mu_{12}\to D(F_v)/D_s)|$. The group has order M by the unit quotient in §2. A necessary and sufficient test for each residue is $12/h_s\mid r_j$. Each feasible character on the image has $a=M/h_s$ extensions by finite abelian duality. For primes away from 6, $h_s=12$. At the two small places the exact values are

| place | $h_1$ | $h_2$ | $h_3$ | $h_{s\ge4}$ | first universal s for $n\ge3$ |
|---|---:|---:|---:|---:|---:|
| 2 | 3 | 6 | 12 | 12 | 4 |
| 3 | 4 | 12 | 12 | 12 | 3 |

Indeed at 2 the normalized valuations of $i-1,-1-1$ are 1 and 2, and at 3 that of $\zeta_3-1$ is 1. The prime-to-residue-characteristic roots inject at level one. Universality needs $h_s=12$ by the residue 1 test and for $n\ge3$ also $a\ge2$ by the transposition test. These conditions suffice by choosing two extensions for each residue. Thus at 2 and 3 the first universal depths for ranks 1 and 2 are 3 and 2, respectively. At 11 rank at least three needs exponent two. The tame minimum is a residue-norm statement, not a minimum over all possible conductor ideals.

**Enumeration.** With feasible residues let $u_r,w_r$ count the two bit values of d in each residue. Among the $a^n$ lists the number of successful tensors with the fixed off-v condition is
$$
 \prod_{r\bmod12}\sum_{k=0}^{\min(a,u_r)}
             {u_r\brace k}\,(a)_k\,(a-k)^{w_r},
 \qquad 0^0=1.
$$
Partition the first bit class by equality of its extensions, assign distinct extensions to the resulting k blocks, then independently avoid those k values on each opposite-bit index. This proves the expression and shows explicitly why complementing all bits changes no count. If any residue is infeasible the count is zero. For feasible data the rejected fraction is at most $\sum_r u_rw_r/a\le\lfloor n^2/4\rfloor/a$ by the union bound. At 23 with $s=1$, a mixed residue contributes two and any unmixed residue contributes $2^{u_r+w_r}$.

For corrected lists all divisible by 12 there is a single residue. Write
$$
 P=\lceil n/2\rceil!\lfloor n/2\rfloor!,\qquad
 C=(1+{\bf1}_{2\mid n})P .
$$
There are P parity-preserving matchings. In even rank another P reverse parity everywhere. These are exactly the constant-d matchings. Consequently the total at 23 over all p is
$$
                    2^n C+2(n!-C).
$$
The candidate count is $2^n n!$. Distinct matchings cannot merge because each shifted list is regular.

| n | successful | candidates |
|---:|---:|---:|
| 1 | 2 | 2 |
| 2 | 8 | 8 |
| 3 | 24 | 48 |
| 4 | 160 | 384 |
| 5 | 600 | 3840 |
| 6 | 5904 | 46080 |
| 7 | 28224 | 645120 |
| 8 | 373248 | 10321920 |
| 9 | 2194560 | 185794560 |

## 5. Arithmetic normalization in all ranks

Use the C-group in [Buzzard–Gee, Definition 5.3.2, Proposition 5.3.3 and the conventions of 5.3.4, pp. 32–34](https://arxiv.org/pdf/1009.0785#page=32). Only the group and normalization are used. We construct the sections directly. Fix any coefficient prime $\ell$, an identification $\overline{\mathbf Q}_\ell\simeq\mathbf C$, geometric reciprocity, and cyclotomic e corresponding to $h=|\cdot|_E$. Put $k=1-n,\ \epsilon=(-1)^{n-1}$. For the signed antidiagonal $\Phi^t=\epsilon\Phi$ use $\theta(u)=\Phi u^{-t}\Phi^{-1}$. The connected C-dual is
$$
 (GL_n\times\mathbf G_m)/\langle(\epsilon I,-1)\rangle,\qquad
 [g,z]\longmapsto (g z^k,z^2)=(u,a).
$$
This is an isomorphism onto the product as an algebraic group, since the displayed surjection has exactly the displayed kernel. The Galois action outside $\Gamma_E$ in these coordinates is $(u,a)\mapsto(a^k\theta(u),a)$. The second coordinate is the C-group norm.

Let R be the diagonal sum of the algebraic avatars of $\chi_j h^{k/2}$. The exponents of the first complex monomial are $A_j+k/2,-A_j+k/2$, both integers, and similarly over the other embedding. Thus algebraic class field theory applies, including in even rank (see [Johansson, Theorem 9](https://arxiv.org/pdf/1307.6478#page=7) with reciprocity conventions converted). These are geometric lines. For $\mathrm{HT}(e)=-1$ the first labelled weights are $-A_j-k/2$. The ordinary angular data are recovered after removing the common shift. For $g\in\Gamma_E$ one has $R(cgc^{-1})=e(g)^kR(g)^{-t}$. With c an order-two complex conjugation define the section by
$$
 g\longmapsto ((R(g),e(g)),g),\qquad
 c\longmapsto ((\Phi^{-1},-1),c).
$$
Indeed the conjugation relation is the one just checked and the square on the first coordinate is $(-1)^k\Phi^{-1}\theta(\Phi^{-1})=I$. The projection is cyclotomic. No global square root of e was chosen.

At finite places, take the WD of each algebraic character, using potentially semistable comparison above $\ell$, and undo the shift by $h_w^{-k/2}$ over $\mathbf C$. The rank-one comparison gives precisely $\chi_{j,w}$ with zero N. In particular conductor here refers to smooth characters or WD, not raw inertia of a de Rham representation at $\ell$. At split places this proves the standard comparison in the chosen projection. At inert places the restriction also determines the conjugacy class of the parameter extending it. To see this explicitly, untwist the C-norm on the Weil group by $|\cdot|^{1/2}$ in the original quotient coordinates. This gives an L-parameter and the stated restricted sum. For a lift s of the local nonidentity coset, its matrix X must satisfy $X\theta(X)=R_0(s^2)$ for this untwisted sum $R_0$. Put $H=X\Phi$. Since each line is individually conjugate-inverse, H is block diagonal by equality of characters. On each block $R_0(s^2)=\epsilon I$ by transfer of local reciprocity (the class of s transfers to $s^2$, and the base restriction is $\omega^b$). The square relation becomes $\epsilon H H^{-t}=\epsilon I$, hence H is symmetric. All invertible symmetric forms on each multiplicity space are congruent. This proves uniqueness, including for the unramified inert Satake comparison. The same computation at real Weil j uses $j^2=-1$ and the angular parity. The actual real weights are read from the labelled algebraic exponents, not from an involution alone. The section specifies a parameter, while §3 chooses representation labels.

For odd rank one can equally take ordinary L-sections with the unshifted lines, replacing k by zero and suppressing the second coordinate. In even rank the unshifted unitary lines have half-integral algebraic powers. A direct ordinary polarized extension of a sum of distinct individually conjugate-inverse geometric lines with the even pinned involution would require a nondegenerate alternating form on each single line, impossible. The C-coordinate accounts for precisely this sign and shift.

## 6. Reproducible checks

The code verifies the odd table, its even extension, collision counts by independent enumeration and the small-prime reduction orders. For the last check use $\mathcal O_E=\mathbf Z[Z]/(Z^4-Z^2+1)$, and the fact that locally $\varpi^2$ generates the rational prime ideal at 2 and 3. For odd depth $2a+1$, first divide by the rational prime to power a and then reduce at the unique prime by $Z^2+Z+1$ at 2 and $Z^2+1$ at 3.

~~~python
from itertools import permutations, product
from math import factorial as f, prod

def good(p,x):
    d=[(j+k)%2 for j,k in enumerate(p)]
    return all(len({d[j] for j in range(len(x)) if x[j]==v})<=1 for v in set(x))

for n in range(1,10):
    C=(1+(n%2==0))*f((n+1)//2)*f(n//2)
    total=2**n*C+2*(f(n)-C)
    if n<=7:
        assert total==sum(good(p,x) for p in permutations(range(n))
                          for x in product(range(2),repeat=n))
    if n%2 and n>=3:
        assert total=={3:24,5:600,7:28224,9:2194560}[n]
    print(n,total,2**n*f(n))

def stir(u,k):
    if k<0 or k>u: return 0
    if not u: return int(k==0)
    return k*stir(u-1,k)+stir(u-1,k-1)

for a,u,w in product(range(1,5),range(4),range(4)):
    count=sum(stir(u,k)*prod(range(a-k+1,a+1))*(a-k)**w
              for k in range(min(a,u)+1))
    assert count==sum(set(x[:u]).isdisjoint(x[u:])
                      for x in product(range(a),repeat=u+w))

def order(p,s):
    a,b,c,d=1,0,0,0
    for j in range(1,13):
        a,b,c,d=-d,a,b+d,c
        t=p**(s//2)
        if any(m%t for m in (a-1,b,c,d)): continue
        if s%2==0: return j
        A,B,C,D=[m//t for m in (a-1,b,c,d)]
        r=(A-C+D,B-C) if p==2 else (A-C,B-D)
        if all(m%p==0 for m in r): return j
assert [order(2,s) for s in range(1,5)]==[3,6,12,12]
assert [order(3,s) for s in range(1,5)]==[4,12,12,12]
assert (23+5*5)%24==0
print("passed")
~~~

These finite checks do not prove the packet or Whittaker theorems. The conductor and matching results concern these line parameters on the specified form only.
