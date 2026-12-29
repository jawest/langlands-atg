# A rank-372 witness for ternary depth ten

**The sufficient stabilization rank drops from 550 to 372.** For \(p=3,\ B=4,\ v_3(j)=2\), the exact minimum depth is ten in every rank \(n\ge372\), in the same inherited, quotient-point-marked one-standard-leg model.

The improvement uses unequal residue windows and three explicit polynomial corrections. It saves 178 ranks, approximately 32.4%. This does not establish the first rank of equality.

## 1. The compressed witness

Use \(A=\mathcal O[z]/z^{372}\) and \(T(z)=(1+z)^4-1\). Define ten polynomials
\[
 f_i(z)=z^{b_i}u_i(z).
\]
Their starting degrees, correction factors and extraction widths are as follows. The rows are ordered by increasing starting degree.

| \(i\) | \(b_i\) | \(u_i(z)\) | Width \(w_i\) | Coefficient in \(v\) |
|---:|---:|---|---:|---:|
| 0 | 0 | \(1+z^{12}+z^{15}+z^{22}+z^{23}\) | 55 | \(3^9\) |
| 1 | 55 | \(1\) | 31 | \(3^8\) |
| 5 | 86 | \(1\) | 31 | \(3^7\) |
| 9 | 117 | \(1\) | 55 | \(3^6\) |
| 2 | 173 | \(1\) | 31 | \(3^5\) |
| 6 | 204 | \(1+z^4+z^5\) | 37 | \(3^4\) |
| 7 | 241 | \(1\) | 31 | \(3^3\) |
| 3 | 273 | \(1+2z^4+2z^5\) | 37 | \(3^2\) |
| 4 | 310 | \(1\) | 31 | \(3\) |
| 8 | 341 | \(1\) | 31 | \(1\) |

Let \(v\) be the sum of the last column times the respective \(f_i\). The displayed windows are disjoint, and the last ends exactly at degree 371.

Write \(I=(T^a v:a\in\mathbf Z)\) for the orbit ideal in \(A\). The arithmetic assertion to prove is
\[
 \boxed{T^9v-v\notin3^{10}A+(3,z)I.}
 \tag{1}
\]

## 2. Why these shorter windows work

Use \(R=\mathbf F_3[z]/z^{55}\) and
\[
 \eta_a=\frac{(1+z)^{4^a}-1}{z},\qquad
 Q(X)=\prod_{a=0}^{8}(X-\eta_a)\in R[X].
\]
Set
\[
 \Phi_i(X)=X^{b_i}u_i(zX).
\]
In \(R[X]/Q(X)\), there is a unique relation
\[
 \sum_{i=0}^9 c_i(z)\Phi_i(X)=0,\qquad c_9=1.
 \tag{2}
\]
Indeed modulo \(z\), \(Q=X^9-1\) and \(b_i\equiv i\bmod9\) for \(0\le i<9\). Thus the first nine columns reduce to the standard basis and remain invertible.

The finite coefficient computation in the replay gives, in index order \(0,\ldots,9\),
\[
 \operatorname{ord}_z(c_i)
 =(0,24,24,18,24,24,18,24,24,0).
\]
In particular
\[
 w_i=55-\operatorname{ord}_z(c_i).
\]
These positive coefficient orders are precisely what allows the shorter windows.

Let \(P(X)=\sum_i c_i\Phi_i(X)=Q(X)C(X)\). Modulo \(z\),
\[
 P(X)=X^{117}-1,\qquad
 Q(X)=X^9-1,
\]
so \(C(1)\bmod z=13\bmod3=1\). The quotient therefore evaluates to a unit at all the nodes.

The published node-order calculation applies without raising the nodes to a common exponent:
\[
 \operatorname{ord}_z(\eta_a-\eta_b)=3^{1+v_3(a-b)}-1.
\]
It follows that
\[
 \operatorname{ord}_zP(\eta_a)\ge54
\]
for every integer \(a\), with equality at \(a=9\). The latter order is
\[
 6\cdot2+2\cdot8+26=54.
\]

For a polynomial \(f\) in the additive group \(I+3^{10}A\), let \(E_i(f)\) extract the \(w_i\) coefficients starting at \(b_i\), divide by the power of three in the last column of the table, and reduce modulo three. These divisions are integral. Earlier rows carry an extra factor of three, and later rows cannot reach the window.

For every multiplier \(b(z)\in A\),
\[
 E_i(bT^av)=\bar b\,\Phi_i(\eta_a)\pmod{z^{w_i}}.
\]
Consequently the additive functional
\[
 \mathcal E(f)=\sum_i c_i(z)E_i(f)\pmod{z^{55}}
\]
is well-defined and satisfies
\[
 \mathcal E(bT^av)=\bar b\,P(\eta_a).
\]
It kills \(3^{10}A\), \(3I\) and \(zI\). Its value on \(T^9v-v\) has a nonzero coefficient at \(z^{54}\). This proves (1).

## 3. Actual geometric modification

