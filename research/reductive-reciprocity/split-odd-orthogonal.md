# Conditional generic reciprocity for split odd special orthogonal groups

The dual of split SO₂ₙ₊₁ is Sp₂ₙ. Its standard transfer has degree 2n and uses the **exterior**-square sign, opposite to the sign for [split Sp₂ₙ](split-symplectic.md). This is a consequence of the named classical inputs, not a Lean formalization of global descent.

**Theorem (conditional).** Fix a number field, a prime ℓ, a coefficient comparison, and a global Whittaker datum. Assume classical GL reciprocity in the ranks at issue, with its irreducibility/cuspidality and contragredient comparisons. Assume constituent-wise compatibility between the alternating Galois pairing and the pole at 1 of the partial exterior-square L-function. Then the following sets correspond bijectively:

* unordered sums of pairwise inequivalent absolutely irreducible geometric representations, of total dimension 2n, each with a nondegenerate invariant alternating form;
* isomorphism classes of globally generic cuspidal representations of split SO₂ₙ₊₁, for the chosen Whittaker datum, whose standard GL transfer has L-algebraic cuspidal constituents.

The parameters match at almost all places. With Arthur packet localization and full normalized GL local–global comparison, the finite-place comparison retains Weil–Deligne monodromy.

**Proof.** Each arithmetic constituent gives a cuspidal GL partner, self-dual by the pairing and uniqueness, hence unitary in the essentially unitary convention. By the exterior-square sign assumption each partner contributes the prescribed pole. The [pinned square-sign clause](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Results/AllFields/Transfers/Statement.lean#L44-L49), applied with negative sign and trivial multiplier, supplies one conditional route: a trivial constituent of the exterior-square lift corresponds to an alternating pairing. The common-exponent hypothesis and standard nonvanishing for other unitary constituents identify occurrence of that character with the pole. Distinctness is preserved by GL uniqueness.

Classical generic transfer and descent give a globally generic cuspidal representation with the prescribed isobaric transfer. The irreducibility of the descent and uniqueness on this generic spectrum are the odd-orthogonal results of Ginzburg–Rallis–Soudry and Jiang–Soudry, as recorded in [Lapid–Mao, pp. 30–31](https://arxiv.org/pdf/1309.3190#page=30). There is no central-value hypothesis of the metaplectic type here.

In reverse, transfer gives distinct unitary cuspidal constituents of exterior-square pole type. GL reciprocity and the sign comparison recover the alternating forms on the corresponding irreducible representations. Each form is unique up to scalar, and that scalar is absorbed by rescaling its constituent over the algebraically closed coefficient field. The alternating direct sum therefore determines one symplectic conjugacy class. Semisimple uniqueness for GL and generic uniqueness on SO give the inverse properties.

For the stronger finite-place statement, the global generic Arthur parameter has each constituent in a length-one block. Its localization identifies the standard local parameter with the sum of the ordinary GL local parameters; apply the GL Weil–Deligne comparison constituent-wise. If comparing actual symplectic-valued Weil–Deligne realizations, transport one form along the GL intertwiner and correct it by a polynomial square root of the relative self-adjoint operator. This commutes with the Weil action and the nilpotent monodromy and therefore gives symplectic conjugacy without discarding monodromy.

In rank one this is split SO₃ = PGL₂: the exterior square of the two-dimensional GL standard parameter is its determinant. In higher rank a self-dual *total* standard transfer is not a substitute for the invariant alternating form on each distinct constituent. Repeated constituents and nontrivial auxiliary Arthur blocks are outside the theorem.
