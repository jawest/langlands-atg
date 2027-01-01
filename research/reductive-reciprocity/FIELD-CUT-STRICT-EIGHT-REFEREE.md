# The unreversed octagon in split $E_8$

## Referee report on the eight strict classes

**Verdict.** The simultaneous calculation in [Strict Eight][S] survives. For the quadratic twist by the quartic generator, each of four exteriors gives two distinct whole tuples. For a quadratic twist locally factoring through the cyclotomic quotient, exactly one exterior has two tuples and the other three have one each. I give three short reflection certificates, a sign normalization identifying the exceptional exterior, and an arithmetic qualification. The number of tuples can change from eight to five with **no new odd ramification**. But keeping the four quadratic signs at 193 in that change costs at least one odd prime ideal. One suffices, of norm 2593.

The tuple calculation concerns bounded Weil maps. The assertion that no other strict arithmetic or Arthur classes occur needs pointwise recovery in the specified category. The pinned multiplicities further require the conditional December comparisons in §6. They are not consequences of finite group arithmetic.

### 1. The actual map at two

Use the unreversed control of [Quartic Audit, §§4–5][Q]. Work in turns on $T=\mathbf R^8/\Lambda$, with $\Lambda=D_8\cup(r+D_8)$, $D_8$ the even-sum integer lattice and $r=\mathbf1/2$. Write $P$ for right cyclic shift, $s=-1$, $z=e_1\bmod\Lambda$. Let $K=\mathbf Q(\alpha)$, $\alpha^4-\alpha+1=0$ and $C=\mathbf Q(\zeta_{32})$. Modulo 2 the quartic has no linear factor or irreducible quadratic divisor. Its polynomial discriminant is $256-27=229$, squarefree. Thus $K_2$ is unramified quartic, disjoint from the totally ramified cyclotomic completion. The Weyl projection has full dyadic inertia $\Omega=\langle P,s\rangle=C_8\times C_2$ corresponding to 5 and $-1$ modulo 32.

For the unramified-at-finite-places Hecke character on $C$ with sole angular monomial $(u/\bar u)^{32k}$, $k>0$, the restriction at two is **trivial**. The prime generator $1-\zeta_{32}$ has conjugate ratio $-\zeta_{32}$, and the global principal relation determines its local value because every other finite component there is a unit. Thus even an unramified class character in the choice of extension changes nothing. Take the representatives in the transfer cocycle in local inertia, possible by full inertia. For every local Weil element, including Frobenius, every return belongs to the local Weil group of $C$ and the angular correction vanishes. The same holds after restriction to $K_2$. This does not say that an arbitrary Frobenius lift acts trivially in $\Omega$. Other representative choices give a common torus conjugation since the change is a coboundary.

Globally the conjugate pair adds rather than cancels because $s$ inverts the torus. The angular directions span: the circulant for $(2,4,\ldots,256)$ has nonzero eigenvalues by the geometric series at every eighth root. The largest entry dominates the rest and the entries are distinct and positive, so neither a two-coordinate nor a half-sign root vanishes on it. The eight archimedean directions on the cyclotomic kernel thus yield full connected torus image closure. Restricting to finite index and multiplying by finite twists preserves this. The scalar $z$ is fixed by $\Omega$ and central in the semispin subgroup, **not** in $E_8$.

### 2. Three bits without a lattice search

Normalize a cocycle to vanish at $s$ using divisibility of $T$. Its value on $P$ is $\lambda/2$ with $\lambda\in\Lambda$ by commutation. The cyclic norm is zero in $T$ since the coordinate sum of $\lambda$ is even. Residual coboundaries give the coinvariants of $\Lambda/2\Lambda$ under $P$.

Here is a direct count of the dual invariants. A representative has entries $m_i+u/2$ with $m_i$ integral of even total and $u=0,1$. Its successive differences must be simultaneously even or simultaneously odd. This suffices because their sum is zero and $2\Lambda$ consists of integral vectors of uniform parity and sum divisible by four. Thus the parities of $m$ are constant or alternating. Complementary strings are identified by adding $\mathbf1\in2\Lambda$. For each pattern modulo complement and each $u$, two sums modulo four are possible and complete. This gives eight invariants. By unimodularity a basis of dual tests is
$$
 r,\quad r'=(1,-1,1,-1,1,-1,1,-1)/2,\quad 2e_1 .
