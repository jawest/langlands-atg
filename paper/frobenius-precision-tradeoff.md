# When does a Frobenius matrix save precision?

All statements refer to a fixed marked lattice. The observation model does not include an arithmetic realization.

## 1. Results

Let $p$ be prime, $q>1$ an integer prime to $p$, $D\ge1$ and $N\ge1$. On a finite free $\mathbf Z_p$-lattice let
$$
 R(t)\in\operatorname{End}(L)[t],\quad \deg R\le D,\quad R(0)=I,\quad
 R(t+s)=R(t)R(s),\qquad FR(t)F^{-1}=R(qt)
$$
as polynomial identities, with $F\in\mathrm{GL}(L)$. We want all ordinary **monomial** coefficients modulo $p^N$. We observe $T=R(1)$ modulo $p^M$ and $F$ independently modulo $p^K$ or exactly ($K=\infty$). Nonnegative precisions are allowed, with zero meaning no information. All powers of $T$ together add nothing to this sample. Comparisons are in a common basis, even for conjugate representations. Set
$$
                 e=\lfloor\log_p D\rfloor,\qquad P=p^e.
$$

* **Known integral weight splitting.** When $F$ is exactly known and integrally diagonalizable, $M=N$ suffices. This is sharp uniformly. Knowing the integral decomposition and its weight labels separately also suffices.
* **No integral splitting promise.** Uniformly over all finite ranks, the sharp requirement is $M\ge N+e$, even if $F$ is known exactly. For every $p,q,D,N$ with $e\ge1$, §3 gives two conjugate genuine actions of degree $P$ on one lattice, with exactly the same $F$, attaining that loss. The common $F$ is semisimple over $\mathbf Q_p$, with eigenvalues among $1,q,\ldots,q^P$.
* **Split, observed at finite precision, decomposition not supplied.** There is an exact two-precision tradeoff, uniform over ranks. If $M<N$ recovery fails in general. If $M\ge N+e$ no $F$ digits are needed. In the remaining range $N\le M<N+e$ define
$$
 \beta=v_p\!\left(q^{(p-1)p^{e-1}}-1\right),\qquad
 b=\begin{cases}
 e & p=2,\ q\equiv3\pmod4,\ e\ge2,\ M=N+e-1,\\
 \beta & \text{otherwise}.
 \end{cases}
$$
Then recovery for all integrally split inputs holds **if and only if $K\ge N+b$**. The split lower examples have the same eigenvalues, with different congruent matrices. They do not contradict the exact same-$F$ split result.

In particular, if both observations are given to the **same** precision, the uniform loss is still $e$ even for split lattices with unknown decomposition. Indeed $\beta\ge e$. The lower examples give sufficient ranks for sharpness, without asserting minimal ranks. A particular prescribed $F$ may be much more informative.

## 2. Baselines and a projector estimate

Write $R(t)=\sum_{j=0}^D R_jt^j$. Then $FR_jF^{-1}=q^jR_j$. In an integral eigenbasis, an entry from eigenvalue $\mu$ to $\lambda$ can occur only for $\lambda/\mu=q^j$, at most one $j\ge1$. Thus each block of $T-I$ directly reads that coefficient. Equivalently, for exact $F$, project $T-I$ onto the $q^j$-eigenspaces of $\operatorname{Ad}F$ in the rational sum of these eigenspaces. Even for a nonsplit lattice, if the projections on this sum take its intersection with $\operatorname{End}(L)$ to $p^{-h}\operatorname{End}(L)$, precision $M=N+h$ suffices. There is no need for a splitting of the complement. The uniform lower bound $M\ge N$ already follows by comparing $I$ and $I+p^{N-1}t E_{12}$ for the same $F=\operatorname{diag}(q,1)$.

For reference, without any $F$ data Newton expansion gives
$$
 R(t)=\sum_{j=0}^D B_j t^{\underline j},
 \qquad B_j=(T-I)^j/j!,\qquad t^{\underline j}=t(t-1)\cdots(t-j+1).
$$
All $B_j$ are integral by the monic triangular basis change. If $U=T-I$ and $V=T'-I$ differ by a multiple of $p^M$, use
$$
 U^j-V^j=\sum_{a+b=j-1}U^a(U-V)V^b .
