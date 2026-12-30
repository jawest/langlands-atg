# The sharp common lifting kernel in prime-power degree

## Theorem

Fix an odd prime \(p\), an integer \(r\ge1\), and a field \(K\) with
\(\zeta\in K^\times\) of order \(p\). Write \(k=\mathbf F_p\),
\(V=k^{2r}\), \(n=p^r\), \(P=V\rtimes C_2\), with the involution acting
by inversion, and \(m=\binom{2r}{2}\). Keep the domain and the phase
\(a\mapsto\zeta^a\) fixed throughout. For matrices use
\([X,Y]=XYX^{-1}Y^{-1}\).

A family is labelled if for **every** nondegenerate alternating form
\(B\) on \(V\) it has a projective homomorphism
\(\rho_B:P\to\mathrm{PGL}_n(K)\) whose translation representatives satisfy
\([T_x,T_y]=\zeta^{B(x,y)}I\). The scalar is unchanged on changing the
representatives. A surjection \(q:T\to P\) realizes a family when for each
\(B\) there is a homomorphism \(R_B:T\to\mathrm{GL}_n(K)\) projectivizing
to \(\rho_B q\) up to a fixed target conjugacy for that label.

There exists a single central extension \(q_0:\widetilde P\to P\) and a
labelled family with literal linear lifts on it. Its kernel is the additive
group of \(\bigwedge^2 V\) in ordered coordinates. Each lift factors uniquely
through its scalar Heisenberg quotient extended by the involution.
Among all surjections with finite kernel realizing a labelled family,

\[
\boxed{\min |\ker q|=|\ker q_0|=p^m.}
\]

The other kernels need not be central. The comparison even allows the
competing family to have another common positive finite matrix size.
This is a lifting problem on the fixed finite domain. A separate number-field
realization of the quotient is outside the theorem.

## Construction and proof

Use the increasing pairs \(i<j\) as coordinates of \(Z=k^m\). Write
\((x\wedge y)_{ij}=x_i y_j-x_j y_i\), and \(\epsilon_b=(-1)^b\) for
\(b\in C_2\). On triples take
\[
(x,z,b)(y,w,c)=
(x+\epsilon_b y,\ z+w+\tfrac12 x\wedge(\epsilon_b y),\ b+c).
\]
The two associative products have the same central correction since
\[
x\wedge\epsilon_b y+(x+\epsilon_b y)\wedge\epsilon_{b+c}u
 =y\wedge\epsilon_c u+x\wedge\epsilon_b(y+\epsilon_c u).
\]
Here \(\epsilon_b^2=1\). The identity is \((0,0,0)\) and the inverse is
\((-\epsilon_b x,-z,b)\). Forgetting \(z\) gives the surjection \(q_0\).
Its central kernel has \(p^m\) elements. Lifting \(x\) by \((x,0,0)\)
gives translation commutator \((0,x\wedge y,0)\), with the positive sign.

For \(B\) define \(\lambda_B(z)=\sum_{i<j} z_{ij} B(e_i,e_j)\).
Equivalently this is half the sum over **all** ordered pairs after filling
out the skew matrix with zero diagonal. Bilinearity and alternation give
\(\lambda_B(x\wedge y)=B(x,y)\). Thus
\[
q_B(x,z,b)=(x,\lambda_B(z),b)
\]
is a homomorphism to the same multiplication law with central coordinate
in \(k\) and cocycle \(\frac12 B(x,\epsilon_b y)\). It is onto since one
can choose \(x,y\) with \(B(x,y)=1\) and evaluate \(x\wedge(ay)\) for
each \(a\in k\). Its kernel consists of \((0,z,0)\) with
\(\lambda_B(z)=0\). This describes the quotient by that subgroup,
including the action of inversion.

