# Separation or one bounded non-tempered outlier

**Review draft.** The [compact proof](COMPACT-ADJOINT-CUTOFF.md) asked for control of the absolute size of the test outside the cube. Only its **negative part** matters. A new polynomial localizes that negative part on repeated triples to a single, bounded exceptional pattern. This removes the weighted tail hypothesis. It also lets us count ordinary primes in each Frobenius class without discarding unbounded higher prime powers.

## Statement

Assume the setup of [Aligned adjoints (AM), §§1–4](https://github.com/jawest/langlands-atg/blob/ba79d449a40974ab6ceaed610f64106032f3d7f7/research/reductive-reciprocity/ALIGNED-ADJOINT-MOMENTS.md) with $C_3,C_4,C_5,C_6$: normalized cuspidal even lifts through symmetric degree 12. **No** thirteenth or fourteenth lift or temperedness hypothesis is imposed. At a good prime $w$ of $L$ consider the three adjoint traces. Count:

* $D$: all three distinct;
* $J$: a permutation of $(x,x,y)$ with $-1\le x<3$ and **$3.03<y<3.51$**.

Fix either nonidentity $g\in U$ separately and any fixed $\rho>1$. Write $d_g(t),j_g(t)$ for the ordinary proportions of $D,J$ among primes of Frobenius $g$ in $(t,\rho t]$, ordered by norm. There is a finite constant $B>0$, independent of the forms, class and window ratio, such that
$$
 \liminf_{t\to\infty}\big(Bd_g(t)+10\,100\,000\,000\,j_g(t)\big)\ \ge\ 500\,000. \tag{1}
$$
The same holds for initial intervals up to $t$.

In particular:

1. If separation fails almost everywhere, the lower proportion of **exactly one** non-tempered outlier in this band, with two equal tempered companions, is at least **$1/20200$** in every such sequence of windows. Neither rare extreme outliers nor simultaneous non-temperedness at all three labels can account for the deficit.
2. If $J$ has ordinary density zero, there is positive lower relative density of separation, even in every fixed multiplicative window. No moment bound on the exceptional set is needed. Density zero of non-tempered primes suffices, but so does preservation of tempered vs non-tempered status around almost every three-prime orbit. These are sufficient conditions, not asserted facts for general Maass forms.
3. The same proportions apply downstairs to the indicated class in $\mathrm{Gal}(K/F)$: the primes split in $L$, all three choices give the same event, and primes upstairs of higher relative degree have negligible count. Here we identify $g$ with its image in $\mathrm{Gal}(K/F)$ and use the abelian hypothesis.

## Local certificate

Use $M_{ij},T$ from the compact note and let $P$ have the coefficients C below, in order $M_{i0}$ for $0\le i\le12$, then $M_{ij}$ for $1\le i\le j\le6$ lexicographically, then $T$. Its prescribed mean is $-500000$. Put $N=101\cdot10^8$.

On the repeated locus the integer replay proves $P(x,x,y)\ge0$ if $x\ge3$, if $y\le3.03$, or if $y\ge3.51$, and $P\ge-N$ in the remaining strip. All coordinates here are at least $-1$. The four rectangles use the **shifted** coordinates $x+1,y+1$. On a bounded interval substitute $l+(h-l)t$; on a half-line substitute $l+t/(1-t)$ and clear $(1-t)^{12}$. For a power $j$, expand by the binomial formula. In degree twelve the Bernstein coefficient of $t^r$ at index $i$ is $\binom ir/\binom{12}r$, whereas for $t^r(1-t)^{12-r}$ it is $\mathbf1_{i=r}/\binom{12}r$. The code clears denominators, then uses exact midpoint subdivision of both axes on $3P$ or $3(P+N)$.

Globally the degree-twelve part of $P$ is
$$
 \frac{15715759}{3}\sum_i X_i^{12}
 +\frac{70344785}{3}\sum_{i<j}X_i^6 X_j^6 .
$$
Thus $P$ tends to positive infinity with the largest absolute coordinate. Take $B\ge\max(3500000,N,-\inf P)$. Symmetry and the repeated-locus check give
$$
 P\ge -B\,1_D-N\,1_J. \tag{2}
$$

## From powers to ordinary primes

First consider the branch in which there is no index-six coincidence. For a fixed $g$ **keep** all terms with $\mathrm{Frob}_w^k=g$ and $(Nw)^k\le t$, with weights $\log Nw$. By AM §§2–4 the test has the same prescribed mean in this powered sum as in the combined logarithmic test. Here is the analytic justification, since a logarithmic mean alone would not prove (1).

* Expand the powered indicator as $\frac13\sum_{a=0}^2\overline{\eta(g)^a}\eta(w)^{ak}$, writing $\eta(g)$ for the character value. Work with negative logarithmic derivatives of partial Rankin products. The cross terms through six pair the indicated lifts directly. The marginal terms through twelve follow by the interval product rule applied to the sixth lift times the lower ones, including its diagonal. The triple term is the pairing of $\pi_i\boxtimes A_j$ and $\pi_i\boxtimes A_k$ minus $X_jX_k$, as in AM §3.
* In these comparisons the only poles on the line one come from equal untwisted constituents. The no-match and no-self-twist arguments of AM §§2–4 apply (at $X=-1$ the ratio has order two). A nonzero imaginary displacement is excluded by central characters: the even lifts have determinant one and the two mixed degree-six transfers have the same central character. An imaginary norm power cannot be a nontrivial finite-order character. Use [Shahidi nonvanishing](https://www.math.purdue.edu/~fshahidi/articles/Shahidi%20%5B1980%2C%203pp%5D---On%20nonvanishing%20of%20L-functions.pdf) and the same finite omissions as in [the prime-tail argument](SYMMETRIC-FOURTH-PRIME-TAIL.md).
* For each pairing apply Wiener–Ikehara to squared absolute values of sums and differences of traces with the powered indicator, then polarize. The underlying Dirichlet series are finite linear combinations of these negative logarithmic derivatives, with absolute convergence to the right of one by the diagonal bound and Cauchy–Schwarz. Equal pairs give $t/3+o(t)$ and unequal pairs $o(t)$. Consequently the powered sum of $P$ is $-500000t/3+o(t)$.
* Apply (2) **before** removing any prime powers. Higher powers contribute $o(t)$ to the two bounded indicators. Subtract the asymptotics for the powered sum at the endpoints and use $\log Nw=\log t+O_\rho(1)$ in the window; for initial intervals use partial summation on the powered sum with weight $1/\log((Nw)^k)$ before applying (2), so primes get unit weight and powers weight $1/k$. The prime count in the class is asymptotic to one third of the corresponding logarithmic integral. This gives (1).

In the index-six coincidence branch, AM §4 instead gives the bounded pair statistic $H$ with powered mean 10 and $0\le H\le14\,1_{\mathrm{mismatch}}$. Its mean uses only differences up to index five since $D_6=0$ there. The same class-by-class argument applies and the statistic is bounded, so higher powers are negligible. At least $5/7$ of each pair mismatches in the lower limit. A repeated triple has at most two mismatched pairs, giving lower proportion at least $1/7$ for $D$. This implies (1) with the chosen $B$.

**Also for [the thirteenth-lift criterion](THIRTEENTH-MARGINAL-SEPARATION.md).** With an actual unitary cuspidal symmetric thirteenth, the same powered argument applied to its diagonal gives the extra marginal with mean zero separately in each class. Thus the separation conclusion there upgrades to positive lower ordinary proportions in each window. This upgrade is not deduced from the real-axis Euler quotient alone.

## Replay

Python 3.10+, standard library. Expected leaf counts 22, 182, 20 and 6. The polynomial checks do not establish the automorphic hypotheses.

~~~python
from math import comb, factorial
from fractions import Fraction as F
from itertools import combinations_with_replacement as pairs
C=[-500000,12532184,-163172660,-83225690,-70967853,22665919,38953414,13048867,21461294,8050455,-6371832,726853,15715759,418910473,-22713125,-86156815,-142068321,-74935670,49595461,225497008,213810720,-138690306,-132277204,-17553978,265453668,113997879,-65717388,-107687247,199408413,108630021,-27260285,150679658,79625434,70344785,299600414]
# q_j(t-1), power basis
q=[[1],[ -1,1]]
for i in range(2,13):
    a=q[-1]+[0]
    q.append([a[k-1]-2*a[k]-(q[-2]+[0,0])[k] for k in range(i+1)])
B=q
M=[[0]*13 for _ in range(13)]
def add(c,u,v):
    for i,x in enumerate(u):
        for j,y in enumerate(v): M[i][j]+=c*x*y
for i,c in enumerate(C[:13]):
    add(2*c,B[i],B[0]); add(c,B[0],B[i])
for (i,j),c in zip(pairs(range(1,7),2),C[13:-1],strict=True):
    for k in range(j-i,i+j+1): add(c,B[k],B[0])
    add(c,B[i],B[j]); add(c,B[j],B[i])
add(3*C[-1],[1,-2,1],B[1])
def halves(a):
    l=[];r=[]
    while a:
        l.append(a[0]<<(len(a)-1));r.append(a[-1]<<(len(a)-1))
        a=[x+y for x,y in zip(a,a[1:])]
    return l,r[::-1]
def certify(A,k=0):
    if min(map(min,A))>=0:return (1,k)
    assert k<36 and A[0][0]>=0
    a,b=zip(*(halves(r) for r in A))
    m,x=certify(list(zip(*a)),k+1)
    n,y=certify(list(zip(*b)),k+1)
    return m+n,max(x,y)

def axis(l,h):
    # coordinates in X+1, h=None for (l+u/(1-u))
    l=F(l)
    def c(i,j):
        return sum(comb(j,t)*l**(j-t)*(
            F(comb(i,t),comb(12,t))*(F(h)-l)**t if h is not None
            else F(int(i==t),comb(12,t))) for t in range(min(i,j)+1))
    return [[c(i,j) for j in range(13)] for i in range(13)]
def action(A,M):
    return [[sum(x*y for x,y in zip(a,m)) for m in zip(*M)] for a in A]
def box(a,b,c,d,offset=0):
    H=[row[:] for row in M]
    H[0][0]+=offset
    V=action(axis(a,b),H)
    U=action(axis(c,d),list(zip(*V)))
    D=1
    from math import lcm
    for row in U:
        for x in row:D=lcm(D,x.denominator)
    return certify([[int(D*x) for x in row] for row in U])
N=101*10**8
for rect in [(4,None,0,None),(0,4,0,'4.03'),(0,4,'4.03','4.51',3*N),(0,4,'4.51',None)]:
    print(rect,box(*rect))
~~~
