# Odd degree and odd weight in binary GL₆

## Result

Let $k$ be any field of characteristic two. In rank $l$ take $Nv_i=v_{i-1}$ for $i>0$, $Nv_0=0$ and
$$
 U_l=\left\{1+\sum_{h=1}^{l-1} t_hN^h\right\}.
$$
We take algebraic invariants, testing identities in the independent parameters $t_h$. On $\Gamma^m(k^l)$ use the sum $E(t)$ of distinct tensor words of counts $t=(t_0,\ldots,t_{l-1})$. Give this vector weight $\sum_i i t_i$. The diagonal torus of these weights normalizes $U_l$, so invariants are graded. Write $I_l(m,r)$ for their weight-$r$ part, zero for impossible bidegrees, and $i_l(m,r)$ for its dimension.

**Theorem.** Write $m=2s+3,\ r=2R+5$. In this sector there is a split exact sequence of vector spaces in the chosen frame
$$
 0\longrightarrow I_5(s,R+1)\longrightarrow I_6(m,r)
 \xrightarrow{\ V\ } J_5(s,R)\longrightarrow0.
$$
The source coordinate $V$ is the 101100 reading defined below. The image is given by this table.

| Parities of $s,R$ | Smaller space parametrizing $J_5(s,R)$ | Actual rank-five source $V$ |
|---|---|---|
| odd, either | $I_5(s,R)$ | arbitrary invariant |
| even, even | $F\in I_5((s-4)/2,(R-6)/2)$ | $[11110]F$ |
| even, odd | $K\in I_4((s-2)/2,(R-1)/2)$ | $[11000]K+[11101]\partial_d K$ |

Thus $i_6(m,r)$ is $i_5(s,R+1)$ plus the dimension of the smaller space in the corresponding row. If the source is already invariant, **solvability at order one for its correction implies existence of an all-order correction**. At rank six this tests order two after the initial seven-label parametrization. A general solution of the order-one problem need not itself work in higher orders.

The odd-$s$ argument is an operator identity in every odd rank. The even-$s$ test uses a shared coefficient of two different infinitesimal operators. This calculation treats the odd-odd sector only.

## 1. Notation and the first-order kernel

Use positions $a,b,c,d,e,f$ numbered from zero. Write $[z]E(t)=E(2t+z)$ with shorter tuples $t$ padded by zeros on the right. In a rank-six **reading** the first five entries of $z$ are low bits and the last entry is the exact terminal count. In rank five all five entries of a bit string are low bits. We use $\partial_i$ to lower count $i$ by one with coefficient one, zero if unavailable, and $M_i E(t)=(t_i+1)E(t+\mathbf e_i)$. Write $T_{h,q}$ for the coefficient of $t^q$ on $1+tN^h$ and $X,Y,Z$ for steps $1,2,3$. Steps beyond the rank have zero positive coefficients and order zero is identity.

