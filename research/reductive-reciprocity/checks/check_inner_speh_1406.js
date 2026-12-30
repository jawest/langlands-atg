// Independently construct the mod-13 level-1406 new Manin-symbol space
// and simultaneous Eisenstein eigenline; only integer arithmetic.
const l=13,mod=(x,m=l)=>(x%m+m)%m;
function gcd(a,b){while(b){[a,b]=[b,a%b]}return Math.abs(a)}
function pow(a,n,m){let x=1;while(n){if(n&1)x=mod(x*a,m);a=mod(a*a,m);n>>=1}return x}
const inv=(a,p)=>{if(mod(a,p)==0)throw Error("zero inverse");return pow(mod(a,p),p-2,p)};
function eg(a,b){if(!b)return [a,1,0];const [g,v,u]=eg(b,a%b);return[g,u,v-Math.trunc(a/b)*u]}
const chi37=Array(37).fill(0);for(let a=1,c=1,i=0;i<36;i++,a=a*2%37,c=c*10%13)chi37[a]=c;
const chi=a=>chi37[mod(a,37)];
function factors(n){let P=[];for(let p=2;p<=n;p++)if(n%p===0){P.push(p);n/=p}if(n!==1)throw Error("not squarefree");return P}
function add(m,k,v){v=mod((m.get(k)||0)+v);if(v)m.set(k,v);else m.delete(k)}
function axpy(m,a,row){for(let [k,v] of row)add(m,k,a*v)}
function sparseRref(rows){const piv=new Map();for(let r0 of rows){let r=new Map(r0);for(;;){let hit;for(let k of r.keys())if(piv.has(k)){hit=k;break}if(hit===undefined)break;axpy(r,-r.get(hit),piv.get(hit))}if(!r.size)continue;let j=Math.min(...r.keys()),c=inv(r.get(j),l);for(let [k,v]of r)r.set(k,mod(c*v));for(let row of piv.values())if(row.has(j))axpy(row,-row.get(j),r);piv.set(j,r)}return piv}
function kernel(rows,n){let piv=sparseRref(rows.map(r=>new Map(r.map((v,i)=>[i,mod(v)]).filter(([i,v])=>v))));return Array.from({length:n},(_,i)=>i).filter(i=>!piv.has(i)).map(j=>{const v=Array(n).fill(0);v[j]=1;for(let [i,r]of piv)v[i]=mod(-(r.get(j)||0));return v})}
function data(n){
 const P=factors(n), crt=P.map(p=>n/p*inv(n/p,p)), local=P.map(p=>Array.from({length:p+1},(_,i)=>i===p?[0,1]:[1,i]));
 let reps=[[0,0]];for(let i=0;i<P.length;i++){reps=reps.flatMap(([a,b])=>local[i].map(([c,d])=>[mod(a+c*crt[i],n),mod(b+d*crt[i],n)]))}
 const ix=new Map(reps.map(([a,b],i)=>[a*n+b,i]));let inverses=P.map(p=>Array.from({length:p},(_,x)=>x?inv(x,p):0));
 function norm(c,d){let a=0,b=0,u=0;for(let i=0;i<P.length;i++){let p=P[i],x=mod(c,p),y=mod(d,p),k=crt[i];if(!x){if(!y)throw Error("not primitive");b+=k;u+=k*y}else{a+=k;b+=k*mod(y*inverses[i][x],p);u+=k*x}}let j=ix.get(mod(a,n)*n+mod(b,n));if(j===undefined)throw Error("bad coset");return[j,chi(u)]}
 const rel=[];for(let i=0;i<reps.length;i++){let [c,d]=reps[i];for(let terms of [[[c,d,1],[-d,c,1]],[[c,d,1],[d,-c-d,1],[-c-d,c,1]],[[c,d,1],[-c,d,-1]]]){let r=new Map();for(let [x,y,w]of terms){let [j,a]=norm(x,y);add(r,j,a*w)}rel.push(r)}}
 let piv=sparseRref(rel),free=reps.map((_,i)=>i).filter(i=>!piv.has(i)),fi=new Map(free.map((x,i)=>[x,i]));
 const coords=reps.map((_,i)=>piv.has(i)?[...piv.get(i)].filter(([j])=>j!==i).map(([j,a])=>[fi.get(j),mod(-a)]):[[fi.get(i),1]]);
 const lifts=free.map(i=>{let [c,d]=reps[i];if(!d)d=n;while(gcd(c,d)!==1)c+=n;let [g,a,e]=eg(d,c);if(g!==1)throw Error("bad lift");return[a,-e,c,d]});
 const divisors=Array.from({length:n},(_,i)=>i+1).filter(d=>n%d===0);
 function bd(a,c){let g=gcd(c,n),z=n/g, aa=g===1?0:eg(mod(a,g),g)[1],bb=z===1?0:mod(c/g,z),d=g===1?bb:z===1?mod(aa,g):mod(aa+g*mod((bb-aa)*eg(g,z)[1],z),n);return [divisors.indexOf(g),chi(d)]}
 let boundary=divisors.map(()=>Array(free.length).fill(0));for(let j=0;j<lifts.length;j++){let [a,b,c,d]=lifts[j];let [i,v]=bd(a,c),[k,w]=bd(b,d);boundary[i][j]=mod(boundary[i][j]+v);boundary[k][j]=mod(boundary[k][j]-w)}
 function path(a,c,emit){
  if(c===0)return;let g=gcd(a,c);a/=g;c/=g;let u=0,v=1,k=0;
  while(c){let m=Math.floor(a/c),w=m*u+v; // q_i = m_i q_{i-1}+q_{i-2}
   let [j,h]=k%2?norm(w,u):norm(u,w);emit(j,k%2?h:-h);
   [v,u]=[u,w];[a,c]=[c,a-m*c];k++}
 }
 function toCoords(acc){let v=Array(free.length).fill(0);for(let [j,c] of acc)for(let [i,a]of coords[j])v[i]=mod(v[i]+c*a);return v}
 function deg(source,p){let cols1=[],cols2=[];for(let j=0;j<source.free.length;j++){let [a,b,c,d]=source.lifts[j];let [k,w]=norm(...source.reps[source.free[j]]);cols1.push(toCoords(new Map([[k,w]])));let acc=new Map();path(p*a,c,(k,x)=>add(acc,k,x));path(p*b,d,(k,x)=>add(acc,k,-x));cols2.push(toCoords(acc))}return [...Array.from({length:free.length},(_,i)=>cols1.map(c=>c[i])),...Array.from({length:free.length},(_,i)=>cols2.map(c=>c[i]))]}
 function hecke(v,p){let acc=new Map();for(let j=0;j<v.length;j++)if(v[j]){let [a,b,c,d]=lifts[j],coef=v[j];for(let h=0;h<p;h++){path(a+h*c,p*c,(k,x)=>add(acc,k,coef*x));path(b+h*d,p*d,(k,x)=>add(acc,k,-coef*x))}if(n%p){let w=chi(p);path(p*a,c,(k,x)=>add(acc,k,coef*w*x));path(p*b,d,(k,x)=>add(acc,k,-coef*w*x))}}return toCoords(acc)}
 return {n,reps,free,boundary,lifts,deg,hecke};
}
function dot(a,b){return mod(a.reduce((s,x,i)=>s+x*b[i],0))}
let D=Object.fromEntries([37,74,703,1406].map(n=>[n,data(n)]));let A=D[1406];
const dims=Object.fromEntries(Object.entries(D).map(([n,d])=>[n,d.free.length]));console.log("relative plus dimensions",JSON.stringify(dims));
if(JSON.stringify(dims)!==JSON.stringify({37:4,74:12,703:64,1406:194}))throw Error("dimension");
let K=kernel([...A.boundary,...D[703].deg(A,2),...D[74].deg(A,19)],A.free.length);console.log("new dimension",K.length);if(K.length!==58)throw Error("new dim");
let eq=[];for(let p of [3,5,7]){let mu=mod(1+chi(p)*p),cols=K.map(v=>A.hecke(v,p).map((x,j)=>mod(x-mu*v[j])));for(let i=0;i<A.free.length;i++)eq.push(cols.map(c=>c[i]))}
let L=kernel(eq,K.length);if(L.length!==1)throw Error("eigenline dimension "+L.length);let v=Array.from({length:A.free.length},(_,i)=>mod(K.reduce((s,r,j)=>s+L[0][j]*r[i],0)));
let prime=n=>n>=2&&Array.from({length:Math.floor(Math.sqrt(n))-1},(_,i)=>i+2).every(d=>n%d);
let primes=[];for(let p=2;p<=380;p++)if(prime(p)){let mu=1406%p===0?({2:7,19:11,37:1})[p]:mod(1+chi(p)*p);let w=A.hecke(v,p);if(!w.every((x,j)=>mod(x-mu*v[j])===0))throw Error("eigen at "+p+" expected "+mu);primes.push(p)}
console.log("all",primes.length,"prime coefficients including U2=7 U19=11 U37=1", "verified");
console.log("normalised relative eigenvector",JSON.stringify(v));
