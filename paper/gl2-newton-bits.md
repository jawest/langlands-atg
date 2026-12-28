# Every higher binary digit on one marked split GL₂ point lattice

Index bits from zero. This extends the [modulus-sixteen comparison](gl2-mod16.md). Fix $k\ge2$, $d=2^{k-2}$. Write $\epsilon_k(q)=\lfloor q/2^k\rfloor\bmod2$. We use a fixed primitive tame generator and compatible arithmetic lift. A **marked coefficient** means the evaluation of a fixed geometric linear functional on Frobenius applied to a fixed geometric Hom vector, in a basis specified before testing $q$.

**Result.** With $4d$ standard legs there is a flat integral point modification of multiplicity $d+2$ for which one marked coefficient is $\epsilon_k(q)$ for every odd base cardinality. Every center and both markings depend only on $k$. No auxiliary Weil system is used. Multiplicity $d+2$ is minimal for a universal literal bit in the fixed eigenweight-lattice model below. For merely separating pairs with common lower bits, the exact worst-case minimum in that model is $d+1$.

## Point columns

Use the alternating point construction recalled in the appendix. Take $j=2d$ alternating pairs, determinant point product $Z$ inside $X=J^{\star 4d}$ and geometric inclusion $z$. Write $N=m_J-1$ for monodromy minus identity. The columns
$$
 z_i=N_1 N_3\cdots N_{2i-1} z,\qquad 0\le i\le 2d
$$
have arithmetic transport $F(z_i)=q^i z_i$ relative to $Z$. The empty product is $z$. In the projected word test they have disjoint supports $(ee)^i(ve-ev)^{\otimes(2d-i)}$ with tensor concatenation understood. They span a saturated sum of integral copies of $Z$. Indeed the reduced source is a sum of point simples, and any kernel would be detected by exact regular projection. A nonzero integral relation could be divided by its common power of two by flatness of the target and then reduced, impossible. The quotient is flat by the snake lemma.

Use the columns $z_0,z_2,\ldots,z_{2d}$ and $u=z_1$ as the ambient point space $S$. Its relative transport is $D(q)=\operatorname{diag}(1,q^2,\ldots,q^{2d},q)$. An integral multiplicity lattice here is an actual subobject of the point sum. Our Hom will be from $\Pi\bar Z$ to the reduction and projection of the modified lattice. Equivalently the source is the actual monodromy kernel line to power $4d$ via $z_{2d}$ after reduction.

## Finite differences and the same centers for all odd q

Put $s_q=(q^2-1)/8$. For nonnegative integers $x$ take the geometric columns
$$
 v(x)=u+\sum_{i=0}^d (1+8x)^i z_{2i},\quad
 b_j=\Delta^j v(0)\quad(0\le j\le d),\qquad b_*=2u
$$
where $\Delta v(x)=v(x+1)-v(x)$. Let $\Lambda$ be their integral span. Newton expansion gives $v(x)=\sum_{j=0}^d\binom{x}{j}b_j$, and the exact signed identity
$$
 D(q)v(x)=v(s_q+q^2x)+(q-1)u
$$
proves stability. Indeed all differences of the right side at zero belong to $\Lambda$, and $D(q)b_*=qb_*$. The determinant is odd, so the inclusion is equality. The first column in this basis is
$$
 F(b_0)=\sum_{j=0}^d\binom{s_q}{j}b_j+\frac{q-1}{2}b_* .                 \tag{1}
$$
All coefficients concern the reduction **of** the new lattice, not its image in the reduction of $S$.

To exhibit the successive inverse images, the entry at $z_{2i}$ of $b_j$ is $\Delta^j(1+8x)^i|_{x=0}$. It vanishes for $i<j$, is $8^j j!$ for $i=j$, and is divisible by $8^j j!$ for $i>j$ by expanding in powers of $x$ and using $\Delta^j x^l|_0=j!\,{l\brace j}$. Hence $f_j=b_j/(8^j j!)$ and $f_*=u$ form a unimodular basis. Put $e_j=3j+v_2(j!)$ and $e_*=1$. Then
$$
 S_t=\Lambda+2^t S=\bigoplus_i\mathcal O\,2^{\min(t,e_i)}f_i,
 \qquad 0\le t\le e_d=4d-1 .
$$
At each step take in $S_t$ the inverse image of the span of the basis columns with $e_i\le t$ modulo two, obtaining $S_{t+1}$. They are stable centers because both adjacent lattices are stable. This constructs $\Lambda$ integrally before regular projection. The depth is a construction cost, with no optimality assertion.

## A literal bit and a cheaper pair test

