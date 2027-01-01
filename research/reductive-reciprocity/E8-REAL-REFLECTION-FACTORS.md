# The real reflection: two reciprocal powers of π

**Local check for [mixed cubic support](E8-SUPPORT-WITHOUT-GRAM.md), not a proof of support.** One can calculate the ordinary adjoint factors without extending the odd-polygon theorem beyond its hypotheses. The orientation twist does change the real Euler factor. The ratio at one is not 1. The change cancels against the inverse ratio in the local response.

## 1. The real parameter

Let the ground completion be real, and let the decomposition group in a dihedral extension of degree $2p$ for p an odd prime act by a reflection. Use a bounded angular parameter into split dual E₈, regular and integral on the roots. Write $V$ for its complex adjoint representation of the real Weil group, and $\eta$ for the orientation character, here the sign. The compact circle centralizes a maximal torus and its full centralizer is that torus by regularity. The real switch acts on the cocharacter by negation. Its Weyl element must be $-1$, since $-1$ belongs to the E₈ Weyl group and a regular cocharacter has trivial stabilizer.

Thus the Cartan gives eight sign lines. The 240 roots give 120 exchanged pairs: the real switch sends each root to its negative. Repetitions of angular weights across distinct pairs do not matter. Twisting a pair by sign gives an isomorphic pair (change the sign of one basis vector). Only the eight Cartan lines change, from sign to trivial. With the [real gamma normalization](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L89664-L89671) and [parity convention](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L92914-L92922) of XXII,
$$
 \frac{L_{\mathbf R}(s,V\otimes\eta)}{L_{\mathbf R}(s,V)}
 =\left(\frac{\Gamma_{\mathbf R}(s)}{\Gamma_{\mathbf R}(s+1)}\right)^8,
 \qquad \Gamma_{\mathbf R}(s)=\pi^{-s/2}\Gamma(s/2).
$$
At one this gives $\pi^8$, since $\Gamma_{\mathbf R}(1)=1$ and $\Gamma_{\mathbf R}(2)=1/\pi$. At the midpoint the **epsilon** ratio, in contrast, is $i^{-8}=1$. This agrees with the [sign-motion determinant check](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L129367-L129395). Neither calculation makes the orientation-twisted test identical to an untwisted test.

## 2. Count the real and complex slots independently

The edges form p conjugate pairs. Each vertex color has one fixed point and $(p-1)/2$ conjugate pairs. Put $R=L_{\mathbf R}(1,V)$ and $C=L_{\mathbf C}(1,V|_{W_{\mathbf C}})$. The local part of the edge completed adjoint divided by the two vertex completed adjoints is
$$
 \frac{C^p}{(R\,C^{(p-1)/2})^2}
 =\frac C{R^2}
 =\frac{L_{\mathbf R}(1,V\otimes\eta)}{R}
 =\pi^8.
$$
The middle identity is induction of local L-factors, equivalently the gamma duplication formula on the Cartan lines and the exchanged pairs. For the cubic this is three complex slots over two copies of one real plus one complex slot. The repeated comparison has one changing real slot with the same quotient and a split complex slot giving 1. No variable p remains.

## 3. What this removes and what it leaves

For the derived adjoint at the identity marking, [XXII's response](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L130686-L130705) at one is the transformed test multiplied by $L_{\mathbf R}(1,V)/L_{\mathbf R}(1,V\otimes\eta)=\pi^{-8}$. Thus the factor in §2 cancels it **if** the proposed identity-term reduction is valid. This checks the direction of the quotient in [XXVI.A's calculation](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39232-L39259), not the availability of that theorem in the mixed setting. Its [odd polygons require split infinity](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L39117-L39135).

The unresolved issue is whether an allowed regular test with the required nonzero **transformed** value can be used in the global comparison after the chart, sector and central corrections. An equality of gamma factors cannot supply such a test. In particular the imaginary normal insertion at a [reversing wall](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L129215-L129239) is still present.