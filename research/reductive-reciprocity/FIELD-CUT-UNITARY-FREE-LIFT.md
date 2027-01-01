# Geometric lifting for projective unitary sections: the free-determinant case

**Candidate lemma for review.** The local fraction in the [Gaussian degree-three argument](FIELD-CUT-SU3-SPECTRAL-CLOSURE.md) can be prescribed on a small open subgroup *before* extending the character globally. This avoids taking a root of a preassigned global character. The difference removes both a restriction on the coefficient prime and the class-number hypothesis. It does not remove the obstruction when a determinant is prescribed.

## Statement and conventions

Let $E/F$ be a CM quadratic pair, $\ell$ any prime, and fix a matrix $J$ with $J^t=\varepsilon J$ for $\varepsilon=\pm1$, taking the negative sign only in even degree. Use the order-two action
$$
                 \theta_J(g)=Jg^{-t}J^{-1}
$$
on both $GL_n$ and $PGL_n$. In the usual pinned unitary convention $\varepsilon=(-1)^{n-1}$. Consider a continuous section
$$
     s:\Gamma_F\to PGL_n(\overline{\mathbf Q}_\ell)\rtimes
       \mathrm{Gal}(E/F)
$$
over the given quotient, defined over a finite coefficient extension. Require finite ramification and that the adjoint on $\Gamma_E$ be de Rham at every place above $\ell$.

For a real conjugation $c_v$ write $s(c_v)=([A_v],c)$ and $B_v=A_v J$. Then $B_v^t=\epsilon_v B_v$ with $\epsilon_v=\pm1$, independent of the scalar representative. This follows by squaring in the projective semidirect product and transposing twice.

**Claim.** There is a lift of sections to the displayed **linear** semidirect product, finitely ramified and de Rham on $\Gamma_E$ at $\ell$, if and only if
$$
                       \epsilon_v=\varepsilon
                  \quad\text{at every real place}.                 \tag{1}
$$
Scalar extension to another finite coefficient field is allowed. In odd dimension (1) is automatic. There is no regularity or connected-monodromy assumption. This is not a lift to $SL_n$, and in even dimension the choice of linear action matters. In particular this statement by itself is not a comparison with the cyclotomic $C$-group.

