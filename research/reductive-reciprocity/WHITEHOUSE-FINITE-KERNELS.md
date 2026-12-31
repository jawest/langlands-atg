# Finite kernels for the two integrals in Whitehouse §5

**Review draft.** An alternative to adaptive integration in the [returned report](https://github.com/jawest/langlands-atg/blob/512ae81acd1301f73d9f80580db7c1a2228fc030/research/reductive-reciprocity/WHITEHOUSE-TWO-TWO-REFEREE.md). Both weights reduce to averages over finite modules. The comparison still needs a sum over lattices. This also corrects the value of one negative control in that report, without changing its conclusion.

Fix an odd residue characteristic, residue size $q$, integers $O$ in a local field $F$, and a lattice representative $T=\left(\begin{smallmatrix}a&b\\c&d\end{smallmatrix}\right)\in\mathrm{GL}_2(O)$. Put $D=\det T$, $m=v(D-1)$ and $r=v(D-\mathrm{tr}(T)+1)$, both finite. Write $R_q(k)=k-\sum_{i=1}^k q^{-i}$. Use the [normalization of pp. 331–333](https://numdam.org/item/AST_2005__302__291_0.pdf#page=42).

## Twisted side

Let $w$ reverse two coordinates. Form
$$
 H_T=\{X\bmod M_2(O):T wX^t w-X\in M_2(O)\}.
$$
The linear map has determinant of absolute value $q^{-m-r}$, by expanding the four entries. Thus $|H_T|=q^{m+r}$. With $\|X\|$ the maximum entry norm,
$$
 \sigma_P(T)=\frac{1}{|H_T|}\sum_{H_T}\log_q\max(1,\|X\|,|\det X|).
$$
Indeed translation by an integral matrix changes the determinant by at most $\max(1,\|X\|)$ and the reverse translation gives equality of the maxima. The displayed weight is also the length of $(O^2+XO^2)/O^2$, by elementary divisors. The Jacobian gives exactly the reciprocal cardinality.

## Klingen side

For a row $u=(x,y)$ write $Q(u)=\det\binom{u}{uT}=bx^2+(d-a)xy-cy^2$. Set
$$
 B_T=\{u\bmod O^2:u(DI-T)\in O^2\},\qquad
 t=\log_q\max(1,|x|,|y|).
$$
Then $|B_T|=q^r$ since $\det(DI-T)=D(D-\mathrm{tr}(T)+1)$. The Klingen integral is the average over $B_T$ of
$$
 K(u)=
 \begin{cases}
 t+R_q(\max(0,m-t)) & Q(u)\in O,\\
 \max(t,m-v(Q(u))) & Q(u)\notin O .
 \end{cases}
$$

In fact the last coordinate $z$ satisfies $(D-1)z+Q(u)\in O$. Its solution set is a coset of $(D-1)^{-1}O$. If $Q(u)$ is integral, average the excess above $t$ on this ball using its valuation tails. Otherwise the entire coset has depth $m-v(Q(u))$. The Jacobian cancels the ball volume and leaves $q^{-r}$ per row class.

**Why the answer does not depend on the lift of the row.** For $h\in O^2$, $uT\equiv Du\bmod O^2$ gives
$$
 Q(u+h)-Q(u)\equiv(1-D)\det\binom{u}{h}\pmod O .
$$
Indeed $\det\binom{uT}{hT}=D\det\binom{u}{h}$. The central coset therefore changes by a translation of depth at most $t$, modulo its defining ball. The averaged maximum is unchanged, even when the two lifts use different cases of the formula.

## Off the topologically unipotent locus: count the new lattices

At $q=3$ take $A=\mathrm{diag}(4,2)$. There is one split lattice and the normalized twisted orbital integral is $2/3$. For $A^2=\mathrm{diag}(16,4)$ the difference of eigenvalues now has valuation one. The [earlier script](https://github.com/jawest/langlands-atg/blob/512ae81acd1301f73d9f80580db7c1a2228fc030/research/reductive-reciprocity/checks/check_whitehouse_two_two.py) powers the old representative on the **old** lattice list. Its $260/81$ is the correct value of one summand, not the squared integral. The three lattice parameters are $0,1/3,2/3$ and the new square-root discriminant is $1/3$. Thus
$$
 r(\delta_{A^2})=\tfrac13(260/81+410/81+410/81)=40/9\ne2/3 .
$$
This is a genuine negative control for dropping topological unipotence; it does not affect [the unit-power argument](WHITEHOUSE-POWER-INVARIANCE.md).

## Checks

Using the earlier script’s lattice lists but **neither** of its integral evaluators, the two finite averages reproduce the respective totals on all 14 test classes (12 nonzero and two zero). The equality tested after removing the common square-root discriminant is $\sum_L\sigma_P(T_L)=\sum_L\sigma_{P_1}(T_L)+\#L\,R_q(m)$. This is not asserted term by term. The following standalone prime-field code reproduces the split tests and the corrected control. At precision $h$ store numerators of representatives with denominator $p^h$; stop as soon as the proven total cardinality is reached.

```python
from fractions import Fraction as F
from itertools import product
from collections import Counter

def valuation(x,p):
    assert x
    h=0
    while x%p==0:
        x//=p
        h+=1
    return h

def sigma(T,p):
    a,b,c,d=T
    det=a*d-b*c
    assert det%p
    h=valuation((det-1)*(det-a-d+1),p)
    reps=[(0,0,0,0)]
    for level in range(h):
        step=p**level
        nxt=[]
        for B in reps:
            for C in product(range(p),repeat=4):
                x,y,z,t=U=tuple(i+step*j for i,j in zip(B,C))
                vals=(a*t+b*z-x, a*y+b*x-y, c*t+d*z-z, c*y+d*x-t)
                if all(s%(step*p)==0 for s in vals):
                    nxt.append(U)
        reps=nxt
        if len(reps)==p**h:
            h0=level+1
            break
    else:
        h0=h
    assert len(reps)==p**h
    weights=Counter()
    for x,y,z,t in reps:
        w=max([0]+[h0-valuation(v,p) for v in (x,y,z,t) if v])
        if x*t!=y*z:
            w=max(w,2*h0-valuation(x*t-y*z,p))
        weights[w]+=1
    return F(sum(k*v for k,v in weights.items()),len(reps)), dict(sorted(weights.items()))

def klingen(T,p):
    a,b,c,d=T
    D=a*d-b*c
    r=valuation(D-a-d+1,p)
    m=valuation(D-1,p)
    reps=[(0,0)]
    h=0
    while len(reps)<p**r:
        assert h<r
        nxt=[]
        for x,y in reps:
            for i,j in product(range(p),repeat=2):
                u,v=x+i*p**h,y+j*p**h
                if ((D-a)*u-c*v)%(p**(h+1))==0 and ((D-d)*v-b*u)%(p**(h+1))==0:
                    nxt.append((u,v))
        reps=nxt
        h+=1
    assert len(reps)==p**r
    total=F(0)
    for x,y in reps:
        t=max([0]+[h-valuation(e,p) for e in (x,y) if e])
        Q=b*x*x+(d-a)*x*y-c*y*y
        if Q%(p**(2*h)):
            total+=max(t,m+2*h-valuation(Q,p))
        else:
            k=max(0,m-t)
            total+=t+k-sum(F(1,p**j) for j in range(1,k+1))
    return total/len(reps)

def test(a,d,p):
    m=p**valuation(a-d,p)
    L=[(a,(a-d)*k//m,0,d) for k in range(m)]
    S=[sigma(T,p)[0] for T in L]
    K=[klingen(T,p) for T in L]
    h=valuation(a*d-1,p)
    R=h-sum(F(1,p**j) for j in range(1,h+1))
    assert sum(S)==sum(K)+m*R
    return sum(S)/m,S,K

assert test(4,2,3)[0]==F(2,3)
assert test(16,4,3)[0]==F(40,9)
for q,a,d in [(3,2,5),(5,2,13),(3,4,7),(5,6,31)]:
    print(q,a,d,test(a,d,q)[0])
```
