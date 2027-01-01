# Conductor 3, level 6: a uniform family in unbounded degree

**Proposition for review.** Let $F$ be totally real, $E/F$ CM quadratic unramified at all finite places, with $\mu(E)=\{\pm1\}$. Suppose there are inert places $v,w$ of $F$ of norms 2 and 3 respectively. For the definite $U(I_n)$, **for each odd $n\ge3$**, consider all matchings of shifted compact weights by character sums with trivial base restrictions. For a common squarefree ideal $\mathfrak m$ require the line conductors to divide $\mathfrak m\mathcal O_E$, spherical members off its support and actual cuspidal occurrence.

* Minimum norm for these requirements alone: **3**.
* Minimum norm if the member must also have vectors fixed by the first principal kernel at each prime of the support: **6**. The same $vw$ works in every such rank.

The difference is already visible over $\mathbf Q(\sqrt{1729})$ and persists under the tower below. It does not compare arbitrary nonsquarefree levels or other parameter shapes. This is a deduction on the generic packet inputs, the [paired line calculation](FIELD-CUT-LEVEL-REFEREE.md) and the [three-distinct-line calculation](FIELD-CUT-U3-REGULAR-TAME.md) with its [wall audit](FIELD-CUT-WALL-REFEREE.md). No December or general GL reciprocity assumption is needed.

## 1. Two binary data on each global line

The degree of $F$ is even by evaluating the extension character at $-1$. Label the global lines by the first compact shifted list, and let $A_{ji}$ be the shifted integer on line $i$ at real place $j$. Let $p_{ji}$ be its position in decreasing order. Write
$$
 r_i=\sum_j A_{ji}\pmod2,\qquad d_i=\sum_j(p_{ji}-1)\pmod2.
