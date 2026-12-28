# All divided powers of the binary Tate pair

This extends the [divided-square obstruction](tate-divided-square-probe.md). Work over $k=\overline{\mathbb F}_2$ or use algebraic group coactions over $\mathbb F_2$. Write $\Gamma^m W=(W^{\otimes m})^{\mathfrak S_m}$. In the original common marking let $W_\eta$ have letters $x,y,z$, with $x,y$ fixed and
$$
 z\longmapsto z+t y+\eta(t^2+t)x,\qquad \eta=0,1.
$$
Thus $W_0$ denotes the split additive module (the lattice with scaling $c=2$), and $W_1$ the nonsplit one ($c=1$). The fixed spaces below use the **polynomial family**. Their common sample at $t=1$ is insufficient.

## The answer

Put $s(n)=\operatorname{popcount}(n)$ and $S(n)=\sum_{i=1}^n s(i)$, with $S(0)=0$. For $h_\eta(m)=\dim(\Gamma^m W_\eta)^{\mathbb G_a}$ one has
$$
 \boxed{h_0(m)=S(m+1),\qquad
 h_1(2r)=S(r)+r+1,\qquad h_1(2r+1)=S(r)+2r+2.}
$$
Consequently
$$
 h_0(2r)-h_1(2r)=S(r),\qquad
 h_0(2r+1)-h_1(2r+1)=S(r+1)-(r+1).
$$
The dimensions agree precisely at $m=0,1,3$. In all other degrees the split answer is strictly larger. As $m$ tends to infinity,
$$
 h_0(m)=\tfrac12 m\log_2 m+O(m),\qquad
 h_1(m)=\tfrac14 m\log_2 m+O(m).
$$
Indeed, each binary position contributes half the integers up to an error bounded by its bit value, whose sum over the occupied range of positions is $O(m)$. The exact differences follow by pairing $s(2i)=s(i)$ with $s(2i+1)=s(i)+1$.

Two further consequences are proved below. In the original common marking the intersection has dimension $O(m)$, and in the adapted orbit coordinates for $W_1$ no uniform bound on basis support is possible.

## 1. The coinvariant calculation

The perfect pairing of $\Gamma^m W$ with $\operatorname{Sym}^m(W^\vee)$ pairs the sum of distinct words with its count monomial, with coefficient one. Thus we may compute the dimension by quotienting the polynomial space by the **linear span** of positive coefficients of all differences. Over an infinite field this equals the span of the pointwise differences by interpolation. Over the prime field one must retain the polynomial coefficients.

For a pair $A,C$ with $A\mapsto A+uC$, write $\rho(i)=2^{v_2(i+1)}$. In degree $n$ the surviving monomials in the coinvariant space are
$$
 A^i C^k,\qquad i+k=n,\quad k<\rho(i).
$$
Indeed $A^i C^k$ occurs as a single positive coefficient from $A^{i+l}C^{k-l}$ with coefficient $\binom{i+l}l$ precisely when $1\le l\le k$ and addition of $l$ to $i$ has no binary carry. The least positive such $l$ is the first zero bit value $\rho(i)$ by Lucas's theorem. Each positive coefficient of a monomial has only one output. The number of survivors is $s(n+1)$: in $n+1=(i+1)+k$ the lower bits of $k$ lie strictly below the lowest set bit of $i+1$. Conversely each set bit of $n+1$ gives one survivor by cutting off the bits strictly below it. For $W_0$ the extra fixed letter immediately gives $h_0(m)=S(m+1)$.

For $W_1$ use the adapted letters $x,y'=y+x,z$. Their dual coordinates have action
$$
 A\mapsto A+t^2 C,\qquad B\mapsto B+t C,\qquad C\mapsto C .
$$
Here the inverse acts by the same formula in characteristic two. The key invariant is $Y=B^2+AC$. Set $R=k[A,Y,C]$ with degrees $1,2,1$. The monic relation $B^2=Y+AC$ gives the graded vector space splitting
$$
 k[A,B,C]=R\oplus BR.
$$
For $r\in R$, let $P_l r=[u^l]r(A+uC,Y,C)$. Then
$$
 r\longmapsto \sum_{l\ge0}t^{2l}P_l r,\qquad
 Br\longmapsto B\sum_{l\ge0}t^{2l}P_l r+C\sum_{l\ge0}t^{2l+1}P_l r .
$$
Every positive coefficient in the first summand lies in $CR$. Conversely the coefficient of $t$ from $Br$ is exactly $Cr$ for every $r$. The remaining outputs are exactly the $BP_l r$ for $l>0$. Therefore, with $D(R)=\sum_{l>0}P_l R$,
$$
 \boxed{\text{difference span}=CR\oplus B D(R),\qquad
 \text{coinvariants}\simeq R/CR\ \oplus\ B(R/D(R)).}
$$
These are graded vector spaces. For example $C$ belongs to the difference span, but $ABC$ survives in degree three by the two-letter test with $i=k=1$. The span is therefore not an ideal.

