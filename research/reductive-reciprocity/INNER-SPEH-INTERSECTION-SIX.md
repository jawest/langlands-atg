# Degree five at $t=-1$: reproducible integral intersection test

**Conditional research note.** In the [four-entry case](INNER-SPEH-INTERSECTION-NINE.md) the integral intersection acquired a finite layer of degree nine; with [five entries](INNER-SPEH-INTERSECTION-FIVE.md) it disappeared. For six entries the possible obstruction returns to the trace-free coordinates. Two tame actions leave just one direction missing from the calculated span. Subtracting two scalar transports supplies it, without needing the higher scalar digits.

## 1. The field statement

Use [the kernel-field notation](INNER-SPEH-KERNEL-FIELDS.md) and [the integral intersection argument](INNER-SPEH-INTERSECTION-BOUND.md) with the signed maximal tower, $t=-1$, $d=5$. Write $K_A,K_S$ for the exceptional fields and $K_0$ for the common-coordinate field.

| Field | Omitted coordinates | Rank |
|---|---|---:|
| $K_A$ | $Z_5$ | 17 |
| $K_S$ | $Z_2,Z_4,u_3,u_5$ | 12 |
| $K_0$ | $Z_2,Z_4,Z_5,u_3,u_5$ | 9 |
| $K_{\rm gen}$ | None | 20 |

Under the stated inputs,
$$
 \boxed{K_A\cap K_S=K_0,\qquad K_AK_S=K_{\rm gen}.}
 \tag{1}
$$

The proof must exhibit actual pure degree-five image elements at the maximum possible depth allowed by the common-coordinate kernel. Rational generation alone will not establish this.

## 2. The repeated-root integral algebra

Put
$$
 D=X-Y,\quad S_{\rm pol}=X+Y,\quad
 a_h=X^h-Y^h,\quad b_h=(X-Y)(X^{h-1}-Y^{h-1}).
$$
The annihilator ideal for the list spaces at $t=-1$ is
$$
                              (D S_{\rm pol}^2).
 \tag{2}
$$
All computations below use this quotient through total degree five.

For products containing a factor $D$, set $X=v+s,\ Y=-v+s$ and calculate modulo $s^2$. Then
$$
 a_j=
 \begin{cases}
 2v^j,&j\text{ odd},\\
 2jv^{j-1}s,&j\text{ even}.
 \end{cases}
$$
In particular
$$
 \frac{X^k+Y^k}{2}a_j=c_{kj}a_{k+j},
 \qquad
 c_{kj}=
 \begin{cases}
 1&k\text{ even},\ j\text{ odd},\\
 0&k\text{ odd},\ j\text{ even},\\
 j/(k+j)&k,j\text{ even},\\
 k/(k+j)&k,j\text{ odd}.
 \end{cases}
 \tag{3}
$$
Every denominator occurring in the last two rows through degree five is a unit at three.

The scalar products needed below are
$$
 \begin{aligned}
 b_2a_1&=4a_3,& b_2a_2&=2a_4,& b_2a_3&=4a_5,\\
 b_3a_1&=2a_4,& b_3a_2&=0,& b_4a_1&=4a_5 .
 \end{aligned}
 \tag{4}
$$
In particular the even-degree product $b_2a_2=2a_4$ contributes to the scalar transport.

## 3. Integral normalization and the dual-number test

Use the scaling $X\mapsto3X$ of [INNER-SPEH-PERIODIC-TESTS.md](INNER-SPEH-PERIODIC-TESTS.md), so the correction has the form $F=I+3P$. Make the wild-dihedral normalization at two.

For the universal extension cochain use
$$
 K=\tfrac12\mathrm{tr}H_{\tau_{17}},\qquad J=H/K,
$$
with $c(\tau_{17})=1$. Write the normalized cochain as
$$
 J_g=C_g I+3\sum_{i=1}^5 a_i T_{i,g},
$$
where $C_g$ has constant coefficient $c(g)$, and its positive terms are multiples of $b_i$.

