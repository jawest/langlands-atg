# The full fibre at precision two: 4,374 classes

**Conditional exact count for the [signed eight-dimensional example](INNER-SPEH-RESIDUAL-24.md).** Fix its integral representation and lattice. At precision two we require the same literal matrix image, the same kernel and simultaneous ambient linear conjugacy on every decomposition group, up to global linear conjugacy over $O=\mathbf Z_3[j]/9$ with $j^2=-1$.

[Six of the 24 residual classes lift](INNER-SPEH-LIFT-TO-NINE.md). Each of these six has **729** lifts up to conjugacy. The 54 fixed-diagonal classes are only a small part of the answer. Independent second-digit changes on the three adjoint axes, modulo one common change, give a further factor of 81.

The proof uses the [signed first-order arithmetic](INNER-SPEH-EXPLICIT-SIGN.md), [integral local directions](INNER-SPEH-RELATIVE-RANK.md) and [Kummer independence](INNER-SPEH-COMMON-IMAGE.md). The numerical checks at the end concern the finite linear systems, not the existence of the seed or the complete local-to-global argument.

## 1. The actual radical modulo nine

Write $O=\mathbf Z_3[j]/9$, $k=\mathbf F_9$, and use $S,H,R$ for the reflection, product and rotation axes. Put $c=1-j$.

Use the original fixed parity correction with $A=1+j,\ B=-1-A$. Let $L$ denote the diagonal radical at precision two, so the full group has the independently available scalar shear and the prime-to-three complement as well.

For $g\in L$, write
$$
 \varepsilon=1+3\lambda,\qquad
 R_0=I+3(D+\lambda I/2),\qquad X=\bar p.
$$
The signed tables give the following exact first-order joint image:
$$
\boxed{
 \begin{aligned}
 X&=-xS+cyH-czR,\\
 D&=juS-yH+jvR,
 \end{aligned}
 \qquad x,y,z,u,v,\lambda\in\mathbf F_3 .
} \tag{1}
$$

Indeed the $S$ and $R$ derivative and correction classes are independent pairs, while the $H$ coordinates are proportional. The cyclotomic derivative has the separate trivial character. Restriction to the residual kernel and the wild dihedral projectors justify the simultaneous image, just as in the preceding obstruction argument.

The remaining coordinate of a diagonal radical element is the second digit of $p$. Its kernel over (1) is initially only known to be contained in
$$
                        3\mathfrak{sl}_2(k).
$$
In fact it equals this entire group.

### Proof by cubes and commutators

The diagonal polynomial correction law is
$$
             p(gh)=p(g)+\varepsilon(g)^2
                              \mathrm{Ad}R_0(g)p(h).
$$
Consequently the first-order action on the correction is
$$
               I+3L_g,\qquad L_g(Y)=[D_g,Y]+2\lambda_gY.
$$
Modulo nine the third power and commutator readings are
$$
 \begin{aligned}
 p(g^3)&=3X_g,\\
 p([g,h])&=3\bigl(L_gX_h-L_hX_g\bigr).
 \end{aligned} \tag{2}
$$
Both elements are trivial on the seed and cyclotomic coordinates.

Cubes supply the three original lines
$$
                           \mathbf F_3 S,\quad
                           \mathbf F_3 cH,\quad
                           \mathbf F_3 cR.
$$
Now use elements with pure seed derivatives $jS,jR$, and elements with the displayed pure correction directions. Formula (1) permits these choices, allowing the necessarily accompanying middle seed derivative on a middle correction element.

The commutators supply the additional lines
$$
 \begin{array}{c|c}
 \text{Inputs}&\text{Resulting direction}\\ \hline
 jR,\ S&jH\\
 jS,\ cH&jcR\\
 jR,\ cH&jcS.
 \end{array}
$$
All entries are up to nonzero prime-field factors. In each axis the new line is independent of the cube line. Thus the kernel is exactly
$$
                              3\mathfrak{sl}_2(k).
$$

This is a proof of the required saturation from the actual image, rather than an assumption about a larger ambient matrix group. In fact this kernel is exactly the Frattini subgroup $L^3[L,L]$: cubes and commutators generate it, and the quotient (1) is elementary abelian. In particular $|L|=3^{12}$. The shear group has order $3^4$ and the complement order sixteen.

## 2. Every normalized automorphism differs by an additive correction

