// Exact regression for fixed minimal-string polynomial division.
// Laurent translations are immaterial: arrays are indexed from any integer.
function decode(m,k){if(!Number.isInteger(k)||k<1||m.some(x=>!Number.isSafeInteger(x)||x<0))throw Error("bad input");let v=m.slice(),q=Array(Math.max(0,m.length-k+1)).fill(0);for(let j=0;j<v.length;j++){if(v[j]<0)return null;if(v[j]===0)continue;if(j+k>v.length)return null;let a=v[j];q[j]=a;for(let t=0;t<k;t++){v[j+t]-=a;if(v[j+t]<0)return null}}return q}
function enc(q,k){const m=Array(q.length+k-1).fill(0);for(let j=0;j<q.length;j++)for(let t=0;t<k;t++)m[j+t]+=q[j];return m}
const assert=(b)=>{if(!b)throw Error("failed")};let count=0;
for(let k=1;k<=8;k++)for(let mask=0;mask<729;mask++){let a=mask,q=[];for(let j=0;j<6;j++){q.push(a%3);a=Math.floor(a/3)}assert(JSON.stringify(decode(enc(q,k),k))===JSON.stringify(q));count++}
assert(decode([1,1,1],2)===null);
assert(decode([1,2,2,1],2).join()==="1,1,1");
assert(decode([1,1,1,1],2).join()==="1,0,1");
assert(decode([1,1,0,1,1],2).join()==="1,0,0,1");
console.log(count+" overlapping-string exact tests passed");