Choose the sign of odd $q$ so that the result is $1+4y$ in $\mathbf Z_2$. Then
$$
 s_q=y+2y^2,\qquad
 \epsilon_k(q)=\operatorname{bit}_{k-2}(y)+\frac{q-1}{2}\pmod2.
$$
Negating an odd number complements every bit above bit zero, since $-r=\mathord{\sim}(r-1)$ in two-adic digits. The map $y\mapsto y+2y^2$ is bijective modulo every power of two because it preserves valuations of differences. Let $G(s)$ be bit $k-2$ of this inverse modulo $2d$. Shifting $s$ by $d$ shifts the inverse by $d$ modulo $2d$, so $G(s+d)=G(s)+1$. Consequently $G(s)+\binom{s}{d}$ modulo two has period $d$ by the binary binomial formula. The functions $\binom{s}{j}$ for $0\le j<d$ modulo two form a basis of functions of period $d$ by triangularity on $0,\ldots,d-1$ and $(1+T)^d=1+T^d$. Thus
$$
 G(s)=\sum_{j=0}^d c_j\binom{s}{j}\pmod2,\qquad
 c_j=\Delta^j G(0),\qquad c_0=0,\ c_d=1.
$$
Apply the fixed functional $\lambda=b_*^\vee+\sum c_j b_j^\vee$ to (1). This gives exactly $\epsilon_k(q)$. Since $\lambda(b_0)=0$ and $\lambda(b_*)=1$, it is an off-diagonal matrix entry after a fixed basis change keeping $b_0$.

