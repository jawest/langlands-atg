# A characteristic-three GL₄ probe that sees Frobenius modulo nine

Use the [regular GL₄ centralizer model](modular-gl4-monodromy.md) in characteristic three. In a Jordan basis $x,y,z,w$ let $u=1+N$ with $N$ lowering by one step, and let $U=(1+kN+kN^2+kN^3)$. Write $E(a,b,c,d)$ for the orbit sum of words with the four letter counts and $D_m=\Gamma^m W$. Here $u$ has order nine: $u^3=1+N^3\ne 1$ and $u^9=1$. Suppose a linear operator $\Phi$ satisfies the relation $\Phi u\Phi^{-1}=u^q$ for $q$ prime to three. We compute its action, up to the central scalar character, on the degree-four space $D_4^U$. This is a representation-side computation, not a Weil-normalized geometric comparison.

**Result.** After removing the common scalar, $\Phi$ on $D_4^U$ is the identity for $q\equiv\pm1\pmod9$ and has Jordan type $(2,1)$ for the other units modulo nine. Degrees zero through three do not distinguish $q\equiv1$ from $q\equiv4$. Thus degree four is the first such probe in this divided-power family. In particular $q=1$ and $q=4$ have identical reductions modulo three and identical normalized eigenvalue multisets in degree four, but different Jordan types.

## The normalizer and its action

Set $M_q=(1+N)^q-1$. The unique normalized conjugator $S_q$ fixing $w$ sends $(x,y,z,w)$ to $(M_q^3w,M_q^2w,M_qw,w)$. It is invertible because the linear coefficient of $M_q$ is nonzero, and satisfies $S_qNS_q^{-1}=M_q$. Any other conjugator differs by an element of the full centralizer, so differs on the invariant space by the scalar of degree $m$. Composition of the normalized conjugators multiplies their exponents modulo nine: the composite fixes $w$ and conjugates $u$ to the indicated power, which determines its values on the cyclic basis.

For $q=1+3k$ the binomial expansion gives $M_q=N+kN^3$. Thus $S_q$ adds $kx$ to $z$ and fixes the other three letters. For $q=-1$ the operator sends
$$
(x,y,z,w)\longmapsto(-x,\ y+x,\ -z+y-x,\ w).
$$
It is an involution by the composition rule.

The [GL₄ basis calculation](modular-gl4-monodromy.md) gives the following basis of $D_4^U$:
$$
E(4,0,0,0),\qquad H=E(2,2,0,0),\qquad
V=E(2,1,0,1)-E(1,2,1,0)+E(2,0,2,0).
$$
The first two vectors are inherited from GL₃, and $V$ is the degree-four weight-four fixed line. For $q=1+3k$, only the middle term of $V$ contributes to $(S_q-1)V$: the shift of one $z$ to $x$ there produces coefficient $-2k=k$. In the last term both possible shifts vanish, by the binomials $\binom31$ and $\binom42$ modulo three. Consequently
$$
(S_q-1)V=kH,\qquad (S_q-1)H=(S_q-1)E(4,0,0,0)=0 .
$$
For $q=-1$, use the weight filtration with letter weights $(0,1,2,3)$. The linear action is lower triangular in weight, with associated graded scalar $(-1)^{m-\mathrm{weight}}$. The three basis weights in degree four are $0,2,4$, so the restriction of $S_{-1}$ is unipotent; an involution that is unipotent is the identity in characteristic three. Every unit modulo nine is $\pm(1+3k)$; the group law now proves the assertion. In degrees up to three there are no fixed vectors using $w$, by the first-strip calculation at $p=3$. On that inherited GL₃ subspace, $S_{1+3k}$ acts by the central translation $z\mapsto z+kx$, which fixes every invariant.

## Replay

Copy the JavaScript below to a file and run it with Node.js. It expands the twelve checks directly on words in the full fourth tensor power, not via the weight-filtration argument.

```javascript
const mod=x=>((x%3)+3)%3;
const x4=[["xxxx",1]], image=[["xxyy",1]], v=[["xxyw",1],["xyyz",-1],["xxzz",1]];
function orbit(s) {
 if(!s.length)return [""];
 return [...new Set(s)].flatMap(a=>orbit(s.replace(a,"")).map(t=>a+t));
}
function act(v, images){
 const out=new Map();
 function add(k,c){const t=mod((out.get(k)??0)+c);if(t)out.set(k,t);else out.delete(k);}
 for(const [s,c] of v)for(const w of orbit(s)){
  let list=[["",c]];
  for(const a of w)list=list.flatMap(([w,c])=>images[a].map(([b,u])=>[w+b,c*u]));
  for(const [k,u] of list)add(k,u);
 }
 return JSON.stringify([...out].sort(([a],[b])=>a.localeCompare(b)));
}
const diag=Object.fromEntries([..."xyzw"].map(a=>[a,[[a,1]]]));
const minus={x:[["x",-1]],y:[["y",1],["x",1]],z:[["z",-1],["y",1],["x",-1]],w:[["w",1]]};
let checks=0;
for(const u of [x4,image,v]){
 if(act(u,minus)!==act(u,diag))throw Error("involution");
 checks++;
}
for(const k of [0,1,2]){
 const pos={...diag,z:[["z",1],["x",k]]};
 for(const u of [x4,image,v]){
  if(act(u,pos)!==act(u===v?[...u,["xxyy",k]]:u,diag))throw Error("principal");
  checks++;
 }
}
console.log({checks});
```
