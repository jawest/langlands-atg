# Exact ternary Tate phases and a uniform ratio certificate

The appendix uses only Python 3.9+ with assertions enabled. The inputs from [the phase theorem](ternary-tate-oscillation.md) are recalled below. This sharpens the [simpler uniform certificate](ternary-tate-phase-gap.md). We work only with its algebraic additive-group Hilbert functions. The argument does not concern a new Weil comparison.

## Results

Write $p_i(x)=P_i(\log_3 x)$ so that $p_i(3x)=p_i(x)$ and $h_i(m)=m^2p_i(m)+o(m^2)$, with $i=1$ nonsplit and $i=3$ split. Then
$$
\begin{array}{c|cc}
x&p_1(x)&p_3(x)\\\hline
3&2717/13824&25/84\\
4&41669/221184&397/1344
\end{array}
$$
Both phases are rational at every positive rational $x$. In particular the proposed round ceiling $2/3$ for their ratio fails already at
$$
        \frac{p_1(28)}{p_3(28)}=\frac{2990533}{4470912}>\frac23.
$$
The following open intervals for the two extrema are computer-assisted enclosures of width $10^{-10}$.
$$
\begin{aligned}
 .5991842443 &< \min_{x>0} p_1(x)/p_3(x) < .5991842444,\\
 .6707396203 &< \max_{x>0} p_1(x)/p_3(x) < .6707396204 .
\end{aligned}
$$
These are also enclosures for the liminf and limsup, respectively, of $h_1(m)/h_3(m)$ by continuity, strict positivity of $p_3$, and the subsequences $\lfloor 3^j x\rfloor$. This makes no assertion of an exact optimizing phase or of these same bounds in every finite degree.

## 1. The common rectangle refinement

Use the continuous rectangle function $F$, its ternary triangular interpolants $F_k$, and the phase formulas
$$
 D(x)=\int_0^x F(z,z)\,dz,\qquad I(x)=\int_0^{x/3}F(x-3y,y)\,dy,\qquad
 p_3(x)=\frac{D(x)}{2x^2},\quad p_1(x)=\frac{3I(x)}{x^2}.
$$
Set $A=6I$. The desired ratio is $A/D$. Subscripts $k$ on $A,D,I$ mean replacement of $F$ by $F_k$. On $[0,3]^2$ the integer-grid interpolant $F_0$ is $\min(x,y)$, since the integer rectangle values through three are the smaller length and the diagonal is southwest-to-northeast. Consequently $A_0(x)=x^2/4$ and $D_0(x)=x^2/2$ for $1\le x\le3$.

The digit statistic of a cell $(a,b)$ is $\rho(0,0)=0$ and
$$
 \rho(3a+i,3b+j)=[i+j>0]+[i+j\ge2]\rho(a,b),\qquad 0\le i,j<3.
$$
Define $G$ on the unit square as the triangular interpolant on the thirds grid taking value one at its four interior vertices and zero on the boundary, and extend it by zero. The previous rectangle recurrence states that for $P=3^k$ the increment $F_{k+1}-F_k$ on the cell of lower corner $(a,b)/P$ is
$$
        \frac{\rho(a,b)}{3P}G(Px-a,Py-b).
$$
In particular $F-F_k$ is nonnegative and on $[0,3]^2$ is at most
$$
 E_k=\sum_{j\ge k}(j+1)3^{-j-1}=\frac{2k+3}{4\cdot3^k}. \tag{1}
$$
The digit bound used here counts at most $j+1$ digits in the indices of level-$j$ cells.

## 2. Integrating the refinement

Let $B(u)=\int_0^u G(t,t)\,dt$ for $0\le u\le1$ and $J(u)=\int_{\mathbb R} G(u-3t,t)\,dt$. Write $f(v)=(v_+)^2$ and $\Delta_b f(v)=f(v)-f(v-b)$. Then
$$
 6B(u)=\Delta_1\Delta_2 f(3u),\qquad
 72J(u)=\Delta_2\Delta_4\Delta_6 f(3u). \tag{2}
$$
The first follows from the diagonal trapezoid of height one, giving $B(1)=2/3$. For the second, in coordinates scaled by three the elementary triangular hat at the origin is
$$
 \max(0,1-\max(|s|,|t|,|s-t|)).
$$
Indeed it is the common overlap length of three unit intervals centered at $0,s,t$, or the density of $(X+Z,Y+Z)$ for three independent uniforms on $[-1/2,1/2]$. Its projection under $s+3t$ is the density of $X+3Y+4Z$, namely $\Delta_1\Delta_3\Delta_4 f(v+4)/24$ by convolution of intervals. The four hats have projected centers $4,5,7,8$. Summing the four translates replaces the differences of steps one and three by differences of steps two and six. The line measure in $J$ introduces a further factor $1/3$. In particular $J(1)=J(3)=1/9$, $J(2)=2/9$, and $J$ vanishes outside $(0,4)$.