The needed integral conclusions are
$$
 \begin{gathered}
 P_i,\ T_i,\ C_g\ \text{integral},\qquad
 \bar C_g=\bar c(g),\\
 \chi_g=\frac{K(\varepsilon(g)^2X,\varepsilon(g)^2Y)}{K(X,Y)}
                   \equiv1\pmod3,\\
 d\bar T_i=-\bar P_i\smile\bar c .
 \end{gathered}
 \tag{5}
$$
The last equality uses the universal coefficient of $a_i$ in the normalized cochain equation.

### 3.1. Why the dual numbers detect the base coefficients

Take the actual ring of dual numbers over the unramified integer ring:
$$
                   \mathcal O[\delta]/(\delta^2),
             \qquad Y=(-1+\delta)X.
$$
This is a characteristic-zero specialization at the repeated root. It is not a lift of the order-six parameter, which agrees with it only after reduction. The geometric list satisfies the repeated-root list equation identically. Its normalized cochain exists by linearity in the list coordinates, with the window identities of [INNER-SPEH-PERIODIC-GAUGES.md](INNER-SPEH-PERIODIC-GAUGES.md), lines 106–130.

For the homogeneous denominator test, the multiplier is
$$
 1-(-1+\delta)^i=
 \begin{cases}
 2-i\delta,&i\text{ odd},\\
 i\delta,&i\text{ even}.
 \end{cases}
$$
Thus for odd degrees the multiplier is a unit. For degrees two and four its derivative is a unit on the **base-valued** correction coordinates.

This is exactly the distinction addressed by [INNER-SPEH-PERIODIC-GAUGES.md](INNER-SPEH-PERIODIC-GAUGES.md), lines 271–283. It is legitimate here because the tower, the chosen integral base and the two homogeneous directions are defined over the original unramified field. We are not attempting to cancel $\delta$ on an arbitrary dual-number-valued unknown.

For degree $d$ the homogeneous two-by-two determinant is $1+d^2$ in characteristic three. It is nonzero for every integer $d$. The scaled-adjoint denominator argument therefore applies through degree five.

For recovering the universal scalar and trace-free coordinates, one must additionally check the integral factors of the basis polynomials:
$$
 \begin{aligned}
 a_i(1,r)&=1-r^i,\\
 b_i(1,r)&=(1-r)(1-r^{i-1}).
 \end{aligned}
$$
At $r=-1+\delta$ the even $a_i$ have unit $\delta$-coefficients for $i=2,4$. The odd $b_i$ have unit $\delta$-coefficients for $i=3,5$. The remaining respective constant coefficients are units.

More precisely the determinants of the two columns $(a_i(1,r),b_i(1,r))$ in the basis $(1,\delta)$ are $-8,8,-16,16$ at degrees two through five. Thus the dual-number calculation loses no factor of three. Division by $K$ preserves the vanishing of positive-degree functionals on constants, and the scalar part is symmetric by reversal. The normalized cochain law therefore recovers (5) coefficientwise. The argument uses only free rank-two scalar extension of the comparison, not a change of the base field of the deformation. This argument does not extend automatically to degree six.

### 3.2. Wild normalization and representatives

There are two distinct issues.

First, normalize the parity deformation and primitive together. If $G=I+3A$ is an integral scaled comparison gauge, then the leading residual transformations are
$$
 \bar P^{\,\rm new}=\bar P+d\bar A,\qquad
 \bar T_i^{\,\rm new}=\bar T_i-\bar A_i\bar c .
$$
These are precisely the universal forms of the gauge calculation in [INNER-SPEH-PERIODIC-TESTS.md](INNER-SPEH-PERIODIC-TESTS.md), lines 94–114. Inductively the wild gauge can be made with the scaled coefficients integral by averaging the pro-two action degree by degree.

After making this normalization, the residual cocycles $\bar P_i$ vanish on wild inertia. If two linear combinations of these even cochains have equal residual cohomology classes, their difference is a coboundary zero on wild inertia. The zero-cochain must centralize the dihedral plane and is trace-free, hence zero. Thus the signed class relations become actual cochain relations in this gauge. The normalized odd-twist injection at three then gives the corresponding relations for $\bar T_i$.

This is the same reasoning as [INNER-SPEH-INTERSECTION-NINE.md](INNER-SPEH-INTERSECTION-NINE.md), lines 140–181. The extra higher-degree terms obey the scaled induction rather than an assumption about integral representatives chosen independently.

