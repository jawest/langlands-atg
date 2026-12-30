// Finite control for FORWARD-WEIL-MENU.md §3. Run with node.
// W = D8 or Q8 times C2^3, N = rotations times C2^3,
// coefficient Z/4 (reflections act by inversion). Finite analog, not a proof of arithmetic inputs.
const assert = require("node:assert/strict");
const mod = x => ((x % 4) + 4) % 4;
const el = [];
for (let a=0;a<4;a++) for (let e=0;e<2;e++) for (let v=0;v<8;v++) el.push([a,e,v]);
let accepted=0, rejected=0, checked=0;
for (const sq of [0,2]) for (let k=0;k<4;k++) for (let mask=0;mask<8;mask++) {
  const psi=([a,e,v])=>mod(k*a+2*((((mask&v).toString(2).match(/1/g)||[]).length)%2));
  const mult=([a,e,v],[b,f,w])=>[mod(a+(e?-b:b)+(e*f?sq:0)),e^f,v^w];
  const good=[];
  for(let t=0;t<4;t++){
    const c=x=>mod(psi(x)+x[1]*t);
    const ok=el.every(x=>el.every(y=>c(mult(x,y))===mod(c(x)+(x[1]?-1:1)*c(y))));
    if(ok)good.push(t);
  }
  const planes=[1,2,4].map(bit=>el.filter(x=>!(x[2]&bit)));
  for(let i=0;i<3;i++){
    const local=[];
    for(let t=0;t<4;t++){
      const c=x=>mod(psi(x)+x[1]*t);
      if(planes[i].every(x=>planes[i].every(y=>c(mult(x,y))===mod(c(x)+(x[1]?-1:1)*c(y)))))local.push(t);
    }
    assert.deepEqual(local,good);
  }
  if(good.length){
    for(const a of good) for(const b of good) for(const c of good){
      checked++;
      assert([a,b,c].every(t=>good.includes(t)));
    }
    accepted++;
  } else rejected++;
}
assert.equal(accepted,48); assert.equal(rejected,16); assert.equal(checked,3072);
console.log({acceptedSplitHomomorphisms:accepted,obstructedHomomorphisms:rejected,triplesChecked:checked});
