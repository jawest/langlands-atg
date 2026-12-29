# Conditional reciprocity for unitary groups on the generic discrete Arthur locus

*Number fields, stable base change and pure inner twists.*

## Abstract

We give a conditional arithmetic parametrization of the generic discrete Arthur spectrum of unitary groups attached to Hermitian spaces over quadratic extensions of number fields. The arithmetic input is the classical interpretation of specified general linear reciprocity, signed Asai and local compatibility statements at a fixed upstream revision. The automorphic realization uses the separate endoscopic classification of Mok and Kaletha–Mínguez–Shin–White.

The arithmetic objects are multiplicity-free sums of geometric irreducible representations with a common multiplier and a prescribed conjugate-duality sign. We determine their formal global parameters, the exact condition for occurrence on a given pure inner twist, and a criterion for completing finitely many prescribed local choices. At every finite place the comparison after stable base change includes the Weil–Deligne monodromy operator under the strong general linear hypotheses.

A separate example over \(\mathbf Q(i)/\mathbf Q\) exhibits a generic discrete parameter for which every local packet on a compact-at-infinity \(U(4)\) is nonempty, yet the global multiplicity condition excludes every possible choice of local members.

## 1. Conventions and statement

Let \(E/F\) be a quadratic extension of number fields, with nontrivial automorphism \(c\). Fix \(N\geq 1\), a prime \(\ell\), an identification
\[
\iota:\overline{\mathbf Q}_\ell\xrightarrow{\sim}\mathbf C,
\]
and an integer \(w\). Write
\[
\delta=(-1)^{N-1},\qquad x=-w/2,\qquad
\nu_L=|\cdot|_{\mathbf A_L}.
\]

On a general linear group a norm twist is composed with the determinant. Use the local Langlands normalization in which the Satake eigenvalues of the arithmetic automorphic representation agree with the eigenvalues of geometric Frobenius. Write \(\mu_w\) for the rank-one Galois character corresponding to \(\nu_F^{-w}\). Its eigenvalue at an unramified geometric Frobenius is \(q_v^w\). Thus $\mu_w=\epsilon_\ell^{-w}$ with $\epsilon_\ell$ the usual cyclotomic character. Replacing $\mu_w$ by $\omega_{E/F}\mu_w$ preserves the restricted multiplier and reverses the sign in (1), so the extension to $F$ is fixed. At a nonsplit real place take $s$ to be complex conjugation. Then $s^2=1$ and (1) gives $J_i^t=(-1)^{N-1+w}J_i$. An odd-dimensional block requires $w\equiv N-1\pmod 2$.

Let \(G^*=U_{E/F}(N)\) be quasi-split. Fix the stable embedding of Kaletha–Mínguez–Shin–White, abbreviated KMSW, with
\[
\kappa=+1,\qquad \chi_+=1.
\]
Fix a global Whittaker datum for \(G^*\) and a pure inner twist \((G,\xi,z)\) arising from an \(N\)-dimensional Hermitian space, including the trivial twist. Use compatible localizations throughout.

A generic Arthur parameter has trivial auxiliary Arthur \(\mathrm{SL}_2\). Its local Weil–Deligne parameter may have nontrivial monodromy. We use *discrete parameter* in the sense of the set \(\Psi_2\) of KMSW.

### 1.1. Arithmetic objects

Consider unordered sums, up to isomorphism,
\[
R=\bigoplus_{i=1}^r R_i,\qquad \sum_i n_i=N,
\]
where the \(R_i\) are pairwise nonisomorphic, absolutely irreducible geometric representations
\[
R_i:\Gamma_E\longrightarrow
\mathrm{GL}_{n_i}(\overline{\mathbf Q}_\ell).
\]

Here geometric means continuous, unramified outside finitely many places and de Rham at the places above \(\ell\), in the arithmetic comparison of §2.

For a lift \(s\in\Gamma_F\) of \(c\), require the existence of an invertible matrix \(J_i\) for each \(i\) satisfying
\[
\begin{aligned}
R_i(g)^tJ_iR_i(sgs^{-1})&=\mu_w(g)J_i
&& (g\in\Gamma_E),\\
\mu_w(s)J_i^t&=\delta J_iR_i(s^2).
\end{aligned}
\tag{1}
\]

The existence of these matrices is the condition. The matrices, their scales and the enhancements of local packets are not part of the arithmetic object.

The sign in (1) is determined by the **total rank \(N\)**. In particular, blocks of odd rank are allowed when \(N\) is even.

Write \(\mathcal R_{N,w}(E/F)\) for this set.

### 1.2. Automorphic parameters

Consider formal unordered sums
\[
\psi=\boxplus_{i=1}^r\Pi_i[1]
\]
with the following properties.

1. Each \(\Pi_i\) is a unitary cuspidal automorphic representation of \(\mathrm{GL}_{n_i}(\mathbf A_E)\).
2. The \(\Pi_i\) are pairwise distinct and \(\sum_i n_i=N\).
3. Each \(\Pi_i\) is conjugate self-dual of sign \(\delta\), where sign \(\epsilon\) is detected by a pole of the signed Asai \(L\)-function \(L(s,\Pi_i,\mathrm{As}^{\epsilon})\) at \(s=1\).
4. Each arithmetic normalization
   \[
   A_i=\Pi_i\nu_E^{-w/2}
   \]
   is L-algebraic in the comparison of §2.

Write \(\mathcal P_{N,w}(E/F)\) for this set and
\[
\Pi_\psi=\boxplus_i\Pi_i
\]
for the associated general linear representation.

For the fixed stable embedding these are precisely the generic discrete parameters in the indicated arithmetic range, as verified in §3.

### Theorem 1. Conditional generic discrete reciprocity

Assume the arithmetic and endoscopic hypotheses of §2.

**(i) Arithmetic parametrization.** There is a bijection
\[
\mathcal R_{N,w}(E/F)
\ \xleftrightarrow{\ \sim\ }\
\mathcal P_{N,w}(E/F).
\]
It sends each \(R_i\) to the unitary normalization \(\Pi_i=A_i\nu_E^{w/2}\) of its general linear partner.

**(ii) Quasi-split realization.** Every such parameter contributes to the discrete spectrum of \(G^*\). The tensor product of the members with trivial local packet characters occurs with multiplicity one. It is the unique occurring member locally generic everywhere for the fixed Whittaker data.

