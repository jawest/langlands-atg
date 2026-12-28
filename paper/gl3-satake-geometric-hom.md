# The modular GL₃ regular-quotient Hom: a six-dimensional example

This is the audited geometric part of the [original Satake comparison review](https://github.com/jawest/langlands-atg/tree/review/monodromy-gl3-satake). The conclusion is about geometric Hom spaces over an algebraically closed base. The [companion Weil comparison](gl3-two-leg-weil.md) proves the normalization for tensor-induced Weil structures; the computations here were established geometrically and do not depend on that proof.

Let split $G=\mathrm{GL}_3$ be over an algebraically closed field of characteristic different from the coefficient prime $\ell$, with coefficients $k=\overline{\mathbf F}_\ell$. Write $W=k^3$ for the dual standard module and $u=1+N$ for a regular unipotent element with $Nx=0, Ny=x, Nz=y$. The unipotent factor of its algebraic centralizer is $U=\{1+AN+BN^2\}$.

In coefficient characteristic two the divided and ordinary squares give a small counterexample to reading the geometric Hom from finite-point invariants. They are both dimension six. The two geometric Hom dimensions are **2 and 1**, respectively, yet the spaces fixed by $u$ alone and by all of $U(\mathbf F_2)$ both have dimension **2 and 2**. On the divided side the algebraic invariants include $x\otimes x$ and $x\otimes y+y\otimes x$, which form a basis. On the ordinary side only $x^2$ is algebraically invariant, while $y^2+xy$ is an additional finite-point invariant. Degree one cannot distinguish the two constructions.

## Geometric comparison

The root and coroot lattice quotients for split $\mathrm{GL}_3$ are both free of rank one, via the sum of the coordinates. The bound in type $A_2$ is $\ell>1$. Thus [Bezrukavnikov–Riche–Rider, Theorem 5.4 and Figure 5.1](https://arxiv.org/pdf/2005.05583#page=26) apply including coefficient characteristics two and three. Write $\mathcal P^0$ for their regular quotient, $Z^0$ for the central functor followed by projection, and $J=Z^0(W)$. Let $\mathcal L_1=\ker(m_J-1)$ and $\mathcal L_m=\mathcal L_1^{\star^0m}$, with the unit in degree zero.

BRR Proposition 5.2 gives an exact product in the quotient. Their Theorem 5.4 identifies the quotient with $\operatorname{Rep}(C)$ for $C=Z_{\mathrm{GL}_3}(u)=\mathbf G_m\times U$; the projected central functor is restriction. Proposition 5.8 identifies projected monodromy with the action of $u$, and Proposition 9.4 identifies the reconstructed subgroup with the full centralizer. Hence $\mathcal L_1$ transports to the line $kx=\ker(u-1)$ with trivial $U$-action and scalar character $\lambda\mapsto\lambda$. Write $\chi_m$ for its $m$th tensor power. If a representation $V$ has scalar weight $m$, then
$$
 \operatorname{Hom}_{\mathcal P^0}(\mathcal L_m,Z^0(V))
 \cong \operatorname{Hom}_C(\chi_m,V).
$$
After using $x^{\otimes m}$ as a basis of $\chi_m$, this Hom is $V^U$. The kernel description is sufficient: no convention for a length-zero affine Weyl representative or choice of Weil twist is needed for this statement.

For coweight $(m,0,0)$, [geometric Satake](https://arxiv.org/abs/math/0401222) sends the standard and costandard objects (perverse extensions of the constant sheaf on the orbit, shifted by $2m$) to the Weyl and induced modules. In this highest weight they are $\Gamma^m W$ and $\operatorname{Sym}^m W$ respectively. The relevant duality is $\Gamma^m W\cong(\operatorname{Sym}^m(W^*))^*$, not the ordinary dual of $\operatorname{Sym}^m W$ with the same action. Thus the difference is a comparison of two actual Satake inputs, not a comparison of arbitrary vector-space models for the same sheaf.

## Exact small examples and larger controls

Each pair below is divided / ordinary. The finite-point fields are subfields of the **coefficient** field, not fields of definition of the sheaves.

| Coefficient prime, degree | Algebraic fixed dimensions | Prime-field point dimensions | Single $u$ fixed dimensions |
|---|---:|---:|---:|
| 2, 2 | 2 / 1 | 2 / 2 | 2 / 2 |
| 2, 4 | 3 / 1 | 5 / 5 | 5 / 5 |
| 3, 4 | 2 / 1 | 3 / 3 | 5 / 5 |
| 3, 13 | 5 / 1 | 14 / 14 | 35 / 35 |

At coefficient prime two and degree four the four-element coefficient field gives 3 / 2; at coefficient prime three and degree thirteen the nine-element field gives 5 / 3.

**A sharp uniform sampling rule.** If a coefficient subfield has size $Q>m$, one can test just $1+AN$ with $A$ in that subfield, on either the symmetric or the divided power. A coefficient of the family has degree at most $m$, so the polynomial vanishes if it vanishes on this grid. [The one-curve theorem](monodromy-coinvariant-model.md) then gives full algebraic invariance; its proof applies to the symmetric quotient as well, since it expresses each group coefficient as a polynomial in the same commuting coefficients of $1+AN$. The uniform cutoff cannot be lowered: for every $m\ge Q$ the nonzero $x^{m-Q}(y^Q-x^{Q-1}y)$ in $\operatorname{Sym}^m W$ is fixed by **all** $U(\mathbf F_Q)$, but its change under the formal parameter $A$ is $(A^Q-A)x^m$.

## Where the arithmetic comparison stops

The geometric quotient equivalence alone does not identify the Weil action on this Hom. The [linear normalizer computation](gl3-frobenius-normalizer.md) gives specific conditional predictions: at coefficient prime three and degree thirteen over geometric $\mathbf F_2$, the normalized eigenvalue multiplicities are four $+1$ and one $-1$; over $\mathbf F_4$ the predicted matrix is identity. At coefficient prime two and degree four, the predicted rank of normalized Frobenius minus identity is one over geometric $\mathbf F_3$ and zero after base change to $\mathbf F_9$. This last test cannot be replaced by a trace.

A sufficient descent check is that Frobenius pullback of the quotient be tensor-compatible and preserve the standard object's self-commutor, and that the standard Weil map have the tame Frobenius/monodromy conjugation relation. The self-commutor tests symmetry because the faithful standard tensor-generates $\operatorname{Rep}(C)$ under duals and subquotients. [Achar–Riche, Theorem 4.2 and Remark 4.4(2)](https://arxiv.org/abs/2305.11696) locate the relevant two-leg permutation. The [companion Weil comparison](gl3-two-leg-weil.md) checks that match for the tensor-induced structures, without identifying arbitrary independent twists. A Frobenius-stable choice of a reconstruction ideal is one possible route, not a necessary extra hypothesis on this approach. Normalize the source by the **actual induced** Weil action on $\ker(m_J-1)$ and its tensor powers, not by assuming that minuscule cohomology fixes that eigenvalue in the quotient.

## Replay

Copy the JavaScript below to a file and run it with Node.js. It expands the ordinary action and its transpose for the divided action under reversed-letter duality, then independently reduces the polynomial coefficients on the finite grids. Reduction of a positive exponent $i$ to $1+((i-1)\bmod(Q-1))$ is the polynomial-function reduction modulo $A^Q-A$ and $B^Q-B$. Thus even when $Q$ is a nonprime prime power, all rank computations here can be done over the prime subfield.

```javascript
function audit(p,m,Q){
 const mod=x=>((x%p)+p)%p, C=[[1]];
 for(let n=1;n<=m;n++)C.push(Array.from({length:n+1},(_,j)=>mod((C[n-1][j]??0)+(C[n-1][j-1]??0))));
 const basis=[], index=new Map;
 for(let b=0;b<=m;b++)for(let c=0;b+c<=m;c++){const t=[m-b-c,b,c];index.set(t.join(),basis.length);basis.push(t);}
 const d=basis.length, r=(i)=>Q&&i?1+(i-1)%(Q-1):i;
 const sym=new Map,div=new Map,cyc=new Map;
 function add(M, row, col, u){
   if(!M.has(row))M.set(row,new Map());
   const a=M.get(row),v=mod((a.get(col)??0)+u);
   if(v)a.set(col,v);else a.delete(col);
 }
 for(let i=0;i<d;i++){
  const [a,b,c]=basis[i];
  for(let u=0;u<=b;u++)for(let v=0;v<=c;v++)for(let w=0;w+v<=c;w++){
    if(u+v+w===0)continue;
    const q=mod(C[b][u]*C[c][v]*C[c-v][w]);if(!q)continue;
    const dst=index.get([a+u+w,b-u+v,c-v-w].join());
    const par=[r(u+v),r(w)].join();
    add(sym,par+";"+dst,i,q);
    add(div,par+";"+i,dst,q); // reversed-letter pairing identifies the divided action with the transpose
    if(w===0)add(cyc,dst,i,q);
  }
 }
 function rank(M){
  const piv=new Map;
  for(const row of M.values())while(row.size){
   const i=Math.min(...row.keys()),x=row.get(i), v=piv.get(i);
   if(!v){let u=1;while(mod(u*x)!==1)u++;for(const [j,y] of row)row.set(j,mod(u*y));piv.set(i,row);break;}
   for(const [j,y] of v){const a=mod((row.get(j)??0)-x*y);if(a)row.set(j,a);else row.delete(j);}
  }
  return piv.size;
 }
 return [d-rank(div),d-rank(sym),d-rank(cyc)];
}
const tests=[
 [2,2,0,[2,1,2]],[2,2,2,[2,2,2]],
 [2,4,0,[3,1,5]],[2,4,2,[5,5,5]],[2,4,4,[3,2,5]],
 [3,4,0,[2,1,5]],[3,4,3,[3,3,5]],
 [3,13,0,[5,1,35]],[3,13,3,[14,14,35]],[3,13,9,[5,3,35]]
];
for(const [p,m,Q,expect] of tests){
 const got=audit(p,m,Q);
 if(String(got)!==String(expect))throw Error(JSON.stringify({p,m,Q,got,expect}));
 console.log({p,m,Q,divided:got[0],symmetric:got[1],single:got[2]});
}

```
