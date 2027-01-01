# Removing the nonreduced endpoint test under the translated-matrix hypothesis

## A conditional reduction for the two split adjoint $E_6$ ends

Write A for [XXVI.A at the specified revision][A]. All uses of that manuscript and its companion papers are conditional. The issue here is the second use of Hypothesis 116.2(2) in [A 79582–79733][end]. At a nearby full point of the smooth semistable branch, does the branch ideal kill the classical bottom module, including its nilpotent layers?

**Answer under the stronger inputs already used to obtain the graph comparison.** Retain the actual simultaneous translated single-matrix maps of [A 70249–70271][single], in the full-image setting of [A 95363–95390][special], and their regular chart, coherence and packet hypotheses specified below. Retain field-valued period support. Then the endpoint proof needs **no additional classical period test on nonreduced coefficients**, even square-zero coefficients. This is a dependency reduction. The translated-matrix maps on unrestricted homology are themselves arithmetic hypotheses on jets. I do not establish them from field-valued data.

The key is that at full image the two extreme weight lines give a single arrow with a fixed outgoing map for every inserted word. Taking ratios before passing to a limit improves the graph filtration to scheme-theoretic graph action. A tangent calculation on the normalized tuple proves the improvement. The bottom edge of the classical spectral sequence then gives the required ideal annihilation. Keeping only the printed *conclusion* about graph factors loses this argument. Section 5 exhibits the loss.

This addresses the first-order test of [Second referee §5][second] and the parity route of [Field restart §5][restart]. It does not prove the full Artin implication in 116.2(2) at arbitrary points, establish the two endpoint comparisons, or give unconditional $F_4$ occurrence.

## 1. Precise inputs and the point of application

Use $H=E_6^{\rm sc}$ on the dual side with fixed abelianization and the prescribed lifts and twists. Work after finite characteristic-zero coefficient extension, completing at a nearby full point as needed. Use $d=[K:\mathbf Q]$, $g=78$, $r=6$, $u=36$, $\ell=3d$, $j_0=18d$. The transverse smooth unrestricted solution germ $Y$ has dimension $s+39d$ in the scalar chart with $s$ shear and $t$ law variables. The semistable branch $Z=Y^a$ has dimension $s-3d$, with ideal $I$ in $Y$ of codimension $42d$. Distinguish the following inputs.

* Retain [A 79485–79580][position], the first clause of [the classical test][end], and the field-valued implication there at the support points used for the dimension bound. Keep the geometric description of the local period loci **on Artin rings** [A 73215–73305][period]. Their geometry does not assert that a given arithmetic homology class lies on them. By the support, Baire, amplitude and duality argument [A 79632–79691][concentration], the nonzero classical homology is a single Cohen–Macaulay module $M$ in degree $j_0$ with sole associated prime the smooth branch. Briefly, each component of dimension at least $s-\ell$ admits generic full points by the independent slot equations. Field support places it in a countable union of bounded de Rham loci, hence in one by Baire and analytic continuation. The end germ of that locus lies in $Z$. Codimension is thus at least $\ell+t$, the length bound for the perfect complex, giving concentration by duality. If the bottom multiplicity is zero, the perfect complex already vanishes near the end.
* Use the points of [A 79711–79725][vary] with unchanged Weil–Deligne pairs, full global image and the local maximal unipotent and strictly positive cocharacter of [A 73307–73364][flags]. Retain relative smoothness, independent slot variation and $f_v>78^2$ there. These points can be taken arbitrarily close to the end on $Z$. No reductivity of the local image is required.
* At these points keep unrestricted scalar coherence, true word readings, scheme support on $Y$ and the actual jet to completion identifications of [A 69663–69716][coh], [70510–70590][pro]. The scalar action on the completion is given by the true solution on the slice, including all inserted words. Use the visible tester $Q$ with its matrix units, weight clearance, global translations and compatibility under enlargement from [A 69717–69926][grid]. Specifically use the single-matrix version [A 70249–70349][singleproof] on actual homology jets, including scalar alignment for nonseparating labels, as required at [A 95379–95390][special]. The maps work simultaneously in the insertion for fixed translation, commute with the indicated corner actions in the bimodule sense, and output the actual scalar trace operators. They may vary with the jet. Concretely, on each actual visible jet $J$ the map for fixed $\delta$ is
$
 B_\delta:\mathrm{Hom}(Q,Q\otimes\mathrm{End}V)\longrightarrow\mathrm{End}(J),\qquad 1\otimes V(h)\longmapsto\tau_V(\delta h).
