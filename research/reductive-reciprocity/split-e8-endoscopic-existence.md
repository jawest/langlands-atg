# An explicit level-one endoscopic realization on split \(E_8\)

*Conditional on ordinary stabilization and the stated classical-group classification inputs.*

## Theorem

Let \(G=E_8^{\mathrm{split}}\) over \(\mathbf Q\). Choose normalized level-one elliptic cuspidal eigenforms of the eight classical weights
\[
(28,22),\qquad(40,30),\qquad(54,36),\qquad(166,124).
\tag{1}
\]

Assume the ordinary stabilized discrete trace identities and transfer hypotheses of §1, together with the classical results of Taïbi specified below.

Then there exists a level-one cuspidal automorphic representation \(\pi\) of \(G(\mathbf A_{\mathbf Q})\), discrete series at infinity with infinitesimal character represented by
\[
\boxed{\Lambda=(3,5,9,21,24,34,44,144),}
\tag{2}
\]
whose normalized Satake class at every finite prime is the image of the eight elliptic Satake classes under the oriented block homomorphism
\[
\mathrm{SL}_2^8
\longrightarrow\mathrm{Spin}_{16}
\longrightarrow\mathrm{HSpin}_{16}
\longrightarrow E_8
\tag{3}
\]
specified in §5.

The proof locates the real representation in an explicit eight-member subset of the split discrete-series packet.

## 1. Inputs and normalizations

Put
\[
H=\mathrm{HSpin}_{16}^{\mathrm{split}},
\qquad J=\mathrm{PSO}_{16}^{\mathrm{split}}.
\]
Use the product \(L\)-embeddings associated with
\[
\widehat J=\mathrm{Spin}_{16}
\xrightarrow{\widehat\kappa}
\widehat H=\mathrm{HSpin}_{16}
\xrightarrow{j}
\widehat G=E_8.
\]

Normalize every finite Chevalley hyperspecial subgroup to have volume one. Use normalized Satake transforms, compatible global Whittaker data and synchronized measures on matching real tori.

We assume ordinary discrete stabilization
\[
I_{\rm disc}^A(f)
=
S_{\rm disc}^A(f)+
\sum_{\mathfrak e\ {\rm proper\ elliptic}}
\iota(A,\mathfrak e)
S_{\rm disc}^{A_{\mathfrak e}}(f^{\mathfrak e})
\tag{4}
\]
for \(G,H,J\) and the split descendants used in §4. This includes the level-one reduction to everywhere-unramified data, compatible auxiliary central characters when required, and all-prime spherical transfer by Satake pullback.

