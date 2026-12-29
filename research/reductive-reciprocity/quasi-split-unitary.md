# Conditional reciprocity for multiplicity-free generic quasi-split unitary packets

Let $E/F$ be a quadratic extension of number fields, let $G=U_{E/F}(n)$ be quasi-split, and set $\delta=(-1)^{n-1}$. Fix $\ell$ and the coefficient comparison. Use geometric Frobenius and the **standard** stable embedding, namely Mok's choice $\kappa=+1,\chi_+=1$ in [equations (2.1.6)–(2.1.9)](https://arxiv.org/pdf/1206.0882#page=9).

Assume classical GL reciprocity in the relevant ranks over $E$ up to $n$ and over $F$ up to $n^2$, including matching, geometricity, absolute irreducibility versus cuspidality, and the stipulated temperedness for unitary algebraic cusps. Assume [Mok's quasi-split classification and Asai-sign theorem](https://arxiv.org/pdf/1206.0882#page=35) as classical inputs, including the stabilization hypotheses required for their use. This note is not an independent proof of those inputs.

**Conditional theorem.** The discrete generic global parameters of $G$ with $L$-algebraic cuspidal base-change constituents correspond bijectively to unordered direct sums of distinct absolutely irreducible geometric $G_E$-representations $r_i$, of total degree $n$, **each** conjugate self-dual of sign $\delta$. These are packets, not individual automorphic representations.

For a lift $s\in G_F\setminus G_E$, the sign of $r_i$ is the scalar $\eta_i\in\{\pm1\}$ in
$
B_i(y,r_i(s^2)x)=\eta_i B_i(x,y),
\quad B_i(r_i(h)x,r_i(shs^{-1})y)=B_i(x,y),
$
for a nonzero pairing $B_i$. Schur's lemma makes the space of such pairings (before imposing the sign) a line, and transposition in this formula acts as an involution. Replacing $s$ by $hs$ transports the pairing by an invertible factor $r_i(h)$ or $r_i(h)^{-1}$, in the corresponding argument, without changing the sign.

**Proof of the sign comparison.** For one constituent $r$ of rank $m$, conjugate self-duality for $r$ is equivalent to that for its GL partner $\Pi$ by unramified matching and uniqueness on both sides. Let $D=r(s^2)$. On $r\otimes r^s$ over $G_E$, extend the action of $s$ by $x\otimes y\mapsto e\,y\otimes Dx$, where $e=\pm1$. This squares to the action of $s^2$ and implements the required conjugation on $G_E$. The space of $G_E$-invariant pairings is one-dimensional, and the $s$-formula fixes it precisely when $e=\eta(r)$. Thus the tensor induction $T_e(r)$ has a trivial constituent exactly for the correct sign.

Its restriction to $G_E$ is semisimple: up to the conjugate-dual identification it is $\operatorname{End}(r)$, and the Zariski closure of an absolutely irreducible characteristic-zero representation has reductive identity component. The full tensor induction is semisimple by averaging over the two cosets. It is geometric by tensor stability and finite-extension descent for de Rham representations. At split good places its Frobenius eigenvalues are the products of the two sets of local eigenvalues. At inert good places write $\alpha_i$ for the eigenvalues of $D$, taking $s$ to be geometric Frobenius there. The inverse Euler polynomial is
$
\prod_i(1-e\alpha_iX)\prod_{i<j}(1-\alpha_i\alpha_jX^2).
$
These are the Asai Euler factors in this normalization. The stipulated temperedness for the unitary $\Pi$ makes the eigenvalues have complex absolute value one. By GL reciprocity in ranks at most $m^2$ the constituents of $T_e(r)$ give an isobaric sum; their good eigenvalues force their essentially unitary exponents to be zero. Standard GL nonvanishing at 1 then gives
$
\operatorname{ord}^{\rm pole}_{z=1}L^S(z,\Pi,\mathrm{Asai}^e)
=\dim\operatorname{Hom}_{G_F}(T_e(r),1)
=[e=\eta(r)].
$
In particular the proof does not deduce the sign merely from self-duality.

**Packets and local comparison.** [Mok, Definition 2.4.7 and Theorem 2.5.4](https://arxiv.org/pdf/1206.0882#page=25) require each block to have the **ambient** parity $\delta$. A constituent of rank $n_i$ therefore uses embedding sign $(-1)^{n-n_i}$ when described as a simple parameter for its own lower-rank group. Apply the sign comparison and reciprocity to every block in either direction. Uniqueness of the isobaric and irreducible decompositions gives the bijection.

For $k$ distinct blocks the reduced global component group is $\{\pm1\}^k/\langle(-1,\ldots,-1)\rangle$. In the discrete generic case the canonical global epsilon character is trivial by [Mok, equation (2.5.7) and Theorem 2.5.2](https://arxiv.org/pdf/1206.0882#page=35). A restricted tensor product of local members in compatible Whittaker normalization occurs with multiplicity one if its product of packet characters is trivial on that global group, and with multiplicity zero otherwise. Triviality of the canonical character does **not** mean that every choice of local labels is permitted when $k>1$.

If the GL hypotheses include full local–global compatibility over $E$, at every finite place of $E$ the localized base-change parameter matches the Frobenius-semisimplified Weil–Deligne representation of $\bigoplus_i r_i$, including its monodromy. This compares parameters after standard base change and does not purport to reconstruct the individual local enhancement. No assertion is made for a twisted ambient embedding without the additional character data or for repeated or nongeneric Arthur blocks.