$$
Pair them modulo two with $e_1+e_2,e_1-e_2,(1,1,-1,-1,1,1,-1,-1)/2$ to obtain the identity. Call the bits $a,b,c$. The same calculation gives the eight exact centralizer elements $T^\Omega$, since anything centralizing the dense torus is toral. As an independent type check the lattice quadratic form $\lambda^2/2\bmod2$ on $ir+jr'+k(2e_1)$ is $(i+j)(1+k)$, with two nonsingular vectors. The direct fixed-root counts in §7 give two $E_7 A_1$ and five $D_8$ involutions.

On elements with Weyl action $P$ or $sP$ the only fixed roots are respectively $\pm r$ or $\pm r'$. In the adjoint trace the Cartan contribution is zero and the two root characters have nonzero coefficients. Density on each coset detects either nonzero bit $a,b$. For the remaining difference put
$$
 D=(1,1,-1,-1,1,1,-1,-1)/4,\qquad
 t=(0,1,0,-1,0,1,0,-1)/4 .
$$
Then $D=(1-P)t$. For $sP$ the annihilator of $(1+P)T$ is generated by $r'$, orthogonal to $D$. For $sP^2$ pair $(1+P)D$ with $(u,v,-u,-v,u,v,-u,-v)\in\Lambda$ to get $2v\in\mathbf Z$. For $sP^4$ the four-term sum vanishes, and the value on $s$ is zero. These cyclic subgroups together with $\langle P\rangle$ cover $\Omega$. Hence bit $c$ is invisible on each cyclic preimage by a single torus conjugation there. Outside two all local Weyl projections are cyclic, even at new primes of scalar ramification. Realize the four exterior pairs by $a,b$.

### 3. Fixing the lifts and their signs

Use $\mathrm{Spin}(16)$ modulo the volume involution represented by $r$. The map to $\mathrm{SO}(16)$ is used **before** this quotient. Its kernel sign becomes $z$. On $\mathbf C^8$ choose the signed cycle with one negative wrap and simultaneous conjugation. The signed cycle has determinant one on the real eight-space of axes, so it commutes with their Clifford product, which squares to $(-1)^{28}=1$ (the other Clifford convention adds eight to the exponent). Diagonalize the signed cycle by a unitary change of basis. Choose its lift $G$ with angles
$$
 A_0=g/16,\qquad g=(1,3,5,7,-1,-3,-5,-7).
$$
The other is $A_1=A_0+z$. Their eighth powers are trivial in $E_8$ since $g/2-r$ is integral of even sum. The two lifts are distinct by the centralizer test below. Conjugation exchanges opposite angles anti-linearly. Removing symmetric phases by diagonal rotations and reversing the complex structure on the second coordinate of each opposite pair gives two equal rotations there. The negative eigenspace is a complex line movable to the first coordinate by the connected unitary centralizer. Its lifts commute with $G$ by continuity of the discrete commutator. Choose the inversion lift $J$ giving
$$
 j=(2,2,2,2,0,0,0,0)/4 .
$$
The other gives $j+z$. Negative conjugation is also covered since $-I$ on the vector space lifts to the volume sign up to $z$.

A useful shortcut is to replace every integral label by **central signs on the generators** before comparing. Multiplying $G$ by $z$ adds $110$. Multiplying $J$ by $z$ and removing its value at inversion by torus conjugation by $e_1/2$ adds $010$, since $e_1-e_2$ has that label. The same torus conjugation works on the partner with difference $D$. Thus in the just fixed convention the integral pair indexed by $(a,b)$ has effective signs
$$
                 l=a+\epsilon,\qquad d=a+b+\delta\pmod2
$$
where $\epsilon,\delta$ are the scalar values on the chosen lifts of $P,s$. Changing the original lifts translates the corresponding origins. This avoids assuming that arbitrary diagonal sign changes preserve a chosen spin lift.

