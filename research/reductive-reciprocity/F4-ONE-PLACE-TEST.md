# A one-place test for the extra hypothesis in split F₄ transfer

**Conditional corollary, for review.** Start with an actual automorphic source and an admissible L-map to split F₄ over the same number field. Assume the output tuple has regular root-integral infinitesimal exponents at infinity, as in [XXVI.A, Theorem 65.2](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L52145-L52169). Write $P$ for the 26-dimensional representation of the target dual group.

Either one of these observations suffices to use the transfer theorem **without** the extra signed rank comparison at 2:

* At one archimedean embedding, the 24 short-root labels of the first exponent are pairwise distinct. Discard the two permanent zeros in $P$.
* At one good finite place with target Satake class $t$, the degree-24 polynomial
  $$C_t(X)=\det(X-P(t))/(X-1)^2$$
  is squarefree. It suffices to find one integral reduction of this monic polynomial with nonzero discriminant.

The conclusion is an automorphic subquotient on split F₄ matching the **whole ordinary map at every place**, including monodromy, up to a single conjugator per place. This is a sufficient test, not a necessary condition for transfer. It uses the manuscript as input; it neither verifies that manuscript nor constructs an L-map or automorphic source from a bare 26-dimensional system.

## 1. Why the same test works at finite and infinite places

Only three image closures of a bounded elliptic ordinary realization could trigger the extra hypothesis, and even then only when the projected L-map is proper. See the [list](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L51981-L52005) and the [final argument](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L91813-L91854). One must exclude a realization of the **output tuple**, not just classify the source.

Use the [branching rule](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L89223-L89277) for the maximal product $X\times G_2$, where $X=\mathrm{PGL}_2$:
$$P=(5,1)\oplus(3,7).$$
On a maximal torus the five has characters $0,\pm u,\pm2u$ in additive notation. The three has $0,\pm u$ and the seven has a zero. Thus $\pm u$ each occur at least twice, in addition to the two zero weights. This identity of characters persists on the smaller product with the principal rank-one subgroup of $G_2$. For the principal $\mathrm{PGL}_2$ of F₄ itself, any two short simple roots have the same restriction to its torus. In each case two distinct short weights coincide on the torus. After specialization they still coincide, even if their common value becomes 1 in multiplicative notation. Dividing by the two **permanent** factors leaves the repeated value.

Every semisimple element of one of these connected closures is conjugate into its torus. At infinity use the exponent in its torus Lie algebra (on a bounded realization the two root exponents are opposite by integrality). At a good finite place use the semisimple Satake element directly. Either test rules out all three closures simultaneously. In particular it is enough to see the test pass at one prime; no density estimate or linear disjointness assumption enters. A nonzero residual discriminant implies a nonzero characteristic-zero discriminant without any residual automorphy argument.

## 2. Exactly eight internal walls

In the dual F₄ coordinates of the paper take simple roots
$$e_2-e_3,\quad e_3-e_4,\quad e_4,\quad (e_1-e_2-e_3-e_4)/2.$$
Let the dominant first exponent have positive integer simple gaps $a,b,c,d$ respectively. Its vector is
$$x=(a+2b+3c+2d,\ a+b+c,\ b+c,\ c).$$
The archimedean test is exactly
$$a\ne c,\qquad a\ne c+d,\qquad d\notin\{a,a+b,a+b+c,b+c,b,c\}.$$

Indeed, short roots are the signed coordinate vectors and all signed half-sums. For distinct short roots, a difference is a root, twice a short root, or a vector of squared length three. Only the last can vanish on a regular exponent. Those differences are the 32 signed permutations of $(1,1,1,0)$ and the 64 signed permutations of $(3,1,1,1)/2$. They form one Weyl orbit: signed permutations suffice within each list and reflection in the simple half-root connects the lists. In the open chamber, pairing a normal with $x$ and dropping equations whose coefficients have one sign leaves the eight equalities above.

This is **exactly** the union of Weyl translates of the Lie algebra of the maximal product torus, not just a dimension bound. In the paper's commuting short and long $A_2$ coordinates, the two short simple roots $e_4$ and $(e_1+e_2+e_3-e_4)/2$ agree on $X$ by principality and vanish on the long torus. The latter is already a maximal torus of $G_2$. Their difference cuts out the required three-dimensional subspace. Its Weyl translates exhaust the list. This converse is about one exponent, not the global parameter. The principal label $(a,b,c,d)=(1,1,1,1)$ fails the test as it should.

## 3. A nonabelian family with no extra comparison

Over $\mathbf Q$ take the product of four split $\mathrm{PGL}_2$ groups. Map their four dual $\mathrm{SL}_2$ factors into F₄ by the long roots
$$e_1+e_2,\quad e_1-e_2,\quad e_3+e_4,\quad e_3-e_4.$$
They are strongly orthogonal, so the root homomorphisms commute. Their product, with unchanged Weil coordinate, is an admissible map. There is no need for the product map to be injective.

For any odd integer $h\ge11$ take level-one normalized cuspidal eigenforms of weights
$$23h+1,\quad 9h+1,\quad 3h+1,\quad h+1,$$
excluding $h=13$ (weight 14). These spaces are nonzero: subtract 12 from each weight and write the rest as $4i+6j$ with $i,j\ge0$, then multiply the corresponding Eisenstein monomial by the discriminant form and diagonalize. In particular $h=11$ gives **254, 100, 34, 12**. Trivial central character lets each unitary representation descend to $\mathrm{PGL}_2$.

The first exponents on the four coroots are $(k_i-1)/2$ in the unitary normalization. Long coroots equal the displayed roots. Summing gives $x=h(16,7,2,1)$ and simple gaps $h(5,1,1,3)$. All eight wall tests pass, so the all-place conclusion applies. Varying $h$ distinguishes the outputs at infinity.