Move $u_i$ letters from $i$ to $i-h$, for $i\ge h$, taking $0\le u_i\le t_i$ and $\sum u_i=q$. The output and coefficient in $T_{h,q}E(t)$ are
$$
 t'_j=t_j-u_j+u_{j+h},\qquad
 \prod_{i\ge h}\binom{t'_{i-h}}{u_i}. \tag{1}
$$
Unused indices are zero. This counts the preimages of one output word. The pure curves generate $U_l$ by triangular elimination. The terminal contraction commutes with the action, by contracting against the fixed last covector on a single tensor position.

Let $\mathscr K_l=\bigcap_h\ker T_{h,1}$. It is stable by commutativity. All odd orders vanish on it. Indeed the derivative of the action of $g(t)=1+tN^h$ on such a vector vanishes because $g(t)^{-1}g'(t)$ is a linear combination of positive powers of $N$. In characteristic two this kills the odd coefficients. In particular weight parity is stable.

In rank six and the stated bidegree every element of $\mathscr K_6$ has exactly two free high arrays $V,H$ of rank five, degree $s$, weights respectively $R,R+1$. Put $B=\partial_e V$ and write $\Psi(V,H)$ for the sum of the following inflations.

| Reading | Array |
|---|---|
|101100, 110010|$V$|
|110111, 111002|$B$|
|111103|$\partial_e B$|
|111000|$H$|
|111101|$\partial_dV+\partial_e H$|

Here is an independent derivation of the reading list from the 39-label sieve. A term with at least $j$ terminal letters forces its first $j$ counts odd for $1\le j\le5$. For induction, a nonzero move of the terminal letter to position $j-1$ would need a competing input with one fewer terminal letter and an earlier odd count decreased by one. This contradicts the previous step. If all first five counts are odd then weight and degree have opposite parity. Therefore only terminal counts at most four occur here.

Keep $a$ modulo two, counts $b,c,d,e$ exactly if below two and otherwise as 2 or 3 of the correct parity, and $f$ exactly. For a nonzero order-one move from $i$ of step $h$ to $u$, test all competing inputs $u-\mathbf e_{j-h}+\mathbf e_j$ with $j\ne i$ and $u_{j-h}$ odd. Where a large representative drops below two allow also the alternative with two added. This covers every lift because the change is at most two. The first count needs only parity since it never moves out. Delete any state with a move having no surviving competitor. No term of $\mathscr K_6$ can be lost by induction on deletion rounds. Full terms are separately killed by all first operators, so the sieve can omit them throughout.

The finite calculation in the replay gives successive nonfull state counts 912, 652, 512, 488, 472, and seven labels in odd-odd parity, exactly those in the table. This is a necessary list. To see sufficiency of the stated parametrization, write $W_z$ for the array at each label. Expanding (1) gives the following nonredundant equations
$$
\begin{aligned}
 W_{101100}&=W_{110010},&
 W_{110111}&=W_{111002},\\
 W_{110111}&=\partial_e W_{101100},&
 W_{111103}&=\partial_e W_{111002},\\
 W_{111101}&=\partial_d W_{110010}+\partial_e W_{111000}.
\end{aligned}
$$
The first two occur at steps one and two, the third at step three, and the other two at step one. This accounts for all seven output rows. These equations on unrestricted arrays prove the table, without requiring that every low-state candidate is realized.

## 2. Cross-readings and the exact lifting equation

For an even order retain the low bits of the moves out of the first five positions and the whole move out of $f$. An odd move requires a recipient with even count after its own outgoing move by (1). The following are all nondiagonal patterns. The move string lists positions $h,\ldots,5$.

| Source | Target | Step | Pattern |
|---|---|---|---|
|101100|111000|1|01100|
|110111|111101|1|00110|
|111002|111000|$1\le h\le5$|zeros followed by 2|
|111103|111101|$1\le h\le5$|zeros followed by 2|

The replay checks the list including all twelve step-labelled patterns. In this sector there is no composable pair of nondiagonal arrows. This differs from a test of the full operators, which also act diagonally on high digits. It also differs from the sector containing the two length-three paths of the full graph.

The first two patterns at order $2Q$ give $X_{Q-1}$ on the high array. Both odd moves remove available low bits without borrowing. Moving two terminal letters in the other patterns gives $M_{5-h}T_{h,Q-1}$ by (1) and Lucas, choosing the two incoming letters after the other moves. The diagonal terms give $T_{h,Q}$. Since the two free coordinates determine all readings, for $Q\ge1$ the whole result is $\Psi(V',H')$ with
$$
 \begin{aligned}
 V' &= T_{h,Q}V,\\
 H' &= T_{h,Q}H+\mathbf1_{h=1} X_{Q-1}V+
                 M_{5-h}T_{h,Q-1}\partial_eV .
 \end{aligned} \tag{2}
$$
In particular $V$ must be invariant. Then so is $\partial_e V$. Consequently the exact remaining test is
$$
 T_{h,1}H=\mathbf1_{h=1}V+M_{5-h}\partial_e V,\qquad
 T_{h,q}H=0\quad(q>1),\qquad 1\le h\le5. \tag{3}
$$
The step-five right side is zero because $M_0\partial_e$ is the infinitesimal action of $N^4$. For $V=0$ this leaves precisely $H\in I_5(s,R+1)$.

## 3. An odd-rank identity that removes the terminal term

In arbitrary rank $l$ write
$$
 S v_i=(i+1)v_{i+1}\quad (i<l-1),\qquad S v_{l-1}=0.
$$
Let $\mathcal S$ be the sum of $S$ acting in one tensor position at a time. On divided powers in characteristic two this is
$$
 \mathcal S=\sum_{\substack{0\le i<l-1\\i\ {\rm even}}} M_{i+1}\partial_i.
$$
Let $P$ be projection to the last basis vector. Directly,
$$
 [N,S]=1-lP,\qquad [N^h,S]=hN^{h-1}-lN^{h-1}P .
$$
The second formula uses $PN=0$. For $g=1+\sum_{h=1}^{l-1}t_hN^h$ and a degree-$s$ invariant $V$, conjugate the infinitesimal action of $S$ by $g$. The difference $(g-1)\mathcal S V$ is the infinitesimal action of $[g,S]g^{-1}$ on $V$. Positive powers of $N$ kill $V$ infinitesimally, the identity matrix acts infinitesimally by $s$, and $Pg^{-1}=P$. Since $N^{h-1}P$ replaces the last letter by $v_{l-h}$, this gives the polynomial identity
$$
 (g-1)\mathcal S V=s\,t_1 V-l\sum_{h=1}^{l-1}t_h M_{l-h}\partial_{l-1}V.
 \tag{4}
$$
Here $l\ge2$ and the integers act in $k$. The minus sign becomes plus in characteristic two.

For odd $l$ and odd $s$ this solves the analogue of (3) outright, with $H=\mathcal S V$. For odd $l$ and even $s$, write $H=\mathcal S V+G$. The remaining equations on the pure curves are
$$
 X_1G=V,\qquad T_{h,1}G=0\ \ (h>1),\qquad T_{h,q}G=0\ \ (q>1). \tag{5}
$$
Equivalently $(g-1)G=t_1V$ since $V$ is invariant and the pure curves generate the group, with $t_1$ additive under multiplication. Below we solve this strict equation for rank five. The reduction from the first-order part of (3) to the first-order part of (5) also holds separately.

## 4. Even source degree and even source weight

For five-bit strings let $V_z$ denote the array at low bits $z$. At order one, moving a letter of odd count to a position of even count interchanges the corresponding 1 and 0. Moving from an even count to an even count instead sets both bits to 1 and contracts the high source count. A move to odd count is zero. This rule follows directly from (1).

Since every nonzero output of $X_1$ has an odd recipient, solvability of (5) forces $V_{00000}=0$. We claim only 11110 can then remain. For clarity the following elimination uses $T_{h,1}V=0$. The middle column is the output low string. After earlier eliminations the row kills the input in the right column with coefficient one.

| Step | Output | Input eliminated |
|---|---|---|
|1|01001|00101|
|1|01100|01010|
|1|10010|10001|
|1|11000|10100|
|4|11110|01111|
|1|11101|11011|

These and 00000, 11110 exhaust the strings of this parity. Thus $V=[11110]F$. The odd first four counts force all moves to be even in increasing order of the moving index, by Lucas in (1). Accordingly $F$ is invariant and conversely any such $F$ works.

Take
$$
 G=[11101]F.
$$
The only possible odd move is $e\to d$ at step one. At order $2Q+1$ it gives $[11110]X_Q F$. All even orders give the high-digit action. Hence (5) holds. The high degree and weight are $(s-4)/2,(R-6)/2$.

## 5. Even source degree and odd source weight

The obstruction here uses both step one and step three on the **same** unknown $G$. Comparing their output readings gives
$$
 (X_1G)_{10010}=G_{01010}+G_{10001}=(Z_1G)_{11000}. \tag{6}
$$
Indeed the outputs have their two ones at distance three and one, respectively, so neither can arise by the two-new-ones move of its own step. Swapping a low bit gives exactly the displayed inputs. Thus even first-order solvability forces $V_{10010}=0$.

The order-one equations on $V$ now force
$$
 V=[11000]K+[11101]\partial_d K,\qquad K\text{ of rank four}. \tag{7}
$$
Here are details in five-bit notation. The $X_1$ readings at 00101 and 10001 kill 00011 and 01001. At 01010 and 10100 they kill 00110 and 01100, using $V_{10010}=0$. The $Z_1$ reading at 11110 now kills 10111. The $X_1$ readings at 11011 and 11110 give respectively $\partial_e V_{11000}=0$ and $V_{11101}=\partial_d V_{11000}$. Thus the high fifth count vanishes on both remaining readings, proving (7).

In (7) the only possible single odd move on the first summand is $d\to c$ and on the second it is $e\to d$, both at step one. They cancel since the second high array is $\partial_d K$, and no pair of odd moves contributes within either summand. Even orders are therefore digitwise, so $K$ is invariant. Conversely, for invariant $K$ the odd outputs also cancel in every order since $\partial_d$ is equivariant in rank four. This gives the last source space in the theorem.

A two-term formula solves the strict equation:
$$
 G=[10100]K+[11011]\partial_d K . \tag{8}
$$
In these inflations the high fifth count is zero. The first-order $X$ outputs are exactly the two terms of (7). Under $Y_1$ the move $d\to b$ in the first summand and $e\to c$ in the second give the same $[11110]\partial_d K$, canceling. Higher steps have zero first outputs.

For completeness, at step one and even order $2Q>0$, the only extra low patterns are
$$
 \begin{array}{c|c|c}
 \text{input}&\text{odd moves}&\text{extra output}\\ \hline
 {}[10100]K & c\to b,\ d\to c & [11110]X_{Q-1}\partial_d K\\
 {}[11011]\partial_d K & d\to c,\ e\to d & [11110]X_{Q-1}\partial_d K .
 \end{array}
$$
In the first row the move out of $d$ borrows from its high count, while the second row has both moving low bits present. These outputs cancel. The remaining even-order terms vanish by invariance on the high digits. In odd orders $2Q+1$ the single odd moves are those already identified at order one with the corresponding high order $Q$ applied after any borrowing. This gives zero for $Q>0$. At steps two and above there is no extra even pattern. This proves (5), including every higher order.

Equations (4), (7) and (8) give a linear section with $H=\mathcal S V+G$. The smaller bidegree is $(s-2)/2,(R-1)/2$. Together with §§2–4 this proves the theorem. All necessity arguments for an invariant source used only the first-order part of (3).

## 6. Exact controls

**Failure of the shortcut that drops the step-three condition.** In degree four and weight three take
$$
 V=E(1,3,0,0,0)+E(2,1,1,0,0)+E(3,0,0,1,0).
$$
It is invariant. Its 10010 reading is nonzero, so (6) forbids the lift. In fact even all the order-one equations in (5) except step three hold for $G=E(2,1,0,1,0)+E(0,4,0,0,0)$. But $Z_1G=E(3,1,0,0,0)$. The rank-six bidegree $(11,11)$ has zero kernel on 37 columns.

**Existence versus a chosen correction.** For $V=E(1,1,0,0,0)$, the array $H=E(0,2,0,0,0)$ satisfies the first row of (3) but has nonzero $X_2H=E(2,0,0,0,0)$. The alternative $H=E(1,0,1,0,0)$ satisfies all of (3).

**An actual two-reading cancellation.** For $K=E(1,1,1,1)$ in (7), the summands of (8) each have nonzero $X_2$ output $E(3,3,3,1,0)$. Their sum has exactly the defect $t_1 V$ for the full four-parameter action. The corrected array is
$$
 H=E(3,2,3,2,0)+E(3,3,1,3,0).
$$
The resulting rank-six vector is invariant.

**All four arrows occur on the same invariant.** In rank five choose
$$
 V=E(3,3,3,0,2)+E(3,3,2,2,1)+E(3,2,3,3,0)
$$
of degree 11 and weight 17. Here $H=\mathcal S V$. The replay expands the independent group parameters on $V$ and on the resulting 16-term $\Psi(V,H)$ of degree 25 and weight 39. Both defects are zero. Applying $X_2$ to each **separate** reading of the rank-six invariant gives all four nondiagonal arrows of §2 before cancellation. This establishes activity of the four edges, without asserting activity of all twelve step-labelled patterns.

## 7. Replay and scope

Save the code below as `gl6_odd_odd.py` and run `python3 gl6_odd_odd.py` with Python 3.9 or newer, using only the standard library. The replay regenerates the all-degree low-state certificate, checks (2) on 28,560 coefficient tests on separate free inputs, and compares the predicted image dimension against elimination with both first-order and unrestricted correction equations in 231 rank-five sectors through source degree 10. In these comparisons the source itself always satisfies all invariant equations. For each predicted generator it checks the actual lift.

A separate check uses all 3,738 columns in the 93 odd-odd rank-six sectors through degree 11. It compares the actual and constructed kernel spans and expands the independent five parameters on every constructed generator. The multivariate expansion allocates the letters from each column to all possible lower destinations and tests binary multinomial coefficients by disjoint bits. Binary ranks remain unchanged over any field extension. The finite comparisons are controls for the identities proved above.

This is a calculation of algebraic unipotent invariants in a specified Jordan frame. No geometric transport or arithmetic identification enters the result.

A separate direct coefficient check verified the rank-37 obstruction and every pure coefficient on the degree-25, weight-39 invariant. See [the companion rank-six analysis](gl6-binary-lifting.md) for the opposite-parity sectors.

```python
#!/usr/bin/env python3
"""Binary GL6, odd degree and odd weight. Run with Python >=3.9. Only standard library imports."""
from itertools import product
from collections import defaultdict
from math import comb


def check(ok, *msg):
    if not ok:
        raise AssertionError(msg)



def full(t):
    return all(x%2 for x in t[:5])


def label(t):
    return (t[0]%2,)+tuple(x if x<2 else 2+x%2 for x in t[1:5])+(t[5],)


def states():
    # Nonfull forces f<=4 by the staircase. First coordinate parity
    # suffices since it is never shifted out. Keep b,c,d,e below 2 exactly.
    def successors(t,h,i,j):
        z=list(t)
        z[i]-=1
        z[i-h]+=1
        if z[j-h]%2==0:return
        z[j-h]-=1
        z[j]+=1
        # Only one coordinate can cross below 2 apart from an overlap
        # of decreases, but cover all possibilities uniformly.
        choices=[[x,x+2] if 0<k<5 and t[k]>=2 and x<2 else [x]
                 for k,x in enumerate(z)]
        for y in product(*choices):yield label(y)

    def admissible(t,live):
        for h in range(1,6):
            for i in range(h,6):
                if t[i] and not t[i-h]%2:
                    if not any(u in live for j in range(h,6) if j!=i
                               for u in successors(t,h,i,j)):
                        return False
        return True

    live={t for t in product(range(2), *[range(4) for _ in range(4)],range(5))
          if not full(t) and all(x%2 for x in t[:t[5]])}
    sizes=[len(live)]
    while True:
        old=live
        live={t for t in old if admissible(t,old)}
        if live==old:break
        sizes.append(len(live))
    print("nonfull states",sizes)
    return live


def tag(t):
    return ''.join(str(x%2) for x in t[:5])+str(t[5])


def edges(live):
    out=set()
    for t in live:
        for h in range(1,6):
            for bits in product(*(range(min(1,t[i])+1) for i in range(h,5)),
                                range(t[5]+1)):
                if not sum(bits) or sum(bits)%2:continue
                u=list(t)
                for i,b in enumerate(bits,h):
                    if (b&1) and (u[i-h]&1):break
                    u[i-h]+=b
                    u[i]-=b
                else:
                    out.add((tag(t),h,bits,tag(u)))
    return out

def moves(t,h,q,p):
    if q==0:
        yield t,1
        return
    if h>=len(t):return
    a=list(t)
    def go(i,left,value):
        if i==len(t):
            if not left: yield tuple(a),value
            return
        for k in range(0 if i<len(t)-1 else left, min(left,t[i])+1):
            # the recipient i-h may have shifted out
            b=value*comb(a[i-h]+k,k)%p
            if not b: continue
            a[i]-=k
            a[i-h]+=k
            yield from go(i+1,left-k,b)
            a[i-h]-=k
            a[i]+=k
    yield from go(h,q,1)


def pure(v,h,q):
    out=set()
    for t in v:
        for dst,_ in moves(t,h,q,2):
            out.symmetric_difference_update([dst])
    return out


def wt(t):
    return sum(i*x for i,x in enumerate(t))


def raw(s,t):
    return tuple(int(bit)+2*x for bit,x in zip(s,t+(0,)*(6-len(t))))


def inflate(s,v):
    return {raw(s,t) for t in v}


def lower(v,i):
    return {t[:i]+(t[i]-1,)+t[i+1:] for t in v if t[i]}


def raise_dp(v,i):
    return {t[:i]+(t[i]+1,)+t[i+1:] for t in v if t[i]%2==0}


def words(m,n):
    if n==1:
        yield (m,)
    else:
        for i in range(m+1):
            for t in words(m-i,n-1):
                yield (i,)+t


def full_action(v):
    # Direct expansion with independent parameters for the whole group.
    # Allocate each input letter to all possible lower letters. For each
    # recipient the multinomial coefficient is odd iff the contributions
    # have pairwise disjoint bits. No low-state sieve is used here.
    out=set()
    for t in v:
        n=len(t)
        acc={((0,)*n,(0,)*(n-1))}
        for i,num in enumerate(t):
            nxt=set()
            for dist in words(num,i+1):
                for dst,exps in acc:
                    if any(x&y for x,y in zip(dist,dst)):continue
                    u=tuple(x+y for x,y in zip(dist+(0,)*(n-i-1),dst))
                    j=tuple(x+y for x,y in zip(dist[-2::-1]+(0,)*(n-i-1),exps))
                    nxt.symmetric_difference_update([(u,j)])
            acc=nxt
        out^=acc
    return out


def defects(v):
    return {(t,a) for t,a in full_action(v) if any(a)}


def basis(m,r,rank=6):
    # Exact Gaussian elimination in F2. All columns in this weight,
    # every positive pure coefficient, including non-powers.
    cols=fast(m,r,rank)
    piv={}
    ker=[]
    for t in cols:
        a={(h,q,u) for h in range(1,rank) for q in range(1,sum(t[h:])+1)
                    for u,z in moves(t,h,q,2)}
        v={t}
        while a:
            j=min(a)
            if j not in piv:
                piv[j]=a,v
                break
            a^=piv[j][0]
            v^=piv[j][1]
        if not a:ker.append(v)
    return len(cols),ker




def fast(m,r,rank):
    def recur(i,n,w):
        if i==0:
            if not w:yield (n,)
        else:
            for j in range(max(0,w-n*(i-1)),min(n,w//i)+1):
                for z in recur(i-1,n-j,w-i*j):yield z+(j,)
    return list(recur(rank-1,m,r))


def equations(v):
    if not v:return set()
    t=next(iter(v))
    return {(h,q,u) for h in range(1,len(t)) for q in range(1,sum(t)+1)
            for u in pure(v,h,q)}


def dimL(s,r,n,first=False):
    # Solve the small L_n lifting system with both unknowns, subtract
    # kernel of projection. No extension assumptions on basis elements.
    if s<0 or r<0:return 0
    piv={}
    img=0
    for src in [False,True]:
        for t in fast(s,r+int(not src),n):
            eq={(src,h,q,u) for h,q,u in equations({t}) if src or not first or q==1}
            if src:
                eq^={(False,1,1,t)}
                for h in range(1,n+1):
                    eq^={(False,h,1,u) for u in raise_dp(lower({t},n-1),n-h)}
            while eq:
                j=min(eq)
                if j not in piv:
                    piv[j]=eq
                    break
                eq^=piv[j]
            if src and not eq:img+=1
    return img


def dimI(s,r,n):
    if min(s,r)<0:return 0
    return len(basis(s,r,n)[1])


def frame(V,H):
    B=lower(V,4)
    return (inflate("101100",V)|inflate("110010",V)|inflate("110111",B)
            |inflate("111002",B)|inflate("111103",lower(B,4))
            |inflate("111000",H)|inflate("111101",lower(V,3)^lower(H,4)))


def raising(V):
    out=set()
    if V:
        for i in range(0,len(next(iter(V)))-1,2):
            out^=raise_dp(lower(V,i),i+1)
    return out


def strict(V):
    # H' with (U-1)H'=t_1 V, for admissible even-degree sources.
    if not V:return set()
    r=wt(next(iter(V)))
    if r%2==0:
        F={tuple(x//2 for x in t) for t in V}
        check(V==inflate("11110",F))
        return inflate("11101",F)
    K={tuple(x//2 for x in t[:4]) for t in V if t[4]==0}
    check(V==inflate('11000',K)|inflate('11101',lower(K,3)))
    return inflate('10100',K)|inflate('11011',lower(K,3))


def corrected(V):
    if not V:return set()
    return raising(V) if sum(next(iter(V)))%2 else raising(V)^strict(V)


def predicted(s,r):
    if min(s,r)<0:return []
    if s%2:return basis(s,r,5)[1]
    if not r%2:
        if s<4 or r<6:return []
        return [inflate('11110',F) for F in basis((s-4)//2,(r-6)//2,5)[1]]
    if s<2:return []
    return [inflate('11000',K)|inflate('11101',lower(K,3)) for K in basis((s-2)//2,(r-1)//2,4)[1]]


def expected(V):
    out={(1,1,t) for t in V}
    for h in range(1,6):
        out^={(h,1,t) for t in raise_dp(lower(V,4),5-h)}
    return out


def hits(v):
    return {(s,tag(t)) for s in set(map(tag,v)) for t in pure({w for w in v if tag(w)==s},1,2)
            if tag(t)!=s}


def graph_and_order_one():
    live=states()
    labels=sorted({tag(t) for t in live if sum(t)%2 and wt(t)%2})
    check(labels=="101100 110010 110111 111000 111002 111101 111103".split())
    graph={(s,h,b,y) for s,h,b,y in edges(live) if s in labels}
    expect={('101100',1,(0,1,1,0,0),'111000'),
            ('110111',1,(0,0,1,1,0),'111101')}
    for h in range(1,6):
        for s,y in [('111002','111000'),('111103','111101')]:
            expect.add((s,h,(0,)*(5-h)+(2,),y))
    check(graph==expect)
    directed={(s,y) for s,h,b,y in graph}
    check(len(directed)==4 and not ({s for s,y in directed}&{y for s,y in directed}))
    print('odd labels',labels,'patterns',len(graph),'arrows',sorted(directed))
    rows=defaultdict(set)
    for s in labels:
        for h in range(1,6):
            for i in range(h,6):
                t=list(map(int,s))
                if t[i-h]%2:continue
                t[i-h]+=1
                if i==5 and not t[5]:continue
                source=s+(':'+str(i) if i<5 and t[i]==0 else '')
                t[i]=(t[i]-1)%2 if i<5 else t[i]-1
                rows[h,''.join(map(str,t))].add(source)
    for k,v in sorted(rows.items()):print('order-one row',k,*sorted(v))
    check(len(rows)==7)
    return directed


def operators():
    count=0
    for s in range(6):
        for t in words(s,5):
            for V,H in (({t},set()),(set(),{t})):
                v=frame(V,H)
                for h in range(1,6):
                    for q in range(1,2*s+4):
                        z=set()
                        if q%2==0:
                            Q=q//2
                            a=pure(V,h,Q)
                            b=pure(H,h,Q)^raise_dp(pure(lower(V,4),h,Q-1),5-h)
                            if h==1:b^=pure(V,h,Q-1)
                            z=frame(a,b)
                        check(pure(v,h,q)==z,s,t,h,q)
                        count+=1
    print("frame coefficient tests",count)


def independent_five():
    tests=admit=reject=0
    for s in range(11):
        for r in range(4*s+1):
            pr=predicted(s,r)
            check(len(pr)==dimL(s,r,5)==dimL(s,r,5,True),s,r,len(pr))
            tests+=1
            k=basis(s,r,5)[1]
            admit+=len(pr)
            reject+=len(k)-len(pr)
            for V in k:
                target=expected(V)
                if not s%2:target^={(1,1,t) for t in V}
                check(equations(raising(V))==target,s,r,V)
            for V in pr:
                H=corrected(V)
                check(not equations(V) and equations(H)==expected(V),s,r,V,H)
    print("GL5 image sectors",tests,"dimensions summed",admit,"codimensions summed",reject)


def independent_six():
    tests=count=dim=0
    for m in range(1,13,2):
        s=(m-3)//2
        for r in range(1,5*m+1,2):
            R=(r-5)//2
            n,k=basis(m,r)
            model=[frame(V,corrected(V)) for V in predicted(s,R)]
            if s>=0 and R+1>=0:
                for H in basis(s,R+1,5)[1]:
                    model.append(frame(set(),H))
            check(len(k)==len(model),m,r,len(k),len(model))
            piv={}
            for v in model+k:
                x=v
                while x:
                    i=min(x)
                    if i not in piv:
                        piv[i]=x
                        break
                    x=x^piv[i]
            check(len(piv)==len(model),m,r)
            for v in model:check(not defects(v))
            tests+=1
            count+=n
            dim+=len(k)
    print("direct GL6 weight sectors",tests,"columns",count,"kernel dimensions summed",dim)


def controls(directed):
    # Check a nonzero boundary obstruction to a first-order lift.
    V={(1,3,0,0,0),(2,1,1,0,0),(3,0,0,1,0)}
    check(not defects(V) and dimL(4,3,5,True)==0)
    G={(2,1,0,1,0),(0,4,0,0,0)}
    check(pure(G,1,1)==V and pure(G,3,1)=={(3,1,0,0,0)})
    check(all(not pure(G,h,1) for h in (2,4)))
    U={(1,1,0,0,0)}
    Hbad={(0,2,0,0,0)}
    check(not defects(U))
    check({j for j in equations(Hbad) if j[1]==1}==expected(U))
    check(pure(Hbad,1,2)=={(2,0,0,0,0)})
    check(equations({(1,0,1,0,0)})==expected(U))
    check(dimI(4,3,5)==1 and dimI(4,4,5)==0)
    n,k=basis(11,11,6)
    check(not k)
    print("rejected source (4,3), GL6 (11,11) rank",n,"of",n)

    # The two distinct strict-lift labels have equal extra X2 contributions.
    K={(1,1,1,1)}
    V=inflate("11000",K)|inflate("11101",lower(K,3))
    G0=inflate("10100",K)
    G1=inflate("11011",lower(K,3))
    check(not defects(V))
    check(pure(G0,1,2)==pure(G1,1,2)=={(3,3,3,1,0)})
    check(defects(G0^G1)=={(t,(1,0,0,0)) for t in V})
    H=corrected(V)
    check(H=={(3,2,3,2,0),(3,3,1,3,0)})
    check(not defects(frame(V,H)))
    print("strict pair X2 cancellation and full corrected lift",sorted(H))

    # Arbitrary algebraic parameters, independent of the pure-curve tests.
    V={(3,3,3,0,2),(3,3,2,2,1),(3,2,3,3,0)}
    H=raising(V)
    check(not defects(V) and equations(H)==expected(V))
    w=frame(V,H)
    check(not defects(w) and len(w)==16)
    check(all(sum(t)==25 and wt(t)==39 for t in w))
    check(hits(w)==directed)
    print("all four arrows active at X2 on one (25,39) invariant",sorted(w))


if __name__=="__main__":
    edges11=graph_and_order_one()
    controls(edges11)
    operators()
    independent_five()
    independent_six()
    print("PASS")
```
