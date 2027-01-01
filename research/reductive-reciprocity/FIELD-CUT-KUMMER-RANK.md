# Recovering a polarized double string from local representations

## 1. What is being counted

Let $F$ be totally real of degree $r$, and $E/F$ quadratic CM, unramified at finite places. Then $r$ is even by evaluating the quadratic idèle character on $-1$. Fix a finite set $S$ of inert finite places of $F$. Write $e=\epsilon_\ell$ with Hodge–Tate weight $-1$, and fix geometric characters of $\Gamma_E$ with $xx^c=e$, $yy^c=1$, in the regular double string of [the field criterion, §1](https://github.com/jawest/langlands-atg/blob/c65143eedf3eb1aa49a2b81c28d4f200cc9f2cc4/research/reductive-reciprocity/FIELD-CUT-U3-FIELDS.md). In particular the three characters below are globally distinct. We study symmetric conjugate-dual geometric lifts
$$
 R=y\oplus xe^{-1}V,\qquad 0\to e\to V\to1\to0
$$
with ordinary monodromy of rank one exactly over $S$. We count underlying representations with a polarization **existing**, without a chosen form, lattice or basis. The separated shape is a hypothesis.

One mark is the isomorphism class of the **full** restriction of $R$ at one $w\mid v\mid\ell$ of $E$. Different places have independent isomorphisms. Marking the other place over a split $v$ adds nothing. We ask for uniform recovery, meaning injectivity on the entire fixed-switch family, including the split answer when available. We also give the fibre at a specified answer.

**Main result.** For $\mathbf Q_\ell$ extension coefficients at fixed $\ell$, the minimum number of marks for uniform recovery is always **one or impossible**. Put
$$
 g=\#\{v\mid\ell\},\quad d_v=[F_v:\mathbf Q_\ell],\quad
 H=S\cap\{v\mid\ell\},\quad h=|H|,\quad u=|S|-h.
$$
One suffices exactly when Leopoldt holds for $(F,\ell)$ and one of the following holds.

* $g=1$ and $u\le1$.
* $g=2$, $u=0$ and one place has degree one and is outside $S$. Mark the other place.

In every other case even all the marks fail. The result persists over finite coefficient extensions and over the algebraic closure with finite fields of definition. For abelian $F/\mathbf Q$ it is unconditional without a conjectural rank input. In contrast, for rational Kummer classes one mark over any switch always suffices. With no switches, two marks at different rational primes can solve a problem that neither prime solves on its own.

## 2. From the sign to a local linear map

Here are details extending [the separated calculation](https://github.com/jawest/langlands-atg/blob/c65143eedf3eb1aa49a2b81c28d4f200cc9f2cc4/research/reductive-reciprocity/FIELD-CUT-U3-KUMMER.md). Use $K=\mathbf Q_\ell$ first for extension coordinates, allowing scalar extension for the fixed characters. In $H^1(E,K(1))$ the action of a complex conjugation is $k(g)\mapsto-k(cgc^{-1})$. The isolated line cannot pair with the other two factors globally. Since $V^\vee e\simeq V$, a nonsplit conjugate-dual extension requires a stable class line. Average the cocycle into its eigenspace. For eigenvalue $+1$, conjugation of $V$ is implemented by $C=\mathrm{diag}(-1,1)$ in the triangular basis. The determinant form $J$ gives the symmetric pairing $JC^{-1}$ after twisting since $(xe^{-1})(xe^{-1})^c=e^{-1}$. For eigenvalue $-1$ the implementing matrix is identity, giving only the alternating pairing since the nonsplit endomorphisms are scalars. This works also at two. The split case admits the symmetric pairing. Inflation–restriction identifies the positive space with $H^1(F,K(1))$.

Kummer theory and the valuation conditions leave
$$
 A_K=\mathcal O_{F,S}^{\times}\otimes K,\qquad n=\dim A_K=r-1+|S|.
$$
Indeed the principal divisor group away from $S$ is free and of finite index in the divisor group. The sequence with kernel the $S$-units splits abstractly, and after $\ell$-adic completion and inverting $\ell$ the finite index disappears (use the class group exponent). Completed divisors inject into the product of their coordinates by reduction modulo every $\ell^m$. Away from $\ell$ the rational local class is the valuation. Above $\ell$ all classes are semistable with crystalline subspace the units, by [Brinon–Conrad, Lemma 8.3.9 and Example 9.2.8](https://math.uchicago.edu/~drinfeld/p-adic_periods/Brinon%2BBrian_Conrad.pdf#page=125). Thus the twisted ordinary WD arrow is nonzero exactly for nonzero valuation. Scalar extension preserves these assertions. All the resulting classes are geometric.

An extension with identified ends is a vector $a\in A_K$ with $\mathrm{ord}_v a\ne0$ for every $v\in S$. Forgetting identifications gives its line, or zero separately. Indeed a nonsplit extension has unique simple submodule and automorphisms of the two ends act by a scalar ratio. Locally one may cancel the common $y$ even if some local characters coincide, by Krull–Schmidt for finite dimensional representations (use the finite dimensional image algebra on their direct sum). The two ends remain distinct since the cyclotomic character is locally nontrivial. Restriction from $F_v$ to $E_w$ is injective on cohomology by corestriction. Thus the mark is precisely zero or the line of
$$
 L_v a=\begin{cases}(\log_\ell a,\mathrm{ord}_v a)&v\in H,\\ \log_\ell a&v\notin H\end{cases}
 \quad\text{in}\quad B_v=F_v\oplus K^{\mathbf1_{v\in H}},
$$
where the second slot is present only at a switched $v$, and $\log_\ell\ell=0$. This is the usual local Kummer identification by units and a uniformizer, with the logarithm on deep units an isomorphism onto an open lattice. For larger coefficients tensor the whole target over $\mathbf Q_\ell$. Linear dependence of two base vectors descends under scalar extension. A line here retains relative coordinates across all local embeddings.

## 3. Exact rank and the loss of scales

Let $L=\bigoplus_{v\mid\ell} L_v$, and let $\delta$ denote the Leopoldt defect, the kernel dimension of the combined logarithm on global units tensored with $K$. Taking the log of the absolute rational norm gives
$$
 \sum_{v\mid\ell}\mathrm{Tr}_{F_v/K}\log_\ell a
 =\sum_{\mathfrak p\in S,\ \mathfrak p\nmid\ell}
    \mathrm{ord}_{\mathfrak p}(a)\log_\ell N\mathfrak p .
$$
Every coefficient on the right is nonzero. The $S$-valuations are jointly onto by class group finiteness. This gives three cases.

* For $u=0$, $\dim\ker L=\delta$. When $\delta=0$ the image is the entire trace-sum hyperplane by dimensions.
* For $u=1$, again $\dim\ker L=\delta$, since the one missing valuation is recovered by the trace. When $\delta=0$ the image is the whole product.
* For $u\ge2$ the kernel has dimension at least $u-1$ by dimensions, independently of Leopoldt.

A nonzero kernel destroys injectivity even for all marks. For $S=\varnothing$ compare zero with a kernel vector. Otherwise perturb a vector in the switch open by a kernel vector, avoiding finitely many scalars and choosing the original vector outside the kernel. Such a choice exists because $n\ge2$ and a global nontorsion unit has nonzero local log. Thus **with identified ends**, or with just one common scale across the local tuple, the minimum under Leopoldt is $g$ for $u=1$, and $g-1$ for $u=0$ if a degree-one unswitched block exists, otherwise $g$. Indeed projecting the trace hyperplane loses no information exactly when the omitted space has dimension at most one and trace injects on it. For $u\ge2$ or positive defect no such minimum exists.

Now let each mark have its own scale. Under Leopoldt with $u\le1$, let $m$ be the number of nonzero blocks of a specified nonzero answer, with all places marked. For $u=1$ the fibre dimension is $m-1$. For $u=0$ it is
$$
 m-1-\mathbf1_{\text{some block has nonzero trace}} .
$$
Indeed write the marked vectors as $t_v b_v$ for fixed nonzero representatives and $t_v\ne0$. Divide out by one simultaneous scalar. The trace equation imposes exactly the displayed extra condition when present. For $u=1$ nonvanishing of the total trace is open and ensures the outside switch. These fibres are open subsets of projective linear spaces, so dimension zero gives a single point for consistent data. Zero is recovered separately when $L$ is injective.

For $g\ge3$ choose all blocks active and the switch conditions satisfied, possible by avoiding finitely many proper subspaces. The dimension is positive. For $g=2,u=1$ the same argument works. For $g=2,u=0$ choose both blocks nonzero of trace zero whenever possible, taking nonzero valuations on switched blocks. This fails exactly when one block is degree one unswitched, in which case the single remaining projection already injects linearly. For $g=1$ there is only one scale. Finally zero marks never suffice since there is a split and a nonsplit answer for empty $S$, and positive projective dimension otherwise. This proves the main result. In particular two marks can generically succeed at $g=2,u=0$ while failing uniformly.

## 4. Rational classes and a test for arbitrary sets of marks

Take $A_{\mathbf Q}=\mathcal O_{F,S}^\times\otimes\mathbf Q$ in place of $A_K$. This compares algebraic Kummer inputs at different coefficient primes by using the **same** vector everywhere. It makes no identification between arbitrary $\ell$-adic extension spaces. Proportional rational vectors over any coefficient extension are already proportional over $\mathbf Q$ by minors.

Every single $L_v$ is injective on rational vectors. Clear denominators. Vanishing implies valuation zero (automatic off $S$) and local torsion by the logarithm, hence global torsion. This proves recovery with identified ends, and separates split from nonsplit. If $v\in S$, proportionality locally forces the scalar to be the rational ratio of valuations, so one such mark recovers the global line. In fact a single embedded logarithm divided by the nonzero valuation suffices there. At an unswitched degree-one place every nonzero rational vector has the same local line.

For either coefficient problem there is an exact criterion beyond dimension heuristics. For marks $T$ and a given admissible $a$ compute over the **global** scalar field $k$ ($\mathbf Q$ or $\mathbf Q_\ell$)
$$
 D_T(a)=\bigcap_{v\in T} L_v^{-1}\big(\mathbf Q_{\ell(v)}L_v a\big)
 \ \subset A_k.
$$
The span of zero means zero. For nonzero $a$, projectivize this space, remove switch hyperplanes and the kernels for marks that should be nonzero, and include split separately if allowed and indistinguishable. For zero just test the joint kernel. This follows by the independent local isomorphism test. Equivalently, two distinct nonsplit classes collide somewhere in the family exactly when a $k$-plane of dimension two exists on which every marked image spans dimension at most one **over its local field of coefficients**, and which lies in no switch hyperplane. Pick two independent points avoiding all proper kernels and switch hyperplanes. This gives a sharp minimum by testing subsets, as an exact rank condition, without promising decidability of rational relations between periods by finite precision. In particular it is wrong to combine two logarithm columns at different marks into one projective column.

### An unconditional abelian refinement for empty switches

For the transcendence inputs see [Brumer, Mathematika 14 (1967), 121–124](https://doi.org/10.1112/S0025579300003703) and [Dasgupta, *Ranks of matrices of logarithms of algebraic numbers I*, §§4–5, especially Theorems 4.3 and 4.10 and the proof of Theorem 4.2](https://sites.math.duke.edu/~dasgupta/papers/Baker.pdf). We use Leopoldt for abelian extensions of $\mathbf Q$ and the $p$-adic six exponentials consequence that a rank-one $2\times3$ matrix of logarithms of algebraic numbers has dependent rows or dependent columns over $\mathbf Q$.

Let $F/\mathbf Q$ be abelian with group $G$, $D$ the common decomposition subgroup over $\ell$, $g=[G:D]$, and $S=\varnothing$. For **rational lines** the following hold.

1. If $g=1$ one mark suffices. If $g\ge3$ all marks over $\ell$ fail. Indeed the units of $F^D$ have rank $g-1$ and lie locally in $\mathbf Q_\ell$ at every such place.
2. If $g=2$ and $|D|$ is even all marks fail. A nontrivial sign character of $D$ has multiplicity two on rational units. Both dimensions land locally in the same one-dimensional sign space at each place by the normal basis theorem. Here and below the rational unit module restricted to $D$ is $g$ regular modules minus one trivial line, by the equivariant archimedean Dirichlet logarithm and rational character theory.
3. If $g=2$ and $\gcd(|D|,6)=1$, **one** mark suffices, even if $\ell$-adic lines cannot be recovered. For $g=2$ and $|D|$ odd divisible by three, every possible collision already comes from the nontrivial order-three part of a cyclic sextic subfield, as detailed below.

For the last assertion let independent rational units in tensor notation $a,b$ collide at one place, so $\log b=t\log a$ in $F_v$ with $t\in\mathbf Q_\ell\setminus\mathbf Q$. The same relation holds for every corresponding pair of $D$-translates. If three translates of $a$ were rationally independent, their logs would be independent over $\mathbf Q$ by single-place injectivity. Their logs and those of the corresponding translates of $b$ would contradict six exponentials. Hence $\mathbf Q[D]a$ has dimension at most two, and $a,b$ have identical annihilators in $\mathbf Q[D]$ by the same injectivity. The trivial projection must vanish on both, since the trivial summand has dimension one and a nonzero projection would force a rational ratio. For odd $D$ the only remaining rational simple module of dimension at most two comes from an order-three quotient (cyclotomic degree two). Thus both vectors are fixed by the same index-three subgroup $D_0$ of $D$. Invariants on rational units are units of the fixed field by averaging and norm. The field $F^{D_0}$ is cyclic sextic, since $G/D_0$ is abelian of order six.

For a concrete strict separation take $F$ to be the compositum of $\mathbf Q(\sqrt3)$ and $\mathbf Q(\zeta_{11})^+$, and $E=F(i)$. The same unramified base change argument as in §5 applies. At 13 the quadratic field splits ($4^2\equiv3$), and $13\equiv2\bmod11$ has order five modulo sign since $2^5\equiv-1\bmod11$. Thus $g=2$ and $|D|=5$. One mark recovers every rational unit line, while both marks together fail on $\mathbf Q_{13}$-lines.

Returning to the order-three exception, in each such sextic field take a rational basis of the four-dimensional kernel of the norm on rational units to its quadratic subfield. Write its four local logs in a basis of the trace-zero part of the cubic completion as a $2\times4$ matrix $M_v$. The local degree is three because the decomposition group maps onto $D/D_0$. For any nonempty subset of the two marks, failure is equivalent to existence for one such field of a nonzero rational decomposable $z\in\bigwedge^2\mathbf Q^4$ with
$$
             (\bigwedge^2 M_v)z=0
$$
at each selected place. Necessity follows from the reduction and sufficiency by taking the two rational generators of the plane. This leaves a genuine quadratic logarithm test. No four exponentials conjecture is used to decide it. The $\mathbf Q_\ell$ theorem has no such exception.

## 5. A biquadratic test with actual switch sets

Take $F=\mathbf Q(\sqrt3,\sqrt7)$ and $E=F(i)$. The biquadratic discriminant of $\mathbf Q(\sqrt3,i)$ is $12(-4)(-3)=12^2$, and finite étaleness survives base change. For $S=\varnothing$ use
$$
 U_3=2+\sqrt3,\qquad U_7=8+3\sqrt7,\qquad U_{21}=55+12\sqrt{21}.
$$
All have norm one in their quadratic fields, are nontorsion, and span the three distinct nontrivial character lines. Their logs are nonzero at each place. At two the classes $3,7,21$ are nonsquares in $\mathbf Q_2$ by reduction modulo eight, hence there is a unique degree-four place. Its three log vectors are independent by their distinct characters, giving a direct proof of recovery there. The relative extension splits there since $-7$ is a dyadic square.

At 5 the signs on $\sqrt3,\sqrt7$ are $(-,-)$ and at 11 they are $(+,-)$. Both give two quadratic places. At either prime the two units with negative sign span a collision plane at **every** place above it, even over $\mathbf Q$. Conversely a rational collision plane must project trivially to the positive unit line. Otherwise a nonzero rational vector in the kernel of this projection has nonzero purely negative log, while a vector with nonzero positive projection has nonzero positive log. These cannot be proportional. Thus the only possible planes are respectively $\langle U_3,U_7\rangle$ and $\langle U_7,U_{21}\rangle$ in additive notation. Their intersection is a line. **Among places over 5 and 11 the sharp rational minimum is two, one over each.** No single unramified rational prime works here, since its decomposition group has order at most two. This argument compares common rational inputs only.

For a switched test, 47 splits completely in $F$ and each of its four places is inert in $E/F$. Take $S$ to be one orbit of two of these places under $D_5$. With coefficient prime 47 one switched mark determines every rational answer, while even four marks fail on $\mathbf Q_{47}$-lines. At two, $u=2$ already defeats linear recovery over $\mathbf Q_2$. At five even rational recovery fails with both marks. Indeed $F^{D_5}=\mathbf Q(\sqrt{21})$, and $S$ lies over one of its primes. A generator of a principal positive power of that prime and its product with $U_{21}$ meet both switch requirements and are independent, yet their local logs lie in $\mathbf Q_5$ at both places.

These two switch sets can be tested on the same regular input. On $\mathbf Q(i)$ take the algebraic Hecke character given on ideals prime to $(1+i)$ by their unique generator congruent to one modulo $(1+i)^3$. The four units map bijectively to the units of this residue ring, giving existence and multiplicativity since the ring of Gaussian integers is principal. Take its $\ell$-adic avatar $\psi$ in the convention with $\psi\psi^c=e$ (invert if needed). This identity follows on good primes by multiplying conjugate generators and then by density. Its labelled exponents are $1,0$ in some order by the infinity type. Set $x=(\psi^3/e)|_{\Gamma_E}$ and $y=1$. Then $xx^c=e$ and the exponents of $x$ are $2,-1$, constant on embeddings above each fixed embedding of $\mathbf Q(i)$. The three exponents are distinct at every label. WD ramification can occur only above two, which splits relatively. With orientation $i$, the field constant is $4/2$ modulo two and the number of positive $d_j=2P_j(x)-1$ is zero or four. Thus both sets pass the even parity test of the cited field criterion, conditional on its packet inputs.

Reproducible small checks in Python follow.

```python
for p, signs in [(5, (-1,-1)), (11, (1,-1)), (47, (1,1))]:
    assert tuple(1 if pow(a,(p-1)//2,p)==1 else -1 for a in (3,7)) == signs
assert 47 % 4 == 3 and (-7) % 8 == 1
assert all(a*a-d*b*b == 1 for d,a,b in [(3,2,1),(7,8,3),(21,55,12)])
```

## 6. Boundary of the result

The semisimple rule first tests regularity, the character identities and the global parity of the chosen packet members. The extension calculation adds a description of the possible ordinary monodromy lifts and the precise information retained by marking full local representations. Every switch set has such geometric lifts whether or not it passes parity. Ordinary WD and labelled weights alone do not choose among them. No automorphic construction selecting one extension, general classification of nonseparated lifts, or canonical comparison of independent coefficient fields is asserted. The recovery theorems use no conjectural automorphic correspondence.
