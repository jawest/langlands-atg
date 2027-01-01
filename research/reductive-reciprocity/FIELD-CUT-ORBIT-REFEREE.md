# Exact mixed-orbit maxima for odd special unitary packets at Mersenne lengths

Independent review of [*Optimizing the odd SU(n) construction*, §§1–4](https://github.com/jawest/langlands-atg/blob/8e26be8049dc7e8d35242f63daec71ec8779f6b9/research/reductive-reciprocity/FIELD-CUT-SU-ORBIT-OPTIMUM.md)

**Verdict.** The homogeneous maximum, mixed asymptotic and Mersenne construction in the draft are correct within the specified family. Here and below the target and the unselected local data are fixed; freeing an auxiliary label is a different extremal problem. The rank-31 example gives exactly 859,769,190 copies for its choice of orbits. The sharp maximum at eight primes is **859,769,191**. The difference is real even though the leading constants agree.

## 1. Exact statement

Let $n=2m+1$, $W$ the even-weight subspace of $\mathbf F_2^n$, $T e_j=e_{j+1}$ with cyclic indices, and $t_j=(j+m)\bmod2$ for $0\le j<n$. Set
$$
 M_n(k)=\max_{O_1,\ldots,O_k}
 \#\{(x_i)\in\prod O_i:\textstyle\sum x_i=t\}
$$
over all rotation orbits in $W$, allowing repetition, including short orbits and zero. Within an orbit use each distinct letter once.

**Theorem.** Let $n=2^r-1$, $r\ge3$. Write $\delta_j=n$ for even $j$ and $1$ for odd $j$. Then
$$
 \boxed{\displaystyle M_n(k)=\frac{n^{k-1}+\delta_{k-1}}{n+1}}
 \tag{1}
$$
in all the following ranges.

| $n$ | sufficient $k$ |
|---|---:|
| 7 | $\ge10$ |
| 15 | $\ge8$ |
| 31, 63 | $\ge7$ |
| $\ge127$ | $\ge6$ |

For seven the remaining values in order $k=1,\ldots,9$ are
$$
 1,\ 2,\ 19,\ 68,\ 541,\ 2582,\ 19279,\ 108488,\ 785881.
$$
At ten the answer is 5,044,201. Thus ten is the least threshold for the eventual formula at seven. No optimal threshold is asserted in the other rows. The proof uses two reciprocal field evaluations, a concentration bound for arbitrary subsets of odd cardinality, and the Hasse bound for elliptic curves. Section 7 contains all finite certificates.

### Arithmetic interpretation and limits

Use exactly the [arbitrary-orbit rule, §§1–4, formula (1)](https://github.com/jawest/langlands-atg/blob/8e26be8049dc7e8d35242f63daec71ec8779f6b9/research/reductive-reciprocity/FIELD-CUT-SU-ODD-REFEREE.md). Over $\mathbf Q$ take $E=\mathbf Q(i)$, $G=U((-1)^m I_n)$ and $H=SU(I_n)$. Fix $k$ distinct primes $p\equiv-1\bmod 4n$. Use the Gaussian Hecke character with infinity factor $z/\bar z$, exact order $n$ on each selected inert residue quotient and the prescribed dyadic unit character $u/\bar u\bmod4$, with the principal-ideal correction of that reference. Use the lines $\lambda^{m-j}$. Fix the trivial real representation, the trivial finite labels away from the selected places and the unique split members. Vary only the selected rotation orbits and the choice of one restricted constituent at each place.

The alternating compact label is $t$, including the sign change for negative definite signature. The global label product requires sum $t$. A period-$h$ orbit gives $n/h$ inequivalent local restricted constituents, each with the same count. Multiplying the count by $n/h$ would change the question. The condition $k\ge m$ in the original edge construction is unnecessary for arbitrary orbits. In particular $8<15$ causes no problem at 31. The maximizing constructions for (1) use only full periods, hence have no such splitting.

The automorphic reading retains [Chen–Zou, Case U1, Theorems 2.1 and 2.6 and p. 4771](https://ems.press/content/serial-article-files/51452?nt=1#page=5), [their local Theorems 2.5.1(9) and 2.5.5](https://arxiv.org/pdf/2008.01771#page=6), [Ichino §5.3.1](https://arxiv.org/pdf/2002.09148#page=13), split local correspondence, and the [Rankin–Selberg pole criterion, Cogdell, Lecture 4, Theorem 4.2](https://people.math.osu.edu/cogdell.1/pcmi-www.pdf#page=48) used for exhaustion in the linked argument. Without exhaustion, the constructed words supply lower bounds and the finite maximum alone gives no upper bound on extra automorphic copies. The result is about one tempered adelic representation at a time, within this family. It imposes no bound on the entire spectrum or on arbitrary changes of level or parameter.

## 2. Review of the general claims

**Homogeneous case.** The vector $t$ lies in $W$ and $(1+T)t$ is all ones except at zero. Thus $(1+T)^2t=e_0+e_1$, so $t$ generates $W$. A homogeneous orbit that succeeds must generate $W$. The linear map sending $e_j$ to $T^jb$ then has rank $n-1$ and kernel the constants, since summing the translates of an even vector gives zero. Complementary preimages have opposite parity. For the preimage of parity $k$ and weight $w$ the count is $k![z^k](\sinh z)^w(\cosh z)^{n-w}$. Subtracting the expression for $w+2$ leaves the coefficient of $(\sinh z)^w(\cosh z)^{n-w-2}$ with the same factorial. The smallest nonzero weight of the required parity wins, realized by $b=t$ or $(1+T)^{-1}t$ as claimed. The inverse exists because $W$ contains no nonzero constant. In the simple module case all nonconstant binary polynomials of degree below $n$ act invertibly modulo the all-ones polynomial. The inverse-rotation correspondence therefore counts $\binom nw/n$ orbits per admissible weight. The 11-dimensional counts are checked below.

**Mixed asymptotic.** For a full orbit spanning $B$ let $d$ be the quotient period of $t+B$. Its normalized character sums on nontrivial characters of $B$ have modulus at most $1-2/n$. Spanning excludes constant plus and odd cardinality with zero total excludes constant minus. Thus $j$ independent letters from this orbit give any specified point of $B$ probability $|B|^{-1}+O((1-2/n)^j)$ by Fourier inversion. One letter from the orbit of $t$ hits the required quotient class with probability exactly $1/d$. This proves the lower asymptotic.

For the upper bound, if half or more of the letters have shorter period then there are at most $n^k3^{-k/2}$ words, since every proper divisor is at most $n/3$. Otherwise some full orbit occurs at least $k/(2h)$ times, where $h$ counts all full orbits. The remaining sum in the quotient has invariant law under simultaneous rotation, so each of the $d$ relevant translates has probability at most $1/d$. Applying the preceding bound conditionally proves
$$
 M_n(k)/n^k=D_n^{-1}+O_n(\rho^k),\quad
 D_n=\min_{\text{full orbits}} |B|d,\quad
 \rho=\max(3^{-1/2},(1-2/n)^{1/(2h)}).
$$
This is uniform over the chosen orbits for fixed $n$. It cannot decide the winner at eight primes.

**Computing $D_n$.** Oddness makes $X^n-1$ squarefree. Removing $X-1$ gives exactly the module $W$ by the Chinese remainder theorem. Selecting the nonzero field coordinates of a letter selects its cyclic span. The lcm of their root orders is its period, and the complementary lcm is $d$ since $t$ generates. This verifies the proposed minimization and the prime special case. At Mersenne length a primitive factor has size $n+1$ and a different reciprocal primitive factor survives in the quotient, since $2^i+1<n$ for $0\le i<r$. A full orbit requires at least $n+1$ elements in its span. If $d<n$, the quotient is generated by $d$ translates summing to zero since $n/d$ is odd. Hence $|B|\ge2^{n-d}$, exceeding $n(n+1)$ for $n\ge15$ by $d\le n/3$. At seven the only smaller $d$ is one and $64>56$. Thus $D_n=n(n+1)$ throughout.

## 3. The extra copy

Write $q=n+1$. Take the simple submodule $B$ for a primitive root of order $n$. Its nonzero elements form one orbit, and $t+B$ has period $n$. Use $k-1$ letters from $B^\times=B\setminus\{0\}$ and one from the orbit of $t+b$ with $b\in B$. The exceptional letter must be $t+b$ itself by projection to the quotient. The remaining sum must equal $b$. Its count after $j=k-1$ steps is
$$
 F_j(b)=\frac{n^j+(-1)^j(q\,1_{b=0}-1)}q,
$$
since all nonprincipal character sums on $B^\times$ are $-1$. Use $b=0$ for odd $k$ and any $b\ne0$ for even $k$. This attains (1) at every $k$, as a lower bound. For every even $k$ it beats the draft's particular choice by one. At $(31,8)$ the two counts are $(31^7-31)/32$ and $(31^7+1)/32$.

## 4. When at least two letters disappear in a primitive projection

We first bound the concentration of $s\ge1$ orbit sums at **any** target by
$$
 U_s=(n^s+\delta_s)/q .
$$
For full orbits this uses just their size. For an $n$-element subset $A$ of a binary vector space let $Y$ be its unnormalized Fourier coefficient at a uniformly random character. Then $1\le Y^2\le n^2$ by oddness and $\mathbf E Y^2=n$ by orthogonality. For $s\ge2$, bound $u^{s/2}$ by its endpoint chord on $[1,n^2]$. The mean constraint puts weight $1/q$ at $n^2$, giving $\mathbf E|Y|^s\le(n^s+n)/q$. Fourier inversion and Hölder for the $s$ different sets give this bound for their sum count. Taking the integer part yields $U_s$ also for odd $s$. For $s=1$ the bound is one. If one orbit has smaller period and $s\ge2$, fix all letters except one other letter, which is forced. This gives at most $n^{s-1}/3<U_s$.

Now evaluate coordinate polynomials at a primitive $\alpha\in\mathbf F_q^\times$ and at $\alpha^{-1}$. Both target coordinates are nonzero because $t$ generates. Consider either projection. Call a slot active if its projection is nonzero. It then has full period and runs bijectively through $\mathbf F_q^\times$. If $L$ are active and $s=k-L$ inactive, $L=0$ is impossible for success. The active slots have precisely $(n^L-(-1)^L)/q$ choices to match that coordinate. For each choice the inactive slots have at most $U_s$ ways to finish when $s>0$.

For $s\ge2$ the resulting product is at most $U_{k-1}$. For $L=1$ this is immediate. For $s=2$ the product is $n(n^L-(-1)^L)/q$, giving equality for odd $L$ and strict inequality for even $L$. For $s\ge3,L\ge2$, after multiplication by $q^2$ the excess above $n^{L+s}$ is at most $n^{L+1}+n^s+n<n^{L+s-1}$, as $n\ge7$. This proves the desired bound whenever either projection has two or more inactive slots.

## 5. The remaining case by reciprocal coordinates

Each projection now misses at most one slot. Normalize the target in the two fields to $(1,1)$. A slot active in both coordinates gives exactly a graph
$$
 \{(x,c/x): x\in\mathbf F_q^\times\},\qquad c\ne0,
$$
because rotation multiplies by reciprocal scalars. Let $g$ count graphs and $a,b\le1$ count slots active only on the first and second axes respectively. If a slot is invisible in both, omit it entirely. Given all other letters its full value is forced, so this omission never requires a multiplier. Thus $h=g+a+b\le k$, and bounding the projected count for those $h$ slots suffices.

Fix a nontrivial additive character $\psi$ of $\mathbf F_q$ and write
$$
 K(z)=\sum_{x\ne0}\psi(x+z/x),\qquad A_j=\sum_{z\ne0}|K(z)|^j .
$$
On a frequency $(u,v)$ with $uv\ne0$ a graph contributes $K(cuv)$, and an axis contributes $-1$. The inverse transform at the target contributes $\psi(u+v)$, which sums to $K(z)$ over $uv=z$. The two nonzero frequency axes contribute $-(-1)^{g+a}n^b$ and $-(-1)^{g+b}n^a$ in total respectively, since $\sum_{u\ne0}\psi(u)=-1$. Thus the projected count times $q^2$ is
$$
 n^h-(-1)^{g+a}n^b-(-1)^{g+b}n^a
 +(-1)^{a+b}\sum_{z\ne0}K(z)\prod_{i=1}^g K(c_i z).
$$
Hölder bounds the last absolute value by $A_{g+1}\le A_{k+1}$ since all sums are odd integers. It therefore suffices to show
$$
 A_{k+1}\le 0.9\,n^{k-1}. \tag{2}
$$
Indeed $2n<0.1n^{k-1}$ in the ranges used, and $q^2U_{k-1}\ge n^k+n^{k-1}$. The extra target factor $K(z)$ in the transform is important here.

### Moment estimates

There is an elementary fourth moment
$$
 A_4=2n^3+4n^2-n-4.
$$
For the graph of inversion the zero pair-sum has $n$ ordered realizations. Every nonzero realized pair-sum has exactly two. In fact $x+y$ and $1/x+1/y$ then determine $xy$ and hence the unordered roots. The additive energy is $3n^2-2n$. Fourier orthogonality gives $q^2(3n^2-2n)=n^4+2n+nA_4$, proving the identity.

The bound $|K(z)|\le2\sqrt q$ follows from the [Hasse bound, Silverman, *The Arithmetic of Elliptic Curves*, V, Theorem 1.1](https://doi.org/10.1007/978-0-387-09494-6). For the absolute trace character the smooth cubic $y^2+xy=x^3+zx$ has $q+1+K(z)$ points by dividing by $x^2$ when $x\ne0$ and adding $(0,0)$ and the point at infinity. In the affine chart a singularity would need $x=0$, where the other derivative is $z\ne0$, and at infinity the homogenizing derivative is nonzero. A general additive character rescales $z$ by a nonzero square.

For $n\ge63$ we obtain
$$
 A_{k+1}/n^{k-1}\le 2.1n(2\sqrt{n+1}/n)^{k-3}.
$$
At $k=7$ the right side is below $0.56$ for $n\ge63$. At $k=6$ it is below $0.75$ for $n\ge511$. Both bounds decrease thereafter in $n$ and $k$. The remaining starting pairs $(7,11),(15,8),(31,7),(127,6),(255,6)$ satisfy (2) directly by §7. Each check propagates to larger $k$ since $|K|\le n$. In particular no elliptic-curve estimate is needed for 31 or seven. This finishes the upper bound except for the finite seven-dimensional calculation.

## 6. Rank seven and falsification tests

In rank seven the even masks form ten orbits including zero. For each product of orbits the number at a particular vector is constant along its rotations, by rotating all letters. Thus a state consists of ten counts **per vector**. If the new orbit is $O$ the new value at representative $x$ is $\sum_{y\in O} f([x+y])$, with brackets denoting orbit index. Convolution commutes, so enumerating nondecreasing orbit indices covers every ordered assignment up to permutation of the slots. There are $\binom{k+9}9$ such multisets. The code checks this count at every depth. In particular it covers the zero orbit and does not multiply by the number of slot permutations.

At $k=9$ the maximum 785,881 strictly exceeds the §3 construction's 720,601. At $k=10$ the enumeration reaches (1), and from eleven onward the moment bound proves it. This rules out extrapolation of (1) to all $k$. It also rules out using the homogeneous maximum for mixed orbits at every small even $k$. For example at $k=4$, weight two in the binary cube gives $8+12(7-2)=68$ in the homogeneous case, tying the mixed maximum there. At eight primes both give 108,488. At ten the homogeneous maximum is only 4,872,362, strictly below 5,044,201.

## 7. Reproduction

Run with Python 3.10 or later. The polynomial integers encode coefficients from low degree upward. The complete nonzero power cycle proves that the quotient by each indicated polynomial is a field and the residue of $X$ generates its units. The low bit defines a nonzero additive functional. At 31 the dot products with all binary masks run through all linear functionals and hence give the entire trace code, without choosing a trace-dual basis.

~~~python
from math import comb

# Quotient by simultaneous rotation at n = 7.
def orb(x,n):
    return {((x<<i)|(x>>(n-i))) & ((1<<n)-1) for i in range(n)}

R = sorted({min(orb(x,7)) for x in range(128) if x.bit_count()%2==0})
assert R == [0,3,5,9,15,23,27,29,43,63]
idx = {x:i for i,r in enumerate(R) for x in orb(r,7)}
mat = [[[idx[x^z] for z in orb(y,7)] for x in R] for y in R]
best = [0]*11
nodes = [0]*11
def visit(k,j,f):
    nodes[k]+=1
    best[k]=max(best[k],f[idx[85]])
    if k<10:
        for u in range(j,10):
            visit(k+1,u,[sum(f[i] for i in row) for row in mat[u]])
visit(0,0,[1]+[0]*9)
assert nodes == [comb(k+9,9) for k in range(11)]
assert best[1:] == [1,2,19,68,541,2582,19279,108488,785881,5044201]

# Primitive polynomial and Kloosterman moment certificates.
for r,P,k in [(3,11,11),(4,19,8),(5,37,7),(7,131,6),(8,285,6)]:
    n = 2**r-1
    a,x = [],1
    for _ in range(n):
        a.append(x)
        x <<= 1
        if x>n: x ^= P
    assert x==1 and sorted(a)==list(range(1,n+1))
    h=[1-2*(u&1) for u in a]
    K=[sum(h[i]*h[j-i] for i in range(n)) for j in range(n)]
    assert sum(v**4 for v in K)==2*n**3+4*n**2-n-4
    assert max(map(abs,K)) < n
    assert 10*sum(abs(v)**(k+1) for v in K) < 9*n**(k-1)
    if n==31:
        B={sum(((u&v).bit_count()%2)<<i for i,v in enumerate(a))
           for u in range(32)}
        t=sum(1<<i for i in range(n) if (i+15)%2)
        b=min(B-{0})
        assert orb(b,n)==B-{0}
        f={u:int(u==0) for u in B}
        for _ in range(7):
            f={u:sum(f.values())-f[u] for u in B}
        assert [sum(f.get(t^z,0) for z in orb(y,n))
                for y in (t,t^b)]==[859769190,859769191]

# Independent binary cube walk.
f=[1]+[0]*2047
for k in range(1,9):
    f=[sum(f[x^(1<<i)] for i in range(11)) for x in range(2048)]
    if k==5:
        assert [f[(1<<w)-1] for w in (1,3,5,7,9)]==[1501,540,120,0,0]
        assert [comb(11,w)//11 for w in (1,3,5,7,9)]==[1,15,42,30,5]
assert (f[3],f[63])==(618536,141120)
f=[1]+[0]*127
for _ in range(8):
    f=[sum(f[x^(1<<i)] for i in range(7)) for x in range(128)]
assert f[3]==best[8]
for _ in range(2):
    f=[sum(f[x^(1<<i)] for i in range(7)) for x in range(128)]
assert f[3]==4872362 < best[10]
print("All checks passed.")
~~~

The finite certificates verify binary convolution and the small field estimates. The arithmetic identification rests on the separately stated unitary and restriction inputs.