Write $Q=\Delta\times\langle d\rangle$ for the wild dihedral complement and central parity sign of the [residual example](INNER-SPEH-RESIDUAL-24.md), lifted to the actual image as in [the central sign construction](INNER-SPEH-COMMON-IMAGE.md). Write $u(z)$ for a pure shear. Every competitor is the original representation composed with an automorphism $\alpha$ of its image, by equality of kernel and image. Chebotarev gives ambient conjugacy on each group element, hence preservation of the reduction kernel. The preimage of the residual radical under reduction is the largest normal 3-subgroup $P_2=u(O)\rtimes L$. The residual result and the mod-nine obstruction allow us to assume its reduction is a common sign on the three correction axes, together with a shear basis change.

Lift the residual inner conjugation to an inner conjugation of the actual image. Then apply Schur–Zassenhaus to the entire complement inside the preimage of $Q$ under reduction, conjugating by the reduction kernel. Reduction is injective on each complement; the integral dihedral group and central sign are now fixed pointwise.

In fact
$$
 C_{P_2}(d)=L,\qquad\{g\in P_2:dgd^{-1}=g^{-1}\}=u(O).
$$
The sign acts by inversion on shears and trivially on $L$; for the second equality project to $L$, which has odd order. An automorphism fixing it consequently preserves both. Its action on the shear is an arbitrary element of $\mathrm{GL}_2(\mathbf Z/9)$, which can be treated independently.

For the diagonal radical, the previously established trace recovery using the four dihedral elements gives
$$
                      R_0(\alpha(g))=R_0(g),\qquad
                      \varepsilon(\alpha(g))=\varepsilon(g).
$$
The proportionality in the middle column of (1) now rules out even the common negative sign on the residual correction: the seed derivative $-yH$ is fixed and determines $cyH$. Hence $\bar p$ is fixed pointwise in this normalization.

Write
$$
                       p(\alpha(g))=p(g)+3f(g).
$$
The correction law and the fixed seed give an additive map
$$
                         f:L\longrightarrow\mathfrak{sl}_2(k).
$$
It kills cubes and commutators, so §1 proves that it kills the entire kernel over (1). Wild equivariance then forces
$$
 \begin{aligned}
 f_S&=a_S X_S+b_S D_S,\\
 f_H&=a_H X_H,\\
 f_R&=a_R X_R+b_R D_R
 \end{aligned} \tag{3}
$$
for coefficients in $k$. There is no contribution from $\lambda$, because the target has no trivial dihedral constituent.

### Pure seed elements eliminate the two derivative terms

Take $X=0,\lambda=0$, and $D=jS$ or $jR$. By the saturation proof we can choose the higher correction digit to be zero, and independently set the shear to zero.

The unmarked element is $I+3M$, where $M$ is the direct sum of four copies of $D$. Its marked counterpart has an additional multiplicity-slot arrow $b_iD$ on each parity block.

The first matrix $M$ is semisimple over $k$. If $b_i\ne0$, the second matrix has nontrivial Jordan blocks on its seed eigenspaces. They cannot be conjugate, even over an algebraic closure.

Thus $b_S=b_R=0$.

All possible normalized correction changes are therefore exactly
$$
\boxed{
                   p\longmapsto p+3f_a(X),\qquad
                   f_a(X)=a_S X_S+a_H X_H+a_R X_R ,
                   \quad a\in k^3 .
} \tag{4}
$$

Conversely each map (4) is an automorphism of the actual diagonal image: its values are available by §1, its inverse uses $-a$, and the cocycle law holds since reduction on the radical is additive and the map is dihedrally equivariant. It extends by the identity on the complement and scalar shear.

The remaining question is local conjugacy.

## 3. A common local change-of-basis equation

In parity-block notation seek conjugators
$$
 P_e=\begin{pmatrix}I+3U&0\\ C_e&I\end{pmatrix},
 \qquad
 P_o=\begin{pmatrix}I&0\\ C_o&I+3V\end{pmatrix}.
$$
Here $U,V,C_e,C_o$ denote residue matrices with arbitrary lifts. The two middle diagonal entries agree, so the genuine shear is preserved exactly.

For a radical element the necessary and sufficient equations modulo nine are
$$
\begin{aligned}
 f_a(X)&=-XU+[C_e,D]-2\lambda C_e,\\
 f_a(X)&=VX+[C_o,D]-2\lambda C_o.
\end{aligned} \tag{5}
$$
These follow by multiplying the two block matrices, with the bottom seed slot twisted by $\varepsilon^2$.

Indeed the even block has diagonal $R_0,\varepsilon^2R_0$ and lower entry $pR_0$. Multiplying the intertwining equation on the right by $R_0^{-1}$ gives
$$
 C_e+p=(p+3f_a)(I+3U)+\varepsilon^2\mathrm{Ad}(R_0)C_e .
