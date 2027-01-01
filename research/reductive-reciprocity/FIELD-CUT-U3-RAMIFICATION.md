# What ramified characters remember in the definite U(3) double packet

A check and refinement of [FIELD-CUT-FIELD-REFEREE, §§3–5](https://github.com/jawest/langlands-atg/blob/5b18331cbe3d9e57d05f6058f4f44cb91ee732ef/research/reductive-reciprocity/FIELD-CUT-FIELD-REFEREE.md).

**Results.** The signs in the Eisenstein integer example are correct. They select opposite local members **once all other finite choices are fixed to the quotient**. Neither sign forces a local member if the other places are free. A Gaussian integer example gives the same phenomenon with wild conductor six, even fixing the value on the ramified uniformizer. At a ramified quadratic extension with discriminant exponent $d$, conductor $2n$ requires only the restriction to $1+\mathfrak p^{2n-2d+1}$ upstairs. This depth is sharp. At the exceptional odd conductor even the full unit character misses one bit. Both signs occur equally often at every allowed ramified conductor.

The local theorem and arithmetic examples below use ordinary character theory. The spectral claims invoke the indicated classical packet or theta results. No higher-rank arithmetic reciprocity conjecture is needed.

## 1. Sharp local determination and exact counts

Let $K/k$ be a ramified quadratic extension of nonarchimedean local fields of characteristic zero. Write $\omega$ for its quadratic character, $q$ for the common residue size, $d=a_k(\omega)=v_K(\mathfrak D_{K/k})$, and $U^j=1+\mathfrak p_K^j$ for $j>0$, $U^0=\mathcal O_K^\times$. Consider all unitary $\chi$ with $\chi|_{k^\times}=\omega$. Write
$$
 \Psi(z)=\psi(\mathrm{Tr}_{K/k}(\delta z)),\quad
 \bar\delta=-\delta\ne0,\qquad W(\chi)=\epsilon(1/2,\chi,\Psi).
$$
Use the additive conductor convention that $\psi$ is trivial on $\mathfrak p_k^{-D}$ and no larger ideal. Then $m=2D+d+v_K(\delta)$ is the corresponding integer for $\Psi$. It is even since $\delta^2$ represents the discriminant square class and $v_k(\delta^2)=v_K(\delta)$. Conjugation inverts both characters, so $W(\chi)^2=1$ by the functional equation. Fix the additive data throughout.

**Theorem.** Exact conductor $a$ is possible precisely in the following rows. Counts are of characters, without identifying conjugates.

| $a$ | total | number of each sign | information sufficient for $W$ |
|---|---:|---:|---|
| $2d-1$ | $2q^{d-1}$ | $q^{d-1}$ | units modulo $U^a$ and one uniformizer value |
| $2n$, $n\ge d$ | $2(q-1)q^{n-1}$ | $(q-1)q^{n-1}$ | $\chi$ on $U^{2n-2d+1}/U^{2n}$ |

In the second row replacing the indicated subgroup by the next deeper one fails. For $n\ge 2d-1$ the rule simplifies to evaluation of a single base quadratic character. In particular at tame even conductor just the last nontrivial unit layer suffices. In contrast at an **unramified** quadratic extension the answer with fixed additive data is $(-1)^{a+D+v_K(\delta)}$ for every such character. Thus conductor alone has a complete yes/no answer on the unrestricted local families.

**Proof of the counts.** The prescribed character extends across $K^\times/U^a$ exactly when $\omega$ kills $U_k^{\lceil a/2\rceil}$, with the units convention at zero. This is $a\ge2d-1$. The extension count is
$[K^\times:k^\times U^a]=2q^{\lfloor a/2\rfloor}$ by the valuation and unit indices. Extensions exist by divisibility of the circle, or finite abelian duality after killing the kernel of $\omega$. Take consecutive differences. Compare [Bakić–Horawa–Li-Huerta–Sweeting (BHLS), Lemmas 6.5 and 6.7, p. 28](https://math.mit.edu/~sdlh/papers/aws.pdf#page=28) for the conductor restriction.

For $v_K(c)=a+m$, the primitive unit Fourier transform gives
$$
 W(\chi)=\chi(c)q^{-a/2}
        \sum_{u\in U^0/U^a}\chi(u)^{-1}\Psi(u/c).                       \tag{4}
$$
Indeed the transform of the inverse unit character extended by zero vanishes off the frequency shell $-a-m$ by unit translations and primitivity. At $1/c$ the self-dual measure and central Mellin power give $q^{-a/2}$ times the sum. Changing $c$ by a unit reindexes the sum. In the odd row the unramified quadratic twist is trivial on $k^\times$ and changes (4) by $(-1)^{a+m}=-1$. The two extensions of every unit prescription therefore have opposite signs.

**Even conductor.** Choose $c\in k^\times$ with $v_k(c)=n+m/2$. There is a unique unit class $y\bmod\mathfrak p_K^n$ with
$$
 \chi(1+t)=\Psi(yt/c)\qquad(t\in\mathfrak p_K^n).
$$
Indeed multiplication linearizes modulo $\mathfrak p_K^{2n}$ and the additive pairing is perfect, with primitivity forcing a unit. Summing first along $U^n/U^{2n}$ in (4) kills all classes except $u=y\bmod\mathfrak p_K^n$. The surviving factor is $q^n$. Consequently
$$
                 W(\chi)=\omega(c)\chi(y)^{-1}\Psi(y/c).                 \tag{5}
$$
Any representative gives the same result, as is also immediate from the defining relation.

Take a uniformizer $\pi$ upstairs and write $y=A+B\pi$, $A\in\mathcal O_k^\times$, $B\in\mathcal O_k$. Since $\mathcal O_K=\mathcal O_k[\pi]$, $\pi-\bar\pi$ generates the different. Thus $\mathrm{Tr}(\delta\pi)=\delta(\pi-\bar\pi)$ has base valuation $m/2-D$. On $t\in\mathfrak p_k^{\lceil n/2\rceil}$ the character $\Psi(yt/c)$ therefore has additive threshold $n-v_k(B)$ before restriction. It equals $\omega(1+t)$ there.

* If $n\ge2d-1$, this restriction is trivial. Hence $v_k(B)\ge\lfloor n/2\rfloor$ and $y$ can be chosen in $k^\times$. Then
$$
                          W(\chi)=\omega(c/y).                            \tag{6}
$$
  Knowing $\chi$ on $U^s$, $s=2n-2d+1\ge n$, determines $y$ modulo $\mathfrak p_K^{2d-1}$ and thus the base representative modulo $\mathfrak p_k^d$. Conversely every base unit $y$ occurs: the prescription on $U^n$ agrees with $\omega$ on the intersection and extends. Each unit class modulo $\mathfrak p_K^n$ arising this way has equally many extensions. Multiplication of $y$ by $b\in U_k^{d-1}$ with $\omega(b)=-1$ pairs the classes with opposite signs. They give identical restrictions on $U^{s+1}$ because $v_K(b-1)\ge2d-2$. This proves balance and sharpness, including $d=1$.
* If $d\le n<2d-1$, the base restriction is nontrivial with exact threshold $d$. Thus $v_k(B)=n-d$ and $y/A\in U^s\setminus U^{s+1}$ for $s=2n-2d+1<n$. The restriction on $U^s$ determines both the stationary class and $\chi(y)$ by the known base value. For sharpness, $y$ is nontrivial modulo $k^\times U^{s+1}$, since the first odd-depth digit cannot be removed by a base unit. It has order two there by squaring in residue characteristic two (this range is empty for odd residue characteristic). Extend the character taking it to $-1$ to the finite quotient. Twisting fixes $U^n$ and the stationary class, yet flips (5). This pairs opposite signs even within each stationary class.

The unramified comparison follows by removing the unramified quadratic twist. The remainder kills $k^\times$ and has root number one with trace-zero scaling by the Fröhlich–Queyrut formula, or by summing in base-unit orbits as in [the reviewed note §4](https://github.com/jawest/langlands-atg/blob/5b18331cbe3d9e57d05f6058f4f44cb91ee732ef/research/reductive-reciprocity/FIELD-CUT-FIELD-REFEREE.md). This completes the proof.

## 2. Which sign is spectral?

For the examples let $K/\mathbf Q$ be imaginary quadratic, $\xi$ a unitary Hecke character restricting to $\omega$ and of positive odd angular power $N\ge3$. Use the definite group of $-I_3$, with positive signed determinant at every finite place. Take the normalized double parameter $\xi[2]+1$. Its evaluated exponents are $((N+1)/2,(N-1)/2,0)$ and its compact highest weight is $((N-1)/2,(N-1)/2,1)$. At finite nonsplit places Q denotes the non-tempered Langlands quotient of normalized induction from $\xi|\cdot|^{1/2}\boxtimes1$. T denotes the supercuspidal with ordinary parameter $1+\xi\boxtimes S_2$ and both multiplicity signs negative. It is distinct from the discrete constituent of the induction. At split places take the unique evaluated quotient.

For a finite set $S$ of T choices the compact formula gives
$$
                   m(S)=\frac{1-(-1)^{|S|}W_{\rm glob}(\xi)}2.            \tag{7}
$$
The minus comes from one compact real place. See [Bellaïche–Chenevier, Astérisque 324, A.10, printed pp. 282–84](https://www.numdam.org/item/AST_2009__324__R1_0.pdf#page=295), attributing the calculation to Rogawski, *The multiplicity formula for A-packets*, §1 Theorem 1.2. I use that published account, without claiming direct inspection of the 1992 chapter. For the finite identification see [Haan, Theorem 3.2, (3-1)–(3-3), pp. 78–80](https://msp.org/pjm/2017/286-1/pjm-v286-n1-p04-p.pdf#page=12). The negative sign of the ordinary singleton on T and the positive-form scalar condition force the other negative sign. Residue characteristic two is included.

Only one place $p$ ramifies in each example. Other nonsplit places are unramified for $\xi$ and the additive scaling is a unit there. The split pairs cancel by the inverse-character functional equation. The positive real exponential and positive imaginary $\delta$ give $i^{|N|+N}=-1$. Thus $W_{\rm glob}=-W_p$. With all other finite nonsplit choices Q, equation (7) selects **Q for $W_p=+1$ and T for $W_p=-1$**. Fixing one extra T interchanges these answers. In particular there is no unconditional local selection by an epsilon factor, nor an assertion that two different characters give the very same good Hecke spectrum.

## 3. Two pairs, including a wild test

All finite additive characters below come from the negative finite exponential. In both class-number-one fields prescribing infinity and finite units gives a unique character provided the global units cancel: use inverse phase on principal generators. The restriction to the base is checked on infinity and all rational local units, which suffice by class number one of $\mathbf Q$. The two fields have class number one by their imaginary quadratic Minkowski bounds $2\sqrt{|D_K|}/\pi<2$.

### 3.1. The Eisenstein pair

Let $\delta=\sqrt{-3}$ positive imaginary, $K=\mathbf Q(\delta)$, $\zeta=(1+\delta)/2$, $N=5$. At 3 use the quadratic residue character. At split 7 use $\chi_j,\chi_j^{-1}$ with first projection $\delta=2\bmod7$ and $\chi_j(5)=e^{2\pi i j/6}$, $j=2,5$. Elsewhere take trivial units. On $\zeta$ the exponent is $5+3+2j=0\bmod6$. This uses the generator 5 at the first projection and its inverse at the second. Both restrictions to the base are $\omega$. The conductor ideal is $(7\delta)$ in both cases.

At 3, $a=1$, $m=2$, $c=\delta^3$. The split evaluation on $\delta$ is $(-1)^j$, so $\xi_3(\delta)=i^{-5}(-1)^j$. The normalized two-term Gauss sum is
$$
 3^{-1/2}\left(e^{4\pi i/3}-e^{8\pi i/3}\right)=-i,
$$
since $\mathrm{Tr}(\delta u/c)=-2u/3$. Hence $W_3=-i\,\xi_3(\delta)^3=(-1)^j$. For $j=2$ the all-Q tensor occurs, and for $j=5$ the tensor with T at 3 alone occurs. This is exactly the odd-conductor obstruction of §1. The local characters differ by the unramified quadratic twist at 3, while the change at 7 enforces global compatibility. A projective formula requiring $\xi=\chi^3$ cannot be applied directly since $3\nmid5$.

### 3.2. A wild equal-conductor pair on the Gaussian integers

Let $K=\mathbf Q(i)$, $\delta=i$, $\pi=1+i$, $N=3$ and $\zeta_8=e^{2\pi i/8}$. For $\sigma=\pm1$ use trivial units away from 2 and at 2 prescribe
$$
 \xi_\sigma(i)=i,\qquad
 \xi_\sigma(1+t)=\exp(2\pi i\sigma\,\mathrm{Im}(t)/8)
                    \quad(t\in\pi^3\mathbf Z_2[i]).                     \tag{8}
$$
Here $\mathrm{Im}$ means coefficient of $i$ reduced modulo 8. The unit group is $\mu_4\times U^3$, since the four roots have distinct images modulo $\pi^3$ and exhaust that quotient. Products of two such $t$ lie in $(8)$, so (8) is multiplicative. Both characters are trivial on $U^6$, nontrivial on $U^5$ by $t=\pi^5=-4-4i$. On odd rational units they are the character modulo 4 since $1+4\mathbf Z_2\subset U^3$ and the value on $-1$ is $-1$. The infinite factor on $i$ is $i^3$, giving unit compatibility. Both take $\pi$ to $\zeta_8^{-3}$ by principality and have value 1 on 2 since $\pi^2=2i$. This verifies the full base restriction. They have identical conductor $(8)$ and agree even on $U^4$ and on the chosen uniformizer. Their quotient is quadratic of exact conductor 4 at 2, as seen on $t=\pi^3$ and on $(4)$. The characters need not agree on uniformizers at other primes.

Here $d=2$, $m=2$, $n=3$, $c=16$. With $\Psi(z)=\psi_2(\mathrm{Tr}(iz))$ the stationary unit in (5) is $\sigma$. Formula (6) gives $W_2=\omega(16/\sigma)=\sigma$. To check directly, take $u=i^k(1+t)$ for $0\le k<4$, $t\in\pi^3/\pi^6$. The exact sum is
$$
 W_2=\frac1{8}\sum_{k=0}^3 i^{-k}\zeta_8^{\mathrm{Im}(i^k)}
 \sum_t\zeta_8^{\mathrm{Im}((i^k-\sigma)t)}.
$$
The inner sum is 8 when $i^k=\sigma\bmod\pi^3$ and zero otherwise, proving the sign without a numerical approximation. The two compact weights are the same $(1,1,1)$. Thus $\sigma=+1$ admits Q at 2 and $\sigma=-1$ admits T there, with Q elsewhere. A cutoff one digit deeper than §1 predicts identical answers and fails.

## 4. Classical cross-check by Poisson summation

One can determine the global functional equation here without multiplying local epsilon factors. Write $f$ for the conductor generator, $\Delta$ for a different generator, $g=f\Delta$ and $\eta$ for the product of finite unit prescriptions on $(\mathcal O_K/f)^\times$, extended by zero off units (likewise its inverse). Set
$$
 \Theta(t)=\sum_{a\in\mathcal O_K}\eta^{-1}(a)\bar a^N
                  e^{-2\pi t |a|^2/|g|}.
$$
The Mellin integral with exponent $s+N/2$ gives the completed Hecke series up to a constant independent of $s$, since each ideal has $|\mu(K)|$ generators. Under the trace pairing use the negative Fourier kernel $e^{-2\pi i\mathrm{Tr}(az)}$ and measure $2\,dx\,dy$. The transform of $\bar a^N e^{-2\pi u |a|^2}$ is $(-i)^N u^{-N-1}z^N e^{-2\pi |z|^2/u}$ by differentiating the Gaussian. Poisson summation on each residue class mod $f$ uses dual lattice $g^{-1}\mathcal O_K$, covolume $|f|^2|\Delta|$, and a **positive** translation phase. Primitivity makes the finite Fourier transform zero at nonunits and at unit $b$ gives $\eta(b)$ times its value at 1. Consequently
$$
 \Theta(t)=C\,t^{-N-1}\overline{\Theta(1/t)},\qquad
 C=(-i)^N(|g|/g)^N\,|f|^{-1}
       \sum_{a\bmod f}\eta^{-1}(a)e^{2\pi i\mathrm{Tr}(a/g)}.        \tag{9}
$$
Mellin substitution gives $C=W_{\rm glob}$. This calculation uses both Fourier signs, a useful safeguard against a sign reversal at odd angular power.

* For the Eisenstein pair $f=7\delta,\Delta=\delta,g=-21$. Write the residues as $7u+3v$ with $u\bmod\delta$ rational and $v\bmod7$ in the two split coordinates. The first sum gives $i\sqrt3$ since its phase is $e^{-4\pi i u/3}$. The second is the product of opposite-character Gauss sums with the same negative additive phase, equal to $7\chi_j(-1)=7(-1)^j$ by orthogonality. The factors from multiplying by 7 and 3 are trivial on the corresponding units. Hence $C=-(-1)^j$.
* For the Gaussian pair $f=8,\Delta=2i,g=16i$. The phase is $\zeta_8^{\mathrm{Im}(a)}$. The finite sum is $8\sigma$ by (8), while $(-i)^3(|g|/g)^3=-1$. Hence $C=-\sigma$.

This independently checks the analytic sign. To relate it to representations one still needs a spectral argument.

## 5. Independent evidence on the automorphic side

There are two different checks here. A theta lift constructs the asserted occurring tensor. It does not by itself rule out unrelated occurrences. For the Gaussian pair a second formulation of the full counting rule is available as well.

**Gaussian pair.** Define $\chi$ of angular power 1, with unit character $\xi_\sigma^{-1}$ at 2 and trivial units elsewhere. The unit check is $i\,i^{-1}=1$, the base restriction is $\omega$, and $\chi^3=\xi_\sigma$ since the finite unit image has exponent four and the prescribed infinity powers agree. The cube equality follows globally from class number one. Thus [BHLS §§3.3–3.6, Propositions 3.4, 3.6, 3.9 and Theorem 3.11](https://math.mit.edu/~sdlh/papers/aws.pdf#page=11) apply. With splittings $(\chi,\chi^3)$ and trivial source their projective blocks are $\chi[2]+\chi^{-2}$. Twist by the determinant character supplied by $\chi^2$ via $a\mapsto a/\bar a$ to get $\xi_\sigma[2]+1$. This adds one to the three compact coordinates, preserving cuspidality type at finite places. The product in Theorem 3.11 is $W(\chi^3)$, with the compact choice minus, exactly the two outcomes above. That theorem itself cites Rogawski and is not an independent proof of his exclusion result.

For positive occurrence one can omit Theorem 3.11. Take target of signed discriminant 1 and source Hermitian line of sign $+$ everywhere. At infinity the test in Proposition 3.9 gives minus since the positive exponential and positive imaginary scaling give $W_\infty(\chi^3)=-1$. Thus the compact lift is nonzero. Proposition 3.6 gives sign $\sigma$ at 2, positive at other finite nonsplit places. Proposition 3.4 gives a nonzero discrete global lift with exactly these components. Its anisotropic proof uses the Rallis inner product formula. The hypothesis to check is local nonvanishing where the target is anisotropic, here only the real place.

**Eisenstein pair.** There is a similar existence check without a cube root. Take BHLS splittings $(\chi,\chi^3)$ with $\chi=\xi_j$ itself. Use as source on the same positive Hermitian line the restriction $\rho=\chi|_{U_1}$, whose base change is $\chi^2$ by conjugate duality. The good target blocks are therefore $\chi[2]+1$. The details below matter because Proposition 3.6 as stated deals only with the trivial source.

* At infinity use first the trivial-source calibration of BHLS §3.5 and Proposition 3.9. Since $N=5$ the compact lift is nonzero with weight $(2,2,-4)$. For a compact line against a definite three-space the oscillator in the polynomial model has one homogeneous summand per degree: up to its vacuum determinant character it is the symmetric algebra on the standard three-space or its dual. Indeed the compact pair preserves a compatible complex structure on the real symplectic space, the creation operators transform by that complex space, and the vacuum is a line. The displayed weight forces the dual and vacuum $\det^2$, with degree six giving central exponent zero. With the central-character preserving splittings of BHLS (proof of Corollary 3.7) the degree $k$ piece corresponds to source exponent $6-k$. Thus $\rho(z)=z^5$ gives degree one and weight $(2,2,1)$. In particular Proposition 3.4 applies to this nontrivial global source too.
* At nonsplit finite places away from 3, $\chi$ is unramified quadratic, so $\rho$ is trivial there. The lift is Q by Proposition 3.6. At 3 use [Haan, Theorem 3.2(ii)–(iii)](https://msp.org/pjm/2017/286-1/pjm-v286-n1-p04-p.pdf#page=13) to compare the two source characters with the same spaces and splitting. For the trivial source the test uses $\chi^{-3}$ and for $\rho$ it uses $\chi^{-1}$. Their quotient is the unramified quadratic $\chi^2$ at 3. Both have conductor one. The trace-zero additive conductor is even, so (4) flips the sign. This relative comparison is unchanged by rescaling the trace-zero generator by a base element or inverting both testing characters. The trivial-source sign in BHLS 3.6 is $W_3(\chi^3)=-W_3(\chi)$, again by the unramified twist. Hence the actual source gives precisely $W_3(\chi)$. The ordinary singleton is $\chi^2\chi^{-2}=1$ and the two alternatives are the quotient and supercuspidal in §2.
* At split places the type II line-to-three correspondence adds a length-two segment from the fixed splitting, leaving the source singleton with the splitting correction. In the BHLS normalization the trivial-source quotient has segment $\chi|\cdot|^{\pm1/2}$ and singleton $\chi^{-2}$ (BHLS §3.4). The source multiplies the singleton by $\chi^2$, also forced by preservation of the center since the added segment stays fixed. See [Mínguez, Correspondance de Howe explicite, Théorème 1(2), p. 718 and Corollaire 6.3](https://www.numdam.org/item/ASENS_2008_4_41_5_717_0/) for the type II rule. In his matrix-action convention the variable entry is contragredient. The two split torus projections are inverse, and the central character in the unitary convention fixes the projection: the target center must have character $\chi^2$ in the first coordinate, already supplied by the length-two pair. This applies also at 7.

Thus the theta construction separates the two **positive occurrences** without using the global compact multiplicity formula. It shares local correspondence inputs with the packet description. In particular BHLS use classical local results of Rogawski. The claim of multiplicity one and absence for the alternative tensor still uses (7) or a full spectral replacement. No nonvanishing assertion about a central $L$-value was used.

## 6. Exact checks

The following code works in the integral basis $1,\zeta_8,\zeta_8^2,\zeta_8^3$ with $\zeta_8^4=-1$. It sums all 32 Gaussian units independently of the stationary-class simplification, checks the two characters on every product, and tests the tame signs by the two-term sum in §3.1 and the Fourier product in §4.

~~~python
from itertools import product
def z(k):
    k %= 8
    return tuple((1 if k<4 else -1) if j==k%4 else 0 for j in range(4))
def mul(x,y):
    a,b=x
    c,d=y
    return ((a*c-b*d)%8,(a*d+b*c)%8)
U=[x for x in product(range(8),repeat=2) if sum(x)%2]
def char(x,s):
    a,b=x
    for k in range(4):
        # (a-1)+bi divisible by -2+2i
        if (1-a+b)%4==0 and (1-a-b)%4==0:
            return (2*k+s*b)%8
        a,b=b,-a
    raise AssertionError
assert len(U)==32
for s in (1,-1):
    assert all(char(mul(x,y),s)==(char(x,s)+char(y,s))%8
               for x,y in product(U,repeat=2))
    assert char((5,4),s)==4   # 1 + pi^5 modulo 8
    g=tuple(map(sum,zip(*(z(b-char((a,b),s)) for a,b in U))))
    assert g==(8*s,0,0,0)
    assert (-3*2-2)%8==0      # pi^2=2i
    print("Gaussian",s,g,"global",-s)
assert all(char(x,1)==char(x,-1) for x in U
           if (x[0]-1)%4==x[1]%4==0)
assert char((7,2),1)!=char((7,2),-1) # 1+pi^3
for j in (2,5):
    assert (5+3+2*j)%6==0
    # i exponents: normalized 3-sum -i, uniformizer i^(-5+2j)
    local=(-1+3*(-5+2*j))%4
    assert local==2*(j%2)
    # (-i)^5 times (-1)^5 times i times (-1)^j
    global_exp=(-5+10+1+2*j)%4
    assert global_exp==(local+2)%4
    print("Eisenstein",j,"local",(-1)**j,"global",-(-1)**j)
~~~

The computations test the characters and normalizations. The proofs of the local cutoff and spectral interpretation are separate from those finite checks.
