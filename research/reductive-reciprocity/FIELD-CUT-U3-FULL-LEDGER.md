# Full discrete spectrum of definite $U(3)$ over $\mathbf Q(\sqrt3)$

**Review draft.** This is a proposed packet-level arithmetic description on one definite form, not an ordinary all-place bijection for bare Galois representations. The full-spectrum theta-packet input is distinguished from the shorter rank-three rule below.

## Result and dependency boundary

Put $F=\mathbf Q(\sqrt3)$, $E=F(i)=\mathbf Q(\zeta_{12})$, $c$ complex conjugation and $G=U_{E/F}(I_3)$. Take the two complex embeddings above the real places sending $\zeta_{12}$ to its first and fifth powers. Use the standard untwisted base change for $U(3)$, normalized induction, geometric Frobenius, and $h=|\cdot|_{\mathbf A_E}$ with uniformizer value $q^{-1}$. Write $\boxplus$ for formal GL cuspidal support with its Langlands quotient convention. Here $q$ refers to the field of the uniformizer. Write $\omega=\omega_{E/F}$.

**Theorem (with inputs specified below).** The full automorphic spectrum is indexed by the five rows of §1, with local choices and a global test. For generic parameters a finite matrix over $\mathbf F_2$ decides occurrence and counts all tensors, across all levels, by (3). For either remaining row there is a published general test using local theta lifts, §3. In rank three the classical double-string rule (4) makes that test explicit subject to the precise transcription check in §4. The triple string gives exactly one character. For the standard arithmetic restriction to $E$ the forward construction requires only established special cases of GL reciprocity. For the converse we stipulate the GL interface in §5. Even with that interface, deleting either the packet choices or the distinction between the two $SL_2$'s gives false versions of the theorem.

The spectral inputs are as follows.