$
It respects precomposition and postcomposition by tester endomorphisms, with postcomposition acting on the $Q$ factor. Keep the exact visible quotient, packet calculation, scalar-linear spectral sequence and convergence used in [A 95471–95522][packetproof]. We need the Tor calculation on a module with true graph action, not just on simple constituents.
* We use the manuscript's full-image **field** recovery and normalization [A 69932–70026][recover], [70100–70238][graph]. Thus the normalized candidate and true tuples agree at the residue point, the simple-root arrows are invertible, and their normalized values are one. The effective stabilizer is trivial. Working with a sufficient finite tuple is allowed, including words chosen below. The field argument uses only finitely many spanning and open conditions. A nonzero stabilizer would change the arrow calculation.

The new deduction uses neither a comparison of two previously unrelated classical complexes nor an arithmetic lift of a field identity to dual numbers. Its starting identity is the actual jet identity in the third bullet.

## 2. Exact extreme coefficients on the completion

Fix a coefficient place and a minuscule label $V$ of dimension $m$. Write $a,b$ temporarily for the top and bottom lines. Choose the deep regular local letter $h_0$ of [A 69932–69955][recover]. Its eigenvalue groups refine the levels of the strictly positive cocharacter. Thus top and bottom are simple, whether or not intermediate weights repeat. In the aligned diagonal chart put
$$
 f_h=V(r'(h))_{ab},\qquad d_h=V(r(h))_{ab},
$$
for candidate and true local tuples. The functions $f_h$ all have the same adjoint-torus weight $\gamma=\lambda_a-\lambda_b$. Choose an interior weight $\mu$ of $Q$ with $\mu+\gamma$ also available. Select one copy of each line. Write $F_h$ for the arrow of $f_h$ from $\mu$ to $\mu+\gamma$. The normalization lemma identifies the two summands with the same module $N$ and identifies $F_h$ with multiplication by the normalized function. This is where the full root-lattice grid and trivial effective stabilizer matter.

Choose a global translation $\delta$ with nonzero reverse entry $V(R(\delta))_{ba}$ at the point, and a word $w$ with $d_w$ nonzero there. Global density gives the former and the maximal unipotent gives the latter. In the simultaneous single-matrix map insert
$$
 e_a V(h)e_b
$$
by linear extension in words, with polynomial projectors in $h_0$ on either side. Denote the resulting scalar operator by $P_h$. On a finite jet choose Chinese remainder polynomials over a splitting field, congruent to one on the selected eigenvalue and zero on the others to sufficiently high powers. In the aligned candidate chart these are the exact extreme projectors on this jet. One can impose arbitrarily high extra precision. This uses the invariant primary base change of [A 69894–69925][crt]. In particular diagonal eigenvalue functions on the ordered branch are invariant functions there, and a high enough power of their residue differences kills the primary. Only constant linear combinations of words are used in the bimodule map.

**Cancellation on one jet.** In the source $\mu$ and target $\mu$ corner of the insertion, the projected section factors as
$$
 L_\mu\xrightarrow{f_h}L_{\mu+\gamma}
       \xrightarrow{C} L_\mu\otimes\mathrm{End}V .
$$
Here $C$ is the constant inclusion using the matrix unit $E_{ab}$, equivariant since its weight is $\gamma$. Extend by zero on the other summands. By right module linearity and projection on the left the insertion identity gives
$$
                 D F_h=P_h|_\mu,\qquad D=B_\delta(C).
$$
The same $D$ works for all $h$. No compatibility of $D$ across jets is used. The scalar $P_w$ is a unit on this primary by the two nonzero entries. The two individual weight-copy spaces have equal finite dimension by the invertible normalizing arrows and the matrix units for repeated copies, so both $F_w$ and $D$ are invertible. Therefore
$$
                  F_h P_w=F_w P_h . \tag{1}
$$
Indeed $F_h=F_w P_w^{-1}P_h$ and the scalar operators commute. There is no assumption that $B_\delta$ is linear over the candidate's normalized coordinate ring. The common outgoing operator is enough.

**Passage to the limit.** Equation (1) has eliminated the possibly incompatible map. For clarity, project the completed visible module to a fixed actual finite jet. Its image is killed by a power of the scalar maximal ideal. Choose the projector precision high enough both for that candidate jet and for the true tuple modulo this power. On the image of the completion, the scalar readings for the finite word combinations are those of the true representation. Thus $P_h$ there acts as $V(R(\delta))_{ba}d_h$ by the trace of the projected matrix. Cancel the common unit. Since multiplication by a true scalar on the completion commutes with every candidate arrow, this proves on every projection, hence on the completion,
$$
                    F_h d_w=F_w d_h. \tag{2}
$$
Equivalently one may work with the eventual images in [A 70510–70590][pro]. This reasoning does not put a true representation on extra Tor classes of a derived jet. The normalized arrow actions commute with the projections by the tester comparison, and the scalar comparison is needed only on the image for the last substitution.

Take the commutative algebra of normalized functions and scalar operators acting on $N$. It is finite over the complete scalar ring by coherence, since it lies in the endomorphisms of a finite module. Work on local Artin quotients, separating primaries if necessary. At every residual point the field graph identification applies. In particular $F_w$ acts by a unit there, so it is invertible in the finite local action algebra. Equation (2) identifies all top-bottom coefficients up to **one unit** in this algebra, including nilpotents. Only finitely many $h$ are needed in the next step.

## 3. The normalized graph has no infinitesimal discrepancy

We give the matrix argument because equality of traces of local words would be insufficient.

Choose $m$ words $u_i$ for which $V(r(u_i))e_b$ form a basis, and $m$ words $v_j$ for which $e_a^* V(r(v_j))$ form a dual-space basis at the field point. Here $e_b$ denotes a vector and $e_a^*$ a covector. The two spanning statements follow from the maximal unipotent, since the lowest vector generates under the positive root operators, and likewise in the dual. Use (2) on $v_j u_i$ and $v_j h u_i$ for each tuple generator $h$. In matrix notation over each Artin quotient,
$$
 D'C'=\lambda DC,\qquad D'V(r'(h))C'=\lambda D V(r(h))C ,
