# Why the symmetric-fourth moment test has no finite fibre bound

**For review.** The finite model in [the fibre note, §4](https://github.com/jawest/langlands-atg/blob/619497526229f47b56787e4548a20a5673cfd7d9/research/reductive-reciprocity/SYM4-FIBRE-THREE-ADJOINTS.md) is not an isolated numerical coincidence. The same list of tests has models with **any finite number of labels**. This is a statement about trace identities, not the existence of automorphic representations. In particular the original cubic orbit still has just three indices.

The idea is to start with independent two-valued variables. They satisfy almost everything, but the common symmetric-fourth trace is identically zero. Modify only the event where every variable agrees. Its first three moments must stay fixed. Increasing its fourth moment by exactly one supplies the missing norm and the desired symmetric-fifth pairings simultaneously.

## The finite test

Fix $n\ge2$. Write $X_i=t_i^2-1$, $Q(x)=x^2-x-1$. We construct a finite positive probability law, symmetric in the labels, with $X_i\ge-1$, for which $B=Q(X_i)$ and $S=t_i(X_i-1)$ do not depend on $i$. The following two lists are each orthonormal for expectation of products, with $i<j$ in the pair terms:

$$
(1,\ X_i,\ t_i t_j,\ B),\qquad
(t_i,\ T_{ij}=t_i X_j=t_j X_i,\ S).
$$

A common independent random sign on all $t_i$ makes the lists mutually orthogonal. For any distinct $i,j,k$, $E X_iX_jX_k=0$. Moreover, writing $V_i=t_i X_i(X_i-2)$ for the normalized fifth trace,

$$
E[V_i T_{jk}]=1\qquad\text{for every }i,\ j<k.
$$

These assertions include the two Gram blocks (64 entries on and above their diagonals when $n=3$) and the indicated extra numerical tests. We do **not** impose general analytic continuation, a functional equation, or an automorphic fifth lift.

## Construction

Let $r,s=(1\pm\sqrt5)/2$. Start with independent $X_i$ taking the two values $r,s$ with probabilities $-s/\sqrt5,r/\sqrt5$ respectively. Put $t_i=X_i$ at first. Each variable has mean zero and second moment one. As $X_i^2=X_i+1$, the first list without $B$ and the second list are just subsets of the orthonormal squarefree monomials: $S=1$ and $T_{ij}=X_iX_j$. Also $B=0$, $V_i=-1$.

Restrict this initial law to the diagonal $X_1=\cdots=X_n=x$, **without renormalizing**. Write $c,d$ for its total mass and first moment. Set $H=5^{n-1}$ and $C=Hc,\ D=Hd$. Then

$$
(C_1,D_1)=(1,0),\qquad
(C_{n+1},D_{n+1})=(3C_n-D_n,\,2D_n-C_n),\qquad C^2+CD-D^2=H.
$$

Indeed the probability of a new draw equal to $x$ is $(3-x)/5$ on the two roots. The last identity follows by induction.

**Diagonal replacement.** For any real $z\ge C+D-1$ there is a positive measure on at most three points of $[-1,\infty)$ whose moments in degrees zero to five differ from the original diagonal moments by

$$
(0,0,0,0,1,z+2).
$$

To see this, on the formal basis $1,x,Q$ put the Gram matrix $G$ and multiplication matrix $M$ (columns are images)

$$
G=\begin{pmatrix}c&d&0\\d&c+d&0\\0&0&1\end{pmatrix},
\qquad
M=\begin{pmatrix}0&1&-D\\1&1&C\\0&1&z\end{pmatrix}.
$$

The upper $2\times2$ Gram block is positive with determinant $1/H$. Direct multiplication gives $GM=M^\top G$. The upper block of $G(M+I)$ is positive definite: its first entry is $c+d>0$ and its determinant is $1/H$. Its Schur complement is $z+1-C-D\ge0$. Thus $M$ is self-adjoint in this inner product with spectrum in $[-1,\infty)$. Take its spectral measure at the first basis vector. Its mass is $c$. Because $M1=x$ and $M^2 1=1+x+Q$, the moments of degrees one to three are unchanged and the fourth gains $\|Q\|^2=1$. The fifth is the quadratic form of $M$ at $1+x+Q$; compared with the original value it gains $2+z$ from the two cross terms and the last diagonal term. This proves the replacement claim.

On the new diagonal set all $t_i=\sqrt{x+1}$, finally applying the common random sign everywhere. The old diagonal had $t_i=x$ with $x^2=x+1$, so all within-block products are polynomials in $x$ both before and after the change. Every Gram entry has degree at most three there except $B^2$ (monic quartic). Thus precisely the missing norm is restored. Triple moments are unchanged. Each $V_i T_{jk}$ on the diagonal is $(x+1)x^2(x-2)$, a monic quartic; its original global expectation was zero and now is one. Finally

$$
V_i^2=(X_i+1)X_i^2(X_i-2)^2=X_i^5-3X_i^4+4X_i^2,
\qquad E V_i^2=1+(z+2)-3=z.
$$

The local spectral constraint is respected as well. On the diagonal the parameters agree. Off it, the two determinant-one traces $r,s$ are the traces of the negatives of the two inverse pairs of primitive fifth roots, with equal symmetric-cube and symmetric-fourth spectra. The common sign does not affect equality. These are local algebraic models; they do not have to come from one global object.

## What this gives in the three-label problem

For $n=3$, $(C,D)=(10,-5)$ and the least $z$ in this construction is $4$. The characteristic polynomial at $z=4$ is $(x+1)(x^2-6x-1)$. The largest possible trace in this model is **exactly** $3+\sqrt{10}$. Thus the [prime-tail note](SYMMETRIC-FOURTH-PRIME-TAIL.md) has the best possible forced upper endpoint even after imposing the two entire Gram blocks and all the displayed fifth pairings. This is not a claim about optimal tail mass at each threshold.

Conversely, for any triple satisfying the common-fourth dichotomy and the forced diagonal moments $(2,-1,1,0,6)/5$ of that note, the squared fifth trace has mean at least **4**. Indeed on the diagonal

$$
(x+1)(x^2-6x-1)^2=x^5-11x^4+22x^3+46x^2+13x+1\ge0.
$$

Thus its unnormalized diagonal fifth moment is at least $31/5$. The diagonal contributes at least $(31-18+4)/5=17/5$ to $E V_i^2$, and the swaps contribute $3/5$. This works as a liminf for ordinary prime averages even if the fifth moment does not converge, since the polynomial inequality is pointwise and only lower moments are passed to the limit. An upper bound strictly below 4 along a subsequence would therefore suffice to disprove coincidence. This is an alternative target, not a claim that a fifth-moment estimate is easier.

At $z=5$ one recovers the same squared fifth norm as the earlier five-atom diagonal law, though not the same distribution. At arbitrarily large $z$ the same low moments coexist with an arbitrarily large fifth norm. Merely requiring integrality of that norm cannot repair the test.

## Reproducible checks

The proof above is symbolic. The following dependency-free JavaScript additionally checks the scaled Gram matrix, positivity determinants and exact moment increments for $2\le n\le100$ and three choices of $z$ per size. Use a modern JS engine with BigInt support.

```js
// Exact checks on the diagonal replacement. Run with node (no imports).
function assert(ok) { if (!ok) throw Error("identity failed") }
let C=1n, D=0n, H=1n
for(let n=2;n<=100;n++){
  ;[C,D,H]=[3n*C-D,2n*D-C,5n*H]
  assert(C*C+C*D-D*D===H)
  for(const delta of [0n,1n,20n]){
    const z=C+D-1n+delta
    // Gram matrix and multiplication in the basis 1, x, x^2-x-1.
    // Scale Gram by H, do all tests over the integers.
    const G=[[C,D,0n],[D,C+D,0n],[0n,0n,H]]
    const M=[[0n,1n,-D],[1n,1n,C],[0n,1n,z]]
    const dot=(x,y)=>x.reduce((s,u,i)=>s+u*y[i],0n)
    const mv=(A,x)=>A.map(row=>dot(row,x))
    const A=G.map((row,i)=>row.map((v,j)=>v+dot(row,M.map(r=>r[j]))))
    for(let i=0;i<3;i++) for(let j=0;j<3;j++) assert(A[i][j]===A[j][i])
    const [[a,b,c],[,e,f],[,,h]]=A
    assert(a>0n && a*e-b*b===H)
    assert(a*(e*h-f*f)-b*(b*h-f*c)+c*(b*f-e*c)===delta*H*H)
    let u=[1n,0n,0n], moments=[]
    for(let k=0;k<=5;k++){moments.push(dot(G[0],u));u=mv(M,u)}
    const old=[C,D]
    while(old.length<6)old.push(old.at(-1)+old.at(-2))
    const correction=[0n,0n,0n,0n,1n,z+2n]
    for(let k=0;k<6;k++)assert(moments[k]-old[k]===H*correction[k])
    assert(1n+correction[5]-3n*correction[4]===z)
    if(n===3)assert(z===4n+delta)
  }
}
console.log("297 exact diagonal and norm checks passed")
```
