# Exponentially many independent Jordan pairs at binary first detection

All statements concern the normalized operator on divided powers of one regular block over a field of characteristic two.

## Theorem

Let $L=2^e$ with $e\ge2$, $m=L+2$, $n\ge m$, $q=1+L$. On the block $W_n$ let $Nv_i=v_{i-1}$, $Nv_0=0$. Write
$$
 I_n(m)=\big((W_n^{\otimes m})^{\mathfrak S_m}\big)^{U_n},
 \qquad U_n=1+\sum_{i=1}^{n-1}t_iN^i .
$$
Use the full algebraic group. Let $A_q$ be induced by a conjugator carrying $1+N$ to $(1+N)^q$, divided by the $m$-th power of its eigenvalue on $\ker N$.

Set $f(0)=f(1)=f(2)=1$ and $f(s)=f(s-1)+f(s-3)$ for $s\ge3$. Then
$$
 \boxed{\displaystyle
 \operatorname{rank}(A_q-1)\ \ge\ 1+f(L/2-1)
 =1+\sum_{j=0}^{\lfloor (L/2-1)/3\rfloor}\binom{L/2-1-2j}{j}.}
$$
The difference is square-zero, so this is a lower bound for the number of size-two Jordan blocks of the full operator. If $\rho>1$ is the real root of $\rho^3=\rho^2+1$, then $f(s)=\Theta(\rho^s)$, by induction bounding the first three values above and below by constant multiples of $\rho^s$. The bound grows exponentially in the divided degree.

| $e$ | $m$ | Guaranteed size-two blocks |
|---:|---:|---:|
| 2 | 6 | 2 |
| 3 | 10 | 3 |
| 4 | 18 | 10 |
| 5 | 34 | 190 |
| 6 | 66 | 85,627 |

These are lower bounds. For example, the previous full elimination at $m=10$ gives ten blocks, so this family need not span the entire image. The proof below also gives an exact determinant for its equal-size coefficient matrices and a nonzero off-diagonal example.

## 1. The ring and two initial images

