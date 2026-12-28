# Frobenius as substitution on the coinvariant model

Use the [coinvariant-algebra model](monodromy-coinvariant-model.md) over a field of characteristic $p>0$. Write $u=1+N$ on a single Jordan block $W_n$, and let $\Phi u\Phi^{-1}=u^q$ for a positive integer $q$ prime to $p$. Let $\lambda$ be the eigenvalue of $\Phi$ on the first-kernel line $\ker N$. Normalize its action on $\Gamma^m W_n$ by dividing by $\lambda^m$. Define $\sigma_q$ on $C_{m,n}$ by the substitution
$$
 x_i\longmapsto (1+x_i)^q-1 .
$$
It is invertible with inverse understood in the truncated polynomial ring. It preserves the ideal of the positive elementary symmetric functions because its images are symmetric and have zero constant term. It commutes with permutation and therefore acts on $(C_{m,n})_{\mathfrak S_m}$.

**Theorem.** On $(\Gamma^m W_n)^{U_n}$ the normalized action of $\Phi$ corresponds, under the perfect-pairing identification, to the linear dual of $\sigma_q^{-1}$ on $(C_{m,n})_{\mathfrak S_m}$. This identifies the action on the entire fixed space, not just its diagonal entries in the weight filtration. In particular it recovers genuine modular Jordan blocks. The theorem is linear algebra for the specified conjugation relation; it does not identify a Weil map on a sheaf.

## Proof

On $W_n=k[x]/x^n$, the linear substitution $S_q:a(x)\mapsto a((1+x)^q-1)$ fixes the cyclic vector $1$. Its conjugation takes multiplication by $1+x$ to multiplication by $(1+x)^q$. Its action on $\ker N=kx^{n-1}$ is therefore the scalar $q^{n-1}$. Any other conjugator differs from $S_q$ by an element of the regular centralizer. Its unipotent part fixes the space in question and its scalar part cancels upon the normalization by the kernel line. It suffices to compute for $S_q$.

On $R_{m,n}=k[x_1,\ldots,x_m]/(x_i^n)$ write $\ell$ for the coefficient of the product of all top powers. The pairing $(a,b)\mapsto\ell(ab)$ is perfect. Write $\widehat\sigma_q$ for coordinatewise substitution on $R_{m,n}$. By perfection there is a unique element $J$ such that
$$
 \ell(\widehat\sigma_q(a))=\ell(aJ)\qquad(a\in R_{m,n}).
$$
Both $\ell$ and substitution commute with all variable permutations, so uniqueness makes $J$ symmetric. It has constant term $q^{m(n-1)}$, by testing on $\prod_i x_i^{n-1}$. A representative of $J$ in which all exponents are less than $n$ is symmetric as an ordinary polynomial, because permutation just permutes these monomials. The positive-degree part of $J$ consequently vanishes in $C_{m,n}$.

For an element $a$ of the common annihilator defining the fixed space and any $b\in R_{m,n}$,
$$
 \ell(\widehat\sigma_q(a)b)=
 \ell(\widehat\sigma_q(a\widehat\sigma_q^{-1}(b)))=
 \ell(a\widehat\sigma_q^{-1}(b)J).
$$
The image of $J$ in the quotient is the scalar already identified. Dividing out that scalar gives the claimed inverse substitution on the dual, and restricting to the permutation invariants of the dual gives the result.

## Bounds on the detectable residues

Since $x_i^m=0$ in the quotient, the effective truncation is $x_i^{\min(n,m)}=0$ for $m\ge1$. If $p^e\ge\min(n,m)$, the substitution depends only on $q\bmod p^e$, by the characteristic-$p$ identity $(1+x_i)^{p^e}=1+x_i^{p^e}$. Thus no divided degree at most $p^e$ can distinguish $q$ from $q+p^e$, however large the rank. The case $m=0$ is always the trivial action.

More generally, if $q\equiv1\pmod{p^e}$ and $e\ge1$, then $\sigma_q-1$ raises polynomial degree by at least $p^e-1$. If the nonzero graded pieces of the quotient coinvariants occur between degrees $a$ and $b$, the nilpotence index of normalized $\Phi-1$ is at most
$$
 1+\left\lfloor\frac{b-a}{p^e-1}\right\rfloor.
$$
On the dual this is a weight-lowering statement. This gives a uniform restriction, but can be weaker than the exact [binary rank-five](gl5-frobenius-mod-eight.md) and [ternary rank-four](gl4-square-zero-normalizer.md) calculations.

## Replay

Copy the JavaScript below to a file and run it with Node.js. It checks the one-variable adjoint substitution formula on 4,828 monomial pairs over three coefficient primes. The argument above passes the adjoint to the many-variable quotient without any averaging.

```javascript
const mod=(n,p)=>((n%p)+p)%p;
function mul(A,B,n,p){
 const c=Array(n).fill(0);
 for(let i=0;i<n;i++)for(let j=0;i+j<n;j++)c[i+j]=mod(c[i+j]+A[i]*B[j],p);
 return c;
}
function power(A,j,n,p){
 let b=Array(n).fill(0);b[0]=1;
 for(let i=0;i<j;i++)b=mul(b,A,n,p);
 return b;
}
function f(q,n,p){
 const z=Array(n).fill(0);z[0]=1;z[1]=1;
 const w=power(z,q,n,p);w[0]=mod(w[0]-1,p);return w;
}
let trials=0, pairs=0;
for(const p of [2,3,5])for(let n=2;n<=9;n++){
 let P=p;while(P<n)P*=p;
 for(const q of [1,2,3,4,5,7,11].filter(x=>x%p)){
  let r=1;while((q*r)%P!==1)r++;
  const F=Array.from({length:n},(_,i)=>power(f(q,n,p),i,n,p));
  const G=Array.from({length:n},(_,i)=>power(f(r,n,p),i,n,p));
  const J=Array.from({length:n},(_,i)=>F[n-1-i][n-1]);
  if(J[0]!==mod(q**(n-1),p))throw Error("constant");
  for(let i=0;i<n;i++)for(let j=0;j<n;j++){
   let a=F[i][n-1-j],b=i<n?mul(G[j],J,n,p)[n-1-i]:0;
   if(a!==b)throw Error(JSON.stringify({p,n,q,i,j,a,b}));
   pairs++;
  }
  trials++;
 }
}
console.log({trials,pairs});
```
