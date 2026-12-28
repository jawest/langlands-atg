# Modular regular-unipotent centralizer invariants for GL₄

The [GL₃ two-term theorem](modular-gl3-monodromy.md) breaks in GL₄. The first failure is degree four at p=2 and p=3, and degree p at each p≥5. At p=5, degree six requires a four-term vector. These are obstructions to spanning by smaller supports, proved by a forced coefficient in a homogeneous weight space.

# 1. Model and results

Take k an algebraic closure of the prime field of characteristic p and W with basis x,y,z,w. Put Nx=0, Ny=x, Nz=y, Nw=z. The regular unipotent centralizer in GL₄ is the product of scalars with

```math
U=\{g(A,B,C)=I+AN+BN^2+CN^3\} .
```

Write E(a,b,c,d) for the sum of distinct tensor words with those letter counts in Dₘ=ΓᵐW. The diagonal matrices with entries 1,s,s²,s³ normalize U, so the fixed space is graded by b+2c+3d. Its weight projections preserve invariance and can only shrink orbit-sum support. The subspace with d=0 is exactly the previous rank-three model. In what follows a “new” vector means one having some d>0 coefficient.

**First modular strip.** For m<p the dimension is one. For odd p the complete first strip is

```math
\dim D_m^U=\begin{cases}
4 & p\le m\le 2p-4,\\
3 & 2p-3\le m\le 2p-1 .
\end{cases}
```

At p=3 the first interval is empty. At p=2 both degrees 2,3 have dimension two. In degree four at p=2 the dimension is five. The proof gives bases from the GL₃ vectors and stated additions.

**An all-degree first-weight test.** For m≥p set m=tp+h−1 with t≥1 and 1≤h≤p, and put a=tp−1. No new vector can occur below weight h+2. At weight h+2 the only possible term involving w is L below. For odd p the entire fixed weight space is a line except when h=p−2 and p does not divide t, in which case it is zero. At p=2 a nonzero coefficient of L is possible exactly for m≡0 mod 4 or m≡1 mod 8. This last statement tests the coefficient, leaving open the possibility of an inherited vector in the same weight.

Set

```math
L=E(a,h-1,0,1),\quad M=E(a-1,h,1,0),\quad
R=E(a,h-2,2,0),\quad Z=E(a-2,h+2,0,0).
```

An invalid count means an absent term. For odd p, whenever the line exists, its normalized generator is

```math
\boxed{L+hM+R+\binom{h+1}{2}Z.}
```

For every p≥5 and 2≤h≤p−3 all four terms are present and nonzero. This is an infinite family in m for each such prime. The number of terms in any expression with the specified L coefficient is at least four, even if different weights are allowed.

# 2. Reduction and the forced equations

The action of 1+CN³ replaces w by w+Cx. At fixed positive shift j its destinations are distinct, and the coefficient from E(i,b,c,d) is (i+j choose j) if j≤d. By Lucas the first positive shift with nonzero coefficient is ρ(i)=p raised to the valuation of i+1. Thus invariance forces d<ρ(i) term by term. When d>0 this implies i≤tp−1=a. Hence

```math
b+2c+3d=m-i+c+2d\ge h+2,
```

with equality only at L. At weight h+2 the w-free terms have counts (a+c−2,h+2−2c,c,0). For c≥3 the linear B coefficient from z→x is a+c−1≡c−2, nonzero because c≤⌊(p+2)/2⌋. Its destination has positive z-count and cannot be supplied by L, which changes w to y under B. These terms vanish. Only L,M,R,Z remain.

Test g(A,0,0), g(0,B,0), g(0,0,C) separately. Their products cover U because the additional C coordinate from multiplying the first two is AB. No additive group law for the A curve is needed. Put

```math
F=E(a,h-1,1,0),\qquad G=E(a,h,0,0),\qquad H=E(a-1,h+1,0,0).
```

For a vector lL+vM+rR+z₀Z, the coefficient of BG must vanish. So must those of AF and AH. Counting output preimages gives the simultaneous equations

```math
h l-v=0,\qquad l-v+(h-1)r=0,\qquad
(h+1)v-2z_0=0.
```