We use the [coinvariant identification](https://github.com/jawest/langlands-atg/blob/cfba8d37f49795f976dc585ad93464ebfc22cfa6/paper/monodromy-coinvariant-model.md) and [substitution formula](https://github.com/jawest/langlands-atg/blob/d0606f455a140a799931b2bb4fe03cd9cb904f1c/paper/monodromy-frobenius-substitution.md). Write
$$
 C=k[x_1,\dots,x_m]/(e_1,\dots,e_m),\qquad B=C_{\mathfrak S_m}.
$$
Here $e_i$ are elementary symmetric functions. Each $x_i^m=0$ by substituting $x_i$ into $\prod_j(T+x_j)=T^m$, so this works for all $n\ge m$. The last quotient takes **linear** permutation classes. All products are formed in $C$. Multiplication by an invariant of $C$ descends to a linear map on $B$.

We have $I_n(m)=B^*$ and $A_q=(\sigma^{-1})^*$ for the substitution
$$
 \sigma(x_i)=x_i+x_i^L+x_i^{L+1}.
$$
Since $q^2\equiv1\bmod 2L$ and $2L\ge m$, $\sigma^2=1$. Put $\Delta=\sigma-1$. Thus $A_q-1=\Delta^*$ and $\Delta^2=0$. Every exponent $r\ge2$ is fixed by substitution, by squaring for $r=2$ and truncation for $r\ge3$. Write $E(\alpha)$ for the functional testing the exponent multiset $\alpha$, or equivalently the divided tensor summing all distinct words of those indices. When using this notation on $B$, descent will follow from the construction.

Let $\tau$ test the multiset $0,1,\ldots,m-1$ (the staircase). It descends to $C$. Indeed at weight $M=m(m-1)/2$ summing all permutations of a polynomial gives its $\tau$ value times the Vandermonde in characteristic two. Repeated exponents cancel, and the staircase is the only distinct list of that sum. Below $M$ the permutation sum is zero. Factoring out a positive elementary multiplier therefore proves descent. Also $\tau\sigma=\tau$. A changed term that reaches the staircase must start with repeated ones since one $1$ must remain. Transposing two such original positions pairs the assignments without fixed points.

For every even $a$ with $0\le a\le L$ put
$$
 F_a=\sum_{i<j}\ \sum_{\substack{u+v=L+1+a\\a\le u<v\le L+1}} x_i^u x_j^v.
$$
Each $F_a$ is permutation-invariant **in $C$**. The coefficient of $t^{m-1}$ in $((1+t x_i)(1+t x_j))^{-1}$ is zero, since this series equals the product of the other $m-2$ factors. Multiplying that relation by $x_i^a$ and truncating gives the sum over all ordered exponent pairs of sum $L+1+a$ between $a$ and $L+1$. Their sum is odd, hence there is no middle term. Reversing the order of one position pair in $F_a$ changes it by exactly that zero relation. This proves invariance without requiring a symmetric polynomial representative.

For $a\ge2$ we have $\sigma F_a=F_a$. In $F_0$ only the terms with $u=1$ change, and
$$
 \sigma F_0-F_0=\sum_{i<j}x_i^{L+1}x_j^L
$$
because the other sum is $e_2^L=0$. It follows that $w(f)=\tau(F_0 f)$ satisfies
$$
 (w\Delta)(f)=\tau((\sigma F_0-F_0)f)=V(f),
 \qquad V=E(0^3,1,2,\ldots,L-1).
$$
Indeed the selected two positions must both start at zero to complete the staircase. Each of the three choices from the three zeros works.

We also need the low image $V_{\rm low}=E(0^{m-3},1,1,1)$. Take $w_{\rm low}$ to be the sum of evaluations at the points having two zeros and $L$ ones, supported only in weight $m$. This counts $\binom{b_0}2$ modulo two for $b_0$ zero exponents. The elementary generating series there is $1+t^L$, so only $e_L$ times a quadratic needs testing. Its two types give $\binom{L+1}2$ and $\binom L2$, both even. Thus the functional descends. In the change through weight $m$ there can be only a single replacement of a $1$. Two ones in weight two give cancelling terms, and in weight three type $(2,1)$ gives $\binom L2=0$ while type $(1,1,1)$ gives $3\binom{L-1}2=1$. Hence $w_{\rm low}\Delta=V_{\rm low}$.

## 2. Products of fixed multipliers

For a strictly increasing list $B'=(b_1,\ldots,b_k)$ of positive even indices let $P_{B'}=\prod_i F_{b_i}$, with empty product $1$. To simplify the notation for lists below we use $B'$ throughout, reserving $B$ for the permutation quotient. Define
$$
 W_{B'}(f)=\tau(F_0P_{B'} f),\qquad
 V_{B'}(f)=V(P_{B'} f).
