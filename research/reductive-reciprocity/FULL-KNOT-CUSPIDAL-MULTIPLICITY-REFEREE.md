# Referee report: the full Hasse norm obstruction counts cuspidal copies

**Target.** [FULL-KNOT-CUSPIDAL-MULTIPLICITY.md](FULL-KNOT-CUSPIDAL-MULTIPLICITY.md) at `aa11eba3c685d1203e9d059ff8254e09f657c8e3`.

**Setting.** $K/F$ is abelian with group $A$ and degree $d$, and $n=dr\ge2$. The groups are
$$
H=(\mathrm{SL}_n\times R^1_{K/F}\mathbf G_m)/\{(zI,z^r):z^n=1\},\qquad D=(F^\times\cap NJ_K)/NK^\times .
$$
This is the determinant-norm family, $\det g=Np$; it is not the power family.

**Claim under review.** At every fixed unitary central character, the largest cuspidal multiplicity is exactly $|D|$, and it is attained by an everywhere-generic representation.

**Method.** I tried to break §4 first, then reconstructed §§2–3 independently, then replayed §5. Arithmetic and finite-group inputs are replayed by [checks/check_full_knot_referee.py](checks/check_full_knot_referee.py), which uses only the standard library, exact integers, and runs in seconds. Primary sources were reread from the PDFs where §9 says so. There is no Lean build and no priority claim. Nothing on the PGL$_n$ lane was touched.

## 0. Verdicts

