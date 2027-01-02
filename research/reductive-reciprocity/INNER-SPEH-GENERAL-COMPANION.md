# From inner automorphic constituents to split companions

**Research draft for review.** There is a short finite-place argument that does not manipulate rectangles. It applies even to an arbitrary automorphic subquotient, not just the discrete spectrum. It is a deduction from classical theorems, with no claim of originality. In particular the order comparison used below is already in Badulescu. For the explicit modular example and why the split companion is not the usual discrete transfer see [the rectangle note](INNER-SPEH-SPLIT-COMPANION.md).

The key distinction: **first enlarge the discrete transfer to the whole induction of its cuspidal data, then choose constituents**. The new constituent need not be a quotient of the discrete transfer. In fact two different irreducibles cannot stand in that relation.

## 1. Statement

Let $F$ be a number field, $D/F$ a central division algebra of degree $d$, $H=\mathrm{GL}_m(D)$ and $G=\mathrm{GL}_{md}$. Use irreducible automorphic representations in the constituent sense of Borel–Jacquet and Langlands, with normalized induction, allowing nonunitary twists. For an irreducible local inner representation $\tau'$ write $Q_v(\tau')$ for the irreducible split representation with the **same ordinary local Langlands parameter**. Equivalently replace the essentially square-integrable entries in its Langlands list by their classical split correspondents and take the split Langlands quotient. At a split place $Q_v$ is the identity. This direction is defined on every inner irreducible. It is not defined by inverting a character identity for general irreducibles.

**Proposition.** For every automorphic $\pi'$ of $H$ there is an automorphic $\Pi$ of $G$ such that:

* $\Pi_v=Q_v(\pi'_v)$ at every finite place, including monodromy, and at every split archimedean place;
* at the remaining real places the infinitesimal characters agree;
* if $\pi'$ is essentially discrete automorphic, we can take $\Pi_v=Q_v(\pi'_v)$ at **every** place, even at quaternionic places.

In particular, over any totally imaginary number field, or more generally whenever $D$ is split at infinity, the pointwise operation $\bigotimes'_v Q_v$ carries **all** automorphic irreducibles to automorphic irreducibles. In that situation it gives an injection on isomorphism classes by local injectivity. It says nothing about occurrence multiplicities. The result is independent of a conjectural arithmetic correspondence. It does not attach a global Galois representation, even when the infinity type is algebraic.

**Proposed strengthening.** [A middle-wall argument](INNER-SPEH-REAL-WALL.md) gives a separate proof candidate for exact matching at quaternionic places even for nondiscrete constituents. It requires an additional check of real translation functors. We keep the preceding proposition independent of it.

## 2. A finite-place support lemma

