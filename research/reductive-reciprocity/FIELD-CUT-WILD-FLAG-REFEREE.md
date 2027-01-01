# The three-line calculation at the second principal kernel

## A referee check and formulas for arbitrary residue size

I obtain the local tables and the global extrema of [Level Optimum §§5–7, revision ac5c4d7](https://github.com/jawest/langlands-atg/blob/ac5c4d7bfe5349f78f660c9c337d6179e003cb81/research/reductive-reciprocity/FIELD-CUT-LEVEL-OPTIMUM.md#5-the-repeated-packet-and-the-generic-eigenvalue). A determinant-one choice removes the terminal phase from the flag computation. The remaining sum reduces to five types of paths and one elementary character sum. At residue size two every surviving tame path has phase one. At size three that shortcut already fails.

The result below is conditional on the stable transfer and substitution identities specified in §1. I do not verify those identities here. For the measure convention use the [separate transfer review](FIELD-CUT-WILD-TRANSFER-REFEREE.md): compare normalized principal idempotents, not raw characteristic functions at equal maximal compact volumes. The finite and local calculations extend to arbitrary residue size, with three distinct wild restrictions giving a further case. The global application concerns only the character-line spectrum over the specified CM field.

## 1. Statement and hypotheses

Let $L/k$ be an unramified quadratic extension of nonarchimedean local fields of characteristic zero with common uniformizer $\pi$, residue fields $l/f$ of sizes $q^2,q$, and involution denoted by a bar. Let $K$ be the unitary stabilizer of a self-dual lattice in three variables, $K(n)$ its reduction kernel modulo $\pi^n$. Take tempered standard parameters of three unitary characters of $L^\times$ trivial on $k^\times$, with zero monodromy. They are pullbacks from the norm-one torus via $x/\bar x$. Assume conductor at most $n$ on every line. At $n=2$ call the restriction to $1+\pi\mathcal O_L$ the wild restriction. A nontrivial ratio is called tame if this restriction cancels and wild otherwise.

Label the unramified-Whittaker generic member by $0$ and the other possible labels by $h_i$, negative at the two indices other than $i$. Equal characters must have equal bits. This follows from determinant on each orthogonal multiplicity space and the scalar relation. For the induction and twist inputs see [Chen–Zou, Theorem 2.5.1(5)–(7),(9), Theorem 2.5.5](https://arxiv.org/pdf/2008.01771#page=6) and [Mok, Theorem 2.5.1 and Corollary 9.2.4](https://arxiv.org/pdf/1206.0882#page=263). The odd group has a single Whittaker orbit. A common determinant twist of bounded conductor preserves fixed dimensions and labels.

Write $D_i$ for the dimension at label $h_i$ and $D_0$ for the generic dimension, with line indices $1,2,3$. For a distinct triple assume the following two inputs from [Level Optimum §§3–4](https://github.com/jawest/langlands-atg/blob/ac5c4d7bfe5349f78f660c9c337d6179e003cb81/research/reductive-reciprocity/FIELD-CUT-LEVEL-OPTIMUM.md#3-stable-trace-at-principal-level), based on [Mok, Theorem 3.2.1](https://arxiv.org/pdf/1206.0882#page=48).

* $T=D_0+\sum_iD_i$ is the absolute trace of unitary dual reversal on principal invariants of the normalized linear induction, with the order of the characters restored by intertwiners.
* For $\{i,j,k\}=\{1,2,3\}$, $S_i=D_0+D_i-D_j-D_k$ equals generic minus nongeneric dimension in the repeated packet formed from the two characters at $j,k$, repeating either one.

Any application excluding deeper lines also uses the vanishing assertion of §3 of that note. The formulas below for arbitrary $q$ assume these identities at that $q$.

Put $m=q^2-q+1$, $M=(q-1)m$, $R=q^3(q^3+1)$. At the **second** kernel the dimensions are

| Pattern | $D_0$ | Remaining nonzero dimensions |
|---|---:|---|
| Scalar | $R$ | none |
| Pair, singleton $i$, tame ratio | $R-q^2m$ | $D_i=q^2m$ |
| Pair, singleton $i$, wild ratio | $R-q^3m$ | $D_i=q^3m$ |
| Distinct, one wild restriction | $M(q^3+2q^2+q+1)$ | each $D_i=(q+1)M$ |
| Distinct, two wild restrictions, exceptional $i$ | $Mq^2(q+1)$ | $D_i=q^2M$ |
| Distinct, three wild restrictions | $Mq^3$ | none |

“One wild restriction” includes the case of no wild ramification after common twist. There are only $q$ possible restrictions, so the last row starts at $q=3$. At the **first** kernel, scalar, pair and distinct have generic dimensions $(q+1)m,qm,M$, and only the pair has another contribution, $D_i=m$.

## 2. The repeated packet

Twist away the singleton $\beta$ of a pair $\alpha,\alpha$. The normalized induction has outer character $\alpha/\beta$ and trivial middle character. By the tempered induction rule it has exactly the two indicated constituents for $\alpha\ne\beta$ and just one for equality. Use
$$
 h(v,w)=v_1\bar w_3+v_2\bar w_2+v_3\bar w_1,\qquad
 z(x,y)=(x,y,1),\qquad x=\delta z-\lambda Ny,
$$
where $N$ is the extension norm, $z\in k$, $\bar\delta=-\delta$ a trace-zero unit and $\mathrm{Tr}\lambda=1$. Trace surjectivity and unit norms give the integral Witt model even above two. Reduction is smooth by the same trace lifting. The chart has $q^3$ points over $f$ and the complement one point. Each residue line has $q^3$ lifts at length two. The scalar row follows at once.

Here are details about the operator used to separate the two members. On primitive vectors the section has unit homogeneity $\chi=\beta/\alpha$, extended to nonzero representatives by $\chi(a)|a|_L^{-1}$ with $|\pi|_L=q^{-2}$. On pairs of different lines the generic projection is proportional to the integral kernel
$$
                       \chi(h(v,w))\,|h(v,w)|_L^{-1}.               \tag{3}
$$
Indeed the parabolic modulus is $|a|_L^2$. If $gv=a v'$ with $v,v'$ primitive, the invariant compact-picture measure has Jacobian $|a|_L^{-2}$ under this change of lines by unitarity of normalized induction. The two half densities cancel in (3) since $\chi(\bar a)=\chi(a)^{-1}$. The open pair orbit is transitive by Witt completion. Dividing an equivariant distribution there by this nonvanishing kernel with its measures gives an invariant generalized function, constant by Haar uniqueness. A bounded operator supported only on the diagonal commutes with every clopen support projection and hence is multiplication, scalar by transitivity. Thus the open coefficient is nonzero. No unregularized diagonal integral is needed.

For each level let $A$ be the zero-diagonal matrix of cell means of (3) on distinct cells with primitive representatives fixed modulo the level. Distinct lines in this rank have nonzero pairing. Each cell has the same volume. Congruence equivariance permits fixing the output representative while averaging the input, and compact transitivity makes the missing diagonal scalar. Thus the restricted generic projection is $aI+bA$ with $b\ne0$, and $A$ is Hermitian. Since a transverse entry is nonzero this projection has two eigenvalues 0 and 1. In particular visibility of both summands also follows here directly. The two eigenvalues of $A$ have product $-c$ where $c=(A^2)_{vv}$, by its quadratic relation and zero diagonal.

**Generic test.** In the integral chart take $f(z(x,y))=\psi(y)$, zero outside, for an additive character of $L$ nontrivial at the last residue digit and trivial on $\pi^n\mathcal O_L$. This gives a single eigenline for the indicated character of the integral upper unipotent. Indeed the chart is its regular orbit modulo the level. At level one the other point is fixed. At level two a representative above $e_1$ is fixed vectorwise modulo $\pi^2$ by the first congruence subgroup of the unipotent, where this character is nontrivial. Every desired simple entry at that depth lifts since the trace equation is soluble. The full Whittaker functional is nonzero on this vector. On compactly supported open-cell sections it is integration against the inverse character by translation. The closed-point quotient has trivial unipotent action, and twisted coinvariants are exact by compact subgroup averaging and direct limits. This proves the test independently of choosing a normalization sign for an abstract intertwiner.

At level one put $s=\chi(\delta)=\pm1$. For fixed $y=0$ the sum of the row at $e_3$ of $sA$ is $q-1$, and for $y\ne0$ it is $-1$. Indeed an affine line of fixed nonzero trace meets every projective direction except trace zero once, and the nontrivial tame character sums to zero on all directions. Complex conjugation of the input pairings gives the same sums. Thus the generic eigenvalue of $sA$ is $q$ and $c=q^3$ gives the other eigenvalue $-q^2$. Trace zero gives the claimed dimensions.

**Level two.** In the row at $e_3$, $q^6$ entries from other residue lines have modulus one. Write $y=\pi Y,z=\pi Z$ for the residue neighbors with $Y\in l,Z\in f$. For $sA$ the remaining off-diagonal entries are

| Neighbors | Number | Tame | Wild |
|---|---:|---:|---:|
| $Z\ne0$ | $q^2(q-1)$ | $q^2$ | $q^2\Psi(NY/Z)$ |
| $Z=0,Y\ne0$ | $q^2-1$ | $-q^3$ | $0$ |

Here $\Psi$ is some nontrivial additive character of $f$. To see this write $\bar x$ divided by $-\pi\delta$ in the first row. The next digit from the base is killed. The class of $\bar\lambda/\delta$ spans $l/f$ because its difference from its conjugate is $1/\delta$. The wild restriction is a nontrivial character of that quotient. Any fixed minus sign can be absorbed into $\Psi$. In the second row division by $\pi^2$ gives a uniformly varying nonzero-trace leading digit, hence tame mean $-s/q$ before the factors $s,q^4$. For wild ratios the next digit of the free base coordinate varies the relative digit through all of $l/f$ since the leading digit is not proportional to $\delta$. These averages use the product Haar measure in $y,z$ given by unipotent translation. One cannot simply set all same-reduction entries to zero.

Consequently $c=q^6(q^2+q-1)$ for tame and $c=q^7$ for wild. For tame ratios the old subspace has operator $q^3sA_1-q^3(q-1)I$ by the neighbor sum. Thus its generic eigenvalue is $q^3$. For wild ratios take the primitive test above. Contributions for unit $y$ cancel by varying the next digit of $z$ at nonzero trace. For $y=\pi Y$ and unit $z$, summation over $Y$ cancels. On the near cells summing $\Psi(NY/Z)$ over $Z\ne0$ gives $q-1$ at $Y=0$ and $-1$ elsewhere. Pairing with the nontrivial character of $Y$ yields $q$, hence again eigenvalue $q^3$ after the $q^2$ factor. The other eigenvalues are $-q^3(q^2+q-1)$ and $-q^4$. This proves the two pair rows. In particular the signed differences are
$$
                 S_{\rm tame}=Mq^2(q+2),\qquad S_{\rm wild}=Mq^3.    \tag{4}
$$

At the specified dyadic place $q=2$, $\delta=i$ gives $s=1$ because $i/\bar i=-1$ lies in the second kernel. The two spectra are $(8,-40)$ and $(8,-16)$, with multiplicities $(60,12)$ and $(48,24)$. The sign test is necessary, since the stable pair trace is 72 in either case.

## 3. Reducing the flag trace to a binary Hermitian matrix

Use the orthonormal integral model on the linear side and write $g=(a,b,c)$ with determinant one. A flag with a choice of frame trivializes the induced line, with inverse right Borel equivariance for the characters $(\alpha,\beta,\gamma)$. Its dual reversal has columns
$$
 A=\overline{a\times b},\qquad B=-\overline{c\times a},\qquad
 C=\overline{b\times c}.
$$
Indeed this is $g^{-*}$ times the pinned reversing matrix. The ambient change from a Witt basis affects the chosen trivialization by at most a common phase if one also rescales the form. Signs in $k^\times$ are invisible. In particular $A\times B=\bar a$.

Read the three rank-one operators from the output flag in order $1,2,1$. The ratios at those steps are $\beta/\alpha,\gamma/\alpha,\gamma/\beta$. If consecutive columns are replaced by a determinant-one pair with first new column $i a+j b$, the unnormalized entry is the cell average of $(\xi/\eta)(j)|j|_L^{-1}$ for output characters $\eta,\xi$. To check the ratio, multiply the old pair by $(d,d^{-1})$. Then $j$ acquires $d$, producing inverse output equivariance, and scaling the new pair likewise cancels the swapped input equivariance. The absolute value is the line half density for $GL_2$, by the same open-orbit argument as (3). Induce in stages. The diagonal cell is killed by a unit diagonal stabilizer since distinct characters trivial on $k^\times$ differ on units. The simple operators are invertible up to normalization by irreducibility of unitary linear principal series and permutation equivalence, see [Zelevinsky, Theorem 4.2](https://www.numdam.org/item/ASENS_1980_4_13_2_165_0.pdf#page=21). Thus normalizing by row norm is valid up to an overall phase. All cells have equal measure.

Use T for a unit lower coordinate and N for a nonzero multiple of $\pi$ modulo $\pi^2$ in this section. At level two there are $q^4$ T changes of modulus one and $q^2-1$ N changes. Each N has coefficient $q^2(\xi/\eta)(j/\pi)$ for tame ratio and zero for wild by averaging the next digit of $j/\pi$. The normalizing divisors are $q^3$ for tame and $q^2$ for wild. At level one the divisor is $q$.

**Terminal cancellation.** Put
$$
 P=h(a,a),\qquad R_1=h(b,a),\qquad H=h(b,b),\qquad
 h(v,w)=v\cdot\bar w.
$$
The first change chooses $u=i a+j b$ with complement $v$ of relative determinant one. For a diagonal path the intermediate line must lie in $a^\perp$, so $iP+jR_1=0$. Write $x=h(c,a)$, $y=-h(v,a)$. The second step is forced, with new column $w=xv+yc$ since $u\times w=\bar a$. At least one of $x,y$ is a unit by primitivity. Complete $(w,\cdot)$ in $(v,c)$ with determinant one. At the last step we need the line $A$. The vector triple product gives
$$
       u\times A=h(u,b)\bar a,\qquad s=h(u,b)=i\bar R_1+jH .
$$
Thus the lower coefficient for the third change is $s$. **Choose $B$ itself as complement.** The two plane frames $(u,w)$ and $(A,B)$ have identical cross product, so this is a determinant-one change even over a ring with nilpotents. The remaining third column differs from $C$ by a vector in the plane. Therefore the terminal diagonal is exactly $(1,1,1)$. This explains the more elaborate terminal determinant of the draft. Signs from choosing other complements are harmless only after verifying the diagonal. The surviving entry product is now read off from $(j,y,s)$, using the indicated ratios. A zero coordinate gives no contribution.

## 4. The five paths and their phases

For a T first change write $u=b+t a,v=-a$. Then $R_1+tP=0$, $y=P$ and $s=h(u,u)$ is in the base. All phases are one. For an N first change write $u=a+t b,v=b$, with $t$ nonzero in $\pi\mathcal O_L/\pi^2$. Then
$$
                 P+tR_1=0,\qquad y=-R_1,\qquad s=\bar R_1+tH.
$$
The Gram reduction cannot be zero since a totally isotropic plane is impossible. These identities give the following exhaustive accounting. Counts below include the weight $q^2$ per N where applicable, before dividing by the three row norms.

* **TTT.** Both the initial line and plane are nondegenerate modulo $\pi$. This gives exactly one path per such flag. The number at level one is $q^2m\cdot q(q-1)=q^3 M$. Indeed subtract the $q^3+1$ isotropic lines from the projective plane, then subtract the $q+1$ isotropic lines from the perpendicular projective line. Each residue flag has $q^6$ lifts. Contribution $q^9M$. At level one this is the only path type and division by $q^3$ gives $M$.
* **TTN.** The line is nondegenerate and the perpendicular direction in the plane isotropic modulo $\pi$. There are $q^2m(q+1)=q^2(q^3+1)$ such residue flags. Of the lifts a fraction $(q-1)/q$ give nonzero $s$ at the next digit by the surjective norm differential at a primitive isotropic direction in the perpendicular plane. The last ratio must be tame. Contribution $q^9(q^3+1)(q-1)$.
* **TNT.** $P$ is a nonzero nonunit, and $R_1$ reduces to zero. The residue flag is the isotropic line inside its perpendicular plane. There are $q^3+1$ choices and a fraction $(q-1)/q$ of their lifts have the required $P$. There are $q^2$ solutions for $t$, and $s$ is a unit since the radical is exactly the first line in reduction. The middle ratio must be tame. Contribution $q^9(q^3+1)(q-1)$.
* **NTT.** $R_1$ is a unit and $P$ a nonzero nonunit, hence $t=-P/R_1$ is unique. The residue line is isotropic and the plane differs from its perpendicular, giving $(q^3+1)q^2$ flags with lift fraction $(q-1)/q$. This type is needed below only for three tame ratios, since we order a mixed triple with its tame pair outside. Up to base factors the three leading coordinates are $R_1^{-1}, R_1,\bar R_1$. Their character product is one since $\bar R_1$ represents $R_1^{-1}$ modulo base units. Contribution $q^9(q^3+1)(q-1)$.
* **NNN.** $P=0$ modulo $\pi^2$, $R_1=\pi R'$ with $R'\in l^\times$, $H$ a unit. All ratios must be tame. Among the $q^3+1$ self-dual residue flags, the lift fraction is $q^{-1}(1-q^{-2})$. Indeed varying the line lift gives a surjective trace differential for $P$. With $P=0$ fixed, varying the plane by adding $\pi z c$ to $b$ varies $R'$ freely since $h(c,a)$ is a unit. Write $t=\pi T'$ and $z=T'H/\bar R'$ in $l$. The conditions are $z\ne0,-1$. Up to base factors the three coordinates after division by $\pi$ are $z\bar R',R',\bar R'(1+z)$. Thus only the character sum
$$
            \sum_{z\ne0,-1}(\beta/\alpha)(z)(\gamma/\beta)(1+z)
$$
remains. It equals $q$. The $q-2$ base values contribute one each. Nonbase values correspond bijectively to ordered distinct projective directions other than the base direction, via $z,1+z$ (solve the difference equation in two independent directions). Each nontrivial character sums to $-1$ on these directions. Removing the equal-direction pairs subtracts $-1$ since the product is nontrivial. This gives another two. The weighted, phase-summed contribution is $(q^3+1)q^6 q^{-1}(1-q^{-2})q\cdot q^6=q^{10}(q^3+1)(q^2-1)$.

The differential counts above work also in residue characteristic two. The derivative is the trace of the pairing with a freely varying vector, not multiplication by two on the base. The first-change equations rule out any additional combinations, including the case $P=0$ with first change T because $y$ would vanish.

After normalization, in order of increasing number of wild restrictions one obtains
$$
\begin{aligned}
 T_1 &= M+3(q^3+1)(q-1)+q(q^3+1)(q^2-1)
       =M(q^3+2q^2+4q+4),\\
 T_2 &=q^2\{M+(q^3+1)(q-1)\}=Mq^2(q+2),\\
 T_3 &=q^3M.
\end{aligned}
$$
For $T_2$ the outer swaps are wild and only TTT and TNT remain. For $T_3$ every swap is wild. The phases of all paths kept in these two cases are one, including the full second digit. This is why reducing wild characters to their tame parts happens to give the right phases here but would give incorrect allowed paths.

Finally $4D_0=T+\sum S_i$ and $2(D_0+D_i)=T+S_i$. Apply (4) to the complementary pair at each index. For two restrictions $S_i=T_2$ at the exceptional index and $S_j=T_3$ at each other one. The table follows. At $q=2$ the unnormalized tame terms are $1536,4608,4608,4608,27648$ summing to $43008$. The mixed terms sum to $6144$. Division by $512,128$ gives $84,48$. Dropping TNT in the mixed calculation would give 12, less than $|S_i|=48$, impossible for signed dimensions. Dropping NNN in the tame case gives 30, again impossible.

## 5. Global accounting and the sense of the ranges

Use the arithmetic and spectral conventions of [Level Optimum §§1–2](https://github.com/jawest/langlands-atg/blob/ac5c4d7bfe5349f78f660c9c337d6179e003cb81/research/reductive-reciprocity/FIELD-CUT-LEVEL-OPTIMUM.md#1-spectral-conventions-and-arithmetic). The group is definite $U(I_3)$ over $\mathbf Q(\sqrt3)$ with $E=\mathbf Q(\zeta_{12})$. For shifted columns $A,B$ and a matching $p$, indexed from one, take $r_i=-A_i-5B_{p(i)}\bmod12$ and $d=e_2+e_{p^{-1}(2)}$. Use [Chen–Zou JEMS, Theorems 2.1, 2.6](https://ems.press/content/serial-article-files/51452?nt=1#page=12) and [Ichino §§5.2–5.3.1](https://arxiv.org/pdf/2002.09148#page=12) for the generic parameter formula and compact signs. The first column distinguishes the global lines. Successful labels sum to $d$, giving one copy per tensor. Distinct matchings cannot agree as multisets of lines since the second column is also strictly decreasing. Global extensions are unique because the CM field has class number one by Minkowski and norm-one integral rational points are the roots of unity. Indeed split valuations give every norm-one ideal as $J/J^c$.

At the dyadic place the absolute ramification index is two, so the length-two ring over the extension is $l[\pi]/\pi^2$ with coefficient conjugation. The dyadic exponents on $\zeta_{12}$ are even at length two and multiples of four at length one. The wild bit is $z/2\bmod2$ by evaluation on $-1$ in the norm-one group. At the prime of norm three the exponents at length one are multiples of three. At either norm-eleven place all exponents occur. These are characters on the torus before pullback. In particular $s=\chi(i)$ in §2 evaluates a **pulled-back** character, so it does not extract this wild bit.

Our independent count below convolves every pair of local triples before matching, without solving for complementary colors separately for each target. Common translation of either column permutes the local solutions and preserves their label dimensions since the two image groups generate all residues. Normalize both first entries to zero, giving $12^4$ ordered column pairs. Any such residues lift to strictly decreasing columns by adding multiples of twelve. The following frequencies refer to those normalized pairs.

| Level norm | Quantity | Minimum (frequency) | Maximum (frequency) | Distinct values | Sum |
|---|---|---:|---:|---:|---:|
| 12 | tensors | 24 (12) | 68 (8) | 22 | 853056 |
| 12 | dimensions | 13440 (8) | 34272 (1) | 125 | 401490432 |
| 22 | tensors | 78 (1488) | 162 (2) | 22 | 1921536 |
| 22 | dimensions | 419580 (1128) | 503496 (1) | 54 | 9063791136 |

There are 388 distinct ordered pairs of outputs at norm 12 and 142 at norm 22. The extrema are correct. “Range” here means bounds attained at the ends, not a claim that all intervening integers occur. Dimensions exclude the dimension of the compact real type itself.

For the improved upper bound, at norm 12 each line has two choices at 2 with opposite wild bits. For $d=h_i$ make precisely $i$ exceptional. Either the other two agree, giving the wild pair, or they differ, giving the mixed distinct triple. Both support $h_i$. The partner at 3 can always take label zero. The same proof gives label zero everywhere for $d=0$. At norm 22 use a dyadic repeated pair or scalar and compensate at 11. Together with the conductor exclusion of the assumed transfer and the small-norm arithmetic in the pinned §2 these calculations preserve the universal minima. No statement is made about all automorphic shapes.

## 6. Reproducible controls

The three blocks run separately under Python 3. The first uses NumPy for exact small integer matrices. The others use only the standard library. These computations test the local algebra and enumeration, not transfer or endoscopic classification.

### 6.1. Full repeated matrices

Encode $l=\mathbf F_4$ by $0,1,\omega,\omega^2$, $\omega^2=1+\omega$, and the length-two ring by low and high digits. Every unit character here is the product of a cubic character and a wild sign from the trace of the relative high digit. Entries are pairs in $\mathbf Z[\omega]$ with the same symbol for a complex primitive cube root. The neighbor test compares primitive representatives in their respective Witt charts. At equal reduction the first-order difference in the middle coordinate is the $Y$ difference after unipotent translation. The first-order pairing tells which $Z$ row is used. This checks the whole quadratic relation and the character test, including both directions of complex conjugation.

~~~python
from itertools import product
import numpy as np
def m(a,b):
    return 0 if a*b==0 else (a+b-2)%3+1
def mul(x,y):
    a,b=x%4,x//4
    u,v=y%4,y//4
    return m(a,u)+4*(m(a,v)^m(b,u))
def bar(x):
    return mul(x%4,x%4)+4*m(x//4,x//4)
def h(v,w):
    a,b,c=v
    x,y,z=map(bar,w)
    return mul(a,z)^mul(b,y)^mul(c,x)
V=[]
for y,z in product(range(16),[0,1,4,5]):
    x=z^mul(2,mul(y,bar(y)))
    V.append((x,y,1))
V += [(1,4*a,4*b) for a,b in product(range(4),range(2))]
assert len(set(V))==72 and all(h(v,v)==0 for v in V)
for e in range(1,6):
    wt=e%2
    def entry(v,w):
        a=h(v,w)
        if a%4:
            tr=int(m(a//4,bar(a%4))>=2)
            sign=(-1)**(tr*e)
            return tuple(sign*t for t in [(1,0),(0,1),(-1,-1)][((a%4-1)*e)%3])
        if v==w: return (0,0)
        if a:
            assert a==4
            return (-4 if wt and v[1]!=w[1] else 4,0)
        return (0 if wt else -8,0)
    A,B=np.array([[entry(v,w) for w in V] for v in V],dtype=np.int64).transpose(2,0,1)
    def eq(x,y):
        assert np.all(x==y)
    eq(A.T,A-B)
    eq(B.T,-B)
    f=np.array([(-1)**int((v[1]//(4 if wt else 1))%4>=2)
                if v[2]==1 else 0 for v in V])
    eq(A@f,8*f)
    eq(B@f,0)
    b=16 if wt else 40
    I=np.eye(72,dtype=np.int64)
    eq(A@A-B@B,(8-b)*A+8*b*I)
    eq(A@B+B@A-B@B,(8-b)*B)
    assert (A+b*I).trace()==(8+b)*(48 if wt else 60)
~~~

### 6.2. Independent Gram enumeration

This check avoids enumerating the $6720$ dyadic flags by pivot positions. It sums over binary Gram matrices instead. At residue level all injective realizations of a fixed nonzero binary Hermitian matrix are equivalent by Witt extension. For nonsingular Gram the pointwise stabilizer is $U_1(q)$ of order $q+1$. For rank one it fixes a nonsingular vector and an isotropic vector in the perpendicular plane, leaving just the order-$q$ trace-zero radical. The zero Gram is impossible. At length two each specified lift of the Gram has $q^8$ realizations above any given pair of vectors, by surjectivity of the Gram differential from twelve to four base coordinates (the two independent vectors allow arbitrary pairing increments). Divide by the number $q^6(q^2-1)^2 q^2$ of ordered adapted pairs $a,b$ per flag over the length-two ring. Using $|U_3(q)|=q^3(q+1)(q^2-1)(q^3+1)$ gives the weights below. Individual Gram weights need not be integral since a change of frame changes the Gram. The code sums before division. It uses the equal-characteristic model for the two finite residue checks, and the proof above does not require such a presentation.

The tame exponents are $0,1,2$ in the quotient of order $q+1$. The output gives unweighted path counts by phase before the $q^2$ factors for N steps.

~~~python
from itertools import product
from collections import Counter
def gram(q):
    # F_(q^2)[t]/t^2. z^2=-1 at q=3, z^2=z+1 at q=2
    k=q*q
    def plus(a,b):
        return (a%q+b%q)%q+q*((a//q+b//q)%q)
    def times(a,b):
        x,y=a%q,a//q
        u,v=b%q,b//q
        return (x*u-y*v)%q+q*((x*v+y*u+(q==2)*y*v)%q)
    def pw(a,n):
        b=1
        for i in range(n): b=times(a,b)
        return b
    g=next(a for a in range(1,k) if len({pw(a,j) for j in range(k-1)})==k-1)
    log={pw(g,j):j for j in range(k-1)}
    R=range(k*k)
    B=[a+k*b for a,b in product(range(q),repeat=2)]
    mul=[[times(a%k,b%k)+k*plus(times(a//k,b%k),times(a%k,b//k))
          for b in R] for a in R]
    add=[[plus(a%k,b%k)+k*plus(a//k,b//k) for b in R] for a in R]
    bar=[pw(x%k,q)+k*pw(x//k,q) for x in R]
    tot=Counter()
    for p,r,H in product(B,R,B):
        if not (p%k or r%k or H%k): continue
        deg=mul[p][H]%k==mul[r][bar[r]]%k
        for i,j,v,w in ([(x,1,1,0) for x in R]+[(1,x,0,1) for x in R if not x%k]):
            if add[mul[i][p]][mul[j][r]]: continue
            y=add[mul[v][p]][mul[w][r]]
            s=add[mul[i][bar[r]]][mul[j][H]]
            if not j*y*s: continue
            a=(j,y,s)
            path=''.join('T' if x%k else 'N' for x in a)
            phase=sum(e*log[x%k or x//k] for x,e in zip(a,[1,2,1]))%(q+1)
            tot[path,phase]+=q+deg
    scale=q**2*(q**3+1)
    # U3/(B_frame * stabilizer) including lifts, denominator q*(q+1)
    for path in sorted(set(x for x,y in tot)):
        a=[tot[path,i]*scale for i in range(q+1)]
        assert all(x%(q*q-1)==0 for x in a)
        print(q,path,[x//(q*q-1) for x in a])
gram(2)
gram(3)
~~~

At $q=2$ one gets 1536 TTT, 1152 each with one N, and 432 NNN in phase zero. At $q=3$ the first two counts are 275562 and 122472 respectively, but NNN gives **$(18144,12096,0,12096)$**. The imaginary phases cancel. Counting these as positive would overstate that trace. The correct trace is 854 with dimensions $686,56,56,56$.

### 6.3. Global convolution

~~~python
from itertools import permutations,product
from collections import Counter
def packet(q,a,wild=False):
    pairs=[1<<i for i in range(3) if a[i-1]==a[i-2]]
    c=q*q-q+1
    if wild:
        j=[1<<i for i in range(3) if (a[i-1]-a[i-2])%4==0]
        if len(pairs)==3: return {0:72}
        if pairs:
            h=7-pairs[0]
            return {0:60,h:12} if len(j)==3 else {0:48,h:24}
        return {0:57,3:9,5:9,6:9} if len(j)==3 else {0:36,7-j[0]:12}
    if len(pairs)==3: return {0:(q+1)*c}
    if pairs: return {0:q*c,7-pairs[0]:c}
    return {0:(q-1)*c}

def check(Q):
    T=Counter()
    U=Counter()
    for z in product(range(0,12,2 if Q==3 else 4),repeat=3):
        L=packet(2,z,Q==3)
        for y in product(range(0,12,3 if Q==3 else 1),repeat=3):
            R=packet(Q,y)
            r=tuple((x+b)%12 for x,b in zip(z,y))
            for i,j in product(L,R):
                T[r,i^j]+=1
                U[r,i^j]+=L[i]*R[j]
    hist=Counter()
    for a,b,c,d in product(range(12),repeat=4):
        A,B=(0,a,b),(0,c,d)
        x=y=0
        for p in permutations(range(3)):
            key=tuple((-A[i]-5*B[p[i]])%12 for i in range(3)),2^(1<<p.index(1))
            x+=T[key]
            y+=U[key]
        hist[x,y]+=1
    print(Q,len(hist),sum(hist.values()))
    for j in [0,1]:
        h=Counter()
        for t,n in hist.items(): h[t[j]]+=n
        print(len(h),min(h),h[min(h)],max(h),h[max(h)],sum(t*n for t,n in h.items()))
check(3)
check(11)
~~~

The two count checks are independent of the sign determination in the repeated matrix only in the sense that the final dimensions are fed in as inputs. They would not by themselves detect a consistent relabeling of packets. The Whittaker test in §2 and the signed substitutions in §1 fix this ambiguity.
