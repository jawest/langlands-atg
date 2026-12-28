# A uniform quadratic gap for the two ternary Tate lattices

This note concerns full algebraic additive-group invariants in the original rank-$p+1$ modules, rather than their [rank-three quotients](tate-rank-three-all-depths.md). The integer certificate is in the appendix.

## Results

Use the reduced pair from [Tate divided square, §1, equation (1)](https://github.com/jawest/langlands-atg/blob/main/paper/tate-divided-square-probe.md) over an algebraically closed field of characteristic $p$. Put $U=\mathbb G_a$, write $V_j=k[z]_{\le j}$ with translation, and write $\Gamma^m W=(W^{\otimes m})^{\mathfrak S_m}$. The nonsplit $W_1$ is $\Gamma^p V_1$ as a $U$-module, while $W_p$ is the split $k\oplus V_{p-1}$. Let
$$
 h_c(m)=\dim\operatorname{Hom}_U(L_*^{\otimes m},\Gamma^m W_c).
$$
The actual sampled line $L_*=\operatorname{im}(T-1)^{p-1}$ is $U$-trivial. Thus $h_c$ counts algebraic invariants. For either input the dimensions in degrees zero and one are $1,2$.

* For every odd prime, $h_1(m)\le h_p(m)$ for every $m$, strictly for $m\ge2$ with $m\not\equiv 1\bmod p$. Both functions have order $\Theta_p(m^{p-1})$.
* In characteristic three, for **every** $m\ge2$,
  \[
       \boxed{h_3(m)-h_1(m)\ \ge\ (m+2)^2/100.}
  \]
  Moreover $\liminf (h_3-h_1)/m^2\ge 1/50$ and $\limsup h_1/h_3\le 23/25$. These are certified bounds, with no assertion of a limiting leading coefficient.

The second result uses a finite inequality certificate covering all scales. In particular the separation is of the same order as the Hilbert functions themselves. It does not follow from extrapolating observed Hilbert values. The common reduced generator gives identical sampled tests in all degrees. No new geometric descent or Weil action is asserted.

## 1. Dual coordinates and the all-prime comparison

Use the dual coordinates $A=x_0^*$ and $X_i=i! w_{p-1-i}^*$ in the adapted basis of the linked note, reversing the sign of the parameter to remove inversion in dualizing. The dual actions are
$$
 X_i\longmapsto\sum_{j=0}^i\binom ij t^{i-j}X_j,\qquad
 A\longmapsto A+\eta t^p X_0
$$
for $0\le i<p$, with $\eta=1$ for $W_1$ and $\eta=0$ for $W_p$. This identifies $W_1^*$ with $V_p$, since $(z+t)^p=z^p+t^p$. The standard translation block is self-dual via its alternating form.

Duality identifies $h_c(m)$ with the dimension of the degree-$m$ polynomial space on these letters modulo the **linear span** of all $[t^j]R(t)f$ for $j>0$ and homogeneous $f$ of degree $m$. Write $E_U$ for this coinvariant operation on a module $E$. No ideal closure is taken. It is right exact, so a filtration gives an upper bound by the sum of the coinvariant dimensions of its pieces.

Filtering by $A$-degree gives the split action on the associated graded, proving the inequality. More precisely the graded difference space contains the split difference space. When $p\nmid(m-1)$ and $m\ge2$ it also contains the class coming from
$$
 [t^p]R_1(t)(A^{m-1} X_{p-1})=(m-1)A^{m-2}X_0X_{p-1}.
$$
This is nonzero in split coinvariants. In the split $A^{m-2}$ piece the invariant tensor $\sum_{i=0}^{p-1}(-1)^i w_i\otimes w_{p-1-i}$ pairs nontrivially with $X_0X_{p-1}$. It is symmetric for odd $p$, and translation fixes it by adjacent cancellation in the first derivative and total translation degree at most $p-1$. This proves strictness in the stated classes.

For a lower bound on $h_1$, reduce the integral translation formulas for $\operatorname{Sym}^m V_p$ from characteristic zero. The rank of the combined positive coefficient maps cannot increase. In characteristic zero their image sum is the image of the derivative, which lowers total $z$-degree by one. The cokernel has dimension at least the size of any one weight space, by telescoping the successive differences of dimensions from that weight upwards. In particular
$$
 h_1(m)\ \ge\ \binom{m+p}{p}/(pm+1).
$$
For the split ternary case, use the same argument on each $\operatorname{Sym}^n V_2$ at total $z$-degree $n$. The weight space has size $\lfloor n/2\rfloor+1$, from the monomials $X_0^i X_1^{n-2i}X_2^i$. Hence
$$
 h_3(m)\ge \sum_{n=0}^m(\lfloor n/2\rfloor+1)=\lfloor(m+2)^2/4\rfloor. \tag{1}
$$

For the general upper bound set $r=p-1$. We have a translation-equivariant identification
$$
 \operatorname{Sym}^n V_r \cong \Gamma^r V_n.
$$
Indeed send $X_i$ to $e_i(z_1,\ldots,z_r)/\binom ri$, with $X_0$ sent to $1$. Translation gives the stated binomial coefficients. Independence follows from algebraic independence of the elementary symmetric functions after homogenizing to degree $n$ with $X_0$. Each individual variable has degree at most $n$, and both spaces have dimension $\binom{n+r}r$. As $r!$ is invertible, coinvariants of this summand have dimension at most those of $V_n^{\otimes r}$. This argument is specific to $r<p$. Substituting $r=p$ would confuse an ordinary and a divided power. For instance $(V_p)_U$ has dimension two while $(\Gamma^p V_1)_U$ has dimension one.

Tile the exponents $0,\ldots,n$ in decreasing aligned blocks of lengths $p^j$ by the digits of $n+1$. The degree filtration has corresponding factors $V_{p^j-1}$ by Lucas's theorem. Each is self-dual, since all $\binom{p^j-1}i$ are units and the canonical divided-to-symmetric map is invertible on the power of the self-dual standard block. For a tensor of such factors, coinvariants have dimension equal to invariants. Translation-invariant polynomials are determined by setting the variable of largest block length to zero, so the bound is the product of the other lengths. For largest length $p^j$, choose its position and one of at most $p-1$ blocks there. The sum of eligible lengths at any other position is at most $p^{j+1}$. Summing $r(p-1)(p^{j+1})^{r-1}$ up to $j=\lfloor\log_p(n+1)\rfloor$ gives $O_p((n+1)^{r-1})$ because $r\ge2$. Sum over $n\le m$ for $h_p(m)$. This completes the order bounds.

## 2. A second filtration particular to characteristic three

Write $E_a=V_{a-1}$ for length $a>0$, $E_0=0$, and
$$
 c(a,b)=\dim(E_a\otimes E_b)_U,\qquad \nu(a)=\#\{\text{nonzero ternary digits of }a\}.
$$
The subspace $\langle X_0,A\rangle$ of $V_3$ is $V_1^{(1)}$ (parameter $t^3$), and the quotient on $X_1,X_2$ is $V_1$ after scaling the second letter by $1/2$. Filter the symmetric power by the number $j$ of quotient letters. Its pieces are $E_{m-j+1}^{(1)}\otimes V_j$.

Taking the quotient by the first derivative in each piece acts on the second factor only. The remaining powers of $z$ in $V_j$ are $z^{3i+2}$ for $0\le i<b=\lfloor(j+1)/3\rfloor$, together with $z^j$ if $\lambda=(j+1)\bmod 3$ is nonzero. The derivative image is stable because translations commute. The long list transforms as $E_b^{(1)}$ by Lucas, and a partial top letter is fixed in this quotient because its low digit is less than two. All remaining coefficient tests reduce to translation in $t^3$. Since $\dim(E_a)_U=\nu(a)$ as proved below, this yields
$$
 h_1(m)\le
 \sum_{j=0}^m\left(c(a,b)+{\bf1}_{\lambda>0}\nu(a)\right),\qquad
 a=m-j+1,\quad a+3b+\lambda=m+2. \tag{2}
$$
There is no claim of equality through this filtration.

## 3. Two translation blocks

The following rules give small exact calculations and uniform upper bounds. Write $P$ for any power of three and $0\le x,y<P$. Then
$$
\begin{aligned}
 c(a,1)&=\nu(a), \quad c(a,0)=0,\\
 c(PA,PB)&=P c(A,B),\qquad c(PA,y)=\nu(A)y,\\
 c(PA+x,PB+y)&\le P c(A,B)+\nu(A)y+\nu(B)x+c(x,y),\\
 c(x,y)&\le4P. \tag{3}
\end{aligned}
$$
To verify them first move translation to the other factor. The positive coefficients of $R(t)\otimes R(t)-1$ have the same image sum as those of $R(t)\otimes1-1\otimes R(-t)$, by multiplying on the right by $1\otimes R(-t)$ or its polynomial inverse. Change the second variable by a minus sign. Hence we balance the two actions of each coefficient operator. It suffices to balance $D_i=[t^{3^i}]R(t)$ for $i\ge0$, since on polynomials Lucas gives $[t^s]R(t)=\prod_i D_i^{s_i}/s_i!$ for ternary digits $s_i$, and a product difference telescopes.

On the basis $z^j/\prod_i j_i!$, $D_i$ lowers the $i$th digit by one if positive, and gives zero otherwise. Consequently $c(a,b)$ is the number of connected components avoiding a zero vertex in the following graph. Use pairs $(u,v)$ of indices with $u<a,v<b$. For every pair and digit, join the results of lowering the first and the second index, taking an impossible lowering to the zero vertex. These are exactly the linear identifications, with no additional signs. For one factor alone, the surviving indices are the digitwise maximal exponents below $a$. They arise by lowering one nonzero digit of $a$ by one and setting all lower digits to two, leaving all higher ones unchanged. This proves the first rule.

A length $PA$ factors as the full low-digit block of length $P$ times the high block of length $A$. Balancing low and high digits separately gives the second line, since the full low block is the free rank-one module over $k[D_0,\ldots,D_{\log_3 P-1}]/(D_i^3)$ generated by the all-two vector. For the inequality filter at length $PA$ and $PB$. The tail quotients are $E_x,E_y$ by alignment. Finally tile $x,y$ by decreasing ternary blocks as in §1. Each pair of blocks contributes its smaller length by the second line. For $P=3^J$ the sum is at most
$$
 4\sum_{i=0}^{J-1}3^i(1+2(J-1-i))\le4P
$$
because $\sum_{k\ge0}(1+2k)3^{-1-k}=1$.

## 4. Finite certificate for the infinite tail

Define $U(a,b)$ symmetrically as an upper bound for $c(a,b)$. Use the exact first line of (3) if either length is zero or one. With both lengths at most 27 use the exact graph. Otherwise take the minimum of the third line of (3) over powers $3\le P\le\max(a,b)$, using $U$ recursively for both smaller pairs. The maximum length decreases, so this is a finite proof by induction.

Let $L=m+2\ge729$. Choose a power $P$ of three such that $M=\lfloor L/P\rfloor\in[729,2186]$, and write $L=MP+R$. For $a=PA+x,b=PB+y$ in (2), we have
$$
 A=M-3B-i,\qquad i\in\{0,1,2,3\},\qquad x+3y+\lambda=iP+R .
$$
For a fixed $B,i$ there are at most $P$ terms, since $x$ fixes $a$. The cases $i=0,3$ **together** have at most $P$ terms. Indeed $i=0$ requires $x\le R$, while $i=3$ requires $x>R$ because $3y+\lambda\le3P-1$.

For each $M,B$ define $f_i=U(A,B)+\nu(A)+\nu(B)+4$ when $A=M-3B-i\ge0$, and zero otherwise. Each $c(a,b)$ is at most $P f_i$ by (3). Hence
$$
 \sum_j c(a,b)\le P^2 C(M),\qquad
 C(M)=\sum_{B=0}^{\lfloor M/3\rfloor}(\max(f_0,f_3)+f_1+f_2).
$$
The companion integer certificate checks all 1458 possible $M$ and gives
$$
 \max C(M)/M^2=134593/585225<23/100
 \quad\text{at }M=765.
$$
This test covers arbitrary low digits and arbitrary ramification of the scale $P$. In (2) the partial top terms contribute at most $L(1+\lfloor\log_3 L\rfloor)$. It follows that
$$
 h_1(m)\le (23/100)L^2+O(L\log L).
$$
Together with (1) this proves both asymptotic inequalities. For $L\ge729$, the partial terms divided by $L^2$ are at most $7/729$ by splitting at powers of three. Since $7/729+1/(4\cdot729^2)<1/100$, (1) proves the uniform gap for this entire range.

For $2\le m\le726$ the certificate uses (2) with $U$ in place of $c$ and (1). The only degrees where those two bounds alone do not give the claimed gap are $3,4,7$. Direct elimination of the original positive coefficients gives $(h_3,h_1)=(7,5),(10,8),(22,17)$ there. This finishes the proof.

## 5. Audit and limits

Run the appendix with Python 3.9+ and assertions enabled. The independent direct calculation uses
$$
 A\mapsto A+\eta t^3 X,\quad Z\mapsto Z-tY+t^2X,\quad Y\mapsto Y+tX,\quad X\mapsto X.
$$
It checks the two Hilbert functions through degree twelve, including the three exceptions, and checks the balanced graph against the original product translation coefficients on all pairs of lengths through twelve. The large-scale certificate uses no sampled group elements, floating-point bounds or presumed Hilbert-function recurrence.

The constants are deliberately conservative. An exact Hilbert formula at three and a uniform positive relative gap for primes at least five remain open here. For those primes the quotient of $V_p$ by $\langle1,z^p\rangle$ has dimension $p-1$ rather than two, so the precise two-block reduction (2) does not apply as written.


## Appendix: executable certificate

```python
"""Arithmetic certificate. Run python3 odd-tate-hilbert.py (3.9+, no packages)."""
from fractions import Fraction
from functools import cache
@cache
def digits(a):
    return bool(a%3)+digits(a//3) if a else 0
def exact(a,b):
    """Balanced tensor length via digit shifts, vertex 0 denoting zero."""
    # graph, edges and zero pins
    roots=list(range(a*b+1))
    def root(i):
        while roots[i]!=i:
            roots[i]=roots[roots[i]]
            i=roots[i]
        return i
    d=1
    while d<max(a,b):
        for i in range(a):
            for j in range(b):
                s=root(1+(i-d)*b+j) if (i//d)%3 else root(0)
                t=root(1+i*b+j-d) if (j//d)%3 else root(0)
                roots[s]=t
        d*=3
    return sum(i==r for i,r in enumerate(roots))-1
@cache
def c(a,b):
    """Certified upper bound U(a,b). Only lengths <=27 use the graph."""
    if a<b:return c(b,a)
    if b==0:return 0
    if b==1:return digits(a)
    if a<=27:return exact(a,b)
    d=3;best=a*b
    while d<=a:
        A,x=divmod(a,d);B,y=divmod(b,d)
        best=min(best,d*c(A,B)+digits(A)*y+digits(B)*x+c(x,y))
        d*=3
    return best

def certificate(M):
    total=0
    for B in range(M//3+1):
        def f(i):
            A=M-3*B-i
            return 0 if A<0 else c(A,B)+digits(A)+digits(B)+4
        total += max(f(0),f(3))+f(1)+f(2)
    return total

def upper(m):
    return sum(c(m-j+1,(j+1)//3) +
               (digits(m-j+1) if (j+1)%3 else 0) for j in range(m+1))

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
    if not __debug__:
        raise RuntimeError("Do not disable assertions")
    for a in range(1,13):
        for b in range(1,13):
            assert a*b-len(pivots(block_rows(a,b)))==exact(a,b)==c(a,b)
    for m in range(13):
        sp,ns=(pivots(rows(m,e)) for e in (0,1))
        assert sp<=ns
        h,g=(comb(m+3,3)-len(v) for v in (sp,ns))
        print('degree, split, nonsplit, upper',m,h,g,upper(m))
        assert h>=(m+2)**2//4 and g<=upper(m)
        if m>=2:
            assert 100*(h-g)>=(m+2)**2
    exceptions=[]
    for m in range(2,727):
        L=m+2
        if 100*(L**2//4-upper(m))<L**2:
            exceptions.append(m)
    assert exceptions==[3,4,7]
    print('small exceptions handled directly',exceptions)
    values=[(Fraction(certificate(M),M*M),M) for M in range(729,2187)]
    ratio,M=max(values)
    assert ratio<Fraction(23,100)
    assert Fraction(7,729)+Fraction(1,4*729**2)<Fraction(1,100)
    print('worst normalized bound',ratio,'at',M,'numerator',certificate(M))
    print('all checks passed')

if __name__=='__main__':
    main()

```
