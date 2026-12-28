# Modular regular-unipotent centralizer invariants for GL₃

This note gives an all-degree basis and dimension formula for divided powers. A single monodromy operator does not see all of the algebraic centralizer. The representation calculation below is exact; the arithmetic Frobenius comparison remains open here.

# 1. Formula
Let k be an algebraic closure of the prime field of characteristic p. In the three-dimensional standard module W take Nx=0, Ny=x, Nz=y. Write U for the unipotent part of the algebraic centralizer of u=1+N, so g(A,B)=1+AN+BN² and the full centralizer C is the product of scalars with U. Put Dₘ=ΓᵐW, the tensor permutation invariants. For m≥0 write n=m+2 in base p. List its occupied positions i₁<⋯<iᵣ from position zero. Let eₐ count the digits at least two among the first a occupied positions.
```math
\boxed{\displaystyle
\dim D_m^U=\sum_{a=1}^{r}(i_a+e_a),\qquad
e_a=\#\{b\le a:n_{i_b}\ge2\}.}
```
Equivalently, read the digits of m+2 from low to high. Count how many digits at least two have been seen, including the current one. At each nonzero digit add its position and that running count. At p=2 the answer is simply the sum of occupied positions.
For p odd and n<pᵈ the sharp maximum is d², attained when all d digits are at least two. For p=2 and d≥2 the sharp maximum is d(d−1)/2 at n=2ᵈ−1. At n=pᵈ the answer drops to d whenever n≥2. These follow directly from the sum. The ordinary symmetric power has a single U-invariant line in all degrees, since dehomogenization at x=1 gives a transitive action on (y,z) by (y+A,z+Ay+B).
# 2. An explicit basis
Use E(c,b,a) for the sum of distinct words with c copies of x, b of y and a of z, so c+b+a=m. Set
```math
\rho(d)=p^{v_p(d+1)},\qquad L=\rho(c),\quad P=\rho(b),\quad \eta=\bigl(\lfloor b/P\rfloor+1\bigr)\bmod p.
```
The scalar η is nonzero by the definition of P. Take exactly the following vectors.
**I.** For b<L and a<P take E(c,b,a).
**II.** For P≤a<2P and b+2P<L take
```math
E(c,b,a)+\eta E(c-P,b+2P,a-P).
```
This also determines a weight decomposition for the normalizing torus diag(1,s,s²). Each vector displayed has character s to the power b+2a, common to its two terms in II. That torus normalizes U and is distinct from the scalar center.
# 3. Why at most two words are needed
**Central translation.** The operator g(0,B) sends z to z+Bx. On E(c,b,a), the coefficient of Bʲ is (c+j choose j) times E(c+j,b,a−j) for j≤a. For fixed j all these destinations are distinct. The first positive j with nonzero coefficient before truncation is L, by the no-carry criterion in Lucas's theorem. Thus its algebraic fixed space consists precisely of the E with a<L. This is the dual form of the N²-translation coinvariant reduction on Symᵐ under the reversed-letter pairing. The same binomial test occurs in the classical James-pair criterion, as recorded by [Donkin–Geranios, p. 5](https://eprints.whiterose.ac.uk/id/eprint/141247/1/First_degree_cohomology_of_Spechts_and_extensions_of_symmetric_powers.pdf#page=5).
**Residual additive action.** U is commutative. On that central fixed space g(t,0) is an additive action because the extra factor g(0,tt′) acts trivially. This step also works at p=2, where the original u has order four. Write Xⱼ for the coefficient of tʲ. The additive identity gives XᵢXⱼ=(i+j choose i)Xᵢ₊ⱼ. By building up base-p digits without carries it suffices to test X_Q for Q a power of p.
The coefficient from moving i letters y to x and j letters z to y is
```math
{c+i\choose i}{b-i+j\choose j}E(c+i,b-i+j,a-j),\qquad i+j=Q,\quad i\le b,\quad j\le a.
```
There are **no mixed contributions** for such Q on the central fixed space. If i>0 and the first binomial is nonzero, i must be divisible by L since all lower digits of c are p−1. Then Q≥L and L divides j=Q−i. But j≤a<L. Hence j=0. With cₗ,bₗ denoting base-p digits, we obtain precisely
```math
X_{p^\ell}E(c,b,a)=
(c_\ell+1)E(c+p^\ell,b-p^\ell,a)
+(b_\ell+1)E(c,b+p^\ell,a-p^\ell),
```
where negative counts mean zero and coefficients are taken in k. This two-term formula, rather than a rank assumption, drives the result.
**Necessity by the largest x-count.** Take a nonzero U-invariant vector and a term E(c,b,a) in it with maximal c. At Q=L the first output, when b≥L, has nonzero coefficient. Its only possible other source has x-count c+L, impossible. Thus b<L. If a<P this is I. Conversely in I, P≤L and both outputs vanish for every Q.
Suppose a≥P. The second output at Q=P has nonzero coefficient η. Its only possible cancelling term is E(c−P,b+2P,a−P). Since P≤a<L, the digits of c below L are p−1, so the P digit of c−P is p−2 and ρ(c−P)=P. Central invariance of the partner therefore forces a−P<P. Its first coefficient at Q=P is −1, forcing the partner coefficient to be η times the original. If b+2P≥L, its first output at Q=L would be nonzero, since subtracting P has left the L digit of c unchanged. The only possible other source would have x-count c−P+L>c. This proves b+2P<L.
**Sufficiency and exact signs.** Under the inequalities in II the first term has precisely one nonzero prime-power change, at Q=P, from z to y. The partner has precisely one, at Q=P from y to x. Indeed, below L all digits of c−P are p−1 except at P. Also b+2P has all digits below P equal to p−1 and a−P<P. The common destination E′=E(c,b+P,a−P) satisfies I. In particular every product of two positive prime-power operators kills each of the two inputs. The no-carry factorization then proves the full polynomial identities
```math
(g(A,B)-1)E(c,b,a)=\eta A^P E',\qquad
(g(A,B)-1)E(c-P,b+2P,a-P)=-A^P E'.
```
Subtract the resulting basis vector with its prescribed coefficient from the original invariant. Doing this for every term with maximal c strictly lowers that maximum. This proves spanning by induction. Independence follows by taking the greatest leading x-count in any proposed relation, since the leading triples are distinct and partner terms have strictly smaller x-count. No assumption on independence of the two adjacent transvections was made. They have the same parameter A.
# 4. Counting the basis by digits
Write c+1=tL, b+1=vP where neither t nor v is divisible by p. The starting equality is n=m+2=tL+vP+a. In I, P≤L because b<L. In II, P<L. Let L=pⁱ and P=pʲ.
**I with P=L.** Necessarily v=1 and n=(t+1)L+a with a<L. There is exactly one triple for each i with ⌊n/L⌋≥2 and nᵢ≠1. Among positions 0 through the highest occupied index iᵣ these are precisely the digits different from one. The highest position with digit one is already excluded by that rule.
**I with P<L.** Here v<L/P because v is prime to p. The remainder of n modulo L is vP+a with 0≤a<P. Thus these triples correspond bijectively to pairs j<i of occupied positions. There are r(r−1)/2 of them.
**II.** Write a=P+a′ with 0≤a′<P. The condition b+2P<L says v+2≤L/P. Thus
```math
n=tL+(v+1)P+a',\qquad
2\le v+1\le L/P-1,\qquad p\nmid v.
```
The position i must be occupied. The block of digits j through i−1 read as an integer must be at least two and must not be 1 modulo p. Conversely these requirements reconstruct t,v,a′ uniquely, hence the basis vector. They are equivalent to nⱼ≠1 and the presence of at least one occupied position in [j,i). For i=iₐ this gives no choices when a=1, and otherwise gives every j≤iₐ₋₁ with digit different from one.
Let B(i) count positions from 0 through i whose digits differ from one. Case I with equal scales contributes B(iᵣ), and II contributes the sum of B(iₐ) for a<r. Since B(iₐ)=iₐ+1−a+eₐ, adding the distinct-scale I contribution gives exactly the boxed formula.
# 5. First new strip and controls
For odd p write m=2p−1+h with 1≤h≤p. For 1≤h≤p−2 the answer is four, with basis
```math
E(m,0,0),\quad E(2p-1,h,0),\quad E(p-1,p-1,h+1),\quad
E(2p-1,h-1,1)+hE(2p-2,h+1,0).
```
At h=p−1 or h=p the answer is two. Alongside E(m,0,0) take respectively E(2p−1,p−1,0) or E(2p−1,p−1,1). For p=2 the new degrees m=4,5 both give three. In degree four take E(4,0,0), E(3,1,0), E(3,0,1)+E(2,2,0). In degree five take E(5,0,0), E(3,2,0), E(3,1,1).
**Sign control at p=5,m=11.** E(9,1,1) changes by 2A E(9,2,0) and E(8,3,0) by −A E(9,2,0). Their combination with coefficient +2 is invariant, whereas coefficient −2 produces 4A E(9,2,0). Here the two powers each have 16 fixed dimensions for u alone. The full U-fixed dimensions are one and four.
**Higher-order control at p=3,m=13.** E(8,2,3) and E(5,8,0) change by +A³ E(8,5,0) and −A³ E(8,5,0). Both pass the first differential test separately. Only their sum spans the invariant line in this pair. The digit count is five from 15=(120)₃, while the single u-fixed dimension is 35 on either power. The single-operator dimensions here are checked independently by the replay below.
# 6. Geometric interpretation
Use the modular [Bezrukavnikov–Riche–Rider equivalence, Theorem 5.4 and Figure 5.1](https://arxiv.org/pdf/2005.05583#page=26), with Proposition 5.8, Theorem 6.1, Corollary 9.3 and Proposition 9.4 for the monodromy and full centralizer. Take GL₃ in geometric characteristic different from the coefficient prime p, over an algebraic closure of a finite field, with k as above. Both lattice quotients by the corresponding roots are free of rank one, and the type A₂ bound is p>1. This covers p=2 and p=3.
Write Z⁰ for the projected central functor and ℒ₁ for the kernel of monodromy minus identity on Z⁰W. Let ℒₘ be the mth quotient convolution power of ℒ₁, using the unit for m=0. Under the equivalence this is the scalar character of degree m with U trivial. The calculated number is
```math
\dim\operatorname{Hom}(\mathcal L_m,Z^0D_m)=
\dim\operatorname{Hom}(\mathcal L_m,\ker(m^0_{D_m}-1))=\dim D_m^U.
```
The kernel on the right of the second Hom is retained as a geometric object. Its underlying dimension alone counts only one generator. With a determinant twist by j one must change the scalar test to degree m+3j. Untwisted C-invariants without the matching line vanish in positive degree. Reconstructing a calibrated one-parameter action from generator samples does not recover the second GL₃ direction. Indeed, for an integer power of u, the binomial expansion gives 2B=A²−A. In characteristic two the equation reduces to A²=A; one must not divide by two. No arithmetic Frobenius transport or priority claim is intended.
# 7. Exact independent replay
Copy the following JavaScript to `gl3-monodromy.js` and run `node gl3-monodromy.js`. It checks the digit formula and basis against full expansion on the ordinary permutation quotient using the reversed-letter pairing. The source xᵃyᵇzᶜ is dual to E(c,b,a), and g(A,B) is self-adjoint for this pairing of the two spaces, since reversing the three letters conjugates its transpose back to itself. Thus each full polynomial coefficient of a source difference supplies one row testing the proposed divided invariants. The rank calculation never uses the central reduction or the two-term lemma. It also sums the coefficients at (A,B)=(1,0) to check the cyclic dimension by a distinct elimination.
The replay checks 114 prime–degree cases over p=2,3,5,7,11, including 657,348 coefficient rows, 62 signed pairs, seven higher prime-power pairs, and 51 opposite-sign controls at odd primes. Sample arrays list terms as [x-count,y-count,z-count,coefficient].
```javascript
// All field calculations below use small integer residues.
const check=(v,k)=>{if(!v)throw Error(k)};
function digits(m,p){
 let ans=0,heavy=0;
 for(let n=m+2,i=0;n;n=Math.floor(n/p),i++){
   if(n%p>=2) heavy++;
   if(n%p) ans+=i+heavy;
 }
 return ans;
}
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
let cases=0,pairs=0,rows=0,negative=0,largeStep=0;
function verify(m,p){
 const mod=a=>((a%p)+p)%p;
 const C=[[1]];
 for(let n=1;n<=m;n++)C.push(Array.from({length:n+1},(_,j)=>
     ((C[n-1][j]||0)+(C[n-1][j-1]||0))%p));
 const id=(c,b,a)=>(c*(m+1)-c*(c-1)/2+b);
 const dim=(m+1)*(m+2)/2;
 const vs=basis(m,p);
 check(vs.length===digits(m,p),'digit count');
 const blocked=new Set(),signed=[];
 for(const v of vs){
   const [c,b,a]=v[0],h=id(c,b,a);
   check(!blocked.has(h),'pivot');blocked.add(h);
   if(v.length===2){
      const [x,y,z,u]=v[1];
      check(x+y+z===m&&Math.min(x,y,z)>=0&&x<c&&u>0,'partner');
      signed.push([h,id(x,y,z),u,c-x,id(c,b+c-x,z)]);
   }
 }
 const piv=new Map();
 function add(row,j,v){let t=mod((row.get(j)||0)+v);if(t)row.set(j,t);else row.delete(j)}
 function reduce(row,table=piv){
   while(row.size){
     const j=Math.min(...row.keys()),r=table.get(j);
     if(!r){
       let u=1;while((u*row.get(j))%p!==1)u++;
       for(const [a,v] of row)row.set(a,mod(v*u));
       table.set(j,row);return;
     }
     const t=row.get(j);
     for(const [a,v] of r)add(row,a,-t*v);
   }
 }
 // Independent full coinvariant rows on Sym^m, with reversed pairing.
 // Expand x^a (y+A x)^b (z+A y+B x)^c, keeping independent A,B.
 const cert=new Set(),single=new Map();
 for(let c=0;c<=m;c++)for(let b=0;b+c<=m;b++){
   const a=m-c-b, poly=new Map();
   for(let i=0;i<=b;i++)for(let j=0;j<=c;j++)for(let k=0;k+j<=c;k++){
      if(i+j+k===0)continue;
      const v=C[b][i]*C[c][j]*C[c-j][k]%p;
      if(!v)continue;
      const A=i+j,B=k,key=A*(m+1)+B;
      if(!poly.has(key))poly.set(key,new Map());
      add(poly.get(key),id(c-j-k,b-i+j,a+i+k),v);
   }
   const cyclic=new Map();
   for(const [key,row] of poly){
     if(key%(m+1)===0)for(const [a,v] of row)add(cyclic,a,v);
     for(const j of blocked)if(row.has(j)){
       const pair=signed.find(v=>v[0]===j);
       check(pair,'ordinary invariant');
     }
     for(const [h,g,u,P,out] of signed){
       const v=row.get(h)||0,w=row.get(g)||0;
       check(mod(v+u*w)===0,'signed annihilation');
       if(v||w)check(key===P*(m+1)&&out===id(c,b,a),'unexpected residual');
       if(key===P*(m+1)&&out===id(c,b,a)){
         check(v===u&&w===p-1,'sign and destination');
         cert.add(h);
         if(p>2){check(mod(v-u*w)!==0,'negative');negative++}
       }
     }
     rows++;reduce(row);
   }
   reduce(cyclic,single);
 }
 if(p>2){const r=m%p;check(dim-single.size===(dim-(r+1)*(r+2)/2)/p+Math.ceil((r+1)/2),'cyclic')}
 else{const e=m-m%2,a=Number(e%4===0),b=(e/2+1-a)/2;
   check(dim-single.size===a+b+(dim-(m%2?3:1)*a-2*b)/4,'order four')}
 check(cert.size===signed.length,'missing signed row');
 check(dim-piv.size===vs.length,'unfiltered rank '+[m,p,dim-piv.size,vs.length]);
 pairs+=signed.length;largeStep+=signed.filter(x=>x[3]>1).length;
 cases++;
}
for(const p of [2,3,5,7,11])for(let m=0;m<=Math.max(19,3*p-1);m++)verify(m,p);
console.log({cases,rows,pairs,negative,largeStep});
for(const [p,m] of [[2,4],[2,5],[3,6],[3,13],[5,11]])console.log({p,m,vs:basis(m,p)});
```