$$
where the letters $D,C$ now denote the row and column bases, primes denote the candidate, and $\lambda$ is a unit. The first equality makes the primed matrices invertible. The second shows that $C'C^{-1}$ intertwines the two systems in $V$. Nothing here requires the local representation to be irreducible.

Now use induction through the powers of the maximal ideal of the Artin quotient. Suppose the normalized tuples already agree modulo degree $j\ge1$. Then $C'C^{-1}$ is the identity there by construction. Modulo degree $j+1$ write it as $1+X$, with $X$ in the square-zero layer tensored with $\mathrm{End}V$. Write $r'(h)r(h)^{-1}=1+\Delta_h$ on this layer. The abelianization is fixed, so $\Delta_h$ lies in the derived Lie algebra. With bars denoting residue matrices,
$$
    dV(\Delta_h)=X-\mathrm{Ad}(V(\bar r(h)))X .
$$
In characteristic zero the minuscule differential is injective on $\mathfrak e_6$ and has an $H$-equivariant left inverse on $\mathrm{End}V$ by complete reducibility. One may use the trace pairing, nondegenerate on the simple Lie algebra in a nontrivial representation. For a product, take the family of labels detecting the simple factors and a simultaneous left inverse. Applying this retraction gives
$$
                  \Delta_h=Y-\mathrm{Ad}(\bar r(h))Y
$$
with the **same** $Y$ for every generator. Both values of $h_0$ are diagonal, so the left side is toral there and the right side lies in the root spaces. Regularity puts $Y$ in the Cartan. For each simple-root normalizing function $c_i$ the difference is now $\alpha_i(Y)c_i$ at the residue point. Both normalized values are one, hence all $\alpha_i(Y)=0$. This forces $Y=0$ and advances the induction. Fixed central data and characteristic zero remove any infinitesimal central ambiguity.

It follows by separatedness that the graph ideal itself kills the completed normalized module, in every visible degree. In particular no semisimplicity of the coefficient module follows or is needed. The extra conclusion over [A 70204–70229][graph] is the replacement of a power of the graph ideal by its first power. The proof was for the single-matrix version. It does not require piecing together unrelated contractions for different $h$.

## 4. Bottom edge and arithmetic support

