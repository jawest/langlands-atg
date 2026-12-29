# A rank-5,030 witness for depth 26 at base eleven

**Depth 26 is attained at rank 5,030** for \(p=5,\ B=11,\ v_5(j)=2\), in the inherited geometric quotient-point model. This saves 2,796 standard ranks (35.7%) over the published separated-window bound of 7,826. Combined with the published lower bound, the first optimal-depth rank lies in **[139, 5,030]**.

The improvement comes from cancelling the leading coefficients of the interpolation relation before choosing the window widths.

## 1. Construction

Write \(A=\mathcal O[z]/z^{5030}\), \(T(z)=(1+z)^{11}-1\), and work temporarily in \(R=\mathbf F_5[z]/z^{301}\). Set
\[
 \eta_a=\frac{(1+z)^{11^a}-1}{z},\qquad
 Q(X)=\prod_{a=0}^{24}(X-\eta_a).
\]

The node product has minimum order
\[
 H=20\cdot4+4\cdot24+124=300.
\]
Indeed \(v_z(\eta_a-\eta_b)=5^{1+v_5(a-b)}-1\) before truncation, and the interval of 25 consecutive differences gives the asserted minimum, achieved at \(a=25\).

Use the following starts, indexed by \(i=0,\ldots,25\).
```
0,301,1327,2253,3179,4105,4306,482,1508,2434,3360,3561,4487,
663,1689,2615,2816,3742,4668,844,1870,2071,2997,3923,4849,1025
```
Thus \(b_i\equiv i\bmod25\). Put \(D(x)=1+2x+2x^2+x^3\) and
\[
 u_0=1+z^{80}D(z^5)+z^{116}D(z),\qquad
 u_{5r}=1-rz^{16}D(z)\quad(1\le r\le4),
\]
with all other \(u_i=1\). Define \(f_i(z)=z^{b_i}u_i(z)\) and
\[
 \Phi_i(X)=X^{b_i}u_i(zX).
\]

In \(R[X]/Q\) the first 25 columns form a basis, since modulo \(z\) they are \(1,X,\ldots,X^{24}\). Consequently there is a unique relation \(P=\sum c_i\Phi_i\) divisible by \(Q\), with \(c_{25}=1\).

The exact coefficient calculation below gives
\[
 \operatorname{ord}_z c_i=
 \begin{cases}
 0&i=0,25,\\
 100&i=5,10,15,20,\\
 120&5\nmid i .
 \end{cases}
\]
The required widths are therefore \(301,201,181\), respectively. Their sum is \(5026\), and the displayed starts fit them into rank \(5030\) with four unused positions.

Finally \(P\bmod z=X^{1025}-1\), so the quotient \(P/Q\) at \(X=1,z=0\) equals \(41\equiv1\bmod5\). It follows that \(P(\eta_a)\) has order at least 300 everywhere and exactly 300 at \(a=25\).

## 2. Full geometric descent

Let \(\pi\) sort the starts in increasing order and lift the \(u_i\) integrally. Put
\[
 v=\sum_{\ell=0}^{25}5^{25-\ell} f_{\pi_\ell},\quad
 I=\sum_{a\ge0} A\,T^av,\quad
 L=5^{26}A+(5,z)I .
\]

For window \(i=\pi_\ell\), extract its coefficients, divide by \(5^{25-\ell}\), and reduce modulo five. On \(hT^av\) the result is \(\bar h\,\Phi_i(\eta_a)\) through the specified width. Earlier windows carry an extra factor five, while later windows start beyond the extraction range.

Weight these readings by the \(c_i\) and take degree 300. The resulting additive reading annihilates \(5^{26}A+5I+zI\). On \(T^{25}v-v\) it is nonzero. Thus
\[
 T^{25}v-v\notin L.
\]

Use the actual primitive point quotient \(\rho:J\to P\) and \(K=\ker\rho\). With \(V_a=(T^av)(N_J)\), take
\[
 \Lambda=5^{26}J+\sum_a5V_a(J)+\sum_a V_a(K).
\]
The integral transport annihilator has unit constant term, so a finite orbit span suffices and is stable in both directions. This is the full geometric kernel correction of the [eventual-depth theorem](https://github.com/jawest/langlands-atg/blob/main/paper/eventual-marked-depth.md). Its projective test is precisely \(L\).

The restriction of \(5V_0\) to \(K\) lands in \(5\Lambda\), giving actual quotient-point descent. The tested reduced difference survives because
\[
 5(T^{25}v-v)\notin5L.
\]
The quotient-normalization multiplier has constant coefficient one and acts trivially on this marked reduction by the \(zI\) correction. Since the reduced transport is unipotent, the same witness detects every extension difference of valuation two. Rank shifting gives attainment at all ranks at least 5,030.

## 3. Exact replay

The following standalone JavaScript checks the relation orders. Only precision 121 is necessary for the width computation. The full relation exists uniquely by the basis argument above.

```js
function orders(){
  let zero=()=>Array(121).fill(0), one=zero();
  one[0]=1;
  let Q=[one];
  for(let a=0;a<25;a++){
    let x=11n**BigInt(a),u=1n;
    let E=one.map((_,i)=>
      Number((u=u*(x-BigInt(i))/BigInt(i+1))%5n));
    let H=[zero(),...Q.map(A=>A.slice())];
    Q.forEach((A,i)=>A.forEach((c,j)=>{
      if(c) for(let k=0;k+j<=120;k++)
        H[i][j+k]=(H[i][j+k]+4*c*E[k])%5;
    }));
    Q=H;
  }
  let C=Q.slice(0,25),D=[1,2,2,1];
  if(C.some((A,i)=>A.slice(0,80).some(
    (x,j)=>x!==(!i&&!j?4:0)))) throw Error("initial order");
  D.forEach((x,j)=>{
    for(let d of [80+5*j,116+j])
      C[d%25][d]=(C[d%25][d]+x)%5;
  });
  D.forEach((x,j)=>{
    for(let r=1;r<=4;r++){
      let A=C[(5*r+16+j)%25];
      for(let k=0;k<=104-j;k++)
        A[k+16+j]=(A[k+16+j]+r*x*C[5*r][k])%5;
    }
  });
  return C.map(A=>A.findIndex(Boolean));
}
console.log(orders());
```

The abbreviated calculation works because \(X^{25}=1+O(z^{80})\) modulo \(Q\). Hence \(X^{1025}=X^{25}\bmod z^{121}\), and the powers multiplying all positive-order relation coefficients can be reduced modulo 25. The first correction loop removes the low terms via \(u_0\). The second uses the coefficients at positive multiples of five, whose corrections land only on nonmultiples of five.

The sufficient rank is not asserted to be the first attainable rank.