$$
Each term is divisible by $p^M a!b!$, and $v_p(j!/(a!b!))\le\lfloor\log_p j\rfloor$ since each floor difference in Legendre's formula is at most one. This gives $M=N+e$. For a decoder use $B_aB_b=\binom{a+b}a B_{a+b}$. At $j=p^i>1$ split off $p^{i-1}$, losing one digit. Otherwise for $j>1$ split off $p^{v_p(j)}$ with no carry and no loss. By contrast the coefficients in the basis $\binom tj$ are $U^j$ itself, requiring only $N$ digits.

## 3. A common nonsplit Frobenius hiding all $e$ digits

Use the lattice
$$
 \mathcal L=\bigoplus_{a+b\le P}\mathbf Z_p\, x^a\binom yb
 \ \subset\ \mathbf Q_p[x,y]_{\le P}.
$$
It consists exactly of total-degree-$\le P$ polynomials which, at every $y\in\mathbf Z_p$, have integral coefficients in $x$. This is Newton interpolation coefficient by coefficient. Define
$$
 (R(t)h)(x,y)=h(x+ty,y),\qquad (Fh)(x,y)=h(x,qy).
$$
Every coefficient of $t$ preserves the lattice, since it multiplies a coefficient polynomial in $y$ by an integral binomial factor and a power of $y$, within the total-degree bound. The inverse dilation by $q^{-1}$ preserves it too. Direct substitution gives the group law and the stated Frobenius relation. This is a polynomial action in the monomial **parameter** $t$. The binomial basis is only in the internal coordinate $y$.

Set $f=x^{\underline P}$, $\eta(h)=h(0,0)$, $E=f\eta$, $c=p^{N-1}$ and $G=I+cE$. Then $E^2=0$, $\eta R(t)=\eta$, and $G$ commutes with $F$ exactly. Consequently
$$
 R'(t)=GR(t)G^{-1},\qquad
 R'(t)-R(t)=c\big(f(x)-f(x+ty)\big)\eta
$$
gives the second action for **the very same matrix** $F$.

At $t=1$, the polynomial $f(x+y)-f(x)$ is divisible by $P$ in $\mathcal L$. For integer $y\ge0$ telescope $f(x+1)-f(x)=P x^{\underline{P-1}}$ and then use continuity. Evaluation at $y=1$ proves exact content $e$. Thus the samples coincide modulo $p^{N+e-1}$. But the coefficient of $t^P$ in their difference on $1$ is $-c y^P$, whose $\binom y1$ coefficient is $-c$. It survives modulo $p^N$.

The dimension is $\binom{P+2}2$. Rationally $F$ is diagonal in powers of $y$. For $e\ge1$ the spectral projector onto $q^P$ sends $\binom yP$ to $y^P/P!$, outside the lattice by evaluation at $1$. This exhibits the failure of integral splitting directly. The example makes no assertion about lattices carrying an algebraic weight-torus action, which would supply an integral grading.

## 4. Finite information in the split case

Here the true $F$ is diagonalizable over $\mathbf Z_p$ but the basis is unknown. The argument works for arbitrary unit eigenvalues.

### A linear reconstruction system

Take any lifts $\widehat T,\widehat F$ of the observed matrices. In the intermediate range of §1 solve for an integral polynomial matrix $B$ of degree $\le D$, with $B(0)=I$, subject to
$$
 B(t+1)\equiv B(t)\widehat T\pmod{p^M},\qquad
 \widehat F B(t)\equiv B(qt)\widehat F\pmod{p^K}.
$$
These are coefficientwise linear congruences, solvable modulo the larger precision by scaling rows. The true action is one solution. For exact $F$ one may just use the finite sufficient precision here.

Suppose a solution differs from $R$ with least coefficient valuation $a<N$. Put
$$
 Q=p^{-a}(B-R),\qquad H(t)=Q(t)R(-t),\quad m=M-a,\quad k=K-a .
$$
Thus $Q$ is primitive, $H(0)=0$, $\deg H\le2D$ and
$$
 H(t+1)\equiv H(t)\pmod{p^m},\qquad
 F H(t) F^{-1}\equiv H(qt)\pmod{p^k}. \tag{1}
$$
For the first congruence use $TR(-t-1)=R(-t)$. For the second replace the measured matrix by the true one before subtracting the exact relation. No inverse for the candidate polynomial is needed.

**Degree obstruction.** We will show $\bar H\in\operatorname{Mat}(\mathbf F_p[t^P])$, where bars denote reduction modulo $p$. Then its vanishing at zero and period one force multiplicity at least $P$ at each $u\in\mathbf F_p$, since $t^P-u^P=(t-u)^P$. Thus the same is true of $\bar Q=\bar H\,\bar R$. But $D<pP$, contradicting primitivity. It is important to use the degree bound on $Q$ at this last step.

