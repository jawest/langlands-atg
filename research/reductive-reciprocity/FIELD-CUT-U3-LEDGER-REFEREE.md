# Definite U(3) over Q(√3): auditing the full ledger and exhausting the double string

This report concerns [FIELD-CUT-U3-FULL-LEDGER at 85d21d1](https://github.com/jawest/langlands-atg/blob/85d21d19c2babc3ea571644ecc94d3f5597d997b/research/reductive-reciprocity/FIELD-CUT-U3-FULL-LEDGER.md). Pagination for Chen–Zou (CZ) is that of [JEMS 27 (2025), 4769–4843](https://doi.org/10.4171/JEMS/1564). Other page references are to the linked open texts.

**Review status.** The full theta-packet test and the proposed explicit shortcut have different dependencies. In particular the latter's comparison across two Hermitian presentations requires a separate check; the test in §2 does not depend on it.

## 1. Conclusions and dependency boundary

**The packet criterion survives without the classical short rule.** Use CZ Theorems 2.1, 2.6 and 7.7, with their quasi-split inputs. The large auxiliary group in the draft is correct. A convenient equivalent test takes an individual downstairs tensor, lifts it **up** once and tests its actual multiplicity in a specified quasi-split class. It avoids every comparison of nongeneric theta packets with ordinary Arthur packets on inner forms.

**One can go further.** Sections 4–6 below give a proof of the short double-string rule using two different theta correspondences. The small lift supplies the required tensors with general central character. The large packet has exactly four slots at an inert place. Applying the global theorem to two presentations of the same unitary group as isometry groups of different local Hermitian spaces exhausts those four slots. The argument determines the global sign test without identifying each individual large-packet label by an external normalization. It neither takes a cube root of a central character nor assumes a general-central-character transcription of Rogawski.

Here are the layers of reliance.

* **Spectral input.** Take the published CZ theorems and the quasi-split unitary classification used in them, in particular the packet, localization, character and multiplicity statements of [Mok §§2.4–2.5](https://arxiv.org/pdf/1206.0882#page=30). Keep the quasi-split input explicit, including for the larger group. The basic criterion does not require the KMSW global theorem.
* **Short-rule inputs.** In addition use quasi-split co-tempered packets, real good-parity packet structure, local Howe duality and separation in stable range, the rank-one local calculations and the global nonvanishing result specified below. The latter is [Bakić–Horawa–Li-Huerta–Sweeting (BHLS), Proposition 3.4, p. 11](https://math.mit.edu/~sdlh/papers/aws.pdf#page=11), which allows a **general character** on the source line. Its scope differs materially from their projective Theorem 3.11. The proof below does not need the latter as a general-central-character theorem.
* **Forward arithmetic.** Use rank-one reciprocity and the cohomological conjugate-self-dual GL results of Caraiani. These produce semisimple geometric blocks and all finite block comparisons. We distinguish this from a proof of irreducibility at every coefficient prime.
* **Inverse arithmetic.** A weak irreducible automorphy assumption in degrees two and three over E suffices, made precise in §7. No all-fields compatibility conjecture, Galois Asai theorem or general inner-form classification is needed.

This is a deduction at the level of the indicated literature. If “conditional only on GL” means that all foundational inputs to the published endoscopic theorems must themselves have independently verified published proofs, that stronger certification has **not** been established here. CZ pp. 4771–72 explicitly flag the local intertwining and twisted weighted fundamental lemma dependencies. [Atobe et al., §0.4, p. 15, Hypothesis 1.10.4 and Theorem 1.10.5, pp. 32–33](https://arxiv.org/pdf/2410.13504#page=15) explain the inductive setting and the then outstanding weighted lemma. [Halleck-Dubé, abstract and introduction](https://arxiv.org/pdf/2611.26750#page=1) claims the nonsplit and nonstandard results and twisted consequence in good characteristic. I have not verified that proof or its complete passage to stabilization. This qualification does not impose an odd-residue-characteristic restriction on the local packets.

[KMSW, p. 9 and pp. 205–206 before Theorem 5.0.5](https://arxiv.org/pdf/1409.3731#page=206) require Hypothesis 3.6.3 and Theorem 2.6.2 locally, stated there as established for generic parameters on pure inner twists. CZ explicitly assert independence from KMSW for their global results. Their §2.2 also gives alternatives for the LLC, with Mok sufficient at our finite field-extension places. [Ichino's introduction, p. 2](https://arxiv.org/pdf/2002.09148#page=2) flags a global dependency of his main theorem. Below we use his real LLC dictionary and the **local Atobe nonvanishing criterion**, not that main theorem. Haan's local theta formulas use unitary LLC. The groups in dimensions one and three over our finite local fields are quasi-split as groups, and the form signs must still be kept.

## 2. The unconditional-in-GL spectral test

Let $F=\mathbf Q(\sqrt3)$, $E=F(i)$, $G=U(I_3)$, $h=|\cdot|_{\mathbf A_E}$, and $\omega=\omega_{E/F}$. Fix the embeddings $\zeta_{12}\mapsto\zeta_{12},\zeta_{12}^5$, both sending $i$ to $i$. Normalize standard base change without an auxiliary parity twist on $U(3)$. The absolute discriminants $144=12^2$ give an everywhere finite-unramified quadratic extension. In particular $-1$ is a norm at every finite place. Above 2 and 3 the residue tests $X^2+X+1$ and $X^2+1$ give the unramified fields. The group is locally the quasi-split **positive pure form** at finite inert places, since $\omega_v(-\det I_3)=1$. At either real place it has sign minus. Its global Witt index is zero. Its automorphic quotient is compact, and the entire spectrum is discrete and cuspidal in the constant-term sense.

[CZ §2.1, pp. 4775–77 and Theorem 2.1](https://ems.press/content/serial-article-files/51452?nt=1#page=7) gives the full, possibly empty near-equivalence spaces. Distinct pairs of unitary conjugate-self-dual cusps and Arthur lengths have total dimension three and bare signs $(-1)^{d-1}$. Thus the only rows and their standard specializations are

| formal parameter | specialized GL support over E |
|---|---|
| $P$ | cubic cusp $P$ |
| $B+\beta$ | binary cusp and line |
| $\beta_1+\beta_2+\beta_3$ | three distinct lines |
| $\lambda[2]+\beta$ | $\lambda h^{1/2},\beta,\lambda h^{-1/2}$ |
| $\beta[3]$ | $\beta h,\beta,\beta h^{-1}$ |

Here the $\beta$'s are trivial on base idèles and $\lambda$ restricts to $\omega$. Both higher-degree cusps are conjugate-orthogonal. Good GL polynomials recover the formal support by uniqueness of isobaric support, with real shifts retained. In this rank there is no need to assert an unrestricted uniqueness theorem for nonunitary isobaric sums. The three generic rows have unit-modulus good roots by §3 for occurring compact types, and the other two have different extreme absolute values. For those rows recover each character by its modulus and class field theory. For the generic rows use [Jacquet–Shalika II, Theorem 4.4](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf). No assertion that the shifted nonunitary lines are three tempered summands is intended.

### An exact test of a specified tensor

For any elliptic row use CZ Case $U_1$, $2n+1=3$, so $n=1$. Set $r=4$, $W$ split skew-Hermitian of dimension $2r+2=10$, $H=U(W)$. The bound is $\dim V<r$ (pp. 4783, 4788), not just $n<r$. Choose $\chi_W=1,\chi_V=\mu$ with $\mu|_{\mathbf A_F^\times}=\omega$, e.g. the character of §6. Use common global additive and splitting data and CZ §3.5 Whittaker normalization. In the Case $U_1$ paragraph on p. 4788 the generic Whittaker template uses $2r$ for an even dimension. Use **five** hyperbolic pairs there for dimension ten, keeping $r=4$ in (3.1) and the stable-range formula. The group is $U(5,5)$ at infinity. Set
$$
              \Psi^\uparrow=(\Psi\mu)\oplus\mu[7],
              \qquad 7=2r-2n+1.
$$
The added block is distinguished by length even after localization. All signs have changed as required for the even unitary target, and the dimension is ten. In particular no length-five block is to be inserted.

For a unitary tensor $\pi$ with the stipulated good class take its abstract up-lift $\sigma=\bigotimes'_v\theta_v(\pi_v)$ in CZ's maximal-isotypic-quotient convention. By [CZ §3.2 and Theorem 3.1, p. 4783](https://ems.press/content/serial-article-files/51452?nt=1#page=15) the local lifts are nonzero and unitary, and
$$
 m_{\rm disc}(\pi)\le m_{\rm disc}(\sigma)\le m(\sigma)\le m(\pi).
$$
The outer terms agree on the compact quotient. At almost all places the upward unramified formula (4.2) puts $\sigma$ in the prescribed good class for $\Psi^\uparrow$. Hence even a **candidate** downstairs tensor occurs exactly with its upstairs discrete multiplicity, including zero. This gives a short proof in both directions without assuming that a nonzero abstract global down-lift is an automorphic integral.

Equivalently, take the actual quasi-split H-packet entries with multiplicities, discard zero small lifts to the chosen form and require the downstairs prescribed unramified parameter almost everywhere. Local Howe duality inverts each nonzero correspondence. A useful direct check is that for a prescribed downstairs tensor every retained upper representation must be its unique up-lift. [CZ Assumption 7.2, Proposition 7.3 and Remark 7.4, pp. 4819–20, Corollary 7.6 and Theorem 7.7, pp. 4822–23](https://ems.press/content/serial-article-files/51452?nt=1#page=55) give precisely the resulting global packet equality. The inequality $n_i>r_V=0$ for every $d_i>1$ is global. Replacing it by a local condition would wrongly exclude the length-two line.

The component group downstairs is used **before** scalar quotient. Upstairs add the extra determinant bit $a$ and divide by $z'=z+a$ in twisted coordinates. The composite sending original generators to twisted generators and then projecting is an isomorphism, locally at nonsplit places and globally. Indeed the added coordinate of $z'$ is one. At split places the groups are trivial and GL uses a singleton. Localization of global flips counts determinants on multiplicity spaces modulo two. This agrees with the upper localization because twisting preserves multiplicities and the added block is new. Pull back the upper Whittaker labels along these maps. Their product on the original flips must equal
$$
   \epsilon_\Psi(e_i)=
   \prod_{j\ne i}\epsilon(1/2,\Pi_i\times\Pi_j^\vee)^{\min(d_i,d_j)} .
$$
See [CZ Proposition 5.4, Remark 5.5, Lemma 5.6 and §5.3, pp. 4792–95](https://ems.press/content/serial-article-files/51452?nt=1#page=24). In particular the extra factor in (5.3) is $\epsilon(1/2,\Pi_i)^{d_i}$ here, one by even length or the same-parity root theorem. For the double string the value on each generator is $W(\lambda/\beta)$, since conjugation takes this ratio to its inverse. Before any more local input this is already a full **spectral** criterion with multiplicities, including at infinity. It need not provide an algorithm to compute the local lifts. Remark 7.8 does not identify theta and ordinary packets everywhere.

## 3. Generic rows and the real obstruction for every row

At a compact place the ordinary standard restriction has three distinct characters $(z/\bar z)^a$ with integer $a$. In decreasing order subtract $(1,0,-1)$ for the highest weight. For generic rows this test follows from compact LLC and [CZ Theorem 2.6, p. 4780](https://ems.press/content/serial-article-files/51452?nt=1#page=12). No pairing between the different embeddings or between opposite positions is required. Generic real labels on the ordered lines are $+,-,+$ on $U(3,0)$ by [Ichino §5.3.1, pp. 12–13](https://arxiv.org/pdf/2002.09148#page=13). The two negative scalar restrictions cancel globally.

There is an independent check of **necessity** at infinity for the two strings. If $\pi_\infty$ survives the theta test, put $\phi$ equal to its ordinary compact parameter. By [CZ Theorems 6.2–6.3, pp. 4796–97](https://ems.press/content/serial-article-files/51452?nt=1#page=28) its unique up-lift lies also in the packet of $(\phi\mu)+\mu[7]$. This application is to a tempered $\phi$, not to a mixed Arthur parameter. Both upper parameters have good parity. [Mœglin–Renard (MR), pp. 3–5, Theorem 1.1 and §4, (4.2)](https://arxiv.org/pdf/1804.06121#page=4) gives multiplicity one and the common infinitesimal character, obtained by expanding each angular center by its string. Indeed the cohomological induction formula adds the Levi half-sums after the parabolic shift. Equality of infinitesimal characters cancels the same seven-term multiset, **even when values overlap**, and then the common $\mu$ shift. Thus for $\lambda=(z/|z|)^k,\ \beta=(z/\bar z)^b$ the required three coordinates are $(k+1)/2,(k-1)/2,b$, with $k$ odd and $|d|=|k-2b|\ge3$. For the triple they are $b+1,b,b-1$. At most one compact type survives and its upper entry occurs at most once. This argument avoids using a real small-packet comparison for singular input.

For a generic real match, P is cohomological and $B\mu$ is cohomological because the odd angular twist moves the distinct integers into the binary half-integer lattice. Both are conjugate self-dual. [Caraiani, Corollary 5.9](https://arxiv.org/pdf/1010.2188#page=64) gives finite temperedness. Untwist the binary member. For an inert place list distinct good conjugate-orthogonal irreducibles T in the full local parameter including its Deligne factor. Set $M_v(T,i)=[T:\Pi_{i,w}]\bmod2,\ z_v=M_v{\bf1}$. A character $u_v$ is allowed exactly when $u_v^t z_v=0$, by [Mok Theorem 2.5.1(b)](https://arxiv.org/pdf/1206.0882#page=32) on this quasi-split form. The bad-parity and paired factors have connected centralizers, and each good type has orthogonal multiplicity group. Taking determinants gives the columns of $M_v$. The total odd dimension forces $z_v\ne0$. For unramified data with zero N, the only good unramified line is $+1$, as the unramified negative sign restricts to the quadratic base character. Thus only finitely many choice spaces are nonzero.

With $t$ blocks let $D=\bigoplus z_v^\perp,\ A(u)=\sum M_v^tu_v$, and let $b_*$ be the sum of the two basis vectors for the blocks containing the middle weights. By CZ 2.6 and Mok Theorem 2.5.4(b) the generic condition is $A(u)=b_*$, with count zero or $2^{\dim D-\mathrm{rank}A}$. This counts distinct tensors since tempered labels on the given finite form are bijective. A repeated pair of equal good characters in the binary block contributes zero determinant column, whereas a single irreducible good Deligne plane can correct the mismatch. For three lines the local images are zero, the repeated pair flip, or the entire even space. This verifies the draft's matrix including collisions and dyadic inertia.

## 4. Lower bound for the double string, including general center

Fix $\lambda|_{\mathbf A_F^\times}=\omega,\ \beta|_{\mathbf A_F^\times}=1$ and both regular compact tests. Use a second, much smaller lift. Put
$$
       \Phi=\beta\lambda^2,\qquad \rho(x/x^c)=\Phi(x).
$$
Hilbert 90 and trivial base restriction define a global norm-one character. Use the pair of splitting characters $(\lambda,\lambda^3)$ attached to dimensions one and three, respectively, as in [BHLS §3.3](https://math.mit.edu/~sdlh/papers/aws.pdf#page=11). The target is $I_3$, the source a variable Hermitian line of class $a$, and the trace-zero element is $i$. Equivalently put $i$ on the target to make it skew-Hermitian. The source representation is the one in the maximal $\rho$-isotypic quotient of the oscillator representation. This convention matters when $\rho\ne1$. A realization by integrating against an automorphic character uses the dual in the integral. For the global additive character use the trace character with negative exponential at both real places. Absorb the factor $1/2$ in Haan's symplectic form by doubling his additive character. Scaling by 2 has trivial quadratic factor here even at the dyadic place, since $v(2)=2$ there.

### 4.1. Finite inert places

Write $a_v\in\{\pm1\}$ for the local line sign. With target sign $+1$, [Haan §§2.1, 3.1–3.3, Theorem 3.2(i)–(iii), pp. 8–9](https://arxiv.org/pdf/1503.03399#page=8) gives both nonzero lifts. Put
$$
       E_v=\epsilon(1/2,\beta_w/\lambda_w,\psi_v(\mathrm{Tr}_{E_w/F_v}(i\,\cdot))).
$$
If $a_v=E_v$, the lift is nontempered with ordinary standard parameter $\lambda_wh_w^{1/2}+\beta_w+\lambda_wh_w^{-1/2}$. This is the sole Langlands quotient, from the Levi character $\lambda_wh_w^{1/2}$ and the norm-one character associated to $\beta_w$. If $a_v=-E_v$, the lift is supercuspidal with ordinary standard parameter
$$
                       \beta_w+\lambda_w\boxtimes S_{2,D}.
$$
Indeed Haan's two character expressions are $\Phi\lambda^{-2}=\beta$ and $\Phi\lambda^{-3}=\beta/\lambda$. This uses the two different **source** signs. The supercuspidal representation cannot be a constituent of that proper parabolic induction. The theorem is local characteristic zero, and its Howe duality footnote on p. 8 includes the dyadic case. The target sign follows from the signed determinant in Haan (2.1), even if skew notation is used. No choice of a cube root occurs.

### 4.2. Split places and the orientation of the line

Here is a normalization check independent of an equality between general small A-packets. At a split finite place identify both groups by the same first projection. Write $\rho$ locally as $\Phi_w$. In a split Schrödinger model the two factors act on a three-dimensional Lagrangian by the tensor product of their first projections. On Schwartz functions use the transpose action
$$
 (z,g)f(X)=c_1(z)c_3(\det g)|z|^{3/2}|\det g|^{1/2} f(zg^t X).
$$
Indeed one may choose the function model on the dual Lagrangian, giving this action up to characters, since the modulus normalizes the unitary action and two splittings differ by a character. For the maximal $\rho$-quotient the contribution at zero is excluded by its nonunitary modulus. On the nonzero orbit take the Mellin integral of $f(tX)$ against $c_1(t)\rho(t)^{-1}|t|^{3/2}d^\times t$. Under $z$ this transforms by $\rho(z)$. Evaluating at $X=g^te_1$ with the determinant factor gives normalized induction on the lower $1+2$ parabolic of
$$
                (c_3\rho/c_1)\ \boxtimes\ (c_3\circ\det_2).
$$
In fact the absolute-value factor on $\mathrm{diag}(b,D)$ is $|b|^{-1}|\det D|^{1/2}$. The orbit model gives the full induced space by compactly supported sections in local trivializations of the scalar torsor. This unitary GL induction is irreducible, equivalently use the type-II theta formula [Mínguez, Théorème 1](https://www.numdam.org/item/10.24033/asens.2080.pdf).

To calibrate the two characters take $\rho=1$ with the same splitting. [BHLS §3.4, Proposition 3.6, pp. 11–12](https://math.mit.edu/~sdlh/papers/aws.pdf#page=12) identifies the split output with the projective plus representation. Its pair of nonzero real shifts has unitary part $\lambda_w$, its unshifted line is $\lambda_w^{-2}$. Hence $c_3=\lambda_w,\ c_1=\lambda_w^3$. Restoring $\rho$ gives the unshifted line $\Phi_w\lambda_w^{-2}=\beta_w$. The same calculation works with both projections conjugated. In particular changing only the source to its dual would in general be wrong.

### 4.3. Compact places and coherence

At a real place write the exponents as in §3. The source circle weight is $b+k$ and the target splitting exponent $3k$. Move the skew factor to the source as in [Ichino §2.2, pp. 4–5](https://arxiv.org/pdf/2002.09148#page=4). In the notation of [Atobe's local criterion, Ichino §4.3, Theorem 4.3, pp. 8–10](https://arxiv.org/pdf/2002.09148#page=10), the shifted coordinate is
$$
             b+k-3k/2=-d/2,\qquad d=k-2b.
$$
Here $k_0=k_\lambda=0$ in the criterion (no two-term centered chain in dimension one). For the line of sign $\mathrm{sgn}(-d)$ one has $(r_\lambda,s_\lambda)=(1,0)$, and target $(3,0)$ uses $l=0,t=1$. The only possible obstruction is $0\le |d|/2-1/2<1$, exactly $|d|=1$. For the opposite sign $(r_\lambda,s_\lambda)=(0,1)$ would force $l=-1$. Thus on the regular locus the required real signs have product $\prod_j\mathrm{sgn}(d_j)$. Reversing both real additive conventions simultaneously does not change the product.

The local signs of a global Hermitian line must multiply to one, and this is sufficient by the local-global principle [CZ p. 4775](https://ems.press/content/serial-article-files/51452?nt=1#page=7). Prescribe minus lifts precisely at the finite inert set S. Coherence is equivalent to
$$
               (-1)^{|S|}=\prod_j\mathrm{sgn}(d_j)\prod_{v\ {\rm inert}} E_v
                       = W(\lambda/\beta).
 \tag{4.1}
$$
For the last equality the two real factors for the inverse ratio have product $\prod_j\mathrm{sgn}(d_j)$ by the complex epsilon formula with the same $i$ at both embeddings. At split places the two characters are inverse and the additive scalings opposite, so the functional-equation sign cancels. Globally the inverse ratio is the conjugate and has the same root number. This checks coherence for all conductors, including a ramified source.

For each coherent choice, [BHLS Proposition 3.4 and Remark 3.5](https://math.mit.edu/~sdlh/papers/aws.pdf#page=11) give a nonzero irreducible discrete global lift with those local lifts. The hypothesis only asks for nonvanishing at anisotropic local places, verified above. This proposition is stated before the specialization to $\rho=1$. The good local factors just computed put it in the required row by CZ 2.1. Its compact types are forced by §3. Thus every choice satisfying (4.1) occurs. In particular each sign at **any one** inert place occurs by using a second inert prime for parity. Chebotarev gives infinitely many such primes.

## 5. Exhaustion by changing the pure form

This is the step for which nonvanishing alone is inadequate. Use the **same** large auxiliary H, additive character and splittings throughout this section.

1. At an inert place the upper parameter has three distinct irreducible blocks of lengths $2,1,7$, with characters $\lambda\mu,\beta\mu,\mu$, respectively. The length distinguishes them even if characters agree. Each has the correct conjugate-symplectic total sign for $U(10)$. The centralizer has three determinant bits and scalar vector $(1,1,1)$. The packet has exactly four distinct representations with the four distinct quotient labels. Indeed this is a quasi-split anti-tempered parameter. Interchange the Arthur and Deligne factors and use the tempered bijection and the Aubert formula [Liu–Lo–Shahidi, Theorem 1.3, (1.2), p. 3](https://arxiv.org/pdf/2405.17407v2#page=3). Multiplication by the fixed correction just permutes labels. Alternatively see [Atobe et al., Hypothesis 5.1.1 and Theorem 5.4.1](https://arxiv.org/pdf/2410.13504#page=98) for the quasi-split construction from tempered identities. Only the quasi-split case is used, so $e(H_v)=1$. This argument is needed because CZ Theorem 6.2 by itself is about lifting an almost tempered **L**-parameter. The double string is outside that application.
2. For the given inert $v$ choose a totally positive $a\in F^\times$ of odd $v$-order by weak approximation. The Hermitian spaces $V=I_3$ and $V'=aI_3$ give exactly the same matrix group over F and the same automorphic functions. Their local determinants at $v$ differ by the nonnorm $a^3$. Both are compact at infinity. The same downstairs tensors from §4 have the same good parameter in either presentation, since the hermitian spaces are isometric almost everywhere, with scalar isometries at norm places. CZ 7.7 applies to **each** presentation, with the very same upper parameter. The definition of $\chi_V$ in Case U depends for its restriction only on dimension. It can be held fixed. The upper Whittaker datum of §3.5 can also be held fixed.
3. For each presentation the two distinct local outputs of §4 therefore lift up into this upper packet. They give different upper representations by Howe duality. The two pairs are disjoint by the local low-rank bijection over the **disjoint union of isometry classes** in [CZ §3.2, p. 4783](https://ems.press/content/serial-article-files/51452?nt=1#page=15), applying it with trivial twisting character of H. Its stable-range bound holds. Thus $2+2=4$ exhausts the packet. In particular no third representation on the fixed local space can occur. Counting two abstract copies of the same isometry class would invalidate the argument. The odd valuation is indispensable.
4. At a split finite place the upper GL packet is singleton and the lower construction supplies its preimage. At a real place §3 gives uniqueness of the compact representation and MR gives multiplicity one of its upper entry. The same finite multiplicity-one conclusion follows from step 1. Thus an entire specified tensor can enter the CZ test at most once.
5. For the original presentation, toggling the local choice at an inert place changes the pulled-back label by a **nontrivial** character on the global two-bit group. Indeed both original global blocks stay distinct single irreducible local types with multiplicity one, so localization on the two bits is an isomorphism. The upper quotient map in §2 is also an isomorphism and the upper labels in step 1 are distinct. Starting with any occurring choice from §4, toggling two arbitrary different inert places preserves (4.1) and hence occurrence. Their change characters must multiply to one by CZ 7.7. They are therefore the same nonidentity character at every inert place. An odd number of changes fails the global test. This proves necessity and gives
$$
                    m(S)=\frac{1+(-1)^{|S|}W(\lambda/\beta)}2.
$$

This proves the short rule for general center using the specified inputs. In particular it does not identify the full upper character at a compact place with a classical Rogawski sign. Only the relative change is needed. A finite nonempty variable set of size $s$ gives $2^{s-1}$ successful choices with the others fixed compatibly with restricted products. Across levels the set is countably infinite.

For $\beta[3]$ an independent argument suffices. Write $\beta(x)=\nu(x/x^c)$. The character $\nu\circ\det$ has the required good factors. Any competitor is trivial on $SU_3(F_v)$ at one good split place because the spherical component is the corresponding determinant character. Strong approximation off that place for simply connected isotropic $SU_3$ (Platonov–Rapinchuk, Theorem 7.12) gives invariance under the full derived adelic group. Explicitly for each translate evaluate $s\mapsto f(sg)$ on the derived group, using rational left invariance and right invariance at that place, preserved by conjugation by $g_v$. The determinant quotient has a diagonal section. The resulting torus characters are equal by good GL character uniqueness, and each occurs once.

## 6. Arithmetic controls and a failure of ordinary local compatibility

Let $n_v$ be the exponent of the conductor of $\lambda/\beta$ at an inert place. With the two embeddings fixed in §2,
$$
 W(\lambda/\beta)=(-1)^{3+\#\{j:d_j>0\}+\sum_{v\ {\rm inert}} n_v}.
$$
Indeed take the positive exponential and trace scaled by $i$. The two complex constants are $i^{|d_j|+d_j}$ by Tate's formula. At inert places remove the unramified quadratic twist, contributing $(-1)^{n_v+D_v}$, where the base different $(2\sqrt3)$ has exponents 2 and 1. The remaining character $\alpha$ is trivial on base scalars, so base rescaling to conductor zero does nothing. For conductor $n>0$, sum first over base units in each unit orbit modulo $\varpi^n$. With $q$ the base residue order, the normalized term for representative $x$ is
$$
 \alpha^{-1}(x)q^{-n}
 (q^n{\bf1}_{T(x)=0\bmod\varpi^n}
 -q^{n-1}{\bf1}_{T(x)=0\bmod\varpi^{n-1}}),
 \quad T(x)=\mathrm{Tr}(ix).
$$
At every positive level the scalar submodule exhausts the kernel by perfect pairing and counting. Hence the first terms sum to one and the second vanish by primitivity on the kernel of reduction (the whole unit quotient at level one). The unramified remainder is trivial. This argument uses the maximal order, avoiding the false dyadic integral basis $1,i$. Split terms cancel as in §4.

For an explicit test use the everywhere finite-unramified character $\mu$ with angular pair $(23,5)$. Minkowski gives class number one in E and F (bounds $18/\pi^2,\sqrt{12}/2$). For $\zeta=\zeta_{12}$, the relative norm of $1+\zeta$ generates the positive units, being $2+\sqrt3$, and norm-one units are roots of unity. The phases on $1+\zeta,\zeta$ are trivial because $23+5\cdot5=48$ is divisible by 24. Inverse infinity evaluation on generators of fractional ideals therefore supplies the finite part. Restriction equals $\omega$ by infinity and class number one. Set $\lambda=\mu,\beta=\mu^{-2}$. Then $d=(69,15)$, so $W=-1$. The all-plus candidate fails. Either single minus above 2 or above 3 occurs. This case also has the independent projective check [BHLS Theorem 3.11(1)](https://math.mit.edu/~sdlh/papers/aws.pdf#page=14). Central-trivial representations here descend since a similitude multiplier has cube a norm and therefore is a norm, and scalar restriction of scalars has trivial first cohomology.

These actual tensors have the same good polynomials and different ordinary WD at 2. At the minus place the Deligne operator has rank one, whereas the direct sum of three arithmetic lines has zero operator. Frobenius semisimplification preserves that discrepancy. Chebotarev and Brauer–Nesbitt rule out repairing it by varying the global semisimple representation. Forgetting N loses precisely this distinguishing datum in the displayed local comparison. This makes no assertion about all global extensions. The triple row is different again, with nonunitary shifts but zero N on the ordinary finite standard parameter.

For a generic failure use norm-one characters with infinity pairs $(12,8),(4,16),(0,-4)$ and dyadic unit characters $(\eta,1,\eta)$, where $\eta(\bar\zeta)=\zeta^8$ on the order-three residue norm-one group (bar here denotes reduction). Elsewhere use trivial unit data. Norm-one ideals are $I/I^c$ by split prime selection, hence generated by norm-one elements. The unit checks on $\zeta$ are respectively $60,84,-12$ modulo 12, all zero. Pulling back along $x/x^c$ gives legitimate lines. At the dyadic place the unit pattern determines equality on the entire norm-one group. The middle indices 2 and 1 require flip 12 and only flip 13 is available. **No level works.** Changing to $(12,8),(8,16),(0,0)$ and $(\eta,\eta,1)$ makes flip 12 available and compulsory. Both examples have different real weight sets at the two embeddings.

## 7. How little GL inversion suffices

Fix $\iota:\overline{\mathbf Q}_\ell\simeq\mathbf C$, geometric Frobenius and cyclotomic $e$ corresponding to $h$. Use semisimple continuous representations over finite coefficient extensions, unramified almost everywhere and de Rham above $\ell$. The target is the standard restriction over E, with Arthur grouping and a choice of local entries. It does not encode a preferred extension to $G_F$.

**Only conjectural GL input used here.** In degrees 2 and 3 over E suppose each irreducible individually conjugate-self-dual geometric input has a cuspidal GL partner matching its good polynomials cofinitely in the unshifted standard normalization. It suffices to assume this for constituents under consideration, including proper constituents of the forward outputs below. Real membership is tested on the resulting partners. No deduction of infinity types from a bare cofinite interface is needed. Compare [AdicReciprocity](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L23711-L23731) and [target](https://github.com/constantterm/gln/blob/9924a353b78b2920c20fdf585ae0e302d6206451/Challenge.lean#L37672-L37675). This requires a conventional interpretation of the models, transports and normalizations there. A formal statement containing Matching does not prove this hypothesis or WD compatibility.

For the generic forward map put $\tau_2=\mu,\tau_3=1$. Apply [Caraiani Theorem 1.1 and Corollary 5.9](https://arxiv.org/pdf/1010.2188#page=1) and [Theorem 1.1 above $\ell$](https://arxiv.org/pdf/1202.4683#page=1) to the regular cohomological CSD cusp $\Pi\tau_n$. Correct $\mathrm{rec}(\Pi\tau_n h^{(1-n)/2})$ by the avatar of $\tau_n^{-1}h^{(n-1)/2}$, algebraic even in rank two by odd angular parity. This gives $\mathrm{rec}(\Pi)$ at **every** finite place after Frobenius semisimplification, including inertia and N, using potentially semistable WD above $\ell$. For conventions see also [Taylor–Yoshida pp. 8–9](https://virtualmath1.stanford.edu/~rltaylor/monod2.pdf#page=8).

Here is a useful irreducibility safeguard. The corrected semisimple output is CSD by good data. If reducible it consists of lines or has shape $2+1$. In the latter case the unique binary constituent is itself CSD, so the weak hypothesis supplies its cusp. All lines have algebraic Hecke partners by [Johansson Theorem 9](https://arxiv.org/pdf/1307.6478#page=7) (invert arithmetic Frobenius conventions). These partners are unitary by good tempered absolute values, since a real norm exponent is then zero. The binary partner is CSD by strong multiplicity one, thus unitary too. Uniqueness of unitary isobaric support now contradicts cuspidality. This proof of forward irreducibility uses at most the binary inverse hypothesis.

Conversely take distinct individually CSD irreducibles of total dimension three. Their GL partners are CSD by the same uniqueness and satisfy the required plus sign once they pass the real test. Indeed [Mok Theorems 2.4.2 and 2.4.10, Corollary 2.4.11, pp. 28–30, Theorem 2.5.4(a)](https://arxiv.org/pdf/1206.0882#page=28) give a definite parity realized locally for the simple parameter with its corresponding embedding. Distinct individually conjugate-inverse real lines with value $+1$ at $-1$ cannot carry a negative parity form, which would require even multiplicities. Equivalently retain Mok's Asai pole test. Apply §3 and require the chosen solution or existence of one. The forward outputs equal the inputs by Chebotarev, giving the finite comparisons even from a weak inverse.

For strings let $x,y$ correspond to $X=\lambda h^{1/2},Y=\beta$. The first has exponents $((1+k)/2,(1-k)/2)$. The two rows give
$$
 x+y+xe^{-1},\quad xx^c=e,\quad yy^c=1,
 \qquad ye+y+ye^{-1},\quad yy^c=1.
$$
Here sums are direct. Conversely use rank-one reciprocity and these equations. Removing the real half norm on the Hecke side gives a unitary character by compactness modulo norm, with restriction killing norms and real parity selecting $\omega$ for the odd line and 1 for the even line. The distinct good moduli recover the ordering. Apply §§3–5. No arithmetic square root of the cyclotomic character is required. The inverse is exact for **decorated** data, with specialization distinguished from ordinary WD as in §6.

## 8. Independent review priorities and finite checks

1. For the fallback, verify CZ's multiplicity inequalities on the compact quotient, the unquotiented original bits, and the quasi-split inputs including their foundational status. There is no need to certify the small oscillator calculations to use this fallback.
2. For the explicit refinement, check the common splitting convention across BHLS, Haan and Ichino, especially the source versus its dual at split places. Check the four distinct upper entries and the disjointness for the two pure presentations with all large data fixed. These are the sensitive steps of the deduction here.
3. For the arithmetic assertion, verify the geometric normalization and the precise scope of the weak GL input. Reject an ordinary all-place comparison to the specialized sum on the minus locus.

The following tests check the finite bookkeeping only. Bit zero is the first block. The upper quotient is represented by choosing the added bit zero.

~~~python
from itertools import product
def flips(labels):
    groups = [sum(1<<i for i,x in enumerate(labels) if x==a)
              for a in set(labels)]
    return {sum(b for j,b in enumerate(groups) if m>>j&1)
            for m in range(1<<len(groups))
            if sum(b.bit_count() for j,b in enumerate(groups) if m>>j&1)%2==0}
for A,B,U,want in [([12,4,0],[8,16,-4],[8,0,8],False),
                   ([12,8,0],[8,16,0],[8,8,0],True)]:
    assert all((a+5*b+u)%12==0 for a,b,u in zip(A,B,U))
    mid=lambda a: sorted(range(3),key=a.__getitem__)[1]
    assert (((1<<mid(A))^(1<<mid(B))) in flips(U))==want
assert {min(i,i^7) for i in range(8)}==set(range(4))
assert (-1)**(2+1+sum(d>0 for d in (69,15)))==-1
for s in range(2,7):
    for C in product((1,2,3),repeat=s):
        if all(x^y==0 for x,y in product(C,repeat=2)):
            assert len(set(C))==1
            assert sum(i.bit_count()%2 for i in range(1<<s))==2**(s-1)
print("passed")
~~~
