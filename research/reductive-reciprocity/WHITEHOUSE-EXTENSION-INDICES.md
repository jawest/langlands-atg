# Counting the extensions in the GSp₄ weighted comparison

**Review draft.** There is a factor-of-two discrepancy to referee in the quadratic $1+2+1$ case. Using the full Galois-fixed dual centres, I obtain **two extensions of weight one half** for the mixed target, not two of weight one. The explicit shell sum in the proof appears to implement the former. This is a local normalization check, **not** a counterexample to the weighted fundamental lemma or a claim of global stabilization. See also [the scope of the comparison](SIMILITUDE-STABILIZATION-AUDIT.md) and [the separate centralizer-volume check](WHITEHOUSE-CENTRALIZER-MEASURES.md).

## 1. Which multiplicity?

Write $G=\mathrm{GL}_4\times\mathbf G_m$ with the determinant-coupled involution, and use $\Gamma$ for the local Galois group. [Waldspurger II §4.3(1), p. 100](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIIfinal.pdf#page=100) sums over the **fixed** centre quotient $Z(\widehat M)^{\Gamma,\widehat\theta}/Z(\widehat G)^{\Gamma,\widehat\theta}$ translated by the Levi datum. The coefficient per elliptic extension with target $H$ is
$$
 i=\frac{[Z(\widehat{M'})^\Gamma:Z(\widehat{M'})^\Gamma\cap Z(\widehat M)]}
 {[Z(\widehat H)^\Gamma:Z(\widehat H)^\Gamma\cap Z(\widehat G)]}.
$$
See [II §1.12, pp. 39–40](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIIfinal.pdf#page=39) and compare [Whitehouse, Appendix, p. 434](https://numdam.org/item/AST_2005__302__291_0.pdf#page=145). The intersections here are the respective fixed centres: inclusion in the fixed centre follows by commuting with the twisted element; conversely the fixed centres are connected in these block cases, hence lie in the connected centralizers, and the Levi Frobenius action is inner on the ambient dual group.

Passing instead to the quotient by twisted conjugacy of central translations requires the determinant multiplier of [I §3.3(2), pp. 50–51](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIfinal.pdf#page=50). The omitted simple roots are permuted by reversal. There is one orbit of size two for the middle-block and diagonal Levis, none for $2+2$. The map from fixed translations to this coarser quotient thus has degree two, two and one, respectively. **Do not** multiply by the determinant again when counting the individual extensions.

Let $D$ denote the split determinant-equal pair of GL₂'s, $D_E$ the restriction of GL₂ from the unramified quadratic field $E$ with determinant in the base field, and $B_E=(\mathrm{GL}_2\times\mathrm{Res}_{E/F}\mathbf G_m)/\mathbf G_m$ with the inverse scalar embedding. The extension counts follow [Whitehouse §§3.2–3.4, pp. 301–304](https://numdam.org/item/AST_2005__302__291_0.pdf#page=12); the indices in this table are calculated separately.

| Levi / datum | Target | Extensions | Numerator | Denominator | Total weight |
|---|---|---:|---:|---:|---:|
| 2+2 | GSp₄ | 1 | 1 | 1 | 1 |
| 2+2 | $D$ | 1 | 1 | 1 | 1 |
| 1+2+1 split | GSp₄ | 2 | 1 | 1 | 2 |
| 1+2+1 quadratic | $D_E$ | 2 | 1 | 1 | 2 |
| 1+2+1 quadratic | $B_E$ | 2 | 1 | **2** | **1** |
| diagonal | GSp₄ | 2 | 1 | 1 | 2 |
| diagonal | $D$ | 2 | 1 | 1 | 2 |

Indeed the paired blocks in $2+2$ have a common scalar product $t$; the split middle block has scalar $u$ and $t=u^2$; for the quadratic datum Frobenius equates its two middle coordinates, giving exactly the same centre. For the diagonal datum the dual Levi is the fixed torus itself. This gives every numerator. In the ambient group the fixed centre is $(zI_4,z^2)$. The dual of GSp₄ has scalar centre, and the dual of $D$ or $D_E$ has scalars modulo inverse scalars, hence one copy of the scalar torus also in the exchanged case.

**The exceptional denominator.** By dualizing the inverse scalar embedding, or by [Whitehouse §3.1, p. 300](https://numdam.org/item/AST_2005__302__291_0.pdf#page=11),
$$
 \widehat B_E=\{(A,x,y):\det A=xy\},\qquad
 Z(\widehat B_E)^\Gamma=\{(zI_2,u,u):z^2=u^2\}.
$$
Only $u=z$ is scalar on all four coordinates. The other component, represented by $(I_2,-1,-1)$, is fixed too. Equivalently, the character group of the fixed centre has relation $2(z^*-u^*)=0$ rather than $z^*-u^*=0$. Replacing the fixed group by its identity component loses the index. This differs from the coefficient stated at the top of [p. 304](https://numdam.org/item/AST_2005__302__291_0.pdf#page=15). The two roots of the translation equation in Lemma 3.5 are still both counted. The separate connected GSp₄ subtraction in [§3.5, p. 305](https://numdam.org/item/AST_2005__302__291_0.pdf#page=16) has its own index two and is not the explanation for this one.

## 2. Isolate the mixed term without assuming the identity

Take $F=\mathbf Q_5$, $E=F(\sqrt 2)$, $\beta=1+\sqrt2$, $A=\left(\begin{smallmatrix}1&2\\1&1\end{smallmatrix}\right)$ and $c=1+5^m$, $m\ge1$. In [§7.1](https://numdam.org/item/AST_2005__302__291_0.pdf#page=107) take $(c,A,1;1)$, so the sign is positive. The GL₄ part of its twisted square has eigenvalues $c,c^{-1},\beta/\bar\beta,\bar\beta/\beta$, all distinct. Thus any twisted centralizer element lies in the diagonalized torus; imposing the involution gives the connected fixed torus. In particular this is strongly regular. Haar measures give hyperspecial and unramified torus compacts volume one; the real line has the normalization of [§4.4 and p. 397](https://numdam.org/item/AST_2005__302__291_0.pdf#page=35).

* For $D_E$, $c\beta-\bar\beta$ is a unit. In the rank-one unipotent integral only integral entries contribute, with weight zero.
* For $B_E$, the GL₂ coordinate is $\mathrm{diag}(c,1)$ and the torus coordinate is $\beta$. The coroot $\mathrm{diag}(a,a^{-1})$ is the image of the source direction $(a,I_2,a^{-1};1)$, with covolume $1/\ln 5$ by [pp. 310 and 324–325](https://numdam.org/item/AST_2005__302__291_0.pdf#page=21). The central quotient does not change the upper root group or its Iwasawa decomposition: the GL₂ upper unipotent calculation lifts with the other coordinate one. By [Lemma 4.15](https://numdam.org/item/AST_2005__302__291_0.pdf#page=34) its weight is $\log_5\max(1,|x|)$. Conjugation requires $(c-1)x$ integral and the square-root discriminant is $5^{-m}$. Thus the **single** orbital integral is
$$
 R_m=5^{-m}\sum_{j=1}^m j(5^j-5^{j-1})
 =m-\frac{1-5^{-m}}{4}.
$$
There is no further stable subtraction here: a proper centralizer containing this endoscopic torus would retain an extra split direction if it lost the rank-one root. For $D_E$ the two absolute rank-one factors are exchanged, so loss of one entails loss of both.

### Direct twisted side

Use Iwasawa coordinates $l n k$ with $l$ in the Levi, $n$ in its upper unipotent radical and $k$ hyperspecial. In this order the Haar integration uses $dl\,dn\,dk$; the weight is left Levi and right compact invariant. For $l=(u,C,v;h)$ integrality of the twisted Levi part forces $uv$ and $\det C$ units and $C^{-1}AC$ integral. Since $\mathbf Z_5[A]=\mathcal O_E$, the lattice $C\mathbf Z_5^2$ is a fractional $\mathcal O_E$-ideal. Its covolume forces it to equal the standard lattice. Hence $l$ belongs to the twisted centralizer times the compact Levi (remove $(u,I_2,u^{-1};h)$). This quotient contributes mass one. For the other representative on p. 396 the middle matrix is $P^{-1}AP$ with $P=\mathrm{diag}(5,1)$. Integrality would still force $\det C$ a unit but now $PC$ would give an $A$-stable lattice of odd determinant valuation, impossible. See also [p. 380](https://numdam.org/item/AST_2005__302__291_0.pdf#page=91).

On the quotient of the upper radical by its highest root, the twisted adjoint action $L$ exchanges the outside row and column. Its square acts by the ratios of $c$ to the two middle eigenvalues of the twisted square and of those eigenvalues to $c^{-1}$. None reduces to one. Thus $1-L$ is integrally invertible there. Twisted integrality first forces all four off-centre coordinates integral; their quadratic terms are then integral too. On the highest root $\theta(1+yE_{14})=1+yE_{14}$ and conjugation by the Levi representative scales $y$ by $c$, leaving precisely $(c-1)y$ integral for the top-right entry $y$. The opposite root scales by $c^{-1}$, and all remaining moving directions have unit discriminant (on the Levi: the middle eigenvalue ratio is not one modulo 5 and the moving central directions have eigenvalue $-1$). Thus the square-root discriminant is $5^{-m}$. Both logarithms of [Lemma 4.5, pp. 310–311](https://numdam.org/item/AST_2005__302__291_0.pdf#page=22) reduce to the same $\log_5\max(1,|y|)$ after converting the base; the half in the lemma cancels. The twisted side is again $R_m$.

**Depth one:** the shell has measure four and weight one, giving $4/5$ on each side with total mixed coefficient one, versus $8/5$ with coefficient two. This tests the normalization, not just the abstract centre.

## 3. Reading the numerical proof

[Proposition 7.1 and §7.2, p. 397](https://numdam.org/item/AST_2005__302__291_0.pdf#page=108) and [Lemma 7.3, p. 402](https://numdam.org/item/AST_2005__302__291_0.pdf#page=113) denote the mixed term by twice the orbital integral, but the displayed **numerical** integral uses a single base-field logarithm with no doubling. That is exactly the value above. The other term is different: $\log_q|x|_E$ counts **twice** the valuation depth on the unramified extension; the real weight uses the shared split direction, so two copies there really do produce that logarithm. Compare the separate terms on [p. 398](https://numdam.org/item/AST_2005__302__291_0.pdf#page=109).

**Referee question:** check whether an alternative normalization anywhere in the definitions compensates for the mixed factor. Pending that, use the centre indices and evaluated integrals rather than copying the coefficient labels. The calculation does not certify transfer factors on arbitrary classes, the full case analysis in §7 or the other local and global dependencies.

<details><summary>Finite diagnostics (JavaScript, no packages)</summary>

The first loop uses the antidiagonal signs of [Whitehouse p. 297](https://numdam.org/item/AST_2005__302__291_0.pdf#page=8); it varies the middle residue matrix. The second checks the shell sum after clearing denominators.

~~~javascript
// node check.js. Finite checks, not a p-adic proof.
let n=0, isolated=0, shells=0;
for(let a=0;a<5;a++)for(let b=1;b<5;b++){
  // beta=a+b sqrt(2), nonscalar mod 5. c=1 mod 5, d=1.
  const det=a*a-2*b*b;
  let fixed=0;
  for(let x=0;x<5;x++)for(let y=0;y<5;y++)
  for(let z=0;z<5;z++)for(let t=0;t<5;t++){
    // Rows (x,y), columns (z,t) fixed by Ad(gamma) theta.
    if((a*x+b*y+t)%5===0 && (2*b*x+a*y-z)%5===0 &&
       (z-a*y+2*b*x)%5===0 && (t-b*y+a*x)%5===0)fixed++;
    n++;
  }
  if(det%5===0||fixed!==1)throw Error('off-diagonal');
  isolated++;
}
for(let q of [5n,7n,11n,13n,17n,19n]){
  let S=0n;
  for(let m=1n;m<=12n;m++){
    S+=m*(q**m-q**(m-1n));
    if(S!==m*q**m-(q**m-1n)/(q-1n))throw Error('shell');
    shells++;
  }
}
if(n!==12500||isolated!==20||shells!==72)throw Error('counts');
[n,isolated,shells]
~~~
</details>
