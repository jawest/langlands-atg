#!/usr/bin/env node
// Exact controls for COMPACT-UNITARY-ALL-LENGTHS.md. No packages or network.
'use strict';
const assert = require('node:assert/strict');
const N = 72;
const divisors = [1,3,5,15];
const series = (fn = () => 0n) => Array.from({length:N+1}, (_,i) => BigInt(fn(i)));
function multiply(x,y) {
  const z = series();
  for (let i=0;i<=N;i++)
    for (let j=0;j<=N-i;j++) z[i+j] += x[i]*y[j];
  return z;
}
function E(k,d) {
  const z = series();
  z[0] = 1n;
  for (let j=1;j*d<=N;j++) {
    const term = ({2:-24n,4:240n,6:-504n})[k]*BigInt(j)**BigInt(k-1);
    for (let i=j*d;i<=N;i+=j*d) z[i] += term;
  }
  return z;
}
function determinant(rows) {
  const m = rows.map(row=>row.slice());
  let last=1n, sign=1n;
  for (let i=0;i<m.length-1;i++) {
    let k=i;
    while (k<m.length && m[k][i]===0n) k++;
    if (k===m.length) return 0n;
    if (k!==i) { [m[i],m[k]]=[m[k],m[i]]; sign = -sign; }
    for (let j=i+1;j<m.length;j++) for (let h=i+1;h<m.length;h++) {
      const t = m[i][i]*m[j][h]-m[j][i]*m[i][h];
      assert.equal(t%last,0n);
      m[j][h]=t/last;
    }
    last=m[i][i];
  }
  return sign*m[m.length-1][m.length-1];
}
// Torsion-free projective group at level 15, index 24 and four cusps.
const index=15*(3+1)*(5+1)/(3*5), cusps=4, genus=1+index/12-cusps/2;
assert.equal(genus,1);
assert.equal(7*(genus-1)+3*cusps,12);
assert.equal((7*8-4*2)/12,4);  // 12 c_3(8) = -4
for (const c of divisors) {
  function gcd(a,b) {return b?gcd(b,a%b):a;}
  const order24 = divisors.reduce((s,d)=>s+15*gcd(c,d)**2/(c*d),0);
  assert.equal(order24,24);
}
const H=series(i=>Number(i===1));
for (const d of divisors) for (let j=d;j<=N;j+=d)
  for (let i=N;i>=j;i--) H[i]-=H[i-j];
const H2=multiply(H,H), H3=multiply(H2,H);
const basis=[
  ...divisors.map(d=>multiply(H,E(6,d))),
  ...divisors.map(d=>multiply(H2,E(4,d))),
  ...divisors.slice(1).map(d=>{
    const ed=E(2,d);
    return multiply(H3,E(2,1).map((v,i)=>v-BigInt(d)*ed[i]));
  }),
  multiply(H2,H2)
];
const T2=(f,i)=>f[2*i]+(i%2===0 ? 128n*f[i/2] : 0n);
const B=Array.from({length:12},(_,j)=>basis.map(f=>f[j+1]));
const C=B.map((_,j)=>basis.map(f=>T2(f,j+1)+22n*f[j+1]));
const v=[13,-351,-1625,43875,4200,-37800,105000,-945000,
         -171500,-171500,171500,0].map(BigInt);
const dot=row=>row.reduce((s,t,i)=>s+t*v[i],0n);
const db=determinant(B), minor=determinant(C.slice(1).map(r=>r.slice(1)));
assert.equal(db,406132401345154177775645491200000n);
assert.equal(minor,835893960692016821141211368443084800000000n);
assert.equal(db%17n,4n);
assert.equal(minor%17n,3n);
assert.equal(determinant(C),0n);
assert(C.every(row=>dot(row)===0n));
assert.equal(dot(B[0]),41912n);
const f=series(i=>{
  const t=dot(basis.map(g=>g[i]));
  assert.equal(t%41912n,0n);
  return t/41912n;
});
assert.deepEqual(f.slice(1,13),[1,-22,27,356,-125,-594,-420,-5016,729,2750,-2944,9612].map(BigInt));
for (let i=1;i<=N/2;i++) assert.equal(T2(f,i),-22n*f[i]);
for (const p of [3,5]) for (let i=1;i<=N/p;i++) assert.equal(f[i*p],f[p]*f[i]);
console.log('Weight 8 level 15: dimension 12, new dimension 4');
console.log('det B = '+db+' (4 mod 17), det C = 0');
console.log('C[2..12,2..12] determinant = '+minor+' (3 mod 17)');
console.log('Cv=0, normalization 41912, a[1..12] = '+f.slice(1,13).join(','));
console.log('T2 through index 36, U3 through 24, U5 through 14: PASS');

