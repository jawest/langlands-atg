# Beyond the pinned member for native signed symmetric groups in split E₈

## Result and scope

For the precise unramified maps and the original split-prime markers of [Native nonabelian images][N] and [Seven letters][S], **the whole bounded tuple has no other local labels**. In particular a global symmetry group of order 64 can coexist with trivial component groups at every place.

Change the finite torus character, keeping the same field, angular data and finite-unramified Weyl projection. At each of $m\ge1$ chosen places the new construction gives $2^a$ actual local labels in the ordinary packet formalism of XXII. For the entire resulting tuple the count of distinct tensors of discrete multiplicity one is
$$
 \boxed{2^{a(m-1)+\delta}},\qquad
 a=8-b(k-1),\qquad \delta=\begin{cases}0&k\text{ odd},\\1&k\text{ even}.\end{cases}
$$
Every remaining tensor has discrete multiplicity zero. Exactly one of the occurring tensors is pinned. Here $k=3,4,5,6,7$ with one permutation block, or $k=3$ with two simultaneous blocks ($b=2$).

| Base field | Block | Marked rational primes, one place each | Candidate tensors | Occurring | Occurring beyond pinned |
|---|---|---|---:|---:|---:|
| $\mathbf Q(\sqrt{-687})$ | single triple | 1553 | 64 | 1 | 0 |
| $\mathbf Q(\sqrt{-687})$ | single triple | 1553, 7547 | 4096 | 64 | 63 |
| $\mathbf Q(\sqrt{-5871})$ | single quadruple | 9689 | 32 | 2 | 1 |

The entries with different markings refer to different tuples. Each row counts within one tuple. The arithmetic constructions, centralizers and restriction maps below are independent of XXII. All assertions interpreting labels as representations or computing automorphic multiplicities are **conditional** on the specified local and global results of XXII (X) and its inputs. I have not verified those manuscripts. No general exceptional unit-weight conjecture is used.

## 1. Setup and the global symmetry

Take $D=229,1957,38569,517732482089,34554953$ respectively. Write $R$ for the totally real splitting field of the corresponding polynomial in the following list, in degree order.
$$
 t^3-4t+1,\quad t^4-4t^2-t+1,\quad
 \prod_{j=0}^4(t+j)+1,\quad(t-3)\prod_{j=0}^4(t+j)+1,\quad
 t^7-8t^5+19t^3-12t-1.
$$
Use the squarefree discriminant and irreducibility checks of [N §§1,6][N] and [S §1][S]. In the two numerical fields one can just use reduction modulo 3 and 2 respectively, alternating signs at $-3,0,1,2$ and $-2,-1,0,1,3$, and discriminants $229$ and $19\cdot103$. Squarefree discriminant gives transposition inertia at the ramified primes. Their conjugates generate by Minkowski, hence give $S_k$ by transitivity. Put
$$
 F=\mathbf Q(\sqrt{-3D}),\qquad M=R(\sqrt{-3}),\qquad
 J=\mathbf Q(\sqrt D,\sqrt{-3}).
$$
Then $M/F$ is the graph of sign in $S_k\times C_2$, unramified everywhere finite since the two sets of absolute inertia inject into the quotient for $F$. The sign character $\chi$ cuts out $J/F$.

Use the compact torus $T=\mathbf R^8/\Lambda$ in complex $E_8$, with $\Lambda=D_8+\mathbf Z(1,\ldots,1)/2$ and $D_8$ the even-sum integer lattice. We use the same letter for the algebraic torus when taking complex centralizers. The action $\rho$ permutes each of $b$ blocks of size $k$ simultaneously, leaving the other positions in place, then multiplies all eight coordinates by sign. Let $X$ be the subspace of blockwise constant coordinates (dimension $a$), and $Z$ its image torus. The orthogonal roots to $X$ are exactly the within-block differences. Indeed at least one coordinate is free outside the blocks, excluding every half-root.

For clarity recall the Weil construction. Lift the permutations through the difference-root $\mathrm{SU}(7)$, correcting determinant on coordinate seven for $bk\le6$, and multiplying the seven-letter matrix by sign for $k=7$. Compose on odd elements with compact Chevalley inversion chosen to act as complex conjugation on this subgroup. This is possible by adjusting the six simple-root phases by the torus. The representative squares to one by trivial center and commutes with the real matrices. This gives a section $\sigma$ on the indicated subgroup. Let $v=(2,4,8,16,32,64,128,256)$. On $M$ take a finite-unramified Hecke character $\theta$ of type $(z/\bar z)^l$ at one complex place and trivial at the others, where $l>0$ is divisible by $|\mu(M)|$. The CM unit ratio is a root of unity, so the inverse angular prescription on principal ideals extends by divisibility of the circle.

