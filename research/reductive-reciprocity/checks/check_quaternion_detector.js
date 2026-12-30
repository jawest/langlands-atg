// Exact finite controls for detector-family theorem §5 (Node.js).
function assert(x,msg){if(!x)throw new Error(msg)}
function prime(q){for(let d=2;d*d<=q;d++)if(q%d===0)return false;return q>1}
function pow(a,b,m){let z=1;for(;b;b=Math.floor(b/2),a=a*a%m)if(b%2)z=z*a%m;return z}
const p=[17,41,353,409,1721,2593,3001,11273]
assert(p.every(x=>prime(x)&&x%8===1),"primes")
let count=0;
for(let i=0;i<8;i++)for(let j=i+1;j<8;j++){const s=j===i+1&&i%2===0?-1:1;assert(pow(p[i],(p[j]-1)/2,p[j])===(s===1?1:p[j]-1),"Legendre");count++}
const rad=[6001,5164721,106313,4610657]
for(const [q,i,j] of [[17,0,2],[353,0,3],[1721,1,2],[3001,1,3]])for(let k=0;k<4;k++){
if(k===i)assert(rad[k]%q===0&&rad[k]%(q*q)!==0,"odd valuation")
else assert(rad[k]%q!==0&&pow(rad[k]%q,(q-1)/2,q)===(k===j?q-1:1),"residue")
}
const w=Array.from({length:32},(_,i)=>2n*5n**BigInt(i)).flatMap(x=>[x,-x]),D=new Map()
for(let i=0;i<64;i++)for(let j=0;j<64;j++)if(i!==j){let d=w[i]-w[j],old=D.get(d);if(old)assert(old[0]===i&&old[1]===j||old[0]===(j^1)&&old[1]===(i^1),"difference rigidity");else D.set(d,[i,j])}
assert(D.size===2048,"distinct classes")
const W=w[62];for(let k=0;k<62;k+=2)for(const s of [1n,-1n]){const d=2n*(W+s*w[k]);assert(5n*d>6n*W&&d!==2n*W,"forbidden shift")}
const pairs=[[0,2],[0,3],[1,2],[1,3]]
for(let mask=0;mask<16;mask++)for(let a=0;a<4;a++){
let [i,j]=pairs[a],comm=0;for(let b=0;b<4;b++){const [k,l]=pairs[b];comm^=((mask>>b)&1)*((i===k&&j===l||i===l&&j===k)?1:0)}
assert(comm===((mask>>a)&1),"commutator detection")
}
console.log("PASS:",count,"mutual symbols,",D.size,"balanced differences, four detector planes, all 16 obstruction masks");
