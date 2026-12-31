# Beyond cusps: left sectors, constituent decorations and Speh cancellation

**Conditional research draft, independent review pending.** This continues [The determinant torus](TYPE-A-DETERMINANT-TORUS.md), abbreviated DT. All its hypotheses, proof obligations and conventions remain in force. We treat a split adjoint $\mathrm{PGL}_n$, torus centre and surjective local adjoint maps at **every** place. In particular this argument does not handle arbitrary $\mathrm{SL}_n$ packets. No change of completion status or Lean claim.

The basic distinction is between three labels: a **left sector** distinguishes copies on the rational quotient, a **local constituent** records the actual right module, and a **geometric extension** can affect monodromy while leaving the isobaric support unchanged. None is interchangeable with either of the others.

## 1. Statements and inputs

Recall $T=Z(H)$, $1\to T\to P\xrightarrow{\delta}\mathbf G_m\to1$, $\delta j=[n]$, and
$$
 J=\{(M,p):\det M=\delta p\},\qquad H=J/\{(sI,j(s))\}.
$$
Fix an algebraic central character $\omega$ of $T$. Write $\alpha$ for a character of
$$
 \mathcal D=\delta^{-1}(F^\times)/P(F)
$$
on adelic points extending $\omega$, and $\xi$ for an algebraic automorphic character of $P$ extending $\alpha$. Existence is DT §§3–4. For the representation-theoretic construction neither extension step needs unitarity. For the Hilbert spectrum take $\omega$ unitary. The number of sectors over $\omega$ is $|U|$ for $U=F^\times/\delta P(F)$.

For GL modules with central character $(\xi j)^{-1}$ define
$$
                \mathcal T_\xi(\pi)([M,p])=\xi(p)\pi(M).
$$
The results below are:

1. All automorphic subquotients with the given central character are obtained from the GL subquotients by these functors as $\alpha$ varies. One must keep the sector to have a reversible description. In particular there is no claim of an intrinsic unique cuspidal support across different sectors.
2. Sector-marked algebraic isobaric objects correspond to semisimple geometric parameters modulo the invisible central twists of DT. All other automorphic constituents are described by local choices over this support. All geometric parameters, including nonsemisimple ones, have a prescribed attachment, but the latter need not realize every choice.
3. The fixed-central-character Hilbert space is a finite direct sum of transported GL Hilbert spaces. For discrete occurrence, a change of sector preserves the **length** of a Speh string. Its multiplicity test reduces exactly to the cuspidal seed. In the abelian norm family this gives a closed formula even for residual representations. Section 6 exhibits a fixed GL₂ seed giving exactly $n^2/2$ residual copies in every power-of-two rank $n\ge4$.

