# The arithmetic extension fibre of a regular CM Soudry member

A supplement to [Soudry and principal packets for split GSp₄, §§4–5](gsp4-soudry-principal.md).

## Statement

Let $F$ be totally real of degree $d$, let $E/F$ be CM quadratic with involution $c$ and character $\xi$, and fix a coefficient prime $\ell$. Use geometric Frobenius and $\mathrm{WD}(\mathbf Q_\ell(1))=|\cdot|$. Take a unitary Hecke character $\theta\ne\theta^c$ of $E$, put $\chi=\theta|_{C_F}$, and assume $\Theta=\theta|\cdot|_E^{-h/2}$ algebraic for $h=w-1\in\mathbf Z$. The spin shift is $|\operatorname{sim}|^{-w/2}$. Write $\theta_\ell$ for the realization of $\Theta$ and $\lambda_\ell$ for that of $\chi|\cdot|_F^{-h}$. Set
$$
U=\operatorname{Ind}_{\Gamma_E}^{\Gamma_F}\theta_\ell,\quad
\alpha=\theta_\ell/\theta_\ell^c,\quad
\mu=\lambda_\ell(-1),\quad Q=U^\vee\otimes\mu\simeq U(-1).
$$
Assume $\gamma=(\theta/\theta^c)^{-1}$ has nonzero integral infinity exponents of common parity and $E\not\subset F(\mu_{\ell^\infty})$, as in the companion's §4.6.

Fix a **nonempty** finite set $S$ of negative labels among the places with $\theta_v=\theta_v^c$. Of these let $a$ be nonsplit and $b$ split, so $s=|S|=a+b$. Work over $k=\overline{\mathbf Q}_\ell$, extending finite coefficient spaces and allowing a finite extension for each point. Prescribe the good spin data of $U\oplus Q$, the multiplier line $\mu$, and the ordinary Frobenius-semisimplified WD isomorphism class at every finite place, including those above $\ell$. This fixes the Weil semisimplification and requires monodromy ranks $2$ at the $a$ places, $1$ at the $b$ places and $0$ elsewhere. We impose no choice of local intertwiner or full local Galois extension class.

**Proposition.** For geometric symplectic realizations up to global equivariant isometry fixing the multiplier line, the set of classes is parametrized by the $k$-points of a smooth irreducible rational variety of dimension
$$
\boxed{d-2+2s}.
$$
More precisely, after choices of coordinates, put
$$
C^\circ=\{(A,B,C)\in\mathbb A^3:AC=B^2\}\setminus\{0\},\qquad
X=\mathbb A^{d-1}\times(\mathbb G_m^2)^a\times(C^\circ)^b.
$$
With an identification of the submodule with $U$ fixed pointwise, the parameter space is $X$, of dimension $d-1+2s$. Forgetting that identification gives $\mathbb P(X)$, the image of $X$ under **one common projectivization** in its ambient vector space. This describes a coarse parameter space of classes. No representability assertion for families of continuous representations is needed.

## Proof

**Extension direction.** Chebotarev and Brauer–Nesbitt give semisimplification $U\oplus Q$. The two global factors are simple and inequivalent. Some $N$ is nonzero, so the representation is nonsplit. Their geometric Frobenius absolute weights are $h,h+2$. The relation $r(\Phi)Nr(\Phi)^{-1}=q_v^{-1}N$ allows an arrow only from $Q$ to $U$. Exact WD comparison excludes the opposite extension direction, since both factors individually have zero monodromy. Thus $U$ is the unique simple submodule. Its alternating restriction vanishes by $\det U=\lambda_\ell\xi_\ell\ne\mu$, making it Lagrangian. The pairing identifies the quotient with $Q$.

A linear Lagrangian splitting gives symmetric cocycles, and changing the splitting adds a symmetric coboundary. With the ends identified by the framing and the pairing, the coefficient module is
$$
\operatorname{Sym}^2 U\otimes\mu^{-1}
 = k(1)\oplus\operatorname{Ind}_{\Gamma_E}^{\Gamma_F}(\alpha(1)).
$$
In the two inducing lines the scalar summand is the cross term and the induced summand consists of the diagonal terms. The same splitting applies to monodromy by exact tensor comparison, or by pulling the extension of $\operatorname{Hom}(Q,Q)$ back along the identity of $Q$ as in §4.3 of the companion.

**Global coordinates.** Impose Bloch–Kato $g$ over $S$ and $f$ at the remaining finite places. These are exactly the geometric conditions allowing monodromy only over $S$ for these projected classes, by the residue lemma of §4.5. Kummer theory identifies the scalar space with $\mathcal O_{F,S}^\times\otimes_{\mathbf Z}k$. Its valuations surject onto $k^s$ by finiteness of the class group. Choose a linear splitting, leaving $d-1$ global unit coordinates by Dirichlet's theorem.

For the induced part use Shapiro and the residue isomorphism of §§4.5–4.6,
$$
H^1_{\mathcal L}(E,\alpha(1))
 \xrightarrow{\ \sim\ }\bigoplus_{u\mid S}
 H_g^1(E_u,\alpha(1))/H_f^1(E_u,\alpha(1))
 \simeq k^{a+2b}.
