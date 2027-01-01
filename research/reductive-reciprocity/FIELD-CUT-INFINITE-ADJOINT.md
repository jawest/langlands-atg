# A regular dihedral double string with infinite adjoint image

## Proposed results for review

The Selmer localization and the spectral comparison below require separate independent verification.

The finite-projective-image hypothesis of [POLARIZED-STRINGS §6, revision e612d46](https://github.com/jawest/langlands-atg/blob/e612d46a9a599571fe1e8c25db01501663836e6a/research/reductive-reciprocity/FIELD-CUT-POLARIZED-STRINGS.md) can be removed for a family of irreducible rank-two lower blocks. There are two different mechanisms.

* Over $E=\mathbf Q(i)$, an explicit induced Kummer extension joins **one of two** local copies at 11. It comes from $4+\sqrt5$ and works simultaneously at every coefficient prime. Every finite subset of primes $p\equiv 11\bmod 20$ can be switched independently. One Tate tensor on the irreducible block can join only zero or two.
* For the same family the **entire** space of polarized local ordinary monodromy matrices is attainable at each coefficient prime, with finite support and fixed graded pairing. The proof uses Selmer duality and a published character vanishing theorem of Newton–Thorne. At 13 a rank-one switch on just the $+1$ Frobenius line is possible geometrically and impossible even by the diagonal induced construction. It is excluded by the split automorphic packet.
* The switches at 11 and its indicated analogues give actual discrete tensors for quasi-split $U(2,2)$ on the stated classification inputs. Section 7 transfers the finite tensor to the definite $U(I_4)$ by comparing two archimedean lifts in a larger quasi-split packet. This argument uses the stated multiplicity and theta theorems with their endoscopic dependencies. The arithmetic proof does not require them.

The comparison is with Frobenius-semisimplified ordinary Weil–Deligne data retaining $N$. It supplies a geometric realization, without identifying it with an extension extracted from automorphic cohomology. The Selmer argument is prime by prime. Only the explicit Kummer part supplies common algebraic inputs for all primes. No general arithmetic GL correspondence or December manuscript enters.

## 1. Field and character choices

Put
$$
 F=\mathbf Q,\quad E=\mathbf Q(i),\quad L=\mathbf Q(\sqrt5),\quad
 K=\mathbf Q(\sqrt{-5}),\quad M=EL=EK.
$$
Use $c$ for complex conjugation, fixing $L$, and $\sigma$ for the nontrivial element over $E$ in $M$. Thus both $c$ and $\sigma$ invert the imaginary quadratic coordinate of $K$. The discriminant of $K$ is $-20$. Its class number is two by the Minkowski bound $2\sqrt{20}/\pi<3$, the ramification at 2 and the impossibility of norm two in $\mathbf Z[\sqrt{-5}]$. The units are $\{\pm1\}$.

For every positive even integer $a\ge2$ use the everywhere finite-unramified unitary Hecke character $\xi$ on $K$ with
$$
 \xi_\infty(z)=(z/\bar z)^a,\qquad
 \xi_f(\mathfrak a)=(u/\bar u)^{-a/2},\qquad \mathfrak a^2=(u).
$$
The formula is multiplicative, independent of the generator, and gives the inverse infinity value on principal ideals. It kills base idèles. Let $\theta=\xi\circ N_{M/K}$ and
$$
 \Pi=\mathrm{AI}_{M/E}\theta,\qquad \Psi=\Pi[2].
$$
The two infinity characters of $\Pi$ have exponents $a,-a$ on $z/\bar z$. In particular $\theta^\sigma=\theta^{-1}\ne\theta$, so quadratic automorphic induction is cuspidal. Both $\Pi^\vee$ and $\Pi^c$ are isomorphic to $\Pi$. For the classical quadratic induction theorem and Euler factors see [Harris, *Monomial representations*, pp. 1–2, theorem (1)–(5)](https://webusers.imj-prg.fr/~michael.harris/SatoTate/notes/Monomialreps.pdf#page=1), recording the Jacquet–Langlands construction in degree two. We use the automorphic induction of a character only.

Here are extra checks on the full finite standard parameter. Away from ramification of $M/E$ the two unramified Euler roots give the induced parameter with $N=0$. Indeed the local standard factor has degree two, so the full two-dimensional space is inertia fixed and in $\ker N$. The only possible ramification of $M/E$ is above 5, by base changing $L/\mathbf Q$. There the factor has degree one, with one unramified line. The global quadratic self-twist of induction by $\omega_{M/E}$ gives the same local self-twist. Hence the other line must be its ramified quadratic translate, and $N=0$ since inertia characters differ. This agrees with local induction of the unramified character in a ramified quadratic extension (extend the character by matching the common residue Frobenius). Thus the finite comparison here needs no inference from equality of unramified polynomials alone.

For the Asai sign, outside the bad places the parameter is the restriction of $U=\mathrm{Ind}_{K}^{\mathbf Q}\xi$ in Weil notation, by the single double coset for the two distinct quadratic fields. In a monomial basis its matrices on $K$ are $\mathrm{diag}(\xi,\xi^{-1})$ and a complex conjugation $c$ interchanges the coordinates. The plus tensor induction of a restriction decomposes as
$$
 \mathrm{Sym}^2 U\ \oplus\ (\det U)\omega_{E/F}
     =1\ \oplus\ \mathrm{Ind}_{K}^{\mathbf Q}\xi^2\ \oplus\ \omega_{L/F}.
$$
Indeed the flip on the tensor square acts negatively exactly on the exterior square. The symmetric middle line is fixed and $\det U=\omega_{K/F}$. The incomplete plus Asai product has a simple pole at one by the Hecke factors. The minus product twists this list by $\omega_{E/F}$ and has no pole. Thus the bare sign is $+$, required for a double on $U(4)$, in the convention of [Mok, Theorems 2.4.2 and 2.5.4](https://arxiv.org/pdf/1206.0882#page=36).

The expanded infinitesimal coordinates and the corresponding compact highest weight are
$$
 (a+\tfrac12,a-\tfrac12,-a+\tfrac12,-a-\tfrac12),\qquad
 (a-1,a-1,1-a,1-a).
$$
They are regular in infinitesimal character, including $a=2$. Consecutive entries within each string give equal adjacent highest-weight entries. Strict dominance of the highest weight would be incompatible with the double. The unitary bare $GL_2$ representation is in integral **L-algebraic** coordinates. Its cohomological normalization has the half-norm shift, for instance $\Pi|\det|^{1/2}$ has half-integral infinity coordinates with integral differences after subtracting $\rho_2$ at both labels. We keep $\Pi$ unitary in the Arthur parameter. The statement about cohomology concerns the regular algebraic infinitesimal character of the unitary representation and that shifted GL normalization.

## 2. Lower block and the adjoint action

Use geometric Frobenius, $e=\epsilon_\ell$ corresponding to $\nu=|\cdot|$, $t=e^{-1}$, and a fixed coefficient comparison. Let $\alpha=r_\ell(\xi)$ be the rank-one avatar. Work over finite coefficient extensions, enlarging as necessary. Define
$$
 U_\ell=\mathrm{Ind}_{\Gamma_K}^{\Gamma_F}\alpha,\qquad
 A=t\,U_\ell|_{\Gamma_E}=t\,\mathrm{Ind}_{\Gamma_M}^{\Gamma_E}\alpha|_{\Gamma_M}.
$$
Rank-one class field theory with the locally algebraic comparison gives de Rham characters, potentially crystalline at $\ell$, with the given smooth factors. See [Patrikis §2.3, especially Theorem 2.3.13 and the preceding construction](https://people.math.osu.edu/patrikis.1/variationsrevision.pdf#page=37). Finite induction gives the induced WD parameter also above $\ell$ by restriction to a splitting field and permutation of its labelled summands (equivalently the finite-coset formula on period modules). The characters on $\Gamma_M$ have distinct labelled weights $a,-a$ up to order and sign convention. Their ratio has infinite image. Thus $A$ is absolutely irreducible for every $\ell$ and has infinite projective image. The target standard semisimplification in $C$-coordinates is $A\oplus At$, the evaluation shifted by $\nu^{-3/2}$. Its four weights are distinct.

Choose the basis in which $U_\ell(c)$ is the swap $S$ and $\Gamma_K$ acts diagonally as above. Directly on the diagonal subgroup and on matrices of the form $\mathrm{diag}(z,z^{-1})S$,
$$
 A(g)^t A(cgc^{-1})=t(g)^2 I_2\quad(g\in\Gamma_E).
$$
Set $W=\mathrm{End}(A)$ with conjugation by $A$ on $\Gamma_E$ and **positive transpose** on $c$. This is the linear action in the mixed extension problem. As $\Gamma_F$-modules we obtain
$$
 \boxed{\displaystyle W=W_{\rm diag}\oplus W_{\rm off}
      =\mathbf Q_\ell[\mathrm{Hom}_F(L,\bar F)]
          \ \oplus\ \mathrm{Ind}_{\Gamma_K}^{\Gamma_F}\alpha^2 .}       \tag{1}
$$
Scalar extension is understood. On the diagonal projectors $c$ is trivial, and the permutation on $\Gamma_E$ is the quadratic one for $M/E$, giving $L/F$. On the off-diagonal units transpose agrees with conjugation by $S$. Thus the latter action is exactly the restriction of the ordinary conjugation action by $U_\ell$ to the two off-diagonal units, with characters $\alpha^{\pm2}$ on $\Gamma_K$. This verifies the sign and the field of induction. Applying a theorem for the negative transpose adjoint of a unitary group without this calculation would leave a sign gap.

For a cocycle in $H^1(F,W(1))$, kill its value on $c$ by a coboundary, possible also over $\mathbf Q_2$. Then its restriction $k$ to $\Gamma_E$ satisfies $k(cgc^{-1})=-k(g)^t$. Put
$$
 R(g)=
 \begin{pmatrix}I&k(g)\\0&I\end{pmatrix}
 \begin{pmatrix}A(g)&0\\0&t(g)A(g)\end{pmatrix},\qquad
 H=\begin{pmatrix}0&I\\I&0\end{pmatrix}.
$$
The cocycle law gives multiplication. The unipotent factors cancel in the pairing and the diagonal factors give
$$
 R(g)^t H R(cgc^{-1})=t(g)^3 H,\qquad H^t=H.                         \tag{2}
$$
In connected coordinates $(u,d)=(gz^{-3},z^2)$ with multiplier $d=e$, outside action $(u,d)\mapsto(d^{-3}\Phi u^{-t}\Phi^{-1},d)$ and $\Phi^t=-\Phi$, send $c$ to $(H^{-1}\Phi^{-1},-1)c$. Its square is one since the two minus signs cancel. This is the cyclotomic $C$-polarization, as in [Berger–Weiss §2.5](https://arxiv.org/pdf/2009.13980#page=11) and the pinned note §1.

## 3. A simultaneous Kummer construction

For $u\in L^\times$ write $V(u)$ for the Kummer extension of $1$ by $e$ over $L$ and $B(u)=tV(u)$, an extension of $t$ by $1$. Take
$$
 R_u=\mathrm{Ind}_{\Gamma_M}^{\Gamma_E}
            \big(t\alpha|_{\Gamma_M}\otimes B(u)|_{\Gamma_M}\big).
                                                                    \tag{3}
$$
Exact induction gives the two desired layers. This is the diagonal summand of (1) by Shapiro. Explicitly, in a coset basis the off-block extension entries are diagonal after dividing by the upper graded action. They are the two conjugate Kummer cocycles, with the coset permutation in their cocycle law. Restricting the Shapiro class from $F$ to $E$ gives these entries by the single double coset. Thus (2) applies after changing the splitting. This proof needs neither a splitting of the full adjoint nor a scalar lower block over a finite extension.

For $p\equiv11\bmod20$, the prime splits in $L$, is inert in $E$ and $K$, and $M/E$ splits at $w\mid p$. Both local bare lines are trivial since $\xi$ is unramified and kills rational uniformizers. The two primes of $L$ give the two independent valuation coordinates. For $p=11$ use
$$
                       u=4+\sqrt5,\qquad N_{L/F}(u)=11 .
$$
Its two valuations are $1,0$. Consequently the single local multiplicity space of dimension two has rank-one $N$ from $At$ to $A$. The independent Tate factor test of the pinned note gives only $2z$, $z=0,1$. No scalar factor, even varying with $p$, gives one.

For any finite subset of these primes choose one prime of $L$ over each and multiply generators of principal powers. In fact $L$ has class number one by the bound $\sqrt5/2<2$. The local Kummer monodromy is a nonzero multiple of valuation. This follows from tame Kummer theory away from $\ell$ and the Tate curve calculation at $\ell$ ([Berger §§II.4.2–4](https://arxiv.org/pdf/math/0210184#page=17), [Brinon–Conrad, Lemma 8.3.9](https://math.uchicago.edu/~drinfeld/p-adic_periods/Brinon%2BBrian_Conrad.pdf#page=125)). A unit is the ratio of two elements of valuation one. Finite restriction scales normalized valuations by ramification indices and cannot create a nonzero rank from zero. This proves the simultaneous assertion, including when $\ell$ is selected. In particular the possible nonzero de Rham extension at another coefficient place need not have any monodromy there.

More generally the diagonal construction selects whole local induction orbits over primes of $L$, with equal selections at conjugate places. To see its limitation take $p=13$, split in $E$ but inert in $L$ and $K$. The untwisted Frobenius is conjugate to $S$: its square is one because $\xi(13)=1$ locally on $K$ and its trace is zero. The two Weil eigenlines are distinct. A diagonal invariant must be scalar since Frobenius exchanges the diagonal projectors. Yet
$$
                        X=(I+U_\ell(\mathrm{Fr}_{13}))/2
$$
in ordinary WD coordinates projects to just the positive line. At $\ell=13$ the notation here means the Frobenius in the unshifted WD representation, not a Galois Frobenius lift on a ramified representation. There is no outside constraint at a single split place. We next realize this projection and all the other allowed matrices.

## 4. The image of localization for infinite adjoint action

Here is a useful sufficient condition beyond this example. Let $W$ be a geometric coefficient representation over a number field $F$, potentially crystalline at $\ell$ and with finite inertia on WD and zero monodromy everywhere finite. For a finite place $v$ write
$$
                 \mathcal X_v=\mathrm{WD}_v(W)^{\mathrm{Weil}}
$$
using the actual Weil module before Frobenius semisimplification. In the applications it already has semisimple Frobenius. For $W$ formed from the two layers with the outside action of §2, this means the ordinary Weil-commuting maps with the outside adjoint constraint. Indeed restriction to $E$ gives the usual endomorphism action and the other coset acts through the conjugate pairing. At a split place use one component and transport to its conjugate. At the coefficient prime one must use **WD** invariants, which need not agree with Galois invariants.

**Localization criterion.** If $H_f^1(F,W^\vee)=0$, the monodromy map from geometric classes in $H^1(F,W(1))$ onto $\bigoplus_{v<\infty}\mathcal X_v$ is surjective with kernel $H_f^1(F,W(1))$. Here geometric classes are unramified off a finite set in the usual representation sense and de Rham over $\ell$. The monodromy is that of the extension of $1$ by $W(1)$. The Tate line is cancelled in specifying its target. Fix compatible generators or period normalizations throughout.

**Local proof.** Put $V=W(1)$. At $v\nmid\ell$, restriction of a cocycle to an open inertia group acting trivially on $W$ factors through the pro-$\ell$ tame line, and the resulting coefficient belongs to $\mathcal X_v$ by equivariance. Conversely over a finite Galois extension removing inertia one takes a uniformizer Kummer class times the prescribed invariant vector, rescaled for the local valuation convention. Average and descend by restriction and corestriction. The kernel is the unramified condition, since a class vanishing on open inertia dies on inertia by finite-group averaging.

At $v\mid\ell$, pass to a finite Galois extension $P/F_v$ making $W$ crystalline. On a sufficiently large field the WD invariant gives $X\in D_{\rm cris,P}(W)^{\varphi=1}$ with the descent invariance. In detail, invariance under inertia drops the unramified scalar extension in the potentially semistable module, and compatibility with a Frobenius lift identifies its action with the corresponding power of $\varphi$ on this descended module. Equivalently over $P$ a vector fixed by the linear Frobenius $\varphi^{f_P}$ on one unramified embedding extends uniquely to a $\varphi$-fixed tuple around the embeddings by iteration, where $f_P$ is the residue degree. This description is equivariant under the descent group.

Form the extension of filtered $(\varphi,N)$-modules over $P$ with underlying split filtered Frobenius object $D_{\rm cris,P}(V)\oplus\mathbf1$ and set
$$
         N(1)=X\otimes t_{\rm Tate},\quad N|_{D(V)}=0
$$
where $t_{\rm Tate}$ is a crystalline basis for the twist with $\varphi$-eigenvalue $\ell^{-1}$. Thus $N\varphi=\ell\varphi N$. The underlying split filtered Frobenius object is weakly admissible, so testing only subobjects also stable under $N$ preserves weak admissibility. [Colmez–Fontaine, Théorème A, p. 2](https://webusers.imj-prg.fr/~pierre.colmez/CF.pdf#page=2) and the semistable equivalence realize the class over $P$. Taking the normalized average under the finite Galois group and descending preserves $X$ and gives a de Rham class. Coefficients are carried through the equivalence by functoriality. This proof makes no claim of a prescribed filtration after global descent.

For the kernel, a de Rham extension is potentially semistable by the $p$-adic monodromy theorem ([Berger, §§II.5.2 and IV.5](https://arxiv.org/pdf/math/0210184#page=30)). If $N=0$ it becomes crystalline. Crystalline comparison on that extension gives a period lift of $1$, and averaging the lift descends it in $B_{\rm cris}$, precisely the $H_f$ condition. Conversely a $B_{\rm cris}$ splitting makes the extension crystalline wherever $W$ becomes crystalline. This proves $H_g^1/H_f^1\simeq\mathcal X_v$ at $\ell$ as well.

**Global proof.** Take a finite set $\Sigma$ containing the requested support, all primes of ramification, all places over $\ell$ and infinity. In the sum of local $H^1$ spaces the annihilator of the global image is the image of global cohomology for $V^\vee(1)=W^\vee$ by Poitou–Tate. The annihilator of the local finite conditions is the sum of the dual finite conditions. Their intersection is therefore the localization of the dual Selmer group, which vanishes by hypothesis. Thus
$$
 H^1(G_{F,\Sigma},V)\longrightarrow
       \bigoplus_{v\in\Sigma_f} H^1(F_v,V)/H_f^1(F_v,V)
$$
is onto. Use the cosets just constructed, taking zero at every unrequested place in the set. At $\ell$ the entire chosen coset is de Rham. Outside the set the class is unramified. The kernel assertion follows locally. For the precise dualities see [Bellaïche, *An introduction to Bloch–Kato conjecture*, Propositions 2.3(c), 2.6–7, Theorem 2.1](https://math.stanford.edu/~conrad/BSDseminar/refs/BKintro.pdf#page=22). Cohomology here has characteristic-zero coefficients, so real-place positive-degree terms do not intervene even at $\ell=2$.

Finally the $N$ of the vector extension gives exactly the desired matrix for (2). Restrict to $E$, tensor the extension of $1$ by $\mathrm{End}(A)(1)$ with $At$, and push out the submodule by evaluation to $A$. The cocycle matrix is precisely the one in §2. Exact tensor compatibility of WD gives the stated $N$ by evaluation, since $A$ itself has zero monodromy. The distinct absolute weights of the two layers identify them after Frobenius semisimplification. This also shows why one cannot replace WD invariants at $\ell$ by invariants of the original Galois matrices.

## 5. Vanishing and its consequences

The trace form identifies $W$ with $W^\vee$ even under transpose. For the diagonal summand the finite Selmer group vanishes by Shapiro and the absence of unramified additive characters of the global ideal class group of $L$. Here the finite condition for the trivial representation at $\ell$ is unramified, by the crystalline dimension formula, and finite induction preserves the conditions by Shapiro and period comparison.

For the off-diagonal part one needs the actual infinite character. Apply [Newton–Thorne, *Adjoint Selmer groups of automorphic Galois representations of unitary type*, JEMS, Theorem 5.7, p. 1964](https://ems.press/content/serial-article-files/32858#page=46) to $K$ and $\xi^2$. This is a unitary type $A_0$ character with $\xi^2(\xi^2)^c=1$, exponents $2a,-2a$ nonzero and of one parity. The field $K$ is contained in **no** $\mathbf Q(\zeta_{\ell^\infty})$ since it ramifies at both 2 and 5. Thus their third condition holds for every $\ell$, even 2 and 5. The character in their ratio argument can be taken to be $\xi$ itself. Consequently
$$
 H_f^1(F,W_{\rm off})=H_f^1(K,r_\ell(\xi^2))=0 .
$$
This uses the character theorem directly. Applying an adjoint theorem over $E$ without checking the action of the outside coset would not establish this vanishing. In particular the single-prime cyclotomic condition would fail for the analogous shortcut using $\mathbf Q(i)$ at 2.

It follows from §4 that **every finite-support tuple** of polarized ordinary WD matrices occurs, including the projection at 13 even for $\ell=13$. For a common specification over algebraic numbers in compatible induced WD bases this gives the same ordinary WD classes prime by prime. The proof gives no common global Kummer formula for the infinite part.

There is also a kernel calculation. By [Bellaïche, Theorem 2.2, pp. 31–32](https://math.stanford.edu/~conrad/BSDseminar/refs/BKintro.pdf#page=31), for $V_{\rm off}=W_{\rm off}(1)$ the dimension difference with its dual finite Selmer group is
$$
  \dim H^0(F,V_{\rm off})-\dim H^0(F,W_{\rm off})
       +\dim D_{\rm dR}(V_{\rm off})/\mathrm{Fil}^0
       -\dim V_{\rm off}^{c=1}=0-0+1-1=0 .
$$
Indeed the two Hodge–Tate weights are $-1\pm2a$ in the convention $\mathrm{HT}(e)=-1$, and $c$ exchanges the untwisted units. Hence the off-diagonal class for fixed matrices is unique in cohomology. The diagonal kernel is $\mathcal O_L^\times\otimes\overline{\mathbf Q}_\ell$, one-dimensional by Kummer theory and Dirichlet. This is a statement for marked extension classes, before any quotient by automorphisms. In particular a nonzero off-diagonal prescription cannot be disguised as a diagonal one at 13 even up to ordinary isomorphism, since the two Frobenius characters differ.


## 6. An actual local switch and the quasi-split global tensor

We record the precise spectral dependencies. We take the cited endoscopic identities and multiplicity theorems as inputs with their upstream dependencies, without re-proving stabilization. In this section the group is the quasi-split $U(4)$ over $\mathbf Q$ for $E$, of real signature $(2,2)$.

At a prime in §3 the local Arthur parameter is two copies of $1[2]$ with trivial Deligne part. Its tempered swap has two copies of $1\boxtimes S_{2,D}$. Both have orthogonal multiplicity group $O_2(\mathbf C)$ and the central $-I_2$ has determinant $+1$. The quasi-split packet therefore has two anti-tempered members on [Liu–Lo–Shahidi, Theorems 5.3 and 5.9, (5.2)](https://arxiv.org/pdf/2405.17407#page=15). More explicitly, apply their endoscopic characterization in Conjecture 5.1 as proved in this case. On the quasi-split group the same stable transfers and component Fourier inversion characterize Mok's packet by [Mok, Theorem 3.2.1](https://arxiv.org/pdf/1206.0882#page=48). The two members are the irreducible Aubert duals of the two tempered members. This statement concerns the set, allowing the correction of the labelling in (5.2).

Their ordinary semisimple Weil multisets are two copies each of $\nu^{1/2},\nu^{-1/2}$. Indeed Aubert duality preserves supercuspidal support by its parabolic alternating sum and the geometric lemma. Compatibility of semisimple parameters with induction is [Dat–Helm–Kurinczuk–Moss, Proposition 7.9](https://webusers.imj-prg.fr/~jean-francois.dat/recherche/publis/conjecture.pdf#page=35). Thus only ranks zero, one and two need testing.

* The rank-zero ordinary parameter has connected centralizer $GL_2$ in the multiplicity description of the dual pair of exponents. There is precisely one such member by ordinary LLC and [Mok, Proposition 8.4.1](https://arxiv.org/pdf/1206.0882#page=240), with trivial packet character.
* Rank two would make the representation tempered, in the very tempered packet used above. Each member of this tempered packet embeds into normalized Siegel induction of $\mathrm{St}_2$ by tempered induction with the two copies paired hyperbolically. See [Mok §§3.4, 7.6](https://arxiv.org/pdf/1206.0882#page=212) or [Chen–Zou, Theorem 2.5.1(7)](https://arxiv.org/pdf/2008.01771#page=6). In this case one can also use the trivial endoscopic element in Mok's induced tempered character identity. The inducing Levi is $GL_2(E_w)$ with no residual unitary factor, the packet on the Levi is a singleton and the induced representation is unitary. Embedding $\mathrm{St}_2$ in $\nu^{1/2}\times\nu^{-1/2}$ shows by normalized Frobenius reciprocity that the upper line Jacquet module contains exponent $+1/2$ as a subquotient. The Aubert Jacquet identity carries it to exponent $-1/2$ for the dual, since the relative Weyl operation on that line is conjugate inverse. There is no cancellation as duality on the Levi permutes irreducibles up to sign. This contradicts temperedness of the dual by the upper Jacquet exponent criterion. See [Aubert, Théorème 1.7](https://doi.org/10.1090/S0002-9947-1995-1285969-0), [Atobe–Mínguez §2.2](https://doi.org/10.1112/S0010437X22007904) for the formula, and [Waldspurger §III](https://www.cambridge.org/core/journals/journal-of-the-institute-of-mathematics-of-jussieu/article/la-formule-de-plancherel-pour-les-groupes-padiques-dapres-harishchandra/FF540ECB59B31AFC0A7874C87F54EE0A) for the criterion. This argument is applied to the tempered **source** of the Aubert operation and uses no segment commutations in higher rank.

The second member consequently has rank one, with the nontrivial bit. Choosing both primes of $L$ above 11 instead would give rank two geometrically, a negative packet test. At every unselected finite place choose the evaluated member with zero $N$, spherical almost everywhere. At nonsplit places this uses Mok's evaluated inclusion, with bounded bare data by §1, and at split places the GL Langlands quotient has the evaluated parameter. In particular the positive-line projection at 13 is purely arithmetic.

At infinity choose the member for the two intervals with signatures $(2,0),(0,2)$ in decreasing order. These are compact Levi factors, so refining each to two singleton positions gives the same discrete series by induction in stages, as detailed below. Use [Mœglin–Renard (MR), (1.1)–(1.4), Theorem 1.1](https://arxiv.org/pdf/1804.06121#page=4). The two intervals are separated, on the correct integral lattice, with good parity and strict good-range inequalities.

Globally the parameter is one simple block $\Pi[2]$. Its sole component generator is the full scalar and the reduced global group is trivial. At a selected prime its image acts as $-I_2$ on the double multiplicity, so even the switched character is trivial on it. By [Mok, Theorem 2.5.2, (2.5.8)](https://arxiv.org/pdf/1206.0882#page=35) the tensor just chosen occurs discretely for every finite switch set. This is an application of the quasi-split formula to a **nongeneric** parameter. No claim of cuspidality on the quasi-split group is needed.

## 7. Passage to the definite group

Here is an argument retaining exactly those finite components. Its purpose is to avoid assuming equality between arbitrary nongeneric theta packets and classical local packets on inner forms. The real calculation uses the refinement device of [COMPACT-REFINEMENT §3](https://github.com/jawest/langlands-atg/blob/e612d46a9a599571fe1e8c25db01501663836e6a/research/reductive-reciprocity/FIELD-CUT-COMPACT-REFINEMENT.md).

Let $V_0$ be the split four-dimensional Hermitian space, $V_1=I_4$. They are isometric at every finite place, including 2, by the local determinant classification since the split determinant class in dimension four is $+1$. Fix identical finite isometries and splitting data. Use [Chen–Zou (CZ), JEMS 27, §§3.1–3.5, Theorem 3.1](https://ems.press/content/serial-article-files/51452?nt=1#page=13) for the stable pair with $r=5>4$, large quasi-split skew-Hermitian group of dimension $11$, and the same trace-zero element throughout. Choose $\chi_V=1$ and $\chi_W|_{\mathbf A_F^\times}=\omega_{E/F}$ with infinity half-exponent $u$ so large that the shifted old coordinates $H_i-u$ all lie below $-3$, where $H_i$ are the four infinitesimal entries of §1. Such a character on $E=\mathbf Q(i)$ can be built with odd angular exponent $2u$ using the inverse unit character modulo $(1+i)^3$: the four roots of unity map bijectively to the four residue units. On a finite idèle use the inverse infinity value on an ideal generator and the prescribed finite character on the remaining units. The restriction to rational units at 2 is the quadratic sign modulo four, at other finite primes it kills units, and at infinity it is sign. This determines the required base restriction since $\mathbf Q$ has class number one.

For the occurring tensor $\pi_0$ of §6, CZ Theorem 3.1 gives positive discrete multiplicity for its abstract upper lift. By [CZ proof of Proposition 4.1, in particular (4.2)–(4.3) and p. 4789](https://ems.press/content/serial-article-files/51452?nt=1#page=20) the upper parameter is
$$
                 (\Pi\chi_W^{-1})[2]\ \boxplus\ 1[7].
$$
Indeed the good-place lift adds this long interval and uniqueness is by ordinary GL support. There are two global generators before the scalar quotient. The old one alone generates after that quotient. It remains to check that replacing the real lift by that from $V_1$ does not change the character on this generator.

### The real check

Refine the two old strings in the **lower real** parameter to the four unitary singleton angular characters with half-exponents $H_i$. This refinement is a tempered parameter, distinct from the nonbounded evaluation. On $V_0$ use the discrete series with ordered sign-of-space positions $+,+,-,-$ and on $V_1$ use $+,+,+,+$. Here the symbols denote signatures of singleton Levi factors, not component labels. The compact representation has exactly the highest weight in §1. For either lower member the ordinary component labels on each pair of consecutive positions alternate by [Atobe, Theorem A.4](https://arxiv.org/pdf/1610.07794#page=45), [Ichino §5.3.1](https://arxiv.org/pdf/2002.09148#page=13). A Whittaker change in even rank can reverse every singleton sign and leaves this assertion intact.

For the refined parameter [CZ Theorems 6.2–6.3, diagram (6.2)](https://ems.press/content/serial-article-files/51452?nt=1#page=28) identify both real upper lifts in the quasi-split upper packet with long interval $[-3,3]$ and shifted singleton positions $H_i-u$. The old singleton labels pull back to the ordinary lower labels. The refined and merged upper parameters are in good range, since the entries lie on one lattice with all entries distinct and the long interval disjoint.

For precision, in dimension $m$ an MR block with center $h$, length $d$, preceding size $b$ and negative index $q'$ has character exponent and inducing determinant exponent
$$
                  db+q'+\binom d2\pmod2,\qquad
                  h+(d-m)/2+b.
$$
Use [MR (1.3), §4](https://arxiv.org/pdf/1804.06121#page=4) with the sign correction to (4.2) explicitly recorded in [Ichino §5.3.2, p. 14](https://arxiv.org/pdf/2002.09148#page=14). The second expression is also obtained by subtracting $\rho_m$ positionwise. In particular an upper singleton has sign $(-1)^{b+q'}$. Alternation within a pair forces the same negative index for both singletons, since $b$ increases by one. Each pair therefore merges into a compact $U(2)$ factor. The determinant exponents on the two refined positions agree, giving exactly the displayed merged exponent. Cohomological induction in stages gives the same module: internally one induces that common weight on a compact flag, yielding the determinant character in the single required degree by compact Borel–Weil, and the outer induction is unchanged. In the normalized derived-functor convention the internal degree is one for each such flag and the total degree increases by two upon refinement. See [MR §3.1 and §4](https://arxiv.org/pdf/1804.06121#page=12). The same computation in dimension four justifies the lower quasi-split choice in §6.

For a merged pair $d=2$ and $q'=0$ or 2, the sign is always $-1$. Thus the two merged old signs multiply to $+1$ in **both** upper lifts. The original global generator flips precisely those two blocks, and its value is unchanged. This calculation does not require an assertion about the individual finite theta labels.

By [CZ Theorems 3.3–3.4](https://ems.press/content/serial-article-files/51452?nt=1#page=17), replacing the real upper member in this way preserves global admission. At finite places the new lower tensor $\pi_1$ uses the isometrically transported components of $\pi_0$, so this modified upper tensor is exactly its abstract theta lift. The other direction of the inequality in Theorem 3.1 gives
$$
        0<m_{\rm disc}(\theta^{\rm abs}\pi_1)
          \le m(\theta^{\rm abs}\pi_1)\le m(\pi_1).
$$
Since $V_1$ is definite, its automorphic spectrum is discrete and cuspidal. This proves occurrence without applying a rank-zero descent hypothesis to the split lower group. The conclusion uses the stated CZ, Mok, real-packet and local anti-tempered theorems, with the same underlying classification qualifications as those works. It proves existence, with no need to assign multiplicities to possible repeated entries in general upper packets.

## 8. Reproducible checks and limits

The controls test field splitting, the real shifts with $u=a+9/2$, the sign on the global upper generator, the two unlike projectors and the positive-transpose identity. They are independent of the automorphic and Selmer theorems.

~~~python
from fractions import Fraction as f
from itertools import product
def square(p,d):
    return any((x*x-d)%p==0 for x in range(p))
for p in [11,31,71,131,151]:
    assert p%20==11
    assert square(p,5) and not square(p,-1) and not square(p,-5)
assert 4**2-5==11
assert square(13,-1) and not square(13,5) and not square(13,-5)
for a in range(2,32,2):
    half=f(1,2)
    H=[a+half,a-half,-a+half,-a-half]
    assert [x-(f(5,2)-i) for i,x in enumerate(H,1)]==[a-1,a-1,1-a,1-a]
    u=a+f(9,2)
    upper=list(range(3,-4,-1))+[x-u for x in H]
    assert len(set(upper))==11 and upper==sorted(upper,reverse=True)
    for b in (7,9):
        h=(upper[b]+upper[b+1])/2
        assert upper[b]-5+b==upper[b+1]-5+b+1==h-f(9,2)+b
    for i,j in product((0,1),repeat=2):
        assert (-1)**(2*7+2*i+1)*(-1)**(2*9+2*j+1)==1

def mul(A,B):
    return [[sum(x*y for x,y in zip(r,c)) for c in zip(*B)] for r in A]
def tr(A): return [list(c) for c in zip(*A)]
I=[[1,0],[0,1]]
S=[[0,1],[1,0]]
P=[[1,0],[0,0]]
X=[[f(1,2)]*2]*2
assert mul(X,X)==X and mul(S,X)==X and X!=I
assert mul(S,P)!=mul(P,S)
def upper(Y):
    return [[1,0]+Y[0],[0,1]+Y[1],[0,0,1,0],[0,0,0,1]]
H=[[0,0,1,0],[0,0,0,1],[1,0,0,0],[0,1,0,0]]
for x,y,z,w in product(range(-2,3),repeat=4):
    B=[[x,y],[z,w]]
    C=[[-x,-z],[-y,-w]]
    assert mul(mul(tr(upper(B)),H),upper(C))==H
    if x==w==0: assert tr(B)==mul(mul(S,B),S)
print("field, weights, signs, projectors and 625 pairing tests passed")
~~~

The three separate conclusions are worth keeping apart.

| Desired conclusion | Sufficient input in this family |
|---|---|
| A nonscalar rank on one irreducible regular block, uniform in $\ell$ | Quadratic induction, rank-one comparison and the ordinary valuation of $4+\sqrt5$ |
| Arbitrary finite-support polarized WD matrices, prime by prime | The local extension argument, Poitou–Tate and Newton–Thorne 5.7 for $\xi^2$ over $K$ |
| Actual discrete occurrence of the rank-one switches of §3 | The local anti-tempered and global quasi-split formulas, then the real comparison and stable theta inequalities for the definite form |

At 11 the choice of either projector gives the same unmarked ordinary WD class. At 13 the two eigenlines differ and only the separated automorphic parameter is admitted. Neither agreement of WD classes nor the kernel dimension in §5 gives an automorphic multiplicity. For more general adjoints the first additional arithmetic question is the dual Selmer localization in §4. Vanishing is sufficient, while a nonzero dual Selmer group obstructs only through its local pairings with the requested cosets.