If one only asks that a common test separate any pair with $v_2(q-q')=k$, discard $u$ from $v$ and omit $b_*$. Then $v_2(s_q-s_{q'})=k-2$ since $v_2(q+q')=1$. Thus the $b_d$ coefficient of (1) flips. This is a relative test and need not equal the literal bit. For $k=3$ it uses three columns, as in the modulus-sixteen model.

**Modulus 32.** Now $d=4$. In the six-column construction the functional uses indices $1,3,4,*$. In order $0,1,2,3,4,*$ the reduced first columns are

| $q$ | column | bit 4 |
|---|---|---:|
| 3 | 110001 | 0 |
| 19 | 110011 | 1 |
| 5 | 111100 | 0 |
| 53 | 111110 | 1 |

## Optimality within fixed integral eigenweight lattices

Take a fixed full lattice of rank $r$ in a common rational space with actions $\operatorname{diag}(q^{i_1},\ldots,q^{i_r})$ for fixed integer weights. Require stability for all odd prime powers, and use fixed markings. The claim concerns the dimension of this multiplicity representation, not total legs or all possible geometric constructions.

Let $U$ be the reduced matrix at $5$. It is unipotent by its characteristic polynomial. As $v_2(5^d-1)=k$ by repeated squaring, the pair $5,5^{1+d}$ must be separated. If $r\le d$, then $U^d=1+(U-1)^d=1$. This proves the lower bound $d+1$ for pair detection. If $r=d+1$, separation forces a single Jordan block. Its cyclic vector lifts to an integral cyclic basis by the unit determinant test. Every commuting integral matrix is thus an integral polynomial in the matrix at $5$, by evaluating on the lifted cyclic vector. In particular this holds for the matrix at $3$. Evaluating rationally on the weight lines shows that all $3^{i_\ell}$ are equal modulo four since all $5^{i_\ell}$ are one modulo four. Hence all weights have the same parity.

Now powers of $5$ generate $1+4\mathbf Z_2$ topologically, since their orders modulo $2^s$ are $2^{s-2}$ for $s\ge3$. Approximate $-3$ by positive powers of $5$ to arbitrarily high precision. In the fixed lattice basis the reduced matrices eventually equal the reduction at $-3$ by continuity, even if the basis has denominators. That reduction equals the one at $3$ by common parity. But the literal bit at these positive powers eventually equals the bit at $-3$, opposite to the one at $3$. This excludes rank $d+1$ for a universal literal reading, even by arbitrary decoding of the whole marked reduced matrix.

**Scope.** These matrices are unipotent modulo two. The chosen entry is basis dependent. For $k\ge3$, $1+d$ is odd, so $U$ and $U^{1+d}$ have identical Jordan ranks although the requested bit changes. There is no unmarked Jordan-type claim. The integral point constructions use the same markings and centers throughout and no externally prescribed Frobenius system.

## Exact replay

Run the Python 3.9+ replay below with assertions enabled. It checks the signed full integral transport matrices, all odd residues through modulus 128, intermediate lattices for the small extension controls and the example above. The proof, rather than these finite checks, supplies the uniform result.

## Geometric input and references



In this appendix $k$ in coefficient-field notation means $\overline{\mathbf F}_2$ instead of the bit index, and $\mathcal O=\mathbf Z_2$. Write $J$ for the central sheaf of the shifted standard minuscule orbit, $m$ for nearby monodromy and $L=\ker(m-1:\Pi\bar J\to\Pi\bar J)$. Our convention for transport of maps is $F(B)=w_{\rm out}F^*B\, w_{\rm in}^{-1}$. Use [Achar–Riche, Central sheaves on affine flag varieties](https://lmbp.uca.fr/~riche/central.pdf) (Book, consulted SHA-256 f3a0fea7fc1e015475024c2e1783ecdc056d763d80cff0483f6735c600fd21cc) and [Bezrukavnikov–Riche–Rider, v2](https://arxiv.org/pdf/2005.05583v2) (BRR). In the ordinary integral perverse heart, flat means that multiplication by two is monic. For flat objects the cone of two is the perverse cokernel. Thus short exact sequences with flat terms reduce exactly. All integral inverse images here are formed in that heart.

* Take the shifted central specialization of $\mathcal O_{\mathbf P^1}[1]$, without a half Tate twist. Book §5.3.1 transfers Chapters 2–4 to the étale setting of §9.5.1. Lemma 2.4.5 and §§9.5.1–2 give perverse exactness with the marked transport in (9.5.2)–(9.5.3). In particular $J$ is flat. By §2.2.4, (2.2.11)–(2.2.12), the standard degeneration has the node $x_1x_2=t$ and is smooth away from the length-zero point of the special fiber. Hence the image of $N=m_J-1$ is supported at that point. Monodromy is natural inverse rotation by Remark 5.3.1 and Corollary 9.5.3, trivial on the point subobject. Consequently $N^2=0$ integrally and $F(N)=qN$.
* Let $\tau_i$ denote adjacent exchanges induced by the **corrected** spherical symmetry. Both standard cohomology degrees are odd, so the correction is minus the raw exchange integrally, giving the ordinary tensor flip. Spherical powers here are perverse by iteration with a flat-stalk minuscule factor (Book Lemma 1.3.2), and flat by exact faithful total cohomology (Proposition 1.3.4, (1.3.6), §§1.3.3–4). For any $j\ge1$ put $X=J^{\star 2j}$ and
$$
 Z=\operatorname{im}\prod_{a=1}^j(1-\tau_{2a-1})\subset X,\qquad P=X/Z .
$$
In spherical total cohomology this product has image generated by the primitive tensor $(v\otimes e-e\otimes v)^{\otimes j}$ in a basis $e,v$, since a word maps to it and every word gives zero or its signed multiple. Therefore its image and cokernel are flat and formation of the image commutes with reduction. The same holds on the flag side by the exact central functor and its tensorator (Book Theorem 3.4.1). No division by two, projector or modular fixed-space identification is needed.
* The tensorator and corrected exchanges use the same lift on all legs. In Book Proposition 3.2.1, (3.2.3), (3.4.2) and Theorem 3.5.1 the comparisons use the smooth torsor and proper convolution diagrams and relative product followed by diagonal restriction (Lemma 2.4.2 and Corollary 2.4.3). These constructions on the split diagram commute with simultaneous transport, and with derived change of coefficients by taking the cone of two on the generic pullbacks, direct images and special restrictions. Thus the above $Z,P$ carry induced arrows, and the maps $N_i$ on individual legs commute, square to zero and have weight $q$.
* Apply BRR only over $k$. The type A lattice quotients are free and $2>1$ satisfies the bound in Figure 5.1. By §5.1, Proposition 5.2, Theorem 5.4, Lemma 5.6, Propositions 3.1 and 5.8, Corollary 9.3 and Proposition 9.4, the projection is exact and the tensor calculation is restriction to the regular centralizer $\mathbf G_m\times\mathbf G_a$. Write $W=\Pi\bar J$ in coordinates $Ne=0,Nv=e$ with $v\mapsto v+t e$ and common scalar character. Corrected exchanges act by ordinary flips. In particular $\Pi\bar Z=kz$, $\Pi\bar P=W^{\otimes 2j}/kz$ for $z=(v\otimes e-e\otimes v)^{\otimes j}$.
* For the usual induced arrows, geometric Hom between these tensor subquotients, direct sums and $L^{\otimes 2j}$ has identity transport. Here one uses the split two-leg comparison of [the signed Weil bridge, §§2–4](https://github.com/jawest/langlands-atg/blob/main/paper/split-gln-weil-thresholds.md). In brief, the compatible corrected flip on the standard extends the symmetric tensor comparison to its tensor generators, duals and subquotients. A common identification of the fiber functors over the algebraically closed field gives on $W$ a matrix conjugating $1+N$ to $1+qN=1+N$. It belongs to the centralizer, hence its simultaneous action cancels on equivariant maps. Equivalently, normalization by $L$ leaves diagonal $(1,q^{-1})=(1,1)$ and a common translation. We use this only for ordinary induced arrows.


Here is a point-support check for the use of copies of $Z$. In the spherical square the open orbit of type $(2,0)$ has just one intermediate lattice, since the quotient is cyclic of length two. The convolution restricts there to a shifted free line. The corrected involution acts by $+1$ or $-1$ there. Its difference from identity has flat cokernel, even after restriction to the open orbit. This excludes $-1$ over $\mathcal O$. Hence the image is supported on the only other orbit, the determinant point $(1,1)$, and is a free line by spherical cohomology. For several pairs the product factors through the convolution of these point lines. On the spherical side one can take the pairs in succession, since convolution with each remaining standard factor is perverse exact on these sequences by the flat-stalk criterion, and convolution with a determinant point is a translation. The product image is the determinant point power. Central specialization of this point is a length-zero point line, as the central scalar lattice extends as a section over the degeneration with generic and special orbit points (equivalently tensor by the central scalar modification). In particular a sum of copies of $\bar Z$ is semisimple, and any kernel inside it is detected by the exact $\Pi$.



## Appendix: executable checks

```python
"""Split GL2. Python 3.9+, no third-party modules. Run with assertions enabled."""
from math import comb, factorial

def nu(a):
    assert a
    return (a & -a).bit_length()-1

def tr(A):
    return [list(r) for r in zip(*A)]

def mul(A,B):
    T=tr(B)
    return [[sum(x*y for x,y in zip(r,c)) for c in T] for r in A]

def diff(f,j):
    return sum((-1)**(j-i)*comb(j,i)*f(i) for i in range(j+1))

def bit(q,k):
    return (q>>k)&1

def test(k):
    d=1<<(k-2)
    # Basis v(0) with last entry 1, positive differences, and 2 times the last vector.
    B=[[diff(lambda s:(1+8*s)**i,j) for j in range(d+1)]+[0]
       for i in range(d+1)]+[[1]+[0]*d+[2]]
    w=[8**j*factorial(j) for j in range(d+1)]+[2]
    assert all(B[i][i]==w[i] and not any(B[i][i+1:]) for i in range(d+2))
    assert all(x%y==0 for r in B for x,y in zip(r,w))
    depth=nu(w[d])
    # c_j via finite differences of the inverse y+2y^2=s mod 2d.
    inv={(y+2*y*y)%(2*d):y for y in range(2*d)}
    assert len(inv)==2*d
    c=[diff(lambda s:bit(inv[s],k-2),j)%2 for j in range(2*d)]
    assert c[0]==0 and c[d]==1 and not any(c[d+1:])
    def act(q):
        s=(q*q-1)//8
        A=[[diff(lambda t:comb(s+q*q*t,i),j) for j in range(d+1)]+[0]
           for i in range(d+1)]+[[(q-1)//2]+[0]*d+[q]]
        # Full matrix identity including signs of every forward difference.
        assert mul(B,A)==[[v*x for x in row] for row,v in
                           zip(B,[q**(2*i) for i in range(d+1)]+[q])]
        assert all(A[i][i]%2==1 and not any(A[i][i+1:]) for i in range(d+2))
        val=sum(x*row[0] for x,row in zip(c[:d+1]+[1],A))%2
        assert val==bit(q,k)
        return A
    for q in range(1,1<<(k+1),2):
        A=act(q)
        # For each common lower residue, the shorter model separates the pair.
        assert (A[d][0]-comb(((q+(1<<k))**2-1)//8,d))%2==1
    if k<=5:
        for q in [3,5]:
            # Verify the integral identity under extension, then the change of digit.
            A=act(q); R=A
            for _ in range(d):R=mul(R,A)
            assert R==act(q**(1+d)) and nu(q**(1+d)-q)==(1 if k==2 and q==3 else k)
            # All single-bit intermediate lattices are preserved.
            for t in range(depth+1):
                z=[max(0,nu(x)-t) for x in w]
                assert all((entry<<z[i])%(1<<z[j])==0 for i,row in enumerate(A)
                           for j,entry in enumerate(row))
    print("k, d, rank, depth, nonzero Newton indices",k,d,d+2,depth,
          [i for i,v in enumerate(c) if v])
    if k==4:
        for q in (3,19,5,53):
            print(q,'F column mod 2', [r[0]%2 for r in act(q)],'bit',bit(q,k))

if not __debug__:raise RuntimeError("Enable assertions")
for k in range(2,7):test(k)
print("OK")
```
