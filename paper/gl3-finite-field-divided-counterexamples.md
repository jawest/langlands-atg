# Finite-field false positives for GL₃ divided powers

For the [regular GL₃ centralizer model](modular-gl3-monodromy.md), write $U=\{1+AN+BN^2\}$ with $Nx=0$, $Ny=x$, $Nz=y$. Over a coefficient field of characteristic $p$ containing $\mathbf F_Q$, $Q=p^f$, the point test using all of $U(\mathbf F_Q)$ can report a false invariant of $\Gamma^{2Q-2}W$ for **every $Q\ge3$**. This is one degree earlier than is possible in the [rank-two divided-power comparison](gl2-finite-field-divided-powers.md). The example over $\mathbf F_2$ has degree three. These witnesses do not claim a matching lower threshold in rank three.

Use the sums $E(c,b,a)$ of distinct words with $c,b,a$ copies of $x,y,z$. For odd $Q$, take
$$
 V=E(Q-2,Q,0)-E(Q-1,Q-2,1)+\tfrac12 E(2Q-3,1,0).
$$
Then for the formal group action
$$
 (g(A,B)-1)V=(A^Q-A)E(2Q-2,0,0),
$$
Here $g(A,B)=1+AN+BN^2$ acts on the divided-power representation.

The move of $i$ copies of $y$ to $x$ has binomial coefficient $\binom{c+i}{i}$. For the first term, Lucas allows only $i=1,Q$ among positive shifts, with coefficients $-1,1$ respectively: the low digits of $Q-2$ are all full except for the units digit. For the second term, the only surviving move is $z\to y$, whose coefficient is $Q-1=-1$ and whose signed contribution cancels the order-one term of the first summand. There is no surviving $B$-move, since $c=Q-1$. The last summand has a single $y$ letter and supplies coefficient $\tfrac12(2Q-2)=-1$ at the remaining linear output.

For even $Q\ge4$, take
$$
 V=E(Q-3,Q+1,0)+E(Q-1,Q-3,2)+E(2Q-3,0,1).
$$
Now $(g(A,B)-1)V=(A^Q-A)E(2Q-3,1,0)$. In the first summand only shifts $i=2,Q$ survive, by Lucas at $Q-3$. The two-$z$ move from the second summand cancels the quadratic term; its single-$z$ move to $y$ has coefficient $Q-2=0$, and its $B$-moves vanish. The last summand supplies the linear term by $z\to y$; its $B$-move has coefficient $2Q-2=0$. In both constructions the formal polynomial is nonzero but it vanishes at every point of $U(\mathbf F_Q)$.

When $Q=2$, the vector $E(1,2,0)+E(2,1,0)$ in degree three changes by $(A^2-A)E(3,0,0)$. This case agrees with the failure at degree three in rank two.

## Replay

Copy the JavaScript below to a file and run it with Node.js. It expands both independent parameters directly on the three orbit sums, including mixed moves, and checks the asserted two coefficients in twelve cases.

```javascript
function audit(p,Q){
 const mod=x=>((x%p)+p)%p,m=Q===2?3:2*Q-2;
 const C=[[1]];for(let n=1;n<=m;n++)C.push(Array.from({length:n+1},(_,j)=>mod((C[n-1][j]??0)+(C[n-1][j-1]??0))));
 let v;
 if(Q===2)v=[[1,2,0,1],[2,1,0,1]];
 else if(p===2)v=[[Q-3,Q+1,0,1],[Q-1,Q-3,2,1],[2*Q-3,0,1,1]];
 else v=[[Q-2,Q,0,1],[Q-1,Q-2,1,p-1],[2*Q-3,1,0,(p+1)/2]];
 const rows=new Map;
 function add(key,val){
   const a=mod((rows.get(key)??0)+val);
   if(a)rows.set(key,a);else rows.delete(key);
 }
 for(const [c,b,a,w] of v)for(let i=0;i<=b;i++)for(let j=0;j<=a;j++)for(let z=0;z+j<=a;z++){
   if(i+j+z===0)continue;
   const target=[c+i+z,b-i+j,a-j-z], coef=w*C[c+i+z][z]*C[c+i][i]*C[b-i+j][j];
   add([i+j,z,...target].join(","),coef);
 }
 const dst=p===2&&Q!==2?[2*Q-3,1,0]:[m,0,0];
 if(rows.size!==2||rows.get([Q,0,...dst].join(","))!==1||rows.get([1,0,...dst].join(","))!==p-1)throw Error([p,Q,JSON.stringify([...rows])].join());
 return [p,Q,m];
}
const tests=[[2,2],[2,4],[2,8],[2,16],[2,32],[3,3],[3,9],[3,27],[5,5],[5,25],[7,7],[11,11]];
for(const [p,Q] of tests)console.log(audit(p,Q));
```
