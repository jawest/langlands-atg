# Which reciprocity statement? Three failures and a full-image E₈ control

**Working formulation, not a proof of general Langlands.** The question is whether specifying a form, or a member of a packet, alters existence. It sometimes does. Yet in the full-image E₈ experiment below, it provably does not, conditional on the cited manuscripts. Here existence across a quadratic step is easier than determining the number of copies.

## Hold the local maps fixed

Fix a number field $F$, a quasi-split connected reductive group $G^*$, one equipped tower and a **bounded elliptic ordinary** arithmetic position $q:Z_F\to{}^LG^*$ in the conventions of [XXII](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L279-L327). Let $y_v=q\iota_v$ up to a single dual conjugation of the entire map at $v$, including the Deligne factor at finite places. Fix the corresponding unitary split-central prescription. We deliberately start on the arithmetic side; passing from a geometric Galois representation to such a position is **another assertion**. This is a discrete tempered test, not a formulation for arbitrary Arthur parameters.

For a coherently marked inner form $G_\xi$ write $P_\xi(y)$ for the restricted products of local packet members, spherical almost everywhere, with this central prescription. It is empty if any localization is irrelevant. The markings must come from one global choice, not independent unrelated local identifications ([XXII, global markings](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L3623-L3638)). Let $m_\xi(\pi)$ denote actual multiplicity in the discrete spectrum, zero for absence.

1. **Variable-form existence (candidate).** For each such $q$, there exist $\xi$ and $\pi\in P_\xi(y)$ with $m_\xi(\pi)>0$. This strengthens the local matching in the Weil letter; it is not a quotation of the letter.
2. **Fixed-form existence (test separately).** For prescribed $\xi$, does $P_\xi(y)\ne\varnothing$ imply some $\pi\in P_\xi(y)$ has $m_\xi(\pi)>0$? In general **no**. If local relevance is omitted it already fails for a quaternion algebra.
3. **Specified member (refined target).** For each $\xi,\pi\in P_\xi(y)$ compute $m_\xi(\pi)$ from the global indices, local enhancements and global weights. Do not assume positivity, one copy, or a bijection between copies and global conjugacy classes. The input $q$ specifies the tuple, not a distinguished summand in the spectral decomposition.

Here is a precise version of the third test using [XXII, Corollary 221.3](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121750-L121810). Assume that formula for the moment. Sum over **all** elliptic indices $[p]\to y$ modulo the stated locally trivial central twists. With $n(y)$ the quasi-split pinned multiplicity and $d$ the product of local enhancement dimensions, put
$$
 n(y)=\sum_{[p]\to y}\frac{1}{|S^+(p)|}\sum_{s\in S^+(p)} w(p,s),\qquad
 \Delta_\xi(\pi)=\frac12\sum_{[p]\to y}\frac{1}{|S^+(p)|}
 \sum_{s\in S^+(p)}w(p,s)\|M_p(\pi)(s)-I\|_{\mathrm{HS}}^2.
$$
Then $m_\xi(\pi)=d\,n(y)-\Delta_\xi(\pi)$. Variable-form existence is equivalent to $n(y)>0$, since the pinned member realizes it and the deficit is nonnegative. Fixed-form existence asks for an admissible choice with $\Delta_\xi(\pi)<d\,n(y)$. A useful target is a criterion for this inequality from the allowed local labels. Replacing the weights by one without a theorem would remove a substantive exceptional-group problem.

