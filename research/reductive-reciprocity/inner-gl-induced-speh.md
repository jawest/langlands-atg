# Induced Jacquet–Langlands for products of Speh blocks

The [discrete Speh note](inner-gl-speh.md) treats one essentially discrete transfer. Here the inducing data can be repeated, and their cuspidal exponent strings can overlap. Neither the result nor its uniqueness criterion is a general Jacquet–Langlands theorem for arbitrary automorphic subquotients.

## Statement

Let \(D/F\) be a central division algebra of degree \(d\) over a number field, and let \(H=\mathrm{GL}_m(D)\). Take unitary cuspidal split representations \(\rho_i\) of degrees \(a_i\), positive lengths \(k_i\) with \(\sum_i a_i k_i=md\), and one real twist \(t\). Set \(\Delta_i=\mathrm{MW}(\rho_i,k_i)\) and write \(\nu\) for the absolute determinant or reduced norm. All induction is normalized. Let \(K_i\) be the least compatible Speh length of \(\rho_i\) for this inner form, as in the [single-block tests](inner-gl-speh.md).

1. The split product \(I=(\mathop{\times}_i\Delta_i)\nu^t\) has nonzero unsigned local transfer at every nonsplit place exactly when \(K_i\mid k_i\) for every \(i\). In this range, transfer is the product of the discrete inner antecedents \(\Delta_i'\), with the same common twist. Both products are locally irreducible and automorphic in the sense of irreducible subquotients of cuspidal induction.
2. Within this family the good transfer data recover the unordered multiset of blocks with multiplicity. Among **all inner automorphic subquotients** with those same almost-everywhere local representations, the induced representation is unique exactly when \(k_i=K_i\) for every \(i\). If any length is larger, there are infinitely many competitors, without a claim that the competitors are unitary or discrete.
3. At a compatible finite \(v\), write the original seed blocks as \(\tau_{ij}\boxtimes S_{b_{ij}}\), set \(p_{ij}=\dim \tau_{ij}\), \(s_{ij}=d_v/\gcd(d_v,p_{ij})\) for the local division degree \(d_v\), and \(r_{ij}=b_{ij}\bmod s_{ij}\). For \(J(N)=\sum_c c^2\), summing squared Jordan lengths with multiplicity, the split and intrinsic inner operators satisfy
\[
J(N_{\mathrm{inner}})-J(N_{\mathrm{split}})=
\sum_i k_i\sum_j p_{ij}r_{ij}(s_{ij}-r_{ij}).
\]
Thus overlaps cannot hide changed monodromy. Their Frobenius-semisimple Weil parts agree; the full intrinsic Weil–Deligne parameters agree precisely when every \(r_{ij}=0\).

## Proof

**Transfer and occurrence.** [Badulescu–Renard, §4 and Propositions 15.1, 15.3–15.4](https://arxiv.org/pdf/0905.4143#page=39) give a ring morphism for the extended local transfer and the factorwise nonvanishing criterion. Their real criterion is Theorem 13.8. At finite places every constituent of degree \(p\) and length \(b\) requires \(d_v\mid pb\) or \(d_v\mid pk_i\); at a real quaternionic place, a one-dimensional original Weil summand requires even \(k_i\). Together these give \(K_i\mid k_i\). The individual rank divisibilities follow as in the discrete statement. [Theorem 18.1 and Proposition 18.2](https://arxiv.org/pdf/0905.4143#page=44) give the discrete antecedents. Untwist by \(\nu^t\), apply unitary irreducibility U(0) on each side, then retwist. The common twist commutes with transfer because corresponding determinant and reduced norm agree.

Put \(h_i=k_i/K_i\) and let \(\rho_i'\) be the inner cuspidal antecedent for length \(K_i\). If \(X_h=\{-(h-1)/2,\ldots,(h-1)/2\}\) with step one, the expanded inner cuspidal induction is
\[
\mathop{\times}_i\mathop{\times}_{x\in X_{h_i}}\rho_i'\nu^{t+K_i x}.
\]
The step \(K_i\) is essential. Each local component of the induced product is a constituent of this expanded induction by exactness and induction in stages, and is spherical almost everywhere. [Langlands, Lemma 1 and Proposition 2](https://publications.ias.edu/sites/default/files/notion-ps.pdf#page=2) give global automorphic occurrence in the stated subquotient sense on both groups. This does not assert discrete occurrence.

**Uniqueness and its failure.** The modulus of the central character determines \(t\). At the good split places, [Badulescu, Proposition 4.1 and Lemma 4.2](https://arxiv.org/pdf/0704.2920#page=25) determine the multiset of unitary split discrete factors, even with overlaps; injectivity of discrete transfer recovers the inner factors. For uniqueness in the larger category, [Badulescu, Proposition 5.7](https://arxiv.org/pdf/0704.2920#page=33), as extended at the end of §18 of [Badulescu–Renard](https://arxiv.org/pdf/0905.4143#page=45), identifies the expanded essentially cuspidal support from the good spherical data. If every \(h_i=1\), this is an irreducible unitary induction up to the common twist, so no other subquotient is possible.

If \(h_i>1\) for some \(i\), choose a good split place \(w\) and write \(K=K_i\). Locally \(\rho'_{i,w}\) is induced from degree-\(K\) characters \(\alpha\circ\det_K\) given by the unramified characters of the split seed, by [Badulescu–Renard, p. 40](https://arxiv.org/pdf/0905.4143#page=40). Take the same character at two consecutive inner exponents. After removing the common character twist, reordering at the level of composition factors gives the pair \(\nu^{-K/2}1_K\times\nu^{K/2}1_K\). This induction contains constants in its unnormalized model, and is reducible. Inducing in stages with the other factors preserves length at least two; the full unramified induction has a one-dimensional hyperspecial-fixed space. Exactness of compact invariants then supplies a nonspherical constituent at \(w\). Replacing only that constituent yields an automorphic competitor by Langlands's theorem, and varying \(w\) yields infinitely many. The replacement is made in the *expanded* induction, not in the original irreducible induction of unitary discrete blocks.

**Monodromy.** Fix one changed occurrence, abbreviate \(s=s_{ij}\), \(b=sq+r\) with \(0<r<s\), \(p=p_{ij}\), and \(k_i=sh\). The single-block Weil–Deligne calculation [in the discrete note](inner-gl-speh.md), from [Badulescu's local formula](https://arxiv.org/pdf/0704.2920#page=18), replaces \(s\) Jordan lengths \(b\) by \(r\) lengths \(s(q+1)\) and \(s-r\) lengths \(sq\) (zero lengths omitted), with each set repeated \(ph\) times. The change is
\[
ph\bigl(r[s(q+1)]^2+(s-r)[sq]^2-sb^2\bigr)=p k_i r(s-r)>0.
\]
The underlying Weil twists agree by the single-block string identity. Intrinsic parameters of these irreducible products are direct sums of those of their inducing data, using the Langlands classification and U(4). Summing over occurrences proves the formula and the equality criterion, without any assumption that the Weil types are distinct.

For a check at a division place of degree two, take trivial character seeds of lengths \(2\) and \(4\) and \(t=1/2\). The split exponent strings \(\{0,1\}\), \(\{-1,0,1,2\}\) overlap and have zero monodromy. The intrinsic inner parameter consists of three \(S_2\) blocks with centers \(-1/2,1/2,3/2\). It has the same six Weil exponents, and \(J\) rises from \(6\) to \(12\).

## Conditional arithmetic consequence

For algebraic seeds \(A_i=\rho_i\nu^{t-(k_i-1)/2}\), assume split cuspidal reciprocity with matching and uniqueness in the seed ranks. If \(R_i\) corresponds to \(A_i\), the arithmetic object on this locus is
\[
R=\bigoplus_i\bigoplus_{j=0}^{k_i-1}R_i\otimes\epsilon_\ell^j,
\]
with \(\epsilon_\ell(\mathrm{Frob}_v)=q_v^{-1}\) for geometric Frobenius. On the image the cuspidal partners of the irreducible summands recover the common twist as the degree-weighted mean of the real exponents, and for each unitary seed the multiplicity at \((k-1)/2\) minus the multiplicity at \((k+1)/2\), relative to \(t\), recovers the number of length-\(k\) blocks. The integer and half-integer strings are treated separately. This inverts the construction on the compatible centered-string locus even with overlaps. Full split Weil–Deligne comparison for the seeds gives that of the split product. It does not turn the split parameter into the intrinsic inner one where the displayed discrepancy is positive.
