# Exhaustion of the definite ternary double string

## A residue test on each automorphic embedding

**Verdict.** The weak-class input in [the all-CM audit](https://github.com/jawest/langlands-atg/blob/ecc4ea7d9b68b95238be0513d05d2843f435a70c/research/reductive-reciprocity/FIELD-CUT-SU3-ALL-CM-REFEREE.md) can be obtained by compact doubling. I agree with the conclusion of [the higher-dimensional proposal](https://github.com/jawest/langlands-atg/blob/ecc4ea7d9b68b95238be0513d05d2843f435a70c/research/reductive-reciprocity/FIELD-CUT-COMPACT-WU-EXTENSION.md), with the realization argument in §3 below made explicit. The multiplicity assertion needs an identity of spaces of functions. An abstract isomorphism of residual modules alone would leave this step open.

Here is an independent derivation using the indicated theta, Siegel–Weil and local correspondence theorems. It does not require an inner-form Arthur classification. The transpose correction in an arithmetic section is separate. Everything below concerns ordinary automorphic representations of the full unitary group.

### 1. What is exhausted

Let $E/F$ be any CM extension of a totally real field, $\omega$ its quadratic character, $c$ conjugation, $\nu=|\cdot|_E$. Take $G=U(H)$ for an $n$-dimensional Hermitian space definite at every real place, $n\ge3$. Take unitary Hecke characters $\lambda,\beta$ of $E$ restricting to $\omega,\omega^{n-1}$ on base idèles. The weak condition is equality of unramified standard base-change multisets almost everywhere with

$$
 \lambda\nu^{(n-2)/2},\ \lambda\nu^{(n-4)/2},\ldots,\lambda\nu^{-(n-2)/2},\ \beta. \tag{1}
$$

The string has $n-1$ terms. At split places use one projection and its dual. Choose a global additive character with real components $e^{-2\pi i x}$, and trace-zero $\delta$ positive imaginary in the chosen embeddings. Use [Ichino §§2.1–2.2, 4.1](https://arxiv.org/pdf/2008.06174v2) with skew line $W_a=\langle\delta a\rangle$, Hermitian target $H$, splitting characters $(\chi_V,\chi_W)=(\lambda^n,\lambda)$. Project the source against $\bar\rho$, where
$$
 \rho(x/x^c)=\Phi(x)=\beta(x)\lambda(x)^{n-1}.
$$
This is well-defined by Hilbert 90, also on idèle classes since $\Phi$ kills base idèles. Write $N,B$ for the two real angular exponents in powers of $z/|z|$, $d=N-B$, and $\epsilon_v$ for the definite sign of $H_v$. The restriction conditions kill radial exponents and give $N$ odd, $B\equiv n-1\bmod 2$.

**Claim.** There is no representation if any $|d|<n$. Otherwise take the following components.

* At infinity sort $(N+n-2)/2-j$ for $0\le j\le n-2$ together with $B/2$ in decreasing order, then subtract $((n+1)/2-i)_{i=1}^n$.
* At split places take the Langlands quotient for (1).
* At nonsplit finite places take either local theta lift of $\rho_v$ from the line of sign $t_v=\omega_v(a_v)$, almost all signs positive.

Each tensor occurs once or zero times according as
$$
 \prod_{v\text{ finite nonsplit}}t_v
   =\prod_{v\mid\infty}(-\epsilon_v\mathrm{sgn}d_v) \tag{2}
$$
holds or fails. These exhaust (1). For $n=3$ the two choices are precisely the quotient and the supercuspidal companion with the test in §5. This last translation uses local LLC in the normalizations specified there. The proof of (2) needs no assertion identifying the numerical signs with Arthur enhancements.

**Source boundary.** [Bellaïche–Chenevier, Appendix A.9–10](https://arxiv.org/pdf/math/0602340#page=228) records the Rogawski rule, but I did not verify the original 1992 chapter or use that account to extend local claims to arbitrary dyadic fields. [Wu, Theorem 2.3(1), p. 9](https://arxiv.org/pdf/2104.11954v2#page=9) gives lowest occurrence at most one for the pole at $n/2$ with $\epsilon_\chi=1,k=0$. Note the correction there to the determinant twist and bound. [Jiang–Wu, Corollary 4.3 and (4.2)](https://arxiv.org/pdf/1409.0767#page=22) explain the coherent-space mechanism in their pullback argument. To avoid interpreting lowest occurrence as a multiplicity theorem, we perform the pairing ourselves.

### 2. A pole for any prescribed copy

Use [Gan–Qiu–Takeda (GQT), §§11.3–11.6](https://arxiv.org/pdf/1207.4709v3#page=52). Write $X$ for $H$ converted to skew form by a trace-zero scalar and double it to $X\oplus-X$. The Siegel parabolic fixes the diagonal. Use normalized sections $F_s$ with character $\lambda(\det)|\det|_E^s$ on that diagonal. Put $s_*=(n-1)/2$. The quotient $[G]=G(F)\backslash G(\mathbf A_F)$ is compact by anisotropy, and there are no proper rational parabolics. In any fixed isometric automorphic embedding take a smooth pure unit vector $f$, finite under the archimedean compact group. Pair the Eisenstein series on the double with
$$
 \bar f(g_1) f(g_2)\lambda^{-1}(\det g_2)
$$
over $[G]^2$. Every rational maximal isotropic is a graph since neither summand has a rational isotropic vector. Thus there is one orbit with diagonal stabilizer. With $(g_1,g_2)=(xg,x)$, the section contributes $\lambda(\det x)$ on the diagonal, cancelling the displayed twist. Unfolding first far to the right leaves $F_s(g,1)$ integrated against the conjugate matrix coefficient of this vector. The isometry gives its Euler factorization even if the multiplicity is unknown.

At exceptional finite places prescribe the indicator of a compact open fixer on the graph cell and extend by zero. This is a holomorphic section since the support is compact inside the cell. At infinity every flag is a graph and one can use the opposite matrix coefficient, giving a positive integral. These choices introduce no zeros. At good places the spherical calculation [GQT §11.6 immediately before (11.3)](https://arxiv.org/pdf/1207.4709v3#page=54) gives
$L_v(s+1/2,\pi_v^\vee\times\lambda_v)/d_v(s)$ with the base-change convention. The denominator product converges absolutely and is nonzero at $s_* >0$. Only the local unramified calculation is used here. In particular we do not invoke a global second-term inner-product formula outside its range.

Omitting a finite set $D$, the numerator is
$$
 L_E^D(s+1/2,\lambda/\beta)
 \prod_{j=0}^{n-2}\zeta_E^D(s+1/2-(n-2)/2+j).
$$
Conjugating the Hecke character gives the same product after interchanging conjugate places. At $s_*$ the zeta arguments are $1,\ldots,n-1$, and the character argument is $n/2>1$. There is exactly a simple pole. Compact integration commutes with taking its residue by meromorphic continuation of the smooth Eisenstein family on compact sets. Thus some actual residue pairs nontrivially with this $f$. Omitting the determinant twist would already spoil the diagonal unfolding.

### 3. Which functions realize the residue?

Set $d(n)=n$, $m=2n-1$, $r=n-1$, $m'=1$, $r'=0$ in [GQT §§5–7](https://arxiv.org/pdf/1207.4709v3#page=25). Then $(m-d(n))/2=s_*$. Propositions 6.1–6.2 give at most simple poles and identify the residue module as
$$
 \bigoplus_{Y} R_n(Y),\qquad R_n(Y)=\bigotimes_v' R_n(Y_v),
$$
over coherent **small** Hermitian lines. Here is the argument that the residue space actually equals the span of the ordinary doubled line theta integrals $I_Y$.

1. The integral over the line group is invariant under the whole adelic line group by right translation. Its image is a quotient of $R_n(Y)$ by GQT §§5.4, 6.2. At nonsplit finite places this small module is irreducible by Proposition 5.2(i) at the **negative** point. At infinity the line group is compact, so its invariant space is a unitary admissible finite-length module, semisimple and irreducible by Howe duality (equivalently use compact Fock harmonics). Work with Harish-Chandra vectors. At split finite places the same Proposition 5.2(i) applies with the second module zero by the explicit convention in §5.5.
2. Different coherent lines give different modules. At a nonsplit place the Siegel unipotent acts on functions of a tuple in $Y_v^n$ by its Gram matrix (GQT §2.8). Nonzero rank-one matrices see the norm class of the line, up to a common coordinate scalar. At finite places restriction to a nonzero Gram fiber followed by compact line averaging is nonzero, and outside the Gram image the twisted quotient is zero by the partition argument of §4. At real places the spectral measures of the invariant spaces are supported on opposite semidefinite cones with zero mass at zero, directly by multiplication in this model. Local isometry everywhere implies global isometry by the quadratic norm theorem.
3. For **each** $Y$ form $V=Y\oplus\mathbb H^{n-1}$ with $\mathbb H$ hyperbolic. [GQT Theorem 7.3(i), p. 34](https://arxiv.org/pdf/1207.4709v3#page=34) gives an equality of functions
$$
 A_{-1}^{n,r}(\varphi)=\kappa_{r,0}\,
 B_0^{n,0}\bigl(\mathrm{Ik}_{n,r}(\pi_{K_{H_r}}\varphi)\bigr).
$$
The constant is nonzero. By §3.6 with $r'=0$ this $B_0$ is the ordinary integral $I_Y$. The right side is nonzero for some data. Indeed take lattice indicators and compatible real Gaussians. Compact averaging on the large unitary group of $V$ is by pullback, with trivial splitting on that side as in §2.8. It preserves nonnegativity and positivity near zero. The Ikeda map of §2.7 integrates in isotropic variables with the other discarded variables zero, so its output is nonnegative and positive at zero. At the identity the zero summand of the line theta series already gives strict positivity. The real Gaussian can be taken for the compatible compact majorant, or one can take compact-finite projections by continuity.
4. Thus the two actual images intersect nontrivially for each line. By irreducibility the residue space contains the entire line image. By the multiplicity-free description and distinction in steps 1–2 this accounts for the whole residue module. One may work throughout with finite types and then use continuity on compact periods. This avoids assuming that arbitrary holomorphic sections are large Siegel–Weil sections.

[GQT §11.3, pp. 52–53](https://arxiv.org/pdf/1207.4709v3#page=52) restricts the doubled oscillator to the product as $\Omega\otimes\Omega^\vee$ times $\lambda(\det g_2)$. With the twist of §2 removed by cancellation, the period of $I_Y$ on decomposable data is the line integral of a theta pairing with $f$ times the conjugate of another such pairing. This is the ordinary kernel identity under the partial Fourier transform, with no regularization on a line. Decomposable data span densely. Some pairing is therefore nonzero and Fourier expansion on the compact line quotient gives nonzero overlap with a forward lift of a character.

For the conversion between skew and Hermitian descriptions move the trace-zero scalar across the tensor pairing, taking inverse scalar on the other factor. A common rational sign or scaling just reindexes all lines. Use the splitting on the line giving $\chi_V=\lambda^n$ in the undoubled model, which cancels in the product with its dual. Equivalently, changes on the line side only rename its Fourier characters. With the target splitting $\chi_W=\lambda$, the split formula [Ichino Lemma 8.4](https://arxiv.org/pdf/2008.06174v2#page=36) for any such character $\rho'$ has the same long string and singleton $(\rho'\circ q)\lambda^{1-n}$, $q(x)=x/x^c$. In conventions introducing an extra target determinant twist, comparison of the unique extreme absolute value first forces that twist pulled back by $q$ to be trivial at almost all split primes. A unitary Hecke character of $E$ trivial there is trivial globally, as its partial Euler product differs from $\zeta_E$ by factors absolutely convergent and invertible at one (inert norms are squares). The same argument for the singleton forces $\rho'=\rho$. This separation uses $n>2$.

### 4. Existence, separation and the count

At infinity [Ichino Lemma 7.10](https://arxiv.org/pdf/2008.06174v2#page=30) with offsets $nN,N$ gives just the degree $j\ge0$ symmetric powers. The source equation is
$$
 (B+(n-1)N)/2=nN/2+t\epsilon(n/2+j).
$$
Thus $j=(|d|-n)/2$, $t=-\epsilon\mathrm{sgn}d$. The target starts with constant weight $(N+t\epsilon)/2$ and adds $j$ to the first coordinate for $t\epsilon=+1$ or subtracts $j$ from the last otherwise. This is exactly the sorting in §1. Equality $|d|=n$ is allowed.

At finite nonsplit places a Hermitian space of dimension at least three contains a hyperbolic plane by local classification, including over dyadic fields. In a mixed model the corresponding variable is $x\in E_v$, with the residual oscillator as coefficients. The center of the line-parabolic radical acts by
$$
 \psi_v(z\,a_v x\bar x).
$$
Indeed the shear acts by half the quadratic pairing on the position variable, a fixed nonzero scalar times $a_v x\bar x$. Calibrate the coordinate $z$ at $a_v=x=1$ once for both lines. This uses characteristic zero, with no reduction of a half modulo two. Restriction to a nonzero frequency fiber computes its twisted coinvariants. Locally constant functions extend from this compact fiber, and compact support off it admits a finite clopen partition on each part of which some shear differs from the prescribed scalar by an invertible constant. On the fiber the line group acts simply transitively. Tensoring its regular action by the residual oscillator and a splitting character still contains every character, by trivializing the coefficient action along translations.

Compact character projection is exact here. The resulting big lift is unitary, admissible of finite length, hence semisimple (compact-open fixed spaces are finite dimensional so closure adds no smooth vectors). By [Gan–Takeda's Howe duality theorem](https://arxiv.org/abs/1407.1995) it is irreducible. The two lifts are therefore nonzero and distinguished by disjoint nonzero frequency sets $a_v N E_v^\times$. This remains true when the singleton and middle character coincide locally.

For good inert places the spherical lift has (1). Indeed in the normalized Jacquet module for the isotropic line only the zero-rank piece survives in [Atobe–Gan (AG), Lemma 5.1](https://arxiv.org/pdf/1602.01299#page=15), interchanging partners because the source line is anisotropic. In current dimension $h$ this peels off $\lambda_v\nu^{-(h-2)/2}$ and its conjugate inverse in base change, leaving the smaller lift with unchanged splittings. An unramified spherical constituent has nonzero minimal Jacquet module, so iteration reaches dimension one or zero. In odd rank the unramified $U(1)$ character is trivial as is $\beta_v$. In even rank the final two entries agree since the unramified $\lambda_v,\beta_v$ both restrict to $\omega_v$. This computation concerns the spherical tail, with no inference of sphericity at exceptional places.

Given a coherent line, the forward image is nonzero by [Ichino §8.2, pp. 36–37](https://arxiv.org/pdf/2008.06174v2#page=36). Both groups are anisotropic globally, the line character is tempered, and the convergent Rallis formula has good quotient
$$
 L_E^D(n/2,\beta/\lambda)/L_F^D(n,\omega^n)\ne0.
$$
Local pairings at nonsplit places are compact character projections. At a split finite place use in the dilation model the indicator of $(1+\mathfrak p^k)\times(\mathfrak p^k)^{n-1}$. Its translates overlap only for dilations in $1+\mathfrak p^k$ where the characters are trivial for large $k$. The local integral is positive. The same reference gives an irreducible image with the claimed local lifts. A nonzero automorphic tensor is spherical almost everywhere.

The local lines globalize exactly when $\prod t_v=1$, uniquely modulo norms. Indeed assign invariants $0,1/2$ to the local cyclic algebras $(E/F,a_v)$. Brauer reciprocity gives a global class precisely for sum zero, split over $E$ by the local degrees, and the relative Brauer group is $F^\times/N E^\times$. This proves (2). To finish, take any putative further copy orthogonal to the theta images in this class. Sections 2–3 force nonzero overlap with one of them, a contradiction. Different coherent lines cannot contribute the same tensor by the local separation and real calculation. This proves the actual multiplicity statement, even if an arbitrary first choice of embedding was diagonal across several isomorphic summands.

### 5. Translation for three variables

Write $\xi=\lambda/\beta$, $u_v=\omega_v(-\det H)$, and
$$
 b_v=\epsilon(1/2,\xi_v^{-1},\psi_v(\mathrm{Tr}_{E_v/F_v}(\delta\,\cdot))).
$$
Conjugation and duality give $b_v^2=1$ and split factors multiply to one. The product is $W(\xi)$ by conjugating the global character. For nonsplit finite $v$ the rule in the full-trace convention is

| $t_v u_v b_v$ | member | ordinary standard parameter on $E_v$ |
|---|---|---|
| $+1$ | non-tempered quotient Q | $\beta_v+\lambda_v\nu^{1/2}+\lambda_v\nu^{-1/2}$ |
| $-1$ | supercuspidal T | $\beta_v+\lambda_v\otimes S_2$ |

Here $S_2$ is the two-dimensional **Deligne** factor. Use [AG §§2.1–2.2, 2.8, Theorems 4.1, 4.3(3–4), 4.5(1)](https://arxiv.org/pdf/1602.01299#page=10) with source dimension one, $\kappa=2$, $\phi=\Phi_v$, $\eta(z_\phi)=t_v$. The chain length is zero since a two-dimensional summand cannot fit. The first indices are one and three. The going-down tower has sign $t_v\epsilon(1/2,\Phi_v\lambda_v^{-3},\psi_2^E)=t_v b_v$. At dimension three in that tower the prior one-dimensional parameter is $\Phi_v\lambda_v^{-3}\lambda_v=\beta_v$, and the next lift adds the two shifts. In the other tower first occurrence adds $\lambda_v\otimes S_2$. The Jacquet calculation above gives zero there because the lower lift vanishes, proving supercuspidality in relative rank one. This uses the local unitary correspondence and theta compatibility in AG's hypotheses, including [Gan–Ichino §§4.1–4.2](https://arxiv.org/pdf/1409.6824#page=12). For comparison [Haan pp. 73, 77–80, Theorem 3.2](https://msp.org/pjm/2017/286-1/pjm-v286-n1-p04-p.pdf) works with LLC and a half-trace character. One cannot import a half-trace epsilon factor while keeping the same labels without a conversion.

Indeed scaling the additive character by $2$ multiplies $b_v$ by $\omega_v(2)$. In $\mathbf Q(\sqrt{-3})/\mathbf Q$ this is $-1$ at 2 (unramified inert) and 3 (2 is a nonsquare residue), and $+1$ elsewhere. A simultaneous line reindexing by 2 restores each sign. A global parity check alone misses both local errors.

At infinity the complex Fourier factor is $i^{-|d|}i^{-d}=-\mathrm{sgn}d$ for odd $d$ with the chosen negative exponential and positive imaginary $\delta$. Thus $u_v=-\epsilon_v$ gives $t_vu_v b_v=-1$ for **either** definite sign. Since $\prod u_v=1$, (2) becomes
$$
 \boxed{(-1)^{\#\mathrm T}=(-1)^{[F:\mathbf Q]}W(\lambda/\beta).}
$$
No restriction on finite inertia or the primes above two has entered. This proves precisely the double-string weak-class assertion. It says nothing about generic classes, the number of projective lifts, or a Galois comparison at a coefficient prime.

### 6. Controls on scope

Over $\mathbf Q(i)$ take $H=-I_4$, $\lambda$ of restriction $\omega$ and angular exponent one, and $\beta=\lambda\kappa^{\pm1}$ with $\kappa_\infty=(z/\bar z)^4$ unramified at finite places (define by principal ideals since units disappear). Such $\lambda$ exists, for instance by extending the prescribed base and archimedean character on the idèle class subgroup, closed by compactness modulo the common positive modulus. For $d=8,-8$ the weights are $(0,0,0,-2)$ and $(3,1,1,1)$ respectively. The required finite products are opposite. Lines $1,21$ pass the first test and $-3$ passes the second, since $21,-3$ are $1\bmod4$ at 2 and 3,7 are inert. This refutes using a fixed compact line sign in even rank. The rank-two boundary would place the singleton at one in §2, lose the separated extreme and allow anisotropic finite targets. No such extension follows.

The following elementary checks test the weight and parity conversions independently of spectral existence.

~~~python
from itertools import product
count = 0
for n,N,B,e in product(range(3,13),range(-9,10,2),range(-22,23),(-1,1)):
    if (B-n+1)%2: continue
    d = N-B
    entries = [N+n-2-2*k for k in range(n-1)] + [B]
    assert (len(set(entries))==n) == (abs(d)>=n)
    if abs(d)<n: continue
    t = -e*(1 if d>0 else -1)
    j = (abs(d)-n)//2
    assert B+(n-1)*N == n*N+t*e*(n+2*j)
    hw = [(N+t*e)//2]*n
    hw[0 if t*e>0 else -1] += t*e*j
    assert [2*x+n-1-2*i for i,x in enumerate(hw)] == sorted(entries,reverse=True)
    if n==3: assert t*(-e)*1j**((-abs(d)-d)%4)==-1
    count += 1
print(count)
~~~

These are finite consistency checks. Exhaustion rests on the compact period, the realized first-term identity and the forward lift.