$$
The first is the required finite restriction to $-1$ on the norm-one torus; the second is the real packet bit. The sum of the $d_i$ is even. The [conductor argument, §§1–3](FIELD-CUT-INERT-BUDGET.md) shows that these are the only constraints: realize the unit bit by the product of the finite compact characters, and write $d$ as a sum of even vectors constant on equal local characters at inert places. Every such label selection gives one tensor of multiplicity one. The number of extensions per line for fixed compact data is $h_D=|\mathrm{Cl}(E)/\mathrm{im}\,\mathrm{Cl}(F)|$. At split places there is no label correction. These statements use [Chen–Zou, Theorem 2.6](https://ems.press/content/serial-article-files/51452?nt=1#page=12) and its local inputs.

At $w$ the norm-one residue group is cyclic of order four. Give line $i$ character exponent $r_i+2d_i$ on a fixed generator. Equal colors then have equal bits. This proves the first upper bound, while the dyadic residue group cannot detect $-1$. To prove the second upper bound, **separate the jobs**. At $v$ assign color $d_i$ using two of the three available residue characters. At $w$ use just exponent $r_i$. Put the entire label $d$ at $v$ and zero at $w$. At both places there are at most two colors. In odd rank all lines can therefore be paired within each color with just one leftover. Both selected members have first principal invariants by tempered induction and the paired calculation. Neither the class number nor the number of real places increases the level.

## 2. A single obstruction in every odd rank

Use the identity matching except for the transposition of positions 1 and 2 at one real place other than the first. Take the first shifted list to have parity $(0,1,0,\ldots,0)$ and all others entirely even. Such strictly decreasing lists are obtained by taking sufficiently separated even integers and adding one at the specified position. They give dominant integral weights after subtracting $\rho_n$. Thus
$$
                d=(1,1,0,\ldots,0),\qquad r=(0,1,0,\ldots,0).
$$

Below norm 6 the only possible squarefree supports are empty, one dyadic prime, two norm-two primes, a prime of norm 3, or a prime of norm 5. Dyadic support cannot detect the nontrivial unit bit. A single split place cannot supply $d$. At a single inert place of norm $q=3$ or $5$, line 2 has odd residue exponent while all others have even exponent. Line 1 must have a different color from every line of index at least 3 since their packet bits differ. There are only $(q+1)/2\le3$ even colors. Thus:

* lines 1 and 2 each form a singleton color with bit one;
* the remaining odd number of lines occupy at most two other colors, exactly one of them with odd size, of bit zero.

Remove identical pairs until exactly the three odd colors remain. The restricted label on this three-line core is $(-,-,+)$. By the distinct-line theorem this member has **zero** invariants at the first hyperspecial kernel. Adding a pair cannot restore them. Indeed tempered induction realizes the desired new member inside the induction from that old member with the restricted label, and Iwasawa reduction at the first kernel is finite parabolic induction of the old fixed space. See [the restoration argument, §5](FIELD-CUT-ODD-RESIDUAL-GENERIC.md); this last step uses only tempered induction, not the numerical assumption $q=11$ of that note. This proves the lower bound even if one is free to choose the supporting prime after seeing the weights.

## 3. Concrete fields and dimensions

Take
$$
 F_0=\mathbf Q(\sqrt{1729}),\qquad E_0=\mathbf Q(\sqrt{-19},\sqrt{-91}).
$$
Adjoin any finite list of distinct $\sqrt p$ with primes $p\equiv1\bmod24$ to both fields. The resulting degree of the base grows without bound. The two coprime imaginary discriminants give $|\Delta_{E_0}|=1729^2$; finite étaleness survives base change. Both discriminants are 5 modulo 24, so 2 and 3 split in the real field and are inert in the relative extension. These local conditions persist because the extra radicals split at both primes. The multiquadratic field contains neither $i$ nor $\sqrt{-3}$ by square classes, hence has no other roots of unity. See [the class group calculation, §5](FIELD-CUT-INERT-BUDGET.md) for $h_D=2$ at the bottom.

At the bottom take the fixed rank-three matching of §2 with lists $(4,1,0)$ and $(4,2,0)$ and the transposition at the second place. At norm 3 there are four possible local assignments: order the two even characters on 1 and 3, and choose either odd character on 2. Each has the required nongeneric label. Thus the family has $4h_D^3=32$ tensors, none visible at first level, each contributing 56 dimensions at second level there.

At level $vw$ one can count the entire indicated tame three-line contribution for this one matching. Write 12 for the negative bits on 1 and 2, and similarly for 13 and 23. Only the following combinations have first principal vectors at both places.

| Label at 2 | Label at 3 | Local assignments before class extensions | Dimensions per tensor at 2 and 3 |
|---|---|---:|---:|
| 12 | zero, repeated pair 13 | 24 | $3\cdot21$ |
| 12 | zero, three distinct | 24 | $3\cdot14$ |
| 23 | 13 | 24 | $3\cdot7$ |

Indeed the odd exponent at 3 is confined to line 2, so only 13 can be an equal pair. The remaining sign at 2 forces the displayed repeated pair, giving six colorings there. The two even exponents at 3 agree in four assignments and differ in four. This proves the table. After the class extensions it gives **576 tensors and 24,192 dimensions** in the fixed compact multiplicity space. This is not the dimension of all forms of those weights.

~~~python
from itertools import product
from collections import Counter
def choices(q,a):
    c=q*q-q+1
    if len(set(a))!=2:
        return [(0,c*(q+2-len(set(a))))]
    pair=sum(1<<j for j in range(3) if a.count(a[j])==2)
    return [(0,q*c),(pair,c)]
M=Counter()
for a in product(range(3),repeat=3):
    for b in product((0,2),(1,3),(0,2)):
        for x,s in choices(2,a):
            for y,t in choices(3,b):
                if x^y==3: M[x,y,s,t]+=1
assert M=={(3,0,3,21):24,(3,0,3,14):24,(6,5,3,7):24}
assert 8*sum(M.values())==576
assert 8*sum(m*s*t for (x,y,s,t),m in M.items())==24192
~~~
