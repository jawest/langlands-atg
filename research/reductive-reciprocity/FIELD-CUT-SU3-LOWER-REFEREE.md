# Unbounded tempered multiplicity for one definite special unitary group

Independent audit of [*From definite U(3) to SU(3)*, §§2–3 and 8](https://github.com/jawest/langlands-atg/blob/7819cb9615fc2d8258f8c916d7d58c9f495976e3/research/reductive-reciprocity/FIELD-CUT-CENTRAL-U3.md#L172).

## 1. Verdict and theorem

The lower bound survives. One can dispense with the central extension calculation, global packet exhaustion and even the general theory of adelic restriction. Use the **whole determinant quotient** for Fourier uniqueness and weak approximation on a rational torus for separation.

Put $E=\mathbf Q(i)$, $V=-I_3$, $G=U(V)$, $H=SU(V)$, $T=U(1)$ over $\mathbf Q$, and $[J]=J(\mathbf Q)\backslash J(\mathbb A)$. Use probability measures. For any set $S$ of $k\ge1$ primes $p\equiv11\bmod12$ there is one irreducible everywhere tempered representation $\sigma_S$ of $H(\mathbb A)$ with infinity type of Dynkin indices $(1,1)$ and
$$
 \dim\mathrm{Hom}_{H(\mathbb A)}(\sigma_S,L^2([H]))
 \ \ge\ \frac{3^k-(-1)^k}{4}.
$$
Here the Hom is for continuous unitary representations, with bounded intertwiners. We construct that many pairwise orthogonal **closed copies**. The quotient is compact and there are no proper rational parabolics by real definiteness. All copies are discrete and cuspidal. Dirichlet's theorem supplies arbitrarily large $S$. The representation varies with $S$. No upper bound or exact total multiplicity is asserted.

The spectral input is the published generic unitary multiplicity formula and its local LLC, used only on a sum of three characters. The proof takes those results as theorems, without independently reproving the trace formula. It requires no arithmetic reciprocity for higher rank, no classification for $H$, and no nongeneric global Arthur packets. “Generic” for the global parameter does not require a Whittaker model of these automorphic tensors.

## 2. The parameter and the signs

At each selected prime take an order-three character of $\mathbf F_{p^2}^\times/\mathbf F_p^\times$ (order of quotient $p+1$). Let $\theta$ be their product on finite units by reduction. Set
$$
 \lambda_\infty(z)=(z/|z|)^4,\qquad
 \lambda_f(a)=\lambda_\infty(t)^{-1}\theta(a/t),
$$
where $t$ generates the fractional ideal of the finite idèle $a$. Principality and the vanishing of both factors on Gaussian units prove independence, multiplicativity and triviality of $\lambda=\lambda_\infty\lambda_f$ on $E^\times$. It is continuous since the ideal map has discrete target and the unit character is continuous. On base idèles choose a rational generator, so $\lambda|_{\mathbb A_{\mathbf Q}^\times}=1$. In particular $\lambda^c=\lambda^{-1}$. The following local checks are useful.

* At $p\in S$, $\lambda_p$ has order three, including value one on $p$. At other inert primes it is trivial.
* At 2 it is unramified over $E_2$ with value $-1$ on $1+i$. Indeed $(1+i)^4=-4$, so its selected residue classes are killed by every cubic factor. Thus the two outside lines coincide at 2, independently of $S$.
* At a split prime choose a Gaussian generator $\pi$ of one prime above it. On a uniformizer idèle there the value is $(\bar\pi/\pi)^2$ times a root of unity, of valuation $-2$ at $(\pi)$ with valuation normalized on $E$ and extended to the value field. In particular it has infinite order. The opposite choice inverts the value.

Use the three global lines $(\lambda,1,\lambda^{-1})$ in that order. They are distinct by infinity and conjugate-orthogonal since rank-one positive Asai is restriction to base idèles. Thus they form a generic elliptic parameter in Case U1 of [Chen–Zou, JEMS 27 (2025), §§2.1–2.3, especially pp. 4773–4780, (2.5) and Theorem 2.6](https://ems.press/content/serial-article-files/51452?nt=1#page=5). That theorem includes pure inner forms over number fields. The totally imaginary hypothesis in the subsequent special Proposition 2.8 is absent from Theorem 2.6. The required product character on the global component group is trivial, explicitly on p. 4780. Compare [Mok, Theorem 2.5.4(b), (2.5.10)](https://arxiv.org/pdf/1206.0882) for the same-parity root numbers.

Use bits for values $(-1)^{b_j}$ on the three line reflections. At each nonsplit finite place the discriminant $(-1)\det V=1$ gives the positive form, including 2. At selected primes the component group is $O(1)^3$ on components, with central element $111$, so its allowed characters are
$$
 A=\{000,110,101,011\}.
$$
Each is available exactly once locally. The global generators map to the corresponding local reflections. At all remaining nonsplit finite places choose the trivial character, with trivial pullback even when lines coincide. For instance at 2 the repeated line gives $O(2)$ and either outside reflection maps to its nonidentity component. Unramified members at good places have trivial character by Chen–Zou Remark 2.5, and here at good inert places the positive packet is a singleton. Split places have ordinary GL packets and contribute no sign.

At infinity use [Ichino, §§5.2–5.3.1, pp. 12–13](https://arxiv.org/pdf/2002.09148#page=12) for the explicit real LLC, not a global assumption in that paper. In decreasing order the exponents on $z/\bar z$ are $(2,0,-2)$. For signature $(0,3)$ all indices are in $I^-$, giving $\eta(e_j)=(-1)^j$, hence **101**. Reversing order preserves it. Subtraction of compact $\rho=(1,0,-1)$ gives highest weight $(1,0,-1)$. Using the positive definite space only at infinity would incorrectly complement the bits.

Consequently every list $b_p\in A-\{0\}$ with $\sum b_p=101$ occurs upstairs by Theorem 2.6. Choose one closed copy $\Pi_b$ of each. For any nontrivial character of $A$ the sum on $A-\{0\}$ is $-1$. Fourier inversion gives the claimed number of lists since the sum of nontrivial characters at $101$ is $-1$. Even an unknown target in $A$ would give at least $(3^k-3)/4$ lists, so the exact infinity calculation matters more for the small tests than for growth.

## 3. One common irreducible restriction

The precise local input is [Chen–Zou, Represent. Theory 25 (2021), Theorem 2.5.1(1),(2),(5),(6),(9), Theorems 2.5.3 and 2.5.5, preprint pp. 5–8](https://arxiv.org/pdf/2008.01771#page=5). In particular (9) transports the character via the component identification from tensoring the lines. This is an explicit LLC property in the cited statement. Parameter equivariance alone would be insufficient. We are on the quasi-split positive finite space of odd rank, so the warning about non-quasi-split verifications in Remark 2.5.4(1) does not intervene. Odd unitary groups have a unique Whittaker datum on the quasi-split group. For split places we need only ordinary unramified Satake and twisting.

Write $q(x)=x/\bar x$. At a selected prime, $\lambda_p=\xi_p\circ q$ for a unique cubic character of $T_p=T(\mathbf Q_p)$ by Hilbert 90 and base triviality. Twisting by $\xi_p\circ\det$ sends the ordered lines to $(\lambda_p^{-1},\lambda_p,1)$, hence sends bits in the **original** order to $(b_2,b_3,b_1)$. Indeed each sign operator on the underlying space remains the same operator, now attached to the twisted line. Returning to the original diagonal parameter permutes the three spaces. Changes of intertwiner by the centralizer induce no change on component characters. The inverse convention gives the inverse cycle with the same orbits.

All parameter-preserving twists are these three, by following the trivial line and using surjectivity of $q$. Only $000$ is fixed by the cycle in $A$. Thus each selected nonzero member has trivial member stabilizer. Its two companions are determinant twists, inequivalent on $G_p$ and identical up to isomorphism on $H_p$. The identity label is precisely the Whittaker-generic member by (6), consistent with invariance of Whittaker functionals since the maximal unipotent lies in $H_p$. Genericity of the selected nonzero members would be false.

Here is a direct irreducibility test. For an irreducible unitary local representation $\pi$, the commutant of $H_v$ equals that of $T_vH_v$ since scalars act by a character. Conjugation on this algebra factors through $T_v/T_v^3$ via determinant, since $tI$ has determinant $t^3$ and $\mathrm{diag}(t,1,1)$ splits determinant. This quotient is finite by the local unit filtration (including residue characteristic three), and trivial at infinity. Its character spaces are self-intertwining spaces for determinant twists up to inversion. Each has dimension zero or one by Schur, and every self-twist occurs because it must be cubic by scalars. Smooth LLC equivalences here give unitary equivalences by uniqueness of invariant norms on irreducible admissible unitarizable representations. Thus the selected restriction has scalar commutant. In the $000$ control the commutant has dimension three, hence is $\mathbf C^3$ by finite-dimensional star algebra theory, giving three inequivalent constituents, each once. This avoids any appeal to uniqueness of a Whittaker functional on the derived group or a choice of phases of intertwiners.

Outside $S$ there are no local self-twists. At a field place a nontrivial cubic twist would act freely on the character lines and require three distinct lines. At split primes a ramified determinant twist cannot preserve the unramified parameter, and an unramified cubic orbit is excluded by the valuation in §2. Infinity follows by cubing. Therefore **every** factor used in the lower bound restricts irreducibly. The global restrictions are equivalent by the finite product of selected local twists, with no claim that this product is automorphic. They are irreducible because an operator commuting with every $H_v$ commutes with every finite tensor block of bounded operators by the bicommutant theorem. Compressing to the finite block with reference tail then gives a scalar, the same scalar on nested blocks by the common reference vector. The union is dense. Temperedness follows locally from bounded parameters and passage through the central product of finite index. Explicitly, matrix coefficients in $L^{2+\epsilon}$ modulo the center retain this property on $T_vH_v/T_v\simeq H_v/Z(H_v)$ by restriction to an open finite-index subgroup. The real groups are compact.

## 4. Fourier uniqueness on actual functions

For the chosen closed copies work first on finite-level, real-type-finite vectors, dense by averaging. These have unique continuous representatives. Indeed projecting in the ambient compact quotient by the finite level and real isotypes gives convolution by a continuous compactly supported kernel, hence continuous output, and invariant measure has full support. This projection preserves each closed copy. Let $d(t)=\mathrm{diag}(t,1,1)$. For two such vectors $f,g$, possibly from different lists, set
$$
 B=[T],\qquad
 P(t)=\int_{[H]}f(hd(t))\overline{g(hd(t))}\,dh .
$$
This is continuous on compact $B$. Replacing $t$ by $rt$ for rational $r$ conjugates $h$ by $d(r)$ up to left rational translation, preserving the probability on $[H]$. Integration over $B$ gives the invariant probability on $[G]$. Indeed the resulting integral is invariant under right $d(T(\mathbb A))$ by translation of $t$, and under right $H(\mathbb A)$ by translation of $h$ depending on $t$. These generate the entire group. In particular the Fourier coefficient at $\eta\in\widehat B$ is
$$
 \widehat P(\eta)=\langle f,(\eta\circ\det)g\rangle_{[G]}
$$
with the first argument linear. Multiplication carries the copy of $g$ to an irreducible subrepresentation with the twisted right action. A nonzero coefficient thus requires an equivalence of the two corresponding representations by orthogonal projection.

At each place outside $S$ this forces $\eta_v=1$ by §3 (local equivalence follows also by taking matrix slices on the other tensor factors). Now $T(\mathbf Q)$ is dense in $\prod_{p\in S}T_p$. Lift local elements by $q$, approximate the lifts simultaneously in $E^\times$ by weak approximation, and reapply $q$. A character supported on $S$ trivial on rationals is therefore trivial. Here “supported” follows from triviality on the individual outside factors by density of finite deviations. This argument addresses all characters, without taking cube roots of global central characters.

It follows that $P$ is constant by Fourier uniqueness on compact abelian groups and continuity. For different lists the constant is zero, since already one selected local label differs. For the same list the constant is $\langle f,g\rangle_{[G]}$. Evaluating at $1$ gives an isometry on the dense subspace of each copy and pairwise orthogonality across lists. Restriction there intertwines right translation by $H(\mathbb A)$, so completion gives the promised closed embeddings. This does not evaluate arbitrary measurable functions on a null fibre. Neither a disintegration statement valid almost everywhere nor abstract equivalence of restrictions alone would give this conclusion.

## 5. Falsification tests and scope

For $S=\{11,23\}$ the two lists are $(110,011)$ and its reverse. They have equivalent local restrictions even as the upstairs tensors differ. The local twists identifying them fail the rationality test in §4. By contrast fixing $101$ at 11 and $000$ at 23 gives one list in those orbits. It yields three different representations downstairs, each with one copy from that list. The isometry still applies since the extra stabilizer is supported in $S$. This distinguishes orbit size from restriction length.

The following exact checks use the cubic residue map $x\mapsto x^{(p^2-1)/3}$ in $\mathbf F_p[i]$ as an order-three character after identifying its image with complex cube roots. They also exhibit a rational element detecting any chosen nonidentity product of the selected local twists by lifting a single residue and setting the others to one by CRT.

~~~python
from itertools import product
from functools import reduce
from operator import xor
P = [11,23,47,59,71]
one = (1,0)
def power(z,n,p):
    def mul(u,v):
        a,b = u
        c,d = v
        return ((a*c-b*d)%p,(a*d+b*c)%p)
    r = one
    while n:
        if n%2: r = mul(r,z)
        z = mul(z,z)
        n //= 2
    return r
def chi(z,p):
    return power(z,(p*p-1)//3,p)
for p in P:
    assert p%12==11 and all(p%d for d in range(2,int(p**0.5)+1))
    units = [z for z in product(range(p),repeat=2) if z!=(0,0)]
    assert len({chi(z,p) for z in units})==3
    assert all(chi(z,p)==one for z in [(a,0) for a in range(1,p)]+[(0,1),(1,1)])
    a,b = next(z for z in units if chi(z,p)!=one)
    m = reduce(lambda x,y:x*y,(r for r in P if r!=p))
    t = m*pow(m,-1,p)
    x = (1+t*(a-1),t*b)
    assert [r for r in P if chi(x,r)!=one]==[p]
rot = lambda b: ((b&3)<<1)|(b>>2)
assert [rot(b) for b in (0,6,5,3)]==[0,5,3,6]
for k in range(1,9):
    hist = [0]*8
    for row in product((6,5,3),repeat=k):
        hist[reduce(xor,row)] += 1
    assert hist[0]==(3**k+3*(-1)**k)//4
    assert all(hist[t]==(3**k-(-1)**k)//4 for t in (3,5,6))
    print(k,hist[5])
~~~

The nonzero-target counts are $1,2,7,20,61,182,547,1640$. These checks concern finite arithmetic and counting. Actual automorphy comes from §2 and independence from §4.

**Comparison with multiplicity claims.** Simple connectedness alone gives no uniform adelic bound. See already [Gan–Gurevich, *Non-tempered Arthur packets of $G_2$*, §§3.10–3.11, Theorem 3.11(ii)](https://doi.org/10.1515/9783110892703.129) for unbounded cuspidal and discrete multiplicities on a simply connected group. Their §4 discussion of tempered parameters is separate from that non-tempered theorem. Here the mechanism uses tempered packets of an outer form of type $A_2$. The multiplicity-one statement of Chen–Zou Theorem 2.6 concerns $G$, where all the counted tensors differ. A bound for the real representation at a given congruence level, as in the setting of [Sarnak–Xue, *Bounds for multiplicities of automorphic representations*](https://doi.org/10.1215/S0012-7094-91-06410-0), concerns a different quantity and can depend on level. In the present compact setting even the elementary finite-dimensional bound at fixed level and infinity type is compatible with growth as the finite data vary. No priority claim or inference about split special linear groups is needed.