In additive circle notation, for cosets $i$ of $W_M$ in $W_F$ write $ws_i=s_{\bar w i}u_i(w)$ and take
$$
 q(w)=f(w)\sigma(\bar w),\qquad
 f(w)=\sum_i \rho(\bar w i)v\,\theta(u_i(w)).
$$
The crossed law follows by multiplying the coset equations. We also use this construction additively for $J/F$ and a vector in $\Lambda\cap X$, since $A_k$ fixes that vector. Finite-order additions preserve the connected closure. Its Lie algebra is spanned by the orbit of $v$, by the archimedean circles and finiteness of ray class groups on annihilating characters. Regularity follows from distinct entries and $256>254$. Thus the connected closure has centralizer $T$. The full global centralizer is
$$
 A=T^{S_k}=Z[2]\simeq(\mathbf Z/2)^a .
$$
Indeed three-cycles give coordinate differences in $\Lambda$ with a zero coordinate, hence integral, forcing equality modulo integers within each block. Correct parity on an unused coordinate. This gives $T^{A_k}=Z$, and odd permutations invert it. In particular the whole action is elliptic.

## 2. Why the original markers have no other labels

At an unramified finite place the centralizer of semisimple Frobenius in simply connected $E_8$ is connected. At the complex place the regular circle has torus centralizer. We use the connected centralizer theorem for semisimple elements in simply connected groups (R. Steinberg, [*Endomorphisms of linear algebraic groups*, §8](https://doi.org/10.1090/memo/0080)).

For the original one-sided marker the rational prime splits completely in $J$, and inertia is generated by $d/2$ in additive notation for the root $d=e_7-e_8$ or, for seven letters, $d=(1,\ldots,1)/2$. Its connected centralizer is
$$
 H=(E_{7,\mathrm{sc}}\times\mathrm{SL}_2)/\langle(-1,-1)\rangle .
$$
The roots are those perpendicular to $d$ and $\pm d$. The root lattice of this product has determinant four and index two in $\Lambda$, and each factor lattice is primitive in its span (for $E_7$ use the perpendicular lattice to the primitive root in the unimodular lattice). This gives the diagonal kernel.

Frobenius $g$ lies in $H$. A lift $(g_7,g_2)$ has connected centralizer upstairs, so a second component downstairs requires $g_2$ conjugate to $-g_2$, in particular trace zero. This is impossible here. The Frobenius permutation is even, hence fixes $d$ and acts on the $d$-root line by a scalar. That scalar has infinite order. To check this, take a residue-degree power landing in $W_M$. On $W_M$ the root character is the product of the conjugates of $\theta$ with exponents $(d,\rho(i)v)=\chi(i)(d,v)$, up to a finite character. The integer $(d,v)$ is nonzero. For a prime $\mathfrak P$ of $M$ over the chosen place, write $\mathfrak P^n=(\alpha)$. In the angular formula for this product on $(\alpha)$, the translates of $\alpha$ contributing at the chosen prime (after identifying the selected complex embedding) are indexed by a coset of its decomposition subgroup. All have the same sign, since the prime splits in $J$. The CM conjugates lie over the other prime of $F$ because the rational prime splits there. Thus the resulting fractional ideal has a nonzero valuation, of absolute value $nl|(d,v)|$ times the decomposition group order. Finite characters cannot cancel it. This proves the assertion even if the prime does not split completely in $M$. Trace zero in $\mathrm{SL}_2$ would give scalar $-1$ on the root line. Consequently $Z_H(g)$ is connected.

This extra test matters. Connectedness of an inertia centralizer alone does not imply connectedness after imposing Frobenius.

## 3. Replacing the marker

For the search it suffices that $M\cap\mathbf Q(\zeta_\ell)=\mathbf Q$. This holds if $\ell$ is unramified in $M$, but that stronger condition is **not** required. In the quartic row $\ell=19$ divides $1957=19\cdot103$. The intersection is abelian, hence contained in the biquadratic $J$ by abelianization of $S_4\times C_2$. None of its three quadratic fields has discriminant supported at 19, so disjointness still holds. The direct residue and Frobenius checks at 9689 also stand on their own. See [Arithmetic inverse, §2](FIELD-CUT-E8-EVEN-INVERSE.md#2-algebraic-choices-and-a-correction-to-the-prime-hypothesis).

Choose $u\in X\cap\Lambda$ whose only orthogonal roots are the within-block differences, possible by avoiding finitely many proper hyperplanes. Choose a prime $\ell$ greater than every absolute root pairing with $u$, prime to $6|\mu(J)|$ and such that $M\cap\mathbf Q(\zeta_\ell)=\mathbf Q$. Take rational primes $p$ with Frobenius in $M/\mathbf Q$ a transposition together with the nontrivial imaginary flip, and $p\equiv-1\bmod\ell$. Chebotarev applies because $\mathbf Q(\zeta_\ell)$ is totally ramified at $\ell$ and disjoint from $M$. Such $p$ split in $F$ and each chosen place $v_p$ is inert in $J/F$. Avoid the finite ramified set.

On the residue field $\mathbf F_{p^2}$ of the unique prime of $J$ above $v_p$, choose a character of order $\ell$. It kills $\mathbf F_p^\times$. We must additionally ensure it kills **all global units**. Frobenius here changes both $\sqrt D$ and $\sqrt{-3}$, whereas CM conjugation fixes $\sqrt D$, so the latter does not act on this residue field as Frobenius. Impose the following additional prime condition. Adjoin to $M(\mu_\ell)$ the $\ell$th roots of generators of the units of $J$ and all conjugates of those generators. This gives a finite Galois extension over $\mathbf Q$ with $\ell$-group kernel over $M(\mu_\ell)$. Our desired involution in the quotient has a lift of order two: take an odd power of any lift to remove its odd part. Chebotarev applied to that class gives infinitely many $p$ satisfying all the earlier conditions. The radicals reduce into $\mathbf F_{p^2}$, so the units are $\ell$th powers there. This last residue condition alone suffices and is tested directly for the primes below. Extend by the ray class sequence to a finite Hecke character of $J$ ramified only at this prime. Its global order need not be $\ell$. Add its induced cocycle in direction $u$ as in §1. On local inertia the two terms subtract conjugate values, multiplying the residue character by $1-p\equiv2\bmod\ell$. Thus inertia generates $\langle u/\ell\rangle$. No conjugate prime is marked. Repeat independently at distinct rational primes, allowing different $\ell$.

The Weyl projection stays unramified. The full map is native since inertia at conjugate primes differs. Even the adjoint exterior cannot be invariant under conjugation of $F$. Restrict to $W_M$ by residue-degree powering. The adjoints there are sums of Hecke characters determined by almost all Euler factors by prime orthogonality (Hecke nonvanishing at one for nontrivial unitary ratios). Their inertia actions differ because $M/F$ is unramified and the adjoint is faithful.

## 4. The actual local component map

At a new marked place let $H=Z_{E_8}(u/\ell)$. It is connected by Steinberg, and its roots are precisely the within-block differences by the size of $\ell$. Hence it is the Levi centralizing $X$. Put
$$
 L=H_{\rm der}=\mathrm{SL}_k^b,\qquad Q=H/L=Z/C,\qquad C=Z\cap L=\mu_k^b .
$$
Indeed the within-block sum-zero cocharacter lattice is exactly the integral difference lattice since an unused coordinate is zero. Thus the derived factors are simply connected. The root lattice of the subsystem is primitive also in the character lattice by self-duality, so the center is connected, and is $Z$. These facts give the displayed quotient.

Let $g$ be the image of a Frobenius lift and $\tau=\mathrm{Ad}(g)$ on $H$. Then $\tau$ is inversion on $Z$. On each $\mathrm{SL}_k$ factor it acts by
$$
 \tau(d)=B d^{-t} B^{-1}
$$
with $B$ monomial of transposition permutation. This follows from the action on the diagonal Cartan, since an automorphism fixing that Cartan pointwise is diagonal inner. There is no factor permutation. Other torus characters, including the unramified parts of the added characters, can change the diagonal entries of $B$. The argument needs no prescription on them.

**Claim.** The actual local centralizer is $H^\tau$, and projection gives an exact sequence
$$
 1\longrightarrow L^\tau\longrightarrow H^\tau
 \longrightarrow Q[2]\longrightarrow1
$$
with connected kernel. In particular $A_v=\pi_0 Z_{E_8}(q_v)=Q[2]$, and the global map is the canonical $Z[2]\to (Z/C)[2]$.

Indeed inertia and Frobenius suffice since the Deligne action is trivial. For surjectivity lift an element of $Q[2]$ to $z\in Z$ with $z^2\in C$. We need $\tau(d)=z^2d$ in $L$ to make $zd$ fixed. In each factor write $z^2=cI$. A scalar square root of $c^{-1}$ gives a diagonal solution with determinant $\pm1$ since $c^k=1$. Correct a negative determinant by a minus sign at a fixed letter of the transposition, possible since $k\ge3$. This explains the choice of Frobenius.

For connectedness the equation in a factor is $d B d^t=B$ with determinant one. Transpose to the usual isometry convention. The asymmetry $B^{-1}B^t$ is diagonal and isometries commute with it. The form pairs eigenvalues only with reciprocals, by $B^t=B(B^{-1}B^t)$ and transposition. Each reciprocal pair away from $\pm1$ gives a general linear factor with total determinant one. The $-1$ part is symplectic and the $+1$ part orthogonal. The determinant restriction cuts the latter to the connected special orthogonal group. This includes coincident eigenvalues and proves the claim without any generic Frobenius assumption on the toral entries.

It follows that the kernel of $A\to A_v$ is $C[2]$ and the image has dimension $a-\delta$ over $\mathbf F_2$. For even $k$ the lost line is the scalar $-I$ in the single derived factor. For odd $k$ this map is an isomorphism. With multiple places the identification uses the same global torus and quotient at every place. A change of local conjugator acts by inner conjugation on the component group, which is abelian.

## 5. From labels to individual multiplicities, conditional on X

Fix split $E_8$ with neutral marking, a split Chevalley pinning, geometric Frobenius, and for example the Whittaker character given on the sum of the simple-root coordinates by the standard adelic additive character pulled back by $\mathrm{Tr}_{F/\mathbf Q}$. Use this datum consistently with the [marked tower][mark] and [local conventions][local]. Split $E_8$ is adjoint and simply connected, so the Whittaker data are conjugate and there is no central covering or relevance character to choose.

* **Local input.** In [X 1171–1248][ordinary] the internal labels on a pure marking are the equivariant local systems of the prescribed central weight. The external label is the dual. This uses the classification and relevance cited there as Proposition 104.6 of its Ramanujan reference. Here the infinitesimal parameter is bounded and $N=0$, so the positive norm eigenspace is zero, by comparing absolute values at Frobenius. Thus there is one orbit, and every irreducible representation of the actual component group is relevant on our split pure marking. The standards are irreducible. By [X 1820–1833][whit] the trivial label is the generic member. All labels here are self-dual lines. At the complex place use the ordinary complex correspondence, a singleton. Almost everywhere the single member is spherical. There is no assertion of a global Whittaker period.
* **Index input.** Use [X 575–609][arth], [610–660][lin], [707–751][fin] and [808–840][index]. Evaluated exterior comparison gives pointwise conjugacy on the fixed source. Taking the ordinary variable to be one kills the competitor's Arthur diagonal and hence its Arthur group. The strict pointwise arguments of [N §4][N] and [S §2][S] apply unchanged. In detail, align the connected closures using a dense generator in the joint compact graph. Discrepancies centralize the regular torus image. On each toral coset one Weyl element works on an open subset by finite closed cover, hence fixes the connected image pointwise and is trivial. The discrepancy therefore descends to a cocycle on $S_k$. For $bk\le6$ the vectors $e_i+e_7$ paired with $e_j+e_8$ split off signed permutation lattices, leaving sign lines. For a three-cycle multiply its lift by a point of the circle in the averaged direction of $v$ so the common cube generates a closure containing the circle (avoid countably many character equations). Its centralizer has just the differences in the moving triples, since the averages differ from the remaining powers of two and the last coordinate dominates. A conjugator centralizes the cube, so passage to the Levi abelianization puts the discrepancy in $(1-r)T$ for that cycle $r$. This kills the alternating restriction on sign lines and on the stabilizer coordinate in each signed permutation block. Doubling on the sign circle and Shapiro finish. For seven letters restriction to $S_6$ kills first cohomology by the same splitting and perfectness of $A_5,A_6$. Thus seven kills the class, and multiplication by four factors through the signed coordinate torus with vanishing first cohomology, proving vanishing. These arguments use only unchanged connected and Weyl data. The exterior has one strict index, giving the prescribed whole tuple. There is no $K^1$ correction.
* **Weights.** One must prove all insertion weights equal one before using an invariant-space test. The proof is recalled below. Ordinary shape gives sign one and the actual local modules. By [X 121613–121742][individual] the discrete multiplicity is therefore
$$
 \frac1{|A|}\sum_{s\in A}\prod_v\eta_v(i_v(s))
 ={\bf1}\!\left\{\prod_v i_v^*\eta_v=1\right\},
 \qquad i_v:A\to A_v .
$$
Here $\eta_v$ is the external local character. This is the signed elliptic coefficient already in ordinary shape, with no appeal to positivity for general Arthur packets. It agrees at trivial labels with the [pinned formula][pin]. The exterior singles out the arithmetic index, while each tensor requires its own local labels. Under the same formula a discrete tensor at this exterior outside the ordinary packets has a zero local module and cannot occur.

For the new markers the product of restriction maps on duals has rank $a-\delta$ for $m\ge1$ since characters of a subgroup of an elementary abelian group extend. Its kernel has order $2^{am-a+\delta}$. For odd $k$ the labels must multiply to one in the common dual. For even $k$ their product may also be the unique nontrivial character of the cokernel. Explicitly this character sends $zC\in Q[2]$ to the class of $z^2$ in $C/C^2\simeq\{\pm1\}$. It is surjective by divisibility of $Z$ and kills precisely the image of $Z[2]$. This identifies the extra member intrinsically. It does not depend on a numbering of packet elements.

### Verification of the weight step

Every insertion lies in $A$, so its centralizer has a simply laced root subsystem of full ambient Cartan rank including center. Any exceptional simple ideal is unique by rank and stable. In its own Cartan of rank $r$ the sign multiplicity is at least $a-(8-r)$ by projection, and the connected image is regular because every ideal root is an ambient root. Hence for $k\le6$ the multiplicity is at least $r-5$. No sign direction outside the Cartan occurs because the connected closure acts trivially on a sign line.

For seven letters $a=2$. The signed six-dimensional standard module lies entirely in the exceptional Cartan since its complement has dimension at most two. A seven-cycle excludes $E_6$ since the order of its root automorphism group is $2\cdot51840$. In ranks seven and eight the sign space has dimension $r-6$. In **each** universal realization the full linear adjoint module is preserved on the marked source by [linear recovery][lin]. The connected compact adjoint image remains toral and its fixed Lie algebra contains a Cartan and has dimension $r$, hence is a Cartan. The action on it still has the signed standard summand and exactly $r-6$ sign lines. The fixed space of a seven-cycle is the sign space. The orders of $W(E_7),W(E_8)$ are $126\cdot2^5\cdot6!$ and 240 times that, each divisible by seven exactly once, and neither has an extra diagram action. Sylow conjugacy therefore identifies this fixed space with that of the coordinate seven-cycle in the corresponding root system. In rank seven take the system perpendicular to $(1,\ldots,1)/2$. In either case the vanishing roots are just the first seven coordinate differences. This proves type $A_6$ on contributing flats without equating different universal lifts.

Specifically use the [universal ratio and strict mass][ratio] for each exceptional ideal separately. For $k\le6$ [X’s toral bound][flat] gives derived rank at most five in every realization, hence only classical types. For $k=7$ use the preceding paragraph. Apply [whole-tuple character descent][desc] for the quadratic sign, with the diagram retained as in the [auxiliary construction][fields], [quadratic variation][vary] and [local comparison][jets]. We assume this full statement, not an application of an auxiliary-place prescription to our maps. Combine with the [arithmetic count on flats][count]. After expansion every contributing map has the full sign space of the indicated dimension. By [classical unit weights with diagram][unit] its smaller weight is one. Thus the whole mass equals the strict reciprocal mass in that universal model. Its positive denominator gives ratio one. The [exceptional product][ideals] now gives one for every insertion. This use of X makes no inference from the pinned average alone.

## 6. Numerical witnesses and controls

Use the indicated square root of $-3D$ modulo $p$ to specify the marked prime, and any residue character of the displayed order.

| $k$ | $p$ | square root | $\ell$ | roots of the defining polynomial modulo $p$ |
|---|---:|---:|---:|---|
| 3 | 1553 | 1009 | 37 | 61 |
| 3 | 7547 | 5825 | 37 | 6409 |
| 4 | 9689 | 8578 | 19 | 2056, 3707 |

Use $u=(1,1,1,2,3,4,5,19)$ and $(1,1,1,1,2,3,4,13)$ respectively. These integral vectors have even sum. The root maxima are 24 and 17 and there are six and twelve vanishing roots. The prime orders are too large to divide the order of any root of unity in a quartic field. For the cubic pair the occurring labels are exactly $(\eta,\eta)$ under global restriction, so making just one of those two labels nontrivial always fails. In the quartic row the nontrivial successful label is the square-class character of §5. Replacing this test by equality of the local and global group orders would incorrectly discard it.

For these rows a generator of the real quadratic units modulo sign is $(x+y\sqrt D)/2$ with $(x,y)=(15,1)$ or $(929,21)$ respectively: the norm equation is $x^2-Dy^2=\pm4$ and no smaller positive $y$ works. For a CM unit $e$, $e^2=(e/\bar e)N_{J/J^+}(e)$, so checking this real generator suffices since the root-of-unity group has order prime to $\ell$ and $\ell$ is odd. The check raises it to $(p^2-1)/\ell$ in the quadratic residue field. For comparison the pairs $(p,\ell)=(257,43),(281,47),(317,53)$ with the corresponding fields fail this check, even though the transposition and congruence requirements hold. A single-place character with the indicated ramification cannot then be justified by the same extension argument.

Reproduction in Python, using doubled roots for the last check.

~~~python
from itertools import combinations, product
from math import isqrt
def prime(p):
    return p > 1 and all(p % d for d in range(2,isqrt(p)+1))
roots = {t for t in product((-1,1),repeat=8) if sum(t)%4 == 0}
for i,j in combinations(range(8),2):
    for a,b in product((-2,2),repeat=2):
        t = [0]*8
        t[i],t[j] = a,b
        roots.add(tuple(t))
assert len(roots) == 240
for k,p,s,l,expected in [(3,1553,1009,37,[61]),(3,7547,5825,37,[6409]),
                          (4,9689,8578,19,[2056,3707])]:
    D = 229 if k==3 else 1957
    assert prime(p) and prime(l) and (p+1)%(3*l)==0
    assert (s*s+3*D)%p==0 and pow(D,(p-1)//2,p)==p-1
    x,y=(15,1) if k==3 else (929,21)
    assert abs(x*x-D*y*y)==4
    assert all(isqrt(D*j*j+q)**2 != D*j*j+q
               for j in range(1,y) for q in [-4,4])
    def times(a,b):
        return ((a[0]*b[0]+D*a[1]*b[1])%p,(a[0]*b[1]+a[1]*b[0])%p)
    v=(x*((p+1)//2)%p,y*((p+1)//2)%p)
    z=(1,0)
    exponent=(p*p-1)//l
    while exponent:
        if exponent%2: z=times(z,v)
        v=times(v,v)
        exponent//=2
    assert z==(1,0)
    def f(x):
        return x**3-4*x+1 if k==3 else x**4-4*x*x-x+1
    assert [x for x in range(p) if f(x)%p==0]==expected
    u = (1,1,1,2,3,4,5,19) if k==3 else (1,1,1,1,2,3,4,13)
    vals = [sum(x*y for x,y in zip(t,u))//2 for t in roots]
    assert vals.count(0)==k*(k-1) and max(vals)==(24 if k==3 else 17)
    assert max(vals)<l
~~~

The formula concerns the original tuples and the stated replacements by transposition places. For arbitrary additional ramification one still has the character average under the same index and weight hypotheses, with traces replacing character lines if necessary. Computing those local groups requires the actual inertia and Frobenius. Neither a ramified Weyl quotient nor arbitrary altered Arthur strings are treated here.

[N]: https://github.com/jawest/langlands-atg/blob/3656cad84678fd59bcde65c334a33161492aed2a/research/reductive-reciprocity/FIELD-CUT-E8-NATIVE-ODD.md
[S]: https://github.com/jawest/langlands-atg/blob/3656cad84678fd59bcde65c334a33161492aed2a/research/reductive-reciprocity/FIELD-CUT-E8-SEVEN.md
[mark]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L528-L575
[lin]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L610-L660
[fin]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L707-L751
[ratio]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118882-L118978
[flat]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119294-L119334
[fields]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L145445-L145469
[vary]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L146713-L146741
[jets]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147076-L147113
[desc]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147669-L147691
[count]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119357-L119428
[unit]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L122603-L122614
[ideals]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L120573-L120604
[pin]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121748-L121809
[local]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L963-L1010
[ordinary]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L1171-L1248
[whit]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L1820-L1833
[arth]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L575-L609
[index]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L808-L840
[individual]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121613-L121742
