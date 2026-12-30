// Exact finite regular Q8 x C2 controls. Run node.
// Encoding 2*a+s for Q8, a=0,1,2,3 denotes 1,i,j,k; s denotes sign.
const assert = require('node:assert/strict');
const tab=[[0,2,4,6],[2,1,6,5],[4,7,1,2],[6,4,3,1]];
const qm=(a,b)=>tab[a>>1][b>>1]^((a^b)&1);
const mul=(a,b)=>qm(a&7,b&7)|((a^b)&8);
const gcd=(a,b)=>b?gcd(b,a%b):a;
const E=[...Array(16).keys()];
for(const a of E)for(const b of E)for(const c of E)assert.equal(mul(mul(a,b),c),mul(a,mul(b,c)));
const m=E.map(g=>{let seen=new Set(), lens=[];for(const x of E)if(!seen.has(x)){let y=x,l=0;do{seen.add(y);y=mul(g,y);l++}while(y!==x);lens.push(l)}return lens.reduce(gcd)});
const chars=[];
for(let k=0;k<65536;k++){if(k&1)continue;let ok=true;for(const a of E){for(const b of E)if(((k>>mul(a,b))&1)!==(((k>>a)^(k>>b))&1)){ok=false;break}if(!ok)break}if(ok)chars.push(k)}
assert.equal(chars.length,8);
const good=chars.filter(k=>E.every(g=>!((k>>g)&1)||(m[g]/gcd(m[g],2))%2===0));
assert.equal(good.length,4);
assert.ok(good.every(k=>!(k>>8&1)));
console.log('8 sign characters; 4 allowed by the cycle-length test; global squares trivial.');