Second, changing the wild gauge changes the scalar normalization $K$. The appropriate comparison is
$$
 \frac{K^{\rm new}}{K}
    =\tfrac12\mathrm{tr}
       \big(G(X)^{-1}J_{\tau_{17}}G(Y)\big).
$$
Once the normalized coefficients are integral, the scalar change is in $9\mathcal O$: the linear trace-free contributions vanish and the remaining terms have two factors of three. The determinant-one scalar correction has the same divisibility. Consequently this adjustment preserves (5) and the first residual multiplier.

The initial normalization by $K$ itself needs no integral inverse assertion about the original unnormalized cochain. As a rational polynomial change it is triangular. It preserves both omitted subspaces because $b_3a_2=0$, a degree-five term cannot feed a lower degree, and multiplication by a scalar preserves the trace-free and scalar matrix types. Thus it preserves all the kernel and intersection questions here.

## 4. Residual local data and the five generating rows

Use the notation of the periodic note,
$$
 \begin{aligned}
 m&=a-x/a,& n&=a+x/a,& h&=-Da/a,\\
 l&=b-x/b,& k&=b+x/b,& j&=-Db/b,
 \end{aligned}
$$
where $D=x\,d/dx$ in this display.

Applying the two scalar recurrences to $r=-1+\delta$ determines
$$
                a=1-x-x^3,\qquad b=1-x^2+x^3
                    \pmod{(3,x^6)} .
 \tag{6}
$$
In degrees three, four and five the unique coefficient pairs are respectively
$$
                        (2,1),\quad(0,0),\quad(0,0).
$$
The six resulting series, listing degrees one through five, are
$$
\begin{array}{c|rrrrr}
m&1&-1&1&1&0\\
n&0&1&0&-1&0\\
h&1&1&1&-1&0\\
l&-1&-1&0&1&-1\\
k&1&-1&-1&-1&1\\
j&0&-1&0&-1&1.
\end{array}
 \tag{7}
$$
With $\Delta f=f(x)-f(rx)$ and $\Sigma f=f(x)+f(rx)$, the two equations used here are
$$
 \Delta j+\Sigma k\,\Delta m-\Sigma l\,\Delta h=0,\qquad
 D\Delta k+F\Delta k+\Delta h+\Sigma n\,\Delta l=0,
 \qquad F=\Delta l\,\Delta m-\Delta k\,\Delta h.
$$
The multiplier polynomial at $r=-1$ is
$$
                           F=x^2-x^4.
 \tag{8}
$$

Write the rational dihedral axes as in the reviewed graph:
$$
 S=iS_0,\qquad J=iR,\qquad H=RS_0.
$$
The signed local coordinates in [INNER-SPEH-PERIODIC-TESTS.md](INNER-SPEH-PERIODIC-TESTS.md), lines 352–376, give
$$
               (m,-l),\qquad (-n,-n),\qquad(-h,k)
 \tag{9}
$$
in the rational bases on $S,H,J$.

There is a useful way to derive the rows directly in local matrix notation. At five the positive correction on tame inertia has
$$
                  \bar P(\tau_5)=(m-1)S-(n-1)H.
$$
Its diagonal Frobenius correction is $h J$. At seventeen the positive tame correction is
$$
                  \bar P(\tau_{17})=-(l-1)S-(k-1)J.
$$
These give the following actual projected vectors:
$$
\begin{array}{c|c|c|rrrrr}
\text{label}&\text{axis}&\text{reading}&1&2&3&4&5\\ \hline
s&S&\tau_5&1&-1&1&1&0\\
t&S&\tau_{17}&1&1&0&-1&1\\
u&J&\Phi_5&1&1&1&-1&0\\
v&J&\tau_{17}&-1&1&1&1&-1\\
w&H&\tau_5&0&-1&0&1&0.
\end{array}
 \tag{10}
$$

Here $i$ in the axis definitions denotes a square root of $-1$, not a degree index. The reversal of the signs on the formal $J$-axis Kummer coordinates in (9) to the evaluation rows $u,v$ in (10) is deliberate. The signed valuation of the second rotation-axis Kummer generator at seventeen is $-1$, and the Frobenius convention at five gives $h$. The local formulas above avoid relying on implicit identifications of valuation and Kummer-basis coordinates.

