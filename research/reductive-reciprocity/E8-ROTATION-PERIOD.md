# One vertex period detects a jump in the rotation spectrum

**Proposed reduction for the full dihedral E₈ problem.** This checks the transport proviso in [the rank note](E8-BLOCK-AND-RANK-TESTS.md#3-a-still-stronger-test-if-columns-transport). The equality test below needs only **one diagonal and one cross pairing**. It does not require a canonical vector for each vertex, equality of vectors from different pin-one tests, or a pre-existing equivariant Gram matrix.

Let $L/F$ have group $D_{2p}$ of order $2p$ for an odd prime $p$. Fix a generating rotation $\sigma$, a reflection $i$, and $j=\sigma i\sigma^{-1}$. Put $B=L^{\langle\sigma\rangle}$ and $K_i=L^{\langle i\rangle}$. For a full bounded ordinary split $E_8$ position on the equipped tower, write
$$
 (f,R,h,M)=(m_F,m_B,m_{K_i},m_L)
$$
for the pinned discrete counts. Assume $f,h>0$. The two substantive inputs are:

* the [cyclic component trace](E8-DECK-TRACE-OBSTRUCTION.md#1-what-the-trace-argument-imports) with the actual Whittaker normalization;
* the proposed numerical period formulas on the indicated **transported** open tests, including the binary comparison. See [split infinity](E8-DISCRETE-PHASE.md) and [reversing real slots](E8-REVERSING-LINE-RATIO.md) for the separate hypotheses. The reviewed support argument alone is insufficient.

Under these inputs, our claim is
$$
                  h>f\ \Longrightarrow\ M\ge R+p .
$$
In particular $M=R$ forces $h=f$. This is a statement about a **relative** multiplicity, not an absolute upper bound on $M$.

## 1. Use the operator whose trace is computed

Use a cut pulled up from $F$, including the translates of all exceptions. Let $\mathcal V\otimes\pi$ denote the upper pinned isotype with $\dim\mathcal V=M$. Write $A_\sigma$ for pullback by $\sigma^{-1}$ on automorphic forms. Write $S_\sigma$ for the product of local implementing operators on $\pi$ preserving the pinned Whittaker functionals. Choose these functionals with their prescribed local squares and transport phases around each orbit. Their product $W$ on the cut is invariant under $S_\sigma$. The trace character is invariant, and outside the cut take the reference spherical units, with the usual unramified Whittaker normalization. Include all exceptional normalizations in the cut.

On the isotype write $A_\sigma=T\otimes S_\sigma$. In the embedding model this is $T(e)=A_\sigma e S_\sigma^{-1}$. Both actions are unitary: field transport preserves the cut measure and the normalized local pairings. Around an orbit the final intertwiner preserves the functional; its $p$-step composite is scalar by irreducibility and that scalar is 1 by evaluation on the functional. Thus $T^p=1$. In particular we have not used a trace on $\pi$ itself.

By [XXII, normalization](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L14835-L14854) and [pinned component trace](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119193-L119245), applied to restriction of scalars from $L$ to $B$, the trace of this $T$ is $R$. The pure cyclic insertion has diagonal fixed dual group, and trivial upper centralizer leaves no other insertion; compare [XXVI.A](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10965-L10982). This step uses the manuscripts. Changing the convention to the inverse generator leaves the calculation unchanged if the vertex labels change with it.

## 2. Carry the test along, not a chosen inner form

Let $x$ describe a globalizing sector at $i$. In the [cut-period model](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L134483-L134506) take $r=gx$ rational and integrate $\phi(bg)$ over the rational stabilizer quotient of $r$. Transport **all** of $(x,r,g)$ by $\sigma$. The rational stabilizer, its lattice and the Haar measure go to the corresponding objects for $\sigma r$. Direct substitution gives
$$
     \ell_{\sigma x}(A_\sigma\phi)=\ell_x(\phi).
$$
Here $\sigma$ maps the field $K_i$ to $K_j$. This is not a claim that $x$ is fixed. In the [edge coordinates](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123508-L123581) the Galois action of the ground acts on the left, whereas the deck symmetry commutes with that action: with embeddings indexed by $g$ it relabels by right multiplication by $\sigma^{-1}$, carrying $g\langle i\rangle$ to $g\sigma^{-1}\langle j\rangle$. In particular the two colors are not to be identified by a left Galois translation. Transport the two chart changes as well. This uses no ratio of probability volumes. A finite label check for $p=3,5,7,11,13,17,19,23$ verified $g i\sigma^{-d}=g\sigma^{-d}(\sigma^d i\sigma^{-d})$ on all 52,820 choices of edge, reflection and nonzero rotation power. This checks orientation of indices only.

**Open support travels.** In the [mixed coordinates](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L131016-L131085) the test is open in the Gauss cell of $x b n_0^{-1}$. The field isomorphism takes the quadratic involution $i$ to $j$ by conjugation. Transport the trace-zero choice and its Cartan lift. The Tits representative and the pinned Gauss cell are defined by the same split data, and the ambiguity in $b$ is central, hence trivial in bare $E_8$. Thus the open set maps onto the open set. The trace character and the quadratic character in the matching law travel with the extension. This does not assert that the later regular representative of a two-period contraction is a translate of a binary representative.

For a smoothing input $a$ let $a^\sigma$ be the pushed density. Then $\pi(a^\sigma)=S_\sigma\pi(a)S_\sigma^{-1}$. With
$$
 u_i(a)=(1\otimes W\pi(a))\ell_x^*
$$
on the pinned isotype (smoothing before evaluation), substitution gives
$$
                       u_j(a^\sigma)=T u_i(a).
$$
The global Whittaker coefficient is fixed by field transport, so $Tw=w$ for the normalized Whittaker vector. The two conjugate vertex fields have identical cut adjoint factors and component products. Hence the same relation holds for the scaled columns $v_i=D_{K_i}u_i/\sqrt{D_L}$.

**Potential scalar ambiguity.** A local pin considered in isolation is specified only up to scale. Use the [mixed formula with the cut squares](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L134730-L134760), not that projective definition. If the first test has pin product one, then $w^*v_i=h$. Thus $w^*Tv_i=h$ too. Since $h>0$, the transported test has pin product one by the same mixed formula. Each of its pins is nonzero. If individual unit pins are required, rescale each local density by the inverse of its pin: the product of all rescalings is one and the global tensor is unchanged. The common pinning, trace character, positive axes of dimension zero and transport of the local chart are essential here. Equivalently, normalize the local tensors place by place on the vertex field before grouping by ground places.

## 3. The relative gap needs just two evaluations

Put $v=v_i(a)$. The numerical binary and cross identities on $a,a^\sigma$ give
$$
       \|v\|^2=h,\qquad v^*T v=f,\qquad
       \|(1-T)v\|^2=2(h-f).
$$
No other columns need be chosen. If $M=R$, the unitary $T$ has trace its dimension, so is the identity. If $h>f$, then $T$ is nontrivial. Writing its eigenvalues as $p$th roots, the integer trace forces a common multiplicity for every nontrivial character by the cyclotomic polynomial. That multiplicity is $(M-R)/p$, proving the claim. In fact $h=f$ means this *particular column* is rotation-fixed; it does not show that the entire space is fixed.

**A boundary case.** For $(p,f,R,h,M)=(7,1,7,3,7)$ the full abstract Gram determinant on the two-dimensional constant block is zero and the Gram rank fits exactly. The top character of five trivial and two reflection-sign copies has the indicated traces. But it has $T=1$, while the displayed norm would be 4. Thus positivity, rank and the abstract traces do not replace the test on the same physical period.

## 4. If every cross pair is available

Using $a^{\sigma^d}$ in turn for $1\le d<p$ requires a fresh **regular representative of the contraction** for each pairing, not a change to $v$. If these numerical formulas hold then $v^*T^d v=f$ for every nonidentity rotation. For the orthogonal projection $P_\chi$ onto a rotation character $\chi$, finite Fourier inversion gives
$$
 \|P_\chi v\|^2=
 \begin{cases}
  (h+(p-1)f)/p,&\chi=1,\\
  (h-f)/p,&\chi\ne1 .
 \end{cases}
$$
Thus the excess is equally distributed over the nontrivial characters. Cauchy with $w$ on the invariant projection gives $p h^2\le M(h+(p-1)f)$. No identification of the lower automorphic space with the upper invariant space is used or implied.

**Referee test.** Verify that the two-period evaluation on those open inputs uses exactly the same identification of the pinned edge isotype as the mixed formula. If only independently chosen Gram matrices are known, §3 does not follow. Even if the transport passes, the analytic numerical comparison is still an independent requirement.