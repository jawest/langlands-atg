# Natural density, one Frobenius class at a time

**Review draft.** Strengthening of [§7 of the aligned-adjoint note](https://github.com/jawest/langlands-atg/blob/ba79d449a40974ab6ceaed610f64106032f3d7f7/research/reductive-reciprocity/ALIGNED-ADJOINT-MOMENTS.md#7-an-unconditional-density-one-application).
The [analytic referee report](https://github.com/jawest/langlands-atg/blob/5cb2b47216df727f8082399a46c21c8a05625890/research/reductive-reciprocity/ALIGNED-ADJOINT-ANALYTIC-REFEREE.md) raised the question of natural density. For the different regime of **coinciding** fourth powers, see the [prime tail test](SYMMETRIC-FOURTH-PRIME-TAIL.md). The point here is to apply a positive Tauberian theorem to **squares of polynomials before discarding prime powers**.

## Statement

Let $K/F$ be locally cyclic with Galois group $C_3^2$, let $U$ be an order-three subgroup, $L=K^U$, and let $\theta$ generate $\mathrm{Gal}(L/F)$. Let $\eta$ identify $U$ with the cube roots of unity via class field theory. Fix one $g\in U$ other than the identity. For a unitary cuspidal $\pi$ on $\mathrm{GL}_2/L$, suppose the conjugate adjoints are pairwise unrelated by Hecke twisting and all the normalized even symmetric powers

$$
Q_{r,i}=\mathrm{Sym}^{2r}(\pi^{\theta^i})\otimes \omega_{\pi^{\theta^i}}^{-r},\qquad r\ge 1,\quad i=0,1,2
$$

have unitary cuspidal realizations matching at almost all places. The finite exceptional set may depend on $r$. Write $Q_{0,i}=1$. At good places $w$ of $L$ write $X_i(w,k)=1+u_i^k+u_i^{-k}$ with $u_i$ the corresponding Satake ratio. Let $\mu$ be the image of $(2/\pi)\sin^2t\,dt$ on $[0,\pi]$ by $t\mapsto 1+2\cos(2t)$.

For each ordered pair $i\ne j$, the pair $(X_i(w,1),X_j(w,1))$ is equidistributed for $\mu\otimes\mu$ **by ordinary norm counting** over $w$ of Frobenius $g$ in $K/L$. Over $F$, among primes $v$ of Frobenius $g$ in $K/F$, the three traces above $v$ are pairwise distinct with relative natural density one. These primes of distinction have absolute natural density $1/9$ for each $g$, hence $2/9$ together.

This is a pairwise law, not joint independence. Equidistribution over $L$ averages all three choices above a split prime of $F$; it does not prescribe arbitrary orderings over $F$. For an aligned character as in the companion this gives failures of the indicated sector test. The trace statement itself needs no aligning character.

## Proof

**Inputs from §7.** For $a,b\ge0$ and $i\ne j$, $Q_{a,i}$ and $Q_{b,j}\otimes\eta^h$ cannot be equal unless $a=b=h=0$ ($0\le h<3$). Indeed unequal ranks are excluded. The endomorphism identity with powers through $2a$ rules out nontrivial cubic self-twists, and self-duality then excludes a nontrivial cubic match. For equal positive indices an untwisted match would confine unequal adjoint traces to a finite set of orders by the interval argument of §4. Its mass vanishes by the atomless marginal law of §7, contradicting the vertical mean square difference 2. Here only the *Dirichlet* result is used. One can work with **primes only** for that marginal argument: for any fixed polynomial the squared polynomial has bounded normalized prime-power mean after deleting finitely many places by the same one-variable trace expansion. Cauchy–Schwarz then removes higher powers, and changing finitely many first powers costs nothing. This avoids requiring one exceptional set for all degrees.

**The right-hand boundary.** At the good places $q_a(X_i(w,k))=\sum_{d=-a}^a u_i^{kd}$ is the powered trace of $Q_{a,i}$. The polynomials $q_a$ are monic of degree $a$ and integrate to $[a=0]$ under $\mu$. For a real polynomial $H$ of two variables, expand $H^2$ in the basis $q_a(x)q_b(y)$. For a finite set $S$ containing the exceptions of all terms used, consider

$$
D_H(s)=\sum_{w\notin S}\sum_{k\ge1}
\frac{(\log Nw)\,\mathbf 1_{\eta(w)^k=\eta(g)}
H(X_i(w,k),X_j(w,k))^2}{(Nw)^{ks}}.
$$

Here $\eta(w)$ denotes the value on Frobenius with a consistent reciprocity convention. Expand the indicator as
$\frac13\sum_{h=0}^2\eta(g)^{-h}\eta(w)^{kh}$.
Thus $D_H$ is a finite linear combination of negative logarithmic derivatives of the partial Rankin–Selberg functions for $Q_{a,i}\times(Q_{b,j}^{\vee}\otimes\eta^h)$, initially far to the right. No local comparison outside this finite expansion is needed.

The usual Rankin–Selberg pole theorem and [Shahidi's nonvanishing on the line](https://www.math.purdue.edu/~fshahidi/articles/Shahidi%20%5B1980%2C%203pp%5D---On%20nonvanishing%20of%20L-functions.pdf) leave only the trivial pair and trivial twist at $s=1$. A pole at $1+it$ would require a match up to an additional norm twist. Comparing central characters gives $t=0$, since the normalized lifts have trivial determinant and the cubic twist has finite order. Omitting further local factors is harmless by the strict half-bound for unitary generic local exponents. Hence

$$
D_H(s)-\frac{1}{3(s-1)}\int H^2\,d(\mu\otimes\mu)
$$

is holomorphic along and to the right of the line $\Re s=1$. The coefficients grouped by integral norms are nonnegative. Landau's theorem gives convergence for $\Re s>1$ if necessary. Wiener–Ikehara gives the weighted sum through $(Nw)^k\le x$ equal to $x\int H^2\,d(\mu\otimes\mu)/3+o(x)$.

**Removing powers.** Enlarge $S$ once to handle $H^4$ as well. The mass with $k\ge2$ for the constant polynomial is $O_L(\sqrt{x}\log^2 x)$ by counting prime powers. For $H^2$ the corresponding mass is at most the square root of this bound times the square root of the full $O_H(x)$ bound for $H^4$. It is therefore $o(x)$, without assuming temperedness. Only now restore any deleted good primes at $k=1$. By differencing $(H+1)^2$ and $(H-1)^2$ and partial summation we obtain

$$
\sum_{\substack{Nw\le x\\\eta(w)=\eta(g)}} H(X_i(w,1),X_j(w,1))
=\frac{\mathrm{Li}(x)}3\int H\,d(\mu\otimes\mu)+o(\mathrm{Li}(x)).
$$

Moment convergence to a compactly supported law gives weak convergence (tightness by second moments, uniform integrability for each polynomial by higher even moments). The closed diagonal has measure zero. Take a union bound over the three pairs.

Finally a place of $L$ inert in $K$ lies over a place split in $L/F$ outside ramification: a cyclic decomposition group in $C_3^2$ meeting $U$ nontrivially equals $U$. Each such prime $v$ has three $w$ of equal norm and the same Frobenius in $K/L$, and distinction is invariant under cyclic permutation. Divide the count by three. This proves both natural densities.

## Scope

[Newton–Thorne, Theorem A](https://arxiv.org/pdf/2212.03595#page=1) supplies all required lifts for non-CM Hilbert modular forms of discrete series type at each real place over totally real $L$. The same argument applies to the cyclic base changes in the companion under the stated unrelatedness condition. The proof gives neither a rate nor an extension to general Maass forms without the symmetric powers. It says nothing about joint three-variable Sato–Tate or the full reductive correspondence.
