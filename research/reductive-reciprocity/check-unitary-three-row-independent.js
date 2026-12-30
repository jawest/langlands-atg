// Independent arithmetic checks for the three-row Hermitian calculation.
// Run with node check-unitary-three-row-independent.js
// D uses doubled exponents. A basis symbol [segment, lengths] denotes
// induction of that segment from the sum of all discrete labels of sign e.
// Derivative and bounded collision rules are mathematical inputs.
const derivativeCheck=(N)=>{
const eq=(a,b,h)=>{if(JSON.stringify(a)!=JSON.stringify(b))throw new Error(JSON.stringify([h,a,b]))}, add=(f,l,p,r,s)=>{if(!s)return;let key=JSON.stringify([l>p?null:[l,p],r]);f[key]=(f[key]||0)+s;if(!f[key])delete f[key]}, key=f=>Object.entries(f).sort(),V=(b,e)=>{let A={},a=b+1,c=b-1,d=b-3;add(A,-d,a,[b],1);add(A,-d,c,[b+2],-1);if(b>2||e>0)add(A,-c,a,b>2?[b-2]:[],-1);add(A,1,0,[b+2,b,b-2].filter(x=>x),1);return A},
D=(f,e,x)=>{let g={};for(let [k,s] of Object.entries(f)){let [z,r]=JSON.parse(k),[l,p]=z||[1,0];if(z&&p==x)add(g,l,p-2,r,s);if(z&&-l==x)add(g,l+2,p,r,s);let i=r.indexOf(x+1);if(x<=0||i<0)continue;let rr=r.filter(t=>t!==x+1);if(rr.includes(x-1)){if(z)throw new Error(k);rr=rr.filter(t=>t!==x-1);if(rr.length||e>0)add(g,2-x,x-2,rr,s)}else{if(x>1)rr.push(x-1);rr.sort((m,n)=>n-m);if(rr.length||e>0)add(g,l,p,rr,s)}}return g},
d=(b,e,...word)=>word.reduce((f,x)=>D(f,e,x),V(b,e));
let cases=0;
for(let b=2;b<=N;b++)for(let e of [1,-1]){let a=b+1,c=b-1,h=b-3;
for(let x of [a,c])eq(key(d(b,e,x)),[],[b,e,x]);eq(key(d(b,e,h,a)),[],[b,e,h,a]);
let g=d(b,e,h,c,a);
if(b>=4) eq(key(g),key(V(b-2,e)),[b,e,h,c,a]);
if(b===3)eq(key(g),key({'[[2,2],[1]]':1,'[null,[3]]':-1}),[b,e]);
if(b===2&&e===1)eq(key(g),key({'[null,[]]':1}),[b,e]);
if(b===2&&e===-1){for(let y of [-3,-1,1,3])eq(key(d(b,e,h,y)),y===-3?key({'[null,[2]]':1}):[],[b,e,y]);}
cases++;
}
return [cases,d(2,1,-1,-3),d(2,-1,-1,-3),d(3,1,0,2),d(3,1,0,2,1)]}
// Enumerate all possible extreme cuts, fixed permutations, signed matrix
// reversals, parity signs, exact doubled weights and ordinary ranks.
const arithmeticCheck=(N)=>{
const rng=n=>Array.from({length:n},(_,i)=>i), eq=(x,y,h)=>{if(JSON.stringify(x)!=JSON.stringify(y))throw new Error(JSON.stringify([x,y,h]))}, wts=(m,u=0)=>rng(m).map(i=>u+m-1-2*i),sort=m=>m.sort((a,b)=>a-b);
let cuts=0,results=[],perms=0;
for(let b=2;b<=N;b++){
let a=b+1,c=b-1,h=b-3,cand=[];
for(let y of [a,c,h])for(let n=1;n<=3*b/2;n++)if(n-1>y&&y-2*(n-1)>=-a)cand.push([n,n-1-y]);
eq(cand,[[b+1,1],[b-1,1],[b,2]],b);
for(let [n,s] of cand)for(let u=0;u<=n;u++)for(let v=0;v+u<=n;v++){let tot=u*(n-u-s)+v*(n-v+s);if(tot< -n*s||tot< -(u+v)*s||((u+v)>0&&tot===-(u+v)*s&&u!==n))throw new Error([n,s,u,v]);cuts++}
if(b===2)continue;
for(let i of [0,1,2])for(let j of [0,1,2])if(i!=j){let p=[i,j,3-i-j],tw=p.map((_,k)=>2-p.indexOf(2-k));eq(p.join('')==tw.join(''),[1,5,6,7].includes(i*3+j),p)}
for(let x of [b,b+1,b-1]){let n=3*b,y=n-2*x,idx=rng(n),w=i=>i<x?i+x+y:i<x+y?i:i-x-y,f=i=>i<x+y?1:(-1)**(x+y);for(let j of idx){let k=n-1-j;eq([w(k),f(k)*(-1)**j],[n-1-w(j),f(j)*(-1)**w(j)],[n,x,j])}perms++}
for(let e of [1,-1]){
let row=[b,e],W=sort(wts(b).flatMap(j=>wts(3,j)));
for(let t of b%2?[3,1]:e>0?[4,0]:[2,2]){
let res=t==0?[]:t==1?[3]:t==2?[4,2]:[t+2,t,t-2], centers=rng((b-t)/2).map(j=>c-2*j);
eq(sort(res.flatMap(m=>wts(m)).concat(centers.flatMap(x=>[...wts(3,x),...wts(3,-x)]))),W,[b,e,t]);
let supp=t===1?1:res.reduce((z,q)=>z+q,0);
eq((-1)**(Math.floor(3*b/2)+(3*b-supp)/2),e**(b-1),[b,e,t]);let pp=res.concat(Array.from({length:b-t},()=>3));row.push(rng(6).map(k=>pp.reduce((s,n)=>s+Math.max(0,n-k-1),0)))}
if(b<=5)results.push(row)}}
return {N,forms:2*(N-1),cuts,perms,results}}
console.log(JSON.stringify({derivativeCasesAndBoundaries:derivativeCheck(200),arithmetic:arithmeticCheck(200)},null,2))