$$
The two diagonal equations hold modulo nine. When a local prime-to-three complement must be centralized we lift the residual centralizer matrices inside the exact centralizer, possible by averaging. The unknown second digit of $p$ cancels completely. This is useful both at bad primes and for individual Frobenius elements.

## 4. Good primes, including the singular case

Every group element admits its commuting prime-to-three and three-primary parts. After conjugating the former into the fixed complement, the radical part centralizes that complement element. It suffices to produce a conjugator commuting with the complement element and solving (5) for the radical part.

When the seed part of the complement is noncentral, the commuting correction is supported on a single axis. Its change is realized by multiplication of the arrow by $1+3a_i$, with the compensating relative parity scaling preserving the shear.

When the seed part is central and $X$ is invertible, take
$$
               C_e=C_o=0,\qquad
               U=-X^{-1}f_a(X),\qquad V=f_a(X)X^{-1}.
$$
If $X=0$, the identity works.

The remaining case is essential. From (1),
$$
                       X^2=(x^2+jy^2-jz^2)I.
$$
The nonzero singular case has $x=0$ and $y,z=\pm1$. Then $X$ is a nonzero multiple of one matrix unit, say $E_{12}$ after exchanging the seed basis if needed.

The corresponding opposite entry of $D$ is
$$
                              -y\pm jv\ne0.
$$
This holds for every $u,v,\lambda$ allowed in (1).

For the even equation of (5), $-XU$ supplies an arbitrary first row. The second row of $[C_e,D]-2\lambda C_e$ is surjective as $C_e$ varies: first adjust the off-diagonal difference $C_{22}-C_{11}$ using the nonzero $D_{21}$, and then $C_{12}$ using that same entry.

For the odd equation, $VX$ supplies an arbitrary second column, while the first column of the commutator expression is surjective by the same calculation.

Thus every $f_a$ is allowed even at the singular elements. The certificate checks the local systems for all 108 singular combinations of $y,z,u,v,\lambda$.

This is where an attempted restriction $a_H=a_R$ would fail. The singular $X$ does not occur with an independently arbitrary seed derivative.

## 5. Simultaneous local conjugacy at the bad primes

For a local image $J$, choose a complement to $J\cap P_2$ in $J$ and conjugate that complement into $Q$ by an element $h$ of $P_2$. This is Schur–Zassenhaus in the preimage of its projection. The additive first-order readings $X,D,\lambda$ are invariant under such conjugation on the radical. A conjugator $P$ on $hJh^{-1}$ transports back as $\alpha(h)^{-1}Ph$. Its radical subgroup need not split as independent matrix and shear subgroups. The gauges below preserve the shear, so that correlation is harmless.

### At three

In the signed orientation $H$ is diagonal. On the local radical the derivative has zero off-diagonal reading, and the correction has
$$
                  X_{\rm diag}=c\lambda H,\qquad c=1-j,
$$
with its off-diagonal part in one prime-field line generated by an invertible off-diagonal $Z$.

These statements follow from [EXPLICIT-SIGN](INNER-SPEH-EXPLICIT-SIGN.md), lines 29–40 and 65–72. In particular the derivative has the zero off-diagonal reading because $x+y=-z+v=0$ in its own derivative table.

Take diagonal $U,V$ solving
$$
                    -ZU=f_a(Z),\qquad VZ=f_a(Z).
$$
Such matrices exist since both entries of $Z$ are nonzero. Now choose diagonal $C_e,C_o$ to solve the remaining diagonal equations of (5). This is possible because $D$ is diagonal and the coefficient of $C_e,C_o$ on the cyclotomic line is $-2$, a unit. All gauges centralize the chosen local complement.

### At seventeen

The cyclotomic derivative and diagonal seed derivative vanish on the local radical. The middle correction coordinate vanishes locally by the equal-coordinate test. The remaining correction is an invertible off-diagonal matrix times a single tame coordinate.

Again take diagonal $U,V$ as above and $C_e=C_o=0$. This works simultaneously for the whole local image.

### At five

This is the only coupled local calculation. Use the ordered special basis with
$$
 H_5=\mathrm{diag}(1,-1),\qquad
 T\text{ upper},\quad L\text{ lower}.
$$
Normalize the tame coordinate so that the joint readings are
$$
 \begin{array}{c|ccc}
       &X&D&\lambda\\ \hline
 \text{tame}&L+A T&T&0\\
 \text{cyclotomic}&-A H_5&H_5/2&1 .
 \end{array} \tag{6}
$$
Here $A=1+j$. The first row uses the free model plus $A$ times the torsion direction. The second uses the diagonal value $(5^2-1)/3=-1\bmod3$ of the torsion primitive, together with the signed seed derivative.

