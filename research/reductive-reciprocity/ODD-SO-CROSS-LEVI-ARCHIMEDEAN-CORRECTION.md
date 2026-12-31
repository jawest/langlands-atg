# Odd SO cross-Levi diagnostic: an archimedean correction

**Review draft, 31 December 2026.** The finite-local packet labels in D10b of [the odd-SO closure dossier](https://github.com/jawest/langlands-atg/blob/cdd4a078721e9f616d3da2536688b875dd0fe770/research/reductive-reciprocity/SPLIT-ODD-SO-ARTHUR-CLOSURE.md) can be justified explicitly. But the proposed **finite-only** nonexistence is false: the sole complex place can repair precisely the missing sign. The corrected **all-place** counterexample survives if its infinity member is specified. This distinction does not affect D10a. Use the actual arithmetic seed in [ODD-SO-GLUING-ARITHMETIC-SEEDS.md](ODD-SO-GLUING-ARITHMETIC-SEEDS.md), not hypothetical root signs.

**A finite-only obstruction still exists.** Keep the negative choice over 11 but use the base member at the distinguished place over 7. Then neither infinity choice works. See [Which local changes can repair a global packet sign?](ODD-SO-PACKET-TAILS.md) for the exact criterion, the proof that the separate local witnesses exist, and a family where every finite set of local prescriptions is simultaneously realizable but the whole tuple is not.

## 1. The three decisive finite places

Work over the field \(F'\) and with the pair \((\tau',\eta)\) of §2 of the seed note, and write
\[
\psi=\tau'[1]\boxplus \mathbf1[2]\boxplus\eta[2].
\]
Let \(e_1,e_2,e_3\) denote the component coordinates in that order (modulo the common centre). The global character is \((-,-,+)\), as follows from the two computed root numbers and the Arthur character formula. We retain the global classification and arithmetic decoding already stipulated in the odd-SO dossier.

