# Finite criteria for the rank-nine intermediate orbit without avatars

**Research draft, 31 December 2026, review branch.** This follows up the question at the end of [the biquadratic packet note, §7](https://github.com/jawest/langlands-atg/blob/4c855bd27a7635156515399b830062d262ac37d0/research/reductive-reciprocity/BIQUADRATIC-NORM-PACKETS.md#7-inputs-checks-and-boundary) and the open point in [Seven tests, §4](SEVEN-TESTS-INTERMEDIATE-ORBIT.md#4-small-checks-and-limitations). Those tests need Galois avatars. Here the inputs are only these:

* cyclic automorphic induction and base change;
* Hecke $L$-functions and Chebotarev;
* Rankin–Selberg poles and Shahidi's nonvanishing;
* Gelbart–Jacquet and the Kim–Sarnak bound.

We assume no avatars and no tensor-product functoriality. No Lean.

## 0. Verdict

Notation as in §1. Throughout, $b\in\mathbf F_3$ is the sector exponent of (7) and $b=0$ always passes.

| unitary block $\sigma$ on $\mathrm{GL}_3/L$ | result |
|---|---|
| monomial, $\sigma=\mathrm{AI}_{E/L}\chi$, $\chi$ any unitary Hecke character | **Theorem A.** (7) a.e. $\iff$ (7) at every good place $\iff$ archimedean identities plus a finite Frobenius check |
| same, nine distinct connected classes | **Corollary A.** $b\ne0$ survives iff $E^\theta\ne E$ and $E^\theta\subset EK$ |
| non-monomial, $\sigma^\theta\simeq\sigma\otimes\xi$ with $\xi$ cubic or of infinite order, exponent bound $<1/4$ | **Theorem B.** $b\ne0$ survives iff $\xi^3=1$ and $\xi^\theta/\xi\in\{\eta,\eta^2\}$ |
| non-monomial, conjugates not twist-related | open. A precise necessary condition and the blindness of second moments are in §7 |

The examples (§6) work over $F=\mathbf Q(\sqrt{-3})$. Each sector count is complete, including the single exceptional place $v=233$.

| example | block | multiplicity of every surviving label |
|---|---|---:|
| A | monomial, nonalgebraic, $E=L(\sqrt[3]2)$ | **1** |
| B | monomial, nonalgebraic, Heisenberg $E$ | **3** |
| C | $\mathrm{BC}(\mathrm{Ad}\,\rho)\otimes\nu'$, $\rho$ a level-one Maass form | **3** |
| C′ | same $\rho$, different cubic twist | **1** |

## 1. Setting

Use §§3 and 5 of the biquadratic note with $p=3$, $n=9$:

* $K/F$ is Galois with $A=\mathrm{Gal}(K/F)\simeq C_3^2$ and every decomposition group cyclic;
* $U=\langle s\rangle$, $L=K^U$ and $\theta=t|_L$;
* $\eta$ is the cubic Hecke character of $L$ cutting out $K/L$. It is $\theta$-invariant.

Let $\sigma$ be a unitary cuspidal representation of $\mathrm{GL}_3(\mathbf A_L)$ satisfying

> **(IO)** $\mathrm{BC}_{K/L}\sigma$ is cuspidal and $\mathrm{BC}_K\sigma$, $\mathrm{BC}_K\sigma^\theta$, $\mathrm{BC}_K\sigma^{\theta^2}$ are pairwise non-isomorphic.

By §5 there, every surviving label of $\pi=\mathrm{AI}_{L/F}\sigma$ occurs exactly as often as the number of $b$ for which (7)$_b$ holds at **every** place $v$ with $D_v=U$.

**Type-U places.** Since $A$ has odd order, archimedean decomposition groups are trivial. No archimedean place has type $U$. Fix a finite set $S_0$ containing the archimedean places and every place where $K$ or the data below ramify. A *good* type-U place is a $v\notin S_0$ with $D_v=U$.

At such a place $v$ splits in $L$, $w_i=\theta^iw_0$, each $P_i$ is unramified, and $\eta_{w_i}=\varepsilon_v$ is the unramified cubic character. Put $\zeta_v=\varepsilon_v(\varpi_v)$, a primitive cube root of unity. On Satake multisets, (7)$_b$ reads
$$
 \bigsqcup_{i}\zeta_v^{-ib}P_i=\zeta_v^{\,j}\bigsqcup_i P_i\qquad\text{for some }j\in\mathbf F_3 . \tag{7′}
$$
At type-U places in $S_0$, test (7) with the full local Langlands parameters, including the Deligne operator. These **exceptional tests** stay separate and are done for each example in §6.

## 2. Monomial blocks: Frobenius cycles

Let $E/L$ be cyclic cubic with generator $\gamma$, and let $\chi$ be a unitary Hecke character of $E$ with $\chi^\gamma\neq\chi$. Then $\sigma=\mathrm{AI}_{E/L}\chi$ is cuspidal, and its local components are local inductions at **every** place (Henniart, Thms 1–5).

Choose $\tilde\theta$ over $\theta$. Then $\sigma^{\theta^i}=\mathrm{AI}_{E_i/L}\chi_i$ with $E_i=\tilde\theta^{-i}E$ and $\chi_i=\chi\circ\tilde\theta^{i}$. This follows by comparing good parameters and using isobaric uniqueness.

Let $M$ be the Galois closure of $EK$ over $F$, $G=\mathrm{Gal}(M/F)$ and $\psi=\chi\circ N_{M/E}$. For $x\in G$ put $\psi^x=\psi\circ x$. It depends only on $\mathrm{Gal}(M/E)x$. These nine characters are the base changes to $M$ of the inducing characters of the three conjugates.

**Connected data.** For a unitary Hecke character $\alpha$ of a number field $N$, let $\alpha_\infty^0$ be its archimedean component restricted to the identity component $(N\otimes\mathbf R)^{\times,0}$.

**Lemma 1.** The following hold.

* $\alpha$ has finite order iff $\alpha_\infty^0=1$.
* For $N\subset M$, $\alpha$ has finite order iff $\alpha\circ N_{M/N}$ does.

*Proof.* If $\alpha_\infty^0=1$, continuity gives an open compact $U_f$ of finite idèles such that $\alpha$ kills $N^\times(N\otimes\mathbf R)^{\times,0}U_f$. That subgroup has finite index in $\mathbf A_N^\times$ (a narrow ray class group). Conversely, a connected group has trivial image in a finite group. For the second claim, norm images of idèle class groups are open of finite index. ∎

Put
$$
 G_\circ=\{x\in G:(\psi^x)_\infty^0=\psi_\infty^0\}\supseteq\mathrm{Gal}(M/E).
$$
By Lemma 1, $\psi^x/\psi^y$ has finite order iff $G_\circ x=G_\circ y$. This is the whole **connected** input. It is one identity of continuous characters on $(M\otimes\mathbf R)^{\times,0}$ per pair of cosets. It is read off the archimedean parameters, nonintegral exponents included. The finite-order ratios then carry the **component action**.

**Lemma 2 (Frobenius cycles).** Let $v$ be a good type-U place and $\mathfrak P\mid v$ a place of $M$ with Frobenius $g$. Then $g\in C:=\mathrm{Gal}(M/L)\smallsetminus\mathrm{Gal}(M/K)$. Put
$$
 w_0=\mathfrak P\cap L,\qquad N_g=M^{\langle g\rangle},\qquad \mathfrak p=\mathfrak P\cap N_g,\qquad S(g)=\{i:\ g\in\mathrm{Gal}(M/E_i)\}.
$$
The place $\mathfrak p$ has degree one over $v$.

1. *Nonsplit cycle.* If $i\notin S(g)$, then $w_0$ is inert in $E_i$, and $P_i=\{a,a\zeta_v,a\zeta_v^2\}$ is fixed by every twist by $\varepsilon_v$. Its trace and $c_2$ vanish.
2. *Split cycle.* If $i\in S(g)$, then $P_i=\{\alpha_{i,c}(\mathfrak p)\}_{c}$, where $\alpha_{i,c}=\chi_i^{c}\circ N_{N_g/E_i}$ and $c$ runs over $\mathrm{Gal}(E_i/L)$. Each $\alpha_{i,c}\circ N_{M/N_g}$ is a $\psi^x$, for $3|S(g)|$ distinct cosets.
3. (7′)$_b$ holds at $v$ iff there are $j\in\mathbf F_3$ and a bijection $\pi$ of $I_g=\{(i,c):i\in S(g)\}$ with
$$
 \frac{\alpha_\iota}{\alpha_{\pi\iota}}(\mathfrak p)=\zeta_v^{\,j+ib}\qquad(\iota=(i,c)\in I_g). \tag{8}
$$
In particular, if $|S(g)|\le1$ then (7)$_b$ holds at $v$ for every $b$.

*Proof.* Use Mackey for the decomposition group $\langle g\rangle$. In case 1, $E_{i,u}/F_v$ is the unramified cubic extension, which $\varepsilon_v$ cuts out. Hence $P_i\otimes\varepsilon_v\simeq P_i$. In case 2, the places of $E_i$ above $w_0$ have degree one. For 3, every power of $\zeta_v$ fixes the inert blocks. They therefore appear identically on both sides of (7′) and cancel as multisets. ∎

Traces vanish in two different ways. An inert block always has trace zero and simply cancels. A split block has trace zero exactly when a ratio inside it equals $\zeta_v^{\pm1}$. That case is one of the patterns $\pi$ in (8) and is treated with the others.

## 3. Hecke finiteness

**Lemma 3.** Let $\gamma$ be a unitary Hecke character of $N$ and $m\ge1$. Suppose the unramified $\mathfrak p$ with $\gamma(\mathfrak p)\in\mu_m$ have positive upper Dirichlet density. Then $\gamma$ has finite order.

*Proof.* Put $\psi=\gamma^m$. If $\psi$ had infinite order, then $\psi^k\ne1$ for $k\ne0$. By Hecke, and nonvanishing on $\operatorname{Re}s=1$, $L(s,\psi^k)$ is holomorphic and nonzero at $s=1$; a pole of $L(s,|\cdot|^{it})$ sits at $1-it\neq1$. Hence $\sum_{\mathfrak p}\psi^k(\mathfrak p)N\mathfrak p^{-s}=O(1)$ as $s\to1^+$.

Fejér's kernel $F_Q(z)=Q^{-1}\bigl|\sum_{k<Q}z^k\bigr|^2\ge0$ has $F_Q(1)=Q$. So $\mathbf 1_{z=1}\le Q^{-1}F_Q(z)$. Summing over $\mathfrak p$ bounds the upper density of $\{\psi(\mathfrak p)=1\}$ by $1/Q$, for every $Q$. ∎

## 4. Theorem A

Let $g\in C$ with $|S(g)|\ge2$. Let $\Delta_g$ be the set of ratios $\alpha_\iota/\alpha_\kappa$ of finite order. By Lemmas 1–2 these are exactly the ratios whose cosets are $G_\circ$-equivalent. Let $\widetilde M_g$ be the compositum of $M$ and the fields cut out by $\Delta_g$ over $N_g$.

$\mathrm{Gal}(\widetilde M_g/N_g)$ is abelian, since it embeds in $\langle g\rangle$ times an abelian group. Enlarge $S_0$ by the places below ramification of $\chi$ and of $M$. Write $\eta(g)\in\mu_3$ for the Artin value, with the same reciprocity convention as $\zeta_v$.

**Theorem A.** For $\sigma=\mathrm{AI}_{E/L}\chi$ with $\chi$ unitary and $b\in\mathbf F_3$, the following are equivalent.

1. (7)$_b$ holds at all but finitely many type-U places.
2. (7)$_b$ holds at every good type-U place.
3. For every $g\in C$ with $|S(g)|\ge2$ and every $\varphi\in\mathrm{Gal}(\widetilde M_g/N_g)$ restricting to $g$, there are $j$ and $\pi$ such that every $\alpha_\iota/\alpha_{\pi\iota}$ lies in $\Delta_g$ and $(\alpha_\iota/\alpha_{\pi\iota})(\varphi)=\eta(g)^{j+ib}$ for all $\iota$.

Condition 3 is finite. It consists of one archimedean identity per pair of cosets, then the values of finitely many finite-order characters on finite abelian groups. The translating exponent $j$ may depend on $\varphi$, so on the place, but **only through a Frobenius in a finite extension**.

*Proof.* 2 ⇒ 1 is trivial.

3 ⇒ 2. Take a good type-U place $v$ and $\mathfrak P$ with Frobenius $g$. If $|S(g)|\le1$, use Lemma 2. Otherwise $\mathfrak p$ is unramified in $\widetilde M_g$, because the ratios are unramified there. Its Frobenius $\varphi$ restricts to $g$, every $\gamma\in\Delta_g$ has $\gamma(\mathfrak p)=\gamma(\varphi)$, and $\zeta_v=\eta(g)$. Now apply (8).

1 ⇒ 3. Fix $g$ and $\varphi$. Let $B$ be the set of places of $N_g$ of degree one over $F$, unramified in $\widetilde M_g$, with Frobenius $\varphi$. By Chebotarev, $B$ has density $1/[\widetilde M_g:N_g]$. Each $\mathfrak p\in B$ lies over a type-U place whose Frobenius at the place above $\mathfrak p$ is $g$. By 1 and Lemma 2, for all but finitely many $\mathfrak p\in B$ one of finitely many pairs $(j,\pi)$ satisfies (8). Some pair does so on a set of positive upper density. Every ratio in that pair takes values in $\mu_3$ there. By Lemma 3 it has finite order, so it lies in $\Delta_g$ and equals its value at $\varphi$ on all of $B$. Evaluating (8) at one such $\mathfrak p$ gives 3 at $\varphi$. ∎

**Totally real base.** If $F$ is totally real, so are $M$ and $E$: they come from a tower of cubic steps, and complex conjugation has trivial image in a 3-group. On $(E\otimes\mathbf R)^{\times,0}=\mathbf R_{>0}^r$, triviality on a finite-index subgroup of units makes the $|x_u|^{it_u}$ exponents constant. So every $\chi$ is a finite-order character times $|\cdot|^{it}$. Then $G_\circ=G$, and condition 3 is an Artin computation. *Genuinely* nonalgebraic monomial blocks need complex places. That is why the examples use $\mathbf Q(\sqrt{-3})$.

**Corollary A (distinct connected classes).** Suppose $G_\circ=\mathrm{Gal}(M/E)$.

* (IO) holds.
* If $E^\theta\ne E$ and $E^\theta\subset EK$, every good type-U place has **exactly one** split block. Then (7)$_b$ holds there for all $b$ and every $\chi$, and the multiplicity is $1+\#\{b\ne0\text{ passing the exceptional tests}\}$.
* In every other case, each $b\neq0$ fails at the type-U places of a fixed positive-density Frobenius class, outside a density-zero set. Then the multiplicity is **one**.

*Proof.* Now $\Delta_g$ contains only trivial ratios. So $\pi=\mathrm{id}$, and condition 3 asks $\eta(g)^{j+ib}=1$ for all $i\in S(g)$, which forces $b=0$ when $|S(g)|\ge2$.

* If $E^\theta=E$: $E\ne K$ by (IO), so some $g\in\mathrm{Gal}(M/E)$ moves $K$, and $S(g)=\{0,1,2\}$.
* If $E^\theta\ne E$: the $E_i$ are distinct. Some $g\in C$ fixes $E_0E_1$ iff $K\not\subset E_0E_1$. Since $E_0E_1/L$ is $C_3^2$ with four cubic subfields, $K\subset E_0E_1$ iff $E_1\subset E_0K$. Apply $\theta$ for the other pairs. If this holds, $M=EK$, and the four lines of $\mathrm{Gal}(M/L)\simeq C_3^2$ are $\mathrm{Gal}(M/K)$ and the $\mathrm{Gal}(M/E_i)$. So each $g\in C$ fixes exactly one $E_i$.

For (IO), distinct classes give $\chi^\gamma\neq\chi$. Over $M$, $\mathrm{BC}_K\sigma^{\theta^i}$ becomes the sum of the three $\psi^x$ in the $i$th block of cosets. Its cuspidality and the pairwise distinctness follow from distinct classes and isobaric uniqueness. ∎

## 5. Beyond monomiality: twist-related conjugates

Let $\sigma$ be unitary cuspidal on $\mathrm{GL}_3(\mathbf A_L)$ with

* **(B0)** $\sigma^\theta\simeq\sigma\otimes\xi$ for a unitary Hecke character $\xi$ of $L$;
* **(B1)** $\mathrm{BC}_{K/L}\sigma$ cuspidal with no nontrivial self-twist;
* **(B2)** a bound $|\alpha|\le Nw^{\vartheta}$ with $\vartheta<1/4$ for the Satake parameters at all unramified finite $w$.

(B1) gives $X_\sigma=1$. A self-twist $\beta$ would give $\beta_K=1$, so $\beta\in\langle\eta\rangle$. But $\sigma\simeq\sigma\otimes\eta$ would make $\sigma=\mathrm{AI}_{K/L}$ of something, and then $\mathrm{BC}_K\sigma$ would not be cuspidal.

Since $\sigma^{\theta^3}=\sigma$, $\xi^{1+\theta+\theta^2}\in X_\sigma=1$. The main source is $\sigma=\mathrm{BC}_{L/F}\pi_0\otimes\nu'$ with $\xi=\nu'^\theta/\nu'$. For (B2) take $\pi_0=\mathrm{Ad}\,\rho$ (Gelbart–Jacquet) with $\rho$ a non-dihedral cusp on $\mathrm{GL}_2$. Then $\vartheta\le7/32$ by Kim–Sarnak over $\mathbf Q$, or Blomer–Brumley over number fields.

At a good type-U place put $R=P_0=\sigma_{w_0}$ and $s_i=\prod_{k<i}\xi(\theta^kw_0)$. Then $P_i=s_iR$.

**Lemma 4 (dichotomy).**

1. If $s_i\in\mu_3$ for all $i$, then (7′)$_b$ holds iff either some $j$ gives $\{\zeta^{-ib}s_i\}=\zeta^j\{s_i\}$ (the *S-level*), or $R=\zeta R$.
2. In general, (7′)$_b$ implies $\operatorname{tr}R=0$ or $\bigl(\sum_i\zeta^{-ib}s_i\bigr)^3=\bigl(\sum_is_i\bigr)^3$.

*Proof.* For 1, split $R$ into $\mu_3$-cosets; multiplication by the $s_i$ preserves them. For a coset with counting function $m$ on $\mathbf F_3$, (7′) says $m*(n_b-\tau_jn)=0$ in $\mathbf Z[\mathbf F_3]$. Here $n$ and $n_b$ count $\{s_i\}$ and $\{\zeta^{-ib}s_i\}$, and $\tau_j$ is translation. The difference has augmentation zero, so it lies in the $\mathbf Q(\zeta)$-factor of $\mathbf Q[\mathbf F_3]$. There the product vanishes iff $\hat m(\zeta)=0$, meaning $m$ is constant, or the difference vanishes. Since $|R|=3$, some coset is non-constant unless $R=\zeta R$.

For 2, take traces and use $\prod_j(X-\zeta^jY)=X^3-Y^3$. ∎

**Lemma 5 (Rankin–Selberg with Hecke weights).** Assume (B1)–(B2). Let $\mathcal T$ be the set of places of $L$ of degree one over $F$, outside $S_0$. For every unitary Hecke character $\beta$ of $L$, as $s\to1^+$,
$$
 \sum_{w\in\mathcal T}|a_\sigma(w)|^2\beta(w)Nw^{-s}=[\beta=1]\log\tfrac1{s-1}+O(1).
$$
*Proof.* Use $\log L^S(s,\sigma\times\sigma^\vee\otimes\beta)$. This function has a simple pole iff $\sigma\otimes\beta\simeq\sigma$, iff $\beta=1$ (Jacquet–Shalika), and otherwise it is holomorphic and nonzero at $s=1$ (Shahidi). By (B2), the prime-power terms and the places of degree three over $F$ converge absolutely at $s=1$.

* Terms $k\ge2$ are $\le9Nw^{k(2\vartheta-1)}$ with $k(2\vartheta-1)<-1$.
* Places of degree three contribute $\sum_vq_v^{3(2\vartheta-1)}$, which converges.
* The removed factors are finite and nonzero.

∎

**Theorem B.** Assume (B0)–(B2), $\xi\notin\langle\eta\rangle$, and that $\xi$ is cubic or of infinite order. Then (IO) holds, and for $b\neq0$:

> (7)$_b$ holds at all but finitely many type-U places
> $\iff$ $\xi^3=1$ and $\xi^\theta=\xi\eta^{\pm1}$
> $\iff$ (7)$_b$ holds at every good type-U place.

*Proof of (IO).* $\mathrm{BC}_K\sigma^{\theta^i}$ are twists of $\mathrm{BC}_K\sigma$ by $\xi_K$, $\xi^\theta_K$ and $(\xi\xi^\theta)_K$. These are nontrivial unless the character lies in $\langle\eta\rangle$. For cubic $\xi$, $\xi\xi^\theta=\eta^k$ would make $\theta$ act on the $\mathbf F_3$-space $\langle\xi,\eta\rangle$ by $\xi\mapsto\xi^{-1}\eta^k$. That is impossible, since $(\theta-1)^3=\theta^3-1=0$ forces $\theta$ to be unipotent.

*Cubic case.* By unipotence, either $\xi^\theta\notin\langle\xi,\eta\rangle$ or $\xi^\theta=\xi\eta^{c}$. With $\xi(w_0)=\zeta^X$ and $\xi(w_1)=\zeta^Y$, the S-level is $\{0,X-b,X+Y-2b\}=j+\{0,X,X+Y\}$.

* If $c\ne0$, then $Y=X+c$ and the S-level holds for every $X$ (check (1c)). So (7)$_b$ holds at every good type-U place by Lemma 4.
* If $c=0$, the value $X=0$ fails. In the independent case, $X=Y=0$ fails.

In the failing cases, let $B$ be the set of $w\in\mathcal T$ where $(\eta,\xi,\xi^\theta)$ take such failing values. It is a Chebotarev set of density $1/|H|$, where $H=\langle\eta,\xi,\xi^\theta\rangle$. If (7)$_b$ held cofinitely, Lemma 4 would force $a_\sigma(w)=0$ on $B$ cofinitely. Writing $\mathbf 1_B$ as $|H|^{-1}\sum_{\beta\in H}\overline{\phi(\beta)}\beta$, Lemma 5 gives $\sum_B|a_\sigma|^2Nw^{-s}=|H|^{-1}\log\frac1{s-1}+O(1)$, which is unbounded. Contradiction.

*Infinite order.* Since $\xi^{1+\theta+\theta^2}=1$, $\xi$ generates a module over $\mathbf Z[\theta]/(1+\theta+\theta^2)\simeq\mathbf Z[\zeta_3]$. Its image modulo finite-order characters is a nonzero cyclic torsion-free module over a domain, hence of $\mathbf Z$-rank two. So $\xi^m(\xi^\theta)^n$ has finite order only for $m=n=0$.

Let $T$ be the closed subgroup of $\Omega=\mu_3\times S^1\times S^1$ annihilated by the characters $(a,m,n)$ with $\eta^a\xi^m(\xi^\theta)^n=1$. By independence, $T\supseteq1\times S^1\times S^1$. By Lemma 4 part 2, at type-U places (7)$_b$ forces $a_\sigma=0$ unless $(\eta,\xi,\xi^\theta)(w_0)$ lies in the zero set $Z$ of
$$
 h=(1+\zeta^{-b}x+\zeta^{-2b}xy)^3-(1+x+xy)^3 .
$$
For $\zeta\neq1$ the $x$-coefficient of $h$ is $3(\zeta^{-b}-1)\ne0$. So $Z$ is Haar-null in each torus slice. Choose a trigonometric polynomial $\Phi\ge0$ on $\Omega$ with $\Phi\ge1$ on $Z$ and $\int_T\Phi<\varepsilon$ (Urysohn, then Stone–Weierstrass).

Lemma 5 then gives two estimates. With the weight $(2-\eta-\bar\eta)/3$, the sum of $|a_\sigma|^2$ over type-U places is $\tfrac23\log\frac1{s-1}+O(1)$. On the other hand, under cofinite (7) it is at most $\int_T\Phi\cdot\log\frac1{s-1}+O(1)$. Taking $\varepsilon<2/3$ gives a contradiction. ∎

Theorem B covers both $\xi|_{C_F}=1$, where $\sigma$ is a twisted base change, and the nondescending case $\xi|_{C_F}\neq1$.

## 6. Examples over $F=\mathbf Q(\omega)$, $\omega=e^{2\pi i/3}$

**Common data.** Put $\alpha=\sqrt[3]{17}$, $L=F(\alpha)$, $\theta(\alpha)=\omega\alpha$ and $K=L(\sqrt[3]{233})$. Then $\eta$ is the Kummer character of 233. Put $\beta=6+\alpha$, so $N_{L/F}\beta=6^3+17=233$.

The primes $2,5,17,233$ are $\equiv2\bmod3$, hence inert in $F$. Since $17\equiv233\equiv-1\bmod9$, both are cubes in $\mathbf Q_3$, so $\sqrt{-3}$ splits in $K$. At an inert $q$, every element of $\mathbf F_q^\times$ is a cube in $\mathbf F_{q^2}$. Consequently:

* $D_v=1$ at inert $q\nmid17\cdot233$;
* at 17, 233 is a unit cube and $D_v=\mathrm{Gal}(K/F(\sqrt[3]{233}))\ne U$;
* at 233, 17 is a unit cube and $D_v=U$.

So $K/F$ is locally cyclic, and the knot has order 3, giving three sectors. The type-U places are $v=233$ and the split $\mathfrak q$ with $17$ a cube and $233$ a noncube modulo $\mathfrak q$.

**Lemma 7 (nonalgebraic $\chi$).** Let $E\supset L$ have degree 18, so it has nine complex places, and let $w_E=|\mu_E|$. For a complex place $u_0$ there is an **everywhere unramified** unitary $\chi$ with archimedean type
$$
 (z_{u_0}/|z_{u_0}|)^{w_E}\prod_u|z_u|_{\mathbf C}^{it_u}.
$$
For every such $\chi$, $t$ is nonconstant, so $\chi$ is not an algebraic character times $|\cdot|^s$.

*Proof.* The log-unit lattice has rank 8 and spans the trace-zero hyperplane. Solve for $t$ so that the type is trivial on a basis of units modulo torsion; $w_E$ kills torsion. The type is then trivial on $\mathcal O_E^\times$. On $E^\times E_\infty^\times\prod_u\mathcal O_u^\times$, define $\chi$ as the type on $E_\infty^\times$ and as 1 on the other two factors. This is consistent because the intersection is $\mathcal O_E^\times$. The subgroup has finite index (the class group), so $\chi$ extends.

If $t$ were constant, $\iota_0(\varepsilon^{w_E})>0$ for all units. Then the units would lie in the real subfield $E'$ under $\iota_0$. Unit rank 8 would force $E'$ to be totally real of degree 9 and $E=E'(\omega)$ to be CM. But then $L\subset E$ would be CM or totally real. It is neither: it is totally complex, and its cubic subfields are not totally real. ∎

The exponent pattern is nonzero only at $u_0$. Since $G$ acts simply transitively on the places of $M$, distinct cosets give distinct patterns. Hence $G_\circ=\mathrm{Gal}(M/E)$, and Corollary A applies.

**A (multiplicity 1).** $E=L(\sqrt[3]2)$ and $M=F(\alpha,\sqrt[3]{233},\sqrt[3]2)$. Here $E^\theta=E$. At type-U places where 2 is a cube, all three blocks split. By Corollary A, $b\ne0$ fails there outside a density-zero set. The check finds 420 of the 1290 type-U places with $p<60000$ of this kind.

**B (multiplicity 3).** Put $c=\beta^2\theta(\beta)$. Then $\theta(c)\beta^3=233c$ exactly, so $E=L(\sqrt[3]c)$ satisfies $E^\theta=L(\sqrt[3]{233c})\subset EK$ and $E^\theta\ne E$. Here $\mathrm{Gal}(EK/F)$ is Heisenberg. By Corollary A each good type-U place has exactly one split block; this is verified at all 1290 places $p<60000$, with split indices 448, 448 and 394.

$E/L$ is unramified outside $3\cdot233$ and $\chi$ is unramified everywhere. So the only exceptional type-U place is $v=233$. Above it lie $(\beta),(\theta\beta),(\theta^2\beta)$, with $v(c)=2,1,0$ and unit parts local cubes (check). Hence:

* at the two ramified places $E_u=L_w(\sqrt[3]{233})=K_w$, and $P_i=\mu_i\otimes(1\oplus\eta^*\oplus\eta^{*2})$ is $\eta^*$-stable;
* the third place splits.

So (7)$_b$ holds at 233 for every $b$, and **every surviving label occurs three times**.

**C (multiplicity 3, non-monomial).** Let $\rho_{\mathbf Q}$ be a level-one Maass cusp form, $\lambda=\tfrac14+r^2$ with $r\ne0$. It is not dihedral, since its conductor is 1. Put $\rho=\mathrm{BC}_{F/\mathbf Q}\rho_{\mathbf Q}$ and $\pi_0=\mathrm{Ad}\,\rho$. Take $\nu'$ to be the Kummer character of $\theta(\beta)^2$. Then $\nu'^\theta/\nu'=\xi$ is the Kummer character of $c$ or of $\theta(c)$, depending on the Artin convention; either works below. Put $\sigma=\mathrm{BC}_{L/F}\pi_0\otimes\nu'$.

* Cuspidality: $\mathrm{Ad}\,\rho_{\mathbf Q}$ is cuspidal because $\rho_{\mathbf Q}$ is not dihedral. It stays cuspidal over $F$, since a GL$_3$ cusp has no quadratic self-twist (central characters). It stays cuspidal over $L$ and $K$ by the next point.
* (B1): a self-twist of the self-dual $\mathrm{BC}_K\pi_0$ would make it $\mathrm{AI}(\chi')$ with $\chi'^{-1}\in\{\chi'^{\gamma^c}\}$, hence $\chi'^2=1$. But then its complex archimedean parameters would be trivial, whereas they contain $|z|_{\mathbf C}^{\pm2ir}$.
* (B2): $\vartheta\le7/32$.
* $\xi^\theta/\xi=\eta^{\pm1}$.

Theorem B therefore gives (7)$_b$ at every good type-U place. The check confirms the S-level directly from $\nu'$ at 1290 places.

The only exceptional type-U place is again 233: $\pi_0$ is unramified, and $\nu'$ ramifies only above $3\cdot233$. There the ratios $\xi_{w_i}=\eta^{*v_{w_i}(c)}$ lie in $\langle\eta^*\rangle$ with step $\pm1$. So the S-level holds for characters, and (7) holds. **Multiplicity 3.**

**C′ (multiplicity 1).** Same $\sigma$ data, but $\nu'$ is the Kummer character of $\theta(\gamma)/\theta^2(\gamma)$ with $\gamma=2+\alpha$ and $N\gamma=25$. Then $\xi'$ is the Kummer character of $25^{\pm1}$. It is $\theta$-invariant, and $\xi'\notin\langle\eta\rangle$ because it ramifies above 5. By Theorem B, $b\ne0$ fails.

Concretely, at type-U $\mathfrak q\mid p$ where 5 is a cube, (7) would require $\operatorname{tr}\mathrm{Ad}\,\rho_{\mathfrak q}=0$, i.e. $\lambda_\rho(p)^2=1$. Lemma 5 forbids this at all but finitely many such $p$.

## 7. What remains, and the next missing step

**Proved scope.** Theorem A covers all monomial blocks. Theorem B covers twist-related blocks with $\xi$ cubic or of infinite order. The examples of §6 have complete multiplicities.

**Finite-order $\xi$ of other orders** in Theorem B. Lemmas 4 part 2 and 5 still give a finite **necessary** condition: $h(\varphi)=0$ at every type-U Frobenius $\varphi$. The S-level at every $\varphi$ is **sufficient**. Between the two, $R$ may have an eigenvalue ratio in $\mu_{3N}\smallsetminus\mu_3$. Excluding that cofinitely on a Chebotarev set needs moments beyond Rankin–Selberg. For $\mathrm{Ad}\,\rho$ it is a condition $\alpha_p^{k}=1$ with $k$ beyond the reach of $\mathrm{Sym}^4$.

**General non-monomial σ**, with $\sigma^\theta\not\simeq\sigma\otimes\xi$ for every $\xi$:

1. *Necessary condition, proved.* If (7)$_b$ holds at $v$ with $b\neq0$, then the multiset $Q_v^{3}$ of cubes of the nine Satake parameters has a repeated value. Otherwise every admissible $\pi$ is the identity, and $\zeta^{j+ib}=1$ for all $i$ forces $b=0$.
2. *Second moments are blind, proved.* Put $D_b(v)=|\operatorname{tr}Q_b|^2-|\operatorname{tr}Q|^2$. It vanishes wherever (7)$_b$ holds. Yet for **every** $\sigma$ with (IO) and (B2),
$$
 \sum_{v\ \text{type }U}D_b(v)Nv^{-s}=\sum_{i\ne k,m}c_{ikm}\log L(s,\sigma_i\times\sigma_k^\vee\otimes\eta^m)+O(1)=O(1),
$$
because (IO) excludes $\sigma_i\simeq\sigma_k\otimes\eta^{-m}$. In this class the Rankin–Selberg pole data are only the diagonal. So the one consequence of (7) visible to $\mathrm{GL}_3\times\mathrm{GL}_3$ holds automatically. The trace factorization behind Lemma 4 part 2 exists only when the conjugates share a factor $R$.
3. **Next missing step.** For non-monomial $\sigma$ with conjugates not twist-related, show that $Q_v^{3}$ is multiplicity-free at infinitely many type-U places; that kills every $b\neq0$. Alternatively, produce a configuration where it is not. Established results give neither. The natural input would be analytic control at $s=1$ of $L(s,(\sigma_i\boxtimes\sigma_k)\times(\sigma_l\boxtimes\sigma_m)^\vee\otimes\beta)$, i.e. $\mathrm{GL}_3\times\mathrm{GL}_3$ functoriality, which we do not assume.

(B2) is used only to discard prime powers and places of degree three. Any form of Rudnick–Sarnak's Hypothesis H for $\sigma$ would serve. We do not claim H for $\mathrm{GL}_3$ over number fields.

## 8. Check and sources

Run `python3 -I check_rank_nine_analytic.py` in this directory. It uses only the standard library and takes about 11 s. It checks:

* inert cancellation exhaustively (28731 cases);
* the dichotomy of Lemma 4 part 1 exhaustively on $\mu_9$ with three generic labels (65772 cases);
* the $\mathbf F_3$ table for Theorem B (1c);
* Corollary A patterns and the Kummer models of $\mathrm{Gal}(M/L)$;
* the identities $\theta(c)\beta^3=233c$, $N\beta=233$ and $N\gamma=25$ in exact arithmetic;
* the local structure above 233;
* all 1290 type-U places with $p<60000$ for examples A, B, C and C′.

These are controls on formulas and examples, not proofs of the global inputs.

Sources:

* Cyclic induction and base change, at every place: Henniart, *Bull. SMF* 140 (2012), Thms 1–5; Arthur–Clozel III.
* Hecke $L$-functions, nonvanishing on $\operatorname{Re}s=1$, and Chebotarev: standard.
* Rankin–Selberg poles and nonvanishing: Jacquet–Shalika I; Shahidi 1980, as in biquadratic §7.
* Gelbart–Jacquet Thm 9.3.
* Kim, *JAMS* 16 (2003), Appendix 2 (Kim–Sarnak, $7/64$); Blomer–Brumley, *Ann. Math.* 174 (2011).
* Knot order: Frei–Loughran–Newton Thm 6.1.