**Cuspidal refinement.** The output exterior is tempered by [Deligne’s bound, Theorem 8.2](https://www.numdam.org/item/PMIHES_1974__43__273_0.pdf#page=31). By [XXII, Theorem 258.2](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L136965-L136981) it admits a [generic presentation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXIV/paper.tex#L460-L506). The real angular direction is regular. The Weil switch acts by negation on it, so on its centralizing torus the Weyl action is $-1$ (the unique chamber-opposition element here). Hence the real parameter has finite centralizer. A proper rational Levi in the split group would give a positive-dimensional centralizing torus, impossible. The presentation is therefore on F₄ itself, with a tempered cuspidal copy generic at every place under the cited results. This does **not** prove a nonzero global Whittaker period, multiplicity one or dense F₄ monodromy. The family factors through a proper subgroup by construction.

## 4. The same cuspidal conclusion over every number field

Now let $E/\mathbf Q$ be any finite extension, with no normality or signature requirement. **Base-change the source, not the F₄ cusp.** Apply [XXII, strict transfer](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L227-L248) to the product of four split rank-one groups with the identity map over E. Feed the resulting automorphic subquotient to the same-field F₄ theorem. The angular test persists over a complex place above the real place: restrict from the real Weil group to $\mathbf C^\times$, exchanging the exponents at most up to sign and Weyl conjugacy. This gives the required all-place tuple over E. It does not by itself preserve the argument with the real switch if E is totally imaginary.

Here is why the generic presentation still has to be cuspidal on the whole group, even in that case.

1. **Joint image over $\mathbf Q$.** The original four-form tuple has a bounded ordinary realization on the [fixed tower](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L528-L570) by [XXIV's chain proposition](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXIV/paper.tex#L517-L532), since it occurs with tempered exterior. Each projection has reductive closure in $\mathrm{SL}_2$ containing the nontrivial real angular torus. If proper, it lies in the normalizer of that torus. The resulting Weyl sign is nontrivial on the real Weil switch but unramified at every finite prime. It factors through the idele class group by the tower's abelianization. Evaluating at the rational element $-1$ contradicts the product formula for that character.
2. **Independence.** Thus every projection is onto. The identity component still surjects to each connected factor. Its Lie algebra is a sum of simple ideals: each projection uses exactly one, and a shared ideal would identify the two angular derivatives by an automorphism of $\mathfrak{sl}_2$. Their absolute weights are distinct. Hence the image is Zariski dense in the entire product and stays so on the finite-index subgroup for E.
3. **No room for a Levi.** The four coroots span the target Cartan. An element of the adjoint Lie algebra centralizing the product lies in the Cartan and is killed by all four roots, hence is zero. Therefore the resulting bounded ordinary F₄ position over E has no invariant vector in the adjoint. A generic presentation through a proper Levi would give another bounded ordinary position by applying the same chain proposition **to the Levi** and composing. Its adjoint has a nonzero invariant from the split Levi centre. This is impossible by [XXII, linear recovery](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L619-L633) applied to the two adjoints on the same tower.

Thus for every E the tuple admits a tempered cusp generic at every place, subject to the stated manuscript inputs. This is an **existence** result for the restricted tuple, not a canonical base change of an individual representation. It says nothing about all native F₄ parameters over E.

## 5. Reproducible wall check

The following standalone JavaScript uses doubled normals and doubled short roots. It checks the Weyl orbit and, independently, compares the eight conditions with the direct weight computation for all 80 dominant integral vectors with first coordinate at most 16. The smallest passing first coordinate is 16. The proof for all weights is the orbit argument, not this finite sample.

```js
const dot=(x,y)=>x.reduce((v,a,i)=>v+a*y[i],0);
const A=[[1,2,3,2],[1,1,1,0],[0,1,1,0],[0,0,1,0]];
const simple=[[0,1,-1,0],[0,0,1,-1],[0,0,0,1],[1,-1,-1,-1]];
const orbit=new Map(), stack=[[1,1,1,-3]];
while(stack.length){
  const x=stack.pop();
  if(orbit.has(String(x)))continue;
  orbit.set(String(x),x);
  for(const b of simple)
    stack.push(x.map((v,i)=>v-2*dot(x,b)*b[i]/dot(b,b)));
}
const walls=[...orbit.values()].filter(x=>x.find(Boolean)>0)
 .map(x=>A.map((_,j)=>dot(x,A.map(y=>y[j]))/2))
 .filter(w=>Math.min(...w)<0&&Math.max(...w)>0);
const check=b=>{if(!b)throw Error("failed")};
check(orbit.size===96&&walls.length===8);
const off=([a,b,c,d])=>a!==c&&a!==c+d&&
 ![a,a+b,a+b+c,b+c,b,c].includes(d);
const short=[];
for(let i=0;i<4;i++)for(let v of [-2,2])
  short.push(A.map((_,j)=>i===j?v:0));
for(let m=0;m<16;m++)
  short.push(A.map((_,i)=>(m>>i)&1?1:-1));
const distinct=u=>{const x=A.map(row=>dot(row,u));
  return new Set(short.map(t=>dot(t,x))).size===24};
let minimum=Infinity,n=0;
for(let a=1;a<=16;a++) for(let b=1;b<=8;b++)
for(let c=1;c<=5;c++) for(let d=1;d<=8;d++){
  const u=[a,b,c,d];
  if(dot(A[0],u)>16)continue;
  check(off(u)===walls.every(w=>dot(w,u)!==0));
  check(off(u)===distinct(u));
  if(off(u))minimum=Math.min(minimum,dot(A[0],u));
  n++;
}
check(minimum===16&&off([5,1,1,3])&&!off([1,1,1,1]));
console.log(n,minimum,walls);
```
