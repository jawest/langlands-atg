# Audit of the integral F₄ bridge (astra-dense-exceptional-descent @ 306aaed)

This audits [f4-integral-bridge.md](f4-integral-bridge.md) and [check_f4_integral_bridge.py](check_f4_integral_bridge.py). It also covers the inputs those files import from [f4-principal-level.md](https://github.com/jawest/langlands-atg/blob/306aaed3a947c8b7cc2005584a29ad234f845c31/research/reductive-reciprocity/f4-principal-level.md) and [f4-coxeter-level-raising.md](https://github.com/jawest/langlands-atg/blob/306aaed3a947c8b7cc2005584a29ad234f845c31/research/reductive-reciprocity/f4-coxeter-level-raising.md) §§2–4. Astra's script replays as claimed: 5664 unknowns, reduced simultaneous $q$/$-1$ dimensions $(1,14)$, about 2 s. The independent replay is [check_f4_integral_audit.py](check_f4_integral_audit.py), about 80 s with Python 3 and no packages. Section labels A–D below refer to its output. I made no attempt to construct the characteristic-zero GL₂₆ companion. §6 is a dossier for that task.

**Separate Dot replay (30 December 2026):** exact submitted root enumeration and both check scripts ran successfully using Python 3 isolated mode (`-I -B`). The original 5,664-unknown computation gave reduced dimensions (1,14); the second replay confirmed the Hecke relations, perfect pairing, both nilpotent partitions, and failure of all eleven admissible colourings. This is an arithmetic regression, not a Lean proof or verification of the global transfer inputs.

## 0. Verdict

| Part of the note | Verdict |
|---|---|
| §1 (level-one compact lattice of weight $(1,1,0,4)$ has rank one and is the middle Spin₉ transport of $\Delta^o_{30,20,10,8}$) | **Correct, conditional.** It needs (i) the listed F₄ ordinary stabilization and transfer package, including spherical transfer at 2 and 3 and the $K,J$ descendant identities, and (ii) pinned gln for irreducibility of the standard 9. The Shan, CPT, Taïbi and Dalal inputs are used correctly (§1 below). Two citation fixes are in §5. |
| §2 (singleton theorem, Coxeter specialization, parity, exact depth $d$) | **Correct** given §1's system and §2's big-image step. The big-image step inherits the pinned-gln dependence. |
| §3 (transverse short-root criterion) | **Correct as a conditional theorem.** The unramified branch and test (b) use pinned strong GL comparison and Ramanujan, as the note says. |
| §4 (ramified finite-ring representations) | **Correct.** It is an *obstruction*: trace data at finite precision cannot see ramification. It is not an interpolation. |
| §5 (chamber countermodel and finite projectivity) | **Correct, and now machine-checked.** The countermodel really is an $H$-module with a self-adjoint perfect pairing (C). Finite projectivity follows from established results and rejects it. Positivity of $B_s$ does **not** follow and remains open (§4 below). |

**Answer to the central question.** Genuine finite projectivity *does* follow from established theorems, and it *does* eliminate the integral chamber countermodel.

* The level-$K^+$ lattice is $\bigoplus_i\operatorname{Ind}_{\Gamma_i}^{F_4(\mathbf F_q)}W^\vee_{\mathcal O}$ with $\ell\nmid|\Gamma_i|$ (Coxeter note (2)). This is elementary.
* The Borel corner of a projective, restricted to the principal block, is $H_{\rm fin}$-projective $\oplus\ \mathrm{sgn}^{B_s}$. This uses the established Brauer tree of the principal $\Phi_{12}$-block: [Dudas–Rouquier, §3.4.2, Fig. 2](https://arxiv.org/pdf/1204.1606#page=26), with the shape due to Hiß–Lübeck. Localizing at an affine central character keeps this form by Krull–Schmidt (Coxeter note §4).
* For such lattices the sign eigenspace commutes with reduction. The regular $H_{\rm fin}$ has one-dimensional sign and index eigenspaces mod 97 (D).
* The countermodel has generic sign rank 12, one per point. Its reduced sign dimension is 14 (C).

The rejection is **uniform**, not specific to Astra's slopes. Every admissible colouring fails. A colour without $\alpha_0$ needs at least two simple links with $\sum m_is_i=0$, which leaves exactly the 11 colourings tabulated in C.

* All ten two-colour splits give $(1,14)$ against generic $(1,12)$.
* The one-colour family gives $(2,9)$ against generic $(1,6)$. It fails even spherical base change.

The other four vertex projectivity conditions are automatic in this regime, and the stated strong-approximation condition does not eliminate the examples:

* The four non-hyperspecial vertex quotients (types $A_1C_3,A_2A_2,A_3A_1,B_4$) have order prime to $\ell$ when $\operatorname{ord}_\ell q=12$ (D). Every lattice is projective over them.
* Strong approximation gives $X_{\mathbf F}^{G(\mathbf Q_q)}=0=(X_{\mathbf F})_{G(\mathbf Q_q)}$. Here $X\simeq C(\Gamma\backslash G(\mathbf Q_q),W)$ with $\Gamma=G^c(\mathbf Z[1/q])$ dense in $G(\mathbf Z_\ell)$, and $W_{\mathbf F}$ is irreducible and nontrivial. Because $1+q$ is a unit, this says that no vector of $M_{\mathbf F}$ has $T_s=q$ for all five affine $s$. The countermodel satisfies this automatically. Its only reduced spherical vector $\bar v$ has nonzero components at all 1152 residually distinct weights, so $H\bar v$ is not a line.

So positivity $B_s>0$ needs input beyond fixed-level finiteness. The candidates are an Ihara-type genericity statement for $X_{\mathbf F,m}$, which is not established for compact F₄, or a global count. The transverse route of §3 does **not** need $B_s>0$.

## 1. Source checks

| Claim in the note | Check | Status |
|---|---|---|
| $d(1,1,0,4)=1$ counting both lattice classes, [Shan Table 6, p.99](https://arxiv.org/pdf/2407.05859#page=99) | The Table 6 entry is `(1,1,0,4) 1`, with $d=d_1+d_2$ (Theorem 3.6.1). Shan's convention is that $\varpi_4$ is the 26, since $d(\varpi_4)=0$ in Table 7. Then $\lambda+\rho=(2,2,1,5)$ reversed is $(5,1,2,2)=\langle\Lambda,\text{simple roots of }D\rangle$ with $\Lambda=(17,8,3,2)$. The maximal 26-eigenvalue is $2+3+0+4+8=17$ (Rem. 3.6.2, A). Shan's *conjectural* Table 9 lists `(1,1,0,4) 1  Δ30,20,10,8,0 ⊕ Spin Δ30,20,10,8,0 ⊕ [1]`, which matches the note. | ✔. The citation should be **Theorem 3.6.1**; "5.1.8" is a *Corollary* in v2. |
| $\Delta^o_{30,20,10,8}$ exists, [CPT p.16](https://arxiv.org/pdf/2601.05888#page=16) | Remark 2.5: "For $M=34$ a new shape occurs: $\Delta^o_{w}[1]$ for $w\in\{(30,20,10,8),(32,16,14,6),(36,16,10,6)\}$." Here $M$ is the motivic weight of the spin representation, $(30+20+10+8)/2=34$. CPT add that they cannot express its spin Galois representation through self-dual cuspidals. That is consistent with §1.1's Spin₉ monodromy claim. | ✔ for existence. Uniqueness is not needed (strong multiplicity one). |
| GSpin₉ lift, similitude $\chi^{-34}$, [Taïbi 2510.00656 Cor. 7.2.2, Thm 7.2.1](https://arxiv.org/pdf/2510.00656v2) | The theorem requires $k_n\ge n+1$, and $k=(16,12,8,8)$ gives $8\ge5$. Then $\beta\circ\rho=\chi^{n(n+1)/2-\sum k_i}=\chi^{10-44}$. The Siegel eigenform exists by Thm 7.2.1 with $\psi=\Pi[1]$, since $S_\psi$ is trivial for $\mathrm{Sp}_8$. (3.4.3) is the weak multiplicity formula for inner forms of $\mathrm{PGSp}_8$ with lifted Spin₉ Satake classes, exactly as used. | ✔ |
| Wall criterion, [Dalal Prop. 2.2.1](https://arxiv.org/pdf/2106.09313#page=7) | $S_\xi=\{\alpha:\langle\xi,\alpha^\vee\rangle=1\}$ with $\xi$ the **Harish-Chandra parameter** $\Lambda$. Only the $D$-simple root $e_3-e_4$ has value 1. This is $G$'s $\alpha_3$, the singular coefficient slot $\lambda_3=0$. It is compact for the split label $e_4$ (A). | ✔. State $\xi=\Lambda$ explicitly. |
| Real labels | Independently recomputed (A). $x_0=\rho$; the compact form has all 48 roots compact; label $e_4$ has 20 compact roots, so $\dim K=24$. The signs on $(s_1,s_2,s_3)$ are $(-,+,-)$ and $(+,-,-)$, and $r_4(2e_1)=s_2$, so the middle orientation corresponds to $s_2$. The coefficients are $(-2,2,0)$, and $\tfrac12(2\cdot8)/8=1$. This is *exactly* Arthur's expected sign: $S_\psi=Z(\mathrm{Spin}_9)$, compact $+$ so multiplicity 1, split $-$ so multiplicity 0. It is consistent with Shan's Table 9. | ✔ |
| Big image, [Snowden–Wiles Prop. 7.1](https://arxiv.org/pdf/0908.1991#page=14) | Prop. 7.1 gives only that $\rho_w(\Gamma^\circ)$ is *nearly hyperspecial* in $G^\circ_w$, for a finite-index $\Gamma^\circ$ and $\ell$ in a set of density $1/[E:\mathbf Q]$. Astra's following paragraph supplies the upgrade to $\mathrm{Spin}_9(\mathbf Z_\ell)\times\mathbf Z_\ell^\times$. It still needs $G^\circ_w=\mathrm{SO}_9$ at those $\ell$, i.e. irreducibility of the standard 9. [Patrikis–Taylor](https://arxiv.org/pdf/1307.1640) give irreducibility only for a *positive*-density set, which need not meet the Snowden–Wiles set. | ✔ with the **pinned-gln dependence made explicit** (§5, item 2). |
| [Mazur–Rubin Thm 2.3.4](https://doi.org/10.1090/memo/0799) | Poitou–Tate comparison of Selmer structures, used correctly in §4. | ✔ |
| Coxeter tree | Dudas–Rouquier Fig. 2: $1-\phi_{4,1}-\phi''_{6,6}-\phi_{4,13}-\mathrm{St}-{*}$, the $B_2$ branch, and the four leaves at $*$. The planar embedding needs $p\ne2,3$, and here $q\ge17$. | ✔ |

## 2. Stabilization and transfer inputs

Astra lists these as prerequisites, and that listing is correct. For the record:

* **Inner comparison.** The compact-minus-split cancellation of the stable F₄ term has sign $(-1)^{q(G^*)}=(-1)^{14}=1$. This is a formal consequence of the stabilized trace formula.
* **$H=\mathrm{PGSp}_8$ side.** Taïbi Prop. 3.4.7 and (3.4.3), with $\iota(G,H)=\tfrac12$ ($\tau(H)=|Z(\mathrm{Spin}_9)|=2$), an eight-member $\mathrm{PGSp}_8(\mathbf R)$ packet, and coefficient one for every member because $\langle\cdot,\delta\rangle$ is trivial on $Z(\hat H)$ for the split form. This is established modulo Arthur's classification.
* **Not verified here and treated as hypotheses.** Spherical fundamental lemma and transfer for F₄ at $p=2,3$. The $K,J$ ($C_3+A_1$) descendant stable identities of [split-f4-real-generic.md](split-f4-real-generic.md). Synchronized real measures.
* **What §1 does *not* need.** Shan's dimension 1 replaces any stable multiplicity formula for F₄. The trace identity only fixes *which* Satake parameter the unique form carries.

## 3. §§2–4 line checks

* **Norm formula.** $v_\ell[v_w,v_w]=\sum_{S(w)}d_\gamma$: the vanishing factors of $c(wt)$ correspond exactly to $S(w)$. The scale is fixed by $\sum_wc(wt)=P_W(q)=[K:I]$.
* **Twisted pairing.** $w_0=-1$ makes $T_{w_0}$ central in $H_{\rm fin}$. The adjoint $\theta_x^*=T_{w_0}\theta_{-w_0x}T_{w_0}^{-1}=T_{w_0}\theta_xT_{w_0}^{-1}$. Both are ✔.
* **Coxeter specialization.** All five links have valuation exactly $d$ for $d=1,2,3$, and $v_\ell\Phi_{12}(q)=d$ (B). The parity argument is ✔: for odd $d$, $d-2h\ge1$. The primitivity-propagation argument is ✔: the walk goes negative-to-positive across link walls, with $q-d_i(y)=(1-q\alpha_i(y)^{-1})/(1-\alpha_i(y)^{-1})$ a unit there because $\bar q\ne\pm1$.
* **§3 theorem.** Each step checks:
  * $\mu_{168}\subset E$ gives $\ell\equiv1\pmod7$, so $T(\mathbf F_\ell)[7]\simeq(\mathbf Z/7)^4$ lifts by Schur–Zassenhaus.
  * Seven divides no Weyl order in rank $\le4$.
  * Roots are at most 2-divisible, since $\langle\alpha,\alpha^\vee\rangle=2$.
  * A short reflection fixes 6 nonzero weights and a long one fixes 12, on both the F₄ and $B_4$ sides.
  * The component group is an $\ell$-group because $\Gamma=(\Gamma\cap H_0)\cdot\ker$.
  * The order bound $\operatorname{ord}(a)>26$ makes tame eigenvalues trivial.
  * $a$ is not a $B_4$-root value, which excludes $\operatorname{Ad}(F)N=qN$.
* **§4.** The $s$-trick is ✔: the commutator correction uses bijective squaring on an odd $\ell$-group, and $2b(f)=(1-f)b(s)$. Surjectivity onto the singular quotient is ✔ (Mazur–Rubin). The trace invisibility of the deformation is ✔: conjugation by the Spin₉ centre fixes $R(g)$ and negates $U_-$, and 2 is a unit.

## 4. The positivity problem as it now stands

Write $M$ for the Iwahori lattice localized at $(m,Wt_0)$, with $t_0=\rho_G(a)$ the residual Steinberg central character. Established facts:

* (P1) $M|_{H_{\rm fin}}=$ projective $\oplus\ \mathrm{sgn}^{B_s(m)}$.
* (P2) The twisted pairing is perfect and $H$-self-adjoint.
* (P3) The spherical rank is one, with $d_\gamma=d$ on all five links.
* (P4) $\operatorname{Hom}_H(\mathrm{ind}_{\rm aff},M_{\mathbf F})=0$ (strong approximation).
* (P5) $M_E$ is semisimple.

Astra's family satisfies (P2)–(P5) and fails (P1). I found no model satisfying (P1)–(P5) with $B_s=0$, and no proof that none exists.

Constructions of the form $H\otimes_{H_{\rm fin}}Q\otimes_Z Z/I$ are automatically projective. But they have spherical rank $\operatorname{rank}Q\cdot\operatorname{rank}_{\mathcal O}(Z/I)\ge$ the number of points, so (P3) fails unless there is only the old point. That case fails (P2) for odd $d$ by the singleton parity.

These tests do not prove a purely local positivity impossibility theorem; further affine-Hecke constraints could matter. A sufficient additional global input would be an Ihara-type statement (every irreducible $G(\mathbf Q_q)$-submodule of $X_{\mathbf F,m}$ is generic), or a Theorem B–type count localized to $m$.

*Unverified lead.* If [Reeder's EP isometry](https://link.springer.com/article/10.1023/A:1014539331377) identifies $B_s(\pi)$ with $\mathrm{EP}(1,\pi)$ for Iwahori-spherical $\pi$, then only generalized Steinbergs at the exact point $\rho(q)$ contribute to $B_s$, and the other four 4-link elliptic points do not. I have not checked that the isometry is literally the $H_{\rm fin}$-restriction, so nothing above uses it.

## 5. Corrected steps

These are edits to [f4-integral-bridge.md](f4-integral-bridge.md). None changes a result.

1. **§1.1, Shan.** Replace "Shan, Theorem 5.1.8 and Table 6" by "Shan, Theorem 3.6.1 and Table 6 ($d=d_1+d_2$), PDF p.99; Corollary 5.1.8 restates this for automorphic representations". Optionally add that Shan's conjectural Table 9 row for $(1,1,0,4)$ is the same parameter.
2. **§1.1 / §2, monodromy.** State that connectedness plus irreducibility of the standard 9 at the $\ell$ chosen in §2 uses pinned AdicReciprocity. Patrikis–Taylor give only positive density, which cannot be intersected with the Snowden–Wiles set. Also say that Snowden–Wiles Prop. 7.1 yields a nearly hyperspecial $\rho(\Gamma^\circ)$, and that the following paragraph is the proof of full image.
3. **§1.2, wall.** Write "$S_\xi$ with $\xi=\Lambda$ the Harish-Chandra parameter; $S_\xi=\{\alpha_3^G\}$ (coroot $e_3-e_4$)".
4. **§5, countermodel.** Add that the module relations and adjointness are machine-checked mod 97 (audit C). Add that the generic sign rank 12 equals the number of points. Add that *every* admissible colouring fails sign base change (two colours: 14 vs 12) or spherical base change (one colour: 2 vs 1).
5. **§5, last paragraph.** Replace "Positivity with that additional condition remains open" by the precise statement of §4 above. Hyperspecial projectivity is the nonautomatic vertex projectivity constraint, because the other vertices are banal. The strong-approximation constraint (P4) holds automatically for these models. The available conditions have not proved positivity; Ihara-type or global input is a potential route, and §3's transverse route is independent of it.

## 6. Dossier for the characteristic-zero GL₂₆ companion

**Recommended target.** The transverse system $c'$ of §3. Data:
* $\ell$ large and split in $E\ni\mu_{168}$.
* $t_0\in T(\mathbf F_\ell)$ regular, with $a=\alpha_4(t_0)$ of order $>26$ and no other root equal to $a$.
* $q\equiv\alpha_4(t)+\ell\pmod{\ell^2}$.
* Then $\mathcal D=\{\alpha_4\}$, $d=1$, and there is an actual Iwahori-level compact form whose only exact link is $\alpha_4$, with $\alpha_4$ negative.

**Sharp conditions on a companion $U$** (26-dimensional, semisimple, geometric, unitary normalization):

1. Unramified outside $\{q,\ell\}$. Crystalline at $\ell$ with Hodge–Tate multiset $\{0,0\}\cup\{\pm2,\pm2,\pm3,\pm4,\pm5,\pm7,\pm8,\pm10,\pm12,\pm13,\pm15,\pm17\}$. This multiset determines $\Lambda$ uniquely (Astra's replay).
2. $\det(1-U(\mathrm{Frob}_p)X)$ equals the 26-polynomial of $c'_p$ for $p\notin\{q,\ell\}$. Cofinite agreement suffices for (3)–(4).
3. Residually $\bar U^{ss}\simeq(1\oplus9\oplus16)\circ\bar R$ with image $\mathrm{Spin}_9(\mathbf F_\ell)$.
4. At $q$, the WD representation is $V\circ(t',X_{\alpha_4})$. The Frobenius-semisimple part is $V(t')$, which contains $q,1,q^{-1}$ on the $\alpha_4$-string. $N$ has Jordan type $3+2^8+1^7$ (rank 10, audit B). Inertia is tame, unipotent and residually trivial.
   * *Either* "ramified at $q$" *or* "$q\in\operatorname{spec}U(\mathrm{Frob}_q)$" already forces monodromy $F_4$ (§3). The second test needs pinned strong GL comparison and Ramanujan.
5. Complex conjugation has trace 2 on the 26 and $-4$ on the 52, the $C_3+A_1$ involution (audit B).
6. For a *class-level* conclusion, also impose adjoint (52) trace continuity on cofinite Frobenius lifts (§3, last paragraph).

**Obstructions to keep in view.**

* *O1. A Spin₉ route cannot work.* A Spin₉-valued $U$ matching $c'$ cannot be ramified at $q$, since $a$ is not a $B_4$-root value. Do not target Coxeter singletons whose link is $-\theta$: a long root lies in every Spin₉ frame, with $N$ of Jordan type $2^6+1^{14}$, so its local data is Spin₉-compatible.
* *O2. Finite precision cannot see ramification* (§4). Every trace datum mod $\ell^{2n}$ is realized by both a ramified and an unramified representation. A single interpolation agreeing mod $\pi^m$ with tame generator $1+\pi^hX$ has $m\le h$ if the Spin₉ projection of $X$ is nonzero, and $m\le2h$ always.
* *O3. Weak GL matching is not enough.* It gives cofinite multisets only. The local statement at $q$ must be the WD comparison including the nilpotent (pinned WeilDeligne, lines 25–59, 117–125).
* *O4. Precision of congruences.* The singleton theorem gives a congruence of the *Hecke image* to depth $e$, not of an eigenform. Eigencharacter precision degrades with rank (Coxeter note (6)).
* *O5. The tree route is open.* Positivity of $B_s$ is not established (§4 above). The transverse target avoids it.
* *O6. Consistency with Shan.* By Shan, level-one F₄-type GL₂₆ forms first occur in motivic weight 36. A weight-34 companion must therefore be genuinely ramified (here at $q$), which agrees with (4).
* *O7. Conditionality of the base system.* The base system $R$ is unconditional (Taïbi). Its Spin₉ monodromy at the needed $\ell$, and the identification of the compact level-one form with $R$, are conditional as in §0.