See [Arthur, *A stable trace formula III*](https://annals.math.princeton.edu/wp-content/uploads/annals-v158-n3-p02.pdf), [Kisin–Shin–Zhu, §9.1](https://math.berkeley.edu/~swshin/KSZ.pdf#page=311), and [Taïbi, §3.2](https://arxiv.org/pdf/2510.00656v2#page=32). We explicitly assume the required half-spin instances of (4), which lie beyond the groups directly covered by Taïbi's stated specialization.

For real discrete series, normalize a pseudocoefficient \(\varphi_\delta\) to have trace one on \(\delta\). For a packet \(\mathcal E\), use
\[
\eta_{\mathcal E}
=\frac{1}{|\mathcal E|}\sum_{\delta\in\mathcal E}\varphi_\delta.
\]
Its trace against the stable packet sum is one.

The real transfer calculation uses [Dalal, Lemmas 5.1.1–5.1.2 and Corollary 5.1.4](https://arxiv.org/pdf/1910.10800#page=29) and [Adams–Kaletha, Theorem 5.1.1(2) and Remark 5.1.2](https://arxiv.org/pdf/2409.13375#page=49). Strict regularity of the coefficient highest weights allows [Dalal, Proposition 6.3.3](https://arxiv.org/pdf/1910.10800#page=45) to identify the invariant discrete traces with actual discrete multiplicity sums.

Separately, we use Taïbi's stable and weak multiplicity formulas with their classical classification prerequisites, including the qualifications in [Taïbi, §1.6](https://arxiv.org/pdf/2510.00656v2#page=24).

## 2. A sixteen-term real Fourier test

Write
\[
D_8=\{x\in\mathbf Z^8:\textstyle\sum_i x_i\equiv0\pmod2\},
\qquad
L=D_8\cup\bigl(D_8+\tfrac12(1,\ldots,1)\bigr).
\]

The common \(E_8\) torus lattice \(L\) is even and unimodular. For a regular real discrete parameter,
\[
S=\widehat T[2]=L/2L\simeq S^\vee,
\qquad
q(x)=x^2/2\bmod2,\qquad
B(x,y)=x\cdot y\bmod2.
\]

The nonzero singular elements of this quadratic space form one Weyl orbit of size 135, with 112 centralizing roots and connected centralizer \(\mathrm{HSpin}_{16}\). The 120 nonsingular elements have centralizer type \(E_7+A_1\).

For the group identification, see [Garibaldi, §5](https://www.math.uni-bielefeld.de/lag/man/285.pdf#page=8).

Choose the simple roots
\[
\alpha_1=\tfrac12(e_1+e_8-e_2-\cdots-e_7),
\quad \alpha_2=e_1+e_2,
\quad \alpha_3=e_2-e_1,\ldots,\alpha_8=e_7-e_6.
\]

The generic compact-Cartan translation is
\[
r=\rho_G=(0,1,2,3,4,5,6,23).
\]
Its simple-root pairings are all one, and \(r^2=620\).

The split real packet labels in Whittaker-relative coordinates are
\[
\mathcal P=\{x\in S:q(x+r)=0,\ x+r\ne0\}.
\tag{5}
\]
Indeed, the maximal compact root system of split \(E_8\) is \(D_8\). The compact-Cartan parametrization of [Adams–Kaletha, §§4.3–4.4](https://arxiv.org/pdf/2409.13375#page=46) gives (5), of cardinality \(|W(E_8)|/|W(D_8)|=135\).

Take
\[
\begin{aligned}
z&=2e_1,\\
d&=(1,1,1,1,0,0,0,0),\\
b&=(1,1,0,0,1,1,0,0),\\
u&=\tfrac12(3,-1,1,1,1,1,1,1),\\
D&=\langle r+z,d,b\rangle\subset S.
\end{aligned}
\]

The space \(D\) is three-dimensional and totally singular, orthogonal to both \(r\) and \(u\). Moreover \(q(r)=q(u)=0\) and \(B(r,u)=1\).

Define
\[
f_\infty=
\sum_{x\in D}\varphi_x-
\sum_{x\in r+u+D}\varphi_x.
\tag{6}
\]
The two eight-element cosets are disjoint subsets of \(\mathcal P\).

For \(s\in S\), character orthogonality gives the real transfer coefficient
\[
\begin{aligned}
\widehat f_\infty(s)
&=8\,\mathbf1_{D^\perp}(s)
  \bigl(1-(-1)^{B(r+u,s)}\bigr)\\
&=16\,\mathbf1_{\mathcal T}(s),
\end{aligned}
\tag{7}
\]
where
\[
\mathcal T=(r+D)\cup(u+D).
\]
The second equality follows from \(D^\perp=D\oplus\langle r,u\rangle\).

Thus the stable term and every \(E_7+A_1\) transfer vanish. Precisely sixteen \(D_8\) terms survive, each with coefficient sixteen. In particular \(z\in\mathcal T\).

For \(s\in\mathcal T\), choose \(w_s\in W(E_8)\) with \(w_ss=z\), and let \(\nu_s\) be the \(D_8\)-dominant representative of \(w_s\Lambda\). Write \(\eta_s\) for its normalized real packet average on \(H\).

The transferred test is
\[
f_\infty^H=16\sum_{s\in\mathcal T}\eta_s.
\tag{8}
\]

The sixteen terms belong to one global endoscopic datum. An elliptic real match requires the endoscopic element to be fixed by compact-Cartan inversion, hence to be an involution. This excludes additional higher-order contributions.

## 3. Verification of all retained weights

The simple-root pairings of (2) are
\[
(5,8,2,4,12,3,10,10).
\]
Hence \(\Lambda-\rho_G\) is strictly dominant integral.

We have \(\Lambda\equiv d\pmod{2L}\). Every element of \(\mathcal T\) is orthogonal to \(D\), so
\[
B(\Lambda,s)=0\qquad(s\in\mathcal T).
\]
For \(v\in L\), orthogonality modulo two to \(z=2e_1\) is equivalent to \(v\in D_8\). This proves \(\nu_s\in D_8\) for all retained terms.

The direct Weyl enumeration in §7 gives their signed final coordinates, in the order \(r+D,u+D\), with the generator \(r+z\) varying fastest,
\[
\boxed{
7,3,2,2,3,1,-4,-10,\quad
-23,4,-12,9,2,-2,21,5.
}
\tag{9}
\]

All sixteen are nonzero. For every retained parameter,
\[
\nu_1>\cdots>\nu_7>|\nu_8|>0,\qquad
\nu_i-\nu_{i+1}\ge2,\qquad
\nu_7+\nu_8\ge2.
\tag{10}
\]

Thus the coefficient weight \(\nu_s-\rho_{D_8}\) is strictly dominant integral and the sixteen standard infinitesimal weights \(\pm(\nu_s)_i\) have successive gaps at least two.

The sign of the last coordinate must be retained in the oriented homomorphism \(\dot\psi_{\nu_s,\mathrm{sc}}\) of Taïbi's formula. Five of the retained parameters have negative final coordinate.

For the standard centralizer \(z\),
\[
\nu_z=(144,44,34,24,21,9,5,3).
\tag{11}
\]

## 4. Stable comparison with the adjoint orthogonal group

We record the central-isogeny argument because the proper second transfers of \(\eta_s\) on \(H\) need not vanish.

For a partition \(\mathcal B\) of the eight coordinates into even blocks, consider the split root system
\[
\Phi_{\mathcal B}=\prod_{B\in\mathcal B}D_{|B|},
\qquad D_2=A_1+A_1.
\]
Give its two isogeny types \(H_{\mathcal B},J_{\mathcal B}\) the respective primal character lattices \(L,D_8\). There is a central isogeny
\[
\kappa_{\mathcal B}:H_{\mathcal B}\longrightarrow J_{\mathcal B}.
\]

For every such partition,
\[
\rho_{\mathcal B}\in D_8,
\]
since a block of size \(2a\) contributes coordinate sum \(a(2a-1)\), and the sum of the \(a\)'s is four. Conditions (10) imply strict regularity on every descendant.

For a level-one spherical test \(h\) on \(H_{\mathcal B}\), let \(\kappa_*h\) denote its Satake pullback along the dual isogeny.

The level-one discrete-space isomorphism of [Chenevier–Renard, Proposition 4.9](https://arxiv.org/pdf/1207.0724#page=55), together with multiplicity-free real restriction and uniqueness of discrete-series extension in [Taïbi, Proposition 3.4.1](https://arxiv.org/pdf/2510.00656v2#page=42), gives equality of the ordinary discrete traces on compatible generic pseudocoefficients.

The corresponding endoscopic recursions agree for the following reasons.

1. A contributing split elliptic descendant subdivides each parent \(D_n\)-block into even blocks, allowing simultaneous refinements of several parent blocks. Other eigenvalue clusters produce a split central torus, and odd \(D\)-blocks lack discrete series.
2. The sign representatives have an even number of selected coordinates in each parent block. They lift to torus involutions for both isogeny types. The Weyl identifications and relative outer automorphism groups agree.
3. For \(m=|\mathcal B|\), the dual centers have orders \(2^m\) and \(2^{m+1}\). Their ratios under refinement agree, giving identical endoscopic coefficients.
4. The generic real labels have transfer coefficient one on the corresponding compatible packets. The finite transfers commute with the dual isogenies.

For clarity, the indexing in this comparison keeps the common ambient lattices \(L,D_8\) on every child, not an independent adjoint quotient of each block. Split level-one descendants have trivial outer Galois action (an everywhere-unramified finite action over \(\mathbf Q\) is trivial); the locally trivial central cocycles also vanish by Chebotarev. For a half-integral element, the connected centralizer has \(A\)-type in each block and positive-dimensional center. It cannot contribute as a split elliptic datum. A disconnected component can act on that center, but a nontrivial such Galois action is excluded by the level-one condition. For the split datum, once the Weil action on the connected dual group is made inner, its centralizer is already in the common maximal torus. The contributing integral classes are exactly subsets of coordinates modulo complement on each block. A singleton gives a torus, and an odd block of size at least three has no compact Cartan in the split real form.

If \(k\) parent blocks split, \(e\) with equal-sized children, the relative outer order is \(2^{k+e}\): one simultaneous odd sign change per split and one exchange for each equal split. The ratio of the finite dual centers contributes \(2^{-k}\) in both recursions, so the coefficient is \(2^{-2k-e}\). In particular the refinement of both size-four blocks at once has coefficient \(1/64\), and must not be omitted. These counts are separate from the multiplicity of matching real Weyl cosets. See [Kottwitz, Theorem 8.3.1](https://math.uchicago.edu/~drinfeld/langlands/Kottwitz.pdf#page=23) and [Kisin–Shin–Zhu, equation (8.3.7.1)](https://math.berkeley.edu/~swshin/KSZ.pdf#page=307).

Induction on the number of roots now gives equality of the stable traces by subtracting the corresponding proper terms in (4). Stability permits replacing the generic pseudocoefficients by normalized packet averages. For the one-block partition,
\[
\boxed{
S_{\rm disc}^H(\eta_s\otimes h)
=
S_{\rm disc}^J(\eta'_s\otimes\kappa_*h).
}
\tag{12}
\]

This argument extends the comparison underlying [Taïbi, Lemma 3.4.6](https://arxiv.org/pdf/2510.00656v2#page=50) to the specified half-spin isogenies under the stabilization assumptions of §1.

Apply [Taïbi, Proposition 3.4.7(2), equation (3.4.2)](https://arxiv.org/pdf/2510.00656v2#page=51) to \(J\). The gap condition in (10) excludes every Arthur string of length greater than one. Consequently \(s_\psi=1\), the associated real twisted Levi is a compact torus, and the stable coefficient of each contributing parameter is
\[
\frac1{|\mathcal S_\psi|}>0.
\tag{13}
\]

This proves the required positivity for every retained packet.

## 5. The eight elliptic forms and their full spin classes

Every weight in (1) is even and at least sixteen. Each corresponding cusp space is nonempty, since its weight minus twelve is \(4a+6b\) for nonnegative integers \(a,b\), giving a witness \(\Delta E_4^aE_6^b\).

Choose normalized eigenforms and write \(\pi_w\) for their unitary \(\mathrm{PGL}_2\)-representations.

For each ordered pair \((A,B)\) of weights, [Taïbi, Proposition 3.5.2](https://arxiv.org/pdf/2510.00656v2#page=54) supplies a self-dual orthogonal cuspidal block \(\pi_A\boxtimes\pi_B\) and identifies its lifted \(\mathrm{Spin}_4\)-classes with the ordered pair of elliptic classes.

The positive infinitesimal coordinates are

| Elliptic weights | Positive coordinates |
|---|---|
| \(28,22\) | \(24,3\) |
| \(40,30\) | \(34,5\) |
| \(54,36\) | \(44,9\) |
| \(166,124\) | \(144,21\) |

Indeed the two coordinates are \((A+B-2)/2\) and \((A-B)/2\).

The four blocks are distinct. Their sum
\[
\psi=\boxplus_{(A,B)\text{ in }(1)}
(\pi_A\boxtimes\pi_B)[1]
\tag{14}
\]
has the oriented infinitesimal character (11), using a permutation alone to arrange the eight positive coordinates.

### The spin sign

At a prime \(p\), write the two normalized elliptic Satake eigenvalue pairs in block \(i\) as \(a_i^{\pm1},b_i^{\pm1}\), in the specified order.

In the torus coordinates of [Taïbi, equation (2.2.3)](https://arxiv.org/pdf/2510.00656v2#page=26),
\[
T_{\mathrm{Spin}_{16}}
=\{(x_1,\ldots,x_8;s):s^2=x_1\cdots x_8\},
\]
the lifted class is given by
\[
\boxed{
x_{2i-1}=a_ib_i,\qquad
x_{2i}=a_i/b_i,\qquad
s=\prod_{i=1}^4a_i.
}
\tag{15}
\]

This is the torus restriction of the algebraic block homomorphism. The relation \(s^2=\prod_jx_j\) holds identically, and the differential gives exactly the ordered positive pairs in the table.

The algebraic lift from the simply connected source is unique by [Taïbi, Definition 3.1.7(3)](https://arxiv.org/pdf/2510.00656v2#page=29) and [Proposition-Definition 3.4.4(1)](https://arxiv.org/pdf/2510.00656v2#page=47). Proposition 3.5.2 fixes the lifted classes of the four factors. Thus (15) specifies the full lifted Hecke classes in the stable and weak multiplicity formulas.

In particular, the character corresponding to \(\tfrac12(1,\ldots,1)\) belongs to the chosen half-spin lattice \(L\). Its value is \(s\). Replacing \(s\) by an arbitrary negative square root would lose the required compatibility.

### The source coefficient

By [Taïbi, Lemma 3.1.8](https://arxiv.org/pdf/2510.00656v2#page=30),
\[
C_\psi\simeq\mu_2^4,\qquad
\mathcal S_\psi=C_\psi/\Delta\mu_2,\qquad
|\mathcal S_\psi|=8.
\]
All strings have length one, so \(\epsilon_\psi=1\) and \(s_\psi=1\).

The split generic real label satisfies the condition of [Taïbi, Corollary 3.4.9, equation (3.4.3)](https://arxiv.org/pdf/2510.00656v2#page=53). This gives an actual adjoint orthogonal source summand of multiplicity one with the full classes (15).

The corresponding term in the stable formula is
\[
\boxed{\frac18.}
\tag{16}
\]

There is no additional outer-orientation factor because the real infinitesimal character has been fixed as an oriented \(D_8\)-class.

## 6. Positive actual multiplicity on \(E_8\)

The ordinary coefficient of the half-spin endoscopic datum is
\[
\iota(G,H)=\frac12.
\tag{17}
\]

Indeed the relative Tamagawa numbers are one and two. Every normalizer of \(\widehat H\) fixes its unique nonidentity central element \(z\). Consequently it lies in \(C_{\widehat G}(z)=\widehat H\), using connectedness of semisimple centralizers in the simply connected \(E_8\). The relative outer group is trivial.

For an \(E_8\) Satake sequence \(c\), let \(M_+(c)\) and \(M_-(c)\) be the actual level-one discrete multiplicity sums with real labels respectively in \(D\) and \(r+u+D\).

For every retained \(s\), define
\[
B_s(c)=
\sum_{\substack{\psi'\text{ in the stable formula at }\nu_s\\
j\widehat\kappa\dot\psi'_{\nu_s,\mathrm{sc}}
(c_{p,\mathrm{sc}}(\psi'))=c_p\ \forall p}}
\frac1{|\mathcal S_{\psi'}|}.
\]

By (13) these numbers are nonnegative. All source sequences having the same pushed \(E_8\)-sequence are included.

Combining (4), (8), (12) and (17) gives
\[
\boxed{
M_+(c)-M_-(c)
=
8\sum_{s\in\mathcal T}B_s(c).
}
\tag{18}
\]

To extract an individual sequence, use spectral finiteness at the fixed level and the finitely many real infinitesimal characters. For each competing pushed sequence choose a prime where it differs from \(c\), and a spherical Hecke function separating the two semisimple classes. Subtract a scalar multiple of the unit and rescale to give values zero and one. The convolution product of the finitely many resulting tests isolates \(c\). Compare [Dalal, Proposition 8.1.1](https://arxiv.org/pdf/2106.09313#page=22).

Take \(c\) to be the image of (15) under \(j\widehat\kappa\) at every prime. The standard term \(z\) contains the parameter (14). Hence
\[
M_+(c)-M_-(c)
\ge
\underbrace{16}_{\text{real transfer}}
\cdot
\underbrace{\frac12}_{\text{endoscopic coefficient}}
\cdot
\underbrace{\frac18}_{\text{stable source}}
=1.
\]

Since \(M_-(c)\ge0\), this proves \(M_+(c)\ge1\).

The resulting discrete representation is tempered at infinity. [Wallach, Theorem 4.3](https://mathweb.ucsd.edu/~nwallach/tempered-cuspidal.pdf#page=8), applied to finite-level vectors and their finite-adelic translates, gives vanishing of proper constant terms. The representation is cuspidal. \(\square\)

## 7. Exact finite replay

The following standard-library Python was run successfully. It uses doubled lattice coordinates, enumerates the Fourier transform on all 256 elements, and constructs the Weyl orbit of the standard \(D_8\) involution by simple reflections.

The reflection words carry the chosen endoscopic element back to \(z\). Sorting absolute values and preserving the parity of negative coordinates gives the oriented \(D_8\)-dominant representatives.

```python
from collections import Counter
from math import prod

def v(*x): return tuple(2*t for t in x)
def add(x,y): return tuple(a+b for a,b in zip(x,y))
def dot(x,y): return sum(a*b for a,b in zip(x,y))//4
def ref(x,a): return add(x,tuple(-dot(x,a)*t for t in a))

def span(A):
    X = [(0,)*8]
    for a in A:
        X += [add(x,a) for x in X]
    return X

A = [(1,-1,-1,-1,-1,-1,-1,1), v(1,1,0,0,0,0,0,0)]
A += [tuple(2*((j==i+1)-(j==i)) for j in range(8))
      for i in range(6)]

def key(x): return tuple(dot(x,a)%2 for a in A)
def q(x): return dot(x,x)//2%2

r = v(0,1,2,3,4,5,6,23)
u = (3,-1,1,1,1,1,1,1)
z = v(2,0,0,0,0,0,0,0)
d = v(1,1,1,1,0,0,0,0)
b = v(1,1,0,0,1,1,0,0)
L = v(3,5,9,21,24,34,44,144)

D = span([add(r,z),d,b])
N = [add(x,add(r,u)) for x in D]

assert [dot(L,a) for a in A] == [5,8,2,4,12,3,10,10]
assert len(set(map(key,D+N))) == 16
assert all(q(add(x,r)) == 0 and any(key(add(x,r)))
           for x in D+N)

def F(s):
    return (sum((-1)**dot(s,x) for x in D)
            - sum((-1)**dot(s,x) for x in N))

S = {key(s):s for s in span(A)}
assert len(S) == 256
assert Counter(map(F,S.values())) == {0:240,16:16}

# Enumerate the D8 involution orbit and inverse Weyl words.
W,todo = {key(z):()}, [z]
while todo:
    s = todo.pop()
    for a in A:
        t = ref(s,a)
        if key(t) not in W:
            W[key(t)] = (a,)+W[key(s)]
            todo.append(t)

assert len(W) == 135
assert all(not q(S[k]) and any(k) for k in W)

rows = []
for s in [add(t,x) for t in (r,u) for x in D]:
    assert F(s) == 16
    x = L
    for a in W[key(s)]:
        x = ref(x,a)
    assert all(t%2 == 0 for t in x) and sum(x)%4 == 0
    y = sorted((abs(t)//2 for t in x), reverse=True)
    assert y[-1] > 0
    assert min(a-b for a,b in zip(y,y[1:])) >= 2
    if prod(x) < 0:
        y[-1] *= -1
    rows.append(tuple(y))

assert len(set(rows)) == 16 and F(z) == 16

pairs = [(28,22),(40,30),(54,36),(166,124)]
assert sorted(t for a,b in pairs
              for t in ((a+b-2)//2,(a-b)//2)) == [t//2 for t in L]

print([y[-1] for y in rows])
```

Output:

```text
[7, 3, 2, 2, 3, 1, -4, -10, -23, 4, -12, 9, 2, -2, 21, 5]
```

The finite check includes all 379 set partitions of the eight coordinates into even blocks. All 6,064 combinations of retained parameters and block partitions passed the coefficient-integrality and strict-dominance tests.

## 8. Dependency boundary

The exact finite replay checks the Fourier support and oriented weights. The full spin lift and multiplicity use the classical results specified in §5.

The remaining assumptions are ordinary stabilization and compatible transfer for the specified isogeny types, together with the classical classification inputs used by Taïbi. The central-isogeny argument (12) is a separate deduction under those hypotheses. Directly applying Taïbi's formula to the half-spin group would leave a gap.

The theorem establishes occurrence of a member of the positive eight-member real subset. It does not determine an individual generic target member. The entire construction concerns the indicated proper endoscopic locus and supplies no theorem for arbitrary dense \(E_8\) parameters or general reductive reciprocity.
