# Even special unitary cycles with the ramified representation held fixed

## Cross-check of the two constructions

The multiplicities in [Even Test](https://github.com/jawest/langlands-atg/blob/b8f8e31f47ad8ba33997ffb2e455cca1d415b5d7/research/reductive-reciprocity/FIELD-CUT-SU-EVEN-TEST.md) and [Even Referee](https://github.com/jawest/langlands-atg/blob/b8f8e31f47ad8ba33997ffb2e455cca1d415b5d7/research/reductive-reciprocity/FIELD-CUT-SU-EVEN-REFEREE.md) survive under their stated unitary classification inputs. There is a useful extra case. Over the Gaussian field, **one fixed dyadic special unitary representation works in both parities** in every rank $4m+2\ge6$. This requires transporting its mark under changes of the inducing character. In rank six the set $\{11,23\}$ gives zero for the fixed representation and two for the original index prescription. Adding 47 gives twelve and zero respectively.

Below, a second argument for transport of enhancements uses only the global generic formula, weak transfer and ordinary split comparison. It tests the compatibility of the local twist rule on precisely the representations in question, including the negative Hermitian space. A count of characters of a component group alone would not prove any of the automorphic conclusions.

### 1. Statement and dependencies

Write $G=U(I_n)$, $H=SU(I_n)$ over $\mathbf Q$, $T=U(1)$, $Q(x)=x/\bar x$, with $E=\mathbf Q(i)$ or $\mathbf Q(\sqrt{-7})$. Put $n=2h\ge4$. Count copies in the full cuspidal spectrum, with no weighting by dimensions of fixed spaces. All representations constructed below are tempered, trivial at infinity and on the adelic derived center. They are spherical off the selected inert primes $S$ and the ramified prime. Put $k=|S|$ and
$$
 C_n(k,r)=k![z^k]\big((\sinh z)^r(\cosh z)^{n-r}
                    +(\sinh z)^{n-r}(\cosh z)^r\big).
$$

In the Gaussian case take any primes $p\equiv-1\bmod 2n$ and define
$$
 \epsilon=\sum_{p\in S}(p+1)/(2n)\pmod2.
$$
Use the adjacent marks at the selected places and the **fixed** ramified restriction defined in §4. The exact multiplicities are

| Rank | Condition | Multiplicity |
|---|---|---|
| $4m$ | either | $4C_n(k,m)$ |
| $4m+2$ | $\epsilon=0$ | $C_n(k,2m)$ |
| $4m+2$ | $\epsilon=1$ | $C_n(k,2m+1)$ |

Thus for $4m+2$ choose all primes $-1+2n\bmod 4n$. This class is coprime to $4n$, and $\epsilon=k\bmod2$. Every $k\ge2m$ gives positive multiplicity, growing without bound on each parity. The original stronger congruence $-1\bmod8n$ always gives $\epsilon=0$.

For $E=\mathbf Q(\sqrt{-7})$ take inert primes $-1\bmod4n$. The ramified choice of §5 gives
$$
                         C_n(k,0)+C_n(k,h).
$$
One may simultaneously freeze the split component at 2 on an infinite set of eligible primes.

**What is being used.**

* [Chen–Zou, JEMS 27 (2025), pp. 4775–80, Case U0, Thms. 2.1 and 2.6](https://ems.press/content/serial-article-files/51452?nt=1#page=7). The first theorem gives full near-equivalence classes with weak standard support, possibly empty. The second gives actual occurrence once for exactly the prescribed product of enhancements for generic elliptic parameters. Use (2.5), the Kottwitz condition following it and Remark 2.5. Here the Arthur factor is trivial and the global character is trivial (also Remark 5.5). All lines have conjugate-symplectic parity. The definite Hermitian group is a pure inner form. Generic describes the parameter and imposes no Whittaker model on a compact real member.
* [Chen–Zou, Represent. Theory 25 (2021), §§2.1–2.5, Thm. 2.5.1](https://arxiv.org/pdf/2008.01771#page=6) and [Props. 7.2.3 and 7.3.1](https://arxiv.org/pdf/2008.01771#page=30) give relevance, temperedness, twist transport and Whittaker change. Proposition 7.2.3 explicitly takes the space of sign $\eta(z_\phi)$ and identifies the two component groups under twisting. There is no exclusion of dyadic characteristic-zero local fields. Multiplication of a Hermitian form by a fixed trace-zero scalar gives the skew-Hermitian convention with transported datum and unchanged determinant map. This must be done on both sides. Rescaling a Hermitian form by a base scalar cannot interchange the even-dimensional discriminants. The global paper uses enhanced LLC in §2.2 and cites the local paper as [14]. Section 3 below avoids needing an independent comparison of label systems for determinant twists.
* [Ichino, §§5.2–5.3.1, pp. 12–13](https://arxiv.org/pdf/2002.09148#page=12) and [Chen–Zou §3.5, Case U0](https://ems.press/content/serial-article-files/51452?nt=1#page=19) fix the sign convention. Take real additive character $\exp(-2\pi i x)$ and half trace against $i$ or positive imaginary $\sqrt{-7}$. Positive real scaling is a norm. The datum is unramified at unramified odd inert primes. For decreasing half-exponents $\rho_n$ the positive compact member is trivial with zero-based bits $t_j=j\bmod2$.
* The only analytic pole bound needed for exactness is [Cogdell, Theorem 4.2, p. 48](https://people.math.osu.edu/cogdell.1/pcmi-www.pdf#page=48), with [Jacquet–Piatetski-Shapiro–Shalika](https://www.math.columbia.edu/~hj/Rankin%20Selberg%20convolutions.pdf). The cited theorem there concerns the full product. Deleting finitely many local factors cannot increase the pole order at one since their reciprocals are holomorphic there. For unitary characters one has equality of pole counts by classical Hecke nonvanishing and the nonzero omitted factors. No general nonvanishing theorem for higher-rank pairs is needed.
* These are published theorem inputs with the dependencies recorded on [JEMS p. 4771](https://ems.press/content/serial-article-files/51452?nt=1#page=3). The paper explicitly uses quasi-split classification and states independence from KMSW. For the subsequent status of the local intertwining relations and twisted weighted fundamental lemma see the respective claims in [Atobe et al.](https://arxiv.org/abs/2410.13504) and [Halleck-Dubé](https://arxiv.org/abs/2611.26750). This audit does not verify those foundational proofs. Good characteristic in a fundamental lemma is a different issue from residue characteristic in the stated LLC. No December arithmetic manuscript, general arithmetic GL correspondence or special unitary packet conjecture is used.

### 2. Building the global lines

Both imaginary quadratic rings have class number one (Minkowski bound $2\sqrt{|\Delta|}/\pi<2$). Use $\gamma_\infty(z)=z/|z|$ and on finite units a character $\theta$ inverse to this phase on global units. Define
$$
 \gamma_f(a)=\gamma_\infty(x)^{-1}\theta(a/x),\qquad (x)=\mathrm{ideal}(a).
$$
Changing $x$ by a unit cancels. At each selected prime take an arbitrary character $\theta_p$ of exact order $2n$ of the cyclic quotient $\mathbf F_{p^2}^\times/\mathbf F_p^\times$. At other places use trivial units except as specified below.

**Gaussian correction.** Put $P=\prod\theta_p(1+i)$. The class of $1+i$ has exact order four because its square represents $i$. Thus $P^2=(-1)^\epsilon$ independently of the primitive choices. On units modulo $(1+i)^3$ use the character sending $i$ to $-iP^{-2}$. The four Gaussian units reduce bijectively by their pairwise differences and the quotient size. This makes the total unit value on $i$ equal $-i$ as required. On odd rational dyadic units it is the sign modulo four. Hence $\gamma|_{\mathbb A_\mathbf Q^\times}=\omega_{E/\mathbf Q}$ by rational principality, the unit restrictions and infinity. In particular
$$
 \gamma_2(1+i)=e^{-\pi i/4}P^{-1},\quad
 \gamma_2(i)=\gamma_2(1+i)^2,\quad \gamma_2(2)=1.
$$
If $\gamma_2^0$ denotes the character with $P=1$, the new one is $(\gamma_2^0)^a$ with $a$ odd modulo eight, $a\equiv(-1)^\epsilon\bmod4$. Forgetting the uniformizer would lose half the order.

**Discriminant $-7$.** With $\delta=\sqrt{-7}$ use the quadratic residue character modulo $\delta$ on units at 7. It sends $-1$ to $-1$ and gives the required quadratic base character by the same check. The selected characters kill $\delta$ because its class has order at most two and the kernel size is even. Thus $\gamma_7(\delta)=-i$.

In both cases put $L_j=\gamma^{n-1-2j}=L_0\lambda^j$, $\lambda=\gamma^{-2}$, $0\le j<n$. The product is one. They restrict to the quadratic character, satisfy conjugate duality by the norm identity and are distinct by infinity. At a selected prime $\lambda$ has order $n$ and is trivial on the base. At the remaining inert primes it is trivial and the lines are identical. At every split prime the ratio on a uniformizer in one component is a generator divided by its conjugate up to root of unity and possible inversion. Its ideal has nonzero valuation there, hence it has infinite order. This includes split 2.

### 3. Why the labels give actual members and why twists move them

For a nonsplit finite place the distinct local types are lines of the requisite sign. Each multiplicity $d$ contributes $O(d)$ to the centralizer. A reflection on one copy maps to its determinant generator. Thus a bit $b$ pulls back to $b$ on **each** global position of this type, while the scalar contributes $db\bmod2$. By the bijection and pure-form criterion in §1 every label with the required scalar actually occurs locally. For $I_n$ the signed discriminant is $(-1)^h$. At the ramified place the scalar bit required is $h\bmod2$, since $-1$ is a nonnorm (norm units are 1 modulo four at Gaussian 2 and squares modulo seven at ramified 7). At the unramified inert places it is zero. At unselected ones use the spherical trivial label. There is another scalar-compatible bit on a sole type of even multiplicity, so relevance alone would be insufficient there.

At selected places take an edge $e_j+e_{j+1}$ of the cyclically indexed lines. The local Kottwitz condition is satisfied. If $u$ is the pullback of the ramified mark, **Theorem 2.6** now says that the actual restricted tensor occurs upstairs once precisely when
$$
                  \sum_{p\in S}(e_{j_p}+e_{j_p+1})=t+u. \tag{1}
$$
The test on global generators is legitimate since the scalar condition makes the product descend. A change to the other Whittaker datum adds one on each line type by local Proposition 7.3.1, including types repeated an even number of times. Coherent rational rescaling changes an even number of local data by the product formula for $\omega$. This preserves (1) for transported representations.

**Global check of the local twist rule.** Fix a nonsplit finite place $v$ and any desired admissible mark there. Add one new inert prime with the stronger congruence $-1\bmod8n$ in the Gaussian case or $-1\bmod4n$ in the other case, avoiding $v$. Such primes exist by Dirichlet or by complex conjugation in the cyclotomic compositum. All old nonsplit data persist, including the uniformizer value at the ramified prime. Allow an arbitrary even mark at the new place. It can absorb the entire discrepancy in (1) because real and ramified scalar bits cancel. Hence there is an occurring tensor with the desired local member. The argument works also for a nonspherical mark at an ordinary unselected inert prime.

Given any local character $\xi_v$ of $T_v$, extend it to an automorphic character $\xi$ trivial at infinity and at **every other nonsplit place**. Indeed prescribe $\xi_v$ on the full compact $T_v$, correct its value on $\mu(E)$ by a unit character at a split prime of good reduction injective on the roots, and use trivial characters on the remaining maximal compacts. This extends over $[T]$ because rational points integral everywhere are precisely the roots and a norm-one fractional ideal is $J/\bar J$ with $J$ principal. The latter assertion follows by choosing one valuation from each split pair. This proof allows a ramified character on the split auxiliary units.

Multiply the occurring functions by $\xi\circ\det$. At almost all places the new standard parameters are the $L_j$ (with the added prime understood) times $\xi\circ Q$, by split GL twisting and triviality at the other nonsplit places. Weak transfer and uniqueness of isobaric support put this representation in the generic near-equivalence class of those twisted lines. Explicitly a longer string is impossible at a good split place by unequal moduli, and the pole argument of §6 forces exactly those lines by comparison against their individual inverses. All other nonsplit labels and the compact member are unchanged, and split places impose no bits. Applying Theorem 2.6 again forces **the same bit at each original index at $v$** under simultaneous multiplication. Pullback from the local types is injective since every type occurs. This proves the required local translation rule in the very normalization used globally, without inferring it from equal packet sizes. The local proposition of §1 is the shorter route and needs no auxiliary weak transfer.

**Center check.** For an occurring list the central character pulled back by $Q$ equals $\prod L_j$ at good split places by ordinary GL, and at good inert places both are trivial since $T_v$ is compact and the member spherical. Global character uniqueness (or weak approximation at the exceptional places) gives equality everywhere. Hilbert 90 is onto on idèles by integral preimages at unramified places. The additional prime construction therefore proves trivial center on each original nonsplit member even for a failed word. Split members have product one directly. This reasoning also proves central compatibility for more general local line lists obtained by separately twisting the global lines by characters as in the preceding paragraph, using the extra prime to absorb the label discrepancy.

### 4. Local restriction and the Gaussian correction to the count

The local quotient $G_v/(T_v H_v)$ is $T_v/T_v^n$ by determinant, finite even at primes dividing $n$ by the open power subgroup of the local units. At the real place powering is onto. On an irreducible unitary representation conjugation on the bounded $H_v$-commutant factors through this quotient. Its character spaces are intertwining spaces for determinant self-twists, each zero or one dimensional by Schur. In particular absence of self-twists proves irreducibility. When the stabilizer is cyclic of order $d$, normalize a generating intertwiner to have $d$th power one. Its powers lie in distinct character spaces and span the commutant, so there are $d$ inequivalent constituents once each. More generally an overlap of two restrictions forces determinant equivalence. Their scalar characters agree on $T_v[n]$, so the ratio factors through powering and extends from $T_v^n$ to $T_v$ by abelian character extension. Align centers, then take a nonzero character component of an intertwiner under the finite quotient. This uses arbitrary local twists.

A preserving translation must take the initial line to one of the lines. Hence only powers of the ratio can act. There is no nontrivial one at scalar or infinite-interval places. At a selected place all $n$ rotations preserve the parameter and act freely on the edge marks for $n\ge4$. They give exactly the same irreducible restriction. At a split place the same conclusion about absence of stabilizers follows from GL twisting. Temperedness passes through the open finite-index scalar times derived subgroup and its finite central covering by $T_v\times H_v$ (restrict weak containment in the regular representation and then to the derived factor). The global restricted tensor product of the specified irreducibles is irreducible by compressing a commuting operator to finite tensor blocks with fixed tail.

**A local failure if the prime condition is weakened.** Suppose $D\lambda_p^j$ form a full tame orbit, $D|_{\mathbf Q_p^\times}=\omega_p$ and $\lambda_p=\mu\circ Q$ of exact order $n$. Here $p$ is odd inert. On units $D$ factors through $Q$, so $D^n$ contributes trivially on $T_p[n]$. The remaining determinant character is $\mu^{n(n-1)/2}=\mu^{n/2}$, the quadratic residue character on $T_p$. It kills $T_p[n]$ exactly when $2n\mid p+1$. The center comparison of §3 applies by prescribing each local ratio to a reference line separately via $T_p$ and using a different absorbing prime. At $p=3,n=4,E=\mathbf Q(i)$ take $D$ unramified quadratic and $\mu$ faithful of order four on the residue torus. All four lines have the prescribed parity but a generator of $T_p[4]$ acts by $-1$. This excludes the trivial derived center in that model.

**Dyadic orbits.** Use the baseline $\gamma_2^0$ of §2 and index its four types by $r=j\bmod4$. At $n=4m$ each occurs $m$ times. Take the restriction of mark $1100$ and its four rotations. The scalar bit is zero and the action free. At $n=4m+2$ multiplicities are $(m+1,m+1,m,m)$, with no nonidentity preserving rotation. Mark just
$$
 b=1\text{ for even }m,\qquad b=3\text{ for odd }m.
$$
This is a type of odd multiplicity as required. Its baseline restriction defines the fixed representation used in §1. At rank six the powers modulo eight are $5,3,1,7,5,3$. Only the last two type bits enter the scalar condition $b_2+b_3=1$. Marking residue 1 alone fails.

For a new exponent $a$ of §2 the new type $j$ in old coordinates is
$$
                 aj+(1-a)(n-1)/2\pmod4.
$$
Multiplying all lines by a power of the old ratio adds any constant to this expression. At $4m$ the affine map preserves adjacency. At $4m+2$ the doubled pattern, more precisely the heavier pair $\{0,1\}$, forces the aligned map to be $j$ for slope $+1$ and $1-j$ for slope $-1$. The aligning translation need not preserve the old parameter by itself. It compares two different parameters. The fixed restriction therefore uses index $b$ when $\epsilon=0$ and $b-1$ when $\epsilon=1$. These latter and former single-bit choices **within one parameter** are inequivalent on restriction by the overlap test and absence of any nontrivial preserving rotation.

For a binary target $w=t+u$, solve $x_{j-1}+x_j=w_j$ cyclically. Exactly two complementary solutions exist for even total weight. If one has weight $r$, counting words by the parities of edge usage gives $C_n(k,r)$. Positivity requires and suffices that $k\ge\min(r,n-r)$ and $k\equiv r\bmod 2$. At $4m$ each rotation leaves one adjacent pair per period, giving weight $m$. At $4m+2$ and unchanged mark the survivors are spaced by four, numbering $m$ for even $m$ or $m+1$ for odd $m$. Pairing successively gives $2m$ or its complement. For the changed mark take prefix sums of $w$ starting at zero. Each period of four is $1101$ for even $m$ or $0111$ for odd $m$. Its prefix sums contain exactly two ones, also when complemented. The last two entries of $w$ are $11$ for even $m$ and $01$ for odd $m$, with incoming parity $m\bmod2$, giving one more one. Thus $r=2m+1$ in the new case. The sign expansion of the exponential formula has four extreme terms of absolute base $n$ on the allowed parity, giving $n^k/2^{n-2}+O_n((n-4)^k)$ for positive $k$.

**Numerical discriminants of the conventions.**

* At $n=4$, $S=\{7,23,31\}$ the three kernel sizes are $1,3,4$. Hence $P=\pm1$ although individual corrections can be imaginary. Each odd word has adjacent boundary, so exactly one ramified rotation matches it. There are $4^3=64$ copies. With the zero dyadic mark the local cyclic stabilizer has order four. Each constituent receives $4^{k-1}$ copies for positive even $k$ since each odd prefix admits one last edge to reach $t$. At $k=0$ the target $t$ is nonzero.
* At $n=6$, $\{47,191\}$ gives $\epsilon=0$, target $\{1,5\}$ and two words. Four primes with the stronger congruence give 80. For $\{11,23\}$ the sizes $1,2$ give $\epsilon=1$, and the fixed target becomes $\{1,2,3,5\}$. Both solutions have weight three. Adding 47 preserves $\epsilon$ and gives $2\cdot3!=12$ words. The fixed-index answers are respectively two and zero. The distinction explains why a statement uniform in the numerical index cannot alone establish a fixed dyadic family.

### 5. Discriminant $-7$ and freezing 2

Here $2$ splits because $-7\equiv1\bmod8$. At 7 the ratio is unramified quadratic, with the two types of multiplicities $(h,h)$. The single-bit marks are both relevant and exchanged freely by that ratio. They pull back to $t$ and its complement. The two targets are empty and full, with respective edge weights zero and $h$ (the two perfect matchings). This gives the second formula of §1. At rank six the negative sign at 7 is essential. The first two positive cases $k=2,3$ give $6,12$. At rank four odd words fail and positive even lengths give $4^k/2$.

Put $\pi=(1+\sqrt{-7})/2$, $\alpha=\pi/\bar\pi$. The split component is fixed if every selected character kills $\pi$, equivalently $\alpha$ is a $2n$th power in the norm-one residue group. The factor from 7 is fixed and $\pi\bar\pi=2$, so this fixes both components. Infinitely many primes satisfy the test by Chebotarev in $E(\mu_{4n},\alpha^{1/(2n)})/\mathbf Q$. It is normal because conjugation inverts $\alpha$. Choose a prime above each rational prime in the complex conjugation class with Frobenius exactly that conjugation. The chosen complex root has absolute value one and reduces to $x$ with $x^p=x^{-1}$ away from bad primes. This proves the norm-one assertion including its field of definition, and the Frobenius restrictions ensure inertness and the required congruence. The first checks below use $\pi^2=\pi-2$ directly. For example in rank six take $1487,2063$, then add $2663$. The component at 2 stays fixed.

### 6. From local restrictions to exact automorphic multiplicity

Use probability measures and write $[J]=J(\mathbf Q)\backslash J(\mathbb A)$. All quotients here are compact by anisotropy. We give the full determinant proof to avoid any assumption on an even central index. For finite-level and finite-infinity-type vectors $f,g$ in $L^2([G])$ integrate $f(hs(a))\overline{g(hs(a))}$ over $[H]$, with $s(a)=\mathrm{diag}(a,1,\ldots,1)$. This descends to $[T]$ by rational conjugation. Its average is the probability integral on $[G]$ by right invariance under the section and kernel. It has finite Fourier expansion by the level and compact infinity type. Evaluation at one gives
$$
 \langle Rf,Rg\rangle=\sum_{\eta\in\widehat{[T]}}
                   \langle f,(\eta\circ\det)g\rangle, \tag{2}
$$
where $R$ is ordinary restriction on these continuous vectors.

Between any two counted lists every automorphic intertwining twist is trivial outside the selected and ramified primes by §4. Weak approximation on $E$ and local Hilbert 90 make $T(\mathbf Q)$ dense on this finite set, so the twist is trivial. Thus restriction on each occurring copy is isometric and distinct lists contribute orthogonally. This gives the lower bound, including each separate constituent of the zero-mark example.

For the upper bound the restrictions span densely. Extend continuous functions on the closed embedded fiber $[H]$ to $[G]$, then uniformly approximate by level averaging and finite real types. Such spaces are finite dimensional by compactness and finite double cosets. Restriction on each individual upstairs copy is bounded by (2) since the automorphic self-twist group is finite. Indeed its exponent divides $n$ by the scalar center, and twists are unramified outside a fixed set by spherical comparison (on the inert quasi-split diagonal a hyperbolic pair already maps onto the residue and principal torus units by $Q$). Local bounded-exponent quotients and ray class finiteness after pullback give finiteness. A nonzero projection from such a copy onto the desired isotypic component forces overlap at every place by taking matrix coefficients on the remaining tensor factors. This justifies using local determinant equivalence even for an unknown competitor.

At almost all places these local twists are unramified by ordinary parameter comparison. Apply Theorem 2.1 to the competitor. A longer Arthur string would give different absolute values along the same Satake entry at a good split prime, whereas the observed entries all have modulus one. The remaining weak transfer $\Sigma$ is a sum of distinct unitary cusps. The local scalars cancel in
$$
              L^B(s,\Sigma\times(\Sigma^\vee\otimes\chi)),
                 \qquad \chi=1,\lambda^{-1},
$$
outside a common finite exceptional set $B$ of places of $E$. At one the original order for $\chi=1$ is $n$, and the competitor order is at most the number of cusps by §1. Hence all are lines. For $\chi=\lambda^{-1}$ the order is $n-1$. Multiplication by $\lambda$ has no cycles by infinity and gives in- and out-degrees at most one. Thus these $n$ lines form a single path $M_0\lambda^j$. The ratio $M_0/L_0$ kills base idèles by conjugate-symplectic parity on both sides. It descends through $Q$ by Hilbert 90 to an automorphic character of $T$. Untwisting globally produces identical restricted functions. With the support aligned, Theorem 2.6 and the local overlap test force exactly the counted orbits. The same exclusion works when the original word count is zero. This proves exactness.

**Separate check of the fixed-center proof.** For both fields $T(\mathbf Q)\cap T(\mathbb A)^n=T(\mathbf Q)^n$. For each maximal prime power $d\mid n$ apply Chebotarev to $X^d-a$ over $E$. Local roots everywhere force every Galois element to fix some root, ruling out any nonidentity translation over $E(\mu_d)$. The remaining group is cyclic for odd prime powers and for Gaussian 2-powers since it fixes $i$ when $4\mid d$. In the other 2-power case one completion is $\mathbf Q_2$ and the cyclotomic extension there has full degree by total ramification. The decomposition group is therefore the whole group and fixes a local root. Combine coprime powers by Bézout. Positivity of the rational norm puts the result in $T$. Thus $[T][n]$ is represented by adelic central $n$-torsion. In a fixed scalar character space, extend functions over the scalar translates of the fiber by that character, then average the continuous extension to that central type. Formula (2) now uses only characters of $[T]/[T]^n$. On an isotypic space the sum over its finite stabilizer is its order times the fixed-vector projector, acting also on multiplicities. This verifies the normalization of Even Referee §2. No universal division by a power of two is justified.

### 7. Reproducible controls

The following independent recursion checks the word counts through rank 18 and length six, the possible phases of $P$, and the split freezing examples. It tests the arithmetic and combinatorics only.

~~~python
from collections import Counter
from math import isqrt
from itertools import product
def counts(n,k):
    d=Counter({0:1})
    for _ in range(k):
        c=Counter()
        for w,a in d.items():
            for i in range(n):
                c[w^(1<<i)^(1<<((i+1)%n))]+=a
        d=c
    return d

def C(n,k,r):
    # coefficient recursion with labeled positions
    from math import comb
    def part(s):
        a=[1]+[0]*k
        for i in range(n):
            a=[sum(comb(j,l)*a[j-l] for l in range(int(i<s),j+1,2))
               for j in range(k+1)]
        return a[k]
    return part(r)+part(n-r)
def mask(n,res):
    return sum(1<<i for i in range(n) if i%4 in res)
for n in range(4,19,2):
    m=n//4
    t=mask(n,{1,3})
    for k in range(7):
        D=counts(n,k)
        if n%4==0:
            assert all(D[t^mask(n,{i,(i+1)%4})]==C(n,k,m) for i in range(4))
        else:
            b=3 if m%2 else 1
            assert D[t^mask(n,{b})]==C(n,k,2*m)
            assert D[t^mask(n,{b-1})]==C(n,k,2*m+1)
        assert D[0]+D[2**n-1]==C(n,k,0)+C(n,k,n//2)
assert 4*C(4,3,1)==64
assert [C(6,k,2) for k in (2,3,4)]==[2,0,80]
assert [C(6,k,3) for k in (2,3)]==[0,12]
def prime(p):
    return p>1 and all(p%j for j in range(2,isqrt(p)+1))
for n,S in [(4,[7,23,31]),(6,[11,23,47]),(6,[11,59,83])]:
    assert all(prime(p) and (p+1)%(2*n)==0 for p in S)
    print(n,S,sorted({sum(a*((p+1)//(2*n)) for p,a in zip(S,A))%4
                    for A in product([1,-1],repeat=len(S))}))
for n,L in [(4,[271,607,1487,1567]),(6,[1487,2063,2663,2903])]:
    for p in L:
        assert prime(p) and (p+1)%(4*n)==0 and pow(-7,(p-1)//2,p)==p-1
        # pi^2=pi-2, so pi^((p+1)/(2n)) must reduce into F_p
        a,b=1,0
        for _ in range((p+1)//(2*n)):
            a,b=(-2*b)%p,(a+b)%p
        assert b==0 and a!=0
print("passed")
~~~

The principal qualifications are the use of generic automorphic occurrence even for the lower bound, and weak transfer plus the pole bound for exhaustion. The extra global check of twist transport itself uses weak transfer. These conclusions concern the specified restricted tensors and do not classify all tempered special unitary representations.