Use the sums
$$
 L(h)=\sum_{a+3b=h,\ a,b\ge0}\rho(a,b),\quad
 r(n)=\rho(n,n),\quad R(n)=\sum_{j<n}r(j)
$$
with $L(h)=0$ for $h\le0$. For $n=\lfloor Px\rfloor$ and $z=Px-n$, integrating cellwise gives
$$
\begin{aligned}
 A_{k+1}-A_k&=\frac{2}{P^2}\sum_{j=0}^3 L(n-j)J(j+z),\\
 D_{k+1}-D_k&=\frac{1}{3P^2}\left(\frac23 R(n)+r(n)B(z)\right).
\end{aligned} \tag{3}
$$
Both formulas extend to a closed cell by continuity. The second uses $r(3n)=0$, $r(3n+1)=r(3n+2)=1+r(n)$ and $R(3n+t)=2n+2R(n)+[t=2](1+r(n))$.

For $t=0,1,2$ the oblique sums have the small recurrence
$$
 L(3n+t)=n+1-[t=0](1+\lfloor n/3\rfloor)+\sum_{j=2-t}^2 L(n-j). \tag{4}
$$
Indeed $a=3a'+t$, $b=3b'+j$ give $a'+3b'=n-j$. Among $n+1$ original solutions the omitted constant contributions have $t=j=0$, and the propagated digit contributions require $j\ge2-t$.

## 3. Exact rational tails

For $h\ge1$ write $(u,v,w)=(L(h-1),L(h-2),L(h-3))$. Passing from $h$ to $3h$ gives the state
$$
 (H,U,V,W)=(3h,h+u+v+w,h+v+w,h-\lceil h/3\rceil+w).
$$
Let $Z(h)=u+2v+w$ and $S(h)=\sum_{j\ge0}9^{-j}Z(3^j h)$. For $3\mid h$,
$$
 S(h)=d h+\alpha u+\beta v+\gamma w,\quad
 \alpha=\tfrac98,\quad\beta=\tfrac{18+\alpha}8,\quad
 \gamma=\tfrac{9+\alpha+\beta}8,\quad
 d=\tfrac{\alpha+\beta+2\gamma/3}6.
$$
Substitute into $S(h)=Z(h)+S(3h)/9$ and use $\lceil h/3\rceil=h/3$. The residual after iteration tends to zero since $L(h)=O(h\log(2h))$ by its defining sum. For arbitrary $h$ apply the displayed state update once and use the divisible formula on $H$.

At $x=n/P$ all future phases have zero fractional part, so
$$
 A(x)=A_k(x)+\frac{2S(n)}{9P^2},\qquad
 D(x)=D_k(x)+\frac{2n+6R(n)}{21P^2}. \tag{5}
$$
For the second identity sum $R(3n)=2n+2R(n)$ in (3). For $x=3$ one has $S(3)=2967/512$ and $R(3)=2$. For $x=4$ use the equivalent phase $4/3$ at level one, where $S(4)=12293/1536$, $R(4)=2$, $I_1(4/3)=17/216$ and $D_1(4/3)=17/18$. Substitution yields the table. The witness at $28/27$ is checked by the same three-step calculation in the replay.

More generally, for rational $x$ the fractional parts of $3^k x$ and the residues of $n=\lfloor 3^k x\rfloor$ modulo three are eventually periodic. The vector
$$
 (1,n,\lfloor n/3\rfloor,L(n),L(n-1),L(n-2),L(n-3),r(n),R(n))
$$
updates linearly under $n\mapsto3n+t$ with matrices determined by $t$ and $n\bmod 3$. For $L(3n+t-j)$ with $0\le j\le3$ use (4) at $n$ or $n-1$ and $\lfloor(n-1)/3\rfloor=\lfloor n/3\rfloor-[3\mid n]$. Restrict to $x\in[1,3]$ by scaling. All updates and the linear readings in (3) are therefore eventually periodic with rational coefficients after factoring out $9^{-k}$. Grouping by a period gives rational generating functions for the unscaled readings, by taking powers of one rational matrix. Their coefficients grow at most as $O((k+1)3^k)$, so after cancellation evaluation at $1/9$ is regular and rational. This proves rationality without assuming that the extrema occur at rational phases.

## 4. Global enclosure by quadratic inequalities