Let $A_Y$ now denote the completed unrestricted scalar solution ring at one of the indicated full points of $Z$, and $N_i$ the normalized coefficient in visible homology degree $i$. Use the full packet identification on a graph module from [A 95492–95522][packetproof]. Since the whole module is now on the graph, the spectral sequence of [A 71840–71897][ss] has
$$
 E^2_{j,i}=F_j(\widehat M_i)\Longrightarrow
          \widehat H^{\rm cl}_{i+j},\qquad
 F_0(\widehat M_i)=N_i/I N_i,\qquad F_j=0\quad(j<0).
$$
Here $\widehat M_i$ denotes unrestricted visible homology. The formula for $F_0$ is ordinary tensor in the framed Tor formula [A 71965–72025][tor], after trivializing the line. The ideal is pulled back from the local semistable equations with the prescribed twists. For several places take their sum. The transverse period calculation in the endpoint proof identifies this with $I$. The equalities are scalar-linear. Vanishing of $N_i$ kills the entire corresponding row.

Take the smallest $i$ with $N_i\ne0$. If there is none the abutment vanishes. Otherwise $N_i/I N_i\ne0$ by Nakayama. In the homological hyperhomology sequence the corner $(0,i)$ has no outgoing differential and a possible incoming differential on page $r\ge2$ would start at $(r,i-r+1)$, below the lowest row. It is the only term of its total degree. Consequently $i=j_0$ by concentration and
$$
                    \widehat M\simeq N_{j_0}/I N_{j_0}.
$$
There is no passage from annihilation of associated graded pieces to annihilation of a filtered extension. The *entire lowest row* was calculated before taking the edge. Equivalently, for this step only the bottom graph action and vanishing below it are needed.

Faithfully flat completion descends $IM=0$ at these points. A nonzero $IM$ at the end would have the branch prime as its only associated prime, since it is a submodule of $M$. It would therefore have support throughout the branch on shrinking, contradicting the arbitrarily close points just used. Thus the ideal annihilates $M$ also at the end, as in [A 79692–79710][thickness]. Cohen–Macaulayness on the smooth branch gives local freeness. In particular for a faithful bottom tensor $M\otimes B$ one has $IB=0$, including the square-zero normal quotients of dimension at most $42d$ in [Second referee §5][second]. This conclusion is stronger at the indicated stalks than testing just those quotients.

No classical Artin support was used to get $F_0$. The Tor theorem requires the local **geometric** semistable quotient and packet comparison. Its hypotheses must hold before taking the edge. An argument establishing that packet comparison only for coefficient modules already known to be de Rham would be circular. In [A 71965–72025][tor] the family is over the unrestricted frame, and the test takes Tor with the period locus even when the family already factors through that locus.

## 5. Falsification tests

**A filtration is insufficient even with the correct Tor calculation on factors.** Put $A_0=E[[x]]$ over a characteristic-zero field, with true period equation $x=0$. Use the candidate coordinate $t$ on
$$
 N=A_0[\epsilon]/\epsilon^2,\qquad t=x+\epsilon .
$$
The two free rank-one factors for the $\epsilon$ filtration are on the true graph $t=x$. Let the operation be the two-term Koszul test for $t$. It is exactly the period Tor functor on either graph factor, with natural long exact sequences. On $N$ multiplication by $t$ has determinant $x^2$, so only degree zero survives, giving $A_0/(x^2)$. Its bottom tensor on the dual numbers is faithful and $x$ acts nontrivially. Even all field points see the right reduced graph. Adding smooth parameters and independent regular equations preserves the defect. Thus a spectral sequence with the printed filtration-level conclusion alone cannot justify the edge calculation above.

**Local characters are insufficient.** Over the dual numbers take the free tuple in $\mathrm{SL}_2$ consisting of $\mathrm{diag}(2,1/2)$, the upper unitriangular matrix of entry one, and the upper unitriangular matrix of entry $x$. Replace the last entry by $x+\epsilon$. Every local word has the same characteristic polynomial. The first two matrices normalize the torus and the simple-root coordinate, so the two normalized tuples differ. Taking the second word as $w$ in (2) gives $F_w=d_w=1$. With a global reverse entry, (2) for the third word would imply $x+\epsilon=x$. This example tests exactly what the simultaneous translated map adds. It is not a defective automorphic patch.