Conjugate the scalar projection of a simultaneous-image element with $c=1$, then take the indicated dihedral axis projection. Equation (5) shows that its residual trace-free readings are exactly these rows, up to the common residual cyclotomic factor, which is an integral unit. In particular $u$ can be obtained using Frobenius, but the cross-axis transport calculation below will never need the derivative of the seed at Frobenius.

These rows also give an upper bound for the residual image, through the cochain comparison in §3.2. In the common-coordinate kernel $M$ the first and third degrees vanish. The $S$ and $J$ pairs have minors $-1$ and $2$ in those two degrees, respectively. On the $H$-axis the fifth reading is already zero. Consequently
$$
                              T_5(M)\subseteq3\mathfrak s_{\mathbf Z_3}.
 \tag{11}
$$

## 5. The signed cross-axis calculation

### 5.1. Bracket factors

With the specified matrices,
$$
 R=\begin{pmatrix}0&-1\\1&0\end{pmatrix},\qquad
 S_0=\begin{pmatrix}1&0\\0&-1\end{pmatrix},\qquad i^2=-1,
$$
direct multiplication gives
$$
                [S,J]=2H,\qquad [J,H]=-2S,\qquad [H,S]=2J.
 \tag{12}
$$
All reversed brackets have the opposite sign.

The seed tame logarithms, divided by three and reduced modulo three, are
$$
                       T_5=S-H,\qquad T_{17}=-S-J.
$$
Thus the projected seed derivatives $L_A$, in the labels (10), are
$$
                       L_s=1,\quad L_t=-1,\quad
                       L_v=-1,\quad L_w=-1.
 \tag{13}
$$
There is no $L_u$ in this calculation.

### 5.2. Derivation of the divided rows

Take an actual projected trace-free lattice element with coordinates $B_1,\ldots,B_5$ on one axis, and conjugate by the indicated tame element on a different axis. Project to the third axis.

Since the tame seed is the identity modulo three and the original element is supported on a different axis, the resulting trace-free coordinates are divisible by three. After dividing them by three and reducing, the seed contributes the commutator
$$
                             L_A[A,B]\,B_i.
$$
The parity deformation contributes
$$
             [A,B]\,A_k B_j\,\frac{X^k+Y^k}{2}a_j
$$
for $k+j=i$. Indeed the trace-free projection of the left and right products uses $AB=[A,B]/2$ and $BA=-[A,B]/2$ for different axes. This is why the bracket coefficient multiplies the **entire** row, including the seed derivative.

Tame inertia has cyclotomic value one, so its multiplier $\chi$ is exactly one. No substitution derivative or hidden scalar adjustment enters these cross-axis rows.

Writing $[A,B]=f_{AB}C$ in the target axis, the resulting formula is therefore
$$
 \boxed{
 \mathcal B(A,B)_i
    =f_{AB}\left(
       L_A B_i+\sum_{k=1}^{i-1}
                    c_{k,i-k} A_k B_{i-k}\right).
 }
 \tag{14}
$$
Here the $A_k$ are the deformation coordinates in the appropriate tame row from (10).

For example $v,w$ act on $J,H$ respectively and have target $S$. We have $f_{JH}=-2$, $L_v=-1$, and $B=w$. The second component is $(-2)(-1)(-1)=1\bmod3$. In degree four the seed term is $-1$, and the degree-two deformation term is $1\cdot(-1)/2=1\bmod3$, so the fourth component vanishes. The complete row is $(0,1,0,0,0)$.

Doing the same computation for every available tame direction and input gives these matrices. Each row is an actual divided lattice element, and each original row of (10) is included in the divided span by first multiplying it by three.

**Target $S$**

$$
\begin{array}{c|rrrrr}
s&1&-1&1&1&0\\
t&1&1&0&-1&1\\
vw&0&1&0&0&0\\
wu&1&1&-1&1&0\\
wv&-1&1&0&0&1
\end{array}
$$

**Target $J$**

