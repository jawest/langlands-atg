# Which real E₈ parameters need a separate switch?

**Proposed simplification of the [mixed support argument](E8-NATIVE-MIXED-SUPPORT.md).** For an integral angular parameter the switch condition imposed there is unnecessary. The reason concerns **the pair** consisting of the circle and the switch; classifying the switch alone would not prove it. We also give the trivial real parameter a separate line reference, and check how two different real blocks enter the same comparison.

The compact-group argument in §1 is independent of the December papers. The transfer consequences in §§2–4 are conditional on their results and the cited comparison arguments. They are not a proof of the general correspondence.

## 1. Simultaneous normal form

Let $U$ be compact $E_8$. Consider a bounded real parameter in $U$ with
$$
          \phi(z)=\lambda(z/\bar z),\quad \phi(j)=s,
$$
where $\lambda$ is an integral cocharacter and $j^2=-1$ in $W_{\mathbf R}$. Then $s^2=1$ and $\mathrm{Ad}(s)$ negates the generator of the angular circle. We claim that either $\phi=1$, or **one conjugation** puts the circle in the standard torus and the switch in its normalizer acting by inversion or by the longest element of the specified $E_6$.

Use the $D_8$ model, with the vector representation of $\mathrm{Spin}(16)$ written as eight oriented real planes. Let $s_r$, for $r=4,8$, be the image in $U$ of a lift of reflection in one coordinate in each of the first $r$ planes. The Clifford product has square $+1$ in both cases. On the torus this changes the signs of the first $r$ coordinates. At $r=4$ this is [the specified $a_6$ for a suitable chamber](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L11103-L11133).

To tell the involutions apart use the adjoint branching $\mathfrak{so}_{16}\oplus S^+$. The half-spin trace is zero: at least one torus rotation angle is $\pi$ and at least one is zero, killing respectively the products of half-angle cosines and sines. The exterior square contributes $((16-2r)^2-16)/2$. Thus:

| $r$ | Adjoint trace | Fixed Lie dimension | Torus action |
|---|---:|---:|---|
| 4 | 24 | 136 | $a_6$ |
| 8 | −8 | 120 | inversion |

