# A cycle pairing forces a uniform gap for the quintic Tate pair

The comparison works for every prime $p\ge5$. The small constants below are chosen for a transparent construction. The replay in the appendix independently expands the two quintic pairings.

## Result

Use the algebraic translation action $U=\mathbb G_a$ over a field of characteristic $p$, $E_j=k[z]_{<j}$, and put $\ell=p-1$. With the notation of [Tate divided square, §1](https://github.com/jawest/langlands-atg/blob/main/paper/tate-divided-square-probe.md), the nonsplit and split dimensions are
$$
 h_1(m)=\dim(\operatorname{Sym}^m E_{p+1})_U,\qquad
 h_p(m)=\dim(\operatorname{Sym}^m(k\oplus E_p))_U.
$$
These are the divided-power invariant Hom dimensions by duality, since the marked line is trivial. Coinvariants always divide out the **vector-space span** of positive translation coefficients.

For every $m\ge4p^2$ we prove
$$
 \boxed{h_p(m)-h_1(m)\ge c_p m^\ell,\qquad
 c_p=\frac{1}{2^{\ell+1}(\ell-1)!\,\ell!\,(4p^3)^\ell}.} \tag{1}
$$
In particular, with $c_5=1/(4608\cdot500^4)$, for all $m\ge100$,
$$
        h_1(m)/h_5(m)\le 1-c_5/9<1.
$$
This addresses existence of a uniform relative gap, without trying to optimize its size.

In terms of the shared four-block function $F$ in [the shared profile theorem](quintic-tate-transfer.md), (1) implies at every $x>0$
$$
 \int_0^x F(5(x-z),z,z,z)\,dz
 \le \frac54 \int_0^x F(z,z,z,z)\,dz-30c_5x^4. \tag{2}
$$
Indeed apply that transfer at $m=\lfloor 5^j x\rfloor$ and take the limit after dividing by $5^{4j}$, using scaling to cover all $x$. The proof of (1) itself needs neither the existence of $F$ nor any estimate on its approximation tail.

## 1. A source of extra, homogeneous relations

Let $X_i$, $0\le i\le\ell$, be the letters corresponding to $z^i$, and $X=X_0$. Both actions translate these letters. On the last letter $A$ the split action is trivial and the nonsplit action is $A\mapsto A+t^pX$. Write $R_0(t)$ for translation on the common letters.

Filter the degree-$m$ space by increasing $A$-degree. The associated graded of the nonsplit relation subspace contains every split relation by taking the leading $A$-terms of the same coefficient tests. Consequently it suffices to exhibit additional homogeneous nonsplit relations which are independent modulo the split ones.

Take $f\in\operatorname{Sym}^n E_p$, $k=m-n$, and a power $R$ of $p$. Suppose $\deg_t R_0(t)f<pR$, $k\ge R$, and $\binom{k}{R}\ne0$ in the field. Then
$$
                       A^{k-R} X^R f \tag{3}
$$
is a nonsplit relation. Apply the nonsplit action with parameter $t$ to the polynomial input $A^kR_0(-t)f$. The result is $(A+t^p X)^k f$. At coefficient $t^{pR}$ the identity term from the input is zero by the degree hypothesis. All remaining terms are positive coefficient images, proving (3). This does not multiply an existing relation by an arbitrary polynomial.

For $n\ge0$ identify $\operatorname{Sym}^n E_p$ with symmetric polynomials of individual degree at most $n$ in $\ell$ variables $z_i$, by substituting $X_i\mapsto e_i(z)/\binom{\ell}{i}$. Here $e_i$ denotes the elementary symmetric function. This commutes with simultaneous translation by the binomial formula. Independence follows by homogenizing with $X_0$ and using algebraic independence, and dimensions agree. Multiplication by $X^R$ becomes inclusion into the larger degree box. We will detect the included classes by invariant functionals even on the nonsymmetric ambient tensor.

## 2. The two source boxes

Choose a power $P$ of $p$, possibly one, and put
$$
 q=p^2,\quad R=qP,\quad u=(R-1)/\ell,\quad
 E=(p+1)(p-2)=q-p-2,\qquad s=\ell/2.
$$
For each integer $1\le\delta\le\lceil P/4\rceil$ use either
$$
          J=2\ \text{or}\ 3,\qquad a=J-2,\qquad n=JR-\delta .
$$
For a perfect matching $M$ of the $\ell$ vertices let $d_M$ be the product of differences $z_i-z_j$ on its edges, each oriented by $i<j$. Define
$$
 f_W=\left(\prod_i z_i^{R+u}\right)
       \sum_M d_M^{aR+(E-a)P}\, W .
 \tag{4}
$$
Here $W$ ranges over symmetric translation-invariant polynomials of total degree at most $(P-1)/2$. The matching exponent is even. For $p=5$ there are three matchings. The exponents in the sum are $18P$ for $J=2$ and $R+17P$ for $J=3$.

All these polynomials have translation parameter degree at most $\ell(R+u)=pR-1$. Their separate degrees are at most $n$. In fact
$$
 R-u-EP=P-(P-1)/\ell\ \ge\ \lceil P/4\rceil+(P-1)/2.
$$
This also gives the strict low-part bound $u+(E-a)P+\deg W<R$. We prove that the map $W\mapsto f_W$ followed by inclusion into the target box of separate degree at most $n+R$ and passage to coinvariants is injective.

## 3. An invariant dual test and its digit factorization

Enlarge the target to separate degree at most $r=(J+1)R-1$. All $\binom ri$ are units by Lucas. The perfect pairing on one factor
$$
  \langle z^i,z^j\rangle_r=[i+j=r]\frac{(-1)^i}{\binom ri}
$$
is translation-invariant. For instance it is the product of the standard alternating pairings on symmetric tensors, using the normalized symmetrizations of the $r$-fold binary words, possible since all the binomial coefficients here are units. Use its tensor product on $\ell$ factors.

Fix a perfect matching $N$. Write $d_i=z_i-z_\ell$ for $1\le i<\ell$. For a nonzero $W$, regard it as a polynomial in $d_i$ by translation invariance and choose a monomial $d^v$ with nonzero coefficient. Use the test
$$
  W^\star=\prod_{i<\ell} d_i^{P-1-v_i},\qquad
  g=d_N^{JR+(E+a)P}\,W^\star . \tag{5}
$$
This is invariant under translation. The exponent on $d_N$ is even. Its low part obeys $(E+a)P+\deg W^\star\le(E+1)P+(\ell-1)(P-1)<R$, so $g$ lies in the enlarged target. The functional obtained by pairing against it need not be symmetric.

For a single term of (4) let the high polynomials be
$$
 H_M=(\prod_i z_i)d_M^a,\qquad H'_N=d_N^J .
$$
The actual high parts are the $R$th powers of these polynomials. All low factors have separate degrees less than $R$. Since the paired exponents must add to $JR+(R-1)$, their low digits must add to $R-1$ exactly. Lucas gives
$$
 \frac{(-1)^{bR+c}}{\binom r{bR+c}}=\frac{(-1)^b}{\binom Jb}
 \quad(0\le c<R),
$$
using $\binom{R-1}c=(-1)^c$ in the field. Thus the contribution is the product of the high pairing $\langle H_M,H'_N\rangle_J$ and the ordinary top coefficient
$$
 [\prod_i z_i^{R-1}]
       (\prod_i z_i^u)\,d_M^{(E-a)P}d_N^{(E+a)P}WW^\star . \tag{6}
$$

We use the following top-coefficient observation. For any power $Q$ of $p$, in the quotient by the $Q$th powers of the variables an invertible linear change over $\mathbb F_p$ preserves the top monomial. The ideal is stable by Frobenius and the scalar on top is $\det^{Q-1}=1$, as is seen on elementary shears, permutations and diagonal scalings. The quotient here is solely a coefficient computation.

In (6) change variables to $d_i$ and $y=z_\ell$. Only $\prod z_i^u$ can supply $y^{R-1}$, and does so with coefficient one since $\ell u=R-1$. For each difference variable the exponent supplied by $WW^\star$ is less than $2P-1$, and must be $P-1$ modulo $P$. Hence (6) is precisely
$$
 [d^v]W\ \cdot\
   [\prod_{i<\ell}d_i^{q-1}]\, d_M^{E-a}d_N^{E+a}. \tag{7}
$$
In particular the coefficient of $W$ is the same for all matchings. There is no assumption that the nonsymmetric test $W^\star$ is unchanged by relabeling.

## 4. Only single cycles contribute

Consider $M\cup N$ as a multigraph, retaining any doubled edges. The second polynomial in (7) has degree $\ell E=(\ell-1)(q-1)$. If the graph is disconnected its edges span fewer than $\ell-1$ independent differences. A linear change over $\mathbb F_p$ then makes the displayed top coefficient zero.

A connected union is one alternating cycle of length $\ell$. Remove one $N$-edge and use the remaining tree edges as the basis of differences. The omitted edge is a sum of all the others with coefficients $\pm1$. By the top-coefficient observation, the low scalar in (7), apart from $[d^v]W$, is up to sign the multinomial with top $E+a$ and lower entries
$$
 \underbrace{p+1+a,\ldots,p+1+a}_{s},\quad
 \underbrace{p+1-a,\ldots,p+1-a}_{s-1}.
$$
There are no carries. The units digits sum to $p-2+a$, and the next digits to $p-2$. Lucas therefore gives a nonzero scalar. At five the lower entries are $(6,6,6)$ or $(7,7,5)$.

The high pairing is also nonzero.

* For $J=2$, the source is $\prod_i z_i$ and the target contributes its middle term on every $N$-edge. The value is $(-2)^s(-1/2)^\ell$.
* For $J=3$, the source exponents are one and two in some order on each $M$-edge. They must also be one and two on each $N$-edge. There are precisely two alternating choices around the cycle. Reversing all choices changes the source coefficient by $(-1)^s$ and the target coefficient by $(-1)^s$. The product of the pairing weights is unchanged. Thus the two nonzero terms add, since $2$ and $3$ are units.

Finally all connected matchings contribute **the same** nonzero product of the high pairing and the second scalar in (7). The stabilizer of $N$ permutes them transitively by alternating-cycle relabeling. The top coefficient on the difference space is invariant under this permutation by the observation above. Orientation signs from the high and low parts cancel because $a+(E-a)=E$ and $J+(E+a)=E+2a+2$ are even. This checks signs without permuting the extracted coefficient of $W$.

There are $2^{s-1}(s-1)!$ connected matchings, by ordering the $s$ labeled $N$-edges around a cycle with a distinguished start and choosing their orientations up to reversal. The formula also gives two when $s=2$. This number is a unit. Equations (6)–(7) now give $\langle f_W,g\rangle_r\ne0$. The functional annihilates all translation relations, proving the required injectivity, including in the smaller target box.

## 5. Counting and covering every degree

The centered elementary symmetric functions of orders $2,\ldots,\ell$ in the letters $z_i-\ell^{-1}\sum_j z_j$ are algebraically independent. For instance, adjoining the mean recovers the elementary symmetric functions by a triangular change. Hence we can take at least
$$
       \frac{(P/2)^{\ell-1}}{(\ell-1)!\,\ell!}
$$
independent $W$ in (4). Indeed the nonnegative real simplex $\sum_{i=2}^\ell i x_i<P/2$ has this volume and flooring each coordinate gives a permitted exponent tuple because $P$ is odd.

For $m\ge4p^2$ choose $P$ maximal with $4R\le m$, so $m<4p^3P$. For each $\delta$ the two choices of $k=m-JR+\delta$ differ by $R$ and both are at least $R$. Their digits at place $R$ are consecutive modulo $p$, so at least one has $\binom{k}R\ne0$. Choose it. The different $\delta$ give different $A$-degrees $k-R$, since the windows are disjoint. The classes proved independent in §4 are therefore independent modulo split relations across all choices, and (3) kills every one of them in the nonsplit quotient. The filtration argument of §1 proves (1) by multiplying the simplex bound by $P/4$.

For clarity, a crude independent upper bound on the denominator comes from tiling each $E_b$ by descending aligned digit blocks of lengths $p^j$. The degree filtration gives these factors by Lucas. Each $E_{p^j}$ is self-dual by the same pairing as in §3. For a tensor of such factors the coinvariant dimension equals the invariant dimension, at most the product of the lengths other than a largest one, by setting the variable of that block to zero. Sum over a distinguished largest block. At $J_0=\lfloor\log_p b\rfloor$ the sum of eligible lengths at the other positions is at most $b$, and at $j<J_0$ it is less than $p^{j+1}$. This gives
$$
 \dim(E_b^{\otimes\ell})_U
 \le \ell(p-1)\left(1+\frac1{1-p^{-(\ell-1)}}\right)b^{\ell-1}.
$$
The symmetric summand splits since $\ell!$ is invertible. Summing for $b=1,\ldots,m+1$ bounds $h_p(m)$ by a constant times $m^\ell$. At $p=5$ the displayed factor is below 33 and $\sum_{b=1}^{m+1} b^3\le(m+2)^4/4$, giving $h_5(m)<9m^4$ for $m\ge100$. This finishes the relative comparison.

## 6. Reproducibility and scope

Run the appendix with Python 3.9+ and assertions enabled. The script expands the quintic pairings on the original four variables without discarding any matchings. At $P=1$ the two scalars are $3,4$ in $\mathbb F_5$. At $P=5$ it uses $1$ and the centered elementary quadratic, with their monomial probes, and gives the matrices $\operatorname{diag}(3,2)$ and $\operatorname{diag}(4,1)$. It checks high contractions, the low multinomials and the connected counts also at seven and eleven, and checks the first range of binomial choices. These are controls on the symbolic argument, not extrapolations of measured ranks.

The comparison is for full algebraic additive actions on the specified reduced lattices. A sampled generator alone does not implement the coefficient test in (3). No assertion about a further arithmetic or geometric identification is used.

## Appendix: executable checks

```python
"""Odd Tate gap checks. Python 3.9+, no dependencies or sampling."""
from math import comb, factorial, prod
from itertools import product
from functools import cache

def put(f,k,x,p):
    a=(f.get(k,0)+x)%p
    if a: f[k]=a
    else: f.pop(k,None)

def mul(f,g,p):
    h={}
    for e,c in f.items():
        for d,v in g.items():
            put(h,tuple(a+b for a,b in zip(e,d)),c*v,p)
    return h

def edge(i,j,a,l,p):
    h={}
    for b in range(a+1):
        if comb(a,b)%p:
            e=[0]*l;e[i]=b;e[j]=a-b
            h[tuple(e)]=comb(a,b)*(-1)**(a-b)%p
    return h

def matching(M,a,l,p):
    f={(0,)*l:1}
    for i,j in M:
        f=mul(f,edge(i,j,a,l,p),p)
    return f

def matchings(v):
    if not v:
        yield ()
        return
    for j in range(1,len(v)):
        for m in matchings(v[1:j]+v[j+1:]):
            yield ((v[0],v[j]),)+m

def pairing(f,g,r,p):
    w=[(-1)**i*pow(comb(r,i),-1,p)%p for i in range(r+1)]
    return sum(a*g.get(tuple(r-i for i in e),0)*prod(w[i] for i in e)
               for e,a in f.items())%p

def centered2():
    # e2(z_i-mean) in four variables
    f={}
    for i in range(4):
        for j in range(i):
            form=lambda a:{tuple(int(h==t) for h in range(4)):
                           (int(t==a)-pow(4,-1,5))%5 for t in range(4)}
            for e,v in mul(form(i),form(j),5).items():
                put(f,e,v,5)
    return f

def direct(P,J):
    # Actual pairing on full four-variable polynomials. No cycle pruning.
    p=5; l=4; R=25*P; u=(R-1)//4; a=J-2
    r=(J+1)*R-1
    N=((0,2),(1,3))
    probe=matching(N,J*R+(18+a)*P,l,p)
    F={}
    for M in matchings(tuple(range(l))):
        for e,c in matching(M,a*R+(18-a)*P,l,p).items():
            put(F,tuple(i+R+u for i in e),c,p)
    weights=[{(0,)*l:1}]+([centered2()] if P>1 else [])
    matrix=[]
    for W in weights:
        f=mul(F,W,p)
        assert max(max(k) for k in f)<=J*R-(P+3)//4
        row=[]
        for T in weights:
            # Set z3=0. Pick a visible monomial in d_i=z_i-z3.
            v=max(e[:3] for e in T if e[3]==0)
            g=probe
            for i,e in enumerate(v):
                g=mul(g,edge(i,3,P-1-e,l,p),p)
            assert max(max(k) for k in g)<=r
            row.append(pairing(f,g,r,p))
        matrix.append(row)
    assert all(bool(x)==(i==j) for i,row in enumerate(matrix) for j,x in enumerate(row))
    print('p=5, P, J, full pairing matrix:',P,J,matrix)

def cycle(p,J):
    l=p-1;s=l//2;a=J-2;q=p*p
    E=q-p-2
    assert (a*q+E-a)%2==0 and (J*q+E+a)%2==0
    # Omit one N-edge, expand in the directed path around the cycle.
    deficits=[p+1+a]*s+[p+1-a]*(s-1)
    assert sum(deficits)==E+a
    M=factorial(E+a)//prod(factorial(v) for v in deficits)
    assert M%p
    N=tuple((i,i+1) for i in range(0,l,2))
    h=matching(N,J,l,p)
    vals=[]
    for M in matchings(tuple(range(l))):
        reached={0}
        for _ in range(l):
            for i,j in N+M:
                if i in reached or j in reached: reached.update((i,j))
        if len(reached)<l:continue
        g={tuple(i+1 for i in e):v for e,v in matching(M,a,l,p).items()}
        vals.append(pairing(g,h,J,p))
    assert len(vals)==2**(s-1)*factorial(s-1)
    assert all(vals)
    assert len(set((x*x)%p for x in vals))==1
    print('p, J, cycles, high contraction up to sign:',p,J,len(vals),vals[0])

def main():
    if not __debug__:raise RuntimeError('Assertions required')
    for J in (2,3):
        for P in (1,5):direct(P,J)
        for p in (5,7,11):cycle(p,J)
    for p in (5,7,11):
        R=p**2
        for m in range(4*R,4*p*R):
            assert any(comb(m-J*R+1,R)%p for J in (2,3))
    print('all checks passed')

if __name__=='__main__':
    main()
```
