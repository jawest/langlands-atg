# Referee report: the symmetric-fourth prime tail and the all-lifts natural density

**Targets.** At `fc2377eb69312f10ccc67091741fe91220c5f93a`:
* [SYMMETRIC-FOURTH-PRIME-TAIL.md](https://github.com/jawest/langlands-atg/blob/fc2377eb69312f10ccc67091741fe91220c5f93a/research/reductive-reciprocity/SYMMETRIC-FOURTH-PRIME-TAIL.md) (cited as **PT**; reviewed first);
* [ALIGNED-ADJOINT-NATURAL-DENSITY.md](https://github.com/jawest/langlands-atg/blob/fc2377eb69312f10ccc67091741fe91220c5f93a/research/reductive-reciprocity/ALIGNED-ADJOINT-NATURAL-DENSITY.md) (cited as **ND**).

Both were treated as unverified, and the pinned references were followed.

**Constraints.** The proposed global cube-twist theorem (Theorem 1 of the fibre note) is **not used** anywhere below. The standalone checker is [checks/check_prime_tail_referee.py](checks/check_prime_tail_referee.py): standard library, exact arithmetic over $\mathbf Q$, $\mathbf Q(\sqrt5)$ and $\mathbf Q(\sqrt{10})$, 29 checks, about 1.5 s. There is no Lean build.

## 0. Verdicts

| Item | Verdict |
|---|---|
| **PT main claim** | **Correct**, re-derived separately for each nonidentity $g\in U$. No hidden lift, and no temperedness: the only bound toward Ramanujan used is Blomer–Brumley's $7/64$. The constant $(6-b+1/b)/5$ is **sharp for the all-equal moments alone**, for every $3\le b<3+\sqrt{10}$ (§3). The threshold $3+\sqrt{10}$ is itself sharp. At $b=3$, $2/3$ is fourth-moment mass, and these moments give **no** positive lower bound on the density of primes with $X>3$. |
| **PT corrections section** | The checked items are right: $X=-1$ means $u=-1$ (order two); $K_7(0)=5$, so $8/25<1/3$, and $x=-1/2$ gives $68933/16384$; $\mu^2=\omega'/\omega$, $\mu^3=\chi$; the mixed-mean Cauchy–Schwarz bound. The finite law's $\mathrm{Sym}^5$ squared norm is **5**, not $33/5$. The bug is located: the old scratch computation used $T^2-3T+1$ in place of $(T-1)(T-3)$. The G1 and G2 remarks on the analytic report are plausible but not load-bearing; they are not audited further. |
| **ND** | **Correct under its own hypotheses** (all normalized even symmetric powers cuspidal, exceptional sets depending on $r$). Varying exceptional sets, fourth-moment domination of prime powers, and the pairwise-only conclusion all check out (§5). Its assumptions are kept separate from PT's. |
| **Erratum to the fibre note** (`6194975`) | In §4 replace "$E[\mathrm{Sym}^5(t_0)^2]=33/5$ … non-integral" by **$5$**. The remaining point stands: no rank-six isobaric sum pairs to 1 with three orthonormal rank-six cusps. Its Theorem 2 constant $3/5$ is valid but superseded by PT's sharp $2/3$. |

## 1. PT, step by step, for each nonidentity $g\in U$

**Hypotheses actually used.** $\pi$ is unitary cuspidal on $\mathrm{GL}_2/L$, and:
* **(H1)** each $A_i$ is cuspidal with $A_i\otimes\eta\not\simeq A_i$, i.e. it stays cuspidal over $K$;
* **(H2)** $A_i\not\simeq A_j\otimes\chi$ for $i\ne j$ and every Hecke character $\chi$;
* **(H3)** each $B_i$ is cuspidal.

If $B_i\simeq B_j$, applying $\theta$ gives all three equal.

1. **Frobenius filter on powers.** For prime powers $w^k$, use $\mathbf 1[\mathrm{Frob}_w^k=g]=\frac13\sum_h\eta(g)^{-h}\eta(w)^{kh}$. The filtered $\Lambda$-weighted series are then $\frac13\sum_h\eta(g)^{-h}\bigl(-\tfrac{L'}{L}\bigr)(s,P\times R^\vee\otimes\eta^h)$. After the $k\ge2$ terms are removed (step 5), the filter becomes $\mathbf 1[\mathrm{Frob}_w=g]$. Every $w$ with $\mathrm{Frob}_w\ne1$ in $K/L$ has degree one over $F$ (checked in $C_3^2$).
2. **Pairings needed and their twisted versions.** The pairs are:
   * $1$ with $1$, $A_i$, $B$;
   * $A_i$ with $A_j$, $B$;
   * $B$ with $B$;
   * $P_{ij}=\pi_i\boxtimes A_j$ with itself and with $P_{ik}$.

   For $h\ne0$ the twisted versions have no pole:
   * $L(s,\eta^h)$, $L(s,A\otimes\eta^h)$ and $L(s,B\otimes\eta^h)$ have no pole;
   * $A_i\simeq A_j\otimes\eta^h$ is excluded by (H2) for $i\ne j$ and by (H1) for $i=j$;
   * $B\otimes\eta^h\simeq B$ is excluded by rank: $\eta^{5h}=1$ forces $h=0$;
   * $P_{ij}\otimes\eta^h\simeq P_{ij}$ is excluded because the $\eta$-twisted pairing of $|\mathrm{tr}\,P_{ij}|^2=(1+X_i)X_j^2$ expands into twisted pairings of $1,A,B$, all zero;
   * $P_{ij}\simeq P_{ik}\otimes\eta^h$ with $h\neq0$ is excluded because $P^\vee=P\otimes\omega_i^{-1}$ and the dual relation would give a self-twist of $P_{ik}$.

   So **each filtered moment equals the unfiltered one**, for both nonidentity $g$ (and also for $g=1$).
3. **The untwisted GL₆ cross-pairing.** Suppose $P_{ij}\simeq P_{ik}$. With $a,b',c=1+X_i,1+X_j,1+X_k$, cancellation of $\mathrm{tr}\,\pi_i$ gives $a>0\Rightarrow b'=c$. Rotation gives constant triples or permutations of $(t,0,0)$. Now $a=0$ means $u=-1$, which has order **two**. A common $B$ forces the other ratios to be $-1$ as well; among 60th roots, the spectrum of $-1$ is matched only by $-1$. So all triples are constant, contradicting $E(X_i-X_j)^2=2$. Hence $E\,X_0X_1X_2=-E\,X_jX_k+E(1+X_i)X_jX_k=0$.
4. **Poles on $\Re s=1$ and positivity.**
   * **Imaginary translates.** In every same-rank pairing the central characters agree before the finite twist: they are trivial for $A$ and $B$, and $\omega_i^3$ for both $P_{ij}$ and $P_{ik}$. So $P\simeq R\otimes\eta^h|\cdot|^{it}$ forces $|\cdot|^{int}$ to have finite order, hence $t=0$.
   * **Nonvanishing.** Shahidi's nonvanishing on $\Re s=1$ makes $-L'/L$ regular there apart from $s=1$.
   * **Positivity.** Wiener–Ikehara is applied to the nonnegative filtered series of $|\mathrm{tr}\,P\pm\mathrm{tr}\,R|^2$ and $|\mathrm{tr}\,P\pm i\,\mathrm{tr}\,R|^2$. These are diagonal Rankin–Selberg series of isobaric sums, and polarization recovers the pairings. The residue is $\frac13\langle P,R\rangle$, so after dividing by the prime count the ordinary limit is $\langle P,R\rangle$.
5. **Removing prime powers.**
   * **The Ramanujan bound.** [Blomer–Brumley, Thm 1](https://arxiv.org/pdf/1003.0559#page=2) ($\delta_2=7/64$, unramified places) gives $R=\max(|u|,|u|^{-1})\le q^{7/32}$, so $R^4\le q^{7/8}$.
   * **Unitarity.** A non-tempered $u$ is positive real, so $R^4\le X(w,1)^4$.
   * **Size of the terms.** Every needed term has degree at most 4 in the powered traces, so it is $\ll1+\sum_iR_i^{4k}$.
   * **The prime-power sum.** For $k\ge2$, $R^{4k}q^{-k}\le(R^4/q)\,q^{-(k-1)/8}$. Summed over $k\ge2$ this is $\ll(1+X(w,1)^4)\,q^{-9/8}$, and the sum over $w$ (with the $\log q$ weight) converges. This uses $X^4\ll1+q_2(X)^2$ and absolute convergence for $\Re s>1$ of the diagonal series of $B$.
   * **Why the diagonal series is needed.** The crude bound $q^{-k/8}$ alone sums over $w$ to a divergent $\sum q^{-1/4}$ (checked).
   * **Conclusion.** Kronecker's lemma makes the $k\ge2$ mass $o(x)$, and partial summation finishes. **The diagonal $B$ series is genuinely needed, and no temperedness is used.**
6. **Passage from $L$ to $F$.** A prime $v$ of $F$ with $\mathrm{Frob}_v=g\in U$ splits into $w_0,w_1,w_2$ of norm $Nv$, each with Frobenius $g$ in $K/L$. The traces rotate cyclically. On $D$ the common trace is defined at $v$, and off $D$ every trace is below $3$. So every statement transfers with the same constants.

**Extra lifts used.** Only the following:
* Gelbart–Jacquet ($A$);
* Kim ($B$);
* Kim–Shahidi $\mathrm{GL}_2\times\mathrm{GL}_3$ with Ramakrishnan–Wang Theorem A ($P_{ij}$ cuspidal, needing (H2) and non-dihedral $\pi$);
* Rankin–Selberg for $\mathrm{GL}_m\times\mathrm{GL}_n$.

## 2. The all-equal moments $(2,-1,1,0,6)/5$, derived twice

* **(a) PT's route, replayed exactly.** Off $D$ the triple is a permutation of $(r,r,1-r)$ with $r^2=r+1$. This gives $\sum_{\rm pairs}(X_i-X_j)^2=10$ and $\sum(X_i-X_j)^2X_k=10r$, with limits $6$ and $0$. So $P(D^c)=3/5$, and the majority value splits as $3/10\mp3\sqrt5/50$. Cyclic symmetry (exact, since $\theta$ preserves norms and Frobenius classes) gives each index odd with probability $1/3$. Subtracting from the marginals $(1,0,1,1,3)$ gives $(2,-1,1,0,6)/5$.
* **(b) The Gram system, with no symmetry assumed.** The unknowns are six off-$D$ masses and $M_0,\dots,M_4$. The Gram identities of $1,X_0,X_1,X_2,q_2$ together with $E\,X_0X_1X_2=0$ have rank 11 of 11 and the same unique solution.

## 3. The threshold family, and sharpness

Let $p_b(X)=(X+1)(X-b)(X+1/b)^2$.

* **The certificate.** $p_b\le0$ on $[-1,b]$. For $b>2$, $X^4-p_b$ has **all four lower coefficients positive**:
  $$
  X^4-p_b=(b-1-\tfrac2b)X^3+(b+2-\tfrac2b-\tfrac1{b^2})X^2+(2+\tfrac{b-1}{b^2})X+\tfrac1b .
  $$
  So $p_b\le X^4\mathbf 1_{X>b}$ on $[-1,\infty)$. This is simpler than PT's exponential estimate. The $D$-mean is $(6-b+1/b)/5$, and $a=1/b$ is optimal among $(X+1)(X-b)(X+a)^2$, with numerator $6-b+2a-ba^2$. These checks are exact for nine rational $b\in[3,61/10]$.
* **Sharpness for these moments alone.** Normalize the conditional law on $D$ to have moments $(1,-\tfrac12,\tfrac12,0,3)$.
  * **Three atoms.** The atoms $\{-1,-1/b,b\}$ with weights
    $$
    \frac{b^2-b-1}{2(b-1)(b+1)},\qquad\frac{b^3}{2(b-1)(b^2+1)},\qquad\frac{1}{2(b+1)(b^2+1)}
    $$
    match moments $0$ through $3$ **exactly**: the cubic vanishing on the three atoms has mean zero for every $b$. They are short of the fourth moment by exactly $(6-b+1/b)/2$.
  * **The extremizing family.** For $Y>b$ put
    $$
    s_Y=-\frac{Y-6+b}{bY+1},\qquad w_Y=\frac{1+6b-b^2}{2(bY+1)(Y+1)(Y-b)(Y-s_Y)} .
    $$
    Then there are positive weights on $\{-1,s_Y,b,Y\}$ matching all five moments, since the cubic and quartic consistency conditions are linear in $s$. The weight $w_Y$ is positive exactly when $b<3+\sqrt{10}$. The tail $\tfrac25w_YY^4$ decreases to $(6-b+1/b)/5$, and the mass above $b$ is $O(Y^{-4})$. This is verified exactly for $b=3,4,6$ and $Y$ up to $10^5$.
  * **Consequence.** No stronger inequality follows from these five moments, and **no positive density bound** does either.
  * **The threshold.** At $b=3+\sqrt{10}$, the root of $b^2-6b-1$, the three-atom law matches all five moments exactly (checked in $\mathbf Q(\sqrt{10})$). Some top atom must therefore lie at or beyond $3+\sqrt{10}$. The old finite law's top atom $7$ is consistent with this.

## 4. Regression on the old finite law

The checker recomputes everything from the atoms.
* The atoms $\{-1,-1/2,0,1,7\}$ with weights $\{11/32,16/45,2/7,1/72,11/10080\}$ and mass $2/5$ reproduce $(2,-1,1,0,6)/5$.
* On $D$ the normalized $\mathrm{Sym}^5$ trace is $tX(X-2)$, so its square is $(X+1)X^2(X-2)^2$. The diagonal part gives $22/5$ and the swaps give $3/5$ (all swap values have $\mathrm{Sym}^5$ trace $\pm1$). **Total: 5.**
* The printed $33/5$ is reproduced exactly by the erroneous factor $T^2-3T+1$.
* Unchanged: the pairings with the three $\Pi_{ij}$ are $1$; the tail is $E[X^4\mathbf 1_{X>3}]=3773/3600\ge2/3$; and every $b$-bound holds for the old law.

## 5. ND, audited under its own hypotheses

ND assumes **(N)**: every $Q_{r,i}$, $r\ge1$, has a unitary cuspidal realization matching at almost all places, with an exceptional set $S_r$ that may depend on $r$. It also assumes (H2). (H1) is not needed separately: the endomorphism identity $\mathrm{End}(Q_r)=\bigoplus_{j\le2r}Q_j$ already excludes every nontrivial self-twist.

1. **Varying exceptional sets.** A fixed test $H$ only involves $Q_{a,i},Q_{b,j}$ with $a,b\le2\deg H$, or $4\deg H$ for the $H^4$ step. So one finite union of the $S_r$ suffices for each $H$. The structural inputs (no twisted match, and no untwisted match via the atomless marginal and the interval argument of AM §4) also use only finitely many $Q_r$ at a time. The weak-convergence step quantifies over $H$ one at a time. **Correct.**
2. **Fourth-moment domination of powers.** By Cauchy–Schwarz,
   $$
   \sum_{k\ge2}(\log q)H^2\le\Bigl(\sum_{k\ge2}\log q\Bigr)^{1/2}\Bigl(\sum_{\rm all\ k}(\log q)H^4\Bigr)^{1/2}=O\bigl((\sqrt x\log^2x)^{1/2}x^{1/2}\bigr)=O(x^{3/4}\log x).
   $$
   The full $H^4$ sum is $O(x)$ by the same Tauberian argument applied to $H^2$ in place of $H$. **No temperedness is used. Correct.**
3. **Pairwise versus joint.** Only pairwise laws $(X_i,X_j)\to\mu\otimes\mu$ are proved. The density-one distinction uses only a union bound over the three pairs, plus $(\mu\otimes\mu)(\Delta)=0$ and portmanteau for the closed diagonal. ND correctly disclaims joint independence and any prescription of orderings over $F$. **Correct.**
4. **Other checks.** The $q_a$ integrate to $[a=0]$ and are orthonormal under $\mu$ (checked exactly via constant terms). The normalized lifts have trivial determinant, so no imaginary translates arise. The $L\to F$ step is as in §1, step 6 above. The absolute density is $1/9$ per $g$, so $2/9$ together.

**Scope.** ND holds for non-CM Hilbert modular forms of discrete series type over totally real $L$ (Newton–Thorne). It also holds for their cyclic base changes whenever (H2) holds over $L$ and the lifts stay cuspidal. It says nothing for general Maass forms.

## 6. Statements Astra may safely use

**Statement A (from PT; no symmetric power beyond the fourth, no avatars, no temperedness, no cube-twist theorem).**

*Setup.* Let $K/F$ be locally cyclic with group $C_3^2$, $U$ a line, $L=K^U$, $\theta$ a generator of $\mathrm{Gal}(L/F)$, and $\eta$ the cubic character of $L$ cutting out $K$. Let $\pi$ be unitary cuspidal on $\mathrm{GL}_2(\mathbf A_L)$. Put $\pi_i=\pi^{\theta^i}$, $A_i=\mathrm{Ad}\,\pi_i$ and $B_i=\mathrm{Sym}^4\pi_i\otimes\omega_{\pi_i}^{-2}$, and assume (H1)–(H3).

*Conclusion.* If $B_i\simeq B_j$ for some $i\ne j$, then $B_0\simeq B_1\simeq B_2$. Fix a nonidentity $g\in U$. Let $E_x$ be the uniform average over primes $w\notin S$ ($S$ finite) of $L$ with $Nw\le x$ and $\mathrm{Frob}_w(K/L)=g$. Let $X_i$ be the trace of $A_i$ at $w$ and $D=\{X_0=X_1=X_2\}$. Then:
* (a) $E_x[\mathbf 1_{D^c}]\to3/5$;
* (b) $E_x[\mathbf 1_DX_0^d]\to(2,-1,1,0,6)_d/5$ for $d=0,\dots,4$;
* (c) $\liminf_xE_x[X_i^4\mathbf 1_{X_i>b}]\ge(6-b+1/b)/5$ for $3\le b\le3+\sqrt{10}$, which is $2/3$ at $b=3$;
* (d) the same holds over primes $v$ of $F$ with $\mathrm{Frob}_v(K/F)=g$.

Hence if $\limsup_xE_x[X_0^4\mathbf 1_{X_0>3}]<2/3$, for instance if $\pi$ satisfies Ramanujan at all but finitely many places, the three $B_i$ are pairwise distinct.

*Limits of the statement.* (c) is the best consequence of (b) alone. Neither (b) nor (c) bounds the density of primes with $X>3$ from below.

*Inputs.* Gelbart–Jacquet; Kim; Kim–Shahidi $\mathrm{GL}_2\times\mathrm{GL}_3$ with Ramakrishnan–Wang; Jacquet–Shalika and JPSS; Shahidi nonvanishing; Wiener–Ikehara; Blomer–Brumley Theorem 1.

**Statement B (from ND; separately assumes all symmetric powers).** Assume (H2) and (N). Then:
* for each nonidentity $g\in U$ and each $i\ne j$, the pairs $(X_i(w),X_j(w))$ over primes $w$ of $L$ with $\mathrm{Frob}_w(K/L)=g$, ordered by norm, are equidistributed for $\mu\otimes\mu$;
* among primes $v$ of $F$ with $\mathrm{Frob}_v(K/F)=g$, the three traces above $v$ are pairwise distinct with relative natural density one, so absolute density $1/9$ for each $g$.

No joint independence is asserted. Statement B **must not** be combined with Statement A's hypotheses as if (N) were available in general.

## 7. Checker

Run `python3 -I research/reductive-reciprocity/checks/check_prime_tail_referee.py` from the repository root. The output ends in `all 29 checks passed`. The 29 checks cover:
* the pointwise off-$D$ identities;
* the order-five and order-two spectra;
* both derivations of $(2,-1,1,0,6)/5$;
* the $p_b$ family, the shift optimality, and the old certificate ($3/5<2/3$);
* the three-atom closed forms and the exact extremizing laws;
* the $3+\sqrt{10}$ threshold;
* the old-law regression (Sym⁵ norm $5$, and $33/5$ traced to the bug);
* $K_7$, the $\mu$ arithmetic, and the power-removal exponents;
* the $\mu$-orthonormality of $q_a$, and the $C_3^2$ Frobenius facts.

**Scope.** This is a paper-and-exact-arithmetic referee. It is not a Lean verification, and there are no edits to main or README.