Indeed the A change of M has contributions aF+(h+1)H, where a≡−1, and the A change of Z has coefficient a−1≡−2 at H. The two moves in the A curve share the same parameter. In the odd case the equations force the displayed generator after setting l=1, with R absent if h=1. If l=0 all coefficients vanish. These three rows already prove the lower bounds on support.

# 3. Checking the higher terms

For odd p on the proposed vector, it suffices to record the following individual changes under the two pure curves. Rows with coefficient zero in the proposed vector are omitted from use. This matters for M at h=p and Z at h=p−1,p.

| Term | Change on the A curve | Change on the B curve |
|---|---|---|
| L | A F | h B G |
| M | −A F+(h+1)A H−h A²G | −B G |
| R | (h−1)A F+(h choose 2)A²G | 0 |
| Z | −2A H+A²G, plus the exception below | 0 |

For example in M the simultaneous shifts y→x and z→y give a·h≡−h at A²G. For R, any shift of one or two z letters to x under B has a carry since x-count ends in p−1. For each A change, the x-count ends in p−1, p−2 or p−3. Thus shifts of fewer than p y letters to x vanish beyond respectively zero, one or two. The only possible p-letter shift among the terms being used occurs in Z at h=p−2. All C changes vanish by the initial restriction.

The A²G coefficient in the combined vector is

```math
-h^2+\binom h2+\binom{h+1}{2}=0.
```

At h=p−2, Z has p letters y and its coefficient in the combined vector is 1 modulo p. Moving them all to x contributes

```math
\binom{tp+p-3}{p} A^p E(m,0,0,0)=t A^p E(m,0,0,0)\quad\text{in }k.
```

There is no other source. This proves both the obstruction and the sufficiency when p divides t. In particular the ordinary first differentials would give a false positive at the exceptional residue.

**Characteristic two.** At h=1, R is absent and the linear rows force v=l. The A²G coefficient from M is 1 and from Z is (a choose 2)≡t−1. Thus l=1 requires t even and z₀=1. The remaining A³ from Z has coefficient (a+1 choose 3)=0 in k since a+1 is even. The invariant is L+M+Z. If Z is absent (t=1), the A² defect already rules out L.

At h=2 the linear rows force v=0 and r=l. The B² contribution from R to the pure x word is (a+2 choose 2)≡t. Therefore l=1 requires t even. Now A²G from R forces z₀=1 since (a choose 2)≡1. The A³ coefficient from Z vanishes as above, while the A⁴ coefficient is (a+2 choose 4)≡⌊t/2⌋ modulo two. Thus t must be divisible by four and L+R+Z works exactly then. This proves the two binary residue conditions. Modulo two, the first failure of the GL₃ two-term form already involves a second-order coefficient.

# 4. Why this gives the entire first strip

Take p≤m≤2p−1. Every term with d>0 surviving C has x-count p−1. If d≥2 its linear B move w→y has nonzero coefficient b+1, since b≤p−2. Its only other possible source via z→x would have x-count p−2 and w-count d−1>0, forbidden by C. Hence d≥2 is impossible.

For d=1 and c>0, the move z→y at linear A has nonzero coefficient b+1 because b+c=h−1≤p−1. To cancel this output, a move y→x would require x-count p−2 and positive w-count. A move w→z would require d=2. Both have just been ruled out. Thus L is the only possible w term in the entire strip. The above calculation adds exactly one line to the GL₃ dimension when L survives. For odd p this happens except at h=p−2. At p=2 neither t=1 case survives. For m<p the central restriction leaves only the rank-three part. This proves the first-strip count using the [GL₃ dimension and basis](modular-gl3-monodromy.md).

**Binary degree-four check.** At p=2,m=4 the C test leaves for d>0 only E(3,0,0,1) and E(1,b,c,1) with b+c=2. The latter three have distinct weights 5,6,7. In weight five the w term E(1,2,0,1) has an A² change to E(3,0,0,1) with coefficient (3 choose 2)=1 modulo two. No w-free input can supply it. In weight seven the w term E(1,0,2,1) has a B² change to E(3,0,0,1), with no competing term. In weight six E(1,1,1,1) is invariant, since in characteristic two the alternating volume tensor is the orbit sum. Thus the three inherited lines, the weight-three line and this volume line give five.

# 5. Small signed certificates

* At p=2,m=4 the weight-three invariant is E(3,0,0,1)+E(2,1,1,0)+E(1,3,0,0). The BG and A²G equations require both partner terms.

