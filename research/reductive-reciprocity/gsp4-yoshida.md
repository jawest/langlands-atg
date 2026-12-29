# Tempered Yoshida packets for split \(\mathrm{GSp}_4\)

**Verdict.** This family admits a conditional two-way correspondence between unordered equal-determinant pairs and globally occurring packets. Individual automorphic representations require an additional even-parity choice of local enhancements. The arithmetic comparison here is at almost all places; local packet enhancements are given by the automorphic classification.

## 1. The automorphic theorem

Let \(F\) be a number field. Let \(\tau_1,\tau_2\) be inequivalent unitary cuspidal automorphic representations of \(\mathrm{GL}_2(\mathbb A_F)\) with common central character \(\chi\). Assume both are tempered at every place. Put
\[
\psi=\tau_1[1]\boxplus\tau_2[1],
\qquad
D=\{v:\tau_{1,v},\tau_{2,v}
       \text{ are both square-integrable modulo center}\}.
\]

The set \(D\) is finite and includes every qualifying real place.

At each \(v\), write \(\phi_{i,v}=\operatorname{rec}_v(\tau_{i,v})\). The two alternating planes define the local parameter
\[
\phi_v=\phi_{1,v}\oplus\phi_{2,v}
                  \longrightarrow\mathrm{GSp}_4(\mathbf C),
\qquad
\operatorname{sim}\phi_v=\chi_v.
\]

The split local packet is a singleton outside \(D\). At each \(v\in D\) it contains precisely two representations, denoted \(\Pi_v^+\) and \(\Pi_v^-\), with \(+\) the generic member in Whittaker normalization.

For \(T\subseteq D\), let \(\Pi(T)\) choose the negative member precisely at \(T\).

**Theorem.** The multiplicity in the split discrete spectrum is
\[
\boxed{\displaystyle m(\Pi(T))=\frac{1+(-1)^{|T|}}2.}
\]
Every occurring member is cuspidal. Consequently the number of occurring members is
\[
\begin{cases}
1 & D=\varnothing,\\
2^{|D|-1} & D\ne\varnothing.
\end{cases}
\]
The all-positive choice is the unique globally generic member.

In particular, every local negative choice is globally realizable when \(|D|\ge2\). If \(|D|=1\), the negative member exists locally and has no globally occurring completion in this packet.

## 2. Local relevance and localization of the global generator

The global component group is \(C_2\), represented by the block operator
\[
s=\operatorname{diag}(I_2,-I_2).
\]
Its localization requires some care when the global summands become isomorphic locally.

| Local blocks | Component group modulo center | Image of \(s\) |
|---|---|---|
| Two inequivalent irreducible planes | \(C_2\) | Nontrivial |
| Two equivalent irreducible planes | \(C_2\) | Nontrivial |
| At least one reducible plane | \(1\) | Trivial |

For inequivalent irreducible planes, Schur's lemma gives the scalar pairs \((a,b)\) satisfying \(a^2=b^2\). Quotienting by simultaneous scalars leaves the relative sign.

For equivalent irreducible planes, write the representation as \(U\otimes M\), with \(U\) alternating and \(M\) a symmetric multiplicity plane. The centralizer is \(\mathrm{GO}(M)\). Its component character is
\[
g\longmapsto \det(g)/\operatorname{sim}(g).
\]
The operator \(s\) acts as a reflection on \(M\), with character \(-1\). Thus **coincident discrete-series factors still give a doubleton**, even though their combined parameter is nondiscrete.

A reducible tempered plane is a pair of characters \(\lambda,\chi_v\lambda^{-1}\). The corresponding isometry centralizers on multiplicity spaces are general linear or symplectic groups, hence connected. A possible remaining irreducible plane contributes a sign absorbed by simultaneous scalars.

At finite places irreducibility here concerns the full Weil–Deligne parameter, including its Deligne \(\mathrm{SL}_2\). Unitary Steinberg twists therefore qualify. At real places discrete-series planes qualify, including coincident ones. Complex places supply no signs.

