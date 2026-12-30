// Local partition test for scalar Speh criterion, exact integer arithmetic.
// All compositions up to k=8, local s=1..6, one or two block lengths b<=7.
// This is a small check, not a proof of the arithmetic lifting theorem.
const comp=k=>k===0?[[]]:Array.from({length:k},(_,i)=>comp(k-i-1).map(c=>[i+1,...c])).flat()
const choices=[]
for(let s=1;s<=6;s++)for(let a=1;a<=7;a++){choices.push({s,bs:[a]});for(let b=a;b<=7;b++)choices.push({s,bs:[a,b]})}
const target=(k,{s,bs})=>bs.flatMap(b=>{let r=b%s,q=(b-r)/s;if(!r)return Array(k).fill(b);return Array.from({length:k/s},()=>[...Array(r).fill(s*(q+1)),...(q?Array(s-r).fill(s*q):[])]).flat()}).sort((a,b)=>a-b).join(",")
const cg=(a,b)=>Array.from({length:Math.min(a,b)},(_,i)=>Math.abs(a-b)+1+2*i)
let tests=0
for(let k=1;k<=8;k++){const C=comp(k),valid=choices.filter(g=>g.bs.every(b=>b%g.s===0||k%g.s===0))
for(const g of valid){const all=g.bs.every(b=>b%g.s===0)
for(const ls of C){const actual=g.bs.flatMap(b=>ls.flatMap(l=>cg(b,l))).sort((a,b)=>a-b).join(",")===target(k,g)
const pred=all?ls.every(l=>l===1):g.s>=2&&g.bs.every(b=>g.s===2?b%2===1:b===1)&&ls.every(l=>l===g.s)
if(actual!==pred)throw Error(JSON.stringify({k,g,ls,actual,pred}))
tests++}}}
console.log("PASS: "+tests+" local repeated-block/composition cases")