**Why simultaneous and on jets matter.** Allowing a different outgoing map for each word destroys cancellation. Even in dimension one the two target equations $D_w=1$ and $D_h(1+\epsilon)=1$ can be solved separately, while no common operator solves both. On residue fields the discrepancy disappears. A map only on classical field fibers, or a statement that all scalars act by commuting law functions, supplies no such common operator on the jets.

## 6. Dependency ledger and scope

1. **Still arithmetic.** The perfect algebraic and sign level models, whole-lattice shear, law and slot readings, ordinary and passive comparisons, unrestricted coherence and actual jet actions are retained. The level argument [A 95363–95469][speciallong] treats the listed profiles. For the additional dense symplectic endpoint one needs the corresponding application with its minuscule embedding and classical multiplicity polynomial verified, as specified in [Field restart][restart]. The normalized algebraic bottom must be recovered at each end. The two profiles with no zero-monodromy passive primes avoid a parity loss from the Weyl order.
2. **Field-valued periods remain.** At general full field points of the large components used before concentration one does not yet have the selected local geometry. Keep the field part of [A 95535–95603][art]. If using [A 73366–73513][faith] and [95604–95642][integral], one still needs the finite translated inertia comparison for the twist on those specialized tests, with depth control. [A 97528–97548][words] separates the word-reading assertion under its own probe assumptions from this twisted insertion. The companion XXVI inertia detection invoked there detects periods *given* suitable functions. Scalar readings by themselves do not imply membership. The reduction above avoids needing this separate classical inertia comparison at nonreduced bottom specializations. It does not bound integral precision for the comparisons retained.
3. **Graph and coefficient operations remain.** At the special nearby points use exactly the stronger translated-matrix route of [A 95379–95390][special] and [95471–95522][packetproof], including the full tester and nonseparating provision, the descended spectral sequence, central compatibility, sign-period calculation and the multiplicity-one Tor functor for general graph coefficients. The weaker abstract filtration in 116.2(3) alone will not do. In particular the reduction is not a deduction from tangent dimensions of $Y$ and $Z$. The tangent injectivity used in §3 concerns the difference between two tuples *after* exact translated insertions.
4. **Global transport remains.** For a comparison of the two ends via a common full vertex keep the prepared-field, size, path, ordinary switch, signed rank and linkage inputs of [A 79783–79864][sticks]. In the indicated route to the classical comparison [A 79899–79925][sim], after the replacement in §§2–4 only field-valued classical period support is required for the endpoint argument. Full-vertex or other uses of Artin data elsewhere are unchanged.

With these hypotheses on the two-edge diagram, the endpoint proof recovers the classical multiplicities from the common normalized rank. Under the additional conditional trace and folding results of [Second referee §§2–4][second], oddness of the dense symplectic count therefore gives oddness of the folded count over the comparison field, and quadratic descent preserves parity. This implication does not establish the remaining arithmetic hypotheses on any proposed field. The useful change is that the nonreduced classical support comparison can be removed from their list when the simultaneous local test is retained.

[second]: https://github.com/jawest/langlands-atg/blob/ddf06fcea9962ff20d576e5cd181be330c58afff/research/reductive-reciprocity/FIELD-CUT-F4-SECOND-REFEREE.md
[restart]: https://github.com/jawest/langlands-atg/blob/ddf06fcea9962ff20d576e5cd181be330c58afff/research/reductive-reciprocity/FIELD-CUT-F4-FIELD-RESTART.md
[A]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex
[speciallong]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L95363-L95469
[end]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L79582-L79733
[position]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L79485-L79580
[period]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L73215-L73305
[concentration]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L79632-L79691
[vary]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L79711-L79725
[flags]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L73307-L73364
[coh]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L69663-L69716
[pro]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L70510-L70590
[grid]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L69717-L69926
[single]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L70249-L70271
[singleproof]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L70249-L70349
[special]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L95363-L95390
[packetproof]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L95471-L95522
[recover]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L69932-L70026
[graph]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L70100-L70238
[crt]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L69894-L69925
[ss]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L71840-L71897
[tor]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L71965-L72025
[thickness]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L79692-L79710
[faith]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L73366-L73513
[integral]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L95604-L95642
[words]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L97528-L97548
[sticks]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L79783-L79864
[art]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L95535-L95603
[sim]: https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L79899-L79925
