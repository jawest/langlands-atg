# A single cyclic normalization and the induced degree-six representation

**Conditional reduction for review.** Assume the [global cube-twist implication](https://github.com/jawest/langlands-atg/blob/caf4def9b8317236bbb822850208e38387348aba/research/reductive-reciprocity/SYM4-GLOBAL-CUBE-TWIST-REFEREE.md) with its packet dependencies, as discussed in the [referee addendum](RANK-NINE-REFEREE-ADDENDUM.md). We describe what it already buys over the smaller field. The [prime-tail test](SYMMETRIC-FOURTH-PRIME-TAIL.md) is independent of that implication.

Let $L/F$ be cyclic cubic with generator $\theta$ and associated Hecke character $\delta$ of $F$. Let $\pi$ be a unitary cuspidal representation of $\mathrm{GL}_2/L$ with central character $\omega$, cuspidal symmetric cube $S$ and cuspidal $B=\mathrm{Sym}^4\pi\otimes\omega^{-2}$. Suppose $B^\theta=B$, while the three conjugate adjoints are pairwise unrelated by Hecke twists. All identifications of tensor products and powers below are at good places unless a global representation has explicitly been constructed.

## 1. Normalize once, not pair by pair

Write $S^\theta\simeq S\otimes\mu^3$, $\mu^2=\omega^\theta/\omega$ by the global twist argument. The cyclic product $m=\mu\mu^\theta\mu^{\theta^2}$ satisfies $m^2=1$ and $S\simeq S\otimes m^3$. A nontrivial quadratic self-twist would contradict cuspidality of $B$ by [Kim–Shahidi, Theorem 3.3.7(3)](https://www.math.purdue.edu/~fshahidi/articles/Kim%20%26%20Shahidi%20%5B2002%2C%2021pp%5D---Cuspidality%20of%20symmetric%20powers%20with%20applications.pdf#page=9). Thus $m=1$.

Use the single character
$$
\beta=(\omega\mu)^\theta,\qquad \pi_*=\pi\otimes\beta .
$$
In fact $\beta^\theta/\beta=(\mu^\theta)^2\mu^{\theta^2}/\mu^\theta=\mu^{-1}$ and $\beta^2=\omega^\theta\omega^{\theta^2}$. Consequently
$$
(\mathrm{Sym}^3\pi_*)^\theta=\mathrm{Sym}^3\pi_*,\qquad
\omega_*=\omega\omega^\theta\omega^{\theta^2}=\mathrm{BC}_{L/F}(\Omega),\qquad
\Omega=\omega|_{C_F}.
$$
Here $C_F$ maps to $C_L$ by extension of idèles; the last identity is the norm formula. The three adjoints $A_i=\mathrm{Ad}(\pi_*^{\theta^i})$ and $B$ have not changed. The new forms really are conjugates. **The GL₂ form has not descended**: its adjoint is not invariant.

This normalization also respects arbitrary initial twists. For $\pi\otimes\nu$ one can use $\mu\,\nu^\theta/\nu$. The new normalized form is $\pi_*$ twisted by $\nu\nu^\theta\nu^{\theta^2}$, itself a base change.

## 2. A symplectic descent with prescribed multiplier

Put $W=\mathrm{Sym}^3\pi_*\otimes\omega_*^{-1}$. Its exterior square at good places is $\omega_*\otimes(1\boxplus B)$. The invariant cusp $W$ descends to a cusp $W_F$ on $\mathrm{GL}_4/F$, unique up to powers of $\delta$ by [Henniart, Theorems 1–2](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=5).

Take the exterior-square transfer of Kim (JAMS 16 (2003), 139–183; see [Gee–Taïbi, §1 and Remark 7.3.2](https://www.numdam.org/item/10.5802/jep.99.pdf#page=45)) of $W_F$. On base change its isobaric constituents have ranks $1,5$ by good-place compatibility and isobaric strong multiplicity one. Neither can be produced by a splitting cusp: a cusp splitting under cubic base change contributes **three** equal-rank constituents. Hence the transfer already has one character and one degree-five cusp over $F$. Equivalently one can first base change the unitary cuspidal parts and retain their real norm exponents; matching the unitary constituents over $L$ forces those exponents to vanish.

The character is $\Omega\delta^j$. Twisting $W_F$ by $\delta^k$ changes $j$ by $2k$, so exactly one descent has
$$
\wedge^2W_F=\Omega\boxplus(\Omega\otimes B_F),\qquad \mathrm{BC}_{L/F}(B_F)=B.
$$
The twisted exterior-square pole gives a globally generic cuspidal $\mathrm{GSp}_4/F$ partner with multiplier character $\Omega$ by [Gan–Takeda, Theorem 12.1](https://arxiv.org/pdf/0706.0952#page=30). This is a descent of the normalized cube, not an assertion that it is a symmetric cube of a form over $F$.

## 3. The degree-six orbit and a degree-24 product

Write $\mathrm{AI}$ for cyclic automorphic induction and set
$$
V=\mathrm{AI}(\pi_*),\qquad J=\mathrm{AI}(A_0),\qquad
P=\pi_*\boxtimes(\pi_*^\theta)^\vee,\qquad D=\mathrm{AI}(P).
$$
These have ranks $6,9,4,12$. The first two are cuspidal by orbit size. The [GL₂ tensor-product theorem of Ramakrishnan](https://arxiv.org/abs/math/0007203) gives cuspidality of $P$ since both forms are nondihedral and not twist-equivalent. Its good exterior square is $A_0\boxplus A_1$ because the determinants agree. Hence $P$ has orbit size three as well, and $D$ is cuspidal. Use [Henniart, Theorems 1–4](https://numdam.org/item/10.24033/bsmf.2622.pdf#page=6) for the cyclic induction assertions.

There is an explicit weak tensor-product transfer for this particular pair:
$$
W_F\otimes V^\vee
\quad\leadsto\quad J\boxplus B_F\boxplus (B_F\otimes\delta)\boxplus(B_F\otimes\delta^2).
$$
Indeed the projection formula for induced local parameters reduces the left to induction of $W\otimes\pi_*^\vee=A_0\oplus B$ by Clebsch–Gordan. Inducing the restriction of $B_F$ gives its three twists. This proof works at inert as well as split good places; matching only after base change would not suffice.

Two further weak transfers are
$$
(\wedge^2 V)\otimes\Omega^{-1}\ \leadsto\ 1\boxplus\delta\boxplus\delta^2\boxplus D,
\qquad
(\mathrm{Sym}^2 V)\otimes\Omega^{-1}\ \leadsto\ J\boxplus D.
$$
For a split prime expand the three blocks. At an inert prime take the three coset spaces in the induction. The within-block terms are the inductions of the determinant and the symmetric square respectively. For both operations the cross terms form one induced orbit of pair tensors: orient the pairs $(0,1),(1,2),(2,0)$ so cyclic rotation introduces no sign. The stabilizer acts on the first pair by the two conjugate parameters; twisting by $\Omega^{-1}$ changes the second to its dual. This gives $D$ in each case. Ranks check: $15=3+12$ and $21=9+12$.

## 4. What not to infer

The new comparison objects are genuine automorphic representations under the stated assumptions, but the three displayed identities are already forced by induction and the given good parameters. For example the partial Rankin product for $W_F\times V^\vee$ simply factors into the four standard functions above. Computing that same factorization again does not control the non-tempered tail. A useful next argument would have to exploit a further global constraint, not the existence of the descent alone. No global GL₂ descent, upper bound or exclusion of general Maass coincidences is claimed.
