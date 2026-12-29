# Reverse depth zero for split odd GSpin

Let \(F/\mathbf Q_p\) be finite, with \(p\) odd. Write
\[
G_n=\mathrm{GSpin}_{2n+1}(F),\qquad
H_n=\mathrm{SO}_{2n+1}(F),
\]
and fix compatible Whittaker data. Let \(T_n\) denote the defining generic transfer to \(\mathrm{GL}_{2n}(F)\), with the positive similitude convention
\[
T_n(\pi)^\vee\otimes(\omega_\pi\circ\det)
\simeq T_n(\pi)
\]
for unitary generic supercuspidal \(\pi\).

**Theorem.** Let \(\pi\) be an irreducible unitary generic supercuspidal representation of \(G_n\). Then
\[
\operatorname{depth}(\pi)=0
\quad\Longleftrightarrow\quad
\operatorname{depth}(T_n(\pi))=0.
\]
Equivalently, the reverse implication holds whenever the Weil parameter of the defining transfer is trivial on wild inertia.

Consequently, for fixed unitary central character and Whittaker datum, a generic supercuspidal representation whose defining transfer is tame is uniquely determined by that transfer.

The result uses the [characteristic-zero depth-zero comparison](odd-gspin-depth-zero.md) and the forward integral transfer theorem of [Girsch–Kurinczuk, Corollary 6.16](https://arxiv.org/pdf/2610.31615#page=43) (preprint). It uses neither a converse to that congruence theorem nor an unrestricted GSpin local Langlands correspondence.

## 1. The tame image at trivial multiplier

We first establish the auxiliary existence statement.

**Lemma 1.** Suppose
\[
\Pi=\Delta_1\times\cdots\times\Delta_r
\]
is a product of distinct unitary depth-zero supercuspidals of general linear groups, with total degree \(2m\), each satisfying
\[
L(s,\Delta_i,\wedge^2)
\quad\text{has a pole at }s=0.
\]
Then \(\Pi=T_m(\delta)\) for a generic unitary depth-zero supercuspidal \(\delta\) of \(G_m\) with trivial central character.

**Proof.** Under general-linear local Langlands, write \(U_i=\operatorname{rec}(\Delta_i)\). These are distinct irreducible tame symplectic Weil representations, by [Aubert–Baum–Plymen–Solleveld, Theorem 2.9](https://arxiv.org/pdf/1311.1606#page=13) and the exterior-square local factor comparison of [Henniart, Theorems 1.1 and 2.1](https://www.numdam.org/item/AFST_2023_6_32_4_639_0.pdf#page=7).

The direct sum of the alternating forms defines a bounded parameter
\[
\phi:W_F\longrightarrow
\mathrm{Sp}_{2m}(\mathbf C)
\subset\mathrm{GSp}_{2m}(\mathbf C)
\]
with trivial Deligne factor. Its centralizer modulo scalars is finite by multiplicity one and Schur's lemma. It is therefore discrete.

We check regularity explicitly. For an irreducible tame symplectic \(U\) of dimension \(d\), the inertia characters form one Frobenius orbit of length \(d\), each with multiplicity one. Their inverses occupy the opposite positions of this orbit. Indeed, inversion commutes with the transitive Frobenius cycle and has no fixed points, since a fixed inertia line would have to carry a nondegenerate alternating form.

Writing \(\Phi\) for Frobenius, we have \(\Phi^d=aI\). For a nonzero inertia eigenvector \(x\), invariance of the symplectic form gives
\[
B(x,\Phi^{d/2}x)
=B(\Phi^{d/2}x,\Phi^dx)
=-aB(x,\Phi^{d/2}x).
\]
Thus \(a=-1\). The inertia orbit determines the representation, since it determines the cyclic Frobenius model together with this scalar. Distinct \(U_i\) consequently have disjoint inertia orbits.

The inertia centralizer in \(\mathrm{GSp}_{2m}\) is a torus. We have constructed a tame regular semisimple elliptic parameter in the sense of [DeBacker–Reeder, §4.1](https://annals.math.princeton.edu/wp-content/uploads/annals-v169-n3-p03.pdf#page=30).

The depth-zero supercuspidal correspondence gives a generic member for the fixed datum by [Kaletha, Lemma 4.2.1](https://arxiv.org/pdf/1912.03274#page=47). The prime hypotheses in Kaletha's §4 hold for split type \(B\) at odd \(p\). Toral wildness follows immediately from trivial wild inertia.

[Solleveld–Xu, Theorem 10.4 and Propositions 10.7 and 10.11](https://arxiv.org/pdf/2411.19846#page=77) give supercuspidality, boundedness compatibility and the trivial central character. The defining transfer comparison of the depth-zero note now gives
\[
\operatorname{rec}T_m(\delta)=\bigoplus_iU_i,
\]
hence \(T_m(\delta)=\Pi\). \(\square\)

This use of the depth-zero correspondence is valid also at \(p=3\). In particular, the proof never infers tameness of a multiplier from its \(m\)-th power.

## 2. Reverse depth for trivial central character

**Lemma 2.** Let \(\sigma\) be any irreducible generic representation of \(G_n\) with trivial central character. If \(T_n(\sigma)\) has depth zero, then \(\sigma\) has depth zero.

**Proof.** First consider a supercuspidal \(\sigma\). It descends through the central quotient
\[
a:G_n\longrightarrow H_n.
\]
Surjectivity on \(F\)-points follows from Hilbert 90. Inflation preserves genericity and supercuspidality.

The defining transfer of this inflation agrees with the odd orthogonal transfer. Indeed, on the corresponding maximal Levi subgroups the quotient is
\[
\mathrm{id}_{\mathrm{GL}_b}\times a.
\]
Normalized induction therefore commutes with inflation, preserving reducibility. The tests at exponent \(1\) in [Asgari–Cogdell–Shahidi, Propositions 4.26 and 4.27](https://arxiv.org/pdf/1412.6191#page=16) detect precisely the same transfer constituents when the multiplier is trivial. Their Theorem 3.2 gives the required multiplicity-free symplectic description.

By [Moy–Prasad, Theorem 5.2](https://doi.org/10.1007/BF02566411), every constituent of the supercuspidal support of \(T_n(\sigma)\) has depth zero. Lemma 1 realizes this transfer on a depth-zero generic supercuspidal of \(G_n\) with trivial center. Descending both representations to \(H_n\), [Jiang–Soudry, Proposition 6.1](https://annals.math.princeton.edu/wp-content/uploads/annals-v157-n3-p02.pdf#page=48) identifies them.

For the general case, write the supercuspidal support of \(\sigma\) as
\[
\rho_1\boxtimes\cdots\boxtimes\rho_s\boxtimes\sigma_0,
\]
with residual group \(G_m\). The residual representation \(\sigma_0\) is generic and has trivial central character. By [Girsch–Kurinczuk, Theorem 6.3, equation (6.2) and Lemma 6.7](https://arxiv.org/pdf/2610.31615#page=33), the exact supercuspidal support of the transfer is
\[
\bigsqcup_j\{\rho_j,\rho_j^\vee\}
\sqcup S(T_m(\sigma_0)).
\]
For \(m=0\) the residual transfer term is omitted.

Moy–Prasad depth preservation under parabolic induction shows that every \(\rho_j\) and \(T_m(\sigma_0)\) has depth zero. The supercuspidal case just proved applies to the residual factor when \(m>0\). The depth of the inducing support, and hence of \(\sigma\), is zero. \(\square\)

This lemma covers nonunitary inducing general-linear representations and non-supercuspidal generic lifts.

## 3. Lifting generic modular representations

Fix an identification of coefficient fields transporting the characteristic-zero correspondence to \(\overline{\mathbf Q}_2\). Choose compatible additive characters, roots of unity and square root of \(q\). Put
\[
\mathcal O=\mathcal O_{\mathbf Q_2^{\mathrm{ur}}(\sqrt q,\mu_4)},
\qquad k=\overline{\mathbf F}_2.
\]
This is a henselian DVR with residue field \(k\). It contains the required \(p\)-power roots of unity, whose reduction preserves nondegeneracy because \(p\ne2\).

Write \(J_2(V)\) for the unique irreducible generic constituent of the reduction of an integral generic representation \(V\).

**Lemma 3.** Every irreducible generic \(k\)-representation \(\tau\) of \(H_n\) occurs as \(J_2(\widetilde\tau)\) for some integral irreducible generic \(\overline{\mathbf Q}_2\)-representation \(\widetilde\tau\) of \(H_n\).

**Proof.** Choose the depth summand containing \(\tau\), and let \(E\) denote the endomorphism algebra of the corresponding integral Gelfand–Graev representation over \(\mathcal O\).

By [Girsch–Kurinczuk, Lemma 3.3(3)–(4)](https://arxiv.org/pdf/2610.31615#page=10), this algebra is commutative, torsion-free and of finite type, with the required scalar extension property. The underlying unconditional result is [Dat–Helm–Kurinczuk–Moss, Theorem 5.17](https://arxiv.org/pdf/2406.09283#page=22). The banality restriction in that paper begins in the following subsection.

By [Girsch–Kurinczuk, Corollary 3.10](https://arxiv.org/pdf/2610.31615#page=13), \(\tau\) corresponds to a \(k\)-point \(x\) of \(E\).

We give the commutative algebra argument for lifting \(x\). Let \(A=E_{\mathfrak m_x}\), \(d=\dim A\), and let \(\lambda\) be a uniformizer of \(\mathcal O\). Flatness makes \(\lambda\) a non-zero-divisor. Choose \(f_1,\ldots,f_{d-1}\) lifting a system of parameters modulo \(\lambda\).

The quotient \(A/(f_i)\) has Artinian special fiber. Clear denominators in the \(f_i\) on an affine neighborhood of \(x\) in \(\operatorname{Spec} E\). Its finite-type quotient is quasi-finite at \(x\), and [henselian quasi-finiteness, Stacks Project Lemma 10.153.5](https://stacks.math.columbia.edu/tag/04GJ) identifies the local factor at \(x\) with a finite local \(\mathcal O\)-algebra. Krull's height theorem shows that \(\lambda\) cannot be nilpotent in the quotient. Otherwise \(d-1\) elements would generate an \(\mathfrak m_x\)-primary ideal in dimension \(d\).

Taking a minimal prime avoiding \(\lambda\) and embedding the resulting fraction field in \(\overline{\mathbf Q}_2\) gives a homomorphism
\[
E\longrightarrow\mathcal O_K
\]
for a finite extension \(K/\operatorname{Frac}(\mathcal O)\), reducing to \(x\). Ramification is allowed.

Specialize the universal co-Whittaker representation at this characteristic-zero point and take its generic irreducible head. [Girsch–Kurinczuk, Lemmas 3.8–3.11](https://arxiv.org/pdf/2610.31615#page=12) give absolute irreducibility of the head, integrality through the integral character of \(E\), and reduction of its generic character to \(x\). Corollary 3.10 identifies that reduction with \(\tau\). \(\square\)

Lemma 3 makes no assertion about supercuspidality of the lift or irreducibility of the entire reduction.

## 4. Proof of the theorem

The forward implication is the depth-zero comparison.

Suppose \(T_n(\pi)\) has depth zero, and write \(\omega=\omega_\pi\). By [Heiermann–Kim, Theorems 4.2 and 4.7](https://arxiv.org/pdf/1312.6482#page=11), its supercuspidal transfer blocks have Weil representations satisfying
\[
U_i\simeq U_i^\vee\otimes\omega.
\]
Each \(U_i\) is tame. Restriction to wild inertia shows that \(\omega\) is tame.

Let \(N:G_n\to F^\times\) be the Clifford norm. In the root coordinates of [Asgari–Shahidi, Definition 2.1 and Propositions 2.2–2.3](https://arxiv.org/pdf/math/0411035#page=6),
\[
N=2e_0+\sum_{i=1}^ne_i,\qquad N(z)=z^2,
\]
and its restriction to the standard Levi \(\mathrm{GL}_b\times G_m\) is \(\det\cdot N_m\).

Choose a tame unitary character \(\eta\) such that \(\omega\eta^2\) is trivial on a uniformizer and has \(2\)-power order on the residue-field units. This is possible by taking a square root of the inverse uniformizer value and inverting the odd-primary part of the residue-field character by a square.

Put
\[
\pi'=\pi\otimes(\eta\circ N).
\]
Then
\[
\omega_{\pi'}=\omega\eta^2,\qquad
T_n(\pi')=T_n(\pi)\otimes(\eta\circ\det).
\]
The second equality follows by simultaneously twisting the normalized induction tests of Asgari–Cogdell–Shahidi, Proposition 4.27. Both twists preserve depth zero. The assertion for \(N\) also follows from [Kaletha, Lemma 3.5.3](https://arxiv.org/pdf/1602.03144#page=33).

The finite \(2\)-power central character makes \(\pi'\) integral by Vignéras II.4.12, explicitly recalled in [Dat–Helm–Kurinczuk–Moss, p. 11](https://arxiv.org/pdf/2406.09283#page=11). Its reduction has trivial central character. Hence
\[
J_2(\pi')=a^*\tau
\]
for an irreducible generic \(k\)-representation \(\tau\) of \(H_n\).

Choose \(\widetilde\tau\) by Lemma 3 and set
\[
\sigma=a^*\widetilde\tau.
\]
Inflation preserves invariant lattices and commutes with reduction. Because the quotient identifies unipotent radicals and their Whittaker characters, it gives
\[
J_2(\sigma)=J_2(\pi').
\]

Apply [Girsch–Kurinczuk, Corollary 6.16(1)–(2)](https://arxiv.org/pdf/2610.31615#page=43) to these two representations of \(G_n\). Their transfers are integral and
\[
J_2(T_n(\sigma))=J_2(T_n(\pi')).
\]

The integral depth decomposition of [Dat, Appendix A, Lemma A.3](https://webusers.imj-prg.fr/~jean-francois.dat/recherche/publis/finitude.pdf#page=51) is defined over \(\mathbf Z[1/p]\). Its idempotents commute with scalar extension and act on every subquotient. Thus any two integral irreducible representations sharing a modular constituent have equal depth. Girsch–Kurinczuk use precisely this observation on p. 44.

It follows that
\[
\operatorname{depth}(T_n(\sigma))
=\operatorname{depth}(T_n(\pi'))=0.
\]
Since \(\sigma\) has trivial central character, Lemma 2 gives \(\operatorname{depth}(\sigma)=0\). Applying the integral depth decomposition again to the common generic constituent of \(\sigma\) and \(\pi'\) gives
\[
\operatorname{depth}(\pi')=0.
\]
Undoing the tame twist proves the reverse implication.

The uniqueness conclusion follows by applying the existing depth-zero injectivity theorem to both representations. \(\square\)

## Consequence for the nonsquare GSpin₇ locus

In the [support-parity criterion](odd-gspin-nonsquare.md), at a nonsquare place for split \(\mathrm{GSpin}_7\), the residual degree-six case forces the two local representations under comparison to be supercuspidal. If the residue characteristic is odd and their common defining transfer is tame, the reverse implication above forces both representations to be depth zero, so fixed-multiplier injectivity applies. One may also allow the common transfer to become tame after the same unitary twist on both sides, by applying the corresponding Clifford-norm twist and undoing it after comparison. All other conditions and global comparison inputs in the support criterion remain in force. This does not establish arbitrary positive-depth comparison, the dyadic case, or uniqueness for general nonsquare wild transfers.
