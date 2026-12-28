# A uniform phase gap for the ternary Tate pair

The [ternary phase theorem](ternary-tate-oscillation.md) gives the split and nonsplit leading functions
$$
 P_3(\log_3 x)=\frac{J(x)}{2x^2},\qquad
 P_1(\log_3 x)=\frac{3 I(x)}{x^2},\qquad 1\le x\le3,
$$
where $J(x)=\int_0^x F(y,y)\,dy$ and $I(x)=\int_0^{x/3}F(x-3y,y)\,dy$, using the same continuous two-block interpolation limit $F$. An integer certificate gives the phase-uniform bounds
$$
 \boxed{\frac{59}{100}<\frac{P_1(\theta)}{P_3(\theta)}<\frac{69}{100}\qquad(\theta\in\mathbb R).}
$$
In particular the actual ratio of invariant dimensions eventually lies strictly between these two numbers, by the uniform lower-order estimates in the phase theorem and compactness of the period. These are certified bounds, not claimed extremal values. This is for the full ternary Tate modules.

## Finite certificate covering the continuum

Use $F_k$ from the phase theorem with $D=3^k$, and let $J_k,I_k$ be the corresponding integrals. On the square used here $0\le F-F_k\le\varepsilon=(2k+5)/(4D)$. Hence it suffices to bound
$$
 \frac{6 I_k(x)}{J_k(x)+x\varepsilon}
 \ \le\ \frac{P_1(\log_3 x)}{P_3(\log_3 x)}
 \ \le\ \frac{6 I_k(x)+2x\varepsilon}{J_k(x)} .
$$
On each $x$-interval $[a/D,(a+1)/D]$, both $J_k(x)$ and $I_k(x)$ are quadratic polynomials: the moving line for $I_k$ crosses a fixed list of mesh facets between successive values of $x$ at mesh vertices, and both intersection endpoints and the integrand on each piece are affine. The breakpoints can occur only at multiples of $1/D$, since a mesh vertex $(i,j)/D$ is crossed at $x=(i+3j)/D$.

Evaluate at both endpoints and the midpoint. For a quadratic with values $a_0,a_{1/2},a_1$ there, its three Bernstein coefficients are $a_0,\,2a_{1/2}-(a_0+a_1)/2,\,a_1$. Positivity of each coefficient proves positivity throughout the interval. For each of the 1,458 intervals at $k=6$, the script checks positivity of both denominators and the two desired cross-multiplied inequalities using exact integers. The argument uses no interpolation of the *ratio* and no inference from finite samples alone.

For the integral evaluations, rescale the mesh to unit cells. Along the line in $I_k$, at these three $x$-values, horizontal crossings occur at integral positions of $y$, vertical crossings have denominator dividing six, and diagonal crossings have denominator dividing eight. Trapezoids of step $1/24$ are therefore exact. The endpoints are on the axes where $C=0$. Along the diagonal, simple unit trapezoids and one possible half-step are exact. The appendix multiplies by common denominators before computing Bernstein coefficients; all integer products are well below the exact integer limit $2^{53}$ at the stated depth.

## Exact replay (JavaScript)

```javascript
function phaseBounds(k){
const D=3**k, n=3*D+2,M=new Int32Array(n*n).fill(-1);
function rho(a,b){let z=0;while(a||b){const c=a%3+b%3;if(c)z++;if(c<2)break;a=Math.floor(a/3);b=Math.floor(b/3)}return z}
function C(a,b){if(a>b)[a,b]=[b,a];if(!a)return 0;if(a===1&&b===1)return 1;const key=a*n+b;if(M[key]>=0)return M[key];let u=a%3,v=b%3,A=(a-u)/3,B=(b-v)/3,z=u&&v?rho(A,B):0;for(let j=1;j<=3;j++)z+=C(A+Number(u>=j),B+Number(v>=j));return M[key]=z}
function nonsplit(D2){const target=12*D2,S=target/3;let sum=0;for(let t=1;t<S;t++){const X=target-3*t,Y=t;const a=Math.floor(X/24),b=Math.floor(Y/24),u=X%24,v=Y%24;sum+=u>=v?(24-u)*C(a,b)+(u-v)*C(a+1,b)+v*C(a+1,b+1):(24-v)*C(a,b)+(v-u)*C(a,b+1)+u*C(a+1,b+1)}return sum}
const prefix=[0];for(let a=0;a<3*D+1;a++)prefix.push(prefix.at(-1)+C(a,a)+C(a+1,a+1));
function split8(D2){const a=D2>>1;return 4*prefix[a]+(D2%2?3*C(a,a)+C(a+1,a+1):0);}
function vals(z){const out=[];for(let w=0;w<3;w++){const j=z[w];out.push(w===1?2*j-(z[0]+z[2])/2:j);}return out}
let best=-1,worst=2,arg=[],arl=[];let old;
for(let a=D;a<3*D;a++){const r=[old??nonsplit(2*a),nonsplit(2*a+1),nonsplit(2*a+2)];old=r[2];
const Ds=[split8(2*a),split8(2*a+1),split8(2*a+2)].map(z=>12*z);
const upper=r.map((v,i)=>v+24*(2*k+5)*(2*a+i));
const lowerDs=Ds.map((v,i)=>v+12*(2*k+5)*(2*a+i));
const v1=vals(upper),v2=vals(Ds),v3=vals(r),v4=vals(lowerDs);
for(let i=0;i<3;i++){if(v2[i]<=0||v4[i]<=0)throw Error("nonpositive Bernstein denominator");if(100*v1[i]>=69*v2[i]||100*v3[i]<=59*v4[i])throw Error('exact rational comparison failed');const x=v1[i]/v2[i],y=v3[i]/v4[i];if(x>best){best=x;arg=[a,i,v1[i],v2[i]]}if(y<worst){worst=y;arl=[a,i,v3[i],v4[i]]}}
}
return {D,best,worst,arg,arl};
}
console.log(phaseBounds(6));
```