$$
\begin{array}{c|rrrrr}
u&1&1&1&-1&0\\
v&-1&1&1&1&-1\\
sw&0&-1&0&0&0\\
tw&0&1&0&0&0\\
ws&1&-1&-1&-1&0\\
wt&1&1&1&1&0
\end{array}
$$

**Target $H$**

$$
\begin{array}{c|rrrrr}
w&0&-1&0&1&0\\
su&-1&0&0&-1&0\\
sv&1&1&1&0&0\\
tu&1&-1&0&-1&0\\
tv&-1&0&-1&1&0\\
vs&-1&-1&0&-1&-1\\
vt&-1&0&1&0&0
\end{array}
$$

The ranks over $\mathbf F_3$ are $4,5,5$. The entire $S$-matrix satisfies
$$
                           \phi(x)=x_5-x_4+x_1=0.
 \tag{15}
$$
Thus one additional $S$-row outside this hyperplane is sufficient.

## 6. Removing both unknown scalar coefficients

Choose a scalar projected lattice element $v_0$ with $c(v_0)=1$. Let $g=\Phi_5$, and form the actual scalar lattice element
$$
                  w_0=e\big(gv_0-\varepsilon(g)v_0\big),
$$
where $e$ is the dihedral averaging idempotent.

Its constant coordinate is zero. All positive scalar coordinates are divisible by three. To compute the first divided coordinate, observe that the positive scalar coordinates of $v_0$ are already zero modulo three by (5). Their substitution difference is therefore divisible by nine. Matrix contributions in scalar projection are likewise divisible by nine. Thus the degree-two scalar coordinate of $w_0/3$ is given by the degree-two multiplier.

At $r=-1$, the recurrence gives $(\chi_5-1)/3=-F$, with $F_2=1$ in (8). The basis factor is $b_2(1,-1)=4$. The resulting degree-two coordinate is a unit. Rescale $w_0$ by an integral unit, retaining it in the lattice, so that the divided degree-two coordinate is one modulo three.

Allow the degree-three and degree-four scalar coordinates of $w_0/3$ to be completely unknown:
$$
                w_0/3=b_2+\alpha' b_3+\beta' b_4+\cdots\bmod3.
$$
This avoids any reliance on a separate claim that the degree-three scalar coefficient vanishes at this precision.

Conjugating $w_0$ by the two tame elements and projecting to $S$ gives actual trace-free elements divisible by three. After division in the trace-free coordinates their rows have the form
$$
              (0,0,p,2q+\alpha p,r+\beta p),
$$
where $p,q,r$ are the first three entries of $s$ or $t$, respectively. This follows from (4). In particular the degree-three scalar against the degree-two trace-free input contributes zero because $b_3a_2=0$.

The unknown constants $\alpha,\beta$ are common to the two rows because the same $w_0$ was used and both elements are tame.

Since the first entries of $s,t$ are both one, their difference is
$$
 \begin{aligned}
 &(0,0,1,-2+\alpha,1+\beta)
     -(0,0,1,2+\alpha,\beta)\\
 &\hspace{35mm}=(0,0,0,-1,1)\pmod3.
 \end{aligned}
$$
Hence
$$
                         \boxed{\phi(0,0,0,-1,1)=2\ne0.}
 \tag{16}
$$
There is no dependence on the unspecified degree-three or degree-four scalar reading.

This is a stronger and safer scalar test than choosing a particular value of the fourth coefficient by comparing $F_4$ with a specialized polynomial basis.

## 7. From divided spans to exact intersection

For each trace-free axis $i$, let $\Lambda_i\subseteq\mathbf Z_3^5$ be the corresponding projected compact image in the normalized coordinates.

Consider the submodule
$$
                \Lambda_i'=\{x\in\mathbf Z_3^5:3x\in\Lambda_i\}.
$$
The preceding calculations show that its mod-three reduction contains all the rows of its respective matrix, plus (16) on the $S$-axis. Indeed:

* the original residual rows arise from actual lattice elements, which can be multiplied by three;
* the cross-axis rows arise from actual elements divisible by three;
* the scalar difference arises from actual elements divisible by three.