* [Kaletha–Mínguez–Shin–White (KMSW), §5, Thm. 5.0.5, printed pp. 205–206](https://arxiv.org/pdf/1409.3731#page=206) explicitly assumes Hypothesis 3.6.3 and Thm. 2.6.2 at every place. The paragraph immediately before the theorem says both have been established for **generic parameters on pure inner twists**. See also the end of §4 and the warning on p. 9. In this range the theorem kills nondiscrete parameters and gives precisely the direct sum with prescribed global character for discrete ones. I use the circulated manuscript, without asserting journal publication. It assumes the quasi-split results. It does not by itself give the two Arthur strings below.
* [Chen–Zou (CZ), JEMS 27 (2025), 4769–4843, Thms. 2.1, 2.6, 7.7](https://doi.org/10.4171/JEMS/1564) give respectively exhaustive near-equivalence classes, a published alternative proof of the generic formula independent of KMSW, and the full theta-packet formula here. In particular the first two assertions do not need an extension of KMSW to nongeneric parameters. [CZ pp. 4771–72](https://ems.press/content/serial-article-files/51452?nt=1#page=3) explain the dependence on quasi-split classification.
* Use [Mok, Memoirs AMS 235 (2015), no. 1108, §§2.4–2.5 and Cor. 9.2.4](https://arxiv.org/pdf/1206.0882), including the localization and sign theorems. “Published” here describes the cited sources, not a certification of all upstream trace formula arguments. For the local intertwining and co-tempered packet inputs see [Atobe et al.](https://arxiv.org/abs/2410.13504). A [preprint on the nonsplit weighted fundamental lemma](https://arxiv.org/abs/2611.26750) claims the remaining twisted consequence. I take the quasi-split classification as an input and do not independently certify that claim. No December arithmetic tensor curve manuscript is used.

The group has $F$-rank zero and anisotropic center, so the entire spectrum is discrete and cuspidal in the constant-term sense, including the characters. It is a pure inner twist of $U(1,-1,1)$ via the isometry torsor of the two Hermitian spaces. Since $|\mathrm{disc}(E)|=144=12^2$, $E/F$ is everywhere unramified at finite places. In particular $-1$ is a local norm there and the twist is locally trivial. At split places the group is $GL_3$, with no division algebra forms. The primes over 2 and 3 are inert, by adjoining $\zeta_3$ and $i$ respectively to the ramified quadratic completions of $F$. The real signatures are $(3,0)$ twice. These facts verify the group hypotheses and fix the local pure forms.

## 1. The five rows and all real weights

Use $\Pi[d]$ for a unitary cuspidal $GL_n/E$ block tensored with the $d$-dimensional **Arthur** representation. The $d=1$ is suppressed. In the table $P,B$ have degrees three and two, $\beta,\beta_i,\lambda$ degree one. Each bare block is conjugate self-dual of conjugate-orthogonal sign, except $\lambda$ of conjugate-symplectic sign. Thus $\beta|_{\mathbf A_F^\times}=1$ and $\lambda|_{\mathbf A_F^\times}=\omega$. For higher degrees the plus criterion is the pole at one of partial $\mathrm{Asai}^+$ in the standard convention. In particular $B$ is the block **after** the auxiliary change of parity used in transfer from $U(2)$.

| Parameter | Standard specialization on $E$ | Test |
|---|---|---|
| $P$ | $P$ | all local packet choices |
| $B\oplus\beta$ | $B\boxplus\beta$ | one parity |
| $\beta_1\oplus\beta_2\oplus\beta_3$ | sum of the three distinct characters | two parities |
| $\lambda[2]\oplus\beta$ | $\lambda h^{1/2},\beta,\lambda h^{-1/2}$ | (4) or §3 |
| $\beta[3]$ | $\beta h,\beta,\beta h^{-1}$ | determinant |

Indeed [CZ §2.1, Case U1](https://ems.press/content/serial-article-files/51452?nt=1#page=6) requires distinct pairs $(\Pi,d)$ of sign $(-1)^{d-1}$ with $\sum nd=3$. This enumerates them. A reducible binary sum does not supply an additional binary cuspidal source. Good local parameters determine the specialized cuspidal support by GL uniqueness ([Jacquet–Shalika II, Thm. 4.4](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf)). Unitary normalization and real norm powers recover the rows uniquely. In particular a shift by $1/2$ cannot be hidden inside an unshifted unitary character. CZ Thm. 2.1 concerns **full** near-equivalence classes, possibly empty.

At either real place use the following three numbers.

* For the generic rows take the exponents $a$ of $(z/\bar z)^a$ of the standard restriction to $\mathbf C^\times$. Require three distinct integers and exactly these angular characters.
* Write $\lambda_j=(z/|z|)^{k_j}$ and $\beta_j=(z/\bar z)^{b_j}$, $k_j$ odd. Take $((k_j+1)/2,(k_j-1)/2,b_j)$ for the double string, requiring $|d_j|\ge3$ for $d_j=k_j-2b_j$. For the triple take $(b_j+1,b_j,b_j-1)$.

Sort in decreasing order and subtract $(1,0,-1)$. This is the unique compact highest weight. Conversely **every** dominant integral triple gives three distinct shifted integers, without a self-pairing or parallel-weight requirement. This assertion describes the local test, not global existence for a fixed level. In fact any pair of compact types occurs somewhere if the level may vary. Choose a sufficiently small finite compact open so its intersection with $G(F)$ is trivial (the real group is compact and rational points are discrete in the adeles). Functions supported on the identity finite double coset then contain the regular representation of the compact real group. Peter–Weyl and discreteness give the assertion.

For the generic case this is compact LLC. For the strings this uses the classical compact transfer in §4, also consistent with [Ichino §§5.3.1–2, pp. 12–14](https://arxiv.org/pdf/2002.09148#page=12) and [Mœglin–Renard Thm. 1.1](https://arxiv.org/pdf/1804.06121). Infinitesimal character singularity excludes collision. In the double case the adjacent pair gives equal entries *after* subtraction at the corresponding two positions. A triple of strictly decreasing highest weights therefore excludes both nongeneric rows at once.

## 2. Generic formula as a finite matrix

Here generic means trivial Arthur $SL_2$. Even at a finite quasi-split place a member can lack a Whittaker model. A compact real member has no quasi-split Whittaker interpretation on its own group.

**Boundedness.** The generic real test makes $P$ regular cohomological. For $B$ first twist by a conjugate self-dual unitary character $\mu$ restricting to $\omega$. Its odd angular exponents move the two integral exponents into $\mathbf Z+1/2$, precisely the regular cohomological lattice for $GL_2$. An explicit $\mu$ is given in §4. Apply [Caraiani, Cor. 5.9](https://arxiv.org/pdf/1010.2188#page=64) to $P$ and $B\mu$, then untwist. All finite local blocks are tempered. This argument uses the real test before invoking tempered packet bijections.

Let $t$ be the number of global blocks. At a split place choose the unique GL member in the selected orientation. At an inert place take the full Frobenius-semisimple WD parameters of the blocks, with inertia and monodromy. Equivalently work on $W_{E_w}\times SL_2^D$, the latter **Deligne** group. List the distinct irreducible conjugate-orthogonal summands $T$ of the total parameter. For $T=\rho\boxtimes S_a$ its sign is the sign of $\rho$ times $(-1)^{a-1}$. Form the matrix and vector
$$
 M_v(T,i)=[T:\Pi_{i,w}]\pmod2,\qquad z_v=M_v{\bf1}.
$$
Choose a local column $u_v$ of bits indexed by $T$, subject to $u_v^t z_v=0$. Its character on a reflection in the $T$ multiplicity space is $(-1)^{u_v(T)}$. This specifies an actual unique local member by Mok Thm. 2.5.1, including residue characteristic two. Equivalently invert the Whittaker-normalized endoscopic character identities on the local component group by finite Fourier inversion. The zero vector is the generic choice.

Indeed the centralizer on a good multiplicity space is orthogonal. Wrong-sign spaces are symplectic and paired non-self-dual spaces give general linear groups, both connected. The scalar $-I$ has determinant vector $z_v$, necessarily nonzero since the total degree is odd. Flipping global block $i$ has determinant vector the $i$th column of $M_v$. This proves both the constraint and the localization rule, including coincidences. For unramified data with $N=0$ the unramified eigencharacters are inverse paired except values $\pm1$ on a uniformizer. Only $+1$ has good sign. Hence the packet is singleton. There are only finitely many nonzero choice spaces, even with no level bound.

Let $b(j)$ denote the block containing the middle exponent at real place $j$, and $e_i$ a coordinate vector. Ichino §5.3.1 gives $(+,-,+)$ on the ordered real lines of $U(3,0)$, since all positions are in $I^+$. Its restriction to block flips is negative just on $b(j)$. This is a character **before** dividing by the center. Each real character is negative on the scalar, their product positive. Thus, writing
$$
 D=\bigoplus_{v\text{ finite inert}}z_v^\perp,\quad
 A:D\to{\bf1}^\perp\subset\mathbf F_2^t,\quad
 A(u)=\sum_v M_v^t u_v,\qquad b=e_{b(1)}+e_{b(5)},                 \tag{2}
$$
the answer is
$$
 m(u)={\bf1}_{A(u)=b},\qquad
 \#\{\text{occurring tensors}\}={\bf1}_{b\in\mathrm{im}A}
                           2^{\dim D-\mathrm{rank}A}.        \tag{3}
$$
This follows directly from KMSW 5.0.5 or CZ 2.6. The global epsilon character is trivial by [CZ Prop. 5.4, Remark 5.5](https://ems.press/content/serial-article-files/51452?nt=1#page=25) using Mok Thm. 2.5.4. No individual tensor is counted twice because the local tempered parametrizations are injective on the fixed form.

**Consequences.** For $P$ every choice occurs. For $B+\beta$ a place can correct a mismatch exactly when the parity column of $B$ is nonzero and distinct from that of $\beta$ (the latter is a unit vector). Indeed a functional killing their sum but nonzero on one exists precisely then. For example a good irreducible degree-two Deligne block gives a correction even with no splitting into two WD lines. A binary pair of identical good lines gives none. For three lines a repeated pair supplies just the flip of both repeated indices, three distinct lines supply the full even subspace, and a scalar supplies none. These tests depend on the full WD isomorphism classes. Matching inertia alone does not implement (2).

## 3. Full test independent of the rank-three sign transcription

Here is a fallback with a precise representation-theoretic meaning even if one declines the classical normalization below. It requires the quasi-split input in larger rank. Use [CZ §3, §5.3 and Thm. 7.7, pp. 4822–23](https://ems.press/content/serial-article-files/51452?nt=1#page=55). The global Witt index is zero, so every $n_i$ with $d_i>1$ is strictly larger than that index, exactly Assumption 7.2. No local Witt-index inequality is needed. In Case U1 take $r=4>3$, split skew-Hermitian $W$ of dimension $2r+2=10$, $\chi_W=1$, $\chi_V=\mu$ as above, and coherent additive and Whittaker data as in CZ §3.5. For any elliptic parameter $\psi$ above use
$$
 \Theta(\psi)=(\psi\otimes\mu)\oplus\mu[7].
$$
The extra summand is distinguished by length. At each place run through the quasi-split $U(W_v)$ A-packet with its multiplicities and labels. Keep the nonzero small theta lifts down to $G_v$. Pull each label back by the CZ map $\ell_v$ on component groups, matching the original summands after twist and then projecting modulo the large scalar. Use every lift giving the requested local representation, with the almost-everywhere prescribed spherical choice. Multiply the pulled-back labels on the global block flips and count the choices equal to
$$
 \epsilon_\psi(e_i)=
 \prod_{j\ne i}\epsilon(1/2,\Pi_i\times\Pi_j^\vee)^{\min(d_i,d_j)}.
$$
This is the multiplicity by CZ Prop. 5.4, Lemma 5.6 and Thm. 7.7. This test may be used directly on **all** elliptic inputs and all real representations before any classical pruning in §1. It counts packet entries, so it needs no prior injectivity assertion for a nongeneric theta packet. It is a spectral criterion, not a numerical procedure for computing arbitrary theta lifts from matrices.

In particular the double-string global character on **both** generators is $W(\lambda/\beta)$, by duality and conjugation invariance. This verifies the global factor independently of the translation of local signs. CZ Remark 7.8 distinguishes theta packets from the usual ones. An assertion about the former alone does not identify every classical local member and its label.

## 4. Classical reductions and a falsifier for ordinary WD matching

Write $\beta(x)=\nu(x/x^c)$ for the unique norm-one torus character, by Hilbert 90. For the triple string take $\nu\circ\det$. It occurs once as an eigenfunction. Any other tensor in the class agrees at a good split place, hence is invariant under the local special unitary group. Strong approximation away from that place for the simply connected group $SU_3$, isotropic there, forces global derived invariance (Platonov–Rapinchuk, *Algebraic Groups and Number Theory*, 1994, Thm. 7.12). Indeed for each adele translate one uses density away from that place and rational left invariance. The determinant has a section, and equality of good base-change characters gives equality of the characters. Thus the principal answer requires no sign convention.

**Specific classical input R.** Use Rogawski [*Automorphic representations of unitary groups in three variables*](https://doi.org/10.1515/9781400882441), §§12–14, and [*The multiplicity formula for A-packets*](https://mathscinet.ams.org/mathscinet/article?mr=1155235), pp. 395–419, §1, Thm. 1.2 for anisotropic groups. The exact translation used is that a compact place contributes the singleton in §1 with sign minus, a split finite place the GL Langlands quotient of the specialized characters with sign plus, and a finite inert place either of the following.

* Plus is the Langlands quotient of normalized Borel induction from $(x,t)\mapsto\lambda_w(x)|x|_w^{1/2}\nu_v(t)$ on $\mathrm{diag}(x,t,\bar x^{-1})$.
* Minus is the supercuspidal companion, **outside** that induction. In [Haan Thms. 3.4–5](https://arxiv.org/pdf/1501.00885) and [the combined Thm. 3.2, (3.1)–(3.3)](https://arxiv.org/pdf/1503.03399#page=8) use $\chi=\lambda_w$, $\phi=\beta_w\lambda_w^2$ and target sign $+1$. Use the source line sign opposite to $\epsilon(1/2,\phi\chi^{-3},\psi_E^2)$ for this supercuspidal and the equal sign for the quotient, with the additive character of that theorem. This rank-one theta realization differs from the larger auxiliary lift of §3.

For a finite set $S$ of inert minus choices the classical answer is
$$
 m(S)=\tfrac12(1+(-1)^{|S|}W(\lambda/\beta)),\qquad
 W(\lambda/\beta)=(-1)^{3+\#\{j:d_j>0\}+\sum_{v\ \mathrm{inert}}a_v(\lambda/\beta)}. \tag{4}
$$
The two real minus signs cancel. Thus for valid real weights at least one choice always works, and exactly half of $2^s$ choices at $s>0$ variable inert places work with all others fixed. There are countably infinitely many occurring tensors if arbitrary levels are allowed.

**Audit boundary.** The precise outstanding check for the short rule is the general-central-character version of R against the original chapter, which I could not inspect directly. [Evra et al., Def. 7.12 and Thm. 7.13](https://math.huji.ac.il/~parzan/Ramanujan_bigraphs.pdf#page=93) give the definite rational case with $\varphi=\lambda/\beta$, $\rho'=\nu$. [Dimitrov–Ramakrishnan Thm. 3.2](https://www.kurims.kyoto-u.ac.jp/EMIS/journals/DMJDMV/vol-20/33.pdf#page=11) use mixed signature and $\nu_M(x)=\nu(\bar x/x)$ in the root number. [Bakić et al., §§3.4–3.6, Thm. 3.11(1)](https://math.mit.edu/~sdlh/papers/aws.pdf#page=14) give the projective case $\beta=\lambda^{-2}$ including anisotropic forms. These are checks with different scopes. Twisting both lines by the same determinant character preserves their ratio but cannot in general kill a central character without a cube root. I do not deduce R in general from those special cases. Section 3 supplies an alternative even without R.

**Arithmetic evaluation.** Use Tate's local constants for the trace character twisted by $i$. Split pairs cancel by the functional equation. At infinity with positive exponential one gets $i^{|d|+d}$. At an inert place write $\lambda/\beta$ as the unramified quadratic times $\alpha$ trivial on the base field. The twist contributes $(-1)^{a_v+D_v}$ with $D_v$ the local different exponent of $F/\mathbf Q$. The other factor is one. Indeed rescale the additive character to base conductor zero and put $T(x)=\mathrm{Tr}_{E_w/F_v}(ix)$. At conductor $n>0$ group the normalized Gauss sum by base units modulo $\varpi^n$. Each orbit contributes its $\alpha^{-1}$ weight times
$$
 q^{-n}(q^n{\bf1}_{T=0\bmod\varpi^n}
              -q^{n-1}{\bf1}_{T=0\bmod\varpi^{n-1}}),\quad q=\#\kappa_v.
$$
The trace pairing is perfect, so the kernel at each positive level consists exactly of base scalars by cardinality. The first sum gives one, the second zero by primitivity on the kernel of reduction of the unit quotient (the entire quotient for $n=1$). At conductor zero $\alpha=1$. This includes residue characteristic two. The different $(2\sqrt3)$ contributes $2+1$ at the inert primes above 2 and 3, proving (4)'s root calculation.

**Actual counterexample, already projective.** Take $\mu=\lambda$ unramified at all finite places of angular exponents $(23,5)$ and $\beta=\lambda^{-2}$. Such a character exists. Both fields have class number one by Minkowski bounds $18/\pi^2,\sqrt{12}/2$. The units of $E$ are generated by $\zeta=\zeta_{12}$ and $1+\zeta$, since the latter has norm $2+\sqrt3$ generating the totally positive units and norm-one units are roots of unity. The phases on these generators are trivial since $23+5\cdot5=48$ is divisible by 24. Define finite values by the inverse infinity value on any generator of the idele ideal. The restriction to $F$ equals $\omega$ by the real signs and class number one. The angular differences $(69,15)$ ensure compact regularity and preclude descent interchanging the two places.

Here $W(\lambda^3)=-1$. By the projective theorem the finite everywhere-spherical tensor fails and a single supercuspidal choice above 2 succeeds, as does the analogous choice above 3. The projective representations inflate to $G$. Indeed any unitary similitude of multiplier $a$ in degree three has $a^3$ a norm by determinants, hence $a$ a norm. Rescaling gives a unitary representative, locally and globally, as projective similitudes lift to similitudes by Hilbert 90 for the scalar restriction of scalars. This identifies the central-trivial spectra. At the selected place ordinary base change has
$$
 \beta_w\oplus(\lambda_w\boxtimes S_2^D)
$$
with monodromy of rank one, whereas the specialized arithmetic direct sum has rank zero there. Their semisimplified Weil representations agree. **Frobenius semisimplification retains $N$** and cannot resolve this conflict. Conversely discarding $N$ cannot distinguish the two local choices. Changing the global semisimple representation while keeping its good polynomials is impossible by Chebotarev and Brauer–Nesbitt. At infinity the ordinary compact parameter also differs from the unbounded Arthur specialization. It is the infinitesimal character that agrees.

## 5. Native arithmetic inverse and its limits

Fix $\iota:\overline{\mathbf Q}_\ell\simeq\mathbf C$. We classify the **standard semisimple restriction to $G_E$ with Arthur grouping and local choices**. This target makes sense without descent to $\mathbf Q$ or an assertion about a universal global Langlands group. Write $e$ for the cyclotomic character corresponding to $h$.

**Forward.** For a generic block of degree $n=2,3$ put $\tau_2=\mu,\tau_3=1$. Attach the usual cohomological representation to $\Pi\tau_n$ and correct its geometric LLC normalization by the avatar of
$$
 \tau_n^{-1}h^{(n-1)/2}.
$$
Indeed in the convention $\mathrm{rec}((\Pi\tau_n)h^{(1-n)/2})$ this gives exactly $\mathrm{rec}(\Pi)$. The correcting character is algebraic even for $n=2$ because the odd angular exponent cancels the half shift. Use [Caraiani Thm. 1.1 away from $\ell$](https://arxiv.org/pdf/1010.2188#page=1) and [Thm. 1.1 above $\ell$](https://arxiv.org/pdf/1202.4683#page=1). This includes full inertia and Deligne monodromy after Frobenius semisimplification, at the coefficient places via potentially semistable WD. The real exponents are integral after correction. Take direct sums, using rank-one class field theory for the remaining blocks. This step needs neither an all-fields inverse theorem nor an assertion that a base change to $GL_3$ on the nongeneric locus has ordinary all-place compatibility.

For the strings put $X=\lambda h^{1/2}$, $Y=\beta$, with avatars $x,y$. The exponents of $X$ are $((1+k_j)/2,(1-k_j)/2)$ at each conjugate pair. The outputs are respectively
$$
 x\oplus y\oplus xe^{-1},\quad xx^c=e,\quad yy^c=1,
 \qquad\text{and}\qquad
 ye\oplus y\oplus ye^{-1},\quad yy^c=1.
$$
They have zero monodromy at all finite places. A geometric rank-one inverse recovers $X,Y$ ([Johansson Thm. 9](https://arxiv.org/pdf/1307.6478#page=7)). The equations give exponent sums one and zero, so $Xh^{-1/2}$ and $Y$ are unitary by compactness of the norm-one idele class group. Their restrictions kill norms and the real parity distinguishes $\omega$ from $1$. Thus these tests work directly on geometric lines without a square root of $e$. The separated good absolute values identify the ordered terms.

**Conditional inverse on the generic rows.** Stipulate conventional GL reciprocity over $E$ in ranks two and three for semisimple geometric input, with matching good polynomials, algebraicity and irreducible/cuspidal equivalence. See the pinned [AdicReciprocity fields](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23711-L23731) and [challenge target](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L37672-L37675). The latter is a statement file with placeholders. The identification of its interfaces with conventional objects is an explicit assumption. In particular the field called Matching there concerns almost all places. It does not by itself imply a monodromy theorem.

Decompose a geometric semisimple rank-three input. For the generic rows require distinct irreducibles, each individually conjugate-dual. Take their GL partners. Conjugation and duality agree by good polynomials and strong multiplicity one, hence the partners are conjugate self-dual and unitary (the real norm exponent must equal its negative). Check the compact real test from the GL parameters. The plus sign then follows even without an arithmetic Asai transfer. Indeed by the two seed results [KMSW Props. 1.3.1 and 1.3.3](https://arxiv.org/pdf/1409.3731#page=67) each cuspidal block has a definite global parity realized locally. At a real place the distinct characters $(z/\bar z)^a$ are individually conjugate-orthogonal since their values at $-1$ are $+1$. A form of opposite parity would require even multiplicity on each such character. Equivalently one can retain the Asai pole test in §1. Apply §2 and require (3), or its image condition for an unmarked input. The forward construction now agrees with each original summand by Chebotarev. Thus even the all-finite WD identification in this inverse follows from the special forward theorems once weak reciprocity produces the partners. No Galois irreducibility at a chosen coefficient prime is deduced simply from a good Frobenius calculation.

## 6. A native generic failure and reproducible controls

For a direct test put $D=U(1)$, and take three characters of $D$ with pairs of real exponents $(12,8),(4,16),(0,-4)$. At the dyadic place use $(\eta,1,\eta)$, where $\eta$ on the residue norm-one group sends the reduction of $\zeta$ to $\zeta^8$. Use trivial characters on the remaining finite maximal compacts. The exponent sums on $\zeta$ including the finite correction are $60,84,-12$, all multiples of twelve. Thus the characters exist. Indeed a norm-one fractional ideal is $I/I^c$ by selecting one prime from each split pair, and $I$ is principal. The only remaining obstruction on the norm-one torus is therefore the norm-one units $\mu_{12}$. Pull back by $x/x^c$. The middle indices are 2 and 1. The sole available nonzero local vector flips 1 and 3, while the target flips 1 and 2. Both finite tensors fail at all levels. Replacing the pairs by $(12,8),(8,16),(0,0)$ and the dyadic characters by $(\eta,\eta,1)$ gives the required flip. Only the nongeneric dyadic member of this **generic** parameter occurs. The unordered real weight sets differ between the two places, so these tests genuinely use the base field.

The following independent check enumerates the determinant constraints for all partitions of three lines, including two simultaneous exceptional places.

~~~python
from itertools import product
from collections import Counter

def local(labels):
    masks = [sum(1<<i for i,a in enumerate(labels) if a==x)
             for x in sorted(set(labels))]
    return [sum(m for m,b in zip(masks,u) if b)
            for u in product(range(2),repeat=len(masks))
            if sum(m.bit_count()*b for m,b in zip(masks,u))%2==0]

spaces = [local(s) for s in ("000","001","010","100","012")]
for V,W in product(spaces,repeat=2):
    C = Counter(x^y for x,y in product(V,W))
    assert all(k.bit_count()%2==0 for k in C)
    assert set(C.values()) == {len(V)*len(W)//len(C)}
for A,B,U,ok in [
    ([12,4,0],[8,16,-4],[8,0,8],False),
    ([12,8,0],[8,16,0],[8,8,0],True)]:
    assert all((a+5*b+u)%12==0 for a,b,u in zip(A,B,U))
    mid=lambda a: sorted(range(3),key=a.__getitem__)[1]
    assert (((1<<mid(A))^(1<<mid(B))) in local(U)) == ok
print("passed")
~~~

**Scope.** The finite count (3) counts irreducible tensors, not dimensions of their fixed vectors. The double-string specialization cannot serve as ordinary WD for every tensor. Nothing here promotes generic KMSW to arbitrary A-parameters, proves GL reciprocity from scratch, or computes local theta lifts algorithmically. The [pinned project](https://github.com/jawest/langlands-atg/tree/2b05f268c208853945f1380bca9938987d3e5654/research/reductive-reciprocity) provides the [inert tests](https://github.com/jawest/langlands-atg/blob/2b05f268c208853945f1380bca9938987d3e5654/research/reductive-reciprocity/FIELD-CUT-U3-INERT.md) and the [rank-three normalization question](https://github.com/jawest/langlands-atg/blob/2b05f268c208853945f1380bca9938987d3e5654/research/reductive-reciprocity/FIELD-CUT-U3-MISSING.md). The independent full-spectrum fallback is CZ 7.7 with its own labels.
