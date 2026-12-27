# Independent Audit — Addition of Equivariant Maps in Arithmetic Tensor Geometry

**Source repository:** `https://github.com/jawest/langlands-atg`  
**Commit read:** `ca36e99ee2ffb6e494ff3ea26068cdbb59c7f0d4` (`ca36e99`, 2026-12-27T12:52:29Z)  
**Files read:** `README.md`, `Symmetric-powers-ATG.md` (mathematical source of record), `Langlands-with-ATG.md`, `Langlands-100.md`.  
**External sources checked directly:** T. Eto, *The Integers We Thought We Knew* (`arXiv:2612.39031`, full TeX source and PDF); I. Mirković and K. Vilonen, *Geometric Langlands duality and representations of algebraic groups over commutative rings* (`arXiv:math/0401222`, TeX source); `jawest/tor-lifting` (`paper/tor-lifting.tex` and `paper/tor-lifting.pdf`).

---

## 1. What Was Verified

All main theorems, lemmas, and numerical bounds in `Symmetric-powers-ATG.md` were audited line by line and checked independently by symbolic and numerical computation (SymPy/Python):

1. **Axiomatic grounding against Eto (`arXiv:2612.39031`).**
   - Confirmed Eto's exact flat axioms (Definition 3.1: `(zero)`, `(mono)`, `(mul)`, `(push)`, `(add)`, `(const)`, and Euclidean wire normalization $d_F(p,q)=|p-q|$) and preflat axioms (Definition 3.2: without `(add)`).
   - Confirmed exact theorem references used in the paper: Theorem 3.4 (mean-width law, valid for all preflats), Theorem 3.5 (flats among preflats / direct-sum soft-max law), Theorem 3.9 (spectral core), Theorem 3.13 (two-point formula), Definition 4.4 (modular flats), Theorems 7.6–7.7 (diagonal EPR pairs and square upper bound), Theorem 7.11 (exact modular square theorem), Problem 7.13 and Remark 7.14 (two-point bound and $W_Q$), and Appendix C Remarks C.12, C.14, C.15.
   - Confirmed the zero-map convention: flats set $F(0;y)=0$ while $R_y(T)=\exp(F(T;y)/w)$ sets $R_y(0)=0$, so requiring $A,B,A+B\ne 0$ in $C(W,F)$ is necessary and well-posed.

2. **Standard representation ($m=1$), symmetric square ($m=2$), and tensor powers ($V^{\otimes n}$).**
   - Verified the Plücker identity $z=x-y$, the polynomial–operator correspondence $Q_I=x^m$, $Q_s=y^m$, $Q_{D_m}=\pm z^m$, and the exact determinants $-v^3(v+2u)$, $-u^3(u+2v)$ for $m=1$, giving $C_1(F)=(4-2\sqrt{2})\log 2$ for every flat.
   - Verified $D=H+J-2Q$, the four-edge wire plus vertex-multiplication restriction proving $F(Q)\le w\log 4$, and $M_2\le\max\{L_2+C,w\log 4\}+C \implies C_2(F)\ge 4\log 3-2\sqrt{2}\log 4=0.47341658\ldots$ (strictly smaller than $(M_2-L_2)/2=0.64355217\ldots$).
   - Verified the reducible witness $A=P_1\otimes P_2$, $B=P_2\otimes P_1$ giving $C(W,F)=w\log 2=2\sqrt{2}\log 2$ for every reducible $W=U_1\oplus U_2$, in particular $V^{\otimes n}$ ($n\ge 2$).