Write the requested changes as
$$
              f_a(L+A T)=f_L L+f_U T,\qquad
              f_a(-AH_5)=-A a_R H_5 .
$$
For the even gauge choose $U,C_e$ diagonal. Put $q=-U_{22}$. The lower tame equation fixes $-U_{11}=f_L$. The diagonal equation fixes
$$
                    C_e=\frac{-A}{2}H_5(-U-a_R I).
$$
The upper tame equation becomes
$$
                 f_U=Aq-\frac A2(q+f_L-2a_R).
$$
Its coefficient of $q$ is $A/2\ne0$. Thus there is a solution for every requested change.

The odd gauge has the same equation with $q=V_{11}$ and $V_{22}=f_L$. The two solutions use precisely the compatible middle-slot normalization in (5).

The coefficient of the variable is a unit, so all 729 triples are allowed. The certificate also checks the coupled pair of rows in the original seed basis.

### At two and infinity

The diagonal correction vanishes in wild normalization at two, so (4) does nothing locally. At infinity use the prime-to-three complement.

This establishes simultaneous local conjugacy for every correction marking in (4). Independent shear basis changes are locally realizable by the integral Kummer companion theorem, and compose with the preceding local gauges. Indeed, apply the shear conjugator first. The resulting local subgroup has the same diagonal readings and the correction gauges fix every shear pointwise.

## 6. Quotient by global conjugacy

For two normalized markings a global conjugator must commute with the fixed dihedral complement and central sign. It therefore preserves parity and acts on each two-slot multiplicity space by a matrix over $O$, tensored with the identity on the seed.

On one parity block write that matrix as
$$
                            \begin{pmatrix}a&b\\c&d\end{pmatrix}.
$$
The top-left intertwining equation forces $bp=0$ for every correction value, hence $b=0$ since a correction entry is a unit. The lower-left equation then gives
$$
                     p'=(d/a)p+(c/a)(1-\varepsilon^2)I.
$$
Taking traces removes the scalar term. The correction ratio must therefore be the same unit on all axes. Because the residual correction has already been fixed, the unit is $1+3u$ with $u\in k$.

Conversely multiplying the correction by a common $1+3u$ is implemented by multiplicity-slot scaling, with a relative block scaling to control the shear independently.

Thus the correction classes are exactly
$$
                         k^3/k(1,1,1),
$$
of cardinality $9^2=81$.

No semilinear field automorphisms are being quotiented out. On the full shear subgroup, conjugation sends $zA$ to $z$ times the image of $A$, so evaluation at one forces any implemented shear change to be scalar multiplication. The independent shear equivalence is scalar multiplication by $O^\times$, giving
$$
 \frac{|\mathrm{GL}_2(\mathbf Z/9)|}{|O^\times|}
            =\frac{3^4\cdot48}{72}=54.
$$
These two equivalences can be implemented independently.

## 7. Count and scope

The resulting exhaustive classification is
$$
 \boxed{
          \left(k^3/k(1,1,1)\right)
           \times\left(\mathrm{GL}_2(\mathbf Z/9)/O^\times\right),
          \qquad 81\cdot54=4,374 .
 }
$$

| Quantity | Count |
|---|---:|
| Residual classes admitting lifts | 6 |
| Normalized correction-digit classes | 81 |
| Kummer digit lifts per residual parameter | 9 |
| Classes above each lifting residual class | 729 |
| Total precision-two classes | **4,374** |

A convenient transversal sets $a_H=0$, lets $a_S,a_R$ range freely over $k$, and uses normalized Kummer parameters $t'\in O$ reducing outside $\mathbf F_3$.

The count concerns the actual fixed finite image and kernel, with simultaneous ambient linear conjugacy on every decomposition group. It uses the signed arithmetic inputs already reviewed for the residual example. The proof of saturation at this precision is (2); no higher correction digit or abstract full-radical hypothesis is required. This does not show that these additional correction markings lift further to precision three or to characteristic zero.


## 8. Finite certificate



Use $S,H,R$ as in the residual note. The following table lists the coordinates of $X,D$ in that order, and uses $\lambda=(\varepsilon-1)/3$ on the radical.

| Place and row | $X$ | $D$ | $\lambda$ | Seed centralizer |
|---|---|---|---:|---|
| 3, off-diagonal | $(1,0,-c)$ | $0$ | 0 | $k[I,H]$ |
| 3, cyclotomic | $(0,c,0)$ | $(0,-1,0)$ | 1 | $k[I,H]$ |
| 5, tame | $(-1,c,0)$ | $(j,-1,0)$ | 0 | $k[I,R]$ |
| 5, cyclotomic | $(0,0,c)$ | $(0,0,-j)$ | 1 | $k[I,R]$ |
| 17, tame | $(-1,0,-c)$ | $(-j,0,-j)$ | 0 | $k[I,H]$ |