These exhaust the nonidentity involutions by [Huang–Yu, pp. 403–404, type E₈](https://msp.org/pjm/2013/262-2/pjm-v262-n2-p07-p.pdf#page=8): there is no outer automorphism or central ambiguity in $U$. Conjugate $s$ to the appropriate $s_r$. If $s=1$, the connected angular circle is fixed and inverted, hence trivial.

**The missing simultaneous step.** Write the real compact Lie algebra as $\mathfrak k+\mathfrak p$ for the plus and minus eigenspaces of $\mathrm{Ad}(s_r)$. Let $\mathfrak a$ be the span of the first $r$ torus directions. For generic $H\in\mathfrak a$ we have
$$
                      Z_{\mathfrak p}(H)=\mathfrak a .
$$
For $r=8$ this is regularity. For $r=4$ the only roots vanishing identically on $\mathfrak a$ are the 24 integral roots supported on the last four coordinates: no half-root vanishes there. Their root spaces are in the complexified Lie algebra of rotations of the last eight vector coordinates, on which the indicated lift acts trivially by conjugation. The toral minus space is exactly $\mathfrak a$.

For the angular generator $X\in\mathfrak p$, maximize $\langle\mathrm{Ad}(k)X,H\rangle$ over $k\in Z_U(s_r)^\circ$ using an invariant positive inner product. At a maximum the bracket $[\mathrm{Ad}(k)X,H]$ is orthogonal to $\mathfrak k$ and belongs to it, so is zero. Thus the transported generator lies in $\mathfrak a$. This second conjugation **preserves the chosen switch** and puts the whole circle in the required torus. Integrality is preserved. No assumption of regularity was used.

This does not cover a general radial unitary twist, nor an arbitrary winding written as a power of $z/|z|$ without checking divisibility by two. In particular $s^2=1$ is not automatic for every bounded parameter.

## 2. A reference for the missing identity

For $s_4,s_8$ use the [prescribed-switch lemma](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L11091-L11189). For the trivial real map, do **not** put the identity in one of these two nonidentity classes. Instead take the totally real cyclic sextic $B=\mathbf Q(\zeta_{13})^+$ and let a generator act by $d$, the fifth power of an $E_8$ Coxeter element. Its polynomial on the Cartan is $\Phi_6^4$. A compact normalizer lift has sixth power in $T^d=1$ because $\det(1-d)=1$. It therefore gives a finite-image preliminary homomorphism trivial at infinity.

With the torus module acted on through $d$, use [XXII, Lemma 293.7](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L158270-L158288) to twist by a torsion cocycle, zero in local cohomology at infinity and prescribed at one large split prime $\ell$ of $B$. At that prime take a local character of the units with image a cyclic subgroup of order $\ell$ via $1+\ell\mathbf Z_\ell$ modulo $1+\ell^2\mathbf Z_\ell$, trivial on a uniformizer and Teichmüller units. Map its generator into $T$ along a fixed regular cocharacter. Choose $\ell$ larger than $|W(E_8)|$ and all absolute root pairings with the cocharacter. Every power from 1 through $|W|$ is then regular. Both local actions on the torus are trivial, so coboundaries cannot change either prescription. The global cocycle has finite image by compactness and discreteness of the torsion module. The twisted homomorphism has trivial real parameter and retains the order-six Weyl action.

Apply the **finite marker alternative** of [toral copy](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10985-L11053), not its connected-torus version. Avoid the entire finite image field in [the reversing rational polygon construction](E8-NATIVE-MIXED-SUPPORT.md#1-a-reversing-rational-polygon-disjoint-from-any-finite-field). All the reference fields retain both the Weyl action and the regular marker. This supplies the required reference even when the angular exponent and switch are both trivial.

## 3. Same complex parameter, different real answers

Take $F=\mathbf Q(\sqrt2)$ and $L=F(\sqrt[3]{2},\zeta_3)$. The rational splitting field has unique quadratic subfield $\mathbf Q(\sqrt{-3})$, so the relative group is $S_3$. Both real places reverse. Test the **same** angular cocharacter
$$
                       (2,4,8,16,0,0,0,0)
$$
with $s_4$ at one place and $s_8$ at the other. The vector lies in the integral even-sum lattice. Exactly the last $D_4$ roots vanish: $16>2+4+8$ excludes every half-root. Both switches invert the circle. Their complex restrictions agree, but the two real parameters are not conjugate. This is a local test, **not** an assertion that a global full position realizes these prescribed data.

Here is a check that losing the switch matters even in a scalar computation. With $\eta$ the sign character, put $V=\mathrm{Ad}\,\phi$. The nonzero angular weights pair off into induced planes unchanged by twisting. On the zero weights the difference of trivial and sign dimensions is the adjoint trace of $s$, since the paired weights have trace zero. Thus by the [real gamma convention](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L89664-L89671)
$$
 \frac{L_{\mathbf R}(1,V\otimes\eta)}{L_{\mathbf R}(1,V)}
       =\pi^{-\mathrm{tr}(s\mid V)}.
$$
The two ratios are $\pi^{-24}$ and $\pi^8$, respectively. Replacing the first by the second would introduce a factor $\pi^{32}$ even with unchanged complex edge labels. The [epsilon ratio](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L129367-L129388) is one in both cases, since the dimension is 248 and the determinant is one. The response uses the inverse Euler ratio. None of these scalar checks implies nonvanishing of a period.

## 4. Two different reversing blocks in one comparison

To use these tests for [mixed support](E8-NATIVE-MIXED-SUPPORT.md), the following order of operations is important.

1. For each reversing **ground** place take a successful regular test on its whole block, including both colors, from its own line reference. Choose local sectors first. On each vertex field separately, [real localization for simply connected E₈](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39434-L39445) gives one global torsor with all these real localizations. Finite places and complex places are neutral. The induced edge torsor is locally trivial and hence trivial. The [chart equation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123555-L123604) is $x\mapsto b_1xb_2^{-1}$ with **adelic** $b_1,b_2$. There is no requirement for one rational conjugator implementing all local chart changes.
2. Keep the local polygon inputs. Rebuild their auxiliary matches at common sufficiently high order with the target data, retaining one realization on both sides of a retained wall. [XXII, local matching](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L125114-L125147) permits separately matched tensors: total order in the common variable is controlled by taking each factor through that order. Pull back by the simultaneous localization of one global marking, not by summing over unrelated markings.
3. The [multiplier theorem](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L128663-L128700) preserves joint matching. It does **not** assert that a selected test remains decomposable. Instead use [restoration](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130879-L130948) before separating any values. On the sole identity term the auxiliary quotient is trivial, the central character fixed and the restored response uses no derivatives. The [local transform](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130686-L130705) of the original pure input therefore multiplies across the ground places. [Fibre invariance](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130722-L130762) permits the new regular matches with the same ordinary phased output and central average.

Consequently, conditional on the mixed support reduction and the finite-place hypotheses appropriate to its two versions, the real hypothesis can be stated just as **integral angular at every reversing real place**, with no extra switch check. The result is still support, not a numerical Gram formula across reversing places. In particular the trivial-switch construction uses a separate reference, not the identification of a real orbit by its complex restriction.