**Different question.** [XXIV, Theorem 1.1](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXIV/paper.tex#L199-L248) starts with an automorphic source and an admissible L-map. It asks for an automorphic **subquotient** on a **quasi-split target**, not discrete multiplicity of a chosen member. No general equivalence to the three tests above is asserted.

## Three ways a formulation can go wrong

| Simplification | Control | What fails |
|---|---|---|
| All inner forms can receive a given tuple. | Take the unitary normalization of the level-one cusp Δ on GL₂ over ℚ and the Hamilton quaternion algebra ramified at 2 and infinity. At 2 the parameter is unramified with two one-dimensional summands and zero monodromy. | It is present on split GL₂ but not even locally relevant on the division group: [local Jacquet–Langlands, Theorem 2.2](https://arxiv.org/pdf/0704.2920#page=7) requires an essentially square-integrable transfer there. This tests the automorphic formulation without assuming the construction of $Z_F$. |
| Relevance at every place suffices. | [Compact U(4), §6](https://github.com/jawest/langlands-atg/blob/90c68ec3674281389f45c8d93b9b6b09cd09074b/research/reductive-reciprocity/pure-inner-unitary.md) on the stated generic discrete packet, with its specified normalization and packet inputs. | Possible finite aggregate signs are constant; the compact real label alternates. The mismatch survives on the product of the first two generators, although the central test alone does not see it. |
| An entire tuple determines one global class. | [Locally cyclic quaternionic example, Theorems 3–4](https://github.com/jawest/langlands-atg/blob/90c68ec3674281389f45c8d93b9b6b09cd09074b/research/reductive-reciprocity/SLN-COMPONENT-AMBIGUITY.md). | Four distinct global parameters agree locally. Distinguish the classical lower bound from the conditional exact count. |

## Full E₈: when any choice of member works

Take a full geometric E₈ representation with regular Hodge–Tate cocharacters over a totally real $F$ as in [XXVI.A, §33](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L38821-L38872), fix the comparison, and restrict along a totally real finite extension followed by any tower of quadratic extensions. Let $T$ be the endpoint and $y$ its tuple. Assume the cited results of XXII and XXVI.A. **Every actual packet member on every coherently marked form occurs discretely**, with
$$
              m_\xi(\pi)=d\,n_T,\qquad n_T\in 1+2\mathbf Z_{\ge0}.
$$
In particular every member with one-dimensional enhancements has the same odd multiplicity, not necessarily one.

*Proof.* The starting pinned count after the totally real extension is one by [Proposition 33.4](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L38910-L38929), which already gives the all-forms formula there. Fullness persists by finite index. At every stage Lemma 33.2 leaves one ordinary index with trivial centralizer; [the definition of the symmetry](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L821-L835) gives $S^+(p)=1$ because the dual group is both simply connected and adjoint. Thus the deficit vanishes identically, independently of the unknown exceptional weight. At each quadratic step the [deck trace argument](E8-DECK-TRACE-OBSTRUCTION.md) increases the pinned dimension by twice a nonnegative integer. This proves the assertion. There is no inference that each copy supports a global Whittaker period.

**Do all forms have members here?** Yes. At finite places every E₈ form is split; take the pinned member. At complex places the group is split and the packet is a singleton. At real places regularity gives a discrete series packet on every real form: each has a compact Cartan, and the real enhancements over the forms are the characters of dual Cartan two-torsion ([XXVI.A, real-packet calculation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L20332-L20350); [real discrete series packets](https://arxiv.org/abs/2409.13375)). These are one-dimensional. The [global classification](https://www.garibaldibros.com/linked-files/e8.pdf#page=14) realizes every list of real forms, and the centre is trivial.

**Numerical prediction.** Fix all finite members to be pinned. At each real place, chambers modulo the real Weyl group give the following counts. The real Weyl group of a compact Cartan is that of the maximal compact subgroup.

| Real form | Compact root system | Number of members |
|---|---|---:|
| compact | E₈ | 1 |
| intermediate | E₇ + A₁ | 696729600 / (2903040 × 2) = 120 |
| split | D₈ | 696729600 / (128 × 40320) = 135 |

Thus with $r_1$ real places there are $256^{r_1}$ choices across the forms, each of multiplicity $n_T$, and $135^{r_1}$ on the split form. These count **distinct archimedean choices**; they do not multiply the multiplicity of one representation. Over [the mixed test field](E8-IMAGINARY-CONTROLS.md) $r_1=6$; on either totally imaginary overfield it is zero. A count of one possible tuple of members there still allows many copies.

**Decision.** On this locus the choice of inner form cannot be the missing obstruction. If the intended theorem is occurrence, do not spend a proof attempt excluding multiplicity three. If the intended theorem is multiplicity one, say so explicitly. For a fresh occurrence problem use a native parameter or leave the tower above, after checking what the manuscripts already cover. The argument here does not establish a nonempty family of full geometric parameters over any particular prescribed base, arbitrary nonnormal base change, or general reciprocity.

### Replaying the finite count

Here is a check independent of the Weyl order divisions. Number the E₈ diagram from its branch vertex, with arms of lengths 1, 2 and 4. Generate the roots by reflection in simple roots, and separately act on the 256 sign functions on the simple roots. For a torus involution in the compact group, its fixed roots are the ones of even parity. Their counts 240, 128 and 112 correspond to E₈, E₇ + A₁ and D₈. This checks only the finite root calculation.

```js
const edges = [[0,1],[0,2],[2,3],[0,4],[4,5],[5,6],[6,7]];
const A = Array.from({length:8}, (_,i) => Array.from({length:8}, (_,j) =>
  i === j ? 2 : edges.some(([u,v]) => (i===u && j===v)||(i===v && j===u)) ? -1 : 0));
const dot = (x,y) => x.reduce((t,c,j) => t + c*y[j],0);
const roots = new Map(), seen = new Set(), out = [];
for (const row of A) {
  const v = row.map(x => +(x===2));
  roots.set(String(v),v);
}
for (const v of roots.values()) for (let i=0; i<8; i++) {
  const t = v.slice();
  t[i] -= dot(v,A[i]);
  roots.set(String(t),t);
}
for (let x=0; x<256; x++) {
  if (seen.has(x)) continue;
  const orbit = new Set([x]);
  for (const y of orbit) {
    seen.add(y);
    for (let i=0; i<8; i++) if ((y>>i)&1)
      orbit.add(y ^ A[i].reduce((s,c,k) => s+(c===-1 ? 1<<k : 0),0));
  }
  const v = A[0].map((_,j) => (x>>j)&1);
  const fixed = [...roots.values()].filter(t => dot(t,v)%2===0).length;
  out.push([orbit.size,fixed]);
}
if (roots.size!==240 || JSON.stringify(out)!=="[[1,240],[120,128],[135,112]]")
  throw Error("unexpected E8 orbit data");
```