The first summand contributes $\lfloor m/2\rfloor+1$. In the second summand each power $Y^j$ is independent, and the remaining $A,C$ degree is $m-1-2j$. The preceding two-letter calculation gives
$$
 h_1(m)=\lfloor m/2\rfloor+1+
 \sum_{0\le j\le (m-1)/2} s(m-2j).
$$
Splitting the parity of $m$ proves the formulas. Equivalently the ordinary integer Hilbert series satisfy
$$
 (1+z)H_1(z)=\frac1{(1-z)^2}+zH_0(z),
 \qquad H_\eta(z)=\sum_{m\ge0}h_\eta(m)z^m.
$$

## 2. An explicit divided-power basis and a sharp support test

Let $E(a,b,c)$ be the sum of distinct words with the indicated counts in $x,y',z$ for $W_1$. Use all
$$
 E(a,2j,0),\qquad a+2j=m,
$$
and all
$$
 V(i,j,k)=\sum_{l=0}^{\min(i,k)}\binom{j+l}j E(i-l,2(j+l)+1,k-l),
 \qquad i+2j+1+k=m,\quad k<\rho(i).
$$
Binomial coefficients here are reduced modulo two. These are the duals of the quotient basis $A^aY^j$ and $BA^iY^j C^k$, respectively. Indeed in $A^a B^{2u+1} C^c=BA^a(Y+AC)^u C^c$, the coefficient of the latter quotient monomial requires $u=j+l$, $a=i-l$, $c=k-l$, and contributes $\binom{j+l}j$. For $W_0$ the basis in $x,y,z$ consists of $E(a,b,c)$ with $c<\rho(b)$.

Here is a sharp support lower bound in the specified adapted coordinates. Put $s_0=2^r-1$, $m=2s_0+1$, $r\ge1$. Among $W_1$ invariants with coefficient one on $E(s_0,1,s_0)$ the minimum number of nonzero orbit coordinates is exactly $2^{r-1}=(m+1)/4$. In particular every basis contains a vector with at least that much support.

To see this, assign orbit weight $2a+b$, preserved within each listed basis vector. In weight $m$ there are no even-$b$ vectors and one must have $i=k=s_0-j$. The condition $i<\rho(i)$ is equivalent to $i=2^v-1$, so the available $j$ are $2^r-2^v$ for $0\le v\le r$. The first is zero in increasing order and the next is $2^{r-1}$. The coefficient at $E(s_0,1,s_0)$ forces the $j=0$ vector, which has one at every orbit position $b=2l+1$ for $0\le l\le s_0$ in this weight. The first $2^{r-1}$ positions cannot be changed by any other vector. Adding the $j=2^{r-1}$ vector cancels the entire second half, since $\binom{j+l}j$ is odd for $0\le l<j$ at that power of two. This is a statement about orbit support in these coordinates only.

## 3. Shared invariants under the original marking

To compare the invariant subspaces in the same tensor space use the original letters $x,y,z$. Invariance for both actions is equivalent to invariance for the two independent shears $z\mapsto z+ux+vy$. Indeed their composition at the same $t$ gives $z\mapsto z+(t^2+t)x$, and $t^2+t$ has Zariski-dense image. The other shear is $W_0$ itself. Thus the common orbit basis is
$$
 E(a,b,c),\qquad c<\min(\rho(a),\rho(b)).
$$
For each independent shear the positive coefficient maps send a source to a unique destination and distinct sources to distinct destinations whenever nonzero.

Write $n=m+2$. The exact intersection dimension is
$$
 J(m)=m+1+\sum_{\substack{r\ge1\\\text{bit }r-1\text{ of }n\text{ set}}}
             \max(0,\lfloor n/2^r\rfloor-1).
$$
Indeed $c=0$ gives $m+1$ choices. For $2^{r-1}\le c<2^r$, both $a+1,b+1$ must be positive multiples of $2^r$. This forces $c=n\bmod 2^r$, which is in range precisely under the bit condition, and gives the stated number of positive compositions. Thus $m+1\le J(m)<2m+3$. In particular the shared fraction of either space tends to zero in this marking. The first incomparable case is $m=6$, where $(h_0,h_1,J)=(12,8,7)$. At $m\le5$ the values of $J$ are $1,2,3,5,5,8$, equal to $h_1$. The intersection comparison depends on the marking, unlike the intrinsic dimensions.

## 4. Monodromy scope and checks