| Item | Verdict |
|---|---|
| **Upper bound** (§§2–3): each irreducible right representation occurs at most $\lvert D\rvert$ times | **Pass.** It is reconstructed independently in §2 below. Every step holds, including non-generic constituents. The only edit needed is the exact Jacquet–Shalika citation. |
| **Sharpness at a fixed central character** (§4) | **Pass.** Strong automorphic induction at every place, ramified and archimedean included, is exactly [Henniart 2012, Théorème 5](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=8) together with the Remarque closing its §3.7 ([p. 16](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=17)), which handles infinite places via Henniart, *J. Funct. Anal.* 258 (2010). Localizing the non-Hecke twist one place at a time is valid. It yields an abstract isomorphism $\pi_l\otimes(\lambda_l\circ\det)\simeq\pi$, hence the same right representation in every sector. |
| **Every-integer corollary** (§5) | **Pass.** The case $b=3$, conductors $7$ and $181$, is verified; $181$ is the least admissible $q$ for $p=7$. The draft's recipe and a minimal recipe both give $\lvert D\rvert=b$ for every $b\le60$. The closed formula $\lvert D\rvert=\gcd(b,c_p,c_q)$ shows that both residue tests are needed. |
| Closest existing theorem | [Labesse–Schwermer](https://arxiv.org/pdf/1812.03033#page=10), the §5.1 decomposition and Theorem 5.4.1. Applied to $H\subset\widetilde G=(\mathrm{GL}_n\times R_{K/F}\mathbf G_m)/\mathbf G_m$, it gives the sector decomposition and a per-sector count for generic $\sigma$. It gives neither the identification of the sector group with $D$, nor non-generic constituents, nor any sharpness. As printed, 5.4.1 must be read inside one sector (§5). |
| Counterexample | None found. No repair of the mathematics is needed. The requested edits (§7) are citations, a remark on Labesse–Schwermer, and an optional sharpened statement of §5. |

## 1. Notation

Put $G=\mathrm{GL}_n$, $B=\{g\in G(\mathbf A_F):\det g\in NJ_K\}$, $\Gamma=G(F)\cap B$ and $\Gamma'=\{g\in G(F):\det g\in NK^\times\}$. For a place $v$, $B_v=\{\det\in N(K\otimes F_v)^\times\}$, and $G(F_v)/B_v\simeq F_v^\times/N_v\simeq D_v$ by local class field theory. Here $D_v\subset A$ is the decomposition group.

## 2. Independent reconstruction of the upper bound

**Step 1: the finite cover.** $H$ is the group of pairs $(g,p)\in\mathrm{GL}_n\times R_{K/F}\mathbf G_m$ with $\det g=Np$, modulo $(aI,a^r)$.

* *Why.* Dividing by $a$ with $a^n=\det g$ lands in $\mathrm{SL}_n\times T$. The ambiguity $a\mapsto a\zeta$ with $\zeta\in\mu_n$ is exactly $(\zeta I,\zeta^r)$.
* *Rational points.* By Hilbert 90 for $\mathbf G_m$, $H(F)$ is the group of rational pairs modulo $F^\times$. Its image in $\mathrm{PGL}_n(F)$ is $\Gamma'/F^\times$.
* *Adelic points.* $H(\mathbf A)$ maps onto $B/J_F$. Local surjectivity holds because local Artin symbols vanish on norms, and integral lifts exist at good places.
* *The deck group.* $\det:\Gamma\to F^\times\cap NJ_K$ is onto, via $\mathrm{diag}(a,1,\dots,1)$, and $\Gamma'$ is the preimage of $NK^\times$. So $\Gamma/\Gamma'\simeq D$.

**Step 2: transport.** Extend $\omega$ to a unitary Hecke character $\xi$ of $K$; this is possible because $T(F)\backslash T(\mathbf A)$ is compact and embeds closed in $C_K$. Set $f(g)=\xi(p)^{-1}\phi([g,p])$.

* *Independent of $p$:* two choices differ by $T(\mathbf A)$, on which $\phi$ transforms by $\omega=\xi|_T$.
* *$\Gamma'$-invariant:* use $[\gamma,e]\in H(F)$ with $Ne=\det\gamma$, and $\xi(e)=1$.
* *Scalars:* $f(ag)=\chi(a)f(g)$ with $\chi(a)=\xi(a^r)^{-1}$, since $(aI,a^r)$ is trivial in $H$.

Conversely, $\phi([g,p])=\xi(p)f(g)$ inverts this. The right action becomes $\xi(p)\cdot R_g$.

Cuspidality matches. Unipotent radicals lift as $(u,1)$. Since $\Gamma'\supset\mathrm{SL}_n(F)$, every rational parabolic of $\mathrm{GL}_n$ is $\Gamma'$-conjugate to a standard one.

**Step 3: sectors and the central correction.** The finite group $D$ acts on the left. For $l\in D^\vee$ choose a unitary $\lambda_l$ on $J_F$ extending $l$ on the closed discrete subgroup $F^\times\cap NJ_K$. On the $l$-eigenspace, $f/\lambda_l(\det)$ is $\Gamma$-invariant with scalar character
$$
\chi_l=\chi\,\lambda_l^{-n}.
$$
This is a Hecke character: for $a\in F^\times$, $a^n=N(a^r)\in NK^\times$, so $\lambda_l(a)^n=l(1)=1$ and $\chi(a)=1$.

Here $\lambda_l$ is never a Hecke character for $l\ne0$, while $\lambda_l\circ N_{K/F}$ always is, because $\lambda_l$ kills $NK^\times$. Part D of the script checks the exponent identity.

**Step 4: support projection.** By global class field theory, $G(F)B$ is the kernel of $\mathrm{Art}_{K/F}\circ\det:G(\mathbf A)\to A$. It is open, closed and of finite index. $\Gamma\backslash B=G(F)\backslash G(F)B$, and extension by zero commutes with constant terms, since $N_P(\mathbf A)\subset\ker\det$.

So sector $l$ is the space of $\mathrm{GL}_n$ cusp forms of central character $\chi_l$ supported on $G(F)B$, restricted to $B$. The right action is twisted by $\lambda_l\circ\det$ and multiplied by $\xi(p)$. The support projection is $P=|A|^{-1}\sum_{\beta\in A^\vee}M_\beta$, where $M_\beta$ is multiplication by $\beta\circ\det$.

On an orbit $\{\pi\otimes\beta\}$, multiplicity one gives the following. A $P$-fixed vector $\sum_\beta F_\beta$ is determined by $F_1\in\pi$, subject to $M_\beta F_1=F_1$ for $\beta$ in the stabilizer $S(\pi)$. So the contribution is $\pi^{S(\pi)}|_B$. Twists by $A^\vee$ keep $\chi_l$ fixed because $\beta^n=1$; this is where $d\mid n$ enters.

**Step 5: local commutant.** $\pi_v$ is generic because $\pi$ is cuspidal. For $\beta_v$ in the local stabilizer $X_v$, let $A_{\beta_v}:\pi_v\to\pi_v\otimes\beta_v$ be the intertwiner normalized by $\lambda_v\circ A_{\beta_v}=\lambda_v$, where $\lambda_v$ is the $\psi_v$-Whittaker functional. This is possible because $\lambda_v\circ A$ is again a $\psi_v$-Whittaker functional, since $\beta_v(\det n)=1$, and it is nonzero.

Two intertwiners $\pi_v\to\pi_v\otimes\beta\beta'$ that both fix $\lambda_v$ are equal, by Schur. So $\beta\mapsto A_\beta$ is a homomorphism. Also $A_\beta^{\mathrm{ord}\,\beta}=1$, which makes $A_\beta$ unitary.

The commutant of $\pi_v|_{B_v}$ decomposes under the finite abelian group $G(F_v)/B_v$ into lines spanned by the $A_\beta$. It is therefore the group algebra $\mathbf C[X_v]$, which is commutative. Consequently:

* $\pi_v|_{B_v}=\bigoplus_{\mu\in X_v^\vee}\pi_v^\mu$, multiplicity-free, with every $\mu$ occurring;
* $\lambda_v$ vanishes off $\pi_v^1$, so the **plus** constituent $\pi_v^+=\pi_v^1$ is the unique $\psi_v$-generic one.

At archimedean places the same holds on Casselman–Wallach vectors, since bounded intertwiners preserve them. At good places the twists are unramified and $\lambda_v(x_v^\circ)\ne0$, so the spherical vector $x^\circ_v$ lies in $\pi_v^+$.

**Step 6: global decomposition and survival of the Whittaker member.** $B$ is the restricted product of the $B_v$, because units are norms at unramified places. So
$$
\pi|_B=\bigoplus_{(\mu_v),\ \mu_v=1\text{ a.e.}}\ \bigotimes{}'_v\pi_v^{\mu_v}.
$$
This is an orthogonal sum of irreducibles, pairwise inequivalent because they differ at some place.

For $\beta\in S(\pi)$, $M_\beta$ preserves the global Whittaker coefficient at the identity, since $\det n=1$. So does $\otimes_vA_{\beta_v}$. Both intertwine $\pi\to\pi\otimes\beta$, so $M_\beta=\otimes_vA_{\beta_v}$. Hence
$$
\pi^{S(\pi)}|_B=\bigoplus_{\prod_v\mu_v(\beta_v)=1\ \forall\beta\in S(\pi)}\ \bigotimes{}'_v\pi_v^{\mu_v},
$$
and the all-plus tuple always survives.

**Step 7: different orbits are disjoint within a sector.** Suppose constituents of $\pi|_B$ and $\pi'|_B$ are isomorphic. Then at each $v$, $\pi'_v\simeq\pi_v\otimes\beta_v$ for some $\beta_v\in D_v^\vee$, by Clifford theory for the finite quotient. Extend $\beta_v$ to $A^\vee$. At good $v$ this gives
$$
\{\pi'_v\otimes\alpha_v\}_{\alpha\in A^\vee}=\{\pi_v\otimes\alpha_v\}_{\alpha\in A^\vee}
$$
as multisets. Then [Jacquet–Shalika II, Theorem (4.4), p. 809](https://www.math.columbia.edu/~hj/On%20Euler%20products%20II.pdf#page=34), applied to $\boxplus_\alpha\pi\otimes\alpha$, gives $\pi'\simeq\pi\otimes\alpha$ with $\alpha\in A^\vee$.

This step is where the present family differs from $\mathrm{SL}_n$. Every local quotient character comes from the one finite group $A^\vee$, so Blasius-type ambiguity cannot occur inside a sector.

**Conclusion.** Within a sector, every irreducible right representation, generic or not, occurs at most once. There are $|D|$ sectors. Passage back to pairs and multiplication by $\xi(p)$ preserve equivalence, because $H(\mathbf A)\to B/J_F$ is onto. So the upper bound $|D|$ holds.

## 3. Sharpness at a fixed central character (§4 of the draft, the priority)

### 3.1 Construction

Let $E=KM$, where $M$ is a degree-$r$ cyclic field disjoint from $K$; $E=K$ if $r=1$. Then $[E:F]=n$. Let $\epsilon$ be the regular-permutation sign of $\mathrm{Gal}(E/F)$. Choose a unitary $\theta$ on $C_E$ with $\theta|_{C_F}=\chi\epsilon^{-1}$ and with distinct unit labels at the places above a completely split place. The closed-subgroup extension is as in the [fixed-centre referee report, §3.3](https://github.com/jawest/langlands-atg/blob/a05b69997d3da138b247af77aa0aab0c6b42daf7/research/reductive-reciprocity/FIXED-CENTRE-SIGN-SPECTRUM-REFEREE.md#33-the-character-eta-closed-subgroup-extension).

Set $\theta_l=\theta\cdot(\lambda_l^{-1}\circ N_{E/F})$. This is a Hecke character because $\lambda_l\circ N_{K/F}$ is. It has a free Galois orbit, since the norm factor is Galois invariant.

* *Cuspidality.* Induction along a prime cyclic tower is cuspidal at each step by [Arthur–Clozel III, Thm 4.2(e), p. 202](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=218).
* *Central character.* $\epsilon\cdot\theta_l|_{C_F}=\chi\lambda_l^{-n}=\chi_l$, because $N_{E/F}(a)=a^n$ on scalars.
* *The $b=3$ example.* With $r=1$ and $E=K$, $\epsilon$ is trivial, as for every $C_b^2$ (Part C). The least prime splitting completely in $K_7K_{181}$ is $29$, and the nine labels are rigid (Part C).

### 3.2 Strong cyclic automorphic induction at every place

[Henniart 2012](https://numdam.org/item/10.24033/bsmf.2622.pdf), *Bull. SMF* 140, pp. 1–17, provides the following.

* **Théorème 3 (p. 5):** for $E/F$ cyclic of any degree and $\tau$ induced from unitary cuspidal, there is a unique $\pi=\tau^{E/F}$ with $\mathrm{BC}(\pi)=\tau\times\tau^\sigma\times\cdots$, stable under twisting by $\kappa$.
* **Théorème 5 (p. 7):** at every **finite** place $v$, $\pi_v$ is the local automorphic induction of $\tau_v$, for the cyclic algebra $E\otimes F_v$. Ramified places are included.
* **Théorème 6 (p. 7):** for $v$ finite and $\tau_v$ generic unitary, the local induction is *unique*. It is characterized by local base change together with $\kappa_v$-stability.
* **Remarque at the end of §3.7 (p. 16):** "Nous avons établi [4] l'induction automorphe locale dans le cas archimédien, et prouvé l'équivalent du théorème 6. Le théorème 5 est donc valable pour les places infinies." Here [4] is Henniart, *Induction automorphe pour GL(n, C)*, J. Funct. Anal. 258 (2010), 3082–3096.

[Fatou–Lemaire, arXiv:2505.02775v2, §1.1, p. 4](https://arxiv.org/pdf/2505.02775#page=4) restates this: Henniart's weak lift "est un K-relèvement (fort) au sens où pour toute place $v$ de $F$, la composante locale $\pi_v$ de $\pi$ en $v$ est un $K_v$-relèvement de $\tau_v$". They extend it to the whole discrete spectrum, which is not needed here.

Applicability:

* Each step of the tower is cyclic.
* Each inducing representation is a unitary cusp; at the first step it is a unitary character.
* Local components are generic and unitary.
* Henniart's $\tau^{E/F}$ agrees with Arthur–Clozel's induction, by rigidity at almost all places.

The only property used is that **$\pi_v$ depends only on the components of $\tau$ above $v$**. That property is the uniqueness in Théorème 6 and its archimedean analogue.

### 3.3 Localizing the non-Hecke twist

Fix $v$. Since $F_v^\times\to C_F$ is a closed embedding (proper modulus map, no nontrivial principal idèle supported at one place), $\lambda_{l,v}$ extends to a unitary Hecke character $\gamma$ of $F$.

Comparing Satake parameters at good places, and using strong multiplicity one for two cusps, gives
$$
\mathrm{AI}\big(\theta\cdot(\gamma^{-1}\circ N_{E/F})\big)\simeq\pi\otimes(\gamma^{-1}\circ\det).
$$
The inducing characters $\theta\,(\gamma^{-1}\circ N)$ and $\theta_l$ agree at **every** place of $E$ above $v$, because $\gamma_v=\lambda_{l,v}$. By §3.2, applied inductively up the tower, the induced representations agree at $v$:
$$
\pi_{l,v}\simeq\pi_v\otimes(\lambda_{l,v}^{-1}\circ\det).
$$
This holds for every $v$, archimedean and ramified included, with a different $\gamma$ for each $v$.

At almost all $v$ both sides are unramified, and the local isomorphism carries spherical line to spherical line. The local isomorphisms therefore assemble into an isomorphism of abstract $G(\mathbf A)$-representations,
$$
\pi_l\otimes(\lambda_l\circ\det)\simeq\pi .
$$
Neither side is automorphic once the twist is applied, and the argument does not need them to be.

So $(\pi_l|_B)\otimes\lambda_l\simeq\pi|_B$, and the $\psi$-generic constituents correspond, because $\lambda_l\circ\det$ is trivial on $N$. By Step 6 the all-plus constituent survives in sector $l$. **The same right representation $\xi\otimes\bigotimes'_v\pi_v^+$ therefore occurs in all $|D|$ sectors**, and by §2 exactly once in each. Sharpness holds at the prescribed $\chi$, that is, at the prescribed $\omega$.

### 3.4 Why the all-place input cannot be replaced by base change

Local base change compatibility at all places ([AC III, Theorem 5.1, p. 212](https://www.claymath.org/library/cw/arthur/pdf/30.pdf#page=228) for prime degree; Henniart Théorème 4 in general) gives only
$$
\mathrm{BC}_{E_v/F_v}(\pi_{l,v}\otimes\lambda_{l,v})\simeq\mathrm{BC}_{E_v/F_v}(\pi_v).
$$
For reducible local parameters, base-change fibres are larger than twist classes. For example, $\chi_1\times\chi_2$ and $\chi_1\times\chi_2\kappa$ with $\kappa\circ N_{E_v/F_v}=1$ have the same base change, but different restrictions to $B_v$ in general.

So the draft is right to insist on the induction statement, which carries the $\kappa$-stability that base change alone loses. Its "different $\gamma$ for each $v$" device also avoids any need for a separately proved local twist-compatibility of local automorphic induction.

## 4. The every-integer corollary

For $p,q\equiv1\pmod b$, let $K_p,K_q$ be the degree-$b$ subfields of $\mathbf Q(\zeta_p),\mathbf Q(\zeta_q)$ and $K=K_pK_q$, so $A=C_b^2$. Write
$$
c_p=\text{class of }p\text{ in }(\mathbf Z/q)^\times/b\text{-th powers},\qquad
c_q=\text{class of }q\text{ in }(\mathbf Z/p)^\times/b\text{-th powers}.
$$
Then $D_p=C_b\times\langle c_p\rangle$ and $D_q=\langle c_q\rangle\times C_b$, and every other $D_v$ is cyclic. Hence
$$
|D|=\gcd(b,c_p,c_q).
$$
This is checked three ways on 400 random pairs and on every recipe pair (Part B):

* the wedge quotient $\bigwedge^2A/\sum\mathrm{im}\bigwedge^2D_v$;
* alternating forms vanishing on every $D_v$, the dual of Tate's kernel in $H^3(A,\mathbf Z)\simeq H^2(A,\mathbf Q/\mathbf Z)$, as in [Frei–Loughran–Newton, Thm 6.1](https://arxiv.org/pdf/1508.02518#page=34);
* the Browning–Newton bicyclic formula $\gcd_v(m^2/|D_v|)$.

So $|D|=b$ **iff** $p$ is a $b$-th power mod $q$ and $q$ is a $b$-th power mod $p$. 369 of the 400 random pairs fail one of these tests and have $|D|<b$. Both residue tests are therefore necessary as well as sufficient.

**$b=3$ with conductors 7 and 181.**

* Both primes are $\equiv1\pmod3$.
* $181^2\equiv1\pmod 7$ and $7^{60}\equiv1\pmod{181}$, so $c_p=c_q=0$ and $|D|=3$ by all three computations.
* $181$ is the least admissible $q$ for $p=7$. The draft's stronger recipe gives $q=337$ instead.
* With $n=9$ ($d=9$, $r=1$) the maximum is $3$ at every unitary central character.

**Every $b$.** Dirichlet gives $p$. Chebotarev in $\mathbf Q(\zeta_{bp},p^{1/b})$ gives $q\equiv1\pmod{bp}$ with $p$ a $b$-th power mod $q$. Then $c_p=c_q=0$, since $q\equiv1\pmod p$ is a $b$-th power. For $b\le60$ the script finds these pairs and confirms $|D|=b$. For example, the draft's recipe gives $(3,13)$ for $b=2$ and $(53,124021)$ for $b=13$. The pair with the least larger conductor is $(5,11)$ for $b=2$, that is $K=\mathbf Q(\sqrt5,\sqrt{-11})$ with $|D|=2$, and $(79,97)$ for $b=3$.

$b=1$ is the quadratic, rank-two case, where $D=1$ by the cyclic Hasse norm theorem. **Verdict: pass.**

## 5. Closest existing theorem, and exactly what it gives

[J.-P. Labesse, J. Schwermer, *Central morphisms and cuspidal automorphic representations*, arXiv:1812.03033v2](https://arxiv.org/pdf/1812.03033) applies to the injective map $f:H\hookrightarrow\widetilde G=(\mathrm{GL}_n\times R_{K/F}\mathbf G_m)/\{(aI,a^r)\}$. Both groups are quasi-split, with equal derived groups. $\widetilde G$ has cuspidal multiplicity one, because its cusps are pairs $(\pi,\xi)$ with compatible central characters.

* **§5.1 (pp. 10–11).** $Z_1=Z^{\widetilde G}(\mathbf A)\widetilde G(F)\cap H(\mathbf A)$ acts on the left. $L^2_{\rm cusp}(H(F)\backslash H(\mathbf A),\omega_0)$ splits over the characters $\omega_1$ of $Z_1/Z_0H(F)$ extending $\omega_0$. Each piece is identified by $(\star)$ with $L^2_{\rm cusp}(\widetilde G(F)\backslash H^+,\omega)$ for an extension $\omega$. This is the draft's §2.

  **Computation here:** $zγ\mapsto\nu(\gamma)\bmod NK^\times$, where $\nu(g,p)=\det g/Np$, gives
  $$
  Z_1/Z_0H(F)\ \simeq\ (F^\times\cap NJ_K)/NK^\times=D .
  $$
  It is well defined because $\nu(Z^{\widetilde G}(F))=NK^\times$. It is onto via $\mathrm{diag}(a,1,\dots)$. Its kernel is $Z_0H(F)$. So the $\omega_1$-components are the draft's $|D|$ sectors. Labesse–Schwermer do not make this identification.
* **§5.4, Theorem 5.4.1 (p. 13).** For generic $\sigma\subset\pi|_H$,
  $$
  m(\sigma)=\sum_{\mu\in M(\pi)}m(\pi\otimes\mu),\qquad M(\pi)=Y(\pi)/X_{\rm loc}(\pi)X,
  $$
  where $Y(\pi)$ consists of characters of $\widetilde G(\mathbf A)/Z^{\widetilde G}(\mathbf A)H(\mathbf A)$.

  The proof works inside $\rho_{{\rm cusp},\omega}$ for **one** $\omega$, so the formula is a count inside one $\omega_1$-component. Here $\nu(Z^{\widetilde G}(\mathbf A))=NJ_K$, so $Y(\pi)\subset(J_F/NJ_K)^\vee$. Step 7 above then gives $|M(\pi)|=1$.

  Read literally, as a formula for the full cuspidal multiplicity, 5.4.1 would therefore give $m(\sigma)=1$ for every generic $\sigma$ on these groups. §3 shows that this is false whenever $|D|>1$; the separately refereed [five-radicand power-family example](TEN-SIGNS-1024-COPIES.md) is a second instance. The correct reading sums 5.4.1 over the $\omega_1$:
  $$
  m(\sigma)=\sum_{\omega_1}\ \sum_{\mu\in M(\pi_{\omega})}m(\pi_{\omega}\otimes\mu),
  $$
  where $\pi_\omega\in\rho_{{\rm cusp},\omega}$ contains $\sigma$, and the inner sum is zero if there is none.

  Labesse–Schwermer's §5.5 remarks that $Z_1=Z_0H(F)$ "often" holds. For $\mathrm{SL}_n\subset\mathrm{GL}_n$, $Z_1/Z_0\mathrm{SL}_n(F)$ is the Grunwald–Wang group $(F^\times\cap J_F^n)/F^{\times n}$, trivial outside special cases. In the present family it is the **whole knot group**, so the sum is systematic, not exceptional.

**What existing results give:**

* The sector decomposition (LS §5.1).
* Multiplicity-free restriction of generic $\pi_v$ (LS §5.4; Tadić).
* For generic $\sigma$, a per-sector count. Combined with Step 7 this gives at most one copy per sector, hence $m(\sigma)\le|D|$.

**What they do not give:**

* the identification of the sector group with $D$;
* the bound for non-generic $\sigma$ (Steps 5–6 here);
* any lower bound: sharpness needs the locally twisted cusps $\pi_l$ of §3, and so Henniart's all-place theorem;
* the every-integer corollary.

For $\mathrm{SL}_n$ the analogous count is Hiraga–Saito, Mem. AMS 215 (2012), Thm 1.6, as recalled in the [SLₙ referee report §2](https://github.com/jawest/langlands-atg/blob/1171709d1c579155d997973a998368ee3eb7435c/research/reductive-reciprocity/SLN-DISCRETE-RESTRICTION-REFEREE.md). Blasius, Israel J. Math. 88 (1994), supplies the first $\mathrm{SL}_n$ multiplicities above one. Neither applies to $H$.

**Remark (Kottwitz's factor is trivial here).** $H_{\rm der}=\mathrm{SL}_n$ is simply connected and $H/H_{\rm der}=T/\mu_d$. Its character lattice is
$$
\{c\in\mathbf Z[A]:d\mid\textstyle\sum c\}/\mathbf ZN=(I_A\oplus\mathbf ZN)/\mathbf ZN\simeq I_A
$$
(Part D), so $H/H_{\rm der}\simeq R_{K/F}\mathbf G_m/\mathbf G_m$.

Now $H^1(F,R_{K/F}\mathbf G_m/\mathbf G_m)=\mathrm{Br}(K/F)$ by Hilbert 90, and its locally trivial part vanishes by Brauer–Hasse–Noether. Since $H_{\rm der}$ is simply connected, $\ker^1(F,H)=\ker^1(F,H/H_{\rm der})$ by the standard reduction to the coradical (Kneser and the Hasse principle for simply connected groups; Sansuc, *J. reine angew. Math.* 327 (1981), §1). So $\ker^1(F,H)=0$, and therefore $\ker^1(F,Z(\widehat H))=0$ by Kottwitz's duality (Duke 51 (1984), (4.2.2)). Neither of these two references was reread here.

The multiplicity $|D|$ is thus **not** the $|\ker^1(F,Z(\widehat H))|$ factor of Kottwitz's form of the multiplicity conjecture. It comes from globally inequivalent but everywhere-locally equivalent parameters, namely the $|D|$ cusps $\pi_l$.

## 6. Points tested that do not fail

* **Archimedean places.** The local commutant analysis works on smooth vectors. $G(\mathbf R)/B_v$ has order 2 at real places that become complex in $K$, and the plus constituent is the $\psi_v$-generic one. Henniart's induction at infinite places is the cited 2010 JFA theorem.
* **Ramified places.** These are included in Henniart's Théorème 5. No unramified hypothesis enters §3.3.
* **Central correction.** Dropping $\lambda_l^{-n}$ would put the sector into the wrong central character. Both the draft and Part D have $\chi_l=\chi\lambda_l^{-n}$.
* **$G(F)\cap B$ versus rational pairs.** These are $\Gamma$ and $\Gamma'$, with quotient exactly $D$, because $\det$ hits all of $F^\times\cap NJ_K$. In the power family only the image of $m$-th powers is hit; the draft's warning is correct.
* **Different orbits in one sector.** These are excluded by Jacquet–Shalika applied to all $A^\vee$-twists (Step 7). This uses that the local quotients $D_v$ embed in one global $A$.

## 7. Requested edits to the draft

1. **§4, citations.** Replace the link to Henniart's abstract (p. 2), which says "aux places finies", with the precise references:
   - Théorème 5, p. 7, for finite places, ramified ones included;
   - the Remarque ending §3.7, p. 16, with [4] = Henniart, *J. Funct. Anal.* 258 (2010), for infinite places.

   Keep Fatou–Lemaire §1.1, p. 4, as the secondary statement.
2. **§3, last bullet.** Cite Jacquet–Shalika II, Theorem (4.4), p. 809.
3. **New remark.** Compare with Labesse–Schwermer §5.1 and Theorem 5.4.1. State that $Z_1/Z_0H(F)\simeq D$, so 5.4.1 must be summed over the $|D|$ components, and that read in one component it gives at most one copy, as in §3 of the draft.
4. **Optional, §5.** State the exact criterion $|D|=\gcd(b,c_p,c_q)$, so that the two $b$-th-power tests are necessary and sufficient. Note that $181$ is the least $q$ for $p=7$.
5. **Optional, §4.** Add the one-line reason that base change alone would not suffice (§3.4).

## 8. Reproducibility

```
python3 -I research/reductive-reciprocity/checks/check_full_knot_referee.py
```

The script uses only the standard library and exact arithmetic, and takes about 7 seconds. It ends with `all checks passed`. It covers:

* Part A: the $b=3$ example;
* Part B: every $b\le60$ and 400 random pairs;
* Part C: sharpness bookkeeping for $b=3$;
* Part D: sector and lattice identities.

These checks concern arithmetic and finite groups only. The automorphic steps are the proofs in §§2–3.

## 9. Sources, with what was reread

* **Reread for this report.**
  - G. Henniart, *Induction automorphe globale pour les corps de nombres*, Bull. SMF 140 (2012) 1–17: Théorèmes 3–6 (pp. 5–7) and §§3.6–3.7 with the final Remarque (p. 16).
  - M. Fatou, B. Lemaire, arXiv:2505.02775v2, §1.1 (pp. 3–4).
  - J.-P. Labesse, J. Schwermer, arXiv:1812.03033v2: §§5.1–5.5, Theorem 5.4.1 (p. 13).
  - Arthur–Clozel, Ann. Math. Stud. 120, Ch. III: Thm 4.2 (p. 202) and Thm 5.1 (p. 212).
  - Jacquet–Shalika II, *Amer. J. Math.* 103 (1981), Theorem (4.4), p. 809.
  - Frei–Loughran–Newton, arXiv:1508.02518, Theorem 6.1.
* **Cited, not reread here.**
  - Henniart, J. Funct. Anal. 258 (2010), the archimedean local induction, cited through Henniart 2012;
  - Henniart–Herb, Duke 78 (1995);
  - Hiraga–Saito, Mem. AMS 215 (2012);
  - Blasius, Israel J. Math. 88 (1994);
  - Kottwitz, Duke 51 (1984);
  - Sansuc, J. reine angew. Math. 327 (1981).
