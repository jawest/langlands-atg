# Eight global twists, four exteriors and eight dyadic maps in split $E_8$

## Result

For the **unreversed** example of [the primitive quartic audit, §§4–5](https://github.com/jawest/langlands-atg/blob/d43490f49e4449d2961d388e381d0b1cef004746/research/reductive-reciprocity/FIELD-CUT-E8-QUARTIC-AUDIT.md#L35-L65), the eight cohomology classes separate as follows.

| Test on a fixed class | Number passing, including itself |
|---|---:|
| Same restriction on the Weyl kernel after alignment | 8 |
| Elementwise conjugacy on every coset | 2 |
| Simultaneous conjugacy of the entire dyadic restriction | 1 |
| Same whole tuple | 1 |

For the specified twist by $K(\sqrt\alpha)$ each exterior has **two strict classes**, with different dyadic maps and identical local classes at all other places. The pinned discrete multiplicity of **each** of these tuples is **one** under the spectral assumptions in §6. Its strict reciprocal mass and stable mass are each $1/8$. The total pinned count on the exterior is two.

The distinction already occurs on two elements of dyadic inertia. It depends on the dyadic twist. If a scalar quadratic twist factors locally through the Weyl quotient, **one** exterior splits into two tuples and **three** have just one tuple each, with pinned multiplicity two. All four choices for the two local signs are realized globally. For a fixed integral representative the exceptional sign choice is characterized by centralizer dimensions in §4. The finite and compact group calculations below are independent of arithmetic reciprocity. Exhaustion by these classes in the manuscript's category and the multiplicity assertion use separate conditional inputs.

## 1. Model and the dyadic restriction

Use the compact form, with additive torus $T=\mathbf R^8/\Lambda$ in turns, where
$$
 D_8=\{a\in\mathbf Z^8:\textstyle\sum a_i\equiv0\bmod2\},\qquad
 \Lambda=D_8\cup(\tfrac12\mathbf1+D_8).
$$
The roots are the signed two-coordinate roots and the half-sign vectors of even minus parity. This self-dual lattice is both character and cocharacter lattice. Write $P$ for the right cyclic shift, $s=-1$, and $z=e_1\bmod\Lambda$. Set $K=\mathbf Q(\alpha)$, $\alpha^4-\alpha+1=0$, and $C=\mathbf Q(\zeta_{32})$. The quartic is irreducible modulo two (no linear or quadratic factor) and $C$ is totally ramified there. Consequently $K$ has one dyadic place, unramified of degree four, and $KC/K$ has full inertia $\Omega=C_8\times C_2$, acting by $P$ for fifth powering and $s$ for conjugation.

Use the standard subgroup obtained from $\mathrm{Spin}(16)$ by killing the volume involution corresponding to $\tfrac12\mathbf1$ in the torus. The spin kernel of the map to $\mathrm{SO}(16)$ has image $\{1,z\}$ in $E_8$. Calculations on the real vector space $\mathbf C^8$ below are made **before** the semispin quotient. Changing a lift of a specified orthogonal matrix can introduce $z$. We retain both possibilities.

Let $G$ lift the signed cycle with one minus sign at the wrap, and $J$ lift simultaneous complex conjugation (or its negative). This is the section with the half-turn correction $e_1/2$ on the cycle. Indeed the signed cycle has determinant $+1$ on each real eight-space, so commutes with the product of the eight Clifford axes defining $J$. That product squares to one. The eighth power of $G$ is trivial in $E_8$, as follows also from its angles $(1,3,5,7,-1,-3,-5,-7)/16$ and $\tfrac12\mathbf1\in\Lambda$. Thus $G,J$ commute and implement $P,s$.

For clarity, the toral correction in the example is corestriction from $C$ along $v=(2,4,\ldots,256)$ of a finite-unramified Hecke character with angular power $32k$ in $u/\bar u$ at one pair, $k>0$. Unit ratios in this CM field lie in $\mu_{32}$ by Kronecker, so the inverse monomial on principal ideals extends by divisibility. The orbit spans since $\sum_{i=0}^7 2^i X^i$ has no eighth root of unity as a zero. The largest coordinate exceeds the sum of the others, giving regularity also on half-roots. Conjugate contributions add under inversion. The connected image fills $T$, and finite twists and finite-index restriction preserve this. The optional twist in the audit is the quadratic character of $K(\sqrt\alpha)$ with value $z$ on its nontrivial element.

There is a useful local strengthening. At the unique dyadic place of $C$, the character is trivial even on the uniformizer $1-\zeta_{32}$, since its ratio with its conjugate is $-\zeta_{32}$ and its ideal has no other prime factor. Its local restriction is trivial. For corestriction choose all coset representatives in the dyadic Weil group, possible by full decomposition. Every correction term for a dyadic element then comes from that trivial restriction. Changing representatives only torus-conjugates the map. Thus the local map before the scalar twist really is the section on $\Omega$. For our separation proof triviality on inertia alone suffices, choosing representatives in inertia.

## 2. Global labels and the two cyclic obstructions

Normalize a cocycle to vanish at $s$ by surjectivity of doubling. Commutation forces $d(P)=x=\lambda/2\in T[2]$ for $\lambda\in\Lambda$. Its cyclic norm is $(\sum\lambda_i)\mathbf1/2\in\Lambda$. The remaining coboundaries are $(1-P)T[2]$, hence
$$
 \Delta=H^1(\Omega,T)=(\Lambda/2\Lambda)/(1-P)(\Lambda/2\Lambda).
$$
No two distinct labels are globally conjugate since a conjugator fixing the common dense torus pointwise lies in $T$.

Put $r=\mathbf1/2$, $r'=(1,-1,1,-1,1,-1,1,-1)/2$. The three bits of a label are
$$
 (a,b,c)=((\lambda,r),(\lambda,r'),(\lambda,2e_1))\bmod 2.
$$
All three dual vectors are fixed modulo $2\Lambda$. They are independent there, as pairings with $e_1+e_2$, $e_1-e_2$ and $(1,1,-1,-1,1,1,-1,-1)/2$ give the three coordinate vectors. The exact enumeration in §7 gives fixed dimension three, so these bits are complete. In particular each pair at fixed $a,b$ has an integral representative for $c=0$.

For a coset with action $P$ the adjoint trace on $tG$ varies with $t\in T$ by the two root terms for $\pm r$ alone, with nonzero coefficients. Translation by $x$ negates both terms if $a=1$. Similarly $-P$ tests $b$ using $\pm r'$. The trace differences cannot vanish identically by independence of torus characters. The image on each coset is dense in the translate of $T$ by the chosen lift. This proves necessity for actual elementwise conjugacy, without equating that condition to a cyclic cohomology kernel by definition.

For sufficiency it remains to check the difference $001$, represented by
$$
 d(P)=d_0=(1,1,-1,-1,1,1,-1,-1)/4,\qquad d(s)=0 .
$$
On $\langle P\rangle$ take $t=(0,1,0,-1,0,1,0,-1)/4$ with $(1-P)t=d_0$. For $\langle sP\rangle$ the annihilator of $(1+P)T$ in the character lattice is generated by $r'$, pairing to zero with $d_0$. For $sP^2$ the value $(1+P)d_0=(0,1,0,-1,0,1,0,-1)/2$ pairs to $2v\in\mathbf Z$ with every annihilating character $(u,v,-u,-v,u,v,-u,-v)\in\Lambda$. Thus it belongs to $(1+P^2)T$ by torus duality. At $sP^4$ the value is zero by the four-term sum, and at $s$ it is zero. These subgroups cover the group, including the odd powers of $sP$ and $sP^2$. On the preimage of each a single torus conjugation works. This also proves local equality away from two, since the Weyl projection there is cyclic.

## 3. The dyadic problem reduces to one simultaneous conjugacy

Take inertia lifts of $P,s$. The scalar twist contributes arbitrary factors $z^\epsilon,z^\delta$ to their two images. In each pair choose the integral representative $\lambda$. Its first image $A=(\lambda/2)G z^\epsilon$ acts on the vector space by a signed eight-cycle with product of signs $-1$, since $\sum\lambda_i$ is even. Its second image is $J z^\delta$. Diagonal real sign changes put the cycle in standard form and preserve the second orthogonal matrix, allowing either spin lift. The other member of the pair has first image $d_0 A$ and the same second image.

Conjugating the second pair by $-t$ restores $A$ and changes the inversion lift to
$$
 J'=(-2t)J z^\delta.
$$
Here $-2t$ acts on the vector space by alternating $+1,-1$. We must compare $J z^\delta$ and $J'$ **inside** the centralizer of $A$. The argument works even if no extra inertia element maps to $z$. In particular a test assuming that every possible conjugator already preserves the spin subgroup would be insufficient.

If the quadratic character does not factor through the local Weyl quotient, the kernel of the Weyl projection supplies an element mapping to $z$. One may therefore choose either lift independently on each generator (using the full local group if necessary). Even for an unramified extra quadratic character a simultaneous conjugator would have to handle these choices. If the character factors, one must instead use the actual two signs. In that case the section argument of §1 shows that conjugacy on the two generators suffices for the entire local map.

## 4. Simultaneous conjugacy in the two centralizers

In a unitary Fourier basis the signed cycle has angles $g/16$ for
$$
 g=(1,3,5,7,-1,-3,-5,-7).
$$
The two spin lifts give $A_l=g/16+l e_1$ with $l=0,1$. They are distinguishable even in $E_8$. Write $R_l$ for the roots $\rho$ satisfying $(\rho,A_l)\in\mathbf Z$. The sizes are 28 and 26 respectively. In both cases the centralizer is connected by the connected centralizer theorem for semisimple elements of a simply connected semisimple group (Steinberg, [*Endomorphisms of Linear Algebraic Groups*](https://doi.org/10.1090/memo/0080), §8). Thus after diagonalization of the second element inside this centralizer one must compare its torus values under the group generated by the reflections of $R_l$. Equivalently this follows from the affine Weyl alcove stabilizer, since $\Lambda$ is the coroot lattice. Compact conjugacy suffices also for complex conjugacy of compact pairs by polar decomposition.

In the Fourier basis $J$ exchanges angles $k$ and $-k$ anti-linearly. Alternating signs shift $k$ by 8, so $J'$ exchanges $k$ and $8-k$, reversing each four-block. In either test phases can be removed separately by diagonal conjugation, since each exchange squares to one on the vector space.

For $J$ each pair of opposite angles has a negative and a positive real two-plane. In the complex structure making both rotations equal these are complex lines. The corresponding connected unitary centralizer takes the negative line to the first coordinate of the pair. Its lifts still centralize $A_l$, since the spin commutator is discrete. The two possible torus representatives are
$$
 j=(2,2,2,2,0,0,0,0)/4,\qquad j+z .
$$

For $J'$ use pairs $(1,4),(2,3),(5,8),(6,7)$. Let $\beta_i$ be the sum of the two coordinate vectors in each pair. In the rank-one group for $\beta_i$ a reflection representative acts by $(u,v)\mapsto(\bar v,-\bar u)$ up to phases, using coordinates $(u,\bar v)$ in the standard $\mathrm{SU}(2)$. Thus up to diagonal conjugation the lifts have the form
$$
 (a+\epsilon e_1)\prod_i n_{\beta_i},\qquad
 a=(1,1,-1,-1,1,1,-1,-1)/4,\qquad \epsilon=0,1.
$$
Indeed the opposite quarter-turns make the exchange symmetric. The roots in the span of the four $\beta_i$ are the signed axes and all half-sums, a $D_4$. For either $l$ choose four perpendicular half-sums in that span centralizing $A_l$.

* For $l=0$ take $(p,p)/2,(q,q)/2,(p,-p)/2,(q,-q)/2$ with $p=(1,1,1,1)$ and $q=(1,-1,-1,1)$.
* For $l=1$ take the four half-sums with one minus sign on the $\beta_i$ basis. The pairing of each $\beta_i$ with $g$ is $8$ or $-8$, twice of each sign. Thus these half-sums pair to $\pm8$ with $g$ and the extra spin sign restores integrality.

Their reflection product is minus identity on the span and identity on its orthogonal complement, just as for the $\beta_i$. Inside the connected subgroup generated by the roots in this span the two products of representatives consequently differ by an element of its torus. Conjugation by that torus removes the difference by doubling. At the same time remove the component of $\epsilon e_1$ in the span. This step uses torus conjugation only and hence centralizes $A_l$. The orthogonal projection of $e_1$ onto the complement is $(e_1-e_4)/2$, equal to its negative modulo $\Lambda$. In particular **one must project the spin ambiguity before diagonalizing**. Carrying $z$ unchanged through half-root conjugation gives a wrong answer.

The four replacement rank-one groups commute and centralize $A_l$. The remaining torus factor is perpendicular to their roots. Diagonalizing each representative contributes a quarter coroot with sign selectable by rank-one Weyl action. Thus the two possible representatives are $h_l$ and $h_l+b$, where
$$
 h_0=(3,1,-1,1,1,1,-1,-1)/4,\quad
 h_1=(2,2,0,0,2,2,0,0)/4,\quad b=(-e_1+e_4)/2.
$$

The table gives counts of fixed roots **inside** $R_l$, then orbit sizes under its Weyl group. The two actual choices must have equal fixed counts. Indeed the two pairs are elementwise conjugate on the finite group they represent by §2, so averaging the adjoint traces gives the same simultaneous fixed dimension. Subtracting eight gives the listed counts. This resolves the relative sign without choosing a Clifford orientation.

| $l$ | Original | Corrected | Common fixed roots | Orbit sizes | Same orbit |
|---:|---|---|---:|---|---|
| 0 | $j$ | $h_0$ | 12 | 12, 16 | no |
| 0 | $j+z$ | $h_0+b$ | 8 | 24, 24 | yes |
| 1 | $j$ | $h_1$ | 10 | 18, 18 | yes |
| 1 | $j+z$ | $h_1+b$ | 8 | 36, 36 | yes |

Section 7 checks orbit equality by membership, not size. In the first row a shorter obstruction is available. The 24 roots of $R_0$ with equal four-blocks form its unique $D_4$ ideal, the other four roots giving $2A_1$. The two elements fix respectively 8 and 12 roots on the $D_4$ ideal. This obstruction is intrinsic even if a conjugator is allowed to leave the spin subgroup. The exceptional row can be recognized without any sign convention by the two Lie dimensions
$$
 \dim Z(A)=36,\qquad \dim Z(A,Jz^\delta)=20
$$
for the actual ordered generator images in the integral member. In the factoring case a section has precisely the one tuple of size two unless this exceptional test holds.

## 5. Which local situation occurs?

For the audit's twist a calculation in $\mathcal O_{K_2}/4$ settles the question. Here $K_2$ is the unramified degree-four completion. We have
$$
 \alpha^{15}=-4\alpha^2+6\alpha-3\equiv1+2\alpha\pmod4.
$$
Any square unit has fifteenth power one modulo four, since the residue units have order 15. The quadratic subfields of the cyclotomic local extension correspond to $-1,2,-2$. The two odd-valuation classes cannot equal $\alpha$, and neither $1$ nor $-1$ times a square gives this fifteenth power. In fact the same test holds in every finite unramified extension for a square root of $\pm\alpha$, since its residue would be the unique square root already in $\mathbf F_{16}$ and hence have order dividing 15. Thus the extra sign is independent even on inertia. By choosing the two lifts one can always test the first row of §4. No simultaneous conjugator exists. Away from two the cyclic argument was sufficient, so the whole-tuple count is exactly one for each of the eight labels.

Conversely, take a scalar twist factoring locally through $\Omega$. Multiplying the section by either generator sign independently is possible globally using the two independent quadratic subcharacters coming from $K(i)$ and $K(\sqrt2)$. These exchange the two possible cycle lifts and the two possible inversion lifts. In label coordinates changing $P$ by $z$ adds $110$ (take $\lambda=2e_1$). Changing $s$ by $z$ and renormalizing by $e_1/2$ adds $010$ (take $\lambda=e_1-e_2$ up to sign). These translations act simply transitively on the four integral representatives. Thus across the four exteriors exactly one has the exceptional test, while the others each give a single tuple shared by both strict classes. This is five tuples altogether. The fixed pair corresponding to the starting map can be placed in either situation. If desired one can retain the different quadratic signs at the primes over 193 used in the original descent test while imposing any of these local classes at two by weak approximation, allowing extra odd ramification. There is no claim that such extra prescriptions preserve the original full conductor.

The six classes in other exteriors fail even the two-element local test relative to a given class. Indeed for either generator with Weyl projection $P$ or $sP$ the commuting inversion lift interchanges the two fixed root lines, forcing equal nonzero eigenvalues there. Hence their trace sum cannot vanish. A nonzero corresponding bit reverses that sum. This argument uses the actual commuting section up to scalar signs, whereas the global necessity argument in §2 allowed the torus to vary.

## 6. Arithmetic and spectral inputs

The following uses the [pinned December XXII](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex) conditionally. No moving-level theorem is used.

1. **Exhaustion.** Use [XXII 707–751](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L707-L751) for bounded Arthur competitors on a common exterior and the common arithmetic extension with Weil quotient. Setting the arithmetic argument to one kills the Arthur action. On the Weyl kernel the graph closure of the two maps is single-valued over the dense first torus, because above the identity pointwise conjugacy forces identity. Compactness gives a continuous homomorphism of the torus. Align its image torus. Finitely many Weyl equalizers cover the connected torus, so one is the whole torus. After alignment the two actions by conjugation on it agree. Their quotient therefore lies in $T$, factors through $\Omega$, and is a cocycle. Residual conjugation is exactly torus coboundary. This proves exhaustion and agrees with [XXVI.A 10048–10099](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXVI.A/paper.tex#L10048-L10099). Conversely cyclic equality gives actual equal unramified classes. The comparison of whole tuples uses marked local homomorphisms up to simultaneous conjugation, not just their characters.
2. **Identity weight.** Use the universal ratio and character-space identities [XXII 119357–119428](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L119357-L119428), [147669–147691](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147669-L147691) in the single universal split case [143120–143154](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L143120-L143154), [147076–147094](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147076-L147094), [147130–147137](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147130-L147137). The character on the Cartan sending $P$ to a primitive eighth root and $s$ to $-1$ has multiplicity one, since the connected torus excludes all root spaces. This holds on each projection of a universal competitor by the preceding alignment, as the split $E_8$ universal enlargement adds only a central torus. The pinned diagram is trivial and $\chi(P^4)=-1$, giving the opposition pair. This step assumes the gateway and jet hypotheses for this diagram and character in the cited comparison. For each relevant character flat the rational span of its line has dimension at least four by $\Phi_8$, so the perpendicular simply laced Levi has only classical factors. By [122603–122614](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L122603-L122614) the smaller masses agree with their reciprocal sums. The whole-tuple identities therefore give weight one. This argument does not require matching individual summands between two different formulas.
3. **Insertions and pinning.** Use [XXII 120573–120604](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L120573-L120604), [146228–146241](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L146228-L146241), [147718–147731](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L147718-L147731). Of the seven nonidentity symmetries in $T^\Omega$ five fix $D_8$ and two fix $E_7 A_1$. In the latter the primitive eighth character survives on the $E_7$ Cartan because a one-dimensional $A_1$ Cartan admits at most a sign. The nonreal character corollary applies there. Thus all eight insertion weights are one. Under the ordinary mass and pinned formulas [118882–118978](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L118882-L118978), [121748–121809](https://github.com/openai/math/blob/a2bbc6fd79ca59f967fa6599169d1e688ca75185/preprints/The-arithmetic-tensor-curve-December-30-2026/XXII/paper.tex#L121748-L121809), with trivial split $E_8$ center, each strict class contributes $1/8$ to stable mass and $8/8$ to pinned multiplicity. In particular the totals on an exterior are always $1/4$ and two respectively. Whether two copies occur on one tensor is exactly the dyadic issue above.

## 7. Reproducible finite certificate

The Python below uses doubled roots and quadrupled torus coordinates. For quadrupled coordinates of two-torsion representatives, equivalence modulo $4\Lambda$ allows a common shift by two modulo four, with sum preserved modulo eight. The reflection update is exact since the roots have squared length two. The queue closes under every centralizing root reflection, proving complete orbit coverage. The calculation uses no floating point.

~~~python
from itertools import product,combinations
g=(1,3,5,7,-1,-3,-5,-7)
def dot(a,b):return sum(x*y for x,y in zip(a,b))
R=[x for x in product([1,-1],repeat=8) if sum(x)%4==0]
R+=[tuple(2*(s*(i==a)+t*(i==b)) for i in range(8)) for a,b in combinations(range(8),2) for s,t in product([1,-1],repeat=2)]

def key(a):
 d=a[0]%4>=2
 return tuple((v-2*d)%4 for v in a)+(sum(a)%8,)
def orbit(a):
 Q=[a]; seen={key(a)}
 for b in Q:
  for r in roots:
   assert dot(r,b)%4==0
   t=tuple(x-y*(dot(r,b)//4) for x,y in zip(b,r))
   if key(t) not in seen: Q.append(t);seen.add(key(t))
 return seen
J=(2,2,2,2,0,0,0,0)
def flip(a):return (a[0]+4,*a[1:])
def toggle(a):return (a[0]-2,a[1],a[2],a[3]+2,*a[4:])
rows=[]
for l,H in enumerate([(3,1,-1,1,1,1,-1,-1),(2,2,0,0)*2]):
 roots=[r for r in R if (dot(g,r)+16*l*r[0])%32==0]
 assert len(roots)==28-2*l
 if not l:
  D=[r for r in roots if r[:4]==r[4:]]
  assert len(D)==24
  assert [sum(dot(a,r)%8==0 for r in D) for a in (J,H)]==[8,12]
 for x,y in [(J,H),(flip(J),toggle(H))]:
  for a in (x,y):assert sum(dot(a,r)%8==0 for r in R)==112
  u,v=[sum(dot(a,r)%8==0 for r in roots) for a in (x,y)]
  assert u==v
  rows.append((u,len(orbit(x)),len(orbit(y)),key(y) in orbit(x)))
print(rows)
assert rows==[(12,12,16,False),(8,24,24,True),(10,18,18,True),(8,36,36,True)]
def P(a):return a[-1:]+a[:-1]
def sub(a,b):return tuple(i-j for i,j in zip(a,b))
V={}
for a in product(range(2),repeat=8):
 if sum(a)%2:continue
 for l,t in product(range(2),repeat=2):
  x=tuple(2*v+l+4*t*(i==0) for i,v in enumerate(a))
  V[key(x)]=x
B={key(sub(x,P(x))) for x in V.values()}
fixed=[x for x in V.values() if key(x)==key(P(x))]
assert (len(V),len(B),len(fixed))==(256,32,8)
def label(x):
 return tuple((dot(x,r)//4)%2 for r in
              ((1,)*8,(1,-1)*4,(4,0,0,0,0,0,0,0)))
assert all(dot(x,r)%4==0 for x in V.values() for r in fixed)
assert all(label(x)==(0,0,0) for x in V.values() if key(x) in B)
assert len({label(x) for x in V.values()})==8
assert label((1,1,-1,-1)*2)==(0,0,1)
print(sorted(sum(dot(a,r)%8==0 for r in R) for a in fixed))
a=(1,0,0,0)
for i in range(15):a=(-a[3],a[0]+a[3],a[1],a[2])
assert a==(-3,6,-4,0)
~~~

The four rows are those of §4. The nonidentity fixed-root counts are five 112s and two 128s. These checks certify the finite computations only.
