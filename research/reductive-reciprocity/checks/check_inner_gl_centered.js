// Exhaustive exact check of the centered spectral decoder in
// INNER-GL-FULL-CLOSURE-DRAFT.md §6. Twice the center is integral.
// No floating-point operations, external dependencies, or Lean claims.
"use strict";
function assert(b,msg){if(!b)throw Error(msg||"assertion failed")}
function decode(m,lo,k,c2){
  const v=m.slice(), blocks=[];
  while(v.some(x=>x!==0)){
    let a=-1,far=-1;
    for(let i=0;i<v.length;i++)if(v[i]>0){
      const f=Math.abs(2*(lo+i)-c2);
      if(f>far){far=f;a=i}
    }
    if(a<0)return null;
    const L=far+1;
    if(L%k!==0||(c2-far)%2!==0)return null;
    const l=(c2-far)/2-lo, r=(c2+far)/2-lo;
    if(l<0||r>=v.length)return null;
    const mult=v[a];
    for(let i=l;i<=r;i++){v[i]-=mult;if(v[i]<0)return null}
    blocks.push([L,mult]);
  }
  return blocks;
}
function starts(m,lo,k){
  let v=m.slice(),q=Array(m.length).fill(0);
  for(let j=0;j<v.length;j++){
    if(v[j]<0)return null;
    let a=v[j]; if(!a)continue;
    if(j+k>v.length)return null;
    q[j]=a;for(let t=0;t<k;t++){v[j+t]-=a;if(v[j+t]<0)return null}
  }
  return q;
}
function expected(lo,n,k,c2){
  const cand=[];
  for(let L=1;L<=n;L++)if(L%k===0&&(c2-L+1)%2===0){
    const l=(c2-L+1)/2-lo,r=l+L-1;
    if(l>=0&&r<n)cand.push({L,l,r});
  }
  const result=new Map();
  function rec(h,m,q,blocks){
    if(h===cand.length){
      const key=m.join(",");
      assert(!result.has(key),"distinct centered decompositions");
      result.set(key,{q:q.slice(),blocks:blocks.slice().reverse()});
      return;
    }
    const {L,l,r}=cand[h];
    for(let mult=0;mult<=2;mult++){
      let a=m.slice(),b=q.slice();
      for(let j=l;j<=r;j++)a[j]+=mult;
      if(a.some(x=>x>2))continue;
      for(let j=l;j<=r;j+=k)b[j]+=mult;
      rec(h+1,a,b,mult?blocks.concat([[L,mult]]):blocks);
    }
  }
  rec(0,Array(n).fill(0),Array(n).fill(0),[]);
  return result;
}
let checks=0,accepted=0;
for(let k=1;k<=6;k++)for(let c2=-5;c2<=5;c2++){
  const lo=-4,n=9,exp=expected(lo,n,k,c2);
  for(let mask=0;mask<3**n;mask++){
    let x=mask,m=[];
    for(let j=0;j<n;j++){m.push(x%3);x=Math.floor(x/3)}
    const v=decode(m,lo,k,c2),e=exp.get(m.join(","));
    assert((v!==null)===!!e,"applicability mismatch");
    if(e){
      assert(JSON.stringify(v)===JSON.stringify(e.blocks),"wrong block decomposition");
      assert(JSON.stringify(starts(m,lo,k))===JSON.stringify(e.q),"wrong minimal starts");
      accepted++;
    }
    checks++;
  }
}
console.log(checks+" centered applicability tests passed ("+accepted+" admissible, exact decomposition and quotient)");