The argument is in the tradition of [Patrikis, §§2.1, 3.2](https://arxiv.org/pdf/1207.6724#page=19). We do not claim priority. The proof below uses neither a general Hodge symmetry conjecture nor a general automorphic inverse. Its inputs are Tate vanishing, standard global and local class field theory, and de Rham comparison.

## 1. Continuous lift with finite determinant

For a lift of the value at $c_v$ the linear square is $\varepsilon B_v B_v^{-t}=\varepsilon\epsilon_v I$. Rescaling cannot alter it. This proves necessity. If (1) holds, that value admits an involutory lift even after normalizing its determinant to one.

Normalize local matrix lifts of the section to determinant one. This can be done continuously as a **cochain**, by a finite clopen partition of the compact image and local sections of the finite isogeny, allowing finite coefficient extension. The multiplication error defines a class in $H^2(F,\mu_n^-)$: these are coefficient roots of unity with the quadratic inversion action, not the cyclotomic action. Its restriction to every real decomposition group vanishes by the preceding test.

Write $A=\mathbf Q/\mathbf Z$ with trivial action, identifying it abstractly with the discrete coefficient roots, and $A^-$ with the sign action. In
$$
 0\longrightarrow A\longrightarrow
     \mathrm{Ind}_{\Gamma_E}^{\Gamma_F} A\longrightarrow A^-
     \longrightarrow0
$$
the maps are diagonal and difference. By Shapiro and Tate vanishing over $E$, the connecting map $H^2(F,A^-)\to H^3(F,A)$ is injective. The latter group is detected at the real places. For both results see the [proof of Newton–Thorne, Lemma 5.8](https://arxiv.org/pdf/1912.11265v3#page=42) and [Patrikis, Theorem 2.1.1](https://arxiv.org/pdf/1207.6724#page=19). Naturality and (1) therefore kill the image of the error in $H^2(F,A^-)$. In odd degree the simpler restriction to $E$ followed by corestriction also suffices.

A correcting continuous cochain into this discrete module has finite image. Multiplication by it gives a linear section with finite determinant on $\Gamma_E$; call the restriction $R_0$. It is finitely ramified. Indeed where the projective restriction is unramified, inertia has scalar image in a *fixed* finite set by the determinant condition. A single open subgroup avoiding the nonidentity scalars gives a finite extension outside whose ramification they cannot arise.

## 2. The local fractional period

Fix $w\mid\ell$ and work with all the labelled coefficient factors, enlarging the coefficient field to contain the images of the local fields. The algebra $\mathrm{End}(R_0)=1\oplus\mathrm{Ad}$ is de Rham. After a finite local extension we may separate the coefficient embeddings and split every invariant central simple algebra. Indeed comparison identifies each invariant algebra after extension to $B_{\rm dR}$ with a matrix algebra, so it is central simple over the local base and has a finite splitting field. Also kill the finite determinant locally.

In one factor choose matrix units in the invariant algebra. Skolem–Noether realizes them by conjugation with $X\in GL_n(B_{\rm dR})$. Invariance implies that on this open local subgroup
$$
 R_0(g)g(X)=a_gX,\qquad a_g^n=g(D)/D,\quad D=\det X .
$$
Define $d_\tau=v_t(D)\bmod n$, using the uniformizer of the de Rham period ring, **not** the valuation at $\ell$. This residue does not depend on the choices. Two systems of matrix units after common extension are conjugate over the enlarged local base; two conjugating matrices then differ by that constant change of basis and a scalar. Constants have $t$-valuation zero. The same argument applies after further restriction. Embedding factors inducing the same label are conjugate by local Galois action and yield the same residue. More explicitly fix the embedding of the local base in the period field. Two coefficient embeddings giving the same inverse embedding on that base differ by an element fixing the base; transporting the comparison uses only that field action and a constant matrix.

For complex-conjugate labels $\tau,\bar\tau$ we have
$$
                         d_{\bar\tau}=-d_\tau\pmod n.               \tag{2}
$$
Indeed the linear section identifies the conjugated restriction with the contragredient up to constant conjugacy. The dual comparison uses $X^{-t}$, and transport along the identification of the local fields preserves $v_t$. At a nonsplit place use a lift of the local conjugation: replacing the chosen global conjugation by this lift changes the intertwining matrix only by a constant. This proves (2) for split as well as nonsplit places.

## 3. Choose the root first

Write $P=-\mathrm{HT}$ with $P(\mathrm{cycl})=1$, in geometric reciprocity coordinates. Choose integers $k_\tau$ with $k_\tau\equiv-d_\tau\bmod n$ and $k_{\bar\tau}=-k_\tau$. This is possible by (2). We need a finitely ramified continuous character $\beta$ of $\Gamma_E$ with $\beta^c=\beta^{-1}$, such that $\beta^n$ is locally algebraic above $\ell$ with labelled $P$-weights $k_\tau$. We do **not** need $\beta$ itself to be de Rham.

Let $T=U_{E/F}(1)$ and $q(x)=x/x^c$. On the product of the local tori above $\ell$ take the algebraic character
$$
                f(z)=\prod_{\tau\in\Phi_\ell}\tau(z)^{k_\tau},
$$
one embedding in each conjugate pair, using the factors appropriate to each place. Its pullback is the monomial with exponents $k_\tau$ on all embeddings. We use the convention that the local monomial for the cyclotomic character on units is the norm. On a sufficiently deep product $U_\ell$ of open unit subgroups the formula
$$
               b(z)=\exp\big(\log f(z)/n\big)
$$
is well-defined, continuous and multiplicative, even when $\ell\mid n$. Shrink until $U_\ell$ avoids every nonidentity element of $\mu(E)$ in the diagonal embedding.

On the open subgroup of $T(\mathbb A_F)$ consisting of $U_\ell$, the full real factors and maximal compacts at every other finite place, take $b$ and the trivial characters elsewhere. Its intersection with $T(F)$ is trivial: an everywhere integral norm-one element is a root of unity by Kronecker. Hence this prescription extends by one on $T(F)$. The remaining quotient is finite. For example before shrinking, split valuations modulo those of rational points have index bounded by the class number of $E$ by applying $x\mapsto x/x^c$ to principal ideals supported on oriented split primes. Shrinking costs only finite index.

Extend successively across a finite cyclic filtration by taking roots of finitely many values in the coefficient closure. This preserves continuity and uses only finite coefficient extension. The image is compact, since the norm-one adelic quotient is compact. Pull back by $q$ and apply class field theory; the character kills the connected component since it is continuous with totally disconnected target. This is the desired $\beta$. In particular no class-number-one assumption, torsion test on a *prescribed* global character, or simultaneous global choice of roots at every uniformizer is required. The character is unramified outside the coefficient places on $E$: it kills all other local unit groups under pullback.

## 4. Cancellation and descent

For $\lambda=\beta^n$ choose a period $y$ in this factor with $\lambda(g)g(y)=y$. Local algebraicity gives $v_t(y)=-k_\tau$. Therefore
$$
                   (\beta(g)a_g)^n=g(D/y)/(D/y).
$$
By construction $v_t(D/y)$ is divisible by $n$. The unit factor has an $n$th root by Hensel's lemma: $B_{\rm dR}^+$ has algebraically closed residue field of characteristic zero. Thus $D/y=u^n$ in $B_{\rm dR}$. The ratio of $\beta(g)a_g$ and $g(u)/u$ is a cocycle $e_g$ in the coefficient roots of unity. Its continuity merits a check as in the [odd-degree period review, §3](FIELD-CUT-SU3-PERIOD-REFEREE.md). Enlarge the local base to contain the roots. Write $U=X/u$, $m$ for its minimum entry valuation, $U_0\ne0$ for the reduction of $t^{-m}U$. Then
$
              e_g U_0=\mathrm{cycl}(g)^m (\beta R_0)(g)g(U_0).
$
Reading a nonzero entry proves continuity into $\mathbf C_\ell$ with its ordinary topology. The finite error therefore disappears on an open subgroup; finite range alone would not justify this. Now $X/u$ is a comparison basis for $\beta R_0$. This holds in every factor, so finite-extension descent gives de Rhamness. For the period-ring conventions see [Fontaine–Ouyang, §5.2](https://math.stanford.edu/~conrad/252Page/handouts/galoisrep.pdf#page=147).

The twist extends over the outside involution by assigning scalar one there, since $\beta^c=\beta^{-1}$. The resulting linear section proves the claim. If the projective monodromy is reductive, the restriction of this lift is semisimple: its connected unipotent radical would be scalar and therefore trivial.

## 5. Consequences and checks

* In rank three over the Gaussian pair the free-determinant lifting step is available at **every** coefficient prime. The same holds over all CM pairs. This replaces only the lifting step of the earlier candidate. Applying a particular automorphic comparison still requires its own weights, sign, local correspondence, restriction and exhaustion arguments.
* In even dimension the two projective presentations are interchangeable by changing the outside representative, but the linear extension is not. For a pure inverse-transpose projective outside value with symmetric matrix, a skew pinned linear lift would square to $-I$. Thus the sign check is substantive. We have not changed a pinned $L$-group assertion into one about a cyclotomic extension.
* For a fixed determinant the local weight sums change by multiples of $n$ under geometric scalar twists. Prescribed torsion can obstruct a root as well. Section 3 works precisely because it constructs **some** determinant, not the requested root of any previously chosen one.
* For example the paired residues $1,-1$ in degree three can be removed by paired weights $-1,1$ even at $\ell=3$: take the logarithm sufficiently deep before dividing. Choosing both weights zero fails the period test. No identification of fractional Hodge–Tate weights of a non-Hodge–Tate representation was used.
