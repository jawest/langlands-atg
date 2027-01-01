# Ordinary restriction and occurrence for definite U(3) in totally real towers

Referee report on [FIELD-CUT-SIGN-TOWER, §§1–5](https://github.com/jawest/langlands-atg/blob/ab0a728b8778653c7f252e3666107310b5e2dcb3/research/reductive-reciprocity/FIELD-CUT-SIGN-TOWER.md).

**Verdict.** All four examples survive. The cyclic quadratic obstruction can be purely global even when ordinary local restriction matches everywhere. The nonnormal cubic has the claimed two nonsplit descendants at the switched prime. The odd Galois assertion extends to every starting CM pair, including wild ramification. There is a converse with a precise quantifier:

> Fix a regular double string and a totally real extension $L/F$. Every occurring compact member admits an occurring member in the restricted packet matching all ordinary local restrictions if and only if the normal closure of $L/F$ has odd degree. When it exists the match in this packet is unique.

For one prescribed member the condition is weaker. I give the exact test and a rule using Hermitian lines for arbitrary extensions. There is one sign precaution for ramified pairs: the epsilon factor in the local theta comparison uses the **inverse** testing character, which can change the local sign. The change cancels in the relative formula.

## 1. Precise spectral input

Let $F$ be totally real of degree $r$, $E/F$ quadratic CM, $L/F$ totally real of degree $n$, $E'=EL$. Work on the definite group of $-I_3$, literally the group of $I_3$. Its signed determinant is 1, giving the positive pure form at every finite nonsplit place, even if $-1$ is not a norm. Write $\omega=\omega_{E/F}$ and use untwisted standard restriction. Let
$$
 \lambda[2]+\beta,\qquad
 \lambda|_{\mathbf A_F^\times}=\omega,\qquad
 \beta|_{\mathbf A_F^\times}=1,\qquad \xi=\lambda/\beta
$$
be unitary Hecke data over $E$. The bracket denotes Arthur length. Orient by $\delta\in E^\times$ with $\bar\delta=-\delta$ positive imaginary in the selected embeddings. The angular powers $d_j$ of $\xi$ are odd and $|d_j|\ge3$. Pull back all Hecke characters by norm. Since $L$ is totally real it is disjoint from $E$ over $F$, and the quadratic base character upstairs is $\omega\circ N_{L/F}$. The real lists repeat, so regularity survives.

The compact formula used here is [Bellaïche–Chenevier, Astérisque 324, A.9–A.10, pp. 280–284, especially p. 283](https://www.numdam.org/item/AST_2009__324__R1_0.pdf#page=293), attributing the multiplicity computation to Rogawski, *The multiplicity formula for A-packets*, §1, Theorem 1.2. Their global setup is a CM extension of number fields. I rely on the published account, without direct verification of the original 1992 chapter. Write $\beta(a)=\nu(a/\bar a)$ by Hilbert 90. Twisting by $\nu\circ\det$ takes $\xi[2]+1$ to the stated data. No cube root is needed. Each compact place contributes a minus sign. At a finite nonsplit $v$ let $b_v=0$ for the quotient Q and $1$ for the supercuspidal T, of finite support. Define $m_F\in\mathbf F_2$ by
$$
 (-1)^{m_F}=(-1)^r W(\xi)\prod_v(-1)^{b_v}.                      \tag{1}
$$
The multiplicity is one for $m_F=0$ and zero otherwise. At finite split places there is a singleton evaluated quotient.

The ordinary parameters over the quadratic field at nonsplit places are
$$
 Q:\ \lambda|\cdot|^{1/2}+\beta+\lambda|\cdot|^{-1/2},\qquad
 T:\ \beta+\lambda\boxtimes S_{2,D}.
$$
Here $D$ means Deligne. For the local computation use [Haan, Pacific J. Math. 286 (2017), (2-1), Theorem 3.2 and (3-1)–(3-3), pp. 73–74, 78–80](https://msp.org/pjm/2017/286-1/pjm-v286-n1-p04-p.pdf#page=12), including p. 78 n. 1 on dyadic Howe duality. Use the skew target $-\delta I_3$ and splitting characters $(\lambda,\lambda^3)$. The source parameter $\Phi=\beta\lambda^2$ has $\Phi\lambda^{-2}=\beta$ and $\Phi\lambda^{-3}=\xi^{-1}$. The target sign is positive by (2-1). The ordinary singleton sign is positive on Q, negative on T, and on T the scalar relation forces the other sign negative too. The other tempered member with the same standard WD as T is the discrete principal-series constituent, outside this double packet. The ordinary labels can be identified on the corresponding generators at nonsplit descendants since the singleton and Deligne block remain distinct with unchanged conjugate parities. Nothing here defines a general map of enhancements.

## 2. Local signs and arbitrary starting ramification

Use the positive global exponential at infinity, absolute trace on the base, and scale the relative trace by $\delta$. At a finite nonsplit $v$ put $k=F_v$, $K=E_w$, $\psi_K=\psi_k\circ\mathrm{Tr}_{K/k}(\delta\,\cdot)$ and
$$
 R_v^\pm=W_K(\xi_v^{\pm1},\psi_K),\qquad W_K(\rho,\psi)=\epsilon(1/2,\rho,\psi)
$$
with self-dual measure. These are signs, since conjugation inverts the two arguments simultaneously. By the local functional equation
$$
 R_v^-=\omega_v(-1)R_v^+ .
$$
Thus replacing inverse by direct without qualification fails, for instance at 3 in $\mathbf Q(\sqrt{-3})/\mathbf Q$. At split pairs opposite additive scalings cancel the inverse-character functional-equation factor, giving 1. The real $R_j^+=i^{|d_j|+d_j}$ and $R_j^-=-R_j^+$.

Let $u\mid v$, $l=L_u$, $n_u=[l:k]$. Write $I_v$ for those $u$ for which $K\otimes_k l$ is a field, equivalently $K$ does not embed over $k$ into $l$. Only for unramified $K/k$ is the criterion simply odd residue degree. Set $k_v=|I_v|$. At surviving places define
$$
 (-1)^{z_u}=R_u^{\prime-}/(R_v^-)^{n_u}
            =R_u^{\prime+}/(R_v^+)^{n_u}.                          \tag{2}
$$
The second equality follows by norm compatibility at $-1$. At split descendants put $z_u=0$: the product there is 1 and $n_u$ is even. Hence, with sums over old finite nonsplit places,
$$
 Z=\sum_v\sum_{u\in I_v} z_u,\qquad W(\xi')=W(\xi)^n(-1)^Z ,
$$
$$
 \boxed{\ m_L^{\rm copy}=n m_F+Z+\sum_v(k_v+n)b_v.\ }             \tag{3}
$$
This follows directly by multiplying (2), repeating the real factors and inserting (1). Only finitely many defects occur. At good unramified places all conductors, additive exponents and switch bits vanish. Copy means using the old bit at each surviving descendant and the singleton elsewhere.

A matching ordinary tensor in the restricted packet exists with multiplicity one exactly when (3) vanishes and **no switch has any split descendant**. Indeed Q restricts to the evaluated list, and the rank-one nilpotent on T stays nonzero on every finite extension. At a split descendant the only available quotient has zero nilpotent. At a nonsplit descendant Q and T are distinguished already by its rank. At the coefficient prime the same argument applies to restriction of potentially semistable WD. This is a test with the ordinary Deligne operator retained. Semisimplifying only Frobenius retains it, while forgetting the operator does not. The comparison at infinity is just repetition of the compact entries.

If parity alone is at issue, for this fixed string **every** occurring selection copies to an occurring tensor exactly when $Z=0$ and $k_v\equiv n$ for all $v$. Indeed outside finitely many places this congruence holds by unramified residue degrees. Toggling an exceptional bit and a fresh good inert bit preserves (1), proving necessity, and (3) proves sufficiency. This assertion imposes no ordinary matching at split descendants.

### Source lines

The local source sign in Haan's formula is $A_v=(-1)^{b_v}R_v^-$. Extension of a line with coefficient $a$ raises $\omega_v(a)$ to its $n_u$-th power. Thus the exact transitive choice is
$$
                      b_u^\theta=n_u b_v+z_u .                       \tag{4}
$$
The character on the source torus pulls back by norm since the norm commutes with $x/\bar x$. The tower law in (2) gives $z_{t/v}=z_{t/u}+[L'_t:L_u]z_{u/v}$ for surviving chains, and a split algebra stays split. Since the omitted local degrees are even, (3) gives $m_L^\theta=n m_F$. The rule is equivariant under automorphisms over $F$. It need not preserve ordinary parameters.

There is also a global line calculation. Assign real line signs $A_j=-R_j^-$ and split signs 1. Their total product with the finite $A_v$ is $(-1)^{m_F}$ since the global inverse root number equals the direct one. A coherent set is realized by a global coefficient modulo norms: identify $F^\times/N E^\times$ with the relative Brauer group of the quadratic extension and use the Brauer invariant exact sequence, with $0,1/2$ at nonsplit places. Thus for occurrence the finite signs really do extend to a global line with these prescribed real signs. Its scalar extension realizes (4), with the assigned real signs repeated. This is a coherence statement. It does not invoke a global theta base change theorem or equate an auxiliary real sign convention to an independently normalized real Weil representation.

## 3. A local induction formula and the sharp odd-degree theorem

Here is a proof avoiding conductor interpolation, valid for ramified $K/k$ and even for nonnormal $l/k$. Let $P=\mathrm{Ind}_{W_l}^{W_k}1$, a finite permutation representation, $P_K=P|_{W_K}$ and $\rho=\xi_v$. Then
$$
 (-1)^{z_u}=
 \frac{W_K(\rho\otimes P_K,\psi_K)}
      {W_K(P_K,\psi_K) W_K(\rho,\psi_K)^{n_u}}.                     \tag{5}
$$
Indeed $P_K$ is the sum of inductions from the field factors of $K\otimes_k l$ by Mackey. Apply [Deligne, *Les constantes des équations fonctionnelles des fonctions L*, Théorème 4.1](https://publications.ias.edu/node/365) to the restriction of the virtual representation $\rho-1$ on each factor. The projection formula gives the numerator and first denominator. At the center the trivial-character constants are 1 and the trace characters are exactly those inherited upstairs. The split case gives opposite pairings as before. Dropping the permutation denominator without proof would not be legitimate.

For an irreducible constituent $\tau$ of $P$ define
$$
 D(\tau)=\frac{W_K(\rho\otimes\tau_K)}
                 {W_K(\tau_K)\,W_K(\rho)^{\dim\tau}} .
$$
All additive arguments are $\psi_K$. Then $D(1)=1$ and $D(\tau)D(\tau^\vee)=1$. To see this, conjugation fixes the isomorphism class of $\tau_K$ because it extends over $k$, but inverts both $\rho$ and $\psi_K$. The inverse-character functional equation pairs the two numerators to 1. The same reasoning pairs the denominator factors. No irreducibility after restriction is required. Hence only **nontrivial self-dual constituents of odd multiplicity** in $P$ matter. This provides a sufficient local test that also applies outside the Galois case.

If the local normal closure has odd order there are no such constituents. The Frobenius–Schur indicator of a nontrivial irreducible is zero since squaring permutes an odd-order group. Thus $z_u=0$. In particular an odd global normal closure gives all $n_u$ odd, $k_v\equiv n$, no splitting above nonsplit places, and equality of copying and (4) everywhere. Both root number and multiplicity are preserved. This applies to a tower of odd Galois steps since taking all conjugates of the next extension over the previous normal closure only adds an odd-order subgroup of a product of odd groups.

For a cyclic even local step surviving nonsplit, the single extra constituent is the quadratic $\eta$. Consequently
$$
 (-1)^{z_u}=\frac{W_K(\rho\eta_K)}
                      {W_K(\eta_K)W_K(\rho)},                       \tag{6}
$$
where $\eta_K=\eta\circ N_{K/k}$. This formula also works at 2. For unramified $K/k$ the middle factor is 1 by the trace-zero formula for a character trivial on $k^\times$.

**Converse for all occurring ordinary matches.** Let $N/F$ be the normal closure of $L/F$. If $[N:F]$ is even, take an involution $g$ in its Galois group. The action on the embeddings of $L$ is faithful, so $g$ has a two-cycle. The field $N$ is totally real, whence $N\cap E=F$. Chebotarev applied to $NE$ produces infinitely many good primes with Frobenius conjugate to $(g,c)$. Each is inert in $E$ and has a degree-two unramified descendant, which splits over the quadratic algebra. Switch at one such prime, and if needed at a second fresh one to satisfy (1). This occurring tensor has no ordinary match in the restricted packet. This proves the converse in the opening statement, with infinitely many witnesses. It uses the ability to vary the member, not just the field. In the odd Galois case copying is also a bijection between occurring members downstairs and invariant occurring tensors of the restricted compact packet upstairs: invariance makes bits constant on each orbit, and (3) gives descent of the sign.

## 4. Audit of the finite-unramified formulas and examples

Suppose $E/F$ is unramified at every finite place. Then $r$ is even by $\omega(-1)=1$. At inert $v$ write $a_v=a(\xi_v)$, $D_v$ for the absolute base different exponent and $t_v=v_w(\delta)$. The local calculation gives $R_v^\pm=(-1)^{a_v+D_v+t_v}$. For a quick verification strip the unramified quadratic twist, which contributes that sign by Tate's Gauss formula. For the character trivial on base scalars, the trace-zero unit pairing on each residue ring has kernel the base line by unramified perfect pairing. At positive conductor $a$ summing over base units produces
$q^a[T=0\bmod\pi^a]-q^{a-1}[T=0\bmod\pi^{a-1}]$ on the unit orbits. The first term normalizes to 1, and the second cancels by primitivity, including the full quotient at $a=1$. No division by two is used. The root number of the completed zeta quotient gives $\sum D_v\equiv r/2$ over inert places by its $i^r$ real factor.

Now $I_v$ is exactly the odd residue-degree set. At these places $D'_u=e_uD_v+\partial_u$, $t'_u=e_ut_v$, where $\partial_u$ is the relative different exponent. Thus $z_u=a'_u+\partial_u+n_u a_v$. Summing the relative different terms gives zero mod two by the zeta quotient identity on both levels and $\sum_{I_v}e_u\equiv n$. Hence $Z=\sum_v(\sum_{I_v}a'_u+n a_v)$ as in the draft. The draft's Artin-conductor identity (6) uses the correct residue-degree factor: induction of a line adds the discriminant exponent $f_u\partial_u$ to $f_u a'_u$ since base change to the unramified disjoint quadratic leaves the different exponent unchanged. The equality of dual terms uses the commuting quadratic automorphism. That conductor argument should not be carried to ramified $K/k$ by simply substituting the new different.

Take $F=\mathbf Q(\sqrt3)$, $E=\mathbf Q(\zeta_{12})$, $\delta=i$, $\beta=1$. The discriminants $12,144$ and Minkowski bounds $\sqrt{12}/2,18/\pi^2$ give the required unramified extension and class numbers one. The unique base primes at 2 and 3 are inert by the missing residue roots of orders three and four. The totally positive units of $F$ are generated by $2+\sqrt3$ (the least unit greater than 1 of positive norm by the Pell equation), the norm of $1+\zeta_{12}$. The norm kernel on units is $\mu_{12}$, so these are sufficient checks. At embeddings 1 and 5 the phases of $1+\zeta_{12}$ are $\pi/12,5\pi/12$. For weights $(k,5)$ take $A=k+25$ and cancel its phase $e^{2\pi i A/24}$ at 3. The class of $1+\zeta_{12}$ generates the order-four residue quotient since its conjugate ratio is $\zeta_{12}$ of residue order four. The class of $\zeta_{12}$ is its square. Thus the character prescriptions used below descend through principal generators and restrict to $\omega$ by base class number one. The original $(23,5)$ gives $A=48$, no finite conductor, root bit 1 and an admitted singleton switch at 3.

| test | local computation | upstairs root bit | copied T count | ordinary match in occurring packet |
|---|---|---:|---:|---|
| A, adjoining $\sqrt2$ | the extension at 3 is unramified quadratic, so the switch splits | 0 | 0 | no, despite occurrence of the copy |
| B, adjoining $\sqrt{3+\sqrt3}$ | ramified quadratic at both 2 and 3 | 0 | 1 | no, by parity alone |
| C, same extension, $(17,5)$ and no switches | order four at 3 becomes order two | 1 | 0 | no, by parity alone |
| D, cubic below | two nonsplit places above 3 | 1 | 2 | no, by parity alone |

In B the radicand is totally positive of norm 6, of valuation one at each small place. Eisenstein integral bases give different exponents $2v_{F_v}(2)+1=5,1$, with no other ramification. Formula (4) switches both places, retaining T over 3 and adding T over 2. In C the residue norm on units squares, since the extension is totally ramified of degree two. It takes order four to order two and kills the order-two control at $(-13,5)$. For this control $P=1$ rather than 2, so the downstairs bit is $1+1+1=1$; the empty downstairs selection would **not** occur. The control is a conductor check only.

For D, reduction of $X^3-X^2-6X+\sqrt3$ at 2 is the irreducible cubic $X^3+X^2+1$. The discriminant $819+112\sqrt3$ is positive in both embeddings, and has valuation one over 3 since $819$ is divisible by 3 and $112$ is a unit. Thus the field is totally real, with normal closure group $S_3$. Modulo the prime over 3 the factorization is $X^2(X-1)$; Hensel lifts the simple factor. The quadratic factor has discriminant of valuation one by the unit resultant, hence is ramified. The local degrees are 1 and 2 with both residue degrees 1. This is exactly where odd total degree fails to control the number of copied switches.

A useful additional check is to replace the finitely unramified $(23,5)$ character in A, B and D by its **cube**, of weights $(69,15)$. Each result is unchanged. These variants admit the projective exhaustion check of §6.

## 5. A ramified test that cannot be read from residue degree

Take $F=\mathbf Q$, $E=\mathbf Q(i)$, $\delta=i$ and $L=\mathbf Q(\sqrt5)$. At 2 the extension of real bases is unramified quadratic, but the quadratic CM extension downstairs is **ramified**, so the descendant remains nonsplit. The prime 5 already splits in $E$. Use the following explicit pair, with $\beta=1$, angular power 3, trivial units away from 2, $\pi=1+i$ and $\sigma=\pm1$:
$$
 \xi_\sigma(i)=i\quad\text{at 2},\qquad
 \xi_\sigma(1+t)=\exp(2\pi i\,\sigma\,\mathrm{Im}(t)/8)
 \quad(t\in\pi^3\mathbf Z_2[i]).
$$
Here $\mathrm{Im}$ means the coefficient of $i$ modulo eight. The four roots of unity represent the unit quotient by $U^3$, and cross terms from $\pi^3\pi^3$ vanish modulo 8. The conductor is six by $t=\pi^5=-4-4i$. The real power cancels the finite value on $i$, giving a global Hecke character by class number one. On rational units it gives the quadratic character mod four and at infinity the sign, so the base restriction is correct. Principality gives $\xi_\sigma(\pi)=e^{-3\pi i/4}$, where in the exponential $\pi$ denotes the real constant.

The additive exponent on $E_2$ is two. With $c_0=16$ of valuation eight, Tate's local sum gives
$$
 R_2^+=8^{-1}\sum_{u\in(\mathbf Z[i]/8)^\times}
                  \xi_\sigma(u)^{-1} e^{2\pi i\,\mathrm{Im}(u)/8}=\sigma .
$$
Indeed $\xi_\sigma(16)=1$, and writing $u=i^j(1+t)$ kills all summands after summing over $t$ except $i^j=\sigma\bmod \pi^3$. The real factor is minus and hence $W(\xi_\sigma)=-\sigma$. The occurring choice with all other bits zero is Q at 2 for $\sigma=+1$, T for $\sigma=-1$.

Upstairs the unramified quadratic character $\eta$ of $\mathbf Q_2^\times$ stays unramified quadratic on $E_2$ by residue degree one. Thus $W_K(\eta_K)=(-1)^2=1$ and twisting $\xi_\sigma$ by it multiplies the Gauss formula by $(-1)^{6+2}=1$. Equation (6) gives $z_2=0$ and $R_2^{\prime+}=1$. There are no other finite nonsplit defects because only 5 ramifies in $L$ and it is already split in $E$. The two compact signs multiply to plus. Therefore the $\sigma=-1$ case copies T once, matches ordinary restriction everywhere and fails global parity. The line rule gives Q and restores occurrence. The $\sigma=+1$ case copies Q and passes. At 2 the input sign for the Hermitian line uses $R_2^-=-R_2^+$, directly testing the inverse-character caution. This also shows why the unramified-start sufficient condition on places supporting switches cannot simply be exported to arbitrary starting fields.

## 6. Scope relative to base change and full spectral exclusions

[Chan–Flicker, IJNT 5 (2009), 1247–1309](https://math.osu.edu/~flicker.1/cf.pdf) is particularly relevant. Page 1248 fixes the **quasi-split** group and odd cyclic degree. Page 1249 defines weak lifting by good places and strong lifting by local **packet** relations everywhere. Theorem 1.1, p. 1250, states a packet image result under a multiplicity-one hypothesis. The discussion there and at the start of §3 explains the dyadic caveat in their argument. Lemma 2.8 treats the quasi-packet from a one-dimensional endoscopic datum. Proposition 3.13, pp. 1298–99, compares twisted sums and differences of the quotient and cuspidal characters. Proposition 4.1 produces an invariant occurring representative. These statements neither require even cyclic or nonnormal lifting nor assert ordinary restriction of every marked compact member. I use none of their conditional steps to deduce (3)–(5).

Likewise cyclic general linear base change concerns GL parameters. At a T place the ordinary transfer has a Deligne block, whereas the evaluated global Arthur list at that same place has two outside lines. Restricting those two different starting data gives different answers. The distinction is already explicit in [Bellaïche–Chenevier A.10, p. 283](https://www.numdam.org/item/AST_2009__324__R1_0.pdf#page=296). A theorem on good comparisons or on transfers of the evaluated GL list cannot force equality with the packet member's ordinary local parameter at T.

There is a strengthening that avoids depending on how one interprets *exhaustion* in the compact transcription. For $\xi=\chi^3$ with $\chi$ conjugate-symplectic, normalize $\beta=1$ and twist by the determinant character with base change $\chi^{-2}$. The data become $\chi[2]+\chi^{-2}$ with trivial central character. [Bakić–Horawa–Li-Huerta–Sweeting, §§3.4–3.6, Theorem 3.11(1), pp. 14–15](https://math.mit.edu/~sdlh/papers/aws.pdf#page=14) identify the **entire near-equivalence space** for this projective datum by the stated sign choices. I cite the linked author manuscript, without assuming journal publication of this supplementary check. Its proof itself invokes Rogawski, so this is a scope check, not an independent stabilization proof.

To use this with a hypothetical competing tensor, its ordinary matches imply the same central character after twisting, by the local determinant rule. Even equality of the split good central characters suffices: pull a central discrepancy back by $a/\bar a$ and use Hecke character uniqueness on the density-one set of primes upstairs over split primes. Trivial central character descends to the projective group. Indeed the obstruction to lifting projective points lies in $H^1(U_1)$, killed by two, and the determinant on central scalars is the cube, forcing that obstruction into the kernel of cubing. This works globally and locally, with integral lifting at good places by smooth reduction. Thus the competing tensor would lie in the projective near-equivalence space, where the alternative tempered label outside the quasi-packet is unavailable.

In A–D replace $\xi$ by $\xi^3$ throughout, retaining singleton 1. Odd angular signs are unchanged, and in C the order-four character and its norm pullback keep their orders. Thus all four tests have versions to which this stronger argument applies on both levels. In §5 the characters already have cube roots: use angular power one and the inverse finite unit character at 2, trivial units elsewhere. The unit image has exponent four and the global units cancel, so cubing recovers the original character by class number one. Consequently the negative tests in these variants exclude any occurring tensor with all the specified ordinary restrictions in the full near-equivalence space. For arbitrary noncube data the stated theorem is internal to the specified packet unless one adds the exhaustion input. No claim is made about general enhanced functoriality or nondefinite forms.

## 7. Reproducible checks

This code uses exact integers for the Gaussian Gauss sums in the basis $1,\zeta_8,\zeta_8^2,\zeta_8^3$. It tests the arithmetic and bit bookkeeping, not the packet classification.

~~~python
from itertools import product
from math import gcd
assert all((x**3-x*x-6*x+1)%2 for x in range(2))
b,c=-1,-6
a0,a1=b*b*c*c-4*c**3-27*3,-4*b**3+18*b*c
assert (a0,a1)==(819,112) and a0*a0>3*a1*a1
assert a0%3==0 and a1%3!=0
for k,o in [(23,1),(17,4),(-13,2)]:
    assert 24//gcd(24,k+25)==o
    assert 24//gcd(24,3*(k+25))==o
for name,n,old,sw,cond,copy,loss,fail in [
    ('A',2,1,1,0,0,1,0),('B',2,1,1,0,1,0,1),
    ('C',2,0,0,1,0,0,1),('D',3,1,1,0,2,0,1)]:
    assert (old+sw)%2==0
    assert (3*n+cond+copy)%2==fail
    assert loss or fail
    print(name,'parity failure',fail,'split loss',loss)
def power(j):
    j%=8
    return tuple((1 if j<4 else -1) if k==j%4 else 0 for k in range(4))
def unit(a,b,s):
    for j in range(4):
        if (1-a+b)%4==(1-a-b)%4==0:
            return (2*j+s*b)%8
        a,b=b,-a
    raise AssertionError
U=[(a,b) for a,b in product(range(8),repeat=2) if (a+b)%2]
for s in [1,-1]:
    assert len(U)==32 and unit(5,4,s)==4
    g=tuple(map(sum,zip(*(power(b-unit(a,b,s)) for a,b in U))))
    assert g==(8*s,0,0,0)
    for a,b in U:
        for c,d in U:
            assert unit(a*c-b*d,a*d+b*c,s)==(unit(a,b,s)+unit(c,d,s))%8
    print('dyadic',s,g,'copy failure',int(s<0))
~~~
