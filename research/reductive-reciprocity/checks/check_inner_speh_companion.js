// Exact finite-field replay of the companion local construction.
// This is a regression test; the characteristic-zero proof is in the note.
const assert=(b)=>{if(!b)throw Error("check failed")};
const prime=n=>{if(n<2)return false;for(let d=2;d*d<=n;d++)if(n%d===0)return false;return true};
function trial(s,b){
 let p=2*s+1;while(p<=b||!prime(p))p+=2*s;
 const md=a=>(a%p+p)%p,pow=(a,n)=>{let t=1;while(n){if(n%2)t=md(t*a);a=md(a*a);n=Math.floor(n/2)}return t},inv=a=>pow(a,p-2);
 function mul(a,c){let z=Array(a.length+c.length-1).fill(0);for(let i=0;i<a.length;i++)for(let j=0;j<c.length;j++)z[i+j]=md(z[i+j]+a[i]*c[j]);return z}
 function rank(M){if(!M.length)return 0;M=M.map(x=>x.slice());let r=0;for(let j=0;j<M[0].length&&r<M.length;j++){let i=r;while(i<M.length&&!M[i][j])i++;if(i===M.length)continue;[M[i],M[r]]=[M[r],M[i]];let u=inv(M[r][j]);for(let t=j;t<M[0].length;t++)M[r][t]=md(M[r][t]*u);for(let a=r+1;a<M.length;a++){let v=M[a][j];if(v)for(let t=j;t<M[0].length;t++)M[a][t]=md(M[a][t]-v*M[r][t])}r++}return r}
 let q=Math.floor(b/s),r=b%s,coeff=[];
 if(r){let z=2;while(pow(z,2*s)!==1||Array.from({length:2*s-1},(_,i)=>i+1).some(i=>pow(z,i)===1))z++;
 let roots=Array.from({length:r},(_,i)=>pow(z,mdExp(-(r-1)+2*i,2*s)));
 function mdExp(a,m){return (a%m+m)%m}
 let sum=md(roots.reduce((a,c)=>a+c,0));assert(sum!==0);
 let P=Array(q*s).fill(0).concat([1]);let lam=roots.map(a=>md(a*b*inv(sum)));assert(lam.every(a=>pow(a,s)===pow(lam[0],s)));
 for(let a of lam)P=mul(P,[md(-a),1]);
 let H=[0];for(let j=P.length-1;j>=0;j--){H=mul(H,[1,1]);H[0]=md(H[0]+P[j])}
 while(H.length>b+1&&H[H.length-1]===0)H.pop();assert(H[b]===1&&H[b-1]===0);for(let m=2;m<=Math.min(b,s-1);m++)coeff[m]=md(-H[b-m]);}
 // basis indexed by (row,x degree), grading b-1-row+x degree.
 const n=b*s,grade=i=>b-1-Math.floor(i/s)+i%s;
 function step(v){let w=Array(n).fill(0);for(let i=0;i<n;i++){if(!v[i])continue;let j=Math.floor(i/s),d=i%s;const put=(a,c,z)=>{if(a>=0&&a<b&&c<s)w[a*s+c]=md(w[a*s+c]+v[i]*z)};if(j>0)put(j-1,d,1);if(r){put(j,d+1,1);if(j===0)for(let m=2;m<coeff.length;m++)put(m-1,d+m,coeff[m]||0)}}return w}
 let chains=[];if(!r){for(let j=0;j<s;j++)chains.push([j,b])}else{for(let j=0;j<r;j++)chains.push([j,(q+1)*s]);if(q)for(let j=r;j<s;j++)chains.push([j,q*s])}
 let max=b+s-2,columns=Array.from({length:n},(_,j)=>Array.from({length:n},(_,i)=>i===j?1:0));
 for(let m=0;m<=Math.max(...chains.map(c=>c[1]));m++){for(let g=0;g<=max;g++){const J=Array.from({length:n},(_,i)=>i).filter(i=>grade(i)===g),I=Array.from({length:n},(_,i)=>i).filter(i=>grade(i)===g+m);let a=rank(I.map(i=>J.map(j=>columns[j][i]))),e=chains.filter(([j,L])=>j<=g&&g+m<j+L).length;assert(a===e)}columns=columns.map(step)}
}
let count=0;for(let s=2;s<=9;s++)for(let b=1;b<=2*s+2;b++){trial(s,b);count++}console.log(count+" exact graded local Jordan tests passed");