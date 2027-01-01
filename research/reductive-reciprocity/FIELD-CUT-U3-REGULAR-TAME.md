# Three distinct tame lines on unramified $U(3)$

> **Research draft.** The passage from the two finite wall ratios to the Plancherel poles in §3, especially at 2, merits independent review. The global example is conditional on this local identification as well as the indicated packet theorem.

## Result

Let $L/k$ be unramified quadratic, with $k$ a finite extension of $\mathbf Q_p$, residue fields $l/\kappa$ of sizes $q^2,q$, and conjugation $c$. Use the quasi-split unitary group $G=U(3)(k)$ and standard untwisted base change. Let $\theta_1,\theta_2,\theta_3$ be **distinct** characters of $l^1=\ker(N_{l/\kappa})$. Inflate to $U(1)(k)$ and put $\alpha_i(a)=\theta_i(a/a^c)$, with reduction implicit. Take the tempered parameter with standard restriction $\bigoplus_i\alpha_i$ and zero monodromy. These hypotheses specify the extension to the unitary parameter up to conjugacy, by uniqueness of each symmetric multiplicity form.

Write $K$ for the stabilizer of a self-dual lattice, $K(n)$ for its principal kernel modulo $\mathfrak p^n$, $J$ for an adjacent nonhyperspecial vertex stabilizer and $J^+$ for its pro-unipotent radical. Write $h_i$ for the label positive on line $i$ and negative on the other two. Set $d=(q-1)(q^2-q+1)$.

| Whittaker-normalized label | $\dim K$-fixed | $\dim K(1)$-fixed | $\dim J^+$-fixed | $\dim K(2)$-fixed |
|---|---:|---:|---:|---:|
| trivial | 0 | $d$ | 0 | $d+q(q^3+1)(q^2-1)$ |
| each of $h_1,h_2,h_3$ | 0 | 0 | $q-1$ | $(q^3+1)(q-1)$ |

In particular the hyperspecial first-level vector counts in label order $(1,h_1,h_2,h_3)$ are **$(3,0,0,0)$ at $q=2$** and **$(14,0,0,0)$ at $q=3$**. All four representations have depth zero. The three nontrivial labels first appear at hyperspecial exponent two. Section 5 gives the dimensions at every exponent.