The packet identifications follow from [Gan–Takeda, Lemma 6.2 and §7](https://annals.math.princeton.edu/wp-content/uploads/annals-v173-n3-p12-p.pdf#page=21) at finite places and [Kaletha, §5.6](https://public.websites.umich.edu/~kaletha/ri4.pdf#page=46) at real places. For the latter take \(Z=1\), using \(H^1(\mathbf R,\mathrm{GSp}_4)=1\). All the component characters occur on the split group. The finite theta description assigns the trivial character to the split lift and the nontrivial character to the quaternionic lift.

## 3. Global proof and hypotheses

[Gee–Taïbi, published Remark 6.1.8(b)](https://www.numdam.org/item/10.5802/jep.99.pdf#page=41) gives
\[
\mathcal S_\psi=C_2,\qquad \epsilon_\psi=1.
\]
Their [Definition 2.5.5](https://www.numdam.org/item/10.5802/jep.99.pdf#page=17) evaluates the product of the local characters on the localized global generator. The preceding calculation gives
\[
\langle s,\Pi(T)\rangle
=\prod_v\langle s_v,\Pi_v(T)\rangle
=(-1)^{|T|}.
\]
[Theorem 7.4.1, equations (7.4.2)–(7.4.3), case (2)](https://www.numdam.org/item/10.5802/jep.99.pdf#page=45) now gives the asserted multiplicity. For square $\chi$ they first use Theorem 2.6.1; for the remaining Yoshida case they explicitly invoke Chan–Gan, Theorem 3.1.

Cuspidality follows from the discrete-spectrum temperedness criterion, applied modulo the split center. See [Barbasch–Speh, §IX.3, Proposition of Rallis, p. 43](https://www.math.utah.edu/~ptrapa/math-library/barbasch/barbasch-speh-cuspidal-represenations.pdf#page=43). A nonzero proper constant term would have an exponent incompatible with both local temperedness and the strict square-integrability inequalities. Global genericity of the positive member follows separately from [Gee–Taïbi, Remark 7.4.7](https://www.numdam.org/item/10.5802/jep.99.pdf#page=47).

For totally real \(F\), [Roberts, Theorem 8.6(2)](https://www.brooksroberts.org/A2001a.pdf#page=5) proves the cuspidal parity statement directly with \(E=F\times F\). The assumed temperedness covers his dyadic hypothesis.

Three scope points matter.

- Global inequivalence suffices. There is no requirement of local inequivalence or exclusion of quadratic twists.
- Everywhere temperedness is an explicit hypothesis. Triviality of the Arthur \(\mathrm{SL}_2\) alone does not establish it.
- Gee–Taïbi normalize \(\chi\) to be trivial on the positive real split center. For general unitary \(\chi\), remove its norm-power part \(|\cdot|^{iu}\) by twisting each input by \(|\det|^{-iu/2}\) and the output by \(|\operatorname{sim}|^{-iu/2}\), then undo the twists. No global square-root hypothesis on \(\chi\) is needed.

## 4. Conditional arithmetic consequence

Assume classical \(\mathrm{GL}_2\) reciprocity in both directions on the chosen geometric and L-algebraic cuspidal locus, with determinant compatibility and matching at almost all places.

Consider unordered pairs of inequivalent absolutely irreducible geometric two-dimensional representations
\[
\{r_1,r_2\},\qquad
\det r_1=\det r_2=\delta,
\]
whose automorphic partners have a common arithmetic normalization
\[
A_i=\tau_i|\det|^a
\]
with $a\in\mathbf R$ and the \(\tau_i\) satisfying §1. Discrete multiplicities are computed in unitary normalization. The arithmetic packet is the common essentially unitary twist, which transports cuspidality and packet labels.

The determinant pairings give alternating forms on the two planes with values in the common multiplier line. Their orthogonal sum makes \(r_1\oplus r_2\) a symplectic similitude parameter. Rescaling either pairing gives a conjugate object over the algebraically closed coefficient field.

The associated arithmetic packet consists of
\[
\left\{\Pi(T)|\operatorname{sim}|^a:
    T\subseteq D,\ |T|\text{ even}\right\}.
\]
Its central character is \(\chi|\cdot|^{2a}\), corresponding to \(\delta\).

Conversely, on this specified Yoshida locus, the almost-everywhere spin transfer determines the isobaric sum \(A_1\boxplus A_2\). Strong multiplicity one and uniqueness of cuspidal isobaric decomposition recover the unordered pair. Classical \(\mathrm{GL}_2\) reciprocity recovers the two Galois summands.

This gives a correspondence with occurring packets, or with individual members after adjoining an even subset \(T\). The arithmetic comparison asserted here is at almost all places. The complex local packet parameters are supplied by the automorphic classification. Recovering their enhancements from arithmetic data is a separate problem.

## 5. Explicit ramified control

Take the weight-two newform [11.2.a.a](https://www.lmfdb.org/ModularForm/GL2/Q/holomorphic/11/2/a/a/) and its twist by the primitive quadratic character \(\chi_5\) of conductor \(5\), recorded as [275.2.a.b](https://www.lmfdb.org/ModularForm/GL2/Q/holomorphic/275/2/a/b/).

The conductors prove global inequivalence. Both central characters are trivial. The inputs are everywhere tempered.

| Place | Local input | Packet |
|---|---|---|
| \(5\) | Unramified principal series and its ramified quadratic twist | Singleton |
| \(11\) | Two identical Steinbergs, since \(\chi_5(11)=1\) | Doubleton |
| \(\infty\) | Two identical weight-two discrete series, since \(\chi_5\) is even | Doubleton |
| Other finite places | Both spherical | Singleton |

The conductor at \(5\) of the twist has exponent two, from the two twisted unramified characters. At \(11\) the common parameter is the Steinberg plane, so the combined spin parameter is \(S_2\oplus S_2\).

Thus \(D=\{11,\infty\}\), and the complete multiplicity calculation is

| Sign at \(11\) | Sign at \(\infty\) | Multiplicity |
|---|---|---:|
| \(+\) | \(+\) | 1 |
| \(+\) | \(-\) | 0 |
| \(-\) | \(+\) | 0 |
| \(-\) | \(-\) | 1 |

Both occurring representations have identical unenhanced complex parameters at every place. They differ at the ramified finite place and infinity through their packet labels.

Use geometric Frobenius and the realization $R_f$ with good polynomial $X^2-a_p(f)X+p$; the dual of the arithmetic-Frobenius convention gives this normalization. The corresponding pair is $R_f,R_f\otimes\chi_5$ with equal determinant since $\chi_5^2=1$. The unitary roots are divided by $\sqrt p$, so both occurring packet members are twisted by $|\operatorname{sim}|^{-1/2}$ to give the arithmetic packet.

**Release boundary.** The parity theorem and the conditional packet correspondence close on the stated locus. The example exhibits genuine enhancement ambiguity even with repeated local discrete-series blocks. No all-finite Galois pairing-transport assertion enters the proof.

This is a conditional paper proof, not a downstream Lean formalization.