The three reductions have full rank. Nakayama therefore gives
$$
                        3\mathbf Z_3^5\subseteq\Lambda_i
                          \qquad(i=S,J,H).
 \tag{17}
$$
This does not assume that $\Lambda_i$ is saturated.

In particular the actual image contains the entire pure degree-five lattice $3\mathfrak s_{\mathbf Z_3}$. By (11) this is also the entire degree-five projection of $M$.

For any element of $M$, subtract this pure degree-five element. The remainder lies in the other omission kernel. Scalar coordinates were separated integrally by the dihedral average, so the two omission kernels sum to all of $M$.

This proves (1), conditional on the arithmetic inputs.

## 8. What remains conditional

The arithmetic inputs to this proof should be named explicitly:

1. The signed seed, scalar normalization, lower localization and cubic readings underlying [INNER-SPEH-INTERSECTION-NINE.md](INNER-SPEH-INTERSECTION-NINE.md).
2. The integral globalization and divided tame transport statements of [INNER-SPEH-PERIODIC-GAUGES.md](INNER-SPEH-PERIODIC-GAUGES.md), applied over the actual dual-number coefficient ring through degree five.
3. The signed scalar recurrence of [INNER-SPEH-PERIODIC-TESTS.md](INNER-SPEH-PERIODIC-TESTS.md), including its normalization at two, three and seventeen.
4. The rational descent and simultaneous-coordinate formalism for the maximal $t=-1$ tower.

The dual-number argument in §3 explains the extension of the denominator test to this setting. It does not independently reprove the underlying global arithmetic localization theorems.

There is no dependence on the exact degree-four field intersection, a saturated lattice, a sign symmetry of the tower, or a guessed higher scalar primitive.

The finite check does not imply a parity law or a result in degree six. There $1-(-1+\delta)^6=6\delta$ is zero after reduction, so the same argument no longer detects a base-valued input.

## 9. Reproducible finite check

Save the following as `intersection5.py` and run `python3 intersection5.py`. With the signed first and second choices as inputs it checks the recurrence through degree five, the five evaluation rows, the divided ranks and all nine pairs of scalar ambiguities. It does not prove the underlying arithmetic. Comparing evaluations at −1 and 2 modulo nine recovers the derivative at −1 modulo three. As a cross-check the full dual-number multiplier polynomial is $b_2-b_4+b_5$ after reduction; only its degree-two term is needed here.

~~~python
from itertools import product
if not __debug__:
    raise SystemExit("Run with assertions enabled.")

I = range(6)


# Truncated one-variable arithmetic mod 9.
def v(f):
    return [f(i) % 9 for i in I]


def add(*A):
    return v(lambda i: sum(a[i] for a in A))


def mul(a, b):
    return v(lambda i: sum(a[j] * b[i-j] for j in range(i+1)))


def neg(a):
    return v(lambda i: -a[i])


def D(a):
    return v(lambda i: i * a[i])


def local(a):
    # m, n, h or l, k, j.
    u = [1]
    for i in range(1, 6):
        u.append(-sum(a[j] * u[i-j] for j in range(1, i+1)) % 9)
    x = [0] + u[:5]
    return add(a, neg(x)), add(a, x), neg(mul(D(a), u))


def eq(a, b, r):
    m, n, h = local(a)
    l, k, j = local(b)

    def d(f):
        return v(lambda i: (1-r**i) * f[i])

    def s(f):
        return v(lambda i: (1+r**i) * f[i])

    F = add(mul(d(l), d(m)), neg(mul(d(k), d(h))))

    return (
        add(d(j), mul(s(k), d(m)), neg(mul(s(l), d(h)))),
        add(D(d(k)), mul(F, d(k)), d(h), mul(s(n), d(l))),
        F,
    )


# Corrected signed first and second local choices.
a = [1, -1, 0, 0, 0, 0]
b = [1, 0, -1, 0, 0, 0]

for i in (3, 4, 5):
    good = []
    for a[i], b[i] in product(range(3), repeat=2):
        lo, hi = eq(a, b, -1), eq(a, b, 2)
        # Constant and first derivative, both modulo 3.
        if all(lo[j][i] % 3 == 0 and hi[j][i] == lo[j][i]
               for j in (0, 1)):
            good.append((a[i], b[i]))
    print(i, good)
    (a[i], b[i]), = good


