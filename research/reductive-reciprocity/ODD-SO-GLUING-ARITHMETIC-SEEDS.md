# Explicit arithmetic seeds for the odd-SO global gluing diagnostics

**Review note.** This supplies actual number fields and GL₂ cusp forms for the hypothetical arithmetic inputs in D10a and D10b of [the odd-SO closure dossier, cdd4a07](https://github.com/jawest/langlands-atg/blob/cdd4a078721e9f616d3da2536688b875dd0fe770/research/reductive-reciprocity/SPLIT-ODD-SO-ARTHUR-CLOSURE.md). The D10a parity obstruction follows using the indicated Arthur classification. For D10b this file establishes its arithmetic seed. **Subsequent review of the finite packet labels found an archimedean correction:** see [ODD-SO-CROSS-LEVI-ARCHIMEDEAN-CORRECTION.md](ODD-SO-CROSS-LEVI-ARCHIMEDEAN-CORRECTION.md). The originally proposed finite-only obstruction fails; fixing the positive complex member gives the corrected all-place obstruction. All statements retain the dossier's classical and pinned GL dependencies.

## 1. A small concrete example for D10a

Take \(E/\mathbf Q\) to be the modular elliptic curve 49a1 (LMFDB 49.a4, newform 49.2.a.a):
\[
y^2+xy=x^3-x^2-2x-1 .
\]
The [database entry](https://www.lmfdb.org/EllipticCurve/Q/49/a/4) records its equation and the [associated weight-two form](https://www.lmfdb.org/ModularForm/GL2/Q/holomorphic/49/2/a/a/). Directly, \(c_4=105,\ \Delta=-343\), and the minimal discriminant is a unit away from 7. Let \(F=\mathbf Q(\sqrt{-3})\). The prime 7 splits: \(x^2+x+1\) has roots 2 and 4 in \(\mathbf F_7\). Thus both local fields above 7 are \(\mathbf Q_7\).

The local GL₂ representation at 7 is supercuspidal. Indeed over \(\mathbf Q_7\) use the isomorphic short Weierstrass form \(y^2=x^3-35x-98\) (the factor relating it to the completed-square rational form is a 7-adic unit). For \(u^4=7\), rescale by \(x=u^2X,\ y=u^3Y\); the equation becomes \(Y^2=X^3-5X-2u^2\) with good reduction. Over the maximal unramified base, tame inertia sends \(u\) to \(iu\) and its specialization acts by \((X,Y)\mapsto(-X,\pm iY)\) on the good reduction. This order-four automorphism has eigenvalues \(i,-i\) on the two-dimensional \(\ell\)-adic representation, for \(\ell\ne 7\); its square is negation and determinant is one. Frobenius conjugates the generator to its seventh power, interchanging the two distinct inertia eigenspaces. Hence the Weil representation is irreducible with zero monodromy. Local GL₂ LLC gives supercuspidality at both split places.

Use the [cyclic GL₂ base-change theorem](https://publications.ias.edu/sites/default/files/base-change-for-gl2_rpl_2.pdf), or the pinned GL reciprocity for the restricted Tate-module representation in its classical interpretation. The resulting unitary cusp form \(\tau\) over \(F\) has trivial central character, is self-dual symplectic, and is supercuspidal at the two places above 7. Cuspidality is also forced by the irreducible local parameter at either split place: a noncuspidal isobaric base change of rank two would have two character summands there. The \(c=1\) arithmetic normalization is the ordinary elliptic-curve two-dimensional geometric representation of determinant cyclotomic (with the dossier's Frobenius convention).

Its root number is \(-1\). At the two split bad places the local signs are equal and multiply to \(+1\); all other finite places have good reduction, including the place over 3. At the single complex place the normalized weight-two parameter is \((z/|z|)\oplus(z/|z|)^{-1}\), with epsilon factor \(i^2=-1\). Thus \(\epsilon(1/2,\tau)=-1\).

Now use the Saito–Kurokawa Arthur parameter \(\psi=\tau[1]\boxplus\mathbf1[2]\) on split SO₅. [Schmidt, *Paramodular forms in CAP representations of GSp(4)*, §3, Table 2 and (26)](https://math.ou.edu/~rschmidt/papers/CAP_paramodular.pdf) gives the two packet members at each of the two supercuspidal places: XIb has sign \(+1\), XIa* is supercuspidal with sign \(-1\). The global Arthur multiplicity rule uses the product of these signs and the root number just computed. At infinity the local component group is trivial: all irreducible Weil representations of \(W_\mathbf C=\mathbf C^\times\) are characters and the nontrivial Arthur component is accounted for by the quotient by the dual centre. Equivalently the complex place has the unique base member. At every other finite place choose the base member.

Each tuple with exactly one of the two signs negative occurs, by the multiplicity rule. In particular the tuple with both negative signs is individually realizable at every finite place by a globally occurring member. However its two supercuspidal local components exclude induction from any proper Levi. By [Langlands' constituent theorem, Proposition 2](https://publications.ias.edu/sites/default/files/on-the-notion-of-an-automorphic-representation_rpl_4.pdf), an actual automorphic representation with these local components would be cuspidal. The ordinary almost-everywhere standard parameters uniquely recover the discrete Arthur support \(\psi\) under the dossier's decoding theorem; hence this representation would have to occur in that packet. Its product of signs is \(+1\), not \(-1\), and cannot be repaired at the sole complex place. This gives a genuine same-Levi obstruction, not just an abstract sign-vector example.

## 2. Explicit cusp and quadratic character for D10b

Use the elliptic curve
\[
E':y^2=x^3-7x+49,\qquad F'=\mathbf Q(\sqrt{-271}).
\]
The discriminant of \(E'\) is \(-16\cdot7^3\cdot5\cdot37\), and \(c_4=336\). Thus 5 and 37 have multiplicative reduction (conductor exponent one), 7 has additive potentially good reduction with tame irreducible Weil parameter by exactly the order-four scaling argument above (\(x=u^2X,y=u^3Y,\ u^4=7\)), and 2 is the only other possible bad prime. The squarefree discriminant \(-271\) of \(F'\) is 1 mod 8, so 2 splits. At 5, 7, 37, and 11 the roots of \(X^2+271\) are respectively
\[
(2,3),\ (3,4),\ (5,32),\ (2,9).
\]
In particular every bad rational prime splits in \(F'\). The normalized base change \(\tau'\) is cuspidal by the same local irreducibility argument, and \(\epsilon(1/2,\tau')=-1\) by the same finite-place pairing and complex sign argument.

Define a quadratic Hecke character \(\eta\) by the quadratic extension \(F'(\sqrt{\alpha})/F'\), where
\[
\alpha=-36111-52096\sqrt{-271}.
\]
The following residues at the indicated ordered split primes are exact:
\[
\begin{array}{c|cc|l}
p & \alpha\bmod v_+ & \alpha\bmod v_- &\text{local square classes}\\\hline
5&2&1&\text{unramified nonsquare, square}\\
7&3&1&\text{unramified nonsquare, square}\\
37&1&1&\text{square, square}\\
11&2&2&\text{unramified nonsquare, unramified nonsquare}.
\end{array}
\]
At both 2-adic completions \(\alpha\equiv1\bmod 8\), hence is a square. None of the tabulated odd primes divides \(\alpha\). Therefore \(\eta\) is nontrivial at the first place above 7, and at the two places above 11. The latter are good places where the point count of \(E'\) is 8 over \(\mathbf F_{11}\), giving \(a_{11}=4\); the normalized local parameter is an unramified principal series \(\chi\oplus\chi^{-1}\) with \(\chi\ne\chi^{-1}\) and \(\chi\ne\pm1\). Both places have the same trace and may be taken as \(v_2,v_3\).

The twisted global root number is \(+1\). At bad places the twisting character is unramified; the local epsilon ratio is \(\eta_v(\varpi_v)^{a(\tau'_v)}\), since the determinant is trivial and the additive-character conductor term is even. Exactly the first place above 5 contributes \(-1\); the unramified nonsquare at the first place above 7 has even conductor exponent two and contributes \(+1\). At good places with ramified \(\eta_v\), the epsilon ratio of the unramified determinant-one pair is \(\eta_v(-1)\), by the product of the two character epsilon factors. These good-place factors multiply to \(+1\): globally \(\prod_v\eta_v(-1)=1\), and all bad-place characters are unramified, hence trivial on \(-1\). The complex place character is trivial. Thus
\[
\frac{\epsilon(1/2,\tau'\otimes\eta)}{\epsilon(1/2,\tau')}=-1.
\]
The cusp \(\tau'\) and \(\eta\) meet every arithmetic seed hypothesis of D10b, including the two prescribed root signs and the three distinct finite places.

**Rank-three check (resolved separately, see linked correction).** This computation alone does not prove that the three specific SO₇ local representations in D10b lie in the stated local Arthur packets with exactly the displayed signs. In particular \(\eta|\cdot|^{1/2}\rtimes \mathrm{XIa}^*\) is not automatically irreducible; specify the intended irreducible constituent and verify its packet membership and character. The support obstruction must exclude every admissible global proper Levi, not just the original one. These are local representation-theoretic review gates; they should not be silently replaced by the arithmetic existence proved here.

## 3. Reproducible elementary checks

The small computations used above can be repeated without external packages:
```python
from math import prod
D = -271
A, B = -7, 49
a, b = -36111, -52096
assert -16*(4*A**3 + 27*B**2) == -16*7**3*5*37
assert -48*A == 336
assert D % 8 == 1 and a % 8 == 1 and b % 8 == 0
for p, roots, residues in [
    (5, (2,3), (2,1)), (7, (3,4), (3,1)),
    (37, (5,32), (1,1)), (11, (2,9), (2,2))
]:
    assert all((r*r-D) % p == 0 for r in roots)
    assert tuple((a+b*r) % p for r in roots) == residues
    assert all(pow(u,(p-1)//2,p) == (1 if u == 1 else p-1) for u in residues)
assert 1+sum((y*y-x*x*x-A*x-B) % 11 == 0 for x in range(11) for y in range(11)) == 8
```
The residue, discriminant and point-count checks were independently reproduced by exact integer arithmetic. No Lean build or full global spectral formalization is asserted.