For the pair in [Pure Tate precision](https://github.com/jawest/langlands-atg/blob/main/paper/pure-tate-precision.md), $p=D=2$, the original lattice markings are $1,2cX,c(X^2-X)$ with $c=2,1$ for $\eta=0,1$ respectively. Substitution gives exactly the original action above after reduction. The adapted arithmetic Frobenius on the reduction for odd $q$ fixes $x,y$ and sends $z$ to $z+\overline{(1-q)/2}\,y$. It is therefore the identity or the common sampled generator $T$. The image line $L_*=\operatorname{im}(T-I)=ky$ has scalar one. Thus the normalized operator on $\operatorname{Hom}_{\mathbb G_a}(L_*^{\otimes m},\Gamma^m W_\eta)$ is the identity in every degree, and the distinction here is dimension. Both sampled actions alone give identical tests. No arithmetic descent claim or regular GL₃ identification enters this calculation.

Run the appendix using Python 3.10+ with assertions enabled. The standard-library replay checks degrees $0$ through $48$ by direct row rank of all positive coefficients in the original and adapted substitutions. Independently it acts on divided-power orbit sums by counting received letters, checks every proposed basis vector, computes common dimensions in two ways, and exhausts the small weight spaces in the support test at $m=3,7,15,31$.


## Appendix: executable checks

```python
#!/usr/bin/env python3
"""Binary Tate divided powers. Python 3.10+, no imports outside stdlib."""
from math import comb

def mons(m):
    return [(a,b,m-a-b) for a in range(m+1) for b in range(m-a+1)]

def rho(a):
    return (a+1)&-(a+1)

def digitsum(n):
    return sum(i.bit_count() for i in range(1,n+1))

def h1(m):
    r=m//2
    return digitsum(r)+(1+m%2)*(r+1)

def common(m):
    n=m+2
    return m+1+sum(max(0,(n>>r)-1) for r in range(1,n.bit_length()+1)
                   if (n>>(r-1))&1)

def rank(rows):
    piv={}
    for x in rows:
        while x:
            j=x.bit_length()-1
            if j not in piv:
                piv[j]=x
                break
            x^=piv[j]
    return len(piv)

def dual_rows(words,idx,kind):
    # Direct polynomial substitution in the dual monomial basis.
    # 0: A fixed, 1: A+t^2 C, 2: A+(t^2+t) C. Always B+t C.
    for a,b,c in words:
        rows={}
        for i in range(a+1 if kind else 1):
            if not comb(a,i)%2: continue
            for j in range(b+1):
                if not (i+j and comb(b,j)%2): continue
                bit=1<<idx[a-i,b-j,c+i+j]
                for l in ([i] if kind!=2 else range(i+1)):
                    if comb(i,l)%2:
                        power=i+j+l
                        rows[power]=rows.get(power,0)^bit
        yield from rows.values()

def bases(words,idx):
    E=lambda a,b,c: 1<<idx[a,b,c]
    W0=[E(a,b,c) for a,b,c in words if c<rho(b)]
    W1=[E(a,b,0) for a,b,c in words if c==0 and b%2==0]
    for i,B,k in words:
        if B%2 and k<rho(i):
            j=B//2
            W1.append(sum(E(i-l,B+2*l,k-l) for l in range(min(i,k)+1)
                          if comb(j+l,j)%2))
    return W0,W1

def bits(x):
    while x:
        yield (x&-x).bit_length()-1
        x&=x-1

def raw(v,words,idx):
    # Orbit sum in adapted letters x,y+x,z, reexpanded in x,y,z.
    out=0
    for pos in bits(v):
        a,b,c=words[pos]
        for i in range(b+1):
            if comb(a+i,i)%2:
                out^=1<<idx[a+i,b-i,c]
    return out

def divided_test(v,words,idx,kind):
    # Independently act on tensor orbit sums. Choose the received letters
    # in a target word instead of moving letters out of a dual monomial.
    changed=set()
    for pos in bits(v):
        a,b,c=words[pos]
        for i in range(c+1 if kind else 1):
            if not comb(a+i,i)%2: continue
            for j in range(c-i+1):
                if not (i+j and comb(b+j,j)%2): continue
                for l in ([i] if kind!=2 else range(i+1)):
                    if comb(i,l)%2:
                        changed.symmetric_difference_update(
                            [(idx[a+i,b+j,c-i-j],i+j+l)])
    assert not changed

def check(m):
    words=mons(m)
    idx={v:i for i,v in enumerate(words)}
    n=len(words)
    W0,W1=bases(words,idx)
    marked=[raw(v,words,idx) for v in W1]
    allrows=[]
    for kind,V,H in [(0,W0,digitsum(m+1)),(1,W1,h1(m)),(2,marked,h1(m))]:
        R=list(dual_rows(words,idx,kind))
        assert n-rank(R)==H==len(V)==rank(V)
        for v in V:
            divided_test(v,words,idx,kind)
        if kind!=1: allrows.extend(R)
    J=common(m)
    assert n-rank(allrows)==J==len(W0)+len(marked)-rank(W0+marked)
    assert J==sum(c<min(rho(a),rho(b)) for a,b,c in words)
    assert (len(W0)==len(W1))==(m in (0,1,3))
    if m<=10 or m in (15,31,47,48):
        print(m,len(W0),len(W1),J)
    if m>=3 and not ((m+1)&m):
        s=(m-1)//2
        block=[v for v in W1 if 2*words[next(bits(v))][0]+words[next(bits(v))][1]==m]
        # Enumerate only this logarithmic-dimensional fixed weight.
        pos=1<<idx[s,1,s]
        candidates=[0]
        for v in block: candidates += [x^v for x in candidates]
        assert min(x.bit_count() for x in candidates if x&pos)==(s+1)//2

if __name__=="__main__":
    if not __debug__: raise RuntimeError("Use python3 without -O")
    print("m h0 h1 common-in-original-marking")
    for m in range(49): check(m)
    print("All direct ranks, divided bases, marked intersections and support checks passed.")

```
