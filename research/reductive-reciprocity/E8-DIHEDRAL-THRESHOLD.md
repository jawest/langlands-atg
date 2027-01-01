# A sharp cyclic-trace threshold for primitive dihedral E₈ restriction

**Takeaway.** For the full regular input below, to prove pinned discrete occurrence over $\mathbf Q(\sqrt[3]{2})$ it suffices to bound the pinned multiplicity over its normal closure by **three**, not one. A failure of occurrence forces at least four. More generally, the threshold for the dihedral prime-degree test is $p+1$. We show why the threshold cannot be improved from cyclic traces alone, even if one knows multiplicity one at every totally real and CM field. **We have not proved the upper bound.**

## Which problem does this address?

[XXIV, Theorem 1.1(B)](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXIV/paper.tex#L219-L248) concerns primitive nonnormal extensions and globally generic, everywhere tempered cuspidal inputs on split E₈. Its conclusion only asks for a strict automorphic subquotient. We work with a **restricted parameter class**. On this locus the apparently stronger demand for a pinned discrete member is [equivalent to strict occurrence, and even to a weak witness on some form](E8-WEAK-WITNESS.md). Our test applies to the source of (B) only when its tuple is supplied by the specified parameter.

[XXIV, cyclic transport](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXIV/paper.tex#L593-L625) is a forward result. [Restriction along primitive extensions](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXIV/paper.tex#L2786-L2805) assumes (B). [XXIII, individual base change](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXIII/paper.tex#L321-L360) assumes classical absolute types and prime exclusions on the normal closure. None of these steps by itself returns a positive count from a solvable normal closure to a nonnormal subfield of the kind considered here.

## The conditional implication

Let $F$ be totally real, $p$ an odd prime, and $L/F$ Galois with dihedral group of order $2p$. Set $R=L^{C_p}$ and $K=L^{\langle s\rangle}$ for a reflection $s$. Thus $K/F$ is primitive nonnormal of degree $p$, $R/F$ quadratic, $L/R$ cyclic of degree $p$, and $L/K$ quadratic. Start with a full bounded ordinary E₈ position over $F$ of regular root-integral infinitesimal character as in [XXVI.A, Proposition 33.4](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L38910-L38929). Write $m_T$ for the pinned discrete multiplicity of its restriction to $T$.

Use $m_F=1$ and the [normalized cyclic identity](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10941-L10982), with the [order check and full-image hypotheses](E8-DECK-TRACE-OBSTRUCTION.md). For some nonnegative integers $u,a,b$,
$$
   m_R=1+2u,\qquad m_L=m_R+p a,\qquad m_L=m_K+2b .
$$
Indeed, on a cyclic step of prime degree the integer trace at a generator forces the module to be the downstairs number of trivial lines plus regular representations. Fullness survives every extension, regardless of whether $m_K$ vanishes. Hence

* if $m_K=0$, then $m_L$ is even and $a$ is odd. In particular $m_L\ge m_R+p\ge p+1$;
* if $m_L-m_R<p$, then $m_K$ is positive and odd. More generally **even $a$ suffices**, without any size bound;
* if failure occurs at the minimum $m_L=p+1$, necessarily $m_R=1$ and $a=1$.

In the positive case [the all-forms calculation](RECIPROCITY-STATEMENT-TESTS.md) gives multiplicity $d\,m_K$ for any actual packet member of enhancement dimension $d$. No global Whittaker assertion follows. The field engineering here has a purpose: a larger $p$ widens the gap between the size required for failure and the size required for multiplicity one.

## A small example and the exact first failure pattern

Take $F=\mathbf Q$, $K=\mathbf Q(\sqrt[3]{2})$ with its real embedding, $L=K(\zeta_3)$ and $R=\mathbf Q(\sqrt{-3})$. Eisenstein at 2 and discriminant $-108$ give the nonnormal cubic and $S_3$ closure. The signatures of $K,R,L$ are $(1,1),(0,1),(0,3)$. The quadratic $L/K$ changes the real place to complex; $L$ is totally imaginary but not CM. Both $R$ and $L$ have just one E₈ form.

For $m_L\le3$ the first implication already proves occurrence over $K$. At $m_L=4$, failure requires traces $4,0,1$ on the identity, reflections and nontrivial rotations. If the normal-closure operators act jointly, this is exactly the character of the trivial, sign and standard representations taken once each. On the rotation subgroup the first extra regular module contributes one line of each nontrivial cubic character. One can therefore target the **parity of the dimension at one nontrivial rotation character** instead of bounding the whole space. The threshold proof did not require the operators for different subgroups to act jointly.

## Sharpness as a statement about traces

Assume $L/F$ is not totally real. Over a real place with nontrivial complex conjugation, it acts as a reflection on the $p$ embeddings of $K$, fixing one and exchanging the rest in pairs. Thus $K$ has mixed signature, as does every conjugate of $K$. We give one bounded trace model for **all finite extensions** $T/F$ in a common closure, not just the four fields.

Let $G=\mathrm{Gal}(L/F)$ and $H_T=\mathrm{Gal}(L/(L\cap T))$. Equivalently $H_T$ is the image of the absolute Galois group of $T$ in $G$. Assign a representation of $N_G(H_T)/H_T$ by the following table; $\varepsilon$ is the character trivial on rotations and negative on reflections.

| $H_T$ | Module | Dimension |
|---|---|---:|
| $G$ | trivial line | 1 |
| $C_p$ | trivial line | 1 |
| any reflection subgroup | zero | 0 |
| trivial | $\mathbf C[G/\langle s\rangle]\oplus\varepsilon$ | $p+1$ |

For any finite Galois $T/U$ over $F$, the natural quotient of $\mathrm{Gal}(T/U)$ onto $H_U/H_T$ acts by the table. For $\sigma$ lifting to $g$ in $H_U$, the subgroup for $T^{\langle\sigma\rangle}$ is $\langle H_T,g\rangle$. In the bottom row a nonidentity rotation fixes no vertex and contributes $+1$ on the character line; a reflection fixes one vertex and contributes $-1$. In the reflection row the normalizer is the reflection subgroup itself. In either of the first two rows adjoining $g$ leaves dimension one. This proves
$$
       \mathrm{tr}(\sigma\mid V_T)=\dim V_{T^{\langle\sigma\rangle}}
$$
in every case. The construction respects conjugate fields. Totally real and CM fields cannot contain a mixed-signature subfield, so both have dimension one. At $K$ it gives zero, at $R$ one and at $L$ exactly $p+1$.

This is not a system of automorphic multiplicity spaces. It shows that even simultaneous honest deck characters, nonnegativity, uniform boundedness for the fixed diagram, and the indicated field normalizations cannot prove more. It does not impose the full mixed distributions or integral comparisons of the manuscripts.

## What would count as progress?

Try the cubic first. On $L/R$ identify a reason that the dimension $a$ of the primitive cubic eigenspace is even, or that it is zero. Complex conjugation interchanges the two nontrivial eigenspaces, so **equal dimensions alone are useless**: the model has one of each. An alternating nondegenerate form on one eigenspace would give parity; a perfect pairing with the opposite eigenspace would not. Check the sign after every cohomological and archimedean factor before invoking duality. If that argument produces only the latter pairing, stop and report the missing structure.