# The Frobenius relation on modular GL₃ centralizer invariants

Let $W$ have basis $x,y,z$ over a field of characteristic $p$, with $Nx=0,\ Ny=x,\ Nz=y$. Put $u=1+N$, $U=\{1+AN+BN^2\}$, and $D_m=\Gamma^m W$. Take a positive integer $q$ prime to $p$, and suppose $\Phi\in\mathrm{GL}(W)$ satisfies $\Phi u\Phi^{-1}=u^q$. We compute the action on $D_m^U$ up to multiplication by the scalar character of degree $m$. This is a representation-side consequence of the displayed relation, **not** a comparison of Weil-normalized central sheaves.

**Odd characteristic.** Let $L=N-N^2/2$. In a Jordan basis for $L$, $\Phi_0=\mathrm{diag}(1,q^{-1},q^{-2})$ conjugates $L$ to $qL$, so $\Phi_0u\Phi_0^{-1}=u^q$ by the truncated exponential identity. Every other conjugator is $\Phi_0c$ with $c$ in the centralizer of $u$, namely the product of the scalar group with $U$. Thus on $D_m^U$ it acts as the log-Jordan grading with eigenvalue $q^{-w}$ in weight $w$, up to a common scalar of the form $a^m$. The $N$- and $L$-framed normalizers are conjugate by a basis change normalizing $U$, so the weight multiplicities are those of the [GL₃ basis formula](modular-gl3-monodromy.md). Replacing the relation by the inverse Frobenius convention replaces $q$ by its inverse in the action.

**Characteristic two.** The operator $u$ has order four. For $q\equiv1\pmod4$ the action on $D_m^U$ is scalar. For $q\equiv3\pmod4$, put $S=1+E_{12}$; it sends $y$ to $y+x$. Direct multiplication gives $SNS^{-1}=N+N^2$, hence $SuS^{-1}=u^{-1}$. Again every other conjugator differs by a centralizer element, so, after removing the common scalar, the action is $S$. Write $n=m+2=\sum_j n_j2^j$. Then the exact number of Jordan blocks of size two of normalized Frobenius is
~~~math
\sum_{\substack{j\ge1\\ n_j=1,\ n_{j-1}=0}}\ \#\{i>j:n_i=1\}.
~~~
All other Jordan blocks have size one. In degree four this number is one and $\dim D_4^U=3$. In particular this example distinguishes the two residue classes of $q$ despite identical normalized eigenvalue multisets.

## Proof of the binary formula

Use the orbit sums $E(c,b,a)$ and scales $L=2^{v_2(c+1)}, P=2^{v_2(b+1)}$ from the [GL₃ basis](modular-gl3-monodromy.md). A shift of $j$ letters $y$ to $x$ under $S$ has coefficient $\binom{c+j}{j}$. In the single-term case $b<L$, so all positive shifts vanish. In a two-term basis vector the leading term also has $b<L$. The partner has $x$-count $c-P$, $y$-count $b+2P<L$, and $z$-count $a-P$. Below the place $L$, the binary digits of $c-P$ are all ones except at the place $P$. The only positive shift with nonzero coefficient is $P$. Thus the image of a pair under $S-1$ is the single orbit sum $E(c,b+P,a-P)$.

For a potential target $E(c,b',a')$ put $Q=2^{v_2(b'+1)}$. It is attained precisely when $2\le Q<L$ and $a'<Q/2$. Indeed, the partner conditions require a power $P$ with $P<Q,\ a'<P,\ b'-P\ge0,\ b'+P<L$. The valuation condition $2^{v_2(b'-P+1)}=P$ is equivalent to $P<Q$. If $Q=L$ then $b'=L-1$, precluding the last inequality. Conversely take $P=Q/2$ when the displayed conditions hold; $Q-1\le b'\le L-Q-1$ gives both bounds on $b'$. Distinct target sums are independent, even when several domain pairs map to the same one. Since $(S-1)^2=0$, their number is the number of blocks of size two.

To count targets, write $L=2^i$, $Q=2^j$ and $n=(c+1)+(b'+1)+a'$. The valuation of $b'+1$, together with $0<b'+1<L$, means that $i,j$ are occupied binary positions with $j<i$; the bound $a'<2^{j-1}$ means that position $j-1$ is zero. Conversely such a pair recovers $c+1$ by truncating $n$ below position $i$, recovers $b'+1$ from the digits between $i$ and $j$, and recovers $a'$ from the lower digits. This proves the count.

For the degree-four control, the two-term basis vector $E(3,0,1)+E(2,2,0)$ maps to $E(3,1,0)$ under $S-1$. The term $E(4,0,0)$ and the image vector are fixed. No invariant in degrees zero through three has a nonzero image, as $m+2<6$.

## Replay

Save the code below as `gl3-frobenius-normalizer.js` and run it with Node.js. It independently computes the images by binomial expansion and compares the rank with the digit formula for all degrees 0 through 400.

```javascript
function basis(m,p){
 function rho(n){let r=1;while((n+1)%(r*p)===0)r*=p;return r}
 const vectors=[];
 for(let c=0;c<=m;c++){
   const L=rho(c);
   for(let b=0;b<L && b+c<=m;b++){
     const a=m-b-c,P=rho(b);
     if(a<P)vectors.push([[c,b,a,1]]);
     else if(a<2*P&&b+2*P<L)
       vectors.push([[c,b,a,1],[c-P,b+2*P,a-P,(Math.floor(b/P)+1)%p]]);
   }
 }
 return vectors;
}
let pairs=0,tests=0;
for(let m=0;m<=400;m++){
 const C=[[1]];
 for(let n=1;n<=m;n++)C.push(Array.from({length:n+1},
   (_,j)=>(C[n-1][j]??0)^(C[n-1][j-1]??0)));
 const targets=new Set,vs=basis(m,2);
 const singles=new Set(vs.filter(v=>v.length===1).map(v=>v[0].slice(0,3).join()));
 for(const v of vs){
   const res=new Set;
   for(const [c,b,a] of v)for(let j=1;j<=b;j++)if(C[c+j][j]){
     const s=[c+j,b-j,a].join(); if(res.has(s))res.delete(s);else res.add(s);
   }
   if(v.length===1&&res.size!==0)throw Error("singleton "+m);
   if(v.length===2){
     const [c,b,a]=v[0],P=c-v[1][0],s=[c,b+P,a-P].join();
     if(res.size!==1||!res.has(s)||!singles.has(s))throw Error("pair "+m);
     targets.add(s);pairs++;
   }
 }
 const ds=(m+2).toString(2).split("").reverse().map(Number);
 const rank=ds.reduce((r,d,j)=>r+(j>0&&d&&!ds[j-1]?
   ds.slice(j+1).reduce((a,b)=>a+b,0):0),0);
 if(rank!==targets.size)throw Error("rank "+m);
 tests++;
}
console.log({tests,pairs});
```