At the specified place \(v_1\mid7\), the Weil representation \(\rho=\phi_{\tau'_{v_1}}\) is irreducible symplectic and \(\eta_{v_1}\ne1\). Use [Atobe, *Construction of local A-packets*](https://arxiv.org/pdf/2012.07232), Definition 3.1, §3.2, Theorems 3.4, 3.6 and 3.7. The three extended rows of the local parameter are
\[
 ([0,0]_\rho,0,-),\quad
 ([1/2,-1/2]_{\mathbf1},0,+),\quad
 ([1/2,-1/2]_{\eta_{v_1}},1,+).
\]
The final \(+\) is immaterial for the full-length-paired row. Every cuspidal line has just one row, so Atobe's correction set \(Z(\psi)_{\rho,i}\) is empty. His nonvanishing test (Theorem 3.7) permits the unpaired half-integral row with sign \(+\) and the fully paired row of length two. The shifted representation is nonzero: adding one to both endpoints on each line yields disjoint-row nonnegative data with one essentially square-integrable GL factor \(\Delta_\eta[1/2,-3/2]\) and tempered component
\[
 \rho\otimes S_3\ \oplus\ \mathbf1\otimes S_2\ \oplus\ \mathbf1\otimes S_4
\]
having signs \(-,+,-\). The product is \(+\), so the indicated tempered enhancement exists. Shift back by Theorem 3.7: the GL factor becomes the single character \(\eta|\cdot|^{-1/2}\), the \(S_2\) row on the trivial line disappears, the \(S_4\) row becomes \(S_2\) with sign \(-\), and the \(\rho\otimes S_3\) row becomes \(\rho\) with sign \(-\).

Consequently the packet member is the **positive Langlands quotient**
\[
 \pi_1=J(\eta_{v_1}|\cdot|^{1/2}\rtimes\delta_1),
 \qquad
 \delta_1=\pi(\rho\oplus\mathbf1\otimes S_2; -,-).
\]
Here \(\delta_1=\mathrm{XIa}^*\) on SO₅ by [Schmidt, Table 2](https://math.ou.edu/~rschmidt/papers/CAP_paramodular.pdf). Equivalently \(\pi_1\) is the irreducible submodule in the negative-exponent Langlands convention of Atobe. We do **not** assert irreducibility of the entire positive induction. Definition 3.5 and Theorem 3.6 give the signs \((-,-,+)\) on the three original *Arthur* summands: the length-two row with \(l=0\) contributes \(-\), the length-two row with \(l=1\) contributes \(+\).

At each of \(v_2,v_3\mid11\), \(\phi_{\tau'}=\chi\oplus\chi^{-1}\) with \(\chi\ne\chi^{-1}\), and the quadratic \(\eta\ne1\). The nonselfdual character pair is the non-good-parity part, of dimension two. By Atobe Theorem 2.5 and [Xu's formulation around Proposition 8.11](https://arxiv.org/pdf/1507.08024), adjoining the non-good-parity pair gives an irreducible normalized induction of \(\chi\) from the good-parity packet, with its enhancement carried by the good-parity summands. On the latter use two distinct rows
\[
 ([1/2,-1/2]_{\mathbf1},0,+),\quad
 ([1/2,-1/2]_{\eta},0,+).
\]
Again the nonvanishing test and shift calculation apply, giving the ordinary tempered parameter \(\mathbf1\otimes S_2\oplus\eta\otimes S_2\) with signs \(-,-\). This is the HPS nonbase member \(\delta_i=\mathrm{Va}^*\), supercuspidal on SO₅ by [Schmidt, Table 1 and §2](https://math.ou.edu/~rschmidt/papers/CAP_paramodular.pdf). Thus
\[
 \pi_i=\chi_i\rtimes\delta_i\qquad(i=2,3)
\]
is irreducible. Its Arthur signs on the global coordinates are \((+,-,-)\): the first coordinate maps into the connected factor on the \(\chi,\chi^{-1}\) pair, and the two others have the two negative row signs. Its supercuspidal support is exactly \(\mathrm{GL}_1(\chi_i)\times\mathrm{SO}_5(\delta_i)\). This is not the same support as the global \(\mathbf1[2]\) or \(\eta[2]\) character-pair Levi after localization.

## 2. Common base choices away from the decisive finite places

Here \(\phi_{\psi_v}\) denotes the ordinary parameter obtained by evaluating the second SL₂ on the absolute-value cocharacter. Away from the exceptional signs in §1, choose the Langlands quotient with trivial ordinary enhancement at this parameter.

For clarity, its Arthur character is also trivial in this example, including at ramified or coincident local rows. One can see this using [Hazeltine–Liu–Lo, arXiv:2201.10539](https://arxiv.org/pdf/2201.10539), Definition 9.1, Proposition 9.3 and Theorem 9.5. Each of the two quadratic Arthur rows is \([1/2,-1/2]\), \(l=1\), with no residual circle. Each good-parity tempered cuspidal row from \(\tau'_v\) has length one, \(l=0\), sign \(+\). Order by the nondecreasing row midpoint, with equal-row ordering as necessary; the midpoint of the length-two rows is 0 and that of the tempered \(\theta\otimes S_2\) row is \(1/2\). Conditions (L)(i)–(iii) hold (equal circles, if any, have the same positive sign). The theorem, via the positive-shift argument and its Langlands data formula, yields a nonzero packet member in \(\Pi_{\phi_{\psi_v}}\) with these two GL characters and the indicated tempered part. For these explicit rows, \(Z(\psi)_{\rho,i}\) in Atobe Definition 3.5 is empty: the only possible unequal-length rows on the same line are the earlier length-two rows of midpoint 0 and later length-one tempered rows of midpoint \(1/2\); neither satisfies the reversed-midpoint inequalities of that definition. All characters are thus positive. Coincident quadratic rows do not introduce a new sign. Non-good-parity pairs of \(\tau'_v\), if any, are included by the irreducible induction of Theorem 2.5 and carry no component coordinates.

These base choices are constituents of the *same* global proper Levi induction from the occurring Saito–Kurokawa representation with \(\mathrm{XIa}^*\) only at \(v_1\), and the GL₁ character attached to the pair \(\eta[2]\). Indeed away from \(v_1\) the SO₅ base choice has standard quotient data for \(\phi_{\tau'_v}\oplus \nu^{1/2}\oplus\nu^{-1/2}\). Adding the extra quadratic GL₁ positive character and using exactness and transitivity of induction gives the indicated SO₇ quotient. At \(v_1\) use \(\pi_1\) by §1. At \(v_2\) or \(v_3\) the extra-negative member is deliberately not required to be a constituent of this Levi.

## 3. The complex place invalidates the finite-only obstruction

At the single complex place, \(\eta_\infty=1\). The complex Arthur parameter has a nontrivial angular character \(\xi(z)=z/|z|\) and its inverse (from weight two) together with **two equal** copies of the unipotent \(S_2\) block. The ordinary centralizer of the Arthur parameter is \(\mathbf C^\times\times O_2(\mathbf C)\). The centre of the Sp₆ dual acts by \(-I_2\) on the multiplicity space of \(S_2\), which has determinant \(+1\), hence its quotient does **not** kill the orthogonal component. The local Arthur component group is \(\mathbf Z/2\), and both global generators \(e_2,e_3\) map to its nontrivial element. The first maps into the connected factor.

This component is not merely a formal group of characters. In [Mœglin–Renard, *Paquets d'Arthur des groupes classiques complexes*](https://arxiv.org/pdf/1604.07328), Example 7.12 with \(m=1\) is precisely the dual Sp₄ orbit partition \([2,2]\); its canonical quotient is \(\mathbf Z/2\), and it has two nonzero special unipotent packet members. Theorem 10.1 identifies these with the two Arthur labels. Corollary 6.8 attaches the extra nontrivial angular-character pair by **irreducible induction** from this SO₅ packet, preserving the signs on the unipotent part. Thus on SO₇ at infinity both global sign vectors \((+,+,+)\) and \((+,-,-)\) actually occur. The negative member is still C-algebraic: the two complex special unipotent constituents have the same two infinitesimal-character Weyl orbits given by the parameter \([2,2]\), namely half-integral coordinates \((1/2,1/2)\); the extra weight-two angular line has left/right exponents \(\pm1/2\). No infinity integrality condition excludes the negative member.

Choose the finite tuple with \(\pi_1,\pi_2\) at \(v_1,v_2\) and the base choices elsewhere (including \(v_3\)). Its product is \((-,+,-)\), whereas the required global character is \((-,-,+)\). Their quotient is precisely \((+,-,-)\). Selecting the **negative complex member** supplies this missing vector. The Arthur formula therefore gives a globally occurring *discrete* representation with exactly this finite tuple. The finite tuple D10b in its original formulation **is realizable**, so its claimed finite-only parity counterexample must be retracted. This is not a flaw in D10a: with only one \(S_2\) summand at infinity its residual \(O_1\) sign is killed by the dual centre.

## 4. The corrected all-place cross-Levi obstruction

Add the **positive complex member** as part of the specified target tuple. It is a constituent of the proper Levi choice: the \([2,2]\) positive SO₅ complex constituent is the normalized induction of the positive modulus character \(\chi_{1/2,1/2}\) with the trivial SO₃ representation (Example 7.12 above); induction of the extra angular character gives the desired SO₇ positive member.

Now the pointwise-realizability argument is sound even including the chosen complex place. For every place other than \(v_2\), the single global Saito–Kurokawa core with just the negative member at \(v_1\) and the extra \(\eta\) GL₁ block gives the necessary local constituent. For \(v_2\), use the SO₇ full group packet member with \(\pi_1,\pi_2,\pi_3\) at the three indicated finite places, positive base members at all others and the positive complex member. Its character product is \((-,-,+)(+,-,-)^2=(-,-,+)\), hence it occurs.

No proper global Levi can realize the entire all-place tuple: by global irreducibility and symplecticity of the two-dimensional factor \(R_{\tau'}\), its multiplicity one cannot be put into a hyperbolic GL pair. The only possible global proper cuspidal Levi decompositions have one or both of the quadratic hyperbolic pairs \(\{\mathbf1,\varepsilon\},\{\eta,\eta\varepsilon\}\) on GL₁ factors (a noncuspidal GL₂ factor can be refined to its cuspidal support). At \(v_2\) every such normalized GL₁ factor has real exponent \(\pm1/2\), whereas \(\pi_2\)'s actual supercuspidal support has precisely the unitary GL₁ character \(\chi_2\) and the supercuspidal SO₅ \(\mathrm{Va}^*\). Extra induction factors cannot remove existing GL₁ support or change their real exponents. No proper global Levi thus has the required local support. On the remaining full-group datum the unique discrete Arthur support is \(\psi\) by the standard arithmetic decoder, and the all-place target has sign \((-,+,-)\ne(-,-,+)\). The corrected target is not automorphic.

This makes the phenomenon more precise: the **same finite tuple** is globally realizable when one permits variation at infinity, and becomes impossible when one fixes the wrong infinity member. The distinction between finite refined compatibility and a complete all-place enhanced correspondence is mathematically necessary. The full global classification/stabilization inputs and independent dossier review are still required, and no full-group or Lean completion is asserted here.