Use $x=(n+z)/P$ with $0\le z\le1$ and the two integer quadratics $a(z)=36P^2 A_k(x)$, $d(z)=36P^2 D_k(x)$. At level zero take $n=1,2$ and $a=9(n+z)^2$, $d=18(n+z)^2$. For a child $t=0,1,2$ substitute $(t+z)/3$ in the old quadratics and multiply by nine. The terms to add from (2) and (3) are respectively
$$
 9\sum_{j=0}^3 L(n-j)\,\Delta_2\Delta_4\Delta_6 f(3j+t+z),
 \quad 72R(n)+18r(n)\,\Delta_1\Delta_2 f(t+z).
$$
Every truncated square here is a single quadratic or zero throughout a child. The new index is $3n+t$.

From (1), the true scaled $D$ is between $d$ and $d+e$, and the true scaled $A$ is between $a$ and $a+2e$, with $e=9(2k+3)(n+1)$. For $q=q_0+q_1 z+q_2 z^2$ use twice its Bernstein coefficients
$$
          (2q_0,\,2q_0+q_1,\,2(q_0+q_1+q_2)).
$$
Their strict positivity implies positivity on the entire closed interval by the nonnegative Bernstein basis. Test the two polynomials
$$
    10^{10}a-5991842443(d+e),\qquad
    6707396204d-10^{10}(a+2e).
$$
If either certificate fails, subdivide into all three children. The replay visits 16,754 cells, with maximum depth 25 and no unresolved cell. This proves the outer inequalities on a full period.

For the other inequalities evaluate (5) at the two rational phases $n/3^{24}$ with $n=458949192584$ and $n=294197832417$ respectively. Their exact ratios are
$$
 \frac{1904183081618489756294286083}{3177959199861099563970739200},
 \qquad \frac{91866786462493973680377943}{136963411257635428538639808}.
$$
These put each extremum inside the indicated interval. The points are witnesses, with no optimality assertion.

The replay additionally integrates the elementary two-dimensional hats independently at rational knots and intermediate points, checks (4) against direct digit sums, verifies the scalar tail identity, and compares the first four refinements with direct summation of (3). The infinite tail and cell coverage use inequalities rather than sampled values.

## Appendix: executable certificate