For the partner, conjugation by $-t$ restores the first generator and multiplies the second by $-2t$, alternating signs on the vector space. The comparison must now take place inside $Z_{E_8}(A_l)$. At this stage no requirement to preserve the semispin subgroup is justified. Also, different exteriors cannot merge at two. For either $P$ or $sP$ the commuting inversion exchanges the two fixed root lines of the corresponding generator, so their two eigenvalues are equal and nonzero. Translation by the relevant bit reverses that nonzero trace.

### 4. Quarter turns and three positive witnesses

In the Fourier basis the alternating signs add eight to the index modulo 16. The corrected inversion exchanges $k$ with $8-k$, giving pairs $(1,4),(2,3),(5,8),(6,7)$. Let $\beta_i$ be the sum of basis vectors in each successive pair. In the rank-one group of $\beta_i$ a Weyl representative acts by $(u,v)\mapsto(\bar v,-\bar u)$ up to phases. Multiplication by the opposite quarter rotations of $D$ changes the two signs to a common phase. Diagonal conjugation removes phases independently because each anti-linear exchange squares to one. We obtain, up to the two lifts,
$$
             (D+\epsilon' e_1)\prod_i n_{\beta_i}.
$$
Only the lift ambiguity is denoted by $\epsilon'$ here.

The roots in their span are the eight signed axes and sixteen half-sums, type $D_4$. Replace the four axes by the orthogonal half-sums with signs in these rows, divided by two in the $\beta$ basis:
$$
 l=0:\quad ++++,\ +-+-,\ ++--,\ +--+,
 \qquad
 l=1:\quad -+++,\ +-++,\ ++-+,\ +++- .
$$
The pairings of $\beta_i$ with $g$ are $8,8,-8,-8$. For $l=0$ each replacement pairs with $g$ in $16\mathbf Z$, and for $l=1$ each pairs in $8+16\mathbf Z$ with half-integral first coordinate. Thus the replacement rank-one groups centralize $A_l$. The old and new reflection products are minus on the same space and identity on its complement. Inside the connected root subgroup their representatives therefore differ by a torus element in that span. Conjugation by that torus removes this difference and the parallel part of $\epsilon'e_1$ by doubling, without moving $A_l$. The perpendicular part is $(e_1-e_4)/2$, equivalent to $B=(-e_1+e_4)/2$. Retaining $z$ instead of this projection is unjustified.

Now diagonalize the commuting rank-one representatives. Each contributes one quarter of its root, with sign selectable by reflection. Adding the four positive contributions to $D$ gives
$$
 H_0=(3,1,-1,1,1,1,-1,-1)/4,\qquad
 H_1=(2,2,0,0,2,2,0,0)/4 .
$$
The corrected options are $H_l$ and $H_l+B$. The lift correspondence need not be guessed. The two maps on the abstract group $\Omega$ with these generator signs are elementwise conjugate by §2. Averaging their adjoint traces fixes the dimension of common invariants. This applies to the two-generator test even if the actual local group has an extra independent sign, since each chosen pair of lifts separately defines a representation of $\Omega$ on its generators.

Let $R_l$ be the roots integral on $A_l$. Its size is 28 or 26. For each row the following are the root counts in $R_l$ fixed by the indicated second elements. These counts are distinct between the two options for fixed $l$ and thus force the matching.

| $l,d$ | original | corrected | common roots | conjugate |
|---|---|---|---:|---|
| 0,0 | $j$ | $H_0$ | 12 | no |
| 0,1 | $j+z$ | $H_0+B$ | 8 | yes |
| 1,0 | $j$ | $H_1$ | 10 | yes |
| 1,1 | $j+z$ | $H_1+B$ | 8 | yes |

Here is a short certificate independent of orbit enumeration. Read each sign string as a root with entries $\pm1/2$. Apply the reflections in the displayed order to the original second element.

| $l,d$ | roots |
|---|---|
| 0,1 | $--------$, $----++++$, $--++--++$ |
| 1,0 | $---+-+++$, $--+-+-++$ |
| 1,1 | $--++++--$, $-++-++++$ |

Each root belongs to $R_l$ and the result is the corrected element modulo $\Lambda$. For the negative row the 24 equal-four-block roots in $R_0$ are an irreducible $D_4$ summand, orthogonal to the remaining four roots. Its Lie algebra is characteristic in the semisimple part of the centralizer. The two fixed dimensions there are $4+8$ and $4+12$. No simultaneous conjugator can change them, even using the full ambient group. This negative proof does not require an orbit-size comparison or even centralizer connectedness. Compact pair conjugacy is equivalent to complex conjugacy by polar decomposition.

### 5. Which scalar changes are possible?

If the local quadratic character factors through $\Omega$, the generator test suffices for the entire local map by §1. Exactly one pair, $a=\epsilon,\ b=\epsilon+\delta$, splits. Thus the five tuple sizes are $1,1,2,2,2$. All sign choices come from the two independent rational characters for $-1$ and 2. In contrast a character nontrivial on the local Weyl kernel allows independent changes of the lifts of both generators by a kernel element mapping to $z$. A simultaneous conjugator would work in particular for the negative row, impossible. This gives eight tuples. If the extra character is unramified nontrivial one must use the whole decomposition group for this step.

For $\alpha$ itself the negative row can be forced already in inertia. In the unramified quartic,
$$
 \alpha^{15}=-3+6\alpha-4\alpha^2\equiv1+2\alpha\pmod4.
$$
Neither $\alpha$ nor $-\alpha$ is a square even over an unramified extension. A putative root reduces to the unique square root already in $\mathbf F_{16}$, so its fifteenth power is one modulo two, and the square of that power is one modulo four. This contradicts the displayed value for either sign. Valuation excludes $\pm2$ times a square. These exhaust the quadratic subcharacters of the cyclotomic extension even after unramified base extension. Hence the extra character is independent on inertia. Merely checking its independence on the global field would have been insufficient.

**Sharp global qualification.** If “only dyadic” means the scalar may ramify only over two, the switch is possible. If it means all odd local characters including their Frobenius values must remain unchanged, it is impossible by Chebotarev. Even preserving only the original four signs over 193 with no odd ramification is impossible in the five-tuple case. Here is the sharper statement and construction.

The quartic has signature $(0,2)$ (its real minimum is positive). Minkowski's bound is $(4/\pi)^2(24/256)\sqrt{229}<3$. There is no ideal of norm two, so its class number is one. The torsion units are $\pm1$ since a larger cyclotomic subfield would force extra ramification or a quadratic subfield whose discriminant squared divides 229. The unit rank is one. The nonsquare test just proved shows that $-1,\alpha$ span the unit square classes. Any quadratic extension unramified at all odd primes has even valuation there, hence its defining class belongs to
$$
                    \langle-1,2,\alpha\rangle
             \subset K^\times/K^{\times2}
$$
by principality and the unique dyadic prime $(2)$. Conversely all these classes have no odd ramification. The four classes in $\langle-1,2\rangle$ are exactly the factoring ones. Both rational generators are squares modulo 193, so these four give only positive signs there. Indeed all those twists descend from rational characters, and all the corresponding finite labels inflate from the rational cyclotomic quotient. This changes the rational descent experiment as well as the tuple count.

For a five-tuple example retaining the original nonconstant signs take
$$
 \beta=1+4\alpha-8\alpha^2,\qquad
 \beta\equiv(3+2\alpha+2\alpha^3)^2\bmod8 .
$$
The root is a dyadic unit, so Hensel's inequality $v(f)>2v(f')$ gives a local square. The norm is the prime 2593. At the four roots $135,145,148,151$ modulo 193 the quadratic signs are $-,+,-,+$, exactly those of $\alpha$. Thus **one** extra odd prime ideal suffices and zero cannot. Multiplication by $-1$ or 2 or both preserves the signs and odd ramification while choosing any exceptional pair. The nonconstant signs preserve the density argument of [Q, §4] against rational descent of the exterior, rather than proving nonconjugacy from one individual Frobenius. These examples do not preserve the original conductor.

