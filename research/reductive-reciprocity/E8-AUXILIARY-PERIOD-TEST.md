# An auxiliary-period test for the seventh root of two

## Result

Two ways of trying to relate the exceptional quadratic periods run into different obstructions.

1. A Galois-equivariant pairing of sheets cannot join the two old fields. Over any auxiliary base on which the sheets can be paired across the two sets, the two upper composita already coincide.
2. On the actual automorphic spaces, a bounded operator commuting with diagonal translations from the cyclotomic field cannot correlate the two pinned representations. There is a quantitative version. At a sufficiently large completely split prime any nonzero invariant pairing on spherical inputs costs at least $N^{4+k}$ in operator norm on a finite Hecke span of radius $N$. Here $k$ counts the positive roots vanishing at the local Satake parameter, in the multiplicative sense specified below. This order is exact.

The second statement gives a falsification test even for distributional constructions. A normalized positive limit in §5 measures a specific mixed period without requiring bounded restriction. Its evaluation for the arithmetic source remains open. **Neither extremal model is excluded here.** The local obstruction is independent of the model dimensions.

## 1. Which numbers would a new comparison have to see?

Let $K=\mathbf Q(\sqrt[7]2)$, $B=\mathbf Q(\zeta_7)$, $F=B^+$, $L=KB$. The two quadratic arrows form a base-change square
$$
\begin{matrix}
 L&\supset&B\\
 \cup&&\cup\\
 KF&\supset&F .