Choose linear coordinates \(u,v:V\to k^r\) with
\[
 B(x,y)=u(x)\cdot v(y)-v(x)\cdot u(y).
\]
For the constructive induction, normalize a nonzero first row to a coordinate
on its complement. In coordinates \((a,t,x),(c,s,y)\) the form becomes
\[
 as-tc+t f(y)-s f(x)+C(x,y)
 =(a-f(x))s-t(c-f(y))+C(x,y).
\]
The tail \(C\) is nondegenerate, since this triangular change splits off a
nondegenerate plane. Prepend the coordinates \(a-f(x),t\) to the two
coordinate maps obtained by induction for \(C\). The zero-dimensional case
has empty coordinates. The joint map is injective by nondegeneracy and
hence bijective by dimension. The matrix construction only needs the displayed
identity for \(B\).

On the standard \(K\)-basis indexed by \(j\in k^r\), put
\[
 R_B(x,z,b)e_j=
 \zeta^{\lambda_B(z)-u(x)\cdot v(x)/2-v(x)\cdot(\epsilon_b j)}
 e_{u(x)+\epsilon_b j}.
\]
For \(T_x=R_B(x,0,0)\) and \(S e_j=e_{-j}\), direct multiplication gives
\[
 T_xT_y=\zeta^{B(x,y)/2}T_{x+y},
 \qquad ST_yS^{-1}=T_{-y},\qquad S^2=1.
\]
Indeed the exponent in the product minus that in \(T_{x+y}\) is
\((u(x)\cdot v(y)-v(x)\cdot u(y))/2\).
These identities give the displayed group law for
\(R_B(x,z,b)=\zeta^{\lambda_B(z)}T_x S^b\). In particular the matrices are
invertible, the commutator has the required label and the center acts by
\(\zeta^{\lambda_B(z)}I\). Projectivization descends through \(q_0\).
The linear action itself kills \(\ker q_B\) and factors uniquely through
\(q_B\) by surjectivity. All forms use the same \(\widetilde P\).

For the lower bound, let \(N=\ker q\) for a competitor. Each linear lift sends
\(N\) to scalar matrices by its projective descent, so supplies a character
\(\chi_B:N\to K^\times\). This argument does not assume \(N\) abelian.
For arbitrary lifts of \(x,y\) in \(T\), their commutator belongs to \(N\)
and its image under the tuple of characters is
\((\zeta^{B(x,y)})_B\). Thus the image contains the subgroup generated
by the evaluations of all decomposable wedges. These wedges span \(Z\).
The nondegenerate forms span \(Z^\vee\) since each coordinate two-form is
the difference of two nondegenerate forms, with coefficients \(2,1\) on
that pair and identical symplectic blocks on its complement. Consequently
\(z\mapsto(\zeta^{\lambda_B(z)})_B\) is injective. This gives
\(|N|\ge p^m\) and proves sharpness.

## What Lean proves

All new declarations are in `ReductiveReciprocity.PrimePower.Sharp`.

| Module | Principal declarations | Explicit names | Theorems |
|---|---|---:|---:|
| `HalfWedge` | `baseGroup`, `coverGroup`, `cocycle_law`, `inversion`, `forget`, `onto`, `central`, `kernelEquiv`, `prime_kernel_card`, `commutator`, `kernel_minimal` | 45 | 21 |
| `SharpCoordinates` | `pairing_half`, `pairing_wedge`, `polar_border`, `polar_exists` | 19 | 14 |
| `Schrodinger` | `wave_mul`, `exponent_mul`, `waveMatrix_mul`, `linear_lift`, `scalar_descent`, `labelled_lift` | 20 | 16 |
| `SharpMinimum` | `degree`, `compare_quotient`, `Realizes`, `simultaneous`, `sharp`, `transport_lift`, `push_law`, `push_kernel`, `push_onto`, `pushEquiv`, `push_factor`, `simultaneous_pushouts` | 29 | 20 |

The ordered-pair coordinate group is the model of the exterior square
throughout. The identification with an abstract exterior-power functor
is unnecessary. The proof of `polar_exists` uses the earlier first-row
decomposition and proves the two linear maps and pairing identity needed
by the matrices. The code uses a Boolean with exclusive-or for the involution
and the matrix index type `Fin r → ZMod p`. The group of projective matrices
is the quotient by scalars defined in `SplitSLPrimePower` and used in
`ProjectiveLifts`.

