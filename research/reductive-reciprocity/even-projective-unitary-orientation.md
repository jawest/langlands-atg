# Even projective unitary groups: a character for the missing orientation

*Companion to [odd projective unitary reciprocity](odd-projective-unitary.md). Algebraic character identity and adelic component reduction, not an automorphic occurrence theorem or a Lean certificate.*

## 1. An exterior-power companion detects the outer sign

Let \(n=2m\), over an algebraically closed field of characteristic zero. Let \(J\) be the standard skew antidiagonal matrix with alternating signs, so \(J^t=-J\), \(J^2=-I\), and \(\det J=1\). Use the pinned action \(\theta(g)=Jg^{-t}J^{-1}\) of the nonidentity element \(c\) of a quadratic quotient on \(\mathrm{SL}_{n}\). For an element \((B,c)\) of this semidirect product, set \(M=BJ\).

**Proposition 1.** The function
\[
 P(B,c)=\operatorname{Pf}(M-M^t)
\]
is a conjugacy invariant under \(\mathrm{SL}_{n}\). Under conjugation by \(A\in\mathrm{GL}_{n}\) of determinant \(-1\), it changes sign. If \(S=B\theta(B)\), then \(P(B,c)\ne0\) precisely when \(S+I\) is invertible. Moreover this function, up to the constant sign \((-1)^{m(m-1)/2}\), is the character on the outer component of a representation extending \(\bigwedge^m\) of \(\mathrm{SL}_n\).

**Proof.** Twisted conjugation takes \(B\) to \(AB\theta(A)^{-1}\), so \(M\) goes to \(AMA^t\). Pfaffian congruence gives the determinant factor. Direct multiplication yields \(SM^t=-M\), and thus \(M-M^t=-(S+I)M^t\). The nonvanishing equivalence follows by squaring the Pfaffian.

On \(\bigwedge^m V\) let \(C e_I=\operatorname{sgn}(I,I^c)e_{I^c}\), with both lists in increasing order. The wedge pairing gives \(C^2=(-1)^m\) and \(C(\bigwedge^m g)C^{-1}=\bigwedge^m(g^{-t})\) for determinant-one \(g\). Hence \(T=(\bigwedge^m J)C\) implements \(\theta\), and \(T^2=(-1)^m\bigwedge^m(JJ^{-t})=1\). Assign \(c\) to \(T\) (or \(-T\)). The trace at \((B,c)\) for the first extension is
\[
 \operatorname{tr}((\bigwedge^m M)C)
 =\sum_{|I|=m}\operatorname{sgn}(I,I^c)\det M_{I,I^c}
 =(-1)^{m(m-1)/2}P(B,c).
\]
For the last equality raise \(\sum_{ij}M_{ij}e_i\wedge e_j\) to its \(m\)-th exterior power and divide by \(m!\); moving all first indices ahead of all second indices contributes the displayed sign, and collecting them yields the complementary determinants. This proves the identity. An independent exact integer calculation compared these signed complementary minors and recursive Pfaffians on 96 matrices in dimensions 2, 4, 6, and 8; this is a finite check of the identity, not a Lean proof.

## 2. The arithmetic orientations really differ at finite places

Let \(E/F\) be quadratic CM, with \(F\) totally real. Consider a continuous \(\mathrm{SL}_n\)-valued L-parameter with the preceding outer action, finitely ramified, whose restriction to \(\Gamma_E\) is absolutely irreducible (more generally multiplicity-free with all irreducible blocks of even dimension). Conjugating its full section by a matrix of determinant \(-1\) keeps the determinant-one condition and preserves the underlying general-linear conjugacy class. The two resulting sections are not special-linear conjugate: a simultaneous conjugator between them would yield a determinant-\(-1\) centralizer of the original section. On the restriction each scalar block of a centralizer is fixed by the duality involution up to inversion or paired with its inverse; self-paired blocks have scalar \(+1\) or \(-1\). All such determinants are \(1\) in even block dimensions. In the absolutely irreducible case this just says a scalar centralizing the full section must satisfy \(a^2=1\).