Fix a nonarchimedean place. Use $L(S)$ for the irreducible Langlands quotient of a standard module, and $S(\tau)$ for the standard module with quotient $\tau$. Use primes for inner modules. We work in Grothendieck groups. All references in the following list are to [Badulescu, *Global Jacquet–Langlands correspondence*, §§2.3–2.7](https://arxiv.org/pdf/0704.2920#page=7), with the preprint numbering.

1. $\beta\le\alpha$ means exactly that $\beta$ occurs in $S(\alpha)$, including equality. This is a partial order, not just a directed relation whose transitive closure we must take. See the discussion before §2.5 and Proposition 2.3. Standard-module classes are a basis, triangular with diagonal one in the irreducible basis; see also [Badulescu–Renard, Proposition 6.1](https://arxiv.org/pdf/0905.4143#page=14).
2. Let $M$ replace the inner essentially square-integrable entries by their split correspondents in a standard module. Thus $Q(L(S'))=L(M(S'))$. The paragraph immediately preceding Theorem 2.7 states that $\beta'\le\alpha'$ implies $Q(\beta')\le Q(\alpha')$. We need **only this direction**, not equality of the two orders. For the LLC description see [Aubert–Baum–Plymen–Solleveld, §2](https://arxiv.org/pdf/1305.2638#page=6).
3. The extended transfer $\mathrm{LJ}$ on the split Grothendieck group sends $[M(S')]$ to $[S']$ and kills every other split standard basis element. It commutes with normalized induction from corresponding Levis. We use the convention of §2.7, absorbing the overall sign of the character comparison.

**Support lemma.** If $X$ is any integral combination of constituents of $S(\alpha)$ and $\beta'$ has nonzero coefficient in $\mathrm{LJ}(X)$, then $Q(\beta')$ occurs in $S(\alpha)$.

**Proof.** Invert the triangular matrix on the finite lower set of $\alpha$. This writes $X$ as an integral combination of $[S(\gamma)]$ with $\gamma\le\alpha$. To contribute to $\beta'$ at least one of these standard terms must survive, say $S(\gamma)=M(S')$, and $S'$ must contain $\beta'$. Consequently
$$
       Q(\beta')\le Q(L(S'))=\gamma\le\alpha .
$$
The defining property in item 1 gives actual occurrence. Cancellation can remove constituents from the virtual image; it cannot create one outside this lower set. This last observation is why no positivity theorem about a signed transfer is needed. $\square$

## 3. The global argument

Choose a cuspidal induction containing $\pi'$:
$$
       I'=\mathop{\times}_i \pi'_i\nu^{x_i},
$$
where the $\pi'_i$ are unitary inner cuspidal and $\nu$ is the adelic absolute value through reduced norm or determinant. By [Badulescu–Renard, Theorem 18.1 and Proposition 18.2](https://arxiv.org/pdf/0905.4143#page=44), write the discrete transfer of $\pi'_i$ as $\Omega_i=\mathrm{MW}(\Sigma_i,k_i)$ with unitary split cuspidal base $\Sigma_i$. Put $T_k=\{(1-k)/2,(3-k)/2,\ldots,(k-1)/2\}$. Consider two split inductions:
$$
        X=\mathop{\times}_i\Omega_i\nu^{x_i},
 \qquad Y=\mathop{\times}_{i,\ t\in T_{k_i}}\Sigma_i\nu^{x_i+t}.
$$
The first has discrete inducing data; the second has cuspidal inducing data. Each $\Omega_{i,v}$ is a subquotient of its local cuspidal-string induction, so $X_v$ is a subquotient of $Y_v$ by exactness. This uses the split discrete classification of Mœglin–Waldspurger, recalled in §18 of the same reference.

**At finite $v$**, the class of $Y_v$ is that of a single standard module $S(\alpha_v)$. Indeed $\Sigma_{i,v}$ is generic unitary, hence a full irreducible induction of essentially square-integrable data, not just a quotient. Expand those factors, apply induction in stages and reorder in the Grothendieck ring. See [Badulescu–Renard, §15 before Proposition 15.4](https://arxiv.org/pdf/0905.4143#page=39) for the generic input. There is no assertion that a singular intertwiner reordering the inducing data is invertible.

At a nonsplit finite place we have
$$
                 \mathrm{LJ}_v([X_v])=\pm[I'_v] .
$$
Indeed each discrete-transfer factor maps to its inner partner up to sign, twists commute with the correspondence, and each block has degree divisible by the local index. This is an identity on the **whole induced class**, not a matching of its irreducible constituents. The coefficient of $\pi'_v$ on the right cannot vanish. The support lemma now puts $Q_v(\pi'_v)$ in $Y_v$. At a split place one can simply use $X_v=I'_v$, also at split infinite places.

**At nonsplit real places**, for now take any constituent of $Y_v$. The common infinitesimal character is the required one. For example, extended transfer on standard basis elements is zero or transfers discrete entries with their infinitesimal characters intact; induction takes the multiset union. Thus the nonzero transfer of each $\Omega_{i,v}$ has the same infinitesimal character, and the assertion follows by induction in stages. See [Badulescu–Renard, §§5, 13, 15](https://arxiv.org/pdf/0905.4143).

**Globally**, almost everywhere these choices are the original spherical ones. Apply [Langlands, *On the notion of an automorphic representation*, Lemma 1 and Proposition 2](https://publications.ias.edu/sites/default/files/on-the-notion-of-an-automorphic-representation_rpl.pdf) to $Y$. In particular the chosen restricted tensor product is automorphic, not merely weakly equivalent to an automorphic representation. The same proof allows mixing the selected and original local choices in the given induction at any finite set wherever both are available.

## 4. Quaternionic places in the discrete case

If $\pi'$ is essentially discrete, use its **single** discrete transfer $\Omega=\mathrm{MW}(\Sigma,k)$ up to twist, regardless of whether $\pi'$ itself is cuspidal. The finite proof works verbatim with $X=\Omega$. At a quaternionic place expand the generic $\Sigma_v$ as above. For each essentially square-integrable entry $\delta$, with its common twist understood, the block of $Y_v$ consists of the $k$ consecutive twists of $\delta$. By [Badulescu–Renard, Corollary 13.7, Theorem 13.8 and §§15, 18](https://arxiv.org/pdf/0905.4143#page=35) the ordinary transferred list is as follows.

* If $\delta$ has degree two the same list of $k$ split entries is used on returning via $Q_v$.
* For $\delta=\chi$ a character, $k=2t$ is even. Pair the $2t$ consecutive twists, starting at the lowest. Each pair $\chi\nu^{u-1/2},\chi\nu^{u+1/2}$ is replaced by a weight-two discrete series twisted by $\chi\nu^u$ via determinant. The centres are $1-t,3-t,\ldots,t-1$.

Indeed the second transfer is a character through reduced norm on $\mathrm{GL}_t(\mathbb H)$. Its standard list comes from the trivial representation of $\mathbb H^\times$ at the indicated centres and the common twist: the root spaces are quaternionic and the half modulus has step two in reduced-norm exponents. The trivial representation of $\mathbb H^\times$ corresponds to the weight-two discrete series. A common sign twist does not change that discrete series. For an explicit comparison of these lists including complementary pairs see also [*The arithmetic tensor curve* XIX, transfer of a rectangle and cuspidal strings](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XIX/paper.tex#L12163-L12334). The parameter formula, and its finite-place endpoint permutation, are not new here.

For each paired character block the required entry occurs in the split rank-two induction. In fact after twisting back it is the discrete-series submodule of the normalized real principal series at exponents $1/2,-1/2$ with trivial signs (the quotient is trivial). The two weight strings starting at $2,-2$ on the identity component are exchanged by the other component. Thus by exact induction we obtain the product of all the desired entries as a subquotient of a reordering of $Y_v$. Reordering preserves the class [by Proposition 2.4](https://arxiv.org/pdf/0905.4143#page=9). Taking the standard quotient of the combined list gives exactly $Q_v(\pi'_v)$. Here the Langlands data of the irreducible transferred product are the union of its component lists by property U(4) in §7.2 of that reference. This proves the final assertion.

## 5. Limits and anti-shortcuts

* At finite places the proof requires the **entire** standard module $Y_v$. The signed identity by itself does not put $Q_v(\pi'_v)$ in $X_v$. The modular example already shows why this would be false.
* This is a one-way result. A split constituent with locally relevant parameters need not give an allowed choice inside a **specified** inner induction. At a split place the original inner cuspidal factor may already be a single irreducible, while the larger split induction has several options.
* In the unrestricted quaternionic case we have not inferred an actual subquotient from a chain in a real Bruhat order. The nonarchimedean support lemma would require additional justification there. The discrete proof does not need that inference.
* Even in the all-place situation the companion gives a split **automorphic** problem with the right nilpotents. A Galois theorem matching only isobaric representatives or only the underlying Weil actions does not solve this problem. An additional global extension construction, as in the [modular example](jl-monodromy/jl-monodromy.pdf), has real content.