### 6. Conditional arithmetic exhaustion and spectral consequences

All line numbers here refer to the [pinned XXII source][X] in the December collection. These are conditional manuscript inputs, not verified theorems in this report.

* **Strict classes.** [707–751][X1] gives pointwise conjugacy for bounded Arthur competitors on the same exterior on the common marked arithmetic group. It does not itself assert simultaneous conjugacy. Put the arithmetic argument equal to one and vary semisimple Arthur elements. This kills the Arthur factor. In compact coordinates on the Weyl kernel the joint image closure projects onto the first torus with trivial kernel, since closed conjugacy makes the fibre over one trivial. Thus it is a graph. Place the image torus in the standard one. The finitely many Weyl equalizers cover the connected torus and are closed subgroups, so one is the whole torus. After alignment every quotient of corresponding values centralizes the torus and is constant on kernel cosets. This gives exactly the cocycles in §2 modulo torus coboundaries. The common marked domain must allow the original Weil map and localization, with surjection to its Weil quotient, as in [XXVI.A 10048–10099][A]. The reverse implication uses actual equality of unramified classes from cyclic conjugation. [XXII 118882–118897][X2] explicitly requires conjugacy of each **whole** local map. If instead only pointwise local classes were compared, both examples would give four, not eight or five.
* **Identity insertion.** Use [118882–118978][X2] for the universal quotient $h=B_U/R_U$ and strict primitive mass. For split $E_8$ the simply connected center is trivial, so the universal model adds a central torus. Projecting any strict realization of its tuple preserves the entire marked local comparison. The preceding alignment therefore gives the same Cartan action on every projection. The finite character $\chi(P)=\zeta_8$, $\chi(s)=-1$ occurs once in the derived adjoint, since root spaces have no invariants under the connected torus. The character is through the Weil quotient. The joint **diagram and character** group is cyclic of order eight, not the order-sixteen Weyl image. The opposition diagram is identity in $E_8$, so $P^4$ supplies the required pair $(1,-1)$ in that joint group. It need not act by inversion on the whole original Cartan.
* **Scope of the comparison.** Use the single universal hypotheses [143120–143154][X3], the auxiliary field and opposition construction [145453–145484][X4], the order-six exception [146129–146174][X5], the auxiliary gateway [146283–146316][X6] and the passage to local jets [146510–146530][X7], [147076–147094][X8], [147130–147137][X9]. The inversion and avoidance prescriptions belong to auxiliary fields. The guarded proposition by itself would not justify applying the identity on $K$. Assume the final descent [147669–147691][X10] at this diagram and character together with the arithmetic count [119304–119428][X11]. The primitive character line has coordinates proportional to successive powers of a primitive eighth root. A rational root perpendicular to it has equal entries four apart by $\Phi_8=X^4+1$. There are eight integral and sixteen half roots, type $D_4$. This holds on every projected competitor. Hence the smaller weights equal one by [122603–122614][X12], including possible triality. The two sums give $B_U=R_U$, not a termwise comparison between unrelated expansions. This proves the identity weight one in the conditional system.
* **Other insertions.** Use [120573–120604][X13]. The exact symmetry group has size eight. Five nonidentity insertions have classical fixed type $D_8$. For the other two the type is $E_7 A_1$. The character line in the common Cartan persists in the $E_7$ factor because the $A_1$ Cartan has dimension one over the reals and only sign actions. The action there is elliptic by the fixed-ideal lemma. Apply the nonreal case [147718–147731][X14]. Thus all insertion weights equal one. The discussion of involutions at 146228–146241 alone would not prove this.
* **What is counted.** Under the ordinary mass formula [X2] and [pinned corollary 121748–121809][X15] there is no central ambiguity for split $E_8$. For a tuple containing $m$ of the strict classes the reciprocal and stable masses are $m/8$ and the pinned discrete multiplicity is $m$. The two-class exterior totals are therefore $1/4$ and two in either experiment. A numerical contribution of one per strict class in the sum does **not** canonically assign an automorphic copy to a strict map. Compare the warning at [118842–118855][X16]. No other packet members or moving-level statements are needed here.

