# PGL at finite places: use one section for topology and another for Hecke sums

**Review note for the PGL implementation.** Work in rank $n>0$. The [restricted-product argument](PGL-RESTRICTED-PRODUCT-BRIDGE.md) can be made explicit at the finite places. There is a continuous section preserving *all principal congruence levels*. For Hecke operators a different lift is more useful: fix the valuation of the determinant. This gives an exact orbit bijection, including the central Hecke operator, without a choice of Haar factors or a count of the orbits. Nothing here asserts a new Lean build.

## 1. First maximal entry

At one finite place write $L=F_v$, $\mathcal O=\mathcal O_v$, $G=\mathrm{GL}_n(L)$, $Z=L^\times I$, $K=\mathrm{GL}_n(\mathcal O)$, $p:G\to Q=G/Z$, $\bar K=p(K)$. Fix row-major order on pairs of indices. Let $a(g)$ be the **first** entry of greatest absolute value and set
$$
 \sigma(p(g))=a(g)^{-1}g .
$$
Every invertible matrix has a nonzero entry. Multiplying by a scalar preserves ties and multiplies the selected entry by that scalar. Thus the section is well-defined and takes the identity to the identity.

In a ball where every entry changes by less than $|a(g)|$, all the maximal entries retain their absolute values and all smaller entries remain smaller. The selected **index** is therefore locally constant, even at ties. Division by the selected entry is continuous, including the inverse-matrix coordinate $a(g)g^{-1}$. The quotient topology gives continuity of $\sigma$. This argument would fail with the first *nonzero* entry, or at infinity with the maximal-entry rule.

If $g\in K$ then its determinant is a unit, so some entry is a unit. Thus $\sigma(\bar K)\subset K$. For $r\ge1$ write $K_r=\{g\in K:g\equiv I\bmod\pi^r\}$. A matrix in $K_r$ has first entry congruent to one, necessarily a maximizing entry. Consequently
$$
 \sigma^{-1}(K_r)=p(K_r),\qquad
 \sigma(p(g))\equiv I\bmod\pi^r\ \Longleftrightarrow\
 g\bmod\pi^r\ \text{is an invertible scalar}\quad(g\in K).
$$
The reverse inclusion in the first equality just applies $p$. We also have $\sigma^{-1}(K)=\bar K$. This is a statement about a section; $p^{-1}(\bar K)$ is much larger than $K$.