### The general spectral argument

Work in an integral eigenbasis only for the proof. In one entry $h(t)=\sum h_jt^j$ of $H$, of eigenvalue ratio $\alpha$, (1) gives
$$
                    (q^j-\alpha)h_j\equiv0\pmod{p^k}.
$$
If $k>\beta$, all unit coefficients have their exponents in a single residue class modulo $P$. In fact $v_p(q^d-1)\le\beta$ for $P\nmid d$, $d\ne0$. For odd $p$ use the order modulo $p$ dividing $p-1$, then lift the valuation by $v_p(d)$. At two, odd $d$ give $v_2(q-1)$ and even $d$ give $v_2(q^2-1)+v_2(d)-1$. These valuation formulas follow by factoring off the prime-to-$p$ exponent and repeated binomial powering.

If the residue class were nonzero, $\bar h$ would vanish at zero to an order not divisible by $P$, but at one to an order divisible by $P$, since $\bar h=t^r h_*(t^P)$ with $0<r<P$. Periodicity contradicts this unless $\bar h=0$. Thus all nonzero entries have residue zero, proving the degree obstruction when $K\ge N+\beta$.

### The exceptional binary saving

Suppose $p=2$, $q\equiv3\bmod4$, $e\ge2$, $M=N+e-1$ and $K\ge N+e$. In (1) we have $m\ge e$, $k\ge e+1$. For a scalar entry $h$, either its reduction is zero or the parity of one unit exponent determines all exponents modulo two with coefficients nonzero modulo $2^e$. Indeed opposite parities give valuations $v_2(q^i-q^j)=1$. Thus $h$ is either even or odd in exponent support modulo $2^e$.

First $h'$ is divisible by $2^{e-1}$. If its content valuation were $b<e-1$, put $g=\overline{2^{-b}h'}\ne0$. Expand $h(t+2)-h(t)$, divisible by $2^e$ by periodicity. Its term of order $j\ge1$ is
$$
 \frac{2^j}{j}\,\partial^{[j-1]}h'(t),
$$
where $\partial^{[r]}t^i=\binom ir t^{i-r}$. After division by $2^{b+1}$ only $j=1,2$ can contribute modulo two. The result $g+g'=0$ contradicts the leading degree.