### 7. Reproducible checks

Doubled roots, quadrupled second elements and sixteenth turns for the first element avoid floating point. The following verifies the short words directly without generating a Weyl orbit.

~~~python
from itertools import product,combinations
def dot(x,y): return sum(a*b for a,b in zip(x,y))
def add(x,y,k=1): return tuple(a+k*b for a,b in zip(x,y))
def same(x,y):
    w=add(x,y,-1)
    return len({a%4 for a in w})==1 and w[0]%2==0 and sum(w)%8==0
def refl(x,r):
    assert dot(x,r)%4==0
    return add(x,r,-dot(x,r)//4)
g=(1,3,5,7,-1,-3,-5,-7)
R=[a for a in product((-1,1),repeat=8) if sum(a)%4==0]
for i,j in combinations(range(8),2):
    for y in (-2,2):
        R.append(tuple(2*(i==k)+y*(j==k) for k in range(8)))
R += [tuple(-x for x in r) for r in R if 2 in r or -2 in r]
J=(2,)*4+(0,)*4
z=(4,)+(0,)*7
b=(-2,0,0,2,0,0,0,0)
for l,H in enumerate([(3,1,-1,1,1,1,-1,-1),(2,2,0,0)*2]):
    Rl=[r for r in R if (dot(g,r)+16*l*r[0])%32==0]
    for d in (0,1):
        x,y=add(J,z,d),add(H,b,d)
        words={(0,1):['--------','----++++','--++--++'],
               (1,0):['---+-+++','--+-+-++'],
               (1,1):['--++++--','-++-++++']}
        def fixed(a,U):return sum(dot(a,r)%8==0 for r in U)
        assert len(Rl)==28-2*l
        assert fixed(x,Rl)==fixed(y,Rl)==[[12,8],[10,8]][l][d]
        if (l,d)==(0,0):
            Q=[r for r in Rl if r[:4]==r[4:]]
            assert len(Q)==24 and (fixed(x,Q),fixed(y,Q))==(8,12)
            assert all(not dot(r,s) for r in Q for s in Rl if s not in Q)
        else:
            for word in words[l,d]:
                r=tuple(1 if c=='+' else -1 for c in word)
                assert r in Rl or tuple(-a for a in r) in Rl
                x=refl(x,r)
            assert same(x,y)

assert len(R)==240
F=[tuple(i+j*(-1)**n+4*k*(n==0) for n in range(8))
   for i,j,k in product(range(2),repeat=3)]
assert sorted(fixed(x,R) for x in F)==[112]*5+[128]*2+[240]
from math import isqrt
def mul(a,b):
    c=[0]*7
    for i,x in enumerate(a):
        for j,y in enumerate(b):c[i+j]+=x*y
    for i in [6,5,4]:
        c[i-3]+=c[i];c[i-4]-=c[i]
    return tuple(c[:4])
def det(M):
    if len(M)==1:return M[0][0]
    return sum((-1)**i*x*det([r[:i]+r[i+1:] for r in M[1:]]) for i,x in enumerate(M[0]))
def norm(a):
    return det([mul(a,tuple(int(i==j) for j in range(4))) for i in range(4)])
def sign(a):return [pow(sum(x*t**i for i,x in enumerate(a)),96,193) for t in [135,145,148,151]]

alpha=(0,1,0,0)
a=(1,0,0,0)
for _ in range(15): a=mul(a,alpha)
assert a==(-3,6,-4,0)
beta=(1,4,-8,0)
w=(3,2,0,2)
assert all(t%8==0 for t in add(beta,mul(w,w),-1))
assert norm(beta)==2593 and all(2593%p for p in range(2,51))
assert all((t**4-t+1)%193==0 for t in [135,145,148,151])
assert sign(alpha)==sign(beta)==[192,1,192,1]
print("all checks passed")
~~~

[S]: https://github.com/jawest/langlands-atg/blob/bfe120f5b12220089997e95c09939a1e667b5c98/research/reductive-reciprocity/FIELD-CUT-E8-STRICT-EIGHT.md
[Q]: https://github.com/jawest/langlands-atg/blob/d43490f49e4449d2961d388e381d0b1cef004746/research/reductive-reciprocity/FIELD-CUT-E8-QUARTIC-AUDIT.md#L35-L65
[A]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10048-L10099
[X]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex
[X1]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L707-L751
[X2]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118882-L118978
[X3]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L143120-L143154
[X4]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L145453-L145484
[X5]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L146129-L146174
[X6]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L146283-L146316
[X7]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L146510-L146530
[X8]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147076-L147094
[X9]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147130-L147137
[X10]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147669-L147691
[X11]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119304-L119428
[X12]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L122603-L122614
[X13]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L120573-L120604
[X14]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147718-L147731
[X15]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121748-L121809
[X16]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118842-L118855
