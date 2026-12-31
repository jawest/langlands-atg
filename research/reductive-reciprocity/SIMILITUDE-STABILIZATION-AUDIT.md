# What GSp₄ and odd SO actually share in stabilization

**Source audit, not a closure claim.** Read alongside [the GSp₄ draft, §11](https://github.com/jawest/langlands-atg/blob/c2420725621f62c827449682a92044121074adad/research/reductive-reciprocity/GSP4-FULL-CLOSURE.md) and [the odd SO draft, §2.3](https://github.com/jawest/langlands-atg/blob/cdd4a078721e9f616d3da2536688b875dd0fe770/research/reductive-reciprocity/SPLIT-ODD-SO-ARTHUR-CLOSURE.md). The same **general** stabilization result can serve both. The specialized twisted spaces are **not** the same even in rank two. In particular, replace the assertion in GSp₄ §11.3 that only twisted GL₄ is needed.

## The missing coordinate

For $\mathrm{PGSp}_4\simeq\mathrm{SO}_5$ the standard twisted linear datum uses $g\mapsto J\,{}^tg^{-1}J^{-1}=\theta_0(g)$ on $\mathrm{GL}_4$. For $\mathrm{GSp}_4\simeq\mathrm{GSpin}_5$, [Gee–Taïbi, pp. 6–8](https://www.ma.imperial.ac.uk/~tsg/Index_files/GSp4Arthur.pdf#page=8) instead use
$$
 \Gamma=\mathrm{GL}_4\times\mathbf G_m,\qquad
 \theta(g,x)=(\theta_0(g),x\det g).
$$
Here $J$ is alternating antidiagonal. The datum is split with a rational pinned involution: $\det\theta_0(g)=\det(g)^{-1}$, so the second application cancels the determinant. The involution preserves the standard hyperspecial subgroup and acts with finite order on the centre. The twisting character of the twisted space can be trivial: the variable multiplier is carried by the **representation** on the second factor.

Indeed precomposing $\Pi\boxtimes\chi$ with $\theta$ gives $(\Pi^\vee\otimes(\chi\circ\det))\boxtimes\chi$ by contragredience. Thus the fixed-point condition is essential self-duality with multiplier $\chi$, not ordinary self-duality. This only tests invariance; the endoscopic sign and packet selection are separate. [Theorem 4.3.3](https://www.ma.imperial.ac.uk/~tsg/Index_files/GSp4Arthur.pdf#page=30) invokes stabilization for the twisted space, and [Theorem 7.4.1](https://www.ma.imperial.ac.uk/~tsg/Index_files/GSp4Arthur.pdf#page=40) sums over the full character range, not just squares.

**An integral obstruction to deleting the extra coordinate.** On the character lattice of the abelianization take $d=\det$ and $e=x$ in additive notation. Then
$$
 \theta^* d=-d,\quad\theta^*e=e+d,\qquad
 X^+=\mathbf Z(d+2e),\quad X^-=\mathbf Z d.
$$
The two eigenlattices span an index-two sublattice. For $\theta_0\times 1$ they span the whole lattice. Hence not even an integral change of coordinates on the abelianization disentangles this action. The tempting map $(g,x)\mapsto(g,x^2\det g)$ intertwines the actions, but has kernel $\mu_2$ and image on field points characterized by $y/\det g$ being a square. Already $(1,\varpi)$ is missed over a local field. On the character side a square root of $\chi$ does allow untwisting, but a character with a real sign component cannot be a square (evaluate at the local $-1$). A choice of unramified square roots at individual good places gives no global square root.

## A dependency check that works for both

1. **Weighted identity at the hyperspecial unit.** [Waldspurger, stabilization II §4.4, p. 100](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIIfinal.pdf#page=100) needs the identity for twisted Levi spaces in good position and elliptic unramified endoscopic data of those Levis. It cites Theorem 3.8 of **[15]** for strongly regular support and then removes the support restriction by germs. The [bibliography, p. 105](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIIfinal.pdf#page=105) identifies [15] as *À propos du lemme fondamental pondéré tordu*, Math. Ann. **343** (2009), 103–174, [DOI](https://doi.org/10.1007/s00208-008-0267-7). Use this cross-reference rather than the draft’s Astérisque entry or an ambiguous year key.
2. **Ordinary versus nonstandard.** [Halleck-Dubé §1.14](https://arxiv.org/pdf/2611.26750#page=15) explicitly claims the implication from the two equal-characteristic Lie algebra results to general twisted stabilization. [Waldspurger’s change-of-characteristic paper §§8.6–8.7](https://www.numdam.org/article/AIF_2009__59_5_1753_0.pdf#page=65) distinguishes two steps. Section 8.7 states the ordinary weighted identity equivalence. For a nonstandard pair the useful input is §8.6: each stable function is pulled back from the residue-data model. To reproduce the comparison directly one must identify the two matching maps on the models, the images of matching regular pairs, the measures and the root-lattice index factor in HD §17. Invoking §8.7 twice without this identification is not an independent derivation of the nonstandard comparison.
3. **Unweighted transfer for the entire spherical Hecke algebra.** [Mœglin–Waldspurger X §5.5](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationXfinal.pdf#page=78) also uses this different assertion to separate spectral data. The distinguished extension acts trivially on the spherical line. See [Lemaire–Mœglin–Waldspurger, especially §§2.1, 2.6](https://webusers.imj-prg.fr/~jean-loup.waldspurger/LFT%2820%29.pdf#page=9) and [Lemaire–Waldspurger](https://webusers.imj-prg.fr/~jean-loup.waldspurger/LW-13012016.pdf#page=1). The split groups, rational twisting elements and finite action on the centre above meet the basic group hypotheses. This is not a proof of the weighted lemma for arbitrary spherical functions, nor does one need to claim that stronger assertion here.
4. **Global application.** For each fixed global datum enlarge the auxiliary set of places to include small residue characteristics and ramification, as in HD §1.14. Outside it one has the required hyperspecial data. Inside it one needs local transfer and the specified local character comparisons, not a large-characteristic calculation at a dyadic place. Apply [X §8.1](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationXfinal.pdf#page=106) to the actual twisted datum for each application. [Atobe et al., introduction](https://arxiv.org/pdf/2410.13504) addresses other dependencies of Arthur's classification. This does not turn Arthur's odd SO theorem alone into the similitude theorem.

**Verdict.** The determinant correction is a repair to the *application*, not evidence against Gee–Taïbi. Assuming the general stabilization implication asserted in HD §1.14 together with the other named inputs, it does not call for a new similitude-specific weighted lemma. For independent review prioritize the nonstandard transfer comparison above and the packet hypotheses used after stabilization. This note has not checked the proofs of the underlying preprints, the rest of either closure dossier, or a Lean deduction.

## A published low-rank shortcut worth checking first

[Whitehouse, Astérisque 302 (2005), Theorem 1.1 and table on p. 294](https://numdam.org/item/AST_2005__302__291_0.pdf#page=5) proves the twisted weighted fundamental lemma for the **four proper pairs** below in characteristic zero and odd residue characteristic. For this global application one can omit the places over 2 and 3, so the temporary larger residue-field bound in the proof outline is immaterial. [Section 2.4](https://numdam.org/item/AST_2005__302__291_0.pdf#page=9) has the determinant-coupled automorphism above and the integral hyperspecial subgroup. This is a much closer match than the bare twisted GL₄ problem.

| GL₄ blocks (retain the extra GL₁) | Elliptic unramified endoscopic group of the twisted Levi | Relative weight dimension |
|---|---|---:|
| 2+2 | GL₂ × GL₁ | 1 |
| 1+2+1 | GL₂ × GL₁ | 1 |
| 1+2+1 | $\mathrm{Res}_{E/F}\mathbf G_m\times\mathbf G_m$, unramified quadratic $E/F$ | 1 |
| 1+1+1+1 | three split GL₁ factors | 2 |

**Cross-check of the indexing.** Pinned reversal fixes exactly the palindromic ordered compositions of 4. Apart from the whole group these are the three block lists above. In dual central coordinates the action on a Levi with $r$ blocks is
$$
 (z_1,\ldots,z_r;t)\longmapsto (t/z_r,\ldots,t/z_1;t).
$$
Thus every opposite pair has product $t$ on the fixed torus. For even $r$, choose $t$ and one coordinate per pair freely; for odd $r$, choose the middle coordinate instead of $t$, which is its square. The fixed centres are connected. The full fixed centre is $(z;z^2)$, and subtracting its dimension gives $\lfloor r/2\rfloor$. In particular it is the *same* one-dimensional weight space for the two middle-block endoscopes, not two independent weight coordinates. The list of endoscopes itself uses Whitehouse §3, not just dimension counting.

**What matches and what still needs checking.** [Whitehouse’s appendix, pp. 434–435](https://numdam.org/item/AST_2005__302__291_0.pdf#page=145) uses strongly regular classes, the hyperspecial unit and the transfer factor normalized at the Levi hyperspecial. Those are precisely the support and test-function scope to compare *before* the germ extension in [II §§4.3–4.4](https://webusers.imj-prg.fr/~jean-loup.waldspurger/stabilisationIIfinal.pdf#page=100). No arbitrary weighted spherical function theorem is needed for that comparison. The whole-group case has no proper weight and requires ordinary twisted transfer. Before invoking the shortcut:

* Match the two coefficient and transfer-factor conventions term by term, including auxiliary data, centralizer components and the quadratic torus. Match the measure transported on the relative real vector spaces in II §4.3, not only the compact-open group volumes. Equal dimensions do **not** check covolumes.
* Check the connected stable terms and the other twisted data used recursively by stabilization and by Arthur’s classification. The four pairs are for this particular ambient space. They do **not** by themselves supply the bare GL₄ application for SO₅, much less arbitrary odd SO.

Consequently the low-rank alternative deserves its own short comparison. Even a successful match would only discharge this local input, not the global arithmetic theorem.
