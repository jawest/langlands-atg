# Completing every finite packet member at infinity

**Conditional on the packet and spectral inputs of the [principal-frame referee report, §§5–8](E8-PRINCIPAL-FRAME-REFEREE.md).** For the [principal frame](E8-PRINCIPAL-FRAME.md) over $\mathbf Q$, every admissible finite packet member on the split form, spherical almost everywhere, has a cuspidal completion at infinity. In fact there is a common completion with at least **256 copies** of the resulting full tensor. The meaning of “packet member” here is a choice of local members of the prescribed tuple, not an arbitrary representation sharing a few Hecke eigenvalues.

Over $\mathbf Q$ the exact finite-part multiplicity in trivial-coefficient cuspidal cohomology is
$$
                  256(16d_0+7d_\epsilon+8d_{\rm other})
                  \qquad\text{in degree }64.
$$
Here the $d$'s are dimensions in the finite enhancement, **not** the dimensions of the smooth representations. In particular $4096$ is the pinned finite-part value, not the answer for every finite member. The existence of finite members with any particular enhancement is not assumed. There is a corresponding completion over every totally real base change of the example.

## 1. One finite action for all indices

Use $M=\mathbf Q(i,\sqrt{17},\sqrt{89},\sqrt{257})$ and take a totally real number field $K$ of degree $d$. Let $H=\mathrm{Gal}(M/(M\cap K))$ and $j$ be inversion. Then $j\in H$. By [the frame calculation](E8-FOUR-COPIES.md), the numbers $n$ of strict indices for ranks $4,3,2,1$ of $H$ are respectively $256,16,1,1$ under exterior recovery. The common symmetry group $D=T^H$ is the order-16 half-grid $P$ if the rank is at least two, and all of $T[2]$ otherwise.

**Transport matters.** Take representatives differing from a reference map by torus cocycles. For every index at every place the cocycle is a coboundary on the local Weyl subgroup, since the image is cyclic and the classes counted are cyclically trivial. A conjugator in $T$ thus aligns the whole local parameter and acts identically on the common subgroup $D$. In particular the maps from $D$ into local enhancement groups agree under this transport. A different choice of conjugator differs by a local centralizer element, leaving the restricted character unchanged. This is a special property of the construction; equality of local tuples alone would not justify multiplying by $n$.

Let $M_f$ be the tensor of the finite enhancements restricted to $D$. At almost every place the prescribed spherical member is the pinned one. Write $d_\chi$ for its character multiplicities. All characters here have order dividing two. The [individual formula](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121660-L121743) and the unit insertion weights of the linked proof yield for a fixed real tuple of combined character $\chi$ on $D$
$$
            m_{\rm disc}(\pi_\infty\otimes\pi_f)=n\,d_\chi .
$$
The real members are discrete series of principal infinitesimal character. By [Wallach, Theorem 4.3](https://mathweb.ucsd.edu/~nwallach/tempered-cuspidal.pdf#page=8) and the relative cochain calculation in the referee report, these copies are cuspidal and contribute in degree $64d$ only. We count the finite representation in direct-limit cuspidal cohomology. At level $U_f$ multiply its contribution by $\dim\pi_f^{U_f}$.

## 2. The half-grid case

In $A=\Lambda/2\Lambda$ write $Q(x)=(x,x)/2\bmod2$ and $B(x,y)=(x,y)\bmod2$. Identify $x$ with $[x/2]$ in $T[2]$. The span $P$ of the frame roots satisfies $P=P^\perp$ for $B$. The restriction $\epsilon(s)=(-1)^{Q(s)}$ to $P$ is a nontrivial character. The sum of the split real packet characters at one embedding, evaluated on $P$, is
$$
 F(0)=135,\qquad F(s)=8-\epsilon(s)\quad(s\ne0)
$$
by the real-label calculation in the report. All changes of embedding are by frame signs on the angular vector, fixing $P$ pointwise. Thus the number $N_\chi$ of real tuples of character $\chi$ is the Fourier coefficient of $F^d$:
$$
 16N_\chi=
 \begin{cases}
 135^d+7\cdot7^d+8\cdot9^d &\chi=1,\\
 135^d+7\cdot7^d-8\cdot9^d &\chi=\epsilon,\\
 135^d-7^d &\text{otherwise}.
 \end{cases}
$$
Indeed the seven nonzero elements of the kernel of $\epsilon$ give the value seven, and its other coset the value nine. Every coefficient is positive. For $d=1$ they are $16,7,8$, giving the formula above with $d_0=d_1$ for the trivial character and $d_{\rm other}=\sum_{\chi\notin\{1,\epsilon\}}d_\chi$. As a check $16+7+14\cdot8=135$.

## 3. Inversion alone

Now $D=A$ and $K$ contains the real degree-eight subfield $M^+$, so $d$ is divisible by eight. The frame signs need not act trivially on $A$. At embedding $v$ write $l_v$ for the transported principal exponent modulo $2\Lambda$. The real labels are $x+l_v$ for $x$ nonzero singular. Thus the real tuple counts are the $d$-fold additive convolution of the indicator of those 135 vectors, translated by $\sum_v l_v$.

In fact that translation is zero. The restrictions to $M^+$ run equally often through the eight cosets of inversion. Choose representatives in any complementary rank-three subgroup. Changing representatives by inversion does not affect a class modulo two. On each coordinate the sum of the eight signs is zero or eight, since it is the sum of a character. The coordinates of the principal exponent are half-integers, so the resulting vector is in $4\mathbf Z^8\subseteq2\Lambda$.

Identify $\chi$ with $u\in A$ using $B$. The Fourier transform of the 135-point indicator is $135$ at zero and $8(-1)^{Q(s)}-1$ elsewhere, by the quadratic Gauss sum of the report. Its nonzero frequencies consist of 135 values seven and 120 values minus nine. Since $d$ is even, inversion gives
$$
 256N_u=
 \begin{cases}
 135^d+135\cdot7^d+120\cdot9^d &u=0,\\
 135^d+7\cdot7^d-8\cdot9^d &u\ne0,\ Q(u)=0,\\
 135^d-9\cdot7^d+8\cdot9^d &Q(u)=1 .
 \end{cases}
$$
Indeed at $u\ne0$ the sum of the Fourier signs over nonzero singular frequencies is seven or minus nine, and the sum on the other frequencies completes it to minus one. Again every count is positive.

In both cases the finite-part contribution is $n\sum_\chi N_\chi d_\chi$. Taking any character with $d_\chi>0$ supplies a completion common to all strict indices. These formulas do not count boundary cohomology or prove that the cohomology has a distinguished basis. The restriction to totally real fields is essential to this calculation of the archimedean factors.
