# The compact unitary double string via lowest occurrence

A source audit and replacement proof for [*Definite U(3) over CM pairs*, §§1–3](https://github.com/jawest/langlands-atg/blob/46fca257135a3ff541815068070e6b53697f0f96/research/reductive-reciprocity/FIELD-CUT-FIELD-REFEREE.md#3-exactly-where-the-double-formula-enters).

**Proposed proof for review.** The stated compact formula, including exhaustion at the specified good support, survives for arbitrary CM pairs. There is a short route through a pole at $3/2$. The key corrected citation is [Wu, Pacific J. Math. 317 (2022), 207–237](https://doi.org/10.2140/pjm.2022.317.207), [§§1–2, especially Theorem 2.3(1) in the author text](https://arxiv.org/pdf/2104.11954v2#page=9). It forces *every cuspidal occurrence* with this standard support back to a unitary line. In the forward direction the Rallis value is strictly in the half-plane of absolute convergence. One needs neither a nonvanishing conjecture at the center nor a comparison of higher Arthur packets.

## 1. What can be cited directly

* [Rogawski, *The multiplicity formula for A-packets*, in *The zeta functions of Picard modular surfaces* (1992), 395–419, MR1155235](https://mathscinet.ams.org/mathscinet/article?mr=1155235) is the original reference. I could verify the attribution of the anisotropic case to Theorem 1.2 through subsequent authors. I did not obtain inspectable original chapter pages and do not certify their exact wording.
* [Bellaïche–Chenevier, Astérisque 324, §§A.9–A.10, pp. 280–284](https://www.numdam.org/item/AST_2009__324__R1_0.pdf#page=293), also [author text, pp. 228–231](https://arxiv.org/pdf/math/0602340#page=228), explicitly start with a CM extension of number fields and keep this notation for the parameter $\eta[2]+1$. They give the compact exclusion at weights $\pm1/2$, assign minus at infinity and at the supercuspidal choices, and state the multiplicity-zero-or-one root-number rule. The local exposition uses $\mathbf Q_l$. Also, computing multiplicities *inside* the displayed packet is logically weaker than proving there are no other representations with its good support. I would cite this as the published account of the rule and supply the argument below for both issues.
* [Bakić–Horawa–Li-Huerta–Sweeting, §§3.3–3.6, Propositions 3.4, 3.6, 3.9 and Theorem 3.11 with proof](https://math.mit.edu/~sdlh/papers/aws.pdf#page=11) separate the original formula (Theorems 1.1 and 1.2) from exhaustion (1990 book, p. 202). Their projective parameter has ratio $\chi^3$. A determinant twist does not change that ratio. For instance angular exponent 5 cannot be three times an integral angular exponent. Their projective theorem alone cannot cover the entire question.
* [Chen–Zou, JEMS 27 (2025), Theorem 7.7 and Remarks 7.8–7.9](https://ems.press/content/serial-article-files/51452?nt=1#page=55) give a description by theta packets in rank zero. This is not by itself the calculation of the two local options and their signs. The proof below does not use that packet identification.

Theorem numbering below follows the linked author versions where applicable. In particular use the **corrected** character convention of Wu, not the literal extra twist in [Jiang–Wu, Theorem 3.3(1)](https://arxiv.org/pdf/1409.0767#page=17). Wu explains both corrections on pp. 8–9 of the linked version, including the missing determinant in the residue identity. The publisher index confirms the Wu publication. I checked the theorem text in v2, as the publisher PDF endpoint returned HTML.

## 2. Precise spectral assertion

Let $E/F$ be CM, $r=[F:\mathbf Q]$, $c$ conjugation, $\omega=\omega_{E/F}$, $h=|\cdot|_E$ for the normalized idèle norm, and $G=U(-I_3)$. Take unitary Hecke characters $\lambda,\beta$ of $E$ restricting on base idèles to $\omega,1$ respectively. Let $\xi=\lambda/\beta$. At a complex embedding above each real place write $\lambda(z)=(z/|z|)^N$, $\beta(z)=(z/|z|)^{2B}$, and $d=N-2B$, suppressing the place. Base restriction forces these forms, with $N$ odd. Consider the sum of all discrete copies with cofinite unramified **standard base change** having multiset
$$
             \lambda h^{1/2},\quad\beta,\quad\lambda h^{-1/2}.       \tag{1}
$$
Cofinite here refers to all good places, including the inert ones. No local ramification condition is imposed.

If some $|d|=1$, this space is zero. Otherwise the following is an exhaustive list, each tensor occurring once.

1. At infinity sort $((N+1)/2,(N-1)/2,B)$ decreasingly and subtract $(1,0,-1)$ for the compact highest weight.
2. At split places take the Langlands quotient of (1) in either chosen projection. At finite field places take Q, the Langlands quotient induced from $\lambda h^{1/2}$ and the unitary-line character with pullback $\beta$, except on a finite set $S$ of such places where one takes T, the supercuspidal theta member specified below. Its ordinary parameter on $WD_E$ is $\beta\oplus(\lambda\boxtimes S_2)$, with **Deligne** $S_2$. It is not the other discrete series in that tempered packet.
3. The sole constraint is
$$
                 (-1)^{r+|S|}=W(\xi).                              \tag{2}
$$

This is an assertion about actual discrete representations, before level invariants. Both unitary quotients of interest, in dimensions three and one, are compact by definiteness. In particular all occurrences on $G$ are cuspidal. We neither assume that an arbitrary geometric input is automorphic nor need higher-degree arithmetic reciprocity.

## 3. Forward lifting and local choices

Write $q(x)=x/x^c$. Fix trace-zero $\delta\in E^\times$, orient the complex embeddings by $\mathrm{Im}\delta>0$ and choose the global additive character $\psi$ with real factors $e^{-2\pi i x}$. Use a skew-Hermitian three-space $X=\delta(-I_3)$ and a variable Hermitian line $Y=\langle a\rangle$. The two splitting characters attached to dimensions one and three are $\lambda,\lambda^3$. They have the required base restrictions. Lift **from** the character $\rho$ of $[U(Y)]$ defined by
$$
                     \Phi=\rho\circ q=\beta\lambda^2 .
$$
Indeed $\Phi$ is trivial on base idèles, so local and global Hilbert 90 give existence and uniqueness. The norm-one torus is the same for every $a$. The character on the line is not generally trivial. This is how arbitrary central character enters without a cube root.

Use the isotypic-quotient convention in which the oscillator maps to $\rho\boxtimes\theta(\rho)$, equivalently integrate the theta kernel against $\bar\rho$. For switching Hermitian and skew spaces see [Ichino, *Theta lifting for tempered representations of real unitary groups*, Adv. Math. 398 (2022), 108188](https://doi.org/10.1016/j.aim.2022.108188), [§2.2, p. 5](https://arxiv.org/pdf/2008.06174v2#page=5). One can equivalently take the line skew by $\delta$ and the three-space Hermitian. Use one global trace normalization. Haan writes half the trace, Ichino the trace. With the half-trace model and $\psi$ the full-trace model uses $\psi(x/2)$, or one scales the line by $1/2$. This is positive at every real place. At finite places the line reindexing multiplies its sign by $\omega_v(2)$, whose global product is one. A change at a single dyadic place without accounting for the other factors need not be harmless.

### Finite nonsplit places

Use [Haan, Pacific J. Math. 286 (2017), (2-1), §3, Theorem 3.2(i)–(v), (3-1)–(3-3), pp. 73–74, 77–80](https://msp.org/pjm/2017/286-1/pjm-v286-n1-p04-p.pdf#page=12). In his notation $\chi=\lambda_v$, $\phi=\Phi_v$. Put
$$
 t_v=\omega_v(a),\qquad
 u_v=\omega_v(\delta^{-3}(-1)^3\det X)=1,\qquad
 b_v=\epsilon(1/2,\xi_v^{-1},\psi_v(\mathrm{Tr}_{E_v/F_v}(\delta\,\cdot))).
$$
The local lift always exists. The two alternatives are exactly
$$
                 s_v=t_v u_v b_v,\qquad +1:\mathrm Q,\quad -1:\mathrm T .       \tag{3}
$$
Indeed $\phi\chi^{-3}=\xi^{-1}$ and $\phi\chi^{-2}=\beta$. The root number is a sign since conjugation carries both the multiplicative and additive character to their inverses and local duality gives reciprocal epsilon factors. Q has the ordinary parameter (1). On the positive form the T character on the singleton is $t_v b_v=-1$, and on the Deligne block it is $-1$. Thus the supercuspidal member is distinguished even where the semisimplified Weil spectra agree.

There is no odd residue hypothesis in this use. Haan p. 78 n. 1 expressly accounts for Howe duality at 2. As a cross-check [Atobe–Gan, Invent. Math. 210 (2017), §2.1 and Theorems 4.1, 4.3, 4.5](https://arxiv.org/pdf/1602.01299#page=11) take nonarchimedean local fields of characteristic zero. In line dimension one and equal parity the chain length is zero (no dimension for a length-two summand), first occurrences are 1 and 3, and the going-down sign is $t_v b_v$. In dimension three the going-down lift adds the two exponents $\pm1/2$, while the first going-up lift adds $\lambda S_2$. This also explains the two alternatives independently of a local Arthur-packet comparison. The tower statement only needs ordinary local theta correspondence. For the resulting odd unitary LLC one may use [Chen–Zou, Theorems 2.5.1, 2.5.3, 2.5.5](https://arxiv.org/pdf/2008.01771#page=6).

### Split and real places

At split places [Ichino, Lemma 8.4, p. 36](https://arxiv.org/pdf/2008.06174v2#page=36), citing Mínguez, gives $\Phi\lambda^{-3}\lambda=\beta$ and the Arthur string $\lambda[2]$, as asserted. There is just one line form. Include split factors in the epsilon product using the trace-zero character. The two factors are inverse characters with opposite additive characters, so their product is one.

At infinity use [Ichino, §4.1 and Lemma 7.10](https://arxiv.org/pdf/2008.06174v2#page=30) with both groups compact. After positive rescaling $X$ has signature $(p,q)=(0,3)$, the line has signature $(1,0)$ or $(0,1)$, and the splitting exponents are $m_0=N,n_0=3N$. The weight of $\rho$ on the circle is $B+N$. The Fock space is the sum of symmetric powers in three variables times the vacuum character. In the compact pair these are precisely the joint harmonics (no mixed positive-negative contractions), each once. Substitution in the lemma gives the following complete test.

| Sign of line | Weight on line, degree $j\ge0$ | Highest weight on three-space |
|---|---|---|
| $+$ | $(3N-3)/2-j$ | $(A,A,A-j)$, $A=(N-1)/2$ |
| $-$ | $(3N+3)/2+j$ | $(C+j,C,C)$, $C=(N+1)/2$ |

Hence the positive line works exactly for $d\ge3$, with $j=(d-3)/2$. The negative works exactly for $d\le-3$, with $j=(-d-3)/2$. These give precisely the sorted weight of §2. In particular the endpoint $|d|=3$ gives a determinant power at infinity, and $|d|=1$ gives no lift.

For the complex character of angular exponent $n$ the central epsilon factor for $\psi_{\mathbf R}\circ\mathrm{Tr}$ in this convention is $i^{-|n|}$ (Tate's complex Fourier transform). Scaling by positive imaginary $\delta$ contributes $i^n$. Thus $b_v=-\mathrm{sgn}(d)$ for $n=-d$ odd. Equivalently the Gaussian times the harmonic monomial of degree $|n|$ has Fourier phase $(-i)^{|n|}$ before scaling. On the unique admissible line $t_v=\mathrm{sgn}(d)$, $u_v=1$, so $s_v=-1$ at **every** compact place. In particular, changing the ordering of the isolated weight introduces no extra sign.

### From the signs to a global subspace

Local line signs are almost everywhere positive. The sequence comes from a global line exactly if $\prod t_v=1$, and in that case the line is unique up to isometry. This follows from the cyclic algebra description of the relative Brauer group and Brauer reciprocity. Put invariant $1/2$ at the nonsplit negative places and zero elsewhere. Even parity produces a class killed by extension to $E$, hence represented by $(E/F,a)$, and equality of invariants means equality modulo norms. Equivalently use [Chen–Zou, §2.1, pp. 4773–75](https://ems.press/content/serial-article-files/51452?nt=1#page=5) in dimension one. Further,
$$
 \prod_v b_v=W(\xi^{-1})=W(\xi),
$$
since the trace-zero additive character is global and $\xi^{-1}=\xi^c$. Multiplication of (3) and its real counterpart now gives (2) in both directions. No ideal generator for the different is involved.

For each coherent line the forward lift is nonzero and is one irreducible automorphic subspace with the computed local factors. Here are the precise hypotheses of [Ichino, §8.2, pp. 36–37](https://arxiv.org/pdf/2008.06174v2#page=36) and [Proposition 7.1](https://arxiv.org/pdf/2008.06174v2#page=25). Both spaces are anisotropic, $m=3>n=1$, the source character is tempered everywhere, and the required partial standard function is $L^D(s,\Phi\lambda^{-3})=L^D(s,\xi^{-1})$ at $(m-n+1)/2=3/2$ for a sufficiently large omitted set $D$. This value is finite and nonzero by absolute convergence. Proposition 7.1 is real. At every nonsplit place the local matrix-coefficient integral over the compact source is just projection to its $\rho_v$-type paired against another Schwartz vector, nonzero by local occurrence. At split finite places the line acts in the Schrödinger model on $F_v^3$ by scalar dilation, with the unitary normalization and a character. Take both vectors the indicator of $(1+\mathfrak p_v^l)\times(\mathfrak p_v^l)^2$ with $l$ so large that both characters are trivial on $1+\mathfrak p_v^l$. The dilate is disjoint unless the scalar belongs to that subgroup, where the integrand is constant positive. This proves the required nonvanishing even with ramified characters. Compare also [Ichino's earlier version, §§6.3, 7.2 and Proposition 7.2](https://arxiv.org/pdf/2002.09148#page=30) for the integral at all places. The convergent Rallis formula now gives global nonvanishing. Howe duality as in §8.2 gives irreducibility of the image. We use neither the global Arthur formula reviewed in §8.3 nor the general real theta classification proved with it. The only real calculation above is compact Fock theory.

## 4. Exhaustion, including the multiplicity space

Fix an actual irreducible cuspidal subspace $\mathcal P$ with good support (1). The partial standard function in the normalization of Wu is
$$
 L^D(s,\mathcal P\times\lambda^{-1})
 =\zeta_E^D(s+1/2)\,\zeta_E^D(s-1/2)\,L^D(s,\xi^{-1}).
$$
It has a simple pole at $3/2$, with no cancellation. This calculation only uses the unramified definition and equality of Euler factors in a right half-plane. In Wu Theorem 2.3(1) take $\chi=\lambda$, $\epsilon_\chi=1$, $\dim X=3$, $k=0$. The upper bound on lowest occurrence is $2k+\epsilon_\chi=1$. The minimum is over odd Hermitian dimensions, so one obtains a nonzero pairing with the theta kernel of a **global line**. The second character is free by Wu (1.1)–(1.2), and we take $\lambda^3$.

There are two points of interpretation worth spelling out.

**The copy matters.** Wu §1.1 defines the Eisenstein sections by requiring their restrictions in the Levi variable to belong to the space of $\sigma$, and §1.2 defines the lift by integration against its vectors. These statements apply after fixing the cuspidal realization. In particular there is no averaging of the conclusion over equivalent copies. For a check against the older “equivalence classes” language of Jiang–Wu, follow their [Propositions 2.1–2.3, Lemma 2.6 and proof of Theorem 3.1, (4.2)–(4.3)](https://arxiv.org/pdf/1409.0767#page=22) with Wu's correction on p. 9. The pole test uses the intertwiner on the induced space with that cuspidal coefficient. Replacing the embedding intertwines these operators since the integrations are of translates, first in convergence and then meromorphically. In the pullback, the inducing coefficient is obtained by integrating right translates of a vector in the chosen copy with the determinant adjustment. The corrected inner integral pairs the kernel with $\chi(\det g)f(g)$ for $f\in\chi^{-1}\mathcal P$, hence with a vector of $\mathcal P$ itself. This is the direction of the theorem needed here. No assertion of multiplicity one was used in selecting $\mathcal P$.

**The direction matters.** In the conjugate convention the nonzero pairing means for some $f\in\mathcal P$ and Schwartz datum the function
$$
              y\longmapsto\int_{[G]}\Theta(g,y)\overline{f(g)}\,dg
$$
is nonzero. Take a nonvanishing Fourier coefficient on the compact line quotient, say against $\bar\rho'$. Fubini on compact quotients gives a nonzero inner product of $\mathcal P$ with the forward lift of $\rho'$. This argument avoids an involutivity formula with potentially different determinant twists. The forward image is irreducible by §8.2, so it is equivalent to $\mathcal P$.

To see that the line character is forced, put $\Phi'=\rho'\circ q$. At almost all split places the unique unitary exponent in the lifted Satake multiset gives $\Phi'\lambda^{-2}=\beta$. This equality of Hecke characters is global. Indeed for their quotient, all Euler factors of its $L$-function agree with those of $\zeta_E$ off finitely many primes and primes over inert places. The ratio at the latter converges absolutely to a nonzero value near 1 since their norms are squared. A pole at 1 forces the trivial character by the Hecke theorem. Thus $\rho'=\rho$.

This comparison is also insensitive to a global change in splitting conventions. Use the same symplectic tensor product and additive character, absorbing a uniform factor of the symplectic form into the global line. Two global splittings differ by a character trivial on rational points, factoring separately on the two groups. The line factor can be absorbed into $\rho'$. The three-space factor is $\tau\circ\det$ for an automorphic character of $U(1)$, since the local special unitary groups are perfect here (compact connected semisimple at infinity and isotropic simply connected of type $A_2$ at finite places by Kneser–Tits, or use the splitting change formula of Wu §1.2). The determinant has the rational diagonal section. Comparing the unique exponent $+1/2$ at good split places forces $\tau\circ q=1$ by the same Hecke argument, hence $\tau=1$. In particular the comparison cannot import a hidden automorphic determinant twist. A uniform reversal of the symplectic form is absorbed by replacing the variable line by its negative.

We have shown that $\mathcal P$ pairs nontrivially with a computed forward image. Its finite Q/T pattern and real existence determine all signs of the line, hence its global isometry class. Isometric rational lines give the same image by change of variables in the theta sum. Distinct admissible patterns give inequivalent images. If there were an additional copy, take an irreducible subspace of the orthogonal complement of the constructed image in its isotypic space. The preceding argument forces it to pair nontrivially with that very image, a contradiction. This proves both exhaustion and the claimed multiplicity, also excluding singular infinity by the Fock calculation.

## 5. Pure twists and attempts to falsify the calculation

For the *same* group written with $+I_3$ use $X'=-X$ and $Y'=-Y$. Their tensor form is unchanged and both signs are multiplied by $\omega_v(-1)$. Thus (3) is invariant at each place. The two line systems are simultaneously coherent by reciprocity. At infinity swapping both signatures in the compact table gives the identical representation. At finite nonsplit places the singleton component sign in Haan is $t_v b_v=u_vs_v$. The T block of dimension two keeps sign minus. Under changing the pure space only the singleton sign is multiplied by $\omega_v(-1)$, exactly the dimension character of [Chen–Zou, Remark 2.3(2), p. 4779](https://ems.press/content/serial-article-files/51452?nt=1#page=11). This distinguishes the pure-space label from the Q/T choice. At split places nothing changes. For generic real singleton labels the negative and positive definite triples are $(-,+,-)$ and $(+,-,+)$ respectively, so merging adjacent entries also preserves their product. This is a consistency check, independent of the theta proof.

Three useful failure tests follow.

* In $\mathbf Q(i)/\mathbf Q$, $-1$ is not a norm at 2. A norm unit would be a sum of two integral squares and hence cannot be 3 modulo 4. The two negative local changes are at 2 and infinity. Changing only the real pure convention loses one minus. In $\mathbf Q(\sqrt{-3})/\mathbf Q$ the same test occurs at 3 by nonsquare reduction. There is no even-degree assumption on $F$.
* Dropping the inverse on $\lambda$ in the pole test replaces the zeta pole by a twist by $\lambda^2$, nontrivial by the real angular exponent. Conversely replacing $\xi^{-1}$ by $\xi$ in a *local* root number with fixed trace-zero additive character multiplies it by $\omega_v(-1)$ by conjugation. Their global products agree. This explains how an incorrect local assignment can pass a global parity test.
* The split-place calculation determines the source character even if the local unitary line inside the multiset has repeated underlying finite-order data. The absolute values separate all three exponents. A finite set of unrestricted local choices cannot conceal a different global character.

The following integer checks test the real weights, endpoints and both pure conventions. They do not test the theta or pole theorems.

~~~python
from itertools import product
tests = 0
for N in range(-19,20,2):
    for B in range(-12,13):
        d = N-2*B
        P = [(N+1)//2,(N-1)//2,B]
        assert (len(set(P))==3)==(abs(d)>=3)
        if abs(d)==1:
            continue
        w = [x-y for x,y in zip(sorted(P,reverse=True),(1,0,-1))]
        j = (abs(d)-3)//2
        A,C = (N-1)//2,(N+1)//2
        if d>0:
            assert B+N==(3*N-3)//2-j and w==[A,A,A-j]
        else:
            assert B+N==(3*N+3)//2+j and w==[C+j,C,C]
        assert sum(w)==N+B
        tests += 1
for t,u,b,scale in product((-1,1),repeat=4):
    s=t*u*b
    assert s==(t*scale)*(u*scale)*b
    assert (t*scale)*b==scale*(u*s)
assert 3 not in {(a*a+b*b)%4 for a,b in product(range(4),repeat=2)}
assert 2 not in {a*a%3 for a in range(3)}
print(tests, "regular weights and 16 sign combinations checked")
~~~

**Dependency boundary.** The result uses the corrected pole-to-lowest-occurrence implication, the convergent Rallis identity, local theta correspondence and elementary global character and line classification. It proves the compact double-string rule for a fixed cofinite standard support independently of the wording of Rogawski's chapter. It does not prove that these and the other four shapes exhaust arbitrary unlabelled data without a separate spectral classification. It makes no claim for a division algebra, a noncompact archimedean factor or an unrestricted inverse to arithmetic base change.