const square7=x=>[1,2,4].includes((x%7+7)%7);
assert([11,23,29].every(square7));
assert([3,5,-1].every(x=>!square7(x)));
assert.equal((7*7)%8,1);
assert.equal(8/2,4); // order after squaring a primitive eighth root
assert.equal(7%4,3);
function prime(p) {for(let d=2;d*d<=p;d++) if(p%d===0) return false;return p>1;}
const inert=[];
for (let p=3;p<500;p+=2) if (prime(p)&&p!==7) {
  const splits=Array.from({length:p},(_,j)=>(j*j+7)%p).includes(0);
  assert.equal(splits,square7(p));
  if(!splits) inert.push(p);
}
assert(inert.length>=32);
const copies=(n,x)=>Array(n).fill(x);
const ranks=parts=>[0,1,2,3,4].map(j=>parts.reduce((s,d)=>s+Math.max(d-j,0),0));
// A pair [d,t] encodes S_d twisted by nu^(t/2).
function weights(blocks) {
  return blocks.flatMap(([d,t])=>Array.from({length:d},(_,i)=>t+d-1-2*i)).sort((a,b)=>a-b);
}
function paired(d,t) {return [[d,t],[d,-t]];}
let checks=0, partitions=0;
for (let b=2;b<=64;b++) {
  const e=+(b%2===0), k=b+1+e;
  assert.equal(k%2,0);
  const compact=[b,-b-2*e].flatMap(t=>Array.from({length:b},(_,i)=>t+b-1-2*i));
  assert.deepEqual(compact.map((t,i)=>(t-(2*b-1-2*i))/2),[...copies(b,0),...copies(b,-e+0)]);
  const realLabels=[b*(b-1)/2,b*b+b*(b-1)/2];
  assert.equal((realLabels[0]+realLabels[1])%2,b%2);
  assert.equal((b-1)*(realLabels[0]+realLabels[1])%2,0);
  let M=1;
  for (let m=1;m<=32;m++) {
    M=M*(inert[m-1]%7)%7;
    const a=(b+m)%2;
    assert.equal(+!square7((-1)**b*M),a);
    assert.equal((b+m+a)%2,0);
    assert.equal(b*(1+m+a)%2,0);
    checks++;
  }
  const shifts=Array.from({length:b},(_,i)=>b-1-2*i);
  const mixed=shifts.map(t=>[2,t]);
  const anti=shifts.flatMap(t=>[[1,t],[1,t]]);
  function test(blocks,reference,expectedRanks) {
    assert.deepEqual(weights(blocks),weights(reference));
    assert.deepEqual(ranks(blocks.map(z=>z[0])),[2*b,...expectedRanks,0]);
    partitions++;
  }
  test(mixed,mixed,[b,0,0]);
  if(e) {
    const outer=shifts.filter(t=>t>=3);
    test([[3,0],[1,0],...outer.flatMap(t=>paired(2,t))],mixed,[b,1,0]);
    const outerAnti=outer.flatMap(t=>[...paired(1,t),...paired(1,t)]);
    test([[2,0],[2,0],...outerAnti],anti,[2,0,0]); // ramified 7 or distinct A
    test([[2,0],...paired(1,1),...outerAnti],anti,[1,0,0]); // repeated at Z
  } else {
    test([[4,0],[2,0],...shifts.filter(t=>t>=4).flatMap(t=>paired(2,t))],mixed,[b+1,2,1]);
    test(anti,anti,[0,0,0]); // evaluated at A, Z and optional 7
  }
}
assert.deepEqual(ranks([3,2,2,2,2,1]),[12,6,1,0,0]);
assert.equal(12*11*10*9*8*7/(6*5*4*3*2),924);
console.log('Residue checks for odd primes below 500, plus the order-8 repair: PASS');
console.log(checks+' parity cases (2 <= b <= 64, 1 <= m <= 32): PASS');
console.log(partitions+' partition and semisimple-weight checks, plus dimension 924: PASS');
console.log('Scope: finite arithmetic only. No automorphic theorem is machine-verified.');