* `sharp` bundles surjectivity, centrality, exact kernel order, attainment
  and the lower bound for every competitor of the stated degree. It also
  holds in dimension zero. `kernel_minimal` applies the earlier
  `Lifting.simultaneous_lower_bound` directly. `compare_quotient` allows a
  different finite nonempty matrix index type.
* `simultaneous_pushouts` for positive rank gives matrices and projective
  maps for every label at once, literal descent through the fixed quotient,
  their scalar central actions and unique linear factorizations.
  `pushEquiv` identifies the scalar group with the quotient by the
  indicated kernel.
* The projective family is constructed. For any other prescribed family,
  `transport_lift` accepts a target conjugacy for each form. The finite
  classification giving those conjugacies in the original characteristic-zero
  setting is separate. This result makes no formal assertion about arbitrary
  embedding problems, Galois realization, automorphy or multiplicities.

For clarity, in the original algebraically closed characteristic-zero setting
one may pass to a preassigned family of the same labels as follows. A
nonzero translation has trace zero because some translation conjugates it
to a distinct scalar multiple. Representatives for all translations therefore
form a matrix basis by the trace pairing. Rescale the basis generators of
the translation space to have order dividing \(p\). Their ordered monomials
have multiplication table determined by the commutators. The matching
matrix-algebra isomorphism is inner by Skolem–Noether. After alignment on
\(V\), the projective centralizer of \(V\) injects into its character group
by scalar commutation, since the linear commutant of a matrix basis is
scalar. It already contains the \(p^{2r}\) distinct projective translations,
so equals their image. Thus two implementers of inversion differ projectively
by a translation. Conjugating by the translation of \(w\) changes that
difference by \(2w\), which removes it since \(p\) is odd. This argument
does not require changing the domain or identifying scalar multiples of forms.

## Replay

Use the cumulative archive directly or apply these additive patches in order
at the repository root. If the four prerequisites are present with matching
hashes, only the last patch is needed.

1. `split-sl-prime-power-lean.patch`
2. `split-sl-alternating-card.patch`
3. `split-sl-alternating-span.patch`
4. `split-sl-projective-lifts.patch`
5. `split-sl-sharp-minimum.patch`

From the unpacked archive root, with Python 3.9+, Git, the prepared project
and the pinned compiler, run

```sh
sha256sum -c SHA256SUMS
python3 -B lean/reductive-reciprocity/replay_sharp_minimum.py \
  --project /path/to/prepared/project --lean /path/to/lean
```

The replay verifies the four prerequisite source digests, all nine package
HEADs against the manifest, Mathlib `c44e0c8ee63ca166450922a373c7409c5d26b00b`
and Lean 4.19.0 at commit prefix `6caaee842e94`. It compiles the eight local
modules in a new temporary directory. A separate test file imports the last
module, checks eight examples and prints axioms for all 113 explicit named
declarations in the additions, including 71 theorems. The allowlist consists
of `propext`, `Classical.choice` and `Quot.sound`. Earlier audit files remain
available separately. There is no source placeholder, new axiom, native
decision procedure, toolchain change or dependency download.

The private replay used the prepared cache. A temporary project wrapper
restored the project name in its manifest. The resulting manifest and
toolchain had the recorded Git blob IDs
`211ed34f77c5b6debab01f998416fb54ed8bf8eb` and
`7aca1d8a939cc24c413eddd793671cdce7070b74` respectively. Dependency objects
are trusted as cached. No upstream build is needed.

The degree-nine test uses the phase \(2\in\mathbf F_7^\times\) of order
three. The 468 labels share a kernel of order 729, a quotient of order 162
and a cover of order 118,098. In degree 27 at \(p=3\) the kernel has order
14,348,907. The test checks the kernel orders separately from the earlier
alternating-form counts.
