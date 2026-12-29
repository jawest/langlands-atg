> **Public review draft.** Independent mathematical proof review is pending. The computational checks are reproducible, but this note is not an accepted result and should not be merged into `main` or cited as settled.

# Overlapping windows for odd-prime optimal depth

For odd \(p\), it gives a sufficient rank \(O(p^sN^2)\) for attaining exact depth \(N+1\), removing the factor of \(e\) from the separated-window estimate. The key is to control overlapping terms integrally using the augmentation ideal of a cyclic group ring.

This is a structural improvement for growing \(e\). The previous rank-5,030 witness remains better for the individual \(p=5,B=11,e=2\) example.

## 1. Statement and parameters

Use the inherited, primitive-tame, quotient-point-marked one-leg model of [eventual marked depth](https://github.com/jawest/langlands-atg/blob/main/paper/eventual-marked-depth.md). Put
\[
m=\operatorname{ord}_{\mathbf F_p^\times}B,\quad m\mid j,\quad
N=p^e,\quad e=v_p(j)\ge1,\quad s=v_p(B^m-1).
\]

Use the integral averaged coordinate \(X\), with \(U=X^m\), and write \(S\) for transport on the grade-zero variable \(U\). Put
\[
\eta_a=S^a(U)/U,\qquad
H=\sum_{h=1}^N\frac{p^{s+v_p(h)}-1}{m}.
\]

Define \(b_0=0\) and
\[
b_{i+1}-b_i=1+N\left\lceil\frac{(2+t_i)p^s}{m}\right\rceil,
\quad
t_i=\begin{cases}v_p(i)&i>0,\\e&i=0.\end{cases}
\]
If \(p\mid b_N/N\), increase just the first gap by \(N\).

Then the construction attains depth \(N+1\) at
\[
\boxed{n=m(b_N+H+1).}
\]

Indeed, writing \(F=v_p(N!)\),
\[
b_N\le 2N+N^2+\frac{Np^s}{m}(2N+F).
\]
Also \(mH=N[p^s(1+e(1-1/p))-1]\). This proves the asserted scale uniformly in the residue order.

For \(m=1\) no rounding or adjustment is needed, and the exact sufficient rank simplifies to
\[
\boxed{n=N+p^sN(2N+F)+H+1.}
\]

## 2. Integral interpolation

Work in \(\mathcal O[[U]]\), and form
\[
 Q(x)=\prod_{a=0}^{N-1}(x-\eta_a).
\]
The classes \(x^{b_i}\), \(0\le i<N\), form a basis modulo \(Q\). In fact, modulo \((p,U)\), \(Q=x^N-1\) and \(b_i\equiv i\bmod N\).

Choose integral \(c_i(U)\) with \(c_N=1\) so that
\[
 P(x)=\sum_{i=0}^Nc_i x^{b_i}=Q(x)C(x).
\]
The residue of \(C(1)\) is \(b_N/N\), a unit by construction.

As in the published node calculation,
\[
 \operatorname{ord}_U(\bar\eta_a-\bar\eta_b)
 =\frac{p^{s+v_p(a-b)}-1}{m}.
\]
Consequently \(P(\eta_a)\) modulo \(p\) has order at least \(H\) everywhere and exactly \(H\) at \(a=N\). In particular \(P(\eta_0)=0\).

The extra requirement here is integral control of partial sums of this relation.

## 3. The cyclic group-ring estimate

Let \(W(l)\) be the sum of the \(l\) largest weights in the multiset
\[
 \left\{\frac{p^{s+v_p(h)}-1}{m}:1\le h\le N\right\},
\]
with \(W(l)=H\) for \(l\ge N\).

For \(k=p^u\mid N\), any subset \(E\subseteq\mathbf Z/k\), and \(r\ge1\), the following estimate holds:
\[
\boxed{
\sum_{i\bmod k\in E} c_i\eta_a^{b_i}
\in
\left(p^{r+1},U^{H-W((r+1)(k-1))}\right).
}
\tag{1}
\]

To prove it, introduce a cyclic generator \(C_k\) with \(C_k^k=1\), and put \(w=C_k-1\). Since \(k\) is a \(p\)-power,
\[
 w^k\in pw\mathcal O[C_k],\qquad
 w^\ell\in p^{\lfloor(\ell-1)/(k-1)\rfloor}\mathcal O[C_k]
 \quad(\ell\ge1).
\]

Expand
\[
 Q(\eta_a C_k)=
 \prod_{b=0}^{N-1}\big((\eta_a-\eta_b)+\eta_a w\big).
\]

The \(N\) differences admit the nominal weight multiset above, including the largest weight for the unique congruent residue modulo \(N\). Each difference is a sum of a \(p\)-multiple and a series divisible by its nominal \(U\)-power.

A term choosing \(\ell\) factors of \(w\) and \(h\) additional \(p\)-multiples vanishes modulo \(p^{r+1}\) unless
\[
 \ell+h\le(r+1)(k-1).
\]
Thus the remaining factors supply at least the order on the right of (1). Multiplication by the integral quotient \(C(\eta_a C_k)\) preserves this containment.

Finally extract the indicated group-ring coordinates. Since \(b_i\equiv i\bmod k\), this gives exactly (1).

## 4. Why all overlaps cancel

Take
\[
 v=\sum_{i=0}^Np^{N-i}U^{b_i},\qquad
 g=\sum_{i=0}^Np^i U^{b_N-b_i}c_i(U).
\]
Work modulo \((p^{N+1},U^{b_N+H+1})\).

In \(gS^av\) the diagonal terms give \(p^NU^{b_N}P(\eta_a)\). Terms with generator index smaller than detector index vanish by \(p\)-divisibility.

For the other terms fix the positive index difference \(r\). Write
\[
 D_i=b_{i+r}-b_i,\qquad
 t=\max_{i\le h<i+r}t_h.
\]

Whenever \(D_i\le H\), necessarily \(t<e\). For fixed \(r,t,D_i\), the set of eligible indices is a union of residue classes modulo \(k=p^{t+1}\), within \(0,\ldots,N\). Indeed, the condition that no multiple of \(p^{t+1}\) occurs in the interval, and the valuations of all its entries, are determined by that residue. Intervals passing the terminal index contain \(N\) and therefore cannot enter this group.

The grouped crossing terms are
\[
 p^{N-r}U^{b_N+D_i}\eta_a^{D_i}
 \sum_{\text{eligible }i} c_i\eta_a^{b_i}.
\]
By (1) they vanish provided
\[
 D_i>W((r+1)(p^{t+1}-1)).
 \tag{2}
\]

Here is the uniform gap estimate. The largest \(p^{t+1}\) nominal weights sum to at most
\[
 \frac{Np^s}{m}\big(1+(t+1)(1-1/p)\big).
\]
Every subsequent weight is at most \(Np^s/(mp^{t+2})\). Hence the right side of (2) is bounded by
\[
 \frac{Np^s}{m}\big(1+(t+1)(1-1/p)+r/p\big).
\]
The chosen gaps give
\[
 D_i\ge r+\frac{Np^s}{m}(2r+t).
\]
This is strictly larger, proving (2) for every crossing.

We have therefore obtained the full integral identity
\[
 gS^av\equiv
 p^NU^{b_N}P(\eta_a)
 \pmod{(p^{N+1},U^{b_N+H+1})}.
 \tag{3}
\]
Its right side is concentrated at the terminal degree, with nonzero coefficient at \(a=N\) and zero at \(a=0\).

## 5. Actual geometric descent

Use the full raw-coordinate orbit ideal \(I\) of \(v\), and set
\[
 L=p^{N+1}A+(p,z)I.
\]
The coefficient of \(U^{b_N+H}\) after multiplication by \(g\) and projection to grade zero annihilates \(L\) modulo \(p^{N+1}\), by (3). For \(zI\), the grade-zero multiplier has positive \(U\)-order. The same reading separates \(T^Nv-v\).

With \(J\) the genuine integral standard central object, \(K=\ker(J\to P)\), and \(V_a=(T^av)(N_J)\) written in the raw coordinate, take
\[
 \Lambda=p^{N+1}J+\sum_a p V_a(J)+\sum_a V_a(K).
\]
The integral transport annihilator supplies a finite orbit span stable in both directions. The exact projective test is \(L\). On the entire geometric kernel, \(pV_0\) lands in \(p\Lambda\), so its reduction descends to the quotient point. Its difference survives because \(p(T^Nv-v)\notin pL\).

The normalization unit disappears on the marked orbit. The grade-zero transport is unipotent on reduction, so the same construction detects all prescribed differences with \(m\mid j\) and \(v_p(j)=e\). The published lower bound and monotonicity give exact depth \(N+1\) from the stated rank onward.

## 6. Exact controls

The gap inequality can be checked over every overlapping index pair in the following examples.

| \(p\) | \(s\) | \(e\) | \(m\) | New sufficient rank | Separated rank | Overlapping pairs |
|---:|---:|---:|---:|---:|---:|---:|
| 3 | 1 | 3 | 1 | 5,671 | 6,076 | 18 |
| 3 | 1 | 4 | 1 | 49,978 | 66,502 | 72 |
| 3 | 1 | 7 | 1 | 35,906,167 | 76,564,684 | 3,861 |
| 5 | 1 | 2 | 1 | 7,326 | 7,826 | 20 |
| 5 | 1 | 4 | 1 | 4,406,876 | 7,825,626 | 600 |
| 5 | 1 | 4 | 4 | 5,105,004 | 7,827,504 | 600 |

**Independent integral control at \(B=11,p=5,e=2\).** Here the only overlapping terms have \(r=1\), gap 251, and index not divisible by five. Their required vanishing is modulo \((25,U^{50})\). In that ring \(Q(x)\equiv x^{25}-1\bmod5\), so \(x^{125}=1\bmod Q\). Since \(b_i\equiv i\bmod125\), the interpolation coefficients are precisely the coefficients of \(Q\) at this precision.

The following replay checked the masked sum at 125 raw substitutions. All 20 included coefficients are individually nonzero, so this checks genuine cancellation.

```js
function raw(){
  const K=50,Z=()=>Array(K).fill(0),one=Z();
  one[0]=1;
  function mac(a,x,y,s=1){
    for(let i=0;i<K;i++)
      for(let j=0;i+j<K;j++)
        a[i+j]=(a[i+j]+s*x[i]*y[j])%25;
  }
  function node(a){
    let x=11n**BigInt(a),u=1n;
    return one.map((_,i)=>
      Number((u=u*(x-BigInt(i))/BigInt(i+1))%25n));
  }
  let Q=[one];
  for(let a=0;a<25;a++){
    let h=[Z(),...Q.map(x=>x.slice())],y=node(a);
    Q.forEach((x,i)=>mac(h[i],x,y,24));
    Q=h;
  }
  if(Q.some((row,i)=>row.some((x,j)=>
    x%5!==(!j?(i===25?1:i===0?4:0):0))))
    throw Error("Q");
  let cases=0;
  for(let a=0;a<125;a++){
    let x=node(a),y=Z();
    for(let i=24;i>=0;i--){
      let h=i%5?Q[i].slice():Z();
      mac(h,x,y);
      y=h;
    }
    if(y.some(Boolean))throw Error("mask");
    cases++;
  }
  return [cases,Q.slice(0,25).filter(
    (a,i)=>i%5&&a.some(Boolean)).length];
}
console.log(raw()); // [125,20]
```

The independent leading-node calculation at \(a=25\) gave order 300 and coefficient 2 modulo five.

**Scope.** This removes the logarithmic factor in the general sufficient-rank scale. It does not establish linear growth in \(N\), first attainment, or a better single-instance bound than 5,030 at base eleven. 