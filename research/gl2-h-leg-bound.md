# The $h$-leg bound for marked $\mathrm{GL}_2$ Frobenius separation: obstruction to forward depth and uniform evasion by reversed depth

This continues [the cup-free and shared-anchor analysis at `e425c08`](https://github.com/jawest/langlands-atg/blob/e425c0825af208be1524df587d92a65bf6ff9ea3/paper/gl2-cup-free.md) (§§5–7), keeping the exact conventions of `gl2-cup-free.md`, `gl2-eleven.md`, `gl2-leg-bound.md`, and `gl2-depth-factorial.md`: split $\mathrm{GL}_2$, integral coefficients $\mathcal{O} = \mathbf{Z}_p$, residue extension $k = \overline{\mathbf{F}}_p$, arithmetic transport $F_q(N) = qN$, standard minuscule central sheaf $J$, $X_n = J^{\star n}$, and modular regular projection $\Pi : \mathsf{P}_{\mathrm{Iw},\mathrm{Iw}} \to \mathsf{P}^0_{\mathrm{Iw},\mathrm{Iw}} \simeq \mathrm{Rep}(\mathbf{G}_m \times \mathbf{G}_a)$ (via [BRR, Theorem 5.4, Corollary 9.3, Proposition 9.4](https://arxiv.org/pdf/2005.05583v2) after reduction only; no integral BRR equivalence is used).

Let $g = p - 1$, $r = p^{k-1}$ for odd $p$ and $k \ge 1$; let $g = 2$, $r = 2^{k-2}$ for $p = 2$ and $k \ge 2$; and put $h = g r$. The shared-anchor construction of `gl2-cup-free.md` §7 gave **$h + 1$** standard legs ($7$ modulo $27$ at $p=3, k=2$; $9$ modulo $32$ at $p=2, k=4$).

**Main results.**
1. **The candidate $h$-leg obstruction is proved — and sharper than stated — for every forward-depth modification (Theorem 1).** Equivariance under the top divided-power translation operator $D_h$ (coefficient of $u^h$ in $v \mapsto v + u e$) forces $\mathbb{k}\, e^{\otimes h} \subseteq \Pi\bar f_0(\Pi\bar K_0)$ whenever $\Pi\bar f_0(x)$ has nonzero $v^{\otimes h}$-coordinate and $D_h$ kills $\Pi\bar P$. Worse, in any forward-depth Newton modification $\Lambda \subseteq X_h$ where $a_0 = p^m u_0$ enters at depth $m < d$ and $c_r$ is represented by $e^{\otimes h}$ at depth $d$, **$c_r = 0$ even with zero kernel correction or any smaller joint kernel correction**. For an arbitrary flat subobject $\Lambda \subseteq X_h$ with $p$-adic depth filtration $S_j = (L_j + p X_h)/p X_h$, $D_h$-equivariance forces the strict depth inequality $j_e < j_v$ whenever $v^{\otimes h}$ produces a $\mathbf{G}_a$-invariant class in $\mathrm{gr}^{j_v}(\Pi\bar\Lambda)$.
2. **The extra leg is NOT necessary: $h$ standard legs suffice uniformly at every coefficient prime $p$ and every separating order $k$ (Theorem 2).** In particular, **six standard legs** suffice uniformly modulo $27$ ($p=3, k=2$) and **eight standard legs** suffice uniformly modulo $32$ ($p=2, k=4$). The construction evades Theorem 1 by breaking its indispensable forward-ordering hypothesis: we reverse the Newton polynomials $\widetilde{P}_j(T) = \prod_{a=0}^{j-1}(T - Q^{r-a})$ and scale $f_0 = \mathrm{id}_{J^{\star h}}$ by $p^{s_r + 2}$, putting $e^{\otimes h}$ at shallower $p$-depth ($j_e = 1$) and leaving $v^{\otimes h}$ alone at the deepest level ($j_v = 2 s_r + 2$). All maps are actual integral morphisms in the perverse heart on $X_h = J^{\star h}$ using $g_{\mathrm{cup}} := (1 - \tau) \circ (N \star \mathrm{id}_J)$ (which we prove factors integrally through $\pi \star \pi : J^{\star 2} \twoheadrightarrow I^{\star 2}$ before projection), and linear independence of $c_0, \dots, c_r$ is proved by an exact presentation kernel count before projection.

---

## 1. Exact proof of the $h$-leg $D_h$-obstruction and its indispensable hypothesis

On $W = \Pi\bar J = k e \oplus k v$ with $N v = e, N e = 0$, the algebraic translation $g(u) \in \mathbf{G}_a$ acts by $e \mapsto e, v \mapsto v + u e$. On $W^{\otimes h} = \Pi\bar X_h$, write $g(u) = \sum_{d=0}^h u^d D_d$. Then $D_h(v^{\otimes h}) = e^{\otimes h}$ and $D_h(w) = 0$ for every basis word $w \neq v^{\otimes h}$. Since $\Pi$ lands in $\mathrm{Rep}(\mathbf{G}_m \times \mathbf{G}_a)$, every morphism $\phi : \bar A \to \bar B$ in $\mathsf{P}_{\mathrm{Iw},\mathrm{Iw}}$ commutes with $D_h$: $\Pi(\phi) \circ D_h^{\Pi\bar A} = D_h^{\Pi\bar B} \circ \Pi(\phi)$.

**Theorem 1 ($D_h$-obstruction and depth-ordering law on $h$ legs).**
1. *Forcing into $\Pi\bar f_0(\Pi\bar K_0)$:* Let $\pi_0 : V \twoheadrightarrow P$ be any epimorphism in $\mathsf{P}_{\mathrm{Iw},\mathrm{Iw}}$ (or flat integral epimorphism) with kernel $K_0$ such that $D_h^{\Pi\bar P} = 0$ (automatic for every length-$0$ point object $P$, where $\mathbf{G}_a$ acts trivially). Let $f_0 : V \to X_h$ be any morphism and $x \in \Pi\bar V$ any vector such that $\Pi\bar f_0(x) = \alpha v^{\otimes h} + (\text{words of } v\text{-degree} < h)$ with $\alpha \neq 0$. (In particular, if $\Pi\bar f_0(x)$ and $\Pi\bar f_r(x)$ are homogeneous in $v$-degree and differ in $v$-degree by $h$, they must lie in $k^\times v^{\otimes h}$ and $k^\times e^{\otimes h}$.) Then $y := D_h^{\Pi\bar V}(x) \in \ker(\Pi\bar\pi_0) = \Pi\bar K_0$ and
   $$e^{\otimes h} = \alpha^{-1} \Pi\bar f_0(y) \in \Pi\bar f_0(\Pi\bar K_0).$$
2. *Forward-depth collapse (independent of kernel correction):* Suppose $\Lambda \subseteq X_h$ is any flat subobject containing $p^d X_h$ and $\operatorname{im}(a_0)$ where $a_0 = p^m u_0 : V \to X_h$ with $m < d$, and suppose $\Pi\bar u_0(\Pi\bar V)$ contains a vector with nonzero $v^{\otimes h}$-coordinate $\alpha \neq 0$ (as happens for $u_0 = \sum_{i=0}^r f_i$ when only $f_0$ hits $v^{\otimes h}$). Then $e^{\otimes h} = \alpha^{-1}\Pi\bar u_0(D_h^{\Pi\bar V}(x)) \in \Pi\bar u_0(\Pi\bar V)$, and since $p^d u_0(V) = p^{d-m} a_0(V) \subseteq p\Lambda$,
   $$e^{\otimes h} \in \ker\!\bigl(\Pi\bar X_h \xrightarrow{\;\cdot p^d\;} \Pi\bar\Lambda\bigr).$$
   Thus any class $c_r : \bar P \to \bar\Lambda$ represented in the terminal summand $\Pi\bar X_h \xrightarrow{\cdot p^d} \Pi\bar\Lambda$ by a multiple of $e^{\otimes h}$ satisfies $\Pi c_r = 0$, hence $c_r = 0$ before projection. **Neither changing the source $V$, nor changing the point quotient $P$, nor shrinking or omitting the kernel correction can save $c_r$ while $m < d$.**
3. *General $p$-adic depth law:* Let $\Lambda \subseteq X_h$ be **any** flat subobject with $p^M X_h \subseteq \Lambda$. Put $L_j := \{z \in X_h : p^j z \in \Lambda\}$ and $S_j := (L_j + p X_h)/p X_h \subseteq \bar X_h$ ($0 \le j \le M$, $S_{-1} := 0$). Then the filtration $F^j\bar\Lambda := \operatorname{im}(\Lambda \cap p^j X_h \to \bar\Lambda)$ has exact associated graded $\mathrm{gr}^j(\bar\Lambda) \cong S_j / S_{j-1}$. Let $j_v$ be the least index where $\Pi S_{j_v}$ contains a vector with nonzero $v^{\otimes h}$-coordinate, and $j_e$ the least index with $e^{\otimes h} \in \Pi S_{j_e}$. Since $\Pi S_{j_v} \subseteq W^{\otimes h}$ is a $\mathbf{G}_a$-submodule, applying $D_h$ forces $j_e \le j_v$; if $v^{\otimes h}$ yields a $\mathbf{G}_a$-invariant coset in $\Pi S_{j_v}/\Pi S_{j_v-1}$, then $D_h$ maps it into $\Pi S_{j_v-1}$, forcing the **strict** inequality
   $$j_e \le j_v - 1 < j_v.$$

*Proof.* (1) By $\mathbf{G}_a$-equivariance of $\Pi\bar\pi_0$, $\Pi\bar\pi_0(D_h^{\Pi\bar V}(x)) = D_h^{\Pi\bar P}(\Pi\bar\pi_0(x)) = 0$, so $y := D_h^{\Pi\bar V}(x) \in \Pi\bar K_0$. By $\mathbf{G}_a$-equivariance of $\Pi\bar f_0$, $\Pi\bar f_0(y) = D_h^{W^{\otimes h}}(\Pi\bar f_0(x)) = \alpha e^{\otimes h}$. (2) Uses the same identity on $u_0$ (without even needing $D_h^{\Pi\bar P} = 0$) together with $p^d u_0 = p^{d-m} a_0 \in p\Lambda$; exactness of $\Pi$ detects zero maps on the length-$0$ simple $\bar P$. (3) By flatness of $X_h$, $F^j\Lambda = p^j L_j$ and $p^j x \in p^{j+1} L_{j+1} + p L_0$ ($x \in L_j$) iff $x \in L_{j-1} + (L_j \cap p X_h)$, giving $\mathrm{gr}^j(\bar\Lambda) \cong S_j / S_{j-1}$; applying $D_h$ to a witness in $\Pi S_{j_v}$ yields $e^{\otimes h} \in \Pi S_{j_v}$ (and $e^{\otimes h} \in \Pi S_{j_v - 1}$ if the coset is $\mathbf{G}_a$-invariant modulo $\Pi S_{j_v - 1}$). $\square$

**Which hypotheses are indispensable?**
- (1) needs only $\Pi\bar f_0(x)$ having nonzero $v^{\otimes h}$-coordinate and $D_h^{\Pi\bar P} = 0$.
- (2) needs only $m < d$ (putting $v^{\otimes h}$ at strictly shallower $p$-depth than $e^{\otimes h}$).
- (3) shows the **sole** obstruction on $h$ legs is the ordering $j_v \le j_e$: on $h+1$ legs (`gl2-cup-free.md` §7), the cup factor $(ve-ev)$ is killed by $D_1$, so $D_h((ve-ev)\otimes v^{\otimes(h-1)}) = 0$; on $h$ legs, $D_h(v^{\otimes h}) = e^{\otimes h} \neq 0$ forces **$e^{\otimes h}$ to live at strictly shallower $p$-depth than $v^{\otimes h}$**.

---

## 2. Uniform evasion on $h$ standard legs at every prime and order

**Theorem 2 (Uniform $h$-leg marked Frobenius separation).**
For every odd prime $p$ and $k \ge 1$ ($g = p-1, r = p^{k-1}, h = gr$), and for $p = 2$ and $k \ge 2$ ($g = 2, r = 2^{k-2}, h = 2r$), **$h$ standard legs suffice uniformly** in the enlarged marked model to separate every pair of prime-power cardinalities $(q, q')$ prime to $p$ with $v_p(q' - q) = k$. In particular:
- **$6$ standard legs** suffice uniformly modulo $27$ ($p = 3, k = 2$);
- **$8$ standard legs** suffice uniformly modulo $32$ ($p = 2, k = 4$).

The first marked modular point map $c_0 : \bar P \to \bar\Lambda$ does not lift to an integral point map into $\Lambda$.

### 2.1 Integral geometric building block $g_{\mathrm{cup}}$ and its exact factorization

Recall from `gl2-eleven.md` §1 and `gl2-leg-bound.md` (Geometric references) the integral maps on $J$ and $J^{\star 2}$ (valid over $\mathbf{Z}_p$ for every prime $p \ge 2$, including $p = 2$ without division by $2$):
- $N = m_J - 1 : J \to J$ of weight $1$ ($F_q(N) = qN$), factoring as $J \xrightarrow{\pi} I \xrightarrow{\iota_I} J$ where $I$ is the free rank-$1$ point subobject, $\pi$ is epic of weight $1$, $\iota_I$ has weight $0$, and $K_J := \ker(\pi)$ is flat.
- $1 - \tau : J^{\star 2} \to J^{\star 2}$ of weight $0$ (where $\tau$ is the corrected exchange), whose image is the free rank-$1$ determinant point line $Z \subset J^{\star 2}$ with projected image $v e - e v$.

**Lemma 2.1 (Integral kernel annihilation of $g_{\mathrm{cup}}$ and permutation invariance of $\pi^{\star h}$).**
1. The integral morphism $g_{\mathrm{cup}} := (1 - \tau) \circ (N \star \mathrm{id}_J) : J^{\star 2} \to J^{\star 2}$ (weight $1$, projected action $v\otimes v \mapsto e\otimes v - v\otimes e$ and $0$ on $v\otimes e, e\otimes v, e\otimes e$) kills $\ker(\pi \star \pi : J^{\star 2} \twoheadrightarrow I^{\star 2})$ **integrally before projection**, and factors uniquely as
   $$g_{\mathrm{cup}} = \delta_{\mathrm{cup}} \circ (\pi \star \pi), \qquad \delta_{\mathrm{cup}} : I^{\star 2} \xrightarrow{\;\sim\;} Z \hookrightarrow J^{\star 2},$$
   with $F_q(\delta_{\mathrm{cup}}) = q^{-1}\delta_{\mathrm{cup}}$ (a unit scalar).
2. Integrally before projection, $(\pi \star \pi) \circ \tau = \pi \star \pi$ on $J^{\star 2}$; hence $\pi^{\star h} \circ \sigma = \pi^{\star h}$ on $J^{\star h}$ for every permutation $\sigma$ built from corrected exchanges.

*Proof.* (1) Write $g_{\mathrm{cup}} = \psi \circ (\pi \star \mathrm{id}_J)$ where $\psi := (1 - \tau) \circ (\iota_I \star \mathrm{id}_J) : I \star J \to Z \hookrightarrow J^{\star 2}$. Since $I$ is a point object, convolution with $I$ is exact (translation), so $\ker(\mathrm{id}_I \star \pi : I \star J \twoheadrightarrow I \star I) = I \star K_J$. We prove $\operatorname{Hom}(I \star K_J, Z) = 0$ integrally.
First, by [BRR, Theorem 4.8 and eq. (4.7)], $\bar J = \mathcal{Z}(W)$ sits in a Wakimoto short exact sequence $0 \to \Delta^{\mathrm{Iw}}_{\mathsf{t}(0,1)} \to \bar J \to \nabla^{\mathrm{Iw}}_{\mathsf{t}(1,0)} \to 0$. By [BRR, Lemma 4.5], $\nabla^{\mathrm{Iw}}_{\mathsf{t}(1,0)}$ has simple top $\mathrm{IC}_\omega = \bar I$ and kernel $\mathrm{IC}_{\mathsf{t}(1,0)}$ (length $1$), while $\Delta^{\mathrm{Iw}}_{\mathsf{t}(0,1)} = j_{\mathsf{t}(0,1)!}\underline{k}[1]$ satisfies $\operatorname{Hom}(\Delta^{\mathrm{Iw}}_{\mathsf{t}(0,1)}, \mathrm{IC}_\omega) = \operatorname{Hom}(\underline{k}[1], j_{\mathsf{t}(0,1)}^! i_{\omega*}\underline{k}) = 0$. Hence $\bar\pi : \bar J \twoheadrightarrow \bar I$ kills $\Delta^{\mathrm{Iw}}_{\mathsf{t}(0,1)}$ and factors through $\nabla^{\mathrm{Iw}}_{\mathsf{t}(1,0)} \twoheadrightarrow \bar I$, giving an exact sequence
$$0 \longrightarrow \Delta^{\mathrm{Iw}}_{\mathsf{t}(0,1)} \longrightarrow \bar K_J \longrightarrow \mathrm{IC}_{\mathsf{t}(1,0)} \longrightarrow 0.$$
Applying $\operatorname{Hom}(-, \bar I)$ shows $\operatorname{Hom}(\bar K_J, \bar I) = 0$ (since $\operatorname{Hom}(\mathrm{IC}_{\mathsf{t}(1,0)}, \bar I) = 0$ and $\operatorname{Hom}(\Delta^{\mathrm{Iw}}_{\mathsf{t}(0,1)}, \bar I) = 0$). Translating by the point object $\bar I$ yields $\operatorname{Hom}(\bar I \star \bar K_J, \bar Z) = 0$.
Now let $\phi : I \star K_J \to Z$ be any integral morphism. Since $Z$ is a free rank-$1$ point object, any nonzero subobject of $Z$ has the form $p^a Z$ ($a \ge 0$). If $\phi \neq 0$, then $p^{-a}\phi : I \star K_J \twoheadrightarrow Z$ is epic, so by right-exactness of reduction its reduction $\bar I \star \bar K_J \twoheadrightarrow \bar Z$ is nonzero, contradicting $\operatorname{Hom}(\bar I \star \bar K_J, \bar Z) = 0$. Thus $\psi|_{I \star K_J} = 0$ integrally, so $g_{\mathrm{cup}} = \delta_{\mathrm{cup}} \circ (\pi \star \pi)$ for a unique $\delta_{\mathrm{cup}} : I^{\star 2} \to Z \hookrightarrow J^{\star 2}$. Since $F_q(g_{\mathrm{cup}}) = q g_{\mathrm{cup}}$, $F_q(\pi \star \pi) = q^2(\pi \star \pi)$, and $\pi \star \pi$ is epic, we get $F_q(\delta_{\mathrm{cup}}) = q^{-1}\delta_{\mathrm{cup}}$.
(2) The composite $(\pi \star \pi) \circ (1 - \tau) : J^{\star 2} \to I^{\star 2}$ factors through $Z \hookrightarrow J^{\star 2}$. On the rank-$1$ point object $Z$, $\Pi(\overline{\pi \star \pi})(ve - ev) = 0$, so $(\pi \star \pi)|_Z = 0$ integrally by flatness of $I^{\star 2}$ and exactness of $\Pi$ on point simples. $\square$

### 2.2 The $r + 1$ integral maps on $X_h = J^{\star h}$ and their pivot independence

Take source $V = X_h = J^{\star h}$ (zero determinant cups in the source!), target $X_h = J^{\star h}$, and point quotient $\pi_0 := \pi^{\star h} : V \twoheadrightarrow R := I^{\star h}$ with flat Weil-stable kernel $K_0 := \ker(\pi_0)$ and rank-$1$ quotient point object $P := V / K_0$ carrying the quotient Weil arrow. Label the $h$ legs $0, 1, \dots, h - 1$, and define $r + 1$ actual integral geometric maps $f_0, f_1, \dots, f_r : V \to X_h$ of weights $0, g, 2g, \dots, gr = h$:
- $f_0 := \mathrm{id}_{J^{\star h}}$ (weight $0$).
- $f_r := N^{\star h}$ (weight $h$; kills $K_0$ integrally, with $\Pi\bar f_r(v^{\otimes h}) = e^{\otimes h}$).
- For $1 \le i \le r - 1$ (note $g i - 1 \ge 1$ and $h - g i - 1 \ge g - 1 \ge 1$): place $g_{\mathrm{cup}}$ on the shared-anchor pair $(0, i)$, place $N$ on the $g i - 1$ positions $\{1, \dots, i-1\} \cup \{i+1, \dots, i + (g-1)i\}$ (note $i + (g-1)i = g i \le h - g \le h - 2 < h$), and place $\mathrm{id}_J$ on the remaining $h - g i - 1$ free positions, conjugated by the corresponding corrected-exchange permutation $\sigma_i$.

By Lemma 2.1, each $f_i$ ($1 \le i \le r - 1$) factors integrally as $f_i = d_i \circ b_i$ through $V_i := I^{\star (gi+1)} \star J^{\star (h-gi-1)}$, where $b_i = (\pi^{\star (gi+1)} \star \mathrm{id}_J^{\star (h-gi-1)}) \circ \sigma_i$, $d_i = \sigma_i^{-1} \circ (\delta_{\mathrm{cup}} \star \iota_I^{\star (gi-1)} \star \mathrm{id}_J^{\star (h-gi-1)})$ (a convolution of point maps with $\mathrm{id}_J$ on the free legs, of weight $-1$, hence $\operatorname{im}(d_i|_{K_i})$ is individually $F_q$-stable!), and $\pi_i : V_i \twoheadrightarrow R$ applies $\pi$ on the $h - g i - 1$ free legs. By Lemma 2.1(2), $\pi_i \circ b_i = \pi^{\star h} \circ \sigma_i = \pi_0$, so $b_i(K_0) \subseteq K_i := \ker(\pi_i)$, $K_i$ is flat, and $\dim \Pi\bar K_i = 2^{h - gi - 1} - 1$. Put $d_K := \sum_{i=1}^{r-1} (2^{h - gi - 1} - 1)$.

**Shared-anchor pivot independence inside $\Pi\bar K_0 \subset W^{\otimes h}$:** Every column of $f_i$ ($1 \le i \le r-1$) has the form $(e_0 v_i - v_0 e_i) \otimes e^{\otimes (gi-1)}_{\text{fixed}} \otimes w_{\text{free}}$ for a word $w_{\text{free}}$ on the $h - g i - 1$ free legs. Its pivot word with $e$ at anchor $0$ and $v$ at partner $i$ has unit coefficient $+1$, has $e$ at anchor $0$ and at every earlier partner $1, \dots, i - 1$, and is uniquely determined within group $i$ by $w_{\text{free}}$. Every word in an earlier group $1 \le i' < i$ has $v$ at either $0$ or $i'$, so cannot hit this pivot; and $\Pi\bar f_r(v^{\otimes h}) = e^{\otimes h}$ is absent from all groups $i < r$. Hence all $d_K + r$ vectors
$$\Bigl\{\Pi\bar d_i(\Pi\bar K_i) : 1 \le i \le r - 1\Bigr\} \;\cup\; \Bigl\{\Pi\bar f_i(v^{\otimes h}) : 1 \le i \le r\Bigr\}$$
are **linearly independent** over $k$ inside $\Pi\bar K_0 = \operatorname{span}\{w \neq v^{\otimes h}\}$.

### 2.3 Reversed-depth integral modification, survival before projection, and transport

Choose $b$ as in `gl2-cup-free.md` §5 ($b \mid (p+1)$ with $v_p(b^{p-1}-1)=1$ for odd $p$; $b = 3$ for $p = 2$), set $Q = b^g$, $B f_i = Q^i f_i$, and $s_j = \sum_{d=1}^j v_p(Q^d - 1)$ (so $s_0 = 0 < s_1 < \dots < s_r$). Define the **reversed** Newton polynomials
$$\widetilde{P}_j(T) := \prod_{a=0}^{j-1}(T - Q^{r-a}) \qquad (0 \le j \le r).$$
By the depth-factorial valuation estimate (`gl2-depth-factorial.md`), $v_p(\widetilde{P}_j(Q^i)) \ge s_j$ for all $i, j$, with exact equality $v_p(\widetilde{P}_j(Q^{r-j})) = s_j$ and $\widetilde{P}_j(Q^i) = 0$ for $i > r - j$. Set
$$a_0 := p \sum_{i=1}^{r} f_i \;+\; p^{s_r + 2} f_0, \qquad a_j := \widetilde{P}_j(B) a_0 = p^{1+s_j} \widetilde{u}_j + p^{s_r + 2}\widetilde{P}_j(1) f_0 \quad (0 \le j \le r),$$
where $\widetilde{u}_j := \sum_{i=1}^{r-j} (\widetilde{P}_j(Q^i)/p^{s_j}) f_i$ has unit pivot on $f_{r-j}$ (for $j < r$) and $\widetilde{u}_r = 0$, so $a_r = u \cdot p^{2s_r + 2} f_0$ ($u \in \mathbf{Z}_p^\times$). Define in the integral perverse heart:
$$\Lambda := p^{2 s_r + 2} X_h \;+\; \operatorname{im}\bigl(p^{s_r + 1}\mathrm{id}|_{K_0}\bigr) \;+\; \sum_{i=1}^{r-1} \operatorname{im}\bigl(d_i|_{K_i}\bigr) \;+\; \sum_{j=0}^{r-1} \operatorname{im}(a_j) \;\subseteq\; X_h.$$
*(Depth-saving remark: since $K_r = 0$, replacing $a_0$ by $f_r + p\sum_{i=1}^{r-1} f_i + p^{s_r+1} f_0$ and $p^{s_r+1}\mathrm{id}|_{K_0}$ by $p^{s_r}\mathrm{id}|_{K_0}$ lowers the ambient depth by one to $p^{2s_r + 1} X_h$ — giving $3^9$ at $p=3, k=2$ and $2^{31}$ at $p=2, k=4$. The proof below uses the uniform choice $M = 2s_r+2$ with no case split.)*

- **Flatness and $F_q$-stability for every $p \nmid q$:** $\Lambda$ is flat as a subobject of $X_h$ and is obtained by successive elementary inverse images $\Lambda + p^l X_h$ ($0 \le l \le 2s_r + 2$). On $\operatorname{span}_{\mathbf{Z}_p}(a_0, \dots, a_r)$, $B a_j = Q^{r-j} a_j + a_{j+1}$ ($a_{r+1} := 0$) is lower-triangular with unit diagonal entries in $\langle Q \rangle^{\mathrm{cl}}$, and $a_r \in p^{2s_r+2} X_h \subseteq \Lambda$. Every $q^g$ lies in $\langle Q \rangle^{\mathrm{cl}}$, so $F_q = B^{\theta(q)}$ preserves $\operatorname{span}_{\mathbf{Z}_p}(a_0, \dots, a_r)$, while $p^{2s_r+2} X_h$, $p^{s_r+1}\mathrm{id}|_{K_0}$ (weight $0$), and $d_i|_{K_i}$ (weight $-1$) are individually $F_q$-stable.
- **Exact descent to $\bar P$:** For $0 \le j \le r$, $a_j(K_0) \subseteq p\sum_{i=1}^{r-1} d_i(K_i) + p(p^{s_r+1} K_0) \subseteq p\Lambda$ (using $f_r|_{K_0} = 0$, $b_i(K_0) \subseteq K_i$, and $v_p(\widetilde{P}_j(1)) \ge 0$). Thus every $\bar a_j$ descends to an actual geometric point map $c_j : \bar P \to \bar\Lambda$.
- **Exact presentation kernel count and independence before projection:** Consider the epimorphism
  $$E : \Pi\bar K_0 \;\oplus\; \Bigl(\bigoplus_{i=1}^{r-1} \Pi\bar K_i\Bigr) \;\oplus\; (\Pi\bar V)^r \;\oplus\; \Pi\bar X_h \;\twoheadrightarrow\; \Pi\bar\Lambda$$
  given by $p^{s_r+1}\mathrm{id}|_{K_0}$, $d_i|_{K_i}$ ($1 \le i \le r-1$), $a_0, \dots, a_{r-1}$, and $p^{2s_r+2}\mathrm{id}$. By flatness and exactness of $\Pi$ on the elementary inverse-image steps, $\dim\Pi\bar\Lambda = \dim\Pi\bar X_h = 2^h$, so
  $$\dim\ker(E) = (2^h - 1) + d_K + r\cdot 2^h + 2^h - 2^h = r(2^h - 1) + (2^h - 1) + d_K + r.$$
  We exhibit exactly this many independent relations in $\ker(E)$:
  1. $r(2^h - 1)$ dimensions in $(\Pi\bar V)^r$, from $a_j(K_0) \subseteq p\Lambda$ ($0 \le j < r$).
  2. $2^h - 1$ dimensions in $\Pi\bar X_h$, namely $\Pi\bar K_0 \subset \Pi\bar X_h$, since $p^{2s_r+2} K_0 = p^{s_r+1}(p^{s_r+1} K_0) \subseteq p\Lambda$.
  3. $d_K$ dimensions in the first summand $\Pi\bar K_0$, namely $\sum_{i=1}^{r-1}\Pi\bar d_i(\Pi\bar K_i)$, since $p^{s_r+1} d_i(K_i) \subseteq p\Lambda$.
  4. $r$ further dimensions in $\Pi\bar K_0 \oplus \Pi\bar X_h$: for each $0 \le j \le r - 1$, $s_r - s_j \ge 1$, so $p^{s_r - s_j} a_j(v^{\otimes h}) \in p\Lambda$ yields
     $$p^{s_r+1} \widetilde{u}_j(v^{\otimes h}) + p^{2s_r+2}\cdot c_j'\, v^{\otimes h} \in p\Lambda, \qquad c_j' := \frac{\widetilde{P}_j(1)}{p^{s_j}} \in \mathbf{Z}_p,$$
     giving the $r$ kernel vectors $\bigl(\Pi\bar{\widetilde{u}}_j(v^{\otimes h})_{\text{in }\Pi\bar K_0},\; \overline{c_j'}\, v^{\otimes h}_{\text{in }\Pi\bar X_h}\bigr) \in \ker(E)$. By unit-triangularity of $\widetilde{u}_j$ in $f_r, \dots, f_1$ and the shared-anchor pivot independence above, the $r$ components $\Pi\bar{\widetilde{u}}_j(v^{\otimes h})$ are linearly independent modulo $\sum_{i=1}^{r-1}\Pi\bar d_i(\Pi\bar K_i)$ inside $\Pi\bar K_0$.
  These sum to $\dim\ker(E)$ and exhaust $\ker(E)$. Consequently:
  - $c_0, \dots, c_{r-1}$ survive independently in the $r$ middle quotient lines $(\Pi\bar V / \Pi\bar K_0)^r$;
  - $c_r = \overline{a_r}$ is represented by $\bar u \cdot v^{\otimes h}$ in the last summand $\Pi\bar X_h$, which cannot lie in $\ker(E)$ because no nontrivial combination of the $r$ vectors in (4) vanishes in $\Pi\bar K_0 / \sum_{i=1}^{r-1}\Pi\bar d_i(\Pi\bar K_i)$.
  Hence $c_0, \dots, c_r$ are linearly independent in $\Pi\bar\Lambda$, and therefore already in $\operatorname{Hom}(\bar P, \bar\Lambda)$ before projection.
- **Uniform separation and nonliftability:** On $(c_0, \dots, c_r)$, $F_q$ acts by $(1 + D)^{\theta(q)}$ with $D c_j = c_{j+1}$, $D c_r = 0$, and $Q^{\theta(q)} = q^g$. For any $q, q'$ prime to $p$ with $v_p(q' - q) = k$, $v_p(\theta(q') - \theta(q)) = v_p(r)$ (using $v_2(q'^2 - q^2) = k + 1$ and $v_2(8) = 3$ at $p = 2$), so $(F_{q'} - F_q) c_0 = \bar u'\, c_r \neq 0$.
  For nonliftability: integral point maps $P \to X_h$ have relative ballot weights $\{h/2, h/2 + 1, \dots, h\}$. At odd $p$, each residue class mod $g = p - 1$ occurs at most $\lfloor r/2 \rfloor + 1 \le r$ times, so $(F_b^{p-1} - 1)^r$ kills all reduced integral point maps into $\Lambda \subseteq X_h$ while sending $c_0 \mapsto c_r \neq 0$. At $p = 2$, $h = 2r < 4r$ violates the sharp integral point-lattice lower bound of `gl2-leg-bound.md` §2 on the pair $(5, 5^{1+r})$, which $c_0$ separates. $\square$

---

## 3. Explicit benchmarks and runnable exact check

| Case $(p, k)$ | Legs $h$ | $r$ | $s_r$ | Depth $M$ ($2s_r+2$ / $2s_r+1$) | $d_K$ | $\dim\ker(E)$ | $\operatorname{rank}(c_0,\dots,c_r)$ | Pairs mod $p^{k+1}$ separated |
|---|---:|---:|---:|---|---:|---:|---:|---:|
| $(3, 1)$ | **2** | 1 | 1 | $4$ / $3$ | 0 | 7 | 2 | all 6 / 6 |
| $(3, 2)$ | **6** | 3 | 4 | $10$ / $9$ | 8 | 263 | 4 | all 18 / 18 |
| $(2, 2)$ | **2** | 1 | 3 | $8$ / $7$ | 0 | 7 | 2 | all 2 / 2 |
| $(2, 3)$ | **4** | 2 | 7 | $16$ / $15$ | 1 | 48 | 3 | all 4 / 4 |
| $(2, 4)$ | **8** | 4 | 15 | $32$ / $31$ | 39 | 1318 | 5 | all 8 / 8 |
| $(5, 1)$ | **4** | 1 | 1 | $4$ / $3$ | 0 | 31 | 2 | all 40 / 40 |

Run the exact standard-library replay with assertions enabled:
```bash
python3 checks/gl2_h_leg_bound.py
```
It verifies the forward-depth $D_h$-obstruction ($c_r = 0$ even with zero kernel correction at $h = 6, 8$), the full $2^h$-dimensional $p$-adic lattice, $F_q$-stability at generators of $\mathbf{Z}_p^\times$, exact descent, exact presentation kernel count, exact transport $(F_b - 1) c_j = c_{j+1}$, every unit residue pair modulo $p^{k+1}$ for all six rows above (plus the $M = 2s_r + 1$ variant at $h=6$ and $h=8$), and the combinatorial pivot + reversed Newton checks at $(3, 3)$ ($h = 18$) and $(5, 2)$ ($h = 20$).

---

## 4. What remains open

1. **Lower bound below $h$ legs ($n < h$).** For modifications generated by integral eigenmaps into $X_n$ ($n < h$) with standard weights in an interval of length $n < h$, each residue class modulo $g$ has at most $r$ distinct weights, so the parity/character-splitting polynomial argument (`gl2-leg-bound.md` §2 at $p = 2$, and direct $D(\zeta_{p-1})$-splitting at odd $p$) kills $(F_b^g - 1)^r$ modulo $p$. Whether an unrestricted modification on $n < h$ legs (outside the integral-eigenmap class, e.g. using torsion-only or non-standard Weil arrows) can separate uniformly remains open.
2. **Minimal $p$-adic depth on $h$ legs.** Reversed depth achieves $h$ legs at ambient depth $2 s_r + 1$ (e.g. $3^9$ at $p=3,k=2$ and $2^{31}$ at $p=2,k=4$), compared with $s_r + 1$ ($3^5$ and $2^{16}$) on $h + 1$ legs. The sharp minimum depth on $h$ legs (between $s_r + 1$ and $2 s_r + 1$) is open.
3. **Unmarked conjugacy separation.** As in `gl2-cup-free.md`, the marked operators $F_{q'}$ and $F_q$ have the same Jordan type on $\operatorname{span}(c_0, \dots, c_r)$.
