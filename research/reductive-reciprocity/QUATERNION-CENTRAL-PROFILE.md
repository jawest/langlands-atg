# A nonmonotone multiplicity profile along one central isogeny tower

**Draft for independent review.** This refines the [classical exact-count proposal](QUATERNION-CLASSICAL-EXACT.md). It is about the same inducing character as the central quotient changes. The argument uses classical automorphic results, not the December manuscripts. It is not an independent verification of the preceding draft.

Fix $n=8^r$, $r\ge1$, and the CM quaternion compositum with $B=Q_8^r$ and detector rank $e$ of [the finite calculation](QUATERNION-EXACT-FIBRES.md). Put $m=4\binom r2$. Choose the character $\psi$ there to be the **square** of a powered character $\eta$ already satisfying $\eta^c=\eta^{-1}$ for complex conjugation $c=(-1,\ldots,-1)$. The extra squaring preserves regularity, unramifiedness at finite places and determinant one.

For each $d\mid n$ use the split group $H_d=\mathrm{SL}_n/\mu_{n/d}$ and its dual $D_d=\mathrm{SL}_n/\mu_d$. Let $\sigma_d$ be the fixed-datum generic constituent from the same ambient cuspidal induction of $\psi$ with trivial auxiliary character. The proposed total cuspidal multiplicities are

$$
 m_{\mathrm{cusp}}(\sigma_d)=
 \begin{cases}
 1 & d=1,\\
 2^{m-e+2r} & d=2,\\
 2^{m-e} & 4\mid d.
 \end{cases}
$$

For example at $n=64$ with radicands $(17,89),(257,769)$ this reads

| Group | PGL₆₄ | SL₆₄/μ₃₂ | SL₆₄/μ₁₆ | SL₆₄/μ₈ | SL₆₄/μ₄ | SL₆₄/μ₂ | SL₆₄ |
|---|---:|---:|---:|---:|---:|---:|---:|
| Copies | 1 | **256** | 16 | 16 | 16 | 16 | 16 |

This is a comparison of automorphic realizations on the respective groups, not a branching multiplicity inside one local representation. The jump occurs because one can take **local square roots** on the quaternion decomposition groups, but fourth roots fail even at good primes. A separate factor from projective multipliers persists all the way to the simply connected group.

## 1. Why counting twist orbits counts embedded copies

