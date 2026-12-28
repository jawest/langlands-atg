# Ternary oscillation for both Tate Hilbert functions

This refines the [uniform quadratic separation](odd-tate-hilbert.md). Run the appendix with Python 3.9+ and assertions enabled. All arithmetic in the certificate is integral or rational.

## Result and conventions

Let $U=\mathbb G_a$ in characteristic three and $E_a=k[z]_{<a}$ with translation, including $E_0=0$. Use the pair from [Tate divided square, §1](https://github.com/jawest/langlands-atg/blob/main/paper/tate-divided-square-probe.md). As $U$-modules, $W_3^*=k\oplus E_3$ and $W_1^*=E_4$. The actual sampled line $L_*=\operatorname{im}(T-1)^2$ is trivial. Write
$$
 h_i(m)=\dim\operatorname{Hom}_U(L_*^{\otimes m},\Gamma^m W_i)
       =\dim(\operatorname{Sym}^m W_i^*)_U .
$$
Here $\Gamma^m$ denotes symmetric tensors and coinvariants mean the quotient by the **linear span** of the images of all positive translation coefficients. Nothing in this proof replaces them by an ideal or by tests at finitely many group elements.

There are continuous nonconstant one-periodic functions $P_3,P_1$ with
$$
 h_3(m)=m^2 P_3(\log_3 m)+O(m),\qquad
 h_1(m)=m^2 P_1(\log_3 m)+O(m\log(2m)).
$$
The split calculation gives an exact all-degree recurrence. In particular
$$
 \lim_{j\to\infty}\frac{h_3(3^j)}{3^{2j}}=\frac{25}{84},\qquad
 \lim_{j\to\infty}\frac{h_3(2\cdot3^j)}{(2\cdot3^j)^2}=\frac{13}{42}.
$$
The nonsplit calculation uses the same recurrence on rectangles and a comparison through the square of the derivative. Its two certified phase intervals are disjoint (§6). No assertion about an additional Weil action is needed.

## 1. The two-block recurrence

Set $C(a,b)=\dim(E_a\otimes E_b)_U$, $c(a)=C(a,a)$, and $s(a)=\dim(\Gamma^2 E_a)_U$. Interpret $c(a)$ as an ordinary integer dimension and $2s(a)-c(a)$ as the integer difference of flip multiplicities.

For nonnegative $A,B$ with ternary digits $A_i,B_i$ from the low end, put
$$
 \rho(A,B)=\#\{i:A_i+B_i>0,\quad A_j+B_j\ge2\text{ for every }j<i\}.
$$
Equivalently the digit sum at zero contributes one if positive and permits recursion to the next digit only if at least two. Thus $r(A)=\rho(A,A)$ is the length of the initial run of nonzero digits from the low end.

For $0\le u,v<3$,
$$
 \boxed{C(3A+u,3B+v)=
 \sum_{j=1}^3 C(A+[u\ge j],B+[v\ge j])+[uv>0]\rho(A,B).} \tag{1}
$$
Start with zeros on the axes and $C(1,1)=1$. In particular
$$
 c(3A+u)=(3-u)c(A)+u c(A+1)+[u>0]r(A).
$$
For the symmetric summand, start with $s(0)=0,s(1)=1$ and use
$$
\begin{aligned}
 s(3A)&=c(A)+s(A),\\
 s(3A+1)&=c(A)+s(A+1)+r(A),\\
 s(3A+2)&=s(A)+c(A+1).
\end{aligned} \tag{2}
$$

### Proof of the graph rules

Move one translation to the other side. Multiplying $R(t)\otimes R(t)-1$ on the right by $1\otimes R(-t)$ preserves the sum of coefficient images, since the multiplier and its inverse are polynomial. Change the second variable's sign. This balances the coefficient operators on the two factors. It suffices to balance $D_i=[t^{3^i}]R(t)$, since Lucas gives $[t^j]R(t)=\prod_i D_i^{j_i}/j_i!$ and product differences telescope.

In the basis $z^x/\prod_i x_i!$, $D_i$ lowers digit $i$ by one or gives zero. Thus for each source $(x,y)$ join the two possible lowerings in the rectangle $0\le x<a,0\le y<b$, using a single zero vertex for impossible lowerings. Surviving components give a basis. The original flip in the square acts by $(x,y)\mapsto(-1)^{x+y}(y,x)$ in this graph because the sign change affected just one variable. Signs are constant along a component before interchange. All these rules also hold in a rectangle with its top corner removed, a translation-stable subspace.

### The deleted corner

In $[0,A]\times[0,B]$, deleting $(A,B)$ changes the dimension from $C(A+1,B+1)$ to
$$
 C(A+1,B+1)-1+\rho(A,B). \tag{3}
$$
Indeed the corner is isolated as a target, so removing it costs one. The only discarded relations come from lowering this source at a digit $i$ with $A_i+B_i>0$. Distinct $i$ have distinct digit-sum vectors of targets, hence can be counted separately.

Fix one such digit and put $P=3^i$, $L=A\bmod P$, $J=B\bmod P$. All digits higher than $i$ in a target of this digit-sum vector are forced to equal their respective maxima by descending induction. At $i$ either the first or the second digit is down by exactly one. There are no other alternatives. A relation moving between these sides, or pinning one of them to zero by lowering at $i$, would need a source with both digits at maximum there and with lower suffixes summing numerically to $L+J$. The suffixes are then at most $L,J$ individually, forcing the deleted corner. A higher lowering is impossible by the same maximality argument.

On the first-lowered side the first suffix ranges freely through $[0,P-1]$ and the second through $[0,J]$. Lower-digit balancing is exactly the tensor product over
$$
 \mathcal D=k[D_0,\ldots,D_{i-1}]/(D_0^3,\ldots,D_{i-1}^3)
$$
of the regular module and $E_{J+1}$. Indeed the all-two low vector freely generates the first module. In that tensor the discarded relation's first endpoint, with suffixes $(L,J)$, becomes $\prod_{j<i}D_j^{2-A_j}$ applied to the vector of index $J$. It survives exactly when $A_j+B_j\ge2$ for all $j<i$. This computation respects the digit sums, so other suffix sums cannot add relations. The second-lowered side has the identical criterion by interchange. If both sides exist they are disconnected after deletion. Consequently precisely the digits counted by $\rho$ restore one dimension each, proving (3).

In the square the removed corner was flip-positive. Each restored relation is a difference between swapped vertices of total index $2A-3^i$, which is **odd**. The signed flip therefore fixes that difference. The symmetric dimension after deletion is $s(A+1)-1+r(A)$. Using an unsigned interchange at this step would change the answer.

### Reassembling by the low digit

At fixed higher indices the two lowest-digit strings have lengths $R,S$ equal to three except on the partial boundaries of lengths $u,v$. After balancing $D_0$, each low sum $k$ gives a single survivor precisely in
$$
       \max(R,S)-1\ \le k\le R+S-2 .
$$
This follows by sliding along the low antidiagonal. Below the lower bound an endpoint is pinned to zero. Higher lowerings preserve $k$ and induce the usual graph wherever both cells survive, with zero for any vanishing endpoint. A killed low cell cannot introduce new relations, since the higher operators commute with $D_0$.

For $k=2,3,4$ write $j=k-1$. The higher rectangle has lengths $A+[u\ge j], B+[v\ge j]$ with only the partial-partial corner possibly missing. If $uv>0$, precisely one such corner is missing, at $k=2$ for $(u,v)=(1,1),(1,2),(2,1)$ and $k=3$ for $(2,2)$. There is then exactly one isolated partial-partial survivor with $k<2$. This cancels the $-1$ in (3) and gives (1). For $uv=0$ there is neither correction.

On each square layer the flip is the higher signed flip multiplied by $(-1)^k$. For $u=0$ the three layers have signs $+,-,+$. For $u=1$ the isolated cell is positive and the deleted corner occurs in a positive layer. For $u=2$ the isolated cell is negative and the deletion lies in a negative layer, leaving the higher antisymmetric dimension unchanged there. This gives (2).

## 2. Exact split answer and two phase values

For $j\ge0$, identify $\operatorname{Sym}^j E_3$ with $\Gamma^2 E_{j+1}$ by sending the three letters $1,z,z^2$ to $1,(z_1+z_2)/2,z_1z_2$ in homogeneous degree $j$. The substitution commutes with translation. Independence follows from the elementary symmetric functions and the dimensions agree. The flip splits since two is a unit. The split trivial letter therefore gives
$$
                 h_3(m)=\sum_{a=0}^{m+1}s(a). \tag{4}
$$
This use of the quadratic substitution does not require an analogous degree-three Hermite interchange in characteristic three.

Put $D(L)=\sum_{a<L}c(a)$, $R(L)=\sum_{a<L}r(a)$, $\tau(a)=2s(a)-c(a)$ and $T(L)=\sum_{a<L}\tau(a)$. Direct summation gives
$$
\begin{aligned}
 D(3L)&=9D(L)+3c(L)+2R(L),& R(3L)&=2L+2R(L),\\
 T(3L)&=3T(L)+\tau(L),& c(3L)&=3c(L).
\end{aligned}
$$
Indeed $\tau(3A),\tau(3A+1),\tau(3A+2)$ are $\tau(A),\tau(A+1)+r(A),\tau(A)-r(A)$. Thus $\tau(L)=O(\log^2(2+L))$ by iteration. Adding at most two terminal terms to the recurrence for $T$ shows $T(L)=O(L)$, since $\sum_{j\ge1}j^2/3^j$ converges. Also $R(L)=O(L)$ by its recurrence and $r(L)=O(\log(2+L))$.

The corrected sum
$$
 \mathcal D(L)=D(L)+\frac{c(L)}2+\frac{2L+6R(L)}{21}
$$
satisfies $\mathcal D(3L)=9\mathcal D(L)$. With the linear growth of $c$ proved in §3, (4) gives the exact limit at every integer phase $d\ge1$,
$$
 \lim_{j\to\infty}\frac{h_3(d\,3^j)}{(d\,3^j)^2}=\frac{\mathcal D(d)}{2d^2}.
$$
At $d=1,2$ this gives $25/84$ and $13/42$. The distinction already follows without a numerical calculation.

## 3. The continuous two-block function

Interpolate $C$ on the nonnegative quadrant at mesh $3^{-k}$, assigning the value $3^{-k}C(a,b)$ at $(a,b)/3^k$ and using triangles separated by each square's southwest-to-northeast diagonal. Call the resulting function $F_k$. The triangulations refine each other. The sum in (1) divided by three is exactly the old triangular interpolation at the new vertex. Thus each refinement adds $3^{-k-1}\rho(A,B)$ at the four interior vertices of a mesh square indexed by $(A,B)$ and zero on old edges.

On any compact square the new increment lies between zero and $O((k+1)3^{-k})$. The limit $F$ is continuous, satisfies $F(3x,3y)=3F(x,y)$, and agrees with $C$ at integer points. In particular $c(a)=O(a)$. For $x\in[1,3]$ the formula
$$
             P_3(\log_3 x)=\frac{1}{2x^2}\int_0^x F(z,z)\,dz \tag{5}
$$
agrees with the integer-phase limit above, by ordinary Riemann sums and scaling. More explicitly the integral at integer $L$ is $\mathcal D(L)$ by taking the limit of $9^{-j} D(3^jL)$. As $\mathcal D(m)-D(m)=O(m)$ and $T(m)=O(m)$, (4) proves the claimed uniform $O(m)$ remainder. Scaling identifies the endpoints of the period.

## 4. Why the rectangle calculation transfers to the nonsplit pair

Take $S=k[X,Y,Z,A]$ with all letters of degree one and action
$$
 X\mapsto X,\quad Y\mapsto Y+tX,\quad Z\mapsto Z+2tY+t^2X,\quad A\mapsto A+t^3X .
$$
Let $\partial=[t]R(t)=X\partial_Y+2Y\partial_Z$. Then $\partial^3=0$ and $\partial$ commutes with translations. Put
$$
 U_0=XZ-Y^2,\qquad H=Y^3,\qquad V=Z^3.
$$
The graded kernel $K=\ker\partial$ is
$$
 K=k[X,A,H,V,U_0]/(U_0^3-X^3V+H^2).
$$
Indeed the three powers $1,U_0,U_0^2$ are independent over the polynomial ring on $X,A,H,V$ already after reduction modulo $X$, where they have distinct $Y$-residues modulo three. More precisely reduction gives an injective map of the displayed presentation modulo $X$ into $S/(X)$, so the subring embeds and is $X$-saturated, by dividing any putative kernel relation by its common power of $X$. After inverting $X$, use $Y/X$ as a coordinate with derivative one and eliminate $Z$ via $U_0$. This proves equality after localization and hence before it.

On degree $m$ there is an equivariant comparison
$$
       S_m/\partial S_m \xrightarrow{\ \partial^2\ } K_m.
$$
The dimensions agree by rank-nullity. Its image is the degree-$m$ part of a graded ideal of $K$ because $\partial$ is a derivation and $K$ its kernel. This ideal contains $X,U_0,H$, as
$$
 \partial^2 Z=2X,\qquad \partial^2 Z^2=-2U_0,\qquad
 \partial^2(YZ^2)=2H .
$$
Hence both defect dimensions are at most $1+\lfloor m/3\rfloor$ by counting $A,V$ monomials. This ideal assertion concerns only the image of the square in the derivative kernel. The full coefficient span need not be an ideal.

Passing to coinvariants changes the two answers by at most $(1+\lfloor m/3\rfloor)(1+\#\{i:3^i\le3m\})$. Indeed the positive coefficient images are generated by the indicated prime-power operators by the additive law and Lucas. If an equivariant map of equal-dimensional spaces has kernel and cokernel of dimension $d$, passing to its image loses at most $d$ in the first space's relation rank. Enlarging its image in the target adds at most $d$ per operator to the relation rank. Quotienting first by $\partial S_m$ does not affect the final coinvariants.

Now replace $H,V$ by $H'=H-AX^2$, $V'=V-A^2X$. With $u=t^3$ the action on the four polynomial generators is
$$
        (X,A,H',V')\mapsto(X,A+uX,H',V'+2uH').
$$
In particular $U_0$ is fixed and the free basis $1,U_0,U_0^2$ over this changed polynomial ring still works. The two pairs have generator degrees one and three. Translation in $u$ gives the same coefficient test as in $t$ and the factor two is removed by scaling $V'$. We obtain
$$
 h_1(m)=\sum_{i=0}^2\sum_{\substack{j\ge0\\3j\le m-2i}}
 C(m-2i-3j+1,j+1)+O(m\log(2m)). \tag{6}
$$
The double sum computes the derivative-kernel model exactly. It does not give an exact identity for $h_1(m)$.

## 5. The nonsplit phase

Define
$$
 I(L)=\int_0^{L/3} F(L-3y,y)\,dy,\qquad
 B(L)=\sum_{0\le b\le L/3} C(L-3b,b)
$$
for nonnegative $L$ with $B$ used at integers. Equation (6) uses $B(m+4),B(m+2),B(m)$ because the additional axis terms are zero. We claim
$$
 B(L)=I(L)+O(L\log(2L)),\qquad
 I(m+d)=I(m)+O(m\log(2m))\quad(d=2,4). \tag{7}
$$

For the first estimate write $L=3^j x$, $1\le x<3$. Divide by $3^{2j}$ and take the trapezoidal rule of mesh $\delta=3^{-j}$ on the line $(x-3y,y)$, continuing the integrand by zero outside the quadrant. The endpoints on the axes give zero and hence this rule is exactly the normalized sum. The uniform tail $F-F_j$ costs $O((j+1)\delta)$ in the integral and the mesh sum. For the increment $F_{k+1}-F_k$ with $k<j$, slopes along the line are $O(k+1)$ by §3, and there are $O(3^k)$ linear pieces. Only intervals containing a breakpoint can incur error, at most $O((k+1)\delta^2)$ per interval. The sum over $k<j$ is $O((j+1)\delta)$. The coarse $F_0$ is handled the same way.

For the second estimate we show that each increment contributes a uniformly Lipschitz function to $I(x)$ on $1\le x\le7$. In a square of scale $3^{-k}$ indexed by $(A,B)$ the absolute horizontal slopes of the increment are bounded by a constant times $\rho(A,B)$. The line meets it over a $y$ interval of length at most $3^{-k}$. For each $B$, possible $A$ have the form $H-3B$ for one of a bounded number of integers $H$ within four of $3^k x$. For each such $H$,
$$
 \sum_{0\le B\le H/3}\rho(H-3B,B)=O(3^k).
$$
Indeed extend $B$ to a uniform full range of $k+3$ ternary digits and read $H-3B$ modulo $3^{k+3}$ for the enlarged set. On the original range the values are unchanged. To count at digit $i$ all lower digit sums must be at least two. Conditional on the already exposed digits below $j$, the two fresh digits $B_j,B_{j+1}$ give probability $1/9$ that both $(H-3B)_{j+1}=0$ and $B_{j+1}=0$, since the former digit is a fixed residue minus $B_j$. Each disjoint pair thus has conditional probability at most $8/9$ of passing the necessary test. The expected count is bounded by $\sum_{i\ge0}(8/9)^{\lfloor i/2\rfloor}$. This proves the sum bound. Integrating the piecewise horizontal slopes in $x$ now proves the uniform Lipschitz assertion, with zero extension at the axes. Summing through $j$ and bounding the remaining uniform tail by $O((j+1)3^{-j})$ gives the second estimate after scaling $m=3^j x$.

By (6) and (7) the nonsplit phase is
$$
            P_1(\log_3 x)=3I(x)/x^2. \tag{8}
$$
It is continuous and periodic by the scaling of $F$. The two formulas (5) and (8) are integrals of the same function, on the diagonal and on the line of slope $-1/3$ respectively.

## 6. Exact phase separation and replay

On $[0,4]^2$ the tail above $F_k$ lies in $[0,(2k+5)/(4\cdot3^k)]$ by summing $(j+2)3^{-j-1}$ for $j\ge k$. For $x=3,4$ use $F_6$ in (8) and add at most this tail divided by $x$. The resulting enclosures are
$$
\begin{array}{c|cc}
x&\text{lower}&\text{upper}\\ \hline
3&7512713/38263752&7587071/38263752\\
4&1422761/7558272&1433777/7558272 .
\end{array}
$$
The upper endpoint at four lies below the lower endpoint at three. Thus the sequences of degrees $3\cdot3^j$ and $4\cdot3^j$ really have distinct normalized limits. These enclosures use exact integration of the interpolant. In mesh units, on each unit interval of $y$ the vertical and diagonal grid crossings occur at thirds and quarters respectively. Trapezoids on the common subdivision integrate every linear piece exactly.

The replay checks (1), (3) and the signed square flip against 861 original rectangles up to length 41, with the unsimplified translation coefficients checked up to length twelve. It compares (4) and the defect bound for (6) to direct polynomial elimination through degree fourteen, verifies the two split phases, and recomputes the rational nonsplit enclosures. The recursions and tail estimates above provide the all-degree justification. The estimates leave the exact lower-order nonsplit contribution undetermined.


## Appendix: executable certificate

```python
"""Ternary Tate oscillation. Run with python3 (>=3.9), assertions enabled."""
from functools import cache

@cache
def rho(a,b):
    d=a%3+b%3
    return int(d>0)+(rho(a//3,b//3) if d>=2 else 0)
@cache
def C(a,b):
    if min(a,b)==0:return 0
    if a==b==1:return 1
    A,r=divmod(a,3); B,s=divmod(b,3)
    return sum(C(A+(r>=j),B+(s>=j)) for j in (1,2,3))+(rho(A,B) if r*s else 0)


@cache
def run(a):
    return 0 if a%3==0 else 1+run(a//3)
@cache
def c(a):
    if a<=1: return a
    n,r=divmod(a,3)
    if not r: return 3*c(n)
    return (3-r)*c(n)+r*c(n+1)+run(n)
@cache
def s(a):
    if a<=1: return a
    n,r=divmod(a,3)
    if not r:return c(n)+s(n)
    if r==1:return c(n)+s(n+1)+run(n)
    return s(n)+c(n+1)

from fractions import Fraction
def nonsplit_interval(x,k):
    assert x in (3,4) and k>=1
    P=3**k
    def val(t):  # 12 * interpolated C at (Px-3t/12,t/12)
        a,r=divmod(12*P*x-3*t,12); b,s=divmod(t,12)
        return ((12-max(r,s))*C(a,b)+min(r,s)*C(a+1,b+1)
                +max(r-s,0)*C(a+1,b)+max(s-r,0)*C(a,b+1))
    num=0
    for j in range(P*x//3):
        t=12*j
        for u in (3,4,6,8,9,12):
            w=12*j+u
            num+=(w-t)*(val(t)+val(w))
            t=w
    low=Fraction(3*num,288*P**2*x**2)
    return low,low+Fraction(2*k+5,4*P*x)

def split_limit(x):
    H=sum(c(i) for i in range(x))
    R=sum(run(i) for i in range(x))
    return (H+Fraction(c(x),2)+Fraction(2*x+6*R,21))/(2*x*x)

def kmodel(m):
    return sum(C(m-2*i-3*j+1,j+1) for i in range(3)
               for j in range((m-2*i)//3+1))

def digit_count(n):
    r=0
    while n:
        n//=3
        r+=1
    return r

def graph(a,b,missing=False):
    # The original balanced graph. Return dimensions before and after taking
    # signed flip invariants (second answer only when a=b).
    ids={(i,j):1+i*b+j for i in range(a) for j in range(b)
         if not (missing and i==a-1 and j==b-1)}
    roots=list(range(len(ids)+1))
    def find(i):
        while roots[i]!=i:
            roots[i]=roots[roots[i]]
            i=roots[i]
        return i
    d=1
    while d<max(a,b):
        for i,j in ids:
            u=ids[i-d,j] if (i//d)%3 else 0
            v=ids[i,j-d] if (j//d)%3 else 0
            roots[find(u)]=find(v)
        d*=3
    size=sum(find(i)==i for i in range(len(roots)))-1
    if a!=b:return size,None
    tr=0
    for (i,j),v in ids.items():
        if find(v)==v and find(0)!=v and find(ids[j,i])==v:
            tr+=(-1)**(i+j)
    assert (size+tr)%2==0
    return size,(size+tr)//2

# Independent direct coefficient elimination, monomials A^a Z^b Y^c X^(m-a-b-c).
from math import comb
from functools import lru_cache
@lru_cache(None)
def split(n):
    return [(i,n-i,comb(n,i)%3) for i in range(n+1) if comb(n,i)%3]

def rows(m,eta):
    # monomials indexed by a,b,c; remaining d exponent implicit
    for a in range(m+1):
        for b in range(m-a+1):
            for c in range(m-a-b+1):
                rr={}
                for A,i,f in (split(a) if eta else [(a,0,1)]):
                    for B,j,g in split(b):
                        for Y,k,h in split(j):
                            for C,l,v in split(c):
                                s=3*i+Y+2*k+l
                                if not s:continue
                                r=rr.setdefault(s,{})
                                key=(A,B,Y+C)
                                r[key]=(r.get(key,0)+(-1)**Y*f*g*h*v)%3
                for r in rr.values():
                    yield {k:v for k,v in r.items() if v}

def pivots(rowlist):
    piv={}
    for r in rowlist:
        while r:
            k=max(r)
            c=r[k]
            if k not in piv:
                piv[k]={i:v*c%3 for i,v in r.items()}
                break
            for i,v in piv[k].items():
                x=(r.get(i,0)-c*v)%3
                if x: r[i]=x
                else:r.pop(i,None)
    return set(piv)


def block_rows(a,b):
    # Direct action on z^i w^j. No digit reductions or balancing.
    for i in range(a):
        for j in range(b):
            rr={}
            for I,s,f in split(i):
                for J,t,g in split(j):
                    if s+t:
                        rr.setdefault(s+t,{})[I,J]=f*g%3
            yield from rr.values()


def main():
    if not __debug__:raise RuntimeError("Run without -O")
    for a in range(1,42):
        for b in range(1,a+1):
            full,flip=graph(a,b)
            cut,cutflip=graph(a,b,True)
            assert full==C(a,b)==C(b,a)
            assert cut==full-1+rho(a-1,b-1)
            if a==b:
                assert full==c(a) and flip==s(a)
                assert cutflip==flip-1+run(a-1)
            if a<=12:
                assert full==a*b-len(pivots(block_rows(a,b)))
    print("861 rectangles, corner deletions, signed square flips and direct small blocks OK")
    for m in range(15):
        sp,ns=(comb(m+3,3)-len(pivots(rows(m,e))) for e in (0,1))
        assert sp==sum(s(a) for a in range(m+2))
        assert abs(ns-kmodel(m))<=(1+digit_count(3*m))*(1+m//3)
        print("m, split, nonsplit, kernel model:",m,sp,ns,kmodel(m))
    for n in range(1,501):
        assert split_limit(n)==split_limit(3*n)
    assert split_limit(1)==Fraction(25,84)
    assert split_limit(2)==Fraction(13,42)
    print("split limits:",split_limit(1),split_limit(2))
    u,v=nonsplit_interval(3,6),nonsplit_interval(4,6)
    assert u==(Fraction(7512713,38263752),Fraction(7587071,38263752))
    assert v==(Fraction(1422761,7558272),Fraction(1433777,7558272))
    assert v[1]<u[0]
    print("nonsplit intervals:",u,v)
    print("all checks passed")

if __name__=="__main__":
    main()
```
