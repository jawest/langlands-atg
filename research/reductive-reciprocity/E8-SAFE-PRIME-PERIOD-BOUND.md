# The sharp two-period bound for safe primes

Let $p=2\ell+1$ be prime with $\ell$ an odd prime. Put
$$
 K=\mathbf Q(2^{1/p}),\quad B=\mathbf Q(\zeta_p),\quad F=B^+,\quad
 J=\mathbf Q(\sqrt{-p}),\quad L=KB.
$$
Use the conditional multiplicity and period tests specified below for a full bounded ordinary rational split $E_8$ position, regular root-integral. Write $M=m_L$, $R=m_B$, $x=m_{KF}$.

**The proposed segment is exact.** Under absence $m_K=0$, set
$$
 s_L=\frac{x+p-1}{p}-\frac{x^2}{M},\qquad s_B=1-\frac1R,
 \qquad A=\frac{p-2}{p},\quad C=\frac{p-3}{p-2}.
$$
For every $\lambda\ge0$ the minimum in the finite models is
$$
 \boxed{\min(s_L+\lambda s_B)=\min\{A,\lambda C\}.}                 \tag{1}
$$
Only $(A,0)$ and $(0,C)$ lie on the supporting line $s_L/A+s_B/C=1$ among the original pairs. Thus the lower convex frontier for nonnegative costs is the segment joining them. The strict gap for every intervening odd $R$ comes from an integer constraint at the Gram boundary.

For an actual source satisfying the inputs, **occurrence over $K$ follows from**
$$
 p(p-3)s_L+(p-2)^2s_B < (p-2)(p-3).                                \tag{2}
$$
At seven this is $28s_L+25s_B<20$. No estimate of the actual periods proving (2) is supplied here.

## 1. Inputs and exact parameters

