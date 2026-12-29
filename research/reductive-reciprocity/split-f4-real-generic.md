# Genericity at the real place in the split F₄ level-one family

Retain the notation and assumptions of the [level-one split \(F_4\) existence theorem](./split-f4-endoscopic-existence.md). Extend the ordinary discrete stabilization, regular pseudocoefficient spectral formula, compatible real transfer, and full finite spherical transfer assumptions of §2 to the split groups \(K,J\) specified below, with their auxiliary central-character data.

Let \(\delta_{\mathrm{gen}}\) be the unique Whittaker-generic member of the split real discrete-series packet of infinitesimal character \(W_G\Lambda\). Write \(m_{\mathrm{gen}}(c)\) for its level-one discrete automorphic multiplicity at the finite Satake sequence \(c\).

### Theorem

For every sequence \(c\),
\[
\boxed{
m_{\mathrm{gen}}(c)\ge\frac14 M_1(c)
\ge \frac18\max\{N_1(c)+N_2(c),\,N_2(c)+N_3(c)\}.
}
\]

Consequently every source \(\sigma\) satisfying Theorem 1 of the existing note gives a level-one cuspidal representation \(\pi\) of split \(F_4\) satisfying
\[
\pi_\infty\simeq\delta_{\mathrm{gen}},\qquad
s_p(\pi)=j(s_p(\sigma))\quad\text{for every finite }p.
\]

In particular this strengthens Corollary 4 at \(\Lambda=(54,18,9,3)\) and the odd-weight family of §7.3.

## 1. First transfer

Use the test
\[
f=\varphi_{\delta_{\mathrm{gen}}}-C_1.
\]