```python
"""Ternary Tate phase certificate. Run python3 (3.9+) with assertions enabled."""
from fractions import Fraction as F
from functools import cache

@cache
def L(h):
    if h<=0: return 0
    n,r=divmod(h,3)
    return n+1-(1+n//3 if not r else 0)+sum(L(n-j) for j in range(2-r,3))

def state(h):
    return h,L(h-1),L(h-2),L(h-3)

def advance(h,a,b,c):
    return 3*h,h+a+b+c,h+b+c,h-(h+2)//3+c

def tail(h):
    _,u,v,w=state(h)
    H,U,V,W=advance(h,u,v,w)
    a=F(9,8)
    b=(18+a)/8
    c=(9+a+b)/8
    d=(a+b+2*c/3)/6
    return u+2*v+w+(d*H+a*U+b*V+c*W)/9

@cache
def r(n):
    return 0 if n%3==0 else 1+r(n//3)
@cache
def R(n):
    if n==0:return 0
    a,b=divmod(n,3)
    return 2*a+2*R(a)+(1+r(a) if b==2 else 0)

def square(v):
    return v*v if v>0 else F(0)

def J72(t):
    return sum(s*square(t-i) for i,s in ((0,1),(2,-1),(4,-1),(8,1),(10,1),(12,-1)))

def B6(t):
    return square(t)-square(t-1)-square(t-2)+square(t-3)
# Integer quadratics on z in [0,1], in ascending power order.
def sq(i):
    return (i*i,2*i,1) if i>=0 else (0,0,0)

def add(terms):
    A=B=C=0
    for s,(a,b,c) in terms:
        A+=s*a
        B+=s*b
        C+=s*c
    return A,B,C

def pull(t,p):
    a,b,c=p
    return 9*a+3*t*b+t*t*c,3*b+2*t*c,c

J=[add((s,sq(t-i)) for i,s in ((0,1),(2,-1),(4,-1),(8,1),(10,1),(12,-1))) for t in range(12)]
B=[add((s,sq(t-i)) for i,s in ((0,1),(1,-1),(2,-1),(3,1))) for t in range(3)]

def root(n):
    return 0,n,(9*n*n,18*n,9),(18*n*n,36*n,18)

def child(k,n,a,d,t):
    return (k+1,3*n+t,
      add([(1,pull(t,a))]+[(9*L(n-j),J[3*j+t]) for j in range(4)]),
      add([(1,pull(t,d)),(72*R(n),(1,0,0)),(18*r(n),B[t])]))

def bern(q):
    a,b,c=q
    return 2*a,2*a+b,2*(a+b+c)

def left(k,n,a,d):
    return (a[0]+8*tail(n))/(d[0]+F(36*(2*n+6*R(n)),21))

def cert(lo,hi,den,maxdepth=36):
    stack=[root(1),root(2)]
    count=depth=0
    low=(F(1),0,0)
    high=(F(0),0,0)
    while stack:
        cell=stack.pop()
        k,n,a,d=cell
        count+=1
        depth=max(k,depth)
        error=18*(2*k+3)*(n+1)
        if all(den*A>lo*(D+error) and den*(A+2*error)<hi*D
              for A,D in zip(bern(a),bern(d))):
            continue
        if k>=maxdepth:raise ArithmeticError((k,n,left(*cell)))
        v=left(*cell)
        low=min(low,(v,k,n))
        high=max(high,(v,k,n))
        stack.extend(child(*cell,t) for t in range(3))
    return count,depth,low,high

def at(k,n): # left endpoint n/3^k
    cell=root(n//3**k)
    for i in reversed(range(k)):
        cell=child(*cell,(n//3**i)%3)
    return cell

def pair(k,n):
    _,_,a,d=at(k,n)
    return ((a[0]+8*tail(n))/(72*n*n),
            (d[0]+F(36*(2*n+6*R(n)),21))/(72*n*n))

# Independent unit-cell quadrature for J. Work in coordinates scaled by 3.
def hat(x,y):
    if not (0<=x<=3 and 0<=y<=3):
        return 0
    a,b=int(x),int(y)
    r,s=x-a,y-b
    def vert(i,j):
        return int(i in (1,2) and j in (1,2))
    return ((1-max(r,s))*vert(a,b)+min(r,s)*vert(a+1,b+1)
           +max(0,r-s)*vert(a+1,b)+max(0,s-r)*vert(a,b+1))

def quadrature(t):
    # x+3y=t, y scaled by 3 compared to the original unit square
    nodes={F(n) for n in range(4)}
    for i in range(-3,4):
        for j in [3,4]:
            y=(t-i)/j
            if 0<y<3:nodes.add(y)
    seq=sorted(nodes)
    def g(y): return hat(t-3*y,y)
    return sum((b-a)*(g(a)+g(b)) for a,b in zip(seq,seq[1:]))/6

def rho(a,b):
    count=0
    while a or b:
        d=a%3+b%3
        if d:count+=1
        if d<2:break
        a,b=a//3,b//3
    return count

def check_polynomials():
    for i in range(49):
        t=F(i,4)
        assert 72*quadrature(t)==J72(t)
    for n in range(1,250):
        assert L(n)==sum(rho(n-3*b,b) for b in range(n//3+1))
        assert R(n)==sum(rho(a,a) for a in range(n))
        assert advance(*state(n))==state(3*n)
        _,a,b,c=state(n)
        assert tail(n)==a+2*b+c+tail(3*n)/9
    for level in range(5):
        P=3**level
        for m in range(P,3*P):
            _,_,ap,dp=at(level,m)
            for z in [F(0),F(1,2),F(1)]:
                x=(m+z)/P
                aa=x*x/4
                dd=x*x/2
                for k in range(level):
                    n=int(x*3**k)
                    f=x*3**k-n
                    aa+=sum(L(n-j)*J72(3*(j+f)) for j in range(4))/(36*9**k)
                    dd+=(4*R(n)+r(n)*B6(3*f))/(18*9**k)
                assert 36*P**2*aa==sum(w*z**i for i,w in enumerate(ap))
                assert 36*P**2*dd==sum(w*z**i for i,w in enumerate(dp))

def main():
    if not __debug__:raise RuntimeError("Enable assertions")
    check_polynomials()
    assert pair(0,1)==(F(2717,13824),F(25,84))
    assert pair(1,4)==(F(41669,221184),F(397,1344))
    print("phases at 3 and 4:",pair(0,1),pair(1,4))
    assert left(*at(3,28))==F(2990533,4470912)>F(2,3)
    assert at(1,4)[2][0]==153 and at(1,4)[3][0]==306
    for k in range(1,6):
        vals=[(left(*at(k,n)),n) for n in range(3**k,3**(k+1))]
        if max(vals)[0]>F(2,3):
            print("explicit value above 2/3:",max(vals),"mesh denominator",3**k)
            break
    lo,hi,den=5991842443,6707396204,10**10
    result=cert(lo,hi,den)
    steps,depth,low,high=result
    assert steps==16754 and depth==25
    assert low[1:]==(24,458949192584) and high[1:]==(24,294197832417)
    assert F(lo,den)<low[0]<F(lo+1,den)
    assert F(hi-1,den)<high[0]<F(hi,den)
    print("cells, maximum depth, low and high witnesses (value,k,n):",result)
    print("all checks passed")

if __name__=="__main__":
    main()
```
