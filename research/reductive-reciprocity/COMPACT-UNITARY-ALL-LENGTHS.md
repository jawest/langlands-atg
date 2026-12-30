# Ordinary parameter fibres for compact unitary groups of dimension \(2b\)

**Conditional theorem and proof.** We use ordinary local Langlands parameters without enhancements, including the Deligne factor at finite places. An ordinary system specifies these parameters at **all** places. Its fibre is the set of automorphic isomorphism classes on one fixed group realizing it. Near-equivalence specifies the representations outside a finite set. The distinction is essential even for one global Arthur block.

## 1. The theorem and its inputs

Put \(K=\mathbf Q(\sqrt{-7})\), \(\eta=\omega_{K/\mathbf Q}\). Fix \(b\ge2\), a set \(S\) of \(m\ge1\) odd inert primes, and a disjoint set \(A\) of \(n\ge0\) odd inert primes. Set
\[
 M=\prod_{p\in S}p,\qquad a\in\{0,1\},\quad a\equiv b+m\pmod2,\qquad
 e=\mathbf1_{2\mid b},\qquad k=b+1+e.
\]
Let \(V=\langle1^{2b-1},M\rangle\) over \(K/\mathbf Q\), \(G=U(V)\). Use the stable embedding \(\kappa=+1,\chi_+=1\), coherent pure inner twists and compatible Whittaker data. Inductions are normalized. Write \(\nu=|\cdot|_K\), also for its localizations and determinant pullbacks. The symbols \(S_j^D,S_j^A\) denote the \(j\)-dimensional irreducibles on the Deligne and Arthur factors. Evaluation replaces \(S_b^A\) by the string of norm powers from \((b-1)/2\) to \(-(b-1)/2\) in steps of one.

**Theorem.** The construction in §§2–3 produces a classical newform \(f\) of weight \(k\) and a cuspidal conjugate-self-dual \(\Pi\) of \(\mathrm{GL}_2(\mathbf A_K)\) for which \(\Psi=\Pi[b]\) is discrete. Define
\[
 Z_f=\{p\text{ inert in }K,\ p\notin S\cup A\cup\{7\},\ a_p(f)=0\}.
\]
Write \(\operatorname{Fin}(Z_f)\) for the finite subsets, including the empty set. Under the inputs below the complete near-equivalence class with the prescribed standard unramified data is indexed by
\[
 \{0,1\}^S\times\{0,1\}^A\times\operatorname{Fin}(Z_f).
\]
Every member is cuspidal of automorphic multiplicity one. The exact counts are
\[
\begin{array}{c|c|c}
 &\text{ordinary systems}&\text{classes per ordinary system}\\ \hline
 b\ \mathrm{even}&2^n|\operatorname{Fin}(Z_f)|&2^m\\
 b\ \mathrm{odd}&2^m&2^n|\operatorname{Fin}(Z_f)|
\end{array}
\]
Thus \(m\) is unrestricted. Odd length gives arbitrarily large fibres by varying \(n\). No finiteness hypothesis on \(Z_f\) is made.

**Hypotheses.** The following specify the use of endoscopy.