**(iii) Pure inner realization.** On the fixed pure inner twist \(G\), the corresponding discrete spectrum consists exactly of the restricted products of actual local packet members satisfying the product law (4) below. Each such product occurs with multiplicity one. The set may be empty even when the local packets are nonempty everywhere. Criterion (5) determines whether finitely many prescribed local choices admit a completion.

**(iv) Cuspidality and recovery.** Under the full temperedness hypothesis in §2, every occurring member is cuspidal. The arithmetic objects that pass the completion test correspond bijectively to the nonempty sets of occurring members indexed by their parameters. An individual occurring representation determines its arithmetic object uniquely for the fixed \(w,\ell,\iota\). A parametrization by individual representations is obtained by adjoining the admissible local labels to the arithmetic objects.

**(v) Local comparison.** At every finite place the comparison after stable base change is the Weil–Deligne isomorphism (6), including monodromy. It recovers the underlying local unitary parameter for the fixed embedding. In general it leaves the local enhancement undetermined.

The theorem concerns multiplicity-free conjugate self-dual blocks, trivial Arthur factors and pure inner twists. It excludes repeated blocks, exchanged pairs of non-self-dual blocks, more general inner forms and parameters outside the specified arithmetic range.

The common weight belongs to the normalization of the correspondence. Forgetting it can identify different Tate twists.

## 2. Independent hypotheses and their roles

### 2.1. Arithmetic input from the general linear challenge

Fix the upstream revision [`constantterm/gln` at `9924a353b78b2920c20fdf585ae0e302d6206451`](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean).

We assume the classical interpretations of the following statements, with compatible coefficient identifications, field models, class field theory and local Langlands normalizations. The pinned file presents challenge statements with proof placeholders. The present argument is conditional on the indicated mathematical assertions.

**GL1. Existence, uniqueness and irreducibility.** Assume the semisimple geometric and L-algebraic isobaric correspondence over \(E\) and \(F\), with uniqueness in both directions. Irreducible arithmetic representations correspond exactly to cuspidal blocks. Matching is by geometric Frobenius at almost all places, with the usual compatibility under field conjugation, duality and integral norm twists.

These are the relevant clauses of [IsobaricReciprocityFor](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L22460-L22477) and [Model.AdicReciprocity](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23711-L23730). The geometric and matching conditions appear in [IsGeometric, Matches and IsExact](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L19484-L19517).

**GL2. Exact normalization and temperedness.** For each arithmetic cuspidal block \(A\), assume the exact comparison with its integral weight \(w_A\), including the assertion that
\[
A\nu_E^{w_A/2}
\]
is unitary and tempered at every finite and infinite place.

The relevant clauses are [IsExact.tempered, finite, weights and sign](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L19504-L19517), with [the definition of temperedness](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L2615-L2618).

**GL3. Strong finite-place compatibility.** Assume that a geometric semisimple matching pair admits the strong `Corresponds` models at every finite place. For each such place \(u\), assume existence of the attached Weil–Deligne representation, Frobenius semisimplicity and equality of its complex parameter with the local Langlands parameter of the automorphic partner.

Use the Grothendieck construction away from \(\ell\) and the potentially semistable Fontaine construction above \(\ell\). The latter includes the monodromy operator.

The precise clauses are [Corresponds](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L24773-L24783), [Existence and ExactOperations](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L24816-L24826) and [IsLocalReciprocityFinite](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L24663). The two constructions are distinguished in [IsWeilDeligne](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L9545-L9547). See also [IsFontaineWith.monodromy_eq](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L3826-L3838) and the [definition of the parameter via primitive monodromy quotients](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L1225-L1232).

**GL4. Signed Asai lifts and the pole dictionary.** For a unitary cuspidal \(\Pi\) of rank \(n\), assume existence of its two signed degree-\(n^2\) Asai lifts \(Y_\epsilon(0)\), which are unitary isobaric representations over \(F\). Use the signed tensor-permutation convention, with
\[
Y_\epsilon(x)=Y_\epsilon(0)\nu_F^{2x},
\qquad
Y_-(0)=Y_+(0)\otimes\omega_{E/F}.
\]

Assume the corresponding analytic pole dictionary. In particular, the multiplicity of the trivial \(\mathrm{GL}_1\) constituent of \(Y_\epsilon(0)\) equals the pole order at \(1\) of the signed Asai \(L\)-function. For a conjugate self-dual cuspidal \(\Pi\), the two pole multiplicities sum to one.

The signed representation is defined in [IsAsai](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L25139-L25140). The shift, quadratic twist and pole assertions occur in [Inductions and AsaiLifts](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L25214-L25234).

For clarity, the index zero in the pinned [pole multiset](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L21805-L21812) denotes the trivial norm character. At arithmetic shift zero its polar factor vanishes at \(s=1\). The assumed [analytic normalization and boundary nonvanishing](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L22044-L22059) ensure that this zero of the denominator gives the asserted pole. The [signed unramified factors](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L33968-L33974) identify the partial Euler products. The omitted factors are finite and nonzero at \(1\) under the assumed tempered local comparison for the relevant unitary lifts and tensor parameters, as in [ComplexLifts](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L24748-L24759).

**GL5. The polarized Asai constituent test.** Assume the quadratic-extension clause of [Multipliers](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L33956-L33962).

Explicitly, if \(R_i\) corresponds strongly to \(\Pi_i\nu_E^x\), and a rank-one character \(\mu\) corresponds strongly to a Hecke character \(\chi\) over \(F\), then
\[
\chi\text{ is a constituent of }Y_{i,\epsilon}(x)
\]
if and only if an invertible \(J_i\) exists with
\[
\begin{aligned}
R_i(g)^tJ_iR_i(sgs^{-1})&=\mu(g)J_i,\\
\mu(s)J_i^t&=\epsilon J_iR_i(s^2).
\end{aligned}
\]

The same pairing criterion appears in the parameter-family formulation [Signs.asai](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L34734-L34743).

The hypotheses on matching pairs in this clause matter. An equality of unramified characteristic polynomials, taken without the strong correspondence and multiplier assertions, does not supply the polarized constituent test.

For provenance, the multiplier clause enters [LGroupsMainTheorem](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L33974), then [Rest.Hom.Result](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L34213), [LawsOfLifts.Result](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L34579) and the [exported challenge statements](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L37658-L37675).

### 2.2. Unitary endoscopy

Assume separately the relevant endoscopic classification and transfer identities, including their trace-formula prerequisites.

