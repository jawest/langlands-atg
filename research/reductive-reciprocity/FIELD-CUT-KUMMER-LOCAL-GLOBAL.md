# A coefficient-prime switch: local conjugacy everywhere, not just equal WD data

Let $F=\mathbf Q(\sqrt3)$, $\epsilon=2+\sqrt3$, and
$$
                    b_j=59\epsilon^j,\qquad j\in\mathbf Z .
$$
Fix a rational prime $\ell$. Write $K_j$ for the two-dimensional $\ell$-adic Kummer representation of $\Gamma_F$ attached to $b_j$, an extension of $1$ by the cyclotomic character $e$. Isomorphisms need not induce the identity on either end. We work with representations over $\overline{\mathbf Q}_\ell$, not integral lattices.

**Claim.** These representations are pairwise nonisomorphic globally. For any two distinct indices, they are isomorphic on **every decomposition group** if and only if
$$
          \ell\ne59\quad\text{and}\quad \ell\text{ splits in }F.
$$
Thus 13 works and 5 does not. In the split case even passing from Frobenius-semisimple Weil–Deligne classes to the actual local Galois representations, including at $\ell$, does not recover the global extension. In the nonsplit case a single place over $\ell$ recovers the index. The same dichotomy holds after passing to $E=F(i)$, and for the polarized rank-four sections below.

## Where the information is lost

The Kummer identification comes from the exact sequences for $\ell^m$-th powers and Hilbert 90, taking the inverse limit and then inverting $\ell$. Locally this gives
$$
 H^1(F_v,\mathbf Q_\ell(1))=
 \begin{cases}
 \mathbf Q_\ell & v\text{ finite},\ v\nmid\ell,\\
 \mathbf Q_\ell\oplus F_v & v\mid\ell .
 \end{cases}
$$
The first coordinate is valuation; in the second line choose a uniformizer, then take the local logarithm on units. Indeed a sufficiently deep principal unit group is identified by logarithm with a full additive lattice, and finite torsion disappears. At a real place a finite group has no positive rational cohomology. An inclusion into a finite extension induces an injection by restriction and corestriction. On decomposition groups at finite places, $1$ and $e$ are distinct characters. A nonsplit extension has a unique subline, so its isomorphism class records the **line** through its cohomology class, not the vector. Zero stands separately for the split extension.

Globally any proportionality must have scalar one by valuation at a place over 59. But the class of $\epsilon$ is nonzero: at any place above $\ell$ it is a unit of infinite order, hence has nonzero logarithm. This proves global separation without a Leopoldt hypothesis. The same argument works after restriction to $E$.

Away from $\ell$ the valuations agree, and at the real places the restrictions are semisimple. At a split prime $\ell\ne59$ both completions of $F$ are $\mathbf Q_\ell$. Each $b_j$ is a unit with nonzero logarithm at each such completion: otherwise it would be a root of unity there, hence already algebraically, contrary to its valuations. Thus at either place all the nonzero extension vectors span the same one-dimensional unit line. **The two proportionality factors need not agree.**

At a nonsplit $\ell$ the field $F_v$ is quadratic. Both $59$ and $\epsilon$ are units. In its logarithm space the nonzero vector $\log(59)$ lies in the invariant line, and $\log(\epsilon)$ lies in the anti-invariant line since its conjugate is its inverse. This applies at 2 and 3 too, after taking a power into the logarithm domain and dividing back. These lines remain independent after scalar extension of the cohomology space. The projective points with coordinates $[1:j]$ are all distinct. Finally 59 splits ($11^2\equiv3\bmod59$); there valuation fixes the proportionality and the logarithm of the unit detects $j$. This proves the claim. For odd primes away from 3 the splitting condition is $\ell\equiv\pm1\bmod12$ by quadratic reciprocity.

## A polarized example with a fixed automorphic target

Use the notation and the character $\xi$ of [Double strings §§5–6](FIELD-CUT-STRING-INVERSE.md#5-exact-arithmetic-quotient-for-character-doubles). Take $V=\mathrm{diag}(1,1,1,59)$ over $E/F$, the ordered bare characters $\xi,\xi^2$, and arithmetic twists $A_i t$ there, with $t=e^{-1}$. Use $K_j$ on the first block and the split Kummer class of $1$ on the second. The local standard representation over $E$ is the sum of the two twisted blocks. At any place over $\ell$ the four endpoint characters are distinguishable by their distinct labelled weights. Thus the first nonsplit block cannot be exchanged with the second or lost in the two singleton summands (equivalently use Krull–Schmidt on the finite-dimensional image algebra). The distinguishing tests above persist under restriction. The same holds globally.

For the converse one must also check **outside** $\Gamma_E$. In the connected coordinates of the linked calculation, compare two indices at $v$ using an intertwiner $P$ of their first Kummer blocks over $F_v$. Rescale $P$ to determinant one, and extend it by the identity on the second block, obtaining $B$. It already intertwines on $\Gamma_{E_w}$. Fix a global complex conjugation $c$ for the section formula, and let $J$ be the alternating matrix on a two-space. On the first block the symmetric pairing is $H_j=J K_j(c)^{-1}$. For an outside element $\sigma=gc$ of the local decomposition group, the first block of the outside coefficient **after right multiplication by the pinned matrix** $\Phi$ is
$$
       A_1(g)t(g)K_j(g)H_j^{-1}=A_1(g)t(g)K_j(\sigma)J^{-1}.
$$
Conjugation by $(B,1)$ acts on this coefficient by congruence. Since $J^{-1}P^t=P^{-1}J^{-1}$ it gives the other index, even if $c$ itself is not local. At split places there is no outside check. This proves local conjugacy in the polarized section formulation rather than merely equality on the index-two subgroup.

The ordinary WD profiles are identical **for every coefficient prime**, by the valuation computation in the linked note. Under that note's packet, comparison and derivative hypotheses they give the same multiplicity-one tensor: first character joined at both primes over 59 and no other switches. The elementary Kummer dichotomy itself does not require those hypotheses.

This is not a counterexample to a statement about reductive or semisimple parameters. It rules out one proposed strengthening: that an arbitrary geometric extension realizing a tensor should be unique up to global conjugacy once its full local conjugacy classes at one coefficient prime have been fixed. Choosing more local precision at that prime cannot fix the split example. Choosing a different coefficient prime can.