1. Use the bounded pure-inner correspondence and its transfer and Jacquet identities with a fixed compatible labeling, extended to ordinary parameters by Langlands quotients as in [KMSW, pp. 55–56 and Theorem 1.6.1, bounded case](https://arxiv.org/pdf/1409.3731#page=55). Use the corrected anti-tempered identities of [Liu–Lo–Shahidi (LLS), §§5–7](https://arxiv.org/pdf/2405.17407#page=15). For the quasi-split inclusions below assume [Mok, Theorem 3.2.1 for the parameters concerned and Proposition 8.4.1](https://arxiv.org/pdf/1206.0882#page=240), with corrected character conventions, and [KMSW, Proposition 1.5.2(5)](https://arxiv.org/pdf/1409.3731#page=79). In particular the inclusion is a hypothesis here. The anti-tempered character construction alone does not supply every unitarity assertion of Mok's theorem. See [AGIKMS, Remark 1.10.6](https://arxiv.org/pdf/2410.13504v3#page=32).
2. At \(S\) use the transposed length-two identity (5.1) below in Whittaker normalization and the compatible Aubert and transfer identities. For the latter assume [Atobe–Gan–Ichino–Kaletha–Mínguez–Shin (AGIKMS), Hypothesis 4.4.2, Remark 4.4.3, Lemma 4.4.4 and Proposition 4.5.1](https://arxiv.org/pdf/2410.13504v3#page=89), including ECR1 and ECR2 for the quasi-split pair and every Arthur parameter on every proper Levi, the requisite tempered identities, transfer and fundamental lemmas. Equivalently for global use one can take the resulting signed identity (5.2) as local input. The additional derivative calculation in §7 assumes AGIKMS Hypotheses 5.1.1 and C.0.1.
3. Use the normalized real stable transfer in §4. Globally assume the parameter-separated invariant stabilization in [KMSW, (3.1.3)–(3.1.5), (3.3.1)–(3.3.2)](https://arxiv.org/pdf/1409.3731#page=144), with compatible transfers, weighted fundamental lemmas, the quasi-split stable formula **and vanishing** [Proposition 3.3.1, (3.3.6)–(3.3.7) and Corollary 3.3.2](https://arxiv.org/pdf/1409.3731#page=151), the endoscopic sign lemma and the resulting [Lemma 3.5.6 and Proposition 3.6.1](https://arxiv.org/pdf/1409.3731#page=163). The local factors of this expansion must be those of inputs 1–2 and §4. Ordinary stabilization alone would leave the stable spectral support unspecified.

These are conditional inputs for this locus. The scope qualification following [KMSW Theorem* 1.7.1](https://arxiv.org/pdf/1409.3731#page=89) matters since \(b>1\). We do not invoke the general nongeneric inner multiplicity theorem.

## 2. The Hermitian space and a simultaneous classical construction

The signed determinant is \((-1)^bM\). At unramified inert places norms have even valuation, so the minus places there are exactly \(S\). The prime 2 splits. For odd \(p\ne7\), quadratic reciprocity gives \((-7/p)=(p/7)\). At the ramified quadratic extension at 7 a unit is a norm exactly when its residue is square. Since \(-1\) and the primes of \(S\) are nonsquares modulo 7, this form is minus at 7 exactly when \(a=1\). The compact real invariant is \(b\bmod2\). Thus \(b+m+a\) is even, as required by the global Hermitian space. Positive definiteness excludes proper rational parabolics. The centre is anisotropic, the adelic quotient compact, and every occurrence cuspidal.

### Tame types

For \(q\in A\), and also \(q=7\) if \(a=1\), take the unramified quadratic \(L/\mathbf Q_q\). Inflate a primitive character of the cyclic quotient \(\mathbf F_{q^2}^\times/\mathbf F_q^\times\) of order \(q+1\). Extend it to \(\xi\) on \(L^\times\) by \(\xi(q)=-1\). Prescribe via LLC
\[
 R_q=\operatorname{Ind}_{W_L}^{W_{\mathbf Q_q}}\xi .
\]
The inertia characters are inverse and distinct. The parameter is irreducible, bounded and tame of conductor exponent two, with determinant \(\omega_{L/\mathbf Q_q}\xi|_{\mathbf Q_q^\times}=1\). The minus sign is on the Weil inducing character. The unramified depth-zero rectifier takes a uniformizer to \((-1)^{2-1}\) by [Adrian–Lansky, Proposition 3.4 and Theorem 9.5](https://arxiv.org/pdf/1307.0469#page=4).

At \(q\in A\) one has \(K_q=L\). Both characters \(\xi,\xi^q\) are individually conjugate self-dual of negative sign since they restrict to the unramified quadratic character on \(\mathbf Q_q^\times\).

At 7 with \(a=1\) write \(E=K_7\), \(L'=LE\). Mackey restriction gives
\[
 R_7|_{W_E}=\operatorname{Ind}_{W_{L'}}^{W_E}(\xi\circ N_{L'/L}).
\]
The norm of the totally ramified quadratic extension \(L'/L\) is squaring on residues. The residual order becomes four, and seventh powering acts by inversion. The norm of \(\sqrt{-7}\) is 7. The restriction remains irreducible. For a determinant-one alternating form \(B\) of \(R_7\) and \(w\in W_{\mathbf Q_7}\setminus W_E\), the form \(B_c(x,y)=B(x,R_7(w)^{-1}y)\) is invariant with the second action conjugated by \(w\). It satisfies
\[
 B_c(y,R_7(w^2)x)=B(y,R_7(w)x)=-B_c(x,y).
\]
This supplies a single negative-sign constituent before the twist.

### Quaternion globalization

Choose a definite quaternion algebra \(D/\mathbf Q\) ramified at \(\infty,23,S,A\), and 7 if \(a=1\). Add 29 if needed for even cardinality. The residues of \(11,23,29\) modulo 7 are \(4,2,1\), all squares. On \(H=\mathrm{PGL}_1(D)\) prescribe the entire compact local types at the division places. At infinity take the \(k-1\) dimensional representation of \(\mathrm{SO}_3(\mathbf R)\) from \(\operatorname{Sym}^{k-2}\). At \(S,23\) and the optional 29 take the trivial representation. At \(A\) and the optional 7 take the local Jacquet–Langlands preimages of the supercuspidals just constructed. They descend through the scalar centres. At all other places take maximal compact invariants except at 11 where we take invariants under the kernel of reduction of \(\mathrm{PGL}_2(\mathbf Z_{11})\).

Let \(C\) be the product of these full compact groups and compact opens. The stabilizer \(H(\mathbf Q)\cap C\) is finite and injects at 11 into a torsion-free group, by the faithful adjoint embedding and the 11-adic logarithm on the first congruence subgroup. It is trivial. The image of \(C\) is an embedded compact open orbit. Extend a matrix coefficient of the desired right \(C\)-type by zero on its complement. This nonzero vector has a nonzero projection to an irreducible automorphic constituent of the same type.

Pull back to \(D^\times\). The nontrivial real factor excludes characters. [Badulescu–Renard, Theorem 18.1](https://imag.umontpellier.fr/~ioan-badulescu/Files/br_jl.pdf#page=44) and [Jacquet–Langlands, Proposition 5.20 and Theorem 15.1](https://publications.ias.edu/sites/default/files/Automorphic-forms-on-GL2.pdf) give a cuspidal \(\pi\) of weight \(k\) and trivial central character. A residual discrete representation of \(\mathrm{GL}_2\) would be a character with one-dimensional archimedean transfer. The local factors at \(S\) are Steinberg, and all other nonsplit places outside the prescribed types are unramified. At 11 the congruence invariants imply depth zero, hence tame Weil inertia by [Aubert–Baum–Plymen–Solleveld, Theorem 2.9](https://arxiv.org/pdf/1311.1606#page=13). Use the normalized newform \(f\) of \(\pi\). The classical Ramanujan theorem and local compatibility give temperedness in unitary normalization.

When \(a=0,\ A=\varnothing,\ 5\in S\), one can instead take any newform of weight \(k\), trivial character and squarefree level \(M\). By [Martin, Theorem 1 and Definitions 1A–F](https://arxiv.org/pdf/math/0306128#page=2),
\[
 \dim S_k^{\rm new}(\Gamma_0(M))=
 \frac{k-1}{12}\prod_{p\mid M}(p-1)+c_3(k)\prod_{p\mid M}((-3/p)-1),
 \quad c_3(k)=\tfrac13+\lfloor k/3\rfloor-k/3 .
\]
Here the elliptic term of order two vanishes because \(5\mid M\), and the cusp correction vanishes. This is at least \(2^{m-1}-2^m/3>0\). The local factors at \(S\) are unramified twists of Steinberg with twisting character of square one.

## 3. Twist, base change and central character

The Minkowski bound gives class number one for \(K\), whose units are \(\{\pm1\}\). Choose \(\sqrt{-7}\) in the upper half-plane and put
\[
 \chi((\alpha))=\left(\frac{\alpha\bmod\sqrt{-7}}7\right)\frac{\alpha}{|\alpha|}
\]
on ideals prime to \(\sqrt{-7}\). Both signs change on replacing the generator by its negative. This yields a unitary Hecke character unramified outside 7 with infinity exponent \(-1\). Its restriction to rational idèles is \(\eta\), as follows at positive rational primes away from 7 by reciprocity and globally by character uniqueness. Hence \(\chi^c=\chi^{-1}\).

Put \(\Pi=\mathrm{BC}_{K/\mathbf Q}(\pi)\otimes\chi^e\). A quadratic self-twist by \(\eta\) is impossible at a Steinberg prime in \(S\), so base change is cuspidal. See [Langlands, Base Change for GL(2), §11](https://publications.ias.edu/sites/default/files/base-change-for-gl2_rpl.pdf#page=139) and [Henniart, Theorem 4](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=7) for local compatibility. The source is conjugate self-dual. At \(p\in S\) base change kills the quadratic twist, leaving \(\rho_p S_2^D\) with \(\rho_p\) unramified and \(\rho_p(p)=(-1)^e=(-1)^{b-1}\). At \(A\) the two distinct characters acquire sign \((-1)^{e+1}=(-1)^b\). At the optional minus place 7 the twisted irreducible \(\rho_7\) has the same sign.

At good places tensor interchange splits tensor induction into symmetric square and discriminant-twisted exterior square. The negative Asai convention interchanges the two signs, as does twisting by \(\chi\). Since \(\omega_\pi=1\), this gives
\[
 \operatorname{As}^{(-1)^b}(\Pi)=1\oplus(\operatorname{Ad}\pi\otimes\eta).
\]
For sufficiently large finite \(T\), writing \(T_K\) for the places above it,
\[
 L^T(s,\operatorname{Ad}\pi\otimes\eta)=
 \frac{L_K^{T_K}(s,\mathrm{BC}\pi\times(\mathrm{BC}\pi)^\vee)}
 {L^T(s,\pi\times\pi^\vee)L^T(s,\eta)}.
\]
The two simple Rankin–Selberg poles give a finite nonzero ratio at one. Thus the source has sign \((-1)^b\) and the block has sign \(-1\). By [KMSW §1.3, Proposition 1.3.1 and Lemma 1.3.2](https://arxiv.org/pdf/1409.3731#page=67) the parameter is discrete with trivial component quotient. Its determinant \(\chi^{2eb}\) is the pullback of \(\chi^{eb}|_{\mathbf A_K^1}\) along \(x\mapsto x/x^c\).

## 4. Compact real transfer

The angular exponents of \(\Pi_\infty\) are \(b,-b-2e\). With lengths \(b,b\) they satisfy the good-parity condition \(t_i+b-2b\in2\mathbf Z\) and the separation \(1>-1-2e\). The infinitesimal character is
\[
 \lambda=\tfrac12(2b-1,2b-3,\ldots,1,-1-2e,-3-2e,\ldots,-2b+1-2e).
\]
Subtracting \(\rho_{2b}\) gives highest weight \((0^b,(-e)^b)\) with scalar exponent \(-eb\). The ordinary compact parameter has angular exponents \(2\lambda_j\). It is tempered whereas Arthur evaluation is non-tempered.

For the compact signature the sole decomposition is \(((b,0),(b,0))\). [Mœglin–Renard, (1-1), (1-3), Theorem 4.1](https://msp.org/pjm/2019/299-1/pjm-v299-n1-p03-p.pdf) give its character values
\[
 (-1)^{b(b-1)/2},\qquad (-1)^{b^2+b(b-1)/2}.
\]
Their product is \((-1)^b\), and the value at \(s_\Psi=(-1)^{b-1}I\) is \(+1\). The Kottwitz sign is \((-1)^{b^2}\). In the pure-inner transfer normalization of [Arancibia Robert–Mezo, (129)–(130), Theorem 11.1](https://arxiv.org/pdf/2204.10715#page=49), writing \(T_{+I}\) for evaluation on transferred tests for central representative \(+I\), we obtain
\[
 T_{+I} S_{\Psi_\infty}=(-1)^b\Theta_{(0^b,(-e)^b)}.
\]
This agrees with [Arancibia–Mœglin–Renard, (8.3.3), (11.6.1)–(11.6.2)](https://arxiv.org/pdf/1507.01432#page=45). The quasi-split Adams–Johnson Levi has opposite balanced signatures and \(q=2\lfloor b^2/4\rfloor\). The stable discrete-series terms have coefficient one and proper standard inductions vanish on compact transfers by stable parabolic descent.

## 5. The mixed places

Fix \(p\in S\), omit the subscript on \(\rho_p\), and let \(G^-\) be the minus form. Write \(\psi_{ij}=\rho S_i^D S_j^A\) for \(ij=2b\). The tempered diagonal parameter \(\Delta_b=\rho(S_{b+1}^D\oplus S_{b-1}^D)\) has two minus-form members \(\delta_b^\epsilon\) with labels \(\epsilon=(+,-),(-,+)\) in decreasing block order. Write \(J_\epsilon=\widehat{\delta_b^\epsilon}\) for their irreducible Aubert duals.

### Transfer input and sign

The transposed local input is
\[
 T_{+I}S_{\psi_{b2}}=\sum_\epsilon\Theta_{\delta_b^\epsilon}. \tag{5.1}
\]
For clarity, the normalization behind this input is as follows. The tempered block \(\rho S_b^D\) is conjugate-orthogonal. Write \(\delta=\operatorname{St}_b(\rho)\). For generic imaginary \(s\), the parameter of \(\delta\nu^s\times\delta\nu^{-s}\) is an exchanged pair with connected centralizer. Its Siegel Levi is unavailable at Witt index \(b-1\), so its bounded transfer to the minus form vanishes. For a fixed stable transfer of an inner test take a twisted lift by [Mok, Proposition 3.1.1(b), Remark 3.2.2](https://arxiv.org/pdf/1206.0882#page=44). In the compact induction model the twisted trace is Laurent polynomial in the unramified parameter, hence vanishes also at \(1/2\). At this endpoint the two ordinary factors are the Speh quotient and the generic kernel \(\operatorname{St}_{b+1}(\rho)\times\operatorname{St}_{b-1}(\rho)\) by [Chenevier–Renard, Theorem 3.1](https://perso.pages.math.cnrs.fr/users/david.renard/LC.pdf#page=3). The convention in (5.1) uses the quotient extension and the Whittaker extension on the kernel, both with coefficient \(+1\). The pinned involution fixes the signed interchange with blocks \(0,I_b,(-1)^b I_b,0\) in row order. It preserves the open-cell Whittaker integral, and exactness of Whittaker coinvariants identifies the restriction on the generic kernel since the quotient is nongeneric. See [Mok §3.2 and (3.5.26)–(3.5.27)](https://arxiv.org/pdf/1206.0882#page=83). This yields the negative of the diagonal stable transfer, whose inner Kottwitz sign is \(-1\). We have exposed (5.1) separately to specify exactly what the global proof uses.

Use \(D_G=\sum_P(-1)^{\dim A_M}i_Pr_P\) over standard parabolics, with \(A_M\) the split centre of the Levi. AGIKMS Lemma 4.4.4 and Proposition 4.5.1 give \(D_{G^*}S_{\psi_{b2}}=(-1)^bS_{\psi_{2b}}\), since \(r(\psi)=\lfloor2b/2\rfloor=b\). The rank sign in [LLS Theorem 5.5, citing Hiraga](https://arxiv.org/pdf/2405.17407#page=13) cancels when converting their rank-shifted operator to this convention. The cuspidal supports of both diagonal members have even split-centre dimension, as seen in the next calculation. Thus \(D_{G^-}\delta_b^\epsilon=J_\epsilon\) in the Grothendieck group and
\[
 T_{+I} S_{\psi_{2b}}=(-1)^b\sum_\epsilon\Theta_{J_\epsilon}. \tag{5.2}
\]
The full Arthur centralizer is central of order two. There is only one allowed inner Arthur character. The ordinary enhancements need not coincide.

### Ordinary parameters

For \(b\ge4\), [Mœglin–Renard §§3.4–3.5](https://arxiv.org/pdf/1803.07662#page=9) first shorten the lower block and then the upper, preserving signs. With \(x=b/2\) this embeds
\[
 \delta_b^\epsilon\hookrightarrow
 \rho\nu^{x-1}\times\rho\nu^x\rtimes\delta_{b-2}^\epsilon .
\]
The Jacquet module at first exponent \(x\) vanishes because the initial adjacent signs are opposite. The ascending two-character induction has character submodule \((\rho\circ\det_2)\nu^{x-1/2}\) and Steinberg quotient. A nonzero map into the induced quotient would embed the irreducible source into the descending pair by the Steinberg inclusion and give a nonzero Jacquet module at \(x\). Hence the embedding factors through the induced character submodule.

At \(b=2\) both members are supercuspidal. At \(b=3\) the label \((+,-)\) is supercuspidal. The other label removes the positive length-two block and shortens four to two, ending at the negative-label supercuspidal \(\rho S_2^D\). The same ascending-pair argument applies there. See also [LLS Theorem 7.2 and Lemma 7.4](https://arxiv.org/pdf/2405.17407#page=21). Each pair adds two general-linear supercuspidal factors to cuspidal support, proving the parity used above.

Combine the embeddings, with the character twists in descending positive order, before applying duality. [AGIKMS, Theorem B.2.3(1),(3),(5)](https://arxiv.org/pdf/2410.13504v3#page=158) gives an embedding of the Aubert dual into the opposite induction with Steinberg factors. Its unique irreducible socle is the Langlands quotient of the corresponding positive standard module. See [Ban–Jantzen, Theorems 2.2 and 6.3](https://faculty.siu.edu/_common/documents/faculty/math/personnel-docs/ban/15-jacquet.pdf#page=17) for the dual Langlands classification. Applying ordinary LLC with \(S_j=S_j^D\) and suppressing the common \(\rho\) gives the following formulas.

For \(b=2h\) both have parameter
\[
 S_3\oplus S_1\oplus
 \bigoplus_{i=1}^{h-1} S_2(\nu^{i+1/2}\oplus\nu^{-i-1/2}).
\]
They have different enhancements and partition \((3,2^{b-2},1)\). For \(b=2h+1\) the two parameters are
\[
 \phi_{+,-}=S_4\oplus S_2\oplus\bigoplus_{i=2}^{h} S_2(\nu^i\oplus\nu^{-i}),
 \qquad
 \phi_{-,+}=\bigoplus_{i=-h}^{h}S_2\nu^i .
\]
Their partitions are \((4,2^{b-2})\) and \((2^b)\). Only the latter is evaluated.

## 6. The other local factors

### Ramified minus place

If \(a=1\), the parameter at 7 is \(\rho_7 S_b^A\). The transposed tempered parameter \(\rho_7 S_b^D\) has full centralizer \(\mu_2\) and unique negative central label. [LLS Proposition 5.8 and Theorem 5.9](https://arxiv.org/pdf/2405.17407#page=15) give the single Aubert dual, with trivial correction on the central quotient. The Kottwitz sign is \(-1\), and \(s_\Psi=(-1)^{b-1}I\), so \(T_{+I}S_{\Psi_7}\) is \((-1)^b\) times its character.

Put \(d=2\) for even \(b\) and \(d=1\) for odd \(b\). The single-block gap rule of LLS Definition 7.3(b-1) and Lemma 7.4 gives successive embeddings with leading factors \(\rho_7\nu^{(j-1)/2}\) for \(j=b,b-2,\ldots,d+2\). The terminal negative label prevents removal at length two, and length one is already terminal. The residual representation is supercuspidal by LLS Theorem 7.2. Apply exact covariant Aubert duality to the combined embedding, whose Levi representation is supercuspidal up to twists. The opposite-standard socle argument, also [Konno, Lemma 2.3 and Corollary 3.2(ii)](https://www.jstage.jst.go.jp/article/kyushujm/57/2/57_2_383/_pdf#page=9), gives the ordinary parameter
\[
 \rho_7 S_d^D\oplus\bigoplus_{j=b,b-2,\ldots,d+2}
 \rho_7(\nu^{(j-1)/2}\oplus\nu^{-(j-1)/2}).
\]
The sum is empty at \(b=d\). At even length monodromy has rank two, in contrast with rank zero for evaluation. At odd length the ordinary parameter is evaluated. This place contributes no choice.

### Quasi-split doubletons

For \(\psi=(\theta_1\oplus\theta_2)S_b^A\) with both characters of sign \((-1)^b\), the full centralizer is \(O_1^2\) for distinct characters and \(O_2\) for equal ones. In the latter case \(-I_2\) has determinant \(+1\). The component quotient for the distinguished form has order two in either case. LLS Theorem 5.9 gives two distinct Aubert duals, each once. The stable transfer at \(+I\) is the positive sum since \(s_\psi\) is central on the distinguished form.

In the evaluated parameter all nonzero shifts give connected general-linear factors. At odd length the zero-shift pair remains with the original orthogonal factors. The residual tempered \(U_2\) packet then has two members by the bounded correspondence, including when the two characters coincide. Group equal positive exponents as \((\theta_1\times\theta_2)\nu^r\), an irreducible tempered general-linear principal series before shifting. Distinct residual tempered data give distinct ordinary Langlands quotients. At even length there is no residual unitary factor, giving one evaluated member. [Mok Proposition 8.4.1](https://arxiv.org/pdf/1206.0882#page=240) under §1 includes each evaluated member once. Hence both Arthur members have the same ordinary parameter at odd length and different parameters at even length. For equal characters and odd length the corrected Arthur label interchanges the transposed tempered signs by [AGIKMS Corollary 4.4.5 and Theorem 5.4.1](https://arxiv.org/pdf/2410.13504v3#page=91). This correction does not change cardinality.

The distinct case occurs at \(A\). For a remaining unramified inert prime let \(\alpha_p,\alpha_p^{-1}\) be the unitary Satake roots of \(\pi_p\). The two source values are \((-1)^e\alpha_p^{\pm2}\). If \(\alpha_p^4\ne1\) they are exchanged. If \(\alpha_p^2=1\) they are copies of the wrong-sign character and the multiplicity space is symplectic. Both cases give connected centralizer. If \(\alpha_p^2=-1\) the character occurs twice with the correct sign. This is precisely \(a_p(f)=0\), giving the repeated case at \(Z_f\). Only one member is spherical for the distinguished hyperspecial by KMSW Proposition 1.5.2(5).

If \(a=0\) the untwisted source at 7 is unramified. The residue degree is one, giving values \(\alpha_7^{\pm1}\) before the twist. Individual conjugate self-duality requires \(\alpha_7^2=1\) since the twist itself is conjugate self-dual. Then the unramified quadratic or trivial character restricts trivially to \(\mathbf Q_7^\times\) because the ramification index is two. After twisting the sign is \((-1)^e\), opposite to the required sign. The centralizer is connected in all cases. The quasi-split connected cases have a single anti-tempered member, necessarily evaluated. Split places have the unique general-linear member.

## 7. Supplement under tempered ECR: the second even-length parameters

This refinement is independent of the count. Assume [AGIKMS Hypothesis C.0.1](https://arxiv.org/pdf/2410.13504v3#page=165), namely the tempered ECRs for the required quasi-split groups through this dimension, and the compatible normalized labeling. Put \(b=2h\). At each \(r=h-1/2,h-3/2,\ldots,3/2\) include the pair \((\theta_1\oplus\theta_2)(\nu^r\oplus\nu^{-r})\) in both ordinary parameters. The second, unevaluated member has the following additional four-dimensional part.
\[
\begin{array}{c|c|c}
 &\text{additional part}&\text{full partition}\\ \hline
 A&\theta_1S_2^D\oplus\theta_2S_2^D&(2,2,1^{2b-4})\\
 Z_f&\theta(S_2^D\oplus\nu^{1/2}\oplus\nu^{-1/2}),\ \theta=\theta_1=\theta_2
 &(2,1^{2b-2})
\end{array}
\]

For distinct characters, alternately shorten each tempered block by two. LLS Lemma 7.4(b-1) preserves its label, and grouping equal exponents yields the factors \((\theta_1\times\theta_2)\nu^r\). At length two the positive labels remove both blocks by Lemma 7.4(c). The negative labels leave a supercuspidal \(U_4\) with the displayed discrete parameter by Theorem 7.2. The general-linear principal series is fixed by Aubert duality. The dual Langlands classification gives the first row.

For repeated \(\theta\), start with the two tempered members of \((\theta S_j^D)^{\oplus2}\). For \(j>2\) their highest double derivative at \(x=(j-1)/2\) shortens both blocks to \(j-2\), preserving the reflection sign by [AGIKMS Theorem C.4.3](https://arxiv.org/pdf/2410.13504v3#page=174). The resulting embeddings have factor \((\theta\times\theta)\nu^x\). The passage to embeddings uses the Jacquet quotient in [AGIKMS §C.2, Lemma C.2.2](https://arxiv.org/pdf/2410.13504v3#page=168) and Frobenius reciprocity. The derivative character \(\theta\nu^x\) is not conjugate self-dual since \(x>0\).

At \(j=2\) the positive label has the double derivative to the trivial rank-zero group. For the negative label the double derivative vanishes. [AGIKMS Theorem C.4.4(2)](https://arxiv.org/pdf/2410.13504v3#page=175) with multiplicity two and \(x=1/2\) gives the first derivative equal to the quotient of \(\theta\nu^{1/2}\rtimes1\) on \(U_2\). Since \(\theta|_{\mathbf Q_p^\times}=1\), this is the character twist of the rank-one trivial quotient, whose Aubert dual is the corresponding Steinberg twist with parameter \(\theta S_2^D\). Compose the embeddings before dualizing. The dual Langlands classification gives the second row. No assertion about arbitrary mixed quasi-split packets is used.

## 8. Stabilization, exhaustion and multiplicity

At almost all places the standard data determine the multiset of twists
\[
 \{\Pi\nu^{(b-1)/2-j}:0\le j<b\}.
\]
Indeed equality of standard classes gives equality of traces of all positive powers. [Jacquet–Shalika, On Euler Products II, §4.2, pp. 806–807](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=31) proves linear independence for distinct cuspidal representations including real norm twists. For a unitary cuspidal support \(\Sigma\), let \(m_\Sigma(u)\) count \(\Sigma\nu^u\). The number of centred strings of length \(d\) on that support is \(m_\Sigma((d-1)/2)-m_\Sigma((d+1)/2)\). This recovers our single block and excludes competing Arthur supports.

The compact real group has zero imaginary infinitesimal-character norm, as does \(\Psi\). There are no rational proper Levi contributions in KMSW (3.3.1). Thus the invariant distribution at fixed \((t,c)\) is the actual trace. Under the stable spectral assumptions in §1, (3.3.6) gives the mass on the appropriate endoscopic image and **(3.3.7) gives zero off that image**. Corollary 3.3.2 excludes unsupported invariant trace parameters. For the recovered single block the component quotient is trivial and the connected centralizer modulo centre trivial. Hence the coefficient and epsilon character in Proposition 3.6.1 are one. Lemma 3.5.6 permits \(+I\) as representative. On decomposable tests the formula preceding that lemma gives
\[
 \operatorname{tr}R_{\mathrm{disc},\Psi}^{G}(f')
   =\prod_v (T_{+I}S_{\Psi_v})(f'_v).
\]
The real and finite minus signs multiply to \((-1)^{b(1+m+a)}=1\) since \(b+m+a\) is even. All remaining factors are positive character sums. No global character constraint survives.

To extract actual irreducibles, project to an arbitrary compact real type by Peter–Weyl and fix a sufficiently small finite open level, hyperspecial outside a finite set. The automorphic corner is finite-dimensional by compactness. The other side is a finite sum there because only the distinguished spherical member contributes outside that set. Use the full algebra of tests compressed by these idempotents, allowing spherical operators at additional primes. The nonzero fixed-vector modules of inequivalent irreducibles are simple and inequivalent for the corner algebra, by the idempotent correspondence. Linear independence of their traces identifies the multiplicities of the representations, including the dimensions of the fixed spaces through their own traces. Taking smaller levels and all compact real types exhausts the products and excludes additional occurrences. This also gives unitarizability for the occurring factors.

Consequently precisely the choices at \(S,A\) and finitely many replacements at \(Z_f\) occur, each once. Infinitely many replacements violate the restricted-product condition. At even \(b\) the choices at \(S\) alone preserve the ordinary system. At odd \(b\) exactly the choices at \(A,Z_f\) preserve it. Any automorphic representation with identical all-place ordinary data has the same spherical classes almost everywhere, by unramified compatibility. It therefore lies in this exhausted class. This proves the theorem.

## 9. Weight eight, level fifteen

Take \(b=6,\ S=\{3,5\},\ A=\varnothing\). Here \(a=0\). Martin's formula gives new dimension \(7\cdot8/12-2/3=4\). Write \(H=\eta_D(z)\eta_D(3z)\eta_D(5z)\eta_D(15z)\) with \(\eta_D\) the Dedekind eta function. The eta-product criterion and cusp orders give \(H\in S_2(\Gamma_0(15))\), with order one at all four cusps. See [Savitt, Theorem 1.1 and Remark 1.2](https://math.jhu.edu/~savitt/papers/pdfs/newman.pdf#page=2). Order the following forms by increasing divisors \(d\mid15\) in each group, omitting \(d=1\) in the third group:
\[
 HE_6(dz),\quad H^2E_4(dz),\quad H^3(E_2(z)-dE_2(dz)),\quad H^4 .
\]
Here the Eisenstein series have constant term one. The index is 24, the cusp count four, and there are no elliptic points (use 3 for order two and 5 for order three). Thus the genus is \(1+24/12-4/2=1\). The dimension formula gives \(7(g-1)+(8/2-1)4=12\). This dimension step is essential since the valence bound alone allows order 13 at infinity.

Let \(B_j\) denote the forms and \(B_{ij}=[q^i]B_j\) for \(1\le i,j\le12\). Put \(C_{ij}=[q^{2i}]B_j+22B_{ij}+128[q^{i/2}]B_j\), with nonintegral coefficient indices zero. Exact series multiplication through degree 24 gives
\[
 \det B=406132401345154177775645491200000\equiv4\pmod{17},
 \qquad \det C_{2:12,2:12}\equiv3\pmod{17}.
\]
The forms therefore constitute a basis. For
\[
 v=(13,-351,-1625,43875,4200,-37800,105000,-945000,
 -171500,-171500,171500,0)^t
\]
one gets \(Cv=0\) and \((Bv)_1=41912\). Thus the \(-22\) eigenspace for \(T_2\) is one-dimensional. Every commuting Hecke operator preserves it. An old system would supply at least two independent degeneracy images with that same eigenvalue at 2. The resulting normalized newform is
\[
 f=\frac{\sum_jv_j B_j}{41912}
 =q-22q^2+27q^3+356q^4-125q^5-594q^6-420q^7-5016q^8+729q^9+\cdots .
\]

For \(\Pi=\mathrm{BC}\pi_f\otimes\chi\) the compact highest weight \((0^6,-1^6)\) has dimension \(\binom{12}{6}=924\). At 3 and 5 the common ordinary parameter is
\[
 \rho(S_3\oplus S_1\oplus S_2(\nu^{5/2}\oplus\nu^{-5/2}\oplus\nu^{3/2}\oplus\nu^{-3/2})).
\]
The ordinary partition \((3,2,2,2,2,1)\) gives ranks \(6,1,0\) for \(N,N^2,N^3\), compared with \(6,0,0\) for evaluation. Every fixed ordinary fibre has exactly four multiplicity-one cuspidals on the same \(U(12)\) under §1. The total size of the near-equivalence class can depend on \(Z_f\).

For \(b=6,\ S=\{5\},\ A=\varnothing\), use instead the quaternion algebra ramified at \(\infty,5,7,23\). The unique auxiliary member at 7 has parameter \(\rho_7(S_2\oplus\nu^{5/2}\oplus\nu^{-5/2}\oplus\nu^{3/2}\oplus\nu^{-3/2})\). Each ordinary fibre then has size two.

## 10. Arithmetic projection and an obstruction at every coefficient prime

For even \(b\), fix a coefficient identification \(\overline{\mathbf Q}_\ell\simeq\mathbf C\) and geometric Frobenius conventions. Use a finite coefficient extension containing the relevant algebraic eigenvalues and character values after arithmetic normalization, extending scalars to the algebraic closure for isomorphism classes. Write \(r_f\) for the classical weight-\((k-1)\) modular representation and \(r_\chi\) for the weight-one character corresponding to \(\chi\nu^{-1/2}\). Then
\[
 R=(r_f|_{\Gamma_K}\otimes r_\chi)((b+2)/2)
\]
has weight zero and corresponds to the unitary source. With shift \(\nu^{-(b-1)/2}\) the arithmetic projection is \(\bigoplus_{j=0}^{b-1}R(-j)\). With shift \(\nu^{(1-2b)/2}\) it is \(\bigoplus_{j=0}^{b-1}(r_f|_{\Gamma_K}\otimes r_\chi)(1-j)\). [Carayol, Théorème (A)](https://numdam.org/item/10.24033/asens.1512.pdf#page=3) gives the modular comparison with monodromy away from \(\ell\).

Suppose a continuous semisimple general-linear Galois representation has the same almost-everywhere characteristic polynomials as either projection. Chebotarev and Brauer–Nesbitt identify it with the semisimplification of that projection. All its irreducible global summands have dimension at most two. Restricting to a decomposition group preserves this direct sum. The ordinary WD functor is additive, also for potentially semistable representations above \(\ell\), and each summand has square-zero nilpotent operator by dimension. Thus \(N^2=0\) wherever this WD comparison is defined. At every selected \(p\in S\) the ordinary member has \(\operatorname{rank}N^2=1\). Neither Tate twists nor Frobenius semisimplification change this distinction. The obstruction includes the case \(S=\{\ell\}\) without an additional compatibility theorem above \(\ell\). It makes no assertion of impossibility for arbitrary nonsemisimple extensions.

## Verification scope

The companion program **compact-unitary-replay.js** uses only integer series arithmetic, determinant elimination, residue calculations and finite combinatorial controls. Run it with Node.js. Its checks establish the displayed numerical certificate and test the parity and partition formulas over the reported range. The all-length deductions, transfer identities and automorphic arguments are mathematical proofs or named hypotheses as marked above. No formal proof of endoscopic classification is claimed.
