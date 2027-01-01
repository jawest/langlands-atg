# Referee report on the nonparallel Hilbert shift for principal $F_4$

**Verdict.** The depletion argument works for paritious weights, including at wildly ramified dyadic primes. I recommend specifying the section before defining the ideal coefficients and using the counting double coset throughout. The level can be lowered in some cases. The construction supplies a regular comparison point under the projective companion assumptions. It does not calculate its patched rank.

The texts under review are [Nonparallel shift](https://github.com/jawest/langlands-atg/blob/20ea3046cafbf82871861d0360a50d1a7fd1fd44/research/reductive-reciprocity/F4-NONPARALLEL-SHIFT.md), [Level one](https://github.com/jawest/langlands-atg/blob/20ea3046cafbf82871861d0360a50d1a7fd1fd44/research/reductive-reciprocity/F4-LEVEL-ONE-SHIFT.md) and [Deplete before shift](https://github.com/jawest/langlands-atg/blob/20ea3046cafbf82871861d0360a50d1a7fd1fd44/research/reductive-reciprocity/F4-DEPLETE-BEFORE-SHIFT.md), compared with [Hilbert shift](https://github.com/jawest/langlands-atg/blob/cc413d08e7147fadd8c4938c903571c7efa8196b/research/reductive-reciprocity/F4-HILBERT-SHIFT.md) and the corrected [Field exceptions, §§3–4](https://github.com/jawest/langlands-atg/blob/cc413d08e7147fadd8c4938c903571c7efa8196b/research/reductive-reciprocity/F4-FIELD-EXCEPTIONS.md). The first argument below is classical. All uses of the December arithmetic tensor curve papers in the last section are conditional.

## 1. Statement with conductor bound

Let $F$ be totally real and $f$ a primitive holomorphic Hilbert cusp form, normalized at the unit ideal, of conductor $\mathfrak n$, finite-order central character $\chi$ in unitary normalization, and weights $k_\tau\ge2$ of one parity. Fix a dyadic comparison and a nonnegative integer $j$. Choose a coefficient conjugation inducing $x\mapsto x^{2^j}$ on the residue field. In the proof $f,k,\chi$ denote the **conjugated** data. Set
$$
 k_0=\max k_\tau,\qquad v_\tau=(k_0-k_\tau)/2,\qquad
 S=\{\mathfrak p\mid 2\mathfrak n\mathfrak d_F\}.
$$
At each prime in $S$ write $n=\operatorname{ord}_{\mathfrak p}\mathfrak n$ and $h$ for the conductor exponent of $\chi_{\mathfrak p}$ on units. Put
$$
 \mathfrak N=\prod_{\mathfrak p\in S}\mathfrak p^{\max(n,2,h+1)}.
$$
For every positive $w$ divisible by a sufficiently large power of two, there is a primitive cusp form $b$ of weight $k+w\mathbf1$, conductor dividing $\mathfrak N$ and central character $\chi$, with semisimplified residual representation isomorphic to the positive $j$-fold Frobenius twist of that of the original form. The reduction is over an algebraic closure of the residue field. No local equality at $S$ is asserted. The bound divides the proposed $\mathfrak n\prod_S\mathfrak p^2$ since $h\le n$. For parallel weights with integral normalized coefficients everywhere one can instead retain the original level by omitting depletion.

### Conventions for the classical inputs

Use the arithmetic-Frobenius realization with good polynomial
$$
 X^2-C(\mathfrak q)X+\chi(\mathfrak q)Q^{k_0-1},\qquad Q=N\mathfrak q,
$$
where $\chi(\mathfrak q)$ evaluates the finite character at a uniformizer. For a source with geometric Frobenius see [Dimitrov, introduction §0.1](https://arxiv.org/pdf/math/0411152#page=2). In that arithmetic weight convention the central character is $\chi|\cdot|^{2-k_0}$, so its value times $Q$ gives the displayed determinant. The determinant twist of the unitary representation by $|\det|^{1-k_0/2}$ multiplies the counting Hecke operator by $Q^{k_0/2-1}$. Dualize the geometric-Frobenius representation to read the same polynomial at arithmetic Frobenius. Use the same choice on both sides. A stable lattice implies integrality of good traces. The good prime-power recursion and multiplicativity then give integrality at every ideal prime to $S$.

## 2. Sections, diamonds and averaging

[Raghuram–Tanabe, §4.1, pp. 26–28](https://arxiv.org/pdf/1102.1864#page=26) use $x_t=\operatorname{diag}(1,t)$, but (4.2) uses $r_t=x_t^{-\iota}=\operatorname{diag}(t^{-1},1)$ and (4.4) displays $x_t$. Both give decompositions. Their component values need not agree. Choose integral narrow representatives $\mathfrak t$ prime to $S$ by approximation, with finite ideles $t$ generating them, equal to one at $S$, and use $r_t$ throughout. For a form $\Phi$ with central action $\Phi(gz)=\chi(z)\Phi(g)$,
$$
 \Phi(r_t g_\infty)=\chi(t)^{-1}\Phi(x_t g_\infty).
$$
This includes the constant term. It is a global finite-idele scalar, not just the restriction of the nebentypus to level units. In (4.4) the upper-left entry of the adjugate is the lower-right entry of the original compact element. Use right character $\chi(d)$ on level units at conductor places, trivial elsewhere. This makes $\operatorname{diag}(u,1)$ act trivially for every finite unit $u$.

For precision, a right central translation by a finite idele $z$ sends output component $\mu$ to input class $\lambda=\mu[(z)]^{-2}$ by determinants. Write $r_\mu z=\gamma r_\lambda k_f$ at finite places with $\gamma$ totally positive in determinant and $k_f$ in the level compact. Then the output function is the input slashed by $\gamma^{-1}$ times the compact character of $k_f$, by left invariance. Thus the eigenvalue is $\chi(z)$ in this convention. Using inverse translation inverts the character. The slash factors multiply under products of weights. This proves the diamond assertion without confusing the permutation of components with the scalar on an eigenspace. The level-one multiplier has trivial central action. Compare [Dasgupta–Kakde, §§2.1–2.5](https://arxiv.org/pdf/2010.00650#page=5) and the [correction concerning diamonds in DKSW, Appendix A, p. 138](https://sites.math.duke.edu/~dasgupta/papers/Brumer-Stark-Z.pdf#page=138).

At a prime write $\mathcal O$ for the local integers, $D$ for a generator of the different and $\pi$ for a uniformizer. The trace character has annihilator $D^{-1}\mathcal O$ on $\mathcal O$. In the different compact the upper lattice is $D^{-1}\mathcal O$ and lower lattice $\pi^n D\mathcal O$. Right translation by $n(u)$ at index $\xi$ has phase $\psi(\pm\xi u/t)$ by $r_t n(u)=n(u/t)r_t$. In standard coordinates the compact is $K_0(\pi^n)$ and the representative is $r_t\operatorname{diag}(D^{-1},1)$, giving phase $\psi(\pm\xi u/(tD))$. There is no scalar from this noncentral coordinate change if the vector is translated inversely.

Average over $\pi^{-1}D^{-1}\mathcal O$ in the first coordinates or $\pi^{-1}\mathcal O$ in the second, with total mass one. The annihilators are respectively $\pi\mathcal O$ and $\pi D^{-1}\mathcal O$. Both averages $A$ test $\xi/t\in\pi\mathcal O$. Hence $1-A$ deletes exactly the coefficients with $\mathfrak p\mid(\xi)\mathfrak t^{-1}$. Division by the residue cardinality occurs in characteristic zero.

For the sharper level assertion use standard coordinates. Diagonal units normalize the averaging lattice and upper integral unipotents commute with it. For $c\in\pi^m\mathcal O$ and $u\in\pi^{-1}\mathcal O$ one has
$$
 n(-u)\begin{pmatrix}1&0\\c&1\end{pmatrix} n(u)
 =\begin{pmatrix}1-uc&-u^2c\\c&1+uc\end{pmatrix}.
$$
The old lower condition needs $m\ge n$, upper integrality needs $m\ge2$, and the lower-right character is trivial for $m-1\ge h$. For $m\ge2$ both diagonals are units. Elimination generates the new compact from these three subgroups. The old character is therefore retained by inflation, with all determinant units allowed. Central translations commute with averaging. The product of the deletions gives a cusp vector $f^\circ$ since translations preserve cuspidality. Its unit coefficient is one and it is still an eigenvector away from $S$.

## 3. All components and the integral lift

For $\mathfrak m=(\xi)\mathfrak t^{-1}$, $\xi\gg0$, define
$$
 c(\mathfrak m)=a_t(\xi)\xi^{-k/2},\qquad
 C(\mathfrak m)=(N\mathfrak m)^{k_0/2}c(\mathfrak m)
 =a_t(\xi)\xi^v(N\mathfrak t)^{-k_0/2}.
$$
Positive units cancel by the slash law. Equivalently the Whittaker function at finite diagonal $y=\xi t^{-1}u$, after removing the archimedean factor, has value $c(\mathfrak m)$, since the unit acts trivially and the archimedean index contributes $\xi^{k/2}$. This derivation fixes the normalization even when reading (4.4) literally would give a different component scalar. Use [Raghuram–Tanabe, Proposition 4.18 and Theorem 4.19](https://arxiv.org/pdf/1102.1864#page=36) for algebraic coefficient conjugation. Their component correction for the norm half-power matters in odd weight. The section correction commutes with conjugation provided the character is conjugated too. Equivalently conjugate the good algebraic Hecke eigenvalues and recover coefficients by the recursion below. The weights are permuted, $k_0$ is unchanged. For $\iota:\overline{\mathbf Q}\to\overline{\mathbf Q}_2$ choose $\sigma$ with $\iota\sigma=\phi^j\iota$ on algebraic numbers, where $\phi$ lifts arithmetic Frobenius. This gives the positive twist. With the inverse comparison one precomposes by $\phi^{-j}$.

[Dasgupta–Kakde–Silliman–Wang, Theorem 3.2](https://sites.math.duke.edu/~dasgupta/papers/Brumer-Stark-Z.pdf#page=35) at $p=2,m=1$ gives a parallel level-one multiplier $V_w$ with trivial character for every stated $w$. Its normalized constants are one modulo two and its positive coefficients zero modulo two. [Appendix A.4–A.5](https://sites.math.duke.edu/~dasgupta/papers/Brumer-Stark-Z.pdf#page=136) takes an even initial exponent at two. For trace degree $d$ and diamond group of size $a$, the proof uses precision $j'+1$ before division by $da$, with $j'=m-1+\operatorname{ord}_2(da)$. It yields normalized coefficients over $\mathbf Z_{(2)}$. There is no assumption of unramifiedness at two. For the rational field powers of $E_4$ also suffice. This bypasses the zeta condition and the weight-two level-one Eisenstein exception.

At the identity cusp of component $\mathfrak t$ the normalized constant is $a_t(0)(N\mathfrak t)^{-w/2}$ by [Dasgupta–Kakde, Definition 2.1](https://arxiv.org/pdf/2010.00650#page=5). In $g=f^\circ V_w$ the new $v$ is unchanged. The constant contribution is exactly this normalized constant times $C(\mathfrak m,f^\circ)$. For each positive decomposition $\xi=\xi_1+\xi_2$, put $\mathfrak m_i=(\xi_i)\mathfrak t^{-1}$. All norm factors cancel and the remaining summand is
$$
 (\xi/\xi_1)^v C(\mathfrak m_1,f^\circ) C(\mathfrak m_2,V_w).
$$
The sum is finite by boundedness at every embedding. For a surviving input $\xi_1$ is a unit at every dyadic place, so every conjugate denominator is a dyadic unit. The numerator is integral and $v$ has nonnegative integral entries. Thus this term vanishes modulo two even when the output is deleted. This replaces (N-int) of the original note. No implication for nonparitious weights follows.

### Good operators and lifting

Take the **sum** in [Raghuram–Tanabe (4.5)–(4.6)](https://arxiv.org/pdf/1102.1864#page=28), without identifying a probability average over the compact with this sum. For $\mathfrak q\notin S$ the $Q$ upper representatives give $Q c(\mathfrak m\mathfrak q)$ since $y$ is integral locally and the phase is trivial. The remaining representative is central uniformizer times $\operatorname{diag}(\pi^{-1},1)$, giving $\chi(\mathfrak q)c(\mathfrak m/\mathfrak q)$, zero for a nonintegral ideal by unipotent invariance. Multiplication of the sum by $Q^{k_0/2-1}$ gives
$$
 C(\mathfrak m,T_{\mathfrak q}^{\rm alg} f)
 = C(\mathfrak m\mathfrak q,f)+
 \chi(\mathfrak q)Q^{k_0-1} C(\mathfrak m/\mathfrak q,f).
$$
This works across components since it used finite ideles. At the new weight use $k_0+w$. As $Q$ is odd the determinant terms agree modulo the maximal ideal. Consequently $g$ reduces to a simultaneous good eigenvector with unit coefficient at one.

For clarity, choose a number field containing the good coefficient field, character values, normal closure of $F$ and the finitely many representative norm square roots. The product formula and the recursion place the coefficients of $g$ and all iterated good translates in this one field. Their span over it has finite dimension by injecting via finitely many Fourier coordinates separating the complex cusp space. Localize at the chosen dyadic prime and take the submodule with all $C$ integral. It embeds in finitely many copies of the DVR, hence is finite free. It is Hecke stable and reduction is detected coefficientwise by division by a uniformizer. This last saturation check prevents a spurious zero class. Apply [Deligne–Serre, Lemme 6.11](https://www.numdam.org/item/ASENS_1974_4_7_4_507_0/) to this commuting family, completing if desired. Equivalently the finite torsion-free Hecke image has a characteristic-zero prime below the residual maximal ideal, and its generic character occurs by faithfulness. The good eigenvalues are algebraic by the finite-dimensional number-field model. A cuspidal constituent has the prescribed character, weight and a level vector of the indicated type. The newvector conductor criterion gives the asserted divisibility. Good characteristic polynomials agree after reduction. Chebotarev and Brauer–Nesbitt give the claimed semisimplifications, also for reducible residual representations. Trace alone was not used to determine the determinant.

## 4. Controls that distinguish the conventions

* **Ramified two.** For $F=\mathbf Q(\sqrt2)$ put $\pi=\sqrt2$. The local different is $(2\pi)=(\pi^3)$ by the integral power basis. In standard coordinates the character at ideal valuation $r$ on the averaging generator is evaluated at $\pi^{r-4}$ up to units. The whole averaging lattice is annihilated iff $r-4\ge-3$. Using the different-coordinate lattice instead gives $r-7\ge-3$, leaving valuations $1,2,3$ untouched. The opposite mix deletes units. This is a failure of a mixed convention, not of the proposed deletion.
* **A nontrivial narrow scalar.** In $\mathbf Q(\sqrt3)$ no unit has norm $-1$ by reduction modulo 3. The ordinary class number is one by the Minkowski bound $\sqrt{12}/2<2$. Thus $\mathfrak t=(1+2\sqrt3)$ of norm 11 represents the nonidentity narrow class. The nontrivial narrow character gives $\chi(t)=-1$ with trivial finite unit restriction. Omitting the section conversion reverses this component in characteristic zero. This tests the character convention independently of the existence of an eigenform at a specified level.
* **Why deplete first.** At weight $(2,4)$ take $\mathfrak t=1$ and $\xi_1=4,\xi_2=1$. The factor $5/4$ has dyadic valuation $-2$ with $v_2(2)=1$. A multiplier coefficient only known divisible by two does not by itself make this term integral. This tests a proposed inference, not actual eigenform valuations.

The following Python controls use only integer arithmetic. They test the valuation inequalities, determinant parity and the two signs of the Frobenius exponent on a cyclic group of order 31. They do not compute automorphic ranks.

~~~python
for r in range(9):
    assert (r-4 >= -3) == (r >= 1)
    assert (r-7 >= -3) == (r >= 4)
    assert r-1 >= -3
for n in range(16):
    for h in range(n+1):
        m = max(n, 2, h+1)
        assert m <= n+2 and m-2 >= 0 and m-1 >= h and m >= n
for Q in range(3, 128, 2):
    for k in range(2, 16):
        assert pow(Q, k-1, 2) == pow(Q, k+31, 2)
assert pow(2, 3, 31) == 8 and pow(2, -3, 31) == 4
assert all((a*a+1) % 3 for a in range(3))
~~~

## 5. The principal $F_4$ endpoint and the first gap

Assume the original non-CM Hilbert form gives the principal projective parameter, with the whole compatible arithmetic and geometric identifications needed in [XXVI.A, §123](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L89660-L89684). Consider the nonsolvable projective residual case. Put $n_\tau=k_\tau^{\rm original}-1$ and $j=3$. Choose an allowed multiple satisfying
$$
 w>3\max_\tau n_\tau-\min_\tau n_\tau .
$$
Then $n'_\tau=n_{\sigma^{-1}\tau}+w>3n_\tau$ at every embedding. The orthogonal vector is
$$
 (\operatorname{Sym}^2\rho_b\otimes\det(\rho_b)^{-1})
 \oplus(\operatorname{Sym}^6\rho_{\rm original}\otimes\det(\rho_{\rm original})^{-3}).
$$
The characteristic-two composition class is the third positive twist of the three plus the original seven. On the simply connected rank-one torus the three has weights $2,0,-2$, so the twist gives $16,0,-16$. The seven contributes $\pm6,\pm4,\pm2,0$, matching [the fold computation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L89664-L89684). This uses composition classes, not a splitting of residual lattices. The sign of a Spin lift disappears in characteristic two. Compare [Lemma 123.8](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L89839-L89878).

The characteristic-zero $D_5$ coordinates are $(n'_\tau,3n_\tau,2n_\tau,n_\tau,0)$. Their distinct absolute values give regularity on every root. The new projective representation cannot be dihedral by nonsolvability of the residual image, and finite projective image contradicts the nonzero Hodge–Tate gap. With the assumed projective companion identifications, both projections are dense and a graph would equate their adjoint labels. The compact-kernel irreducibility here uses fullness on the connected arithmetic kernel, as in the corrected field note. For a dense projective rank-one image the kernel image is normal and cannot be trivial since a bounded Weil image has toral identity component. The two odd irreducibles leave only simultaneous scalar signs in $\mathrm{SO}_{10}$. Connectedness rules out an extra projective centralizer.

This verifies the vector, regularity and centralizer tests. One must include this new input in the common preparation and the classical sign calculation, checking the hypotheses of [Lemma 123.9](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L89905-L90021) and [Proposition 123.10](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L90023-L90168) for the enlarged list. The latter gives the classical factor $m=1$ in type $D$ under its specified tests. Its polynomial also has local Springer factors. A bare dimension of a cohomology group is not the calibrated signed rank.

**First missing arithmetic comparison.** On a common prepared tower, join the rank-five residual Spin factorization of the fold to the shifted end with the same vector composition class. The [frame changes of Lemma 123.11](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L90175-L90214) do not identify measured supports or Euler ranks. One must prove existence and equality of the signed $D_5$ ranks on this diagram and comparison with the classical sign at the new end, including end twists on unrestricted tests. This is (T1) of the corrected field note. [Hypothesis 65.1(1)](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L52107-L52135) calibrates five specified lifts, not this arbitrary one. [Hypothesis 123.12(1)–(2)](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L90227-L90254) describes the necessary patch and exceptional Levi inputs in the original diagram. Their analogues on this reduced diagram require justification. Next (T2) must identify the exceptional $E_6$ rank with the pinned multiplicity of the fold and its absolute value with that of the transported rank. Only conditional on these comparisons does the one-class route avoid the three-block comparisons in types $D_{10},D_{15}$. Neither a Hilbert congruence nor equality of residual characters proves (T1).

