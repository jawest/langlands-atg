# Two generic classes for nonsplit even GSpin groups
## Supplement: checks and indexing

The odd-\(m\) two-block argument passes for \(m\ge3\). The even-\(m\) three-block argument passes for \(m\ge4\), including \(6+2+2\). Here \(E=\mathbf Q(\sqrt{21})\), \(\delta=\chi_{21}\), and the defining dimension is \(2n=2m+2\). These conclusions use the local hypotheses of Theorem 1 in the manuscript and the standard generic transfer and descent inputs below. The constructions verify those hypotheses and additionally force the connected scalar character \(\delta\).

The count is of globally generic cuspidal isomorphism classes for a fixed rational Whittaker datum. The two classes have different full central characters. No assertion of automorphic multiplicity one or unrestricted packet classification follows.

### Descent and indexing correction

[Hundley–Sayag, §12 and Theorem 16.3.1](https://arxiv.org/pdf/1110.6788#page=50) apply since \(\delta_3(-1)=-1\) excludes a square and \(\prod_i\omega_{\tau_i}\delta^{-d_i}=\delta\). Use the following clarification in §2 of the manuscript.

> In the initial chain of the Whittaker character we use ambient matrix indices. The printed display of Theorem 16.3.1(2) starts the chain at \(i=1\) and ends at \(n-2\). Under the embedding following [Lemma 16.1.10](https://arxiv.org/pdf/1110.6788#page=49), the internal entry \(u_{i,i+1}\) in that chain occupies positions \(n+i,n+i+1\). Thus its ambient indices run from \(n+1\) to \(2n-2\). The final entry \(u_{2n-1,2n+2}\) already uses ambient indices. The invariance calculation is independent of the nonzero root coefficients.

All these entries and the descent character avoid coordinate \(2n+1\). The ambient diagonal element with that coordinate positive and all others negative preserves both characters. Its conjugation on the defining complement is induced by minus a reflection. Rational equivariance keeps the reflected constituent in the same descent space. For an arbitrary datum transport the entire comparison by the rational adjoint torus, including the datum in [Asgari–Shahidi, Theorem 3.3](https://arxiv.org/pdf/1101.3467#page=10).

### Rank-independent uniqueness

The proof of [Asgari–Shahidi, Proposition 3.6](https://arxiv.org/pdf/1101.3467#page=11) allows the functional equation for all character tests. Over \(\mathbf Q\), unique factorization separates the variables \(p^{-s}\) after clearing denominators. Each local ratio is constant, preserving the monomial slope as well as the divisor. The Tate divisor difference on a \(q^{\mathbf Z}\)-orbit is injective on finitely supported multiplicities. Twisted higher-dimensional irreducible Weil representations have no inertia invariants.

[Asgari–Cogdell–Shahidi, Theorem 3.2](https://arxiv.org/pdf/1412.6191#page=6) includes split and nonsplit residual degree four. A non-toral residual transfer would have to supply distinct self-paired characters at split or inert unramified places. Even self-paired multiplicities exclude this at split places, and only two unramified square roots are possible at inert places. At \(3,7\) no self-pair exists and only two dimensions are invisible. A higher-degree external GL pair also costs at least four invisible dimensions. For support compatibility cite [Girsch–Kurinczuk, (6.2) and Lemma 6.7, PDF p. 36](https://arxiv.org/pdf/2610.31615#page=36).

In the terminal plane over \(D/k\), the conjugate coroot gives \((\eta\circ N)\zeta^{-1}\) in the positive radical. Since \(\zeta^c=\zeta^{-1}\), conjugation preserves the induction. Use a single Tate variable \(q_D^{-s}=(q_k^{-s})^{f_{D/k}}\) and the fixed induction constant of [Keys–Shahidi, (2.4), (2.8)–(2.10)](https://www.math.purdue.edu/~fshahidi/articles/Keys%20%26%20Shahidi%20%5B1988%2C%2023pp%5D---Artin%20L-functions%20and%20normalization%20of%20intertwining%20operators.pdf#page=9). Comparing slope differences with a sufficiently ramified test recovers conductor one at \(3,7\). The two extensions agree on units and take opposite values \(\pm i\) on \(\sqrt{21}\), interchanged by conjugation.

The parity of pair inversions is adjustable at split places by the self-paired slot. At \(3,7\) a stabilizing permutation must invert equally many entries in each direction in each pair orbit. The resulting two relative Weyl orbits are exchanged by reflection. The rational Clifford volume \(z_V\) goes to \(-z_V\). Evaluating the quotient of two automorphic central characters on \(z_V\) gives \(1=(-1)^{e_3+e_7}\). This leaves exactly the two synchronized choices, both realized by descent.

### Arithmetic checks

For odd \(m\), put \(b=a/\sigma a\) in the cyclic degree-\(m\) extension \(L/E\) of §5. The distinct conjugate two-prime supports give irreducibility. The signed permutation determinant on \(\Gamma_L\) is trivial by \(N_{L/E}b=1\) and then factors through an odd group. In the ray construction the principal generator \(a\gg0\), \(a\equiv1\bmod168\), makes all Hilbert symbols \((a,\sigma a)_w\) trivial except possibly at \(\mathfrak q,\sigma\mathfrak q\). Reciprocity gives
\[
(\sigma a/\mathfrak q)(\sigma^{-1}a/\mathfrak q)=1.
\]
The two ramified quadratic characters coincide. At each \(E\)-place above \(q\) the nontrivial unramified quadratic multiplicity is even by determinant one, and the trivial multiplicity is odd. The explicit primes below use direct residue checks in place of the sufficient ray condition.

| Blocks | \(p\) | \(N_{L/E}a\), \(x=(1+\sqrt{21})/2\) | \(q=N_{L/\mathbf Q}a\) | Order witness | Residue rows |
|---|---:|---|---:|---:|---|
| \(10+2\) | 41 | \(6476053651+2408961332x\) | 28524360224490781813 | 2 | 0---- / +++++ |
| \(14+2\) | 43 | \(4843542273049314+2478211076626285x\) | 4755571160428126418494664982961 | 17 | ++++++0 / +++++++ |

For even \(m\), use \(h=m-1\) and the two planes from \(\sqrt{337},\sqrt{7077}\). The first norm-minus-one unit has selected residues \(2,2,83,25\). The last ratio is \(31\bmod173\) with \(31^{43}=-1\bmod173\). The prescription kills the unit, an odd power of a fundamental unit up to sign. For the second field the first positive Pell denominator in \(X^2-7077Y^2=4\) is 16. The principal elements \(\sqrt{337}\) and \(337+4\sqrt{7077}\) force trivial local characters at 337. Both planes there give \(1\oplus\gamma_{337}\). Elsewhere over a split place of \(E\) they give inverse pairs or two copies of the eigenvalues \(1,-1\). At \(3,7\) they give a pair and the required conductor-one induction. Their determinants multiply to \(\delta\).

Use [Henniart, Théorèmes 3–6](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=6) for cyclic induction, with Théorèmes 3–4 at the completely split real place. Brauer induction gives the simple twisted symmetric-square poles from the exhibited forms. By [Asgari–Shahidi, Theorem 5.11(b)](https://arxiv.org/pdf/1101.3467#page=25) a competing scalar differs by a common self-twist \(\eta\). A plane gives \(\eta^2=1\). The odd determinant-one constituent over \(E\) gives \(\eta_E=1\). The alternative \(\eta=\delta\) is excluded in the two-block family by the plane's unique invariant alternating form, and in the three-block family because it would force \(\lambda^2=1\) against the quartic prescription.

### Replay boundary

Run **python3 gspin_even_ranks_replay.py** with Python 3.8 or later. The companion checks the finite arithmetic by integer operations, including full-order primality certificates. The local transfer, descent, reciprocity and orbit arguments above are mathematical proofs. The single even cyclic substitution in §7.1 only fails the sufficient split-slot test.
