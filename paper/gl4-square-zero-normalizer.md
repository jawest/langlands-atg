# A square-zero normalizer action on all modular GL₄ divided powers

Let $k$ have odd characteristic $p$. In the [standard Jordan frame](modular-gl4-monodromy.md), let $N$ lower $w,z,y,x$ successively, and let $U=1+kN+kN^2+kN^3$. Put $D_m=\Gamma^m W$. Write $S_s=1+sE_{13}$, so $S_s$ sends $z$ to $z+sx$ and fixes the other letters. This normalizes $U$: it conjugates $N$ to $N+sN^3$ and fixes $N^2,N^3$.

**Theorem.** On $D_m^U$, for every degree $m$,
$$
(S_s-1)(S_t-1)=0 \qquad(s,t\in k).
$$
The identity also holds after extending the coefficient field. The action need not be linear in the parameter: digit inflation can raise $s$ to powers of $p$. Rather, every image of $S_s-1$ is fixed by the entire normalizer subgroup $\{S_t\}$.

In characteristic three, the normalized conjugator for $q=1+3k$ in the [modulo-nine Frobenius calculation](gl4-frobenius-mod-nine.md) is $S_k$. Thus the order-three part of that normalized action has only blocks of sizes one and two in **every** divided degree, although the cyclic group has indecomposable modules of size three. Degree four already has a nontrivial size-two block. This statement uses the linear conjugation relation only; it does not identify a geometrically normalized Frobenius.

## Proof

Use the [full-digit splitting in odd characteristic](gl4-sharp-support-eight.md), with $E(a,b,c,d)$ denoting a tensor-orbit sum. In each fixed weight, the full block (all three of $a,b,c$ congruent to $p-1$) is independently invariant, and after removing one digit it is a smaller GL₄ invariant with a prescribed low digit of $d$. The residual part has $d\le2$, and each residue block in that part, taken separately at high digits, is a GL₃ invariant on the first three letters. If $a$ is not full and $c>0$ in a residual block, then necessarily $d=0$ and $a\equiv p-2$.

The coefficient from transferring $i$ letters under $S_s$ is $s^i\binom{a+i}{i}$. In the full block only multiples of $p$ contribute, so the action becomes $S_{s^p}$ on the smaller GL₄ invariant. The theorem for the full block follows by induction on degree. In a residual block, transfers divisible by $p$ give the high-digit central translation $z\mapsto z+s^p x$ in GL₃. They leave the array unchanged, including the identity term. If $a$ is full, or $c=0$, there are no other contributions.

It remains to examine a residual block with low first digit $p-2$ and $d=0$. Write $a=pA+p-2,\ c=pC+c_0$. Its only remaining transfers are $i=pJ+1$, with binomial coefficient
$$
\binom{a+i}{i}=-\binom{A+J}{J}\quad\text{in }k.
$$
For $c_0>0$, the new low first digit is $p-1$ and the new low third digit is $c_0-1$; the high-array term is $E(A+J,B,C-J)$. Summation over $J$ is again the high-digit central translation and leaves the high invariant unchanged. Thus $S_s-1$ outputs $-s$ times the unchanged high array in the new low digits.

For $c_0=0$, there is a borrow from the high third count. The new low third digit is $p-1$, and the output high term is $E(A+J,B,C-J-1)$, omitted if $J\ge C$. The same summation is the high central translation applied **after** lowering the third count of the high array by one, with zero for an original count of zero. This lowering is equivariant on GL₃ divided powers by contraction with the fixed covector $z^*$ on the last tensor factor. Its image is a GL₃ invariant. Therefore $S_s-1$ again outputs $-s$ times a high invariant, now the contracted one, in the new low digits.

In both cases the output has full first digit, so a subsequent $S_t$ can only act digitwise. Its high array is an invariant on the first three letters, where that action is the central translation, so the output is fixed. This applies even if the image lands in a full residue block. The residual and full-block arguments together complete the induction.

## Replay

Copy the JavaScript below to a file and run it with Node.js. It applies the exact transvection coefficients to the sharp-support examples and their digit inflations, and checks the characteristic-three degree-four nonzero action.

```javascript
const mod=(x,p)=>((x%p)+p)%p;
function binom(n,j,p) {
 let z=1;
 while(j){
   let a=n%p,b=j%p;
   if(b>a)return 0;
   let c=1;for(let i=1;i<=b;i++)c=c*(a-i+1)/i;
   z=mod(z*c,p);n=Math.floor(n/p);j=Math.floor(j/p);
 }
 return z;
}
function delta(V,s,p){
 const out=new Map;
 for(const [labels,h] of V){
   const [a,b,c,d]=labels.split(",").map(Number);
   let sJ=1;
   for(let j=1;j<=c;j++){
     sJ=mod(sJ*s,p);const v=mod(h*sJ*binom(a+j,j,p),p),k=[a+j,b,c-j,d].join();
     if(v){const x=mod((out.get(k)??0)+v,p);if(x)out.set(k,x);else out.delete(k);}
   }
 }
 return out;
}
function base(p,triples){
 const out=new Map;
 for(const [A,B,C] of triples){
   const a=p*A+p-1,b=p*B+p-1,c=p*(C-1);
   for(const [v,u] of [[[a,b,c,2],-1],[[a,b-1,c+2,1],-1],[[a,b-2,c+4,0],-2],[[a-1,b,c+3,0],1]]){
     out.set(v.join(),mod(u,p));
   }
 }
 return out;
}
function inflate(V,p,j){
 const out=new Map;
 for(const [v,c] of V)out.set(v.split(",").map((a,i)=>p*Number(a)+(i<3?p-1:j)).join(),c);
 return out;
}
let products=0,nonzero=0;
for(const p of [3,5,7,11,13]){
 const test=[base(p,[[p*p-1,p-1,p+1],[p*p-p-1,3*p-1,1]])];
 if(p>3)test.push(base(p,[[p-1,0,2],[p-2,2,1]]));
 for(let e=0;e<=2;e++)for(let d=0;d<test.length;d++){
   const V=test[d];
   for(let t=0;t<p;t++){
     const T=delta(V,t,p);
     if(t!==0&&!T.size)throw Error("expected nonzero action");
     if(T.size)nonzero++;
     for(let s=0;s<p;s++){if(delta(T,s,p).size)throw Error("nonzero second product");products++;}
   }
   test[d]=inflate(V,p,e%p);
 }
}
const f=new Map([["2,1,0,1",1],["1,2,1,0",2],["2,0,2,0",1]]);
const fid=delta(f,1,3);
if(fid.size!==1||fid.get("2,2,0,0")!==1||delta(fid,2,3).size)throw Error("degree-four control");
console.log({products,nonzero});

```
