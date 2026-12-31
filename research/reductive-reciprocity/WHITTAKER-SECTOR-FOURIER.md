# Whittaker coefficients as a Fourier transform on the norm obstruction

**Research draft.** [Independent model review](https://github.com/jawest/langlands-atg/blob/de1fcd5d19336df39799d7467530a4af14de4648/research/reductive-reciprocity/WHITTAKER-SECTOR-FOURIER-REFEREE.md) supports the claims under the companion inputs. Why can one generic representation occur many times if the Whittaker model is unique? The local model is a line, but the global datum can vary without changing its local orbit. On the determinant-norm groups below, varying it through one such fibre reads off the entire multiplicity space.

This generalizes the [two-by-two calculation in §4.6 of the sector comparison](https://github.com/jawest/langlands-atg/blob/050d2ad35240c8ded30515fc16b2fdcb36284fe5/research/reductive-reciprocity/FULL-KNOT-LS-SECTOR-COMPARISON.md). Section 5 below repairs the non-norm argument in §4.1 of that comparison.

## 1. Statement

Keep the notation and restriction argument of [the full-knot note, §§1–3](FULL-KNOT-CUSPIDAL-MULTIPLICITY.md). In particular $K/F$ is abelian of degree $d\mid n$, $n\ge2$, and
$$
 H=\{(g,p):\det g=Np\}/\{(aI,a^{n/d})\},\qquad
 D=(F^\times\cap NJ_K)/NK^\times .
$$
Fix a unitary central character $\omega$, an extension $\xi$ to $C_K$, and an irreducible occurring cusp $\sigma$ of $H(\mathbf A_F)$. Use the convention $f(\gamma g)=l([\det\gamma])f(g)$ in the matrix model for sector $l$. Let $S\subset D^\vee$ be the sectors containing $\sigma$. By the companion argument each gives one copy, so the multiplicity space has dimension $m=|S|$.

There is a rational Whittaker datum $\psi$ for which $\sigma$ is locally generic everywhere. Choose **any** such datum. For $a\in D$ choose a rational representative $x_a$ and an idèle $p_a$ of $K$ with $Np_a=x_a$. Put
$$
 t_a=\mathrm{diag}(x_a,1,\ldots,1),\qquad c_a=[t_a,p_a],\qquad
 \psi_a(u)=\psi(t_a u t_a^{-1}).
$$
These give all the rational Whittaker data in this single everywhere-local orbit, once up to rational conjugacy.

Choose sector embeddings $\iota_l$ of $\sigma$ into cusp forms. Evaluate global coefficients at the identity on smooth vectors, using $\psi^{-1}$ in the integral. After rescaling the embeddings and identifying the local model lines by $c_a$, the matrix of coefficients is
$$
                     (l(a)^{-1})_{a\in D,\ l\in S}.
$$
In particular it has rank $m$. Every nonzero embedded copy is globally generic for **some** datum in this fibre. A fixed datum gives a single nonzero linear functional on the multiplicity space, with kernel dimension $m-1$. Precisely $m$ suitably chosen data suffice to detect every copy, and fewer never do.

## 2. Finding a common datum

Here are the input details. We use global genericity of cuspidal GL representations (the Shalika–Piatetski-Shapiro Fourier expansion), local Whittaker uniqueness, and the support projection in the companion note. Fix one contributing GL cusp $\pi$ in one sector. Write $A=\mathrm{Gal}(K/F)$ additively, $D_v\subset A$ for the local decomposition group (not a local knot), and $X_v\subset D_v^\vee$ for the determinant self-twists of $\pi_v$ through that group.

Start with a standard global character of the upper unipotent group. Its normalized local self-intertwiners distinguish the local constituents by elements of $X_v^\vee$. Conjugating the datum by $\mathrm{diag}(x_v,1,\ldots,1)$ moves the generic constituent by evaluation of the local Artin symbol on $X_v$ (or inverse evaluation, with the opposite intertwiner convention). Indeed translating the functional across a self-intertwiner multiplies it by that determinant character. Thus the symbols making our constituent generic form one coset $a_v+X_v^\perp$ inside $D_v$, and we may take $a_v=0$ almost everywhere.

Can we choose these symbols to come from **one rational number** in $F^\times$? The only obstruction is $\sum_v a_v$ modulo $\sum_v X_v^\perp$ in $A$. In fact a finite list with sum zero, padded by zeros elsewhere, is the list of local symbols of a rational element: lift it to an idèle, then use the global Artin kernel $F^\times NJ_K$. The annihilator of the correction subgroup is
$$
 \{\chi\in A^\vee:\chi|_{D_v}\in X_v\text{ for every }v\},
$$
exactly the global self-twists through $A$ by local factorization and GL multiplicity one. Evaluation on the sum is precisely the product of the constituent labels, possibly inverted. It is trivial by occurrence. Finite abelian duality removes the obstruction. This proves existence of $\psi$ without assuming genericity of the downstairs realization in advance.

Once a global datum works locally everywhere, it works on **each sector embedding**. In any contributing GL cusp its Whittaker functional is nonzero for that rational datum, and supported on the unique restricted constituent admitting the local functionals. The support projection by determinant characters preserves the coefficient at identity since unipotents have determinant one. Restriction to the matrix subgroup and restoration of the sector and torus characters leave that coefficient unchanged. Hence the chosen constituent has nonzero coefficient in that sector.

## 3. The fibre and its matrix

For the standard Borel, a nondegenerate character is specified by nonzero rational coefficients on the simple roots. The diagonal matrices of $\mathrm{GL}_n(F)$ act transitively, with scalar stabilizer; the unipotent part of the Borel acts trivially on these coefficients. The rational matrix lifts of the diagonal in $H$ are exactly those with determinant in $NK^\times$. Scalars have determinant in $F^{\times n}\subset NK^\times$. Locally the same argument uses local norms. Thus the fibre of the local-orbit map is a torsor for $D$ (local norm preimages can be taken integral almost everywhere).

Write $\phi([g,p])=\xi(p)f(g)$ in sector $l$. The left-translation rule gives $\phi(c_a h)=\xi(p_a)l(a)\phi(h)$. Substituting $u'=t_a u t_a^{-1}$ in the coefficient integral preserves the probability measure on the compact unipotent quotient because $t_a$ is rational. Therefore
$$
 W_{\psi_a}(\phi)(1)=\xi(p_a)^{-1}l(a)^{-1}W_\psi(\phi)(c_a).
$$
Fix a nonzero abstract functional $\Lambda$ for $\psi$. By uniqueness and §2 rescale each $\iota_l$ so $W_\psi(\iota_l v)(1)=\Lambda(v)$. Identify the line for $\psi_a$ by $\xi(p_a)^{-1}\Lambda\circ\sigma(c_a)$. The displayed identity gives the claimed matrix, including its inverse sign. No canonical unitary normalization of the embeddings is asserted. Changing the norm lift multiplies the translated functional by a central scalar cancelled by the $\xi$ factor.

The columns are orthogonal by character orthogonality. In fact if $y_a$ denotes the resulting coefficient scalar for an embedding $\sum_l b_l\iota_l$, then
$$
                 b_l=|D|^{-1}\sum_{a\in D}l(a)y_a.
$$
Selecting independent rows proves sufficiency. Fewer than $m$ cannot suffice even if data from other orbits are allowed, since each gives at most one independent functional. A nonzero coefficient on a realization means the functional is not identically zero there, not that it is nonzero on every vector.

## 4. Two extreme patterns

* In the maximal free-orbit construction the Fourier matrix is square. For any one chosen datum there is a line of embeddings invisible to all the **other** data in the fibre.
* In the [repeated-block case](REPEATED-BLOCK-MISSING-SECTOR.md), $D=C_p$ and a single column is missing. The coefficient vectors satisfy one relation, whose coefficients are all nonzero (the omitted Fourier character). Thus **any** $p-1$ rows suffice. For rank nine, two of the three data always recover the two copies.

For a general set of columns the least support size of a nonzero column combination is exactly the smallest number of readings whose deletion can destroy recovery. In the [composite repeated-block family](COMPOSITE-SECTORS-AND-LOST-READINGS.md), the number of columns is $\varphi(b)$ and this least support is $2^{\omega(b)}$, with $\omega(b)$ the number of distinct prime divisors. In particular “any two” fails already for two copies on a knot of order four.

This distinguishes the sector count from genericity with one fixed character. Compare [Labesse–Schwermer, §§5.1, 5.4–5.5](https://arxiv.org/pdf/1812.03033#page=10): their proof of Theorem 5.4.1 fixes an upstairs central character. We keep the extended-character summands separate and sum them for the fixed downstairs centre. We do not need an assertion about the intended scope of the journal statement.

## 5. The two signs over the rationals

For $K=\mathbf Q(\sqrt{13},\sqrt{17})$ take $n=4$. All decomposition groups are cyclic of exponent two, so 25 is locally a norm everywhere. Here is a direct check that it is not a global norm. Write $L=\mathbf Q(\sqrt{13})$, with involution $\theta$. If $z=N_{K/L}x$ has norm 25 to $\mathbf Q$, Hilbert 90 gives
$$
                        z=5\,t/\theta(t),\quad t\in L^\times .
$$
It is **not** enough to argue that $(z)=(5)$: opposite valuations at split primes can cancel for fractional ideals. For example $t=6+\sqrt{13}$ has norm 23 and gives such a discrepancy.

Let $s_w(y)=(y,17)_w$ over $L$. At any place fixed by $\theta$ the vertical extension splits by local cyclicity, so $s_w(t)=1$. At a split pair $w,\theta w$ the local norm condition for $z$ gives
$$
                    s_w(t)s_{\theta w}(t)=s_w(5).
$$
Among these pairs only the pair above 17 contributes $-1$: $5$ is a nonsquare modulo 17, the prime 5 is inert in $L$, 2 is inert as well, and elsewhere we have units at odd unramified places or positive real numbers. Multiplying over pairs contradicts Hilbert reciprocity for $(t,17)$ over $L$. Thus $[25]$ generates the knot of order two.

The two data may therefore be taken with first simple-root coefficients 1 and 25. For a maximal example the two rows are $(1,1)$ and $(1,-1)$. The line missed by the first is precisely the one picked out by the second.

## 6. Three concrete readings in rank nine

The first simple-root coefficients can be taken to be **1, 7, 49**. In the [rank-nine repeated example](REPEATED-BLOCK-MISSING-SECTOR.md#5-examples), write $u,v$ for the coordinates of an embedding in the two contributing sectors. Divide each row by its first entry and let $\zeta$ be the ratio of the second entry to the first in the row for 7. The readings are
$$
 \begin{array}{c|c}
 1 & u+v\\
 7 & u+\zeta v\\
 49 & u+\zeta^2 v .
 \end{array}
$$
Here $\zeta$ is a primitive cube root because the two characters are distinct and $[7]$ generates $D$. The difference of any two readings determines $v$ and then either reading determines $u$.

**Why 7?** Put $L=\mathbf Q(\alpha)$ with $\alpha=\zeta_7+\zeta_7^{-1}$ for a primitive seventh root of unity. Let $M$ be the cubic subfield of $\mathbf Q(\zeta_{181})$ and $K=LM$. Each conductor splits in the other cubic: $181\equiv-1\bmod 7$ and $7^{60}\equiv1\bmod181$. All decomposition groups are cyclic, so the knot has order three by [Tate's formula as recalled in Frei–Loughran–Newton, Theorem 6.1](https://arxiv.org/pdf/1508.02518#page=34).

The minimal polynomial $X^3+X^2-2X-1$ gives $N_{L/\mathbf Q}(2-\alpha)=7$. At 7 the other field splits, so this already gives a local norm from $K$. At 181 the unit 7 is a cube by the residue test and Hensel lifting, hence a norm from the local cubic. At all other finite primes it is an unramified unit, and infinity splits.

Suppose now that $7=N_{K/\mathbf Q}x$. For $\theta(\alpha)=\alpha^2-2$, Hilbert 90 gives
$$
              N_{K/L}x=(2-\alpha)t/\theta(t),\qquad t\in L^\times .
$$
Use additive local Artin symbols $s_w$ for $K/L$, valued in one copy of $\mathbf F_3$. At places above nonsplit rational primes of $L$, the vertical extension splits: the cyclic decomposition subgroup projects onto the order-three group of $L$ and has trivial kernel. For a split triple, order its embeddings by precomposition with $\theta$. If $u_i=s_{w_i}(t)$, the norm equation gives $u_{i+1}-u_i=s_{w_i}(2-\alpha)$ with indices modulo three. Outside 181 the right sides are zero: the only prime dividing $2-\alpha$ lies over 7, and the vertical extension is unramified away from 181. Each such triple contributes zero to the sum of symbols.

Above 181 the completions of $L$ are all $\mathbf Q_{181}$. The vertical cubic is totally tamely ramified, so on units the kernel of its local symbol is exactly the units with cubic residue. Normalize the common symbol by $x^{60}\equiv48^{s_w(x)}\bmod181$ for units. This uses the same generator at the three places because $K/\mathbf Q$ is abelian. The arithmetic is small:
$$
 \begin{array}{c|ccc}
 \alpha\bmod181&37&100&43\\
 (2-\alpha)^{60}\bmod181&1&48&132
 \end{array}
 \qquad 48^2\equiv132,\quad 48^3\equiv1\pmod{181}.
$$
The three symbols of $t$ must therefore be $u,u,u+1$. Their sum is one, contradicting global reciprocity for the principal idèle $t$. Hence 7 is not a global norm. This arithmetic computation gives the row labels; the count of contributing columns still uses the separate occurrence argument.