The starting points are [Safe-prime spectrum, §§1–2](https://github.com/jawest/langlands-atg/blob/f8164ad220c8301597d73be83959f5c62593fe09/research/reductive-reciprocity/E8-SAFE-PRIME-SPECTRUM.md), [Mean alignment](https://github.com/jawest/langlands-atg/blob/f8164ad220c8301597d73be83959f5c62593fe09/research/reductive-reciprocity/E8-MEAN-ALIGNMENT.md) and [Fixed line, §§1–3](https://github.com/jawest/langlands-atg/blob/f8164ad220c8301597d73be83959f5c62593fe09/research/reductive-reciprocity/E8-FIXED-LINE.md). Here are the assumptions needed for the calculation.

* There are unitary pinned multiplicity spaces with traces of cyclic deck generators equal to the counts on their fixed fields. Take $m_{\mathbf Q}=m_F=1$. In particular $R$ is positive odd by the involution on the separate $B$-space.
* On the $L$-space the deck group is $G=U\rtimes H=C_p\rtimes C_{2\ell}$ acting on the $p$ roots. Indeed the degrees $p, p-1$ are coprime, the first by Eisenstein, and the splitting field acts by affine transformations. The $H$ fixing the real root fixes $K$. The invariant Whittaker vector $w$ has squared norm $M$. An $H$-fixed pin-one column $v$ has $\langle w,v\rangle=\|v\|^2=x>0$ and its $p$ translates have mutual pairings one at distinct indices.
* For the period interpretation use on $B$ a Whittaker vector of square norm $R$ and a quadratic column of square norm one pairing to one with that vector. Then $s_B$ is its squared distance to the Whittaker line. Similarly $s_L$ is the squared distance of the **mean** of the $p$ columns to $\mathbf Cw$, by summing their pairings. Alignment of the mean gives no converse statement about the dimension of the fixed space.

The December inputs are conditional. See [XXVI.A on cyclic return](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10940-L10981), [totally real counts](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L38909-L38923), [period definitions](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39120-L39190) and [column rescaling](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39730-L39805), with [XXII on the cut square and mixed comparison](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L134653-L134760). In particular the moving law over the real field $F$ is assumed separately. The odd polygon in the cited XXVI.A section has an infinite-place splitting hypothesis.

Assume $m_K=0$. Each nontrivial $U$-character occurs $b=(M-R)/p$ times by Fourier inversion. These characters form one free $H$-orbit, giving $b$ copies of the augmentation module $W$ of dimension $p-1$. Thus $S=\dim V_L^U=R+b$. Write $a,d,e,f$ for the per-character multiplicities of orders $1,2,\ell,2\ell$ on $V_L^U$. They are constant by rationality of the traces. The augmentation module has zero trace on nontranslations. At a generator of $H$, its involution and the square of the generator the traces give respectively
$$
 0=a-d-e+f,\quad x=a-d+(\ell-1)(e-f),\quad m_{KJ}=a+d-e-f.
$$
Consequently with $r=a-d=e-f$ and $k=d+(\ell-1)f$,
$$
 r\ge1,\quad x=\ell r,\quad S=\ell r+2k,\quad
 b=\ell r+2k-R,\qquad M=R+pb.                                      \tag{3}
$$
Here $k\ge0$ and $b\ge1$ since $x>1$ forces distinct translates. If $r=1,k=0$ the fixed space is a line, so $s_L=0$ forces $M=p\ell/3$. This is nonintegral except at $\ell=3$, where $M=7$ contradicts $M\ge p+1$. Thus $k\ge1$ when $r=1$. No lower space was identified with invariants.

Conversely these integer conditions with positive odd $R$ and $s_L\ge0$ suffice. Set $(a,d,e,f)=(r+k,k,r,0)$ and add $bW$. There are at least two invariant directions $e_0,e_1$, chosen orthonormal. With $u_j$ the coordinate projections onto one augmentation copy put
$$
 w=\sqrt M e_0,\qquad v_j=\frac{x}{\sqrt M}e_0+\sqrt{s_L}e_1+
                     \sqrt{x-1}\,u_j .
$$
The identity $\langle u_j,u_i\rangle=\delta_{ij}-1/p$ verifies all pairings. On $B$ take a trivial line and $(R-1)/2$ regular copies of $H/C_\ell$, giving $m_J=R$. The quadratic column is a unit trivial vector $v_B$, and $w_B=v_B+\sqrt{R-1}\,e'$ with a second orthogonal trivial direction when needed. Use the corresponding involution on $J$, trivial lines on $F,\mathbf Q$, and $r,k$ regular copies of $C_\ell,C_2$ on $KF,KJ$ respectively. These give trace zero down to $K$. Transport to conjugates. This proves sharpness within the specified tests.

## 2. The gap at the positivity boundary

For $1\le R\le p-2$ put
$$
 t=R-\frac{p}{\ell}k=R-2k-\frac{k}{\ell},\qquad
 D=(p-t)r-2t.
$$
Substitution in (3) gives
$$
 M=\ell(pr-2t),\qquad
 s_L=\frac{p-1}{p}\frac{D}{pr-2t}
     =\frac{p-1}{p}\left(1-\frac{tr}{pr-2t}\right).               \tag{4}
$$
Gram positivity says $D\ge0$. A bound based only on the denominator $\ell$ of $D$ would lose most of the information.

**Gap lemma.** Either $(R,r,k)=(p-2,p-2,0)$ and $D=0$, or $D\ge2$.

Indeed set $j=(p-R)/2\ge1$ and $n=r+2\ge3$. Then
$$
                 D=2((j+k)n-p)+kn/\ell.
$$
If $(j+k)n\le p-1=2\ell$, then $kn<2\ell$ and $D<0$. Equality $(j+k)n=p$ forces $j+k=1,n=p$ by primality. This is the stated exception. In every other feasible case $(j+k)n\ge p+1$. This argument treats all $k$, including cases in which adding complement multiplicities allows a smaller $r$ near positivity.

For $3\le R<p-2$ we obtain the stronger bound
$$
 \boxed{\quad s_L\ge \frac{(p-1)(p-R)}{p(p+R^2)}
         > \frac{(p-2)(p-2-R)}{p(p-3)R}
         =A(1-s_B/C).\quad}                                      \tag{5}
$$
For the first inequality $t\le0$ is immediate from (4). Otherwise substitute $r=(D+2t)/(p-t)$ to write the fraction in (4) as $(p-t)D/(pD+2t^2)$. This increases with $D$ and at $D=2$ decreases with $t$ for $0<t\le R$. Equality requires and suffices for feasible parameters that $k=0$ and $jn=p+1$.

For the strict comparison, at $p=7$ only $R=3$ occurs and $3/14>5/42$. For $p\ge11$, convexity of $u+p/u$ on $[3,p-4]$ gives
$$
 R+p/R\le\max\{3+p/3,\ p-4+p/(p-4)\}
       <p-2-1/(p-2)=\frac{(p-1)(p-3)}{p-2}.
$$
The two strict endpoint inequalities follow from $2p/3-5>1/(p-2)$ and $4/(p-4)+1/(p-2)<1$. This even proves the comparison with $p-R$ replacing $p-2-R$ in the middle numerator on the right of (5).

## 3. Endpoints and weights

At $R=1$, if $k>0$ then $t<0$ and (4) exceeds $A$. Otherwise $t=1$, $r\ge2$ and the fraction $1-r/(pr-2)$ is strictly increasing with $r$. Equality $s_L=A$ occurs precisely at $r=2$. At $R\ge p-2$ one has $s_B\ge C$ and $s_L\ge0$. Equality on the supporting line requires $R=p-2$ and the gap lemma identifies the unique parameters. Both choices satisfy §1.

| $(s_L,s_B)$ | $R$ | $r$ | $k$ | $b$ | $M$ |
|---|---:|---:|---:|---:|---:|
| $(A,0)$ | $1$ | $2$ | $0$ | $p-2$ | $(p-1)^2$ |
| $(0,C)$ | $p-2$ | $p-2$ | $0$ | $(p-2)(\ell-1)$ | $\ell(p-2)^2$ |

This proves the segment claim. Multiplying $s_L/A+s_B/C\ge1$ by $\min(A,\lambda C)$ proves (1), attained by an endpoint. At the transition $\lambda=(p-2)^2/[p(p-3)]$ both endpoints minimize. At zero weight other aligned models may tie. Both displayed endpoints have $m_{KJ}=0$ since $k=0$.

**Arithmetic targets.** A strict reverse inequality in (1) for any nonnegative weight implies occurrence under the inputs. Among those tests the transition weight gives the largest exclusion region in the nonnegative quadrant. When $R$ is measured separately, (5) supplies a stronger target for $3\le R<p-2$. In particular a uniform estimate $s_L<5/7$ suffices if $R=1$. These are tests on squared norms of the restrictions of the quadratic columns to the Whittaker-orthogonal spaces, taking only the deck-fixed part over $L$. No absence model here is claimed to arise from an automorphic source.

## 4. Exact checks at fixed small $R$

Even though there is no interior vertex, the least $s_L$ at a specified $R$ need not use $k=0$. For $p=23,R=9$ the minimum is $550/2323$ at $(r,k,M)=(1,1,101)$, whereas the best $k=0$ value is $55/161$ at $(2,0,308)$. Conversely taking the smallest $r$ alone fails at $p=23,R=15$, where $(r,k,M)=(4,0,682)$ attains (5).

Here is a finite search with a proved stopping rule for every odd $1\le R<p-2$. Set $r_0=\max(2,\lfloor2R/(p-R)\rfloor+1)$. At $r_0$ the choice $k=0$ has $b>0$ and positive Gram determinant. It stays feasible for larger $r$. At fixed $r$, increasing $k$ increases $M$ and hence $s_L$. For $k=0$ equation (4) is strictly increasing with $r$. Thus there is no need to pass $r_0$. For each $r$ take the least $k$ satisfying the rank, $b$ and Gram conditions. The last is $pk(r+2)\ge\ell(2R-(p-R)r)$.

The exact check below prints the smallest ratio to the chord among interior odd counts for each listed prime, followed by the witnessing $R,r,k,M$. Examples are $9/5$ at seven, $1100/651$ at 23 and $1115292604/1048829229$ at 2099. The proof of strictness does not depend on a sampled margin.

~~~python
from fractions import Fraction as Q

def minimum(p, R):
    l = (p-1)//2
    assert R % 2 == 1 and 1 <= R < p-2
    end = max(2, 2*R//(p-R)+1)
    rows = []
    for r in range(1, end+1):
        n = l*(2*R-(p-R)*r)
        m = p*(r+2)
        k = max(int(r==1), (R+2-l*r)//2, -(-n//m))
        b = l*r+2*k-R
        M = R+p*b
        s = Q(l*(r+2),p)-Q(l*l*r*r,M)
        assert b >= 1 and s > 0
        rows.append((s,r,k,M))
    return min(rows)

for p in (7,11,23,47,59,83,107,167,179,227,263,347,359,383,467,479,503,563,587,719,839,863,887,983,1019,2099):
    assert minimum(p,1) == (Q(p-2,p),2,0,(p-1)**2)
    checks = []
    for R in range(3,p-2,2):
        s,r,k,M = minimum(p,R)
        chord = Q((p-2)*(p-2-R),p*(p-3)*R)
        assert s >= Q((p-1)*(p-R),p*(p+R*R)) > chord
        checks.append((s/chord,R,r,k,M))
    print(p,min(checks))
assert minimum(23,9) == (Q(550,2323),1,1,101)
~~~