The odd-support case therefore has zero reduction. In the even-support case $\overline{2^{1-e}h'}$ has only odd exponents and is periodic of period one, by differentiating (1). A nonzero polynomial with only odd exponents cannot have period one in characteristic two, since the highest odd exponent contributes a nonzero leading term to its first difference. Hence $2^e\mid h'$. This implies that all unit coefficients have exponent divisible by $P$, as needed. The extra digit of sample precision is used here.

## 5. Lower examples for the split tradeoff

Use $\mathbf Z_p[x]_{\le P}\oplus\mathbf Z_p z$, translation $R(t)$ on $x$ and the trivial action on $z$. Use the diagonal matrix
$$
 F x^j=q^{P-j}x^j,\qquad Fz=z.
$$
It has the required orientation. For a polynomial $f$ of degree $P$ with leading coefficient one let $E$ kill the polynomial summand and send $z$ to $f$. Simultaneously conjugate $R,F$ by $I+cE$ with $c=p^{N-1}$. Both Frobenius matrices are integrally split. The differences vanish on the polynomial summand and on $z$ equal
$$
 (R'(t)-R(t))z=c(f(x)-f(x+t)),\qquad
 (F'-F)z=c(f(x)-q^P f(x/q)).
$$
Thus the leading coefficient always differs by $-c$.

Take $f=(x^p-x)^{p^{e-1}}$. The inner polynomial changes by a multiple of $p$ under $x\mapsto x+1$. Raising to the $p$th power improves congruence by at least one digit, so the sample difference has valuation at least $N-1+e$. For dilation the inner comparison is between $x^p-x$ and $x^p-q^{p-1}x$. This gives Frobenius difference valuation at least
$$
           N-1+v_p(q^{p-1}-1)+e-1.
$$
The added valuation after $N-1$ equals $\beta$ at odd primes, for $q\equiv1\bmod4$ at two, and for $p=2,e=1$. For $p=2,q\equiv3\bmod4,e\ge2$ it equals $e$, proving necessity in the exceptional saving case.

Finally, for $p=2,q\equiv3\bmod4,e\ge2$ and $M\le N+e-2$ instead use
$$
                             f=(x^4-x^2)^{2^{e-2}} .
$$
Here the inner translation difference is $4x^3+6x^2+2x$. Dilation compares the inner polynomial with $x^4-q^2x^2$. The gains over $N-1$ are at least $e-1$ and $v_2(q^2-1)+e-2=\beta$, respectively. This closes the remaining lower bound. All examples are genuine group actions on the same marked lattice as their conjugates.

## 6. Controls and scope

For $p=3,q=2,D=3$, the nonsplit example has rank ten. With $N=1$, even exact $F$ and $T$ modulo three miss the coefficient $-y^3$ on $1$. In the split class with $M=N$, one needs $K=N+1$, since $v_3(2^2-1)=1$. With exact split $F$, $M=N$ alone suffices.

For $p=2,q=3,D=4$, $\beta=3$. At $M=N$ one needs $K=N+3$. At $M=N+1$ one needs only $K=N+2$. At $M=N+2$ no $F$ observation is needed. These are uniform precision requirements with the splitting hidden.

The Python 3.9+ replay in the appendix uses sparse integer matrices. It verifies every coefficient of the additive group law and Frobenius relation for the exhibited pairs, the exact valuations, and the sign of the leading difference. It also independently uses modular Smith elimination for the scalar congruences in (1), lifting the kernel before reducing modulo $p$. The replay checks 18 nonsplit pairs, 22 split pairs and 288 scalar systems. These finite checks supplement the proofs.

The negative result uses a nonsplit lattice in a rational representation, with $F$ literally unchanged. It is not an example on the usual integrally graded symmetric or divided Tate lattice with its exact prescribed split Frobenius. On those lattices the projection argument applies whenever the weights are integrally separated as direct summands. The finite-precision lower bounds allow congruent but distinct split matrices with the eigenbasis unobserved. Neither the lattice nor the group action is identified only up to a simultaneous change of marking. No geometric realization of the examples is asserted.

## Appendix: executable controls

```python
"""Python 3.9+, standard library only. Run with assertions enabled."""
from math import comb, factorial


def val(n, p):
    if n == 0:
        return 10**6
    r = 0
    while n % p == 0:
        r += 1
        n //= p
    return r


def cv(A,p):
    return min([val(x,p) for x in A.values()]+[10**6])


def add(A,B,c=1):
    Z = dict(A)
    for ij,w in B.items():
        Z[ij] = Z.get(ij,0) + c*w
    return {ij:w for ij,w in Z.items() if w}


def mul(A,B):
    Z, rows = {}, {}
    for (j,k),v in B.items():
        rows.setdefault(j,[]).append((k,v))
    for (i,j),u in A.items():
        for k,v in rows.get(j,[]):
            Z[i,k] = Z.get((i,k),0) + u*v
    return {ij:w for ij,w in Z.items() if w}


def scaled(A,c):
    return {ij:c*w for ij,w in A.items() if c*w}


def eye(d):
    return {(i,i):1 for i in range(d)}


def verify(F,R,q):
    assert R[0]==eye(len(R[0]))
    for j,B in enumerate(R):
        assert mul(F,B)==scaled(mul(B,F),q**j)
        for i,A in enumerate(R):
            assert mul(A,B)==(scaled(R[i+j],comb(i+j,i)) if i+j<len(R) else {})


def twist(F,R,E,c):
    assert not mul(E,E)
    G, Gi = add(R[0],E,c), add(R[0],E,-c)
    assert mul(G,Gi)==R[0]
    return mul(mul(G,F),Gi), [mul(mul(G,X),Gi) for X in R]


def sample(R):
    out = {}
    for X in R:
        out = add(out,X)
    return out


def content(R,S,p):
    return cv(add(sample(R),sample(S),-1),p), min(cv(add(X,Y,-1),p) for X,Y in zip(R,S))


def newton(f,b):
    return sum((-1)**(b-i)*comb(b,i)*f(i) for i in range(b+1))


def nonsplit(p,e,q,N):
    P, c = p**e, p**(N-1)
    basis = [(a,b) for a in range(P+1) for b in range(P-a+1)]
    pos = {ab:i for i,ab in enumerate(basis)}
    R = [{} for _ in range(P+1)]
    F = {}
    for col,(a,b) in enumerate(basis):
        for h in range(b+1):
            v = newton(lambda y:comb(q*y,b),h)
            if v:
                F[pos[a,h],col] = v
        for j in range(a+1):
            for h in range(b+j+1):
                v = comb(a,j)*newton(lambda y:y**j*comb(y,b),h)
                if v:
                    R[j][pos[a-j,h],col] = v
        assert F[col,col] == q**b
    f = [1]
    for i in range(P):
        f = [(f[j-1] if j else 0)-(i*f[j] if j<len(f) else 0)
             for j in range(len(f)+1)]
    E = {(pos[j,0],pos[0,0]):x for j,x in enumerate(f) if x}
    F2,S = twist(F,R,E,c)
    verify(F,R,q)
    verify(F2,S,q)
    assert F==F2 and content(R,S,p)==(N-1+e,N-1)
    assert add(S[P],R[P],-1)[pos[0,1],pos[0,0]]==-c
    assert val(factorial(P),p)>0


def beta(p,q,e):
    return val(q**((p-1)*p**(e-1))-1,p)


def split(p,e,q,N,even):
    P, c = p**e, p**(N-1)
    # Translation plus one trivial summand. All matrices have integer entries.
    R = [{(a-j,a):comb(a,j) for a in range(j,P+1)} for j in range(P+1)]
    R[0][P+1,P+1]=1
    F = {(a,a):q**(P-a) for a in range(P+1)}
    F[P+1,P+1] = 1
    u,v = (4,2) if even else (p,1)
    r = P//u
    E = {((r-i)*u+i*v,P+1):(-1)**i*comb(r,i) for i in range(r+1)}
    F2,S = twist(F,R,E,c)
    verify(F,R,q)
    verify(F2,S,q)
    assert content(R,S,p)==(N-1+e-int(even),N-1)
    gain = beta(p,q,e) if even or p!=2 or q%4==1 or e==1 else e
    assert cv(add(F2,F,-1),p)==N-1+gain
    assert add(S[P],R[P],-1)[0,P+1]==-c


def smith_kernel_mod_p(rows,p,h):
    # Column vectors modulo p of the ACTUAL kernel modulo p^h.
    # A nonzero pivot forces a variable to be divisible by p.
    n, mod = len(rows[0]), p**h
    cols = [[int(i==j) for i in range(n)] for j in range(n)]
    A = [[v%mod for v in row] for row in rows]
    for k in range(n):
        hit = min(((val(A[i][j],p),i,j) for i in range(k,len(A))
                   for j in range(k,n) if A[i][j]), default=None)
        if hit is None:
            return cols[k:]
        s,i,j = hit
        A[k],A[i] = A[i],A[k]
        for row in A:
            row[k],row[j] = row[j],row[k]
        cols[k],cols[j] = cols[j],cols[k]
        inv = pow(A[k][k]//(p**s),-1,mod)
        A[k] = [v*inv%mod for v in A[k]]
        for i in range(k+1,len(A)):
            u = A[i][k]//(p**s)
            A[i] = [(x-u*y)%mod for x,y in zip(A[i],A[k])]
        for j in range(k+1,n):
            u = A[k][j]//(p**s)
            cols[j] = [(x-u*y)%p for x,y in zip(cols[j],cols[k])]
            A[k][j] = 0
    return []


def scalar_check(p,e,q,degree,m,k):
    # H(0)=0, H(t+1)=H(t) mod p^m, H(qt)=q^w H(t) mod p^k.
    # Test all relevant weights. If no matching weight residue, H vanishes mod p.
    h = max(m,k)
    inds = range(1,degree+1)
    rows = [[p**(h-m)*comb(j,i) if j>i else 0 for j in inds] for i in range(degree)]
    for w in inds:
        eig = [[p**(h-k)*(q**j-q**w) if j==i else 0 for j in inds] for i in inds]
        for col in smith_kernel_mod_p(rows+eig,p,h):
            assert all(j%(p**e)==0 or not x for j,x in enumerate(col,1))
    return degree


if __name__ == "__main__":
    n0=n1=n2=0
    for p,e,q in [(2,1,3),(2,2,3),(2,3,7),(2,2,5),
                  (3,1,2),(3,2,2),(3,1,8),(5,1,2),(5,1,11)]:
        special = p==2 and q%4==3 and e>=2
        for N in (1,3):
            nonsplit(p,e,q,N)
            n0 += 1
            split(p,e,q,N,False)
            n1 += 1
            if special:
                split(p,e,q,N,True)
                n1 += 1
        degree = 2*(p**(e+1)-1)
        n2 += scalar_check(p,e,q,degree,1,1+beta(p,q,e))
        if special:
            n2 += scalar_check(p,e,q,degree,e,1+e)
    print("same-F nonsplit pairs", n0, "split pairs", n1, "scalar Smith tests", n2)
```