$$
Indeed [Newton–Thorne, Theorem 5.7](https://ems.press/content/serial-article-files/32858#page=46) applied to the unitary type $A_0$ character $\gamma$, with $\gamma\gamma^c=1$, kills $H_f^1(E,\alpha^{-1})$. Poitou–Tate gives surjectivity, with dual localization taken modulo local $H_e^1$. The [Greenberg–Wiles formula](https://math.stanford.edu/~conrad/BSDseminar/refs/BKintro.pdf#page=22) gives zero kernel since the $d$ tangent dimensions cancel the $d$ complex terms and both global invariant spaces vanish. Each local residue is a line. Above $\ell$ its dual is the cokernel of $1-\varphi$ on $D_{\rm cris}(\alpha^{-1})$ by [Bloch–Kato, Proposition 3.8 and Corollary 3.8.4](https://virtualmath1.stanford.edu/~conrad/BSDseminar/refs/BKTamagawa.pdf#page=22). The ordinary Weil character there is trivial even when the Galois character has nonzero labeled Hodge–Tate weights. The monodromy of a lift of $1$ realizes this quotient linearly with kernel $H_f^1$ on $H_g^1$.

**Local ranks.** At a split place there are two independent diagonal residues $A,C$ and one scalar residue $B$. The symmetric arrow is
$$
M=\begin{pmatrix}A&B\\B&C\end{pmatrix}.
$$
Rank one gives precisely $C^\circ$. At a nonsplit place use the inducing lines after restriction to $E_u$. The one induced residue has diagonal coordinates $(A,c_v A)$ with $c_v\ne0$. Indeed restriction followed by first projection is local Shapiro, so the first coordinate detects the residue. The other coordinate is its conjugate under the element exchanging the inducing lines, with nonzero scaling in the chosen bases. The scalar residue still gives the independent cross term $B$. Rank two is equivalent to $c_vA^2-B^2\ne0$. The two coordinates $\sqrt{c_v}A\pm B$ therefore give $\mathbb G_m^2$.

These tests recover the whole WD class. In the nonsplit case the two distinct Weil characters in the low grade each require a nonzero arrow from their high-grade twists. In the split case both grades are scalar as Weil representations and rank determines the arrow up to independent changes of basis. The fixed-multiplier isometry argument upgrades linear comparison to symplectic comparison. Explicitly the self-adjoint ratio of the two transported forms commutes with the Weil action and $N$, and its polynomial square root corrects the intertwiner. This proves the asserted description of $X$.

**Global isometries.** Any isometry acts on the identified submodule by $t\in k^\times$ by Schur's lemma and on the quotient by $t^{-1}$. It acts on extension classes by $t^2$, with the remaining change of splitting already divided out. Conversely these changes all give isometries of the corresponding models. There is no additional shear stabilizer because $\operatorname{Hom}_{\Gamma_F}(Q,U)=0$. Every class is nonzero, so its isometric automorphisms are precisely $\{\pm1\}$. Allowing similitudes gives the same coarse classes over $k$ by rescaling.

The squares fill $k^\times$. Hence a single common homothety acts on all coordinates, including the unit coordinates. The free effective action gives the indicated locally closed projectivization. The punctured cone is smooth and irreducible with rational chart $A\ne0$, $C=B^2/A$. Setting one nonzero local coordinate equal to one gives a dense rational chart of the quotient. Each place contributes two dimensions before the common quotient, proving the formula. $\square$

## The quadratic twist

A character twist preserving multiplier and good data must be quadratic or trivial and must preserve $U$ by weight. Restriction to $\Gamma_E$ forces either the trivial restriction or an exchange of $\theta_\ell,\theta_\ell^c$ requiring $\alpha^2=1$. Regularity excludes the latter. Thus only $1,\xi_\ell$ occur.

In inducing coordinates $J=\operatorname{diag}(1,-1)$ identifies $U\otimes\xi_\ell$ with $U$. Use its inverse transpose on the paired quotient. The cocycle transforms by $M\mapsto JMJ^t$, negating the entire scalar component, including units, and fixing the induced component. A different scalar choice of intertwiner has the same projective action. The twist preserves the prescribed WD classes by the rank tests. It is an involution of the fibre, with no general identification of its two points by ordinary isometry.

Its projective fixed locus consists of the two pure components where permitted.

* Pure scalar classes exist only for $b=0$. They have every prescribed scalar residue nonzero and dimension $d+a-2$.
* Pure induced classes have nonzero diagonal amplitude at every nonsplit place and exactly one nonzero diagonal entry at each split place. This gives $2^b$ copies of $(\mathbb G_m)^{s-1}$.

An optional further quotient by character twists is finite and leaves the dimension unchanged.

## Two controls

On $\mathbf Q(i)$ let $\lambda((z))=(\bar z/z)^2$ on fractional ideals, with inverse infinity factor on principal idèles. Use $w=1$ and $\ell=3$. The exponents of the character ratio have absolute value four. In both examples the CM extension ramifies above $2$, excluding containment in the $3$-power cyclotomic tower over $F$.

* For $F=\mathbf Q$, $E=\mathbf Q(i)$ and $\theta=\lambda$, the inert prime $3$ has trivial local inducing character since $\lambda((3))=1$ and the character is unramified. Taking $S=\{3\}$ gives $\mathbb P^1$ minus two points. The twist inverts the coordinate $(A+B)/(A-B)$ after diagonal normalization.
* For $F=\mathbf Q(\sqrt5)$, $E=F(i)$ and $\theta=\lambda\circ N_{E/\mathbf Q(i)}$, both $3$ and $7$ are inert in the two quadratic subfields $F$ and $\mathbf Q(i)$, hence split over $F$ with both local characters trivial. For $S=\{3_F\}$ the surface has coordinates $[u:A:B:C]$ with $AC=B^2$ and $(A,B,C)\ne0$. The twist negates $u,B$ and has two fixed points. Adding $7_F$ raises the dimension to four.

These are fibres for ordinary finite WD comparison. The dimension calculation depends on the regular CM residue isomorphism and the stated cyclotomic exclusion.