Apply this rule simultaneously at all finite places. With the [entry-and-inverse identification](PGL-RESTRICTED-PRODUCT-BRIDGE.md#3-topology-and-the-remaining-dictionary), the finite GL restricted product is homeomorphic **as a space** to
$$
 \mathbf A_{F,f}^\times\times\prod\nolimits'_v(Q_v,\bar K_v),
 \qquad g\longmapsto ((a(g_v))_v,(p_v(g_v))_v).
$$
At almost every place $g_v\in K_v$, hence $a(g_v)$ is a unit. The inverse multiplies each section by its specified scalar. Local maps in both directions take the distinguished open subspaces into one another, so their products are continuous on the restricted products (check basic boxes at each point). There is no homomorphic splitting assertion.

For a function on the projective group, the stabilizer of its pullback under finite right translation is exactly the inverse image of its stabilizer, by surjectivity of the global quotient. Openness in the GL direction follows by continuity of projection; in the other direction take the preimage under the section. This matches the literal [SmFin.level test](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L20-L23). Alternatively use equality of invariance tests for each product of principal levels of depth zero almost everywhere. No differentiability or family matching is needed.

## 2. Fix the determinant degree to lift a Hecke orbit

Put $\nu(g)=v(\det g)$. The map $G/K\to Q/\bar K$ sends the orbit $K\cdot tK$ bijectively to $\bar K\cdot p(t)\bar K$. Indeed:

* It is onto by lifting the acting element of $\bar K$ to $K$.
* Every representative of every coset in the first orbit has degree $\nu(t)$, because $\nu(K)=0$. If two such representatives have equal images modulo $\bar K$, then $h'=zhk$ with $z\in L^\times$, $k\in K$. Taking degrees gives $n v(z)=0$. Hence $z$ is a unit and $h'K=hK$.

In fact the slice $\nu=d$ in $G/K$ maps bijectively onto the degree-$d\bmod n$ part of $Q/\bar K$. For surjectivity rescale a representative of degree $e$ by $\pi^{(d-e)/n}$. The degree lift is canonical **modulo $K$**, not as a matrix.

This distinction matters. For $t=\pi I$ the maximal-entry section returns $I$ and forgets degree $n$. The degree lift returns $\pi I$ modulo $K$ and remembers how a nontrivial central character acts.

### The pinned sums and the quotient

Use the actual [KO, hecke and Sat](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/AutomorphicForms/GeneralLinear/EveryPlace/Statement.lean#L50-L65). Here $K$ is the indicated image of the integral GL group. The orbit is finite since $K\cap tKt^{-1}$ is open in compact $K$. For a right $\bar K$-invariant function downstairs, composing the projective Hecke sum with global projection gives the pinned GL sum on its pullback. Reindex by the orbit bijection. The particular representatives chosen by the two quotient operations can differ on projection by a right $\bar K$ factor, harmless by invariance. The local map to the global quotient is [localToAd](https://github.com/jawest/langlands-atg/blob/3b06d37e5ea2008ce186bc8cd21b3022ca4faa48/lean/pgl-decorated/PGLDecorated/ScalarQuotient.lean).

In particular $i=n$ in the pinned block diagonal test gives a **singleton** acting by the identity downstairs. The eigenvalue is the product of the Satake parameters, since $i(n-i)=0$. On a nonzero eigenclass this forces product one. At $i=0$ it gives the identity with eigenvalue one.

For an arbitrary pinned subquotient $V/W$ on which scalars act trivially, the same argument works **on classes**: a $\bar K$-fixed class has a well-defined orbit sum with values in $V/W$. This does not produce a pointwise invariant lift to $V$. In particular [Rep.HasSatakeParameters](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Functoriality/Statements/Statements/AutomorphicRepresentations/Defs.lean#L55-L56) requires an actual $K$-fixed witness outside $W$, not merely a fixed class. For a smooth finite-place action a lift of such a class can be averaged over the finite cosets $K/(K\cap\mathrm{Stab}(f))$: right multiplication of the representative by a stabilizer element changes nothing, left multiplication permutes the summands, and dividing by their number leaves the same class modulo $W$. Smoothness here follows from the open level of the lift and continuity of the single-place inclusion.

## 3. Normalized twisting and a sign check

For $s\in\mathbf R$ let $T_s f(g)=|\det g|_{\mathbf A}^s f(g)$. At the chosen place all representatives in the pinned orbit have the **same** determinant norm $q^{-\nu(t)}$. Thus, with the local normalization $|\pi|_v=q^{-1}$ and even before proving that the twist preserves automorphy,
$$
 H_t(T_s f)=q^{-s\nu(t)}T_s(H_t f).
$$
This formula uses the very same representatives on both sides. For $t=\mathrm{diag}(\pi I_i,I_{n-i})$ the eigenvalue acquires $q^{-si}$. The pinned square-root factor stays fixed; homogeneity of the elementary symmetric polynomial says the Satake multiset scales by $q^{-s}$. The inverse twist supplies the converse. To check the witness statement transport *both* $V$ and $W$; the $K$-fixed witness remains $K$-fixed because $|\det K|=1$.

If scalars originally act by $|\cdot|^k$ on the quotient, the twist removing this character is $s=-k/n$. Equivalently the operators $q^{k\nu(t)/n} H_t$ on fixed classes are independent of the scalar lift of $p(t)$: replacing $t$ by $zt$ multiplies the unnormalized operator by $q^{-k v(z)}$, exactly the reciprocal change of the prefactor. This uses right translations. In rank two for $k=1$ the $i=1$ eigenvalue gains $\sqrt q$, the $i=2$ eigenvalue gains $q$ and the old scalar eigenvalue $q^{-1}$ becomes one. Taking $+1/2$ instead would give $q^{-2}$, not one. This is the **untwist** direction, distinct from applying the forward $+1/2$ twist to an initially trivial central action.

The finite calculation neither proves the [archimedean twist](PGL-TWIST-COLUMN-DERIVATIVE.md) nor supplies the heavy GL inputs. The orbit argument is local; it does not require a global choice of adelic lifts.

<details><summary>Regression for the section on integral matrices (JavaScript)</summary>

Reduction of the maximal-entry rule on invertible integral matrices is the first-unit rule. Test all invertible two-by-two matrices over the three indicated residue rings, every unit scaling, and every available principal level. The expected counts are 305424 matrices, 6029472 scalings and 612384 level tests. This does not test the infinite product topology.

~~~javascript
// Local sections: check reduction and scalar invariance over Z/p^r.
let mats=0,scalings=0,levels=0;
for (const [p,r] of [[2,3],[3,2],[5,2]]) {
 const N=p**r, units=[];
 for(let i=1;i<N;i++) if(i%p)units.push(i);
 const scale=(a,x)=>x.map(y=>a*y%N);
 const pivot=x=>{
   const u=x.find(y=>y%p);
   return scale(units.find(v=>v*u%N===1),x);
 };
 for(let k=0;k<N**4;k++) {
   const x=[0,1,2,3].map(i=>Math.floor(k/N**i)%N);
   if(!((x[0]*x[3]-x[1]*x[2])%p))continue;
   const b=pivot(x); mats++;
   for(const a of units) {
     if(String(pivot(scale(a,x)))!==String(b))throw Error('scalar');
     scalings++;
   }
   const test=(x,m,a)=>x[0]%m===a%m && x[3]%m===a%m &&
                        x[1]%m===0 && x[2]%m===0;
   for(let l=1;l<=r;l++) {
     if(test(b,p**l,1)!==units.some(a=>test(x,p**l,a)))throw Error('level');
     levels++;
   }
 }
}
[mats,scalings,levels]
~~~
</details>
