# Regular generic reciprocity for all inner forms of odd special orthogonal groups over totally real fields

*Reviewed conditional paper deduction on the stated locus. Adapted from the [independent inner-form draft](https://github.com/jawest/langlands-atg/blob/640ab432952e7e54c123c3f8b3dd63eca96ef307/research/reductive-reciprocity/inner-odd-orthogonal.md), whose further symplectic-group investigation remains under review. No Lean verification is claimed.*

## 1. The precise theorem

Let \(F\) be totally real, \(G=\mathrm{SO}(V)\) for any quadratic space \(V/F\) of odd dimension \(2n+1\), and fix an odd integer \(w\), a coefficient prime \(\ell\) and coefficient identification. Use geometric Frobenius and \(\nu\) for the norm character. Put \(\mu_w=\epsilon_\ell^{-w}\), matching \(\nu^{-w}\).

Assume the classical interpretation of the pinned GL correspondence, including irreducible/cuspidal matching, contragredients, twists, signed square lifts, Hodge–Tate/archimedean weights, and the claimed temperedness in the appropriate unitary normalization. For the full finite comparison assume also the strong WD clauses, including the coefficient place. The exact declarations are linked in [the independent note §2.1](https://github.com/jawest/langlands-atg/blob/640ab432952e7e54c123c3f8b3dd63eca96ef307/research/reductive-reciprocity/inner-odd-orthogonal.md#21-arithmetic-input-from-gln). These are named inputs, not independently established here. For occurrence use Arthur and [Ishimoto, Theorem 3.14](https://arxiv.org/pdf/2301.12143v2#page=22), for tempered local packets and the generic global multiplicity formula on every inner form. Use [Wallach, Theorem 4.3](https://mathweb.ucsd.edu/~nwallach/tempered-cuspidal.pdf#page=8) for cuspidality.

Consider unordered multiplicity-free sums \(R=\bigoplus_i R_i\) of absolutely irreducible geometric \(2n_i\)-dimensional representations, \(\sum n_i=n\), admitting alternating pairings into \(\mu_w\). Require the combined Hodge–Tate weights at every embedding to be distinct. Then:

* These objects biject with regular generic discrete Arthur data \(\psi=\boxplus_i\pi_i[1]\) of odd SO, where the distinct unitary cuspidal \(\pi_i\) are symplectic type and \(A_i=\pi_i\nu^{-w/2}\) are L-algebraic. The bijection is between \(R_i\) and \(A_i\) under GL. An even \(w\) gives no such regular objects.
* On **any** inner form \(G\), the actual occurring representations for \(\psi\) are precisely the restricted products of the actual local packet members satisfying the finite label rule in §3 below. Each occurs once, and each is cuspidal. For the split group the trivial-label tuple always occurs. Different \(\psi\) give different near-equivalence classes.
* Under strong GL matching, every occurring cusp has full finite Weil–Deligne parameter the symplectic class of
\[
  \iota\,\mathrm{WD}_v(R)^{\mathrm{F-ss}}\otimes \nu_v^{w/2},
\]
including the monodromy at all finite places, even those where \(G\) is nonsplit and those over \(\ell\). Here the half-integral twist is applied only to complex local Weil parameters. No half Tate character of the Galois group is used.
* The global \(R\) determines the near-equivalence class; individual representations additionally require the local labels. This does not claim regular nongeneric Arthur reciprocity, classification of arbitrary nonregular archimedean packets, or a proof for inner symplectic groups.

## 2. Arithmetic normalization and why odd weight is forced

The alternating similitude pairing implies \(R_i\simeq R_i^\vee\otimes\mu_w\); GL duality and twist give \(A_i\simeq A_i^\vee\nu^{-w}\). Thus \(\pi_i=A_i\nu^{w/2}\) is self-dual and its real central norm exponent is zero by equality with its contragredient. It is unitary and tempered under the named GL inputs. The signed exterior-square constituent test in [the pinned Transfers statement](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Transfers/Statement.lean#L44-L49), and the degree-two twist law, identify the pairing with the trivial constituent of the exterior square of \(\pi_i\). By the signed square-pole dictionary this is its symplectic type. These implications reverse, and GL uniqueness gives the desired arithmetic bijection.

At a real place, unitarization sends a Hodge–Tate weight \(b\) to exponent \((w-2b)/2\) in the normalized character of \(\mathbf C^\times\). Self-duality, even dimension and distinctness give nonzero distinct exponent pairs \(\pm\tau_j\), each corresponding to a two-dimensional \(I(\tau_j)=\operatorname{Ind}_{\mathbf C^\times}^{W_{\mathbf R}}((z/\bar z)^{\tau_j})\). Invariant pairings on \(I(\tau_j)\) have sign \((-1)^{2\tau_j}\), since the square of the nontrivial Weil coset is \(-1\in\mathbf C^\times\). The whole parameter is symplectic by the symplectic-type classification. Every irreducible constituent occurs once, so must itself be symplectic. Hence \(\tau_1>\cdots>\tau_n>0\) are half-odd integers and \(w\) is odd. The highest weight \((\tau_1,\dots,\tau_n)-(n-\tfrac12,\ldots,\tfrac12)\) is integral. This corrects a potential mismatch between L-algebraic GL input and C-algebraic odd-SO discrete series; in particular a trivial-multiplier regular symplectic sum does not supply this locus over a real place.

## 3. Actual packets on all inner forms, not just split SO

Write \(A=\bigoplus_i\mathbf F_2e_i\) for the global component group before quotient by its central element \(z=\sum_i e_i\). Given a local bounded parameter
\(\phi_v=\bigoplus_i\operatorname{rec}(\pi_{i,v})\)
as a symplectic sum, let \(A_v=\pi_0 Z_{\mathrm{Sp}_{2n}}(\phi_v)\). Decompose into irreducibles \(\tau\) of the local Langlands group. The multiplicity form is symmetric for symplectic \(\tau\), alternating for orthogonal \(\tau\), and dual-paired for non-self-dual \(\tau\). Therefore
\[
 A_v=\bigoplus_{\tau\text{ symplectic}}\mathbf F_2 a_\tau,\quad
 d_v(e_i)=\sum_\tau(m_{i,\tau}\bmod2)a_\tau,\quad
 z_v=\sum_\tau(m_\tau\bmod2)a_\tau.
\]
This follows by taking determinants on the orthogonal multiplicity factors; the other factors have connected centralizers.

For a finite \(v\), [Ishimoto Theorem 3.11(4), as proved for bounded parameters in Theorem 3.14](https://arxiv.org/pdf/2301.12143v2#page=21), identifies local packet members bijectively with the characters \(\eta_v\) of \(A_v\) having \(\eta_v(z_v)=\chi_{G_v}(-1)\), where the right side is \(+1\) for split and \(-1\) for nonsplit. In particular the nonsplit packet is nonempty precisely when some symplectic constituent has odd multiplicity. If the parameter is unramified, \(A_v=0\) and only the split group is relevant, with a single unramified member.

For real \(v\), write the signature as \(1+2a_v,2(n-a_v)\) (the odd entry first). For the ordered positive weights \(\tau_j\), let \(W_i(v)\) be the positions belonging to the block \(i\). The discrete real packet has labels \(\varepsilon_j\in\{\pm1\}\) with
\[
 \#\{j:\varepsilon_j=(-1)^{n+1-j}\}=a_v,\qquad
 \eta_v(d_v(e_i))=\prod_{j\in W_i(v)}\varepsilon_j.
\]
This is the real pure-inner-twist calculation in [Taïbi §3.1.1 and §3.2.1](https://arxiv.org/pdf/1510.08395v1#page=12), using the aligned dominant weight coordinates. The central value is \((-1)^{n(n-1)/2+a_v}\). For odd SO there is a unique Whittaker datum; the order-two labels are unaffected by inversion convention. Both real parametrizations use the pure-inner transfer normalization, so the labels are read in the same convention. For forms split at all finite places Taïbi's Thm 4.0.1 directly gives this same rule.

Ishimoto Theorems 3.12–3.14 identify the generic discrete spectrum by the product rule
\[
 \boxed{\ \prod_v \eta_v(d_v(e_i))=+1\quad\text{for every global block }i.\ }
\]
The central compatibility holds globally by the product formula for the Kottwitz invariant of the given inner form. All local characters outside the finite set of real and ramified parameter places are trivial; if the group is nonsplit at any omitted place the packet is empty. Thus this is an explicit finite problem over \(\mathbf F_2\), including existence (the rule can have no solutions) and multiplicity (every allowed actual local tuple occurs once). The spectral formula counts individual representations, not outer orbits; odd SO has no rational diagram outer ambiguity here.

The local data are tempered by the input and discrete-series at every real place by §2. Restrict a smooth finite-level square-integrable cusp candidate to the finite disjoint union of arithmetic quotients at infinity. Wallach's theorem implies that every such vector in the tempered discrete summand is cuspidal on these quotients. Unipotent strong approximation identifies these rational-parabolic constant terms with the adelic constant terms. Thus only cuspidal occurrences arise; if one real group is compact the group is anisotropic over \(F\), giving the same conclusion directly. Recovery of \(\psi\) from good primes uses strong multiplicity one for the isobaric GL sum; GL uniqueness recovers \(R\). The local formula follows from GL comparison for the \(A_i\) and the actual packet parameters in Ishimoto. A linear intertwiner of two symplectic representations can be made symplectic because invariant nondegenerate alternating forms are equivalent under the commutant (decompose into multiplicity spaces; equivalently use the pairing-transport argument). Thus the WD comparison is a symplectic connected conjugacy class, not merely a list of Frobenius eigenvalues.

## 4. A concrete compact example and the obstruction to occurrence despite local relevance

For the positive-definite rank-seven \(E_7\) lattice form over \(\mathbf Q\), \(G\) is compact at infinity and split at all finite primes. The genus has one class and the finite level-one stabilizer is \(W(E_7)^+\) of order 1,451,520, as stated in [Chenevier–Renard §5.1](https://arxiv.org/pdf/1207.0724v3#page=61). Let \(\Delta_{19,7}\) be the level-one degree-four symplectic cuspidal block supplied by that paper, and \(\Delta_{11},\Delta_{21}\) the classical level-one degree-two blocks. All are unramified at finite primes. For \(n=3,a_\infty=3\) the unique compact label is \((-1,+1,-1)\). Therefore:
* \(\Delta_{19,7}\boxplus\Delta_{11}\), with ordered positive weights \(19/2,11/2,7/2\), has blocks at positions \(\{1,3\}\) and \(\{2\}\); both products are \(+1\). It gives one actual cuspidal representation on compact SO₇, with highest weight \((7,4,3)\) and unramified finite components.
* \(\Delta_{19,7}\boxplus\Delta_{21}\) has blocks at positions \(\{2,3\}\) and \(\{1\}\), whose products are both \(-1\). Thus it does not occur although every local packet is nonempty.
* For a regular level-one sum of three distinct degree-two symplectic blocks, the singleton positions 1 and 3 fail the rule. For a degree-four plus degree-two generic pair, the degree-four block must occupy positions \(\{1,3\}\). This concerns the specified generic parameter, not the absence of all other possible Arthur data at a given weight.

The first positive case and the absence of the second are independently reconciled with [Chenevier–Renard Table 12](https://arxiv.org/pdf/1207.0724v3#page=110): the former weight triple appears and the latter is absent. The supplied [23-weight finite group replay](https://github.com/jawest/langlands-atg/blob/640ab432952e7e54c123c3f8b3dd63eca96ef307/research/reductive-reciprocity/checks/compact_so7_level_one.py) is linked for reproduction but was not independently executed for this publication. The mathematical occurrence proof uses the named packet theorems, not that computation.

## 5. Scope boundary

This opens a previously unstarted inner-form row with a two-way regular generic theorem for odd SO, conditional on the specified GL inputs and published endoscopy. The broader row includes other GSp and inner symplectic/even-orthogonal cases and remains partial. The possible refined endoscopic sign issue raised for inner symplectic groups in the independent draft §7 is under review and is not an assertion of a gap in the published work.