For the quasi-split group use Chung Pang Mok, *Endoscopic Classification of Representations of Quasi-Split Unitary Groups*, [Theorem 2.5.1](https://arxiv.org/pdf/1206.0882#page=32), [Theorem 2.5.2 and Remark 2.5.3](https://arxiv.org/pdf/1206.0882#page=35), [Theorem 2.5.4](https://arxiv.org/pdf/1206.0882#page=36) and [Corollary 9.2.4](https://arxiv.org/pdf/1206.0882#page=263).

For pure inner twists use Tasho Kaletha, Alberto Mínguez, Sug Woo Shin and Paul-James White, *Endoscopic Classification of Representations: Inner Forms of Unitary Groups*, [Theorem 1.6.1](https://arxiv.org/pdf/1409.3731#page=80), [§1.7](https://arxiv.org/pdf/1409.3731#page=88) and [Theorem 5.0.5](https://arxiv.org/pdf/1409.3731#page=206).

The endoscopic input includes the quasi-split classification and its twisted stabilization requirements, together with the untwisted stabilized discrete trace identity for the inner twists, [KMSW (3.1.3)](https://arxiv.org/pdf/1409.3731#page=144), and the transfer and weighted fundamental-lemma inputs it uses. See the [KMSW introduction](https://arxiv.org/pdf/1409.3731#page=6) for the authors’ dependency discussion. We assume the identities in the required range without making a claim about their present proof status in greater generality.

There are two further parameter-specific requirements in KMSW Chapter 5.

- Hypothesis 3.6.3 requires the local classification at every localization.
- Theorem 2.6.2 supplies the local intertwining relation at every localization.

The paragraph preceding KMSW Theorem 5.0.5 explicitly records that these requirements are established for generic parameters and pure inner twists. This is the range of the starred global formulation used here.

Genericity of the global Arthur parameter alone does not imply local temperedness, as [KMSW Remark 1.7.2](https://arxiv.org/pdf/1409.3731#page=89) emphasizes. Our use of bounded local packets in Theorem 1 depends on GL2. Without it, one must use the extended local construction of KMSW §1.6 and revisit the assertions concerning local labels, irreducibility and cuspidality.

### 2.3. Division of the argument

The arithmetic assumptions GL1–GL5 identify the polarized Galois sums with the signed general linear data of §1.2. Mok and KMSW identify these data with unitary parameters, construct their local packets and determine their automorphic occurrence. The central-sign and completion calculations in §4 are consequences of the resulting component groups and multiplicity formula.

No unitary endoscopic classification or unitary multiplicity formula is deduced from the general linear challenge.

## 3. Arithmetic data and formal global parameters

Let \(R_i\) satisfy (1) and let \(A_i\) be its cuspidal partner under GL1. The first equation of (1) gives
\[
R_i^s\simeq R_i^\vee\otimes\mu_w|_{\Gamma_E},
\qquad R_i^s(g)=R_i(sgs^{-1}).
\]

The restriction of \(\mu_w\) corresponds to \(\nu_E^{-w}\). Matching Frobenius at almost all places and general linear uniqueness therefore give
\[
A_i^c\simeq A_i^\vee\nu_E^{-w}.
\]

Put
\[
\Pi_i=A_i\nu_E^{w/2}.
\]
It follows that
\[
\Pi_i^c\simeq \Pi_i^\vee.
\]

The positive real part of a cuspidal central character is a real power of the idèle norm. Conjugation preserves this exponent and inversion negates it. The displayed conjugate-duality identity forces the exponent to vanish. Hence \(\Pi_i\) is unitary. The same computation shows uniqueness of the unitarizing real exponent.

Consequently the weight attached to \(A_i\) by GL2 is precisely \(w\). In particular \(\Pi_i\) is tempered at every place under the hypotheses of the theorem.

For \(\epsilon\in\{+1,-1\}\), write \((1)_\epsilon\) for (1) with \(\epsilon\) replacing \(\delta\). The rank-one correspondence gives the pair \((\mu_w,\nu_F^{-w})\). Applying GL5 and GL4 yields
\[
\begin{aligned}
(1)_\epsilon\text{ admits an invertible }J_i
&\Longleftrightarrow
\nu_F^{-w}\text{ occurs in }Y_{i,\epsilon}(x)\\
&\Longleftrightarrow
\mathbf 1\text{ occurs in }Y_{i,\epsilon}(0)\\
&\Longleftrightarrow
L(s,\Pi_i,\mathrm{As}^{\epsilon})
\text{ has a pole at }1.
\end{aligned}
\tag{2}
\]
The middle equivalence uses \(2x=-w\).

Conversely, begin with \(\Pi_i\) as in §1.2. Apply GL1 and GL3 to the L-algebraic cuspidal representation
\[
A_i=\Pi_i\nu_E^{-w/2}.
\]
Its partner \(R_i\) is geometric and absolutely irreducible. Equation (2), in the reverse direction with \(\epsilon=\delta\), gives exactly (1).

The argument works for odd \(w\). The half-integral normalization is performed on the complex automorphic side. The Galois multiplier is the integral rank-one character \(\mu_w\).

Uniqueness in both directions and the common normalization preserve distinctness and recover the unordered sums.

### 3.1. The parity required by the stable embedding

For a conjugate self-dual cuspidal block of rank \(n_i\) and Asai sign \(\epsilon_i\), the embedding sign of the block in the notation of KMSW is
\[
\kappa_i=(-1)^{n_i-1}\epsilon_i.
\]
This is [KMSW Proposition 1.3.1](https://arxiv.org/pdf/1409.3731#page=67), using Mok’s signed Asai criterion.

Since the auxiliary Arthur factor is trivial, the block has the required parity for the total stable embedding exactly when
\[
\kappa_i=(-1)^{N-n_i}.
\]
Equivalently,
\[
\epsilon_i=(-1)^{N-1}=\delta.
\]

The discrete condition is precisely multiplicity one for each block and absence of the other parity and of exchanged pairs. This follows from [KMSW (1.3.6) and Lemma 1.3.2](https://arxiv.org/pdf/1409.3731#page=69).

Thus the signed general linear sums obtained above are exactly the formal generic discrete parameters in the prescribed arithmetic range. This proves Theorem 1(i).

### 3.2. Meaning and independence of the multiplier

The equations in (1) have an intrinsic interpretation that also checks their dependence on the choice of \(s\).

Let \(J=\bigoplus_i J_i\). Choose the matrix \(\Phi\) of the standard unitary pinning with
\[
\Phi^t=\delta\Phi.
\]
Let the nontrivial element of \(\operatorname{Gal}(E/F)\) act on
\(\mathrm{GL}_N\times\mathbf G_m\) by
\[
(g,a)\longmapsto(a\Phi g^{-t}\Phi^{-1},a).
\]

In the resulting semidirect product send \(h\in\Gamma_E\) to
\((R(h),\mu_w(h))\) in the identity component and \(s\) to
\((J^{-1}\Phi^{-1},\mu_w(s))\) in the nontrivial coset.

The first identity of (1) gives the required conjugation action. The square of the image of \(s\) has first coordinate
\[
\mu_w(s)\delta J^{-1}J^t=R(s^2)
\]
by the second identity. The second coordinate is \(\mu_w(s^2)\). These identities prove that the assignment is a homomorphism.

Changing the lift of \(c\) evaluates this homomorphism at a different coset representative. On each absolutely irreducible block the permitted forms differ by a scalar. Square roots of these scalars give the corresponding blockwise conjugations. Cross-pairings vanish by the nonisomorphism of the blocks and their prescribed conjugate dualities.

The existence condition and the resulting conjugacy class are therefore independent of these choices. When \(w=0\) this is the usual unitary action with multiplier one. For general \(w\) the construction records the specified polarization. The normalization to stable base change remains the complex-side operation used in (2).

## 4. Occurrence on a fixed pure inner twist

### 4.1. Component groups and the central sign

Use additive notation for component groups and multiplicative notation for their characters.

The full global sign group in the multiplicity-free discrete case is
\[
A=\bigoplus_{i=1}^r\mathbf F_2e_i.
\]
The global central element and the quotient used in the multiplicity formula are
\[
z_\psi=\sum_i e_i,\qquad
\mathcal S_\psi=A/\langle z_\psi\rangle.
\]

Here \(e_i\) changes the sign on the \(i\)-th global block. We retain the full group \(A\) before passing to the quotient because the local characters of an inner twist can have prescribed nontrivial central restriction.

At a nonsplit place \(v\) let \(A_v\) be the full component group of the centralizer of the bounded local parameter \(\psi_v\). At a finite place the local Langlands group over \(E_v\) includes the Weil–Deligne \(\mathrm{SL}_2\).

For each irreducible local constituent \(\tau\), let \(m_{i,\tau,v}\) denote its multiplicity in the localization of \(\Pi_i\). There is one generator \(a_\tau\) for each conjugate self-dual \(\tau\) of sign \(\delta\) occurring in the total local sum.

The localization map on full sign groups is
\[
\begin{aligned}
d_v:A&\longrightarrow A_v,\\
d_v(e_i)&=\sum_\tau
(m_{i,\tau,v}\bmod 2)a_\tau,\\
z_v&=d_v(z_\psi).
\end{aligned}
\tag{3}
\]

Indeed, in the [local centralizer decomposition of KMSW §1.2](https://arxiv.org/pdf/1409.3731#page=62) and its [global analogue (1.3.6)](https://arxiv.org/pdf/1409.3731#page=69), only the orthogonal factors contribute components. The factors for the opposite conjugate-duality sign are symplectic. The factors for exchanged pairs are general linear. Both kinds are connected.

On the multiplicity space of \(\tau\), the element \(e_i\) acts by \(-1\) on a subspace of dimension \(m_{i,\tau,v}\) and by \(+1\) on its complement. Its determinant is
\[
(-1)^{m_{i,\tau,v}},
\]
which proves (3).

**Central parity calculation.** Put
\[
m_{\tau,v}=\sum_i m_{i,\tau,v}.
\]
The central scalar \(-1\) acts on the orthogonal multiplicity space of \(\tau\) by \(-I_{m_{\tau,v}}\). Its determinant is \((-1)^{m_{\tau,v}}\). Therefore
\[
z_v=\sum_\tau(m_{\tau,v}\bmod2)a_\tau
\]
and
\[
\dim_{\mathbf F_2}(A_v/\langle z_v\rangle)
=
\dim_{\mathbf F_2}A_v-\mathbf1_{\{z_v\ne0\}}.
\]

In particular the quotient loses one dimension exactly when at least one orthogonal multiplicity is odd. If all the orthogonal multiplicities are even, the central element has trivial image in the component group.

Globally all \(r\) orthogonal multiplicities equal one, so
\[
\dim_{\mathbf F_2}\mathcal S_\psi=r-1.
\]

This determinant calculation supplies the central parity criterion directly from the centralizer decomposition.

At a split place set \(A_v=0\) and \(d_v=0\) for this component test. A pure inner twist of the split general linear group is trivial, and the local packet is a singleton.

At nonsplit places the effective sign group is $S_{\psi_v}^{\natural}=\pi_0(S_{\psi_v})$. At split places $A_v=0$ refers to the effective component group and its unique trivial enhancement, not to triviality of the algebraic centralizer. The quotient rank calculation above follows directly from the multiplicity determinants; the two displayed rank alternatives in [KMSW pp. 63 and 69](https://arxiv.org/pdf/1409.3731#page=63) appear interchanged.

### 4.2. Actual local enhancements

Write
\[
I_v(G)\subseteq\widehat A_v
\]
for the labels of the actual local packet on the specified pure twist, with the fixed Whittaker normalization.

At a nonsplit finite place the bounded local classification gives
\[
I_v(G)=
\{\eta_v\in\widehat A_v:
\eta_v(z_v)=\chi_{z,v}(-1)\},
\]
where \(\chi_{z,v}\) is the local Kottwitz character of the twist.

In particular, if \(z_v=0\) and the required value is \(-1\), the local packet is empty. If \(z_v=0\) and the required value is \(+1\), every character of \(A_v\) is available.

At a nonsplit real place use the labels on the **specified signature**. The full parametrization in the archimedean clause is across the indicated pure inner twists with fixed central restriction. A central-sign condition alone does not in general determine the signature.

These assertions use [KMSW Theorem 1.6.1(1), (2), (5) and (6)](https://arxiv.org/pdf/1409.3731#page=80). In particular the maps to actual representations are injective for bounded parameters, and distinct bounded parameters give disjoint local packets on a fixed form.

### 4.3. Global multiplicity

For a choice of local members with labels \(\eta_v\), put
\[
\eta=\prod_v d_v^*\eta_v.
\]
The product is finite when \(\eta_v=1\) for almost all \(v\).

The global twist satisfies the product formula
\[
\prod_v\chi_{z,v}(-1)=1.
\]
Consequently
\[
\eta(z_\psi)=\prod_v\eta_v(z_v)=1,
\]
so \(\eta\) descends to \(\mathcal S_\psi\).

The global Arthur character \(\epsilon_\psi\) is trivial for a generic parameter. This is stated explicitly in [KMSW §1.7](https://arxiv.org/pdf/1409.3731#page=89) and [Mok §2.5](https://arxiv.org/pdf/1206.0882#page=35).

The discrete multiplicity formula in the present range becomes
\[
\boxed{
\quad
\eta_v\in I_v(G),\qquad
\eta_v=1\ \text{for almost all }v,\qquad
\prod_vd_v^*\eta_v=1\ \text{on }A.
\quad}
\tag{4}
\]

Every such tuple yields one occurrence of its restricted tensor product. Every occurrence in the \(\psi\)-part arises this way. This is the generic discrete case of [KMSW Theorem 5.0.5](https://arxiv.org/pdf/1409.3731#page=206), with the injectivity of the local bounded packet parametrizations on the chosen form.

The central restrictions always cancel on \(z_\psi\). Up to \(r-1\) independent sign conditions can remain on the quotient.

On the quasi-split group take \(\eta_v=1\) everywhere. The corresponding members exist and are precisely the locally generic choices for the fixed Whittaker data. They are spherical for the distinguished hyperspecial subgroups at almost all finite places. See [KMSW Proposition 1.5.2 and the paragraph following it](https://arxiv.org/pdf/1409.3731#page=79), together with Mok Corollary 9.2.4.

Thus (4) proves Theorem 1(ii) and the occurrence assertion of Theorem 1(iii). The local genericity assertion here does not require a separate claim about a global Whittaker integral.

When \(r=1\), the quotient \(\mathcal S_\psi\) is trivial. In this case local nonemptiness on the fixed inner twist suffices for global occurrence.

### Proposition 2. Completion of local prescriptions

Let \(D\) be a finite set of places containing the archimedean places, all prescribed places, every place of nontrivial local twist and the exceptional places for the unramified data.

For \(v\in D\), let \(C_v\subseteq I_v(G)\) consist of the labels allowed by the prescriptions. At an unrestricted place of \(D\) take \(C_v=I_v(G)\).

Define
\[
\begin{aligned}
B_D&=\sum_{v\notin D}d_v^*(z_v^\perp)
\subseteq\widehat{\mathcal S_\psi},\\
K_D&=\{a\in A:
d_v(a)\in\langle z_v\rangle
\text{ for every }v\notin D\},
\end{aligned}
\]
where \(z_v^\perp\) consists of the characters trivial on \(z_v\). The sum denotes the subgroup generated by the indicated images.

There is an automorphic completion of the prescribed choices if and only if some tuple \(\eta_v\in C_v\) for \(v\in D\) satisfies
\[
\left.
\prod_{v\in D}d_v^*\eta_v
\right|_{K_D}=1.
\tag{5}
\]

Whenever a completion exists, at most \(r-1\) additional places outside \(D\) need a nontrivial label.

**Proof.** At every place outside \(D\) the central restriction is trivial and all characters in \(z_v^\perp\) are available. Hence products of local pullbacks with finite support outside \(D\) form exactly \(B_D\). Multiple factors taken from the same place can be combined there.

An element \(a\in A\) annihilates \(d_v^*(z_v^\perp)\) precisely when
\[
d_v(a)\in (z_v^\perp)^\perp=\langle z_v\rangle.
\]
It follows that the annihilator of \(B_D\) in \(A\) is \(K_D\).

Finite abelian duality now gives
\[
B_D=K_D^\perp.
\]
Equation (4) can be satisfied if and only if the product of the prescribed pullbacks belongs to this subgroup, which is exactly (5).

Finally, \(B_D\) is an \(\mathbf F_2\)-vector space of dimension at most \(r-1\). A basis can be chosen among the elements of the individual images. Expressing the required correction in that basis and combining factors at any repeated place proves the support bound. \(\square\)

The bound concerns the cardinality of the additional support. It gives no bound on the norms of the places one may need to inspect.

### 4.4. Cuspidality

Under GL2 each \(\Pi_i\) is tempered everywhere. Thus every localization of \(\psi\) is bounded and every member of the corresponding local packet is tempered.

We explain why an occurring representation in this range is cuspidal. The case \(N=1\) has no proper parabolics.

Suppose \(N>1\). Let \(V\) be the Hermitian space defining \(G\), put
\[
H=SU(V),\qquad T=U(1),
\]
and use the determinant sequence
\[
1\longrightarrow H\longrightarrow G
\xrightarrow{\det} T\longrightarrow1.
\]
An orthogonal line provides an \(F\)-rational splitting.

Take a smooth, finite-level, archimedean \(K\)-finite vector \(f\) in an occurring representation. We may also take its finite-adelic translates and its archimedean \(K\)-translates. The restriction of the archimedean representation to \(H(F_\infty)\) is a finite sum of tempered modules, by the central isogeny from the product of the center and the derived group and the finite index of its image on real points.

These restricted vectors are square integrable on
\[
H(F)\backslash H(\mathbf A_F).
\]
Indeed, disintegrate the squared norm of \(f\) over the determinant quotient
\[
T(F)\backslash T(\mathbf A_F).
\]
The squared fiber norm is invariant under an open subgroup generated by the determinant of a finite level fixing \(f\) and the archimedean central translations. The central character is unitary, and the \(N\)-th power map on \(T(F_\infty)\) has open image. Thus almost-everywhere finiteness of the fiber norm implies finiteness at every fiber.

At fixed finite level each component of the restriction to \(H\) is an automorphic form on an arithmetic quotient of
\[
(\operatorname{Res}_{F/\mathbf Q}H)(\mathbf R).
\]
Apply [Nolan Wallach, *On the Constant Term of a Square Integrable Automorphic Form*, Theorem 4.3](https://mathweb.ucsd.edu/~nwallach/tempered-cuspidal.pdf#page=8). The tempered modules in question have vanishing proper constant terms on these arithmetic quotients.

For a rational unipotent radical, strong approximation reduces the adelic constant term of a finite-level vector to a scalar multiple of the corresponding real lattice period. The unipotent radicals of the corresponding parabolics of \(G\) and \(H\) agree. We therefore obtain vanishing for the restrictions of all the indicated translates.

Finally,
\[
G(F_\infty)=H(F_\infty)Z_G(F_\infty)K,
\]
since the center covers determinants up to the finite component choices at split real places, which can be represented in \(K\). Central equivariance and the translates already considered give vanishing of every proper constant term on \(G\).

Hence the occurring representations are cuspidal.

### 4.5. Recovery and near-equivalence

At almost every place the unramified unitary parameter of an occurring representation determines its stable base-change parameter. At a split place this includes the two ordered general linear factors.

Consequently two nearly equivalent occurring representations have the same general linear base change at almost all places. Strong multiplicity one for isobaric general linear representations recovers the same \(\Pi_\psi\) and the same unordered set of distinct constituents. Equivalently, after applying the common arithmetic twist, one may use the uniqueness clauses of GL1.

The fixed weight and general linear reciprocity then recover \(R\) uniquely. Conversely all occurring members of a given packet have the same unramified components at almost all places.

The nonempty packets of occurring members therefore give exactly the near-equivalence classes on the stated locus. Adding the permitted local labels gives the individual occurring representations. This proves Theorem 1(iv).

## 5. Local comparison after stable base change

Let \(\pi=\bigotimes_v'\pi_v\) be an occurring member belonging to \(\psi\), and let \(u\) be a finite place of \(E\) above \(v\) of \(F\).

The strong comparison is
\[
\begin{aligned}
\iota\,\mathrm{WD}_u(R)
&\simeq
\left(\bigoplus_i
\operatorname{rec}_{E_u}(\Pi_{i,u})\right)
\otimes|\cdot|_{E_u}^{-w/2}\\
&\simeq
\operatorname{rec}_{E_u}
\bigl(\mathrm{BC}(\pi_v)_u\bigr)
\otimes|\cdot|_{E_u}^{-w/2}.
\end{aligned}
\tag{6}
\]

Here \(\mathrm{BC}\) denotes stable base change in the fixed normalization. The notation \(\mathrm{WD}_u\) refers to the full Weil–Deligne representation, including \(N_{\mathrm{WD}}\).

**Proof.** Apply GL3 to the total matched pair $R$ and $\boxplus_i A_i$; the matching follows by multiplication of the block characteristic polynomials. The local parameter of the isobaric sum is the direct sum of the local parameters of $A_i$. Compatibility with the common complex norm twist gives the first isomorphism of (6), including monodromy.

The unshifted direct sum is the localization of \(\Pi_\psi\). The localization theorem for stable base change identifies it with the parameter of \(\mathrm{BC}(\pi_v)_u\). See [KMSW §1.3.5, Proposition 1.3.3](https://arxiv.org/pdf/1409.3731#page=71). This proves the second isomorphism. \(\square\)

### 5.1. Strength of the assertion

At \(u\nmid\ell\) one uses the Weil–Deligne representation attached by the local monodromy construction. At \(u\mid\ell\) one uses the potentially semistable Weil–Deligne representation of the geometric Galois representation.

The hypotheses provide existence of the attached models and Frobenius semisimplicity on the globally semisimple inputs. The primitive monodromy quotients in GL3 record the lengths and multiplicities of the nilpotent strings. Equality of the resulting Frobenius-semisimple Weil–Deligne parameters therefore retains monodromy.

A comparison restricted to unramified Frobenius eigenvalues would yield only the corresponding weak assertion. Formula (6) uses GL3 in full. It asserts no identification of a filtered period module with a member of a local automorphic packet.

### 5.2. Recovery of the parameter

First remove the common arithmetic twist. Thus the complex stable base-change parameter is
\[
\iota\,\mathrm{WD}_u(R)\otimes|\cdot|_{E_u}^{w/2}.
\]

At a nonsplit \(v\), this parameter lies in the image of the fixed stable embedding by construction. [KMSW Lemma 1.2.5](https://arxiv.org/pdf/1409.3731#page=61) gives injectivity on the local parameter classes for that embedding. The underlying local unitary parameter is consequently recovered uniquely.

At a split \(v\), the two ordered factors are identified with a general linear parameter and its contragredient. A choice of ordered branch fixes the corresponding representation through the general linear local Langlands correspondence.

### 5.3. Archimedean parameters

At infinity the exact general linear comparison supplies the corresponding archimedean parameters. In the conventions of the pinned [weight condition](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L8448-L8452) and [IsExact.weights](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L19510-L19514), a weight \(b\) on \(R_i\) contributes
\[
(w-2b,-w/2)
\]
to the [complex restriction of the parameter](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L1768-L1771) of \(A_i\) at the corresponding embedding. Its contribution after unitarization is
\[
(w-2b,0).
\]

At real places of \(E\), use the full general linear archimedean parameter together with the trace-of-complex-conjugation condition `IsExact.sign`. We do not infer an arbitrary real Weil parameter from its multiset of weights alone.

The stable localization recovers the underlying unitary parameter. At nonsplit real places the choice of signature remains essential to the packet parametrization.

### 5.4. Boundary of the comparison

An enhancement is the label \(\eta_v\) of an actual packet member in the normalization of §4.

The enhancement is determined in certain special situations. These include a singleton packet on the chosen form, the imposed quasi-split locally generic choice, and a unique completion forced by the prescriptions and the global product law. A specified automorphic representation also supplies its own label by the local classification.

In general neither (1) nor (6) canonically supplies this label. Equation (6) is constant across the packet. Equation (4) controls the product of the pullbacks and may leave many individual local choices.

This establishes Theorem 1(v) and completes the proof of Theorem 1.

## 6. A separate compact \(U(4)\) obstruction

### Proposition 3. Local relevance without global occurrence

Let
\[
F=\mathbf Q,\qquad E=\mathbf Q(i),\qquad
V=\langle1,1,1,1\rangle,\qquad G=U(V).
\]

Use the stable embedding \(\kappa=+1,\chi_+=1\) and compatible Whittaker data as specified below.

There exist four distinct unitary Hecke characters \(\chi_k\) of \(E\), with \(k=25,17,9,1\), for which
\[
\psi=\boxplus_{k\in\{25,17,9,1\}}\chi_k[1]
\]
is a generic discrete parameter of \(U(4)\) in the arithmetic range \(w=1\).

Under the unitary endoscopic hypotheses of §2.2, every local packet of \(\psi\) on \(G\) is nonempty, whereas
\[
L^2_{\mathrm{disc},\psi}
\bigl(G(\mathbf Q)\backslash G(\mathbf A_{\mathbf Q})\bigr)=0.
\]

The same parameter contributes to the quasi-split unitary group.

The obstruction is an automorphic assertion about explicit Hecke characters and their packets. Its proof requires the stated endoscopic classification and multiplicity formula. The additional general linear arithmetic assumptions identify the corresponding Galois object of Theorem 1.

### 6.1. The Hermitian space

The group \(G\) is compact at infinity and quasi-split at every finite place.

At a split prime this is immediate. At an odd inert prime, \(-1\) is a unit norm by surjectivity of the residue norm and Hensel lifting. Each binary summand \(\langle1,1\rangle\) is therefore hyperbolic.

At \(2\), choose \(t\in\mathbf Q_2\) with
\[
t^2=-7.
\]
Such an element exists because \(-7\equiv1\bmod8\). The vector
\[
(2+i,1+ti,1,0)
\]
has Hermitian norm
\[
5+(1-7)+1=0.
\]
Removing a hyperbolic plane leaves a binary Hermitian space of determinant \(-1\) modulo norms. This binary space is hyperbolic.

Thus \(V\) is hyperbolic at every nonsplit finite place. The rational Hermitian space defines a coherent pure inner twist with trivial finite local classes.

### 6.2. Construction of the four characters

Write
\[
\varpi=1+i,\qquad \zeta_8=e^{\pi i/4}.
\]
For \(u\in\mathbf Z_2[i]^\times\), define \(j(u)\in\mathbf Z/4\mathbf Z\) by
\[
u\equiv i^{j(u)}\pmod{\varpi^3}.
\]
The unit group of \(\mathbf Z_2[i]/\varpi^3\) has four elements, and the images of \(1,i,-1,-i\) are distinct there. Hence \(j\) is well-defined and additive under multiplication of units.

For each \(k\in\{25,17,9,1\}\), prescribe
\[
\begin{aligned}
\chi_{k,\infty}(z)&=(z/|z|)^k,\\
\chi_{k,2}(\varpi^a u)&=\zeta_8^{-ka-2kj(u)}.
\end{aligned}
\tag{7}
\]

Take unramified components at every odd prime ideal of \(E\). For an odd prime ideal with Gaussian generator \(\alpha\), assign its uniformizer the value
\[
\bigl(\chi_{k,\infty}(\alpha)
\chi_{k,2}(\alpha)\bigr)^{-1}.
\]

The two characters at infinity and \(2\) cancel on every Gaussian unit. They also cancel on \(\varpi\), since
\[
\chi_{k,\infty}(1+i)=\zeta_8^k,\qquad
\chi_{k,2}(1+i)=\zeta_8^{-k}.
\]
The prescription at an odd prime is therefore independent of the Gaussian generator. Unique factorization in \(\mathbf Z[i]\) proves triviality of the resulting idèle character on \(E^\times\).

We have constructed unitary Hecke characters \(\chi_k\).

### 6.3. Restriction, sign and arithmetic normalization

We claim that
\[
\chi_k|_{\mathbf A_{\mathbf Q}^\times}
=\omega_{E/\mathbf Q}.
\]

At infinity, the restriction is the sign character because \(k\) is odd.

At \(2\), the identity \(2=-i\varpi^2\) gives
\[
\chi_{k,2}(2)=1.
\]
For an odd rational unit \(u\),
\[
\chi_{k,2}(u)=
\begin{cases}
+1,&u\equiv1\bmod4,\\
-1,&u\equiv3\bmod4.
\end{cases}
\]
These are the values of the quadratic character of
\(\mathbf Q_2(i)/\mathbf Q_2\).

At an odd inert prime \(p\equiv3\bmod4\), the rational uniformizer \(p\) has value \(-1\). At a split prime \(p\equiv1\bmod4\), the product of the two local components on the diagonal has value \(1\) on \(p\) and is trivial on the local units.

This proves the restriction identity.

For any idèle \(a\) of \(E\),
\[
\chi_k(a)\chi_k(ca)
=\omega_{E/\mathbf Q}(N_{E/\mathbf Q}a)=1.
\]
Thus \(\chi_k^c=\chi_k^{-1}\).

In rank one the plus tensor induction coincides with transfer of the Weil character to the base field, which corresponds by class field theory to restriction of the Hecke character to the base idèles. The minus tensor induction is its quadratic twist. Therefore
\[
\mathrm{As}^+(\chi_k)=\omega_{E/\mathbf Q},
\qquad
\mathrm{As}^-(\chi_k)=1.
\]
Each character has sign \(-1=(-1)^{4-1}\), as required.

The four global characters are distinct because their infinity exponents are distinct. They define a generic discrete parameter by the parity and multiplicity criterion of §3.1.

For \(w=1\), the archimedean exponents of
\(\chi_k\nu_E^{-1/2}\) are
\[
\left(\frac{k-1}{2},\frac{-k-1}{2}\right),
\]
both integers. Indeed
\[
(z/|z|)^k|z|_{\mathbf C}^{-1/2}
=z^{(k-1)/2}\overline z^{(-k-1)/2}.
\]
The shifted characters are therefore L-algebraic. This verifies the arithmetic range of Proposition 3.

### 6.4. Identical local restrictions at every nonsplit finite place

At every odd inert prime, all four characters are unramified with uniformizer value \(-1\).

At \(2\), the congruences
\[
25\equiv17\equiv9\equiv1\pmod8
\]
give identical values on the uniformizer and the unit quotient. In powers of \(\zeta_8\) the exponents are as follows.

| \(k\) | \(i\) | \(1+i\) | \(2\) |
|---:|---:|---:|---:|
| 25 | 6 | 7 | 0 |
| 17 | 6 | 7 | 0 |
| 9 | 6 | 7 | 0 |
| 1 | 6 | 7 | 0 |

All four characters are trivial on
\(1+\varpi^3\mathbf Z_2[i]\). They consequently agree on the whole of \(\mathbf Q_2(i)^\times\).

The congruence modulo eight is essential to this construction. Oddness alone would determine the global sign but would not ensure equality on the dyadic uniformizer.

### 6.5. Exhaustion of the finite local enhancements

Order the global basis \(e_1,e_2,e_3,e_4\) by the decreasing exponents \(25,17,9,1\). Thus
\[
A=\mathbf F_2^4,\qquad
z_\psi=(1,1,1,1).
\]

At a split finite place the local packet is a singleton and contributes the trivial enhancement.

At a nonsplit finite place the parameter is a single one-dimensional conjugate self-dual constituent of sign minus with multiplicity four. The local centralizer is
\[
O(4,\mathbf C).
\]
Its component group is \(\mathbf F_2\), detected by determinant. The central scalar maps trivially because
\[
\det(-I_4)=1.
\]
Hence \(z_v=0\).

The finite pure twist is trivial, so the required central restriction is \(+1\). Both characters of the local component group are available by the bounded nonarchimedean classification.

Equation (3) sends every global generator to the nonzero local component,
\[
d_v(e_1)=d_v(e_2)=d_v(e_3)=d_v(e_4)=1.
\]
Accordingly the two possible pullback sign vectors are
\[
(+,+,+,+),\qquad (-,-,-,-).
\]

Every finite-support product of finite local pullbacks is therefore constant on the four generators. This exhausts the possibilities even when arbitrary changes at unramified finite places are allowed.

### 6.6. The real enhancement

Use the trace-zero element \(\delta_E=i\) and the global additive character whose real component is
\[
x\longmapsto e^{-2\pi i x}.
\]
For the Hermitian convention take the associated Whittaker character determined by
\[
x\longmapsto
\psi_{\mathbf Q}\!\left(
\tfrac12\operatorname{Tr}_{E/\mathbf Q}(\delta_E x)
\right).
\]
This gives the real normalization of [Ichino, *Theta Lifting for Discrete Series Representations of Real Unitary Groups*, §§5.2–5.3.1](https://arxiv.org/pdf/2002.09148#page=12), in agreement with the \(w_+\) convention of [Atobe, Theorem A.4](https://arxiv.org/pdf/1610.07794#page=45).

For precision fix the compact pure class in the [KMSW pinning](https://arxiv.org/pdf/1409.3731#page=12). In split coordinates let $J_4=\operatorname{antidiag}(1,-1,1,-1)$ and $H_K=-iJ_4$. Take the identity split identification and the local cocycle trivial on $\Gamma_E$ and equal to $H_K$ on complex conjugation. For $H=\operatorname{antidiag}(1,1,1,1)$ the change of basis $D=\operatorname{diag}(-2i,1,i,-1/2)$ satisfies $D^\dagger H D=H_K$, giving the simple-root coordinates for the stated Whittaker normalization. The other compact pure class instead has label $(-,+,-,+)$ and gives the same obstruction on $e_1+e_2$.

The real parameter has distinct Harish-Chandra coordinates
\[
\alpha_1=\frac{25}{2},\qquad
\alpha_2=\frac{17}{2},\qquad
\alpha_3=\frac92,\qquad
\alpha_4=\frac12.
\]

The full local component group is \(\mathbf F_2^4\), and localization from \(A\) is the identity.

For the indicated Whittaker normalization, the signature \(U(p,q)\) associated with a label \(\eta_\infty\) is given by
\[
p=\#\{j:\eta_\infty(e_j)=(-1)^{j-1}\},
\qquad q=4-p.
\]

In particular, \(U(4,0)\) has exactly one label,
\[
\eta_\infty=(+,-,+,-).
\]

The corresponding finite-dimensional representation of the compact group has highest weight
\[
\begin{aligned}
\left(\frac{25}{2},\frac{17}{2},\frac92,\frac12\right)
-\left(\frac32,\frac12,-\frac12,-\frac32\right)
=(11,8,5,2).
\end{aligned}
\]

The real central value is
\[
\eta_\infty(z_\psi)=+1,
\]
in agreement with the global central product formula and the trivial finite local classes.

Every local packet on the specified global Hermitian space is thus nonempty.

### 6.7. The obstruction

Take
\[
a=e_1+e_2\in A.
\]
Its image in \(\mathcal S_\psi\) is nonzero.

At every finite place, every allowed local label satisfies
\[
d_v^*\eta_v(a)=+1.
\]
This follows immediately from the two constant sign vectors in §6.5.

At the compact real place,
\[
d_\infty^*\eta_\infty(a)
=\eta_\infty(e_1)\eta_\infty(e_2)
=-1.
\]

Consequently every tuple of allowed local members satisfies
\[
\left(\prod_vd_v^*\eta_v\right)(a)=-1.
\]

The global Arthur character is trivial because the parameter is generic. Equation (4) fails for every tuple. Hence
\[
L^2_{\mathrm{disc},\psi}
\bigl(G(\mathbf Q)\backslash G(\mathbf A_{\mathbf Q})\bigr)=0.
\]

For comparison, the quasi-split real group \(U(2,2)\) admits the all-positive label. Taking trivial labels at every place satisfies (4), yielding an occurrence on the quasi-split group.

One can also enumerate the aggregate sign patterns. The real signatures have respectively
\[
1,\ 4,\ 6,\ 4,\ 1
\]
labels as \(p\) runs from \(0\) to \(4\). The only possible aggregate finite pullbacks are the two constant sign vectors. Both constant real labels have signature \((2,2)\), and neither has signature \((4,0)\). Thus there are zero compact completions and two quasi-split aggregate sign possibilities. The latter count concerns aggregate signs. Different finite tuples may produce the same aggregate.

This proves Proposition 3. \(\square\)

## 7. Scope of the correspondence

For the fixed quadratic extension, stable embedding, weight and coefficient identification, the results establish the following conditional correspondences.

| Object | Corresponding data | Required input |
|---|---|---|
| Multiplicity-free polarized geometric sum \(R\) | Signed L-algebraic general linear data after the common shift | GL1–GL5 |
| Signed general linear data of total parity \((-1)^{N-1}\) | Generic discrete formal unitary parameter | Mok and the KMSW parameter formalism |
| Parameter on the quasi-split group | Nonempty set of occurring members, including the distinguished locally generic member | Mok’s classification and multiplicity formula |
| Parameter on a specified pure inner twist | Possibly empty set of occurring members characterized by (4) or (5) | KMSW local classification and generic pure-inner multiplicity formula |
| Arithmetic object with admissible local labels | Individual occurring automorphic representation | The preceding inputs together |
| Local Galois representation at a finite place | Weil–Deligne parameter after normalized stable base change | GL3 and stable localization |
| Individual local packet member | Underlying parameter together with its enhancement | Local classification on the specified form |

The compact \(U(4)\) example proves that local relevance everywhere does not suffice for occurrence on a fixed pure inner twist. It also shows why the character of the global component quotient must be tested beyond the central product formula.

The theorem makes no assertion for arbitrary Arthur factors, arbitrary inner forms or arbitrary geometric Galois representations without the stated polarization. Its arithmetic conclusions remain conditional on the pinned general linear hypotheses, and its automorphic realization depends independently on the specified unitary endoscopic inputs.

This is a paper proof; the downstream theorem is not formalized end to end in Lean.
