# Exact finite-field sampling for GL₂ divided powers

Let $k$ have characteristic $p>0$ and contain $\mathbf F_Q$, where $Q$ is a power of $p$. Let $W=kx+ky$ and let the algebraic additive group $U$ act by $x\mapsto x$, $y\mapsto y+Ax$. Write $d_p(b)$ for the number of nonzero digits of a positive integer $b$ in base $p$. For $m=aQ+r$ with $0\le r<Q$,
$$
 \dim(\Gamma^m W)^U=d_p(m+1),\qquad
 \dim(\Gamma^m W)^{U(\mathbf F_Q)}=a+d_p(r+1).
$$
In particular the point test is exact on divided powers **if and only if $m\le2Q-2$**. On ordinary symmetric powers the fixed dimensions are $1$ and $a+1$ respectively, so the point test is exact there **if and only if $m<Q$**. This sharpens the [general interpolation bound](gl3-satake-geometric-hom.md) on the divided side in rank two. No divisibility assumption on a factorial is used.

## Proof

For the orbit sum containing $b$ copies of $y$ and $c$ copies of $x$, the coefficient of a move of $j$ letters is $\binom{c+j}{j}$, at the distinct target with counts $(c+j,b-j)$. At each fixed $j$ these targets are different for different input orbit sums, so there is no cancellation between inputs. By Lucas the first possible nonzero positive shift is $P=p^{v_p(c+1)}$. A vector from that orbit is fixed exactly when $b<P$. In the equation $m+1=(c+1)+b$, the term $b$ is then precisely the lower digits below $P$, and the digit at $P$ is nonzero. This is a bijection between invariant orbit sums and nonzero digits of $m+1$.

On the ordinary symmetric side, dehomogenize by $x=1$. This identifies degree $m$ with $k[y]_{\le m}$, with the action by translation. Put $z=y^Q-y$. The expressions $z^j y^i$ for $0\le i<Q$ and $jQ+i\le m$ are a basis: they are monic of distinct degrees exhausting $0$ through $m$. Since $z$ is fixed by all $A\in\mathbf F_Q$, this gives an equivariant direct sum of $a$ copies of the full degree-$<Q$ module and one copy of the degree-$\le r$ module. Each summand has one invariant on the ordinary side, because for degree less than $Q$ the grid test is the algebraic translation test by polynomial interpolation. This gives $a+1$ finite-point invariants; the full algebraic translation action on the original module has only constants.

Dualize using $\Gamma^m W\simeq(\operatorname{Sym}^m W^*)^*$. The reversed-basis pairing identifies the divided action with the transpose of the ordinary action for each translation: reversing the two basis vectors carries the transpose matrix back to the original matrix. Thus the divided finite-point invariants are dual to the ordinary finite-point coinvariants, separately on each summand. On a degree-$i$ summand with $i<Q$, grid interpolation applies on the dual too, yielding $d_p(i+1)$ by the orbit computation. In particular the full summand has $d_p(Q)=1$. This proves the second formula.

When $r<Q-1$, $d_p(m+1)=d_p(a)+d_p(r+1)$, with $d_p(0)=0$; equality holds exactly for $a=0,1$. When $r=Q-1$, the comparison is between $d_p(a+1)$ and $a+1$, giving equality only for $a=0$. The algebraic fixed space is contained in the finite-point one, so equality of dimensions is equality of spaces.

## Replay

Copy the JavaScript below to a file and run it with Node.js. It directly eliminates the transposed coefficient rows, before and after reduction modulo $A^Q-A$, and checks the formulas in 348 cases.

```javascript
function dims(p,Q,m){
 const mod=x=>((x%p)+p)%p;
 const C=[[1]];for(let n=1;n<=m;n++)C.push(Array.from({length:n+1},(_,j)=>mod((C[n-1][j]??0)+(C[n-1][j-1]??0))));
 function nullity(finite){
   const R=new Map();
   for(let b=0;b<=m;b++)for(let j=1;j<=b;j++){
     const bin=C[b][j];if(!bin)continue;
     const key=[finite?1+(j-1)%(Q-1):j,b].join();
     if(!R.has(key))R.set(key,new Map());
     const row=R.get(key),col=b-j;
     const z=mod((row.get(col)??0)+bin);
     if(z)row.set(col,z);else row.delete(col);
   }
   const piv=new Map;
   for(const row of R.values())while(row.size){
     const k=Math.min(...row.keys()), x=row.get(k), old=piv.get(k);
     if(!old){let w=1;while(mod(w*x)!==1)w++;for(const [i,v] of row)row.set(i,mod(v*w));piv.set(k,row);break;}
     for(const [i,v] of old){const w=mod((row.get(i)??0)-x*v);if(w)row.set(i,w);else row.delete(i);}
   }
   return m+1-piv.size;
 }
 return [nullity(false),nullity(true)];
}
function digits(p,n){let d=0;for(;n;n=Math.floor(n/p))if(n%p)d++;return d;}
let cases=0;
for(const [p,Q] of [[2,2],[2,4],[2,8],[2,16],[3,3],[3,9],[3,27],[5,5],[5,25],[7,7]]){
 for(let m=0;m<=3*Q+2;m++){
   const [a,b]=dims(p,Q,m);
   if(a!==digits(p,m+1)||b!==Math.floor(m/Q)+digits(p,m%Q+1)||(a===b)!==(m<=2*Q-2))throw Error([p,Q,m,a,b].join());
   cases++;
 }
}
console.log({cases});
```
