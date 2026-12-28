# A characteristic-two GL₅ probe that sees Frobenius modulo eight

Use the [binary GL₅ centralizer model and corrected splitting](gl5-binary-projection.md). Write $W=\langle v_0,\ldots,v_4\rangle$, $Nv_i=v_{i-1}$, $u=1+N$, and $I_5(m,r)=(\Gamma^m W)^U_r$ for the weight-$r$ space of algebraic-centralizer invariants. The monodromy element has order eight. For $q\equiv5\pmod8$, one has $u^q=1+N+N^4$. The normalized conjugator fixing $v_4$ is the transvection $S_s$ at $s=1$, where $S_s$ sends $v_3$ to $v_3+sv_0$. This follows by conjugating $N$ to $N+sN^4$. As usual, another conjugator on $W$ changes the action on invariants only by the scalar of degree $m$. For $q\equiv1\pmod8$ the normalized conjugator is identity.

**Theorem.** On the full $\Gamma^m W$ centralizer fixed space, $S_1$ acts trivially for $m<6$ and nontrivially at $m=6$. Thus degree six is the first divided-power probe separating Frobenius residues $1$ and $5$ modulo eight. We give the action of the entire subgroup $\{S_s\}$ below. This is a calculation from the displayed linear conjugation relation, not a claim of arithmetic normalization in a geometric category.

## Even weight

Use the notation $[F_\epsilon]F+\sigma_\epsilon(D)$ from the corrected binary projection, with $m=2n+\epsilon$. The action is
$$
(S_s-1)([F_\epsilon]F+\sigma_\epsilon(D))=
[F_\epsilon](S_{s^2}-1)F+\mathbf 1_{\epsilon=0}\,s[11000]\partial_c D .
$$
On the right the full term uses the smaller GL₅ problem. The nonfull term is in an odd weight, and interprets the high rank-three array as a rank-four array with last count zero.

Indeed, moving $j$ fourth letters into the first place has coefficient $s^j\binom{a+j}{j}$. On the full block only even $j$ contribute; Lucas gives the smaller transvection. The terms of $\sigma_0(D)$ have at most one fourth letter. The only eligible term with an even first count is $[01010]\partial_c D$, giving the displayed nonfull term. For $\sigma_1(D)$ every possible fourth letter has odd first count.

## Odd weight

