# The cyclotomic input to the weighted PGLₙ determinant test

**Proof note for G-ε, not Lean build evidence.** This supplies the arithmetic input to [the all-weight route](PGL-ANCHOR-CHARACTER.md#2-shorter-route-when-the-desired-action-is-known-in-advance). It does not use a comparison between two constructions of the local Weil–Deligne representation. In particular, the hard comparison at places dividing $\ell$ is **not** an input to this cofinite assertion.

Let $F$ be a number field, $\ell$ prime, $k\in\mathbf Z$, and $\iota:\overline{\mathbf Q}_\ell\simeq\mathbf C$ a field isomorphism. Suppose $\rho$ and $\varphi$ satisfy the pinned [Matching](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/NumberFields/ReciprocityModels/AdicStatement.lean#L17-L18), with the local degree $-1$ existence and global Frobenius existence used by [good_places_WDSL](https://github.com/jawest/langlands-atg/blob/bc14bdba60a61fcb7cf1a799851028c535addeba/lean/pgl-decorated/PGLDecorated/CuspCentral.lean#L79-L96). Write $\varepsilon_\ell$ for the action on roots of unity, embedded in the coefficient field via $\mathbf Z_\ell\to\mathbf Q_\ell\to\overline{\mathbf Q}_\ell$.

**Claim.** If $\det \rho=\varepsilon_\ell^k$, then at all but finitely many finite places $v$, for every $w\in W_v$,
$$
 \det\big(\varphi_v(w)\big)=q_v^{k\deg w}.
$$
Here only the Weil part is evaluated. On the right this is an integer power in $\mathbf C$, and **geometric** Frobenius has degree $-1$. No continuity of $\iota$ is needed.

## 1. Stay in the integral closure

Write $L=\bar F$, $R=\mathcal O_L$. The [pinned Frobenius condition](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/Clauses/NumberFields/ReciprocityModels/AdicDefs.lean#L16-L19) is on $R$, not on the ring of integers of some chosen finite extension. Avoid applying a theorem requiring a number field to $L$.

Fix $v$ with $\ell\notin v$, $\mathfrak P$ above $v$, and $g$ satisfying $gx\equiv x^{q_v}\bmod\mathfrak P$ for every $x\in R$. For $N=\ell^j$ and any $N$th root of unity $\zeta\in L$, both $\zeta$ and its inverse are integral. Thus
$$
 u=(g\zeta)\zeta^{-q_v}\in R,\qquad u^N=1,\qquad u\equiv1\bmod\mathfrak P.
$$
If $u\ne1$, cancel $u-1$ in the domain $R$ to get $\sum_{i=0}^{N-1}u^i=0$. Reduction now gives $N=0$ in $R/\mathfrak P$, impossible since $\mathfrak P$ is prime and does not contain $\ell$. Hence $g\zeta=\zeta^{q_v}$. **Cancel before reducing**, never after. This argument needs no cardinality for the residue field upstairs.

## 2. Use the actual character

At [the mathlib pin, lines 307–345](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/NumberTheory/Cyclotomic/CyclotomicCharacter.lean#L307-L345) the character already exists. Compose it with the underlying ring action of $\mathrm{Gal}(L/F)$, exactly as in `cyclotomicCharacter.continuous`, then embed the values. For continuity of the character keep the coefficients on the $\ell$-adic side.

* Supply enough roots of unity for every $\ell^j$ from algebraic closedness and characteristic zero. The modular comparison uses this hypothesis.
* Compare the value of $g$ with $(q_v:\mathbf Z_\ell)$ **in the ring**, via `PadicInt.ext_of_toZModPow` and `cyclotomicCharacter.toZModPow`. At level $j$ apply [modularCyclotomicCharacter.unique](https://github.com/leanprover-community/mathlib4/blob/d13f23b723b8a846827a245b89c10fc7d3f11612/Mathlib/NumberTheory/Cyclotomic/CyclotomicCharacter.lean#L222-L234) with the class of $q_v$ modulo $N$. Its representative is $q_v\bmod N$; powers agree by $\zeta^N=1$. This includes $N=1$.
* Conclude $\varepsilon_\ell(g)=q_v$. Passing to $g^{-1}$ gives $q_v^{-1}$. The latter is the argument used by the pinned characteristic polynomial, **not** the exponent in the residue-field congruence.

## 3. One Frobenius suffices

Outside the finite union of the exceptions to the two matching clauses and the prime divisors of $(\ell)$, pick an arithmetic lift $g$ and a local $\Phi$ of degree $-1$. These choices need not arise from a common embedding of closures. The shared multiset of characteristic roots gives
$$
 \det(\varphi_v(\Phi))=\iota(\det\rho(g^{-1}))=q_v^{-k}.
$$
Use the determinant–roots identity for both monic polynomials, as in the weight-zero proof; the final equality is preservation of a rational number. For $d=\deg w$ put $s=\Phi^d w$. Then $\deg s=0$, and the unramified condition kills the action of $s$ by [WD.inv_eq_top_iff](https://github.com/jawest/langlands-atg/blob/bc14bdba60a61fcb7cf1a799851028c535addeba/lean/pgl-decorated/PGLDecorated/LocalBridge.lean#L96). Consequently
$$
 \det(\varphi_v(w))=(q_v^{-k})^{-d}=q_v^{kd}.
$$
Perform group powers on units before taking values. To match [the pinned complex-power definition](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Reciprocity/RegularWeight/PadicGroups/LocalLanglands/Statement.lean#L19-L26), cast the integer product $dk$ and apply `Complex.cpow_intCast`, as in the forward evaluation [WDDetNrm.det_frob](https://github.com/jawest/langlands-atg/blob/bc14bdba60a61fcb7cf1a799851028c535addeba/lean/pgl-decorated/PGLDecorated/LocalBridge.lean#L89-L95). The result is exactly cofinite `WDDetNrm`.

**What this buys.** The weighted central-action argument can now be used on paper with the actual cyclotomic sign. The converse is a separate global uniqueness argument in [§1 of the pinned bridge](PGL-PINNED-CENTRAL-BRIDGE.md#1-the-arithmetic-step-via-rank-one). This is not an identification of the determinant of a locally constructed $D_{\rm pst}$, nor an implementation of the global twist.

<details><summary>Reproducible sign check</summary>

Finite congruence checks only. Of 7,791 prime-power/weight/degree combinations, 3,496 distinguish the wrong choice of inverse. In particular $\ell=5$, $q_v=2$, $k=1$, $d=-1$ gives $3$ modulo $5$, not $2$.

~~~javascript
// node sign.js; modular regression, not a proof
let cases = 0, detected = 0;
for (const l of [2,3,5,7,11]) for(let j=1;j<=3;j++){
 const m=l**j;
 function power(a,k){
   a%=m;
   if(k<0){
     let i=1; while(i<m && (i*a)%m!==1)i++;
     if(i===m)throw Error('not a unit');
     a=i;k=-k;
   }
   let z=1;
   while(k-->0)z=z*a%m;
   return z;
 }
 for(const q of [2,3,4,5,7,8,9,11,13,16,25,27,49])if(q%l){
   for(let k=-3;k<=3;k++)for(let d=-3;d<=3;d++){
     const geometric=power(power(q,-1),k);
     if(power(geometric,-d)!==power(q,k*d))throw Error('degree');
     cases++;
     if(power(power(q,k),-d)!==power(q,k*d))detected++;
   }
 }
}
if(!detected)throw Error('no sign witness');
console.log(cases,detected);
~~~
</details>