This completes the missing first-level column in [FIELD-CUT-U3-LEVEL-AUDIT](https://github.com/jawest/langlands-atg/blob/d4ef0fa5a3ab34de7ab78550a6647c5f0f46e426/research/reductive-reciprocity/FIELD-CUT-U3-LEVEL-AUDIT.md). The local proof below uses finite and $p$-adic classification theorems, including the Plancherel comparison. It does not assume depth preservation, a large residue field, or the validity of a December manuscript. It identifies the three nontrivial compact inductions as a set. Matching individual inducing data to individual nontrivial labels is unnecessary for the table and is not claimed.

## 1. Four explicit compact inductions

Use a Witt basis with form $x_1\bar y_3+x_2\bar y_2+x_3\bar y_1$. The two vertex quotients are $U_3(q)$ and $U_2(q)\times U_1(q)$, where subscripts on finite groups denote dimensions. For a list $C$ of $m$ distinct characters of $l^1$, let $R(C)$ be the positive-sign choice of Deligne–Lusztig character for the torus $U_1^m$ in $U_m$ with those characters. Include $R(\varnothing)=1$. The torus is elliptic since its rational split rank is zero, and the stabilizer under permutations is trivial. By [Deligne–Lusztig, *Representations of reductive groups over finite fields*, §§6–8, especially Theorem 8.3](https://annals.math.princeton.edu/1976/103-1/p03) these are irreducible cuspidal, with degree
$$
 \frac{|U_m(q)|_{p'}}{(q+1)^m}=\frac{\prod_{j=1}^m(q^j-(-1)^j)}{(q+1)^m}.
$$
In particular the degrees for $m=1,2,3$ are $1,q-1,d$. Here and below positive sign means choosing the overall sign so the degree is positive.

For $C=\{\theta_1,\theta_2,\theta_3\}$ form, by inflation and compact induction,
$$
 \Pi_K=\mathrm{c\!-\!Ind}_K^G R(C),\qquad
 \Pi_{J,i}=\mathrm{c\!-\!Ind}_J^G
      (R(C\setminus\{\theta_i\})\boxtimes\theta_i).
$$

We record some building details to fix the small-characteristic conventions. In an odd unramified unitary group on $2s+1$ variables use the self-dual lattice function with weights $x_1,\ldots,x_s,0,-x_s,\ldots,-x_1$ on a Witt basis. An alcove has $1/2>x_1>\cdots>x_s>0$. The weights are taken modulo integers for the graded pieces. The zero and half-integral grades are individually self-dual (rescale the pairing by a uniformizer at the half grade), and two opposite other grades give one general linear group over $l$. This yields the reductive quotient: explicitly take the lattices with coordinate ideals $\mathfrak p_L^{\lceil t-x_j\rceil}$ for all weights in the displayed list, and reduce the stabilizer on successive nonzero grades. The kernel acts trivially on the graded spaces. Surjectivity follows by lifting the unitary blocks on the rescaled unimodular summands and the linear blocks together with their inverse adjoints. Unramified unitary models on unimodular lattices are smooth by étale splitting, including at 2. This is the lattice-function description of the Bruhat–Tits filtration, equivalently descent of the split $GL$ lattice chains under unramified extension ([Bruhat–Tits II, §§4.6, 5](https://www.numdam.org/item/PMIHES_1984__60__5_0/)). The stabilizers here are full parahorics. In fact the apartment normalizer acts by integral translations and signed permutations, already the affine Weyl group by reflection in the displayed walls. The bounded centralizer of the split torus is the integral points of a product of induced tori and an unramified norm-one torus, with connected reduction. Thus there is no extra length-zero action. In rank one the tree has valencies $q^3+1,q+1$ by the finite isotropic-line flags.

For any two distinct vertices in the tree the radical at the second intersects the first stabilizer in a group mapping onto the unipotent radical of a proper finite parabolic there. Indeed put them in a common apartment. The root groups giving the direction toward the second vertex at the first have strictly positive affine values at the second. They generate that finite unipotent radical. Consequently a compact induction above has invariants under a vertex radical only from the inducing vertex itself up to translation, and at that vertex they are the original finite module. This follows by evaluating a fixed function at each double coset. The same calculation shows irreducibility: a nonzero submodule contains a function nonzero at the identity after translation, and averaging by the inducing radical preserves that value and leaves only the original summand. Its translates generate. The representations are supercuspidal by compact support of matrix coefficients and are inequivalent by the radical test and distinct $U_1$ factors.

## 2. The packet identification problem

The tempered bijection of [Mok, Theorem 2.5.1 and Corollary 9.2.4](https://arxiv.org/pdf/1206.0882#page=32) gives four characters of the component group $\{\pm1\}^3/\langle(-1,-1,-1)\rangle$, with the generic member trivial. This fact alone gives no reason for any of the four compact inductions above to belong to this packet.

For odd residue characteristic compare [Lust–Stevens, §§5–7 and §9.2](https://arxiv.org/pdf/1611.08421#page=30), [Proc. LMS 121 (2020), 1083–1120](https://doi.org/10.1112/plms.12340). Their unramified-unitary description allocates the three multiplicity-one linear factors to the odd and even dimensions of the two residual spaces. Their odd characteristic hypothesis prevents using that result at 2. We give one argument for both characteristics, replacing the passage from finite Hecke parameters to reducibility by the endomorphism-algebra comparison of Ohara. The key observation is that **the larger Plancherel pole radius already detects inertia**. No choice of quadratic unramified sign in a Hecke generator is needed.

Fix any one compact induction $\pi$ above, and test separately with $\alpha=\alpha_i$ for each $i$. Use the line Levi
$$
 M=L^\times\times U(3)(k)\ \subset\ U(5)(k)
$$
and the inertial class of $\alpha\boxtimes\pi$. At the $U_3$ vertex denote the two lists on the zero and half grades by $C_0,C_{1/2}$. Their sizes are $(3,0)$ or $(1,2)$. In the $U_5$ apartment let the added hyperbolic pair have variable weights $\pm u$, $0<u<1/2$, keeping the old vertex fixed. This edge gives the depth-zero parahoric type with finite cuspidal representation
$$
 \bar\alpha\boxtimes R(C_0)\boxtimes R(C_{1/2}),
$$
where $\bar\alpha$ means the residue character of $l^\times$. At each endpoint the added pair joins the grade of that endpoint. The finite parabolic induction for this wall, ignoring the unchanged factor, is therefore
$$
 \mathrm{Ind}_{P(q)}^{U_{m+2}(q)}
       (\bar\alpha\boxtimes R(C_e)),\qquad
 m=|C_e|,\quad e=0,1/2.
$$
Here $P$ stabilizes an isotropic line. Both endpoint reflections preserve the type. They interchange the added line with its dual, replacing $\bar\alpha$ by its conjugate inverse, which equals itself, and can be represented acting identically on the old space. In the alcove the fixed wall is an end node, and these are precisely the relative longest-element reflections for the two enlargements of the wall.

### Finite degree ratios

The larger constituent degree divided by the smaller at endpoint $e$ is
$$
 p_e=\begin{cases}
 q^3&\theta_i\in C_e,\\
 q&\theta_i\notin C_e.
 \end{cases}                                                     \tag{1}
$$
To verify this twist the finite group by $\theta_i^{-1}\circ\det$. On the line Levi its determinant coordinate is $a/a^q$, so this kills $\bar\alpha$ and translates every old character by $\theta_i^{-1}$. By transitivity of Deligne–Lusztig induction the induced character up to sign is the torus character from one rational hyperbolic pair and the old anisotropic lines. In the dual group the eigenvalue 1 has multiplicity $b=2+[\theta_i\in C_e]$. All remaining eigenvalues are distinct norm-one elements different from 1. Hence the connected centralizer is $U_b$ times one-dimensional unitary factors. Inside $U_b$ the torus of the dual pair is maximally split, with one hyperbolic pair and possibly one further line.

By [Lusztig, *Characters of reductive groups over a finite field*, Main Theorem 4.23](https://press.princeton.edu/books/paperback/9780691083513/characters-of-reductive-groups-over-a-finite-field), Jordan decomposition for connected center matches the Deligne–Lusztig scalar products up to a common sign and scales degrees by the same prime-to-$p$ index. Thus the two degrees have the ratio for the trivial-torus-character induction from a Borel of $U_b(q)$. This is the permutation representation on isotropic lines, doubly transitive by Witt extension. It splits as constants and one irreducible of degree $q$ for $b=2$ or $q^3$ for $b=3$. This proves (1), also when $m=0$. The finite argument uses connected algebraic centers and type A, with no restriction that $q$ be odd or exceed the rank.

## 3. From the walls to actual Langlands parameters

Use [Ohara, *A comparison of endomorphism algebras*](https://doi.org/10.1016/j.jalgebra.2024.07.002), with numbering from [§5, pp. 19–24](https://arxiv.org/pdf/2301.09182#page=19), [§7, Assumptions 7.1 and 7.3](https://arxiv.org/pdf/2301.09182#page=34), [Theorems 7.15, 7.17 and Corollary 7.19](https://arxiv.org/pdf/2301.09182#page=46). We detail the application since extrapolating an odd-$p$ reducibility table to $p=2$ would leave a gap.

* The $U_5$ alcove is triangular with irreducible affine system. The facet is an edge with two missing nodes. Its full stabilizer is the parahoric by §1, verifying 7.1. Its Levi maximal parahoric is $\mathcal O_L^\times$ times the chosen old vertex stabilizer. The enlarged Levi stabilizer replaces $\mathcal O_L^\times$ by $L^\times$. Extending by $\alpha$ gives multiplicity one, verifying 7.3. Its compact induction in the Levi is exactly $\alpha\boxtimes\pi$. The restriction to $M^1=\mathcal O_L^\times\times G$ is irreducible, so 6.1 also holds. One may adjust the unitary base point by an unramified unitary twist as in Ohara §6.
* In Ohara's definition the parameters $p_a$ are the two finite degree ratios, both strictly greater than one by (1). The two allowed wall reflections on the edge line are $u\mapsto-u$ and $u\mapsto1-u$. There is no intermediate wall since the open edge is a facet. They generate the rank-one affine reflection group. Thus the Morris root system is nonempty and Theorem 7.15 identifies a nonempty Solleveld root system. In this rank-one coroot lattice the root pairs to 2 with its generator, so the opposite-wall parameter $p'_a$ is the other endpoint's ratio (Ohara (5.5)–(5.6) and the paragraph following). The unequal case of Corollary 7.19 gives
$$
 q_\alpha=\sqrt{q^3 q}=q^2,\qquad q_{\alpha *}=\sqrt{q^3/q}=q .
$$
Here the subscripts on $q$ index a relative root, unrelated to the notation for a testing character.
* There is no unramified self-twist on the $GL_1$ coordinate. The primitive generator in Ohara §6, preceding Proposition 6.4, is a uniformizer or its inverse: $M_\sigma=M$, the enlarged rank-one group $U_5$ has no split central direction, and $M/M^1=\mathbf Z$ by $v_L$. Consequently the variable $X$ of [Solleveld, (3.5)–(3.8)](https://arxiv.org/pdf/2005.07899#page=19) is $z$ or $z^{-1}$ up to a unit complex constant, where $z=q^{-2s}$ for the test $\alpha|\cdot|_L^s$. In particular it is not $z^2$. In (3.7) the denominator factors are $(1-q^{-2}X^{\pm1})$ and $(1+q^{-1}X^{\pm1})$, and numerator zeros have absolute value one. The Harish-Chandra $\mu$-function therefore has poles at radii $q^2$ and $q^{-2}$ in $z$, in addition to the smaller exponent pair.

Now use [Dat–Helm–Kurinczuk–Moss, *Local Langlands in families: the banal case*, Proposition 7.6(2), pp. 32–33 of the linked text](https://webusers.imj-prg.fr/~jean-francois.dat/recherche/publis/conjecture.pdf#page=33), [journal DOI](https://doi.org/10.1515/crelle-2026-0034). This is their characteristic-zero Plancherel identity. We need only its tempered case. Write $\phi$ for the actual three-dimensional standard WD parameter of $\pi$ over $L$. Up to normalization irrelevant for finite nonzero poles the factors are
$$
 \gamma_L(s,\alpha\otimes\phi^\vee)
 \gamma_L(-s,\alpha^{-1}\otimes\phi)
 \gamma_k(2s,\mathrm{As}^-\alpha)
 \gamma_k(-2s,\mathrm{As}^-\alpha^{-1}).
$$
The last two factors have poles only at radii $q^{\pm1}$ since $\mathrm{As}^-\alpha$ is the unramified quadratic character of $k^\times$ and $q^{-2s}=z$. If $\phi$ had no inertia character $\alpha|_{I_L}$, the first two factors would be monomials times constants, as all their $L$-factors would be one. This contradicts the outer pole pair. This argument works even before knowing $\phi$ is tame.

Apply it for all three $i$. The three inertia characters are distinct by the surjection $l^\times\to l^1$. Each is Frobenius invariant and occurs with multiplicity exactly one by dimension. Thus $\phi$ is a sum of three characters with $N=0$, since $N$ preserves each inertia line. Each line is conjugate self-dual on inertia, hence pairs only with itself. In the odd unitary parameter its form is conjugate orthogonal, forcing value $+1$ on a base uniformizer. Explicitly the conjugate-duality sign is the character on the square of an outside Weil lift, which for a Frobenius lift from $k$ gives the base uniformizer via transfer, up to a base unit. This also follows from the one-dimensional conjugate-orthogonal condition of trivial restriction to $k^\times$. Therefore $\phi=\bigoplus_i\alpha_i$. The three symmetric forms give only one parameter up to conjugacy. This proves **membership** for all four inductions before using the packet size to conclude exhaustion.

## 4. Locating the Whittaker member

In $U_3(q)$ write $N_f$ for the upper unipotent and $Z_f$ for its center. Elements have last column $(x,y,1)$ and upper middle entry $-\bar y$, with $\mathrm{Tr}x=-y\bar y$. The quotient by $Z_f$ is the additive group of $l$ via $y$, and $Z_f$ is the trace-zero $x$-line. Every irreducible with nontrivial central character has degree $q$. Indeed the commutator $\bar y' y-\bar y y'$ pairs nondegenerately against any nontrivial central character: fixing nonzero $y$ gives the whole trace-zero line. Thus its character vanishes off the center by conjugation, and orthogonality gives degree $q$. The argument includes the group of order eight when $q=2$.

For $R=R(C)$, cuspidality gives $R^{N_f}=0$. The diagonal torus is transitive on nonzero characters of $N_f/Z_f$ by scaling $y$ through $l^\times$. Hence $\dim R^{Z_f}=m(q^2-1)$ with $m\ge0$ integral. Since $d\equiv-1\bmod q$, the degree calculation forces $m\equiv1\bmod q$. As $d<q(q^2-1)$, necessarily $m=1$.

Any one of these nontrivial characters inflates and extends to a nondegenerate character $\Psi$ of the upper unipotent $N(k)$ via the $y$ coordinate. A corresponding functional $\ell$ on the finite module gives on compact induction the Whittaker functional
$$
 f\longmapsto\int_{(N(k)\cap K)\backslash N(k)}
 \ell(f(n))\Psi(n)^{-1}\,dn .
$$
Use left $K$-equivariant functions with right translation and $\ell(R(n)v)=\Psi(n)\ell(v)$. The integral has compact support and is nonzero on a suitable function supported on $K$. Thus $\Pi_K$ is generic, hence has trivial label by Mok. The other three exhaust the nontrivial labels. Uniqueness of the Whittaker orbit in odd rank follows also from injectivity on $H^1$ for the center, by determinant.

## 5. Exact principal dimensions

Write
$$
 H_r=(q^3+1)q^{4r-3}\quad(r\ge1),\qquad
 J_r=(q^3+1)q^{4r}\quad(r\ge0).
$$
For every $n\ge1$ the answers are
$$
\begin{aligned}
 \dim \Pi_K^{K(n)}
 &=d\left(1+\sum_{1\le r,\ 2r<n} H_r\right)
 +(q^2-1)\sum_{1\le r<n\le2r} H_r q^{n-2r},\\
 \dim \Pi_{J,i}^{K(n)}
 &=(q-1)\sum_{r\ge0,\ 2r+1<n}J_r .
\end{aligned}                                                     \tag{2}
$$
In the second sum of the first row the orbit correction $q^{n-2r}$ matters once $n\ge3$.

**Proof.** Realize compact induction as finitely supported sections on vertices of the inducing type. For each $K(n)$-orbit the allowed value space is the finite module fixed by the image of the orbit stabilizer. The tree valencies give $H_r$ vertices of type $K$ at distance $2r$ from the fixed hyperspecial origin and $J_r$ vertices of type $J$ at distance $2r+1$ from that same origin. In particular it is the valency $q^3+1$ of the **hyperspecial** origin that counts the adjacent $J$ vertices. Conjugation by $K$ puts any given ray in the standard apartment while preserving $K(n)$.

For details of the stabilizer calculation use the upper unipotent coordinates of §4 over $L$. Choose an integral $\lambda$ of trace one and a unit $\delta$ spanning the trace-zero line over $\mathcal O_k$. Write
$$
 x=-\lambda y\bar y+\delta z,\quad z\in k.
$$
At the origin, the upper part of $K(n)$ is $v_L(y),v_k(z)\ge n$. Choose the ray on which the upper group contracts in size as the vertex moves away. At distance $j$ the upper group of the vertex stabilizer has bounds
$$
 v_L(y)\ge \lceil j/2\rceil,\qquad v_k(z)\ge j.
$$
Indeed the last column must respect the weight differences $j/2,j$ and the norm term has valuation at least $j$ once the first bound holds. At $j=2r$ the reduction coordinates are $y/\varpi^r,z/\varpi^{2r}$ modulo the maximal ideal. At $j=2r+1$ only $z/\varpi^{2r+1}$ survives, giving the full upper root of $U_2(q)$. Opposite bounds use $-j$ and the opposite part of $K(n)$ always acts trivially in the finite quotient along the ray. These claims follow as well by applying the two-grade construction in §1 to the matrices. The principal kernel admits lower, torus, upper factorization by elimination about the identity. The first two factors lie in the vertex radical along the ray, so intersection and index reduce to the upper group.

At odd distance $j\ge n$ the image contains the whole finite $U_2$ upper unipotent and cuspidality kills the contribution. For $j<n$ the entire kernel lies in the vertex radical and every vertex contributes $q-1$. At even distance $2r$ with $n\le r$ one sees the whole $N_f$ and gets zero. For $2r<n$ each vertex gives $d$. In the intermediate range $r<n\le2r$ the image is exactly $Z_f$, with invariant dimension $q^2-1$ by §4. The upper group loses only the $z$ coordinates between depths $n$ and $2r$, so the orbit size is $q^{2r-n}$ (the $y$ cross terms have valuation at least $2n>2r$). This gives (2). No division by two or choice of trace-one element in the base field occurs.

## 6. Small fields and global use

| $q$ | Unordered distinct triples on $l^1$ | Wall ratios | Generic dimensions at $n=1,2,3$ | Each nongeneric at $n=1,2,3$ |
|---:|---:|---|---|---|
| 2 | 1 | 8 and 2 | 3, 57, 489 | 0, 9, 9 |
| 3 | 4 | 27 and 3 | 14, 686, 19334 | 0, 56, 56 |

At 2 the torus characters are all three characters of the cyclic order-three group. They are distinct in complex coefficients, and the residual $U_2(2)$ cuspidal degree is one. Its unipotent radical of a Borel acts nontrivially by cuspidality. At 3 the four triples omit one character each of the cyclic order-four group and are permuted transitively by determinant twist. No condition excluding residue characteristic dividing the order of $S_3$ is used.

For the compact global three-line problem of [INERT](https://github.com/jawest/langlands-atg/blob/d4ef0fa5a3ab34de7ab78550a6647c5f0f46e426/research/reductive-reciprocity/FIELD-CUT-U3-INERT.md), suppose only one inert place can be nonscalar and all other finite members are spherical. By [Chen–Zou, Theorem 2.6](https://ems.press/content/serial-article-files/51452?nt=1#page=12) with the compact real signs as in [Ichino §5.3.1](https://arxiv.org/pdf/2002.09148#page=13), take the parity vector of middle indices at infinity. For a distinct triple, parity zero contributes the first row of (2) and any nonzero parity contributes the second. In particular INERT's dyadic line pairs $(12,4),(8,16),(0,0)$ have required finite exponents $(4,8,0)$ modulo 12 under the first and fifth embeddings of $\mathbf Q(\zeta_{12})$. They give the three different residues and middle indices $2,1$. The required $h_3$ therefore contributes **zero** at exponent one and **nine** at exponent two. This illustrates the difference between occurrence and first-level visibility.

More generally in the one-place bounded-conductor count of LEVEL-AUDIT §4 at exponent one, let $a$ be the number of local choices per surviving line, $h_D$ the class factor and $r_i$ the prescribed restrictions to roots of unity. After the unit compatibility test, group equal $r_i$ in blocks $B$. The missing all-distinct first-level term per matching is
$$
 [\text{middle parity zero}]\ d\, h_D^3\prod_B (a)_{|B|},
 \qquad (a)_m=a(a-1)\cdots(a-m+1).
$$
This follows because choices from different blocks are disjoint and within each block must be injective. Add this to the scalar and repeated-pair terms there. The global assertions use only the specified three-line family and its multiplicity space with compact infinity type fixed.

## Numerical checks

This independent sphere recursion checks the orbit indices and the small-level arithmetic, leaving packet membership to §§2–3.

~~~python
def levels(q,n):
    d=(q-1)*(q*q-q+1)
    g,j=d,0
    sphere=1
    for distance in range(1,2*n):
        sphere*= q**3+1 if distance==1 else (q if distance%2==0 else q**3)
        if distance%2:
            if distance<n: j+=sphere*(q-1)
        elif distance<n:
            g+=sphere*d
        elif distance//2<n:
            size=q**(distance-n)
            assert sphere%size==0
            g+=(sphere//size)*(q*q-1)
    return g,j
for q in (2,3,4,5,7,8,9,11):
    rows=[levels(q,n) for n in range(1,9)]
    assert all(x<=y and a<=b for (x,a),(y,b) in zip(rows,rows[1:]))
    if q in (2,3): print(q,rows[:3])
assert levels(2,2)==(57,9) and levels(3,2)==(686,56)
assert levels(2,3)==(489,9) and levels(3,3)==(19334,56)
~~~
