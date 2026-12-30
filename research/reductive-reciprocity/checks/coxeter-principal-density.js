// Exact finite checks for coxeter-principal-density.md; run with node.
// No third-party dependencies.
const assert=(c,m)=>{if(!c)throw new Error(m)};
const rows=[["G2",[[2,-1],[-3,2]]],["F4",[[2,-1,0,0],[-1,2,-2,0],[0,-1,2,-1],[0,0,-1,2]]],["E8",[[2,-1,0,0,0,0,0,0],[-1,2,-1,0,0,0,0,0],[0,-1,2,-1,0,0,0,-1],[0,0,-1,2,-1,0,0,0],[0,0,0,-1,2,-1,0,0],[0,0,0,0,-1,2,-1,0],[0,0,0,0,0,-1,2,0],[0,0,-1,0,0,0,0,2]]]];
function degreeData(A) {
  const n=A.length, roots=[], seen=new Set();
  function add(v) { const key=v.join(','); if(!seen.has(key)){seen.add(key);roots.push(v)} }
  for(let i=0;i<n;i++)add(Array.from({length:n},(_,j)=>i===j?1:0));
  // The coroot system: s_j(b)=b-<alpha_j,b> alpha_j^vee.
  for(let k=0;k<roots.length;k++)for(let j=0;j<n;j++){
    const v=roots[k].slice();
    v[j]-=A[j].reduce((s,a,i)=>s+a*v[i],0);
    add(v);
  }
  const positive=roots.filter(v=>v.every(x=>x>=0));
  const dims=[];
  for(let i=0;i<n;i++){
    let num=1n,den=1n;
    for(const v of positive){
      const height=v.reduce((a,b)=>a+b,0);
      num*=BigInt(height+v[i]); den*=BigInt(height);
    }
    assert(num%den===0n,"Weyl dimension not integral");
    dims.push(String(num/den));
  }
  return {roots:roots.length,positive:positive.length,dims};
}
const exp=[
 {h:6,roots:12,dim:7,dims:["7","14"]},
 {h:12,roots:48,dim:26,dims:["52","1274","273","26"]},
 {h:30,roots:240,dim:248,dims:["3875","6696000","6899079264","146325270","2450240","30380","248","147250"]}];
function gcd(a,b){return b?gcd(b,a%b):a}
const phi=n=>Array.from({length:n},(_,i)=>i+1).filter(i=>gcd(i,n)===1).length;
for(let i=0;i<rows.length;i++){
  const [type,A]=rows[i], e=exp[i], rank=A.length;
  const d=degreeData(A);
  assert(d.roots===e.roots&&2*d.positive===d.roots,"root count");
  assert(JSON.stringify(d.dims)===JSON.stringify(e.dims),"Weyl dimension list");
  const ds=d.dims.map(BigInt), min=ds.reduce((a,b)=>a<b?a:b);
  assert(min===BigInt(e.dim)&&ds.filter(x=>x===min).length===1,"unique minimum");
  assert(phi(e.h)===rank,"cyclotomic full degree");
  for(let j=1;j<=rank+1;j++)assert(j%e.h!==0,"A cycle unexpectedly permits primitive eigenvalue");
  for(let j=1;j<=rank;j++)assert(j%e.h!==0 && 2*j%e.h!==0,"signed cycle unexpectedly permits primitive eigenvalue");
  console.log(type, JSON.stringify(d), "h="+e.h, "phi(h)="+rank);
}
console.log("All exact finite checks passed.");