3. **§3 tight-support entropy proof (critical audit target).**
   - **No logical gap found.** Every step was verified in full detail:
     - Rational density of $P'\in\mathcal{P}\cap\Q^S$ holds because the feasible marginal polytope $\mathcal{P}$ has rational defining constraints.
     - Strong subadditivity plus tightness gives $p_x+p_y\ge H_0+h$ across all four minimizing pair combinations.
     - Choosing strictly positive $u,v>0$ with $u-v=e_y-e_x$ and $u+v\ge 2t$ guarantees $\Theta=t+(u+v)/2>0$ (even if $H_*=h$), so $\log p=n(\Theta+2\eta)+O(1)\to\infty$ and $p>\max(3,2K^2)$ preserves $\rk_{\F_p}(M)=\rk_\Q(M)$ for all large $n$.
     - **Arbitrary-joint-type competitor count:** Verified that every competitor $e'$ obeys the one-leg type restrictions on the first $n$ positions, so its empirical joint type $Q$ lies in $\mathcal{P}$ and satisfies $H(Q)\le H_*$, with at most $(n+1)^{|S|}=e^{o(n)}$ types $Q$. In the rank-$2$ bound this gives $\exp(n(H_*-h+u+v)+o(n))=\exp(2n\Theta+o(n))$. In the rank-$1$ bound, all four support classes of the spanning vector $v$ ($\supp(v)$ an edge of matching $x$, an edge of matching $y$, a diagonal, or $|\supp(v)|=3$) were checked exhaustively: in the matching-$x$ case the fixed complementary pair $(w_k,w_l)$ forces $Q_{kl}=P'_{kl}$ (of the *target*), bounding completions by $\exp(n(H_*-p_x))$ while killing all choices in matching $y$; in the diagonal and $|\supp(v)|=3$ cases both auxiliary groups are uniquely fixed.
     - **Behrend-type set and hashing:** Verified no wraparound ($b_1+b_2+b_3,3b_4<p/4<p$) and no base-$3q$ carries ($3(q-1)<3q$), size $|B|=p\exp(-O(\sqrt{\log p}))$, so $\log(|B|/p^3)=-2\log p-O(\sqrt{n})$, and exact conditional uniformity of $r$ given target survival.
     - **Exact cancellation of auxiliary costs:** Verified that the projected tensor is literally $\bigoplus_{e\in\mathcal{I}}\widetilde{T}_e \cong \langle M_n\rangle \otimes \bigotimes_{s\in S} T_s^{\otimes nP'(s)}$, giving $nF(T)+nw(u+v)+O(1)\ge nw(h+u+v-5\eta)+n\sum_s P'(s)F(T_s)+o(n)$, where $nw(u+v)$ cancels identically.
     - **Schur's lemma step (§3.5):** Verified that rescaling the rational weight basis to an $\SU(2)$-orthonormal weight basis over $\C$ preserves the support $S$ and yields a distribution $P_{\mathrm{unit}}(s)=|\widehat{T}_s|^2/Z$ with uniform one-leg marginals $(1/d,\dots,1/d)$.

4. **§§4–5 general symmetric-power bounds and Table 1.**
   - Verified the tree bound $B_d(r)$ symbolically (with explicit internal coordinates $p_1=(-t/\sqrt{2},-t/\sqrt{2})$, $p_2=(t/\sqrt{2},t/\sqrt{2})$, avoiding any rotational-symmetry assumption).
   - Verified the combinatorial expansion of $\langle v_1^jv_3^j,v_2^jv_4^j\rangle_{2j}$ giving $\binom{j}{i}^2$ up to $(j!)^2/(2j)!$ and verified exact $13|24$ flattening rank $2j+1$ over $\Q$ for all $1\le m\le 6$, $0\le j\le m/2$ in SymPy.
   - Verified concavity of $u\mapsto\sqrt{2}(u+\sqrt{4-u^2})$, $b_0>4a_0>0$, the midpoint Kraft bound for all even and odd $d\ge 2$ (checked explicitly for $d=2,\dots,49$), and every entry of Table 1 by both greedy merge and exact Kraft-sum verification.

5. **§7 alternating witness and non-congruence obstruction.**
   - Verified $F(U_3)-w\log 3\ge 0.36693994\ldots$ and the general even/odd $d$ recursion $g_d\ge\gamma/(d-1)$ ($d$ even), $\gamma/d$ ($d$ odd, $d\ge 3$).
   - Verified the Hamming-distance determinant vanishing and mod-$p$ non-congruence proof for $T=uI+vs$ ($d\ge 3$, $n\ge 1$).

---

## 2. Subtle Points, Sharpenings, and Gaps Isolated

No mathematical error or gap was found in the proved statements of `Symmetric-powers-ATG.md`. Five subtle points were tightened in the paper draft:

1. **Preflat versus flat scope.** Because the isolated direct sum in §3.4 is isomorphic to $\langle M_n\rangle\otimes\bigotimes_{s}T_s^{\otimes nP'(s)}$, Lemma 3.1 and therefore the sharp individual range $w\log d\le F(T)\le 4\log d$ (as well as the tree bound, basis upper bounds, alternating-map lower bounds, and coordinate-line lower bounds) hold for every **preflat**, without using `(add)`. The draft states the exact hypothesis (preflat vs flat vs modular flat) on every result.
2. **No rotational or reflectional symmetry assumed.** Eto's flats are not assumed rotation- or reflection-invariant. All coordinate choices in the tree bound (§4) and the $3\leftrightarrow 4$ swap in Theorem 14(c) were checked to use only Euclidean segment lengths, without assuming $F(H-D)=F(J-D)$.
3. **Explicit divisibility and strict positivity in §3.** The draft makes explicit $4\mid n_x,n_y$ (so the uniform $4$-tuple auxiliary type is exact) and $u,v>0$ (so $\Theta>0$ and $p\to\infty$ even when $H_*=h$).
4. **Eto citation numbering.** In Eto's Appendix C, the Lagrange-interpolation remark is Remark C.12 (not C.8) and the spectral-point cone remark is Remark C.15 (not C.13); these exact numbers are used in the draft. Also, for $W_d=I+s$ in Eto's Remark 7.14, using the exact mean-width law $F(\langle 2\rangle)=w\log 2$ lowers Eto's threshold $|Q|\ge 11$ to $d\ge 6$ ($m\ge 5$).
5. **Unresolved mathematical gap for Conjecture A.** Neither the source notes nor our independent pass settles whether $C_2(F)=(4-2\sqrt{2})\log 3$. The draft states this plainly and isolates the exact remaining gap in Section 6.

---

## 3. Independent Pass on the Upper-Bound Side (§6)

We carried out a systematic analysis of the projective plane $\PP(E_2)=\{[a:b:c]\}$ ($T(a,b,c)=aH+bJ+cD$), proving results for all flats (Proposition 13(c), Theorems 14, 15, and 16, and Proposition 17) and separately testing explicitly modular-flat consequences on $\PP(E_2)$ (Proposition 18 and Remark 19) and on the three-dimensional pairing span $\Pi_m$ for all $m\ge2$ (Proposition 20 and Appendix A):

- **Complete flattening classification and network floors (Proposition 13).** All three $2|2$ flattenings are classified explicitly. The locus where $B_3(r)<M_2$ is precisely the union of the two rank-$\le 4$ lines $\ell_1=\{b+c=0\}$ and $\ell_2=\{a+c=0\}$ meeting at $[Q]=[-1:-1:1]$; every point of $\ell_0\setminus\{[H],[J]\}$ has both edge ranks $\ge 8$. Moreover, neither four-edge wire networks (without internal sites) nor local polynomial products $E_1\times E_1\to E_2$ can certify an upper bound below $w\log 4\approx 3.92103$ outside $\{[H],[J]\}$.
- **Lagrange and Veronese interpolation rigidity (Theorem 14(a)–(b)).** Using only that $R_{y_{\mathrm{sq}}}=\exp(F/w)$ is a spectral point on four legs, we prove:
  - On any rational line $\ell\subset\PP(E_m)$ with $s(\ell)>b(\ell)$, the infimum $b(\ell)$ is **attained** by a pair of distinct points on $\ell$.
  - On any rational line through $[D]$ in $\PP(E_2)$, at most $4$ points lie **strictly below** the cutoff $M_2-\frac{w}{4}\log 5=3.256405\ldots=L_2+0.149060\ldots$ (ruling out any naive perturbation sequence $[H+t_k D]$ with $t_k\to 0$; equality at the cutoff is not excluded by $n=4$).
  - Across all of $\PP(E_2)$, the entire near-minimal locus $\{P\in\PP(E_2):f(P)<M_2-\frac{w}{9}\log 55\}$ (where $M_2-\frac{w}{9}\log 55=L_2+0.027721\ldots$) lies on a **single** plane algebraic curve of degree at most $9$.
- **Uniform preflat lower bounds off $\ell_0$ (Theorem 14(c)).** Passing to the rational orthogonal basis $u_0=e_1^2+e_2^2$, $u_1=e_1^2-e_2^2$, $u_2=2e_1e_2$ (with $\operatorname{diag}(1,-1,-1)$ on legs $3,4$) gives exact entries $T'_{ijkl}=a\delta_{ik}\delta_{jl}+b\delta_{il}\delta_{jk}+c\,s_is_k\delta_{ij}\delta_{kl}$ (all 81 entries verified in SymPy). A $2+1$ tight block splitting on $\{a=0\}\setminus\{[J]\}$ (and symmetrically $\{b=0\}\setminus\{[H]\}$) yields a $2\times2\times2\times2$ block whose edge-flattening determinants are $-(b-c)(b+c)^3$ and $c^3(2b+c)$ (never simultaneously zero for $b,c\in\Q^\times$), plus two binary diagonal wires of length $2$. Lemma 7 then yields, for **every preflat $F$** and all $a,b,c\in\Q^\times$:
  - $F(bJ+cD)-L_2,\; F(aH+cD)-L_2 \ge \frac{6-2\sqrt{3}}{9}(2-\sqrt{2})\log 2 = 0.11440739\ldots$ (and $0.11641185\ldots$ upon optimizing $t$),
  - $F(J-D)-L_2,\; F(H-D)-L_2 \ge w\log 2 + w\log(1+2^{(\sqrt{2}-3)/2})-L_2 = 0.14192135\ldots$.
  Combining with Lagrange interpolation eliminates any infinite near-minimal sequence on $\ell_1$ or $\ell_2$ as well.
- **Cofinite-infimum dichotomy, quantitative finite-exception reduction, and curve interpolation (Theorems 15 and 16, Proposition 17; all flats).** Because equation (21) of Proposition 12 alone only gives the sufficient condition $\beta<\Delta$ and $\alpha>0\Rightarrow C_2(F)<\Delta$ (leaving $\alpha=0$, $\beta<\Delta$ undecided), we define the cofinite off-edge infimum $\alpha_\infty := \sup_{K\subset\PP(E_2)\setminus\ell_0\text{ finite}}\inf_{P\notin\ell_0\cup K}(f(P)-L_2)$ and $B:=\Delta-\alpha_\infty$, and prove with no attainment or continuity assumptions:
  - $C_2(F)\ge\Delta-\alpha_\infty=B$ (by joining infinitely many cheap off-edge points to $[H]$ and $[J]$, extracting an infinite pencil, and applying degree-$n$ Veronese interpolation on $n+1$ distinct lines, $n+1$ points per line, sending $n\to\infty$ before $\varepsilon\downarrow 0$). In particular, $\alpha_\infty=0\Rightarrow C_2(F)=\Delta$.
  - **Quantitative finite-exception reduction (Theorem 16):** For any $\tau<\alpha_\infty$, $K_{\mathrm{off}}(\tau):=\{Q\notin\ell_0:f(Q)\le L_2+\tau\}$ is finite; on $\ell_0$, $K_{\mathrm{on}}(\tau_{\mathrm{on}}):=\{P\in\ell_0:f(P)\le L_2+\tau_{\mathrm{on}}\}$ is finite whenever $\tau_{\mathrm{on}}<\beta$ (size $\le n$ if $\frac{w}{n}\log(n+1)<\beta-\tau_{\mathrm{on}}$), whereas for $\tau\ge\beta$ the closed edge-line sublevel set is all of $\ell_0$ (and the strict set is infinite for $\tau>\beta$ and need not be finite at $\tau=\beta$). For $\tau<\min\{\alpha_\infty,\beta\}$, $K(\tau)=K_{\mathrm{off}}(\tau)\cup K_{\mathrm{on}}(\tau)$ is finite and satisfies $\max\{\beta,B,M(K(\tau))\}\le C_2(F)\le\max\{\Delta-\tau,M(K(\tau))\}$ (effective error $\le \alpha_\infty-\tau$). For arbitrary $\tau<\alpha_\infty$ (even $\tau\ge\beta$) and any edge-line margin $\eta\in(0,\beta]$, projecting $Q=[a:b:c]\in K_{\mathrm{off}}(\tau)$ from $[D]$ onto $P_*(Q)=[a:b:0]\in\ell_0$ gives a finite set $\mathcal{F}(\tau,\eta):=K_{\mathrm{off}}(\tau)\cup K_{\mathrm{on}}(\beta-\eta)\cup\{P_*(Q)\}$ satisfying $\max\{\beta,B,M(\mathcal{F}(\tau,\eta))\}\le C_2(F)\le\max\{\beta,\Delta-\tau,M(\mathcal{F}(\tau,\eta)),M_*(\tau)+\eta\}$ (effective error $\le\max\{\alpha_\infty-\tau,\eta\}$). Whenever $C_2(F)>\max\{\beta,B\}$, a finite set $\mathcal{F}$ contains distinct projective directions $P,Q$ with $s(\overline{PQ})-\max\{f(P),f(Q)\}=C_2(F)$ (without claiming an actual maximizing sum $A+B$ unless $s(\overline{PQ})$ is attained).
  - For any irreducible plane curve $C_0\subset\PP(E_2)$ of degree $d_0$ over $\Q$ and any infinite subset $S\subset C_0(\Q)$, every flat satisfies $\sup_{P\in C_0(\Q)} f(P)\le\sup_{P\in S} f(P)$. Since every rational line $\ell\subset\PP(E_2)$ satisfies $s(\ell)\ge L_2+0.114407\ldots$, **all linear components are eliminated** from the $\alpha_\infty=0$ branch: any $\alpha_\infty=0$ witness forces an irreducible *nonlinear* curve $C_0$ of degree $2\le d_0\le 9$ over $\Q$ with infinitely many rational points on which $f\equiv L_2$ identically (avoiding $[D]$, $\{a=0\}\setminus\{[J]\}$, $\{b=0\}\setminus\{[H]\}$, and $[U_3]$). In the $\alpha_\infty>0$ branch, $[Q]=\ell_1\cap\ell_2$ paired with $[H]$ or $[J]$ lies on $\ell_1$ or $\ell_2$ (where $s\le B_3(4)<M_2$), and no line joining $[H]$ or $[J]$ to a third exact minimizer can contain $[D]$.
- **Explicit modular-flat consequences and limits (Proposition 18 and Remark 19; modular flats ONLY).** In the orthogonal basis of Theorem 14(c), $T'_{ijkl}\equiv (X_3)_{ijkl}\pmod 2$ on $\mathcal{U}_2:=\{[a:b:c]\in\PP(E_2):v_2(a),v_2(b)>v_2(c)\}$ (in the chart $c=1$, $a,b\in 2\Z_{(2)}=\Q\cap 2\Z_2$), so Eto's Theorem 7.11 forces $f(P)=M_2$ on $\mathcal{U}_2$ for every **modular flat**:
  - A rational line $\ell=\{ua+vb+wc=0\}$ meets $\mathcal{U}_2$ iff $v_2(w)\ge 1+\min\{v_2(u),v_2(v)\}$ (with $\ell_0$ failing and $[D]\in\ell$ passing explicitly), giving $s(\ell)=M_2$ attained on $\ell\cap\mathcal{U}_2$.
  - Any off-edge point $P=[a:b:c]\notin\ell_0$ with $v_2(b)>v_2(c)$ or $v_2(a)>v_2(c)$ joins to $[H]$ or $[J]$ to meet $\mathcal{U}_2$ at $[0:b:c]$ or $[a:0:c]$, yielding $C_2(F)\ge M_2-f(P)$; an off-edge exact minimizer in this region immediately gives $C_2(F)=\Delta$ (attained by an explicit sum).
  - Any irreducible plane conic $C_0$ over $\Q$ with a smooth $\Q$-point (automatic whenever $|C_0(\Q)|\ge 2$) that meets $\mathcal{U}_2(\Q_2)$ has infinitely many points in $C_0(\Q)\cap\mathcal{U}_2$ by rational parametrization $\PP^1\xrightarrow{\sim}C_0$ and $2$-adic density, forcing $\sup_{C_0(\Q)}f=M_2$ and (by Proposition 17(a)) ruling out $C_0$ as an $\alpha_\infty=0$ curve.
  - **Higher-power pairing span $\Pi_m = \Span\{x^m,y^m,(x-y)^m\}$ ($m\ge2$; Proposition 20 and Appendix A; modular flats ONLY):**
    - Verified exact unrescaled inverse-pair-matrix frames (choices $(2,4)$ and $(2,3)$, tracking the sign $(-1)^m$ on $\widetilde{J}_m$ for odd $m$ and cancellation on the doubled edge): in choice $(2,4)$, $a\widetilde{H}_m + b\widetilde{J}_m + \widetilde{D}_m \equiv X_d \pmod{2\Z_{(2)}}$ holds **iff** $v_2(a)\ge 1+h_m$ and $v_2(b)\ge 1$ (resp.\ swapped in choice $(2,3)$), where $h_m = \max_i v_2\binom{m}{i}$. Verified explicitly for $m=2,3,4,5,6$ by full $d^4$-entry tensor contraction in SymPy, including $h_m=0$ when $m=2^j-1$ ($j\ge2$).
    - Proved the balanced/orthogonal upgrade (pure diagonal $2$-adic scaling when $m$ is odd or $m=2k$ has $v_2\binom{2k}{k}$ even; orthogonalized frame generalizing $m=2$ when $m=2k$ has $v_2\binom{2k}{k}$ odd), eliminating $h_m$ completely and certifying the full unweighted polydisc $\mathcal{U}_2^{(m)}=\mathcal{U}_{1,1}^{(m)}$ for every $m\ge2$ (without overwriting Proposition 18 at $m=2$).
    - Proved the exact weighted rational-line intersection test $v_2(w)\ge\min\{v_2(u)+r,\,v_2(v)+s\}$ for $\mathcal{U}_{r,s}^{(m)}$, whose disjunction across $\mathcal{U}_{1+h_m,1}^{(m)}\cup\mathcal{U}_{1,1+h_m}^{(m)}$ already collapses to $v_2(w)\ge 1+\min\{v_2(u),v_2(v)\}$ independently of $h_m$.
    - Deduced $C_m(F)\ge C(\Pi_m,F)\ge M_m-f(P)$ whenever $P=[a:b:c]\in\PP(\Pi_m)\setminus\ell_0$ has $v_2(a)>v_2(c)$ or $v_2(b)>v_2(c)$ (saturating $C_m(F)=\Delta_m$ for $2\le m\le 4$ if $f(P)=L_m$, and forcing the strictly positive modular lower gap $f(P)-L_m\ge (4-2\sqrt{2})\log(m+1)-2\sqrt{2}\log 2>0$ for every $m\ge5$).
    - Kept explicit that these are *sufficient* mod-$2$ congruence certificates (not characterizations of all maximum-cost maps), cover only the $3$-dimensional pairing span $\Pi_m$ (not the extra $m-2$ dimensions of $E_m$ for $m\ge3$), and do not extend to arbitrary flats.

**Why no refutation of Conjecture A emerged.** By Theorems 15 and 16 and Proposition 17, refuting $C_2(F)=\Delta$ for a flat $F$ is equivalent to ruling out (1) a nonlinear curve $C_0$ of degree $2\le d_0\le 9$ with infinite $C_0(\Q)$ and $f\equiv L_2$ on $C_0(\Q)$ (for modular flats with $d_0=2$, further disjoint from $\mathcal{U}_2(\Q_2)$, still admitting $b^2+2c^2=3a^2$), (2) $s(\ell_0)=M_2$ on the edge line, and (3) two distinct exact minimizers (not both in $\{[H],[J]\}$) spanning a line outside $\{\ell_0,\ell_1,\ell_2\}$ with $s(\ell)=M_2$ (for modular flats, off-edge exact minimizers must further satisfy $v_2(a),v_2(b)\le v_2(c)$). On $\ell_0$, neither $B_3(r)$ nor the sum axiom ($w\log 6>4\log 3$) nor any known four-leg spectral point (Eto Remark C.15) caps $F$ below $4\log 3$, while off $\ell_0$ nonlinear curves of degree $2\le d_0\le 9$ and isolated off-edge minimizers remain open.

---

## 4. Strongest Next Question

**Question:** *Does there exist a flat $F$ for which $\sup_{\lambda\in\Q^\times} F(I+\lambda s) < 4\log 3$ on $\Sym^2 V$—or, sharper still, can one construct a non-trivial upper bound below $4\log 3$ on $W_3 = H+J$ or $U_3 = H-J$ using an auxiliary-site or multi-copy tensor network?*

Why this is the decisive bottleneck:
1. By Theorem 14(a), $F$ is essentially constant on the edge line $\ell_0$: any upper bound $F(H+\lambda J)\le M_2-\delta$ valid for infinitely many $\lambda\in\Q^\times$ (or even at $n+1$ points with $\frac{w}{n}\log(n+1)<\delta$) automatically bounds the **entire** edge line ($\beta<\Delta$).
2. Conversely, if $F(W_3)=4\log 3$ or $F(U_3)=4\log 3$ holds for every flat, Conjecture A is settled immediately in the affirmative without touching $\alpha$.
3. Meanwhile, proving $F(Q) > w\log 3$ (even for a single point off $\ell_0$, $Q=xy$) is the cleanest concrete test for whether $\alpha>0$ holds universally, and would test whether tight-support or entanglement-polytope methods can beat $w\log 3$ on a tensor with all three $a,b,c$ nonzero.

---

## 5. Build and Layout Verification

- Compiled cleanly via `pdflatex` $\to$ `bibtex` $\to$ `pdflatex` $\to$ `pdflatex` (TeX Live 2026 / TinyTeX).
- Final log check: **0 errors, 0 warnings, 0 undefined references/citations, 0 overfull/underfull `\hbox`/`\vbox`es**.
- All **21 pages** of `addition-equivariant-atg.pdf` (including Appendix A) were visually inspected: single-column A4, 10pt AMS layout with `ptm` Times text, left equation numbers, compact front page, crisp 4-panel TikZ vector diagram (Figure 1), compact Table 1, and balanced final page with full bibliography.
- Revision prepared on branch `review/sym2-dichotomy` relative to `5d7d90f` (following `8101ed1` and `c544be7`), leaving `main` untouched.