Use the primitive integral quotient \(\rho:J\to P\), its full perverse kernel \(K\), and the ordinary cyclic projective test in the [rank theorem](https://github.com/jawest/langlands-atg/blob/main/paper/gln-double-modification.md).

Define \(V_a=(T^av)(N_J)\) and take
\[
 \Lambda=3^{10}J+\sum_a3V_a(J)+\sum_aV_a(K).
\]
This is a finite-index, flat inherited modification. Cayley–Hamilton gives a finite orbit span stable in both transport directions. Its exact test is
\[
 L=3^{10}A+(3,z)I.
\]
The equality uses \(M(K)=zA\) and exactness of the ordinary projective test.

The marked map \(3V_0\) genuinely descends on reduction, since
\[
 3V_0(K)\subseteq3\Lambda.
\]
This checks the full geometric kernel before projection.

The descended class reads \(3v\). By (1),
\[
 3(T^9v-v)\notin3L.
\]
The quotient-normalization multiplier acts trivially on its reduced marked orbit, since \(z(3T^av)\in3L\). Thus the actual marked comparison survives. The reduced transport is unipotent, so survival at nine implies survival at every difference of valuation two.

The absolute depth-ten lower bound and geometric shifting from [the eventual-depth note](https://github.com/jawest/langlands-atg/blob/main/paper/eventual-marked-depth.md) then give the claimed result in all ranks at least 372.

## 4. Exact replay

The replay checks relation (2) coefficientwise through degree 54, and also computes the raw substitutions at precision \(3^{10}\) on all 372 coefficients through three blocks of nine consecutive powers.

The extraction widths in index order were
\[
 (55,31,31,37,31,31,37,31,31,55).
\]
The 27 detector readings were nine zeros, nine ones, and nine twos. Every coefficient below the detector degree vanished.

The following standalone JavaScript reproduces both checks using `node`.

```javascript
const B=[0,55,173,273,310,86,204,241,341,117], n=372;
const f=[
  [0,12,15,22,23],[0],[0],[0,4,4,5,5],[0],
  [0],[0,4,5],[0],[0],[0]
];
const ord=[0,1,5,9,2,6,7,3,4,8], K=55;
const Z=()=>Array(K).fill(0);
const ok=t=>{if(!t) throw Error("check failed");};
const add=(a,b,s=1)=>a.map((x,i)=>(x+s*b[i]+9)%3);

function mul(a,b){
  let u=Z();
  for(let i=0;i<K;i++)
    for(let j=0;j<K-i;j++)u[i+j]+=a[i]*b[j];
  return u.map(x=>x%3);
}

const one=Z();
one[0]=1;

// Q(X) over F_3[z]/z^55.
let Q=[one],x=one;
for(let a=0;a<9;a++){
  Q=[...Q,Z()].map((_,i)=>
    add(Q[i-1]||Z(),mul(x,Q[i]||Z()),-1));
  let t=mul(mul(x,x),x),v=mul(t,x);
  x=x.map((c,i)=>
    (c+(t[i-2]||0)+(v[i-3]||0))%3);
}

// Remainders of X^b modulo Q.
const rem=[Array.from({length:9},(_,i)=>i?Z():one)];
for(let b=1;b<n;b++){
  let a=rem[b-1];
  rem.push(a.map((_,j)=>
    add(a[j-1]||Z(),mul(a[8],Q[j]),-1)));
}

// Solve the relation, one z coefficient at a time.
// Repeated exponents in f encode coefficient two.
const c=B.map(Z);
c[9][0]=1;

function check(d){
  let r=Array(9).fill(0);
  for(let i=0;i<10;i++)
    for(let h of f[i])
      for(let j=0;j<=d-h;j++)
        for(let k=0;k<9;k++)
          r[k]=(r[k]+c[i][j]*rem[B[i]+h][k][d-h-j])%3;
  return r;
}

for(let d=0;d<K;d++){
  let r=check(d);
  for(let i=0;i<9;i++)c[i][d]=(3-r[i])%3;
  ok(check(d).every(t=>t===0));
}

const widths=c.map(a=>K-a.findIndex(x=>x));
let w=Array(n).fill(0);
ord.forEach((i,r)=>{
  ok(B[i]+widths[i]<=(r===9?n:B[ord[r+1]]));
  for(let h of f[i])w[B[i]+h]+=3**(9-r);
});

// Raw integral substitution modulo 3^10.
function T(a){
  let u=Array(n).fill(0);
  for(let i=n-1;i>=0;i--){
    for(let j=n-1;j>0;j--)
      u[j]=(4*u[j-1]+6*(u[j-2]||0)+
            4*(u[j-3]||0)+(u[j-4]||0))%59049;
    u[0]=a[i];
  }
  return u;
}

let readings=[];
for(let a=0;a<27;a++){
  let g=Z();
  ord.forEach((i,r)=>{
    let window=Z();
    for(let j=0;j<widths[i];j++){
      let x=w[B[i]+j]/3**(9-r);
      ok(Number.isInteger(x));
      window[j]=x%3;
    }
    g=add(g,mul(window,c[i]));
  });
  ok(g.slice(0,54).every(t=>t===0));
  readings.push(g[54]);
  w=T(w);
}
ok(readings[9]!==readings[0]);
console.log(widths,readings);
```