The generic member has trivial Whittaker-relative packet label by [Adams–Kaletha, Lemma 4.3.1 and §4.3](https://arxiv.org/pdf/2409.13375#page=46). The stable orbital integrals of \(f\) vanish. Its transfer coefficient at \(s\in S\) is
\[
1-\frac14\sum_{\chi|_V=1}\chi(s)
=
\begin{cases}
0&s\in V,\\
1&s\notin V.
\end{cases}
\]

The \(H\)-transfer therefore vanishes. The twelve remaining elements form one Weyl orbit of type \(C_3+A_1\), defining one split global endoscope \(K\).

Its dual inclusion will be denoted \(j_K:\widehat K\hookrightarrow\widehat G\). The real transfer is the sum of twelve normalized packet averages
\[
f^K=\sum_{w\in W_K\backslash W_G}\eta_{K,w}.
\]

There is one global coefficient, with twelve real parameter terms.

## 2. The root datum and the six-member \(K\)-packet

For the representative \(s=e_1+e_2\) in the original \(F_4\) coordinates, put
\[
2u_1=e_1-e_2,\quad
2u_2=e_3+e_4,\quad
2u_3=e_3-e_4,\quad
2u_4=e_1+e_2.
\]
The surviving dual roots are
\[
\pm2u_i\quad(1\le i\le4),\qquad
\pm u_i\pm u_j\quad(1\le i<j\le3).
\]

In the \(u_i\) basis for characters and \(2u_i\) basis for cocharacters,
\[
X^*(\widehat T)=D_4,\qquad X_*(\widehat T)=D_4^*.
\]
In particular
\[
\widehat K=(\mathrm{Sp}_6\times\mathrm{SL}_2)/\Delta\mu_2,
\qquad
K=(\mathrm{Spin}_7\times\mathrm{SL}_2)/\Delta\mu_2.
\]

Write \(e_i'\) for the coordinate vectors in these new lattices. Then
\[
S_K=D_4^*/2D_4^*,\qquad
S_K^\vee=D_4/2D_4,\qquad
Z(\widehat K)=\langle e_4'\rangle.
\]

For a \(K\)-dominant infinitesimal character, order the three \(C_3\) coordinates decreasingly. The primal simple roots have types \(B_3+A_1\). Requiring all simple roots to be noncompact gives the compact-root signature
\[
q_0=(1,0,1,1)\pmod2.
\]
This is an affine origin for the signature calculation. It lies outside \(D_4\).

The split label \(x\in D_4/2D_4\) changes the signature to \(q_0+x\). The split \(B_3\) factor has exactly two odd entries among its first three signature coordinates. The split \(A_1\) factor has odd fourth coordinate. Hence the permitted relative parity patterns are
\[
0000,\qquad 1100,\qquad 0110.
\]

Each pattern admits two lifts differing by
\[
\Delta=2e_4'\pmod{2D_4}.
\]

These six possibilities exhaust the packet. Indeed, the simply connected covering kernel has order two, bounding the real component group by two. The connected compact Weyl group has order eight. The full real Weyl group therefore has order at most sixteen, whereas \(|W_K|=96\). The discrete-series classification gives at least six packet members, matching the six-label upper bound.

This uses [Adams–Kaletha, Theorem 2.7.7, §§3.3 and 4.3–4.4](https://arxiv.org/pdf/2409.13375#page=20), with the full real group throughout.

## 3. Two representatives of one stable class

For a permitted parity pattern \(a\), define
\[
P_a=\frac12(\varphi_a+\varphi_{a+\Delta}).
\]

On the three noncentral integral representatives \(e_1',e_2',e_3'\) modulo \(Z(\widehat K)\), the character table is

| Parity pattern | \(e_1'\) | \(e_2'\) | \(e_3'\) |
|---|---:|---:|---:|
| \(0000\) | \(1\) | \(1\) | \(1\) |
| \(1100\) | \(-1\) | \(-1\) | \(1\) |
| \(0110\) | \(1\) | \(-1\) | \(-1\) |

Thus the ordinary six-member packet average
\[
\eta_K=\frac13(P_{0000}+P_{1100}+P_{0110})
\]
has transfer vector
\[
\frac13(1,-1,1).
\]

Instead define
\[
\boxed{A_K=\frac12(P_{1100}+P_{0110}).}
\]
Its transfer vector is
\[
\boxed{(0,-1,0).}
\]

Both tests have total packet coefficient one, hence the same stable orbital integrals by [Dalal, Lemma 5.1.1](https://arxiv.org/pdf/1910.10800#page=28). Consequently
\[
S_{\mathrm{disc}}^K(\eta_K\otimes h_K)
=S_{\mathrm{disc}}^K(A_K\otimes h_K).
\]

This substitution takes place **inside the stable distribution**. The ordinary invariant distributions of the two tests need not agree.

In fact the choice is forced among nonnegative pairwise-symmetric representatives having all three integral transfer coefficients nonpositive. If the masses on the three rows are \(a,b,c\ge0\) with sum one, then the coefficients are
\[
(1-2b,\;2a-1,\;1-2c).
\]
Their simultaneous nonpositivity implies \(b,c\ge1/2\), hence \((a,b,c)=(0,1/2,1/2)\).

## 4. All descendants and the half-integral cancellation

The ordinary global central cocycles for \(K\) and \(J\) vanish. Their dual centers are constant finite groups, and a locally trivial character into such a group is trivial by Chebotarev. See [Kisin–Shin–Zhu, Definition 7.2.2 and §7.2.3](https://math.berkeley.edu/~swshin/KSZ.pdf#page=268).

A contributing real elliptic transfer must admit a matching compact Cartan. Since its dual Cartan has conjugation acting by inversion and the endoscopic element is fixed, \(s^2=1\).

All sixteen classes can therefore be represented by
\[
y=(a,b,c,0)+\frac{\epsilon}2(1,1,1,1),
\qquad a,b,c,\epsilon\in\{0,1\}.
\]

The six integral noncentral classes of \(K\) have connected centralizers of type \(C_2+A_1+A_1\). Multiplication by \(e_4'\) identifies the two Weyl triples modulo the dual center. Thus they yield one ordinary global datum \(J\), with three real terms.

The eight half-integral classes require a separate check. Their connected centralizer has type \(A_2\) and a two-dimensional connected center. The full centralizer has an additional component acting by simultaneous inversion. A potentially nontrivial global action through this component cannot simply be discarded.

For every half-integral \(y\),
\[
\langle\Delta,y\rangle=(-1)^{2y_4}=-1.
\]
The two lifts in every \(P_a\) therefore cancel.

There is also a direct orbital-integral verification that covers arbitrary auxiliary \(z\)-pairs. Let \(d\in K_{\rm ad}(\mathbf R)\) act by the identity in the first factor and by the class of \(\operatorname{diag}(-1,1)\) in \(\mathrm{PGL}_2(\mathbf R)\). A complex lift on the latter factor is \(\operatorname{diag}(i,-i)\), whose cocycle is \(-I\). This gives the cohomology class \(\Delta\) in every compact Cartan. It is Weyl-invariant modulo \(2D_4\).

By [Adams–Kaletha §4.4](https://arxiv.org/pdf/2409.13375#page=47), this adjoint automorphism interchanges the two labels in each row. Choose paired pseudocoefficients by transport under \(d\). Then \(A_K\) is \(d\)-invariant. On every matching regular elliptic stable class, \(d\) preserves ordinary orbital integrals and translates rational classes by \(\Delta\). The transfer-factor variation formula [Adams–Kaletha (2.7)](https://arxiv.org/pdf/2409.13375#page=26) multiplies the transfer factors by \(-1\) for every half-integral element. The corresponding stable transfer vanishes, independently of the absolute normalization of those factors.

The nonelliptic regular orbital integrals vanish by cuspidality of the real pseudocoefficients.

## 5. The terminal \(J\)-calculation

The surviving middle representative \(e_2'\) gives
\[
\widehat J=(\mathrm{Sp}_4\times\mathrm{SL}_2\times\mathrm{SL}_2)/
\Delta\mu_2.
\]
The \(C_2\) coordinates are \(1,3\), with isolated coordinates \(2,4\). The primal group is
\[
J=(\mathrm{Spin}_5\times\mathrm{SL}_2\times\mathrm{SL}_2)/
\{(\epsilon_i):\epsilon_1\epsilon_2\epsilon_3=1\}.
\]

Its dual center is \(\langle e_2',e_4'\rangle\). The four split real labels are
\[
\{0000,1010\}+\{0,\Delta\}.
\]
They fill its annihilator in \(S_K^\vee\).

For the orbital argument, the simply connected real covering group is \(\mathrm{Sp}_4\times\mathrm{SL}_2^2\), which has trivial first cohomology. The rational-class group of a compact Cartan is therefore
\[
D_J=\operatorname{im}H^1(\mathbf R,T_{\mathrm{sc}})
=\{0000,1010\}+\{0,\Delta\},
\quad D_J^\perp=Z(\widehat J).
\]

The uniform average \(\eta_J\) is constant on the rational classes within each regular elliptic stable class. Tate–Nakayama character orthogonality consequently kills every proper transfer.

For completeness, the full finite calculation is as follows. The surviving-root count is calculated from the parity of root pairings. The stabilizer is computed in the signed permutation group, with the \(C_3\) or \(C_2\) coordinates permuted and all signs independent.

| Ambient dual | Classes | Count | Surviving roots | Weyl stabilizer | Connected Weyl order |
|---|---|---:|---:|---:|---:|
| \(K\) | Central | 2 | 20 | 96 | 96 |
| \(K\) | Integral proper | 6 | 12 | 32 | 32 |
| \(K\) | Half-integral | 8 | 6 | 12 | 6 |
| \(J\) | Central | 4 | 12 | 32 | 32 |
| \(J\) | Integral proper | 4 | 8 | 16 | 16 |
| \(J\) | Half-integral | 8 | 2 | 4 | 2 |

The integral proper centralizers in \(J\) are connected of type \(A_1^4\). The half-integral centralizers have identity component of type \(A_1\) with a three-dimensional connected center and component group of order two.

The complete normalized Fourier check, retaining the \(J\)-coordinates \(1,3\), is

| Representatives | \(\eta_K\) | \(A_K\) | \(\eta_J\) |
|---|---:|---:|---:|
| All eight \(\epsilon=1\) | 0 | 0 | 0 |
| \(000,111\) | 1 | 1 | 1 |
| \(100,011\) | \(1/3\) | 0 | 0 |
| \(010,101\) | \(-1/3\) | \(-1\) | 1 |
| \(001,110\) | \(1/3\) | 0 | 0 |

Here the three-bit rows use \(\epsilon=0\). The sixteen representatives give the displayed root counts, Weyl stabilizers and character sums by the stated parity and signed-permutation rules.

## 6. Real signs, global coefficients and regularity

Use the split product embeddings
\[
\widehat J\xrightarrow{j_{JK}}\widehat K
\xrightarrow{j_K}\widehat G
\]
with identity Weil coordinate.

The surviving transfers have quasi-split Kottwitz signs \(+1\). The virtual split-torus representations in the Whittaker epsilon factors vanish. [Adams–Kaletha, Theorem 5.1.1(2) and Remark 5.1.2](https://arxiv.org/pdf/2409.13375#page=49) give the source virtual character with packet-label coefficients and the target stable sum of ordinary characters, using synchronized torus measures. [Dalal, Corollary 5.1.4](https://arxiv.org/pdf/1910.10800#page=29) supplies the Euler–Poincaré transfer span.

For the product embeddings, the auxiliary extending characters are trivial. One can use the split \(z\)-extensions obtained by adjoining a \(\mathbf G_m\) to the simply connected cover of \(K\) and \(\mathbf G_m^2\) to that of \(J\), embedding their respective covering kernels diagonally in the added tori. Use quotient measures on the **entire** extending torus at real places. Hilbert 90 gives surjectivity onto the full real groups. No further real component factor occurs. See [Kisin–Shin–Zhu §§7.2.9–10 and 7.4.7](https://math.berkeley.edu/~swshin/KSZ.pdf#page=272).

The relative Tamagawa numbers are
\[
\tau_1(G)=1,\qquad \tau_1(K)=2,\qquad \tau_1(J)=4.
\]
The last number uses the dual center of \(J\). Both relative outer groups are trivial. The \(C_3\) and isolated \(A_1\) factors of \(\widehat K\) are distinguished, so the two \(A_1\) factors in \(\widehat J\) cannot be exchanged by an ambient normalizer. Nor can conjugation change an integral lift by the simultaneous central negative, since the isolated \(\mathrm{SL}_2\) scalar is preserved.

Thus [Kottwitz, (5.1.1), §§7.4–7.6 and Theorem 8.3.1](https://math.uchicago.edu/~drinfeld/langlands/Kottwitz.pdf#page=23) gives
\[
\boxed{\iota(G,K)=\iota(K,J)=\tfrac12.}
\]

The coefficient regularity needed at each stage is automatic. In \(2u_i\) coordinates,
\[
\rho_K=(5/2,3/2,1/2,1/2),\qquad
\rho_J=(3/2,1/2,1/2,1/2).
\]
Both belong to \(D_4^*\). Every positive simple dual root of a descendant is a transported \(F_4\) root pairing positively with the original dominant \(\Lambda\). Its pairing is at least two by the original strict coefficient condition. Subtracting the descendant half-sum leaves strictly positive integral simple-coroot pairings.

Consequently [Dalal, Proposition 6.3.3](https://arxiv.org/pdf/1910.10800#page=45) applies to the additional spectral sums.

## 7. Stable substitution and exact finite extraction

For each of the twelve \(K\)-packets, the only surviving proper transfer of \(A_{K,w}\) is
\[
A_{K,w}^J=-\eta_{J,w,2}.
\]
All proper transfers of \(\eta_{J,w,2}\) vanish. Ordinary stabilization therefore gives
\[
\begin{aligned}
S_{\rm disc}^K(\eta_{K,w}\otimes h_K)
&=S_{\rm disc}^K(A_{K,w}\otimes h_K)\\
&=I_{\rm disc}^K(A_{K,w}\otimes h_K)
+\frac12 I_{\rm disc}^J(\eta_{J,w,2}\otimes h_J).
\end{aligned}
\]
The positive sign is the result of subtracting the negative transfer.

For \(h\) in the finite spherical Hecke algebra of \(G\), take
\[
\widehat h_K=\widehat h\circ j_K,\qquad
\widehat h_J=\widehat h\circ j_K\circ j_{JK}.
\]
The required full spherical transfer for the nonsimply connected intermediate group is covered by the central-averaging formulation of [Kisin–Shin–Zhu, Proposition 7.4.11](https://math.berkeley.edu/~swshin/KSZ.pdf#page=286), as well as the product-embedding statement in [Dalal, Theorem 5.4.2](https://arxiv.org/pdf/1910.10800#page=33). Retain the original assumption of compatibility at every finite prime, including \(2\).

Define \(U_w(c)\) as the unweighted sum of discrete multiplicities of the four selected \(K\)-members in \(A_{K,w}\), with level one and pushed sequence \(c\). Define \(V_{w,2}(c)\) analogously using all four members of the corresponding middle \(J\)-packet and the composite pushforward.

Take the finite union of all \(G\)-sequences and all pushed \(K,J\)-sequences entering these spectral sums. The normalized spherical Satake algebra on \(G\) separates any two distinct sequences at some finite prime. The interpolation construction of §5 of the existing note therefore provides a single test with value one at \(c\) and zero at every competing sequence. The transferred tests have these same values on their respective pushforwards.

This isolates the actual sequence at all finite primes. Every source sequence with the same pushforward is included.

The resulting exact identity is
\[
m_{\mathrm{gen}}(c)-\frac{M_1(c)}4
=
\frac12\sum_{w\in W_K\backslash W_G}
\left(\frac{U_w(c)}4+\frac{V_{w,2}(c)}8\right).
\]
Equivalently,
\[
\boxed{
16m_{\mathrm{gen}}(c)-4M_1(c)
=2\sum_w U_w(c)+\sum_w V_{w,2}(c).
}
\]

All terms on the right are nonnegative. Theorem 2 of the existing note gives the claimed lower bound in terms of the \(N_i(c)\). Since the original source contributes to some \(N_i(c)\), the generic real multiplicity is positive. The existing Wallach argument supplies cuspidality.

\(\square\)

## Scope

The additional assumptions concern ordinary stabilization and its compatible spectral and transfer conventions for \(K,J\). The exact inequality already applies whenever \(M_1(c)>0\), independently of how that occurrence was obtained.

The conclusion is **Whittaker genericity at infinity**. Finite-place genericity, a nonzero global Whittaker coefficient, uniqueness, and arbitrary geometric \(F_4\)-parameters remain separate questions.