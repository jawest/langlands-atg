// Exact finite certificate for INNER-SPEH-EISENSTEIN-465.md
// Coefficient vectors: LMFDB 465.2.i.c, underlying mf_hecke_nf ap,
// https://www.lmfdb.org/ModularForm/GL2/Q/holomorphic/data/465.2.i.c
// Only the 31 primes at/below the fixed-character Sturm bound are used.
// Run: node check_inner_speh_465.js
const assert=(x,msg)=>{if(!x)throw Error(msg)};
const mod=(x,p)=>((x%p)+p)%p;
function pow(a,e,m){let r=1;a=mod(a,m);for(;e;e>>=1,a=a*a%m)if(e&1)r=r*a%m;return r}
function dlog(q,g){const log=new Map();for(let i=0,x=1;i<q-1;i++,x=x*g%q)log.set(x,i);assert(log.size===q-1,"primitive root");return log;}
const lp=dlog(31,3),psi=p=>p%31===0?0:pow(4,lp.get(p%31)%3,7);
const v=6,F=[3,-12,19,-15,10,-3,1],evalpoly=(cs,v,m)=>cs.reduceRight((x,c)=>mod(x*v+c,m),0);
assert(evalpoly(F,v,7)===0,"field root");
// coefficient ring coordinates: 1,beta_1,...,beta_5,
// from https://www.lmfdb.org/ModularForm/GL2/Q/holomorphic/465/2/i/c/
const basis=[1,mod(v*v-v+2,7),mod((-1*v**5+v**4-8*v**3+5*v*v-18*v+6)*5,7),mod(v**4-2*v**3+6*v*v-5*v+3,7),mod((-2*v**5+5*v**4-16*v**3+19*v*v-21*v+9)*5,7),mod((2*v**5-5*v**4+19*v**3-22*v*v+30*v-9)*5,7)];
assert(JSON.stringify(basis)===JSON.stringify([1,4,6,3,3,6]),"basis");
assert(mod(-basis[4],7)===psi(406),"character generator");
const ap=[[2,[-1,0,0,-1,0,0]],[3,[1,0,0,0,-1,0]],[5,[0,0,0,0,1,0]],[7,[-1,0,1,0,1,0]],[11,[0,-2,0,0,-3,2]],[13,[0,1,-1,-1,1,-1]],[17,[0,0,0,0,0,1]],[19,[-1,0,-1,0,1,3]],[23,[0,-2,0,-1,0,0]],[29,[6,0,0,1,0,0]],[31,[-2,-2,0,1,-1,3]],[37,[3,0,-3,0,-3,2]],[41,[0,-2,2,2,4,2]],[43,[5,0,0,0,-5,-1]],[47,[1,-1,0,3,0,0]],[53,[0,-3,-1,-1,-3,3]],[59,[1,0,3,0,-1,3]],[61,[-6,2,0,-1,0,0]],[67,[0,-7,3,3,-6,7]],[71,[0,-2,-1,-1,-2,2]],[73,[0,2,-4,-4,-3,-2]],[79,[-5,0,-1,0,5,-5]],[83,[0,3,1,1,1,-3]],[89,[3,1,0,-5,0,0]],[97,[-9,0,0,-4,0,0]],[101,[-1,4,0,1,0,0]],[103,[0,0,0,0,13,0]],[107,[2,0,-1,0,-2,-5]],[109,[-1,1,0,3,0,0]],[113,[0,4,-2,-2,-2,-4]],[127,[12,0,-3,0,-12,2]]];
const pl=[];for(let p=2;p<=128;p++)if(!pl.some(x=>x*x<=p&&p%x===0))pl.push(p);
assert(JSON.stringify(ap.map(x=>x[0]))===JSON.stringify(pl),"all primes through Sturm bound");
for(const [p,vec]of ap){
  const a=mod(vec.reduce((s,x,i)=>s+x*basis[i],0),7);
  const target=465%p===0?({3:5,5:3,31:1}[p]):mod(1+psi(p)*p,7);
  assert(a===target,"prime "+p);
}
console.log("465.2.i.c: all",ap.length,"prime coefficients through 128 agree");
// Characteristic-zero dimension formula; use roots of unity in the
// integers of Q(zeta_6), written as a+b*z with z^2=z-1.
const zpow=[[1,0],[0,1],[-1,1],[-1,0],[0,-1],[1,-1]];
function gcd(a,b){return b?gcd(b,a%b):a}
function squarefreeDim(N,q,g,m){
  let dl=dlog(q,g),P=[];for(let j=2,tmp=N; j<=tmp;j++)if(tmp%j===0){P.push(j);tmp/=j;assert(tmp%j!==0,"squarefree")}
  const mu=P.reduce((s,x)=>s*(x+1),1),c=2**P.length;
  function e(type){let a=0,b=0;for(let x=0;x<N;x++)if(gcd(x,N)===1&&mod(x*x+(type===3?x:0)+1,N)===0){
    const [u,w]=zpow[mod(dl.get(x%q)*(6/m),6)];a+=u;b+=w;}
    assert(b===0,"elliptic sum rational");return a;
  }
  const e2=e(2),e3=e(3),dim=(mu-3*e2-4*e3-6*c)/12;
  assert(Number.isInteger(dim),"integer dim");return {N,mu,c,e2,e3,dim};
}
for(const [q,g,m,p,r,expected]of [[31,3,3,3,5,22],[37,2,6,2,19,58]]){
  const rows=[q*p*r,q*r,q*p,q].map(N=>squarefreeDim(N,q,g,m));
  const d=rows[0].dim-2*rows[1].dim-2*rows[2].dim+4*rows[3].dim;
  assert(d===expected,"new dimension");console.log("char-zero dimensions",JSON.stringify(rows),"new",d);
}
// Exact generalized Bernoulli residues q0*B1 modulo ell.
function bernoulli(ell,q,gq,gl,m,u,p1,p2){
 const M=ell*ell,dl=dlog(q,gq),z=pow(pow(gl,ell,M),(ell-1)/m*u,M);
 const chi=(a,s=1)=>pow(z,mod(s*dl.get(a%q),m),M);
 assert(chi(q-1)===1&&chi(ell)%ell!==1,"even and local nontrivial");
 for(const p of [q,p1,p2])assert(dlog(ell,gl).has(p%ell)&&gcd(dlog(ell,gl).get(p%ell),ell-1)===1,"primitive at S");
 for(const p of [p1,p2])assert(chi(p)*p*p%ell===1,"Steinberg residual condition");
 const rows=[];for(let r=1;r<=(ell-3)/2;r++){
  let row=[];for(const [s,k]of [[-1,-1-2*r],[1,1-2*r]]){
   let sum=0;
   for(let a=1;a<q*ell;a++)if(a%q&&a%ell)sum=mod(sum+a*chi(a,s)*pow(pow(a,ell,M),mod(k,ell-1),M),M);
   assert(sum%ell===0&&sum!==0,"Bernoulli unit");
   row.push(sum/ell);
  }rows.push(row);
 }return rows;
}
console.log("Bernoulli ell=7",JSON.stringify(bernoulli(7,31,3,3,3,2,3,5)));
console.log("Bernoulli ell=13",JSON.stringify(bernoulli(13,37,2,2,6,5,2,19)));
// Cyclotomic units in F_ell[x]/x^(ell-1), x=zeta_ell-1.
function cyclo(p,g){
 const d=p-1,one=Array(d).fill(0);one[0]=1;
 function mp(a,b){let r=Array(d).fill(0);for(let i=0;i<d;i++)for(let j=0;j<d-i;j++)r[i+j]=(r[i+j]+a[i]*b[j])%p;return r}
 function pp(a,e){let r=one;for(;e;e>>=1,a=mp(a,a))if(e&1)r=mp(r,a);return r}
 function zp(k){k=mod(k,p);let r=Array(d).fill(0);r[0]=1;for(let j=1;j<=Math.min(k,d-1);j++)r[j]=r[j-1]*(k-j+1)*pow(j,p-2,p)%p;return r}
 function sp(a,k){let x=zp(k);x[0]=mod(x[0]-1,p);let r=Array(d).fill(0),z=one;for(let i=0;i<d;i++){for(let j=0;j<d;j++)r[j]=(r[j]+a[i]*z[j])%p;z=mp(z,x)}return r}
 let sum=Array(d).fill(0);for(let m=0;m<g;m++){let z=zp(m);for(let j=0;j<d;j++)sum[j]=(sum[j]+z[j])%p}
 let h=g%2===1?(g-1)/2:(g+p-1)/2,u0=mp(zp(-h),sum),out=[];
 assert(JSON.stringify(sp(u0,p-1))===JSON.stringify(u0),"real unit");
 for(let b=2;b<=p-3;b+=2){
   let u=one;for(let j=0;j<d/2;j++)u=mp(u,pp(sp(u0,pow(g,j,p)),pow(g,mod(-b*j,p-1),p)));
   u=pp(u,d);
   assert(u[0]===1&&u.slice(1,b).every(x=>x===0)&&u[b]!==0,"local unit power");
   out.push([b,u[b]]);
 }return out;
}
console.log("nonzero local projected unit coefficients ell=7",JSON.stringify(cyclo(7,3)));
console.log("nonzero local projected unit coefficients ell=13",JSON.stringify(cyclo(13,2)));
console.log("All finite checks passed.");