Choose \(\zeta\in\mu_{2m}\) with \(\zeta^m=-1\). The central cocycle on the quadratic quotient, sending \(c\) to \(\zeta\), exchanges these orientations: the twist is implemented by a scalar \(aI\) with \(a^2=\zeta\), for which \(\det(aI)=\zeta^m=-1\). The middle exterior companion changes by the quadratic character of \(E/F\) (on the restriction it is unchanged).

At a real complex conjugation, \(S=I\); Proposition 1 gives nonzero trace. By continuity there is an open conjugacy-invariant neighborhood of the corresponding Galois conjugacy class on which the trace is nonzero, contained in the outer coset. A finite quotient and Chebotarev give a positive-density subset of unramified inert primes where the two middle-exterior traces differ by sign. Thus this ambiguity is not confined to a finite set of bad primes. The companion separates the two possible orientations once the underlying GL section is fixed. It does not in itself recover all local monodromy, enhance a packet, or construct an automorphic companion.

## 3. Exactly two adelic components on the hyperbolic locus

Let \(H=\mathrm{PGU}(V)\) for a hyperbolic \(E/F\)-Hermitian space of even dimension \(2m\), and let \(U^0\) be the image of \(U(V)(\mathbf A_F)\) in \(H(\mathbf A_F)\). Hilbert 90 for the induced scalar torus gives surjectivity of \(\mathrm{GU}\to H\) on rational and local points; at almost all finite places the same holds integrally by the vanishing of the induced torus torsor over the integers. The similitude multiplier modulo norms defines the exact quotient
\[
 H(\mathbf A_F)/U^0\simeq \mathbf A_F^\times/N_{E/F}\mathbf A_E^\times.
\]
In a hyperbolic basis the similitude \(\operatorname{diag}(aI_m,I_m)\) realizes every multiplier \(a\). In particular \(H(F)\) maps onto the image of \(F^\times\). Global class field theory for the quadratic extension gives
\[
 H(\mathbf A_F)/(H(F)U^0)\simeq
 \mathbf A_F^\times/(F^\times N\mathbf A_E^\times)\simeq\mathbf Z/2.
\]
By the [Hasse norm theorem](https://www.jmilne.org/math/CourseNotes/CFTc.pdf#page=244), \(H(F)\cap U^0\) is the rational image of \(U(V)(F)\). Put \(N=H(F)U^0\), an open normal subgroup of index two. On \(H(F)\backslash N\) restriction to \(U^0\) identifies the cusp space with the scalar-center-trivial cusp space of \(U(V)\); rational elements of \(H(F)\) act there by conjugation. Unipotent radicals lift isomorphically and their constant terms agree. Induction from this open index-two subgroup recovers the full cusp space of \(H\), with Haar normalizations irrelevant to the decomposition. Ordinary index-two Clifford theory applies to the irreducible constituent spaces of the \(N\)-action: noninvariant conjugate constituents induce to one irreducible, while invariant constituents permit two extensions differing by the quadratic multiplier character. This statement is about constituents after the rational conjugation action is taken into account; it does not identify packet or multiplicity spaces without computing that action.

The hyperbolic hypothesis is used to realize every multiplier. Do not carry this computation over to arbitrary Hermitian inner forms without checking their rational and local multiplier groups.

## 4. The rank-four target

For \(m=2\) the companion has dimension six and preserves the wedge pairing, with orientation-reversing outer determinant. This is the exceptional root-datum coincidence \(A_3=D_3\). An actual automorphic/GL6 companion compatible with the central quotient at inert places could address the missing even-projective-unitary case. One must still prove the relevant exact transfer and occurrence statement, identify the rational conjugation action on the unitary cusp space, and retain the quadratic orientation rather than only split-place data. Proposition 1 and the index-two computation supply concrete tests of such a theorem, not that theorem itself.


**Continuation:** [The rank-four weak oriented result](even-projective-unitary-pgu4.md) obtains the actual GL₆ companion by central pullback through GSpin₆ and its defining transfer. It establishes both orientations on the irreducible locus, leaving all-ramified and enhancement questions open.