\end{matrix}
$$
In fact $[KF:F]=7$, $[B:F]=2$, $KF\cap B=F$ and $KF\cdot B=L$, by Eisenstein and coprimality. The upper fields are nested. Write $\mathcal G$ for split $E_8$ and consider a full bounded ordinary rational position regular root-integral as in [Fixed line, §§1–3](https://github.com/jawest/langlands-atg/blob/bfa9be33fdd244aa33112cfcbc11d32e9b8d896d/research/reductive-reciprocity/E8-FIXED-LINE.md). All applications of the December manuscripts and of the moving-column law are conditional.

Write $M=m_L,R=m_B,x=m_{KF}$ for pinned multiplicities. In the pinned multiplicity space $V_E$ let $w_E$ denote the Whittaker vector and $v_E$ the normalized pin-one quadratic column for $(E,P)=(L,KF),(B,F)$. More explicitly on the pinned isotype $V_E\otimes\pi_E$, write the global Whittaker functional as $w_{0,E}^*\otimes W_E$ with the prescribed cut functionals and unit spherical vectors elsewhere. With $D_E$ the positive component product times the partial adjoint value at one, use
$$
 w_E=\sqrt{D_E}w_{0,E},\qquad
 v_E=(D_P/\sqrt{D_E})(1\otimes W_E\pi_E(f_E))\ell_P^* ,
$$
for an isolating test and its vertex period. See [XXVI.A, lines 39120–39190](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39120-L39190) and [39730–39805](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39730-L39805).

Take $\|w_E\|^2=m_E$, $\|v_E\|^2=\langle w_E,v_E\rangle=m_P$ with $m_F=1$. Let $a$ be the mean of the seven transported $v_L$ columns. Their off-diagonal pairings are assumed to equal one and $w_L$ is invariant. Then
$$
 s_L=\|a-(x/M)w_L\|^2=(x+6)/7-x^2/M,\qquad
 s_B=\|v_B-w_B/R\|^2=1-1/R.
$$
The cited conditional absence test gives $28s_L+25s_B\ge20$ if $m_K=0$. We use just its two sharp witnesses.

| $(M,R,x)$ | $s_L$ | $s_B$ | Forced vector relation |
|---|---:|---:|---|
| $(36,1,6)$ | $5/7$ | $0$ | $v_B=w_B$ |
| $(75,5,15)$ | $0$ | $4/5$ | $5a=w_L$ |

The relations hold for actual vectors if these data occur. They make sense against any test, even a distribution. No trace has been interpreted as a dimension of invariants.

## 2. Why the polygon comparisons separate

In [XXII, lines 123497–123554](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L123497-L123554) each vertex has two incident edges. Each color therefore gives a Galois-equivariant fixed-point-free involution on the edge set. The following argument works for arbitrarily many such colors, disjoint copies and repeated compositions.

Over $F$ the group of $L$ is $D_{14}=U\rtimes C_2$ where $U=C_7$ fixes $B$. The two embedding sets are $D_{14}$ and $D_{14}/U$. For any finite auxiliary $T/F$ restrict to the image $D$ of its absolute Galois group in $D_{14}$. Stabilizers in the first set are trivial and in the second are $D\cap U$. Equivariant bijections preserve stabilizers. If $D\cap U\ne1$, no alternating path through any of the colors can connect the two types. Even adding intermediate edge sets does not change stabilizers along a path.

If $D\cap U=1$, restriction $D\to D_{14}/U$ is injective. Thus $[LT:T]=[BT:T]$ and $LT=BT$. Conversely in this case the two types are unions of free $D$-orbits and individual orbits can be exchanged. This includes $T=KF$. Such an exchange compares copies over the same upper field. It supplies no operator from the old $B$-space to the old $L$-space. Returning by a cyclic trace inserts a deck operator inside a trace, as in [XXVI.A, lines 10940–10981](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10940-L10981). It does not transport a vector between the two spaces.

In particular the orientation field of the dihedral polygon is indeed $B$. Its occurrence in the Artin correction comes from the virtual edge-minus-vertices character $\eta-1$ [XXVI.A, lines 39250–39257](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39250-L39257). That identity supplies a factor, not an additional $B$-period. The three-period argument of [XXII, lines 136342–136380](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L136342-L136380) puts all three subspaces over a **single** upper field in triality. The [subsequent projection](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L136626-L136677) uses the spin center and self-twists. The [quadratic mixed formula](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L134744-L134760) has a Whittaker contraction upstairs. None of these displayed formulas has the mixed edge incidence needed here. The direct diagonal $B\hookrightarrow L$ instead has seven upper slots per $B$ slot.

## 3. Seven factors at one good place

Fix a sufficiently large rational prime completely split in $L$ outside the cut and one place of $B$ above it, with residue size $q$. Such primes can also be obtained by taking prime divisors of values of the minimal polynomial of an integral primitive element of $L$. Exclude the index and discriminant primes. A root modulo the prime gives a degree-one place and normality gives complete splitting. Infinitely many primes divide the values since for a polynomial with constant coefficient $c\ne0$, the integer $f(cPn)/c$ is one modulo the product $P$ of any proposed finite list and has unbounded size.

Put $H=\mathcal G(\mathbf Q_q)$, $C=\mathcal G(\mathbf Z_q)$ with volume one. The unramified bounded local representation over $B$ is $\pi$ with unit spherical vector $e$ and compact Satake parameter $z$. Above it the upper representation on the seven slots is $\Pi=\pi^{\otimes7}$ under diagonal $H$. Write $\xi=e^{\otimes7}$ and $\phi(g)=\langle e,\pi(g)e\rangle$ with inner products linear in the second variable. For any compactly supported bi-$C$ test $f$,
$$
 (1-\epsilon_q)\|f\|_2^2\le\|\Pi(f)\xi\|^2
       \le(1+\epsilon_q)\|f\|_2^2,\qquad \epsilon_q=O_{E_8}(q^{-5}).
 \tag{4}
$$
The error is uniform in the bounded parameter.

**Proof.** For a dominant coweight $\mu$, put $h=\langle\rho,\mu\rangle$ and $C_\mu=C\mu(q)C$. The Satake transform $P_\mu$ of $q^{-h}1_{C_\mu}$ is the Weyl sum in [XXII, lines 9239–9256](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L9239-L9256). We record why the needed bounds are uniform even at singular parameters. Expand the numerator product over subsets of the positive coroots. Each resulting Weyl sum is an alternant of weight $\mu+\rho^\vee-\sum_{\alpha\in S}\alpha^\vee$ divided by the Weyl denominator, times $(-q^{-1})^{|S|}$. A singular alternant vanishes. Moving a regular weight to the positive chamber gives a signed Weyl character. The Weyl dimension formula bounds its absolute value on the compact torus by $O((1+h)^{120})$. The stabilizer polynomial in the denominator is at least one.

For clarity the volume is $\mathrm{vol}(C_\mu)=q^{2h}W(q^{-1})/W_\mu(q^{-1})$, with $W,W_\mu$ the Weyl and stabilizer length polynomials. This follows by evaluating the same Satake sum at the trivial character $q^\rho$. Every nonidentity Weyl term has a positive coroot sent to a negative simple coroot, killing a numerator factor. The remaining product is independent of $\mu$ and is determined by $\mu=0$. Consequently $|\phi(C_\mu)|\ll (1+h)^{120}q^{-h}$. In type $E_8$ the heights are integers since the coweight lattice is the coroot lattice, and the number at height $h$ is $O((1+h)^8)$. Thus
$$
 \epsilon_q:=\|\,\phi^7-1_C\,\|_1
 \ll\sum_{h\ge1}(1+h)^{848}q^{-5h}=O(q^{-5}).
$$
Indeed the diagonal coefficient is the seventh power, with no absolute value needed until estimation. Expanding the squared norm gives the kernel $\phi(g^{-1}g')^7$. Replacing it by $1_C(g^{-1}g')$ gives exactly $\|f\|_2^2$ and Young's inequality bounds the error. This proves (4).

## 4. Sharp obstruction to bounded correlation

Let $\mathcal S_N$ consist of bi-$C$ tests whose Satake polynomials have frequencies in the radius $N$ ball for a fixed Weyl-invariant Euclidean norm on the rank-eight character lattice of the dual torus. Use the whole ball of Weyl-invariant polynomials, realized by Satake inversion. Define
$$
 k=\#\{\alpha>0:z^{\alpha^\vee}=1\},\qquad
 D_N(z)=\sup_{0\ne f\in\mathcal S_N}
           \frac{|\widehat f(z)|}{\|\Pi(f)\xi\|}.
$$
For fixed $q$ large enough that $\epsilon_q<1/2$ and fixed $z$,
$$
                         D_N(z)\asymp_{q,z} N^{4+k}.          \tag{5}
$$

**Proof.** By (4) and spherical Plancherel, the denominator is comparable to $\|\Delta S\|_{L^2(dt)}$ for $S=\widehat f$, with $dt$ probability Haar on the compact torus and $\Delta(t)=\prod_{\alpha>0}(1-t^{\alpha^\vee})$. Indeed the density is a constant times $|\Delta(t)|^2/\prod_{\alpha>0}|1-q^{-1}t^{\alpha^\vee}|^2$ by [XXII, lines 106943–106971](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L106943-L106971). These spherical identities are the only local harmonic analysis inputs besides the Satake formula above.

Differentiate $\Delta S$ at $z$ exactly $k$ times in a direction avoiding the finitely many vanishing root hyperplanes. The result is a nonzero constant times $S(z)$ because $\Delta$ has exact order $k$. The frequencies of $\Delta S$ have size $O(N)$ and number $O(N^8)$. Fourier Cauchy–Schwarz and Parseval give the upper bound.

For the lower bound choose lattice coordinates and the nonnegative trigonometric polynomial
$$
 K_n(\theta)=\prod_{j=1}^8
   \left|n^{-1}\sum_{r=0}^{n-1}e^{ir\theta_j}\right|^{2m},
 \qquad m=130.
$$
Center at $z$ and sum over the Weyl group, taking $n$ a sufficiently small fixed multiple of $N$ rounded down. This invariant polynomial belongs to the specified ball and has value at least one at $z$. At distance $r$ from its center each summand is $O((1+nr)^{-2m})$ by the geometric sum in a largest coordinate. Near each center $|\Delta|\ll r^k$, and this bound extends by compactness. The weighted square integral per summand is $O(n^{-8-2k})$ by radial integration since $4m>8+2k$. The finite Weyl sum preserves the order. This proves (5), including $k=0$.

Let $\mathcal T$ be a sesquilinear pairing, linear on the upper side, invariant under simultaneous diagonal translations, defined on smooth vectors. Freeze arbitrary smooth factors away from this place and abbreviate the associated local pairing by $T$. Then
$$
 T(\Pi(f)\xi,e)=\widehat f(z)T(\xi,e).                         \tag{6}
$$
Move each translate to the second argument and average over $C$ there. The spherical line is one-dimensional and conjugation in the second argument gives precisely the displayed eigenvalue. This calculation only uses finite sums on smooth vectors. Consequently the norm of $T(\,\cdot\,,e)$ on the indicated finite span is **exactly** $|T(\xi,e)|D_N(z)$.

In particular a sub-$N^{4+k}$ bound along any unbounded sequence forces that spherical pairing to vanish. Any bounded invariant pairing on the two global pinned Hilbert spaces vanishes identically. Indeed apply the argument to elementary smooth tensors, choosing a fresh large split prime for each pair so both inputs are spherical there. Such tensors span a dense subspace. The same conclusion holds on finite multiplicity sums by taking entries. In particular the compression of a bounded diagonal intertwiner to these two isotypes is zero. A positive bounded block form invariant under simultaneous translations has zero off-diagonal block as well, by polarization and the same argument. This rules out the entire class of bounded commuting correlations, independently of how auxiliary fields or smoothing were used to construct them, provided the final block still commutes.

There is a stronger local warning. Suppose one only requires (6) on the radial spans, allowing critical growth. By (4) the map $f\mapsto\Pi(f)\xi$ is injective. Thus **any** matrix of constants on the two multiplicity spaces can be assigned to $T(\xi,e)$ on these spans by (6), with exactly the norm growth in (5) entry by entry. On each finite span the matrix of any such map $A$ even gives a positive block Gram matrix $\binom{1}{A}(1,A^*)$. Its lower diagonal block varies with $A$. This does not realize prescribed global diagonal norms, extend a radial prescription to an invariant global distribution, or evade the bounded obstruction. It shows why the Hecke equation and finite positivity alone do not fix the missing constants.

## 5. A remaining mixed test on automorphic forms

For a multiplicity vector $u$ let $I_u$ denote its automorphic realization. With smooth elementary tensors $\eta,\theta$ spherical at the chosen slots define, where convergent,
$$
 \mathcal T(u,b)=
 \int_{\mathcal G(B)\backslash\mathcal G(\mathbf A_B)}
       (I_u\eta)(\iota g)\ \overline{(I_b\theta)(g)}\,dg ,
 \tag{7}
$$
where $\iota$ is the diagonal inclusion into the $L$ group. Require convergence for the translates used, or a regularization preserving simultaneous translation invariance. For an invariant pairing one must transform the input vectors too. A cutoff on the quotient by itself need not preserve (6). The sharp obstruction explains why proving a uniform Hilbert restriction estimate for a nonzero (7) is the wrong target.

Here are two explicit tests. Form $(u,b)=(5a-w_L,w_B)$ and $(w_L,v_B-w_B)$. For each, replace the seven spherical slots of $\eta$ by $\Pi(f)\xi$ and denote the resulting integral by $\mathcal T_f$. For every $N$ the positive quantity
$$
 \mathcal E_N(u,b)=D_N(z)^{-2}
 \sup_{0\ne f\in\mathcal S_N}
 \frac{|\mathcal T_f(u,b)|^2}{\|\Pi(f)\xi\|^2}
            =|\mathcal T(u,b)|^2                             \tag{8}
$$
is independent of $N$ by (6). The denominator is local and can be calculated from the kernel in (4). For example in a basis $f_j$ of the ball compute the Gram matrix of $\Pi(f_j)\xi$ and use its inverse for the squared dual norm of evaluation. Equivalently choose the explicit Weyl sum of §4 normalized to value one at $z$. Its upper vector tends to zero in Hilbert norm while its mixed integral stays constant. This is a concrete check on any proposed interchange of a Hilbert limit and restriction.

A strictly positive first energy at any admissible inputs rules out $(75,5,15)$. A strictly positive second one rules out $(36,1,6)$. For a test compatible with the all-unit example, the first choice is especially useful. If all counts are one then $a=w_L$, so the first integral is four times the Whittaker-line pairing. The second vanishes already for $R=1$. In the 36 model the first vector has squared norm $25(5/7)+(5/6-1)^2\,36=132/7$. In the 75 model the second lower vector has squared norm $4/5$. Neither surviving vector is forced to pair nontrivially by local analysis.

There is also a geometric check on why (7) is extra data. At one of the split slots the local relative problem for seven upper factors and one lower factor uses the diagonal in eight copies of $\mathcal G$. The quotient has dimension $7\cdot248=1736$ whereas a product Borel has dimension $8(120+8)=1024$. Even over an algebraic closure there is no open Borel orbit. Thus one cannot simply import a spherical open-orbit evaluation for this diagonal. This dimension check alone proves no vanishing or multiplicity assertion.

What remains is a global evaluation or nonvanishing theorem for a **specified difference** of periods in (7), possibly by unfolding the two column constructions before restriction. The polygon formulas, even with arbitrary auxiliary re-pairings as above, and bounded equivariant comparisons do not provide it. Nor does (8) amplify a zero constant into a positive one. Excluding one sharp witness would still leave other possible counts under absence.