# Balanced representatives of F_3.
def row(A):
    return tuple((x+1) % 3 - 1 for x in A)


def r(A):
    return row(A[1:])


m, n, h, l, k, j = local(a) + local(b)
series = [r(f) for f in (m, n, h, l, k, j, eq(a, b, -1)[2])]
print("series", series)

# Check the dual-number multiplier through degree five: b2 - b4 + b5.
for z in (-1, 2):
    inputs = eq(a,b,z)
    assert not any(x % 3 for f in inputs[:2] for x in f)
    Fz = inputs[2]
    expected = [0, 0, (1-z)**2, 0, -(1-z)*(1-z**3), (1-z)*(1-z**4)]
    diffs = [(x-y) % 9 for x, y in zip(Fz,expected)]
    if z == -1:
        assert all(t % 3 == 0 for t in diffs)
        base_diffs = diffs
    else:
        assert diffs == base_diffs

assert series[-2:] == [(0, -1, 0, -1, 1), (0, 1, 0, -1, 0)]
assert r(a) == (-1, 0, -1, 0, 0)
assert r(b) == (0, -1, 1, 0, 0)

# Actual residual evaluation rows from the signed local axes.
P = dict(s=r(m), t=r(neg(l)), u=r(h),
         v=r(neg(k)), w=r(neg(n)))
print("axes", P)

assert P == dict(
    s=(1, -1, 1, 1, 0),
    t=(1, 1, 0, -1, 1),
    u=(1, 1, 1, -1, 0),
    v=(-1, 1, 1, 1, -1),
    w=(0, -1, 0, 1, 0),
)

axis = dict(s="S", t="S", u="J", v="J", w="H")

# Only the four tame axis components are used as operators.
# T_5 = S-H and T_17 = -S-J.
L = dict(s=1, t=-1, v=-1, w=-1)

# [S,J]=2H, [J,H]=-2S, [H,S]=2J.
br = {"SJ": 2, "JH": -2, "HS": 2}
br.update({key[::-1]: -x for key, x in list(br.items())})


def coef(k, j):
    # (X^k+Y^k)*a_j/2 divided by a_(k+j)
    # in the repeated-root quotient.
    h = k+j
    if h % 2:
        return int(k % 2 == 0)
    return (k if k % 2 else j) * pow(h, -1, 3)


def cross(a, b):
    A, B = P[a], P[b]
    f = br[axis[a] + axis[b]]
    return row(
        f * (L[a] * B[i-1]
             + sum(A[k-1] * B[i-k-1] * coef(k, i-k)
                   for k in range(1, i)))
        for i in range(1, 6)
    )


def rank(M):
    M = list(M)
    count = 0
    for i in range(5):
        T = next((r for r in M if r[i]), None)
        if T:
            M.remove(T)
            count += 1
            # A nonzero pivot in F_3 is its own inverse.
            M = [
                row(x-y*R[i]*T[i] for x, y in zip(R, T))
                for R in M
            ]
    return count


def scalar(a, alpha, beta):
    p, q, r, _, _ = P[a]
    return row([0, 0, p, 2*q + alpha*p, r + beta*p])


def phi(R):
    return (R[4] - R[3] + R[0]) % 3


for i, keys in [("S", "st"), ("J", "uv"), ("H", "w")]:
    M = [P[k] for k in keys]

    for A, B in product(L, P):
        if len({axis[A], axis[B], i}) == 3:
            C = cross(A, B)
            print(i, A+B, C)
            M.append(C)

    print(i, rank(M))
    assert rank(M) == (4 if i == "S" else 5)

    if i == "S":
        assert all(phi(R) == 0 for R in M)

        # Test every possible pair of unknown scalar coefficients.
        for alpha, beta in product(range(3), repeat=2):
            R = row(
                x-y for x, y in zip(
                    scalar("s", alpha, beta),
                    scalar("t", alpha, beta)
                )
            )
            assert R == (0, 0, 0, -1, 1)
            assert phi(R) == 2
            assert rank(M + [R]) == 5

print("PASS")
~~~
