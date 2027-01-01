# Definite odd special orthogonal groups, from packet signs to arithmetic blocks

*A referee report on [Theorem B and its applications](https://github.com/jawest/langlands-atg/blob/521a31c4525c94e1cb613a18cea5f84637ff4d84/research/reductive-reciprocity/FIELD-CUT-ODD-SO.md#L82-L165), with a nonparallel construction over $\mathbf Q(\sqrt3)$.*

## Conclusion

I find the occurrence test, the individual multiplicity one assertion and the all-level exclusion correct on the stated theorem inputs. Three qualifications matter.

1. The compact label requires restriction of a **lifted** character before passage to a central quotient. A single real central character can be nontrivial. At finite places one must first ensure that the bounded packets in the multiplicity-freeness theorem suffice.
2. Even without the stipulated GL correspondence, published results give the complete classification by automorphic blocks and actual local members, and attach polarized **semisimple** geometric blocks at every coefficient prime with full Frobenius-semisimple Weil–Deligne comparison. Below I give the coefficient-place argument. This does not supply irreducibility at an arbitrary fixed prime or automorphy of arbitrary geometric input.
3. In this compact problem one can even dispense with the signed-square clause of the GL hypothesis if one retains reciprocal cuspidality and the requisite regular infinity comparison. The real parameters detect the type. I also check the signed-square normalization independently.

The results here take Arthur's and Taïbi's published classification theorems as inputs, with their trace-formula and stabilization dependencies. This is a check of application, not an independent verification of those foundations. No arithmetic tensor curve manuscript enters. The [JEMS publication record](https://ems.press/journals/jems/articles/15922) gives O. Taïbi, JEMS **21** (2019), 839–871, DOI 10.4171/JEMS/852. I checked the publication scope there and the detailed statements in the [open text](https://arxiv.org/pdf/1510.08395) (also [author copy](https://otaibi.perso.math.cnrs.fr/cpctmult.pdf)). I could not collate the paywalled typesetting. Page references to open texts use their own numbering.

## 1. The form and the spectral assertion

**[Lines 84–88](https://github.com/jawest/langlands-atg/blob/521a31c4525c94e1cb613a18cea5f84637ff4d84/research/reductive-reciprocity/FIELD-CUT-ODD-SO.md#L84-L88).** Let $F$ be totally real, $r=[F:\mathbf Q]$, $n\ge1$. Fix the determinant of a split form of dimension $2n+1$ with $n$ negative signs. Scaling achieves this locally and globally without changing SO. At a real place use $b=0$ negatives for $n$ even and $b=2n+1$ for $n$ odd. The Hasse ratio is
$$
 (-1)^{\binom b2-\binom n2}=(-1)^{n(n+1)/2}.
$$
At finite places require the split form. Existence is equivalent to $rn(n+1)/2$ even by the quadratic form existence theorem (O'Meara, *Introduction to Quadratic Forms*, 72:1). Odd dimension fixes the split class for given determinant. For $F=\mathbf Q(\sqrt3)$ the sum of squares works. Its unimodular odd-place reduction has maximal Witt index and lifts, and after determinant adjustment the unique dyadic place is forced by reciprocity. Over $\mathbf Q$ this also works for $n=3$. Using a positive definite form without the determinant adjustment in the Hasse calculation would be unsafe.

**[Lines 90–118](https://github.com/jawest/langlands-atg/blob/521a31c4525c94e1cb613a18cea5f84637ff4d84/research/reductive-reciprocity/FIELD-CUT-ODD-SO.md#L90-L118).** Write $S_d=\mathrm{Sym}^{d-1}\mathbf C^2$. On the automorphic side take distinct unordered pairs $(\pi_i,d_i)$ of unitary self-dual cusps on $\mathrm{GL}_{N_i}(\mathbf A_F)$ and positive integers with $\sum N_i d_i=2n$. The type of $\pi_i$ is $(-1)^{d_i}$, with $+$ orthogonal. Indeed $S_d$ has symmetry $(-1)^{d-1}$ and the standard dual representation is symplectic. See [Arthur, *The Endoscopic Classification of Representations*, §§1.3–1.5, Theorems 1.4.1–2](https://doi.org/10.1090/coll/061) and [Taïbi §§2.2–2.6](https://arxiv.org/pdf/1510.08395#page=5), especially the local factorization just before §3. Require at every real $v$ that the infinitesimal coordinates of the $\pi_i$ expanded by all shifts $(d_i-1)/2-j$, $0\le j<d_i$, give precisely
$$
 \{\pm x_1,\ldots,\pm x_n\},\qquad
 x_1>\cdots>x_n>0,\qquad x_j\in\tfrac12+\mathbf Z
$$
with no repetition. The compact highest weight is $x-\rho_B$, $\rho_{B,j}=n+1/2-j$. Every dominant integral SO weight gives such coordinates, including weights on chamber walls before the $\rho$ shift.

Apply [Taïbi, Theorem 4.0.1, (9), p. 27](https://arxiv.org/pdf/1510.08395#page=27) with $S$ all real places. The group is quasi-split elsewhere, admits discrete series at $S$, and all infinitesimal characters in question are algebraic regular. The theorem supplies Adams–Johnson parameters there. [Remark 4.0.2(1)–(2), p. 30](https://arxiv.org/pdf/1510.08395#page=30) explicitly addresses the trace formulation and the full compact-at-infinity case. There is no outer-orbit ambiguity here. Compactness at a real place precludes an $F$-split torus of positive dimension, hence proper rational parabolics. The quotient is compact and every summand is cuspidal.

For each finite place use **actual** members of the split packet of $\psi_v=\oplus_i\phi_{\pi_i,v}\boxtimes S_{d_i}$, spherical almost everywhere. With the maps and signs proved below, each such tensor occurs once if and only if, for each $i$,
$$
 \prod_{v<\infty}\eta_v(d_ve_i)
 \prod_{v\mid\infty}\prod_{j\in W_i(v)}(-1)^{n+1-j}
 =\prod_{k\ne i}\epsilon(1/2,\pi_i\times\pi_k)^{\min(d_i,d_k)}. \tag{1}
$$
Here $W_i(v)$ records the positions of all positive expanded coordinates from block $i$. This is a theorem on the cited automorphic inputs alone. The following details establish why the multiset formula gives this precise assertion.

## 2. The local and global signs

**[Line 130](https://github.com/jawest/langlands-atg/blob/521a31c4525c94e1cb613a18cea5f84637ff4d84/research/reductive-reciprocity/FIELD-CUT-ODD-SO.md#L128-L130).** Add [Taïbi §3.1.1, p. 12](https://arxiv.org/pdf/1510.08395#page=12) to the citation. In the ordered anisotropic torus the unique class yielding the compact inner form is $((-1)^{n+1-j})_j$, with central value $(-1)^{n(n+1)/2}$. [§3.2.2 and Remark 3.2.4, pp. 19–20](https://arxiv.org/pdf/1510.08395#page=19) align the holomorphic infinitesimal element with the ordered discrete parameter and restrict the character along the centralizer inclusion. Compact signature leaves a single inducing class. This works for nontrivial Arthur factors for a concrete reason. In the standard representation the infinitesimal element has simple eigenlines, paired by the symplectic form at opposite weights. The element $e_i$ acting by minus on the entire block acts by minus on precisely the pairs indexed by $W_i(v)$. Evaluating the lifted discrete character gives the product in (1). There is no choice of one representative position per string.

For example, $\mathbf1[2n]$ gives the trivial compact representation and uses **every** position. For rank three a bottom $[4]$ uses positions 2 and 3 and gives $-$, while a top $I_{11}[3]$ filling all three gives $+$, where $I_m$ denotes induction from the angular character of exponent $m$ on $\mathbf C^\times$. In rank one over a real quadratic field either real central value is $-$, so quotienting separately at infinity would already destroy the label. The product kills the center by the Hasse condition.

**[Lines 132–137](https://github.com/jawest/langlands-atg/blob/521a31c4525c94e1cb613a18cea5f84637ff4d84/research/reductive-reciprocity/FIELD-CUT-ODD-SO.md#L132-L137) and [the localization map](https://github.com/jawest/langlands-atg/blob/521a31c4525c94e1cb613a18cea5f84637ff4d84/research/reductive-reciprocity/FIELD-CUT-ODD-SO.md#L39-L44).** Count irreducible types $\tau$ of the whole Weil–Deligne group times the Arthur $\mathrm{SL}_2$. Write $m_{i\tau}$ for their multiplicities in the local blocks. The multiplicity spaces for symplectic types are orthogonal. Orthogonal types and non-self-dual pairs have connected symplectic and general linear centralizers respectively. Thus the determinant on each orthogonal space gives
$$
 A_v=\bigoplus_{\tau\ {\rm symplectic}}\mathbf F_2 a_\tau,\quad
 d_ve_i=\sum_{\tau\ {\rm symplectic}}(m_{i\tau}\bmod2)a_\tau,\quad
 z_v=\sum_i d_ve_i.
$$
This also proves uniqueness up to symplectic conjugacy by isometry of the corresponding multiplicity forms. Use $C_v=A_v/\langle z_v\rangle$. Dividing $|A_v|$ by two blindly fails for $z_v=0$.

In Arthur's Whittaker normalization, §2.2, Theorem 2.2.1(b), cf. [Taïbi §2.5, identity (2)](https://arxiv.org/pdf/1510.08395#page=9), the transfer distribution $D_s$ has coefficients $\eta_\sigma(s_\psi s)$ on packet characters, with $s_\psi$ the central minus of the Arthur factor mapped into $C_v$. Orthogonality gives
$$
 |C_v|^{-1}\sum_{s\in C_v}\eta(s_\psi s)D_s
 =\sum_{\sigma:\eta_\sigma=\eta}\Theta_\sigma .
$$
Use the split transfer factors and the same Whittaker convention throughout. The inverted sum may vanish or have several terms.

A dyadic normalization test is $\chi\boxtimes S_{2,D}\boxtimes S_{1,A}\oplus\mathbf1\boxtimes S_{1,D}\boxtimes S_{4,A}$ over $\mathbf Q_2$ for a ramified quadratic $\chi$ (e.g. attached to $\mathbf Q_2(i)$). Both types are symplectic. Here $z_v=(1,1)$ and $s_\psi=(0,1)$ gives the nonidentity $u$ in $C_v$. The negative label gives $(D_u-D_1)/2$. Omitting $s_\psi$ negates this distribution. This is a local character-identity test, with no globalization assumption.

[Xu, Canad. J. Math., Corollary 8.10 through Theorem 8.12, p. 946](https://www.cambridge.org/core/services/aop-cambridge-core/content/view/2D224C8D6157AB85FABE0C31BF515148/S0008414X00010786a.pdf/on-moeglins-parametrization-of-arthur-packets-for-p-adic-quasisplit-sp-n-and-son.pdf#page=57), [open text §§1–2, 8](https://arxiv.org/pdf/1507.08024), gives multiplicity freeness of the **sum** over labels in Whittaker parametrization. For odd SO the auxiliary outer group is trivial. The field is $p$-adic of characteristic zero with no exclusion of $p=2$. Do not use the uncorrected Mœglin labels. Also, a priori global localization can give extended, unbounded parameters in Taïbi §2.5. The boundedness argument in §4 below, or stipulated temperedness, puts us inside Xu's ordinary domain. At unramified places use Arthur Lemma 7.3.4 and Proposition 7.4.1 for the spherical choice with trivial character and the associated packet inclusion. No bijection onto a character group is required.

**[Line 139](https://github.com/jawest/langlands-atg/blob/521a31c4525c94e1cb613a18cea5f84637ff4d84/research/reductive-reciprocity/FIELD-CUT-ODD-SO.md#L139).** In Arthur §1.5, pp. 47–48, (1.5.6), compute the adjoint action as $\mathfrak{sp}(V)=\mathrm{Sym}^2 V$. The within-block terms have trivial sign action. Each cross term has the product of the two sign characters and $S_{d_i}\otimes S_{d_k}$ has exactly $\min(d_i,d_k)$ irreducible summands, each once. Same-type GL pairs have root number $+1$ by Arthur Theorem **1.5.3**. Thus including them in the product changes nothing. This proves the exponent and the right side of (1), cf. [Chenevier–Renard, p. 45, (3.10)](https://arxiv.org/pdf/1207.0724#page=45) for the calculation in level one. Local additive character changes cancel globally by the determinant product formula. Each pair occurs twice in the central product and the self-dual global signs square to one. Consequently the equations descend together and one is redundant. The compact singleton and Xu remove all within-packet repetition. Distinct global data cannot yield the same tensor, as checked next.

## 3. Arithmetic normalization and recovery

**[Lines 13–25](https://github.com/jawest/langlands-atg/blob/521a31c4525c94e1cb613a18cea5f84637ff4d84/research/reductive-reciprocity/FIELD-CUT-ODD-SO.md#L13-L25), [90–105](https://github.com/jawest/langlands-atg/blob/521a31c4525c94e1cb613a18cea5f84637ff4d84/research/reductive-reciprocity/FIELD-CUT-ODD-SO.md#L90-L105), [118–126](https://github.com/jawest/langlands-atg/blob/521a31c4525c94e1cb613a18cea5f84637ff4d84/research/reductive-reciprocity/FIELD-CUT-ODD-SO.md#L118-L126).** Fix $\overline{\mathbf Q}_\ell\simeq\mathbf C$, geometric Frobenius, $t=\epsilon_\ell^{-1}$ so $t(\mathrm{Frob}_v)=q_v$ away from $\ell$, and $\nu=|\cdot|$ on determinants. Suppress $i$, put $w=2-d$ and $A=\pi\nu^{-w/2}$. Removing any one string shift shows that the real coordinates of $\pi$ belong to $d/2+\mathbf Z$. They are distinct since equal entries would repeat after expansion. At a real place boundedness of the Weil part follows from the Adams–Johnson assertion. Its conjugate coordinates have the same integrality, and the twist makes both integral. Thus $A$ is L-algebraic. Conversely the same coordinate test on geometric blocks ensures regularity. There is no hidden need to assume regularity before applying the test.

The following are **stipulations**, read at [constantterm/gln, 9924a35](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451). This is a mathematical reading of declarations, not a certification of Lean proofs.

* [Challenge, 19484–19517](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L19484-L19517), [22460–22477](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L22460-L22477) and [24777–24824](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L24777-L24824) give the geometric semisimple correspondence, summands, twists and existence in the stated use. On one cusp the unitarizing twist is $+\frac w2$. The embedding data are $(w-2b,-w/2)$ for weights $b$, and the trace at real conjugation is $i^w$ times the trace of $j$. Hence the real unitary coordinate is $(w-2b)/2$. A zero coordinate needs the trace to distinguish the two lines. Nonzero opposite angular weights give $I_m$, $m>0$, with $j^2=(-1)^m$. See also [finite comparison](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L24663-L24665) and [WeilDeligne, 93–101](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/WeilDeligne/Statement.lean#L93-L101). Keep monodromy, including at $v\mid\ell$.
* [Challenge, 21812–21828](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L21812-L21828) uses inverse cyclotomic power for the Tate multiplier. [Squares, 25236–25248](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L25236-L25248) and [Lifts, 33–54](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Lifts/Statement.lean#L33-L54) require a unitary-normalized $Y_0$ with $\mathrm{IsTwist}(-a)\,Y_0\,(Y\,e)$ and pole index zero for $Y_0$. Apply this to **$A$** with $a=w$. A perfect form into $t^w$ gives $A^\vee=A\nu^w$ by duality, so $\pi=A\nu^{w/2}$ is self-dual and unitary by the central character. The $e$ square of $A$ equals the $e$ square of $\pi$ times $\nu^{-w}$. Thus $Y_0$ is the square of $\pi$, zero is the unitary pole at classical $s=1$, and the form has transpose sign $e$, positive for symmetric and negative for exterior. [Transfers, 43–49](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Transfers/Statement.lean#L43-L49) alone concerns a constituent and would not justify the pole assertion. In degree one use the character square. Schur's lemma gives uniqueness up to scalar and scalars admit square roots.

Accordingly the arithmetic version takes absolutely irreducible geometric $R_i$ with perfect pairing of sign $(-1)^{d_i}$ into $t^{2-d_i}$, unordered distinct pairs with lengths as above. Use the real test and the finite GL parameters $D_v(R_i)\nu^{w_i/2}$, with $D_v$ full Frobenius-semisimple WD. Impose (1) on actual members. This gives precisely the full spectrum under the stipulations.

**An economy specific to this theorem.** Even without the signed pole equivalence, duality gives the self-dual cusp in the geometric-to-automorphic direction. Every nonzero real pair has $m\equiv d\bmod2$ and sign $(-1)^m$ by the invariant pairing on the two exchanged lines. A zero line is possible only for even $d$ and has positive sign. Regularity makes these types multiplicity one. Arthur's global type must factor locally, so the opposite type is impossible. In the other direction §4 supplies the form and good-place uniqueness identifies the semisimple realization. Thus one may drop the GL signed-square input here while retaining reciprocal irreducible/cuspidal matching, duality, twists and the required infinity comparison.

**Uniqueness and [line 143](https://github.com/jawest/langlands-atg/blob/521a31c4525c94e1cb613a18cea5f84637ff4d84/research/reductive-reciprocity/FIELD-CUT-ODD-SO.md#L141-L143).** Even without Galois data, the good Satake classes give the GL isobaric multiset of cusps with real exponents $(d_i-1)/2-j$ by strong multiplicity one (Jacquet–Shalika, *On Euler products and the classification of automorphic forms II*, §4). Equivalently compare incomplete Rankin products against unitary cusps at the rightmost pole and peel off the largest exponent, using nonvanishing at the unitary boundary. Real exponents are intrinsic by the absolute central characters. Remove each entire longest string and iterate. In this application even a repeated unitary cusp with different lengths is impossible. Its type would force the same parity of lengths, hence nested strings and repeated coordinates.

On evaluating the Arthur factor at $\mathrm{diag}(\nu^{1/2},\nu^{-1/2})$ and twisting standard by $\nu^{-1/2}$ one gets
$$
 \bigoplus_{i,j}D_v(R_i)\nu^{-j}
 =D_v\left(\bigoplus_{i,j}R_i\otimes t^j\right)
$$
since $(2-d)/2+(d-1)/2-1/2=0$. Under stipulated irreducibility the top weight of each string is $d$, the bottom $2-d$. Chebotarev and semisimplicity recover the sum and the largest weight recovers the longest lengths, with bottom obtained by twisting the top by $t^{1-d}$. For $[4]$ the bottom is $t^{-1}$ and the top $t^2$, an immediate twist-direction check. This evaluates the **parameter**. The compact trivial member of $[2n]$ has bounded discrete ordinary real parameter while evaluation has nonzero real exponents. One cannot read off ordinary LLC for each packet member this way.

## 4. What survives without the GL stipulation

Here is a direct proof of the stronger one-way assertion used above. For each automorphic block put
$$
 B=\pi\nu^{(N-1-w)/2},\qquad \chi=\nu^{N-1-w}.
$$
Then $B=B^\vee\chi$, $\chi_v(-1)=1$ at every real place, and its distinct coordinates are congruent to $(N-1)/2$ modulo integers. Thus it is regular algebraic in the C convention and polarized. Apply [Barnet-Lamb–Gee–Geraghty–Taylor, *Potential automorphy and change of weight*, §2.1, pp. 31–34, Theorem 2.1.1](https://arxiv.org/pdf/1010.2561#page=31). The semisimple $r_\ell(B)$ is geometric with
$$
 B\nu^{(1-N)/2}=A,\qquad
 \epsilon_\ell^{1-N}r_\ell(\chi)=\epsilon_\ell^{-w}=t^w .
$$
Total oddness in their totally real convention gives an alternating form when this multiplier takes value $-1$ at conjugation and a symmetric form when $+1$, exactly $(-1)^d$. The weight formula gives the weights of $A$ (opposite real coordinates form the same multiset). Away from $\ell$ the theorem gives Frobenius-semisimple WD with monodromy and purity. The determinant absolute value fixes the pure weight as $w$. Removing this weight gives a pure weight-zero WD representation, hence bounded Weil part in the Weil-times-Deligne-$\mathrm{SL}_2$ convention by decomposition into monodromy strings. For **any** finite place apply this with an auxiliary prime different from its residue characteristic. This proves the required temperedness independently of stipulated GL.

At $v\mid\ell$ part (4) itself has an Iwahori hypothesis. The following removes it. For $N=1$ use class field theory. Otherwise choose a CM quadratic extension $L/F$ split at $v$ and ramified at a fresh odd prime where $\pi$ is unramified, by weak approximation. Cyclic base change is cuspidal because twisting by the quadratic character at that fresh prime changes inertia. Use [Arthur–Clozel, *Simple Algebras, Base Change, and the Advanced Theory of the Trace Formula*, Ch. 3, §4](https://www.math.toronto.edu/arthur/pdf/30.pdf#page=13) for cyclic change of field.

If $d\equiv N-1\bmod2$ use $\theta=1$. Otherwise choose a unitary Hecke character $\theta$ of $L$ restricting to $\omega_{L/F}$ on the idele classes of $F$, with angular exponent one at one embedding from each complex pair. For existence, prescribe the indicated character on the image of norm-one idele classes of $F$ and the angular characters on the archimedean circles inside the compact norm-one idele class group of $L$. Their intersection consists of the real signs, as comparison at finite places forces a compensating principal element to lie in $F^\times$. The prescriptions agree there. Their product subgroup is compact, so extend by character extension for compact abelian groups, then trivially along the positive norm splitting taken from $F$. This gives $\theta^c=\theta^{-1}$ since $\omega_{L/F}$ kills norms.

Now $\Pi=\mathrm{BC}(\pi)\theta$ is conjugate self-dual, regular and cohomological. Indeed its complex parameters have opposite holomorphic and antiholomorphic exponents, with distinct holomorphic entries in $(N-1)/2+\mathbf Z$ after the possible half-step. This is the cohomological tempered parameter for the corresponding integral highest weight. Apply [Caraiani, *Monodromy and local-global compatibility for $l=p$*, Theorem 1.1, p. 1](https://arxiv.org/pdf/1202.4683#page=1). The correcting character
$$
 \kappa=\theta\nu_L^{(1-N+w)/2}
$$
is L-algebraic by exactly the same parity choice. At good primes $\Pi\nu_L^{(1-N)/2}=\mathrm{BC}(A)\kappa$, so semisimplicity, finite-index restriction and Chebotarev identify Caraiani's representation with $r_\ell(B)|_{\Gamma_L}\otimes\kappa_\ell$. At a split place above $v$ cancel the line by local class field theory. This proves the asserted full WD comparison over $F_v$, including the monodromy operator, with no loss through restriction.

This argument attaches semisimple blocks at each prime. Keeping the GL grouping avoids any assumption that an arbitrary irreducible constituent itself comes from a cusp. The missing reverse implication for unrestricted geometric data and irreducibility at every prescribed prime remain genuine extra inputs.

## 5. Testing the obstruction at every level

**[Lines 147–162](https://github.com/jawest/langlands-atg/blob/521a31c4525c94e1cb613a18cea5f84637ff4d84/research/reductive-reciprocity/FIELD-CUT-ODD-SO.md#L147-L162).** Take $1\le b<n$ everywhere finite-unramified cusps of $\mathrm{GL}_2$ with determinant one and pairwise distinct even weights $k_{iv}>2(n-b)$ at each real place. Add the line $\mathbf1[2(n-b)]$ to their length-one blocks. At finite places the Weil parts of the two-dimensional blocks split into unramified characters with zero monodromy. Even a repeated quadratic character has orthogonal type, with a connected symplectic multiplicity group. The only symplectic irreducible is the long string itself, once. Thus $A_v=\langle z_v\rangle$ at **every** finite place and no choice of finite members can change a sign.

For $m=k-1$ the real root number of $I_m$ is $i^{m+1}$. For unequal positive odd $m,l$, the tensor has constituents $I_{m+l}, I_{|m-l|}$, so its root number is $i^{2\max(m,l)+2}=1$. At the finite places the unramified calculations give one even with a different, because the determinant is trivial. Hence only the interaction with the long string contributes for each short block, with exponent one. If $p_{iv}$ is the decreasing rank of $k_{iv}$ at $v$, the test becomes
$$
 \sum_{v\mid\infty} k_{iv}/2\equiv
 \sum_{v\mid\infty}(n+1-p_{iv})\pmod 2. \tag{2}
$$
The remaining equation is redundant. Passing supplies the spherical finite choice. Failure excludes the entire global packet even at arbitrarily deep finite level. This concerns a fixed parameter, not every representation with the same archimedean weight.

**[Line 164](https://github.com/jawest/langlands-atg/blob/521a31c4525c94e1cb613a18cea5f84637ff4d84/research/reductive-reciprocity/FIELD-CUT-ODD-SO.md#L164).** For $\mathbf Q$, $n=3$, the normalized level-one eigenforms of weights 12, 16, 18 are $\Delta,E_4\Delta,E_6\Delta$ by the level-one dimension formula. With $[4]$ both compact block signs are negative. Weight 12 gives $(-1)^6=+$ and is excluded. Weight 18 gives $(-1)^9=-$ and occurs with $(17,3,1)/2-(5,3,1)/2=(6,0,0)$. With $[2]$ the first weight must have odd half and the second even half. Thus $(18,12),(18,16)$ pass and $(16,12)$ fails. [Chenevier–Renard, Table 12, p. 110](https://arxiv.org/pdf/1207.0724#page=110) lists $(17,3,1),(17,11,1),(17,15,1)$ and omits $(11,3,1),(15,11,1)$. That table checks level one only. Neither the exclusion nor the occurrence needs stipulated GL.

## 6. A nonparallel infinite family with opposite outcomes

Let $F=\mathbf Q(\sqrt3)$, $E=\mathbf Q(\zeta_{12})$, $\zeta=e^{2\pi i/12}$. Take the two complex extensions $\zeta\mapsto\zeta,\zeta^5$ in that order. The discriminants are $12,144$ by the quadratic and cyclotomic formulas, so $E/F$ is unramified at all finite places. Minkowski's bound $\sqrt{12}/2<2$ gives $h_F=1$.

For odd positive integers $a,b$ there is an everywhere finite-unramified unitary Hecke character of $E$ with angular exponents $(a,b)$ and no radial part exactly when
$$
 a+5b\equiv0\pmod{24}. \tag{3}
$$
Indeed $u=1+\zeta$ has relative norm $2+\sqrt3$, a generator of the totally positive units of $F$ (the negative Pell equation is impossible modulo 3, and this is the smallest unit greater than one of norm one). Every unit of $E$ divided by a power of $u$ has norm one and hence is a root of unity by Kronecker. The roots of unity are $\mu_{12}$ by the degree and ramification of cyclotomic subfields. The two phases of $u$ are $\pi/12,5\pi/12$, giving (3), which also handles $\zeta$. The infinity character therefore extends across principal ideles with trivial finite units, and across the remaining finite class group by taking roots in the circle. Its restriction to $F$ equals $\omega_{E/F}$ since both are sign at each real place and unramified at finite places and their ratio factors through the ordinary class group. In particular the character is conjugate self-dual.

Quadratic automorphic induction ([Arthur–Clozel, Ch. 3, §6](https://www.math.toronto.edu/arthur/pdf/30.pdf#page=14), equivalently the classical dihedral theta construction) gives a cusp $\pi(a,b)$ since conjugation negates both nonzero exponents. The induced determinant is restriction times $\omega_{E/F}$ by the index-two determinant formula, hence trivial. Induction of unramified characters across split or unramified extensions is unramified, including at 2. The real induced parameters are $I_a,I_b$, giving weights $(a+1,b+1)$. If desired the arithmetic length-one block is explicit for every $\ell$ by inducing the $\ell$-adic avatar of the character times $\nu_E^{-1/2}$, algebraic because both exponents are odd. Its two conjugates are distinct by the embedding weights. The determinant is $t$, and local comparison follows from class field theory and induction. The even string of length $d$ comes from $t^{1-d/2}$.

Now take $n=3$, $h\ge0$, and
$$
 P_h=\pi(23+24h,5),\qquad Q=\pi(13,7).
$$
Both satisfy (3). In fact (3) forces $(a+1)/2+(b+1)/2$ odd since $a+b\equiv0\bmod4$. Either cusp alone with $[4]$ fails (2), whose right side is $3+3$. Together with $[2]$ the orders reverse, so **both** right sides become $3+2$, giving occurrence. The highest weights are respectively
$$
 (9+12h,5,0),\qquad (1,1,0)
$$
at the two embeddings. Each tensor with spherical finite members occurs once. Distinct $h$ give distinct archimedean types. This supplies infinitely many actual positive examples and infinitely many all-level exclusions, even with explicit geometric input. For a control take $P'_h=\pi(27+24h,9)$, again satisfying (3). Its two weights exceed those of $Q$ at both embeddings. Each individual half-weight parity is unchanged from $P_h$, yet $P'_h\boxplus Q\boxplus[2]$ is excluded at every level. The change of order is essential here despite even field degree.

## 7. Independent finite checks

This script uses doubled infinitesimal coordinates and multiplies signs on expanded blocks directly. It never uses the congruence (2) to decide occurrence. The checks test transcription and arithmetic, while the proofs above supply the infinite assertions.

~~~python
from math import prod

def check(rows):
    b = len(rows[0])
    d = 2*(3-b)
    lab = [1]*(b+1)
    eps = [1]*(b+1)
    hw = []
    for row in rows:
        assert len(row)==b and all(k%2==0 and k>d for k in row)
        pos = [(k-1,i) for i,k in enumerate(row)]
        pos += [(x,b) for x in range(1,d,2)]
        pos.sort(reverse=True)
        assert len(set(x for x,i in pos))==3
        hw.append(tuple((x-r)//2 for (x,i),r in zip(pos,(5,3,1))))
        for j,(x,i) in enumerate(pos,1):
            lab[i] *= (-1)**(4-j)
        for i,k in enumerate(row):
            e = (1j**(k%4)).real
            eps[i] *= e
            eps[b] *= e
            for j in range(i):
                m,l = k-1,row[j]-1
                f = (1j**((m+l+1)%4)*1j**((abs(m-l)+1)%4)).real
                eps[i] *= f
                eps[j] *= f
    assert prod(lab)==prod(eps)==1
    return lab==eps,hw

assert [check([r])[0] for r in [(12,),(18,),(18,12),(18,16),(16,12)]] == [
    False,True,True,True,False]
assert check([(18,)])[1]==[(6,0,0)]
for h in range(100):
    P,Q = (24+24*h,6),(14,8)
    for x,y in (P,Q):
        assert (x-1+5*(y-1))%24==0
        assert not check([(x,),(y,)])[0]
    assert check(list(zip(P,Q)))==(True,[(9+12*h,5,0),(1,1,0)])
    R = (28+24*h,10)
    assert (R[0]-1+5*(R[1]-1))%24==0
    assert all((x-y)%4==0 for x,y in zip(P,R))
    assert not check(list(zip(R,Q)))[0]
for d in range(1,101):
    assert [2-d+d-1-2*j-1 for j in range(d)]==[-2*j for j in range(d)]
print("all controls passed")
~~~

No assertion here counts vectors at a chosen level or replaces an Arthur packet by a single ordinary local parameter.