Here $k[I,H]$ denotes the span of $I,H$, and likewise for $R$.

Save as `audit.js` and run `node audit.js`. The script checks that adding the three independent target columns does not increase the gauge matrix rank. Both parity systems have ranks 4, 4 and 2 at 3, 5 and 17. Among the 729 radical readings there are 594 invertible, 108 singular nonzero and 27 zero correction matrices. The six cube and commutator directions span a space of dimension six over the prime field.

~~~javascript
// node audit.js
const F=[0,1,2], r=x=>x%3, i=x=>Math.floor(x/3),
 k=(a,b=0)=>(a+30)%3+3*((b+30)%3),
 add=(x,y)=>k(r(x)+r(y),i(x)+i(y)),
 mul=(x,y)=>k(r(x)*r(y)-i(x)*i(y),
              r(x)*i(y)+i(x)*r(y)),
 neg=x=>mul(2,x),
 plus=(X,Y)=>X.map((x,b)=>add(x,Y[b])),
 sc=(u,X)=>X.map(x=>mul(u,x)),
 sub=(X,Y)=>plus(X,sc(2,Y)),
 mm=(X,Y)=>X.map((_,n)=>{
   let a=n&2,b=n&1;
   return add(mul(X[a],Y[b]),mul(X[a+1],Y[b+2]))
 }),
 br=(X,Y)=>sub(mm(X,Y),mm(Y,X)),
 O=[0,0,0,0],I=[1,0,0,1],S=[1,0,0,2],
 H=[0,1,1,0],R=[0,2,1,0],
 j=3,c=k(1,-1),axes=[S,H,R],
 M=([x,y,z])=>[x,add(y,neg(z)),add(y,z),neg(x)],
 E=O.map((_,a)=>O.map((_,b)=>+(a===b)));

function rank(cols){
 const piv={};
 for(let v of cols)
   for(let n=0;n<v.length;n++)if(v[n]){
     if(piv[n])v=sub(v,sc(v[n],piv[n]));
     else {
       let t=1;
       while(mul(t,v[n])!==1)t++;
       piv[n]=sc(t,v);
       break
     }
   }
 return Object.keys(piv).length
}

// Each row consists of [X coordinates, D coordinates, lambda].
// B is the allowed basis for each gauge matrix.
function check(rows,B,odd){
 const out=(U,C)=>rows.flatMap(([x,d,l])=>plus(
   odd?mm(U,M(x)):sc(2,mm(M(x),U)),
   sub(br(C,M(d)),sc(mul(2,l),C))
 ));
 const a=B.flatMap(b=>[out(b,O),out(O,b)]);
 // Test all three independent correction multipliers at once.
 const target=axes.map((T,n)=>
   rows.flatMap(([x])=>sc(x[n],T)));
 const m=rank(a);
 if(rank([...a,...target])!==m)
   throw Error(JSON.stringify(rows));
 return m
}

let tests=[
 [
   [[1,0,neg(c)],[0,0,0],0],
   [[0,c,0],[0,2,0],1]
 ],
 [
   [[2,c,0],[j,2,0],0],
   [[0,0,c],[0,0,neg(j)],1]
 ],
 [
   [[2,0,neg(c)],[neg(j),0,neg(j)],0]
 ]
];

for(let [n,rows] of tests.entries())
 console.log([3,5,17][n],
   [0,1].map(o=>check(rows,[I,[H,R,H][n]],o)));

let counts={};
for(let x of F)for(let y of F)for(let z of F)
for(let u of F)for(let v of F)for(let l of F){
 let X=[neg(x),mul(c,y),neg(mul(c,z))],
     D=[mul(j,u),neg(y),mul(j,v)];
 let t=M(X).every(a=>!a)?'zero':
       mm(M(X),M(X))[0]?'unit':'singular';
 let key=[t,...[0,1].map(o=>check([[X,D,l]],E,o))].join('/');
 counts[key]=(counts[key]||0)+1;
}
console.log(counts);

let cube=[S,sc(c,H),sc(c,R)],
 comm=[br(sc(j,R),S),
       br(sc(j,S),cube[1]),
       br(sc(j,R),cube[1])];

console.log('saturation',
 rank([...cube,...comm].map(T=>T.flatMap(x=>[r(x),i(x)]))));
~~~
