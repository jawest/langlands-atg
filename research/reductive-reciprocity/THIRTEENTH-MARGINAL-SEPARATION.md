# Separation on the full half-line: one more marginal suffices

**Review draft.** In the [aligned adjoint problem](https://github.com/jawest/langlands-atg/blob/ba79d449a40974ab6ceaed610f64106032f3d7f7/research/reductive-reciprocity/ALIGNED-ADJOINT-MOMENTS.md) one can lower the highest sufficient symmetric power from **14 to 13**. Keep the cuspidal even lifts through degree 12, but replace the cross-label test at index seven by **one single-form moment**. There is no temperedness assumption. This is conditional: the lifts are not supplied here for general Maass forms.

## Prime statement

Use exactly the hypotheses and notation of §§1–3 of the linked note, including its two unrelatedness conditions, alignment and the positive logarithmic measure $E_s$ with all powers. Assume $C_3,C_4,C_5,C_6$ as there. If the original $\pi$ also has a **unitary cuspidal weak symmetric thirteenth** on $\mathrm{GL}_{14}/L$ (matching at almost all good places), the primes with $\eta(w)\ne1$ and pairwise distinct adjoint traces have positive lower relative Dirichlet density. Thus the specified sector fails. No symmetric fourteenth, mixed products involving the thirteenth, or individual continuation for the symmetric twenty-sixth is required.

In fact the extra hypothesis can be weakened to convergence for $s>1$ near one and
$$
 \limsup_{s\downarrow1} E_s q_{13}(X_0)<\frac{2200000}{8734019}.
 \tag{1}
$$
The subscript on $q_{13}$ is an **adjoint index**: its formal degree is 27. The lift giving (1) is an **odd** symmetric power, used against its own dual.

**Deduction.** By §§2–4 of the linked note, the marginals $E_s q_j$ tend to zero for $1\le j\le12$, the triple moment tends to zero, and either there is already a lower bound of $1/7$ from the index-six match or the entire pair rectangle through six has the required zero limits. In using §3 remember that $X=-1$ corresponds to ratio of order **two**. The two nonidentity Frobenius classes are tested together.

Let $\Sigma$ denote the thirteenth lift. At every good prime power, the trace of its tensor with its dual is $\sum_{j=0}^{13}q_j(X_0)$: if the original ratio is $u$, the multiplicity of $u^k$ is $14-|k|$ for $|k|\le13$. Its diagonal mean is one by the Rankin pole formula (§2 of the linked note); no nontrivial cubic self-twist is possible since $3\nmid14$. All lower terms sum to one in the limit. Absolute convergence of the diagonal logarithm for real $s>1$ and the lower moments justifies subtraction. Thus (1) holds with limit zero. The following certificate proves the result, since distinctness at a power implies distinctness at the underlying prime, and higher powers have negligible mass for the bounded indicator.

## The certificate

Use the notation $M_{ij},T$ of the [compact cutoff](COMPACT-ADJOINT-CUTOFF.md), now on $[-1,\infty)^3$. Form $P$ from the integer vector C below, in order $M_{i0}$ for $0\le i\le13$, then $M_{ij}$ for $1\le i\le j\le6$ in lexicographic order, then $T$. There is **no** pair index above six.

1. $P(x,x,y)\ge0$ for every $x,y\ge-1$, by the integer replay below.
2. On the **whole** triple domain $P$ is bounded below by some $-B_*$ with $0<B_*<\infty$. Its only degree-thirteen term is $(8734019/3)\sum_i X_i^{13}$. All other terms have total degree at most twelve, so $P\to+\infty$ when the maximum coordinate tends to infinity.
3. Symmetry gives $P\ge-B_*1_{\mathrm{distinct}}$. By cyclic invariance and the moment limits,
$$
 E_sP=-2200000+8734019\,E_s q_{13}(X_0)+o(1).
$$
This proves the positive lower density claim. Conversely, zero lower density implies a limsup at least $2200000/8734019>1/4$ when the moment exists near one. The [35-orbit model in §8](https://github.com/jawest/langlands-atg/blob/ba79d449a40974ab6ceaed610f64106032f3d7f7/research/reductive-reciprocity/ALIGNED-ADJOINT-MOMENTS.md#8-sharpness-missing-input-and-next-attack) explains why the first twelve marginal moments and the sixth rectangle with $ET=0$ do not suffice on this domain.

**Proof of step 1.** Expand $3P(x,x,y)$ in $a=x+1,b=y+1$. Split the quadrant into $a\ge b$ and $b\ge a$. On the first chart put $a=4u/(1-u), b=av$ and multiply by $(1-u)^{13}$. Interchange $a,b$ for the other chart. A monomial $a^i b^j$ in the first chart becomes
$$
 4^{i+j}u^{i+j}(1-u)^{13-i-j}v^j.
$$
Its first factor in $u$ is a single Bernstein basis element divided by $\binom{13}{i+j}$; the coefficient in position $r$ for $v^j$ is $\binom rj/\binom{13}j$. Scale each axis by $13!$. Midpoint subdivision, alternating axes, certifies nonnegative coefficients on 110 and 308 leaves respectively. This includes the compactified boundary and involves no truncation of $X$.

## A two-root analytic substitute

At good places let $D_{13}$ be the reciprocal pair $u^{13},u^{-13}$ from $\pi$ alone. Write $Z_a=L^S(s,D_{13}\otimes\eta^a)$ as a formal good Euler product. It suffices that
$$
 Z_0^2/(Z_1 Z_2)
$$
continue holomorphically along the real interval $[1,13/12]$ from the right. Zeros are allowed. Indeed the trace at each power is $q_{13}-q_{12}$, so its filtered logarithm divided by $2\log(1/(s-1))$ differs from the desired moment by $o(1)$ near one if convergent. The logarithmic series starts absolutely to the right of $13/12$: for residue size $Q$, $\max(|u|,|u|^{-1})\le Q^{1/12}$ by the strict half-bound for the good degree-thirteen lift $Q_6$ of the symmetric twelfth. On the noncompact branch the trace at power $k$ is bounded by $2 Q^{k/12} q_6(X_0(w,k))^2$, and on the compact branch by two.

The negative terms, coming only from the compact branch, converge absolutely for real $s>1$. At a putative larger real abscissa of the positive terms the exponential of the full series is bounded away from zero from the right. Holomorphy would therefore give a local logarithm, contradicting Landau for the positive series. Hence the filtered logarithm converges for $s>1$ and is bounded above near one, proving (1). If the quotient is meromorphic along the segment with no real pole above one, failure of separation in lower density would force a pole at one. No automorphic realization of the two roots is asserted.

## Exact replay

Python 3.10+, standard library. Linear optimization was only for discovery. The checks concern the new polynomial, not the lift hypotheses.

~~~python
from math import comb,factorial
from itertools import combinations_with_replacement as pairs
C=[-2200000,-5778129,-48379679,-21464379,-21785476,11501180,18474328,9862088,13066852,8540725,5031574,6299288,9781956,8734019,131598029,-5975382,-27220125,-50911779,-33131244,10403066,74008423,63059203,-41854462,-43225898,-9998080,94143684,35605437,-17246070,-30990145,69942050,39616993,-5171826,52930243,31586137,28964131,100000000]
n=13
q=[[1],[-1,1]]
for i in range(2,n+1):
    a=q[-1]+[0]
    q.append([a[k-1]-2*a[k]-(q[-2]+[0,0])[k] for k in range(i+1)])
M=[[0]*(n+1) for _ in range(n+1)]
def add(c,u,v):
    for i,x in enumerate(u):
        for j,y in enumerate(v):M[i][j]+=c*x*y
for i,c in enumerate(C[:14]):
    add(2*c,q[i],q[0]);add(c,q[0],q[i])
for (i,j),c in zip(pairs(range(1,7),2),C[14:-1],strict=True):
    for k in range(j-i,i+j+1): add(c,q[k],q[0])
    add(c,q[i],q[j]);add(c,q[j],q[i])
add(3*C[-1],[1,-2,1],q[1])
def chart(A):
    B=[[0]*(n+1) for _ in range(n+1)]
    for i,row in enumerate(A):
        for j,v in enumerate(row):
            if not v:continue
            k=i+j
            assert k<=n
            for r in range(j,n+1):
                B[k][r]+=v*4**k*(factorial(n)//comb(n,k))*comb(r,j)*(factorial(n)//comb(n,j))
    return B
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

for A in [M,list(zip(*M))]:print(certify(chart(A)))
~~~