Here are analytic details supplementing [the positive-centre proof](SLN-COMPONENT-AMBIGUITY.md#4-exact-total-multiplicity-in-rank-eight-conditional-on-weak-gl-reciprocity). Write $G=\mathrm{GL}_n\times\mathbf G_m$, $\nu(g,q)=\det(g)q^{-d}$, $J=\ker\nu$ and $C=\{(zI,z^{n/d})\}$. Thus $J/C=H_d$. Quotient G by both positive real central directions at infinity and J by their intersection with J. Use ambient cusp forms invariant under $C(\mathbf A)$. The C-fibre on the automorphic quotient modulo its positive direction is compact, and Hilbert 90 identifies the J-fibre with the required space after taking C-invariants.

The base of the fibration is the compact abelian group $A=\mathbf Q^\times\mathbf R_{>0}\backslash\mathbf A^\times$. Choose compatible Haar measures (probability on A). For a smooth cusp vector $f$ in one ambient irreducible summand $\Pi$, the function
$$
 I_f(\nu(g))=\int_{J(\mathbf Q)Z_J^+\backslash J(\mathbf A)} |f(jg)|^2\,dj
$$
is continuous on A. One can first use smooth finite-level, archimedean K-finite vectors: rapid decay dominates uniformly on compact sets of representatives, since the proper parabolic radicals are the same and the ambient positive directions were removed. Changes by rational representatives act by conjugation preserving measure by the product formula. The Fourier coefficient at $\chi$ is an ambient inner product with the translate by multiplication by $\chi\circ\nu$ or its inverse. Hence only
$$X(\Pi)=\{\chi\in\widehat A:\Pi\otimes(\chi\circ\nu)\simeq\Pi\}$$
can contribute. This set is finite: $\chi^d=1$ from the auxiliary character, and at every unramified GL place a ramified twist cannot remain spherical. Characters of fixed exponent unramified outside a fixed finite set are finite in number over $\mathbf Q$ (local unit groups modulo $d$-th powers are finite and the rational class number is one).

Fourier uniqueness and Cauchy–Schwarz now give the actual bounded restriction estimate
$$
 \|f|_J\|^2=I_f(1)\le |X(\Pi)|\,\|f\|^2 .
$$
This is an **orbitwise** bound, not point evaluation on the whole ambient Hilbert space. It extends restriction on each summand to a bounded J-intertwiner. For clarity, the same integral argument applies to smooth cusp vectors and their translates before completion, or one can take limits using the estimate uniformly at every fibre. The two-vector version gives zero between different twist orbits. Within one orbit all images agree since multiplication by the twist is trivial on J and GL has multiplicity one.

Here is also a direct density check. A vector perpendicular to all restriction spaces in the fibre is perpendicular to the fibres of every translated smooth ambient cusp vector. Indeed a translate is evaluated on the identity fibre by the very same restriction. Trivialize the fibration measurably by a section of $\nu$ on A. If the perpendicular vector is nonzero, use the constant section with that value in this trivialization. It belongs to the ambient cuspidal Hilbert space: all proper constant terms vanish fibrewise, as the radicals coincide, and it is C-invariant. Equivalently use the induced Hilbert realization of [Labesse–Schwermer, §§5.1–5.2](https://arxiv.org/pdf/1812.03033#page=10) with the positive centres as above. This section is orthogonal by disintegration to a dense set of ambient cusp vectors, a contradiction.

Finally the closure of the image of a bounded intertwiner is unitarily equivalent to a subrepresentation of its source by polar decomposition. The locally generic restricted-product type has multiplicity at most one there. Indeed at each place GL Whittaker uniqueness gives at most one copy for the fixed datum. The local restriction splits into finitely many summands by [Labesse–Schwermer, Proposition 4.1.3](https://arxiv.org/pdf/1812.03033#page=8). At good places the ambient spherical vector belongs to just the spherical summand: $J(\mathbf Z_p)$ contains $\mathrm{SL}_n(\mathbf Z_p)$ and the unramified principal series has only one $\mathrm{SL}_n(\mathbf Z_p)$-fixed line by Iwasawa and transitivity on integral flags. For the last assertion, on the maximal compact the inducing character is trivial on integral upper triangular matrices, whose determinants already fill the unit group. This proves uniqueness also for an irreducible spherical constituent by exactness of compact invariants. Thus the standard restricted-product decomposition is multiplicity one on the specified type. The nonzero ambient global Whittaker integral restricts on the common radical, and its local functionals select exactly this summand, so that summand survives. Hence one contributing orbit means one embedded copy.

## 2. Pass to D-maps

The [pole argument, §2](QUATERNION-CLASSICAL-EXACT.md#2-rigidity-without-galois-attachment) only uses that a contributing rival is a local scalar twist at infinity and almost everywhere. It is independent of d. Thus each rival is monomial. For a pair $(R',\Omega')$ use the map
$$ w\longmapsto [\Omega'(w)^{1/d}R'(w)]\in D_d.$$
Triviality on C is exactly the determinant constraint. As in [§3 of that argument](QUATERNION-CLASSICAL-EXACT.md#3-counting-ambient-orbits-by-ordinary-weil-maps), global and local conjugacies correspond to twists along $\nu$, and the regular circle aligns every competitor on $W_L$. The case $d=1$ is the usual PGL realization of a GL cusp of trivial central character, of multiplicity one.

Suppose $d\ge2$. The diagonal torus in the **adjoint** group has first cohomology for B of order $2^m$ by Shapiro and the Schur multiplier calculation. The sign modifications $M_b$ give all those classes by their independent cross commutators. They are maps modulo $\mu_d$, and each lifts to an ambient cusp: take $f$ as in [§4 of the classical argument](QUATERNION-CLASSICAL-EXACT.md#4-actual-ambient-lifts-including-visible-multipliers) and use $(fM_b,f^{-d})$. Here $f^2$ is a character, so $f^{-d}$ is one as well.

After diagonal alignment in the adjoint group (lift the diagonal conjugator to the diagonal torus of $D_d$), each remaining discrepancy is a central character $\alpha:B\to\mu_{n/d}$, as the two maps already agree on $W_L$. Identify this centre by raising scalars to the d-th power. For $d<n$ all such characters take values in the signs. They are attained by multiplying the auxiliary character $f^{-d}$ by $\alpha$, which still kills C in the pair. They are globally distinct: a diagonal conjugacy would give a character of B with d-th power their ratio, impossible for a nontrivial ratio since $B^{\rm ab}$ has exponent two.

## 3. Which central characters survive?

The commutator obstruction of [the detector calculation](QUATERNION-EXACT-FIBRES.md#4-which-classes-coincide-locally) is unchanged by scalar twisting. If the detector vanishes the sign cochain there gives a local diagonal conjugation modulo signs and therefore modulo $\mu_d$. Exactly $2^{m-e}$ choices of b are left. For $d=2$ every central character survives locally by the fourth-root-valued character on each decomposition group; there are $2^{2r}$ such twists.

For $4\mid d$, suppose $\alpha$ is nontrivial. In $V=B^{\rm ab}$ consider vectors nonzero in **each** two-dimensional block. They span V: a basis vector is a sum of two such vectors agreeing on every other block. Pick one where $\alpha$ is negative and lift it to h in B. Then $h^2=c$. Choose a good prime with this Frobenius conjugacy class by Chebotarev, and a Weil lift w. Both the square condition and the character value are independent of conjugation.

Now $w^4\in W_L$, and conjugation by $w^2$ fixes it. But $w^2$ induces c, so each conjugate of $\eta$ takes a value equal to its inverse at $w^4$. Since $\psi=\eta^2$, every diagonal value of $R(w^4)$ is one. In particular
$$R(w)^4=I.$$
At this prime the sign modification is locally conjugate to the reference modulo $\mu_d$. Hence if the central twist is invisible, a matrix conjugates $R(w)$ to $\zeta R(w)$ for some scalar with $\zeta^d=-1$. Taking fourth powers gives $\zeta^4=1$, impossible. No nontrivial central character survives. This proves the claimed profile without assuming that arbitrary monomial components have scalar symmetries bounded by the order of their permutation.

## 4. Scope and prior work

[Blasius (1994)](https://link.springer.com/article/10.1007/BF02937513) already gives higher multiplicities and non-rigid packets for SL(n). [Lapid (1999)](https://link.springer.com/article/10.1007/BF02773481) explicitly treats packets from Hecke characters on abelian or prime-power extensions. This is close prior work, **not** merely general background. A theorem-by-theorem comparison with his full paper is outstanding. No priority claim is made for the SL(n) endpoint, for the pole argument, or for the intermediate quotient profile. The specific feature to compare is the factor $4^r$ confined to $d=2$ while the projective detector is held fixed.

The following finite check illustrates only the spanning and fourth-power steps, not restriction or automorphy.

```js
// Work mod signs in Q8^r, so a component is a 2r-bit word.
// A nonzero pair in every slot is exactly the condition h^2=c.
for(let r=1;r<=6;r++){
  const limit=1<<(2*r),support=[];
  for(let h=0;h<limit;h++)
    if(Array.from({length:r},(_,i)=>(h>>(2*i))&3).every(Boolean))
      support.push(h);
  if(support.length!==3**r)throw Error("support");
  const all=new Set(support);
  for(let i=0;i<2*r;i++){
    const t=1<<i;
    if(!support.some(x=>all.has(x^t)))throw Error("span");
  }
  // Scalars are i^j. Count possible central twist values at h.
  const outputs=[2,4,8,16].map(d=>new Set([0,1,2,3].map(j=>j*d%4)).size);
  if(String(outputs)!=="2,1,1,1")throw Error("scalar");
  console.log(r,support.length,outputs);
}
```