Use the GL clauses and normalizations in [the split PGL dossier, §§1–7](PGL-FULL-CLOSURE.md), applied **before** its trivial-central-character specialization: the [pinned package](https://github.com/constantterm/gln/tree/9924a353b78b2920c20fdf585ae0e302d6206451) for isobaric reciprocity, all-place compatibility, constituent and nonsemisimple attachment; the [torus dictionary](TORUS-FULL-CLOSURE.md); and the classical analytic results cited below. Twists by algebraic Hecke characters act by the corresponding scalar twists on the GL side. For nonsemisimple attachment this follows from local twisting and uniqueness with the specified infinity component, not just good-place equality.

## 2. Why all automorphic subquotients are reached

The assertion about subquotients does not follow merely by taking central eigenvectors of a space of automorphic forms. Taking such eigenvectors in a generalized central eigenspace need not preserve a quotient. Instead use [Langlands, Proposition 2](https://publications.ias.edu/sites/default/files/on-the-notion-of-an-automorphic-representation_rpl.pdf) over the number field $F$, in both directions.

**Levis.** For a composition $n=\sum_i n_i$ replace the GL matrix by a tuple $(M_i)$ and its determinant by $\prod_i\det M_i$. Use the *same* $P$, $j$, scalar relation and $\mathcal D$. This gives the corresponding Levi of $H$. The projection before dividing by scalars is onto the entire block group adelically by (L). Conversely every $p$ can be used, by putting its determinant into the first block. The DT left action works on Levi cusps: use a rational block tuple of total determinant $\delta p$. Changing that tuple changes the lift by a rational tuple of total determinant one. The action commutes with right translation and preserves cuspidality.

In the space of Levi cusps with the given action of $T$, divide the left action by any extension of $\omega$ to $\mathcal D$. It then factors through $U$. Its finite character projectors commute with the right action. In particular an embedded irreducible cuspidal module admits a nonzero, hence injective, projection to at least one sector. For that sector division by $\xi(p)$ gives a block GL cusp, with the product of block central characters equal to $(\xi j)^{-1}$. Conversely multiply by $\xi(p)$. The larger Levi centre causes no loss here: block scalar tuples in the matrix group have adelic lifts by (L), and their lifts are central. The scalar eigenconditions thus correspond. Constant terms use identical unipotent groups. Modulo the full Levi centre the underlying adjoint quotient is a finite cover of the product adjoint quotient: the rational index is the order of $U$ modulo the image of block scalars, by total determinant. This also gives the cuspidal norm comparison after the usual central norm twists.

**Induction.** The parabolics correspond; their flag varieties on local points identify with the GL flag varieties by surjectivity, and the modulus factors agree since the unipotent radicals and their conjugation actions agree. In the induced function model multiply by $\xi(p)$ on $J$; right translation is exactly $\mathcal T_\xi$. This identifies normalized induction and all submodule lattices, since the matrix projection is onto and the remaining action is scalar. At infinity one uses smooth induction and its Harish-Chandra module; the common split derived Lie algebra, scalar central differential and corresponding compact actions give the same identification. The restricted products agree, using unramified characters and integral lifts at almost every place.

Now any irreducible automorphic $H$-module is a constituent of induction from a Levi cusp. Its central character on $T$ is that of the inducing module. The preceding sector projection and induction comparison transport it to a GL constituent, hence an automorphic GL module. Conversely every automorphic GL constituent of the indicated central character arises from cuspidal induction and gives an automorphic $H$-constituent by the reverse argument. This proves (1).

**Meaning of the marking.** For the subquotient statement mark a representation by a sector admitting such inducing data. In the actual central-eigenfunction space the same formula $\phi([M,p])=\xi(p)f(M)$ identifies the sector with genuine GL central eigenfunctions: rational invariance uses an adelic lift of every rational matrix and the prescribed left character. In the Hilbert spectrum below the label is literally the left eigenspace. No multiplicity of an arbitrary subquotient in the entire space of automorphic forms is inferred from the number of inducing presentations.

Changing the extension within a sector amounts to $\xi\mapsto\xi(\gamma\circ\delta)$ and $\pi\mapsto\pi\otimes(\gamma^{-1}\circ\det)$ for an algebraic Hecke character $\gamma$. All constructions above commute with that change. For fixed $\alpha,\xi$, the GL module is recovered from the right module by choosing any lift and dividing out its scalar. Thus there is no extra equivalence in a fixed sector.

## 3. Arithmetic comparison and nonsemisimple attachments

Keep the notation $E=\widehat P$, $a=\widehat\delta$, $b=\widehat j$ of DT §5. In L-normalization the pair describing a geometric parameter satisfies
$$
                   \det\rho\cdot b(e)=1
$$
for a geometric $E$-cocycle $e$ and an ordinary GL representation $\rho$. In C-normalization the right side is $\varepsilon^{n(n-1)/2}$, and the corresponding GL comparison uses the additional $|\det|^{(n-1)/2}$ twist. Use the matching normalization throughout.

The extraction, ambiguity and central-kernel arguments of DT §5 do not use irreducibility. After restriction to a field splitting $P$, passage from the pair to the parameter is a central quotient with toral kernel. Its image has reductive Zariski closure exactly when the matrix part does: the unipotent radical maps onto the unipotent radical of the image in characteristic zero and cannot be hidden in the toral kernel. Equivalently use the algebraic inverse extraction after retaining $e$. Passing through a finite component group does not alter the identity component. Thus semisimplicity means semisimplicity of $\rho$, and replacing $\rho$ by $\rho^{ss}$ respects the determinant and commutes with the allowed twists.

* **Semisimple.** Apply isobaric GL reciprocity to $\rho$ and the torus correspondence to $e$. The determinant rule gives exactly the required GL central character after removing the C-shift if present. This defines the sector by $\alpha=\xi|_{\mathcal D}$ and the right object by $\mathcal T_\xi$. Conversely recover the unique GL object in that sector, take its parameter and any torus avatar. The only ambiguity besides GL scalar reparametrization is $\mathrm{Sha}(Z(\widehat H))$ by DT (6). Call the resulting sector-marked objects isobaric. This is a bijection with the stated quotient of semisimple parameters, not a claim that unmarked Satake data recover the global class.
* **Constituents.** In each sector take the GL cuspidal support, unique up to association, and its isobaric representative. For all the other objects over that support choose a constituent at each place of the associated normalized induced module, spherical as prescribed at almost all places. Transport by $\mathcal T_\xi$. These are all the choices by §2 and the GL constituent theorem. The torus part is unchanged. At finite places the Weil traces agree in the extracted GL coordinate; full Frobenius-semisimple WD, including monodromy, agrees with that of the support exactly for its distinguished local GL member. At infinity transport the common weight data and compare complex conjugations with the isobaric representative, not an arbitrary other constituent.
* **Nonsemisimple.** Use the pinned GL attachment called **own** for $\rho$: GL local factors from its own Frobenius-semisimplified WD at every finite place, including above $\ell$, and the isobaric representative's component at infinity. Its central character is fixed by the determinant, also obtainable from the good-place character by Hecke character uniqueness. Transport by the same $\mathcal T_\xi$ with the same sector. The scalar changes cancel by GL twist compatibility, and invisible central twists have no local effect. The equivalence test is equality of sector and, after using one common extension $\xi$, equality of the prescribed GL local data including the infinity condition. Realization of a proposed decoration is exactly the corresponding GL extension problem with this support; determinant is automatic for extensions. No general affirmative Selmer realization assertion is used.

Here the GL scalar corrections preserve the nilpotent operator, and the torus has none. The transported dictionary is the one in DT §6, not a claim that a WD parameter recovers a raw local Galois extension. Integrality passes by primitivity of $\delta$ as there. For nonunitary algebraic central characters this is an automorphic-module statement, not a Hilbert decomposition.

## 4. Discrete and continuous spectrum

Take $\omega$ unitary. For every sector fix a **unitary** extension $\xi^u$: remove the modulus $|\delta|^s$ of the chosen algebraic extension. This preserves the sector because $\delta p$ is principal on $\mathcal D$. The unitary extension need not be algebraic. Apply the GL arithmetic assertions to the original algebraic extension, not to its unitarization.

By (2) of DT the finite orthogonal decomposition under the left action identifies the Hilbert space with
$$
 L^2_\omega(H)=\widehat\bigoplus_{\alpha|\!_T=\omega}
 \mathcal T_{\xi^u_\alpha}
       L^2_{(\xi^u_\alpha j)^{-1}}(\mathrm{GL}_n).
$$
Use quotient measures modulo centre, rescaling the finite-cover norm. The right-hand notation means transport of actions, not an induction. The formula for measurable functions is the same as for cusps, using local sections; surjectivity onto matrices identifies invariant subspaces. In particular taking discrete and continuous parts is legitimate sector by sector.

By [Mœglin–Waldspurger](https://www.numdam.org/item/ASENS_1989_4_22_4_605_0/) the discrete terms in that sector are exactly
$$
 \mathcal T_{\xi^u_\alpha}\mathrm{Speh}(\sigma,h),
 \qquad h\mid n,\quad \sigma\text{ unitary cuspidal on }\mathrm{GL}_{n/h},
 \qquad \omega_\sigma^h=(\xi^u_\alpha j)^{-1},
$$
once per GL datum. The local parameter is the sum of the seed's parameters shifted by $(h-1)/2-i$, $0\le i<h$, in norm exponents. In particular $h=1$ means a cusp. If $|\xi|=|\delta|^s$, then the algebraic GL coordinate **before** the C-shift is the unitary one twisted by $|\det|^{-s}$. Thus for arithmetic strings the starting cuspidal exponent on the unitary seed is
$$
                   (h-1)/2-s+t,\qquad
 t=0\ \text{or}\ (n-1)/2,
$$
and the remaining terms are successive negative integral twists. This avoids choosing a geometric half-Tate character to undo a nonalgebraic normalization.

By the ordinary GL spectral decomposition ([references and conventions](PGL-FULL-CLOSURE.md#13-references-primary-sources)), take unitary normalized inductions from tuples of these discrete **GL block** data, with continuous imaginary twists subject to the total central character and the usual association relation. Apply the sector functor once on the full group. This gives the continuous spectrum with its GL measures and multiplicities, summed over the finite set of sectors. Individual continuous fibres are not discrete occurrences. In a positive-dimensional continuous family the algebraic condition cuts out a null set, since at infinity the imaginary twists must put the multiset of exponents into the specified discrete weight lattice. These statements are not an addition of point multiplicities in a continuous spectrum.

## 5. Changing sector: only the seed matters

Fix a discrete term in sector $\alpha$ as above. For each $l\in U^\vee$ choose a finite-order idèle character $r_l$ extending $l$ on $F^\times$ as in DT §4. In sector $\alpha l$ take the unitary extension $\xi^u_\alpha(r_l\circ\delta)$. **Do not** regard $r_l$ itself as a Hecke character unless $l=1$. It is precisely its failure to be principal-trivial that changes sector. Then the discrete multiplicity of this right module is
$$
 \boxed{\displaystyle
 \#\{l\in U^\vee:\ \bigotimes_v'(\sigma_v\otimes(r_{l,v}^{-1}\circ\det))
                  \text{ is a GL cusp}\}.} \tag{S}
$$
There is no hidden sum over possible second Speh lengths. A different extension of $l$ changes the displayed test by an actual Hecke twist, hence does not change the answer. The seed's twisted central character must of course be automorphic; for instance $l^{n/h}=1$ is necessary, by evaluating on rational scalars of the seed group. This already excludes all nontrivial sectors for a rank-one seed.

**Proof.** Recovering the same right module in the new sector forces its GL coordinate to be the restricted product twist by $r_l^{-1}\circ\det$. If the displayed seed is cuspidal then it is unitary and its Speh quotient realizes the required twist by local compatibility, including the correct total central character. Conversely suppose the new coordinate is discrete, say of length $h'$ and seed $\sigma'$.

At a common unramified finite place let $L$ be the largest base-$q_v$ logarithm of the absolute values of the Satake eigenvalues. For a unitary cusp the maximum lies in $[0,1/2)$: nonnegative by the unitary product, strictly below $1/2$ by the [unitary generic bound, Sarnak (12)](https://web.math.princeton.edu/sarnak/SarnakFieldsNotes.pdf). This includes the rank-one case with maximum zero. For a Speh string, therefore,
$$
                    h=1+\lfloor 2L\rfloor.
$$
A unitary scalar twist preserves $L$, forcing $h'=h$. No global Ramanujan hypothesis is needed for this step.

Now at **every** place compare the two local direct sums of shifted seed parameters. In the finite case use indecomposable Frobenius-semisimple WD blocks, retaining their lengths and inertia, not just traces; at infinity use irreducible Weil summands. Real norm twists by nonzero integers act freely on those labels by the absolute value of the determinant on a suitable Weil element. Remove the common initial half-shift. On each orbit under integral norm twist the equality of multisets is equality of Laurent polynomials after multiplication by
$$
                       1+X+\cdots+X^{h-1}.
$$
Cancellation in $\mathbf Z[X,X^{-1}]$ recovers the twisted seed even for overlapping strings. Local GL injectivity now identifies $\sigma'_v$ at every place with the prescribed twist. This proves (S).

**Abelian norm family.** In [the power calculation's notation](ABELIAN-NORM-POWER-DEFECT.md#4-the-central-quotient-and-its-cuspidal-multiplicities), take the explicit signs as $r_l$. If $n/h$ is odd, (S) gives one, even when the rational index is large. If $n/h$ is even, form $X$ from the self-twists of **the seed** through $V=A/2A$, not from an assumed cuspidal representation of rank $n$. Put $R=X^\perp$ and $W=\langle b(R,R)\rangle$. Then (S) is exactly $|U/W|$ by the signed isobaric argument applied to the seed. Equivalently the same formula also works in odd seed rank, since then $X=0$ by the determinant and $b(V,V)$ spans $U$.

## 6. A residual family with exactly $n^2/2$ copies

Let $d\ge3$, $n=2^{d-1}$ and $h=n/2$. Take the compositum $K/\mathbf Q$ of $d$ quadratic fields starting with $\mathbf Q(\sqrt{13})$ and $\mathbf Q(\sqrt{17})$, adjoining square roots of distinct primes congruent to one modulo eight times the product of the earlier primes. Dirichlet supplies them. Every ramified odd prime splits in every other factor by quadratic reciprocity (for 13 and 17 use $17\equiv4\bmod13$). The prime 2 is unramified and the fields are real. Thus every decomposition group is cyclic, and distinct prime valuations give independence. In the single-torus norm family take
$$
 H=(\mathrm{SL}_n\times R^1_{K/\mathbf Q}\mathbf G_m)/\mu_n
$$
with diagonal scalars. Then $V=C_2^d$, $U=\bigwedge^2 V$ and $b$ is the universal wedge.

Take the **same** determinant-one dihedral GL₂ cusp $\sigma$ for every $d$, from the [quaternion construction](RANK-ONE-CENTRAL-MULTIPLICITY.md#3-count-the-copies-not-just-the-parameters) over the first two quadratic fields. All four characters of the biquadratic quotient fix the faithful irreducible two-dimensional representation of $Q_8$ by uniqueness in that dimension. Thus they fix the associated cusp by good-place comparison and strong multiplicity one. These are all its quadratic self-twists: after base change to one inducing quadratic field, a self-twist permutes the two distinct inducing characters; the kernel has order at most two by quadratic class field theory. The same bound holds for any GL₂ cusp with a nontrivial quadratic self-twist by [quadratic descent, Proposition 2.3.1](https://arxiv.org/pdf/math/0007203#page=9).

The discrete GL representation $\mathrm{Speh}(\sigma,h)$ has trivial central character and descends to $\mathrm{PGL}_n$. Its pullback to $H$ has exact discrete multiplicity
$$
         2^{\binom d2-\binom{d-2}2}=2^{2d-3}=n^2/2.
$$
Indeed (S) and the signed calculation give precisely this number since $\dim X=2$. It is the **maximum for rank-two seeds in this family** by the same bound. All these copies are residual, not cuspidal, since $h>1$ and the constant-term test agrees in each sector. For $n=4,8,16,32$ the multiplicities are $8,32,128,512$, respectively. This counts actual closed discrete copies; no conjectural arithmetic input is needed for this spectral statement beyond the paper arguments cited above. In C-normalization the finite-image seed has zero archimedean exponents on $\mathbf C^\times$ and $(n+h-2)/2$ is integral, so the example also lies on the C-algebraic locus. The arithmetic interpretation remains conditional.

**Finite replication.** For each $1\le h\le12$, convolve each of the $3^8$ coefficient vectors in $\{0,1,2\}^8$ with a string of $h$ ones. All 78,732 inputs are recovered by reading the leftmost remaining coefficient and subtracting that translated string times the coefficient. The width formula passed for each seed maximum $0,0.01,\ldots,0.49$ at all twelve lengths; at $0.50$ it fails for each length, illustrating the need for strictness. For $d=3,4,5,6$ enumerate all 33,864 alternating forms in total, in a basis with $R$ spanned by the last $d-2$ vectors. Keeping the forms with vanishing trailing block gives the four counts in §6. These tests do not check the spectral theorems.

**Further calculation.** The [multiplicity spectrum](ABELIAN-NORM-MULTIPLICITY-SPECTRUM.md) gives the proposed exact range for all seed ranks in the abelian norm family, including a simultaneous realization with trivial central character in §6's examples.

**Limit of the reduction.** Outside the explicit sign family (S) is a criterion, not yet an effective algorithm for testing global cuspidality. The local surjectivity hypothesis, the central-character and GL dictionaries in DT, and the use of Langlands's constituent theorem are essential. The argument neither settles the non-surjective case nor supplies a Lean verification.