* At p=3,m=4 the weight-four invariant is E(2,1,0,1)−E(1,2,1,0)+E(2,0,2,0). Reversing the middle sign violates the BG equation. The full divided fixed dimension is three, while a single u fixes six dimensions.

* At p=5,m=6 the weight-four line is E(4,1,0,1)+2E(3,2,1,0)+E(4,0,2,0)+3E(2,4,0,0). The A² cancellation is −4+1+3=0. The full divided fixed dimension is four, while u fixes seventeen dimensions.

* For p≥5, m=p has L+M+Z as its first unavoidable triple. For p=2,3 all smaller degrees than four have only inherited GL₃ vectors. This proves the claimed minimal degrees. Any sum of invariant vectors supported on at most two orbit sums would still have zero L coefficient, by the forced rows.

# 6. Which statements are geometric?

For the modular [Bezrukavnikov–Riche–Rider comparison](https://arxiv.org/pdf/2005.05583#page=26), take GL₄ over an algebraic closure of a finite field of characteristic different from the coefficient prime p, with coefficient field k. The root and coroot lattice quotients are both free of rank one via summation. Thus the first alternative of Theorem 5.4(1) applies even at p=2. The type A₃ bound in Figure 5.1 is p>1. Theorem 5.4, Proposition 5.8, Theorem 6.1, Corollary 9.3 and Proposition 9.4 give the monoidal equivalence in the projected Iwahori category, restriction to the algebraic centralizer and the identification of monodromy with u.

Let Z⁰ be the projected central functor and ℒₘ the mth quotient convolution power of the kernel of monodromy minus identity on Z⁰W. This is the scalar line of weight m, so the fixed dimensions above compute

```math
\dim\operatorname{Hom}(\mathcal L_m,Z^0D_m)=\dim D_m^U.
```

The ordinary symmetric power gives dimension one by the transitive action on the chart x=1. Every such map factors through the monodromy kernel. The underlying vector-space dimension of that kernel counts only the single generator. The monodromy matrices on the ordinary and divided powers are transposes under the reversed-letter pairing. A determinant twist by j shifts the scalar label by 4j.

The signed vectors describe morphisms after choosing the standard representation and a regular Jordan basis. The grading and minimum orbit support are statements in that framed representation model. They are not asserted to be intrinsic support or cost invariants in the geometric category. No all-degree formula for the whole GL₄ fixed dimension is claimed.

# 7. Independent exact replay

Copy the JavaScript below to `gl4-monodromy.js` and run `node gl4-monodromy.js`. The script uses the full action in the reversed ordinary symmetric-power pairing. It expands the four linear forms on xᵈyᶜzᵇwᵃ and retains independent A,B,C monomials. It does not use the central reduction to build its constraints. Sparse elimination uses the smallest column index at every step. Adding the row that sets the L coordinate to zero tests whether L occurs on the kernel. For larger degrees it keeps weights ≤h+2, an exact test for this slice since the polynomial exponent weights 1,2,3 precisely measure the weight drop. The single-generator calculation is reported only for full-degree runs.

The replay checked 85 marked slices, 44 full-degree cases, 253,370 coefficient rows, 65 explicit surviving vectors and 192 individual odd-characteristic sign-flip controls. The full-degree cases include every m through at least 2p−1 at p=2,3,5,7. The general arguments are separate from the finite checks.

```javascript
// Plain JavaScript. Sparse elimination of the full polynomial action
// via the reversed pairing with the ordinary symmetric power.
let cells=0,fulls=0,lines=0,rows=0,flips=0;
function audit(p,m,full){
 const t=Math.floor(m/p),h=m%p+1,a=t*p-1,D=h+2;
 const bound=full?3*m:D, mod=x=>((x%p)+p)%p;
 const test=(b,k)=>{if(!b)throw Error([k,p,m])};
 function add(R,i,c){const w=mod((R.get(i)||0)+c);if(w)R.set(i,w);else R.delete(i)}
 const labs=[],id=new Map,wt=[];
 for(let b=0;b<=Math.min(m,bound);b++)for(let c=0;c<=Math.min(m-b,(bound-b)/2);c++)
   for(let d=0;d<=Math.min(m-b-c,(bound-b-2*c)/3);d++){
     const L=[m-b-c-d,b,c,d];id.set(String(L),labs.length);
     labs.push(L);wt.push(b+2*c+3*d)
   }
 const mark=id.get(String([a,h-1,0,1]));
 const ok=t>0&&(p===2?(h===1?t%2===0:t%4===0):h!==p-2||t%p===0);
 const vec=new Map;
 function put(b,c,d,v){
   if(b<0||!mod(v))return;
   const i=id.get(String([m-b-c-d,b,c,d]));test(i!==undefined,'term');vec.set(i,mod(v))
 }
 if(ok){put(h-1,0,1,1);put(h,1,0,h);put(h-2,2,0,1);put(h+2,0,0,p===2?1:h*(h+1)/2)}
 function reduce(piv,R){
   while(R.size){
     const j=Math.min(...R.keys()),old=piv.get(j);
     if(!old){let u=1;while(mod(u*R.get(j))!==1)u++;
       for(let [i,v] of R)R.set(i,mod(u*v));piv.set(j,R);return}
     const w=R.get(j);for(let [i,v] of old)add(R,i,-w*v)
   }
 }
 const piv=new Map,cyc=new Map,seen=new Set;
 // Digits encode exponents of y,z,w,A,B,C. The exponent of x is implicit.
 const base=Math.max(m,bound)+2,Y=1,Z=base,W=base**2,A=base**3,B=base**4,C=base**5;
 const forms=[[W,A+Z,B+Y,C],[Z,A+Y,B],[Y,A]];
 const digit=(r,b)=>Math.floor(r/b)%base;
 const weight=r=>digit(r,A)+2*digit(r,B)+3*digit(r,C);
 for(let row=0;row<labs.length;row++){
   const l=labs[row],pol=new Map,single=new Map;
   let M=new Map([[0,1]]);
   for(let j=0;j<3;j++)for(let v=0;v<l[j];v++){
     const R=new Map;
     for(let [k,c] of M)for(let d of forms[j])if(wt[row]+weight(k+d)<=bound)add(R,k+d,c);
     M=R
   }
   for(let [k,c] of M){
     if(k<A)continue;
     const i=digit(k,W),j=digit(k,Z),s=digit(k,Y);
     const q=id.get(String([i,j,s,m-i-j-s]));
     test(wt[q]===wt[row]+weight(k),'grading');
     const key=Math.floor(k/A);
     if(!pol.has(key))pol.set(key,new Map);
     add(pol.get(key),q,c);if(k<B)add(single,q,c)
   }
   for(const R of pol.values()){
     let sum=0;
     for(const [j,v] of vec){
       sum+=v*(R.get(j)||0);
       if(R.has(j)){seen.add(j);if(p>2)test(mod(-2*v*R.get(j))!==0,'flip')}
     }
     test(!mod(sum),'polynomial sign');rows++;
     reduce(piv,R)
   }
   reduce(cyc,single)
 }
 const dim=labs.length-piv.size;
 const slice=wt.filter((v,i)=>v===D&&!piv.has(i)).length;
 if(t){
   cells++;
   const extra=new Map(piv);reduce(extra,new Map([[mark,1]]));
   test((extra.size>piv.size)===ok,'marked rank');
   if(p>2)test(slice===Number(ok),'slice');
   if(ok){
     test(seen.size===vec.size,'each term has nonzero change');
     if(p>2)flips+=seen.size; // every nonzero term lies in a row where flipping it fails
     lines++;
   }
 }
 if(full){
   fulls++;
   if(t===0)test(dim===1,'low');
   if(t===1)test(dim===(p===2?2:m<=2*p-4?4:3),'strip');
   if(p===2&&m===4)test(dim===5,'binary four');
   if(m===4||p===5&&m===6)console.log({p,m,dim,single:labs.length-cyc.size,
      witness:[...vec].map(([i,v])=>[labs[i],v])});
 }
}
for(const p of [2,3,5,7])for(let m=0;m<=Math.max(9,2*p-1);m++)audit(p,m,true);
for(const p of [2,3,5,7])for(let t=1;t<=5;t++)for(let h=1;h<=p;h++)
 if(t*p+h-1>Math.max(9,2*p-1))audit(p,t*p+h-1,false);
console.log({cells,fulls,lines,rows,flips});
```
