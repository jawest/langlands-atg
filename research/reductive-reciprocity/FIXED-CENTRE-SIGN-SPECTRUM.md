# A fixed centre can lower the maximum from 1,024 to 128

**Research draft for independent review.** This answers a fixed-character question raised in the [spectral referee report, §4.2](https://github.com/jawest/langlands-atg/blob/1f5e824dd3b4c944cbac44148d3009637f1e63c4/research/reductive-reciprocity/NORM-SPECTRUM-REFEREE-REPORT.md). The phenomenon is not just that one can exclude a whole residual length. One can **keep that length and remove its largest multiplicities**. The proof uses classical cyclic base change and induction, not the proposed GL Galois correspondence. The numerical multiplicities use the companion sector calculation. No Lean or novelty claim.

The [independent model report](https://github.com/jawest/langlands-atg/blob/a05b69997d3da138b247af77aa0aab0c6b42daf7/research/reductive-reciprocity/FIXED-CENTRE-SIGN-SPECTRUM-REFEREE.md) covers §§1–4 subject to the companion inputs. Its dihedral warning rules out dropping the local hypothesis indiscriminately; §5 uses a weaker sufficient condition, not a blanket removal.

## 1. Fixed-character theorem

Use the [abelian norm notation and discrete multiplicity rule](ABELIAN-NORM-MULTIPLICITY-SPECTRUM.md#1-the-spectrum-in-terms-of-an-alternating-map): $K/F$ abelian of exponent $m$, $[K:F]=mn$, $T$ the norm-one torus, $H=(\mathrm{SL}_n\times T)/\mu_n$ diagonally, $n=kh$. Write $C_L$ for the idèle class group of $L$. Choose a unitary extension $\Psi$ of the prescribed unitary central character $\omega$ to $C_K$ and write $\psi$ for its scalar restriction to $C_F$. Put $s=v_2(k)$.

* Length $h$ occurs **iff** $\psi^{-1}$ has a unitary Hecke $h$-th root $\xi$ on $F$.
* If it occurs, **every** subspace $X\le (A/2A)^*$ of dimension at most $s$ occurs as the exact group of quadratic self-twists from $A=\mathrm{Gal}(K/F)$ of a rank-$k$ seed, even prescribing any such root $\xi$ as seed central character.
* Suppose in addition there is a place $v$ split completely in $K$ with $z\in F_v^\times$ satisfying $z^h=-1$ and $\omega_v(z)=-1$. Here $z$ lies diagonally in $T(F_v)$ because $z^{mn}=1$ if $mk$ is even, which we require in this test. Then **only** those subspaces occur. In particular the exact fixed-character list, when nonempty, is
$$
 \left\{2^{\dim U-\dim W_R}:R\le A/2A,\quad \mathrm{codim}\,R\le s\right\}.
$$
This halves the dimension budget $2s$ of the varying-character result. The general case with no such sign is not classified here.

**A point about choices.** Exhaustion by sectors for each choice already makes the nonemptiness test intrinsic once both implications are proved. The next computation is a direct consistency check. The kernel of $C_K\to C_F$ under norm need not equal the image of $T(\mathbf A_F)$: the quotient is the Hasse norm obstruction. Thus one must not simply factor the ratio of two extensions through the norm on *classes*. Instead, for $\Delta=\Psi'/\Psi$ set $r(a)=\Delta(t)$ for $Nt=a^m$, $a$ an idèle of $F$. These lifts exist everywhere, integrally on good units, and give a continuous character since the ratio kills norm-one idèles and norm is open onto its local images. On $F^\times$, $r$ factors through the rational defect $U$; divide by its [adelic sign representative](ABELIAN-NORM-POWER-DEFECT.md#4-the-central-quotient-and-its-cuspidal-multiplicities) to get a Hecke character $\gamma$. The sign is killed by $n$: if $n$ is odd the 2-Sylow of $A$ is cyclic and $U=0$. Consequently
$$
  \psi'(a)/\psi(a)=r(a^n)=\gamma(a)^n
$$
by using scalar $a$ as lift. Thus the root test is intrinsic. The [sector description](ABELIAN-NORM-CENTRAL-CHARACTERS.md#2-spectral-proof) and the central character of a Speh string give necessity. The construction in §3 gives sufficiency.

## 2. An odd local determinant forbids the extra twists

Here is the key lemma independently of $H$. Let $\sigma$ be a unitary cusp on $\mathrm{GL}_k$ and $X$ a finite elementary abelian group of quadratic self-twists, all trivial at $v$. If the central character of $\sigma_v$ takes $-1$ to $-1$, then $|X|$ divides $k$.

Indeed, if $X$ is nontrivial choose a nonidentity character cutting out $L/F$. Quadratic base change is $\tau\boxplus\tau^\theta$ for distinct cusps of rank $k/2$ by [Arthur–Clozel, III, Theorem 4.2(b)](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=218). Twists from $X$ pulled to $L$ permute these two cusps by isobaric uniqueness. At either place above $v$ the product of their central characters takes $-1$ to $-1$: the product globally is the base change of the original central character by good-place determinants and GL₁ uniqueness. Exactly one factor is odd there. No twist can interchange the factors, since every pulled-back twist is locally trivial there. Both factors inherit the whole restricted group, of order $|X|/2$ by class field theory. Continue with the factor that is odd at the chosen place above $v$; the completion there is still $F_v$. This argument does not assume that local base change at an exceptional place has been separately computed.

For the stated sign test every possible seed satisfies $\xi_v(-1)=\xi_v(z)^h=\psi_v(z)^{-1}=-1$. Apply the lemma. In the unrestricted proof it is the possible **interchange** that costs a second bit at each quadratic step.

## 3. Realization at a prescribed determinant

For the desired $X$, let $L\subset K$ be its fixed-field dual, so $[L:F]=|X|$. Enlarge $L$ to an abelian $E/F$ of degree $k$ with $E\cap K=L$: adjoin a cyclic factor of degree $k/|X|$ disjoint from $K$. For a nontrivial factor use a subfield of a rational prime cyclotomic field of the required degree, choosing the conductor prime congruent to 1 modulo that degree and unramified in $K/\mathbf Q$. Total ramification gives disjointness even after composing with $K$.

Let $\epsilon$ be the permutation sign on the embeddings of $E/F$. Choose a fresh finite place split completely in $E K$ where $\xi$ is unramified. Choose a unitary Hecke character $\eta$ of $E$ with scalar restriction $\xi\epsilon^{-1}$ and **distinct** restrictions to the $k$ local unit groups there, all identified with the same group. To see this, prescribe $k$ distinct unit characters of product one: take inverse pairs of arbitrarily high distinct orders and, for odd $k$, the trivial character. The product of the local unit groups embeds compactly in $C_E$ and meets the scalar $C_F$ exactly in the diagonal units: any intervening element of $E^\times$ is scalar by looking at one other completely split place. The scalar image is closed by properness of the modulus map on idèle classes and scaling of the modulus. Its product with the compact group is closed, and the prescriptions agree on the intersection. Apply extension of continuous unitary characters of closed subgroups. No finite-order extension is required.

Induce $\eta$ successively along a prime cyclic tower. Each step is cuspidal by [Arthur–Clozel, III, Theorem 4.2(e)](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=218) and [§6, formulas (6.1)–(6.2)](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=232): a nontrivial conjugate cannot agree since, on iterated base change back to $E$, it gives a disjoint orbit of the distinct conjugates of $\eta$. This orbit description follows inductively from induction at good places and isobaric uniqueness. The resulting central character is $\epsilon\,\eta|_{C_F}=\xi$: at good places the determinant of each Frobenius cycle of length $f$ contributes $(-1)^{f-1}$ times the corresponding character value on a uniformizer. Multiply the cycles and use GL₁ uniqueness.

All twists in $X$ fix this cusp by induction. Conversely a self-twist from $A$ takes $\eta$ to a conjugate on base change to $E$. At the chosen split place its unit restrictions cannot permute the distinct labels, so the conjugate is $\eta$ itself. The twist thus dies over $E$ and factors through $E\cap K=L$, as required. Taking the length-$h$ string completes the construction.

## 4. The same group and the same residual length

Take the [five-radicand group](TEN-SIGNS-1024-COPIES.md) over $\mathbf Q$ with $n=16$, $h=k=4$. The prime $p=3889$ splits completely: square roots of $37,157,173,197,233$ modulo $p$ are respectively $1241,779,806,1776,769$. Also $427^4=-1\bmod p$; lift to $z^4=-1$ by Hensel. Choose a faithful Dirichlet character modulo $p$ and denote its Hecke character by $\xi$, so $\xi_p(-1)=-1$. Extend $\xi^{-4}$ along $C_{\mathbf Q}\subset C_K$ to any unitary $\Psi$ and restrict to $T$ to get $\omega$. Then $\omega_p(z)=-1$ and the length-four space is nonempty.

Here $U=\bigwedge^2\mathbf F_2^5$. For $r=\dim X$, the multiplicity is $2^{10-\binom{5-r}{2}}$. The **entire** length-four list at this $\omega$ is therefore $1,16,128$ ($r=0,1,2$). At trivial central character the [worked example](TEN-SIGNS-1024-COPIES.md) attains 1,024 at this very length. The rational index remains 1,024 throughout.

## 5. A single nonsplit sign suffices

**Addendum for review.** There is no need for the sign place to split completely in $K$. The point is to split it in the **one quadratic field used at each step**, not in all the fields at once.

Keep the sign and root hypotheses of §1 except for splitting. Let $e$ be the dimension of the image of $X$ under restriction to $F_v^\times$. Applying §2 to the kernel alone gives $\dim X-e\le s$. Equivalently, if $R=X^\perp$ in $V=A/2A$ and $\bar D_v$ is the image of the decomposition group, then
$$
 \dim V/(R+\bar D_v)\le s.
$$
If every local twist in the image is trivial **on $-1$**, there is a stronger bound:
$$
 \dim X\le s+\max(e-1,0).
$$
The extra hypothesis holds at any unramified place of $K/F$, and also whenever $h$ is even, since then $-1$ is a square at the sign place.

To prove the stronger bound, the case $e=0$ is §2. For $e>0$, suppose $\dim X\ge s+e$. If $s=0$, the odd rank excludes any nontrivial quadratic self-twist by central characters. Otherwise cut by a nontrivial twist in the local kernel. At a place above $v$ in that split quadratic step, the two cuspidal factors again have opposite central signs at $-1$. Even a locally nontrivial twist cannot exchange them: it changes either sign by $\chi_v(-1)^{k/2}=1$. Thus the odd factor inherits the entire restricted group. Its dimension drops by exactly one, but its local image is unchanged because the completion did not change. Repeat for $s$ steps; the kernel has dimension at least $s-i$ after $i$ steps, so every required cut is available. This would leave at least $e$ independent twists in odd rank, a contradiction.

In particular, at an unramified finite place $e\le1$ and the exact list in §1 follows without complete splitting. For a concrete alternative in §4 use **only $p=89$**, not 3889. In the displayed radicand order the nonsquare bits modulo 89 are $10010$, so the prime is unramified and nonsplit. Since $12^4\equiv-1\bmod89$, lift by Hensel and take a faithful character modulo 89 for $\xi$. The same extension of $\xi^{-4}$ produces $\omega$. At all other finite places the scalar character is unramified, hence trivial on every fourth root of $-1$, and there is no such root at infinity. There is therefore **no completely split sign witness** for this $\omega$, but the exact length-four list is still $1,16,128$.

This refinement changes only the upper bound. Attainment still uses §3 and the numerical interpretation still uses the companion spectral calculation.