Write the two free coordinates as $(A,H)$ as in [the odd-weight equations](gl5-binary-projection.md#5-odd-weights-and-a-two-step-filtration), and set $B=\partial_d A$. For a genuine invariant, $(S_s-1)$ has the following array components:

- in the same odd-weight sector, the two coordinates are $(0,s^2M_1 B)$, with all dependent readings then set by the odd-weight formula;
- in the even-weight sector, the contribution is $s[F_0]B$ if $m$ is even, and zero if $m$ is odd. The high rank-four array in $[F_0]B$ has zero fifth count.

To check this, even transfers give the high GL₄ central curve $1+s^2N^3$ on every reading. On $A$ and its contractions this fixes the array. The equations for the other free coordinate are $Z_1H=M_1B$ and $Z_QH=0$ at powers $Q>1$ of two. This central curve is additive, so its coefficients at every order larger than one also vanish on $H$ by no-carry factorization. Both contractions used in the array formula commute with this central curve.

Only $[01100]A$ at even degree admits odd transfers; all other odd-weight readings have full first digit. An odd transfer $2J+1$ in this reading gives full low digits and the high term obtained by contracting one fourth letter and then moving $J$ high fourth letters into the first place. The coefficient is $s(s^2)^J\binom{A_0+J}{J}$ with $A_0$ the high first count. Summing $J$ gives $s$ times the central curve on $B$, hence $sB$, since contraction with the last covector preserves GL₄ invariance. This proves the even-weight contribution. Also $M_1B$ is invariant: the transformation of the second vector under $U_4$ only adds a multiple of the first, and the lifting equation gives $M_0B=0$.

## First nontrivial degree

For $m<6$ in even weights the full array has degree at most zero and $D$ has degree at most two. The [GL₃ basis](modular-gl3-monodromy.md) has no positive third count in those degrees, so $\partial_cD=0$. In odd weights $A$ has degree at most one and no invariant with a fourth letter. Hence $B=0$. This proves minimality.

For $m=6,r=6$ use $D=E(1,1,1)$, the volume tensor in characteristic two, and the lift $\sigma_0(D)$. It has five terms. Then
$$
(S_1-1)\sigma_0(D)=E(3,3,0,0,0)\ne0.
$$
In particular the shift is invisible to the normalized eigenvalues, since $S_1$ is an involution in characteristic two. The prediction for a Weil comparison distinguishes a base field of size $5$ from one of size $17$, not by a trace but by the rank of normalized Frobenius minus identity. The algebraic calculation is valid in either arithmetic or geometric convention for these residues, since both are self-inverse modulo eight.

## Replay

Copy the JavaScript below to a file and run it with Node.js. It applies the transvection coefficient directly to eight array controls, including the first nontrivial even-weight lift.

```javascript
function add(out,v){const k=v.join(",");if(out.has(k))out.delete(k);else out.add(k);}
function lower(v,j){return v[j]>0?v.map((x,i)=>x-Number(i===j)):null;}
function put(out,lo,v){if(v)add(out,[...lo].map((x,j)=>Number(x)+2*(v[j]??0)));}
function even(D){
 const out=new Set;
 for(const v of D){
   const b=lower(v,1),c=lower(v,2);
   put(out,"00000",v);put(out,"01010",c);put(out,"10001",c);
   put(out,"11011",c&&lower(c,2));put(out,"10100",b);put(out,"11110",c&&lower(c,1));
 }
 return out;
}
function odd(A,H,eps){
 const out=new Set;
 for(const a of A){const b=lower(a,3);
   if(!eps){put(out,"01100",a);put(out,"10010",a);put(out,"10111",b);put(out,"11002",b);put(out,"11103",b&&lower(b,3));put(out,"11101",lower(a,2));}
   else {put(out,"10110",a);put(out,"11001",a);put(out,"11102",b);}
 }
 for(const h of H){if(!eps){put(out,"11000",h);put(out,"11101",lower(h,3));}else put(out,"11100",h);}
 return out;
}
function delta(V){
 const out=new Set;
 for(const v of V){const [a,b,c,d,e]=v.split(",").map(Number);
   for(let j=1;j<=d;j++)if(((a+j)&j)===j)add(out,[a+j,b,c,d-j,e]);}
 return out;
}
const cmp=(a,b,k)=>{if(String([...a].sort())!==String([...b].sort()))throw Error(k+" "+JSON.stringify([[...a],[...b]]));};
cmp(delta(even([[1,1,1]])),["3,3,0,0,0"],"even degree 6");
cmp(delta(even([[3,3,2]])),["7,7,2,0,0"],"even degree 16");
for(const [A,H] of [
 [[[1,0,0,0]],[[0,1,0,0]]],
 [[[1,1,1,1]],[]],
 [[[7,1,1,2],[5,3,3,0],[3,7,1,0]],[[7,1,0,3],[5,3,2,1],[3,7,0,1]]]
]){
 for(const eps of [0,1]){
  const pred=new Set;
  for(const a of A){const b=lower(a,3);if(!b)continue;
   if(!eps)put(pred,"11110",b);
   if((b[1]&1)===0){
     const l=b.map((x,j)=>x+Number(j===1));put(pred,eps?"11100":"11000",l);
     if(!eps)put(pred,"11101",lower(l,3));
   }
  }
  cmp(delta(odd(A,H,eps)),pred,"odd controls "+eps);
 }
}
console.log("PASS: eight exact orbit-sum controls.");

```
