// Finite arithmetic checks for the D4 all-degree seed.
const assert=(b)=>{if(!b)throw Error("failed exact check")};
const mod=(a,m)=>(a%m+m)%m;
const leg=(a,p)=>{let x=mod(a,p);return !x?0:Array.from({length:p-1},(_,i)=>i+1).some(t=>t*t%p===x)?1:-1};
const quad=[3,-2,-6];for(let p of [5,17]){let sig=quad.map(d=>leg(d,p));assert(sig.join()===(p===5?"-1,-1,1":"-1,1,-1"));console.log(p,sig)}
// All three 2-adic quadratic subfields are ramified: squareclasses 3,-2,-6,
// neither trivial (odd square=1 mod 8, even valuation) nor unramified (5).
assert(mod(3,8)===3);assert(mod(-2,4)===2&&mod(-6,4)===2);
// D4 presentation and its trace-zero adjoint characters.
const mul=(A,B)=>A.map((r,i)=>B[0].map((_,j)=>mod(r.reduce((s,x,k)=>s+x*B[k][j],0),3)));
const r=[[0,2],[1,0]],s=[[1,0],[0,2]],id=[[1,0],[0,1]],r2=mul(r,r),r3=mul(r2,r);
assert(JSON.stringify(mul(r3,r))===JSON.stringify(id)&&JSON.stringify(mul(s,s))===JSON.stringify(id)&&JSON.stringify(mul(mul(s,r),s))===JSON.stringify(r3));
let mats=[id,r,r2,r3].flatMap(A=>[A,mul(A,s)]);assert(new Set(mats.map(A=>JSON.stringify(A))).size===8);
const adj=[[[1,0],[0,2]],[[0,1],[1,0]],[[0,1],[2,0]]];
let pairs=adj.map(A=>[mul(mul(r,A),r3),mul(mul(s,A),s)].map(B=>JSON.stringify(A)===JSON.stringify(B)?1:-1));
assert(new Set(pairs.map(x=>x.join())).size===3&&pairs.every(x=>x.join()!=="1,1"));console.log("adjoint sign characters",pairs);
// Imaginary quadratic class numbers by reduced positive definite forms.
function forms(D){let L=[];for(let a=1;3*a*a<=-D;a++)for(let b=-a;b<=a;b++){let n=b*b-D;if(n%(4*a))continue;let c=n/(4*a);if(a>c||(Math.abs(b)===a||a===c)&&b<0)continue;L.push([a,b,c])}return L}
assert(forms(-8).length===1&&forms(-24).length===2);console.log("reduced forms",forms(-8),forms(-24));
// In Q3(sqrt(-2)) select sqrt(-2) congruent to 5 mod 9.
assert(mod(5*5+2,9)===0&&mod(1+5,9)===6);
let u=Array.from({length:9},(_,i)=>i).find(x=>mod((3-2*5)*x-(3+2*5),9)===0);
assert(u===2);assert(![1,8].includes(u));console.log("alpha17 mod9",u);
// Over F3[pi]/pi^2, a cube always has zero pi coefficient.
// epsilon=2+pi; alpha5=(1+2pi)/(1-2pi)=1+pi mod pi².
for(let a=0;a<3;a++)for(let b=0;b<3;b++)assert(mod(3*a*a*b,3)===0);
assert(mod(4,3)===1);
console.log("D4 quadratic-field Kummer checks passed");
