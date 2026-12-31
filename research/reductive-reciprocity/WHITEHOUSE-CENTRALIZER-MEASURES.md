# The factor two in Whitehouse’s centralizer measure

**Working comparison for the [similitude stabilization audit](SIMILITUDE-STABILIZATION-AUDIT.md).** A ramified quadratic torus in the $1+2+1$ Levi has maximal compact volume **two** on the twisted centralizer when the matching target compact has volume one. This is exactly what local measure transport predicts. Replacing all compact volumes by one on both sides would break the comparison.

This note checks centralizer measures and distinguishes them from real weight measures. It does not identify all transfer factors or endoscopic coefficients.

## The measure is local

[Waldspurger I §2.4, p. 29](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIfinal.pdf#page=29) matches Haar measures **locally** under the map from the twisted connected centralizer to the matching torus. It is the restriction to the fixed torus of the map to the twisted quotient torus. For an isogeny $f:S\to T$ over a nonarchimedean local field $F$ and maximal compact subgroups $K_S,K_T$, normalize $K_T$ to have volume one. Then
$$
 \mathrm{vol}(K_S)=\frac{|\ker f(F)|}{[K_T:f(K_S)]}.
$$
Indeed, on a sufficiently small open subgroup the map is injective and preserves volume by definition; count its cosets on both sides. The finite kernel lies in $K_S$. A global pushforward of probability measures would miss this distinction.

Work at odd residue characteristic. All coordinates below refer to the strongly regular torus calculation. The pinned diagonal involution on the four diagonal entries reverses and inverts them, multiplying the extra coordinate by their product. Its fixed torus is $(a,b,b^{-1},a^{-1};e)$, connected even geometrically. Thus the full versus connected centralizer index is one on strongly regular diagrams here. The anti-invariant tangent space has dimension two, so the factor from the absolute determinant of $1-\theta$ on the moving quotient is $|4|_F^{1/2}=1$.

## Middle block: the one nontrivial ratio

Let $E$ be the quadratic étale algebra centralizing the regular middle block, $N=N_{E/F}$, and $E^1=\ker N$. On the torus with coordinates $(a,g,b;e)$ the invariants are $x=eag\in E^\times$ and $b/a\in F^\times$. Indeed the twisted orbit changes the outside entries by a common factor, the middle by an inverse norm and the last entry by the compensating product; over the algebraic closure these give the whole kernel of the invariant map. We can equivalently use $(x,y)$ with $y=N(x)b/a$. This is an integral torus coordinate change with integral inverse. On the fixed torus $b=a^{-1}$ and $g\in E^1$, hence the map is
$$
 F^\times\times E^1\times F^\times\longrightarrow E^\times\times F^\times,
 \qquad (a,g,e)\longmapsto(eag,e^2).
$$
These coordinates also follow by reading off the first block and similitude in [Whitehouse §6.2](https://numdam.org/item/AST_2005__302__291_0.pdf#page=91); the second endoscope uses the conjugate-pair coordinates of [§7.1](https://numdam.org/item/AST_2005__302__291_0.pdf#page=108) with $E/F$ unramified. The ramified case below is a centralizer **inside the split endoscopic Levi**, not a fifth unramified endoscope.

The kernel has four rational points: choose $e,a$ independently in $\{\pm1\}$ and set $g=(ea)^{-1}$. A target unit pair occurs exactly when $y$ and $N(x)$ are squares in $\mathcal O_F^\times$. Necessity is immediate; conversely choose $e^2=y$, $a^2=N(x)/y$ and set $g=x/(ea)$. In the split case both components of $g$ are units.

* Split or unramified quadratic: the unit norm hits both square classes (in the field case use the residue norm). The independent tests give index four, so volume one.
* Ramified quadratic: the residue norm is squaring and principal units are squares by Hensel. Thus the second test is automatic, giving index two and volume **two**.

This reproduces [Whitehouse pp. 379–381](https://numdam.org/item/AST_2005__302__291_0.pdf#page=90), including the ramified volume after Lemma 6.2. The number of rational twisted classes is a separate quantity: the unramified elliptic case also has two classes but volume one.

## Other proper Levis

* **Two equal blocks.** Write $\tau(C)=w\,{}^t C^{-1}w^{-1}$ for the block involution. In the coordinates of [§§5.1–5.2](https://numdam.org/item/AST_2005__302__291_0.pdf#page=41) a centralizing element has blocks $(C,\tau(C);e)$, with $C\in E^\times$. Twisted conjugation by $(1,\tau(C);1)$ gives $(C^2,1;e/N(C))$. The target coordinates are thus $(cC^2,c)$ with $c=e/N(C)$. Changing to independent $c$ and dividing the first coordinate by $c$ leaves just squaring on $E^\times$. On units the square index equals the size of the two-torsion: two for a field, four for the split algebra. Volume one.
* **Diagonal Levi.** In [§8.1](https://numdam.org/item/AST_2005__302__291_0.pdf#page=114) the map in first-two-entry and similitude coordinates is $(a,b,e)\mapsto(abe,ae/b,e^2)$. Kernel size four. For unit targets $(x,y,z)$ the exact tests are that $z$ and $x/y$ be squares; take $b^2=x/y$, $e^2=z$, $a=x/(be)$. Index four, volume one.

## Do not use those numbers for the real weights

[Whitehouse §4.4, pp. 324–325](https://numdam.org/item/AST_2005__302__291_0.pdf#page=35) and [Waldspurger II §4.3](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIIfinal.pdf#page=100) both prescribe transport on the corresponding real relative spaces. Whitehouse records these **source divided by target coroot covolumes**:

| Twisted Levi → target | Ratio |
|---|---:|
| $2+2$ → either displayed target | 1 |
| $1+2+1$ → Siegel in GSp₄ | 2 |
| $1+2+1$ → either quadratic target | 1 |
| Diagonal → either displayed target | 2 |

The subsequent connected comparison from GSp₄ to its proper elliptic endoscopic group has ratio $1/2$ for the Siegel and diagonal cases. These are source formulas, not independent calculations of the endoscopic coefficients. In particular the Siegel real ratio is two even if the centralizer is split. Next compare the extension indices, transfer signs and auxiliary-data conventions; none can be inferred by simply counting these factors of two.

<details><summary>Finite residue check, not a replacement for local transport</summary>

The three reductions are the split algebra, the unramified field and the ramified dual-number algebra modulo the base uniformizer. The count includes the sizes of source and target, not just a guessed factor.

~~~javascript
// Residue units only. Ramified case: R=k[epsilon]/epsilon^2.
// To replay: save as units.js; node units.js (no dependencies).
for(const q of [3,5,7,11,13,17,19]){
 const u=Array.from({length:q-1},(_,i)=>i+1);
 const sq=new Set(u.map(x=>x*x%q)), ns=u.find(x=>!sq.has(x));
 for(const D of [1,ns,0]){
  const norm=([a,b])=>((a*a-D*b*b)%q+q)%q;
  const mult=([a,b],c)=>[a*c%q,b*c%q];
  const R=[];
  for(let a=0;a<q;a++)for(let b=0;b<q;b++)if(norm([a,b]))R.push([a,b]);
  const target=R.length*u.length;
  function check(n,k,im,expected){
    if(n!==k*im.size||k*im.size!==expected*target)throw Error('volume');
  }
  // C -> C^2, leaving the independent last coordinate unchanged.
  const squares=R.map(([a,b])=>[(a*a+D*b*b)%q,2*a*b%q]);
  const k=squares.filter(([a,b])=>a===1&&b===0).length;
  if(k*new Set(squares.map(String)).size!==R.length)throw Error('square');
  const im=new Set(); let ker=0,n=0;
  for(const g of R.filter(r=>norm(r)===1))for(const a of u)for(const e of u){
    const [x,y]=mult(g,a*e%q),s=e*e%q;
    n++;im.add([x,y,s].join(','));
    if(x===1&&y===0&&s===1)ker++;
  }
  check(n,ker,im,D===0?2:1);
 }
 const diag=new Set();let k=0;
 for(const a of u)for(const b of u)for(const e of u){
    const inv=u.find(t=>t*b%q===1);
    const x=a*b*e%q,y=a*inv*e%q,z=e*e%q;
    diag.add([x,y,z].join(','));
    if(x===1&&y===1&&z===1)k++;
 }
 if(k!==4||k*diag.size!==(q-1)**3)throw Error('diagonal');
}
'21 quadratic-algebra and 7 diagonal checks passed'
~~~
</details>