$$
Since the factors in $P_{B'}$ are invariant and fixed by substitution,
$$
 W_{B'}\Delta=V_{B'},\qquad V_{B'}\Delta=0.
$$
This is the crucial compatibility with the full action. Each multiplier also has square zero by truncation, since every pair of exponents in it has sum greater than $L+1$. We will show independence for a particular family of squarefree products.

For each $k\ge0$ use all lists in
$$
 \mathcal A_k=\{(a_1<\cdots<a_k):\ a_j\text{ even},\quad
                     2\le a_j\le L-4k-2\}.
$$
Include the empty list. For a row indexed by $A\in\mathcal A_k$ set
$$
 t_j=(L-4j-a_j)/2\quad(1\le j\le k).
$$
These are strictly decreasing and lie in $[1,L-1-2k]$ since $L\ge6k+2$ for nonempty lists of positive length. Form $g_A$ from the multiset of exponents
$$
 0,0,0,\quad 1,2,\ldots,L-1-2k,\quad
 \text{two extra copies of each }t_j
$$
in nondecreasing order so identical values occupy consecutive slots. There are $m$ slots. Each $t_j$ now occurs three times. Relative to the positive part of $V$ the missing heights are
$$
 H=\{L-2k,\ldots,L-1\}.
$$

## 3. The triangular minor

Consider the coefficient $V_{B'}(g_A)$. Each factor of $P_{B'}$ has two strictly positive increments. To reach the multiset tested by $V$, at least two positions in each positive triple must be changed. If $|B'|<k$, there are too few positions and the entry is zero.

Suppose $|B'|=k$. All $2k$ positions used must be distinct, exactly two from each triple. The resulting heights must fill $H$ bijectively. We claim that all terms splitting any one triple between two different factors cancel. Take the first split triple in the fixed row order and swap its two selected positions between their factors. Each partner position is in a different triple. The slots of the chosen triple are contiguous, so their order relative to either partner stays the same. This preserves the rule that the smaller increment goes on the smaller position. Both starting values are equal, so the output multiset is unchanged. The involution has no fixed term, and it preserves which triples split. In characteristic two it eliminates all such terms.

Each surviving term therefore assigns one factor to each triple. For a permutation $\pi$ of the factors, the two distinct destination heights at triple $j$ must sum to
$$
 2t_j+L+1+b_{\pi(j)} .
$$
Conversely every such allocation of unordered pairs of heights in $H$ contributes one modulo two. Indeed both destinations exceed $t_j$, their increments are distinct with the prescribed sum and at most $L+1$, and the smaller increment is then at least $b_{\pi(j)}$. There are three ways to select the two positions of that triple and only one allowed orientation.

For the first $h$ triples the sum of their $2h$ destinations cannot exceed the sum of the $2h$ largest holes. By definition of the $t_j$ the latter is
$$
 \sum_{j=1}^h ((L-2j)+(L-2j+1))
 =\sum_{j=1}^h(2t_j+L+1+a_j).
$$
Consequently any surviving allocation requires
$$
 \sum_{j=1}^h b_j\ \le\ \sum_{j=1}^h b_{\pi(j)}
 \ \le\ \sum_{j=1}^h a_j
 \qquad(1\le h\le k),
$$
with equal totals at $h=k$. In particular $B'$ is lexicographically at most $A$.

If $B'=A$, equality throughout forces $\pi$ to be the identity, since the indices are distinct. Each prefix uses exactly the largest available heights. The unique height pair at triple $j$ is therefore $(L-2j,L-2j+1)$. This allocation exists, with increments $(L+a_j)/2$ and $(L+a_j)/2+1$. Its coefficient is $3^k=1$ in the field. For the empty list the diagonal value is directly $V(g_\varnothing)=1$.

Thus the equal-size blocks are lower unitriangular in increasing lexicographic order, and the blocks with fewer factors than triples vanish. The whole matrix is invertible by block triangularity. The extra column $V_{\rm low}$ vanishes on all $g_A$ since the positive interval contains $2$. Its value on the monomial of type $(1,1,1)$ padded with zeros is one. This gives one more independent image. The images lie in the kernel by square-zero, so their explicit preimages and images give independent Jordan pairs and can be extended to a Jordan basis.

There are $\binom{L/2-1-2k}{k}$ choices of a list at size $k$. The summed count is $f(L/2-1)$, for instance by counting tilings of a row by pieces of lengths one and three with $k$ long pieces. This proves the theorem.

## 4. The exact mixing inside an equal-size block

There is a smaller parity formula besides the prefix bound. In a surviving height allocation each pair has odd sum and so uses one even and one odd height. Swap each even height in $H$ with its consecutive successor and each odd height with its predecessor, simultaneously in every assigned pair. Every sum stays fixed. The allocation is fixed precisely when every labelled triple uses a consecutive pair $(L-2h,L-2h+1)$. All other allocations cancel.

In the ring $k[Y_1,\ldots,Y_{L-1-2k}]/(Y_i^2)$, put $Y_i=0$ for indices outside that interval. Then for $A,B'\in\mathcal A_k$,
$$
 V_{B'}(g_A)=
 [Y_{t_1}\cdots Y_{t_k}]\,
 \det\left(Y_{(L-4h-b_j)/2}\right)_{1\le h,j\le k}.
$$
Indeed assigning the factor $b_j$ to the consecutive pair indexed by $h$ requires precisely that displayed starting height. The $t_i$ are distinct, so a matching of the monomial determines the triple assignment. Determinant signs are positive in characteristic two.

For $L\ge32$, take $A=(6,8)$, $B'=(2,12)$. The off-diagonal entry $V_{B'}(g_A)$ is one. The smaller factor goes to the first triple and the lower pair of heights, the larger to the second triple and the upper pair. The reverse entry is zero by the prefix inequality. Both lists have the same sum and length, so these are genuinely coupled coefficients within one weight. Replacing $(2,12)$ by $(4,10)$ gives zero since the possible pair sums would both be $2L-5$, incompatible with the two consecutive pairs after cancellation. Thus diagonal orthogonality of these probes would be false. This does not rule out other bases or decompositions.

## 5. Independent exact checks

Save the code below as `binary-jordan-growing-pivots.py` and run `python3 binary-jordan-growing-pivots.py` with Python 3.9+ and assertions enabled. The standard-library replay uses three approaches.

* Literal expansion of $\tau(F_0 P_{B'}\Delta g_A)$ computes all coefficients for $L=4,8,16$, including different list lengths, and four specified equal-weight entries at $L=32$. It uses binomial substitution before working with ordered position pairs. It prunes only by total weight and the number of repeated positions that can still be removed. It does not invoke the split-triple cancellation or the height-matching formula.
* For $L=4,8,16,32$ the replay counts unordered allocations of the missing heights, independently compares every equal-size entry to the determinant formula, and checks all diagonal entries and prefix conditions. For $L=32$ it finds 70 nonzero off-diagonal entries within equal-size blocks.
* It checks the low functional on all row probes at those levels and verifies the numerical counting recurrence.

This proves a growing family of independent images. The rank beyond this family, including the contribution of other multipliers, remains open in general. No arithmetic sheaf or geometric comparison is asserted.

An independent determinant implementation checked the unitriangular minors through $L=32$ and recovered the 70 nonzero off-diagonal entries there.

```python
#!/usr/bin/env python3
"""Binary Frobenius pivots. Python >=3.9, stdlib, assertions enabled.
Independent labelled expansion plus a separate parity-matching replay.
Zero-based Python positions. A letter is a monomial exponent.
"""
from collections import Counter
from functools import lru_cache
from itertools import combinations, permutations, product
from math import comb


if not __debug__:
    raise SystemExit("Enable assertions for the exact replay.")


def family(L,k):
    return list(combinations(range(2,L-4*k,2),k))


def triple_labels(L,A):
    return tuple((L-4*j-a)//2 for j,a in enumerate(A,1))


def probe(L,A):
    k = len(A)
    t = triple_labels(L,A)
    assert len(set(t))==k
    assert all(1<=x<=L-1-2*k for x in t)
    g = (0,0,0)+tuple(range(1,L-2*k))+t+t
    assert len(g)==L+2
    return tuple(sorted(g))


def falling(n):
    return sum(comb(n-2*k,k) for k in range(n//3+1))


def small(L):
    m = L+2
    return (0,)*(m-3)+(1,1,1)


@lru_cache(None)
def univar(d, L):
    # ((1+x)^(1+L)-1)^d truncated at x^(L+2), directly by binomials.
    lin = [i for i in range(1,L+2) if comb(L+1,i)%2]
    s = {0}
    for _ in range(d):
        u = set()
        for i in s:
            for j in lin:
                if i+j<L+2:
                    u.symmetric_difference_update((i+j,))
        s = u
    return tuple(s)


def delta(L,g):
    choices = [univar(x,L) for x in g]
    return (z for z in product(*choices) if z!=g)


def literal(L,g,B):
    # Evaluate tau(F_0 product F_b Delta g) with all labels in place.
    # No permutation-class simplification, mixed-triple cancellation,
    # hole matching formula or triangular condition is used here.
    m = L+2
    top = m*(m-1)//2
    factors = B+(0,)
    added = sum(m-1+b for b in factors)
    def step(x,j):
        if j==len(factors):
            return int(len(set(x))==m)  # all exponents < m
        spare = 2*(len(factors)-j)
        repeat = m-len(set(x))
        if repeat>spare:
            return 0
        # One changed position can remove at most one repetition.
        # At equality both positions must be drawn from repeated
        # letters and the two results must be new and distinct.
        tight = repeat==spare
        if tight:
            seen = Counter(x)
            pos = [i for i,u in enumerate(x) if seen[u]>=2]
        else:
            pos = range(m)
        b = factors[j]
        z = 0
        for i,h in combinations(pos,2):
            if tight and x[i]==x[h] and seen[x[i]]==2:
                continue
            # i<h, the first site gets the smaller increment.
            for r in range(x[h]+b, min((m+b)//2,m-x[i])):
                s = m-1+b-r
                p,q = x[i]+r,x[h]+s
                assert 0<=r<s<m and p<m and q<m
                if tight and (p==q or p in seen or q in seen):
                    continue
                y = list(x)
                y[i],y[h] = p,q
                z ^= step(tuple(y),j+1)
        return z
    ans = 0
    for x in delta(L,g):
        if sum(x)+added==top:
            ans ^= step(x,0)
    return ans


def low(L,g):
    return sum(comb(x.count(0),2) for x in delta(L,g)
               if sum(x)==L+2)%2


def matched(L,A,B):
    # Sum over all assignments of two removed heights to each triple
    # and all assignments of factors. No dominance test is used.
    k = len(A)
    assert k==len(B)
    t = triple_labels(L,A)
    pool = tuple(range(L-2*k,L))
    @lru_cache(None)
    def rec(holes,labels):
        if not labels:
            return 1
        v = t[k-len(labels)]
        z = 0
        for x,y in combinations(holes,2):
            b = x+y-2*v-L-1
            if b in labels:
                z ^= rec(tuple(i for i in holes if i not in (x,y)),
                         tuple(i for i in labels if i!=b))
        return z
    return rec(pool,B)


def det_poly(L,B):
    # In characteristic two the determinant is the permanent.
    # Keep the coefficient support in a square-zero polynomial algebra.
    k = len(B)
    out = set()
    for perm in permutations(B):
        u = triple_labels(L,perm)
        if all(1 <= x <= L-1-2*k for x in u) and len(set(u))==k:
            out.symmetric_difference_update((tuple(sorted(u)),))
    return out


def pref(A):
    return tuple(sum(A[:i]) for i in range(1,len(A)+1))


def all_blocks(L):
    n = L//2-1
    count = nontrivial = 0
    for k in range(n//3+1):
        block = family(L,k)
        assert len(block)==comb(n-2*k,k)
        count += len(block)
        dets = {B:det_poly(L,B) for B in block}
        for A in block:
            g = probe(L,A)
            assert low(L,g)==0
            for B in block:
                x = matched(L,A,B)
                assert x == int(tuple(sorted(triple_labels(L,A))) in dets[B])
                if x:
                    assert sum(B)==sum(A)
                    assert all(b<=a for b,a in zip(pref(B),pref(A)))
                    nontrivial += int(A!=B)
                if A==B or B>A:
                    assert x==int(A==B)
    assert count==falling(n) and low(L,small(L))==1
    print('L=%d pivots with low pair=%d nonzero off-diagonal entries in equal-size blocks=%d'
          % (L,count+1,nontrivial))


def full_literal(L):
    # Check the entire matrix at small levels, including different sizes.
    lists = [A for k in range((L//2-1)//3+1) for A in family(L,k)]
    for A in lists:
        for B in lists:
            z = literal(L,probe(L,A),B)
            if len(A)==len(B):
                assert z==matched(L,A,B)
            if A==B or len(A)>len(B):
                assert z==int(A==B)
    print('literal L=%d all %d entries passed' % (L,len(lists)**2))


if __name__ == '__main__':
    assert all(falling(i)==falling(i-1)+falling(i-3) for i in range(3,130))
    for L in [4,8,16,32]:
        all_blocks(L)
        if L<=16:
            full_literal(L)
    # Same weight, genuinely mixing. Reverse order has coefficient 0.
    for A,B,z in [((6,8),(2,12),1),((2,12),(6,8),0),
                  ((6,8),(6,8),1),((6,8),(4,10),0)]:
        assert literal(32,probe(32,A),B)==matched(32,A,B)==z
        print('literal L=32',A,B,z)
    print('proved rank floors (not computed total ranks):')
    for e in range(2,10):
        print('e=%d floor=%d' % (e, 1+falling(2**(e-1)-1)))
    print('all checks passed')
```
